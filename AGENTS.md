# Home Manager

For questions, inspect the relevant files or evaluate the requested setting. Distinguish what the config declares from what is active on the machine.

For answers and edits, verify option names and values, package attributes, and program settings against the revisions in `flake.lock` and the system and overlays in `flake.nix`. Use matching source, docs, or evaluation; say when you can't verify something.

Parse edited `.nix` files with `nix-instantiate --parse`. When a change affects the evaluated configuration, check it from the repo root and report the result:

```sh
nix eval --raw --no-write-lock-file --option allow-import-from-derivation false \
  .#homeConfigurations.osbe.activationPackage.drvPath
```

For Home Manager switches, prefer the `hms` Bash alias over spelling out `home-manager switch --flake ...`. If the alias is unavailable in a non-interactive shell, use `bash -ic 'hms'`.

Before any Home Manager or NixOS build, switch, or activation, including through wrappers, show the exact command and wait for explicit approval.

When asked to commit changes, review the repository's commit history and match its existing commit message style.
