Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.96625.1797326661089553100
 for <meta-arago@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 01:24:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=XnMgGvDu;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=GEgmtPYW;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: p-deshmukh@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BF9GsDY3432243
	for <meta-arago@lists.yoctoproject.org>; Tue, 15 Dec 2026 03:24:20 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=Zb2msIElE/yS3
	YlA5bCSlchlytT0CneLpQGWyvQapUg=; b=XnMgGvDuAmwNn5Jl4uGePFLy3x4Ri
	gZudeu+ThmZvKXRhxQJm5o47xLzpC+YYfyb/wTSbD9TYGm1uM7hx1akHHuwnEzqI
	rVx4cR0YEB4JeA76G+Emv1Y9VqpN4TUVbDiFX3lswifNHYdZJHKPEdmNYw1PZ159
	kE2w5+2YEUMajS5vd9g1zWGRTY2wg/SHHeLg2VZN+oLTS8LLqDY4avKhcsP29rma
	g/Cr+xsTC1Z8ypEgRlcJeigYV1QOCpuoi1cS79t/92WxPmpBeGmXtBDrVXwcgN7e
	bOEAaAGpYZ9B8PGziID7pkEjg7o3oansVwXSxm/FGhQsmSdJhPNvj4voQ==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011034.outbound.protection.outlook.com [52.101.57.34])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jk2sfg1av-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <meta-arago@lists.yoctoproject.org>; Tue, 15 Dec 2026 03:24:20 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SQbw35mExYBpn61cWRIIAvHI5rAbs1hc1aVTiByJ0d/G99SzQIGsHTLG56FfATkPxYe+EgBB57MD0yrPRSDPCXipcYZcxSD+7WXc38Jxt+6bmeZ2yuJTW03cKKwUZgMVyJ1R9JucqKKNB8En07sS6NlEhHXyaK7lQe4SnKccvjDKFwE/Fi4fRpmb1eSTVmrhQKomx7m8Zj13bJ4iz44J3W0f5dRHoyLCUMTsfcIfWFwqBk6fWDVjVODhow7zJXrJ3cizM6nnIiWOQtT/voMTIyy1+/osDj6UHYPPN+/97jgFfoU0Y0LvGr7kaXeKFOdIF2yxxod4AM/7Feh6SxgrSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zb2msIElE/yS3YlA5bCSlchlytT0CneLpQGWyvQapUg=;
 b=tNzFVlumvPJmW+rFDxKmLjxZzFb5E6O/ik0BGenUOfqlV58ChT/jD8V/3csr1xQiAxoSySRU8HzCMuzUs3Mq6qhJE8mm6a/zPSrjctCA9xnuRGgAtzs6kHo6D6kaQH5aAXmMrZwctifY3DFkCL+63oNdJUC7CmjdfsR/i1ATPh8Oc0YrKyga5Zo8EXhk8Rc8bvX1VTj2yli1bQiOsTuMPSZZ5pgArrGu9k5xxlZOf0MP8gWTLXsYAK3UVg9PRi/szMDk5Slqy91mBQ3pPlS3ehqROd3iSmeXhD9dXbKoR9a5ycUqtSulDhoNeNOjjfa0AFueKAxKsI2vybM1HvT7Gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Zb2msIElE/yS3YlA5bCSlchlytT0CneLpQGWyvQapUg=;
 b=GEgmtPYWlCq9umxB9Oez7m9Fl5jQQvmg1uDJ3jx4oLHQEFPEgbHjzDhWtg1ZBZPs7ZMozvVMpnqoMpQ5KXNaxe/qZEiY7Y9FNB4nZD03DnO1BC6UDCOMgfVuy9VksPqC8XoKitEdWvocfFyS3AEVrUSVRlfyz8yhivvu87qugCM=
