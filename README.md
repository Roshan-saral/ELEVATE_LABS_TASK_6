# 🌐 ELEVATE_LABS_TASK_6  
**Task 6: Host and Deploy a Web Application on the Cloud**

![Terraform](https://img.shields.io/badge/Terraform-automation-blueviolet?logo=terraform)
![AWS S3](https://img.shields.io/badge/AWS-S3-orange?logo=amazon-aws)
![Static Website](https://img.shields.io/badge/Hosted%20on-Static%20S3%20Website-green)
![Infrastructure as Code](https://img.shields.io/badge/IaC-Terraform-informational)
![Status](https://img.shields.io/badge/Deployment-Successful-brightgreen)
![License](https://img.shields.io/badge/License-MIT-lightgrey)


![1_l33tOfYeBYcMVhE4hkFEyQ](https://github.com/user-attachments/assets/fcabd0ad-1588-4e25-a78a-a26f9d84ea39)


---

### 🧭 Objective
The aim of this task was to **host and deploy a static web application on AWS Cloud** using **Terraform**.  
This project demonstrates how **Infrastructure as Code (IaC)** simplifies cloud resource creation, management, and automation.

---

### ☁️ Cloud Service Used
**AWS S3 (Simple Storage Service)** was used for hosting the website.  
S3 enables users to store static content such as HTML, CSS, and images, and serve them over the internet efficiently.

---

### ⚙️ Steps Followed
1. **Created an S3 bucket** to store website files.  
2. **Configured S3 for static website hosting** with index and error pages.  
3. **Enabled public access** so anyone can view the site.  
4. **Uploaded web files** (`index.html`, `styles.css`) to the bucket.  
5. **Used Terraform** to automate all AWS resource creation and deployment.  
6. **Verified the website** using the S3-hosted endpoint link generated after deployment.

---

### 🧩 Terraform Overview
Terraform acts as a bridge between infrastructure and automation.  
By writing a few configuration files, the complete deployment process becomes **reproducible**, **scalable**, and **version-controlled**.

---

### ✅ Advantages of Terraform + S3
- **Automation** – Eliminates manual AWS setup steps.  
- **Reusability** – Configuration can be reused for multiple deployments.  
- **Cost-Effective** – S3 static hosting is low-cost and efficient.  
- **Version Control** – Terraform code can be tracked using Git.  
- **Scalability** – Easy to expand or replicate infrastructure.

---

### ⚠️ Challenges Faced
- Configuring **public access permissions** correctly for S3 hosting.  
- **Bucket name conflicts**, as S3 bucket names must be globally unique.  
- Understanding and fixing **Terraform apply errors** during resource creation.  
- Handling **state file issues** when resources were deleted or recreated.  
- Ensuring **proper website endpoint accessibility** after deployment.

---

### 💡 Learnings
- Gained hands-on experience with **Terraform automation**.  
- Understood the importance of **state management** and **resource dependencies**.  
- Learned how **S3 static hosting** works and how permissions affect deployment.  
- Improved confidence in using **AWS cloud services** for real-world projects.

---

### 🏁 Conclusion
This task showcased the power of combining **AWS S3** and **Terraform** for hosting static websites on the cloud.  
With minimal manual intervention, a complete web application was successfully deployed, automated, and made accessible globally.

---
---

## 🧰 Daily Used Terraform Commands & Real-Time Use Cases

| **Command** | **Description** | **Real-Time Use Case / Scenario** |
|--------------|----------------|-----------------------------------|
| `terraform init` | Initializes the Terraform working directory and downloads provider plugins. | When starting a new project or cloning an existing one, this prepares the environment to work with AWS or other cloud providers. |
| `terraform plan` | Displays the execution plan and shows what changes Terraform will make. | Before deployment, teams run this to preview resource changes (e.g., adding an S3 bucket or modifying EC2 configuration) without affecting live systems. |
| `terraform apply` | Executes the actions proposed in the plan to create or modify resources. | Used to deploy infrastructure such as launching EC2 instances, setting up S3 websites, or creating databases automatically. |
| `terraform destroy` | Destroys all resources defined in the configuration. | After project completion, this command safely removes AWS resources to prevent unwanted billing. |
| `terraform fmt` | Formats Terraform files to maintain code consistency. | Developers use this before pushing code to GitHub to ensure all `.tf` files follow the same structure and indentation. |
| `terraform validate` | Validates configuration files for syntax or logical errors. | Used before deployment to detect typos or missing parameters in Terraform scripts. |
| `terraform show` | Displays details about the current state or plan. | Helps in auditing current AWS infrastructure or verifying if all resources were successfully deployed. |
| `terraform output` | Shows values defined in the outputs (like URLs or resource IDs). | Commonly used to quickly view the hosted website URL, instance IP address, or database endpoint after deployment. |
| `terraform state list` | Lists all resources tracked in the Terraform state file. | Useful for checking which AWS resources are currently managed by Terraform. |
| `terraform refresh` | Updates the local state file with the real infrastructure status. | Helps synchronize the state when changes were made manually in the AWS Console. |

---

### 💡 Tip:
For production environments, Terraform commands are often integrated into **CI/CD pipelines** (like GitHub Actions or Jenkins) to automate infrastructure deployment and teardown processes.

---
## 🌟 Benefits of Using HashiCorp Terraform for Static Website Creation with AWS S3

Using **Terraform** to automate the deployment of a static website on **Amazon S3** offers powerful advantages for cloud engineers and DevOps professionals:

### ✅ Infrastructure as Code (IaC)
- Define your entire cloud setup in `.tf` files.
- Enables version control, peer review, and reproducibility.

### ✅ Automation & Speed
- Provision S3 buckets, policies, and uploads in seconds.
- Eliminates manual clicks and reduces human error.

### ✅ Declarative Configuration
- You describe the desired state; Terraform figures out how to achieve it.
- Simplifies complex cloud setups with readable code.

### ✅ Scalable & Repeatable
- Easily replicate environments across dev, staging, and production.
- Ideal for multi-region or multi-project deployments.

### ✅ Cloud-Agnostic Flexibility
- Though this project uses AWS, Terraform supports Azure, GCP, and more.
- Future-proof your skills with cross-cloud capabilities.

### ✅ Seamless Integration
- Works well with CI/CD pipelines, GitHub Actions, and remote backends.
- Enables collaborative infrastructure management across teams.

### ✅ Cost-Efficient Deployment
- S3 is free-tier friendly and Terraform ensures minimal resource waste.
- Perfect for hosting portfolios, documentation, and landing pages.

---
## 🧰 Advanced Terraform Commands for AWS S3 Troubleshooting

| Command | Purpose | When to Use |
|--------|---------|-------------|
| `terraform refresh` | Updates Terraform state to match real infrastructure | If manual changes were made in AWS Console and you want to sync state |
| `terraform taint aws_s3_bucket.static_site` | Marks a resource for recreation on next apply | If the S3 bucket is misconfigured or corrupted |
| `terraform state list` | Lists all resources tracked in the state file | To verify if your S3 bucket and objects are being tracked |
| `terraform state show aws_s3_bucket.static_site` | Displays details of a specific resource in state | To inspect current attributes and debug access or hosting issues |
| `terraform state rm aws_s3_bucket_policy.public_access` | Removes a resource from state without destroying it | If you manually deleted a policy in AWS and want to clean up state |
| `terraform import aws_s3_bucket.static_site roshan-static-site` | Imports an existing S3 bucket into Terraform state | If you created the bucket manually and want to manage it via Terraform |
| `terraform plan -refresh=false` | Skips refreshing state before planning changes | Useful when remote state is temporarily inaccessible or slow |
| `terraform apply -target=aws_s3_bucket.static_site` | Applies changes only to the specified resource | To isolate and fix issues with a single resource like your S3 bucket |
| `terraform console` | Opens an interactive shell to query Terraform expressions | For debugging variables, outputs, and resource attributes |

---

> ⚠️ Always back up your `.tfstate` file before running destructive or state-altering commands.

---
---

## 🌍 Other Common Use Cases of Terraform

Terraform is not limited to S3 website hosting — it’s widely used for automating cloud infrastructure across multiple environments. Some popular use cases include:

| **Use Case** | **Description** |
|---------------|----------------|
| **Infrastructure Automation** | Automate creation of VPCs, subnets, security groups, EC2 instances, and databases. |
| **Multi-Cloud Deployment** | Manage AWS, Azure, and GCP resources using a single tool with consistent syntax. |
| **CI/CD Integration** | Combine Terraform with GitHub Actions, Jenkins, or GitLab CI for continuous delivery. |
| **Disaster Recovery Setup** | Easily recreate entire cloud environments from Terraform scripts in case of system failure. |
| **Cost Optimization** | Automate start/stop schedules for instances to save costs in non-working hours. |
| **Environment Replication** | Clone staging or production environments consistently for testing and QA. |

---

## ⚖️ Why S3 Was Preferred Over EC2 for This Task

| **Parameter** | **Amazon S3 (Used)** | **Amazon EC2 (Not Preferred)** |
|----------------|----------------------|--------------------------------|
| **Purpose** | Ideal for hosting **static websites** (HTML, CSS, JS). | Designed for **dynamic applications** and servers that require OS-level control. |
| **Cost** | Very **low-cost** (pay only for storage and data transfer). | **Expensive** — you pay for compute hours even when idle. |
| **Management** | Fully managed service (no need to maintain servers). | Requires server setup, OS updates, and security patching. |
| **Scalability** | Automatically scales with user traffic. | Manual configuration needed or use of load balancers for scaling. |
| **Ease of Deployment** | Extremely simple — just upload files or use Terraform to automate. | Complex setup — need to configure web servers like Apache or Nginx. |
| **Availability** | 99.99% uptime with global content delivery integration. | Depends on instance health; downtime if EC2 crashes. |
| **Use Case Fit** | Best suited for **static portfolio or task-based web hosting**. | Used mainly for **dynamic apps**, APIs, or backend processing. |

---

### 💬 Summary
- **S3** is perfect for this project because it’s serverless, reliable, and cost-efficient.  
- **EC2** would add unnecessary complexity (manual configuration, higher cost, maintenance).  
- Terraform makes S3 deployment **fully automated**, repeatable, and clean — which fits the *Elevate Labs Task 6* objective perfectly.

---

###EYE CATCHING QUOTE - “Zero servers, zero stress — pure Terraform automation magic!”

---

### 👨‍💻 Author
**Roshan Saral Kumar**  
Elevate Labs – Cloud Computing & Automation Track 🚀
