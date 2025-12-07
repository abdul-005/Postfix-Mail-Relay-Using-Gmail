sudo yum install postfix mailx cyrus-sasl-plain -y 
sudo systemctl enable postfix 
sudo systemctl start postfix 
sudo vi /etc/postfix/main.cf
#Add/Update the following lines at the bottom: 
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
sudo mkdir -p /etc/postfix/sasl
sudo vi /etc/postfix/sasl/sasl_passwd
#Add this line: 
[smtp.gmail.com]:587 your.email@gmail.com:your_app_password
#Replace with your Gmail address and app password.
sudo postmap /etc/postfix/sasl/sasl_passwd 
sudo chown root:root /etc/postfix/sasl/sasl_passwd* 
sudo chmod 600 /etc/postfix/sasl/sasl_passwd*
sudo systemctl restart postfix 
echo "This is a test mail from Postfix via Gmail SMTP" | mail -s "Postfix Test Mail" recipient@example.com 
tail -f /var/log/maillog


