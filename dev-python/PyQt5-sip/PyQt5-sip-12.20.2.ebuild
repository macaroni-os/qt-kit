# Distributed under the terms of the GNU General Public License v2
# Autogen by MARK Devkit

EAPI=7

PYTHON_COMPAT=( python3+ )
inherit distutils-r1

DESCRIPTION="The sip module support for PyQt5"
HOMEPAGE="https://github.com/Python-SIP/sip"
SRC_URI="https://files.pythonhosted.org/packages/be/49/f42cbe1c9c2763ef2c46c89971d72741fe948cb0e77cde01f1eaf2e67782/pyqt5_sip-12.20.2.tar.gz -> pyqt5_sip-12.20.2.tar.gz
"
LICENSE="BSD-2-Clause"
SLOT="0"
KEYWORDS="*"
S="${WORKDIR}/pyqt5_sip-12.20.2"
