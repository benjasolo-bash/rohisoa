#!/bin/bash
titleTxt=">_ rohisoa: "
loadingTxt="loading"
iamTxt=`whoami;echo " | ";uname;echo " | ";uname -o;echo " | ${loadingTxt}..."`
menuTxt="menu"
bodyBackgroundCss="'background:green;color:black;text-align:center'"
h1BackgroundCss="'position:fixed;padding:0px;margin:0px;top:0px;left:5px;right:5px;background:black;color:green;text-align:center'"
selectBackgroundCss="'background:black;color:grey;text-align:center'"
function proxyPythonBash () {
echo 'import urllib.request'
echo 'import http.server'
echo 'class Handler(http.server.BaseHTTPRequestHandler):'
echo '	def do_GET(self):'
echo '		url = "http://192.168.0.1" + self.path'
echo '		r = urllib.request.urlopen(url)'
echo "		html = r.read().decode('utf-8', errors='ignore')"
echo '		html = html.replace("<title>", "<title>'${titleTxt}'</title>")'
echo '		html = html.replace("Router", "Rohisoa router")'
echo '		html = html.replace("<body>", "<body style='${bodyBackgroundCss}'><h1 style='${h1BackgroundCss}'>'${titleTxt}'<small style='${bodyBackgroundCss}'>'${iamTxt}'</small></h1>")'
echo '		html = html.replace("</body>", "<script>alert('"'${titleTxt}'"')</script></body>")'
echo '		self.send_response(200)'
echo '		self.send_header("Content-type", "text/html")'
echo '		self.end_headers()'
echo '		self.wfile.write(html.encode())'
echo '	def log_message(self, format, *args):'
echo '		print(args[0])'
echo 'print("Proxy running on port 8000...")'
echo 'http.server.HTTPServer(("0.0.0.0", 8000),Handler).serve_forever()'
}
function webBash () {
clear
headBash
ip a
proxyPythonBash | python3
}
function headBash () {
clear
echo 'print("========================================================================")' | python3
echo 'print("'${titleTxt}'")' | python3
echo 'print("------------------------------------------------------------------------")' | python3
date
echo 'print("'${iamTxt}'")' | python3
echo 'print("========================================================================")' | python3
}
function bodyBash () {
echo 'print("'${menuTxt}'")' | python3
echo 'print("------------------------------------------------------------------------")' | python3
echo 'print("1 - Web,	2 - Apk,	3 - CLI,")' | python3
echo 'print("4 - Texto,	5 - WhatApp,	6 - Exit,")' | python3
echo 'print("------------------------------------------------------------------------")' | python3
read -p "${titleTxt}" bodyCheck
case ${bodyCheck} in
1) webBash;;
2);;
3);;
4) nc 192.168.0.1;;
5);;
6) exit 0;;
esac
echo 'print("------------------------------------------------------------------------")' | python3
}
headBash
bodyBash
echo 'print("'${titleTxt}'")' | python3
echo 'print("========================================================================")' | python3
