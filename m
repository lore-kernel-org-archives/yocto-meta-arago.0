Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22947.1796915871972789347
 for <meta-arago@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 07:17:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=EcT2YQiF;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=BsL2xeFU;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABD6a13142114;
	Thu, 10 Dec 2026 09:17:50 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=S0o40FQgcdUP0
	B5h1sZKgoO0RNGqR2PLuDjX8D0cPlc=; b=EcT2YQiFM+KGnvg1cASD13nybJAkQ
	GO5p246pr9MoKMZoDbwbsK9MWwRCbT0gvCyxYmuEaoqk40AXhatKcFjvj8myv29y
	G5H2qiftzvKpKpURDNcOca6n/VIYpq/OiSWINl//KLUIsY2CSo7D6GSDjDn97o+a
	dAlHF9J+Bn5UzDj2rfJJTON2uv0GpCWrAlEmv2ftr9z/aYGQx97JuW/IRqcjRYQR
	cBFsIb2kqUZm5Em8hvY403yCKh4O2RBQmfXaplIeB1LMGR4uw1BvaBDzZE/fIHMf
	52xE7cpyHl/YLOwVt0f7QwGV25of2NQV0B9KDJwQOBKDYzwyQxuzQmkwA==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012035.outbound.protection.outlook.com [52.101.48.35])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jfkrduqga-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 09:17:50 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UNc4NKyUI8XLrjZmb0JQd5imoOKXteaXFazcLAk9ulDpowkGOmBTm2wq3OjR/pQCFBEcAydW4fPQTyZ01oWTANC4pnpTpFQhlr53vdMxZ+Fglc4OEd5VZcy3daLQFK2veEC4cpUu69qB5oIHfDHpxb/iWawoYlMI/rzWZZbUNy5wBcUFce+VrHjEW/p5AQWao3ohHgeJLKQg0zNH78QY13e88r5T+4Zij1NIgLSvrWmtaB+vyln1m05GtxK+GD0GLGtvWx1FFURvYBJxIcDq9lk49xt4Sa7ZoR7nt+UcgyJELSeve1xncQZZZxkA0L4A1eHzqZ9dl+CYW3kym2ab3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S0o40FQgcdUP0B5h1sZKgoO0RNGqR2PLuDjX8D0cPlc=;
 b=SrUPH+dDzh7j8oXnQ3YNBbKqvlzbn2FQPLND09FH2EorhOdZ2eEIXik1NF5o/Qj8x3IZiS8AnELELJX7PCEHR8C7QLERwrgoQ/byqfCpwLdgJvMNz2jAuN+bxeaqmko53WTdhztTFt7tWIFMz9aarFowJinovS+FAp9T6ZmRq/YzmMfbzxdqPIVHptkBBKGaQAP864uOWp9qoZvA5yCsP41biPinU9mC/DPOemausB+4+l+nA9Ql0cwczI1CZgpDWZHfzGnn677wae3qiFbB2Fmz7EhPGQ0D1sbumFgjSGuwUSx65HAZaA+Ekp4edlRrwN4KGQWnSFJJK9qhMdUJrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S0o40FQgcdUP0B5h1sZKgoO0RNGqR2PLuDjX8D0cPlc=;
 b=BsL2xeFUhlXH4WkY3cqs1dl2PTn3NxwCasrjpU6rZfIZT3xBlpy7fEgSbjXfAgeDHr9rUvFhQjfIUUB0y+GDTkaCchGwsXLCbIgvDWCtEDRZxAR7RrsvWzkcftPgILGBscL0wLRwYXchAY3wgkm6TxQFRC4puZNNgekRntcqm7U=
