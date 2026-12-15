FROM lscr.io/linuxserver/webtop:alpine-icewm

# Extra apps live in packages.txt (one apk package per line, # for comments).
COPY packages.txt /tmp/packages.txt
RUN apk add --no-cache $(grep -vE '^\s*(#|$)' /tmp/packages.txt) \
 && rm /tmp/packages.txt
