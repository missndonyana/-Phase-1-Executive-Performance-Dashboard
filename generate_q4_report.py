import psycopg2
import os
import csv
import sys

def generate_report():
    conn = None
    try:
        # Connect to the database
        conn = psycopg2.connect(
            host=os.getenv('DB_HOST', 'localhost'),
            database=os.getenv('DB_NAME', 'karoo_db'),
            user=os.getenv('DB_USER', 'postgres'),
            password=os.getenv('DB_PASS', 'password')
        )
        cur = conn.cursor()

        # Query 1: Regional Performance vs Target
        query1 = """
        SELECT 
            s.region,
            SUM(o.total_price) AS actual_revenue,
            t.target_amount,
            CASE 
                WHEN t.target_amount = 0 THEN 0 
                ELSE ROUND((SUM(o.total_price) / t.target_amount) * 100, 2) 
            END AS percentage_of_target
        FROM Suppliers s
        JOIN Orders o ON s.supplier_id = o.supplier_id
        JOIN Sales_Targets t ON s.region = t.region
        WHERE t.quarter = 'Q4-25'
        GROUP BY s.region, t.target_amount;
        """
        
        # Query 2: Top Suppliers Ranking
        query2 = """
        WITH RankedSuppliers AS (
            SELECT 
                s.region, 
                s.farm_name, 
                SUM(o.total_price) AS total_revenue,
                RANK() OVER (
                    PARTITION BY s.region 
                    ORDER BY SUM(o.total_price) DESC
                ) AS regional_rank
            FROM Suppliers s
            JOIN Orders o ON s.supplier_id = o.supplier_id
            GROUP BY s.supplier_id, s.region, s.farm_name
        )
        SELECT region, farm_name, total_revenue, regional_rank
        FROM RankedSuppliers
        WHERE regional_rank <= 3
        ORDER BY region, regional_rank;
        """

        cur.execute(query1)
        performance_results = cur.fetchall()
        performance_cols = [desc[0] for desc in cur.description]

        cur.execute(query2)
        ranking_results = cur.fetchall()
        ranking_cols = [desc[0] for desc in cur.description]

        # Save results to CSV
        with open('q4_performance.csv', 'w', newline='') as f:
            writer = csv.writer(f)
            
            # Write Performance Data
            writer.writerow(['--- Regional Performance vs Target ---'])
            writer.writerow(performance_cols)
            writer.writerows(performance_results)
            writer.writerow([])
            
            # Write Ranking Data
            writer.writerow(['--- Top 3 Suppliers per Region ---'])
            writer.writerow(ranking_cols)
            writer.writerows(ranking_results)
            
        # Print Summary to Console
        print("====== Q4 PERFORMANCE REPORT ======")
        print(f"{'Region':<15} | {'Actual Rev':<12} | {'Target':<10} | {'% of Target'}")
        print("-" * 55)
        for row in performance_results:
            print(f"{row[0]:<15} | R{row[1]:<11} | R{row[2]:<9} | {row[3]}%")
            
        print("\nReport successfully generated and saved to 'q4_performance.csv'.")

    except psycopg2.Error as e:
        print(f"Database error occurred: {e}")
        sys.exit(1)
    except Exception as e:
        print(f"An unexpected error occurred: {e}")
        sys.exit(1)
    finally:
        if conn is not None:
            cur.close()
            conn.close()

if __name__ == "__main__":
    generate_report()
