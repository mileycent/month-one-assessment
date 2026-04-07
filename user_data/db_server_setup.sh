 #!/bin/bash
yum update -y
# Install Postgres
amazon-linux-extras install postgresql14 -y
yum install -y postgresql-server
postgresql-setup initdb
systemctl start postgresql
systemctl enable postgresql

# Set password for ec2-user for bastion access
echo "ec2-user:${ssh_password}" | chpasswd
sed -i 's/PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
systemctl restart sshd