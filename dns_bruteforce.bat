@echo off
setlocal enabledelayedexpansion

:: ============================================
:: DNS SCANNER DENGAN ARRAY DAN LOOPING
:: ============================================

:: KONFIGURASI
set DOMAIN=sman1waru.sch.id
set OUTPUT=hasil_dns.txt
set DELAY=2

:: DAFTAR SUBDOMAIN (ARRAY)
set subdomains[0]=www
set subdomains[1]=mail
set subdomains[2]=blog
set subdomains[3]=admin
set subdomains[4]=api
set subdomains[5]=dev
set subdomains[6]=test
set subdomains[7]=staging
set subdomains[8]=vpn
set subdomains[9]=ftp
set subdomains[10]=mysql
set subdomains[11]=db
set subdomains[12]=backup
set subdomains[13]=internal
set subdomains[14]=private
set subdomains[15]=accounts
set subdomains[16]=support
set subdomains[17]=help
set subdomains[18]=shop
set subdomains[19]=docs
set subdomains[20]=calendar
set subdomains[21]=drive
set subdomains[22]=photos
set subdomains[23]=maps
set subdomains[24]=news
set subdomains[25]=finance
set subdomains[26]=ads
set subdomains[27]=analytics
set subdomains[28]=cloud
set subdomains[29]=code
set subdomains[30]=developers
set subdomains[31]=enterprise
set subdomains[32]=identity
set subdomains[33]=labs
set subdomains[34]=mobile
set subdomains[35]=partners
set subdomains[36]=payments
set subdomains[37]=play
set subdomains[38]=plus
set subdomains[39]=search
set subdomains[40]=security
set subdomains[41]=services
set subdomains[42]=store
set subdomains[43]=support
set subdomains[44]=sync
set subdomains[45]=talk
set subdomains[46]=tools
set subdomains[47]=translate
set subdomains[48]=video
set subdomains[49]=wallet
set subdomains[50]=weather

# SUBDOMAIN DASAR & UMUM (51-75)
set subdomains[51]=web
set subdomains[52]=home
set subdomains[53]=start
set subdomains[54]=main
set subdomains[55]=portal
set subdomains[56]=gateway
set subdomains[57]=dashboard
set subdomains[58]=panel
set subdomains[59]=control
set subdomains[60]=manager
set subdomains[61]=management
set subdomains[62]=console
set subdomains[63]=client
set subdomains[64]=customers
set subdomains[65]=users
set subdomains[66]=members
set subdomains[67]=login
set subdomains[68]=signin
set subdomains[69]=auth
set subdomains[70]=authentication
set subdomains[71]=oauth
set subdomains[72]=sso
set subdomains[73]=secure
set subdomains[74]=ssl
set subdomains[75]=https

# SUBDOMAIN INFRASTRUKTUR & NON-WEB (76-125)
set subdomains[76]=ns1
set subdomains[77]=ns2
set subdomains[78]=ns3
set subdomains[79]=dns
set subdomains[80]=dns1
set subdomains[81]=dns2
set subdomains[82]=mx
set subdomains[83]=mx1
set subdomains[84]=mx2
set subdomains[85]=smtp
set subdomains[86]=pop
set subdomains[87]=pop3
set subdomains[88]=imap
set subdomains[89]=webmail
set subdomains[90]=roundcube
set subdomains[91]=squirrelmail
set subdomains[92]=horde
set subdomains[93]=exim
set subdomains[94]=postfix
set subdomains[95]=sendmail
set subdomains[96]=sftp
set subdomains[97]=ftps
set subdomains[98]=ftpes
set subdomains[99]=ssh
set subdomains[100]=ssh2
set subdomains[101]=sshd
set subdomains[102]=telnet
set subdomains[103]=rdp
set subdomains[104]=remote
set subdomains[105]=vnc
set subdomains[106]=x11
set subdomains[107]=ldap
set subdomains[108]=ldaps
set subdomains[109]=radius
set subdomains[110]=dhcp
set subdomains[111]=ntp
set subdomains[112]=time
set subdomains[113]=proxy
set subdomains[114]=squid
set subdomains[115]=tor
set subdomains[116]=socks
set subdomains[117]=cdn
set subdomains[118]=static
set subdomains[119]=assets
set subdomains[120]=media
set subdomains[121]=images
set subdomains[122]=img
set subdomains[123]=css
set subdomains[124]=js
set subdomains[125]=download

