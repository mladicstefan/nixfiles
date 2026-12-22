rules=/var/lib/usbguard/rules.conf
if [ ! -s "$rules" ]; then
  usbguard generate-policy > "$rules"
fi
