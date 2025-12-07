Step 1: Install Required Packages 
        sudo yum install postfix mailx cyrus-sasl-plain -y 


Ensure Postfix is the default MTA (Mail Transfer Agent): 
sudo alternatives --config mta 
Choose postfix if not already selected. 


Step 2: Enable and Start Postfix 
        sudo systemctl enable postfix 
        sudo systemctl start postfix 


Step 3: Configure Postfix to Use Gmail SMTP 
        sudo vi /etc/postfix/main.cf 


Add/Update the following lines at the bottom:

# Use Gmail SMTP Relay 
relayhost = [smtp.gmail.com]:587 

# Enable SASL authentication 
smtp_sasl_auth_enable = yes 
smtp_sasl_password_maps = hash:/etc/postfix/sasl/sasl_passwd 
smtp_sasl_security_options = noanonymous 

# Enable TLS 
smtp_use_tls = yes 
smtp_tls_CAfile = /etc/ssl/certs/ca-bundle.crt 
smtp_tls_security_level = encrypt 
Optional: Comment out the readme_directory line: 

# readme_directory = /usr/share/doc/postfix-2.10.1/README_FILES 


Step 4: Create the SMTP Password File 
        sudo mkdir -p /etc/postfix/sasl 
        sudo vi /etc/postfix/sasl/sasl_passwd 

Add this line: 
[smtp.gmail.com]:587 your.email@gmail.com:your_app_password 

Replace with your Gmail address and app password. 

Step 5: Secure and Generate the Hash File 
        sudo postmap /etc/postfix/sasl/sasl_passwd 
        sudo chown root:root /etc/postfix/sasl/sasl_passwd* 
        sudo chmod 600 /etc/postfix/sasl/sasl_passwd* 


Step 6: Restart Postfix 
        sudo systemctl restart postfix 


Step 7: Send a Test Email 
        echo "This is a test mail from Postfix via Gmail SMTP" | mail -s "Postfix Test Mail" 
        recipient@example.com 


Step 8: Check Mail Logs 
        tail -f /var/log/maillog 

Troubleshooting Tips 
| Issue | Solution | 
|-------|----------| 
| 535 5.7.8 Username and Password not accepted | Use an App Password. Don't use your 

Gmail login directly. | 
| SASL authentication failed | Ensure cyrus-sasl-plain is installed and password file is 
correct & hashed. | 
| Permission denied | Run chmod 600 and chown root:root on /etc/postfix/sasl_passwd*. | 
| Still not working? | Verify network can reach smtp.gmail.com:587 using telnet 
smtp.gmail.com 587. | 
Final Notes - Postfix + Gmail SMTP is suitable for outgoing notifications (e.g., server alerts, cron errors). - Gmail has daily limits; for production, consider services like SendGrid, Mailgun, or Amazon 
SES.
