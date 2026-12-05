Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.193.1796492057319602196
 for <meta-arago@lists.yoctoproject.org>;
 Sat, 05 Dec 2026 09:34:18 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id 6F3C540B66;
	Sat,  5 Dec 2026 17:34:16 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id F--Lqjqpr7DE; Sat,  5 Dec 2026 17:34:16 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id 3AD994086E;
	Sat,  5 Dec 2026 17:34:15 +0000 (UTC)
Received: from gimli.cabin (argonath.cabin [172.31.1.2])
	by mail.denix.org (Postfix) with ESMTP id 6544217622B;
	Sat,  5 Dec 2026 12:34:14 -0500 (EST)
From: Denys Dmytriyenko <denis@denix.org>
To: meta-arago@lists.yoctoproject.org
Cc: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
Subject: [master][PATCH] meta-arago: also update dynamic layers
Date: Sat,  5 Dec 2026 12:34:13 -0500
Message-Id: <20261205173413.2485-1-denis@denix.org>
X-Mailer: git-send-email 2.35.3
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Sat, 05 Dec 2026 17:34:24 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17789
Content-Type: text/plain; charset="utf-8"

From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>

As part of the migration to the new layer configuration format,
also need to update dynamic layers:
* Use unified layer names
* Move to dynamic-recipes/

