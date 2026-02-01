# Quick Start: SonarCloud Analysis for Task 2

## 🚀 Fast Track (5 Minutes)

### Step 1: Sign In to SonarCloud (1 min)

1. **Open your browser** and go to: https://sonarcloud.io
2. **Click "Log in"** (top right)
3. **Choose GitHub** as your authentication method
4. **Authorize SonarCloud** when prompted

---

### Step 2: Import Your Project (1 min)

1. After logging in, click **"+"** or **"Analyze new project"**
2. **Select your repository**: `project-1-team-28` (or your fork of Apache Roller)
3. Click **"Set Up"**
4. SonarCloud will auto-detect it's a Maven project

---

### Step 3: Get Your Token (1 min)

1. Click your **profile icon** (top right)
2. Go to **My Account** → **Security** tab
3. Under **Generate Tokens**:
   - Name: `apache-roller-analysis`
   - Type: User Token
   - Expiration: 30 days
4. Click **Generate**
5. **COPY THE TOKEN** immediately (you won't see it again!)

---

### Step 4: Run Analysis (2 min)

Open your terminal and run:

```bash
cd /Users/bhumkamehndiratta/Desktop/project-1-team-28

# Replace these with YOUR actual values from SonarCloud:
export SONAR_TOKEN="paste-your-token-here"
export SONAR_PROJECT_KEY="your-username_project-1-team-28"
export SONAR_ORGANIZATION="your-username"

# Run the analysis
./scripts/run_sonarcloud.sh
```

**Example with actual values:**
```bash
export SONAR_TOKEN="sqp_a1b2c3d4e5f6g7h8i9j0"
export SONAR_PROJECT_KEY="bhumkamehndiratta_project-1-team-28"
export SONAR_ORGANIZATION="bhumkamehndiratta"

./scripts/run_sonarcloud.sh
```

---

### Step 5: View Results

1. Wait for analysis to complete (5-10 minutes)
2. Go to: https://sonarcloud.io/projects
3. Click on your **Apache Roller** project
4. Explore the results!

---

## 📸 Screenshots to Capture for Your Report

Once analysis completes, capture these screenshots and save to `docs/task2_screenshots/`:

### Required Screenshots:

1. **`01_dashboard_overview.png`**
   - Go to: Project Overview tab
   - Shows: Quality Gate status, overall metrics

2. **`02_code_smells_list.png`**
   - Go to: Issues tab
   - Filter: Type = Code Smell
   - Sort by: Severity (Critical/Major first)

3. **`03_god_class_evidence.png`**
   - Search for: `WebloggerImpl.java`
   - Show: Issues related to "too many methods" or "too many dependencies"

4. **`04_long_method_evidence.png`**
   - Search for: `JPAWeblogManagerImpl.java`
   - Show: Complexity issues in `removeWeblogContents` method

5. **`05_metrics_dashboard.png`**
   - Go to: Measures tab
   - Show: Complexity, Duplications, Size metrics

6. **`06_complexity_details.png`**
   - Go to: Measures → Complexity
   - Show: Classes/methods with highest complexity

---

## 🔍 What to Look For (Task 2A - Design Smells)

### 1. God Class
**SonarQube Rules:**
- `java:S1448` - "Classes should not have too many methods"
- `java:S1820` - "Classes should not have too many fields"

**Where to find:**
- Look for `WebloggerImpl.java` in Issues
- Check CBO (Coupling Between Objects) metric

### 2. Long Method
**SonarQube Rules:**
- `java:S3776` - "Cognitive Complexity of methods should not be too high"
- `java:S1541` - "Methods should not be too complex"

**Where to find:**
- Look for `JPAWeblogManagerImpl.removeWeblogContents`
- Check Cyclomatic Complexity metric

### 3. Tight Coupling
**SonarQube Rules:**
- `java:S107` - "Methods should not have too many parameters"
- `java:S1200` - "Classes should not be coupled to too many other classes"

**Where to find:**
- Look for constructor with 19 parameters in `WebloggerImpl`

### 4. Feature Envy
**SonarQube Rules:**
- `java:S138` - "Methods should not have too many lines"
- Look for methods accessing other classes' data

### 5. Magic Numbers/Strings
**SonarQube Rules:**
- `java:S109` - "Magic numbers should not be used"
- `java:S1192` - "String literals should not be duplicated"

---

## 📊 What to Look For (Task 2B - Code Metrics)

Navigate to **Measures** tab and collect these metrics:

### 1. Complexity Metrics
- **Cyclomatic Complexity**: Decision points in code
- **Cognitive Complexity**: How hard code is to understand

### 2. Size Metrics
- **Lines of Code (LOC)**: Total code size
- **Number of Classes**: Project scale
- **Number of Methods**: Method count per class

### 3. Duplication Metrics
- **Duplicated Lines (%)**: Code reuse issues
- **Duplicated Blocks**: Repeated code sections

### 4. Maintainability Metrics
- **Technical Debt**: Estimated time to fix all issues
- **Code Smells**: Count of maintainability issues

### 5. OOP Metrics (from Measures → Complexity)
- **Complexity per Class**: WMC equivalent
- **Complexity per Method**: Average method complexity

---

## 🎯 Tips for Success

1. **Take screenshots BEFORE closing browser** - You'll need them for the report
2. **Note the exact metric values** - Write them down or screenshot them
3. **Look for patterns** - Multiple smells in the same class indicate design problems
4. **Link to UML diagrams** - Use your Task 1 diagrams to justify design smells
5. **Export data if possible** - SonarCloud allows CSV export of metrics

---

## ⚠️ Troubleshooting

### "Authentication failed"
- Regenerate your token
- Make sure you copied the entire token (no spaces)
- Check that your organization name is correct

### "Project not found"
- Verify project key matches exactly what's in SonarCloud
- Check organization name spelling

### "Build failed"
- The project already built successfully, so this shouldn't happen
- If it does, run `mvn clean install -DskipTests` again

---

## ✅ Success Checklist

- [ ] Logged into SonarCloud with GitHub
- [ ] Created/imported Apache Roller project
- [ ] Generated authentication token
- [ ] Ran `./scripts/run_sonarcloud.sh` successfully
- [ ] Analysis completed without errors
- [ ] Captured all 6 required screenshots
- [ ] Saved screenshots to `docs/task2_screenshots/`
- [ ] Noted down key metrics for documentation

---

## 📝 Next Steps After Analysis

Once you have the SonarCloud results and screenshots:

1. Update `docs/smells_analysis.md` with actual data
2. Map code smells to design-level violations
3. Reference UML diagrams from Task 1
4. Document metrics with implications
5. Prepare for Task 3 (refactoring based on these findings)

---

**Need Help?** See the detailed guide at `docs/SONARCLOUD_SETUP_GUIDE.md`
