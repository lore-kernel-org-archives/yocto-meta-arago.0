Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15793.1797006224252081987
 for <meta-arago@lists.yoctoproject.org>;
 Fri, 11 Dec 2026 08:23:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=PsMKlvDM;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=nrJ+2z64;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBExnab3536065;
	Fri, 11 Dec 2026 10:23:42 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=X0J5Vq+51twSj
	aWvcm9MDP0rl1YHr2Q0325wOn/kyGk=; b=PsMKlvDMYy/z4cqiyaJv2FfFddhFi
	5Z+DAzu8w4j1kJXXTHkWCOnrGV47C+gifbQohbNImsVTD9sZh3/CpQKzCQ/fx5+n
	rBYxUP0cwiE7ttBhbqscHlvse89Oi+2hS+lVBR1E0HG7lbrSCEAQhocscK9MMzH7
	gwbLzQhSrlAy9N7ojgl4gYXDg18fXOx/zTeWn+3NUh0T/CtJg6aHLD3LHx6aILac
	rHEG/yoc6xVnlnEeuNuB39sphFP7j0hmuXur7UaExIDKSkEAeMrYENCNXBTR1eRS
	SWxNMpFAUNKWuho83FWIF4qpyTDxn9FShMN5oCUxcTH+Xclg+pzs2IoXg==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010068.outbound.protection.outlook.com [52.101.61.68])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jgea2a2w9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 10:23:41 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aohY3jqtXolHAmGJLzc0b7wD+AIcT8tnt0thCAC9tKB+hUca8cIb1BJzRiXeLElfjpJn6kGhK8JzL4XmkGMUwmPfTRhJc0eYTv9PKm0ilhVyQ7/V092Vzp+xpJn5/JS5nrmBJ3lkP9WOk9hgTDowdEVqP0TPSeUx9kTjp73u3a5IL1Yy4DAmHGxoSI47DURY6anyiBAWom2bPfPBJzSMFMfqCa4OIYAAfsZcu+aKbnOOlZ4s795kvXj1y6QzjsJWcEV0GkRrtC2o1KLB72TbgKRTiuWMtzgleldBM3oSNJFM74FK9EZaspGmUJsQHcM2vhBdkUdN/OP1XJq2lHc25g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X0J5Vq+51twSjaWvcm9MDP0rl1YHr2Q0325wOn/kyGk=;
 b=bwy8qWBVQtjpvQe1DlcB5D3dSLp5U9v9L+vmv949dYB2txO2bb5FIQbvOz7oEII6EwZxdV+uSS0UBvRkCzjAmsOOiFr6+xf3nsWz3sOk2F6yJ1bzKmOBTp+QIJ2Ed3pq6X4rPs/nbwVkblqQLFh1Dk1EK0LU4HBAihtfLa0CCnkq85PXd541ul1tBLfAyZ0hOF5jnfmjenKxr4ycmCPNOpFg+ij7y8+dN6zYpmXwTc4SFVZbfj9AEk0WaltEK+jonxaTYO2zoeTFmSDdHi3L8OlIuFpGLXvL5uIkaYmIKteG4vJ/To72GA1Hb+NXv6VN/8TNSm72BCE4XtLMiHJRSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X0J5Vq+51twSjaWvcm9MDP0rl1YHr2Q0325wOn/kyGk=;
 b=nrJ+2z64HBHL/Ojux/VOCgl7GnAHo3ie8/X+lHC05ZD70fBmV4VskdkG/+KpoHIc9ajihTtnL8cJ5JDUq4snEXsiNS5eO/C0LHYBscqJy9fnHvS9yJHVKJhAIAHkJIKOT8ooXsk3677CJnuc1rZsyadkauCV6hEfe9kaVKbhr10=
