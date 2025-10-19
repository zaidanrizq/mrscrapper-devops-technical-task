## Centralized Logging

### Logging Request Details

To see the request logs, we can see it in the Google Cloud by going to:

**Logging >> Log Explorer**

Here i ran the query to:

```console
httpRequest.requestUrl="http://34.128.88.225"
```

Result:

![GET Request](../screenshots/gke-logging-request-get.png)

Again i ran the query but to show logs with Container name todo-app and the request method is POST:

```console
resource.labels.container_name="todo-app"
httpRequest.requestMethod="POST"
```

Result:

![POST Request](../screenshots/gke-logging-request-post.png)

---

### Logging Errors

To see the error logs, we can see it in the Google Cloud by going to:

**Monitoring >> Dashboards >> Logs Dashboard:**

![Logs Dashboard](../screenshots/gke-logging-errors1.png)

From there we can click or expand to view the logs, and set Serverity to Error:

![View Error Logs from Logging Dashboard](../screenshots/gke-logging-errors2.png)

---

### Application Health

To see the application health, we can see it in the Google Cloud by going to:

**Logging >> Log Explorer**

![View Application Health Logs from Logging Log Explorer](../screenshots/gke-logging-application-health.png)
