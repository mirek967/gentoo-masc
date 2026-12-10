# Copyright 2026 mirek967
# Distributed under the terms of the MIT license

EAPI=8

inherit cmake

DESCRIPTION="Siemens SCL support for Kate: highlighting, indentation, formatting, syntax checking"
HOMEPAGE="https://github.com/mirek967/kate-scl"
SRC_URI="https://github.com/mirek967/kate-scl/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${P}"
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
