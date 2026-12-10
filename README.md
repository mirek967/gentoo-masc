# gentoo-masc: Gentoo overlay

Personal Gentoo overlay.

| Package | Description |
|---|---|
| `kde-misc/kate-scl` | Siemens SCL support for Kate (TIA Portal and STEP 7 v5): highlighting, indentation, formatting, live syntax checking. [Upstream](https://github.com/mirek967/kate-scl) |

## Usage

    eselect repository add gentoo-masc git https://github.com/mirek967/gentoo-masc.git
    emaint sync -r gentoo-masc
    emerge -av kde-misc/kate-scl

Live version from the `main` branch:

    echo "=kde-misc/kate-scl-9999 **" >> /etc/portage/package.accept_keywords/kate-scl
    emerge -av =kde-misc/kate-scl-9999

## Note

`kate-scl-0.1` downloads its sources from GitHub, and its `Manifest` will be
added once the upstream repository is public. Until then use the live
`kate-scl-9999` ebuild (it needs access to the upstream repository) or the
fetch-restricted ebuild shipped in the kate-scl repository.
