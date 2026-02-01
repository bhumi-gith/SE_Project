# SonarCloud Analysis - Command Reference

## Quick Commands

### Set Your Credentials
```bash
# Replace with YOUR actual values from SonarCloud
export SONAR_TOKEN="your-token-here"
export SONAR_PROJECT_KEY="your-username_project-1-team-28"
export SONAR_ORGANIZATION="your-username"
```

### Run Analysis
```bash
cd /Users/bhumkamehndiratta/Desktop/project-1-team-28
./scripts/run_sonarcloud.sh
```

### Alternative: Direct Maven Command
```bash
mvn sonar:sonar \
  -Dsonar.projectKey="$SONAR_PROJECT_KEY" \
  -Dsonar.organization="$SONAR_ORGANIZATION" \
  -Dsonar.host.url=https://sonarcloud.io \
  -Dsonar.token="$SONAR_TOKEN"
```

---

## Where to Find Your Values

### SONAR_TOKEN
1. Go to https://sonarcloud.io
2. Click profile icon → My Account → Security
3. Generate Tokens → Create token
4. Copy the generated token

### SONAR_PROJECT_KEY
- Format: `organization_repository-name`
- Example: `bhumkamehndiratta_project-1-team-28`
- Find it in: SonarCloud → Your Project → Project Information

### SONAR_ORGANIZATION
- Usually your GitHub username
- Find it in: SonarCloud → Organization dropdown (top left)

---

## View Results
https://sonarcloud.io/project/overview?id=YOUR_PROJECT_KEY
