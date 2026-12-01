Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12069.1796135883484872688
 for <meta-arago@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 06:38:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=Meuqbb2E;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=K7sPlAAx;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B1D14Xr4100104;
	Tue, 1 Dec 2026 08:38:02 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=t3x5F/zXz0ZFn
	hpcAALTQc9CA6sqrNfoUXaEKvpcw5A=; b=Meuqbb2EBPd6c+MOq1JNRjsvQBxW8
	//V50aPUv0HYx7Qb5M1v8DA2VcTb9WheXUioR3aesl2mR2JXp/5fDLssj1ly/Z/2
	vDZhZ9B7ax7cE6aXgFa0UPnFZIOxOIMOqzVRQo0O6F8J3cQZPKRxcz8AwtTLT4Bh
	HRqsCeWbf1OPuf0SEwnbVTzZ6sMZJVCH8/J/x9D+KZl6BCJEwfru71Rko+TCNBIf
	0umU7LgMZvgC5H5EaixXIc3Xz9vGjA3AdtOImK4qF2k8mw8GiKS0nm2T1FYjoWWI
	Wzd9BwafWEwV/ISS36hcxJ6ZMVI5g89tkp2q4pojaQpPU3EEDX2pK+6JQ==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010010.outbound.protection.outlook.com [52.101.201.10])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j9wfm90kr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 08:38:02 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HIQh+cTfhm+MRqnJQMF072Zjuspvi/yUpjXTztu3fhjWpvq+Q37ZLb7IuaxpEhnC3e7L7NZS1VfHLPwFPpS+PKHpe5UVtVgVWcPWseRKjJWmcunKJ0U7Az+5pfg5n9oopgYfkMzKpepbc4K8YncArEXyzNy0YY7dXinRzwHAp8GdIYoSd5X4ztyhkr7Hhk6fU8/ljdNxSEts8VE9WCiHyQacjY4cyoGyVnEvf+jOu15m24eduuWUSi+Rv5oEM4NB4WXl67lt9/Gchf2f9VNTZTB9t3GgXtyCwuxEw7+8pIt5ZDpX9Hqs9VxkhlzBWa5qkCP5HfiXx+IFdVg2w4YDbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t3x5F/zXz0ZFnhpcAALTQc9CA6sqrNfoUXaEKvpcw5A=;
 b=UHlrrJS+OG5oWLQe2uePPguf26UctyFJHZ80CYgB8bNQfzQ50tTn5KHv5HLGI7a2L0XSFz+wwB3SwASuEk8AlKVIfpie+7vxKNMVM8l8GhUmzMoINSupp1VcbPHRW/TGRgOdoHY9t5Cd9kC/fvjRcaOUwo5xENmTeAi1KwDVsaI9voq5iA2xQSFuC/vA03uNbYZIdMOPJ6eP1cG+enYwtav/fj3qXXRlBrNwjHV/a+7Mbe9EZWYQ/nNLM0gTICQ+sjBHza99vuzt0JxEfF9q8v3Wh1l6jF7sntSNVv8waKFLATpyhlW7gVBO/SaUfNzILlpPAavlDTXO5DYJBswl7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t3x5F/zXz0ZFnhpcAALTQc9CA6sqrNfoUXaEKvpcw5A=;
 b=K7sPlAAxvcLUDmeZVlF6hRdr888hzWkhPDqMjc9Nrf9Km058YfzSArlGGiJOog7S26NylIstqUsLbEWGLThUq4wjADTm6iIblAk4nz0z9/4lzIsvsUlLA++9UkCv9Gwp2wsCQpuEFSAlCBcqKgpIadCF6uPjK5drjMsFCW2tKXo=
