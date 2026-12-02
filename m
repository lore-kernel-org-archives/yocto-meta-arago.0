Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36346.1796219311906059663
 for <meta-arago@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 05:48:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=Soo3dxz4;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=cHwl6bo8;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: p-deshmukh@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B2Ab4ih1947749
	for <meta-arago@lists.yoctoproject.org>; Wed, 2 Dec 2026 07:48:31 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=63hX0dR+kx4B7
	t3ZObNZPv0iPRifGw2M8QMgP0+V8Ow=; b=Soo3dxz4zo3Q6oGUsrlJDMfzxpl2e
	RMAXBrH++LJjwwgcaBMAj70OxKLetlTduFxbLhelAL0QH2apD0oCJUwo2oHYXCGF
	Bh4w/HMJV6JgBx+J9nsWPS3dHVAXq1r5ejPcE6MgHKm0K/cWozw6j0IEq/cUY8s6
	J/ppoPntMTAw1r49rlbH8Jk9wviF9sH+Qpt+XK0fxLvqDlvLub3W7TN1ml0P7QVp
	vpjS/jV/jTzSr0tLdMMexCRUBjm9xEjSw1KscqFVTOdjew8D4bNsW/5AJ5aPGLHC
	co7feUwwYIR3YqxtwK2zHvfxFnmkcXsEiQ0iw7HL39M1tXqE5a/PCk1cA==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010042.outbound.protection.outlook.com [52.101.193.42])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jac6gapdb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <meta-arago@lists.yoctoproject.org>; Wed, 02 Dec 2026 07:48:31 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zTDF/0LNNnc92hb7df8jqt8oNbZACCGJ7HIgY0A712g7UPjGjIzVj27XwK6owldK6BB7oktLIWDajJJit75SN/+qZAVaIBLa63Pa7+FgR6x6jnzrbHTLoALpgPgW80Nlf7Dtv6CdwGDSjmrGY6SNiFir/HzQU6bu/NP0VnSdqkfbcs9pxj36wUYjBPUB3NDDXxFlAyza/YD1bYKPg1S8QpL9Jxwls5ETFgPWF13OcvgBU1uDYpKVfJwnqlFxDkWFZosiQH6upkhmRRwgSQtVHK01jrn2qYF6q01vh4VxvMe9buFx8ZrvWs0XTXh6WsbA9gXexBKAHpf20E/dAV6NZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=63hX0dR+kx4B7t3ZObNZPv0iPRifGw2M8QMgP0+V8Ow=;
 b=MUIf97SXDARtqyBqP5bD74aEwGJjaM2qDA4wrFB7f4ATrNRwIzIzG0hMmjO2pDl4/3SWitcEXNi/p8o0/zt28nzd2Jv6YBshoJKXtZOvZM95vs4DW3VA2MvyS3Q10Oo7ApnaLWsr7D76qFg7oL+RzHrXJjZ60sBiFaRPKasPzk7rmCtnqcE4Sy8sFXnZ1hQE/QeSkiWDSaNJVjYStC0gk3fWTFQROP1etwR1lG0wVGpRhTnqkQTjS5oazPIUrnvpShhAGj34SUUqb7XDyuKhBw5I4wGCXydF64A/hTf2LvkpSfZPCpG3FoYv95nimiFSPnJxeF75NiXwJelPPfCLfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=63hX0dR+kx4B7t3ZObNZPv0iPRifGw2M8QMgP0+V8Ow=;
 b=cHwl6bo8NvuktQ3YIzwbGUPgNAzuLM+3e2KM3ZNXYZINhyZM2tflk1YH4khSkU6gAMdKJ8TyvLC6ZJABs90KPQdrn43ZX955E56LgO68lBXGoMhtxGTyDMtVoECeHcHqB1eQ99qrIKLZmbj8b4OWetxBsgla+nkkCB4+ntsUVGo=
