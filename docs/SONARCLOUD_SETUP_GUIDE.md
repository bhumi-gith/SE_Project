# SonarCloud Setup Guide for Apache Roller

## Step-by-Step Instructions

### Step 1: Sign Up for SonarCloud

1. **Go to SonarCloud**: Open https://sonarcloud.io in your browser
2. **Click "Log in"** or **"Try now"** button
3. **Sign in with GitHub**: Click the GitHub button to authenticate
4. **Authorize SonarCloud**: Grant SonarCloud access to your GitHub repositories

---

### Step 2: Create a New Project

1. Once logged in, click **"Analyze new project"** or **"+"** button
2. **Select your repository**:
   - If you forked Apache Roller, select your fork
   - If you're analyzing the original, you'll need to import it
3. **Set up the project**:
   - Organization: Choose or create an organization
   - Project Key: Will be auto-generated (e.g., `your-username_project-1-team-28`)

---

### Step 3: Generate Authentication Token

1. Click on your **profile icon** (top right)
2. Go to **My Account** → **Security** tab
3. Under **Generate Tokens**:
   - Token Name: `apache-roller-analysis`
   - Type: User Token
   - Expiration: 30 days (or as needed)
4. Click **Generate**
5. **COPY THE TOKEN** - you won't see it again!

---

### Step 4: Configure Maven Analysis

Once you have your token, run these commands:

```bash
# Navigate to your project
cd /Users/bhumkamehndiratta/Desktop/project-1-team-28

# Build the project first (skip tests for faster build)
mvn clean install -DskipTests

# Run SonarCloud analysis
# Replace the placeholders with your actual values:
mvn sonar:sonar \
  -Dsonar.projectKey=YOUR_PROJECT_KEY \
  -Dsonar.organization=YOUR_ORGANIZATION \
  -Dsonar.host.url=https://sonarcloud.io \
  -Dsonar.token=YOUR_TOKEN_HERE
```

**Example with actual values:**
```bash
mvn sonar:sonar \
  -Dsonar.projectKey=bhumkamehndiratta_project-1-team-28 \
  -Dsonar.organization=bhumkamehndiratta \
  -Dsonar.host.url=https://sonarcloud.io \
  -Dsonar.token=sqp_1234567890abcdef
```

---

### Step 5: View Results

1. The analysis will take 5-15 minutes depending on project size
2. Once complete, go to https://sonarcloud.io/projects
3. Click on your **Apache Roller** project
4. Explore the tabs:
   - **Overview**: Overall quality gate status
   - **Issues**: All detected code smells, bugs, vulnerabilities
   - **Measures**: Detailed metrics (Complexity, Duplications, etc.)
   - **Code**: Browse code with inline annotations

---

### Step 6: Capture Screenshots for Your Report

Take screenshots of the following:

1. **Dashboard Overview** (`sonarcloud_dashboard.png`)
   - Shows overall project health, quality gate status
   
2. **Issues - Code Smells** (`sonarcloud_code_smells.png`)
   - Filter by Type: Code Smell
   - Sort by Severity: Critical/Major
   
3. **Specific Design Smells** (one screenshot per smell):
   - `sonarcloud_god_class.png` - Classes with too many responsibilities
   - `sonarcloud_long_method.png` - Methods with high complexity
   - `sonarcloud_tight_coupling.png` - Classes with too many dependencies
   
4. **Metrics Dashboard** (`sonarcloud_metrics.png`)
   - Go to Measures tab
   - Show Complexity, Duplications, Coverage metrics

5. **Individual Class Analysis** (`sonarcloud_class_details.png`)
   - Click on a specific class (e.g., `WebloggerImpl.java`)
   - Show inline code smell annotations

---

## Troubleshooting

### Issue: "mvn: command not found"
**Solution**: Install Maven first
```bash
brew install maven
```

### Issue: "Build failed"
**Solution**: Make sure you have Java 11 installed
```bash
java -version  # Should show Java 11 or higher
```

### Issue: "Authentication failed"
**Solution**: 
- Verify your token is correct
- Make sure you copied the entire token (no spaces)
- Generate a new token if needed

### Issue: "Project not found on SonarCloud"
**Solution**:
- Double-check your project key and organization name
- Make sure they match exactly what's shown in SonarCloud UI

---

## What to Look For in Results

### For Task 2A (Design Smells):

Look for these SonarQube rules that indicate design problems:

1. **God Class**:
   - "Classes should not have too many methods"
   - "Classes should not have too many fields"
   - Rule: `java:S1448`, `java:S1820`

2. **Long Method**:
   - "Methods should not be too complex"
   - "Cognitive Complexity should be low"
   - Rule: `java:S3776`, `java:S1541`

3. **Tight Coupling**:
   - "Classes should not have too many dependencies"
   - "Avoid too many parameters"
   - Rule: `java:S107`, `java:S1200`

4. **Feature Envy**:
   - "Methods should not have too many lines"
   - Look for methods accessing other classes' data
   - Rule: `java:S138`

### For Task 2B (Code Metrics):

Navigate to **Measures** tab and collect:

1. **Complexity**:
   - Cyclomatic Complexity
   - Cognitive Complexity
   
2. **Size**:
   - Lines of Code (LOC)
   - Number of Classes
   - Number of Methods
   
3. **Duplications**:
   - Duplicated Lines (%)
   - Duplicated Blocks

4. **Maintainability**:
   - Technical Debt
   - Code Smells count

---

## Next Steps After Analysis

1. ✅ Save all screenshots to `docs/task2_screenshots/`
2. ✅ Update `docs/smells_analysis.md` with actual data
3. ✅ Map SonarQube code smells to design-level violations
4. ✅ Use UML diagrams from Task 1 to justify design smells
5. ✅ Document metrics with implications for refactoring

---

## Useful Links

- SonarCloud Dashboard: https://sonarcloud.io
- SonarQube Java Rules: https://rules.sonarsource.com/java
- Maven SonarQube Plugin: https://docs.sonarqube.org/latest/analysis/scan/sonarscanner-for-maven/