# SUBDOMAIN DATABASE & STORAGE (126-150)
set subdomains[126]=database
set subdomains[127]=mongodb
set subdomains[128]=redis
set subdomains[129]=elastic
set subdomains[130]=elasticsearch
set subdomains[131]=cassandra
set subdomains[132]=couchdb
set subdomains[133]=mariadb
set subdomains[134]=postgres
set subdomains[135]=postgresql
set subdomains[136]=oracle
set subdomains[137]=mssql
set subdomains[138]=sqlserver
set subdomains[139]=sql
set subdomains[140]=db1
set subdomains[141]=db2
set subdomains[142]=dbmaster
set subdomains[143]=dbslave
set subdomains[144]=storage
set subdomains[145]=files
set subdomains[146]=file
set subdomains[147]=share
set subdomains[148]=nas
set subdomains[149]=san
set subdomains[150]=backup

# SUBDOMAIN CLOUD & VIRTUALISASI (151-175)
set subdomains[151]=aws
set subdomains[152]=azure
set subdomains[153]=gcp
set subdomains[154]=googlecloud
set subdomains[155]=digitalocean
set subdomains[156]=linode
set subdomains[157]=vultr
set subdomains[158]=heroku
set subdomains[159]=openshift
set subdomains[160]=kubernetes
set subdomains[161]=k8s
set subdomains[162]=docker
set subdomains[163]=container
set subdomains[164]=vm
set subdomains[165]=vps
set subdomains[166]=hyperv
set subdomains[167]=esxi
set subdomains[168]=vcenter
set subdomains[169]=xen
set subdomains[170]=kvm
set subdomains[171]=proxmox
set subdomains[172]=ovirt
set subdomains[173]=virtualbox
set subdomains[174]=vmware
set subdomains[175]=cluster

# SUBDOMAIN MONITORING & LOGGING (176-190)
set subdomains[176]=monitor
set subdomains[177]=monitoring
set subdomains[178]=grafana
set subdomains[179]=prometheus
set subdomains[180]=nagios
set subdomains[181]=zabbix
set subdomains[182]=cacti
set subdomains[183]=kibana
set subdomains[184]=splunk
set subdomains[185]=log
set subdomains[186]=logs
set subdomains[187]=logging
set subdomains[188]=stats
set subdomains[189]=statistics
set subdomains[190]=metrics

# SUBDOMAIN CI/CD & DEVELOPMENT (191-210)
set subdomains[191]=jenkins
set subdomains[192]=gitlab
set subdomains[193]=github
set subdomains[194]=bitbucket
set subdomains[195]=git
set subdomains[196]=gitea
set subdomains[197]=svn
set subdomains[198]=jira
set subdomains[199]=confluence
set subdomains[200]=sonar
set subdomains[201]=sonarqube
set subdomains[202]=nexus
set subdomains[203]=artifactory
set subdomains[204]=ci
set subdomains[205]=cd
set subdomains[206]=build
set subdomains[207]=deploy
set subdomains[208]=release
set subdomains[209]=beta
set subdomains[210]=alpha

# SUBDOMAIN API & INTEGRATION (211-225)
set subdomains[211]=graphql
set subdomains[212]=rest
set subdomains[213]=soap
set subdomains[214]=xmlrpc
set subdomains[215]=json
set subdomains[216]=webhook
set subdomains[217]=hook
set subdomains[218]=callback
set subdomains[219]=integration
set subdomains[220]=middleware
set subdomains[221]=broker
set subdomains[222]=queue
set subdomains[223]=rabbitmq
set subdomains[224]=kafka
set subdomains[225]=mqtt

