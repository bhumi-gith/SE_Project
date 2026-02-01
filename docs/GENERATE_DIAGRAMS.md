# How to Generate UML Diagram Images

## Prerequisites

You need PlantUML installed. Choose one method:

### Option 1: Install via Homebrew (Recommended)
```bash
brew install plantuml
```

### Option 2: Download PlantUML JAR
```bash
# Download the latest PlantUML JAR
curl -L https://github.com/plantuml/plantuml/releases/download/v1.2024.7/plantuml-1.2024.7.jar -o ~/plantuml.jar

# Create an alias for convenience
echo 'alias plantuml="java -jar ~/plantuml.jar"' >> ~/.zshrc
source ~/.zshrc
```

---

## Generate All Diagrams

### Method 1: Using PlantUML Command (if installed via Homebrew)

```bash
cd /Users/bhumkamehndiratta/project-1-team-28/docs

# Generate all detailed diagrams
plantuml weblog_subsystem_detailed.puml
plantuml user_role_subsystem_detailed.puml
plantuml search_indexing_subsystem_detailed.puml

# Generate LLM comparison diagram
plantuml "LLM-Generated UML.puml"

# Generate simple diagrams (if they exist)
plantuml weblog_subsystem.puml
plantuml user_role_subsystem.puml
plantuml search_indexing_subsystem.puml
```

### Method 2: Using Java JAR Directly

```bash
cd /Users/bhumkamehndiratta/project-1-team-28/docs

# Generate all diagrams
java -jar ~/plantuml.jar *.puml
```

### Method 3: Generate with Increased Memory (if getting OutOfMemory errors)

```bash
cd /Users/bhumkamehndiratta/project-1-team-28/docs

# Increase heap size to 2GB
java -Xmx2048m -jar ~/plantuml.jar weblog_subsystem_detailed.puml
java -Xmx2048m -jar ~/plantuml.jar user_role_subsystem_detailed.puml
java -Xmx2048m -jar ~/plantuml.jar search_indexing_subsystem_detailed.puml
```

---

## Generate Specific Formats

### PNG (Default)
```bash
plantuml diagram.puml
# Creates: diagram.png
```

### SVG (Vector, Better for Large Diagrams)
```bash
plantuml -tsvg diagram.puml
# Creates: diagram.svg
```

### PDF (For Reports)
```bash
plantuml -tpdf diagram.puml
# Creates: diagram.pdf
```

---

## For LLM vs Manual Comparison

Generate both diagrams side-by-side:

```bash
cd /Users/bhumkamehndiratta/project-1-team-28/docs

# Generate LLM version
plantuml "LLM-Generated UML.puml"
# Creates: LLM-Generated UML.png

# Generate Manual version
plantuml user_role_subsystem_detailed.puml
# Creates: user_role_subsystem_detailed.png
```

Then you can include both images in your report for visual comparison.

---

## Troubleshooting

### Error: "command not found: plantuml"
**Solution**: Install PlantUML using one of the methods above.

### Error: "OutOfMemoryError: Java heap space"
**Solution**: Use increased memory:
```bash
export PLANTUML_LIMIT_SIZE=8192
java -Xmx2048m -jar ~/plantuml.jar diagram.puml
```

Or simplify the diagram by removing some methods/attributes.

### Error: "Cannot find file"
**Solution**: Make sure you're in the correct directory:
```bash
cd /Users/bhumkamehndiratta/project-1-team-28/docs
ls *.puml  # Should list all .puml files
```

---

## Expected Output Files

After running the commands, you should have:

**Detailed Diagrams**:
- `weblog_subsystem_detailed.png` (372 lines → large diagram)
- `user_role_subsystem_detailed.png` (129 lines → medium diagram)
- `search_indexing_subsystem_detailed.png` (393 lines → large diagram)

**LLM Comparison**:
- `LLM-Generated UML.png` (125 lines → small diagram)

**Simple Diagrams** (if they exist):
- `weblog_subsystem.png`
- `user_role_subsystem.png`
- `search_indexing_subsystem.png`

---

## Quick Command (Generate Everything)

```bash
#!/bin/bash
cd /Users/bhumkamehndiratta/project-1-team-28/docs

echo "Generating UML diagrams..."

# Check if plantuml is installed
if command -v plantuml &> /dev/null; then
    plantuml *.puml
    echo "✅ All diagrams generated successfully!"
else
    echo "❌ PlantUML not found. Installing via Homebrew..."
    brew install plantuml
    plantuml *.puml
    echo "✅ PlantUML installed and diagrams generated!"
fi

# List generated files
echo ""
echo "Generated files:"
ls -lh *.png *.svg 2>/dev/null || echo "No image files found"
```

Save this as `generate_diagrams.sh` and run:
```bash
chmod +x generate_diagrams.sh
./generate_diagrams.sh
```

---

## Online Alternative

If you can't install PlantUML locally, use the online editor:

1. Go to: https://www.plantuml.com/plantuml/uml/
2. Copy the content of your `.puml` file
3. Paste it in the text area
4. Click "Submit"
5. Download the generated PNG/SVG

---

**Note**: For your project report, you'll need PNG or PDF versions of all diagrams. Make sure to generate them before creating the final PDF report!
