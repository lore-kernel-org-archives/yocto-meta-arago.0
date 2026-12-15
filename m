Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2544.1797359991490109564
 for <meta-arago@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 10:39:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=jSZID0Rj;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=Yj+Pz7Kz;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BFICeg8248936;
	Tue, 15 Dec 2026 12:39:50 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=2h/i0Fw+VoiCR
	vDt7EgEASvRplHx2yipelJ0F96oK3g=; b=jSZID0RjEnKFtxiVWK+3r8EihPiu/
	dCtILtjDRflRfd3EBhyqZY3vUilb/62VPgbvAKjHzPaN7V7UlfAs0PGeurgqcsrf
	8xqcts8NvNA8vUseXG78i2eK2eIyiQAOg9m5CS64GvXwCGL9pa8tjHVKuyWVe0Qe
	9fPpD560u0ntqmdSRlasMLxmWkw88xu4Bgdia5xXZUDcONpQLZcvevGSQdTm50F3
	S6FSNoOPCm4nBKwGP9m5fOINPJ04GCdeVxhSocA1lwcoNV7HUT2OeBMXAmLiM/4N
	nGlcBO3A/owGe9Rbeog21R5zY0QRdcqFuPDROKbW0JKV2oeH126Kv1UhA==
Received: from ph8pr06cu001.outbound.protection.outlook.com (mail-westus3azon11012032.outbound.protection.outlook.com [40.107.209.32])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jk2sfk8b9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 12:39:50 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H3ttBc9GYlq19HfDhVYAYABlhtdpLksEztQnngx85gZ8odjdbjc9o65bXbOLHw7DCc6epK9u+g22R/heR2OWEs7OmzXQt+OOgRvylv2DLmhKPcPgzDeS4qtVFL3a1nH54ZmWjuew/o6rxKCsEeg25kAqFgGpPBdg60se6W2Fc1oFOEnIPf+qqZR8l9/Za2AFRzg+aLup3ohtFqI4fm090eTGGyQrBfLpkoaPgURfMo/6hqyrfnVj0KWR668xFlLweK1bcFVDv2QuwnTcdrQqXFxhXMkpNYhYi5eA3MM1Rr8ISNHrEZRRKTFoT1GfRa9JPOoFz5zJp7w1s+I9kbEMcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2h/i0Fw+VoiCRvDt7EgEASvRplHx2yipelJ0F96oK3g=;
 b=yp2QNzuYqoW6oCVjKcLSR1VUFtL1tfLIHRUjN7WMTFn4aVgKxOmg/iloYKqu1YHe7m5pIBVNSWMoYHpBkaldyhhd6Az+xYNj2wu55d0ktM1J1nQ5kRW8S94PHeokldu8F1RCMEPWVtZb+fllUjOy+ORvC1FKgvoI90y+PGPg8Nl2ACiSNwDKrnPvVG8oKnvBKCGg3TCN2mEyC+S63KOy7qunR5nB340jmPc3WAlYQwswspkFPtlYvWnYhQBgakUrrqTwAANVXLoJybSSFiGQOoW4wNdhoQcVTG8EpaBWpE4ZMRMqTNpB4+nN90qwkp01KIhl3ag52WLuCBsAsQ/iKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2h/i0Fw+VoiCRvDt7EgEASvRplHx2yipelJ0F96oK3g=;
 b=Yj+Pz7KzgbFmMbufs4pWC43SgOp30J+2iF3FTBrPz+5Anm/jmJ0EGPMJ5iW+hl7qBGmNuHjzwv3O0ikI9c2dlmF7lGKYNVrymlTMFdIZdfdbG7owrw1lfw2LaxyrgqD3vGvnVfmowMdhr49d/1FEN2Q1fIG35uvgbOob1V88Epk=
