Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22391.1796914416772018540
 for <meta-arago@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 06:53:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=B29E0X8I;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=Hd6Nwhgc;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BACOloG2551050;
	Thu, 10 Dec 2026 08:53:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=oMht6olXOodGM
	vPS/fBRxjKpvgy+IqkTmavj5vyaQII=; b=B29E0X8IqJn+NildGSevb46gGeBvg
	QhX8b91rpvzpuvw0GbvAWmU9QqRYGj3mconGJ7fnrCMHOYxdyuN1GlPjxgLAEGEQ
	MGsCvfdx9lUtVNbSwfAlhmYPjQsrW6lZaN5SheZRWFianGQwWst3c7d0X5y9R/x1
	OHO2RI3YGecty33rPs+IohSCeDvLKTzsK3WSYC8dkLKuWCrtsaMsXvXRsnbpi/eG
	ritPlXutzayxKf7ooW2tYRgVA5Frdbwqis9j67H7Ks5VIPCDVvEJ3RDw8cMg8VGe
	PrJxWePMoatt29B14IIquZWH37y5Gkv2JhmU773CBhNgOQVB4PlEV8Dmw==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013019.outbound.protection.outlook.com [40.107.201.19])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jfqjrtcj3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:53:35 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MCvkZe+m1qP0GOnomYqS01J8/oQVbVjqpoM+TNjONcU3NwMd97OerfK7j+H+l+4qTctmjkvthWVwfjGHbvQgVW2nuRTyvnAHbqmCzFOgdSnDvhJIKln2CSaYHLLwm/2l9LSnOctWCw3lLTM8QL1hoitSM9175CZneVImeNs72E4wj9W3KxCA9+PcyeDQuLEz+WnGu4gXu7Xk2z2RLZlUyxFm5zDobKtDF/6BlIzYyaSq8P1OtNAmisBjiN2TDRQ99r2X/GZINaoAuVo6rpWo7CgZOxG4+cCgi5V+EbwErnDFdR/WThmg0Q2JO3V9I3h9An+Uji6ZiAEp4YJm5UHHog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oMht6olXOodGMvPS/fBRxjKpvgy+IqkTmavj5vyaQII=;
 b=lSqvXuJGFEdro1OqW/LzLqo6Oi3LuDWDqS746gsXVs3CDLKrvZGF2fBXx8Pgl7ZmICSG1STH50rcC7dRK+CN2tKm91lMmUErrgpO0jPdqc67atkah1GLUGs24I9fXytwv3fkjOM6PlLTfcqDNRfcHc3q3usCQZ3Xvy+eDL2K8ho9cm6PdUzEdqhM1Np2htak+VSEfXp7S6V5v+PZG/3Rh9HdS9HF3lyFKVtQevZZ+2l4VndPGSV0WdAg2xDX4PaWQYNRcPE0JQbngg5guXqjWTsDtULm5AMXQ1CWllyuYFz9eL308RYLKBXWstR+8pFfRLq3xR3oZoqaW8vmXaJncw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oMht6olXOodGMvPS/fBRxjKpvgy+IqkTmavj5vyaQII=;
 b=Hd6NwhgcQOOXEODDveq8+NNGyJ1bORPu23q9era1go4ifwRVWmBe6OxHyElC7DjvVXeMS8yXate24xBfHetb69GiDrKq4y2SWiNu/ESOVcr2yIM+Lril3JgglhLWXu1x7tniJX2NqkBJXT0EZKkEEPfLklwVNuzkKESBPbD8MVA=
