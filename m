Received: from mailout4.zoneedit.com (mailout4.zoneedit.com [64.68.198.64])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3061.1797361333526178354
 for <meta-arago@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:02:14 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: denix.org, ip: 64.68.198.64, mailfrom: denis@denix.org)
Received: from localhost (localhost [127.0.0.1])
	by mailout4.zoneedit.com (Postfix) with ESMTP id A1C8740A47;
	Tue, 15 Dec 2026 19:02:12 +0000 (UTC)
Received: from mailout4.zoneedit.com ([127.0.0.1])
	by localhost (zmo14-pco.easydns.vpn [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id u4ReiRBwWNpY; Tue, 15 Dec 2026 19:02:12 +0000 (UTC)
Received: from mail.denix.org (pool-100-15-87-159.washdc.fios.verizon.net [100.15.87.159])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mailout4.zoneedit.com (Postfix) with ESMTPSA id 605D540761;
	Tue, 15 Dec 2026 19:02:09 +0000 (UTC)
Received: by mail.denix.org (Postfix, from userid 1000)
	id 0B4AD164783; Tue, 15 Dec 2026 14:02:09 -0500 (EST)
Date: Tue, 15 Dec 2026 14:02:08 -0500
From: Denys Dmytriyenko <denis@denix.org>
To: reatmon@ti.com
Cc: Praneeth Bajjuri <praneeth@ti.com>,
	Denys Dmytriyenko <denys@konsulko.com>,
	meta-arago@lists.yoctoproject.org
Subject: Re: [meta-arago][master][PATCH] classes,recipes: Adapt to new
 boolean variables
Message-ID: <20261215190208.GN6542@denix.org>
References: <20261215183850.2604795-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215183850.2604795-1-reatmon@ti.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:02:22 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17806

On Tue, Dec 15, 2026 at 12:38:50PM -0600, Ryan Eatmon via meta-arago wrote:
> A recent change in bitbake [1] introduced support for boolean variables
> and follow on patches started requiring the use of boolean True/False
> for certain settings.
> 
> [1] https://git.openembedded.org/bitbake/commit/?id=c65a1a3eb2ca0096b16050872599028a2873a3b1
> 
> Signed-off-by: Ryan Eatmon <reatmon@ti.com>
> ---
>  meta-arago-distro/classes/tisdk-bundle.bbclass           | 2 +-
>  meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb | 4 ++--
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/meta-arago-distro/classes/tisdk-bundle.bbclass b/meta-arago-distro/classes/tisdk-bundle.bbclass
> index 0d18f846..91973e16 100644
> --- a/meta-arago-distro/classes/tisdk-bundle.bbclass
> +++ b/meta-arago-distro/classes/tisdk-bundle.bbclass
> @@ -23,7 +23,7 @@ PACKAGE_INSTALL = "${@' '.join(oe.packagegroup.required_packages('${IMAGE_FEATUR
>  RDEPENDS:${PN} += "${@' '.join(oe.packagegroup.active_packages('${IMAGE_FEATURES}'.split(), d))}"
>  
>  # "export IMAGE_BASENAME" not supported at this time
> -IMAGE_BASENAME[export] = "1"
> +IMAGE_BASENAME = True

Is this ^ correct?


>  # SDK images are unique to a machine
>  PACKAGE_ARCH = "${MACHINE_ARCH}"
> diff --git a/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb b/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb
> index 0b98e2e1..0017e2a5 100644
> --- a/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb
> +++ b/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb
> @@ -2,8 +2,8 @@ require emptty.inc
>  
>  SUMMARY += " (Default config)"
>  
> -do_configure[noexec] = "1"
> -do_compile[noexec] = "1"
> +do_configure[noexec] = True
> +do_compile[noexec] = True
>  
>  do_install () {
>      oe_runmake -C ${S}/src/${GO_IMPORT} DESTDIR=${D} install-config
> -- 
> 2.43.0
