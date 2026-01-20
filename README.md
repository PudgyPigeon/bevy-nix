🧩 Summary

`nix-build -A app`

`nix-shell -A shell` 

`nix repl:l default.nix`

# How to run

### Build and enter the shell
In root directory, type this and then press enter in terminal:
```
nix-shell 
```

### Run dev build and local CI then run program
In root directory, type this and then press enter in terminal:
```
dev # That's it!
```


### To build your overlay
```
nix-build '<nixpkgs>' -A secretscout --arg overlays '(import ./nix/overlays/default.nix)' --show-trace
```