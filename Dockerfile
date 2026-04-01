ARG BASE_IMAGE=library/debian:stable-slim

FROM docker.io/${BASE_IMAGE}

RUN <<-EOT sh
	set -eu

	apt-get update
	env DEBIAN_FRONTEND=noninteractive \
		apt-get install -y --no-install-recommends python3-pip python3-psycopg2 \
		-o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold"
	apt-get clean && rm -rf /var/lib/apt/lists/* /var/lib/apt/lists/*

	pip3 install --root-user-action ignore --break-system-packages kolibri
EOT

ENV KOLIBRI_NO_FILE_BASED_LOGGING=true
EXPOSE 8080/tcp

ENTRYPOINT ["kolibri"]
CMD ["start","--no-input","--foreground","--port","8080"]
