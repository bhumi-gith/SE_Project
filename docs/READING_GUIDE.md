# Project 1: Reading Guide & Roadmap

To fully understand the analysis, refactoring, and comparative studies performed in this project, we recommend reading the documents in the following order. This flow mirrors the standard software engineering lifecycle: **Analyze -> Diagnose -> Plan -> Refactor -> Evaluate**.

## 1. Understand the System
*   **File**: [`architectural_mapping.md`](architectural_mapping.md)
*   **Why read this first?**: It defines the "Target System". You will learn about the three core subsystems (Weblog, User, Search) and see the initial PlantUML diagrams describing the system architecture before any changes were made.

## 2. Diagnose the Problems
*   **File**: [`smells_analysis.md`](smells_analysis.md)
*   **Why read this?**: Now that you know the architecture, this document identifies *what is wrong* with it. It lists specific "Design Smells" (like the Long Method we fixed) and current Code Metrics, establishing the baseline for improvement.

## 3. The Fix (Manual Refactoring)
*   **File**: [`implementation_plan.md`](implementation_plan.md)
*   **Why read this?**: This is the blueprint for our main code change. It details exactly how we planned to fix the "Long Method" smell in `JPAWeblogManagerImpl.java` by extracting helper methods.
*   **Look at the Code**: After reading the plan, inspect the actual changes in `app/src/main/java/org/apache/roller/weblogger/business/jpa/JPAWeblogManagerImpl.java`.

## 4. The Agentic Experiment
*   **File**: [`agentic_refactoring.md`](agentic_refactoring.md)
*   **Why read this?**: This documents a separate experiment where we used an AI Agent to refactor a different file (`Weblog.java`) to fix "Hidden Dependencies". It shows the prompt, the identified smell, and the suggested solution without applying it to the main codebase.

## 5. Automation Strategy
*   **File**: [`automated_refactoring_pipeline.md`](automated_refactoring_pipeline.md)
*   **Why read this?**: Moves beyond single-file fixes. It proposes a CI/CD pipeline design to *automatically* detect and potentially fix such smells in the future using LLMs.

## 6. Evaluation & Comparison
*   **File**: [`comparative_analysis.md`](comparative_analysis.md)
*   **Why read this?**: Synthesizes everything. It compares the three approaches you've seen (Manual Team effort vs. LLM-assisted vs. Agentic) across dimensions like Clarity and Correctness.
*   **File**: [`bonus_benchmarking.md`](bonus_benchmarking.md)
*   **Why read this?**: A distinct comparison between specific LLMs (GPT-4o vs Claude 3.5) on their ability to perform these tasks.
