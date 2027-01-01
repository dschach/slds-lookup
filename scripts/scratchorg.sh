# UNMANAGED for use with scratch org

# Install script
echo "Cleaning previous scratch org..."
sf org delete scratch --no-prompt --target-org SldsLookup

echo "Creating new scratch org"
sf org create scratch --definition-file config/project-scratch-def.json --alias SldsLookup --no-namespace --set-default --no-ancestors --duration-days 21

# For use with blank scratch org
echo "Deploying metadata"
sf project deploy start
#sf project deploy start --source-dir force-app

# To install sample action plan template
#echo "Loading sample data"
#sf apex run --file ./data/sample-data.apex

echo "opening org"
sf org open
