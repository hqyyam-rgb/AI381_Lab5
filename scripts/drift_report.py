import pandas as pd
from evidently import Report
from evidently.presets import DataDriftPreset

reference = pd.read_csv("data/churn_v1.csv")
current = pd.read_csv("data/churn_v2.csv")

report = Report([DataDriftPreset()])

result = report.run(
    reference_data=reference,
    current_data=current
)

result.save_html("artifacts/drift_report.html")

print("Data drift report saved successfully.")