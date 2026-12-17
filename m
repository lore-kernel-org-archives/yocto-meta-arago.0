Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10964.1797470034206537285
 for <meta-arago@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 17:13:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=BDHKOSEF;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=Xl23E4Xa;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNtEOP1449008;
	Wed, 16 Dec 2026 19:13:52 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=X0aHVFRBZnYYH
	+m/yEJIZ0+ZfJe0mnlaSqlqPo7jlTg=; b=BDHKOSEFChaJmcTwz4u5xaR8AAyhv
	9JmVxNUaGWDWdzjd7PSbRyP/N9qV02J3MElVUk8ALO+JuTiveckIiOAh5l0btSdq
	q5FRgkSUreyhoK286wgDGQtsrBwuhOggS+/Ti690WZqXzyr+eWDoS5qDOpxLJsDP
	SgdhLcvTfZdzlyVWF1fLKkeSLCG0j+onkhEzhdwYtsbQboNQXnhjZcPepKVA2HFM
	4hekWjPBZudC2ub3+oP5Zuc+WaU7x8KcQe4jPsau7ypDZi+q32QpEjdij9qe7/Ff
	xnF9obV0yVuvOregBpuUbmi8y11aqsV+fSBcXQPpOomesgRRHNdYSIiUg==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010025.outbound.protection.outlook.com [52.101.201.25])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jkgquyd2m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 19:13:52 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gbzQmPw2gU3JE57fQvkvQf3cuz+zzhYyvbWKDo3Tvh8yUyah4eN7BIgxkgoAjikCmQ26s6/2pv8L9kR0WXiZGPAcs3yMo+WtgZ71dJNEA/pZM3Qa04VTv6itZ8wjUdB61iN5gtJG+6Lehdnhmu0Zm2+H1RZpDaFZZOiXZQdfIhG0lQoUrZPn0I3f5neHnSMdNbOPuLM2bGRjI4oxSudQ5oOwoHo3BQ6S7tNubcZ/oCDew/ObLaHXcu65lbOVC8t7sZe2leTz/npGlM0D5yQHL3UxGq2B9hvMvRvkGN9sX0DcWDbKLFKm358Hsh2GBOmb2Y9B54urBUsh+6qeNAFgKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X0aHVFRBZnYYH+m/yEJIZ0+ZfJe0mnlaSqlqPo7jlTg=;
 b=Ot8Vb23hHpZREG4YS7tzG7UeQLj3Ulqv2rFnNViXMSiksZcxGeUijfzX0UKBSSJeeaIsHSc1AlkAE3LUNnI2HJOIhqPdIDQjy2bMHMe5L3rcnal3rI7Ugx5bwKie6/5nqKAgv0vLyAFR/rYmvC6ZbmzFeXdN7+Qz1II0lZXabHtWMAl0ZcI3czFRWeTEwGugoADbKzSw0wBLuWKM+Hm64kj1ITaDSxwh9QqYzk4N04oqPprdDQ+JGSrEA6TGZe5E2zyj6Wrr1E6Cu4jybKsp5/uSZ5Wwg371Lkn99bwno2GeIRkZ2CnyS9xskmW0bltwQtWr/pNRf6qEfNoOZnseXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X0aHVFRBZnYYH+m/yEJIZ0+ZfJe0mnlaSqlqPo7jlTg=;
 b=Xl23E4Xa/8zchhGrrc4zwoOALLiBgCPGhHKNQOGtZG3V8ag7tvwyqFB4dLNq9gPY1ABS1bW3GShHup7m1SoFw/XGUafzwayTRL3cHH53Vt+mINg+IeK0oUo0eOiWgJxdAE01shgLX1gN8LZBDze9CekkQuTsH5B6oXrRdsQc74U=
