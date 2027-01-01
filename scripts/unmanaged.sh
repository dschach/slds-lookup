# UNMANAGED for use with developer edition or playground

# For use with developer edition or playground
echo "Pushing source..."
sf project deploy start --source-dir force-app

# To install sample action plan template
echo "Adding sample data"
sf apex run --file ./data/sample-data.apex

# To install sample Flow and other metadata
echo "deploying sample metadata"
sf project deploy start --source-dir force-app

echo "opening org..."
sf org open
