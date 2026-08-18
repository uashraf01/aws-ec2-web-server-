# AWS EC2 Web Server Project

## Project Objective

The objective of this beginner cloud-computing project is to deploy a static HTML website from a public GitHub repository to an Amazon EC2 virtual server.

The project demonstrates how GitHub source control, Amazon EC2, Amazon Linux 2023, Apache HTTP Server, EC2 user data, and AWS security groups work together to deliver a website over the internet.

## Architecture

The deployment follows this flow:

1. The website source code is stored in a public GitHub repository.
2. An Amazon EC2 instance is launched using Amazon Linux 2023.
3. The EC2 user-data script runs automatically during the instance's first startup.
4. The script installs Git and Apache HTTP Server.
5. The script clones this GitHub repository.
6. The website files are copied from `site/` to `/var/www/html/`.
7. Apache serves the website through the EC2 instance's public address.
8. An AWS security group controls inbound network traffic.

```text
GitHub Repository
        |
        | HTTPS
        v
Amazon EC2 Instance
        |
        | User-data script
        v
Apache HTTP Server
        |
        | HTTP port 80
        v
Web Browser
Repository Structure
aws-ec2-web-server/
├── infrastructure/
│   └── user-data.sh
├── site/
│   └── index.html
├── LICENSE
└── README.md
Technologies Used
•	GitHub for source-code management and version control
•	Amazon Web Services (AWS)
•	Amazon EC2 for virtual-server computing
•	Amazon Linux 2023
•	Apache HTTP Server (httpd)
•	EC2 user data for automated startup configuration
•	Git for retrieving the website source code
•	HTML and CSS for the webpage
•	AWS security groups for network access control
Security Controls
The project uses the following security practices:
•	No AWS passwords, access keys, secret keys, private keys, or account numbers are stored in GitHub.
•	The public GitHub repository contains only non-confidential learning-project files.
•	The EC2 server clones the public repository without stored GitHub credentials.
•	A security group restricts inbound connections to specifically authorized ports.
•	HTTP port 80 is permitted so the website can be viewed.
•	SSH port 22 should be limited to the administrator's current public IP address if SSH access is required.
•	Administrative access should not be opened to 0.0.0.0/0.
•	AWS Identity and Access Management should follow the principle of least privilege.
•	The EC2 key-pair private key must never be uploaded to GitHub.
•	AWS billing alerts and budgets should be configured to control cost.
Deployment Process
1.	Create the public GitHub repository.
2.	Add site/index.html.
3.	Add infrastructure/user-data.sh.
4.	Update the repository URL in the user-data script.
5.	Sign in to the AWS Management Console.
6.	Open the Amazon EC2 service.
7.	Launch an Amazon Linux 2023 EC2 instance.
8.	Select an eligible low-cost or Free Tier instance type.
9.	Select or create an EC2 key pair if required.
10.	Configure a security group to allow HTTP on port 80.
11.	Restrict SSH on port 22 to the administrator's IP address, if SSH is needed.
12.	Paste infrastructure/user-data.sh into the EC2 user-data field.
13.	Launch the EC2 instance.
14.	Wait for the instance and system status checks to pass.
15.	Open the instance's public IPv4 address or public DNS name in a browser.
16.	Confirm that the webpage loads successfully.
Testing Results
Deployment testing has not yet been completed.
Planned validation:
•	EC2 instance reaches the Running state.
•	Both EC2 status checks pass.
•	Apache HTTP Server starts successfully.
•	The website opens through the public IPv4 address or public DNS name.
•	The expected homepage content appears.
•	HTTP port 80 is reachable.
•	Unauthorized administrative access is restricted.
•	No credentials or sensitive information appear in the repository.
The results and evidence will be updated after deployment.
Cleanup Status
Cleanup has not yet been performed because the project is still in progress.
After testing and capturing the required evidence:
1.	Terminate the EC2 instance if it is no longer needed.
2.	Release any separately allocated Elastic IP address.
3.	Delete unused storage volumes, snapshots, and key pairs when appropriate.
4.	Remove project-specific security groups after all associated resources are removed.
5.	Review AWS Billing and Cost Management to confirm that no unexpected resources remain.
Current status: Project resources have not yet been created or are still required for testing.
Screenshots and Evidence
Screenshots may be added after deployment. Screenshots must not reveal:
•	AWS account IDs
•	Access keys or secret keys
•	Passwords
•	Private SSH keys
•	Session tokens
•	Personal or confidential information
Planned evidence:
•	GitHub repository structure
•	Running EC2 instance with sensitive fields concealed
•	Successful EC2 status checks
•	Security-group rules
•	Website displayed in a browser
•	Resource-termination or cleanup confirmation
AI Acknowledgement
Generative AI was used as a learning and drafting assistant for this project. It helped interpret project requirements, explain AWS and GitHub concepts, suggest the initial HTML and shell-script structure, improve documentation, and provide troubleshooting guidance based on my prompts.
I reviewed the generated material, made project-specific decisions, entered and configured the resources, tested the implementation, and remain responsible for the accuracy, security, and final submission of this project.
Project Status
Current phase: GitHub source code and infrastructure script completed; AWS EC2 deployment pending.
License
This learning project is available under the MIT License.

