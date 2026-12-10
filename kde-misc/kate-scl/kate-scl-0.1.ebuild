# Copyright 2026 mirek967
# Distributed under the terms of the MIT license

EAPI=8

inherit cmake

# No release tag yet: pinned to the commit that is version 0.1.
KATE_SCL_COMMIT="93713c901324da1a4580d73022f63ce6144fd2553664d84a8064f96e3e20f922"

DESCRIPTION="Siemens SCL support for Kate: highlighting, indentation, formatting, syntax checking"
HOMEPAGE="https://github.com/mirek967/kate-scl"
SRC_URI="https://github.com/mirek967/kate-scl/archive/${KATE_SCL_COMMIT}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/kate-scl-${KATE_SCL_COMMIT}"
KEYWORDS="~amd64"

LICENSE="MIT"
SLOT="0"
IUSE="+plugin test"
RESTRICT="!test? ( test )"

DEPEND="
	dev-qt/qtbase:6
	plugin? (
		kde-frameworks/ktexteditor:6
		kde-frameworks/ki18n:6
		kde-frameworks/kcoreaddons:6
	)
"
RDEPEND="${DEPEND}"
BDEPEND="plugin? ( kde-frameworks/extra-cmake-modules:0 )"

src_configure() {
	local mycmakeargs=(
		-DBUILD_KATE_PLUGIN=$(usex plugin)
		-DBUILD_TESTING=$(usex test)
	)
	cmake_src_configure
}

pkg_postinst() {
	elog "Restart Kate, then enable the plugin in Settings > Configure Kate > Plugins > 'SCL Checker'."
	elog "Format SCL: Tools > Scripts > SCL (Ctrl+Alt+F)."
}
