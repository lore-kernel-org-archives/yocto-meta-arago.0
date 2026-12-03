Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2579.1796329363455866784
 for <meta-arago@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 12:22:44 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id 7399940BC4;
	Thu,  3 Dec 2026 20:22:42 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id Y_11ainWgf8F; Thu,  3 Dec 2026 20:22:42 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id 4A25E4086E;
	Thu,  3 Dec 2026 20:22:41 +0000 (UTC)
Received: from gimli.cabin (argonath.cabin [172.31.1.2])
	by mail.denix.org (Postfix) with ESMTP id 8A307176235;
	Thu,  3 Dec 2026 15:22:40 -0500 (EST)
From: Denys Dmytriyenko <denis@denix.org>
To: meta-arago@lists.yoctoproject.org
Cc: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
Subject: [master/wrynose][PATCH] arago-default-image: disable sysrepo components
Date: Thu,  3 Dec 2026 15:22:39 -0500
Message-Id: <20261203202239.22801-1-denis@denix.org>
X-Mailer: git-send-email 2.35.3
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Thu, 03 Dec 2026 20:22:46 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17781
Content-Type: text/plain; charset="utf-8"

From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>

Older versions of sysrepo and related components (libnetconf2,
netopeer2-server, etc.) now fail to compile against the latest
glibc. Newer versions resolve those issues, but introduce other
issues, like running own scripts and binaries during configure
and install steps, trying to create /etc/sysrepo dir directly
on the host, etc. All these issues can be disabled or patched
out, of course. But since these components haven't been properly
maintained for a few years, let's disable them for now.

If anyone still requires these packages to be in the default
image, feel free to step up into fixing and maintaining them.
If nobody cares, then the corresponding recipes will eventually
be removed from meta-arago-extras in the future.

Signed-off-by: Denys Dmytriyenko (TI) <denys@konsulko.com>
---
 meta-arago-distro/recipes-core/images/arago-default-image.bb | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/meta-arago-distro/recipes-core/images/arago-default-image.bb=
 b/meta-arago-distro/recipes-core/images/arago-default-image.bb
index e01f7c2f..f4adc4f9 100644
--- a/meta-arago-distro/recipes-core/images/arago-default-image.bb
+++ b/meta-arago-distro/recipes-core/images/arago-default-image.bb
@@ -27,9 +27,11 @@ IMAGE_INSTALL +=3D "\
     packagegroup-arago-addons \
     packagegroup-arago-addons-extra \
     ${ARAGO_DEFAULT_IMAGE_EXTRA_INSTALL} \
-    packagegroup-arago-sysrepo \
 "
=20
+# Disable for now due to breakage
+#    packagegroup-arago-sysrepo
+
 DEVTOOLS =3D " \
     linux-libc-headers-dev \
     build-essential \
--=20
2.35.3

