#!/bin/bash
# install from EPEL

dnf --enablerepo=epel -y install fcgiwrap

cat << EOF >  /etc/nginx/default.d/fcgiwrap.conf

# create new

# for example, enable CGI under [/cgi-bin]

location /cgi-bin/ {
    gzip off;
    root  /usr/share/nginx;
    fastcgi_pass  unix:/var/run/fcgiwrap.socket;
    include /etc/nginx/fastcgi_params;
    fastcgi_param SCRIPT_FILENAME  \$document_root\$fastcgi_script_name;
}
EOF

mkdir /usr/share/nginx/cgi-bin

chmod 755 /usr/share/nginx/cgi-bin

systemctl restart nginx

#Create Systemd file for FastCGI Wrap service and Start them.
cat << EOF > /usr/lib/systemd/system/fcgiwrap.service
# create new

[Unit]
Description=Simple CGI Server
After=nss-user-lookup.target
Requires=fcgiwrap.socket

[Service]
EnvironmentFile=/etc/sysconfig/fcgiwrap
ExecStart=/usr/sbin/fcgiwrap \${DAEMON_OPTS} -c \${DAEMON_PROCS}
User=nginx
Group=nginx

[Install]
Also=fcgiwrap.socket

EOF

cat << EOF > /usr/lib/systemd/system/fcgiwrap.socket
# create new

[Unit]
Description=fcgiwrap Socket

[Socket]
ListenStream=/run/fcgiwrap.socket

[Install]
WantedBy=sockets.target

EOF

systemctl enable --now fcgiwrap

tar -xzpvf cgi-bin.tgz -C /usr/share/nginx/
mv /usr/share/nginx/cgi-bin/medweb.cgi.apache /usr/share/nginx/cgi-bin/medweb.cgi
chmod -R 755 /usr/share/nginx/cgi-bin
chown -R nginx.nginx /usr/share/nginx/cgi-bin

service nginx stop
cp /etc/nginx /etc/nginx.ant
yum remove nginx * /yes
sleep 2
yum install nginx /yes
cp nginx.tgz /etc/
cd /etc
service nginx stop
tar -vzxf nginx.tgz
service nginx Start

