FROM mongo:6.0.11

WORKDIR /migration/adapt-migration-example

# Install git and clone the migration data

# Copy dump and files to the migration container
COPY ./dump /migration/dump
COPY ./data/ /migration/data
COPY ./framework/ /migration/framework
COPY ./migrate.sh /migration/migrate.sh

RUN chmod +x /migration/migrate.sh


CMD ["/migration/migrate.sh"]