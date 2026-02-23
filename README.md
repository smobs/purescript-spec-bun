# purescript-spec-bun

Run [purescript-spec](https://github.com/purescript-spec/purescript-spec) tests through Bun's native test runner.

## Install

Add as a git dependency in your `spago.yaml`:

```yaml
workspace:
  extraPackages:
    spec-bun:
      git: https://github.com/smobs/purescript-spec-bun.git
      ref: <commit-sha>
      dependencies:
        - prelude
        - effect
        - aff
        - aff-promise
        - identity
        - maybe
        - either
        - newtype
        - spec
        - foldable-traversable
```

Then add `spec-bun` to your package's test dependencies.

## Usage

```purescript
module Test.Main where

import Prelude
import Effect (Effect)
import Test.Spec (describe, it)
import Test.Spec.Assertions (shouldEqual)
import Test.Spec.Bun (bunSpec)

main :: Effect Unit
main = bunSpec do
  describe "Math" do
    it "adds numbers" do
      (1 + 1) `shouldEqual` 2
```

Create a test entry point (e.g. `test/main.spec.ts`):

```typescript
import { main } from "./Test/Main.purs";
main();
```

Configure Bun to resolve `.purs` imports with
[bun-plugin-purescript](https://github.com/smobs/bun-plugin-purescript):

```toml
# bunfig.toml
[test]
preload = ["bun-plugin-purescript"]
```

Run tests:

```
spago build && bun test
```
