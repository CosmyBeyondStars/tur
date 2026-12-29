TERMUX_PKG_HOMEPAGE="https://github.com/pardus/eta-keyboard"
TERMUX_PKG_DESCRIPTION="ETA Project Keyboard Overlay"
TERMUX_PKG_LICENSE="LGPL-3.0"
TERMUX_PKG_MAINTAINER="@CosmyBeyondStars"
TERMUX_PKG_VERSION="1.1.8"
TERMUX_PKG_SRCURL="https://github.com/pardus/eta-keyboard/archive/refs/tags/debian/${TERMUX_PKG_VERSION}.tar.gz"
TERMUX_PKG_SHA256=214c6c557732a3d5664677ac08ccae34c8a670258e2777831dbd40a00f7f2eef
TERMUX_PKG_DEPENDS="libxcb, libx11, libxkbcommon, libxkbfile, libxtst, pyatspi, qt5-qtbase, qt5-qtdeclarative, qt5-qtquickcontrols, qt5-qtsvg, xapp"
TERMUX_PKG_BUILD_DEPENDS="qt5-qmake, qt5-qtbase-cross-tools, qt5-qtdeclarative-cross-tools"
TERMUX_PKG_AUTO_UPDATE=true
TERMUX_PKG_UPDATE_VERSION_REGEXP="debian/\d+\.\d+\.\d+"
TERMUX_PKG_UPDATE_TAG_TYPE="newest-tag"
TERMUX_PKG_BUILD_IN_SRC=true

termux_step_make() {
	cd $TERMUX_PKG_SRCDIR
	qmake .
	make -j $TERMUX_PKG_MAKE_PROCESSES
}