Received: from BN0PR08CA0002.namprd08.prod.outlook.com (2603:10b6:408:142::18)
 by BL3PR10MB6259.namprd10.prod.outlook.com (2603:10b6:208:38e::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 13:48:26 +0000
Received: from BN1PEPF00018547.namprd05.prod.outlook.com
 (2603:10b6:408:142:cafe::71) by BN0PR08CA0002.outlook.office365.com
 (2603:10b6:408:142::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 13:48:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN1PEPF00018547.mail.protection.outlook.com (10.167.248.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 13:48:25 +0000
Received: from DLEE212.ent.ti.com (157.170.170.114) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 07:48:05 -0600
Received: from DLEE209.ent.ti.com (157.170.170.98) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 07:48:05 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 2 Dec 2026 07:48:05 -0600
Received: from pratham-TI.dhcp.ti.com (pratham-ti.dhcp.ti.com [10.24.51.243])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B2Dm2IM561549;
	Wed, 2 Dec 2026 07:48:03 -0600
From: Pratham Deshmukh <p-deshmukh@ti.com>
To: <meta-arago@lists.yoctoproject.org>
CC: <denys@ti.com>, <v-singh1@ti.com>, <reatmon@ti.com>, <c-shilwant@ti.com>,
        <j-sahu@ti.com>, Pratham Deshmukh <p-deshmukh@ti.com>
Subject: [meta-arago][oe-layersetup][PATCH v2] configs: processor-sdk-analytics: Add new config for Sitara AM62D SDK wrynose 12.02.00.07.05 Release
Date: Wed, 2 Dec 2026 19:18:00 +0530
Message-ID: <20261202134800.1082432-1-p-deshmukh@ti.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018547:EE_|BL3PR10MB6259:EE_
X-MS-Office365-Filtering-Correlation-Id: dc44c850-1b2e-4229-1277-08df507af076
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|20052099010|10067099003|56012099006|261021133027099003|261022075727099003|261022113327099003|261021135927099003|261021130227099003|261021121427099003|261022115727099003|261028144727099003|261021123027099003|261026121527099003|261026135527099003|261026140227099003|261102123227099003|261022105027099003|261026130827099003|261009223027099003|18002099003|6133799003|3023799007|13003099007;
X-Microsoft-Antispam-Message-Info: 8qNtp35aZgUsbmsNIIwqGn526nHMTDcvN2iVn/4uduKqOZ+GBuFQRVCO3e6V97Rho+CUSD5A/IFflD8w7gz6JCMdEjiGAEdfhwXtPuXSck8WvBILVqVKHlCfyILWeT+wGCzAeObEggP6y1Sglifq/a+IBkWY3ybRWUjw529eXekJ5bhsGhnhmn0YpvwO6MyNDx1Ux80WbBr1RbK0xZocR3JaSxfcXrdKDbaYWvkpBedBHHYOKsksz7mFkjiI7jE7vb3SvW+fxn2I3Qm8OM1x21Fh3Bx+tL7dG2NhkZXY3Cr9Q2+LutPSh2SV5MJGwrdtmadETGN74H1wiHSSnFnDU4ReQ9BPeWo/ysp6twBUfg3SKIzwDB14zjD6x8W3o34Dn7dIgHDvuRV+H+7l81n3Gq5l9cdQvqLiUWQok4k+9UHiSkEe5IaylpUBcTaTcyRJfhog36v9vp5r3oXg7MY8rx6oV+/w7GeA3MUb4IE0qZj28mOYzwQ3sh3FpBt0bWS8JzxRBMxyp0XXV2IYiskcjw1P4vf5tWnqggmaahVAVF3EkU0283Bhk5DKg1HAkWDSTzxnPvZBYcCFnv9JiCUU2yBRqvmULxEYVHfT28glIRGon7hm4VllqQ7a0rWfDPIZnl+844UioB4cJhiHjRLw6A==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(20052099010)(10067099003)(56012099006)(261021133027099003)(261022075727099003)(261022113327099003)(261021135927099003)(261021130227099003)(261021121427099003)(261022115727099003)(261028144727099003)(261021123027099003)(261026121527099003)(261026135527099003)(261026140227099003)(261102123227099003)(261022105027099003)(261026130827099003)(261009223027099003)(18002099003)(6133799003)(3023799007)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lVuTw3OhL03QWnKM8O6FfPoEO6tkNe0uipi7fd8f92oRnCE/DAZlwhhOIMDdNcKBxVIPhpQ8mNyox34NFbEA6PIQrWGmH/vMdXicT4Rj4RPiIOZ0r41M0xnwOq1IONZTwxHrIv3pSfKfqWgdhLoZDt5gT/Fl5eu9aAvv3u3dnm43+Lt+tku8V7Mvxroa2hgP86iCOffsLDLUjy4VdAuO1D2b6Gt5uVGXF42vOvjjBnNFula9YfZwXGRSdx1fkujkrN/wXaqLDCZoI50ypoEhMlgbn1EfFxD8HeVVqYt4wfFkEyXtOv8pP9otqlRP2sTmlOpk1IyNrPH+UK+ZI4TbNeJbjPiOpPeYsdJF670Gr7fpfh36Ip92XerU3ySTXr2UxZV1OntcVIr01kdyeKlMDcU5c8WynlPJNMT593Klj6aPhIOxfb6meoiLgFecoqVM
X-Exchange-RoutingPolicyChecked: XZC7yXvOIKcSjC8GiON77yBYLCCEVL6YnSPqcJ86/XYzYkMz/YeFEGqm5xz21F8zEQ0pvAxaddTCapE650zyfuTmKcuUXXuc0lZ6zaOwDfN7h/+o7XtGLM2dnnBSroS2ZHRhADVNYDr4iA+tfL4ZWRTm+391ZiyhyTM8quhszkp4iySY58MU4Z8suzm5tKfN56+h2K6puwLhT9NwiAt1EKHFTkwnxzyGLl/UL6PvxE5IYVmNwt7X4QvoBiqQsmQxu+WYSm1vk2bjNf3Npuh39lKwz//NTaheRCF4x9nuYpVpR5IbiHBf9p77QqMpH4DUsTjB298aYwekDjMe5ZqTNQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:48:25.9164
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dc44c850-1b2e-4229-1277-08df507af076
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF00018547.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR10MB6259
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfX22jfQ2R1InbW
 /MQAbQPab5KgDK5fLs023x/Th9A3ypNnZ1PpKnYinXs/DiHiLQZTiYIRWjbSvzpzy9vAcVErWzd
 eTXOwmUaJ/duaPqrGckhuX4PJdvg8io=
X-Authority-Analysis: v=2.4 cv=OvzaWC/t c=1 sm=1 tr=0 ts=6b1021af cx=c_pps
 a=qId4hgiKfVM5Ptks7FQs9w==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=Q4-j1AaZAAAA:8 a=NEAV23lmAAAA:8
 a=iGHA9ds3AAAA:8 a=SSmOFEACAAAA:8 a=Ogauv1GLTqxd4sPfxV8A:9
 a=9H3Qd4_ONW2Ztcrla5EB:22 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-GUID: OEIdAyIQKYX0kuNoaLCJovAIfDQq-_dC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NCBTYWx0ZWRfX1aqQHqnm2STV
 Dm3joY3ec7XvISSLwFvTnZmTb3vTQJYIXobeiFjoJo5cr5ZB49/9x0UOcEYGDOe0gygor0UrroY
 DgyYZvERbwrh40xASs6Vko4lhkgYwfgnaoVVaGRSyoxsi30s68JfbP+mw+i7TvAWcoHWvErcUwu
 glcGiSH6V+7DlRzShgQyUdVM9RcuSrDV/2DjVf8XYifUcejfyg+yuaKqAXTs8yeLE0nqP3a7L5e
 W15isncR1+dVT6rgpLsv/nieh01ULf9fZWU8garAkMkHIjJER2s5cFOFT4HhQQuNqlMk+J3N+yp
 7ukQohIzLBZC5GFRfVBsXSEEfMu12QyXL4GDMfWO7dA88MfSMa6aPLw4RCE88vZYi5UoLqI3J3I
 0Gkvvu9uqoAzY5AIgSmf5FKGmFkYF0JznCt/1S0hXKt4JnNT5lrkGlUkHC4P8XRgfyniyKX8TGP
 lJiVjBbC12+eOzzNSEg==
X-Proofpoint-ORIG-GUID: OEIdAyIQKYX0kuNoaLCJovAIfDQq-_dC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020054
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Wed, 02 Dec 2026 13:48:39 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17780
Content-Type: text/plain; charset="utf-8"

Add processor-sdk-analytics-horizon-12.02.00.07.05-config
used for building AM62D.

Signed-off-by: Pratham Deshmukh <p-deshmukh@ti.com>
---
 ...cs-horizon-12.02.00.07.05-config.conf.json | 136 ++++++++++++++++++
 ...nalytics-horizon-12.02.00.07.05-config.txt |  16 +++
 ...nalytics-horizon-12.02.00.07.05-config.yml |  87 +++++++++++
 ...nalytics-horizon-12.02.00.07.05-config.xml |  66 +++++++++
 4 files changed, 305 insertions(+)
 create mode 100644 bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.conf.json
 create mode 100644 configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.txt
 create mode 100644 kas/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.yml
 create mode 100644 src/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.xml

diff --git a/bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.conf.json b/bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.conf.json
new file mode 100644
index 0000000..0b69e2c
--- /dev/null
+++ b/bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.conf.json
@@ -0,0 +1,136 @@
+{
+  "version": "1.0",
+  "description": "TI Processor SDK vwrynose-horizon-12.02.00.07.05",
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
diff --git a/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.txt b/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.txt
new file mode 100644
index 0000000..b77837b
--- /dev/null
+++ b/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.txt
@@ -0,0 +1,16 @@
+# This file takes repo entries in the format
+# repo name,repo uri,repo branch,repo commit[,layers=layer1:layer2...:layern]
+
+bitbake,https://git.openembedded.org/bitbake,2.18,6e260eb6ab1631607ea414d9ff8ede1155faa5d9
+meta-tisdk,https://github.com/TexasInstruments/meta-tisdk.git,wrynose,12.02.00.07.05,layers=meta-ti-foundational
+meta-arago,https://git.yoctoproject.org/meta-arago,wrynose,12.02.00.07,layers=meta-arago-distro:meta-arago-extras
+meta-virtualization,https://git.yoctoproject.org/meta-virtualization,wrynose,f27e2594ab43f4e596eb8e287e7e446ef4064810,layers=
+meta-openembedded,https://git.openembedded.org/meta-openembedded,wrynose,c0fcd7cca3760ef24e087ac4a31b8f357cb204da,layers=meta-networking:meta-python:meta-oe:meta-gnome:meta-filesystems:meta-multimedia
+meta-ti,https://git.yoctoproject.org/meta-ti,wrynose,12.02.00.07,layers=meta-ti-test:meta-ti-extras:meta-beagle:meta-ti-bsp
+meta-arm,https://git.yoctoproject.org/meta-arm,wrynose,673e8d7c5dcd14de58092eb73e6ecc5eee5c1735,layers=meta-arm:meta-arm-toolchain
+oe-core,https://git.openembedded.org/openembedded-core,wrynose,33a6bd6cc8a9a976902081642414bd67adc74879,layers=meta
+meta-edgeai,https://git.ti.com/git/edgeai/meta-edgeai.git,wrynose,12.02.00.07.05,layers=
+
+OECORELAYERCONF=./sample-files/bblayers.conf.sample
+OECORELOCALCONF=./sample-files/local-arago64-v3.conf.sample
+BITBAKE_INCLUSIVE_VARS=yes
diff --git a/kas/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.yml b/kas/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.yml
new file mode 100644
index 0000000..6b2848c
--- /dev/null
+++ b/kas/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.yml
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
+    commit: "12.02.00.07.05"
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
+    commit: "12.02.00.07.05"
+    path: "sources/meta-edgeai"
diff --git a/src/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.xml b/src/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.xml
new file mode 100644
index 0000000..19e6ca1
--- /dev/null
+++ b/src/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.07.05-config.xml
@@ -0,0 +1,66 @@
+<?xml version='1.0'?>
+<config>
+    <description>TI Processor SDK vwrynose-horizon-12.02.00.07.05</description>
+
+    <xi:include href='../../common/distro_arago.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+    <xi:include href='../../common/machines.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+    <xi:include href='../../templates/bblayers.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+    <xi:include href='../../templates/local-arago64-v3.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+
+    <bitbake url='https://git.openembedded.org/bitbake' branch='2.18' commit='6e260eb6ab1631607ea414d9ff8ede1155faa5d9'/>
+
+    <repos>
+        <repo name='meta-tisdk' url='https://github.com/TexasInstruments/meta-tisdk.git' branch='wrynose' commit='12.02.00.07.05'>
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
+        <repo name='meta-edgeai' url='https://git.ti.com/git/edgeai/meta-edgeai.git' branch='wrynose' commit='12.02.00.07.05'>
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