Received: from BN9PR03CA0924.namprd03.prod.outlook.com (2603:10b6:408:107::29)
 by SJ5PPF77807A52D.namprd10.prod.outlook.com (2603:10b6:a0f:fc02::7a9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Tue, 15 Dec
 2026 09:24:13 +0000
Received: from LV8PEPF00000067.namprd03.prod.outlook.com
 (2603:10b6:408:107:cafe::6c) by BN9PR03CA0924.outlook.office365.com
 (2603:10b6:408:107::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 09:24:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 LV8PEPF00000067.mail.protection.outlook.com (10.167.248.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:24:12 +0000
Received: from DFLE210.ent.ti.com (10.64.6.68) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 03:23:32 -0600
Received: from DFLE212.ent.ti.com (10.64.6.70) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 03:23:31 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE212.ent.ti.com
 (10.64.6.70) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 03:23:31 -0600
Received: from pratham-TI.dhcp.ti.com (pratham-ti.dhcp.ti.com [10.24.51.243])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BF9NTbv2112345;
	Tue, 15 Dec 2026 03:23:29 -0600
From: Pratham Deshmukh <p-deshmukh@ti.com>
To: <meta-arago@lists.yoctoproject.org>
CC: <denys@ti.com>, <v-singh1@ti.com>, <reatmon@ti.com>, <c-shilwant@ti.com>,
        <j-sahu@ti.com>, Pratham Deshmukh <p-deshmukh@ti.com>
Subject: [meta-arago][oe-layersetup][PATCH] processor-sdk-analytics: Rename 12.02.00.07.05 configs to remove horizon tag
Date: Tue, 15 Dec 2026 14:53:12 +0530
Message-ID: <20261215092312.3782203-1-p-deshmukh@ti.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF00000067:EE_|SJ5PPF77807A52D:EE_
X-MS-Office365-Filtering-Correlation-Id: 27fbbac1-aabc-4582-9db3-08df5a8d2e32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|261009223027099003|3023799007|13003099007|18002099003|261022105027099003|261026121527099003|261026135527099003|261026140227099003|261102123227099003|261028144727099003|261022075727099003|261026130827099003|261021121427099003|261021123027099003|261022115727099003|261021135927099003|261022113327099003|261021133027099003|261021130227099003|10067099003;
X-Microsoft-Antispam-Message-Info: R7LJ4Boh88ycve02LKyK3D3FHovfd89jFnMjnCPmu0m1h87XYgpgaQaBpL5zMcXTb6u2LjgCoqfKb4kSmoNvURma5O1KOptKhXBa2r04ta2kNfHAH7vMrl+yrUY798VB56GZti0eBUDCsPktbVzB35DTSbkOskKJqQCpl2Q6GggbflWar+e1WlDV6TvGNecefYi/UqtAv19y92BK2wjtpEnI2DEGjZ3ahUCDEv2Jc28TMjiqBHXns3RWA5MsLcAan29no3jADAgdRcZ4XdCZlKxvg7dTnkNeFy+1tJQcZtenE2PuZCGrYYL5kifbVIvYuIfV8ubtxOPdoPc3/wzePQoW6/Ez9Hd25/4HpMiTMWG57x9JlWRsK2IGDzcoHIB3ULgdUC/FZYKUPJlW/RZR7FnkqMre1SsnPA3DIwPemUhzqKqod9zh6niERxljLeXeImzV6HqJQgGZx10p3A+gZB4EGxOlGfMXDiWymRD+qScncNp0erjqR6og61o64GAn48eh8lYzab+qElh8909bEGgVLH1L67nZmHM5NaPdq6AkX52FyXE0MwdbgbxzlDEEnOn+F9bPVS43icoSw99TBJYFcuSPS53BYiOzaerOBtA8j0840X0U4Sj4ArOuj3VwKkC1OhuoDJUCxAah5Rmm6clQXt3ygx1sS1388NzDKRw=
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(261009223027099003)(3023799007)(13003099007)(18002099003)(261022105027099003)(261026121527099003)(261026135527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261022075727099003)(261026130827099003)(261021121427099003)(261021123027099003)(261022115727099003)(261021135927099003)(261022113327099003)(261021133027099003)(261021130227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: n8bcU+JdnW3DyyZHx6sqFSxu5QEP46MqjReuELTipVpXKOhNR5IveSDC7JuyCpCBVw8y2groQnOKwnTGe3wHsImiytjAQ1SBFYYPh6GMsBNZwisu5hZ2h7T0PmmLtUkMiY5PgfNVX7qXxYteyhdSx5ZfIrDZUVH1flsDsns5F1pXNPwAFExzTF8N2/ZzrGA/4iz8xtbP3LT7m/x6Xd/8Omi4/PDPvJanRaLaIc65ZfO4gncnp6rFDfgn3KvuW7vPDaBGoW5Blt55BmBw5M6p6e3/XqO4o2bhVyTv2QZHuZcncp+RF8ot69t7dihD2T1FKeqmp48+RIm1hXjfSO2RgbXE+TYKQ8Vfit1TAGE22mHV8unk5MD6ZKNW/YvzBkRa5sIBYcNxEJW8TuQDy9kXD7njkyIGp4BsZpjlaD5Qe4XLwzEW5hnbQ7IQ7GKtwNAc
X-Exchange-RoutingPolicyChecked: XAKgndJjBUa0KmXIKsVsf8ntD7x1/tMjwpQnN+ksB+DOuE7vnfSqpuPFDFVroUfXSg6WV65CN8vq1QEi2cHRO0vyp9rHR3s4RxLbvaPMh5gWv5vmHsqxm0eryuTFLPYiT3R0tM6bAhFD3NoUYKXW3bfBQ2xo5Gn9mI6dFYBKOG1tGq3Om5dKNL54bSmL5OAxJNqvDvnr9a8QvjRyBLkHASP3PG8ieYAkSfBtoJjPSGM/TOXR18dIZ7egmnCFFz7hmW7/8takmpr4ZlA/dF7LAOPm8MXoxIF7ng5vY4O4yxGFFvY35et9Qdopm/eqb1AkS7UBqFyx5lycT0Oz9GmlJA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:24:12.0518
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 27fbbac1-aabc-4582-9db3-08df5a8d2e32
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF00000067.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF77807A52D
X-Proofpoint-GUID: fLs183qRqPRab3CAczSBFvCghfTmtPyC
X-Authority-Analysis: v=2.4 cv=YIAKWhGx c=1 sm=1 tr=0 ts=6b210744 cx=c_pps
 a=W8CcAi5xdRL/7wP9pBfUSA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=SSmOFEACAAAA:8 a=sozttTNsAAAA:8 a=OSp703E7XdJV04eWNC0A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX7oKLTj0a5u0v
 vA/NtLAOXMZgZ1Sqp7vEuKP5LQ2KJTOtjPk4k4kLy3eNH9qd9S+kxMK4nl99vI3+7BOMxOPnDGM
 3hCVLbne1oyQynJAqdGBbaG+ZNaWHH4jr1UoiYYwyc4AlAt+WXfBA0TrBV4MfFrN1g6KZYXaP5Q
 BEeMr83T+sKlWSdDTtBctK8OzfWGA7O3MZSoAnskF/LoSB6YA6XajAfjaXW15L7VCYC7qNj+uj8
 TjvD5mYGCXlK9O1mpchv9lM2zIjmUFy6ohHMnx8KqM7I4fSTCFLM9dRQte6x/8bpCT3x8kSK2TP
 t0aVv8Av99G2tHelyvOMCrzM5VVHQA6sggS+qxdCffltX2IqX/C/r7sxLnILDpbhZKhP6LBMyIR
 PdrFJqU5gKaSVo4nhnCChyrPpow0cEHZy51KwAao4/8gZFHOFiIGTDwSt8WneEFwTvI9zWjY+X1
 KVdY2F7O/fNneq8t/Gw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfXz3mHgHhbnCNc
 2Ow44jH3Ggw6/Q43ASdX/yteDgFymM1CzzPUapCr9mipHkwt8+frxcE5VPKlbO8oWD1ioO4t5EF
 67Ncgxa7NezV8RyLJ1NR7gJ6q/qJFY0=
X-Proofpoint-ORIG-GUID: fLs183qRqPRab3CAczSBFvCghfTmtPyC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 impostorscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Tue, 15 Dec 2026 09:24:28 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17799
Content-Type: text/plain; charset="utf-8"

Signed-off-by: Pratham Deshmukh <p-deshmukh@ti.com>
---
 ... => processor-sdk-analytics-12.02.00.07.05-config.conf.json} | 2 +-
 ...ig.txt => processor-sdk-analytics-12.02.00.07.05-config.txt} | 0
 ...ig.yml => processor-sdk-analytics-12.02.00.07.05-config.yml} | 0
 ...ig.xml => processor-sdk-analytics-12.02.00.07.05-config.xml} | 2 +-
 4 files changed, 2 insertions(+), 2 deletions(-)
 rename bitbake-setup/processor-sdk-analytics/{processor-sdk-analytics-horizon-12.02.00.07.05-config.conf.json => processor-sdk-analytics-12.02.00.07.05-config.conf.json} (98%)
 rename configs/processor-sdk-analytics/{processor-sdk-analytics-horizon-12.02.00.07.05-config.txt => processor-sdk-analytics-12.02.00.07.05-config.txt} (100%)
 rename kas/processor-sdk-analytics/{processor-sdk-analytics-horizon-12.02.00.07.05-config.yml => processor-sdk-analytics-12.02.00.07.05-config.yml} (100%)
 rename src/configs/processor-sdk-analytics/{processor-sdk-analytics-horizon-12.02.00.07.05-config.xml => processor-sdk-analytics-12.02.00.07.05-config.xml} (97%)