Received: from PH8PR15CA0006.namprd15.prod.outlook.com (2603:10b6:510:2d2::14)
 by DM3PPF2023FE2F7.namprd10.prod.outlook.com (2603:10b6:f:fc00::c12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 01:13:48 +0000
Received: from PH7PEPF0000000D.namprd21.prod.outlook.com
 (2603:10b6:510:2d2:cafe::46) by PH8PR15CA0006.outlook.office365.com
 (2603:10b6:510:2d2::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 01:13:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 PH7PEPF0000000D.mail.protection.outlook.com (10.167.243.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Thu, 17 Dec 2026 01:13:48 +0000
Received: from DLEE200.ent.ti.com (157.170.170.75) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 19:13:19 -0600
Received: from DLEE211.ent.ti.com (157.170.170.113) by DLEE200.ent.ti.com
 (157.170.170.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 19:13:18 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 19:13:18 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BH1DIVl441979;
	Wed, 16 Dec 2026 19:13:18 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xe03a-00000008ZkM-3Kez;
	Wed, 16 Dec 2026 19:13:18 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
Subject: [meta-arago][master][PATCH] classes,recipes: Adapt to new boolean variables round 2
Date: Wed, 16 Dec 2026 19:13:18 -0600
Message-ID: <20261217011318.2044027-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000D:EE_|DM3PPF2023FE2F7:EE_
X-MS-Office365-Filtering-Correlation-Id: 08f944cf-da8e-49b8-666d-08df5bdb0100
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|36860700016|82310400026|376014|18002099003|261102123227099003|10067099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|6133799003|56012099006;
X-Microsoft-Antispam-Message-Info: +4Pj3Z7XSnzFHuJ1ZblgErvbhNsJ1LJBgF9eCclvPKS60o68VMjulW6b9tdhS9O/3LRs7I3hW1FZeZTBgcYuGyF2/zdKznMTqrZYZntYhI0v6EN8BIuUC3p5tPfcVUbzblBq9nWG1cpCuM3rKLuCPsGQ7gmLHLS6uyOQwpBcHinGrHUJbUA2tgJ1fnPXqjkpGVLhHTY75EoVHXTwrryfcvY6Eu0SSG5ALQUoGlu3+N5pmX7lCUTOHuflf1O4RmQ1S6K7dAPup5xAZeXMBJBsNeTRZ2ah/edd9iMYvvywT30o7IDrIq7Dfq58kMueX45zv4eCwA1D85iWpcCASZOavozkxDdoh2nGglOYezXuKh4J39BR1eFE1PJyhPhfvjrEWiCpeBphnEtl4rQcD9BVVtcCa/sYUZ5nahVmv3OZ0w3LVZJu19Hsqfk2nX40QXuafziXPLu4kvNg9rd21zko3a6zPupMjPoBxsqF24Jc63yM0Wne8meDbgWPAYJ+cDV8Gb5iYe669jIcU3p00kVvemwfb+n8H84ut1frayEnIttpwUnYdsWuj3hGnQpN9y1JoQGVv+R3CXnKD4IYSP+CHrwGW2jvEs/GZXqe5aM9Bk3DqJwSJPnmhddgmGFl+18i+HRKNEhxjpnkwxi30Ufv9OyuM8CYdQ48XDeCi65wuWZenkG5lkR8gLDKpg3IpmOGa1ka1xv5I56ih45+/neAzQ==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(82310400026)(376014)(18002099003)(261102123227099003)(10067099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(6133799003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cff3BwR7hp4GLuFxaE0DWYkuVDux2TdFlAsUGlxz9K4LPs9kq+zzVefAzgT99CflOqpoITLAF3ajh/z9M25DTBWLCB1+UnR3za9CiqpwQiKA8ZtMlXSC/g5+VYejngt+ohYrBBU8JVRjhiiGI23GW4NiwFoupu5YunFkuwT6zc4KhGHHCeOJTlAMtipp4Jt4EveK7XivRHvH/SQVbv2zWh1Q3GV4xRo2N++CQH0IcU/nodosC5SFXpXob7JtO5DMq7PazpoN064PV7b7ogeykK+SJ36ISkBiqj9lXzI+y4CZJlErQuLgR0IYt+2DVilE3JBcgI3gbihWrQ0LAD8GSxvScnw2E7Dg/zPJxsDFdAsWtuo50N5ObR1zip0KUWQiPnUvhAmhJ69E3rxPswYqzLz6dAlQMhfsPxILFr8hEO3PvGX5p8Ps5BCtb6aotAo+
X-Exchange-RoutingPolicyChecked: mTiFhMaPZ3MiDg/wfrGIsj4+ccxGJIU+6GZGkuMoyeUOBfO29fxuo7zXqzkW7A1nR370yJkNR7T8FATQvVxyVwgtSfodYGzYoyk7RvRfSM0ts9Y8EpZcvGC2k9D+0ES1D/qbsbVwIqV/cG2n5kX5mRbV4a4+vXC7cCHz94ad9K2VbQfUEmIBm7aOK0ydYZBus3+Aje7HB/kuFolk5kn5DVCHYuMYWJxStSSM8G+ooi2FVj8r5YFzr4FZgPSJvs99eZhDf2+d9m5Ch8qjtHkGYFrAZlthoeLo9qGhwHG0bV82aVKsjrdnU7V5g2kCaVPzW28u0ZNHbiq097qXmHys2w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 01:13:48.1628
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 08f944cf-da8e-49b8-666d-08df5bdb0100
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF0000000D.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF2023FE2F7
X-Proofpoint-GUID: Sor-Fa80cga2P0QbOUJSNkFpA0gpeZ7A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwNCBTYWx0ZWRfX7JfKruGjwa3v
 YAdUZtqVFss2wEQdpjRTwBV6oh2hV2XzBXLT5yv2NuenzwADMpt3wbeETtohtUdv7B+Bl6tWzi7
 OM5JNId1mdLVe5r2AgWaPSUp+1O7XjE=
X-Proofpoint-ORIG-GUID: Sor-Fa80cga2P0QbOUJSNkFpA0gpeZ7A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwNCBTYWx0ZWRfX57LdmmzKgMxA
 f1zpQ6r9qMKTMENDfaNPImWyVYzPP5TzdlzirFNumaEHBn81/gKRpwj9ST8ngGHVWfIxoK1Hh7U
 aKkwraLHlzYnEmDkNN/WuZJH3pjQIqWOchnv3xSMoRD/FDWI9lAWr2nGW0g/S69YajTw51ix8bH
 ipanud/42LUtZcIREBbTOWZihawHEeaXqFi2ULlA2LXLSlEeI7hL//tGrNDycJqpT1F4n9Webgr
 H4Ob7OcFbUlz9/CUbEWMozZjqBdIgnp6Z+X3m48WRSduBIzf64hz90NtoZq4xzzc4kX9WmlBfK9
 KCQhqZ+FZ7Y6tEcXjGMh0rrFcaOHEX3cLwhRd7QFoT/3T7iqE2eBT43p1DRsYmEaKL0PM7uwhrm
 Ky5INwcHEJ3PNAAztJ643ZYfTLeS/k1e2rFrEl1dHk/5wdCJNZrz3avio64ZurZG0+tIH2OCYFO
 iLO0V0+6miPpWsnCM9w==
X-Authority-Analysis: v=2.4 cv=Y5ltIReN c=1 sm=1 tr=0 ts=6b233750 cx=c_pps
 a=H5uqiIUNd+JXgmHrF8jMDA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=KujC5XiXuvCYOEHvd_IA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 adultscore=0 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170004
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Thu, 17 Dec 2026 01:14:02 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17812
Content-Type: text/plain; charset="utf-8"

More changes that we need to adapt to.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 .../recipes-bsp/bootstrap-initrd/bootstrap-initrd_1.0.bb        | 2 +-
 .../recipes-core/feed-config/arago-feed-config_1.0.bb           | 2 +-
 .../recipes-core/oprofile-example/oprofile-example_git.bb       | 2 +-
 .../arm-compute-library/arm-compute-library_52.7.0.bb           | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/meta-arago-distro/recipes-bsp/bootstrap-initrd/bootstrap-initrd_1.0.bb b/meta-arago-distro/recipes-bsp/bootstrap-initrd/bootstrap-initrd_1.0.bb
index c64f0303..e79b1116 100644
--- a/meta-arago-distro/recipes-bsp/bootstrap-initrd/bootstrap-initrd_1.0.bb
+++ b/meta-arago-distro/recipes-bsp/bootstrap-initrd/bootstrap-initrd_1.0.bb
@@ -4,7 +4,7 @@ LICENSE = "MIT"
 
 COMPATIBLE_MACHINE = "ti-soc"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 
diff --git a/meta-arago-distro/recipes-core/feed-config/arago-feed-config_1.0.bb b/meta-arago-distro/recipes-core/feed-config/arago-feed-config_1.0.bb
index 927a83d3..9ea43b49 100644
--- a/meta-arago-distro/recipes-core/feed-config/arago-feed-config_1.0.bb
+++ b/meta-arago-distro/recipes-core/feed-config/arago-feed-config_1.0.bb
@@ -3,7 +3,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COREBASE}/meta/COPYING.MIT;md5=3da9cfbcb788c80a0384361b4de20420"
 PR = "r1"
 PACKAGE_ARCH = "${MACHINE_ARCH}"
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 FEEDNAMEPREFIX ?= ""
 FEEDURIPREFIX ?= "feeds/"
diff --git a/meta-arago-extras/recipes-core/oprofile-example/oprofile-example_git.bb b/meta-arago-extras/recipes-core/oprofile-example/oprofile-example_git.bb
index 8d423cb1..cbeec905 100644
--- a/meta-arago-extras/recipes-core/oprofile-example/oprofile-example_git.bb
+++ b/meta-arago-extras/recipes-core/oprofile-example/oprofile-example_git.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://signal_parent.c;beginline=1;endline=37;md5=3c72149bb4
 SECTION = "system"
 
 INHIBIT_PACKAGE_STRIP = "1"
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 PR = "r4"
 
diff --git a/meta-arago-extras/recipes-devtools/arm-compute-library/arm-compute-library_52.7.0.bb b/meta-arago-extras/recipes-devtools/arm-compute-library/arm-compute-library_52.7.0.bb
index f3b67a66..f938d6d0 100644
--- a/meta-arago-extras/recipes-devtools/arm-compute-library/arm-compute-library_52.7.0.bb
+++ b/meta-arago-extras/recipes-devtools/arm-compute-library/arm-compute-library_52.7.0.bb
@@ -57,7 +57,7 @@ EXTRA_OECMAKE:append:arm = " \
 	-DARM_COMPUTE_ENABLE_FIXED_FORMAT_KERNELS=OFF \
 "
 
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 
 # package unversioned .so files in PN (they are not dev symlinks)
 FILES_SOLIBSDEV = ""
-- 
2.43.0

