Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3290.1797361925120746010
 for <meta-arago@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:12:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=EbV0XOVe;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=HwjlYOur;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BFICgn91757170;
	Tue, 15 Dec 2026 13:12:04 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=SrUW4bKySZT3G
	MeoFgTmanPhW85c59XNHFaYzC+f3FI=; b=EbV0XOVe6+MP+9nRqlrQdBgD2E2Ly
	OTfoyBSZrrPu4ohc5DKG4ZuKMT/5I4Oav/l70x+0ivFDXGFeHE74eZS+XrcUasB2
	IbHaOn5+/OrfRiVNHWNSgYgXhTNrfa6xK8GOf0onFVXX8XuDu7TIDxt+WkOHLA7C
	Hs/GB+pIkZFZzcFzSqR7t4Hib4BhyPtYSs4tMmvMjoYvBV/8nPr6kOEQi5c8M7l6
	S9ofUmdm2jLdlSj/TmpbnO6r5w7/+VbXcGpjc76B1ntdUkyzIejTgPC9y+0CmZQT
	caq4JDnXLtF6xQR/7rsAgkTTXTWaJNIT3uQnwd4ipEtufFbOw9dxZGXOQ==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011023.outbound.protection.outlook.com [52.101.57.23])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jk2gxkh18-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:12:03 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JR6GL9J/U60KabmmchOz5i/e/fodCpg34RtYU92HXlnhbtArnIdEG8cxNeEDMIROOjcOmUcZwnUrwM89cZAV6NfiPFh5/sMd2vYz2V85FORxnJzX8cUHQXWhcUNP3/KD7c+O6dchxOP4baTYm32NinPdptAHmbLi6cN7xQH/eeMUOuOftzZiEAsvXVcxMHz+oFHT0rbMUfD2s8hhmfrgbcCGxiL0josM97YBxIDiiWNRwKwnqsQrZMY3TRueRLy3n8pTW6Aatebh/llTiPmENb2kUjFHiglFQPFRzvNYq7d08ep/68bg8CW0np7l8/qIKVF5t0c2AEbI/ChF2dt8jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SrUW4bKySZT3GMeoFgTmanPhW85c59XNHFaYzC+f3FI=;
 b=LChxLBCLR3g35qvJD/TPcKXturQ88QVcu9lHmMBu/8Jegb0+Yj0J4b4LvtPSbgJhQ0ci2BXTwSP9E2mVRYrtYCrXUwe4D1G7i1JGsNq3qaRSQxhnaQ8DlLYhwo9cOYebRMDrYWQ1cFEiUQ7Uj3bWLlyPqW41g0Nz5lXrTSyADjD6kibr0+45WJ2cLfwkVamqx5HQm+YYUdA++eHdbn6St9SW8KAX4uj0teOpOFPWv7wTNJmWd+bn5bMzNUVNpn1tSAp4ELGiVOvSwnsBRhcLwNmEP3WMfpR7nLAdjgW1OSM+VVlvLYtmBhER0Zi9x+f0eWKQwMlnMAVtPcpW7X95kQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SrUW4bKySZT3GMeoFgTmanPhW85c59XNHFaYzC+f3FI=;
 b=HwjlYOursQv3c1sPJOky6AjMlSxtUljSoT7o523urCI+9ecRBBxNpjctfNpKztc/zkRXbgb9G5FKdMb4xk3vmTLBcNP9/lXYFMceLPnhp5DM6wRV0C4Bk4rFhyL4cuxyYbjz/y7XKQNYMkVBd+bfaTM/NN822NkNaxSVAu5REgk=
