DATA MINING FINAL PROJECT — SYNTHETIC DATASETS
All records are fictional for teaching. Use only the CSV(s) attached to the selected project.
CSV files are UTF-8, comma-separated, with header rows. IDs are strings; do not treat them as numeric analysis features.

PROJECT 1: Customer Segmentation for a Retail Business
FILES: project1_customers.csv
FIELDS: 450 customers. Columns: customer_id (identifier); monthly_visits (count); monthly_spend_ugx (monthly spending in UGX); avg_basket_items (average items per visit); membership_months (length of relationship).

PROJECT 2: Market Basket Analysis for a Supermarket
FILES: project2_basket_lines.csv
FIELDS: About 700 different transactions in long format: transaction_id and item (one product line per transaction; repeated transaction IDs represent a basket).

PROJECT 3: Product Recommendation for an Online Shop
FILES: project3_products.csv; project3_customer_ratings.csv
FIELDS: 25 products: product_id, product_name, category, price_ugx, description. Customer ratings: 100 customers, customer_id, product_id, rating (1–5). A missing user–product row means NOT rated (it is not zero rating).

PROJECT 4: Sales Data Warehouse and Management Reporting
FILES: project4_sales.csv; project4_products.csv; project4_branches.csv
FIELDS: 750 sales rows: sale_id, sale_date, branch_id, product_id, quantity, unit_price_ugx. Product reference: product_id, product_name, category, unit_price_ugx. Branch reference: branch_id, branch_name, region. The unit price on a sales row is the historical transaction price used for revenue.

PROJECT 5: Identifying Patterns in E-Learning Engagement
FILES: project5_learning_activity.csv
FIELDS: 360 fictional learners. Columns: student_id; weekly_logins; videos_watched; minutes_online; quiz_completion_pct (0–100).

PROJECT 6: Employee Training Course Recommendation
FILES: project6_employees.csv; project6_training_courses.csv; project6_completed_courses.csv
FIELDS: 90 employees with employee_id, department and role_skill_interest; 24 courses with course_id, course_title, skills, level, hours; completed courses with employee_id and course_id.

For warehouse revenue always use the historical unit_price_ugx in project4_sales.csv, not the product reference current price.
No actual fieldwork or personal data required.
