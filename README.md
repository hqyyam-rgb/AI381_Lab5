
{
  "title": "AI381 Churn API Monitoring",
  "uid": "ai381-churn",
  "schemaVersion": 39,
  "version": 1,
  "refresh": "10s",
  "panels": [
    {
      "id": 1,
      "title": "Request Rate",
      "type": "timeseries",
      "gridPos": {"h": 8, "w": 12, "x": 0, "y": 0},
      "targets": [
        {
          "expr": "sum(rate(http_requests_total[5m]))",
          "legendFormat": "Requests/sec",
          "refId": "A"
        }
      ]
    },
    {
      "id": 2,
      "title": "Error Rate (5xx)",
      "type": "timeseries",
      "gridPos": {"h": 8, "w": 12, "x": 12, "y": 0},
      "targets": [
        {
          "expr": "100 * sum(rate(http_requests_total{status=~\"5..\"}[5m])) / clamp_min(sum(rate(http_requests_total[5m])), 0.000001)",
          "legendFormat": "Errors %",
          "refId": "A"
        }
      ]
    },
    {
      "id": 3,
      "title": "P95 Request Latency",
      "type": "timeseries",
      "gridPos": {"h": 8, "w": 12, "x": 0, "y": 8},
      "targets": [
        {
          "expr": "histogram_quantile(0.95, sum by (le) (rate(http_request_duration_seconds_bucket[5m])))",
          "legendFormat": "P95 seconds",
          "refId": "A"
        }
      ]
    },
    {
      "id": 4,
      "title": "Average Churn Prediction Probability",
      "type": "timeseries",
      "gridPos": {"h": 8, "w": 12, "x": 12, "y": 8},
      "targets": [
        {
          "expr": "sum(rate(churn_prediction_probability_sum[5m])) / clamp_min(sum(rate(churn_prediction_probability_count[5m])), 0.000001)",
          "legendFormat": "Average probability",
          "refId": "A"
        }
      ]
    }
  ]
}
