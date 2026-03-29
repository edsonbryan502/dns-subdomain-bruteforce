@echo off
setlocal enabledelayedexpansion

:: ============================================
:: DNS SCANNER DENGAN ARRAY DAN LOOPING
:: ============================================

:: KONFIGURASI
set DOMAIN=sman1waru.sch.id
set OUTPUT=hasil_dns1.txt
set DELAY=2

# SUBDOMAIN LAYANAN KHUSUS (0-19)
set subdomains[0]=chat
set subdomains[1]=livechat
set subdomains[2]=discord
set subdomains[3]=slack
set subdomains[4]=teams
set subdomains[5]=zoom
set subdomains[6]=meet
set subdomains[7]=webex
set subdomains[8]=skype
set subdomains[9]=irc
set subdomains[10]=xmpp
set subdomains[11]=matrix
set subdomains[12]=mattermost
set subdomains[13]=rocketchat
set subdomains[14]=riot
set subdomains[15]=forum
set subdomains[16]=boards
set subdomains[17]=community
set subdomains[18]=groups
set subdomains[19]=team

# SUBDOMAIN GEOGRAFIS & LOKALISASI (20-34)
set subdomains[20]=us
set subdomains[21]=eu
set subdomains[22]=asia
set subdomains[23]=apac
set subdomains[24]=emea
set subdomains[25]=americas
set subdomains[26]=na
set subdomains[27]=sa
set subdomains[28]=africa
set subdomains[29]=me
set subdomains[30]=global
set subdomains[31]=local
set subdomains[32]=localhost
set subdomains[33]=regional
set subdomains[34]=country

# SUBDOMAIN ANGKA & VERSI (35-44)
set subdomains[35]=v1
set subdomains[36]=v2
set subdomains[37]=v3
set subdomains[38]=v4
set subdomains[39]=v5
set subdomains[40]=version1
set subdomains[41]=version2
set subdomains[42]=prod
set subdomains[43]=production
set subdomains[44]=live

# Aplikasi populer (45-57)
set subdomains[45]=wordpress
set subdomains[46]=wp
set subdomains[47]=joomla
set subdomains[48]=drupal
set subdomains[49]=magento
set subdomains[50]=phpmyadmin
set subdomains[51]=phpadmin
set subdomains[52]=pma
set subdomains[53]=adminer
set subdomains[54]=nextcloud
set subdomains[55]=owncloud
set subdomains[56]=seafile
set subdomains[57]=syncthing

# Environment names (58-72)
set subdomains[58]=devops
set subdomains[59]=sandbox
set subdomains[60]=demo
set subdomains[61]=trial
set subdomains[62]=testapp
set subdomains[63]=testapi
set subdomains[64]=testserver
set subdomains[65]=qa
set subdomains[66]=qc
set subdomains[67]=uat
set subdomains[68]=preprod
set subdomains[69]=preproduction
set subdomains[70]=canary
set subdomains[71]=blue
set subdomains[72]=green

# Message brokers & streaming (73-83)
set subdomains[73]=activemq
set subdomains[74]=kafka1
set subdomains[75]=zookeeper
set subdomains[76]=redis1
set subdomains[77]=redis2
set subdomains[78]=memcached
set subdomains[79]=couchbase
set subdomains[80]=stream
set subdomains[81]=streaming
set subdomains[82]=video-stream
set subdomains[83]=live-stream

# Load balancers (84-93)
set subdomains[84]=lb
set subdomains[85]=loadbalancer
set subdomains[86]=balancer
set subdomains[87]=haproxy
set subdomains[88]=nginx
set subdomains[89]=apache
set subdomains[90]=traefik
set subdomains[91]=envoy
set subdomains[92]=istio
set subdomains[93]=linkerd

# Storage types (94-105)
set subdomains[94]=minio
set subdomains[95]=ceph
set subdomains[96]=glusterfs
set subdomains[97]=hdfs
set subdomains[98]=s3
set subdomains[99]=bucket
set subdomains[100]=object-storage
set subdomains[101]=block-storage
set subdomains[102]=archive
set subdomains[103]=backup1
set subdomains[104]=backup2
set subdomains[105]=snapshot