# SUBDOMAIN KEAMANAN (226-240)
set subdomains[226]=waf
set subdomains[227]=firewall
set subdomains[228]=ids
set subdomains[229]=ips
set subdomains[230]=siem
set subdomains[231]=honeypot
set subdomains[232]=honeypot1
set subdomains[233]=pfsense
set subdomains[234]=opnsense
set subdomains[235]=fortinet
set subdomains[236]=paloalto
set subdomains[237]=cisco
set subdomains[238]=juniper
set subdomains[239]=checkpoint
set subdomains[240]=security

# SUBDOMAIN ADMINISTRASI (241-255)
set subdomains[241]=sysadmin
set subdomains[242]=system
set subdomains[243]=server
set subdomains[244]=servers
set subdomains[245]=host
set subdomains[246]=hosting
set subdomains[247]=webhost
set subdomains[248]=reseller
set subdomains[249]=whm
set subdomains[250]=cpanel
set subdomains[251]=plesk
set subdomains[252]=vesta
set subdomains[253]=webmin
set subdomains[254]=virtualmin
set subdomains[255]=directadmin

:: Hitung jumlah subdomain
set count=0
:count_loop
if defined subdomains[%count%] (
    set /a count+=1
    goto count_loop
)

:: Mulai scanning
cls
echo ============================================
echo          DNS SCANNER v2.0
echo ============================================
echo Domain    : %DOMAIN%
echo Total     : %count% subdomain
echo Delay     : %DELAY% detik
echo Output    : %OUTPUT%
echo ============================================
echo.

:: Buat file output
echo HASIL DNS SCAN > %OUTPUT%
echo Domain: %DOMAIN% >> %OUTPUT%
echo Tanggal: %date% %time% >> %OUTPUT%
echo ============================================ >> %OUTPUT%
echo. >> %OUTPUT%

:: Loop semua subdomain
set found=0
set total=%count%
set current=0

:loop
if %current% lss %total% (
    set sub=!subdomains[%current%]!
    set full=!sub!.%DOMAIN%
    
    set /a current+=1
    set /a percent=!current! * 100 / !total!
    
    echo [!current!/%total%] !percent!%% - Mengecek !full!
    
    echo [SUBDOMAIN: !full!] >> %OUTPUT%
    
    :: Jalankan nslookup
    nslookup !full! >> %OUTPUT% 2>&1
    
    echo. >> %OUTPUT%
    echo -------------------------------------------- >> %OUTPUT%
    echo. >> %OUTPUT%
    
    :: Cek apakah berhasil (cari kata "Address" selain IP server)
    findstr /c:"Address" %OUTPUT% | findstr /v "127.0.2.2" >nul
    if !errorlevel! equ 0 (
        set /a found+=1
        echo   ✓ DITEMUKAN!
    ) else (
        echo   ✗ TIDAK DITEMUKAN
    )
    
    echo.
    
    :: Delay biar gak kena rate limit
    if !current! lss !total! (
        timeout /t %DELAY% /nobreak >nul
    )
    
    goto loop
)

:: Hasil akhir
echo ============================================ >> %OUTPUT%
echo Selesai: %date% %time% >> %OUTPUT%
echo Total subdomain dicek: %total% >> %OUTPUT%
echo Subdomain ditemukan: %found% >> %OUTPUT%
echo ============================================ >> %OUTPUT%

cls
echo ============================================
echo             SCAN SELESAI!
echo ============================================
echo Domain    : %DOMAIN%
echo Total     : %total% subdomain dicek
echo Ditemukan : %found% subdomain valid
echo Hasil     : %OUTPUT%
echo ============================================
echo.
echo File hasil sudah tersimpan.
pause