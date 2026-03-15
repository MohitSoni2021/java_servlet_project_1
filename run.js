const { execSync } = require('child_process');

const commands = [
	'mvn clean package',
	'tomcat clean',
	'tomcat deploy',
];

for (const command of commands) {
	console.log(`\nRunning: ${command}`);
	execSync(command, { stdio: 'inherit' });
}

console.log('\nAll commands executed successfully.');