# Auth services (106-117)
set subdomains[106]=keycloak
set subdomains[107]=okta
set subdomains[108]=auth0
set subdomains[109]=fusionauth
set subdomains[110]=cas
set subdomains[111]=shibboleth
set subdomains[112]=openid
set subdomains[113]=saml
set subdomains[114]=2fa
set subdomains[115]=mfa
set subdomains[116]=totp
set subdomains[117]=otp

# Advanced monitoring (118-129)
set subdomains[118]=datadog
set subdomains[119]=newrelic
set subdomains[120]=dynatrace
set subdomains[121]=appdynamics
set subdomains[122]=jaeger
set subdomains[123]=skywalking
set subdomains[124]=thanos
set subdomains[125]=cortex
set subdomains[126]=alertmanager
set subdomains[127]=uptime
set subdomains[128]=status
set subdomains[129]=health

# Server roles (130-144)
set subdomains[130]=webserver
set subdomains[131]=appserver
set subdomains[132]=applicationserver
set subdomains[133]=dbserver
set subdomains[134]=fileserver
set subdomains[135]=printserver
set subdomains[136]=mailserver
set subdomains[137]=dnsserver
set subdomains[138]=dhcpserver
set subdomains[139]=gameserver
set subdomains[140]=mediaserver
set subdomains[141]=voiceserver
set subdomains[142]=teamspeak
set subdomains[143]=mumble
set subdomains[144]=ventrilo

# Common initials (145-158)
set subdomains[145]=hr
set subdomains[146]=it
set subdomains[147]=finance
set subdomains[148]=marketing
set subdomains[149]=sales
set subdomains[150]=legal
set subdomains[151]=exec
set subdomains[152]=ceo
set subdomains[153]=cto
set subdomains[154]=cfo
set subdomains[155]=cio
set subdomains[156]=board
set subdomains[157]=meeting
set subdomains[158]=conference

# Integration with third parties (159-172)
set subdomains[159]=stripe
set subdomains[160]=paypal
set subdomains[161]=braintree
set subdomains[162]=square
set subdomains[163]=twilio
set subdomains[164]=sendgrid
set subdomains[165]=mailchimp
set subdomains[166]=mailgun
set subdomains[167]=ses
set subdomains[168]=sns
set subdomains[169]=sqs
set subdomains[170]=lambda
set subdomains[171]=function
set subdomains[172]=serverless

# E-commerce (173-178)
set subdomains[173]=cart
set subdomains[174]=checkout
set subdomains[175]=payment
set subdomains[176]=order
set subdomains[177]=invoice
set subdomains[178]=billing

# Healthcare (179-185)
set subdomains[179]=patient
set subdomains[180]=doctor
set subdomains[181]=clinic
set subdomains[182]=hospital
set subdomains[183]=pharmacy
set subdomains[184]=hipaa
set subdomains[185]=secret

# Education (186-193)
set subdomains[186]=student
set subdomains[187]=teacher
set subdomains[188]=course
set subdomains[189]=classroom
set subdomains[190]=moodle
set subdomains[191]=canvas
set subdomains[192]=blackboard
set subdomains[193]=lms

# Others (194-205)
set subdomains[194]=corp
set subdomains[195]=corporate
set subdomains[196]=office
set subdomains[197]=headquarters
set subdomains[198]=branch
set subdomains[199]=nyc
set subdomains[200]=london
set subdomains[201]=tokyo
set subdomains[202]=singapore
set subdomains[203]=sydney
set subdomains[204]=berlin
set subdomains[205]=paris

# Common misspellings (206-217)
set subdomains[206]=admn
set subdomains[207]=admim
set subdomains[208]=amdmin
set subdomains[209]=mial
set subdomains[210]=maill
set subdomains[211]=webmaill
set subdomains[212]=webmal
set subdomains[213]=wordpres
set subdomains[214]=wordpress1
set subdomains[215]=wp-admin
set subdomains[216]=wp-login
set subdomains[217]=wp-content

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