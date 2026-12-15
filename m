Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2242.1797359137307248294
 for <meta-arago@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 10:25:38 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id 7564540A47;
	Tue, 15 Dec 2026 18:25:36 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id SSBPUvcq5QB9; Tue, 15 Dec 2026 18:25:36 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id 2A3BD40748;
	Tue, 15 Dec 2026 18:25:33 +0000 (UTC)
Received: by mail.denix.org (Postfix, from userid 1000)
	id 54FB0164783; Tue, 15 Dec 2026 13:25:32 -0500 (EST)
Date: Tue, 15 Dec 2026 13:25:32 -0500
From: Denys Dmytriyenko <denis@denix.org>
To: reatmon@ti.com
Cc: Praneeth Bajjuri <praneeth@ti.com>,
	Denys Dmytriyenko <denys@konsulko.com>,
	meta-arago@lists.yoctoproject.org
Subject: Re: [meta-arago][master][PATCH] arago.conf: Add native overrides
 for pipewire-jack dependencies
Message-ID: <20261215182532.GM6542@denix.org>
References: <20261210141531.4136280-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210141531.4136280-1-reatmon@ti.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Tue, 15 Dec 2026 18:25:42 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17802

On Thu, Dec 10, 2026 at 08:15:31AM -0600, Ryan Eatmon via meta-arago wrote:
> A recent change in oe-core [1] has reworked how the pipeware recipe is
> done.  This seems to have created a situation that if you turn on
> pipewire-jack then the pipewire-native recipe depends on the jack-native
> which does not exist in the upstream recipes.  This patch just turns on
> native for all of the needed recipes.  There might be a better way of
> doing this, but this was the brute force way of fixing it to get builds
> going again.

Will this commit resolve the issue?

https://git.openembedded.org/openembedded-core/commit/?id=64c70fc4c6367ec6b198b19511f7da485f874059



> [1] https://git.openembedded.org/openembedded-core/commit/?id=328082e3d0c07a64d4eb275a58455368669f1ce3
> 
> Signed-off-by: Ryan Eatmon <reatmon@ti.com>
> ---
>  meta-arago-distro/conf/distro/arago.conf | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/meta-arago-distro/conf/distro/arago.conf b/meta-arago-distro/conf/distro/arago.conf
> index 46e13d1c..3b203318 100644
> --- a/meta-arago-distro/conf/distro/arago.conf
> +++ b/meta-arago-distro/conf/distro/arago.conf
> @@ -150,3 +150,12 @@ SKIP_META_VIRT_SANITY_CHECK = "1"
>  LICENSE_FLAGS_ACCEPTED += "commercial_ffmpeg commercial_gstreamer1.0-libav"
>  META_TI_TEST_FRAGMENT = "meta-ti-test/accept-commercial-license"
>  addfragments ${OE_FRAGMENTS_PREFIX} META_TI_TEST_FRAGMENT OE_FRAGMENTS_METADATA_VARS OE_FRAGMENTS_BUILTIN
> +
> +# Because we turn on pipewiare-jack the recipes want to build pipewire-native,
> +# but a bunch of dependencies do not support native.  Add that support here.
> +BBCLASSEXTEND:append:pn-jack = " native"
> +BBCLASSEXTEND:append:pn-libsamplerate0 = " native"
> +BBCLASSEXTEND:append:pn-libsndfile1 = " native"
> +BBCLASSEXTEND:append:pn-libvorbis = " native"
> +BBCLASSEXTEND:append:pn-flac = " native"
> +BBCLASSEXTEND:append:pn-libogg = " native"
> -- 
> 2.43.0
