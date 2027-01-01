const { defineConfig, globalIgnores } = require('eslint/config');
const lwcRecommended = require('@salesforce/eslint-config-lwc/recommended');

module.exports = defineConfig([
	// Replaces .eslintignore: lint only the JavaScript files in LWC and Aura bundles
	globalIgnores(['**/.sfdx/**']),
	{
		files: ['**/lwc/**/*.js'],
		extends: [lwcRecommended]
	}
]);