Signed-off-by: Denys Dmytriyenko (TI) <denys@konsulko.com>
---
 .../chromium-extension-force-h264-youtube/force_h264.js           | 0
 .../chromium-extension-force-h264-youtube/manifest.json           | 0
 .../chromium-extension-force-h264-youtube_1.0.0.bb                | 0
 .../recipes-browser/chromium/chromium-ozone-wayland-arago.inc     | 0
 ...001-media-gpu-v4l2-Use-ChromeOS-style-dev-paths-for-all-.patch | 0
 ...002-chromium-gpu-sandbox-Allow-GPU-sandbox-access-to-V4L.patch | 0
 ...003-chromium-gpu-v4l2-Fix-OUTPUT-queue-streaming-in-V4L2.patch | 0
 ...004-media-gpu-v4l2-Avoid-placing-incomplete-H264-access-.patch | 0
 ...005-chromium-wrapper-Auto-load-arago-extensions-at-runti.patch | 0
 .../chromium/chromium-ozone-wayland_148.0.7778.167.bbappend       | 0
 .../recipes-core/images/arago-default-image.bbappend              | 0
 .../recipes-core/images/arago-default-image.bbappend              | 0
 .../recipes-kernel/linux/linux-ti-staging_%.bbappend              | 0
 .../meta-qt6}/recipes-devtools/meson/meson-arago.inc              | 0
 ...001-qt-dependencies-respect-PKG_CONFIG_SYSROOT_DIR-for-c.patch | 0
 .../meta-qt6}/recipes-devtools/meson/meson_%.bbappend             | 0
 .../gstreamer/gstreamer1.0-plugins-good_1.28-arago.inc            | 0
 .../gstreamer/gstreamer1.0-plugins-good_1.28.%.bbappend           | 0
 .../meta-qt6}/recipes-qt/qt6/qtbase-arago.inc                     | 0
 .../0001-qwaylandinputdevice.cpp-remove-serial-0-handling.patch   | 0
 .../meta-qt6}/recipes-qt/qt6/qtbase_git.bbappend                  | 0
 21 files changed, 0 insertions(+), 0 deletions(-)
 rename meta-arago-distro/{dynamic-layers/chromium-browser-layer =3D> dyn=
amic-recipes/meta-browser-chromium}/recipes-browser/chromium-extension-fo=
rce-h264-youtube/chromium-extension-force-h264-youtube/force_h264.js (100=
%)
 rename meta-arago-distro/{dynamic-layers/chromium-browser-layer =3D> dyn=
amic-recipes/meta-browser-chromium}/recipes-browser/chromium-extension-fo=
rce-h264-youtube/chromium-extension-force-h264-youtube/manifest.json (100=
%)
 rename meta-arago-distro/{dynamic-layers/chromium-browser-layer =3D> dyn=
amic-recipes/meta-browser-chromium}/recipes-browser/chromium-extension-fo=
rce-h264-youtube/chromium-extension-force-h264-youtube_1.0.0.bb (100%)
 rename meta-arago-distro/{dynamic-layers/chromium-browser-layer =3D> dyn=
amic-recipes/meta-browser-chromium}/recipes-browser/chromium/chromium-ozo=
ne-wayland-arago.inc (100%)
 rename meta-arago-distro/{dynamic-layers/chromium-browser-layer =3D> dyn=
amic-recipes/meta-browser-chromium}/recipes-browser/chromium/chromium-ozo=
ne-wayland/0001-media-gpu-v4l2-Use-ChromeOS-style-dev-paths-for-all-.patc=
h (100%)
 rename meta-arago-distro/{dynamic-layers/chromium-browser-layer =3D> dyn=
amic-recipes/meta-browser-chromium}/recipes-browser/chromium/chromium-ozo=
ne-wayland/0002-chromium-gpu-sandbox-Allow-GPU-sandbox-access-to-V4L.patc=
h (100%)
 rename meta-arago-distro/{dynamic-layers/chromium-browser-layer =3D> dyn=
amic-recipes/meta-browser-chromium}/recipes-browser/chromium/chromium-ozo=
ne-wayland/0003-chromium-gpu-v4l2-Fix-OUTPUT-queue-streaming-in-V4L2.patc=
h (100%)
 rename meta-arago-distro/{dynamic-layers/chromium-browser-layer =3D> dyn=
amic-recipes/meta-browser-chromium}/recipes-browser/chromium/chromium-ozo=
ne-wayland/0004-media-gpu-v4l2-Avoid-placing-incomplete-H264-access-.patc=
h (100%)
 rename meta-arago-distro/{dynamic-layers/chromium-browser-layer =3D> dyn=
amic-recipes/meta-browser-chromium}/recipes-browser/chromium/chromium-ozo=
ne-wayland/0005-chromium-wrapper-Auto-load-arago-extensions-at-runti.patc=
h (100%)
 rename meta-arago-distro/{dynamic-layers/chromium-browser-layer =3D> dyn=
amic-recipes/meta-browser-chromium}/recipes-browser/chromium/chromium-ozo=
ne-wayland_148.0.7778.167.bbappend (100%)
 rename meta-arago-distro/{dynamic-layers/chromium-browser-layer =3D> dyn=
amic-recipes/meta-browser-chromium}/recipes-core/images/arago-default-ima=
ge.bbappend (100%)
 rename meta-arago-distro/{dynamic-layers/selinux =3D> dynamic-recipes/me=
ta-selinux}/recipes-core/images/arago-default-image.bbappend (100%)
 rename meta-arago-distro/{dynamic-layers/selinux =3D> dynamic-recipes/me=
ta-selinux}/recipes-kernel/linux/linux-ti-staging_%.bbappend (100%)
 rename meta-arago-extras/{dynamic-layers/qt6-layer =3D> dynamic-recipes/=
meta-qt6}/recipes-devtools/meson/meson-arago.inc (100%)
 rename meta-arago-extras/{dynamic-layers/qt6-layer =3D> dynamic-recipes/=
meta-qt6}/recipes-devtools/meson/meson/0001-qt-dependencies-respect-PKG_C=
ONFIG_SYSROOT_DIR-for-c.patch (100%)
 rename meta-arago-extras/{dynamic-layers/qt6-layer =3D> dynamic-recipes/=
meta-qt6}/recipes-devtools/meson/meson_%.bbappend (100%)
 rename meta-arago-extras/{dynamic-layers/qt6-layer =3D> dynamic-recipes/=
meta-qt6}/recipes-multimedia/gstreamer/gstreamer1.0-plugins-good_1.28-ara=
go.inc (100%)
 rename meta-arago-extras/{dynamic-layers/qt6-layer =3D> dynamic-recipes/=
meta-qt6}/recipes-multimedia/gstreamer/gstreamer1.0-plugins-good_1.28.%.b=
bappend (100%)
 rename meta-arago-extras/{dynamic-layers/qt6-layer =3D> dynamic-recipes/=
meta-qt6}/recipes-qt/qt6/qtbase-arago.inc (100%)
 rename meta-arago-extras/{dynamic-layers/qt6-layer =3D> dynamic-recipes/=
meta-qt6}/recipes-qt/qt6/qtbase/0001-qwaylandinputdevice.cpp-remove-seria=
l-0-handling.patch (100%)
 rename meta-arago-extras/{dynamic-layers/qt6-layer =3D> dynamic-recipes/=
meta-qt6}/recipes-qt/qt6/qtbase_git.bbappend (100%)

