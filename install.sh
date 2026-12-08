#!/bin/bash


dnf -y install dialog

DIR_INSTALL="/var/www/cgi-bin/" 

dialog --backtitle "Instalar MEDWEB" --menu  "Escolha qual mediator:" 15 40 5  15 "Mediator 15"            16 "Mediator 16" "" "Sair" 2> /tmp/menu_choice.txt

    choice=$(cat /tmp/menu_choice.txt)
    rm /tmp/menu_choice.txt

    case "$choice" in
        15) MED=15 ;;
        16) MED=16 ;;
        *) exit 0 ;;
    esac

dialog --backtitle "Instalar MEDWEB" --menu  "Escolha o Servico HTTP:" 15 40 5  1 "Apache"            2 "Nginx" "" "Sair" 2> /tmp/menu_choice.txt

    choice=$(cat /tmp/menu_choice.txt)
    rm /tmp/menu_choice.txt

    case "$choice" in
        1) HTTP=apache ;;
        2) HTTP=nginx ;;
        *) exit 0 ;;
    esac

while true
    do

    INITIAL_DIR="/tmp/"

    # Display the file selection dialog
    ARQ=$(dialog --title "Selecione com <espaco> o arquivo medlogin.ini" \
                       --fselect "$INITIAL_DIR" \
                       12 60 \
                       3>&1 1>&2 2>&3)

    # Check if a selection was made
    if [[ $? -eq 0 ]]; then
	TAM=10
	while [ $TAM != 0 ]
	    do
	    FILE=`echo $ARQ|cut -d"/" -f $TAM`
	    if [ "${FILE}x" == "x" ]
		then
    		TAM=$((TAM-1))
	        continue
	    fi
	    break
	done
	if [ "${FILE}x" != "medlogin.inix" ] &&  [ "${FILE}x" != "MEDLOGIN.INIx" ]
	    then
	    dialog --msgbox "Arquivo invalido - Deve ser medlogin.ini ou MEDLOGIN.INI " 10 60
	    continue
	fi
	break
    else
	dialog --msgbox "Processo abortado " 10 60
	exit 0
    fi
done

if [ "HTTPx" == "nginxx" ];then
# install from EPEL
DIR_INSTALL="/usr/share/nginx/cgi-bin/"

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


fi





tar -xzpf install.tgz -C ${DIR_INSTALL}
cp ${ARQ} ${DIR_INSTALL}/medlogin.ini
cat << EOF > ${DIR_INSTALL}/medweb.cgi
#!/bin/sh

export MED_VER=${MED}
export LD_LIBRARY_PATH=${DIR_INSTALL}

MEU_IP=\$REMOTE_ADDR

if [ -f ip_aut.cfg ]
    then
    IP=\`cat ip_aut.cfg\`
    IP=\`echo \$IP |sed -s 's/,/ /g'\`

    OK=0
    for i in \$IP
	do
        if [[ "\${MEU_IP}" =~ ^"\${i}" ]]
    	    then
            OK=1
        fi    
    done
    if [ "\${OK}" != "1" ]
	then
	sleep 5
        echo "Content-type: text/html"
	echo
	echo '{"dataret": "'\`date +"%Y-%m-%d %H:%M:%S"\`'","erro": 87,"cerro": "Ip do solicitante nao aceito => '\${MEU_IP}'"}'
	log=\`sed -n '2p' log.cfg\`
	if [ "\${log}x" != "x" ] && [ \`echo \${log}|awk '{print substr(\$1,1,1)}'\` != "#" ];then
    	    echo 'Data": "'\`date +"%Y-%m-%d %H:%M:%S"\`'" "Ip do solicitante nao aceito => '\${MEU_IP}'"}' >> \${log}
	fi
	exit
    fi
fi
./medweb.\${MED_VER}

EOF

chown -R ${HTTP}.${HTTP} ${DIR_INSTALL}/*
chmod 000 ${DIR_INSTALL}/*
chmod u+r ${DIR_INSTALL}/*
chmod u+x  ${DIR_INSTALL}/test.cgi
chmod u+x  ${DIR_INSTALL}/medweb.cgi
chmod u+x  ${DIR_INSTALL}/medweb.15
chmod u+x  ${DIR_INSTALL}/medweb.16

cat << EOF > /etc/executaveis/LimpaMedWeb.sh
#!/bin/bash
cd ${DIR_INSTALL}
export LD_LIBRARY_PATH=${DIR_INSTALL}
./medweb.${MED} medzera=1
EOF
chmod 700 /etc/executaveis/LimpaMedWeb.sh
chown root.root /etc/executaveis/LimpaMedWeb.sh

cat /etc/crontab |grep -v LimpaMedWeb > /tmp/crontab
cp -f /etc/crontab /etc/crontab.seg
cat /tmp/crontab > /etc/crontab
echo "#LimpaMedWeb Limpar temporario do MedWeb" >> /etc/crontab
echo "15 00 * * * root /etc/executaveis/LimpaMedWeb.sh" >> /etc/crontab
echo "#" >> /etc/crontab




dialog --msgbox "Instalacao finalizada \nFaca um teste em: \n\n http://<ip_do_servidor>/cgi-bin/test.cgi" 10 60












