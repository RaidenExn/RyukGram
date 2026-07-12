# RyukGram Tweak Build - Technical Resolution Report

This report outlines the technical root causes, mechanics, solutions, and reproduction metrics for the build fixes applied to the RyukGram repository.

---

## 🔍 Root Cause Analysis & Technical Solutions

### 1. The Multi-%orig Preprocessor / Symbol Conflict Bug
* **Symptom:** Compilation errors due to duplicate symbol generation or brace-stripping.
* **Mechanism:** Logos translates `%orig` calls into specific hook functions (e.g. `_logos_orig...`). When `%orig` is referenced in multiple conditional blocks inside a single method signature, Logos' regex parser expands duplicate helper symbols, causing compilation failures.
* **Solution:** Applied the **Block Variable Capture Pattern** to capture `%orig` in an Objective-C block variable:
  ```objc
  void (^runOrig)(void) = ^{
      %orig;
  };
  ```
  This is referenced exactly once in the method block and called conditionally inside the logic, safely bypassing all Logos limitations.

### 2. Void Method Return Statement Warnings & Errors
* **Symptom:** Clang compilation failures (e.g., `error: expected ':'` or void-return errors).
* **Mechanism:** Legacy confirmation hooks used `return %orig;` inside methods with a `void` return type. While tolerated by older compilers, modern Clang strictly rejects returning any value (even a `void` expression) within a `void` method.
* **Solution:** Replaced with the standard Block Variable Capture Pattern. Since the block executes `%orig` as a standalone statement without returning its value, no compilation warnings or errors are raised.

### 3. The Multi-Argument Parameter-Stripping Bug
* **Symptom:** `error: expected ')'` and unbalanced parenthesis.
* **Mechanism:** Passing `%orig` as a parameter to a multi-argument function (like `func(%orig, arg2)`) triggers a tokenization parser bug in Logos. The preprocessor expands `%orig` but drops all subsequent parameters after it until the matching closing brace.
* **Solution:** Assigned the `%orig` return array/object to a local variable, and passed that variable to the multi-argument function instead:
  ```objc
  id origValue = %orig;
  id filteredValue = func(origValue, arg2);
  ```

### 4. Inline `%orig` Regex Mismatch Bug
* **Symptom:** `error: function definition is not allowed here` in subsequent, unrelated hook definitions.
* **Mechanism:** Declaring `%orig` inside inline blocks on a single line (e.g. `if (cond) { %orig; return; }`) confuses the regex parser of Logos. It fails to match the closing curly brace of that block, dropping it from the output file, which leaves the main hook signature open and causes all subsequent hook declarations to compile as if nested inside the first hook.
* **Solution:** Refactored all inline braces containing `%orig` into standard, multi-line code structures.

---

## 🛠️ Verification & Build Metrics

The refactoring has been verified via the standard sideloading pipeline:
* **Command:** `./build.sh sideload`
* **Output Path:** `packages/RyukGram-sideloaded.ipa`
* **Status:** Clean compile, linking, and LC extension injection across all 11 binary payloads (including widgets and Safari extensions).
