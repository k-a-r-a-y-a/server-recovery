## This is the lab1 initial repository
we defined a variable to represent status of the container
- variable[status]status=$(docker inspect -f '{{.State.Running}}' myapp)
docker inspect - command to examine the container
-f '{{.State.Running}} - filters and extract only the running field from the object state
then run an if-else statement where if the output is true echo container healty otherwise(false) echo restarting container
if false run docker restart container and save the output to logs-nginx.txt
# docker restart container >> logs-nginx.txt
for the notifications a function for notifivations [ notif() ] was created
notif() {
local message="$1"
echo "$message" | mail -s "nginx alert - $(hostname)" "$USER"
}
we then call the function notif() and the message "nginx was restarted at $(date)" becomes $1
which is then piped to mail(postfix) using
#-s "nginx alert - $(hostname)" as the subject of the mail
