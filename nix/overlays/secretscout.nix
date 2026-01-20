self: super: {
  secretscout = super.rustPlatform.buildRustPackage rec {
    pname = "secretscout"
    version = s
  }
}