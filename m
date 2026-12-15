Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3467.1797362497784534954
 for <meta-arago@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:21:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=amBruEW+;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=q4eWAndZ;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFICgXK1373242;
	Tue, 15 Dec 2026 13:21:36 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=5stRnYn35IuCrYFHxtnrczccvsqOu0Hgv509ggYAK
	SQ=; b=amBruEW+JzJ50Fov2Fzt1F35vA/kkrgmUjw42ER/dKjlkVy3xC+tblDmW
	i/t77X9kuHJkQrtBCjjl+PFabV/c9iDj48DjM04SYOTbbM3P6yiyadQRifELL6yK
	Uuql2SmBhDZ76K0dhLuGckM0b68lTUDCN0Zl5ItsjtTY/gakql6CUUWBWfD+kh4N
	ZcJRpV1YQQUxvlcWR8b1juzm1Ypn+66yx+8cRhyyqnn1reDc9aFBaV0myKzvGmvb
	45yojKoSgR9V6TvedlrTWTpQHbEbENsc7bjwuAMhQBlAVHnnfMcnRA/mmK3VQuaL
	3PYaoTCvcOIhrsjh6gKe4QeLQhX/w==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010006.outbound.protection.outlook.com [52.101.46.6])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jjyr7ve0x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:21:36 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q0tWe8uAaWVqus6iSfB2r7O3+rcY5KimCuB6f3pnVUPYA4KnNNtPIDlnM7LoWoktYIAZXgVkij1fIbJ8Ts9J8Ze0WbDV4su0JuJ7/tGORoLoiQgaQyU2bMzo+iAuxQ1efDLDoBSCHBzG4MFagO9SE1pMJwLf4yzhpv0aNJM74UPgjIFPdw8o1XMv3OIG2GiQjSKEvzMuIZkQ43Uyf2+t7px3YdlJ6DEyrfuKxYPKglI5HWzGJdE0ctwPo97vbOEHwMWYeaZ7GpBvMZsw/9DJZMwP4BMY5J2yvaV0YT4oaiy3MpD2RSMQp9p70DVjWnomcpwLMXfURKKOCLcEj+GnfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5stRnYn35IuCrYFHxtnrczccvsqOu0Hgv509ggYAKSQ=;
 b=LnIi+SjvGfAShUJ4me4BcKrbM2WytFfvIwj1Fn7Vbm/ZZcKwqSt0RJdYfZyHKLA+r051j/CYtgXtI+BXzOGOoNzfZewtjuyiSAqNo8Or7iAfAc7+XJfQCrMEtrUIbo678JsSp80xP8/RrVEtKKYTYyYPnKM8I3gh6oJLQ36wNBtHwuWR1KSRa0jsGx7dx+ihaH629P4xJ0WyE30+Y8I7CjOiezU6zXRqVXZA7/mCZbcYcqCO/3380QcJnFVVbybLutim9f+r34SQouegVAYhKazE7qxm20yMGNOHKpuU3pAN+lXsD2kNXZouIFrEq3HDEKZmiU/MWxcI4NN4uS0Ebw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5stRnYn35IuCrYFHxtnrczccvsqOu0Hgv509ggYAKSQ=;
 b=q4eWAndZKuAkA6JgTs0mLqJ9GeN5gWiWPfOz2hcCM1q0pJpha7oSjDCUA2PcvtDI3YRdy2nCJso8LLBNsCcBDOeuFngKp6qexgn1DhQxwzeJ7eihNon6Q0i42SXyBTi1Qs+CrNWTlL2rS8Gm+Ou1GDS8n68vlCAAZGZlbz5/Z4I=
