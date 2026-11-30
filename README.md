# Docker images

Docker images published as `miranovy/php` and `miranovy/gradle`.

## Images

| Image | Dockerfile | Base image |
|-------|------------|------------|
| `miranovy/php:8.4` | `Dockerfile.php8.4` | `thecodingmachine/php:8.4-v5-apache` |
| `miranovy/php:8.4-node24` | `Dockerfile.php8.4-node24` | `thecodingmachine/php:8.4-v5-apache-node24` |
| `miranovy/php:8.4-node26` | `Dockerfile.php8.4-node26` | `thecodingmachine/php:8.4-v5-apache-node26` |
| `miranovy/php:8.4-phpcov11.0.3` | `Dockerfile.php8.4-phpcov` | `miranovy/php:8.4` |
| `miranovy/php:8.4-phpcov13` | `Dockerfile.php8.4-phpcov` | `miranovy/php:8.4` |
| `miranovy/gradle:jdk17-jammy` | `Dockerfile.gradle17-jammy` | `gradle:jdk17-jammy` |
| `miranovy/gradle:jdk21-jammy` | `Dockerfile.gradle21-jammy` | `gradle:jdk21-jammy` |

### php:8.4

Contains:

* php 8.4
* apache
* make
* jq

For details see [thecodingmachine/docker-images-php](https://github.com/thecodingmachine/docker-images-php)

### php:8.4-node24

Contains:

* php 8.4
* apache
* node 24
* make
* jq

For details see [thecodingmachine/docker-images-php](https://github.com/thecodingmachine/docker-images-php)

### php:8.4-node26

Contains:

* php 8.4
* apache
* node 26
* make
* jq

For details see [thecodingmachine/docker-images-php](https://github.com/thecodingmachine/docker-images-php)

### php:8.4-phpcov11.0.3, php:8.4-phpcov13

Built on top of `miranovy/php:8.4`. Contains:

* php 8.4
* apache
* phpcov (11.0.3, resp. 13.2.1)
* make
* jq

The phpcov version is selected by the `PHPCOV_VERSION` build argument (default `13.2.1`).

### gradle:jdk17-jammy

Contains:

* gradle
* jdk 17
* make
* jq

For details see [gradle:jdk17-jammy](https://hub.docker.com/_/gradle)

### gradle:jdk21-jammy

Contains:

* gradle
* jdk 21
* make
* jq

For details see [gradle:jdk21-jammy](https://hub.docker.com/_/gradle)

## Build

Images are built with `docker buildx`:

```bash
docker buildx build -f Dockerfile.php8.4 -t miranovy/php:8.4 .
docker buildx build -f Dockerfile.php8.4-node24 -t miranovy/php:8.4-node24 .
docker buildx build -f Dockerfile.php8.4-node26 -t miranovy/php:8.4-node26 .
```

The phpcov images are based on `miranovy/php:8.4`, so build that image first:

```bash
docker buildx build -f Dockerfile.php8.4-phpcov -t miranovy/php:8.4-phpcov11.0.3 --build-arg PHPCOV_VERSION=11.0.3 .
docker buildx build -f Dockerfile.php8.4-phpcov -t miranovy/php:8.4-phpcov13 --build-arg PHPCOV_VERSION=13.2.1 .
```

Gradle images:

```bash
docker buildx build -f Dockerfile.gradle17-jammy -t miranovy/gradle:jdk17-jammy .
docker buildx build -f Dockerfile.gradle21-jammy -t miranovy/gradle:jdk21-jammy .
```
