# 1. Create a template installation script on your web server or paste your script content into an install.sh file
cat << 'EOF' > /tmp/install.sh
#!/bin/bash
# Put the commands you want executed on the phones here
echo "Running script on devices..."
EOF

# 2. To download via wget and execute across all 4 devices automatically:
cat << 'EOF' > /tmp/run_remote.sh
#!/bin/bash
# Download your script via wget (replace URL with your actual script URL)
# wget -O /tmp/custom_script.sh "https://your-server.com/script.sh"
# chmod +x /tmp/custom_script.sh

REDROID1_IP=\$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' redroid1)
REDROID2_IP=\$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' redroid2)
VPS2_IP="100.108.142.63"

for dev in \${REDROID1_IP}:5555 \${REDROID2_IP}:5555 \${VPS2_IP}:5555 \${VPS2_IP}:5556; do
  echo "Executing script actions on \$dev..."
  # Example: pushing and running a script or command inside the device
  # docker cp /tmp/custom_script.sh web_dashboard:/tmp/custom_script.sh
  # docker exec web_dashboard adb -s \$dev shell sh /tmp/custom_script.sh
done
EOF

chmod +x /tmp/run_remote.sh
/tmp/run_remote.sh
