# Detailed UML Diagrams - Task 1

This directory contains comprehensive PlantUML diagrams for all three subsystems of Apache Roller, created with complete attributes, methods, visibility markers, cardinality, and relationships.

## 📁 Files Overview

### 1. Weblog and Content Subsystem
**File**: `weblog_subsystem_detailed.puml`

**Classes Included** (13 total):
- **POJOs**: `Weblog`, `WeblogEntry`, `WeblogEntryComment`, `WeblogCategory`, `WeblogEntryTag`
- **Enums**: `PubStatus`, `CommentStatus`
- **Managers**: `WeblogManager` (interface), `JPAWeblogManagerImpl`
- **Managers**: `WeblogEntryManager` (interface), `JPAWeblogEntryManagerImpl`
- **Persistence**: `JPAPersistenceStrategy`

**Key Features**:
- ✅ All private attributes with types
- ✅ All public methods with parameters and return types
- ✅ Visibility markers (-, +, #)
- ✅ Cardinality on all relationships (1, 0..*, etc.)
- ✅ Relationship types: composition (*--), association (--), dependency (..), implementation (<|..)
- ✅ Notes explaining refactoring and design decisions

**Relationships**:
- Weblog contains 0..* WeblogEntry (composition)
- WeblogEntry has 0..* WeblogEntryComment (composition)
- WeblogEntry categorized by 1 WeblogCategory (association)
- Managers implement interfaces
- Implementations use JPAPersistenceStrategy

---

### 2. User and Role Management Subsystem
**File**: `user_role_subsystem_detailed.puml`

**Classes Included** (11 total):
- **POJOs**: `User`, `UserRole`, `WeblogPermission`, `GlobalPermission`, `Weblog` (reference)
- **Managers**: `UserManager` (interface), `JPAUserManagerImpl`
- **Security**: `RollerUserDetailsService`, `UserDetails` (interface), `Permission` (interface)
- **Persistence**: `JPAPersistenceStrategy`

**Key Features**:
- ✅ Complete user authentication and authorization model
- ✅ Both global and weblog-specific permissions
- ✅ Spring Security integration
- ✅ Password encryption handling
- ✅ Permission checking methods

**Relationships**:
- User has 0..* UserRole (global roles)
- User has 0..* WeblogPermission (weblog-specific permissions)
- WeblogPermission grants access to 1 Weblog
- Permission interface implemented by GlobalPermission and WeblogPermission
- RollerUserDetailsService uses UserManager to load users

---

### 3. Search and Indexing Subsystem
**File**: `search_indexing_subsystem_detailed.puml`

**Classes Included** (24 total):
- **Search API**: `IndexManager` (interface), `SearchResultList`, `SearchResult`
- **Lucene Implementation**: `LuceneIndexManager`, `SearchOperation`
- **Index Operations**: `IndexOperation` (abstract), `AddEntryOperation`, `RemoveEntryOperation`, `ReIndexEntryOperation`, `RebuildWeblogIndexOperation`, `RemoveWeblogIndexOperation`
- **Lucene Core**: `IndexWriter`, `SearcherManager`, `IndexSearcher`, `Analyzer`, `StandardAnalyzer`, `Document`, `Field`, `Term`, `Query`, `TopDocs`
- **Domain**: `WeblogEntry`, `Weblog` (references)

**Key Features**:
- ✅ Complete Apache Lucene integration
- ✅ Asynchronous operation execution using ExecutorService
- ✅ Template Method pattern in IndexOperation
- ✅ Full-text search capabilities
- ✅ Index management lifecycle (initialize, shutdown, rebuild)

**Relationships**:
- LuceneIndexManager implements IndexManager
- IndexOperation has 5 concrete subclasses
- LuceneIndexManager uses IndexWriter, SearcherManager, Analyzer
- Operations work with WeblogEntry and Weblog domain objects
- SearchOperation creates SearchResultList containing SearchResults

---

## 🎨 Diagram Features

All three diagrams include:

1. **Visibility Markers**:
   - `-` for private attributes/methods
   - `+` for public methods
   - `#` for protected members

2. **Cardinality**:
   - `1` - exactly one
   - `0..*` - zero or more
   - `0..1` - zero or one
   - `*` - many

3. **Relationship Types**:
   - `*--` Composition (strong ownership)
   - `--` Association (weak relationship)
   - `..>` Dependency (uses)
   - `<|..` Interface implementation
   - `<|--` Class inheritance

4. **Complete Method Signatures**:
   - Parameter names and types
   - Return types
   - `{abstract}` markers for abstract methods

5. **Annotations**:
   - `<<manages>>` for manager-POJO relationships
   - `<<Rectangle>>` for package grouping
   - Notes explaining design patterns and decisions

---

## 🚀 How to Generate PNG Images

```bash
# Install PlantUML (if not already installed)
brew install plantuml

# Navigate to docs directory
cd /Users/bhumkamehndiratta/project-1-team-28/docs

# Generate all detailed diagrams
plantuml weblog_subsystem_detailed.puml
plantuml user_role_subsystem_detailed.puml
plantuml search_indexing_subsystem_detailed.puml

# This will create:
# - weblog_subsystem_detailed.png
# - user_role_subsystem_detailed.png
# - search_indexing_subsystem_detailed.png
```

---

## 📊 Comparison with Simple Diagrams

| Aspect | Simple Diagrams | Detailed Diagrams |
|--------|----------------|-------------------|
| Attributes | Basic (id, name) | Complete (all fields with types) |
| Methods | Key methods only | All public methods with signatures |
| Visibility | Not shown | All markers (-, +, #) |
| Cardinality | Basic | Precise (1, 0..*, etc.) |
| Relationships | High-level | Complete with types |
| Classes | Core classes | All related classes |
| Notes | Minimal | Design patterns explained |

---

## 📝 Usage in Report

For your PDF report (`docs/project1_28.pdf`), you should:

1. **Include both versions**:
   - Simple diagrams for overview/introduction
   - Detailed diagrams for in-depth analysis

2. **Reference in text**:
   ```markdown
   Figure 1: High-level Weblog Subsystem Architecture
   (See weblog_subsystem.puml)
   
   Figure 2: Detailed Weblog Subsystem Class Diagram
   (See weblog_subsystem_detailed.puml)
   ```

3. **Explain key relationships**:
   - Point out the composition relationships
   - Highlight the Manager pattern
   - Explain the persistence strategy

---

## 🎯 Key Insights from Diagrams

### Weblog/Content Subsystem
- **Pattern**: Manager pattern separates POJOs from business logic
- **Refactoring**: `JPAWeblogManagerImpl.removeWeblogContents()` now uses 9 helper methods
- **Complexity**: High due to many relationships (entries, comments, categories, tags)

### User/Role Management
- **Pattern**: Dual permission model (Global + Weblog-specific)
- **Security**: Tight integration with Spring Security
- **Flexibility**: Supports both traditional and OpenID authentication

### Search/Indexing
- **Pattern**: Template Method in `IndexOperation`
- **Async**: All operations execute in background via `ExecutorService`
- **Scalability**: Uses Lucene's `SearcherManager` for efficient concurrent searches

---

## ✅ Checklist for Task 1

- [x] Identified relevant classes for all 3 subsystems
- [x] Documented functionality of each class
- [x] Created PlantUML diagrams with:
  - [x] All attributes with types
  - [x] All methods with signatures
  - [x] Visibility markers
  - [x] Cardinality on relationships
  - [x] Proper relationship types
- [x] Added observations and design comments
- [ ] Generate PNG images (run `plantuml *.puml`)
- [ ] Add to PDF report
- [ ] Complete LLM vs Manual analysis section

---

**Created**: January 31, 2026  
**Tool**: PlantUML  
**Total Classes**: 48 across all three subsystems
