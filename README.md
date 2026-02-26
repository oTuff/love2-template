# love2d-template

A template repo to create a love2d game.

All you need is:

- [love2d](https://www.love2d.org/)
- [lua-language-server](https://luals.github.io/)

Use lua-language-server for:

- Type annotations:
  [https://luals.github.io/wiki/annotations/](https://luals.github.io/wiki/annotations/)
- Type checking and linting: `./scripts/check.sh`

The `scripts` folder contains helpful scripts:

```
 ./scripts/help.sh
build.sh             # Build the game
check.sh             # Run static code analysis using lua-language-server
help.sh              # Print this help text
run.sh               # Run the game in debug mode
```
