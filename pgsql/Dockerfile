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

FROM postgres:18.3-alpine3.23

ENV PGUSER=postgres
ENV PGHOME=/var/lib/postgresql
ENV ENTRYPOINT_DIR=/docker-entrypoint-initdb.d

COPY --chown=$PGUSER:$PGUSER --chmod=0600 *.key $PGHOME

COPY *.sql $ENTRYPOINT_DIR

CMD ["postgres", \
	"-c", "config_file=/config", \
	"-c", "hba_file=/hba" \
]