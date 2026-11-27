Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14966.1795782144381043593
 for <meta-arago@lists.yoctoproject.org>;
 Fri, 27 Nov 2026 04:22:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=BC3NOUei;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=M6/e2DaI;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: p-deshmukh@ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ARApXAJ1571245
	for <meta-arago@lists.yoctoproject.org>; Fri, 27 Nov 2026 06:22:23 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=Xvt0hql8iS8pS
	j92qdE7G0f7jx0sf2Q/8Jg3BSuVr4U=; b=BC3NOUeiTBU4TOH9/x2gEJ/Ldd1Kq
	cnvSc2dNd3s5dd+wVWJK/B+V9ZupsAtOxt/QB4xL73lRhaE20PW8ajMC16BfzUmw
	N0NS8jN6wnp7J5BHumX7kh1rbWtxNJW9idOawyhm1rsYBLJ0exsTZrVVLpT6mduZ
	dwiov1LHs1Wvk1Q15FbRubUI7Wgrw3SXU5DbpSYA6iQtzJR9CPb5YBf8khcj4LVZ
	TUMGs+yDT3we+CX8tRsLJrf7MMdGQGSAeap2z0Ydrj8nDRjqofrZ1B2jeT2mf6I6
	PY9b6d3KFSX95Bn1Op1SffN/oiocDBO8Cro+WqTOV+so3AKXHAc8feRMA==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013028.outbound.protection.outlook.com [40.93.196.28])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j72ujt4xp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <meta-arago@lists.yoctoproject.org>; Fri, 27 Nov 2026 06:22:22 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PV8rDgezCjzsExEs5Wu0tjSxdlx4OU+ro93dm1YZ27DdFEytY74NOdULxkwxbB9Du3kLo0cKiYFZ+ReYSpqrNS99z6Uw0UNwlPDAa0gv3SgoNzt65BPEdBkhriZiC8wxJKaFmpCoe7+Mj9Og7ulEbwYFBvkzUrGaeA119mbugd5vwOrgO/yt++/YeBM1Ia2eTd/15mG+8U3k2XJTCxqDsx6o2vYAOV6TtebATTPHrthDCc89f0GCQGIm4uV5HqjdDGFLtoJ+HrhzLQGzPYxPVje3vaaBPYIEuTwJO534UtWutzrK8kkBHaB6X4myRZC5mGXCkQWHGg9dAo8aLPzkRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xvt0hql8iS8pSj92qdE7G0f7jx0sf2Q/8Jg3BSuVr4U=;
 b=vstrRJ0FZnfOASNELR8GI05ptdYO58QdJoDbCCEi73FBEKwywJ9HVEFjFuuKKJ/wU5g77/ABqIcJ3TB0G8T5SK/xYZQyL9nq+mHylirVekUfU59ACnOcy0g8RsJHEug8rXN8WSZriN6Otm8v+x+zs6r9UuwZqHdilccCAqGVgOVt4K4bJkeAPQrlAiYq1Wh9a/LmDMMa4ro0VFVrjs6twAbpnU5tTCjzCtczZXVU6Oofab0pCjGBhDoN4PYRPsa1WQzZVoP7bbVJcrbnEG6UUeIYPzerw01yGdQk+mffW+I8l7TCytgyAZDGo5w4QPeq+dJBEiuaNU6wGrMdbp6+sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xvt0hql8iS8pSj92qdE7G0f7jx0sf2Q/8Jg3BSuVr4U=;
 b=M6/e2DaI88GMfvmMMA3RrSBaweNc1Z3p+mWxfLGTwi52naYG5AV9AFb06Btj4xh9XBKiMAZFHFbEiOrJAtK2KUcSaTuDauqFnytrqp/R3iNdEtogsGiE3SbyqDZ4qRv0xsTONpUyOEEcar9X3ZNcQZwg7sWJ20jOUfypPpnlwuk=
