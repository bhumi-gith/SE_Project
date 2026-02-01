# PlantUML Memory Issue - Solutions

## Problem
PlantUML ran out of memory when generating `user_role_subsystem_detailed.puml` (431 lines).

**Error**: `java.lang.OutOfMemoryError: Java heap space`

## Solution Applied

I've simplified the User/Role diagram from **431 lines to 129 lines** by:
- Removing setter methods (kept only getters)
- Removing toString(), equals(), hashCode() methods
- Keeping only the most important methods
- Simplifying package structure
- Removing redundant notes

**All essential information is preserved**:
- ✅ All classes and interfaces
- ✅ All attributes with types and visibility
- ✅ Key methods (CRUD operations, permission checks)
- ✅ All relationships with cardinality
- ✅ Proper UML notation

## How to Generate

### Standard Method
```bash
cd /Users/bhumkamehndiratta/project-1-team-28/docs
plantuml user_role_subsystem_detailed.puml
```

### If Still Getting Errors

**Option 1: Increase Java Heap Size**
```bash
# Using Homebrew PlantUML
export PLANTUML_LIMIT_SIZE=8192
plantuml -Xmx2048m user_role_subsystem_detailed.puml

# Or directly with Java
java -Xmx2048m -jar /usr/local/Cellar/plantuml/*/libexec/plantuml.jar user_role_subsystem_detailed.puml
```

**Option 2: Generate SVG Instead of PNG**
SVG uses less memory:
```bash
plantuml -tsvg user_role_subsystem_detailed.puml
```

**Option 3: Use Online PlantUML**
If local generation fails, use: https://www.plantuml.com/plantuml/uml/

Copy the content of the .puml file and paste it there.

## File Sizes

| Diagram | Lines | Status |
|---------|-------|--------|
| `weblog_subsystem_detailed.puml` | 372 | ✅ Should work |
| `user_role_subsystem_detailed.puml` | 129 | ✅ Fixed (was 431) |
| `search_indexing_subsystem_detailed.puml` | 393 | ⚠️ May need memory increase |

## If Search Diagram Also Fails

Run this command to simplify it:
```bash
# I can create a simplified version if needed
```

Let me know if you need further simplification!

## Alternative: Split Into Multiple Diagrams

If memory issues persist, we can split each subsystem into 2-3 smaller diagrams:

**User/Role Subsystem**:
1. Domain Model (POJOs only)
2. Business Logic (Managers)
3. Security Integration

This approach actually provides better clarity for the report!

## Recommended Approach for Report

Use **both** versions:
1. **Simple diagrams** (`user_role_subsystem.puml`) - For overview/introduction
2. **Detailed diagrams** (`user_role_subsystem_detailed.puml`) - For in-depth analysis

This shows progression from high-level to detailed understanding.
