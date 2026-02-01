# Task 3C: Automated Refactoring Pipeline

## Pipeline Overview
The goal is to create a Continuous Integration (CI) pipeline that proactively detects and fixes design smells.

### Methodology
1.  **Trigger**: Scheduled job (Weekly) or on `push` to `main`.
2.  **Detection**: Run static analysis (SonarQube/PMD) to identify classes with violations (e.g., God Class, Long Method).
3.  **Selection**: Filter violations based on severity and feasibility.
4.  **Prompting**: Send the problematic code + smell description to an LLM (OpenAI/Gemini).
5.  **Refactoring**: Receive the refactored code.
6.  **Verification**: compile and run tests on the refactored code.
7.  **Submission**: If tests pass, create a Pull Request.

## Flowchart
```mermaid
graph TD
    A[Start Pipeline] --> B[Checkout Code]
    B --> C[Run Static Analysis (SonarQube)]
    C --> D{Smells Detected?}
    D -- No --> E[End]
    D -- Yes --> F[Select Highest Priority Smell]
    F --> G[Extract Code Context]
    G --> H[Call LLM API (Refactor)]
    H --> I[Apply Changes Sandbox]
    I --> J[Run Tests]
    J -- Fail --> K[Discard & Log]
    J -- Pass --> L[Create Pull Request]
    L --> M[Notify Team]
```

## Prototype Script (Python)
```python
import os
import openai
from github import Github

def detect_smells():
    # Placeholder: Parse SonarQube JSON report
    return [{"file": "src/main/java/.../WebloggerImpl.java", "issue": "God Class"}]

def refactor_with_llm(code, issue):
    prompt = f"Refactor this Java class to fix the {issue} smell:\n\n{code}"
    response = openai.ChatCompletion.create(
        model="gpt-4",
        messages=[{"role": "user", "content": prompt}]
    )
    return response.choices[0].message.content

def run_tests():
    exit_code = os.system("mvn test")
    return exit_code == 0

def main():
    smells = detect_smells()
    if not smells:
        return

    target = smells[0]
    with open(target['file'], 'r') as f:
        original_code = f.read()

    refactored_code = refactor_with_llm(original_code, target['issue'])
    
    # Save to temp file and test
    with open(target['file'], 'w') as f:
        f.write(refactored_code)
    
    if run_tests():
        # Create PR
        g = Github(os.environ['GITHUB_TOKEN'])
        repo = g.get_repo("my/repo")
        repo.create_pull(...)
    else:
        # Revert
        with open(target['file'], 'w') as f:
            f.write(original_code)

if __name__ == "__main__":
    main()
```
