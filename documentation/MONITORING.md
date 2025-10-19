## Implement Monitoring on Google Cloud

### Monitoring Pod Resource Usage (CPU, Memory):

To see the Pod resources usage, we can see it in the Google Cloud by going to:

**Monitoring >> Dashboards >> GKE Compute Resources - Workload View:**

We can also adjust the filter at the top part of the dashboard to see specific Pod or Deployments or your own needs.

![Pod Resource Usage](../screenshots/gke-pod-resource-usage.png)

---

### Monitoring Application Health

To see the Application Health, we can see it in the Google Cloud by going to:

**Kubernetes Cluster >> Worklods**

Although it's not made for monitoring dashboard it still can give the application health status.

![Application Health](../screenshots/gke-application-health-1.png)

---

### Configure an Alert to notify when CPU usage exceeds 80%

#### 1. Go to Monitoring >> Alerting

![](../screenshots/set-alerting/01.png)

#### 2. Click on Create Policy

![](../screenshots/set-alerting/02.png)

#### 3. In the alert condition, Select a metric and choose "CPU Limit Utilization"

![](../screenshots/set-alerting/03.png)

#### 4. Add filters and adjust the rolling window, then click Next

![](../screenshots/set-alerting/04.png)

#### 5. Select Condition Types "Threshold" and set the threshold value to 0.8 (80%), and set the threshold position to "Above Threshold"

![](../screenshots/set-alerting/05.png)

#### 6. In the Notifications and name menu, enable "Use notification channel" and click on "Notification channels"

![](../screenshots/set-alerting/06.png)

#### 7. Click on "Manage notification channels"

![](../screenshots/set-alerting/07.png)

#### 8. Click on Add new at the email section

![](../screenshots/set-alerting/08.png)

#### 9. Insert your email address and display name

![](../screenshots/set-alerting/09.png)

#### 9. Insert your email address and display name

![](../screenshots/set-alerting/09.png)

#### 10. Scroll down and name your alert policy then click create policy

![](../screenshots/set-alerting/10.png)

#### 11. Your alerting policy has been created

![](../screenshots/set-alerting/11.png)