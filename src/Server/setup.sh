sudo apt-get update
sudo apt install python3-pip
pip install fastapi[all]
# python3 main.py
cp server.service  /etc/systemd/system/server.service
cd /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable tcpserver.service
sudo systemctl start tcpserver.service