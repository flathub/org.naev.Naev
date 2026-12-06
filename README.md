![Naev Logo](https://naev.org/imgs/naev.png "Naev Logo")

## Official Flatpak for Naev

#### Check out the upstream project here: https://naev.org/
#### Report Upstream issues here: https://naev.org/contact/

### Build the Flatpak locally
1. Clone this repo
2. Install flatpak and flatpak-builder for your distro
3. Run the build script with: `./local-build.sh` (or `./local-build.sh --debug` for a debug build)
4. Install the test build with: `flatpak install --user ./org.naev.Naev.flatpak`

### Updating Rust Dependencies
The Rust dependencies are vendored for the Flatpak build, from the `Cargo.lock` of the Naev release the manifest builds. After changing the release in the manifest:
1. Run the source generation script, which regenerates `cargo-sources.json` from that release's `Cargo.lock`. It needs `python3` with aiohttp and tomlkit.
   ```bash
   ./gen-sources.sh
   ```
2. Commit `cargo-sources.json` with the manifest change.
