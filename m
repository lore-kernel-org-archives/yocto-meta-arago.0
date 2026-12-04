Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3658.1796350169900020197
 for <meta-arago@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 18:09:30 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id 08D7840B13;
	Fri,  4 Dec 2026 02:09:29 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 5kSu-nUK_oJ2; Fri,  4 Dec 2026 02:09:28 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id D2BD740865;
	Fri,  4 Dec 2026 02:09:27 +0000 (UTC)
Received: from gimli.cabin (argonath.cabin [172.31.1.2])
	by mail.denix.org (Postfix) with ESMTP id 3DBE617622B;
	Thu,  3 Dec 2026 21:09:27 -0500 (EST)
From: Denys Dmytriyenko <denis@denix.org>
To: meta-arago@lists.yoctoproject.org
Cc: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
Subject: [master][PATCH] arago.conf: don't append TCMODE to TMPDIR
Date: Thu,  3 Dec 2026 21:09:26 -0500
Message-Id: <20261204020926.39155-1-denis@denix.org>
X-Mailer: git-send-email 2.35.3
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Fri, 04 Dec 2026 02:09:34 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17783
Content-Type: text/plain; charset="utf-8"

From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>

Back in the days when Arago supported external binary toolchains,
it was useful to append TCMODE to TMPDIR to distinguish between
builds using an external toolchain vs. an internal OE one.

These days an internal OE-built toolchain is the only one that
is still supported, so it makes no sense to keep appending that
qualifier to the TMPDIR any longer.

Signed-off-by: Denys Dmytriyenko (TI) <denys@konsulko.com>
---
 meta-arago-distro/conf/distro/arago.conf | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/meta-arago-distro/conf/distro/arago.conf b/meta-arago-distro=
/conf/distro/arago.conf
index 3fe67466..37d1b095 100644
--- a/meta-arago-distro/conf/distro/arago.conf
+++ b/meta-arago-distro/conf/distro/arago.conf
@@ -37,9 +37,6 @@ IMAGE_BOOT_FILES +=3D "uEnv.txt"
 # Mask any broken recipes (currently none)
 #BBMASK =3D ""
=20
-TCMODEAPPEND ?=3D "-${TCMODE}"
-TMPDIR .=3D "${TCMODEAPPEND}"
-
 # Add additional distro features
 DISTRO_FEATURES:append =3D " pam opencl"
=20
--=20
2.35.3

