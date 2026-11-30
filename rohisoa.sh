#!/bin/bash
myTitle='rohisoa'
myProfile='profile'
function headApp () {
clear
echo ${myTitle}
date
echo 'Welcome '`cat profiles.txt`': '${phoneNumber}
echo '---------------------------------'
whoami
sudo whoami
uname
uname -o
echo '---------------------------------'
}
function listApp () {
clear
headApp
date
echo '---------------------------------------------'
cat -n users.txt
echo '---------------------------------------------'
echo '1) Back'
echo '---------------------------------------------'
read -p ">_ Choose: " newPrev
case ${newPrev} in
1) bodyApp;;
esac
}
function newProfile () {
clear
headApp
profileApp
}
function loadProfile () {
headApp
profileApp
}
function menuTools () {
clear
headApp
echo '1) Xrepo'
echo '2) Exit'
echo '---------------------------------'
read -p '>_ Choice: ' toolChoice
case ${toolChoice} in
1) xrepo;;
2) exit 0;;
esac
}
function bodyApp () {
clear
headApp
function profileApp () {
clear
headApp
pwd
read -p '>_ Username: ' userName
read -p '>_ Phone number: ' phoneNumber
read -p '>_ Password: ' passWord
if grep -q "${userName}:" users.txt
then
echo "User already exists in users.txt"
else
echo "${userName}: ${passWord}: ${phoneNumber}" >> users.txt
> profiles.txt
echo "${userName}: ${phoneNumber}" >> profiles.txt
clear
headApp
echo "Saved to users.txt"
bodyApp
fi
headApp
echo '1) New profile'
echo '2) User list'
echo '3) Login'
echo '4) Tools'
echo '5) Cancel'
echo '---------------------------------'
read -p '>_ Choice: ' pAc
case ${pAc} in
1) newProfile;;
2) listApp;;
3) loadProfile;;
4) menuTools;;
5) exit 0;;
*) echo 'Wrong choice';;
esac
}
echo '1) Profile'
echo '2) User list'
echo '3) Tools'
echo '4) Exit'
echo '---------------------------------'
read -p '>_ Choice: ' newProfile
case ${newProfile} in
1) profileApp;;
2) listApp;;
3) menuTools;;
4) exit 0;;
*) echo 'Wrong choice.'
esac
}
function footApp () {
clear
headApp
echo 'Hello' ${userName}'.'
bodyApp
}
function runApp () {
clear
footApp
return
}
while true
do
clear
runApp
done
