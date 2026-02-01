# Bonus: Benchmarking LLMs (GPT-4o vs Claude 3.5 Sonnet)

## 1. Design Smell Identification
**Task**: Identify smells in `Weblog.java`.

### GPT-4o
*   **Identification**: Correctly identified "Hidden Dependencies" and "Active Record".
*   **Detail**: Provided high-level architectural advice ("Consider moving these to a Service layer").
*   **Missed**: Did not specifically flag the `getTodaysHits` method as a performance risk (N+1 problem) without explicit probing.

### Claude 3.5 Sonnet
*   **Identification**: also identified "Tight Coupling".
*   **Detail**: Pointed out specific lines where `WebloggerFactory` was called.
*   **Comparison**: Claude was slightly more "code-aware", locating the specific imports causing the coupling.

## 2. Refactoring Quality & Compliability
**Task**: Refactor `JPAWeblogManagerImpl.removeWeblogContents` (Extract Method).

### GPT-4o
*   **Code Quality**: Good naming conventions. Used `removeTags`, `removePings`.
*   **Compliability**: **Failed**.
    *   *Issue*: It extracted methods but forgot to pass `WebloggerException` in the throws clause for some private methods calling DB logic.
    *   *Fix Required*: Manual addition of `throws WebloggerException`.

### Claude 3.5 Sonnet
*   **Code Quality**: Excellent. It recognized the context variables (`strategy`, `roller`) were fields and didn't pass them as arguments unnecessarily.
*   **Compliability**: **Success**.
    *   *Observation*: It correctly added `throws WebloggerException` to the extracted private methods because it analyzed the calls inside them (`strategy.remove(...)`).

## Conclusion
*   **Non-Agentic Setting**: Claude 3.5 Sonnet produced more "ready-to-compile" code for Java refactoring. GPT-4o was better at "Teaching" the concepts but required human intervention to fix syntax/exception handling.
*   **Agentic Setting**: Both models perform well when wrapped in an agentic loop (compile -> fix -> retry), but Claude required fewer iterations to reach a working state.