Received: from CY8P222CA0012.NAMP222.PROD.OUTLOOK.COM (2603:10b6:930:6b::14)
 by CH0PR10MB5132.namprd10.prod.outlook.com (2603:10b6:610:c2::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 19:12:01 +0000
Received: from CH7PEPF00000018.namprd21.prod.outlook.com
 (2603:10b6:930:6b:cafe::3a) by CY8P222CA0012.outlook.office365.com
 (2603:10b6:930:6b::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 19:12:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 CH7PEPF00000018.mail.protection.outlook.com (10.167.244.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Tue, 15 Dec 2026 19:12:00 +0000
Received: from DFLE210.ent.ti.com (10.64.6.68) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:11:01 -0600
Received: from DFLE209.ent.ti.com (10.64.6.67) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:11:01 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 13:11:01 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFJB13A2049486;
	Tue, 15 Dec 2026 13:11:01 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xdXvR-0000000BTcE-0EMR;
	Tue, 15 Dec 2026 13:11:01 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
Subject: [meta-arago][master][PATCH v2] classes,recipes: Adapt to new boolean variables
Date: Tue, 15 Dec 2026 13:11:00 -0600
Message-ID: <20261215191101.2735443-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH7PEPF00000018:EE_|CH0PR10MB5132:EE_
X-MS-Office365-Filtering-Correlation-Id: e4a6505e-90d7-4771-865a-08df5adf4bb8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|82310400026|36860700016|18002099003|261021123027099003|10067099003|261026140227099003|261102123227099003|261026121527099003|261102130727099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261022115727099003|261009223027099003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: bi2jObfH8ympGI8cFRTpVbBHZ/vmsi8JbjvdcubuwJJpC0Z8gA8A8lxSl3rhgjUFvceoB6X/PoHNluoYuK0cJT6KlpTP8zsY0PspWI7UuKiBjfFbujjsRDYjSsbCnlTCK1Tk73wjk4eLBv+ct1hlw3k7HAif1myT+8ukUDgNqOunWBpsGhbgSNHA50U4gmdspvp4FupbieKfabUW1kGRbIlN8eDgzXjpu7Rnb3q8lKxYgQJ14Y2ZG3n0GG15d4BzgrFVtfYLIBMsls+ySr8NRoi+fjFolMe7SKXzD7/UFoyHdfJQzJ87FTxQF5ComUULgUyEilogbAxNB1SiYmUtZvsIp0PoKAk5Tao0YH8XXb6oggWG7Y/4DrOkfigRKBm9PO6RoBcZLc50F/ooTu4JD7nd+e6UibvHk0wBZs+TiqW0SVJIK/tydAHo3doA6yI9b20AVwXqodIbm28SzzqJP3P5BGMsfRMB0o+d3Pl6rINmQ+HGD2WX/VgDsrWlf6D6zI8CbsZ/6BHe7VR9/LTFxOauB/L61HmC28FsAmcrGgtyYp7rzsx9WjqGnRkutflA6YMBDXPj6SeRh4UnPHjyHRaWJuxFibjL9vtsgFtUXcVRhazE8Nu/lBgsPCtx2b7SS5kUqRwX5K00DU1zqTXk6MIGFncXczbzmMNQXjlp96w=
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(82310400026)(36860700016)(18002099003)(261021123027099003)(10067099003)(261026140227099003)(261102123227099003)(261026121527099003)(261102130727099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261022115727099003)(261009223027099003)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gEzjZbfhf5lB3m4cP3Nwz+zKo9Y51YXgFWfvoNxlVB29wL4OdyMTsfMs44gketmBnPL7K551vOCraein4WQFIi0c9xoKK4fPggbRRKztAcAafHLnLBTly7NhvAhAjvEjRW7GF5zb5mjVzkNXzoIdw8bNfVE4qiAgUmC8/fwxm56KcZI6S6R1slvgx8CAkeXnybcnScNmyyZ498vdTffYFd9jEyGU5a45XIe14t20TaXObCsCryVZ+XB5vNaDZkGcGlpJfopCQJ9P73Gx/IUarq87hr/JXudQ7m+PIOFiXCS7uxhtLyCvl4pEgFNITv7oHEJh1aan30O5iOc5Ba0UAeFjbpy2aDpbevnie/MBcBjijkFPkcna2ne9bcQZptVHCLnubaF3x74BPaXJ3a447rzG0K/Cv7saP9LQnllfTvYKvLb2g5fcr55q4GXQaPAk
X-Exchange-RoutingPolicyChecked: bnQ6G2F+C2+LkWzjLPu3djbZZr7FmwRfHze9ku0uZM6+83SU9C2PasXWyY3qP9Y+rJFxXMh6saV/ke6rbrC//+sk9YcAb8iSO/0zZUl8dfwrqHCNqxoXOBVF2DCyL2El9BflbxQBEDnAItjKd8UpUymP3rOhVeBUZW8xkSczpNMaFlZqElH8EF2p55zO7kjWsir9w56FlKBWDZfoWgC/Oy/vNhX6FdlSQNe6tj+Bg8VRF17T7x95ycfhxOoW0PRKUR0iqJgcZIRm1d4u/1sMSx3ZBcwxQ5f3klGqBr7N4ujv0nXde9T5zgPYRmCmHKYYHdNBDYtnI9BHm9irY4Cgug==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:12:00.3516
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e4a6505e-90d7-4771-865a-08df5adf4bb8
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH7PEPF00000018.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB5132
X-Proofpoint-ORIG-GUID: qUxvxzUmzPVQv2AMkMclWc2A0yQTJcOz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NiBTYWx0ZWRfX/CUcRGmWQJYj
 GEhJX5BBkfLCpy94wopxmgp8QA99CnQ4sqQH6CGe3K0Z6+AbxSuud805xxeR0NkLhk9VVWZf2rE
 JAQRN+ANVZN9RBXiNq4siKC7e/yilqmRGsuGROYDDescb2OuWuSwO5R2C40cdUr7Dpnj56Eng0s
 7uiCL+HbBI2H3+UFk+vA5TfJ/NhmK2VXG8TkbOxYsUaZ/VimW+Eq0HnoNAu0UcbvpLANTJffM14
 aZMQIvRkNAtgShNLy41MHKB3pHbiifR1HZwuSYV0+9M0KBDjC1mouqEDGPqRoVv6TUB+DdZvT1y
 vMpylJjYVrKxXDRxem9JSri5uRr2Fi/R4DBQ6SSVBLox/gDV93kBmToqAQl5MkCQaOTDyhx+k1F
 kcXgLhJNaEDTvgBsc05tOn/SwBcg1pHh9SQTR9f48hgaBOqzKj8fmhYZfPaHU+8jYsE5ZdgKZIs
 aefMmEHT/B31MQdNcfw==
X-Authority-Analysis: v=2.4 cv=M/jYuCws c=1 sm=1 tr=0 ts=6b219103 cx=c_pps
 a=n8CZQ1v8Y1OZ9xNCwzzv5Q==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=Q4-j1AaZAAAA:8 a=sozttTNsAAAA:8 a=_-OGGEpICkdUf-87ShcA:9
 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NiBTYWx0ZWRfX7lY+uliJtmx+
 3FmTY6MQ24Qnp5opawfd2t26geSUUP2bFvKU2RJMQZsqZz+eXC2L5VsiFcebTpEbrZItVsANWDU
 vPDArQoPu6IJRi8b/S3df45mQwbIQxE=
X-Proofpoint-GUID: qUxvxzUmzPVQv2AMkMclWc2A0yQTJcOz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 impostorscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 bulkscore=0 adultscore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150076
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:12:13 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17808
Content-Type: text/plain; charset="utf-8"

A recent change in bitbake [1] introduced support for boolean variables
and follow on patches started requiring the use of boolean True/False
for certain settings.

[1] https://git.openembedded.org/bitbake/commit/?id=c65a1a3eb2ca0096b16050872599028a2873a3b1

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
v2: Fix bug in script.

 meta-arago-distro/classes/tisdk-bundle.bbclass           | 2 +-
 meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta-arago-distro/classes/tisdk-bundle.bbclass b/meta-arago-distro/classes/tisdk-bundle.bbclass
index 0d18f846..38cce021 100644
--- a/meta-arago-distro/classes/tisdk-bundle.bbclass
+++ b/meta-arago-distro/classes/tisdk-bundle.bbclass
@@ -23,7 +23,7 @@ PACKAGE_INSTALL = "${@' '.join(oe.packagegroup.required_packages('${IMAGE_FEATUR
 RDEPENDS:${PN} += "${@' '.join(oe.packagegroup.active_packages('${IMAGE_FEATURES}'.split(), d))}"
 
 # "export IMAGE_BASENAME" not supported at this time
-IMAGE_BASENAME[export] = "1"
+IMAGE_BASENAME[export] = True
 
 # SDK images are unique to a machine
 PACKAGE_ARCH = "${MACHINE_ARCH}"
diff --git a/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb b/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb
index 0b98e2e1..0017e2a5 100644
--- a/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb
+++ b/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb
@@ -2,8 +2,8 @@ require emptty.inc
 
 SUMMARY += " (Default config)"
 
-do_configure[noexec] = "1"
-do_compile[noexec] = "1"
+do_configure[noexec] = True
+do_compile[noexec] = True
 
 do_install () {
     oe_runmake -C ${S}/src/${GO_IMPORT} DESTDIR=${D} install-config
-- 
2.43.0

