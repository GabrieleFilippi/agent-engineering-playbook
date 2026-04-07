# Code Review Checklist

## Correctness

- Does the code solve the intended problem?
- Are edge cases handled?
- Are errors surfaced or logged appropriately?

## Regression Risk

- Could this break adjacent behavior?
- Were risky assumptions explicitly checked?
- Are generated or configuration changes intentional?

## Validation

- Were the right tests added or updated?
- Were build, lint, typecheck, or smoke checks run?
- Is the done criteria actually satisfied?

## Safety

- Any auth, permission, or secret handling risk?
- Any destructive or irreversible operation introduced?
- Any dependency or network assumption introduced?

## Maintainability

- Is the implementation needlessly broad?
- Are names, structure, and comments clear?
- Is temporary logic or debugging residue left behind?