Received: from DS7P220CA0042.NAMP220.PROD.OUTLOOK.COM (2603:10b6:8:223::35) by
 EAYPR10MB997950.namprd10.prod.outlook.com (2603:10b6:303:2d5::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 18:39:48 +0000
Received: from DM3PEPF000265B2.namprd02.prod.outlook.com
 (2603:10b6:8:223:cafe::76) by DS7P220CA0042.outlook.office365.com
 (2603:10b6:8:223::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 18:39:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 DM3PEPF000265B2.mail.protection.outlook.com (10.167.23.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 18:39:46 +0000
Received: from DFLE206.ent.ti.com (10.64.6.64) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 12:38:50 -0600
Received: from DFLE214.ent.ti.com (10.64.6.72) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 12:38:50 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE214.ent.ti.com
 (10.64.6.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 12:38:50 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFIco1t2004473;
	Tue, 15 Dec 2026 12:38:50 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xdXQI-0000000Avd0-1GAC;
	Tue, 15 Dec 2026 12:38:50 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
Subject: [meta-arago][master][PATCH] classes,recipes: Adapt to new boolean variables
Date: Tue, 15 Dec 2026 12:38:50 -0600
Message-ID: <20261215183850.2604795-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265B2:EE_|EAYPR10MB997950:EE_
X-MS-Office365-Filtering-Correlation-Id: 7c360891-310c-4825-90bb-08df5adacaea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|261021121427099003|10067099003|261102123227099003|261009223027099003|261102130727099003|261022075727099003|261022115727099003|261026140227099003|261021123027099003|261026121527099003|261022105027099003|261028144727099003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: LhHB3o1aXIKpI7Pxdij7/pIwmM7skRjEkkcmq264V3PIc2wRmKFDEu9CpTq5qqeAU+A3P2zHTeRCFQwkGmOrFgfYOIbLVNM7B11jLaXh5q/1RyFCIlE9B+8MMFy11TJRYS4+qj1jU5i4CXnBpafc1mnWLXaLnsAXr75Qyd+PO5P97YhFkqh2xwMDEjO0izNxJN49ceeG6kyQOfvIm7ILYQOtHmG7Q5QdkKpCsOf2WZOPLujmbQW1KkV74Z2tEZFJE91BO1GBXr1CXiwBBOjl597KEYBiz6qg/fJ/TYA1mW9F02DzsKO5Wks/qNWfloqYIE/3VeixKrgLW9bPYQCrcUNcZpX9sBqmaJ1Vod4lkt8VFFEUvzGTPzHtcZyoKeC9mA4cXZWQ0nM3WI4vY/bDRRqgADz/DADVqtvEbj3qzlpAXvr3TsgCARpci2d746P/5RwkcXyybEVDiNnxsYc7f6e2rrlWsiA6NV5gjZqM9sfdXN5GzY/jlyv7FbLfo78yADHKBjxou0yFsYaz7mPWyeTst570pgoOFk8oKL7OyDqfJEx+Z5GG74Lus8uO5R/Lajw0fgZwjp3UIb5ldi0vZt5ipRpStHacZGq3QNETILOS8MDpM18vIybtv7kzjVUAu+GK8wVy0Ven22f05xODpFV7hXhyCZyZxvZO6f+nnqs=
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(261021121427099003)(10067099003)(261102123227099003)(261009223027099003)(261102130727099003)(261022075727099003)(261022115727099003)(261026140227099003)(261021123027099003)(261026121527099003)(261022105027099003)(261028144727099003)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hTA+Ha82MqNSHOhSz01FjYrIjbYilKP6Gso2uPnL3nRYk/Z31y56vH+xm03YPiksCtnyS2cPnFbwYcW1a7mbtQayGft3vXJGNgXwTWQrD+yTpDW1QRDQ8NAXNkXm88Cv3LrbgHmOOmL/ScgQKnusFLzAJapE/tH7y5XDalyfdi4FLZNe4oFSKKHy3g/mCoPWvkP3jhGWjKjIbdEBN0bPZYW9Tgyqoh14Xe7mFfLN1+EaXTgpmrRVS7xwy7PZ8vEGMoj/veUjH+FYqnMwOSmg4TtxShg5QaL+m/FwiEbHOzvY4pg3lwB8u+uKlMQ18H4n3/2O781mxjyKqH5ArqooBPqFXd6gRTJ1MMrB+k44rPT9ZtwUs5Q7bYnhX9a4FKdz245kkIyZIvnkPUeHUTvkQ1eBFnev2z+elbNcprSoKlPAtq44gMan6bQlfyfiP03X
X-Exchange-RoutingPolicyChecked: SspJstyb52i4PkkUDllWh92jLyD9Pn3+Zu9e9U1kFIChCcEpzjaNVwgkuN2lxtAxLUMfFCL0+XANcJkN0BWnFCpwhZb002B2+urKnnBDmlzw2IWBQZ4PaLztY5/efHttDJEqGt+o+Bznfhj84P3vyQK+ET6+Xj1QxS8IX7CvcoVDL7+5doscZyQHVo3OfJNaoHnRxCIelX3iscOrRXBaAGkH71IPZzm99WNpHAICqUTtSZFzPVFfZam3HDif0fbDYfjxXvWY9tyPl3lLlyoPaSy0AjaDq/9N53kMtgH/kscbG9t6JszDVs3AgcZaVyUJbzbQq/vuK+ehz1stmqTUBA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 18:39:46.2693
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7c360891-310c-4825-90bb-08df5adacaea
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265B2.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR10MB997950
X-Proofpoint-GUID: L1Y3824LsdFH92e-9kioM8mQ_Rwa7bmm
X-Authority-Analysis: v=2.4 cv=YIAKWhGx c=1 sm=1 tr=0 ts=6b218976 cx=c_pps
 a=Eb813/LJkoRL1pr8t+D1ZA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=Q4-j1AaZAAAA:8 a=sozttTNsAAAA:8 a=_-OGGEpICkdUf-87ShcA:9
 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX0LWXUn6nsVw9
 9wR2rtqHY0S5Kq/XMr2wWM7kEfsP+oYotX5/g/OHbBw7FDJ1Muna129rLZa5WLl4Pfpd8Fc/9Gd
 bBAz7ZLv2JiycTEOTdA/1oz/0V+aKTkzXJ3q+rW5hBpnJ7Q75HI+o3bgfZpX+WmXHKb9Y/TkxOU
 ZHBD4ojJyoP4nDUnT8o5yqdDXugpdtgJBEVVm0wrhUFQRz+2donTWQK77nCpZ1XxLKdVaZjnC9Q
 onj7nl3Wcm4jUDjhD/r3z1cYPg0jEAczojYlkZ2rtzd5YqY7QGTqM4tloJmeUM5equv+DJp6Y03
 5rk0DR+inhN8NwBlcLK0YrZlZmt/H6wY0evyRcxB6I4klJ5iOyEQskJx9ug4BV3vBWNrof6NM2H
 mUl/ysKqqthlRBu2FeLv/cKUzabJKTz9CgyhnF5CR9f9UcT8TJ9A7HMydewB6Jt+bqZfolFQ2FO
 otAUBTH5pHgAKs3Wnug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX1gw3vuX4B5rt
 wsQ8229tep3XuQ4N2aN1e0O/vQT5K9DJeOdhW3jmr/6PJUVMl41jmaVaaYqG3/jom9zfaxpxl8w
 qMT/gTCFrkxLMGjkVHtlL6SsnLY7WC4=
X-Proofpoint-ORIG-GUID: L1Y3824LsdFH92e-9kioM8mQ_Rwa7bmm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 impostorscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Tue, 15 Dec 2026 18:39:52 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17804
Content-Type: text/plain; charset="utf-8"

A recent change in bitbake [1] introduced support for boolean variables
and follow on patches started requiring the use of boolean True/False
for certain settings.

[1] https://git.openembedded.org/bitbake/commit/?id=c65a1a3eb2ca0096b16050872599028a2873a3b1

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 meta-arago-distro/classes/tisdk-bundle.bbclass           | 2 +-
 meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta-arago-distro/classes/tisdk-bundle.bbclass b/meta-arago-distro/classes/tisdk-bundle.bbclass
index 0d18f846..91973e16 100644
--- a/meta-arago-distro/classes/tisdk-bundle.bbclass
+++ b/meta-arago-distro/classes/tisdk-bundle.bbclass
@@ -23,7 +23,7 @@ PACKAGE_INSTALL = "${@' '.join(oe.packagegroup.required_packages('${IMAGE_FEATUR
 RDEPENDS:${PN} += "${@' '.join(oe.packagegroup.active_packages('${IMAGE_FEATURES}'.split(), d))}"
 
 # "export IMAGE_BASENAME" not supported at this time
-IMAGE_BASENAME[export] = "1"
+IMAGE_BASENAME = True
 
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

