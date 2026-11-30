#!/bin/bash

#docker buildx build -f Dockerfile.php8.4 -t miranovy/php:8.4 .
#docker push miranovy/php:8.4

#docker buildx build -f Dockerfile.php8.4-node26 -t miranovy/php:8.4-node26 .
#docker push miranovy/php:8.4-node26

#docker buildx build -f Dockerfile.php8.4-node24 -t miranovy/php:8.4-node24 .
#docker push miranovy/php:8.4-node24

#docker buildx build -f Dockerfile.php8.4-phpcov -t miranovy/php:8.4-phpcov10.0.1 --build-arg PHPCOV_VERSION=10.0.1 .
#docker push miranovy/php:8.4-phpcov10.0.1

#docker buildx build -f Dockerfile.php8.4-phpcov -t miranovy/php:8.4-phpcov8.2.1 --build-arg PHPCOV_VERSION=8.2.1 .
#docker push miranovy/php:8.4-phpcov8.2.1

#docker buildx build -f Dockerfile.php8.4-phpcov -t miranovy/php:8.4-phpcov11.0.3 --build-arg PHPCOV_VERSION=11.0.3 .
#docker push miranovy/php:8.4-phpcov11.0.3

#docker buildx build -f Dockerfile.php8.4-phpcov -t miranovy/php:8.4-phpcov13 --build-arg PHPCOV_VERSION=13.2.1  .
#docker push miranovy/php:8.4-phpcov13

docker buildx build -f Dockerfile.python3 -t miranovy/python3:trixie .
docker push miranovy/python3:trixie
