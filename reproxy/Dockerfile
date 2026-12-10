# Pimous Servers (Organization, Scripts and Docker files)
# Copyright &copy; 2026 - Pimous Dev. (https://www.pimous.dev/)
#
# These programs are free software: you can redistribute them and/or modify them
# under the terms of the GNU Lesser General Public License, version 3, as
# published by the Free Software Foundation.
#
# The latter are distributed in the hope that they will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
# FOR A PARTICULAR PURPOSE. See the GNU Lesser General Public License for more
# details.
#
# No copy of the license is bundled with the script. Please see
# https://www.gnu.org/licenses/.

FROM caddy:2.11.2-builder-alpine AS builder

RUN xcaddy build \
	--with github.com/caddy-dns/infomaniak

FROM caddy:2.11.2-alpine

ENV CYUSER=caddy
ENV CYCONFIG=/etc/caddy
ENV CYROOT=/usr/share/caddy

COPY --from=builder /usr/bin/caddy /usr/bin/caddy

# Unprivileged user
RUN	addgroup -S $CYUSER
RUN adduser -S -G $CYUSER -h $CYROOT $CYUSER

RUN chown -R $CYUSER:$CYUSER $XDG_CONFIG_HOME $XDG_DATA_HOME $CYROOT

USER $CYUSER

CMD ["caddy", "run", "--config", "/caddyFile"]