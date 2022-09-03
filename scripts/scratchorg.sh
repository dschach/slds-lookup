# UNMANAGED for use with scratch org

# Install script
echo "Cleaning previous scratch org..."
sfdx force:org:delete -p -u SldsLookup

echo "Creating new scratch org"
sfdx force:org:create --definitionfile config/project-scratch-def.json --setalias SldsLookup --nonamespace --setdefaultusername --noancestors --durationdays 21

# For use with blank scratch org
echo "Deploying metadata"
sfdx force:source:push
#sfdx force:source:deploy -p force-app --tracksource

# To install sample action plan template
#echo "Loading sample data"
#sfdx force:apex:execute -f ./data/sample-data.apex

echo "opening org"
sfdx force:org:open