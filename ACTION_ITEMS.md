# 🚨 CRITICAL ACTION ITEMS - DO BEFORE SUBMISSION

**Team 28 - Apache Roller Refactoring Project**  
**Generated**: January 31, 2026

---

## ⭐ MUST DO (Grade-Critical)

### 1. Create GitHub Issues (HIGHEST PRIORITY)
**Why**: Project spec says "Your grade depends on this documented roadmap"

**Action**:
```bash
# Go to: https://github.com/YOUR_REPO/issues
# Create 6 issues for the design smells identified:
```

1. **Issue #1**: Fix God Class smell in `WebloggerImpl.java`
2. **Issue #2**: Fix Long Method smell in `JPAWeblogManagerImpl.removeWeblogContents`
3. **Issue #3**: Fix Hidden Dependencies in `Weblog.java`
4. **Issue #4**: Fix Feature Envy in `JPAWeblogManagerImpl`
5. **Issue #5**: Remove Hardcoded Magic Strings from JPQL queries
6. **Issue #6**: Reduce Tight Coupling in `WebloggerImpl` constructor

**Then**: Link your commits to these issues using `Fixes #2` in commit messages

---

### 2. Run SonarQube Analysis
**Why**: Currently using simulated data, need real tool output

**Action**:
```bash
# Start SonarQube
docker run -d --name sonarqube -p 9000:9000 sonarqube:latest

# Wait 2-3 minutes for startup, then login at http://localhost:9000
# Default credentials: admin/admin

# Run analysis
cd /Users/bhumkamehndiratta/project-1-team-28
mvn clean verify sonar:sonar \
  -Dsonar.projectKey=apache-roller \
  -Dsonar.host.url=http://localhost:9000 \
  -Dsonar.login=admin \
  -Dsonar.password=admin

# Take screenshots of:
# - Overall quality gate
# - Code smells page
# - Metrics dashboard
```

**Save screenshots to**: `docs/screenshots/sonarqube_*.png`

---

### 3. Capture LLM Interaction Screenshots
**Why**: Project spec requires "screenshots of your prompts and the generated responses"

**Action**:
- For EVERY LLM interaction you did, capture:
  - The full prompt
  - The full response
  - Any manual modifications you made
- Save to: `docs/screenshots/llm_*.png`
- Add a section in your PDF report showing these

---

### 4. Generate UML Diagram Images
**Why**: Need PNG images for the PDF report

**Action**:
```bash
# Install PlantUML if not already installed
brew install plantuml

# Generate all diagrams
cd /Users/bhumkamehndiratta/project-1-team-28/docs
plantuml weblog_subsystem.puml
plantuml user_role_subsystem.puml
plantuml search_indexing_subsystem.puml

# This will create/update:
# - weblog_subsystem.png
# - user_role_subsystem.png
# - search_indexing_subsystem.png
```

**Note**: You already have some PNG files, but regenerate to ensure they match the .puml sources

---

### 5. Run Tests
**Why**: Verify refactoring didn't break anything

**Action**:
```bash
cd /Users/bhumkamehndiratta/project-1-team-28
mvn clean test

# Take screenshot of test results
# Save to: docs/screenshots/test_results.png
```

---

### 6. Create Final PDF Report
**Why**: Required deliverable

**Action**:
- Compile all documentation into `docs/project1_28.pdf`
- Include all sections as per project spec (see COMPLETE_PROJECT_GUIDE.md)
- Add team member contributions at the end
- Include all screenshots

**Structure**:
1. Cover page
2. Task 1: Architectural Mapping (with UML diagrams)
3. Task 2: Smells and Metrics (with tool screenshots)
4. Task 3: Refactoring (with GitHub issues, code snippets)
5. Task 4: Agentic Refactoring (with prompts)
6. Task 5: Comparative Analysis
7. Bonus: Benchmarking (with LLM screenshots)
8. Team Contributions

---

## 📋 SHOULD DO (Recommended)

### 7. Expand Agentic Refactoring to 3-4 Files
**Current**: Only `Weblog.java` documented  
**Needed**: 3-4 files total

**Suggested files**:
- `WebloggerImpl.java` (God Class)
- `JPAUserManagerImpl.java` (similar patterns)
- `LuceneIndexManager.java` (search subsystem)

**Action**: Use Antigravity to analyze each file and document in `docs/agentic_refactoring.md`

---

### 8. Test Automated Pipeline
**Action**:
```bash
export OPENAI_API_KEY="your-key-here"
cd /Users/bhumkamehndiratta/project-1-team-28
python3 scripts/refactoring_pipeline.py
```

---

### 9. Add Empirical Data to Comparative Analysis
**What to add**:
- Time taken for each approach
- Number of iterations needed
- Lines of code changed
- Bugs found/fixed

---

## ✅ ALREADY DONE

- ✅ Architectural mapping for 3 subsystems
- ✅ PlantUML source files created for all 3 subsystems
- ✅ 6 design smells identified
- ✅ 6 code metrics analyzed
- ✅ Manual refactoring of `JPAWeblogManagerImpl.java` completed
- ✅ Automated pipeline script created
- ✅ Agentic refactoring documented (1 file)
- ✅ Comparative analysis completed
- ✅ Bonus benchmarking completed
- ✅ Comprehensive project guide created

---

## 📅 Timeline

**Today (Jan 31)**:
- [ ] Create GitHub Issues
- [ ] Run SonarQube
- [ ] Generate UML images
- [ ] Run tests

**This Weekend (Feb 1-2)**:
- [ ] Capture LLM screenshots
- [ ] Expand agentic refactoring to 3-4 files
- [ ] Test automated pipeline
- [ ] Add empirical data

**Before Soft Deadline (Feb 10)**:
- [ ] Create PDF report
- [ ] Final review
- [ ] Submit to GitHub

---

## 🎯 Quick Win Checklist

**30 Minutes**:
- [ ] Create 6 GitHub Issues
- [ ] Run `mvn test` and screenshot results
- [ ] Generate UML images with PlantUML

**2 Hours**:
- [ ] Run SonarQube analysis
- [ ] Capture all screenshots
- [ ] Update docs with real data

**1 Day**:
- [ ] Expand agentic refactoring
- [ ] Create PDF report
- [ ] Final testing

---

## 📞 Need Help?

See `COMPLETE_PROJECT_GUIDE.md` for detailed instructions on each task.

**Good luck!** 🚀