Received: from PH8PR07CA0028.namprd07.prod.outlook.com (2603:10b6:510:2cf::23)
 by IA4PR10MB8634.namprd10.prod.outlook.com (2603:10b6:208:56a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 15:17:48 +0000
Received: from SJ5PEPF000001C8.namprd05.prod.outlook.com
 (2603:10b6:510:2cf:cafe::77) by PH8PR07CA0028.outlook.office365.com
 (2603:10b6:510:2cf::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 15:17:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 SJ5PEPF000001C8.mail.protection.outlook.com (10.167.242.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 15:17:46 +0000
Received: from DFLE214.ent.ti.com (10.64.6.72) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 09:16:38 -0600
Received: from DFLE214.ent.ti.com (10.64.6.72) by DFLE214.ent.ti.com
 (10.64.6.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 09:16:38 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE214.ent.ti.com
 (10.64.6.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 10 Dec 2026 09:16:38 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BAFGcNV445678;
	Thu, 10 Dec 2026 09:16:38 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xbfss-0000000HOGw-00io;
	Thu, 10 Dec 2026 09:16:38 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
Subject: [meta-arago][master][PATCH] check_yocto_rules: Adjust to new layer changes
Date: Thu, 10 Dec 2026 09:16:37 -0600
Message-ID: <20261210151637.4144871-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001C8:EE_|IA4PR10MB8634:EE_
X-MS-Office365-Filtering-Correlation-Id: 3da54c48-93d6-4c05-a859-08df56d0bece
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|10067099003|261102123227099003|56012099006|261021123027099003|261009223027099003|261022115727099003|261021121427099003|261022075727099003|18002099003;
X-Microsoft-Antispam-Message-Info: t8MrInAIzuUD71hQ6CL8vbXFqkt+DVd5/bUywoOl3VZhGnioO1Bg1yrhyarlutVZqPQ0f7LOhN31NZSfCxWzOkCc2gyIWlXX0Czq5fRTQSnx4k1MGaPK0rKqjsgBziIKcuzGBU3OZESByK4d8aU4TJCdALy8omhPvsFYIH0RedB2gRjWou/+VnMyEf1JhncP/fjulax/khs7/Izj+vOcePmPfekMGTWS9Og3Wz6hlo5wb7BVjCAfAwZPC5IhR7dn/npT3rbaJHDGUpSk+EqMLfoP6vLkgoGU+eHEXcc9GDPWl7f5tIO2bqDanUVBj9fxxdlWo2Cle8uNMtCQ2YC2w8CmoZSrCSMTG2Uc6VA1aJEHvyji0XDi+Adx6Qalo74mD8LvhucHwRC40gA2OSBt6cUTTPYYIf5mABJx5DSCjH3udpMT8n+YdIOjrbDbHoU80ru4+Ef2p7yZhW82IYC8+za0yHXOCG6qLBqV/7LSJDcQgUJkcc6H1MHGEP6/t7GqMVuRJbPw8Rc38mVdgzzkbHSL7iYJSenWfp7XZzFkrJEnvcCGZb8UAXbOfrqEggDhp3qv5qhOYHL+/n8fKNqKZzFquNNF/NsMd6D7zPDdO8ZklbxRDaQ9t8t1bJqBh+1Zyces5OUMK3PN8zOWOhzqJD3HF4dj5LxQhy+qoQfK6NQIeBhOiNGgK1LvBdQq0aVbYYnK0dajzgYhzgqQQmdmwQ==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(10067099003)(261102123227099003)(56012099006)(261021123027099003)(261009223027099003)(261022115727099003)(261021121427099003)(261022075727099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 4aDwGKnQZoJR1E6lDZp221KJo9QUpaeC+x0xcSt6N4JMzygi0bIst9GUtvPyl6tEYzXbPzKrl0j/AoRmAsV6nn+lAFa9LAxC4Z1klKYZfGlch/vKowCqDiJJO+Ez5Ef6WnUO5i2h1z9fiVX66IdrlHoWBIwEpPdMLXT0XIQ6c9FqJzi8jN3pP8UgChndZ1elzI2avgqd6pibENM7a/yyoDPuEiCKQF3JT0wkPqQWvd4F7r81g9hs5MxYDj2ObiMSBIiIoZ3fLx2fJBM5dpsD0V2StaBCYCCqOl4YtrV1IkyGwSrV3Af+SfTHMM1QIMuLUZ5ktmUlL7mLqSbV0iNFRuGWa6KmeJ0kkkJ16YrY6gdWJGCfyVlva//EkbYaFSEpgJJOz2arXPRKNfCCEPYamftswpL2G9C9A/OQGgnoQ6Q7xb/6cRe+mVMaFtGRBEiC
X-Exchange-RoutingPolicyChecked: RAKE4wjvdzr1xsDP2CxYi29Je4YZgCGdvzawSCDasRLXZlHa7/AemIEcw6YEIqxUPnbKUhZ71MGueOI65TxFBvQ5nW04OpjGKXLGO4/nRzxj541EumHu2Po79yszTuf6/nowIpXH3bZgeMa/T+LjQ9xzpdUlga33dE92QOCYK+aSgQQS7ehu7xZ0nS5Crvcdoy7zWoay2UZS2t65lqzEtJEoiEUNP3pnVC23ggkMfa1C++mlWmf8OZxdBTZdPy10giMyihPts+yvhBk3d5AFd3Syu8XhuPgyVeNRW1RLvRm0r0Y8aejg/6szrYEtetLoANE3XTkrE/dFg/xKZt6PGA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:17:46.2938
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3da54c48-93d6-4c05-a859-08df56d0bece
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001C8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR10MB8634
X-Proofpoint-ORIG-GUID: Qc0XEkXlY8thN9vwNLBrHTvRRutRlUYX
X-Authority-Analysis: v=2.4 cv=acz0Dhot c=1 sm=1 tr=0 ts=6b1ac29e cx=c_pps
 a=SJ7/6Usf5opWGcqe47ja0w==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=9jUKbPa14afTNMjLdL4A:9
X-Proofpoint-GUID: Qc0XEkXlY8thN9vwNLBrHTvRRutRlUYX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX9dou+lJlJPYg
 aRnEBvtojG48SvwvUsm+5i9vdlODwoEqfZ+XDq0FGwDg2vWTvmy7Qt54KePfQz5rJrHiqkLX+Qm
 RLaAr5QTB5Ax5kId+dWVjhs/Ym8dPzKsRTfsXiHStuAIRPrYrDvdYmLxm+V8MivZiDL/mXR9u19
 wH1ebQCT6bkvbZrB09yWSgEASJJgLnj/DaSCOXiEyuExm+7uClCSPu5C6Mq42jPwZyr/eIG8aD6
 BxKQOpsYK0PkDTYH5cERk2MEIh7slaRn9FlhJWhwE21L7We48knvp/vLGiMFlmtjC4MZpeHuZFH
 Wl4C9VhPwL5sH2S15fnjEAtGhT2i110o21OOITvBBCVflyrM8bZhie6a+vZS6+CTFu89Vk7m+M3
 wiphp97gZjyUG8b5T9pXI5hKXgzt/mvJ+ZtqONpivbvmWb7c3ex7Xg/ukcTQssrBrRBxC5HWMgU
 XJRQtBeLfYpO15wicxA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX5W+GDkZ7xbWw
 P7fMtCNRwOajrbkQNRxrBz52GuWuDRcg7vIHKgsfBtWjOyZ/+iNWc+92VX+zFasakL74qnDXmqP
 Csw4lWAtGweQOeXc4xigKq9TEH6DaoE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 suspectscore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100060
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Thu, 10 Dec 2026 15:18:00 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17794
Content-Type: text/plain; charset="utf-8"

The dynamic-layers changed to dynamic-recipes and the layer names all
changed.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 check_yocto_rules.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/check_yocto_rules.json b/check_yocto_rules.json
index d3add97d..819ea250 100644
--- a/check_yocto_rules.json
+++ b/check_yocto_rules.json
@@ -22,9 +22,9 @@
     },
     "GUARD-1" : {
         "skip_files" : [
-            "meta-arago-distro/dynamic-layers/chromium-browser-layer/recipes-core/images/arago-default-image.bbappend",
-            "meta-arago-distro/dynamic-layers/selinux/recipes-core/images/arago-default-image.bbappend",
-            "meta-arago-distro/dynamic-layers/selinux/recipes-kernel/linux/linux-ti-staging_%.bbappend",
+            "meta-arago-distro/dynamic-recipes/meta-browser-chromium/recipes-core/images/arago-default-image.bbappend",
+            "meta-arago-distro/dynamic-recipes/meta-selinux/recipes-core/images/arago-default-image.bbappend",
+            "meta-arago-distro/dynamic-recipes/meta-selinux/recipes-kernel/linux/linux-ti-staging_%.bbappend",
             "meta-arago-extras/recipes-extended/sysrepo/libyang_%.bbappend"
         ]
     },
-- 
2.43.0

