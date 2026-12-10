Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21721.1796912514952535938
 for <meta-arago@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 06:21:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=A2PQA9+V;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=jWUvknmi;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BACJJ7g2550778;
	Thu, 10 Dec 2026 08:21:53 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=QMKYVk0iLQqv5DI/cVh0mZnpoR+QBGw9EsRBuiYMS
	7M=; b=A2PQA9+V5cUx8GOF09aXK2Vr7mUVzOfMXPynv4k2ltEFUHYMjGNL0Sb4X
	O2JzgeZoARKVSSurgA6kFDhsERKzB4Q3EsmTz5dTQOuEDU2daL6SwVtRweWEPqJi
	SRzKIF3OjqmGqt17P/tp7tSCnfok90jx86iRbZyDa1C+85qL85c0CF96DoR6NUhR
	doij63zWQ2rwg1r4kLXSHCqbiQw2n7azprjDNCHHS86vcfc9OrHwlMbTtay7KBYA
	ycb+4MqGCKIO47COKK57LdXU4RLYglnl1Pt66qb5Zu5PW1xDmPf97jI/RS/RViFw
	q8KEtqmv6ZH3A1H9geKPLpHXAKF3g==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010039.outbound.protection.outlook.com [52.101.56.39])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jfqjrt45d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:21:53 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bfhlTwpcGG2/oGl8szTvWqw1FC99nRIjCThe0bxEuSeFKw4F7F+QTHpA5a+7qIzjD21/6/Wp9jwcPKqelb6nObuLRbH/r+x9gmC07m2oHOFa7tcZdE4EB2QaX5l0+pzneBR+8jOR+OxWs21JwMyv8eTBovMAKsZatdYpEeKh2b/Oi7U+8TT7FQLSmF/FxQ98bY90VkbwUwI41Av/G69t9e0gYz9Rmjuy0gxWWNEOKiR00MMZ0pGbdlSHIkmmsqoobOcUKEjWYrqOL6bi71z5xvEgXlYvTpWDcAC2ccND3iX8M8HEyIa4Oeq46igdD4DOQsE5VAF9jarpNJRUrvN+UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QMKYVk0iLQqv5DI/cVh0mZnpoR+QBGw9EsRBuiYMS7M=;
 b=HhCv29euKOtSTDyrLXj2mSm8QkCFnh8c9bbIyyllHKf4P1+7pbKVosILCUEf3rLCeg9CypXwIUIcsAbmp2Au4tv3CsLCuiNRK2+j+yIJ7keKdIKlSo0xoOLcdwHR2B6ZgiRWyQTjB+FrDXoLetNg9KYpKRpePYEDKx/GMGjmiUECEyyLdH9SfpuKaHih2e1Yb2wGlqblzV8R/f1ghWc62Umi2BLMY8qpr+rhOqt5nPiJVtgydeNPe2gfPzGEDOATmbn7wv9PbEU35zUUwQiE5Lh9UBhjGqnnFiJtTYvKPIekLPBbljTmKGQhYntvR4rR1jebcCwGBHctDhDuhHI0ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QMKYVk0iLQqv5DI/cVh0mZnpoR+QBGw9EsRBuiYMS7M=;
 b=jWUvknmiJowrhR7f/eFzPMV/z3FmPsj6p5lP7+IfWp/yIHjLusqJe6l5EKXo2d+2Tjyr9oQeYWaKonsj249rGLCDua4tWHvEX5m1NeGh70eRQzN3D/KfJelvJP0oa2o5RdzJ3wRtpNt0VQ7/9e+VXQ6J3ZQ1xgSq9OkSzwDbK8cnx6Qbw8xs94znuTJL9lAqijCrjQnQDyj4O042Lu9mSvXTRDQt3nnK0qMJsr8y7YSIjk2A2KCWijq/cf9FVd5suZ2MckdOkxRioWIVKu5NQFY/E1bvYMDCU17pr0bpD50uSA+b/CXo+XTWnCBcb2gJEU6vKp7Za85NkooK9+Qnnw==