Received: from CH0PR03CA0188.namprd03.prod.outlook.com (2603:10b6:610:e4::13)
 by SA1PR10MB6496.namprd10.prod.outlook.com (2603:10b6:806:2b2::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 15 Dec
 2026 19:21:29 +0000
Received: from BN1PEPF0001806E.namprd04.prod.outlook.com
 (2603:10b6:610:e4:cafe::40) by CH0PR03CA0188.outlook.office365.com
 (2603:10b6:610:e4::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 19:21:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN1PEPF0001806E.mail.protection.outlook.com (10.167.245.196) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 19:21:29 +0000
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:20:41 -0600
Received: from DLEE215.ent.ti.com (157.170.170.118) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:20:41 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 13:20:41 -0600
Received: from [10.249.64.135] ([10.249.64.135])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFJKfKO2966261;
	Tue, 15 Dec 2026 13:20:41 -0600
Message-ID: <0b43bbb9-bccb-40b8-8ffd-6515b36f422a@ti.com>
Date: Tue, 15 Dec 2026 13:20:41 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [meta-arago][master][PATCH v2] classes,recipes: Adapt to new
 boolean variables
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
References: <18F18325EC83FB1C.928337@lists.yoctoproject.org>
Content-Language: en-US
From: Ryan Eatmon <reatmon@ti.com>
In-Reply-To: <18F18325EC83FB1C.928337@lists.yoctoproject.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF0001806E:EE_|SA1PR10MB6496:EE_
X-MS-Office365-Filtering-Correlation-Id: 625b7036-6c2c-48b7-e25c-08df5ae09ed3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|82310400026|376014|1800799024|23010399003|18002099003|22082099003|56012099006|3023799007|10067099003|13003099007|261102130727099003|261021123027099003|261022075727099003|261021121427099003|261022115727099003|261022105027099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: mt/zhMWxM9cjyk+GTuyBxg2Bho2IAks195vAksCHoenyHJejm42D7Ubg62MJN7jLh9hysbxDW7mSZ6mvjka/2XIvGma86roZbK+tVKLai/ZjlCYwp5MmAqz2NAy//M1XOVOf1+TJANgsZbzAktiy5+TqdiigK39+zub8TaPpD2sFu8dg6InrJk1yVbMkZ2DSCLCMjvQ1gzcvuqCfUQ+3bxRS2UhQ5iMT/8FUCIQGppcVlbmvIatl/Mqw1StSPVYmlVwFjkhmXnzff0EvCPdHuTffd6Pu33Of36UyG0ppYMwf/d0+GGM/hifXaWOgvfbC66Av0takZCoyVKk3Mz0P/krT4Q+yPj29/mH68lHCPzfq4AwHAxrmdYW3M5D4dOW/ziaFHESwp8rYNeInpXvrCcycZ4c6RxPLMND5LPSYEgZxjnCDYu0Hwj3zlU8616i/bKYtmw7KJsdejIYbFv4Ubwxn5tWQ+aY5wQtHUgvH8Lnqluhr4Mmx9AX+yOAlczI62xPwYusqhs0JMxdxOXuK7YAfqsdRR/x6zj61BxugWCapbyxTXUXxoLWcalU/nKkpazYR8KwDyasoA6ullLchtBsSdy9YzRvAXGiEGlJBP5qOoIXAYLnDbaYS7grf4vfyABFwgTkXeedF2YPJLM/RikTZgkIZv9OV9WE0q/oUFFM=
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(56012099006)(3023799007)(10067099003)(13003099007)(261102130727099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022115727099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AG5lR+HHgeCbOYaCX6dSn0lU3VPRNHGJcGdcZsAiKui8g+a6RKlRNi7TXuGoXXhO2A+nJfYtLPEgJc7ehdSoaTMY3b7QRdp3Sfupo+tLLQ2KXxrdXVY23SJV4yT9uV+LFwTrOUG2KVaEKV1zFvcjkDB93j8DjoodzVxtujmhmea2QYSqPX/8xmVlJkTfnX9lEHzozdI/Gb/lqojMwiQChCBJGnaXewlsMkZG7rntW4MossSn4bLLBProRpU++sMJiwjULNok0YEWjQd8vo6fFX0T+MIe3/8yGerwCeJdaQA6T3p5FSqDtQy/PBh2o4ZyKLIeA7c19IN4HO0DEY14/BGUvAPz6FC8KH9NGVYpbvATX6sUSqysiTBOCkuzBaegdifh1KXDJW4dhDvSfgZhIKz8iKUetn3H0zvEJbkamdcDIghYUtRO6+VzKJxxWqYY
X-Exchange-RoutingPolicyChecked: Nu03z74Ryl7QwZ/Z72n62GQihMue611aQcQ30q5DyJNImy9jaQhtD4kkrIRa/ORVyzUDPg/l5eKmM6UWIjR1T6CAcZ3/lGJoMx5DCYwAW802gV8bEXtUghWpGB+KSIO+WbxATTIW8kim8HS+jVtG8ZYO6smMovHR7bt5ZgV39f1e8LJul8C4C3jsRIFFtb6i9c0NUGlP56aHtaDFBquaDHhMsxge+w0Vzu52itowiKE2r8C92DrShmr1r2mUrnBjURH3Tajbj2j0LfXZQ/SLbp2LKqa+5WPtWk6KPjbRdOMEg7CJhNe4ACxVzbiZ5XAC7nVLL7rpFrL1dsP7wsNdQA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:21:29.2522
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 625b7036-6c2c-48b7-e25c-08df5ae09ed3
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF0001806E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB6496
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NyBTYWx0ZWRfX2LJvqf8brVis
 HwVPsBhPRRFp/HCgTcfLQnku49dNbbudy63AUvVYbaII4A54/XNLByAv2Fo95wGWmyyBYF1JBfT
 ROfvRHuUvnvFUFY9ewtwoHrNbWCMekH5EWAoHIYPULBHfjRYsVov0gYsj/NoQSbCq3iQadoL+Qp
 kl2WAgSyrLhSFQkgLrUgQSliN808sYAzop3vPA681TmyramS6VXUTMzJCsWRBKNaTPtc5Q1XVKp
 fkYTEj7flnqrbQ7VpJwrFQMxKBG3zsBwjvmK6f89twUqxjefGgIFmYRRwVDrTTaCbK3oMEQQgqd
 UEy4k7KOTMmOw7VVM6V/0vz8XLUlF/F/ktmhHQDGNmAFzr3RNx9zWFbA1EkAYMJiTCf78oePN+M
 fk3IeqPywFLiCdYklRNlsDSe3Ofimm0xCg8jZS9puPKRFSYSCkB04w279nDSIzRhrVGcRsa4WIh
 rPxGtsy9wTAJVMSSMog==
X-Authority-Analysis: v=2.4 cv=ZKNCCn7b c=1 sm=1 tr=0 ts=6b219340 cx=c_pps
 a=KOHnGYwbv2QpRqiwWHMRyQ==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=Q4-j1AaZAAAA:8
 a=sozttTNsAAAA:8 a=nJPMMIJY3zIJ9PYU-8oA:9 a=QEXdDO2ut3YA:10
 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-GUID: VrLYV-c5yUtJE42tQNheOgyuH5DWwyVL
X-Proofpoint-ORIG-GUID: VrLYV-c5yUtJE42tQNheOgyuH5DWwyVL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NyBTYWx0ZWRfX73ixo97utxO9
 irchfaDwlopaKw7CJm21FbE5vy92Qhpm+zm+9uWdqmvgeF806AsWg/EdI1KhOaUSLEf6pvZfhIR
 AwwfYEJFjPFBX1aLuBx+DpGq+Pms7lw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 priorityscore=1501 phishscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150077
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:21:43 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17810

v3 incoming.  I dropped a manual change by accident...

On 12/15/2026 1:11 PM, Ryan Eatmon via meta-arago wrote:
> A recent change in bitbake [1] introduced support for boolean variables
> and follow on patches started requiring the use of boolean True/False
> for certain settings.
> 
> [1] https://git.openembedded.org/bitbake/commit/?id=c65a1a3eb2ca0096b16050872599028a2873a3b1
> 
> Signed-off-by: Ryan Eatmon <reatmon@ti.com>
> ---
> v2: Fix bug in script.
> 
>   meta-arago-distro/classes/tisdk-bundle.bbclass           | 2 +-
>   meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb | 4 ++--
>   2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/meta-arago-distro/classes/tisdk-bundle.bbclass b/meta-arago-distro/classes/tisdk-bundle.bbclass
> index 0d18f846..38cce021 100644
> --- a/meta-arago-distro/classes/tisdk-bundle.bbclass
> +++ b/meta-arago-distro/classes/tisdk-bundle.bbclass
> @@ -23,7 +23,7 @@ PACKAGE_INSTALL = "${@' '.join(oe.packagegroup.required_packages('${IMAGE_FEATUR
>   RDEPENDS:${PN} += "${@' '.join(oe.packagegroup.active_packages('${IMAGE_FEATURES}'.split(), d))}"
>   
>   # "export IMAGE_BASENAME" not supported at this time
> -IMAGE_BASENAME[export] = "1"
> +IMAGE_BASENAME[export] = True
>   
>   # SDK images are unique to a machine
>   PACKAGE_ARCH = "${MACHINE_ARCH}"
> diff --git a/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb b/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb
> index 0b98e2e1..0017e2a5 100644
> --- a/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb
> +++ b/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb
> @@ -2,8 +2,8 @@ require emptty.inc
>   
>   SUMMARY += " (Default config)"
>   
> -do_configure[noexec] = "1"
> -do_compile[noexec] = "1"
> +do_configure[noexec] = True
> +do_compile[noexec] = True
>   
>   do_install () {
>       oe_runmake -C ${S}/src/${GO_IMPORT} DESTDIR=${D} install-config

-- 
Ryan Eatmon                reatmon@ti.com
-----------------------------------------
Texas Instruments, Inc.  -  LCPD  -  MGTS

