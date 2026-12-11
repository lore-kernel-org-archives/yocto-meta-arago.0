Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16045.1797006896903257303
 for <meta-arago@lists.yoctoproject.org>;
 Fri, 11 Dec 2026 08:34:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=NvOr349P;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=RLSYZPgw;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BBExRuV3143625;
	Fri, 11 Dec 2026 10:34:55 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=BwJcXTILr5Zru
	qChQtftN+/07mXP2oVSh8Tx4PeZeQc=; b=NvOr349P5lnEBY5Nz1jypHDEkkph2
	HmCcGiPaFNmWrViBKhNo5B70wPvIRstmyqv12gujrAFZWGClJWJM9EVZaUwpZaqJ
	6aOIwGIXDatcfZRUv9ICb6CrLsBxnadNI2DW4ckb6nKFG41ZEHcy/o29I53NBxsF
	QFxj5C7lozfQ99KM252QdvfcAuOW7fagA0Csh35dQx0XB/I48LYj8BxiR+GXdIOO
	OKba8+zfG2KJQrPReDdrhN8e2iXGCD3fPGyyCPsNHwouEZOY/tHSwYVnSx7RJX6P
	y/ZjB6ao+tTtRyOHed4Cpra8qGyUgBTiX51d79vyt7UA4R7gi+Lo6vmDQ==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010006.outbound.protection.outlook.com [52.101.61.6])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jgeb7j53d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 10:34:55 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g68L8HdnRgPtG0W7qGCssslgCsCtnQeksJcaD0lLXahDsOmnqvLNzfVMtL89UsoJtWPN1XvKM8RErCfOxI0dpnoBkAvDN069loHgayBlF9G6DO6UFWRVBSVjZ7+WsfMOvT8I6XyYyiMKpxAiaTTE1g4nbXqmjwE3vAvzcgMbqXQs9bDEZlVIqsXmPzv+BZBsSVod7Ef/W91togFTGOntnt+Rf4NlntJ36XlgR7Xp8j2w9Ro0S+PjPoN9vghzXyhjSUeKkgk+dVUr5GVOPCZF34ux+IOagY55lU7fE9g58NuzsXvUqgGj+XUTYKzz6Fc3+TEhyC2LtcArcPLWtfFTQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BwJcXTILr5ZruqChQtftN+/07mXP2oVSh8Tx4PeZeQc=;
 b=jVek0nFbJN+F1v6KAFPIrd6YUaOdSi/XnWDu9AqRF+71ce0hA4y3gWrqiQu5miAgsaMrsLorKBhn9EqlZfYMTfeW+P1t0hxqvLywcH5QoZf4RYr4gtwMC24C3PzlvkARLg0mzEhu0/DLDd5KNgrr59N5lKSdYkjFuHBDRrJ/jJZ7l57tS7kbKU1L0f9qsy8DgHHyw9GQ8WmIRk/CILOzJov6NxRDReXQLs8JI8cA9rpF4To0eUhRXlqNFgw21ilrC9l08eLQ6J9W5LRivHa3se2pnjmilPs7BT1oe4CHnseidy7h9guT7/u/fjG4SIaZzuga5W1dteNhIUqtxP7O7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BwJcXTILr5ZruqChQtftN+/07mXP2oVSh8Tx4PeZeQc=;
 b=RLSYZPgw2Uqi5H15u7wZSFtwqJHYUJ2erLJvX2m010/BfoLWOdwQ2JxNCyun0n+f9ZEEo7b8/ibcOM1+v3Vi8CBOVVjldvQqAXpDqO4vxQi5JBCC66ezxpyCurtfNf2cZ4oGAO4ChSUymIbVf46tu0FySlxKDyEWMKb0PcXa9ZI=
