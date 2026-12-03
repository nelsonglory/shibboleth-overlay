# Copyright 1999-2016 Gentoo Foundation
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Apache C++ XML security libraries"
HOMEPAGE="http://santuario.apache.org/"
SRC_URI="https://shibboleth.net/downloads/xml-security-c/${PV}/${P}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~x86"

IUSE="debug examples libressl static-libs"

RDEPEND=">=dev-libs/xerces-c-3.2
	!libressl? ( dev-libs/openssl:0= )
	libressl? ( dev-libs/libressl:0= )"

DEPEND="${RDEPEND}
	virtual/pkgconfig"

DOCS=( LICENSE.txt NOTICE.txt )

src_configure() {
	econf \
		--with-openssl \
		$(use_enable static-libs static) \
		$(use_enable debug)
}

src_install() {
	default 
	if use examples ; then
        docinto examples
        # Sucht flexibel nach C++ Beispielen im gesamten Quellbaum, falls Pfade verschoben wurden
        find . -name "*.cpp" -path "*/samples/*" -o -path "*/tools/*" | while read -r file; do
            dodoc "${file}"
        done 2>/dev/null || true
    fi
}


#src_install() {
#	default
#	if use examples ; then
#		docinto examples
#		dodoc xsec/samples/*.cpp
#	fi
#}
