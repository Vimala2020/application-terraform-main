#! /bin/bash

#Fetching refining endpoint
ref_rds_endpoint=$(echo ${rds_endpoint} | sed 's/\b:3306\b//g') >> /home/ec2-user/user-data.log


#initialize database; test_data.sql script will be kept into the AMI
mysql -h $ref_rds_endpoint -u ${rds_db_username} -p'${rds_db_userpwd}' < /home/ec2-user/initialize_database.sql

#read s3 bucket name rds endpoint from datablock
echo ${bucket_name}



#clone application code
git -C /home/ec2-user/. clone https://oauth2:${gitlab_access_token}@gitlab.com/bits-project/application-code.git

#Use sed to update ip address NEED TO INCLUDE IN AMI as Script
ip_add=$(curl http://169.254.169.254/latest/meta-data/public-ipv4) >> /home/ec2-user/user-data.log
echo ip is $ip_add >> /home/ec2-user/user-data.log
echo modifying AddEmpOutput.html >> /home/ec2-user/user-data.log 
sed -i "s/HOST_IP/$ip_add/g" /home/ec2-user/application-code/templates/AddEmpOutput.html >> /home/ec2-user/user-data.log

echo modifying GetEmp.html >> /home/ec2-user/user-data.log
sed -i "s/HOST_IP/$ip_add/g" /home/ec2-user/application-code/templates/GetEmp.html >> /home/ec2-user/user-data.log

echo modifying GetEmpOutput.html >> /home/ec2-user/user-data.log
sed -i "s/HOST_IP/$ip_add/g" /home/ec2-user/application-code/templates/GetEmpOutput.html >> /home/ec2-user/user-data.log

echo modifying GetEmpOutput.html >> /home/ec2-user/user-data.log
sed -i "s/HOST_IP/$ip_add/g" /home/ec2-user/application-code/templates/About.html >> /home/ec2-user/user-data.log

#update config.py script with db details and s3 details
sed -i "s/s3_bucket_name/${bucket_name}/g" /home/ec2-user/application-code/config.py
sed -i "s/rds_user/${rds_db_username}/g" /home/ec2-user/application-code/config.py
sed -i "s/rds_password/${rds_db_userpwd}/g" /home/ec2-user/application-code/config.py
sed -i "s/rds_endpoint/$ref_rds_endpoint/g" /home/ec2-user/application-code/config.py

#Check if 777 permission required for all application scripts, webserver ip needs to be updated in the html scripts


# Start service
sudo python3 /home/ec2-user/application-code/EmpApp.py >> /home/ec2-user/user-data.log
