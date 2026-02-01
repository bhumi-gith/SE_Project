#!/bin/bash
# SonarCloud Analysis Script for Apache Roller
# This script runs SonarCloud analysis on the Apache Roller project

echo "======================================"
echo "SonarCloud Analysis for Apache Roller"
echo "======================================"
echo ""

# Check if required parameters are provided
if [ -z "$SONAR_TOKEN" ]; then
    echo "❌ ERROR: SONAR_TOKEN environment variable is not set"
    echo ""
    echo "Please follow these steps:"
    echo "1. Go to https://sonarcloud.io and sign in with GitHub"
    echo "2. Create a new project or select existing project"
    echo "3. Go to Account → Security → Generate Tokens"
    echo "4. Generate a token named 'apache-roller-analysis'"
    echo "5. Export the token: export SONAR_TOKEN='your-token-here'"
    echo ""
    exit 1
fi

if [ -z "$SONAR_PROJECT_KEY" ]; then
    echo "⚠️  WARNING: SONAR_PROJECT_KEY not set, using default"
    SONAR_PROJECT_KEY="your-org_apache-roller"
    echo "   Using: $SONAR_PROJECT_KEY"
fi

if [ -z "$SONAR_ORGANIZATION" ]; then
    echo "⚠️  WARNING: SONAR_ORGANIZATION not set, using default"
    SONAR_ORGANIZATION="your-org"
    echo "   Using: $SONAR_ORGANIZATION"
fi

echo ""
echo "Configuration:"
echo "  Project Key: $SONAR_PROJECT_KEY"
echo "  Organization: $SONAR_ORGANIZATION"
echo "  Host: https://sonarcloud.io"
echo ""
echo "Starting analysis..."
echo ""

# Run SonarCloud analysis
mvn sonar:sonar \
  -Dsonar.projectKey="$SONAR_PROJECT_KEY" \
  -Dsonar.organization="$SONAR_ORGANIZATION" \
  -Dsonar.host.url=https://sonarcloud.io \
  -Dsonar.token="$SONAR_TOKEN"

# Check if analysis was successful
if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Analysis completed successfully!"
    echo ""
    echo "View results at:"
    echo "https://sonarcloud.io/project/overview?id=$SONAR_PROJECT_KEY"
    echo ""
    echo "Next steps:"
    echo "1. Go to SonarCloud and review the results"
    echo "2. Take screenshots of:"
    echo "   - Dashboard overview"
    echo "   - Code smells list"
    echo "   - Metrics dashboard"
    echo "   - Individual smell details"
    echo "3. Save screenshots to docs/task2_screenshots/"
else
    echo ""
    echo "❌ Analysis failed!"
    echo "Please check the error messages above."
    exit 1
fi
