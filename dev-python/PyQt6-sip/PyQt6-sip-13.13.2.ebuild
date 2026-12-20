# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7

PYTHON_COMPAT=( python3+ )
inherit distutils-r1

DESCRIPTION="The sip module support for PyQt6"
HOMEPAGE="https://github.com/Python-SIP/sip"
SRC_URI="https://files.pythonhosted.org/packages/b3/7d/a0793b5d2c3554f2b746c8d48af9eefe8fcb97ed5f6c77f9aa66073eb601/pyqt6_sip-13.13.2.tar.gz -> pyqt6_sip-13.13.2.tar.gz
"
LICENSE="BSD-2-Clause"
SLOT="0"
KEYWORDS="*"
S="${WORKDIR}/pyqt6_sip-13.13.2"
