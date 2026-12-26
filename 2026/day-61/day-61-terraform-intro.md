<h2>Task 1: Understand Infrastructure as Code</h2>

<h4>1. What is Infrastructure as Code (IaC)? Why does it matter in DevOps?</h4>
IaC means writing a recipe (config files) to set up servers, networks, and databases instead of building them by manually from GUI console. In DevOps, it matters because you can save that recipe in Git, review changes like normal code, and copy the exact same setup across test and live environments fast.

<h4>2. What problems does IaC solve compared to manually creating resources in the AWS console?</h4>
Clicking around in AWS makes it easy to forget a step, leave no record of who changed what, or end up with test and production servers that no longer match. IaC fixes this with repeatable setups, clear change history, and much faster recovery if something breaks.

<h4>3. How is Terraform different from AWS CloudFormation, Ansible, and Pulumi?</h4>
Terraform works across many clouds and tools using its own simple config language, while CloudFormation is locked to AWS. Ansible mostly configures software inside existing servers, and Pulumi lets you write infrastructure using regular programming languages like Python or TypeScript.

<h4>4. What does it mean that Terraform is "declarative" and "cloud-agnostic"?</h4>
"Declarative" means you tell Terraform what the final setup should look like, and it figures out the steps to get there. "Cloud-agnostic" means you can use the same tool and workflow for AWS, Azure, Google Cloud, and other services—even though the actual resource details still differ per provider.

<h2>Task 2: Install Terraform and Configure AWS</h2>

Installed Terraform and validated terraform verion. (terraform --version)

Installed and configureed the AWS CLI through aws configure, after that validated the details like ARN AWS account id through command (aws sts get-caller-identity)

<h2>Task 3: Your First Terraform Config -- Create an S3 Bucket</h2>

My First S3 bucket has been created under terraform-basics directory

![terraform-plan-s3](image.png)
![terraform-plan-s3-1](image-1.png)
![aws-s3-bucket](image-2.png)

terraform init -> will initialize the plugin and which can be used be terraform later.

terraform validate -> validate the error in terraform code

terraform plan -> it will show the full plan in detail what our code will generate as the output 

terraform apply -> make the changes 

The .terraform/ directory contains downloaded provider plugins

<h2>Task 4: Add an EC2 Instance</h2>

provisioned my first ec2 instance using terraform

![terraform-plan-ec2](image-3.png)
![terraform-plan-ec2-1](image-4.png)
![terraform-plan-ec2-2](image-5.png)
![aws-ec2-instance](image-6.png)

A state file has been created which contains all the information like what is going on and when i have ran the command terraform apply, from state file it identifies s3 bucket already exist and only created the EC2.

<h2>Task 5: Understand the State File</h2>

<h4>What information does the state file store about each resource?</h4>
It stores Terraform's "memory" of what exists: the resource's real cloud ID, its current settings and attributes, its type, and how it connects to other resources. That way Terraform knows what to update, replace, or delete next time.

<h4>Why should you never manually edit the state file?</h4>
One tiny typo or broken ID can confuse Terraform into thinking real servers don't exist—or worse, deleting or recreating live infrastructure by mistake. Use Terraform's own commands (like state mv or state rm) instead.

<h4>Why should the state file not be committed to Git?</h4>
It can expose secrets (like passwords, keys, or tokens) in plain text and history, and teammates editing code at the same time will hit constant merge conflicts or corrupt it. Keep it in a locked, encrypted remote backend (like S3) instead.

<h2>Task 6: Modify, Plan, and Destroy</h2>

I have modifed the tag from "TerraWeek-Day1" to "TerraWeek-Modified" and after terraform apply , the changes is visible on console

"~" means modified in-place
"+" means create
"-" means destroy

![terraform-modify](image-7.png)