Received: from PH7PR17CA0006.namprd17.prod.outlook.com (2603:10b6:510:324::28)
 by DM6PR10MB4185.namprd10.prod.outlook.com (2603:10b6:5:217::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 14:21:48 +0000
Received: from MW2PEPF00014675.namprd04.prod.outlook.com
 (2603:10b6:510:324:cafe::8e) by PH7PR17CA0006.outlook.office365.com
 (2603:10b6:510:324::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 10 Dec 2026 14:21:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 MW2PEPF00014675.mail.protection.outlook.com (10.167.249.182) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 14:21:46 +0000
Received: from DFLE209.ent.ti.com (10.64.6.67) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 08:20:39 -0600
Received: from DFLE211.ent.ti.com (10.64.6.69) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 08:20:39 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 10 Dec 2026 08:20:39 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BAEKdnE1286907;
	Thu, 10 Dec 2026 08:20:39 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id D7F549ADAD; Thu, 10 Dec 2026 08:20:38 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
Subject: Re: [meta-arago][master][PATCH] arago.conf: Add native overrides for pipewire-jack dependencies
Date: Thu, 10 Dec 2026 08:20:38 -0600
Message-ID: <20261210142038.4047127-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261210141531.4136280-1-reatmon@ti.com>
References: <20261210141531.4136280-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW2PEPF00014675:EE_|DM6PR10MB4185:EE_
X-MS-Office365-Filtering-Correlation-Id: ab19d75e-2ce1-4b79-f490-08df56c8ec69
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|82310400026|1800799024|36860700016|261021121427099003|3023799007|13003099007|261009223027099003|22082099003|18002099003|260925021911599003|260925021311599003|261022115727099003|261102123227099003|56012099006|261022075727099003|261022105027099003|261028144727099003|261026140227099003|260925022911599003|10067099003;
X-Microsoft-Antispam-Message-Info: DoJ5xdKEYbvDvdnPm+wErKglI4w/4LpOVf/k+d+rNw3UeulDzc/IC7sxiLFlUDKSSgBKOr8XuPalHU+zk8AVazNJlkUMB1pszPMxuv+eB834XNZitaKJtjWwf+QP5RZFgIyOAlxsqaPerd9rPLyKkcjz21I1O3sf39cRq6DPHE09ewsauBXgPS+yqmIIU6WVQkUv0rWuxZCRTTgSBY4mbYsGzjs5RzYkp73davIy3F25CDWUbX1MGd/Yr8De8wB2tZ82iuVnf/oDo/1xzKbA3rK1sBmc71bbN9RP0+UVzzALLSSZ7lJ1JVzNi6iYagVPMbPii6JZzzZiVgSw2eZbiKV/Np/fWUaAbusUOHizH/HwXwK4IX7YYX009LzW7VWqYfvwTuITGWuSMPvtAoEVDKcr5StdSfX14Ziv9iwPdMwmvraFxFmD78y7/RBqBKJ9l6Nur5+CtGkY/L6FrqwcHqmuUyDnDosFCUWgv4YipgDGEsdUGDGQOz6J3B2qWPzEpPCNRCI988cOOMEqW8xMIC4DaEyTDl3tDShKFvaPlVqwJWBVsZkXAR3lYS+kjQUr2mQOjgntobNFyhYCg1WJEGI0YvArqjmHIpAUPTFDfytV3/c1EAstG0q+sM8j1w6kjOC3TZ5YSzBFF7K6Ksg1EA==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(376014)(82310400026)(1800799024)(36860700016)(261021121427099003)(3023799007)(13003099007)(261009223027099003)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(261022115727099003)(261102123227099003)(56012099006)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(260925022911599003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: J4D9lY0pkX9jx343BuWBg3uUeLBYltW1XPDpWpYQykkyZo5rb+LmAxdvpstFocwzPW3CofuPaEwI2Fn8mPczZgMhUsvbMecp/vC4epxFRMNvIIIb1xNMTXe6tr0YFHn0MG+Z/lAHPLphGAPdSg+3MBSccOkNhpSN0QdNyA3CIgO7BhaEVKnnBe7Xu6xQh4AiAEWZGh6XTfXUtYuvIdBde3j++Qh8r8ZY9UmmeY9/aysJioh4oLMEwZTcx1fC8+EGK5UXOeIP2N4VQfECD6g9gijURoi0WnwR3OmU4RUNMHX2qct9QkkU7O8FFvUEpo3iYYNyY8oduklFcb6OMrNfBxBkelROad0jpZGfiAwRyt9YwM0M/xBzXpg56FQsaY1ze53f6Eig8/E2ep10hCBtouU52Cukp4X+O6OKa/fmg9ej1axQFD4neqfqQ1dNFLh2
X-Exchange-RoutingPolicyChecked: Y7rAuoo0umB8u/tFeyraFEgl23cmO58gewyVKLPMX+QwpJDIf6mTqerue3h79i5Xbv7nWFfm3Y/3qy7CyBbL7AqZ4Lxhd8NyIbZCG3RCmtKbN1+TUSSchLqbbM0KqBnLH7Mkcxn7lYcSl2P1oT6YGPDOEruhBwWpG+mcu8IqmpUufxiy8bIjEKaaZScjgKuWEQZk8yoqyEXPJCfgSG21s07X5Fl4y4VADPjT0AnniRngZGs7k6h8ttBvu9OpJ8rJoxrwJVRaEPtAPWDRX3shJPuicIWoRWKkBinuk9+7/Zt65RNkPWQ0ktfYn1gMziyhHVbDFq8YPB5IashGOH1QfQ==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:21:46.8467
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ab19d75e-2ce1-4b79-f490-08df56c8ec69
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: MW2PEPF00014675.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4185
X-Proofpoint-ORIG-GUID: abFwzr4kte-MrGvSPJYhuzzwy0rxwnYs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX3e09H0dFxglK
 5ORXF4c9yWvyiSjBC0VrztX+fh+I5AYfqceTEPTvjZ8giRwYYsYUwTKA4yWBXTW6loOC7GPv6g5
 tGskXD28+ofjHgplyt1JQDovPx6mPatdyImxW6dhIsnI+hbYQeBsnAPboYS/9EnNujT92gf3RiW
 VONT12ytc32sGHgR4poHSq15I25WMVSjq39LLRCwjdFVCCv7mGCTGcPZd7zx2DyZ/tFuK/4fqO6
 ejB1HBh+QAplbAlavqar4SLA7CN+LXxP65HKwEtE/JY6BEBimDzdm0jKN579GKqk8KqhnJqfS+M
 akq7BQKm6zZMoOLu56fz5yjzCi7yFw4EWb5UAvzmx6fJw7rhYpqqgO8LDknfF31277e4TnORHi2
 qKFMIxkkNKs8PP74PStlmDKn3FGefyahiyZHGl64Fslm9THK3CfNNYhRB9IiWS/LyNpR1Ykhb1L
 3EvXC+TJG887rvhAClA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX2/XXUMrzqM2m
 W6xP6Lfa+tuT8asIaFdOkQu43r1Lc6rL1jfvJOz1M6uTstWYaZInvAFdfy0gSwawNErQT/vkHqj
 vAWdk/LNEsA0zqG5YSn83UoRBoZEkUQ=
X-Authority-Analysis: v=2.4 cv=e4ST2qp/ c=1 sm=1 tr=0 ts=6b1ab581 cx=c_pps
 a=BlIXLFXQXelmgi4pYy3AOQ==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=Vs-ZokuVWRQA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8 a=203xdNDvWmHonjE-gx0A:9
 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-GUID: abFwzr4kte-MrGvSPJYhuzzwy0rxwnYs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 lowpriorityscore=0 suspectscore=0
 phishscore=0 adultscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100057
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Thu, 10 Dec 2026 14:21:58 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17792
Content-Type: text/plain; charset="utf-8"

meta-arago / na / 20261210141531.4136280-1-reatmon

PRC Results: FAIL

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
All patches passed



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [meta-arago][master][PATCH] arago.conf: Add native overrides for pipewire-jack dependencies
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Thu, 10 Dec 2026 08:15:31 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: a6303f9af8108dd5706931064b68f2e383b3f165

Applied to:
- Repository: lcpd-prc-meta-arago
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: arago.conf: Add native overrides for pipewire-jack dependencies
- Commit SHA: a99ee6414d0d4e3ea2cf1d938860558823b4e882

Patches
----------------------------------------
All patches applied



=========================================================
  check-yocto-repo: FAIL
=========================================================
master
=====================
FAIL
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-arago-distro/dynamic-recipes/meta-browser-chromium/recipes-core/images/arago-default-image.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-arago-distro/dynamic-recipes/meta-selinux/recipes-core/images/arago-default-image.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-arago-distro/dynamic-recipes/meta-selinux/recipes-kernel/linux/linux-ti-staging_%.bbappend
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



