# Data Mining Final Project: Simulated Consultancy Assignments

Projects completed: 1 (Customer Segmentation), 2 (Market Basket Analysis),
4 (Sales Data Warehouse), 6 (Training Course Recommendation).
All data is synthetic and supplied with the exam. No real organisations or people are represented.

## Run in Google Colab (no installation needed)
| Project | Notebook |
|---|---|
| P1 Customer Segmentation | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/Nebuchadnezzar112/data_mining_final_project/blob/main/notebooks/P1_customer_segmentation.ipynb) |
| P2 Market Basket Analysis | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/Nebuchadnezzar112/data_mining_final_project/blob/main/notebooks/P2_market_basket.ipynb) |
| P4 Sales Data Warehouse | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/Nebuchadnezzar112/data_mining_final_project/blob/main/notebooks/P4_sales_warehouse.ipynb) |
| P6 Course Recommender | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/Nebuchadnezzar112/data_mining_final_project/blob/main/notebooks/P6_course_recommender.ipynb) |

In Colab: click a badge, then **Runtime → Run all**. The first cell downloads the data and installs the libraries automatically.

## Run locally
    git clone https://github.com/Nebuchadnezzar112/data_mining_final_project.git
    cd data_mining_final_project
    python -m venv venv
    source venv/bin/activate          (Windows: venv\Scripts\activate)
    pip install -r requirements.txt
Then open any notebook in `notebooks/` and choose **Run All**.

## Folder structure
- `data/raw/`: original supplied CSVs (unchanged)
- `data/processed/`: cleaned/transformed datasets produced by the notebooks
- `notebooks/`: one executable notebook per project
- `sql/`: Project 4 schema, ETL and reporting queries
- `outputs/figures/`, `outputs/tables/`: charts and tables used in the reports and slides
- `reports/`, `slides/`: final deliverables