diff --git a/bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.conf.json b/bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-12.02.00.07.05-config.conf.json
similarity index 98%
rename from bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.conf.json
rename to bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-12.02.00.07.05-config.conf.json
index 0b69e2c..5a02bb9 100644
--- a/bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.conf.json
+++ b/bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-12.02.00.07.05-config.conf.json
@@ -1,6 +1,6 @@
 {
   "version": "1.0",
-  "description": "TI Processor SDK vwrynose-horizon-12.02.00.07.05",
+  "description": "TI Processor SDK vwrynose-12.02.00.07.05",
   "sources": {
     "oe-layersetup": {
       "git-remote": {
diff --git a/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.txt b/configs/processor-sdk-analytics/processor-sdk-analytics-12.02.00.07.05-config.txt
similarity index 100%
rename from configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.txt
rename to configs/processor-sdk-analytics/processor-sdk-analytics-12.02.00.07.05-config.txt
diff --git a/kas/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.yml b/kas/processor-sdk-analytics/processor-sdk-analytics-12.02.00.07.05-config.yml
similarity index 100%
rename from kas/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.yml
rename to kas/processor-sdk-analytics/processor-sdk-analytics-12.02.00.07.05-config.yml
diff --git a/src/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.xml b/src/configs/processor-sdk-analytics/processor-sdk-analytics-12.02.00.07.05-config.xml
similarity index 97%
rename from src/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.xml
rename to src/configs/processor-sdk-analytics/processor-sdk-analytics-12.02.00.07.05-config.xml
index 19e6ca1..fcf4b66 100644
--- a/src/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.xml
+++ b/src/configs/processor-sdk-analytics/processor-sdk-analytics-12.02.00.07.05-config.xml
@@ -1,6 +1,6 @@
 <?xml version='1.0'?>
 <config>
-    <description>TI Processor SDK vwrynose-horizon-12.02.00.07.05</description>
+    <description>TI Processor SDK vwrynose-12.02.00.07.05</description>
 
     <xi:include href='../../common/distro_arago.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../../common/machines.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
-- 
2.34.1