Received: from PH0P220CA0004.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:d3::22)
 by CH0PR10MB7411.namprd10.prod.outlook.com (2603:10b6:610:187::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 14:53:27 +0000
Received: from PH1PEPF00062F31.namprd03.prod.outlook.com
 (2603:10b6:510:d3:cafe::24) by PH0P220CA0004.outlook.office365.com
 (2603:10b6:510:d3::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 14:53:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH1PEPF00062F31.mail.protection.outlook.com (10.167.243.138) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 14:53:26 +0000
Received: from DLEE210.ent.ti.com (157.170.170.112) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 08:52:56 -0600
Received: from DLEE211.ent.ti.com (157.170.170.113) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 08:52:56 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 10 Dec 2026 08:52:56 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BAEquUi1333908;
	Thu, 10 Dec 2026 08:52:56 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xbfVw-0000000HNgc-1sak;
	Thu, 10 Dec 2026 08:52:56 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
Subject: [oe-layersetup][master][PATCH] master-*: Adapt to layer change in oe-core master
Date: Thu, 10 Dec 2026 08:52:56 -0600
Message-ID: <20261210145256.4142619-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F31:EE_|CH0PR10MB7411:EE_
X-MS-Office365-Filtering-Correlation-Id: bed8b409-9763-4f9e-e0a2-08df56cd58a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|10067099003|261026121527099003|261022113327099003|261028144727099003|261026140227099003|261026130827099003|261022115727099003|261022075727099003|261022105027099003|261021135927099003|261021123027099003|261021121427099003|261021130227099003|261021133027099003|261026135527099003|261102123227099003|261009223027099003|6133799003|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: mCkpukLwUHrQoqlCQlSW8OfhcE1KfUYR48r4/KhJJUlpDaiLoLmGL282ZmEflPkFFuGAXF9uMGBXkP/MT5iNxNVx3f4LAyrC+BfJddLz/45j647LgCS7qZJwBYLB3aUwKTayeQEI3EQvZTnDZV39gDwAHr+vCWuLKQ8t9puk5uZ4BgsfgE56JYt08Gjprmhm65kBo8MeVPgDrz2TGxq5nqVeV+OWwKx3psQazEl8XWcdE+rBVwiQg7xzQVDlZuxHrrTIuA8SrDMYXRtirrn/ikxjD8ibTay00qOL7WWxtV050TM79FIY5RPh2i+2tuW9gOnxfbUAVUe9s+yUQKGq5O3jEmdsT+qceTDCVELq2HbHIf0HfmDjtn8QwtuUZfuWVzgbMqpfdED6VVHFy8vjPVq3ZX+Ipugsah1NvNXKMj1YtZKC7WO90Dfoi+qm2SOuO3lGXKmw9uCw3JIeEf8IDIjO1THbkm5fFWtzYYEgZOzBHh3rUAcX1NXwZSimDmEsZYXssk8IqEa7ebhZX3i3n9PrcFN16mvm0oHjHbu46ruKrP1C3IayKNRnqDVjz+9X6rc9Kpc1Dexm0FT1TEE3rF4VpnED5XhLHOTWl9mIEDv5aVXnTiwpVnbOMiVNSZjNZ+PnMGMRyHR9WRdVR2t2jUrErEy6Lx82w60AzQSs4e0=
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(10067099003)(261026121527099003)(261022113327099003)(261028144727099003)(261026140227099003)(261026130827099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021135927099003)(261021123027099003)(261021121427099003)(261021130227099003)(261021133027099003)(261026135527099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: AEDJyZoda97EUGQU1fD1z4cTRNq0kbawt3pQz5Jwkfw7enblTloBQw+8++k0IfVTCfTCSuqGzZOjy+vq4bkCPslpRcB5ag9NivxAhUB1ACL8INDlOF0uVY71eLG03qpMuYw+V5Wh1k9c5/d8N/mbCmLBmmBg/6OypMptFDrz/TlTNFvZDu421YmZECkf/WWBdZwQSBd/0F7ts+scDYSGA1IwvRG7kEa8izbNVy8NrRe+0fP6WQi0uBDYLcL6OlxupvRIBxL6Q6nfVPlKQddHqfMbqFlhYbY5MV1PaVwqp3MIDil7BxHshcW+hU+1d4D2ZJ9dAL3vvf35QEzzXUXs+wjpTKRv7iAAZf7ayEkogvvyfQ4/6eUu1ckt9/epKgfXfi9gErNvaFJLLrysFel0oTYVpZ37It36IuCx/gxHGpvmIehe8Bjc7pDXqyLTh7kB
X-Exchange-RoutingPolicyChecked: EwYNc/+zKoO12wcQoqV5NNpeSOoWZLBNSgrEw/dvEVBWI7h452DIX03ccV1exOlq47xEANGDhPpp5TNs2Br8VFzxHfollXOKiMekR5aVx6e3zO1n2hbPHvTheQLleqxmbGu5nBpI85oKj/x1Knu/UfiuwjkWccF//Zhq1b+Iksy5C0MMs+B6I0f6E7nbqO8w5uG11S/BM/uyBR7inW6CIohFpUz+LQ/4DbebO50rdEIPF9cdvuDdKQpdJ0v4DDEuOsbcVOEBQP7tPmV2Z7RYjzoJJpeWifCLxUFBcsEN+6XUWOFS5ArsJGi6RIFWhOiyJR5H1AQKS4BcrbydwEqfQQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:53:26.4322
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bed8b409-9763-4f9e-e0a2-08df56cd58a3
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F31.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR10MB7411
X-Proofpoint-ORIG-GUID: YWyt0LvMQeuQkE2LrEtrzEgqVGdBJA_A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX4DmdsUZDydYe
 Lq/5Zp8lFt0zT3gd7pRxt5klhIk0M2RX4XKhcJ3hmAOAc2Cen7242FrL2YTIfl8xPvxfZKTFcVb
 AX7dFaIjJPnYByMg16IURGpp+ANqluCBkN1EQzGeTHpmSS9xTLAjhHHnd+J9SSBqd/lGl49X4Q6
 uYYhBVF+tnXeVIDW6PrSZZc65zIUaQm2EpUcF8XQ1b0okNv5Jc8dC75PEzdKeNAZzc8HBWWgP1W
 nX4ZkFKE+HOkrVUOFLgh4oLi/ehpaCDNXPW/B/ZRrek5ZNA279kW+kRWv+/ymgBvs8ZL3BdCpt+
 e5kazWfLvnm+FyuVAFWomsqpS2/eDDb1zWwZkqnwZw17Ts/BXPL/iUwqJCdhNsuvpetDdOi8nT+
 60KkPmiWCGzzxGM4nHe5Ou5ALJuwcOs+g9A79Dff1OoJ9PvYSnFYwDrFPY15Q5KsjQNtwDNYJXV
 sIbckCqYluO4v/JBpcg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX9ATZmQ15tPgC
 Mk0O0eHZP7/EfPRq4PoM3uKVp1Z9vgG0zoImVG/M5D3LPIBpSTkdGPd2CK3E6/1vU7EyhrqQhYw
 5dGc3Ws519Rz8tld1lHfm+OmWhy6nEA=
X-Authority-Analysis: v=2.4 cv=e4ST2qp/ c=1 sm=1 tr=0 ts=6b1abcef cx=c_pps
 a=UA+Ybm6NSixuq697YtHT5A==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=Q4-j1AaZAAAA:8 a=iGHA9ds3AAAA:8 a=SSmOFEACAAAA:8
 a=sozttTNsAAAA:8 a=gRNl760mrFW9mvLZDZwA:9 a=U5ATqhKlS5xzz2-F:21
 a=9H3Qd4_ONW2Ztcrla5EB:22 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-GUID: YWyt0LvMQeuQkE2LrEtrzEgqVGdBJA_A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 lowpriorityscore=0 suspectscore=0
 phishscore=0 adultscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100059
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Thu, 10 Dec 2026 14:53:38 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17793
Content-Type: text/plain; charset="utf-8"

A recent change in oe-core [1] introduced a change to the version of the
bblayers.conf file.  This patch brings us inline with that change.

[1] https://git.openembedded.org/openembedded-core/commit/?id=b45a643af881ac7d853f3b984d433f6fa0342efc

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 configs/arago-master-chromium-config.txt                      | 2 +-
 configs/arago-master-config.txt                               | 2 +-
 configs/arago-master-flutter-config.txt                       | 2 +-
 configs/arago-master-luks-config.txt                          | 2 +-
 configs/arago-master-next-config.txt                          | 2 +-
 configs/arago-master-selinux-config.txt                       | 2 +-
 configs/arago-master-wip-config.txt                           | 2 +-
 configs/poky-master-config.txt                                | 2 +-
 configs/poky-master-wip-config.txt                            | 2 +-
 kas/arago-master-chromium-config.yml                          | 2 +-
 kas/arago-master-config.yml                                   | 2 +-
 kas/arago-master-flutter-config.yml                           | 2 +-
 kas/arago-master-luks-config.yml                              | 2 +-
 kas/arago-master-next-config.yml                              | 2 +-
 kas/arago-master-selinux-config.yml                           | 2 +-
 kas/arago-master-wip-config.yml                               | 2 +-
 kas/poky-master-config.yml                                    | 2 +-
 kas/poky-master-wip-config.yml                                | 2 +-
 kas/templates/{bblayers.conf.yml => bblayers-v2.conf.yml}     | 2 +-
 .../bblayers-denzil.conf.sample => bblayers-v2.conf.sample}   | 2 +-
 src/configs/arago-master-chromium-config.xml                  | 2 +-
 src/configs/arago-master-config.xml                           | 2 +-
 src/configs/arago-master-flutter-config.xml                   | 2 +-
 src/configs/arago-master-luks-config.xml                      | 2 +-
 src/configs/arago-master-next-config.xml                      | 2 +-
 src/configs/arago-master-selinux-config.xml                   | 2 +-
 src/configs/arago-master-wip-config.xml                       | 2 +-
 src/configs/poky-master-config.xml                            | 2 +-
 src/configs/poky-master-wip-config.xml                        | 2 +-
 src/templates/{bblayers.conf.xml => bblayers-v2.conf.xml}     | 4 ++--
 30 files changed, 31 insertions(+), 31 deletions(-)
 copy kas/templates/{bblayers.conf.yml => bblayers-v2.conf.yml} (94%)
 copy sample-files/{denzil/bblayers-denzil.conf.sample => bblayers-v2.conf.sample} (92%)
 copy src/templates/{bblayers.conf.xml => bblayers-v2.conf.xml} (83%)

diff --git a/configs/arago-master-chromium-config.txt b/configs/arago-master-chromium-config.txt
index db4e8f9..948c790 100644
--- a/configs/arago-master-chromium-config.txt
+++ b/configs/arago-master-chromium-config.txt
@@ -13,6 +13,6 @@ meta-ti,https://git.yoctoproject.org/meta-ti,master,HEAD,layers=meta-ti-test:met
 meta-arm,https://git.yoctoproject.org/meta-arm,master,HEAD,layers=meta-arm:meta-arm-toolchain
 oe-core,https://git.openembedded.org/openembedded-core,master,HEAD,layers=meta
 
-OECORELAYERCONF=./sample-files/bblayers.conf.sample
+OECORELAYERCONF=./sample-files/bblayers-v2.conf.sample
 OECORELOCALCONF=./sample-files/local-arago64-v3.conf.sample
 BITBAKE_INCLUSIVE_VARS=yes
diff --git a/configs/arago-master-config.txt b/configs/arago-master-config.txt
index 24ac22c..7de6751 100644
--- a/configs/arago-master-config.txt
+++ b/configs/arago-master-config.txt
@@ -13,6 +13,6 @@ meta-ti,https://git.yoctoproject.org/meta-ti,master,HEAD,layers=meta-ti-test:met
 meta-arm,https://git.yoctoproject.org/meta-arm,master,HEAD,layers=meta-arm:meta-arm-toolchain
 oe-core,https://git.openembedded.org/openembedded-core,master,HEAD,layers=meta
 
-OECORELAYERCONF=./sample-files/bblayers.conf.sample
+OECORELAYERCONF=./sample-files/bblayers-v2.conf.sample
 OECORELOCALCONF=./sample-files/local-arago64-v3.conf.sample
 BITBAKE_INCLUSIVE_VARS=yes
diff --git a/configs/arago-master-flutter-config.txt b/configs/arago-master-flutter-config.txt
index a66bf9c..93c9ea7 100644
--- a/configs/arago-master-flutter-config.txt
+++ b/configs/arago-master-flutter-config.txt
@@ -12,6 +12,6 @@ meta-ti,https://git.yoctoproject.org/meta-ti,master,HEAD,layers=meta-ti-test:met
 meta-arm,https://git.yoctoproject.org/meta-arm,master,HEAD,layers=meta-arm:meta-arm-toolchain
 oe-core,https://git.openembedded.org/openembedded-core,master,HEAD,layers=meta
 
-OECORELAYERCONF=./sample-files/bblayers.conf.sample
+OECORELAYERCONF=./sample-files/bblayers-v2.conf.sample
 OECORELOCALCONF=./sample-files/local-arago64-v3.conf.sample
 BITBAKE_INCLUSIVE_VARS=yes
diff --git a/configs/arago-master-luks-config.txt b/configs/arago-master-luks-config.txt
index a0215ed..a6828d4 100644
--- a/configs/arago-master-luks-config.txt
+++ b/configs/arago-master-luks-config.txt
@@ -14,7 +14,7 @@ meta-ti,https://git.yoctoproject.org/meta-ti,master,HEAD,layers=meta-ti-test:met
 meta-arm,https://git.yoctoproject.org/meta-arm,master,HEAD,layers=meta-arm:meta-arm-toolchain
 oe-core,https://git.openembedded.org/openembedded-core,master,HEAD,layers=meta
 
-OECORELAYERCONF=./sample-files/bblayers.conf.sample
+OECORELAYERCONF=./sample-files/bblayers-v2.conf.sample
 OECORELOCALCONF=./sample-files/local-arago64-v3.conf.sample
 BITBAKE_INCLUSIVE_VARS=yes
 
diff --git a/configs/arago-master-next-config.txt b/configs/arago-master-next-config.txt
index 15ced50..117c50e 100644
--- a/configs/arago-master-next-config.txt
+++ b/configs/arago-master-next-config.txt
@@ -21,7 +21,7 @@ meta-ti,https://git.yoctoproject.org/meta-ti,master-next,HEAD,layers=meta-ti-tes
 meta-arm,https://git.yoctoproject.org/meta-arm,master,HEAD,layers=meta-arm:meta-arm-toolchain
 oe-core,https://git.openembedded.org/openembedded-core,master,HEAD,layers=meta
 
-OECORELAYERCONF=./sample-files/bblayers.conf.sample
+OECORELAYERCONF=./sample-files/bblayers-v2.conf.sample
 OECORELOCALCONF=./sample-files/local-arago64-v3.conf.sample
 BITBAKE_INCLUSIVE_VARS=yes
 
diff --git a/configs/arago-master-selinux-config.txt b/configs/arago-master-selinux-config.txt
index 89a849f..592bb48 100644
--- a/configs/arago-master-selinux-config.txt
+++ b/configs/arago-master-selinux-config.txt
@@ -13,7 +13,7 @@ meta-ti,https://git.yoctoproject.org/meta-ti,master,HEAD,layers=meta-ti-test:met
 meta-arm,https://git.yoctoproject.org/meta-arm,master,HEAD,layers=meta-arm:meta-arm-toolchain
 oe-core,https://git.openembedded.org/openembedded-core,master,HEAD,layers=meta
 
-OECORELAYERCONF=./sample-files/bblayers.conf.sample
+OECORELAYERCONF=./sample-files/bblayers-v2.conf.sample
 OECORELOCALCONF=./sample-files/local-arago64-v3.conf.sample
 BITBAKE_INCLUSIVE_VARS=yes
 
diff --git a/configs/arago-master-wip-config.txt b/configs/arago-master-wip-config.txt
index 341067a..4164658 100644
--- a/configs/arago-master-wip-config.txt
+++ b/configs/arago-master-wip-config.txt
@@ -13,6 +13,6 @@ meta-ti,https://git.yoctoproject.org/meta-ti,master-wip,HEAD,layers=meta-ti-test
 meta-arm,https://git.yoctoproject.org/meta-arm,master,HEAD,layers=meta-arm:meta-arm-toolchain
 oe-core,https://git.openembedded.org/openembedded-core,master,HEAD,layers=meta
 
-OECORELAYERCONF=./sample-files/bblayers.conf.sample
+OECORELAYERCONF=./sample-files/bblayers-v2.conf.sample
 OECORELOCALCONF=./sample-files/local-arago64-v3.conf.sample
 BITBAKE_INCLUSIVE_VARS=yes
diff --git a/configs/poky-master-config.txt b/configs/poky-master-config.txt
index d92ea2c..5566099 100644
--- a/configs/poky-master-config.txt
+++ b/configs/poky-master-config.txt
@@ -8,6 +8,6 @@ meta-ti,https://git.yoctoproject.org/meta-ti,master,HEAD,layers=meta-ti-test:met
 meta-arm,https://git.yoctoproject.org/meta-arm,master,HEAD,layers=meta-arm:meta-arm-toolchain
 oe-core,https://git.openembedded.org/openembedded-core,master,HEAD,layers=meta
 
-OECORELAYERCONF=./sample-files/bblayers.conf.sample
+OECORELAYERCONF=./sample-files/bblayers-v2.conf.sample
 OECORELOCALCONF=./sample-files/local-poky-v3.conf.sample
 BITBAKE_INCLUSIVE_VARS=yes
diff --git a/configs/poky-master-wip-config.txt b/configs/poky-master-wip-config.txt
index 7f9ca86..0728bdf 100644
--- a/configs/poky-master-wip-config.txt
+++ b/configs/poky-master-wip-config.txt
@@ -8,6 +8,6 @@ meta-ti,https://git.yoctoproject.org/meta-ti,master-wip,HEAD,layers=meta-ti-test
 meta-arm,https://git.yoctoproject.org/meta-arm,master,HEAD,layers=meta-arm:meta-arm-toolchain
 oe-core,https://git.openembedded.org/openembedded-core,master,HEAD,layers=meta
 
-OECORELAYERCONF=./sample-files/bblayers.conf.sample
+OECORELAYERCONF=./sample-files/bblayers-v2.conf.sample
 OECORELOCALCONF=./sample-files/local-poky-v3.conf.sample
 BITBAKE_INCLUSIVE_VARS=yes
diff --git a/kas/arago-master-chromium-config.yml b/kas/arago-master-chromium-config.yml
index 81d64e9..f6a47f0 100644
--- a/kas/arago-master-chromium-config.yml
+++ b/kas/arago-master-chromium-config.yml
@@ -2,7 +2,7 @@
 header:
   version: 17
   includes:
-    - kas/templates/bblayers.conf.yml
+    - kas/templates/bblayers-v2.conf.yml
     - kas/templates/local-arago64-v3.conf.yml
 
 target: tisdk-default-image
diff --git a/kas/arago-master-config.yml b/kas/arago-master-config.yml
index c8a64d0..bc7e979 100644
--- a/kas/arago-master-config.yml
+++ b/kas/arago-master-config.yml
@@ -2,7 +2,7 @@
 header:
   version: 17
   includes:
-    - kas/templates/bblayers.conf.yml
+    - kas/templates/bblayers-v2.conf.yml
     - kas/templates/local-arago64-v3.conf.yml
 
 target: tisdk-default-image
diff --git a/kas/arago-master-flutter-config.yml b/kas/arago-master-flutter-config.yml
index 4b35225..11951e9 100644
--- a/kas/arago-master-flutter-config.yml
+++ b/kas/arago-master-flutter-config.yml
@@ -2,7 +2,7 @@
 header:
   version: 17
   includes:
-    - kas/templates/bblayers.conf.yml
+    - kas/templates/bblayers-v2.conf.yml
     - kas/templates/local-arago64-v3.conf.yml
 
 target: tisdk-default-image
diff --git a/kas/arago-master-luks-config.yml b/kas/arago-master-luks-config.yml
index 6aa8d96..63151fe 100644
--- a/kas/arago-master-luks-config.yml
+++ b/kas/arago-master-luks-config.yml
@@ -2,7 +2,7 @@
 header:
   version: 17
   includes:
-    - kas/templates/bblayers.conf.yml
+    - kas/templates/bblayers-v2.conf.yml
     - kas/templates/local-arago64-v3.conf.yml
 
 target: tisdk-default-image
diff --git a/kas/arago-master-next-config.yml b/kas/arago-master-next-config.yml
index 34de6a9..13a503a 100644
--- a/kas/arago-master-next-config.yml
+++ b/kas/arago-master-next-config.yml
@@ -2,7 +2,7 @@
 header:
   version: 17
   includes:
-    - kas/templates/bblayers.conf.yml
+    - kas/templates/bblayers-v2.conf.yml
     - kas/templates/local-arago64-v3.conf.yml
 
 target: tisdk-default-image
diff --git a/kas/arago-master-selinux-config.yml b/kas/arago-master-selinux-config.yml
index 1a4ad25..165ed73 100644
--- a/kas/arago-master-selinux-config.yml
+++ b/kas/arago-master-selinux-config.yml
@@ -2,7 +2,7 @@
 header:
   version: 17
   includes:
-    - kas/templates/bblayers.conf.yml
+    - kas/templates/bblayers-v2.conf.yml
     - kas/templates/local-arago64-v3.conf.yml
 
 target: tisdk-default-image
diff --git a/kas/arago-master-wip-config.yml b/kas/arago-master-wip-config.yml
index 94e4c95..f057c98 100644
--- a/kas/arago-master-wip-config.yml
+++ b/kas/arago-master-wip-config.yml
@@ -2,7 +2,7 @@
 header:
   version: 17
   includes:
-    - kas/templates/bblayers.conf.yml
+    - kas/templates/bblayers-v2.conf.yml
     - kas/templates/local-arago64-v3.conf.yml
 
 target: tisdk-default-image
diff --git a/kas/poky-master-config.yml b/kas/poky-master-config.yml
index fea9644..05ea2c2 100644
--- a/kas/poky-master-config.yml
+++ b/kas/poky-master-config.yml
@@ -2,7 +2,7 @@
 header:
   version: 17
   includes:
-    - kas/templates/bblayers.conf.yml
+    - kas/templates/bblayers-v2.conf.yml
     - kas/templates/local-poky-v3.conf.yml
 
 target: core_image_minimal
diff --git a/kas/poky-master-wip-config.yml b/kas/poky-master-wip-config.yml
index 1df0998..760139d 100644
--- a/kas/poky-master-wip-config.yml
+++ b/kas/poky-master-wip-config.yml
@@ -2,7 +2,7 @@
 header:
   version: 17
   includes:
-    - kas/templates/bblayers.conf.yml
+    - kas/templates/bblayers-v2.conf.yml
     - kas/templates/local-poky-v3.conf.yml
 
 target: core_image_minimal
diff --git a/kas/templates/bblayers.conf.yml b/kas/templates/bblayers-v2.conf.yml
similarity index 94%
copy from kas/templates/bblayers.conf.yml
copy to kas/templates/bblayers-v2.conf.yml
index 44501b3..ed94d39 100644
--- a/kas/templates/bblayers.conf.yml
+++ b/kas/templates/bblayers-v2.conf.yml
@@ -9,7 +9,7 @@ bblayers_conf_header:
 
     # LAYER_CONF_VERSION is increased each time build/conf/bblayers.conf
     # changes incompatibly
-    LCONF_VERSION = "5"
+    LCONF_VERSION = "8"
 
     BBPATH = "${TOPDIR}"
     BBFILES ?= ""
diff --git a/sample-files/denzil/bblayers-denzil.conf.sample b/sample-files/bblayers-v2.conf.sample
similarity index 92%
copy from sample-files/denzil/bblayers-denzil.conf.sample
copy to sample-files/bblayers-v2.conf.sample
index b1c3952..eb2ac31 100644
--- a/sample-files/denzil/bblayers-denzil.conf.sample
+++ b/sample-files/bblayers-v2.conf.sample
@@ -3,7 +3,7 @@
 
 # LAYER_CONF_VERSION is increased each time build/conf/bblayers.conf
 # changes incompatibly
-LCONF_VERSION = "4"
+LCONF_VERSION = "8"
 
 BBPATH = "${TOPDIR}"
 BBFILES ?= ""
diff --git a/src/configs/arago-master-chromium-config.xml b/src/configs/arago-master-chromium-config.xml
index 2332343..f88ae8e 100644
--- a/src/configs/arago-master-chromium-config.xml
+++ b/src/configs/arago-master-chromium-config.xml
@@ -4,7 +4,7 @@
 
     <xi:include href='../common/distro_arago.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../common/machines.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
-    <xi:include href='../templates/bblayers.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+    <xi:include href='../templates/bblayers-v2.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../templates/local-arago64-v3.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
 
     <bitbake url='https://git.openembedded.org/bitbake' branch='master' commit='HEAD'/>
diff --git a/src/configs/arago-master-config.xml b/src/configs/arago-master-config.xml
index 3e5a647..1848555 100644
--- a/src/configs/arago-master-config.xml
+++ b/src/configs/arago-master-config.xml
@@ -4,7 +4,7 @@
 
     <xi:include href='../common/distro_arago.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../common/machines.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
-    <xi:include href='../templates/bblayers.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+    <xi:include href='../templates/bblayers-v2.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../templates/local-arago64-v3.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
 
     <bitbake url='https://git.openembedded.org/bitbake' branch='master' commit='HEAD'/>
diff --git a/src/configs/arago-master-flutter-config.xml b/src/configs/arago-master-flutter-config.xml
index ad3cda6..62086bb 100644
--- a/src/configs/arago-master-flutter-config.xml
+++ b/src/configs/arago-master-flutter-config.xml
@@ -4,7 +4,7 @@
 
     <xi:include href='../common/distro_arago.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../common/machines.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
-    <xi:include href='../templates/bblayers.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+    <xi:include href='../templates/bblayers-v2.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../templates/local-arago64-v3.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
 
     <bitbake url='https://git.openembedded.org/bitbake' branch='master' commit='HEAD'/>
diff --git a/src/configs/arago-master-luks-config.xml b/src/configs/arago-master-luks-config.xml
index 3afad67..bb954b2 100644
--- a/src/configs/arago-master-luks-config.xml
+++ b/src/configs/arago-master-luks-config.xml
@@ -4,7 +4,7 @@
 
     <xi:include href='../common/distro_arago.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../common/machines.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
-    <xi:include href='../templates/bblayers.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+    <xi:include href='../templates/bblayers-v2.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../templates/local-arago64-v3.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
 
     <bitbake url='https://git.openembedded.org/bitbake' branch='master' commit='HEAD'/>
diff --git a/src/configs/arago-master-next-config.xml b/src/configs/arago-master-next-config.xml
index e94e067..50bf31a 100644
--- a/src/configs/arago-master-next-config.xml
+++ b/src/configs/arago-master-next-config.xml
@@ -5,7 +5,7 @@
     <xi:include href='../common/motd_cicd.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../common/distro_arago.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../common/machines.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
-    <xi:include href='../templates/bblayers.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+    <xi:include href='../templates/bblayers-v2.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../templates/local-arago64-v3.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
 
     <bitbake url='https://git.openembedded.org/bitbake' branch='master' commit='HEAD'/>
diff --git a/src/configs/arago-master-selinux-config.xml b/src/configs/arago-master-selinux-config.xml
index d7b4c42..3ce0cb0 100644
--- a/src/configs/arago-master-selinux-config.xml
+++ b/src/configs/arago-master-selinux-config.xml
@@ -4,7 +4,7 @@
 
     <xi:include href='../common/distro_arago.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../common/machines.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
-    <xi:include href='../templates/bblayers.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+    <xi:include href='../templates/bblayers-v2.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../templates/local-arago64-v3.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
 
     <bitbake url='https://git.openembedded.org/bitbake' branch='master' commit='HEAD'/>
diff --git a/src/configs/arago-master-wip-config.xml b/src/configs/arago-master-wip-config.xml
index c66ab9d..db8f4cd 100644
--- a/src/configs/arago-master-wip-config.xml
+++ b/src/configs/arago-master-wip-config.xml
@@ -4,7 +4,7 @@
 
     <xi:include href='../common/distro_arago.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../common/machines.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
-    <xi:include href='../templates/bblayers.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+    <xi:include href='../templates/bblayers-v2.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../templates/local-arago64-v3.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
 
     <bitbake url='https://git.openembedded.org/bitbake' branch='master' commit='HEAD'/>
diff --git a/src/configs/poky-master-config.xml b/src/configs/poky-master-config.xml
index f5005d3..34b4439 100644
--- a/src/configs/poky-master-config.xml
+++ b/src/configs/poky-master-config.xml
@@ -4,7 +4,7 @@
 
     <xi:include href='../common/distro_poky.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../common/machines.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
-    <xi:include href='../templates/bblayers.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+    <xi:include href='../templates/bblayers-v2.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../templates/local-poky-v3.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
 
     <bitbake url='https://git.openembedded.org/bitbake' branch='master' commit='HEAD'/>
diff --git a/src/configs/poky-master-wip-config.xml b/src/configs/poky-master-wip-config.xml
index 441d125..8e77886 100644
--- a/src/configs/poky-master-wip-config.xml
+++ b/src/configs/poky-master-wip-config.xml
@@ -4,7 +4,7 @@
 
     <xi:include href='../common/distro_poky.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../common/machines.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
-    <xi:include href='../templates/bblayers.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
+    <xi:include href='../templates/bblayers-v2.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
     <xi:include href='../templates/local-poky-v3.conf.xml' xmlns:xi='http://www.w3.org/2001/XInclude'/>
 
     <bitbake url='https://git.openembedded.org/bitbake' branch='master' commit='HEAD'/>
diff --git a/src/templates/bblayers.conf.xml b/src/templates/bblayers-v2.conf.xml
similarity index 83%
copy from src/templates/bblayers.conf.xml
copy to src/templates/bblayers-v2.conf.xml
index 3bf22a0..4c7e193 100644
--- a/src/templates/bblayers.conf.xml
+++ b/src/templates/bblayers-v2.conf.xml
@@ -1,10 +1,10 @@
-<bblayers-conf-template name='bblayers.conf'>
+<bblayers-conf-template name='bblayers-v2.conf'>
     <line># This template file was created by taking the oe-core/meta/conf/bblayers.conf</line>
     <line># file and removing the BBLAYERS section at the end.</line>
     <line></line>
     <line># LAYER_CONF_VERSION is increased each time build/conf/bblayers.conf</line>
     <line># changes incompatibly</line>
-    <line>LCONF_VERSION = "5"</line>
+    <line>LCONF_VERSION = "8"</line>
     <line></line>
     <line>BBPATH = "${TOPDIR}"</line>
     <line>BBFILES ?= ""</line>
-- 
2.43.0

