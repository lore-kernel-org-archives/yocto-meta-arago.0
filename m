Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11592.1796995109705154617
 for <meta-arago@lists.yoctoproject.org>;
 Fri, 11 Dec 2026 05:18:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=fmdNljYV;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=MBhsUO6H;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: j-sahu@ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB99d9L2073427;
	Fri, 11 Dec 2026 07:18:28 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=e/sp3rvcpSVby
	7VeayFjC09qnWnvqHlbqZFXHGA7oMA=; b=fmdNljYVaasDDVyKEinNFXPBhmVjm
	hdpKp+tGli4mzIR+aUW85Td+GTu1u43msnfOk4w6Sr2NTxFaUTXD3Th5cWRAdyuj
	SLURWFiKsbkzLfjyyrGOZQe265ihIw1u2LMA3OOizI/VSOHav7QxMqP7RzsWIiLu
	InqGMt21TpuyIKd++1NqwK38KNLcHCV/7DNm67ovjatTg0ccOnxf8unJlH9/C5ij
	HoIrMDH1w948TMusLLPKKcxFOasDbEdFCMIdXQartPR3ZJkVqyR3csYdtTt2HO3+
	o8kk6eQV+v+qVwqmNO8nJ0ELqMMHVYld6uXKR1KGpSbzxpm0B9wK1bDBw==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011009.outbound.protection.outlook.com [52.101.57.9])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jgea30yfq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 07:18:27 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vQFacOcm/dqP5EdkIbX6bHB7Iz+EAQNGvkF3SRfToOEeZduMXcrwu5/cbbKyIObHJyd5Bi0Fhdt2YjfD79v/jUPbAAqf6ZDvOOvPcJ0UdFrNr2FXfmNVCTkhs8F5f3dMMkdkGZ9JS6NrwCH+dcXa3u7wT7/Ffgg9RCuXLr5yp7EqTi43T1f/wI8nB9BywGNZLW57TGZYCrYRvJZbwdhWJB/OmcOuXtIg6e6D8tNl0Xb/ArwalgahmmQJM7d/3FmM0yZU2VW7mFSModVXSfm1acj9PRtAEzcZlcc/KuPkAyCdGU4m2uDqbzYuWVAA23nfJPNyeaE5cGqTOFSScgxpHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e/sp3rvcpSVby7VeayFjC09qnWnvqHlbqZFXHGA7oMA=;
 b=hJZelBbkt4gihbKxevBwf+GTcCiMpSVvJrGrvbw8wNtQAI7oKOhQfsXvoIYiwUeT3RZfqgfwPt2wSJUoxpRsRuJ3wgNifHwdCP7/6myW4qv4Kf4bgRgdFwtqoYzmg29BewrrTU+ddCHZ0Mp51Gfo2uz5lTdpK6eWGpLUeNAci0pPX+FTqgC1r/hzg20VWQCwWRa/uG3VEiXHET9NcmXFEzNV65ViuOy+tkzuznHDop0xRz9zxseZQ9buwAATQYsUxypVjXWzt2Gm9agjfZQJEwws2BK4Z9rZr662j9uJQg8l6y1rl+90R3lHACto9WxWpSBYDIjocgAPGXACh5Q37w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=konsulko.com smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e/sp3rvcpSVby7VeayFjC09qnWnvqHlbqZFXHGA7oMA=;
 b=MBhsUO6HjK308x1LGWV3ymSQ0gXi+qbJjFhlb5MrJHYEUDQfYsf9uUTtH05rvm0VjgMe2FQnl9FJPVPj8rbb0RuoQmHxh704F0ZXEYi8DNfVHFQTVvCyS9lE+NT7E5Nxs+tx1HIv7Sk+RnZt2sL7UfYlpOQCo6YFa4etK7W7Xgk=