Received: from PH0PR13CA0018.namprd13.prod.outlook.com (2603:10b6:510:343::17)
 by DM6PR10MB4267.namprd10.prod.outlook.com (2603:10b6:5:214::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 16:34:50 +0000
Received: from MW2PEPF00014674.namprd04.prod.outlook.com
 (2603:10b6:510:343:cafe::2) by PH0PR13CA0018.outlook.office365.com
 (2603:10b6:510:343::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Fri, 11
 Dec 2026 16:34:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 MW2PEPF00014674.mail.protection.outlook.com (10.167.249.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 16:34:47 +0000
Received: from DFLE213.ent.ti.com (10.64.6.71) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 10:33:43 -0600
Received: from DFLE200.ent.ti.com (10.64.6.58) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 10:33:43 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 11 Dec 2026 10:33:43 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BBGXhQo2638997;
	Fri, 11 Dec 2026 10:33:43 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xc3Z1-0000000466h-1UzN;
	Fri, 11 Dec 2026 10:33:43 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
Subject: [oe-layersetup][master][PATCH v2] arago-wrynose-12x-*: Prepare for upcoming 13.x LTS
Date: Fri, 11 Dec 2026 10:33:43 -0600
Message-ID: <20261211163343.976780-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW2PEPF00014674:EE_|DM6PR10MB4267:EE_
X-MS-Office365-Filtering-Correlation-Id: 529bdc86-4900-4370-c677-08df57a4ab79
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|376014|23010399003|82310400026|20052099010|18002099003|261022113327099003|56012099006|261021135927099003|261102123227099003|261021123027099003|261028144727099003|261026140227099003|261022075727099003|261022115727099003|261021121427099003|261021133027099003|261022105027099003|261026130827099003|261021130227099003|261026135527099003|10067099003|261026121527099003|261009223027099003|261009221227099003|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: L5sRSVlpWR5kgC2dmVNGWHiQlQHRDNxhgMXH9WNzjbwotPGhNlzH0njelBsQwMWo4Gd6vRgGM3t05GNy0EHYZavb3xK7SfS2NJsIs4Cu6u0NQSesTAJ5ZHRhXYNQlNR6yi9xL61oY1tclK8AQumtULyZOu4arTboVgkQ5Fkjz63M9ObmvHgqxGiP68YqMH6DY8a3qQsvGA8dTEYoGsiGAl59YkMsmTEABq/qjTobZu4dINR+UJ8uCLJlcoTXxvyhTUPIFm+IyGJJHe6iVDRzALTJoeREueAxx3BzNUWx4ZqxnTtRYlvhcrgHATjLwFcijoZqmk05AvMzsuum2mQ6HktZ2U4jL/sS0zArEkwNriOdbtlRPT7Pg/4g+Xbh7zhO78OBe+R+/ElrzcUn/mSRlVlWJiBbVYgiZpGZfn/mSLEH1EdJqKmSOsdSE5Nt2BvlNW0uBnlD3Wu97wL2dNZJsSayOURODZG2weVDCFLeHZXF9JaDQmCpgVyi3uq+o1OW1xRYATy4pjqv959gV5YM3+KppJnDQ8LqSFQSqe2o3RiMIiRyBsVpwem1hocjOZimLjAtpBiFdrGlcl/TLg0+MnscX3OWNEmvWgZd/6OO1ZGNeO8kY9iHKpGCOD522dRSBd+De1DgbriOqMwALV8p5Q==
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(20052099010)(18002099003)(261022113327099003)(56012099006)(261021135927099003)(261102123227099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022115727099003)(261021121427099003)(261021133027099003)(261022105027099003)(261026130827099003)(261021130227099003)(261026135527099003)(10067099003)(261026121527099003)(261009223027099003)(261009221227099003)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: b1POYfW5afdjIyKDFNwL3AJHQIaoc1gltmkdCZxu4M4Kxn3EoVV/w9rQ6J0bh2ffrRjPVDBjqL+N2i1XrXP9adjfZmDjiqrTSwv/edToZreccibUxf4eitWGb0CcgKSFocEeSXxWAyH9bNQptriITVJIEN+1FDTnpv97uPnGFpEYekUd/PtCHFRVIejeu33nnP5qlFVV+shsByTI4h38YBMO5SaNXuhg0mQ2dkw8yFrUa0Li5TFyFmBPF/cDOkcPI/3Js5FfsHAOPrXzyAcs1zKM7nr4V9/d+qz3jn3pzI9oLzCKIGbxNPI2OqYI18+hwCsMbL52YxDz26r8OxtPMSt0tSSr8Q+EtiTQ0walXTQ8aXDjbiBs/S2LiDCpCRNysgFOhT1yPQUkha8/EsApM+m9Afzi9sHf9TdZ3a3eKId8IP5VyqtL00gPGANsS82C
X-Exchange-RoutingPolicyChecked: e99P20nxWTtdGrDtR3izSZtuvkz5DkD0SgXZKch5tDKjCgW4166pe2vxXpylRpFPZz2eKHg/qeNRe/+WlBneAFZVWDUmpySEbOkJ5KchxqM1a7p5T3DyirESjQlj6Fr90jId25ssD2Li9Z6ytt3qmFCASiANWdK0irDBKhop0K4MwZDGvrQRyphHs+wZ9R+bdr04Gzzj86kaK7635h6nfyt2FiAeGGnOuamhxQWF0on11+xXm9Fzqv1W0RWRDmqNYwgGVeYwT+91KFGxMA7n2myZ4FJJv6p4qDEGXd4Avt95dMJHJTZ3wZW2VaGD46Y1uRFVGtinH9iyaJweovjqxA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:34:47.1772
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 529bdc86-4900-4370-c677-08df57a4ab79
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: MW2PEPF00014674.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR10MB4267
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NiBTYWx0ZWRfX/TBY7kOj2al1
 yvR0fcKx0s/sc0Gth9WGf00LnICBxu7wgiKv7LBZcQGPrpJQ7uOrhOY46im6oTOcaPiT9ebtHJA
 ABYthIJ4QRQNqmcEXjBrWdtTlmZxkl4RJeTMTya+lsvU9qMwz22GtL6tRgxG7x/OZOtYxKRBGS/
 5WhygUwq+FDFPCaLQj1ku0Y863+U94WHQWDpQqVvGoWAZN8u5p49pDBtiAfnXgh6vWrI/uKbQaK
 24mt7ZMtqVPgd1TQqf/poOf3mCCEQFfnHPmSKDFNUbh7yxFxgwWO3slkMpxmWyHXRzkwbqZBBNJ
 CDEa2WMh7sw5YFSfQkzoIwKStSUYrlTJJ2d9eIu8Yqb+S/nh5Fb9NmEi7wX0Qv5I0xGJTODY2HA
 5xhAYalOf724e8uwJUbGenQe+godhqr2Bq++b0DkVUhIneEf3eA2Rky12OAgPYt4eMgjIUr1lhQ
 37fkkzEj8peT6867RSw==
X-Proofpoint-ORIG-GUID: taZJArKg35T6gEkDXKbU40Jkmd_MWCNX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NiBTYWx0ZWRfXy4hnVeIavfVU
 00ISZr7x2NIWrXihdZEGPsP6QBBianprvduviSLOwGUMjZK9TQFGF7dzY+5CX7Y4IEl4f8f8SV+
 sIU5bzSN2U9tXvyNcXp91oCTH9eFARs=
X-Proofpoint-GUID: taZJArKg35T6gEkDXKbU40Jkmd_MWCNX
X-Authority-Analysis: v=2.4 cv=I7Lw19gg c=1 sm=1 tr=0 ts=6b1c262f cx=c_pps
 a=h5F5dVrtafxD4HcxutFXpg==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22
 a=iGHA9ds3AAAA:8 a=Q4-j1AaZAAAA:8 a=NEAV23lmAAAA:8 a=WNDY76dxAAAA:8
 a=SSmOFEACAAAA:8 a=sozttTNsAAAA:8 a=_H9BcrMYTXeFxGAj9xAA:9
 a=nM-MV4yxpKKO9kiQg6Ot:22 a=9H3Qd4_ONW2Ztcrla5EB:22 a=HFDSX3BADwN2sFIQuyTb:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110066
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Fri, 11 Dec 2026 16:35:01 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17798
Content-Type: text/plain; charset="utf-8"

Break out the settings for building the previous LTS (12.x) when we start
a new LTS (13.x).

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
v2: Fix next config.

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