Received: from BN9PR03CA0056.namprd03.prod.outlook.com (2603:10b6:408:fb::31)
 by SA1PR10MB7813.namprd10.prod.outlook.com (2603:10b6:806:3a9::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 16:23:30 +0000
Received: from BN3PEPF00022BCF.namprd03.prod.outlook.com
 (2603:10b6:408:fb:cafe::2b) by BN9PR03CA0056.outlook.office365.com
 (2603:10b6:408:fb::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Fri, 11
 Dec 2026 16:23:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN3PEPF00022BCF.mail.protection.outlook.com (10.167.248.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 16:23:29 +0000
Received: from DFLE207.ent.ti.com (10.64.6.65) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 10:22:36 -0600
Received: from DFLE211.ent.ti.com (10.64.6.69) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 10:22:35 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 11 Dec 2026 10:22:35 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BBGMZnk2620397;
	Fri, 11 Dec 2026 10:22:35 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xc3OF-000000045tP-2JG3;
	Fri, 11 Dec 2026 10:22:35 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
Subject: [oe-layersetup][master][PATCH] arago-wrynose-12x-*: Prepare for upcoming 13.x LTS
Date: Fri, 11 Dec 2026 10:22:35 -0600
Message-ID: <20261211162235.975956-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCF:EE_|SA1PR10MB7813:EE_
X-MS-Office365-Filtering-Correlation-Id: e5adc92c-b446-4d30-b44b-08df57a3174e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|10067099003|20052099010|261009221227099003|261028144727099003|56012099006|261021135927099003|261021130227099003|261022113327099003|261022075727099003|261021123027099003|261026121527099003|261009223027099003|261026135527099003|261022115727099003|261026140227099003|261021133027099003|261102123227099003|261022105027099003|261021121427099003|261026130827099003|6133799003|18002099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: D85upK9Hm7M2tsZJy9hxI3W19tatxtF8WeYMLyC5izTXgJGJwdzM92lQFAy53TBTL/qqzpO3Zvh0hoZTJpT7u1IuagCOEtDFtsjTyw01cooiu5fSJeO+mvo5wlz7fkUUg8J/Ijsmt6mY4/njGPH3RUozQPxYCeRc6BGhx5ccDNeBGGno9J+62Re1JQQ4Xe6xStM0kz3UW90uO150ZYEezCSWqWZcxBFL/7vNWZdAFbCavMnZN4jOI7sd6dDxQ149mlDyKATZ61ZNZMFxRTX2+qH/8FdtqMSilQZCnH+8t7tmvYMSqpZ3n76Lirr1kGdNaLd/uFHFopc7MmhmQLNrpsEPJMhuxKD2Pn1fos9+SzY+vzTNx282wZjvsI5UK++O7iHhmiJCgcRiGCSg6sBr1uaL+d1MdtbxOFpltRWcseRGwFpcJSaj/tO6IMoGGbXadGztjm1YMDkONHQEhh1Uafn3zUViRinqDcw8WR+JWqsPVnk639DrPBQbnkvo9BNpuITqUXgTbv5lv2TPGtsQWsjaxAHCDaS9jlBG96g33y5BqktXSez53xBaL/dxw87ly4u3COXOXkBeKS3cgWsu+WSg338ArJn/ITnaeQiqqtcsNzaOjuJ9qHGlz/xtpXVkafYc4n5rKdjNVzPJwVUD4Q==
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(10067099003)(20052099010)(261009221227099003)(261028144727099003)(56012099006)(261021135927099003)(261021130227099003)(261022113327099003)(261022075727099003)(261021123027099003)(261026121527099003)(261009223027099003)(261026135527099003)(261022115727099003)(261026140227099003)(261021133027099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026130827099003)(6133799003)(18002099003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: k6f6QLaEJPxSGWBwi2cLtHDUIQ8WY5DdOGptoX1nhaPHVUrnMHEtDQ1qigImp1CzaCAJTKuD6EFmllA9EKhtWMSDyMovGcvoX18l6PPWa4Qih5AhmK0sjTgLC32vDRcil+gzGpHIumnztx9LjuoKxifsa7I8ACFodGh5L25qa/9U7ac/oBDuMDUcHH9qfZM930vEz1xujv99DIO4SbZ1dlaKx9FkHzOGu6UCSOAToMTXbYzmYegqLp0rzNuUWwPkK3plW5gQqarj8iTd7O8uKib9rshzy+Woq6fEr/3fYclB4cV2ZU7/gk3e2yr6wICz4aZ1GKZJW0vCA1jwT0GW1NeT5JLTZHZXPaefXlYOB5SFB+t1YGBggOlrIFFgngrTsO2vF55bfyaWWeR673iNgayMCvXDWC6NJY6P22GbkBP/l1touEHsnyU2tkylwJFC
X-Exchange-RoutingPolicyChecked: YYipW3HmkXgh7oJrpGx7yCONJAxRmU3GeMFXNADKHojjWhSxmcc0aZXe/5kmZ4BjH8quAo4ciO2aiYWdCoEwClD2l5Flx2G+UgNluDBPTO8Obl3Jpg1bLEvo5VeuxJiZP8QV5UfVq7waf7uTbuO/DwaifpmpTHxYwGMjnRjPbMNklKOY8hJtzU9FW4y7mshMrIRXVR4L83Lh/FirQ5FmRwVkMPI2mtXMNX4TEVjecAtHKQyM82OTpHuypps+C7FlqiAFykGR/5oucteEGsMjsacLOzDKowYMcx7cta4jsJHJUz+lJkq2G8Wpg5ByEaQ7ZfiYHWv7uI4FWTJZ6zuaWQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:23:29.1053
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e5adc92c-b446-4d30-b44b-08df57a3174e
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BCF.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR10MB7813
X-Proofpoint-ORIG-GUID: 8p8PA2254M32ykA4fFLYiEd3Krwu8VgL
X-Proofpoint-GUID: 8p8PA2254M32ykA4fFLYiEd3Krwu8VgL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NSBTYWx0ZWRfX0XixaogeO0JH
 JYty8Pbo8EXrgBX8OCyfSUF+090KMYP2L8YFop7UrvjK4/dZHZH2DuzZtvmeRsUFp0F4gdbX7GE
 Cmq3jKv+NQB4aw0S+C4GeDGoySo9eSM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NSBTYWx0ZWRfX79g9Ts/r6llU
 dLioRV2rM7rgj7UW+IZuxGn44AdQd1TPeHUahJ7/iRbOzymDPXiIYdPKrMsQt3Tw+OA6rCK1qTn
 9AW/la40wHdpq2xF0o3i/UNTd5sU91UlHDJa5Nrfz/gCx54X/SC8NN8xzVWHDijI/9tO7oAulcH
 sjuENcq3Yc3pPioYQVc5HQwXyVhLeQY/DhPreVhtQLjxc5lvKxvCaEc8AcdIxlOWcZzz/70Poom
 Y+KtFePex9nyTTLhInutjWh07fl7swGsbJKxCydhzdGyxpwnOLstQAM4R8Vqr+eY73aphhRFxMj
 A0FrxMMeVWkwbIBt6LTFR7Y+2FvN+jDEBqCdFyEufGHFNX9FXe1eZCcC+quUT9jikUahoytZ0X8
 t4lqOrRJ5ceiC7fm/bZ7Y3vXPULJsvdnGtA3jH1dTh3rUmPZ5UQofneK+vNqcstd2PBYdJxb/OB
 Nlyzh1O+oJ65MYk2K0Q==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b1c238d cx=c_pps
 a=UdDD+omNl1Ext3Jod4IcCg==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=iGHA9ds3AAAA:8 a=Q4-j1AaZAAAA:8 a=NEAV23lmAAAA:8 a=WNDY76dxAAAA:8
 a=SSmOFEACAAAA:8 a=sozttTNsAAAA:8 a=_H9BcrMYTXeFxGAj9xAA:9
 a=nM-MV4yxpKKO9kiQg6Ot:22 a=9H3Qd4_ONW2Ztcrla5EB:22 a=HFDSX3BADwN2sFIQuyTb:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 spamscore=0 clxscore=1015 priorityscore=1501
 impostorscore=0 malwarescore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110065
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Fri, 11 Dec 2026 16:23:49 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17797
Content-Type: text/plain; charset="utf-8"

Break out the settings for building the previous LTS (12.x) when we start
a new LTS (13.x).

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 ....json => arago-wrynose-12x-config.conf.json} |  4 ++--
 ... => arago-wrynose-12x-next-config.conf.json} |  4 ++--
 ...onfig.conf => arago-wrynose-12x-config.conf} |  6 +++---
 .../configs/arago-wrynose-12x-next-config.conf  |  8 ++++++++
 ...-config.txt => arago-wrynose-12x-config.txt} |  4 +++-
 ...ig.txt => arago-wrynose-12x-next-config.txt} | 17 ++++++++++++++---
 ...-config.yml => arago-wrynose-12x-config.yml} |  6 +++++-
 ...ig.yml => arago-wrynose-12x-next-config.yml} | 15 ++++++---------
 ...-config.xml => arago-wrynose-12x-config.xml} |  8 ++++++--
 ...ig.xml => arago-wrynose-12x-next-config.xml} | 16 ++++++++--------
 10 files changed, 57 insertions(+), 31 deletions(-)
 copy bitbake-setup/{coresdk/coresdk-12.02.00.07-config.conf.json => arago-wrynose-12x-config.conf.json} (96%)
 copy bitbake-setup/{coresdk/coresdk-12.02.00.07-config.conf.json => arago-wrynose-12x-next-config.conf.json} (96%)
 copy conf/fragments/localconf/configs/{arago-scarthgap-10x-config.conf => arago-wrynose-12x-config.conf} (62%)
 create mode 100644 conf/fragments/localconf/configs/arago-wrynose-12x-next-config.conf
 copy configs/{arago-wrynose-config.txt => arago-wrynose-12x-config.txt} (92%)
 copy configs/{arago-wrynose-luks-config.txt => arago-wrynose-12x-next-config.txt} (60%)
 copy kas/{arago-wrynose-config.yml => arago-wrynose-12x-config.yml} (91%)
 copy kas/{arago-wrynose-luks-config.yml => arago-wrynose-12x-next-config.yml} (80%)
 copy src/configs/{arago-wrynose-config.xml => arago-wrynose-12x-config.xml} (93%)
 copy src/configs/{arago-wrynose-luks-config.xml => arago-wrynose-12x-next-config.xml} (83%)

