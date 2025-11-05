do_install:append() {
    sed -i -e 's,^disable=0,disable=1,' ${D}${sysconfdir}/lxdm/lxdm.conf

    # Set the default session to xfce4
    sed -i -e "s,.*session=.*,session=${bindir}/startxfce4," ${D}${sysconfdir}/lxdm/lxdm.conf
}

