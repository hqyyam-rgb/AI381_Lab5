Model selection



The question



This model predicts whether a telecom customer is likely to leave the service (churn). A wrong prediction may cause the company to miss an opportunity to retain a customer or waste resources contacting a customer who would stay.



Candidates



Candidate| Why I tried it| AUC| F1| F1 per slice (lowest)| p95 latency (ms)| Size (KB)| MLflow run ID

Logistic Regression| Simple and fast baseline| 0.7982| 0.4948| 0.2500| 3.8606| 3.5479| 15f83b3cd8a44f3d830b2b5e525f5632

Random Forest| Captures nonlinear patterns| 0.7589| 0.4536| 0.2222| 25.3460| 3160.0957| 64441e6ba7a343db9329e14d276281b3

Gradient Boosting| Tests boosted decision trees| 0.7476| 0.4167| 0.2222| 5.2515| 141.6445| ca94e6aba86c440f81d2831b1401f9d4



The champion



I selected Logistic Regression because it achieved the highest AUC (0.7982) and F1 (0.4948), while also having the lowest latency (3.8606 ms) and smallest model size (3.5479 KB). I accepted that its weakest contract slice F1 is only 0.2500, so performance on one-year and two-year contracts needs further investigation.



My promotion rules



\- Latency budget (p95): 25 ms, because the API needs fast predictions and this budget leaves room for normal serving overhead.

\- Minimum gain to replace the champion (F1 points): 0.005, because a replacement should show at least a 0.5 percentage-point improvement in F1.



What I would check next



I would investigate the low F1 scores for one-year and two-year contracts, especially the number of customers in each slice, and monitor whether customer behavior or the data distribution changes over time.

