# UNMANAGED for use with developer edition or playground

# For use with developer edition or playground
echo "Pushing source..."
sfdx force:source:deploy -p force-app --tracksource

# To install additional sample Accounts/Contacts
# sfdx force:data:tree:import -p ./data/action-plan-data-plan.json

# To install sample action plan template
echo "Adding sample data"
sfdx force:apex:execute -f ./data/sample-data.apex

# To install sample Flow and other metadata
echo "deploying sample metadata"
sfdx force:source:deploy -p force-app --tracksource

echo "opening org..."
sfdx force:org:open