Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.169.1795797331178217273
 for <meta-arago@lists.yoctoproject.org>;
 Fri, 27 Nov 2026 08:35:32 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id 13F5F40C56;
	Fri, 27 Nov 2026 16:35:30 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id Opr_3Qa922KJ; Fri, 27 Nov 2026 16:35:30 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id DDBC240742;
	Fri, 27 Nov 2026 16:35:28 +0000 (UTC)
Received: from gimli.cabin (argonath.cabin [172.31.1.2])
	by mail.denix.org (Postfix) with ESMTP id 10F4C169AD0;
	Fri, 27 Nov 2026 11:35:28 -0500 (EST)
From: Denys Dmytriyenko <denis@denix.org>
To: meta-arago@lists.yoctoproject.org
Cc: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
Subject: [master][PATCH] layer.conf, arago-prefs.inc: remove mesa-demos preferences
Date: Fri, 27 Nov 2026 11:35:27 -0500
Message-Id: <20261127163527.16090-1-denis@denix.org>
X-Mailer: git-send-email 2.35.3
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Fri, 27 Nov 2026 16:35:39 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17775
Content-Type: text/plain; charset="utf-8"

From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>

As our custom version of mesa-demos was removed in [1] in favor of
the one from OE-Core, there's no longer a need to explicitly manage
PREFERRED_VERSION for it.

[1] https://git.yoctoproject.org/meta-arago/commit/?id=3D7ff238cd661e98b3=
12e048acd7050ffccff739e3

Signed-off-by: Denys Dmytriyenko (TI) <denys@konsulko.com>
---
 meta-arago-distro/conf/distro/include/arago-prefs.inc | 3 ---
 meta-arago-distro/conf/layer.conf                     | 2 --
 2 files changed, 5 deletions(-)

diff --git a/meta-arago-distro/conf/distro/include/arago-prefs.inc b/meta=
-arago-distro/conf/distro/include/arago-prefs.inc
index 9f3bb7fd..0bc2e8ff 100644
--- a/meta-arago-distro/conf/distro/include/arago-prefs.inc
+++ b/meta-arago-distro/conf/distro/include/arago-prefs.inc
@@ -5,6 +5,3 @@ PREFERRED_PROVIDER_virtual/kernel:append =3D "${ARAGO_KER=
NEL_SUFFIX}"
 PREFERRED_RPROVIDER_libnss-mdns =3D "avahi-libnss-mdns"
=20
 VIRTUAL-RUNTIME_dbus =3D "dbus-broker"
-
-# Bump mesa-demos to include some patches not in a tagged release
-PREFERRED_VERSION_mesa-demos =3D "9.0.0+git"
diff --git a/meta-arago-distro/conf/layer.conf b/meta-arago-distro/conf/l=
ayer.conf
index e1843a53..cc3d421a 100644
--- a/meta-arago-distro/conf/layer.conf
+++ b/meta-arago-distro/conf/layer.conf
@@ -39,5 +39,3 @@ SIGGEN_EXCLUDE_SAFE_RECIPE_DEPS +=3D " \
 "
=20
 HOSTTOOLS_NONFATAL +=3D "corkscrew getent socket"
-
-PREFERRED_VERSION_mesa-demos =3D "9.0.0"
--=20
2.35.3

