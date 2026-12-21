#!/usr/bin/env bash
echo " ----- END PROCESSES RESTART"
sudo rc-service networking restart
sleep 3
sudo rc-service docker restart
sleep 3
echo " ***** TESTING DOCKER ***** "
docker run --rm hello-world

