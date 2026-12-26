# 🏦 FinTech Credit Risk & Loan Default Analytics

An end-to-end Business Intelligence and Predictive Analytics project evaluating **$312.31M+** in loan applications across **32,581 borrowers** to identify high-risk segments, forecast default probability, and minimize expected financial loss.

![Dashboard Preview](Dashboard_Preview.png)

## 🛠️ Tech Stack & Workflow
* **Microsoft Excel:** Initial data profiling, Debt-to-Income (`loan_percent_income`) risk bucketing (`IFS`), and multi-dimensional Pivot Table analysis.
* **MySQL:** Relational schema design and analytical querying using `GROUP BY`, `CASE WHEN`, **CTEs**, and **Window Functions** (`DENSE_RANK`) to uncover high-risk loan intents across home ownership types.
* **Python (Pandas, NumPy, Scikit-Learn):** Data cleaning (outlier removal & median imputation), financial ratio engineering (`income_to_loan_ratio`), and training a **Random Forest Classifier** achieving **0.9308 ROC-AUC** to generate borrower-level `default_probability` and `expected_loss`.
* **Power BI & DAX:** Interactive executive dashboard featuring custom DAX measures (`Total Loan Exposure`, `Default Rate %`, `Total Expected Loss`, `Avg Default Prob %`) and dynamic slicers.

## 📊 Key Business Insights
* **Portfolio Risk Overview:** Overall portfolio exposure stands at **$312.31M** with a **21.82% default rate** and **$76.51M in expected loss**.
* **Debt-to-Income Impact:** High-risk borrowers (`loan_percent_income >= 40%`) exhibit a drastically higher default rate (**73.63%**) compared to low-risk borrowers.
* **Loan Grade & Purpose:** Grade **F** and **G** loans show near-total default risk, while **Debt Consolidation** and **Home Improvement** loans among renters drive the highest default rates.

## 📁 Repository Structure
* `Credit_Risk_Analysis.xlsx` — Excel risk segmentation and Pivot Table summary.
* `credit_risk_queries.sql` — MySQL DDL and analytical queries.
* `credit_risk_ml.ipynb` — Python EDA, data cleaning, and Random Forest risk scoring pipeline.
* `FinTech_Credit_Risk_Dashboard.pbix` — Interactive Power BI dashboard file.
*
