Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2702.1797360456915155811
 for <meta-arago@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 10:47:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=JzCVV56J;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=HXSFX+f6;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFIChX92155994;
	Tue, 15 Dec 2026 12:47:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=OH7zUslko8jb2jPbXf1YrOJpJrvAAps2aZ/H/p8jn
	UE=; b=JzCVV56Jg6CyAVPqehvYOakLD9UXIGotFr8itI+rK/NaNzZRi63iI2MNp
	TIc8Hwdy+WEjIUrjNzXlGSz7EO3x09pQ5CkSoOUia9MYe1PUY+T52geMJR5A2K28
	7l6fm1UlAgWMskFwxAfRew2ltSEY/fjLZVQnUlqLSlfNN3A1XXOKyBCpwHAFVUEF
	vCn0f0ZDHpv0GMGMIqk2YinYjCrGPI70aXGAgGSSPV6ltVYpLqsW8bosaksdSfv/
	jqt1+ScF18Q607J2vWGfTbkgPbfgfy/RUhQU490z0LWC1HyHAkxe1dxqSBB2ATSG
	fUvNQuPEgKMi0uWeCpiwqiD2lh7Hw==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010018.outbound.protection.outlook.com [52.101.85.18])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jk1ebunkn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 12:47:35 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F/vNJftTDshCrdfUcQU10IrKX2Fg6XEPZMooaS55K0NARccwui8XGEhS1RdeP/g/a5VSjJkJ4EYF8Bh7SKUcv19QXNzQen76fa+CH07meRWcfYUlMnsHV2kFJIF2w5c0BxIrPmIgtaz8LkPHSjO77DHiqcbKf5FrjUQcDVjDnOEB21ag/SVi0HKrOM7df7Y1jhyWfnghsWeAEnWpCWSfjE00qJ2AQP1Eg6disyL28B6pNNgH9Jv0CgbSUfHHIkwxwefbG1PR/ywshPp6aPK2d47LHY/v2b2Wn4NzZbc8VzzvG4Hugaao+vjyKEKgRYyPyRi4cw0byCDOz82Hpl/eYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OH7zUslko8jb2jPbXf1YrOJpJrvAAps2aZ/H/p8jnUE=;
 b=Av3okpjGUMQicGoxSHx+NDKXnblYWuwkJFkpueVS+QDRP6gj0bQOMTKK2766rFTiOnd6dlMb/xzBzksvBtv9Aj1t58fQn4BEVjwJiHKKpm9kh19jYnMMRzGFK1sN0fMmItKBrMKq9OozmgwUq0SmukFMtMfvHNyCjP6jFBMFOuanAd8Nt+mt+7qOx5bB5yYbkz8AT5Hz6rLe0Jh5lIMQSljwhWU+4sVAH5pIyU7k5Ca/EeCEaC+bpe7LkA88LfGA4KCc4UHLKObsHZRjA84P/bGtDweSC25i8bamrP4emPIyuJ69Fdo2s9ON5EPSrDRpob6WWM+/MpW4nqESiAfkwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OH7zUslko8jb2jPbXf1YrOJpJrvAAps2aZ/H/p8jnUE=;
 b=HXSFX+f6UkKb6U8rZ/QSLlw1LutDlqQB+YldUOaj48IfF56D9ekgDchfElLIQamO2f1arPBTKyTEvKsy3fXt3AuKsoFMDzcaBRYmzH8QbcZS2x5aDfYFjPwgK52EVb3hqS98rQc4NPX9MRaFIszH79d1phwOlKQ8aFMpaXSCx8a/WbwPZ5Jsu3ngQH/Ul+5URor9QORnqlEyAi96j+jmSp6wVwSUFAaAANWSI06qdq15UyY0GxxFMEGy0EGepI0643bNnFFyFW/MDNJO8MshgdAcOFRj7Z2s1FlbAOAp0HpU1Y5xaVvVw0xufaGH8JqC1CAN0Rj79GBa49YvXvWdIw==