diff --git a/bitbake-setup/coresdk/coresdk-12.02.00.07-config.conf.json b/bitbake-setup/arago-wrynose-12x-config.conf.json
similarity index 96%
copy from bitbake-setup/coresdk/coresdk-12.02.00.07-config.conf.json
copy to bitbake-setup/arago-wrynose-12x-config.conf.json
index b3de943..1517032 100644
--- a/bitbake-setup/coresdk/coresdk-12.02.00.07-config.conf.json
+++ b/bitbake-setup/arago-wrynose-12x-config.conf.json
@@ -1,6 +1,6 @@
 {
   "version": "1.0",
-  "description": "TI CoreSDK v12.02.00.07",
+  "description": "Arago reference distribution for wrynose 12.x",
   "sources": {
     "oe-layersetup": {
       "git-remote": {
@@ -108,7 +108,7 @@
         "name": "arago",
         "description": "TI Arago distro build",
         "bb-layers": [ "meta-arago/meta-arago-distro","meta-arago/meta-arago-extras","meta-qt6","meta-virtualization","meta-openembedded/meta-networking","meta-openembedded/meta-python","meta-openembedded/meta-oe","meta-openembedded/meta-gnome","meta-openembedded/meta-filesystems","meta-openembedded/meta-multimedia","meta-ti/meta-ti-test","meta-ti/meta-ti-extras","meta-ti/meta-beagle","meta-ti/meta-ti-bsp","meta-arm/meta-arm","meta-arm/meta-arm-toolchain","oe-core/meta","oe-layersetup" ],
-        "oe-fragments": [ "oe-layersetup/localconf/local-arago64-v3" ],
+        "oe-fragments": [ "oe-layersetup/localconf/local-arago64-v2", "oe-layersetup/localconf/configs/arago-wrynose-12x-config.conf" ],
         "oe-fragments-one-of": {
           "machine": {
             "description": "Available target machines",
diff --git a/bitbake-setup/coresdk/coresdk-12.02.00.07-config.conf.json b/bitbake-setup/arago-wrynose-12x-next-config.conf.json
similarity index 96%
copy from bitbake-setup/coresdk/coresdk-12.02.00.07-config.conf.json
copy to bitbake-setup/arago-wrynose-12x-next-config.conf.json
index b3de943..2a33c03 100644
--- a/bitbake-setup/coresdk/coresdk-12.02.00.07-config.conf.json
+++ b/bitbake-setup/arago-wrynose-12x-next-config.conf.json
@@ -1,6 +1,6 @@
 {
   "version": "1.0",
-  "description": "TI CoreSDK v12.02.00.07",
+  "description": "Arago reference distribution for scarthgap-next (CICD)",
   "sources": {
     "oe-layersetup": {
       "git-remote": {
@@ -108,7 +108,7 @@
         "name": "arago",
         "description": "TI Arago distro build",
         "bb-layers": [ "meta-arago/meta-arago-distro","meta-arago/meta-arago-extras","meta-qt6","meta-virtualization","meta-openembedded/meta-networking","meta-openembedded/meta-python","meta-openembedded/meta-oe","meta-openembedded/meta-gnome","meta-openembedded/meta-filesystems","meta-openembedded/meta-multimedia","meta-ti/meta-ti-test","meta-ti/meta-ti-extras","meta-ti/meta-beagle","meta-ti/meta-ti-bsp","meta-arm/meta-arm","meta-arm/meta-arm-toolchain","oe-core/meta","oe-layersetup" ],
-        "oe-fragments": [ "oe-layersetup/localconf/local-arago64-v3" ],
+        "oe-fragments": [ "oe-layersetup/localconf/local-arago64-v2", "oe-layersetup/localconf/configs/arago-wrynose-12x-next-config.conf" ],
         "oe-fragments-one-of": {
           "machine": {
             "description": "Available target machines",
diff --git a/conf/fragments/localconf/configs/arago-scarthgap-10x-config.conf b/conf/fragments/localconf/configs/arago-wrynose-12x-config.conf
similarity index 62%
copy from conf/fragments/localconf/configs/arago-scarthgap-10x-config.conf
copy to conf/fragments/localconf/configs/arago-wrynose-12x-config.conf
index 6f4bf47..f53ef0f 100644
--- a/conf/fragments/localconf/configs/arago-scarthgap-10x-config.conf
+++ b/conf/fragments/localconf/configs/arago-wrynose-12x-config.conf
@@ -1,4 +1,4 @@
-BB_CONF_FRAGMENT_SUMMARY = "Config specific overrides for arago-scarthgap-10x-config"
-BB_CONF_FRAGMENT_DESCRIPTION = "Config specific overrides for arago-scarthgap-10x-config"
+BB_CONF_FRAGMENT_SUMMARY = "Config specific overrides for arago-wrynose-12x-config"
+BB_CONF_FRAGMENT_DESCRIPTION = "Config specific overrides for arago-wrynose-12x-config"
 
-TI_PREFERRED_BSP = "ti-6_6"
+TI_PREFERRED_BSP = "ti-6_18"
diff --git a/conf/fragments/localconf/configs/arago-wrynose-12x-next-config.conf b/conf/fragments/localconf/configs/arago-wrynose-12x-next-config.conf
new file mode 100644
index 0000000..119c574
--- /dev/null
+++ b/conf/fragments/localconf/configs/arago-wrynose-12x-next-config.conf
@@ -0,0 +1,8 @@
+BB_CONF_FRAGMENT_SUMMARY = "Config specific overrides for arago-wrynose-12x-next-config"
+BB_CONF_FRAGMENT_DESCRIPTION = "Config specific overrides for arago-wrynose-12x-next-config"
+
+TI_PREFERRED_BSP = "ti-6_18"
+OVERRIDES:append = ":recipe-${@os.path.basename(d.getVar('FILE'))}"
+BRANCH:recipe-linux-ti-staging_6.18.bb = "ti-linux-6.18.y-cicd"
+BRANCH:recipe-linux-ti-staging-rt_6.18.bb = "ti-rt-linux-6.18.y-cicd"
+BRANCH:recipe-u-boot-ti-staging_2026.01.bb = "ti-u-boot-2026.01-next"
diff --git a/configs/arago-wrynose-config.txt b/configs/arago-wrynose-12x-config.txt
similarity index 92%
copy from configs/arago-wrynose-config.txt
copy to configs/arago-wrynose-12x-config.txt
index 7fcb52b..8630680 100644
--- a/configs/arago-wrynose-config.txt
+++ b/configs/arago-wrynose-12x-config.txt
@@ -14,5 +14,7 @@ meta-arm,https://git.yoctoproject.org/meta-arm,wrynose,HEAD,layers=meta-arm:meta
 oe-core,https://git.openembedded.org/openembedded-core,wrynose,HEAD,layers=meta
 
 OECORELAYERCONF=./sample-files/bblayers.conf.sample
-OECORELOCALCONF=./sample-files/local-arago64-v3.conf.sample
+OECORELOCALCONF=./sample-files/local-arago64-v2.conf.sample
 BITBAKE_INCLUSIVE_VARS=yes
+
+LOCALCONF:TI_PREFERRED_BSP = "ti-6_18"
diff --git a/configs/arago-wrynose-luks-config.txt b/configs/arago-wrynose-12x-next-config.txt
similarity index 60%
copy from configs/arago-wrynose-luks-config.txt
copy to configs/arago-wrynose-12x-next-config.txt
index 46feae2..598dc0a 100644
--- a/configs/arago-wrynose-luks-config.txt
+++ b/configs/arago-wrynose-12x-next-config.txt
@@ -1,12 +1,19 @@
 # This file takes repo entries in the format
 # repo name,repo uri,repo branch,repo commit[,layers=layer1:layer2...:layern]
 
+MOTD: NOTE:
+MOTD: NOTE: This config is reserved for CI/CD testing and requires manual intervention to build
+MOTD: NOTE:
+MOTD: NOTE: A few SRCREVs in the recipes might refer to commits on cicd/next branches for their
+MOTD: NOTE: repos.  These recipes will not build correctly without also a change in your local.conf
+MOTD: NOTE: to point the recipe to the appropriate cicd/next branch for that recipe.
+MOTD: NOTE:
+
 bitbake,https://git.openembedded.org/bitbake,2.18,HEAD
 meta-arago,https://git.yoctoproject.org/meta-arago,wrynose,HEAD,layers=meta-arago-distro:meta-arago-extras
 #meta-flutter,https://github.com/meta-flutter/meta-flutter.git,wrynose,HEAD,layers=.:meta-flutter-apps
 #meta-browser,https://github.com/OSSystems/meta-browser.git,wrynose,e07817d8f8ada5340347c34f1ac6d5ee68eaa5ff,layers=meta-chromium
 #meta-selinux,https://git.yoctoproject.org/meta-selinux,wrynose,HEAD,layers=
-meta-security,https://git.yoctoproject.org/meta-security,wrynose,HEAD,layers=meta-tpm
 meta-qt6,https://code.qt.io/yocto/meta-qt6.git,6.11,HEAD,layers=
 meta-virtualization,https://git.yoctoproject.org/meta-virtualization,wrynose,HEAD,layers=
 meta-openembedded,https://git.openembedded.org/meta-openembedded,wrynose,HEAD,layers=meta-networking:meta-python:meta-oe:meta-gnome:meta-filesystems:meta-multimedia
@@ -15,7 +22,11 @@ meta-arm,https://git.yoctoproject.org/meta-arm,wrynose,HEAD,layers=meta-arm:meta
 oe-core,https://git.openembedded.org/openembedded-core,wrynose,HEAD,layers=meta
 
 OECORELAYERCONF=./sample-files/bblayers.conf.sample
-OECORELOCALCONF=./sample-files/local-arago64-v3.conf.sample
+OECORELOCALCONF=./sample-files/local-arago64-v2.conf.sample
 BITBAKE_INCLUSIVE_VARS=yes
 
-LOCALCONF:DISTRO_FEATURES:append = " tpm luks"
+LOCALCONF:TI_PREFERRED_BSP = "ti-6_18"
+LOCALCONF:OVERRIDES:append = ":recipe-${@os.path.basename(d.getVar('FILE'))}"
+LOCALCONF:BRANCH:recipe-linux-ti-staging_6.18.bb = "ti-linux-6.18.y-cicd"
+LOCALCONF:BRANCH:recipe-linux-ti-staging-rt_6.18.bb = "ti-rt-linux-6.18.y-cicd"
+LOCALCONF:BRANCH:recipe-u-boot-ti-staging_2026.01.bb = "ti-u-boot-2026.01-next"
diff --git a/kas/arago-wrynose-config.yml b/kas/arago-wrynose-12x-config.yml
similarity index 91%
copy from kas/arago-wrynose-config.yml
copy to kas/arago-wrynose-12x-config.yml
index 77b0170..0505058 100644
--- a/kas/arago-wrynose-config.yml
+++ b/kas/arago-wrynose-12x-config.yml
@@ -3,7 +3,7 @@ header:
   version: 17
   includes:
     - kas/templates/bblayers.conf.yml
-    - kas/templates/local-arago64-v3.conf.yml
+    - kas/templates/local-arago64-v2.conf.yml
 
 target: tisdk-default-image
 
@@ -69,3 +69,7 @@ repos:
     path: "sources/oe-core"
     layers:
       meta:
+
+local_conf_header:
+  oe-layersetup-local-conf-config-specific: |
+    TI_PREFERRED_BSP = "ti-6_18"
diff --git a/kas/arago-wrynose-luks-config.yml b/kas/arago-wrynose-12x-next-config.yml
similarity index 80%
copy from kas/arago-wrynose-luks-config.yml
copy to kas/arago-wrynose-12x-next-config.yml
index f9c298c..8b6f8f4 100644
--- a/kas/arago-wrynose-luks-config.yml
+++ b/kas/arago-wrynose-12x-next-config.yml
@@ -3,7 +3,7 @@ header:
   version: 17
   includes:
     - kas/templates/bblayers.conf.yml
-    - kas/templates/local-arago64-v3.conf.yml
+    - kas/templates/local-arago64-v2.conf.yml
 
 target: tisdk-default-image
 
@@ -23,13 +23,6 @@ repos:
       meta-arago-distro:
       meta-arago-extras:
 
-  meta-security:
-    url: "https://git.yoctoproject.org/meta-security"
-    branch: "wrynose"
-    path: "sources/meta-security"
-    layers:
-      meta-tpm:
-
   meta-qt6:
     url: "https://code.qt.io/yocto/meta-qt6.git"
     branch: "6.11"
@@ -79,4 +72,8 @@ repos:
 
 local_conf_header:
   oe-layersetup-local-conf-config-specific: |
-    DISTRO_FEATURES:append = " tpm luks"
+    TI_PREFERRED_BSP = "ti-6_18"
+    OVERRIDES:append = ":recipe-${@os.path.basename(d.getVar('FILE'))}"
+    BRANCH:recipe-linux-ti-staging_6.18.bb = "ti-linux-6.18.y-cicd"
+    BRANCH:recipe-linux-ti-staging-rt_6.18.bb = "ti-rt-linux-6.18.y-cicd"
+    BRANCH:recipe-u-boot-ti-staging_2026.01.bb = "ti-u-boot-2026.01-next"
diff --git a/src/configs/arago-wrynose-config.xml b/src/configs/arago-wrynose-12x-config.xml
similarity index 93%
copy from src/configs/arago-wrynose-config.xml
copy to src/configs/arago-wrynose-12x-config.xml
index 8b07c8e..df6e9f6 100644
--- a/src/configs/arago-wrynose-config.xml
+++ b/src/configs/arago-wrynose-12x-config.xml
@@ -1,11 +1,11 @@
 <?xml version='1.0'?>
 <config>
-    <description>Arago reference distribution for wrynose</description>
+    <description>Arago reference distribution for wrynose 12.x</description>
 
     <xi:include href='../common/distro_arago.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../common/machines.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../templates/bblayers.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
-    <xi:include href='../templates/local-arago64-v3.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+    <xi:include href='../templates/local-arago64-v2.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
 
     <bitbake url='https://git.openembedded.org/bitbake' branch='2.18' commit='HEAD'/>
 
@@ -67,6 +67,10 @@
         </repo>
     </repos>
 
+    <local-conf>
+        <line>TI_PREFERRED_BSP = "ti-6_18"</line>
+    </local-conf>
+
     <tools>
         <tool type='oe-layersetup'>
             <var name='BITBAKE_INCLUSIVE_VARS' value='yes'/>
diff --git a/src/configs/arago-wrynose-luks-config.xml b/src/configs/arago-wrynose-12x-next-config.xml
similarity index 83%
copy from src/configs/arago-wrynose-luks-config.xml
copy to src/configs/arago-wrynose-12x-next-config.xml
index a9e7149..df93e60 100644
--- a/src/configs/arago-wrynose-luks-config.xml
+++ b/src/configs/arago-wrynose-12x-next-config.xml
@@ -1,11 +1,12 @@
 <?xml version='1.0'?>
 <config>
-    <description>Arago reference distribution for wrynose</description>
+    <description>Arago reference distribution for scarthgap-next (CICD)</description>
 
+    <xi:include href='../common/motd_cicd.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../common/distro_arago.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../common/machines.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../templates/bblayers.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
-    <xi:include href='../templates/local-arago64-v3.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+    <xi:include href='../templates/local-arago64-v2.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
 
     <bitbake url='https://git.openembedded.org/bitbake' branch='2.18' commit='HEAD'/>
 
@@ -30,11 +31,6 @@
         <repo name='meta-selinux' url='https://git.yoctoproject.org/meta-selinux' branch='wrynose' commit='HEAD' disabled='true'>
             <layers/>
         </repo>
-        <repo name='meta-security' url='https://git.yoctoproject.org/meta-security' branch='wrynose' commit='HEAD'>
-            <layers>
-                <layer>meta-tpm</layer>
-            </layers>
-        </repo>
         <repo name='meta-qt6' url='https://code.qt.io/yocto/meta-qt6.git' branch='6.11' commit='HEAD'>
             <layers/>
         </repo>
@@ -73,7 +69,11 @@
     </repos>
 
     <local-conf>
-        <line>DISTRO_FEATURES:append = " tpm luks"</line>
+        <line>TI_PREFERRED_BSP = "ti-6_18"</line>
+        <line>OVERRIDES:append = ":recipe-${@os.path.basename(d.getVar('FILE'))}"</line>
+        <line>BRANCH:recipe-linux-ti-staging_6.18.bb = "ti-linux-6.18.y-cicd"</line>
+        <line>BRANCH:recipe-linux-ti-staging-rt_6.18.bb = "ti-rt-linux-6.18.y-cicd"</line>
+        <line>BRANCH:recipe-u-boot-ti-staging_2026.01.bb = "ti-u-boot-2026.01-next"</line>
     </local-conf>
 
     <tools>
-- 
2.43.0

