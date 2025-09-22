FROM redis:alpine
COPY redis.conf.template /usr/local/etc/redis/redis.conf.template
CMD sh -c 'sed "s/\${REDIS_PASSWORD}/$REDIS_PASSWORD/g" /usr/local/etc/redis/redis.conf.template > /usr/local/etc/redis/redis.conf && redis-server /usr/local/etc/redis/redis.conf'