diff --git a/meta-arago-distro/dynamic-layers/chromium-browser-layer/reci=
pes-browser/chromium-extension-force-h264-youtube/chromium-extension-forc=
e-h264-youtube/force_h264.js b/meta-arago-distro/dynamic-recipes/meta-bro=
wser-chromium/recipes-browser/chromium-extension-force-h264-youtube/chrom=
ium-extension-force-h264-youtube/force_h264.js
similarity index 100%
rename from meta-arago-distro/dynamic-layers/chromium-browser-layer/recip=
es-browser/chromium-extension-force-h264-youtube/chromium-extension-force=
-h264-youtube/force_h264.js
rename to meta-arago-distro/dynamic-recipes/meta-browser-chromium/recipes=
-browser/chromium-extension-force-h264-youtube/chromium-extension-force-h=
264-youtube/force_h264.js
diff --git a/meta-arago-distro/dynamic-layers/chromium-browser-layer/reci=
pes-browser/chromium-extension-force-h264-youtube/chromium-extension-forc=
e-h264-youtube/manifest.json b/meta-arago-distro/dynamic-recipes/meta-bro=
wser-chromium/recipes-browser/chromium-extension-force-h264-youtube/chrom=
ium-extension-force-h264-youtube/manifest.json
similarity index 100%
rename from meta-arago-distro/dynamic-layers/chromium-browser-layer/recip=
es-browser/chromium-extension-force-h264-youtube/chromium-extension-force=
-h264-youtube/manifest.json
rename to meta-arago-distro/dynamic-recipes/meta-browser-chromium/recipes=
-browser/chromium-extension-force-h264-youtube/chromium-extension-force-h=
264-youtube/manifest.json
diff --git a/meta-arago-distro/dynamic-layers/chromium-browser-layer/reci=
pes-browser/chromium-extension-force-h264-youtube/chromium-extension-forc=
e-h264-youtube_1.0.0.bb b/meta-arago-distro/dynamic-recipes/meta-browser-=
chromium/recipes-browser/chromium-extension-force-h264-youtube/chromium-e=
xtension-force-h264-youtube_1.0.0.bb
similarity index 100%
rename from meta-arago-distro/dynamic-layers/chromium-browser-layer/recip=
es-browser/chromium-extension-force-h264-youtube/chromium-extension-force=
-h264-youtube_1.0.0.bb
rename to meta-arago-distro/dynamic-recipes/meta-browser-chromium/recipes=
-browser/chromium-extension-force-h264-youtube/chromium-extension-force-h=
264-youtube_1.0.0.bb
diff --git a/meta-arago-distro/dynamic-layers/chromium-browser-layer/reci=
pes-browser/chromium/chromium-ozone-wayland-arago.inc b/meta-arago-distro=
/dynamic-recipes/meta-browser-chromium/recipes-browser/chromium/chromium-=
ozone-wayland-arago.inc
similarity index 100%
rename from meta-arago-distro/dynamic-layers/chromium-browser-layer/recip=
es-browser/chromium/chromium-ozone-wayland-arago.inc
rename to meta-arago-distro/dynamic-recipes/meta-browser-chromium/recipes=
-browser/chromium/chromium-ozone-wayland-arago.inc
diff --git a/meta-arago-distro/dynamic-layers/chromium-browser-layer/reci=
pes-browser/chromium/chromium-ozone-wayland/0001-media-gpu-v4l2-Use-Chrom=
eOS-style-dev-paths-for-all-.patch b/meta-arago-distro/dynamic-recipes/me=
ta-browser-chromium/recipes-browser/chromium/chromium-ozone-wayland/0001-=
media-gpu-v4l2-Use-ChromeOS-style-dev-paths-for-all-.patch
similarity index 100%
rename from meta-arago-distro/dynamic-layers/chromium-browser-layer/recip=
es-browser/chromium/chromium-ozone-wayland/0001-media-gpu-v4l2-Use-Chrome=
OS-style-dev-paths-for-all-.patch
rename to meta-arago-distro/dynamic-recipes/meta-browser-chromium/recipes=
-browser/chromium/chromium-ozone-wayland/0001-media-gpu-v4l2-Use-ChromeOS=
-style-dev-paths-for-all-.patch
diff --git a/meta-arago-distro/dynamic-layers/chromium-browser-layer/reci=
pes-browser/chromium/chromium-ozone-wayland/0002-chromium-gpu-sandbox-All=
ow-GPU-sandbox-access-to-V4L.patch b/meta-arago-distro/dynamic-recipes/me=
ta-browser-chromium/recipes-browser/chromium/chromium-ozone-wayland/0002-=
chromium-gpu-sandbox-Allow-GPU-sandbox-access-to-V4L.patch
similarity index 100%
rename from meta-arago-distro/dynamic-layers/chromium-browser-layer/recip=
es-browser/chromium/chromium-ozone-wayland/0002-chromium-gpu-sandbox-Allo=
w-GPU-sandbox-access-to-V4L.patch
rename to meta-arago-distro/dynamic-recipes/meta-browser-chromium/recipes=
-browser/chromium/chromium-ozone-wayland/0002-chromium-gpu-sandbox-Allow-=
GPU-sandbox-access-to-V4L.patch
diff --git a/meta-arago-distro/dynamic-layers/chromium-browser-layer/reci=
pes-browser/chromium/chromium-ozone-wayland/0003-chromium-gpu-v4l2-Fix-OU=
TPUT-queue-streaming-in-V4L2.patch b/meta-arago-distro/dynamic-recipes/me=
ta-browser-chromium/recipes-browser/chromium/chromium-ozone-wayland/0003-=
chromium-gpu-v4l2-Fix-OUTPUT-queue-streaming-in-V4L2.patch
similarity index 100%
rename from meta-arago-distro/dynamic-layers/chromium-browser-layer/recip=
es-browser/chromium/chromium-ozone-wayland/0003-chromium-gpu-v4l2-Fix-OUT=
PUT-queue-streaming-in-V4L2.patch
rename to meta-arago-distro/dynamic-recipes/meta-browser-chromium/recipes=
-browser/chromium/chromium-ozone-wayland/0003-chromium-gpu-v4l2-Fix-OUTPU=
T-queue-streaming-in-V4L2.patch
diff --git a/meta-arago-distro/dynamic-layers/chromium-browser-layer/reci=
pes-browser/chromium/chromium-ozone-wayland/0004-media-gpu-v4l2-Avoid-pla=
cing-incomplete-H264-access-.patch b/meta-arago-distro/dynamic-recipes/me=
ta-browser-chromium/recipes-browser/chromium/chromium-ozone-wayland/0004-=
media-gpu-v4l2-Avoid-placing-incomplete-H264-access-.patch
similarity index 100%
rename from meta-arago-distro/dynamic-layers/chromium-browser-layer/recip=
es-browser/chromium/chromium-ozone-wayland/0004-media-gpu-v4l2-Avoid-plac=
ing-incomplete-H264-access-.patch
rename to meta-arago-distro/dynamic-recipes/meta-browser-chromium/recipes=
-browser/chromium/chromium-ozone-wayland/0004-media-gpu-v4l2-Avoid-placin=
g-incomplete-H264-access-.patch
diff --git a/meta-arago-distro/dynamic-layers/chromium-browser-layer/reci=
pes-browser/chromium/chromium-ozone-wayland/0005-chromium-wrapper-Auto-lo=
ad-arago-extensions-at-runti.patch b/meta-arago-distro/dynamic-recipes/me=
ta-browser-chromium/recipes-browser/chromium/chromium-ozone-wayland/0005-=
chromium-wrapper-Auto-load-arago-extensions-at-runti.patch
similarity index 100%
rename from meta-arago-distro/dynamic-layers/chromium-browser-layer/recip=
es-browser/chromium/chromium-ozone-wayland/0005-chromium-wrapper-Auto-loa=
d-arago-extensions-at-runti.patch
rename to meta-arago-distro/dynamic-recipes/meta-browser-chromium/recipes=
-browser/chromium/chromium-ozone-wayland/0005-chromium-wrapper-Auto-load-=
arago-extensions-at-runti.patch
diff --git a/meta-arago-distro/dynamic-layers/chromium-browser-layer/reci=
pes-browser/chromium/chromium-ozone-wayland_148.0.7778.167.bbappend b/met=
a-arago-distro/dynamic-recipes/meta-browser-chromium/recipes-browser/chro=
mium/chromium-ozone-wayland_148.0.7778.167.bbappend
similarity index 100%
rename from meta-arago-distro/dynamic-layers/chromium-browser-layer/recip=
es-browser/chromium/chromium-ozone-wayland_148.0.7778.167.bbappend
rename to meta-arago-distro/dynamic-recipes/meta-browser-chromium/recipes=
-browser/chromium/chromium-ozone-wayland_148.0.7778.167.bbappend
diff --git a/meta-arago-distro/dynamic-layers/chromium-browser-layer/reci=
pes-core/images/arago-default-image.bbappend b/meta-arago-distro/dynamic-=
recipes/meta-browser-chromium/recipes-core/images/arago-default-image.bba=
ppend
similarity index 100%
rename from meta-arago-distro/dynamic-layers/chromium-browser-layer/recip=
es-core/images/arago-default-image.bbappend
rename to meta-arago-distro/dynamic-recipes/meta-browser-chromium/recipes=
-core/images/arago-default-image.bbappend
diff --git a/meta-arago-distro/dynamic-layers/selinux/recipes-core/images=
/arago-default-image.bbappend b/meta-arago-distro/dynamic-recipes/meta-se=
linux/recipes-core/images/arago-default-image.bbappend
similarity index 100%
rename from meta-arago-distro/dynamic-layers/selinux/recipes-core/images/=
arago-default-image.bbappend
rename to meta-arago-distro/dynamic-recipes/meta-selinux/recipes-core/ima=
ges/arago-default-image.bbappend
diff --git a/meta-arago-distro/dynamic-layers/selinux/recipes-kernel/linu=
x/linux-ti-staging_%.bbappend b/meta-arago-distro/dynamic-recipes/meta-se=
linux/recipes-kernel/linux/linux-ti-staging_%.bbappend
similarity index 100%
rename from meta-arago-distro/dynamic-layers/selinux/recipes-kernel/linux=
/linux-ti-staging_%.bbappend
rename to meta-arago-distro/dynamic-recipes/meta-selinux/recipes-kernel/l=
inux/linux-ti-staging_%.bbappend
diff --git a/meta-arago-extras/dynamic-layers/qt6-layer/recipes-devtools/=
meson/meson-arago.inc b/meta-arago-extras/dynamic-recipes/meta-qt6/recipe=
s-devtools/meson/meson-arago.inc
similarity index 100%
rename from meta-arago-extras/dynamic-layers/qt6-layer/recipes-devtools/m=
eson/meson-arago.inc
rename to meta-arago-extras/dynamic-recipes/meta-qt6/recipes-devtools/mes=
on/meson-arago.inc
diff --git a/meta-arago-extras/dynamic-layers/qt6-layer/recipes-devtools/=
meson/meson/0001-qt-dependencies-respect-PKG_CONFIG_SYSROOT_DIR-for-c.pat=
ch b/meta-arago-extras/dynamic-recipes/meta-qt6/recipes-devtools/meson/me=
son/0001-qt-dependencies-respect-PKG_CONFIG_SYSROOT_DIR-for-c.patch
similarity index 100%
rename from meta-arago-extras/dynamic-layers/qt6-layer/recipes-devtools/m=
eson/meson/0001-qt-dependencies-respect-PKG_CONFIG_SYSROOT_DIR-for-c.patc=
h
rename to meta-arago-extras/dynamic-recipes/meta-qt6/recipes-devtools/mes=
on/meson/0001-qt-dependencies-respect-PKG_CONFIG_SYSROOT_DIR-for-c.patch
diff --git a/meta-arago-extras/dynamic-layers/qt6-layer/recipes-devtools/=
meson/meson_%.bbappend b/meta-arago-extras/dynamic-recipes/meta-qt6/recip=
es-devtools/meson/meson_%.bbappend
similarity index 100%
rename from meta-arago-extras/dynamic-layers/qt6-layer/recipes-devtools/m=
eson/meson_%.bbappend
rename to meta-arago-extras/dynamic-recipes/meta-qt6/recipes-devtools/mes=
on/meson_%.bbappend
diff --git a/meta-arago-extras/dynamic-layers/qt6-layer/recipes-multimedi=
a/gstreamer/gstreamer1.0-plugins-good_1.28-arago.inc b/meta-arago-extras/=
dynamic-recipes/meta-qt6/recipes-multimedia/gstreamer/gstreamer1.0-plugin=
s-good_1.28-arago.inc
similarity index 100%
rename from meta-arago-extras/dynamic-layers/qt6-layer/recipes-multimedia=
/gstreamer/gstreamer1.0-plugins-good_1.28-arago.inc
rename to meta-arago-extras/dynamic-recipes/meta-qt6/recipes-multimedia/g=
streamer/gstreamer1.0-plugins-good_1.28-arago.inc
diff --git a/meta-arago-extras/dynamic-layers/qt6-layer/recipes-multimedi=
a/gstreamer/gstreamer1.0-plugins-good_1.28.%.bbappend b/meta-arago-extras=
/dynamic-recipes/meta-qt6/recipes-multimedia/gstreamer/gstreamer1.0-plugi=
ns-good_1.28.%.bbappend
similarity index 100%
rename from meta-arago-extras/dynamic-layers/qt6-layer/recipes-multimedia=
/gstreamer/gstreamer1.0-plugins-good_1.28.%.bbappend
rename to meta-arago-extras/dynamic-recipes/meta-qt6/recipes-multimedia/g=
streamer/gstreamer1.0-plugins-good_1.28.%.bbappend
diff --git a/meta-arago-extras/dynamic-layers/qt6-layer/recipes-qt/qt6/qt=
base-arago.inc b/meta-arago-extras/dynamic-recipes/meta-qt6/recipes-qt/qt=
6/qtbase-arago.inc
similarity index 100%
rename from meta-arago-extras/dynamic-layers/qt6-layer/recipes-qt/qt6/qtb=
ase-arago.inc
rename to meta-arago-extras/dynamic-recipes/meta-qt6/recipes-qt/qt6/qtbas=
e-arago.inc
diff --git a/meta-arago-extras/dynamic-layers/qt6-layer/recipes-qt/qt6/qt=
base/0001-qwaylandinputdevice.cpp-remove-serial-0-handling.patch b/meta-a=
rago-extras/dynamic-recipes/meta-qt6/recipes-qt/qt6/qtbase/0001-qwaylandi=
nputdevice.cpp-remove-serial-0-handling.patch
similarity index 100%
rename from meta-arago-extras/dynamic-layers/qt6-layer/recipes-qt/qt6/qtb=
ase/0001-qwaylandinputdevice.cpp-remove-serial-0-handling.patch
rename to meta-arago-extras/dynamic-recipes/meta-qt6/recipes-qt/qt6/qtbas=
e/0001-qwaylandinputdevice.cpp-remove-serial-0-handling.patch
diff --git a/meta-arago-extras/dynamic-layers/qt6-layer/recipes-qt/qt6/qt=
base_git.bbappend b/meta-arago-extras/dynamic-recipes/meta-qt6/recipes-qt=
/qt6/qtbase_git.bbappend
similarity index 100%
rename from meta-arago-extras/dynamic-layers/qt6-layer/recipes-qt/qt6/qtb=
ase_git.bbappend
rename to meta-arago-extras/dynamic-recipes/meta-qt6/recipes-qt/qt6/qtbas=
e_git.bbappend
--=20
2.35.3