Received: from SJ0PR05CA0210.namprd05.prod.outlook.com (2603:10b6:a03:330::35)
 by PH5PR10MB997710.namprd10.prod.outlook.com (2603:10b6:510:39d::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 14:37:59 +0000
Received: from PH1PEPF00062F2D.namprd03.prod.outlook.com
 (2603:10b6:a03:330:cafe::48) by SJ0PR05CA0210.outlook.office365.com
 (2603:10b6:a03:330::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.0 via Frontend Transport; Tue, 1
 Dec 2026 14:37:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 PH1PEPF00062F2D.mail.protection.outlook.com (10.167.243.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 14:37:58 +0000
Received: from DLEE209.ent.ti.com (157.170.170.98) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:37:28 -0600
Received: from DLEE204.ent.ti.com (157.170.170.84) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:37:28 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 08:37:28 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1EbSXn3590893;
	Tue, 1 Dec 2026 08:37:28 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xYOz1-0000000HSIZ-3X7t;
	Tue, 01 Dec 2026 08:37:27 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
Subject: [meta-arago][master/wrynose][PATCH] branding-ltsprep: Change ltsprep to ti-7_3
Date: Tue, 1 Dec 2026 08:37:27 -0600
Message-ID: <20261201143727.4160348-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2D:EE_|PH5PR10MB997710:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b70661d-2b04-408f-1797-08df4fb8b1d0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|1800799024|36860700016|23010399003|261009223027099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: UuKAJdpeVQvw4B6BPKUh4PaN8GAeXGClYid3/sHCRpBtO4HDOAJrDjAco+RkEh6hIjFSJaWirJyauqS5/JA9CP+XI9dhgFmPt74Kt3Aee+EUYI4B7sGFrJZ4PhGHPhwewBx5+BiMjBhbmKgQtx4AoVLNHRXOfco8O9UggZSs2mu2pT8Gszd+PrukpA/7cv0V6yOojTcMbG3aCJ0L8UM0se8gvZG/blB8E72U42k9tP0WPW+ZLlhEI04p2YbjuVlfnmSsiLxTBxYds4PLHFvaVhglmW17O+5o9QSw9KWEnf8VQAePDJ0t0D/mzWXSrKytJRFoTe856Q0fWDYb454GVwB+HRSJfi/R/3pDQ4obAnwl43OcgLGGt+JActgkpYPXxkNxjzWG9bS1t6VM2yzPnjTJ6J3YBPALY+fIXDdp2VaVmur3RJBXoGK3oI9hSa9uGGCqzZLWeEsKjEWVmWyiAbIQwYHVwA3Fr82ZHCH0sYE6kq1HUXSIXeZhER2GZBp3ZquzpyPmrHnJE+ciNf1AlERDJ98MydcaVhpwoJ5fqWxWDDH7UHjZg2Rv82tYSoF57Lk4jbN3I8vgSi3m1EkIE4fbs6xNycFe2pWvUOTwCZCWiEzlimsJfmvzhmuakL5crfn+gvb7h0zRKjoY+EZKPB+Q9iaSwc1dHzE+kRIC0tTQSjvwzYKg/NJHf+HDuoLatZJtOsQ8P/Xvh9WeQYS/Ew==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(1800799024)(36860700016)(23010399003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xCcI5rYW3ivU9QcjBlvOqlXEqgDKNraUni2KcMAsCbB7xfQCRzApRZaiESTwU9J5ZHjzx1CTdB7e5kVJAQXIYicQVWL9AdvU8cQVY6CocE+NxrGovnpAXX7c09xelGpwP2E36xvrsh7TaXO4GI+BuiqfH9gg5fKJ9SIHLVwjh+o4mK3KJELzGPmOVP2Tc+/5FZzsRAdrKftOThh9TF36gQbXOpQTGWOs60BimBpjLUB9KXa5Os5dLG4aoDNjiQA7lMb9OnmPGuVZolJMGSyRKbbhnT9zShvxqdd07C51cBDv+OpjqjH1HEK+7vv4STUI7h5Ew6iygUhrCWflz/wZ0eGMto3dfJjAJRnR5qgRUL1s8jlu6kcquGGDKEt+IzRmScpSJZMcJpe6UZcGRb5gCZ5CBVU5FYep+5KBJP6nplyMv1fxImq8wb5DcKlpdgFE
X-Exchange-RoutingPolicyChecked: WJ/aNHhVUYNo5n4I+y2P09pu45i2Axf/fIW4I9A+2I/VFVShd4EFngnTTFBT5+WDk1SaSghDlTAo0WcYGwxa1mrthowUO9bP4offJZBtkHpTZK9Vh6L6aF8BQ9P9pt5q2J3xw/mYJTLbx4+7+GsarA1gy5BHfR9ivp9+LAN+3yCIIeYE9JKdUtgoXshE+HPDJCJ9BaMtytpPztNczLFEoD9uxFISmMJq9t0GpBKLR/t5EbFMZeeSpirVLuYyfWicd60lHHjq1UPlGyLOL46fbjLjxRqoW6sf115iP3fzKUOz5k1ChHZqwmAt3XkEoSqSQUq2JSGH9egodY+rwCBsRw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:37:58.4665
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b70661d-2b04-408f-1797-08df4fb8b1d0
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F2D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH5PR10MB997710
X-Proofpoint-ORIG-GUID: 8oZAqx8EzarUFbz6_z9h8EhqF9up-9_y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXzPGRIHXw2J27
 uck/vTzmPK9t94pg5X1dV9y7Ue/tkRo4nwDcrM4o/h30YEMjRW2U8rpvum1UNzsDjf2T0PZVDT3
 veKQ1UJVsbAMoETKvtKUFwnM1gKWtUI=
X-Authority-Analysis: v=2.4 cv=XcccX455 c=1 sm=1 tr=0 ts=6b0edbca cx=c_pps
 a=utU5wDo5Le20VJoxH2NzxQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=Lwbtq6fYPrljnx3h93AA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX3MVxEcP4qJR6
 Y+DTU7nCO8SwTyHbgq1LrjTErYeGRuymlXV429DlyNbiNV5sh77/jOi76wmj6rSGGsFPGV5XEs9
 pM+aJO7uWzuwMvfB6eXxTjV16CEDwNEubIcNNgGz4cVjjfowUptODa49yigK3xEyQPSO8Xqq/Wl
 6fKjewO46+u9DuW28t0iNMkANrvcDQA5y8lkBlQ82fMo4zNLpaxZ8tzjKN0++BmQVVf5P9bBEN9
 5lIXQQX6HNruYGqymkSRh7h2BOdNuezBK7MnVnLQHr9rOT7/g8Mdiru2dkrvf1vc5UhX3gBMzv4
 lsMOfFXP8vgbrI3XGJbaFb4ET8BpOk9ifSKhsZ/cyD4Uuy0zh8bDGwyc5gZlD7ZL3PgNqx0W9Og
 UYMsSQ/Cwrn8mXxhXqox9EfQPVOHeX94oxkwj/fMtiDEKebwnQ5NoTKhrGF1HOiUd376S6CsGg3
 +UWUw5LhcK00x5dneRA==
X-Proofpoint-GUID: 8oZAqx8EzarUFbz6_z9h8EhqF9up-9_y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 priorityscore=1501
 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Tue, 01 Dec 2026 14:38:10 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17778
Content-Type: text/plain; charset="utf-8"

We are preparing for our next LTS release.

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 meta-arago-distro/conf/distro/include/branding-ltsprep.inc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-arago-distro/conf/distro/include/branding-ltsprep.inc b/meta-arago-distro/conf/distro/include/branding-ltsprep.inc
index c018d9fb..612eaf63 100644
--- a/meta-arago-distro/conf/distro/include/branding-ltsprep.inc
+++ b/meta-arago-distro/conf/distro/include/branding-ltsprep.inc
@@ -1 +1 @@
-TI_PREFERRED_BSP = "ti-6_18"
+TI_PREFERRED_BSP = "ti-7_3"
-- 
2.43.0