Received: from CH0PR03CA0351.namprd03.prod.outlook.com (2603:10b6:610:11a::13)
 by PH7PR10MB5700.namprd10.prod.outlook.com (2603:10b6:510:125::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Tue, 15 Dec
 2026 18:47:08 +0000
Received: from LV8PEPF0000005C.namprd02.prod.outlook.com
 (2603:10b6:610:11a::4) by CH0PR03CA0351.outlook.office365.com
 (2603:10b6:610:11a::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 18:47:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 LV8PEPF0000005C.mail.protection.outlook.com (10.167.245.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 18:47:04 +0000
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 12:46:34 -0600
Received: from DLEE204.ent.ti.com (157.170.170.84) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 12:46:34 -0600
Received: from fllvem-mr07.itg.ti.com (10.64.41.89) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 12:46:34 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr07.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFIkYjA969055;
	Tue, 15 Dec 2026 12:46:34 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id D3D569ADAD; Tue, 15 Dec 2026 12:46:33 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
Subject: Re: [meta-arago][master][PATCH] classes,recipes: Adapt to new boolean variables
Date: Tue, 15 Dec 2026 12:46:33 -0600
Message-ID: <20261215184633.3406120-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261215183850.2604795-1-reatmon@ti.com>
References: <20261215183850.2604795-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000005C:EE_|PH7PR10MB5700:EE_
X-MS-Office365-Filtering-Correlation-Id: 1384f92d-b9be-4554-7dad-08df5adbcfda
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|82310400026|36860700016|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261009223027099003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: zPtlGY4Ye2ePil3BdS74a787ayiTK/7bgBO8tYQI+4G2sJzTxei7QgqJGd+KKODSAtqSrZZBMGw11bZeKt9dYH9ttCBL4Gu0iIBkV21M8GE0tsLoITfDAqQTKRq5vJjJIgWbao397/qUrQ4HpDumcEH4C7ObyialIbWs+5SXPYUQ4ZL9C/TDBiDDMsyYEKikYTDzueBdX/eYtgGTrV23z5sZj3XM/+r/qT6QkU+aCzSrimgLhPoU8lmXxsZ6+5n5n4d9WEB8JU4azgA9eitGhrO1kYF3PKlyIzu1wEVQdeiKE5Sk6EC9/JmsQs4mmLc6DrNKwLPEvqW0TMxrpGvdP+/NKNWDS1z2q+Ewgpq0LBQyHVKpx5bEbGrd8U1wzx/sOJpvFtm2Pzd2+RfBww9T2UHEE7uHofF6OWjiYbzgdjoB13bhVK3f/TU60W5t1wL4eXbNCrwGw2TzyMJhNxISk56kWj0yyMNuMXLmHpEtl7zLALZXw5L1C7yEEiBP6GFHu2ubamorcePhQ8aLiEy3JUX64m/zwBxARr+l9lw39rFLi04wEiW11nD7YVOAV+vebyYr3SYqLFcC6CNY/aNAPgQfvKFcTpiHvJgEabmDSwEBzWbk4+QsCz2PtkggYUBHpQSkPTR1J5/st6TQPQItiGGQ0F4iRssDJfeq5hkpzrI=
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(82310400026)(36860700016)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261009223027099003)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3LbSVPLR5lbujMQGs4TmnYGDYff0PFAlP2DWW+SLyW8oe89tZ9DwdfYW7O1HjhztNw69o4lOjgVMZ7GKeNvKNILXag9xC1lEpALlCR7GkJ/e0r2obpjgvRXKQBLQeogGWeMdsGx+pKTUhx+mwftKPIz0N4LdUPHUO1XMqv6bY57EngBE/NL91JnxTw/zTKGYbhsvQME84nBe4fPMJIxkaOfkeYFf37ndk/twZkKl3hREr5BB0Ca7cQPV4C31nLFa6FUPSweUovwNU+pTPRJvq9+KOzY459FSYSVu6t7Hb4/ZL20Z+3tOSErq/gvd0wllsamp2ozZ3+F4OZCPrD9sI6RajV1Ux3W1a4O4OrYxwgurTRbxVmwiXV2z318R9qAcM8546TLje7BeiUCL0b9d+pOJMX/gXjo2iFjjWrXNjg27sPlzXAkSVGmjSkCW4H+L
X-Exchange-RoutingPolicyChecked: k3YKw6B7yLzt/vXvVP1hkO04eyKR3/rTyX/ck9O1trnlhLu9MxTDqWpmy9MXyrSi8VmeG+VbWwncvy/gvvT7xcOAUdFXac54rjVAGGdOcVFEXjltC2QrYsACgHpMJ6ormdQahN7a5EHSHzqtlhe7JjAr8LcMeQUZE1H2IKKls5MkLSDXQFwsipXqnLvXNmCzvF+Bkxmxnv0G4xQu2fVCnyvCbAaynRqi9PIDYW5gJ28JhtfR2qdkPnnD9z9EHa5VCGJuAgDkUSrnFtmInutn9wCGEMckO0pXC7Qa9ns1RzTsDcaD3D5wc+i9X7BSA/0m/JfkTHNVEcbkmtjwTmuQpQ==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 18:47:04.0548
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1384f92d-b9be-4554-7dad-08df5adbcfda
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000005C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB5700
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX0Tv8Zv+fClDZ
 lv4jH5AASauD/zXXxCz14hbenEeNFE9vk+gEnHfiQBRceHk9DR9yLwewEp0gGBRDYAfT2MGPXMZ
 b/0B7PpUF58/MwHcIF5VyuPxHedpGlk=
X-Authority-Analysis: v=2.4 cv=DfqCOftW c=1 sm=1 tr=0 ts=6b218b47 cx=c_pps
 a=sq4e4Hzo7GxV5rv62ORG1A==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8
 a=Ey6cQz3-xL38vq0CfzIA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-ORIG-GUID: -oIQT-vtVNO4b8lEKoCYXPohuW-LrtKc
X-Proofpoint-GUID: -oIQT-vtVNO4b8lEKoCYXPohuW-LrtKc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX4CPgEh35MhPr
 x9AHbCco3TzEjFKSq4zLyAPcji24uTLgn3/QOn+eznnCUzZOgLPQPUFsfzHZYunc7IgIQ1DRUvR
 Lz9K7/Bh+dm9T7R8fFCUGMhef0CHY6NGLnCzrtrQg9+8AZIiZE3TwFhDv8mr0NDt11B88gPoB1i
 WyHsCOIdlbo94plC1eAzWBwBP7C+g0DC45gA/9YemgZBlAtiUEeYyE3TUA98h/jsUQ0HNFOxuFe
 ZcLpuTSFSJiwR+baNEyBIaWKiUxH6tCiK3r04hhgWPefcqAoLUS8vuldh+MFusTVU9e+GY/bwvl
 ENZl5Ir6fs+8ENIDW0sNHSHKfZH7LblhaaBc1MMm6w5zoK0JaR9vUUq/vwVEqeLvod6iWZiTmP0
 1hHoI2/82f/hqHQ4p83EOuGz6+L9tovicyCM+OizVCzB3Pl3NtxJ+1FtXHEZMRbRp5g5c/ZM0zu
 i/jGu/4cY4AY455xKhw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 phishscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Tue, 15 Dec 2026 18:47:42 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17805
Content-Type: text/plain; charset="utf-8"

meta-arago / na / 20261215183850.2604795-1-reatmon

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [meta-arago][master][PATCH] classes,recipes: Adapt to new boolean variables
    WARN: Commit message does not include file/recipe name: classes,recipes: Adapt to new boolean variables. (COMMIT-MESSAGE-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [meta-arago][master][PATCH] classes,recipes: Adapt to new boolean variables
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Tue, 15 Dec 2026 12:38:50 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: a92e50c31af771ba399fa9aeff201865f8dd4c48

Applied to:
- Repository: lcpd-prc-meta-arago
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: classes,recipes: Adapt to new boolean variables
- Commit SHA: b9e7e03e9fefc454bb7ded1c0fcffc6ed0a9a11f

Patches
----------------------------------------
All patches applied



=========================================================
  check-yocto-repo: PASS
=========================================================
master
=====================
PASS



=========================================================
  yocto-check-layers: PASS
=========================================================
master - PASS
=====================
All checks passed