Received: from CH2PR11CA0002.namprd11.prod.outlook.com (2603:10b6:610:54::12)
 by SN4PR10MB5592.namprd10.prod.outlook.com (2603:10b6:806:207::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Fri, 27 Nov
 2026 12:22:19 +0000
Received: from CH2PEPF00000146.namprd02.prod.outlook.com
 (2603:10b6:610:54:cafe::2d) by CH2PR11CA0002.outlook.office365.com
 (2603:10b6:610:54::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.10 via Frontend Transport; Fri,
 27 Nov 2026 12:22:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 CH2PEPF00000146.mail.protection.outlook.com (10.167.244.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Fri, 27 Nov 2026 12:22:18 +0000
Received: from DFLE212.ent.ti.com (10.64.6.70) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 27 Nov
 2026 06:21:50 -0600
Received: from DFLE202.ent.ti.com (10.64.6.60) by DFLE212.ent.ti.com
 (10.64.6.70) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 27 Nov
 2026 06:21:50 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 27 Nov 2026 06:21:50 -0600
Received: from pratham-TI.dhcp.ti.com (pratham-ti.dhcp.ti.com [10.24.51.243])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6ARCLlQs2715852;
	Fri, 27 Nov 2026 06:21:48 -0600
From: Pratham Deshmukh <p-deshmukh@ti.com>
To: <meta-arago@lists.yoctoproject.org>
CC: <denys@ti.com>, <v-singh1@ti.com>, <reatmon@ti.com>, <c-shilwant@ti.com>,
        Pratham Deshmukh <p-deshmukh@ti.com>
Subject: [meta-arago][oe-layersetup][PATCH] configs: processor-sdk-analytics: Add new config for Sitara AM62D SDK wrynose 12.02.00.07.04 Release
Date: Fri, 27 Nov 2026 17:51:43 +0530
Message-ID: <20261127122143.2709628-1-p-deshmukh@ti.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00000146:EE_|SN4PR10MB5592:EE_
X-MS-Office365-Filtering-Correlation-Id: 1400d218-25e6-4d8f-b793-08df4c811416
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|376014|82310400026|23010399003|1800799024|6133799003|261009223027099003|18002099003|3023799007|13003099007|20052099010|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261022113327099003|261026121527099003|261026140227099003|261026135527099003|261026130827099003|261022115727099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: l8AoMPDSdowQU+OjIAHuV5cSsw92Bn/r6CY34AFZMHNdEi7uqV0PxpIwfw7L5tCq/n4DGrU/bbbA9oRy6RNOWD+QOeEzMO/FPG5qeVki59xiJQiOpLGoJRiu1+sAsKuyXqrckUYlXNZigdPgyFQTAMNvCNYyTvcIrQtFnVRMM1jaLuadCDlS02U8HiXK8ecIrntK7HJ7hFwXx4D5mrCDTK/iFtaX3ocypeKci7I4aDeTwmT/8Gk3jSsNNyOVPTIrmTVw9vz552G4KcEXbe+s+8VM/Ze3BWrdCEnwHVJ1P1wGfDA87ohgk1OzTHHNCzHQ630o5IHshtSmbo/is/EMySmq+Fi5VZWfF4/HVTP8RPqH/gW59wv0mWyC7HUaL1y56eaEkPMEnN8PLlOzwDWf8w9oB6v7ZIuc7OfPlkAGMerSfn/GiFTacoC/rDe/14rbGdSDnBXb4YDNfvyvrNGoSuq5uV4WemVWgDXO9kh0AAPiF/M2xvA1mptdHxc8saPr7zglIRAjw1GCVNueZsvpJAf8Kn5jvBsODefml2QvWyGhIIfWrxO46hIZMDmfFxuscQZginADS5Y2K0kRtjZQDlFGrOPQuDLO6xwO+huLsPR4clcVe6dJq9zhLNL4YYlE0uBP69B6tnPajrG2xoRWgA==
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(376014)(82310400026)(23010399003)(1800799024)(6133799003)(261009223027099003)(18002099003)(3023799007)(13003099007)(20052099010)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261022113327099003)(261026121527099003)(261026140227099003)(261026135527099003)(261026130827099003)(261022115727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JIGOa4Y85DzmNHn4XS6VrGYXQayxtBeF+VgS/oNF9npCXpixIuTFcu+IqYcoo9Q7qyoRNhFpwsudylSfCum7SSy5InDXKfWuukUfp5KEaWQ3DwPz1GtwwObitoUM90JrauZEd/AImk6BMGDkjw5488pHk/Ob66k3vUeSphoE9MpCBGECd9nU3XiBYkO+E9TBDcXVQ0YJ/qfCznLmcZD7v/W97DdXg3iEzf/WqT+UKMzs4IzCuLCFJkieTwyMeBAHnJZY2YjzDB1NhjNX5VBr8J/bvMV7bGFD2T2JFR2WYE2DVduw4+/G+9b/1C4bymzehUOKOiMTYZp1IjJRiLuRTvUe+2MiIKCbA1X//nlXlwaVsE6L6+fUQWEF7WU4U5G7QRdMI8U9Y2W48XFTjxvduNGSmTZXQVL9AkDXarSgUgLcE2sj3DOQhVSAASwv9DrA
X-Exchange-RoutingPolicyChecked: LnFcR/TsSg7Z0lLXSkJBOSA2sxM+S3uTImFyRwtVrBluT5M7y/rYTv18Vs+mhnH9FqyL8cIPivGoD6wb3oV+OgYhO5ZSdhCDKr180KqHBC8ykSDrCFSuIvDoRkREwWuFshgCB6VTTS+VzcVDYwvYTdCS4GeYILtC7KubxP4DFyxQ1uEY+cee5OOzMnjqMMDQKN6thKbXr/wIzFb2bIQp9R0A/l0NUV006VvaA3KYJJLFxDQdagln9o1Xi/Y+6ZgIfVrSIr/iYo7kh+gLVhHp+8HEMweCDr/+kzla+ft5aVEM5fNnkAkMlKUgcmmsYPsnim7IYwk4HYas2amVfQeg3w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Nov 2026 12:22:18.0442
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1400d218-25e6-4d8f-b793-08df4c811416
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00000146.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR10MB5592
X-Proofpoint-GUID: bw-IIgvxZlvnEpqO1cX9-BSZ1LdlbyiN
X-Authority-Analysis: v=2.4 cv=N/y8hG9B c=1 sm=1 tr=0 ts=6b0975ff cx=c_pps
 a=J6o3koRVWeMoKD0aP1wsjw==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=Q4-j1AaZAAAA:8 a=NEAV23lmAAAA:8 a=iGHA9ds3AAAA:8
 a=SSmOFEACAAAA:8 a=kCHwDP2ew6DiXck6TkIA:9 a=9H3Qd4_ONW2Ztcrla5EB:22
 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI3MDA0OSBTYWx0ZWRfX2k3HnraY8H1w
 jxWVRSBtXlMzj+nXKM3k1wS9+rS+/iYVCnAwPMKNMBZCvFRHBh7V8glmuE6aUTkIZzGpJIr6Duf
 nUqXirzImg28ptKn5Ssgsor+ClNC3oWJgJNLej5IlTNqHD5UCLEjssRDbtftBoQB5dYOQ3acsxY
 VNieXUA5xfO7mfRO0cSc5qYNcfMPUXgpciOp5Tgb+Zk86/pZkr1xYSlS+TDuMNmrhnJp0ZAbcFn
 rOQPRYvE61VBleWkU1DU8Td9tR6qS+gok2glRKEgvb7sekBZW4fKgwjoYm/jkLRJcMcQTdvGOAc
 1ROq0PkYpVDEz0g+glCB9oJj5lfa01ta0WbexDu/bPptISH+oy3aOGcxucID0uNUApPrYvrzeat
 q3sfAtsDwtfT4UIBL8jxu0xXlqKKLvh7rxUCdxBsQtobPdN5VqEjvqVD5a+UsQHTNL5fHhau+XA
 svpx4OETF+D2669gHuQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI3MDA0OSBTYWx0ZWRfX6d3aiQKQ9AGP
 YjZCGLl8aFP4h6S3wE7oKRk6xx+hsJziXiEeuuolYeqeMODNgoa3Ss4e0l2KilUlQwnRyBAU6vv
 UMpsL7ANs8pkJ/8E6HNDDPCjFkRWves=
X-Proofpoint-ORIG-GUID: bw-IIgvxZlvnEpqO1cX9-BSZ1LdlbyiN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-27_02,2026-11-26_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 impostorscore=0 malwarescore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1011 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611270049
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Fri, 27 Nov 2026 12:22:31 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17774
Content-Type: text/plain; charset="utf-8"

Add processor-sdk-analytics-horizon-12.02.00.07.04-config
used for building AM62D.

Signed-off-by: Pratham Deshmukh <p-deshmukh@ti.com>
---
 ...cs-horizon-12.02.00.07.04-config.conf.json | 136 ++++++++++++++++++
 ...nalytics-horizon-12.02.00.07.04-config.txt |  16 +++
 ...nalytics-horizon-12.02.00.07.04-config.yml |  87 +++++++++++
 ...nalytics-horizon-12.02.00.07.04-config.xml |  66 +++++++++
 4 files changed, 305 insertions(+)
 create mode 100644 bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.04-config.conf.json
 create mode 100644 configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.04-config.txt
 create mode 100644 kas/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.04-config.yml
 create mode 100644 src/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.04-config.xml

diff --git a/bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.04-config.conf.json b/bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.04-config.conf.json
new file mode 100644
index 0000000..3ff490c
--- /dev/null
+++ b/bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.04-config.conf.json
@@ -0,0 +1,136 @@
+{
+  "version": "1.0",
+  "description": "TI Processor SDK vwrynose-horizon-12.02.00.07.04",
+  "sources": {
+    "oe-layersetup": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.ti.com/git/arago-project/oe-layersetup.git"
+          }
+        },
+        "rev": "master"
+      },
+      "path": "oe-layersetup"
+    },
+    "bitbake": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.openembedded.org/bitbake"
+          }
+        },
+        "rev": "2.18"
+      },
+      "path": "bitbake"
+    },
+    "meta-tisdk": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://github.com/TexasInstruments/meta-tisdk.git"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-tisdk"
+    },
+    "meta-arago": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.yoctoproject.org/meta-arago"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-arago"
+    },
+    "meta-virtualization": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.yoctoproject.org/meta-virtualization"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-virtualization"
+    },
+    "meta-openembedded": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.openembedded.org/meta-openembedded"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-openembedded"
+    },
+    "meta-ti": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.yoctoproject.org/meta-ti"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-ti"
+    },
+    "meta-arm": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.yoctoproject.org/meta-arm"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-arm"
+    },
+    "oe-core": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.openembedded.org/openembedded-core"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "oe-core"
+    },
+    "meta-edgeai": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.ti.com/git/edgeai/meta-edgeai.git"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-edgeai"
+    }
+  },
+  "bitbake-setup": {
+    "configurations": [
+      {
+        "name": "arago",
+        "description": "TI Arago distro build",
+        "bb-layers": [ "meta-tisdk/meta-ti-foundational","meta-arago/meta-arago-distro","meta-arago/meta-arago-extras","meta-virtualization","meta-openembedded/meta-networking","meta-openembedded/meta-python","meta-openembedded/meta-oe","meta-openembedded/meta-gnome","meta-openembedded/meta-filesystems","meta-openembedded/meta-multimedia","meta-ti/meta-ti-test","meta-ti/meta-ti-extras","meta-ti/meta-beagle","meta-ti/meta-ti-bsp","meta-arm/meta-arm","meta-arm/meta-arm-toolchain","oe-core/meta","meta-edgeai","oe-layersetup" ],
+        "oe-fragments": [ "oe-layersetup/localconf/local-arago64-v3" ],
+        "oe-fragments-one-of": {
+          "machine": {
+            "description": "Available target machines",
+            "options": [ "machine/am335x-evm","machine/am335x-hs-evm","machine/am437x-evm","machine/am437x-hs-evm","machine/am57xx-evm","machine/am57xx-hs-evm","machine/am62xx-evm","machine/am62xx-lp-evm","machine/am62xxsip-evm","machine/am62axx-evm","machine/am62dxx-evm","machine/am62lxx-evm","machine/am62pxx-evm","machine/am64xx-evm","machine/am65xx-evm","machine/am65xx-hs-evm","machine/am68-sk","machine/am69-sk","machine/beagle-x15","machine/beaglebone","machine/beaglebone-ai64","machine/beagleplay","machine/beagleplay-ti","machine/beagley-ai","machine/j7-evm","machine/j7-hs-evm","machine/j721e-evm","machine/j721e-sk","machine/j7200-evm","machine/j7200-hs-evm","machine/j721s2-evm","machine/j721s2-hs-evm","machine/j742s2-evm","machine/j784s4-evm","machine/j784s4-hs-evm","machine/j722s-evm","machine/pocketbeagle2" ]
+          },
+          "distro": {
+            "description": "Available distributions",
+            "options": [ "distro/arago" ]
+          }
+        }
+      }
+    ]
+  }
+}
diff --git a/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.04-config.txt b/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.04-config.txt
new file mode 100644
index 0000000..505ecbc
--- /dev/null
+++ b/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.04-config.txt
@@ -0,0 +1,16 @@
+# This file takes repo entries in the format
+# repo name,repo uri,repo branch,repo commit[,layers=layer1:layer2...:layern]
+
+bitbake,https://git.openembedded.org/bitbake,2.18,6e260eb6ab1631607ea414d9ff8ede1155faa5d9
+meta-tisdk,https://github.com/TexasInstruments/meta-tisdk.git,wrynose,12.02.00.07.04,layers=meta-ti-foundational
+meta-arago,https://git.yoctoproject.org/meta-arago,wrynose,12.02.00.07,layers=meta-arago-distro:meta-arago-extras
+meta-virtualization,https://git.yoctoproject.org/meta-virtualization,wrynose,f27e2594ab43f4e596eb8e287e7e446ef4064810,layers=
+meta-openembedded,https://git.openembedded.org/meta-openembedded,wrynose,c0fcd7cca3760ef24e087ac4a31b8f357cb204da,layers=meta-networking:meta-python:meta-oe:meta-gnome:meta-filesystems:meta-multimedia
+meta-ti,https://git.yoctoproject.org/meta-ti,wrynose,12.02.00.07,layers=meta-ti-test:meta-ti-extras:meta-beagle:meta-ti-bsp
+meta-arm,https://git.yoctoproject.org/meta-arm,wrynose,673e8d7c5dcd14de58092eb73e6ecc5eee5c1735,layers=meta-arm:meta-arm-toolchain
+oe-core,https://git.openembedded.org/openembedded-core,wrynose,33a6bd6cc8a9a976902081642414bd67adc74879,layers=meta
+meta-edgeai,https://git.ti.com/git/edgeai/meta-edgeai.git,wrynose,12.02.00.07.04,layers=
+
+OECORELAYERCONF=./sample-files/bblayers.conf.sample
+OECORELOCALCONF=./sample-files/local-arago64-v3.conf.sample
+BITBAKE_INCLUSIVE_VARS=yes
diff --git a/kas/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.04-config.yml b/kas/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.04-config.yml
new file mode 100644
index 0000000..ba52a76
--- /dev/null
+++ b/kas/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.04-config.yml
@@ -0,0 +1,87 @@
+---
+header:
+  version: 17
+  includes:
+    - kas/templates/bblayers.conf.yml
+    - kas/templates/local-arago64-v3.conf.yml
+
+target: tisdk-default-image
+
+repos:
+  bitbake:
+    url: "https://git.openembedded.org/bitbake"
+    branch: "2.18"
+    commit: "6e260eb6ab1631607ea414d9ff8ede1155faa5d9"
+    path: "sources/bitbake"
+    layers:
+      .: disabled
+
+  meta-tisdk:
+    url: "https://github.com/TexasInstruments/meta-tisdk.git"
+    branch: "wrynose"
+    commit: "12.02.00.07.04"
+    path: "sources/meta-tisdk"
+    layers:
+      meta-ti-foundational:
+
+  meta-arago:
+    url: "https://git.yoctoproject.org/meta-arago"
+    branch: "wrynose"
+    commit: "12.02.00.07"
+    path: "sources/meta-arago"
+    layers:
+      meta-arago-distro:
+      meta-arago-extras:
+
+  meta-virtualization:
+    url: "https://git.yoctoproject.org/meta-virtualization"
+    branch: "wrynose"
+    commit: "f27e2594ab43f4e596eb8e287e7e446ef4064810"
+    path: "sources/meta-virtualization"
+
+  meta-openembedded:
+    url: "https://git.openembedded.org/meta-openembedded"
+    branch: "wrynose"
+    commit: "c0fcd7cca3760ef24e087ac4a31b8f357cb204da"
+    path: "sources/meta-openembedded"
+    layers:
+      meta-networking:
+      meta-python:
+      meta-oe:
+      meta-gnome:
+      meta-filesystems:
+      meta-multimedia:
+
+  meta-ti:
+    url: "https://git.yoctoproject.org/meta-ti"
+    branch: "wrynose"
+    commit: "12.02.00.07"
+    path: "sources/meta-ti"
+    layers:
+      meta-ti-test:
+      meta-ti-extras:
+      meta-beagle:
+      meta-ti-bsp:
+
+  meta-arm:
+    url: "https://git.yoctoproject.org/meta-arm"
+    branch: "wrynose"
+    commit: "673e8d7c5dcd14de58092eb73e6ecc5eee5c1735"
+    path: "sources/meta-arm"
+    layers:
+      meta-arm:
+      meta-arm-toolchain:
+
+  oe-core:
+    url: "https://git.openembedded.org/openembedded-core"
+    branch: "wrynose"
+    commit: "33a6bd6cc8a9a976902081642414bd67adc74879"
+    path: "sources/oe-core"
+    layers:
+      meta:
+
+  meta-edgeai:
+    url: "https://git.ti.com/git/edgeai/meta-edgeai.git"
+    branch: "wrynose"
+    commit: "12.02.00.07.04"
+    path: "sources/meta-edgeai"
diff --git a/src/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.04-config.xml b/src/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.04-config.xml
new file mode 100644
index 0000000..5916fee
--- /dev/null
+++ b/src/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.04-config.xml
@@ -0,0 +1,66 @@
+<?xml version='1.0'?>
+<config>
+    <description>TI Processor SDK vwrynose-horizon-12.02.00.07.04</description>
+
+    <xi:include href='../../common/distro_arago.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+    <xi:include href='../../common/machines.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+    <xi:include href='../../templates/bblayers.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+    <xi:include href='../../templates/local-arago64-v3.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+
+    <bitbake url='https://git.openembedded.org/bitbake' branch='2.18' commit='6e260eb6ab1631607ea414d9ff8ede1155faa5d9'/>
+
+    <repos>
+        <repo name='meta-tisdk' url='https://github.com/TexasInstruments/meta-tisdk.git' branch='wrynose' commit='12.02.00.07.04'>
+            <layers>
+                <layer>meta-ti-foundational</layer>
+            </layers>
+        </repo>
+        <repo name='meta-arago' url='https://git.yoctoproject.org/meta-arago' branch='wrynose' commit='12.02.00.07'>
+            <layers>
+                <layer>meta-arago-distro</layer>
+                <layer>meta-arago-extras</layer>
+            </layers>
+        </repo>
+        <repo name='meta-virtualization' url='https://git.yoctoproject.org/meta-virtualization' branch='wrynose' commit='f27e2594ab43f4e596eb8e287e7e446ef4064810'>
+            <layers/>
+        </repo>
+        <repo name='meta-openembedded' url='https://git.openembedded.org/meta-openembedded' branch='wrynose' commit='c0fcd7cca3760ef24e087ac4a31b8f357cb204da'>
+            <layers>
+                <layer>meta-networking</layer>
+                <layer>meta-python</layer>
+                <layer>meta-oe</layer>
+                <layer>meta-gnome</layer>
+                <layer>meta-filesystems</layer>
+                <layer>meta-multimedia</layer>
+            </layers>
+        </repo>
+        <repo name='meta-ti' url='https://git.yoctoproject.org/meta-ti' branch='wrynose' commit='12.02.00.07'>
+            <layers>
+                <layer>meta-ti-test</layer>
+                <layer>meta-ti-extras</layer>
+                <layer>meta-beagle</layer>
+                <layer>meta-ti-bsp</layer>
+            </layers>
+        </repo>
+        <repo name='meta-arm' url='https://git.yoctoproject.org/meta-arm' branch='wrynose' commit='673e8d7c5dcd14de58092eb73e6ecc5eee5c1735'>
+            <layers>
+                <layer>meta-arm</layer>
+                <layer>meta-arm-toolchain</layer>
+            </layers>
+        </repo>
+        <repo name='oe-core' url='https://git.openembedded.org/openembedded-core' branch='wrynose' commit='33a6bd6cc8a9a976902081642414bd67adc74879'>
+            <layers>
+                <layer>meta</layer>
+            </layers>
+        </repo>
+        <repo name='meta-edgeai' url='https://git.ti.com/git/edgeai/meta-edgeai.git' branch='wrynose' commit='12.02.00.07.04'>
+            <layers/>
+        </repo>
+    </repos>
+
+    <tools>
+        <tool type='oe-layersetup'>
+            <var name='BITBAKE_INCLUSIVE_VARS' value='yes'/>
+        </tool>
+    </tools>
+</config>
-- 
2.34.1

