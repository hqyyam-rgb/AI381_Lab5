# AI381 Lab 5 – Cloud Cost Comparison

## Option 1: Azure Kubernetes Service (AKS)
- Two worker nodes require continuous compute resources.
- A Load Balancer may add extra cost.
- Monitoring with Prometheus and Grafana requires additional resources.
- Suitable for applications requiring Kubernetes orchestration and control.

## Option 2: Azure Container Apps
- Supports scaling down to zero replicas when there is no traffic.
- Can reduce compute costs for applications with intermittent usage.
- Provides a managed container platform with less infrastructure administration.

## Conclusion
Azure Container Apps may be more cost-effective for low or irregular traffic because it supports scale-to-zero. AKS provides more control but may have higher baseline infrastructure costs.

Note: This is a qualitative comparison. Actual costs depend on the Azure region, resource sizes, traffic, and pricing at deployment time.