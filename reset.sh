#!/bin/sh
cd /etc_ro/default
cp default_parameter_sys default_parameter_sys.bak

sed -i 's/^need_support_pb=no$/need_support_pb=yes/' default_parameter_sys
sed -i 's/^need_support_sms=no$/need_support_sms=yes/' default_parameter_sys
sed -i 's/^tz_lock_band_state=yes$/tz_lock_band_state=no/' default_parameter_sys
sed -i 's/^tz_lock_plmn_state=yes$/tz_lock_plmn_state=no/' default_parameter_sys
sed -i 's/^tz_lock_plmn_list=.*/tz_lock_plmn_list=/' default_parameter_sys
sed -i 's/^tr069_app_enable=1$/tr069_app_enable=0/' default_parameter_sys
sed -i 's/^allow_login_from_wan=yes$/allow_login_from_wan=no/' default_parameter_sys
sed -i 's/^tz_voice_support=0$/tz_voice_support=1/' default_parameter_sys

cp default_parameter_user default_parameter_user.bak

sed -i 's/^tz_web_page_hide=.*/tz_web_page_hide=2000000/' default_parameter_user
sed -i 's/^tz_web_user_hide=.*/tz_web_user_hide=10000000/' default_parameter_user
sed -i 's/^tz_language_select_hide=1$/tz_language_select_hide=0/' default_parameter_user
sed -i 's/^tz_web_special_func=80$/tz_web_special_func=0/' default_parameter_user

cd
cd yaffs
cp apply_config.conf apply_config.conf.bak

sed -i 's/^export tz_lock_plmn_state_s="yes"$/export tz_lock_plmn_state_s="no"/' apply_config.conf
sed -i 's/^export tz_lock_plmn_list_s=".*"$/export tz_lock_plmn_list_s=""/' apply_config.conf
sed -i 's/^export tz_language_select_hide_u="1"$/export tz_language_select_hide_u="0"/' apply_config.conf
sed -i 's/^export tz_web_page_hide_u=".*"$/export tz_web_page_hide_u="2000000"/' apply_config.conf
sed -i 's/^export tz_web_user_hide_u=".*"$/export tz_web_user_hide_u="10000000"/' apply_config.conf
sed -i 's/^export tr069_app_enable_s=1$/export tr069_app_enable_s=0/' apply_config.conf
 

cd
cp version version.bak
sed -i '/^tz_version:.*_Unlock-By-Raviya$/! s/^tz_version:\(.*\)$/tz_version:\1_Unlock-By-Raviya/' version
cd etc_ro
cd web
cp index.html index.html.bak
sed -i 's@<title>.*</title>@<title>Unlock By Raviya</title>@' index.html

cd
sync
at_cmd at+zreset
rm .ash_history
reboot
