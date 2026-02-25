# dante
https://hub.docker.com/r/n00b1k/dante  
sudo mkdir -p /opt/dante/  
sudo nano /opt/dante/danted.conf
### install
docker run -d --name=dante -p 1080:1080 -v /opt/dante/danted.conf:/etc/danted.conf -v /opt/dante/log:/var/log/dante --network bridge --restart unless-stopped n00b1k/dante:1.0.3
### add user
docker exec -it dante adduser user1  
docker exec -it dante adduser user2
### test
curl --proxy socks5h://ip:1080 --proxy-user user1:password1 https://ifconfig.co
