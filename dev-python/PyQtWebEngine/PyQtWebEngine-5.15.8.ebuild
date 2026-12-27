# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7

PYTHON_COMPAT=( python3+ )
inherit python-r1 qmake-utils

DESCRIPTION="Python bindings for the Qt WebEngine framework"
HOMEPAGE="https://www.riverbankcomputing.com/software/pyqtwebengine/ https://pypi.org/project/PyQtWebEngine/"
SRC_URI="https://files.pythonhosted.org/packages/69/da/3f8de3abd4a447695c74ba528957c27ab791e10ea4fa11867d5fa0aab487/pyqtwebengine-5.15.8.tar.gz -> pyqtwebengine-5.15.8.tar.gz
"
LICENSE="GPL-3"
SLOT="0"
KEYWORDS="*"
CDEPEND="

	${PYTHON_DEPS}
	dev-python/PyQt5[gui,network,printsupport,ssl,webchannel,widgets,${PYTHON_USEDEP}]
	dev-qt/qtcore:5
	dev-qt/qtgui:5
	dev-qt/qtwebengine:5[widgets]
"
BDEPEND="
	dev-python/PyQt-builder[${PYTHON_USEDEP}]
	dev-python/sip[${PYTHON_USEDEP}]
"
RDEPEND="
	${CDEPEND}
	dev-python/PyQt5-sip:=[${PYTHON_USEDEP}]
"
DEPEND="
${CDEPEND}

"
IUSE="debug"
REQUIRED_USE="${PYTHON_REQUIRED_USE}
"
S="${WORKDIR}/PyQtWebEngine-5.15.8"

src_configure() {
	configuration() {
		local myconf=(
			sip-build
			--verbose
			--build-dir="${BUILD_DIR}"
			--scripts-dir="$(python_get_scriptdir)"
			--qmake="$(qt5_get_bindir)"/qmake
			--no-make
			$(usex debug '--debug --qml-debug --tracing' '')
		)
		echo "${myconf[@]}"
		"${myconf[@]}" || die

		# Run eqmake to respect toolchain and build flags
		run_in_build_dir eqmake5 -recursive ${PN}.pro
	}
	python_foreach_impl configuration
}
src_compile() {
	python_foreach_impl run_in_build_dir default
}
src_install() {
	installation() {
		emake INSTALL_ROOT="${D}" install
		python_optimize
	}
	python_foreach_impl run_in_build_dir installation

	einstalldocs
}

