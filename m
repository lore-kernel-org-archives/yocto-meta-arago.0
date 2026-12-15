Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.102799.1797349185898253600
 for <meta-arago@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 07:39:46 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id 31AEC40A47;
	Tue, 15 Dec 2026 15:39:45 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 925e-6-Ry05P; Tue, 15 Dec 2026 15:39:45 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id 11C5F407E5;
	Tue, 15 Dec 2026 15:39:44 +0000 (UTC)
Received: from thorin.denix (thorin.denix [192.168.30.9])
	by mail.denix.org (Postfix) with ESMTP id B33AB1643FF;
	Tue, 15 Dec 2026 10:39:43 -0500 (EST)
From: Denys Dmytriyenko <denis@denix.org>
To: meta-arago@lists.yoctoproject.org
Cc: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
Subject: [master][PATCH] arago.conf: remove outdated TI_MIRROR
Date: Tue, 15 Dec 2026 10:39:43 -0500
Message-Id: <20261215153943.1609012-1-denis@denix.org>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Tue, 15 Dec 2026 15:39:53 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17800
Content-Type: text/plain; charset="utf-8"

From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>

This old mirror hasn't been used or updated in several years and
can be removed now.

Signed-off-by: Denys Dmytriyenko (TI) <denys@konsulko.com>
---
 meta-arago-distro/conf/distro/arago.conf | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/meta-arago-distro/conf/distro/arago.conf b/meta-arago-distro=
/conf/distro/arago.conf
index 3b203318..b5c3b7be 100644
--- a/meta-arago-distro/conf/distro/arago.conf
+++ b/meta-arago-distro/conf/distro/arago.conf
@@ -9,18 +9,6 @@ FEATURE_PACKAGES_package-management:append =3D " arago-f=
eed-config"
=20
 OPKG_ARGS:remove =3D "--prefer-arch-to-version"
=20
-TI_MIRROR =3D "http://software-dl.ti.com/processor-sdk-mirror/sources/"
-MIRRORS +=3D " \
-git://.*/.*      ${TI_MIRROR} \n \
-gitsm://.*/.*    ${TI_MIRROR} \n \
-hg://.*/.*       ${TI_MIRROR} \n \
-p4://.*/.*       ${TI_MIRROR} \n \
-npm://.*/.*      ${TI_MIRROR} \n \
-ftp://.*/.*      ${TI_MIRROR} \n \
-https?$://.*/.*  ${TI_MIRROR} \n \
-svn://.*/.*      ${TI_MIRROR} \n \
-"
-
 # SDK paths and names
 SDK_NAME_PREFIX =3D "arago"
 SDK_VERSION =3D "${DISTRO_VERSION}"
--=20
2.25.1

