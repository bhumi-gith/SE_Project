# LLM vs Manual Analysis - Quick Reference Card

## 📊 At a Glance

```
┌─────────────────────────────────────────────────────────────┐
│  METRIC          │  LLM (GPT-4o)  │  MANUAL  │  WINNER     │
├─────────────────────────────────────────────────────────────┤
│  Time            │  20 min        │  45 min  │  LLM ⚡     │
│  Completeness    │  60%           │  100%    │  MANUAL ✓   │
│  Correctness     │  70%           │  100%    │  MANUAL ✓   │
│  Depth           │  30%           │  90%     │  MANUAL ✓   │
│  Quality Score   │  62/100        │  98/100  │  MANUAL ✓   │
└─────────────────────────────────────────────────────────────┘
```

---

## 🎯 Key Differences

### Classes Identified
- **LLM**: 9 classes (missing 2)
- **Manual**: 11 classes (complete)

### Attributes per Class
- **LLM**: 5-7 average (60% coverage)
- **Manual**: 10-12 average (100% coverage)

### Methods Shown
- **LLM**: 2-5 per class (30-40% of actual)
- **Manual**: 5-15 per class (100% of public methods)

---

## ❌ Critical LLM Errors

### 1. Semantic Error in Relationship
```plantuml
❌ LLM:    RollerUserDetailsService ..|> UserDetails
✅ Manual: RollerUserDetailsService ..> UserDetails : creates
```
**Impact**: Fundamentally wrong - service doesn't implement UserDetails!

### 2. Wrong Relationship Type
```plantuml
❌ LLM:    User "1" o-- "0..*" UserRole
✅ Manual: User "1" -- "0..*" UserRole
```
**Impact**: Used aggregation instead of association

### 3. Missing Attributes
**LLM missed in User class**:
- `activationCode` (critical for user registration)
- `locale` (needed for i18n)
- `timeZone` (needed for date formatting)
- `screenName` (display name)

---

## ✅ What LLM Got Right

1. ✅ Identified all major classes
2. ✅ Correct package structure (4 layers)
3. ✅ Basic CRUD methods
4. ✅ Permission hierarchy (GlobalPermission, WeblogPermission)
5. ✅ Most cardinality correct

---

## 💡 Hybrid Approach (RECOMMENDED)

```
Step 1: LLM Generation (5 min)
   ↓
Step 2: Manual Verification (20 min)
   ↓
Step 3: Refinement (10 min)
   ↓
Result: 35 min, 90/100 quality
```

**Best of both worlds**: Speed + Accuracy

---

## 📈 Detailed Metrics

### Completeness Breakdown

| Element | LLM | Manual | Difference |
|---------|-----|--------|------------|
| Classes | 9/11 (82%) | 11/11 (100%) | -18% |
| Attributes | 42/70 (60%) | 70/70 (100%) | -40% |
| Methods | 35/120 (29%) | 120/120 (100%) | -71% |
| Relationships | 8/12 (67%) | 12/12 (100%) | -33% |

### Correctness Breakdown

| Aspect | LLM | Manual |
|--------|-----|--------|
| Relationship Types | 6/8 correct (75%) | 12/12 correct (100%) |
| Cardinality | 7/8 correct (88%) | 12/12 correct (100%) |
| UML Semantics | 6/8 correct (75%) | 12/12 correct (100%) |
| Visibility Markers | 0/70 shown (0%) | 70/70 shown (100%) |

---

## 🎓 Lessons Learned

### When to Use LLM
✅ Initial exploration of unfamiliar code  
✅ Quick prototyping  
✅ First draft for review  
✅ Learning basic structure  

### When to Use Manual
✅ Final deliverables  
✅ Critical systems  
✅ Academic/professional work  
✅ Deep understanding needed  

### When LLMs Fail
❌ Semantic correctness (implements vs uses)  
❌ Completeness (miss 30-40% of details)  
❌ Architectural insight (design patterns)  
❌ Verification (don't cross-check)  

---

## 📝 Specific Examples

### Example 1: User Class Attributes

**LLM Version** (7 attributes):
```java
- id, userName, password, emailAddress
- fullName, enabled, dateCreated
```

**Manual Version** (12 attributes):
```java
- id, userName, password, emailAddress
- fullName, enabled, dateCreated
- screenName, locale, timeZone      ← Missing in LLM
- openIdUrl, activationCode         ← Missing in LLM
```

### Example 2: UserManager Methods

**LLM Version** (9 methods):
```java
+ getUser, getUserByUserName, addUser, saveUser, removeUser
+ grantRole, revokeRole
+ grantWeblogPermission, revokeWeblogPermission
```

**Manual Version** (24 methods):
```java
All 9 from LLM, PLUS:
+ getUserByActivationCode           ← Missing in LLM
+ getUsers, getUserCount            ← Missing in LLM
+ getUserRoles, getRole             ← Missing in LLM
+ grantWeblogPermissionPending      ← Missing in LLM
+ confirmWeblogPermission           ← Missing in LLM
+ getWeblogPermission               ← Missing in LLM
+ getWeblogPermissions (2 variants) ← Missing in LLM
+ getPendingWeblogPermissions       ← Missing in LLM
+ getAllWeblogPermissions           ← Missing in LLM
+ checkPermission                   ← Missing in LLM
+ release                           ← Missing in LLM
```

---

## 🏆 Conclusion

**LLMs are excellent assistants but poor substitutes**

| Capability | LLM | Human |
|------------|-----|-------|
| Speed | ⭐⭐⭐⭐⭐ | ⭐⭐ |
| Completeness | ⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| Correctness | ⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| Depth | ⭐⭐ | ⭐⭐⭐⭐⭐ |
| Verification | ⭐ | ⭐⭐⭐⭐⭐ |

**Recommendation**: Use both! LLM for speed, Human for quality.

---

**Files**:
- LLM Output: `LLM-Generated UML.puml` (125 lines)
- Manual Output: `user_role_subsystem_detailed.puml` (129 lines)
- Full Analysis: `llm_vs_manual_analysis.md`

**Date**: February 1, 2026 | **Team**: 28
