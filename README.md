## Description:
1. This project helps you to provision an ec2 instance on AWS.
2. It uses Terraform to achieve this goal.

### Steps to install and run this project:

#### Install Terraform:
Go to this Terraform official tutorial website -> https://developer.hashicorp.com/terraform/tutorials/aws-get-started/install-cli <br>
Follow the steps specific to your Operating System and install Terraform.

#### Clone this project:
1. Create a new directory on your system: ```mkdir my-first-terraform-project```
2. Cd into your new directory: ```cd my-first-terraform-project```
3. Clone this project: ```git clone https://github.com/lakshmi2812/My-first-Terraform-Project.git```

### Run this project and provision AWS resources:
1. First, we need to set our AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY as environment variables.
2. For this, we need to install the aws-cli on our system. Refer to the following website for instructions -> https://docs.aws.amazon.com/cli/latest/userguide/cli-chap-getting-started.html.
3. Now, configure the above mentioned AWS environment variables by running the following command: ```aws confifure```
4. Verify that the environment variables are setup properly by using the following command: ```aws configure list```
5. Change directory to this project folder and type ```terraform fmt```. This will make changes to your configurations such that they match the format recommended by HCL.
6. Now, run ```terraform init```. This will initialize your terraform workspace and download the necessary providers(aws provider in our case). It also creates the ```.terraform``` and ```.terraform.lock.hcl``` files.
7. Make sure that you add the files created in step 6 to ```.gitignore``` file. This will prevent them from being published to your remote repository. Note: Make sure to double check all the files that you have locally and add the unwanted files to ```.gitignore``` before committing your changes as a best practice.
8. Next, run the ```terraform validate``` command. This will make sure that your configuration is syntactically correct.
9. Now, run ```terraform apply```. This will show all the AWS resources that will be created with a ```+``` sign beside them(for example, in our case, these resources would be ec2, ebs volumes and so on). Make sure everything looks good and type ```yes```.
10. Once the above step is successful, type ```terraform state list```. This will specify the resources that were provisioned.
11. Login to your AWS account and verify that an ec2 instance was created successfully.

### (Optional) Tear down:
Run ```terraform destroy``` to delete the resources that were created in the above steps.
