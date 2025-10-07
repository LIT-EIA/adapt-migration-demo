#!/bin/bash

FLAG_FILE="/app/storage/migration_done.flag"

if [ -f "$FLAG_FILE" ]; then
  echo "✅ Migration already completed. Skipping..."
  exit 0
fi

echo "📦 Restoring MongoDB dump..."
mongorestore --quiet --host mongo --port 27017 /migration/dump

echo "📁 Copying /migration/data to /app/storage/data"
cp -r /migration/data /app/storage/

echo "📁 Copying /migration/framework to /app/storage/framework"
cp -r /migration/framework/68e3f614ba3f6e060810da92 /app/storage/temp/

echo "✅ Migration complete."

# Write flag to indicate migration has been run
touch "$FLAG_FILE"

exit 0