Received: from CH0PR04CA0087.namprd04.prod.outlook.com (2603:10b6:610:74::32)
 by PH0PR10MB6984.namprd10.prod.outlook.com (2603:10b6:510:288::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 13:18:20 +0000
Received: from BN3PEPF00022BC8.namprd05.prod.outlook.com
 (2603:10b6:610:74:cafe::42) by CH0PR04CA0087.outlook.office365.com
 (2603:10b6:610:74::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 13:18:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN3PEPF00022BC8.mail.protection.outlook.com (10.167.248.214) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 13:18:19 +0000
Received: from DLEE213.ent.ti.com (157.170.170.116) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 07:17:58 -0600
Received: from DLEE205.ent.ti.com (157.170.170.85) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 07:17:58 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 11 Dec 2026 07:17:58 -0600
Received: from jeevan-HP-Z2-Tower-G9-Workstation-Desktop-PC.dhcp.ti.com (jeevan-hp-z2-tower-g9-workstation-desktop-pc.dhcp.ti.com [10.24.50.159] (may be forged))
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BBDHtIw3266691;
	Fri, 11 Dec 2026 07:17:56 -0600
From: Telukula Jeevan Kumar Sahu <j-sahu@ti.com>
To: <meta-arago@lists.yoctoproject.org>
CC: Ryan Eatmon <reatmon@ti.com>, Denys Dmytriyenko <denys@konsulko.com>
Subject: [oe-layersetup][master][PATCH] processor-sdk: Add new configs for Sitara SDK wrynose 12.02.00.07.05 Release
Date: Fri, 11 Dec 2026 18:47:53 +0530
Message-ID: <20261211131753.1892299-1-j-sahu@ti.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BC8:EE_|PH0PR10MB6984:EE_
X-MS-Office365-Filtering-Correlation-Id: 364aff95-2665-464e-b63e-08df57893975
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|20052099010|261022105027099003|260925021911599003|260925022911599003|260925021311599003|261021123027099003|261021121427099003|261022075727099003|261021135927099003|261021130227099003|261021133027099003|261009223027099003|261102123227099003|10067099003|261026140227099003|261022115727099003|261026135527099003|261028144727099003|261026121527099003|261022113327099003|261026130827099003|56012099006|18002099003|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: +j2aH0kGMPamXf4i/JCbSFDN7kC4TflagMxPV7FpyzMj6VrhfWmoevHcipSzoRdLbs3Zt+4MbngBWR0Nd7+OJmayZuLaVAFm6f2zu9i6pKGLQXEZSJA+zeWuS6VjIVRlGFC/qoSi2qdM+BFVGV2evXm1tORLIiADVBiLF5amLssnWorWMG93uaPo8gZ4fD1FWxplJ9X2NUD1j/Eee/thuGuQgqnH7i2tgoiayvrMaiU7p8lr6FHhOf299KbXJRjjzwGffW9G5l2NIJPcrDrpHSKj2q5gCcefLJU3w3sIWSGzQQ3ZUtahdYR6PEEjpyv1ofIn2B7/Ld24Er946mW71qUpVhxMt46dyuMTawjBhQ4DzOLeBUPM+ltKNUobEeuSNrZqnzEXHJuOhYTKAZWk3Eo1sRDRI5kzhMLk8NYQbaXQ+DTsdDQjV00e0NuYDu0IwERJo9HpnmqgqfssFMLeVD1nfqNBVyNfQJwz2U3pxSUbHQCdNMbsAcIMYFPx9B6CMu3XvVEbCD0GYC1mbNgF7xoszeLlCvahxUFiHsZWZzbfN+CspyKua/p7KZkcMb1Bfn4n9VVjThZL6EQb73i2+Z5OpUvlrynMdpWtyg2j3o/qd0vhcfibjQ9R0CX+hklFxKsHGkWFtYQH/XA+/2ODdA==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(20052099010)(261022105027099003)(260925021911599003)(260925022911599003)(260925021311599003)(261021123027099003)(261021121427099003)(261022075727099003)(261021135927099003)(261021130227099003)(261021133027099003)(261009223027099003)(261102123227099003)(10067099003)(261026140227099003)(261022115727099003)(261026135527099003)(261028144727099003)(261026121527099003)(261022113327099003)(261026130827099003)(56012099006)(18002099003)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: s9ziZN3kLQIUJnaeAQrwnF8ezRVTyyThlIRm2Rn6nO4YaGjroejJmWvtX5uw4kCp4QTE7GnGv0Eh4Y8iNV3RCp0uMbI6D3cpDZKALZay7YHE9A6xlxGHey/bqcNqSRuMYHG5hYX+sQ4/cgV9rb5K09ItHQXtokc52yMc2/G4NwMceMVlr47Eft/HZajwgd0CATOyFIbn5okOHyNHKN8iMpzQ8pBuaIpq4qQ19zARaMwDri0giIZ2nhRYmJH4KVdQZM0tDZ3sva6hB2dJFI70eG1qTwo95MukcGuYAJv0alh7GjUavjXBz4dtOCcE8stvlqHyJHrajM+5cqHNlPopjqsgyMFiCfUVLFNmB1DCWENdY85BDhb7tAg6nzE0ktsS/ey4vzvDBJjLB18Zvr8h5/fWKQNUoIw98y3X7S+y3n6sLGQavdD59sNyl8JsFb3V
X-Exchange-RoutingPolicyChecked: j0CUIBAMXQF5xVjBZielqYTlO20J9noZzHraYhI++eXCLvDbZbtr/02+Hh3fvqjDQDkxOkN0NeJ5HB5oO7v2l/WvF1ga6y979l5dt65Y2yK48Y82gSl1yhiWUCg2V6fqjAQus0SiVGnNntQOLrip9udlhKciE7ZUI/B0iiDyJxmPmf+/YaPllO9Z8hLKOTg95E/x2Z9EqcopTZ073pRhgR+QfnqEPWSE0/LMgrCO3HlJ4ckqhDlwFcyTvsHoadYs65hWVsRUaC7zq5aOlOqJVAOPJTPFVOyr7gpdpVYuUJsNRY4xdmp+2xNYmW8HqQsn+VOxrGXmxQwJS7aHKwFf2Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:18:19.4807
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 364aff95-2665-464e-b63e-08df57893975
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BC8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB6984
X-Proofpoint-ORIG-GUID: c5cKcTp7TPr140GFjvjPekaeKAXMX7Ym
X-Authority-Analysis: v=2.4 cv=eLSGH3p1 c=1 sm=1 tr=0 ts=6b1bf823 cx=c_pps
 a=0F+T9beUwIReeq27KEkavQ==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=Q4-j1AaZAAAA:8 a=NEAV23lmAAAA:8
 a=iGHA9ds3AAAA:8 a=WNDY76dxAAAA:8 a=SSmOFEACAAAA:8 a=H17l0m6UoG6qIhAzB68A:9
 a=5G4kTpjuyOxnzfaG:21 a=9H3Qd4_ONW2Ztcrla5EB:22 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=HFDSX3BADwN2sFIQuyTb:22
X-Proofpoint-GUID: c5cKcTp7TPr140GFjvjPekaeKAXMX7Ym
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX+Wf1hcAsJSWv
 BD275Cm/edL7L1E5OUyCp4HYQLbimCrWx0KNDiHKiQfZyEkNswbG+qSH1YtfSUNfhBbwqDASjff
 /mgbUz+ipnJv082rRdfTaAkyinbiTrw/STLWJ1zZWJ0NMzUzwOtWSlF0CSqEF9x9NuPxXUL5hwX
 DX5yEdOVzWOu/19LWhJ+8jpZaBm/FmQnJ4YfuTqVkolP708rw/sWuGjtCq8sLgZeXIwUpP29x8N
 FlpGZL03onuibsEmuRhGzDCJXIDsM6LFc+dN+b2aA9ZW9IT9mGDal6oZ7HVziYPHGK3ZJPdZHgG
 Ed0LUWJk+GpNlDQey/7lWIHDKtkW+1XWvwl8WQB4SKA9Pas56Wc7hUgviRHaCo0MaSwu1kHweQT
 J7ZCtEsBpGC7I3VvxqreRq+lOXNnTacYMBcWmXLNUS4r6QVhE6YjPbmsJzMQFicFIPv5oFDprpB
 rTHVrOtVt/D1VbPzzvw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX2L4kn/sMSGkz
 pyLthd1eHU7IPKgWewPnv49Qpkf3NhmKf+AL0BeoZtW+quphHuHQjOiFs1Mr88ePicgCj2VNclv
 4cDDHy8o9Z4JUtIpZe5I0fFgl3ovJiQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110052
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Fri, 11 Dec 2026 13:18:33 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17796
Content-Type: text/plain; charset="utf-8"

Add processor-sdk-wrynose-12.02.00.07.05-config
used for building AM62-SIP.

Add processor-sdk-wrynose-chromium-12.02.00.07.05-config
used for building AM62P, AM62x, AM62LP and Beagleplay.

Add processor-sdk-wrynose-nongpu-12.02.00.07.05-config
used for building AM62L and AM64x.

Add processor-sdk-wrynose-security-12.02.00.07.05-config
used for building SELinux and with luks disk encryption
on AM62P, AM62x, AM62LP, AM64x and AM62L.

Add processor-sdk-wrynose-evse-12.02.00.07.05-config
used for building EVSE (EV Charging) image for AM62L.

Signed-off-by: Telukula Jeevan Kumar Sahu <j-sahu@ti.com>
---
 ...dk-wrynose-12.02.00.07.05-config.conf.json | 136 +++++++++++++
 ...e-chromium-12.02.00.07.05-config.conf.json | 180 +++++++++++++++++
 ...ynose-evse-12.02.00.07.05-config.conf.json | 147 ++++++++++++++
 ...ose-nongpu-12.02.00.07.05-config.conf.json | 158 +++++++++++++++
 ...e-security-12.02.00.07.05-config.conf.json | 191 ++++++++++++++++++
 ...rynose-security-12.02.00.07.05-config.conf |   4 +
 ...ssor-sdk-wrynose-12.02.00.07.05-config.txt |  18 ++
 ...wrynose-chromium-12.02.00.07.05-config.txt |  22 ++
 ...sdk-wrynose-evse-12.02.00.07.05-config.txt |  18 ++
 ...k-wrynose-nongpu-12.02.00.07.05-config.txt |  19 ++
 ...wrynose-security-12.02.00.07.05-config.txt |  24 +++
 ...ssor-sdk-wrynose-12.02.00.07.05-config.yml |  88 ++++++++
 ...wrynose-chromium-12.02.00.07.05-config.yml | 114 +++++++++++
 ...sdk-wrynose-evse-12.02.00.07.05-config.yml |  96 +++++++++
 ...k-wrynose-nongpu-12.02.00.07.05-config.yml | 100 +++++++++
 ...wrynose-security-12.02.00.07.05-config.yml | 124 ++++++++++++
 ...ssor-sdk-wrynose-12.02.00.07.05-config.xml |  76 +++++++
 ...wrynose-chromium-12.02.00.07.05-config.xml |  90 +++++++++
 ...sdk-wrynose-evse-12.02.00.07.05-config.xml |  75 +++++++
 ...k-wrynose-nongpu-12.02.00.07.05-config.xml |  76 +++++++
 ...wrynose-security-12.02.00.07.05-config.xml |  91 +++++++++
 21 files changed, 1847 insertions(+)
 create mode 100644 bitbake-setup/processor-sdk/processor-sdk-wrynose-12.02.00.07.05-config.conf.json
 create mode 100644 bitbake-setup/processor-sdk/processor-sdk-wrynose-chromium-12.02.00.07.05-config.conf.json
 create mode 100644 bitbake-setup/processor-sdk/processor-sdk-wrynose-evse-12.02.00.07.05-config.conf.json
 create mode 100644 bitbake-setup/processor-sdk/processor-sdk-wrynose-nongpu-12.02.00.07.05-config.conf.json
 create mode 100644 bitbake-setup/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.conf.json
 create mode 100644 conf/fragments/localconf/configs/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.conf
 create mode 100644 configs/processor-sdk/processor-sdk-wrynose-12.02.00.07.05-config.txt
 create mode 100644 configs/processor-sdk/processor-sdk-wrynose-chromium-12.02.00.07.05-config.txt
 create mode 100644 configs/processor-sdk/processor-sdk-wrynose-evse-12.02.00.07.05-config.txt
 create mode 100644 configs/processor-sdk/processor-sdk-wrynose-nongpu-12.02.00.07.05-config.txt
 create mode 100644 configs/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.txt
 create mode 100644 kas/processor-sdk/processor-sdk-wrynose-12.02.00.07.05-config.yml
 create mode 100644 kas/processor-sdk/processor-sdk-wrynose-chromium-12.02.00.07.05-config.yml
 create mode 100644 kas/processor-sdk/processor-sdk-wrynose-evse-12.02.00.07.05-config.yml
 create mode 100644 kas/processor-sdk/processor-sdk-wrynose-nongpu-12.02.00.07.05-config.yml
 create mode 100644 kas/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.yml
 create mode 100644 src/configs/processor-sdk/processor-sdk-wrynose-12.02.00.07.05-config.xml
 create mode 100644 src/configs/processor-sdk/processor-sdk-wrynose-chromium-12.02.00.07.05-config.xml
 create mode 100644 src/configs/processor-sdk/processor-sdk-wrynose-evse-12.02.00.07.05-config.xml
 create mode 100644 src/configs/processor-sdk/processor-sdk-wrynose-nongpu-12.02.00.07.05-config.xml
 create mode 100644 src/configs/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.xml

diff --git a/bitbake-setup/processor-sdk/processor-sdk-wrynose-12.02.00.07.05-config.conf.json b/bitbake-setup/processor-sdk/processor-sdk-wrynose-12.02.00.07.05-config.conf.json
new file mode 100644
index 0000000..c5138b1
--- /dev/null
+++ b/bitbake-setup/processor-sdk/processor-sdk-wrynose-12.02.00.07.05-config.conf.json
@@ -0,0 +1,136 @@
+{
+  "version": "1.0",
+  "description": "TI Processor SDK vwrynose-12.02.00.07.05",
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
+    "meta-qt6": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://code.qt.io/yocto/meta-qt6.git"
+          }
+        },
+        "rev": "6.11"
+      },
+      "path": "meta-qt6"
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
+    }
+  },
+  "bitbake-setup": {
+    "configurations": [
+      {
+        "name": "arago",
+        "description": "TI Arago distro build",
+        "bb-layers": [ "meta-tisdk/meta-ti-foundational","meta-tisdk/meta-ti-ml","meta-arago/meta-arago-distro","meta-arago/meta-arago-extras","meta-qt6","meta-virtualization","meta-openembedded/meta-networking","meta-openembedded/meta-python","meta-openembedded/meta-oe","meta-openembedded/meta-gnome","meta-openembedded/meta-filesystems","meta-openembedded/meta-multimedia","meta-ti/meta-ti-test","meta-ti/meta-ti-extras","meta-ti/meta-beagle","meta-ti/meta-ti-bsp","meta-arm/meta-arm","meta-arm/meta-arm-toolchain","oe-core/meta","oe-layersetup" ],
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
diff --git a/bitbake-setup/processor-sdk/processor-sdk-wrynose-chromium-12.02.00.07.05-config.conf.json b/bitbake-setup/processor-sdk/processor-sdk-wrynose-chromium-12.02.00.07.05-config.conf.json
new file mode 100644
index 0000000..5f51446
--- /dev/null
+++ b/bitbake-setup/processor-sdk/processor-sdk-wrynose-chromium-12.02.00.07.05-config.conf.json
@@ -0,0 +1,180 @@
+{
+  "version": "1.0",
+  "description": "TI Processor SDK vwrynose-chromium-12.02.00.07.05",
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
+    "meta-browser": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://github.com/OSSystems/meta-browser.git"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-browser"
+    },
+    "meta-qt6": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://code.qt.io/yocto/meta-qt6.git"
+          }
+        },
+        "rev": "6.11"
+      },
+      "path": "meta-qt6"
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
+    "meta-clang": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://github.com/kraj/meta-clang.git"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-clang"
+    },
+    "meta-rust-bin": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://github.com/rust-embedded/meta-rust-bin.git"
+          }
+        },
+        "rev": "master"
+      },
+      "path": "meta-rust-bin"
+    },
+    "meta-slint": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://github.com/slint-ui/meta-slint.git"
+          }
+        },
+        "rev": "main"
+      },
+      "path": "meta-slint"
+    }
+  },
+  "bitbake-setup": {
+    "configurations": [
+      {
+        "name": "arago",
+        "description": "TI Arago distro build",
+        "bb-layers": [ "meta-tisdk/meta-ti-foundational","meta-tisdk/meta-ti-ml","meta-arago/meta-arago-distro","meta-arago/meta-arago-extras","meta-browser/meta-chromium","meta-qt6","meta-virtualization","meta-openembedded/meta-networking","meta-openembedded/meta-python","meta-openembedded/meta-oe","meta-openembedded/meta-gnome","meta-openembedded/meta-filesystems","meta-openembedded/meta-multimedia","meta-ti/meta-ti-test","meta-ti/meta-ti-extras","meta-ti/meta-beagle","meta-ti/meta-ti-bsp","meta-arm/meta-arm","meta-arm/meta-arm-toolchain","oe-core/meta","meta-clang","meta-rust-bin","meta-slint","oe-layersetup" ],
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
diff --git a/bitbake-setup/processor-sdk/processor-sdk-wrynose-evse-12.02.00.07.05-config.conf.json b/bitbake-setup/processor-sdk/processor-sdk-wrynose-evse-12.02.00.07.05-config.conf.json
new file mode 100644
index 0000000..65e2ebe
--- /dev/null
+++ b/bitbake-setup/processor-sdk/processor-sdk-wrynose-evse-12.02.00.07.05-config.conf.json
@@ -0,0 +1,147 @@
+{
+  "version": "1.0",
+  "description": "TI Processor SDK vwrynose-evse-12.02.00.07.05",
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
+    "meta-everest": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://github.com/EVerest/EVerest"
+          }
+        },
+        "rev": "main"
+      },
+      "path": "meta-everest"
+    },
+    "meta-lumissil-greenphy": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://github.com/TexasInstruments/meta-lumissil-greenphy.git"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-lumissil-greenphy"
+    }
+  },
+  "bitbake-setup": {
+    "configurations": [
+      {
+        "name": "arago",
+        "description": "TI Arago distro build",
+        "bb-layers": [ "meta-tisdk/meta-ti-foundational","meta-tisdk/meta-ti-ml","meta-arago/meta-arago-distro","meta-arago/meta-arago-extras","meta-virtualization","meta-openembedded/meta-networking","meta-openembedded/meta-python","meta-openembedded/meta-oe","meta-openembedded/meta-gnome","meta-openembedded/meta-filesystems","meta-openembedded/meta-multimedia","meta-ti/meta-ti-test","meta-ti/meta-ti-extras","meta-ti/meta-beagle","meta-ti/meta-ti-bsp","meta-arm/meta-arm","meta-arm/meta-arm-toolchain","oe-core/meta","meta-everest/yocto/wrynose/meta-everest","meta-lumissil-greenphy","oe-layersetup" ],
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
diff --git a/bitbake-setup/processor-sdk/processor-sdk-wrynose-nongpu-12.02.00.07.05-config.conf.json b/bitbake-setup/processor-sdk/processor-sdk-wrynose-nongpu-12.02.00.07.05-config.conf.json
new file mode 100644
index 0000000..fcd2491
--- /dev/null
+++ b/bitbake-setup/processor-sdk/processor-sdk-wrynose-nongpu-12.02.00.07.05-config.conf.json
@@ -0,0 +1,158 @@
+{
+  "version": "1.0",
+  "description": "TI Processor SDK vwrynose-nongpu-12.02.00.07.05",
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
+    "meta-clang": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://github.com/kraj/meta-clang.git"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-clang"
+    },
+    "meta-rust-bin": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://github.com/rust-embedded/meta-rust-bin.git"
+          }
+        },
+        "rev": "master"
+      },
+      "path": "meta-rust-bin"
+    },
+    "meta-slint": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://github.com/slint-ui/meta-slint.git"
+          }
+        },
+        "rev": "main"
+      },
+      "path": "meta-slint"
+    }
+  },
+  "bitbake-setup": {
+    "configurations": [
+      {
+        "name": "arago",
+        "description": "TI Arago distro build",
+        "bb-layers": [ "meta-tisdk/meta-ti-foundational","meta-tisdk/meta-ti-ml","meta-arago/meta-arago-distro","meta-arago/meta-arago-extras","meta-virtualization","meta-openembedded/meta-networking","meta-openembedded/meta-python","meta-openembedded/meta-oe","meta-openembedded/meta-gnome","meta-openembedded/meta-filesystems","meta-openembedded/meta-multimedia","meta-ti/meta-ti-test","meta-ti/meta-ti-extras","meta-ti/meta-beagle","meta-ti/meta-ti-bsp","meta-arm/meta-arm","meta-arm/meta-arm-toolchain","oe-core/meta","meta-clang","meta-rust-bin","meta-slint","oe-layersetup" ],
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
diff --git a/bitbake-setup/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.conf.json b/bitbake-setup/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.conf.json
new file mode 100644
index 0000000..959c728
--- /dev/null
+++ b/bitbake-setup/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.conf.json
@@ -0,0 +1,191 @@
+{
+  "version": "1.0",
+  "description": "TI Processor SDK vwrynose-security-12.02.00.07.05",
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
+    "meta-selinux": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.yoctoproject.org/meta-selinux"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-selinux"
+    },
+    "meta-security": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.yoctoproject.org/meta-security"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-security"
+    },
+    "meta-qt6": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://code.qt.io/yocto/meta-qt6.git"
+          }
+        },
+        "rev": "6.11"
+      },
+      "path": "meta-qt6"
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
+    "meta-clang": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://github.com/kraj/meta-clang.git"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-clang"
+    },
+    "meta-rust-bin": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://github.com/rust-embedded/meta-rust-bin.git"
+          }
+        },
+        "rev": "master"
+      },
+      "path": "meta-rust-bin"
+    },
+    "meta-slint": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://github.com/slint-ui/meta-slint.git"
+          }
+        },
+        "rev": "main"
+      },
+      "path": "meta-slint"
+    }
+  },
+  "bitbake-setup": {
+    "configurations": [
+      {
+        "name": "arago",
+        "description": "TI Arago distro build",
+        "bb-layers": [ "meta-tisdk/meta-ti-foundational","meta-tisdk/meta-ti-ml","meta-arago/meta-arago-distro","meta-arago/meta-arago-extras","meta-selinux","meta-security/meta-tpm","meta-qt6","meta-virtualization","meta-openembedded/meta-networking","meta-openembedded/meta-python","meta-openembedded/meta-oe","meta-openembedded/meta-gnome","meta-openembedded/meta-filesystems","meta-openembedded/meta-multimedia","meta-ti/meta-ti-test","meta-ti/meta-ti-extras","meta-ti/meta-beagle","meta-ti/meta-ti-bsp","meta-arm/meta-arm","meta-arm/meta-arm-toolchain","oe-core/meta","meta-clang","meta-rust-bin","meta-slint","oe-layersetup" ],
+        "oe-fragments": [ "oe-layersetup/localconf/local-arago64-v3", "oe-layersetup/localconf/configs/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.conf" ],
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
diff --git a/conf/fragments/localconf/configs/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.conf b/conf/fragments/localconf/configs/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.conf
new file mode 100644
index 0000000..fe46033
--- /dev/null
+++ b/conf/fragments/localconf/configs/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.conf
@@ -0,0 +1,4 @@
+BB_CONF_FRAGMENT_SUMMARY = "Config specific overrides for processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config"
+BB_CONF_FRAGMENT_DESCRIPTION = "Config specific overrides for processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config"
+
+DISTRO_FEATURES:append = " acl xattr pam selinux tpm luks"
diff --git a/configs/processor-sdk/processor-sdk-wrynose-12.02.00.07.05-config.txt b/configs/processor-sdk/processor-sdk-wrynose-12.02.00.07.05-config.txt
new file mode 100644
index 0000000..32f7556
--- /dev/null
+++ b/configs/processor-sdk/processor-sdk-wrynose-12.02.00.07.05-config.txt
@@ -0,0 +1,18 @@
+# This file takes repo entries in the format
+# repo name,repo uri,repo branch,repo commit[,layers=layer1:layer2...:layern]
+
+bitbake,https://git.openembedded.org/bitbake,2.18,6e260eb6ab1631607ea414d9ff8ede1155faa5d9
+meta-tisdk,https://github.com/TexasInstruments/meta-tisdk.git,wrynose,12.02.00.07.05,layers=meta-ti-foundational:meta-ti-ml
+meta-arago,https://git.yoctoproject.org/meta-arago,wrynose,12.02.00.07,layers=meta-arago-distro:meta-arago-extras
+#meta-flutter,https://github.com/meta-flutter/meta-flutter.git,wrynose,3eff611033458a82c1bd9fe6dd136755c4c9a61b,layers=.:meta-flutter-apps
+meta-qt6,https://code.qt.io/yocto/meta-qt6.git,6.11,ec98b3ab1c8deeab9412ef6cbfd55729dc567b01,layers=
+meta-virtualization,https://git.yoctoproject.org/meta-virtualization,wrynose,f27e2594ab43f4e596eb8e287e7e446ef4064810,layers=
+meta-openembedded,https://git.openembedded.org/meta-openembedded,wrynose,c0fcd7cca3760ef24e087ac4a31b8f357cb204da,layers=meta-networking:meta-python:meta-oe:meta-gnome:meta-filesystems:meta-multimedia
+meta-ti,https://git.yoctoproject.org/meta-ti,wrynose,12.02.00.07,layers=meta-ti-test:meta-ti-extras:meta-beagle:meta-ti-bsp
+meta-arm,https://git.yoctoproject.org/meta-arm,wrynose,673e8d7c5dcd14de58092eb73e6ecc5eee5c1735,layers=meta-arm:meta-arm-toolchain
+oe-core,https://git.openembedded.org/openembedded-core,wrynose,33a6bd6cc8a9a976902081642414bd67adc74879,layers=meta
+#meta-cyclonedx,https://github.com/iris-GmbH/meta-cyclonedx.git,wrynose,050f77acc3970c9c2a99bf9e0f6c7de95c538197,layers=
+
+OECORELAYERCONF=./sample-files/bblayers.conf.sample
+OECORELOCALCONF=./sample-files/local-arago64-v3.conf.sample
+BITBAKE_INCLUSIVE_VARS=yes
diff --git a/configs/processor-sdk/processor-sdk-wrynose-chromium-12.02.00.07.05-config.txt b/configs/processor-sdk/processor-sdk-wrynose-chromium-12.02.00.07.05-config.txt
new file mode 100644
index 0000000..e7d893c
--- /dev/null
+++ b/configs/processor-sdk/processor-sdk-wrynose-chromium-12.02.00.07.05-config.txt
@@ -0,0 +1,22 @@
+# This file takes repo entries in the format
+# repo name,repo uri,repo branch,repo commit[,layers=layer1:layer2...:layern]
+
+bitbake,https://git.openembedded.org/bitbake,2.18,6e260eb6ab1631607ea414d9ff8ede1155faa5d9
+meta-tisdk,https://github.com/TexasInstruments/meta-tisdk.git,wrynose,12.02.00.07.05,layers=meta-ti-foundational:meta-ti-ml
+meta-arago,https://git.yoctoproject.org/meta-arago,wrynose,12.02.00.07,layers=meta-arago-distro:meta-arago-extras
+#meta-flutter,https://github.com/meta-flutter/meta-flutter.git,wrynose,3eff611033458a82c1bd9fe6dd136755c4c9a61b,layers=.:meta-flutter-apps
+meta-browser,https://github.com/OSSystems/meta-browser.git,wrynose,e07817d8f8ada5340347c34f1ac6d5ee68eaa5ff,layers=meta-chromium
+meta-qt6,https://code.qt.io/yocto/meta-qt6.git,6.11,ec98b3ab1c8deeab9412ef6cbfd55729dc567b01,layers=
+meta-virtualization,https://git.yoctoproject.org/meta-virtualization,wrynose,f27e2594ab43f4e596eb8e287e7e446ef4064810,layers=
+meta-openembedded,https://git.openembedded.org/meta-openembedded,wrynose,c0fcd7cca3760ef24e087ac4a31b8f357cb204da,layers=meta-networking:meta-python:meta-oe:meta-gnome:meta-filesystems:meta-multimedia
+meta-ti,https://git.yoctoproject.org/meta-ti,wrynose,12.02.00.07,layers=meta-ti-test:meta-ti-extras:meta-beagle:meta-ti-bsp
+meta-arm,https://git.yoctoproject.org/meta-arm,wrynose,673e8d7c5dcd14de58092eb73e6ecc5eee5c1735,layers=meta-arm:meta-arm-toolchain
+oe-core,https://git.openembedded.org/openembedded-core,wrynose,33a6bd6cc8a9a976902081642414bd67adc74879,layers=meta
+meta-clang,https://github.com/kraj/meta-clang.git,wrynose,ef0d22f21910a0c30c967eeb17d8f209806e2d81,layers=
+meta-rust-bin,https://github.com/rust-embedded/meta-rust-bin.git,master,d226a7c355d916da80d28689f8f09f644898ae25,layers=
+meta-slint,https://github.com/slint-ui/meta-slint.git,main,8c3158997a2d162de18988ff76be5e1fece08540,layers=
+#meta-cyclonedx,https://github.com/iris-GmbH/meta-cyclonedx.git,wrynose,050f77acc3970c9c2a99bf9e0f6c7de95c538197,layers=
+
+OECORELAYERCONF=./sample-files/bblayers.conf.sample
+OECORELOCALCONF=./sample-files/local-arago64-v3.conf.sample
+BITBAKE_INCLUSIVE_VARS=yes
diff --git a/configs/processor-sdk/processor-sdk-wrynose-evse-12.02.00.07.05-config.txt b/configs/processor-sdk/processor-sdk-wrynose-evse-12.02.00.07.05-config.txt
new file mode 100644
index 0000000..f1886ef
--- /dev/null
+++ b/configs/processor-sdk/processor-sdk-wrynose-evse-12.02.00.07.05-config.txt
@@ -0,0 +1,18 @@
+# This file takes repo entries in the format
+# repo name,repo uri,repo branch,repo commit[,layers=layer1:layer2...:layern]
+
+bitbake,https://git.openembedded.org/bitbake,2.18,6e260eb6ab1631607ea414d9ff8ede1155faa5d9
+meta-tisdk,https://github.com/TexasInstruments/meta-tisdk.git,wrynose,12.02.00.07.05,layers=meta-ti-foundational:meta-ti-ml
+meta-arago,https://git.yoctoproject.org/meta-arago,wrynose,12.02.00.07,layers=meta-arago-distro:meta-arago-extras
+meta-virtualization,https://git.yoctoproject.org/meta-virtualization,wrynose,f27e2594ab43f4e596eb8e287e7e446ef4064810,layers=
+meta-openembedded,https://git.openembedded.org/meta-openembedded,wrynose,c0fcd7cca3760ef24e087ac4a31b8f357cb204da,layers=meta-networking:meta-python:meta-oe:meta-gnome:meta-filesystems:meta-multimedia
+meta-ti,https://git.yoctoproject.org/meta-ti,wrynose,12.02.00.07,layers=meta-ti-test:meta-ti-extras:meta-beagle:meta-ti-bsp
+meta-arm,https://git.yoctoproject.org/meta-arm,wrynose,673e8d7c5dcd14de58092eb73e6ecc5eee5c1735,layers=meta-arm:meta-arm-toolchain
+oe-core,https://git.openembedded.org/openembedded-core,wrynose,33a6bd6cc8a9a976902081642414bd67adc74879,layers=meta
+#meta-cyclonedx,https://github.com/iris-GmbH/meta-cyclonedx.git,wrynose,050f77acc3970c9c2a99bf9e0f6c7de95c538197,layers=
+meta-everest,https://github.com/EVerest/EVerest,main,f45ba0d0827f29d53d516fec98960f2528460802,layers=yocto/wrynose/meta-everest
+meta-lumissil-greenphy,https://github.com/TexasInstruments/meta-lumissil-greenphy.git,wrynose,fb9af11ea201bedc62d8440a57687f8d2afc8738,layers=
+
+OECORELAYERCONF=./sample-files/bblayers.conf.sample
+OECORELOCALCONF=./sample-files/local-arago64-v3.conf.sample
+BITBAKE_INCLUSIVE_VARS=yes
diff --git a/configs/processor-sdk/processor-sdk-wrynose-nongpu-12.02.00.07.05-config.txt b/configs/processor-sdk/processor-sdk-wrynose-nongpu-12.02.00.07.05-config.txt
new file mode 100644
index 0000000..a6cca26
--- /dev/null
+++ b/configs/processor-sdk/processor-sdk-wrynose-nongpu-12.02.00.07.05-config.txt
@@ -0,0 +1,19 @@
+# This file takes repo entries in the format
+# repo name,repo uri,repo branch,repo commit[,layers=layer1:layer2...:layern]
+
+bitbake,https://git.openembedded.org/bitbake,2.18,6e260eb6ab1631607ea414d9ff8ede1155faa5d9
+meta-tisdk,https://github.com/TexasInstruments/meta-tisdk.git,wrynose,12.02.00.07.05,layers=meta-ti-foundational:meta-ti-ml
+meta-arago,https://git.yoctoproject.org/meta-arago,wrynose,12.02.00.07,layers=meta-arago-distro:meta-arago-extras
+meta-virtualization,https://git.yoctoproject.org/meta-virtualization,wrynose,f27e2594ab43f4e596eb8e287e7e446ef4064810,layers=
+meta-openembedded,https://git.openembedded.org/meta-openembedded,wrynose,c0fcd7cca3760ef24e087ac4a31b8f357cb204da,layers=meta-networking:meta-python:meta-oe:meta-gnome:meta-filesystems:meta-multimedia
+meta-ti,https://git.yoctoproject.org/meta-ti,wrynose,12.02.00.07,layers=meta-ti-test:meta-ti-extras:meta-beagle:meta-ti-bsp
+meta-arm,https://git.yoctoproject.org/meta-arm,wrynose,673e8d7c5dcd14de58092eb73e6ecc5eee5c1735,layers=meta-arm:meta-arm-toolchain
+oe-core,https://git.openembedded.org/openembedded-core,wrynose,33a6bd6cc8a9a976902081642414bd67adc74879,layers=meta
+meta-clang,https://github.com/kraj/meta-clang.git,wrynose,ef0d22f21910a0c30c967eeb17d8f209806e2d81,layers=
+meta-rust-bin,https://github.com/rust-embedded/meta-rust-bin.git,master,d226a7c355d916da80d28689f8f09f644898ae25,layers=
+meta-slint,https://github.com/slint-ui/meta-slint.git,main,8c3158997a2d162de18988ff76be5e1fece08540,layers=
+#meta-cyclonedx,https://github.com/iris-GmbH/meta-cyclonedx.git,wrynose,050f77acc3970c9c2a99bf9e0f6c7de95c538197,layers=
+
+OECORELAYERCONF=./sample-files/bblayers.conf.sample
+OECORELOCALCONF=./sample-files/local-arago64-v3.conf.sample
+BITBAKE_INCLUSIVE_VARS=yes
diff --git a/configs/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.txt b/configs/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.txt
new file mode 100644
index 0000000..0138e23
--- /dev/null
+++ b/configs/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.txt
@@ -0,0 +1,24 @@
+# This file takes repo entries in the format
+# repo name,repo uri,repo branch,repo commit[,layers=layer1:layer2...:layern]
+
+bitbake,https://git.openembedded.org/bitbake,2.18,6e260eb6ab1631607ea414d9ff8ede1155faa5d9
+meta-tisdk,https://github.com/TexasInstruments/meta-tisdk.git,wrynose,12.02.00.07.05,layers=meta-ti-foundational:meta-ti-ml
+meta-arago,https://git.yoctoproject.org/meta-arago,wrynose,12.02.00.07,layers=meta-arago-distro:meta-arago-extras
+meta-selinux,https://git.yoctoproject.org/meta-selinux,wrynose,83b742346d5aac41ad9a7a5cb07c3a698e89eb11,layers=
+meta-security,https://git.yoctoproject.org/meta-security,wrynose,3b3a25cf5d2dc252815b182daa0dbd6c9fb65d91,layers=meta-tpm
+meta-qt6,https://code.qt.io/yocto/meta-qt6.git,6.11,ec98b3ab1c8deeab9412ef6cbfd55729dc567b01,layers=
+meta-virtualization,https://git.yoctoproject.org/meta-virtualization,wrynose,f27e2594ab43f4e596eb8e287e7e446ef4064810,layers=
+meta-openembedded,https://git.openembedded.org/meta-openembedded,wrynose,c0fcd7cca3760ef24e087ac4a31b8f357cb204da,layers=meta-networking:meta-python:meta-oe:meta-gnome:meta-filesystems:meta-multimedia
+meta-ti,https://git.yoctoproject.org/meta-ti,wrynose,12.02.00.07,layers=meta-ti-test:meta-ti-extras:meta-beagle:meta-ti-bsp
+meta-arm,https://git.yoctoproject.org/meta-arm,wrynose,673e8d7c5dcd14de58092eb73e6ecc5eee5c1735,layers=meta-arm:meta-arm-toolchain
+oe-core,https://git.openembedded.org/openembedded-core,wrynose,33a6bd6cc8a9a976902081642414bd67adc74879,layers=meta
+meta-clang,https://github.com/kraj/meta-clang.git,wrynose,ef0d22f21910a0c30c967eeb17d8f209806e2d81,layers=
+meta-rust-bin,https://github.com/rust-embedded/meta-rust-bin.git,master,d226a7c355d916da80d28689f8f09f644898ae25,layers=
+meta-slint,https://github.com/slint-ui/meta-slint.git,main,8c3158997a2d162de18988ff76be5e1fece08540,layers=
+#meta-cyclonedx,https://github.com/iris-GmbH/meta-cyclonedx.git,wrynose,050f77acc3970c9c2a99bf9e0f6c7de95c538197,layers=
+
+OECORELAYERCONF=./sample-files/bblayers.conf.sample
+OECORELOCALCONF=./sample-files/local-arago64-v3.conf.sample
+BITBAKE_INCLUSIVE_VARS=yes
+
+LOCALCONF:DISTRO_FEATURES:append = " acl xattr pam selinux tpm luks"
diff --git a/kas/processor-sdk/processor-sdk-wrynose-12.02.00.07.05-config.yml b/kas/processor-sdk/processor-sdk-wrynose-12.02.00.07.05-config.yml
new file mode 100644
index 0000000..e72cc9f
--- /dev/null
+++ b/kas/processor-sdk/processor-sdk-wrynose-12.02.00.07.05-config.yml
@@ -0,0 +1,88 @@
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
+      meta-ti-ml:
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
+  meta-qt6:
+    url: "https://code.qt.io/yocto/meta-qt6.git"
+    branch: "6.11"
+    commit: "ec98b3ab1c8deeab9412ef6cbfd55729dc567b01"
+    path: "sources/meta-qt6"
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
diff --git a/kas/processor-sdk/processor-sdk-wrynose-chromium-12.02.00.07.05-config.yml b/kas/processor-sdk/processor-sdk-wrynose-chromium-12.02.00.07.05-config.yml
new file mode 100644
index 0000000..959b2d1
--- /dev/null
+++ b/kas/processor-sdk/processor-sdk-wrynose-chromium-12.02.00.07.05-config.yml
@@ -0,0 +1,114 @@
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
+      meta-ti-ml:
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
+  meta-browser:
+    url: "https://github.com/OSSystems/meta-browser.git"
+    branch: "wrynose"
+    commit: "e07817d8f8ada5340347c34f1ac6d5ee68eaa5ff"
+    path: "sources/meta-browser"
+    layers:
+      meta-chromium:
+
+  meta-qt6:
+    url: "https://code.qt.io/yocto/meta-qt6.git"
+    branch: "6.11"
+    commit: "ec98b3ab1c8deeab9412ef6cbfd55729dc567b01"
+    path: "sources/meta-qt6"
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
+  meta-clang:
+    url: "https://github.com/kraj/meta-clang.git"
+    branch: "wrynose"
+    commit: "ef0d22f21910a0c30c967eeb17d8f209806e2d81"
+    path: "sources/meta-clang"
+
+  meta-rust-bin:
+    url: "https://github.com/rust-embedded/meta-rust-bin.git"
+    branch: "master"
+    commit: "d226a7c355d916da80d28689f8f09f644898ae25"
+    path: "sources/meta-rust-bin"
+
+  meta-slint:
+    url: "https://github.com/slint-ui/meta-slint.git"
+    branch: "main"
+    commit: "8c3158997a2d162de18988ff76be5e1fece08540"
+    path: "sources/meta-slint"
diff --git a/kas/processor-sdk/processor-sdk-wrynose-evse-12.02.00.07.05-config.yml b/kas/processor-sdk/processor-sdk-wrynose-evse-12.02.00.07.05-config.yml
new file mode 100644
index 0000000..d100076
--- /dev/null
+++ b/kas/processor-sdk/processor-sdk-wrynose-evse-12.02.00.07.05-config.yml
@@ -0,0 +1,96 @@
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
+      meta-ti-ml:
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
+  meta-everest:
+    url: "https://github.com/EVerest/EVerest"
+    branch: "main"
+    commit: "f45ba0d0827f29d53d516fec98960f2528460802"
+    path: "sources/meta-everest"
+    layers:
+      yocto/wrynose/meta-everest:
+
+  meta-lumissil-greenphy:
+    url: "https://github.com/TexasInstruments/meta-lumissil-greenphy.git"
+    branch: "wrynose"
+    commit: "fb9af11ea201bedc62d8440a57687f8d2afc8738"
+    path: "sources/meta-lumissil-greenphy"
diff --git a/kas/processor-sdk/processor-sdk-wrynose-nongpu-12.02.00.07.05-config.yml b/kas/processor-sdk/processor-sdk-wrynose-nongpu-12.02.00.07.05-config.yml
new file mode 100644
index 0000000..3f623db
--- /dev/null
+++ b/kas/processor-sdk/processor-sdk-wrynose-nongpu-12.02.00.07.05-config.yml
@@ -0,0 +1,100 @@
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
+      meta-ti-ml:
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
+  meta-clang:
+    url: "https://github.com/kraj/meta-clang.git"
+    branch: "wrynose"
+    commit: "ef0d22f21910a0c30c967eeb17d8f209806e2d81"
+    path: "sources/meta-clang"
+
+  meta-rust-bin:
+    url: "https://github.com/rust-embedded/meta-rust-bin.git"
+    branch: "master"
+    commit: "d226a7c355d916da80d28689f8f09f644898ae25"
+    path: "sources/meta-rust-bin"
+
+  meta-slint:
+    url: "https://github.com/slint-ui/meta-slint.git"
+    branch: "main"
+    commit: "8c3158997a2d162de18988ff76be5e1fece08540"
+    path: "sources/meta-slint"
diff --git a/kas/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.yml b/kas/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.yml
new file mode 100644
index 0000000..c6e5e5d
--- /dev/null
+++ b/kas/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.yml
@@ -0,0 +1,124 @@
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
+      meta-ti-ml:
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
+  meta-selinux:
+    url: "https://git.yoctoproject.org/meta-selinux"
+    branch: "wrynose"
+    commit: "83b742346d5aac41ad9a7a5cb07c3a698e89eb11"
+    path: "sources/meta-selinux"
+
+  meta-security:
+    url: "https://git.yoctoproject.org/meta-security"
+    branch: "wrynose"
+    commit: "3b3a25cf5d2dc252815b182daa0dbd6c9fb65d91"
+    path: "sources/meta-security"
+    layers:
+      meta-tpm:
+
+  meta-qt6:
+    url: "https://code.qt.io/yocto/meta-qt6.git"
+    branch: "6.11"
+    commit: "ec98b3ab1c8deeab9412ef6cbfd55729dc567b01"
+    path: "sources/meta-qt6"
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
+  meta-clang:
+    url: "https://github.com/kraj/meta-clang.git"
+    branch: "wrynose"
+    commit: "ef0d22f21910a0c30c967eeb17d8f209806e2d81"
+    path: "sources/meta-clang"
+
+  meta-rust-bin:
+    url: "https://github.com/rust-embedded/meta-rust-bin.git"
+    branch: "master"
+    commit: "d226a7c355d916da80d28689f8f09f644898ae25"
+    path: "sources/meta-rust-bin"
+
+  meta-slint:
+    url: "https://github.com/slint-ui/meta-slint.git"
+    branch: "main"
+    commit: "8c3158997a2d162de18988ff76be5e1fece08540"
+    path: "sources/meta-slint"
+
+local_conf_header:
+  oe-layersetup-local-conf-config-specific: |
+    DISTRO_FEATURES:append = " acl xattr pam selinux tpm luks"
diff --git a/src/configs/processor-sdk/processor-sdk-wrynose-12.02.00.07.05-config.xml b/src/configs/processor-sdk/processor-sdk-wrynose-12.02.00.07.05-config.xml
new file mode 100644
index 0000000..98d7f5a
--- /dev/null
+++ b/src/configs/processor-sdk/processor-sdk-wrynose-12.02.00.07.05-config.xml
@@ -0,0 +1,76 @@
+<?xml version='1.0'?>
+<config>
+    <description>TI Processor SDK vwrynose-12.02.00.07.05</description>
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
+                <layer>meta-ti-ml</layer>
+            </layers>
+        </repo>
+        <repo name='meta-arago' url='https://git.yoctoproject.org/meta-arago' branch='wrynose' commit='12.02.00.07'>
+            <layers>
+                <layer>meta-arago-distro</layer>
+                <layer>meta-arago-extras</layer>
+            </layers>
+        </repo>
+        <repo name='meta-flutter' url='https://github.com/meta-flutter/meta-flutter.git' branch='wrynose' commit='3eff611033458a82c1bd9fe6dd136755c4c9a61b' disabled='true'>
+            <layers>
+                <layer>.</layer>
+                <layer>meta-flutter-apps</layer>
+            </layers>
+        </repo>
+        <repo name='meta-qt6' url='https://code.qt.io/yocto/meta-qt6.git' branch='6.11' commit='ec98b3ab1c8deeab9412ef6cbfd55729dc567b01'>
+            <layers/>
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
+        <repo name='meta-cyclonedx' url='https://github.com/iris-GmbH/meta-cyclonedx.git' branch='wrynose' commit='050f77acc3970c9c2a99bf9e0f6c7de95c538197' disabled='true'>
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
diff --git a/src/configs/processor-sdk/processor-sdk-wrynose-chromium-12.02.00.07.05-config.xml b/src/configs/processor-sdk/processor-sdk-wrynose-chromium-12.02.00.07.05-config.xml
new file mode 100644
index 0000000..e12b3e5
--- /dev/null
+++ b/src/configs/processor-sdk/processor-sdk-wrynose-chromium-12.02.00.07.05-config.xml
@@ -0,0 +1,90 @@
+<?xml version='1.0'?>
+<config>
+    <description>TI Processor SDK vwrynose-chromium-12.02.00.07.05</description>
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
+                <layer>meta-ti-ml</layer>
+            </layers>
+        </repo>
+        <repo name='meta-arago' url='https://git.yoctoproject.org/meta-arago' branch='wrynose' commit='12.02.00.07'>
+            <layers>
+                <layer>meta-arago-distro</layer>
+                <layer>meta-arago-extras</layer>
+            </layers>
+        </repo>
+        <repo name='meta-flutter' url='https://github.com/meta-flutter/meta-flutter.git' branch='wrynose' commit='3eff611033458a82c1bd9fe6dd136755c4c9a61b' disabled='true'>
+            <layers>
+                <layer>.</layer>
+                <layer>meta-flutter-apps</layer>
+            </layers>
+        </repo>
+        <repo name='meta-browser' url='https://github.com/OSSystems/meta-browser.git' branch='wrynose' commit='e07817d8f8ada5340347c34f1ac6d5ee68eaa5ff'>
+            <layers>
+                <layer>meta-chromium</layer>
+            </layers>
+        </repo>
+        <repo name='meta-qt6' url='https://code.qt.io/yocto/meta-qt6.git' branch='6.11' commit='ec98b3ab1c8deeab9412ef6cbfd55729dc567b01'>
+            <layers/>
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
+        <repo name='meta-clang' url='https://github.com/kraj/meta-clang.git' branch='wrynose' commit='ef0d22f21910a0c30c967eeb17d8f209806e2d81'>
+            <layers/>
+        </repo>
+        <repo name='meta-rust-bin' url='https://github.com/rust-embedded/meta-rust-bin.git' branch='master' commit='d226a7c355d916da80d28689f8f09f644898ae25'>
+            <layers/>
+        </repo>
+        <repo name='meta-slint' url='https://github.com/slint-ui/meta-slint.git' branch='main' commit='8c3158997a2d162de18988ff76be5e1fece08540'>
+            <layers/>
+        </repo>
+        <repo name='meta-cyclonedx' url='https://github.com/iris-GmbH/meta-cyclonedx.git' branch='wrynose' commit='050f77acc3970c9c2a99bf9e0f6c7de95c538197' disabled='true'>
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
diff --git a/src/configs/processor-sdk/processor-sdk-wrynose-evse-12.02.00.07.05-config.xml b/src/configs/processor-sdk/processor-sdk-wrynose-evse-12.02.00.07.05-config.xml
new file mode 100644
index 0000000..bb50972
--- /dev/null
+++ b/src/configs/processor-sdk/processor-sdk-wrynose-evse-12.02.00.07.05-config.xml
@@ -0,0 +1,75 @@
+<?xml version='1.0'?>
+<config>
+    <description>TI Processor SDK vwrynose-evse-12.02.00.07.05</description>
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
+                <layer>meta-ti-ml</layer>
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
+        <repo name='meta-cyclonedx' url='https://github.com/iris-GmbH/meta-cyclonedx.git' branch='wrynose' commit='050f77acc3970c9c2a99bf9e0f6c7de95c538197' disabled='true'>
+            <layers/>
+        </repo>
+        <repo name='meta-everest' url='https://github.com/EVerest/EVerest' branch='main' commit='f45ba0d0827f29d53d516fec98960f2528460802'>
+            <layers>
+                <layer>yocto/wrynose/meta-everest</layer>
+            </layers>
+        </repo>
+        <repo name='meta-lumissil-greenphy' url='https://github.com/TexasInstruments/meta-lumissil-greenphy.git' branch='wrynose' commit='fb9af11ea201bedc62d8440a57687f8d2afc8738'>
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
diff --git a/src/configs/processor-sdk/processor-sdk-wrynose-nongpu-12.02.00.07.05-config.xml b/src/configs/processor-sdk/processor-sdk-wrynose-nongpu-12.02.00.07.05-config.xml
new file mode 100644
index 0000000..7df67d8
--- /dev/null
+++ b/src/configs/processor-sdk/processor-sdk-wrynose-nongpu-12.02.00.07.05-config.xml
@@ -0,0 +1,76 @@
+<?xml version='1.0'?>
+<config>
+    <description>TI Processor SDK vwrynose-nongpu-12.02.00.07.05</description>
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
+                <layer>meta-ti-ml</layer>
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
+        <repo name='meta-clang' url='https://github.com/kraj/meta-clang.git' branch='wrynose' commit='ef0d22f21910a0c30c967eeb17d8f209806e2d81'>
+            <layers/>
+        </repo>
+        <repo name='meta-rust-bin' url='https://github.com/rust-embedded/meta-rust-bin.git' branch='master' commit='d226a7c355d916da80d28689f8f09f644898ae25'>
+            <layers/>
+        </repo>
+        <repo name='meta-slint' url='https://github.com/slint-ui/meta-slint.git' branch='main' commit='8c3158997a2d162de18988ff76be5e1fece08540'>
+            <layers/>
+        </repo>
+        <repo name='meta-cyclonedx' url='https://github.com/iris-GmbH/meta-cyclonedx.git' branch='wrynose' commit='050f77acc3970c9c2a99bf9e0f6c7de95c538197' disabled='true'>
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
diff --git a/src/configs/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.xml b/src/configs/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.xml
new file mode 100644
index 0000000..f8d9a1b
--- /dev/null
+++ b/src/configs/processor-sdk/processor-sdk-wrynose-security-12.02.00.07.05-config.xml
@@ -0,0 +1,91 @@
+<?xml version='1.0'?>
+<config>
+    <description>TI Processor SDK vwrynose-security-12.02.00.07.05</description>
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
+                <layer>meta-ti-ml</layer>
+            </layers>
+        </repo>
+        <repo name='meta-arago' url='https://git.yoctoproject.org/meta-arago' branch='wrynose' commit='12.02.00.07'>
+            <layers>
+                <layer>meta-arago-distro</layer>
+                <layer>meta-arago-extras</layer>
+            </layers>
+        </repo>
+        <repo name='meta-selinux' url='https://git.yoctoproject.org/meta-selinux' branch='wrynose' commit='83b742346d5aac41ad9a7a5cb07c3a698e89eb11'>
+            <layers/>
+        </repo>
+        <repo name='meta-security' url='https://git.yoctoproject.org/meta-security' branch='wrynose' commit='3b3a25cf5d2dc252815b182daa0dbd6c9fb65d91'>
+            <layers>
+                <layer>meta-tpm</layer>
+            </layers>
+        </repo>
+        <repo name='meta-qt6' url='https://code.qt.io/yocto/meta-qt6.git' branch='6.11' commit='ec98b3ab1c8deeab9412ef6cbfd55729dc567b01'>
+            <layers/>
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
+        <repo name='meta-clang' url='https://github.com/kraj/meta-clang.git' branch='wrynose' commit='ef0d22f21910a0c30c967eeb17d8f209806e2d81'>
+            <layers/>
+        </repo>
+        <repo name='meta-rust-bin' url='https://github.com/rust-embedded/meta-rust-bin.git' branch='master' commit='d226a7c355d916da80d28689f8f09f644898ae25'>
+            <layers/>
+        </repo>
+        <repo name='meta-slint' url='https://github.com/slint-ui/meta-slint.git' branch='main' commit='8c3158997a2d162de18988ff76be5e1fece08540'>
+            <layers/>
+        </repo>
+        <repo name='meta-cyclonedx' url='https://github.com/iris-GmbH/meta-cyclonedx.git' branch='wrynose' commit='050f77acc3970c9c2a99bf9e0f6c7de95c538197' disabled='true'>
+            <layers/>
+        </repo>
+    </repos>
+
+    <local-conf>
+        <line>DISTRO_FEATURES:append = " acl xattr pam selinux tpm luks"</line>
+    </local-conf>
+
+    <tools>
+        <tool type='oe-layersetup'>
+            <var name='BITBAKE_INCLUSIVE_VARS' value='yes'/>
+        </tool>
+    </tools>
+</config>
-- 
2.34.1

