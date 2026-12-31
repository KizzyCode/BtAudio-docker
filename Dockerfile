FROM debian:stable-slim

ENV APT_PACKAGES alsa-utils bluez bluez-alsa-utils python3 supervisor
ENV DEBIAN_FRONTEND noninteractive
RUN apt-get update \
    && apt-get upgrade --yes \
    && apt-get install --yes --no-install-recommends ${APT_PACKAGES} \
    && apt-get clean

RUN adduser --system --no-create-home --uid 10000 --ingroup messagebus --shell /usr/sbin/nologin bluealsa
RUN mkdir -p /var/run/dbus \
    && chown messagebus:messagebus /var/run/dbus

RUN /usr/bin/dbus-uuidgen --ensure
COPY files/system-local.conf /etc/dbus-1/system-local.conf
COPY files/supervisord.conf /etc/supervisord.conf
COPY files/main.conf /etc/bluetooth/main.conf
COPY files/start.py /libexec/start.py

CMD ["/usr/bin/python3", "/libexec/start.py"]
