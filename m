Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4237.1796410590568244043
 for <meta-arago@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 10:56:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=dEPxjexI;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=FW/O2z7P;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B4INuEj386461;
	Fri, 4 Dec 2026 12:56:26 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=dPXv3zC5m7TYtupAYA7JsAZkRT1Mi5fP3Ou/evb6J
	bo=; b=dEPxjexIjaDEeWUABImFt4xlli9AHlkhpp1dleUCyQmNuY+aNGkNxZvoQ
	64zd6DuLamURJZygoffQmsS7BdEuGuf35gofm34ePe/rkEpcTXpKVREl6ozy7sNU
	GzdPzjnV6xB/S8bU1H9NqAilpzgr7a0gL6ZCggWTs0C/kinwHkoA7rboOZ7936T8
	geDZnWFjTAK0PLQKtxkZuEG0HtvvzBF8Idkf7eQHr/dz5Dv6m1F+LB2J+q8Vdgmr
	4NG9GTfaWiO5NrxNhLkCEwiL2EKosd/134+cBZ7noJk6e2OmhuNh68XhjVWOCmSA
	NFhCxtYC/ySYOvM9zT8u231MuXleA==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011052.outbound.protection.outlook.com [52.101.52.52])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jbqa1439x-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 12:56:26 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SJvfjMN7psN0nOI2W33oYVitvVZ4Nemd44F2276if85TcmT+TWSPOkShACek0g6lMS/uau9bzAlbBhWYHQ/rscYzBr3ly5W7YaEKPa9GLe9SIPNwn5fSQck3Ff9lEBfX26mh/R4/pyAluCaJscOVixi/rUNftFfTi5DaqBS7cR5cK/fnLcWCq/Y0p7SquDOOXOyCmWBG/udOyC0ot3KpJjtYDrnSxq+8IaKuliqD0d9zyVh67q7k3F/XRQdcFqAMK5WBNgBCyuChYSyJqeoI5RsC5kCGD9iwqSIo93Osc0AXAliFFRJKc24SSWZcL1KGJnn4+DciQ3U5vAmXT/yI2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dPXv3zC5m7TYtupAYA7JsAZkRT1Mi5fP3Ou/evb6Jbo=;
 b=aaIdrptx5frE0fVzUGCvF1Utx+LOFcgtt2itOsgmQFUXTCE3j+inwzeViryhQZNCyRD/Jisc7Bmf6DC/BrpL9d4lG202+es15ALG1tqshcxP1JX/bj4CGJ36sd+U8zh1mvb5CqrKw4wRylLszvC+QSV+ZuPsm1MhM4WA/UpU1d/UIKP9fmvPJkJhNk+VV3/gl1UVuIjQHgbsLpzx8/z9bi3pLfvjVKIWgjuqfQxXQiuQpybibGG8DnYPoo6+vuJy0uOuXN3rf1pGpQsuaj2Jd+15JX/MEiGjAa+qSFsPjdphjWmy14Z85FCu3KzLbOAXrINGmhBxOoS5V2lvUJYJ8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dPXv3zC5m7TYtupAYA7JsAZkRT1Mi5fP3Ou/evb6Jbo=;
 b=FW/O2z7POBK2doVsLaO6FSlwET3SVoIrRrcLDsJ0xA7N0yeR9y3AqSLqhr8TIQQkL5dYWJJgpCTjcIIxy8Ba3Y2fqV0eL1nUAo0VoNxZpRaW8CuJkeEcYtH46AXYJRtpnCCH12rdMg4N6y6SOpsn7puspgx4sauEVweQHdnlicKUPv2tO48ORmgVjLz8zX2SrUZ6ELI6i28+OuE4LDyKwqFpuQ3RoaZ7BZDmuW8zvce7Oet0DGTslbvWcW1B85LwME3NlFJQAMs8qMtuJ06bJNkIME/7M+W5gzRsWAoZpkn7hi0vFn94SITXyFAT1HHDWod9swaF1gbayW1/ANj5Lg==
Received: from SJ0PR03CA0375.namprd03.prod.outlook.com (2603:10b6:a03:3a1::20)
 by PH3PPFAE1A1621A.namprd10.prod.outlook.com (2603:10b6:518:1::7bd) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 18:56:23 +0000
Received: from MW3PEPF00001658.namprd21.prod.outlook.com
 (2603:10b6:a03:3a1:cafe::6f) by SJ0PR03CA0375.outlook.office365.com
 (2603:10b6:a03:3a1::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 18:56:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 MW3PEPF00001658.mail.protection.outlook.com (10.167.249.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.0 via Frontend Transport; Fri, 4 Dec 2026 18:56:22 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 12:55:51 -0600
Received: from DLEE213.ent.ti.com (157.170.170.116) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 12:55:51 -0600
Received: from fllvem-mr08.itg.ti.com (10.64.41.88) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 4 Dec 2026 12:55:51 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr08.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B4ItpnP3922606;
	Fri, 4 Dec 2026 12:55:51 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 9AFB09A9C2; Fri,  4 Dec 2026 12:55:50 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Denys Dmytriyenko <denis@denix.org>
CC: <meta-arago@lists.yoctoproject.org>,
        "Denys Dmytriyenko (TI)"
	<denys@konsulko.com>
Subject: Re: [master][PATCH v2] meta-arago: migrate to the new layer config format
Date: Fri, 4 Dec 2026 12:55:50 -0600
Message-ID: <20261204185550.2968686-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261204184008.13349-1-denis@denix.org>
References: <20261204184008.13349-1-denis@denix.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001658:EE_|PH3PPFAE1A1621A:EE_
X-MS-Office365-Filtering-Correlation-Id: 5110b791-8137-4e7d-c0a7-08df52384a35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|36860700016|82310400026|22082099003|56012099006|10067099003|261026135527099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261009223027099003|18002099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: N784zwixpIp8wZDDSotnFGh/iCS+v6qxk+nV1RWd/Etm10NGnCkPrZhHYZRbljtNCsXONxGLgJz9QNQ7MIRkFXDb7nGT96X/FltAwiXqo8Ghl+Lx/uvaehVHAeNJMNQAGHfNzt4ewSVIPi09sKbrdAxWJFk920oUq1Y09qU0YB+43dzdtJ0cIgcHtq/jokIgLm5eGddDiUVqabpFnNNCbA8X0yQiFRJu9qfs7RbjpyTs3wWETUtrFgsdLpeVwbX1cGg5agvuWVBvhM/3hAmIIQroDVVOhYrgJiblacm1OoSDt41t/xIoaCUaUA/2mIa3Pd5ZgseSALDSFpgGxyRVBSRibUo5xeaauyCP1qE4DJNm5QeUXXPa8KQwYSORoQ01db8AtExa/C0QRCp56l0omVlyaEg0x5x/drVMhg6u5GtdeGF2SBzChbBkqmrCPpKnATXjcMhAxmuREOkc9X/yP+nD4WJR9x0dX1LrL+X+HCNj/ni4sQS0Y+M3+76vWHKWCavy/ESvntiwKeqAVa0I0nPCI2MlCIvmgIZk7vE+//PXJLdcFnyvb26NFCpPXVRb9m+Rel9wWDLaUWWUGqj8OPaKFmyVcrlQL7tRqXJVhxOwp6lPawFvf9ppLd/tvus6RHTwBZn/NHJz8DtlGRpZ+A==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(36860700016)(82310400026)(22082099003)(56012099006)(10067099003)(261026135527099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003)(18002099003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: s/xecUr3TlK+/i1We3NbsOHC0+F1N1f1SWTpB0l4IIU78L4VKo8zRloR4anxZPqGPG/lFcTREOYNfJE7V6UQcBUQS6kI57PxYHt24gxHI4udRvypA3CUl1Pk8sLVvMTx0s00+hEugKYJX+mIE/u8J1enIaRlu2glcA9r+edvbfYE1l95axAeRNAuoGUP8nhEP9H6VV8tAaPu7quL/S96e3a9s9ooAdCP4P3+9Ypnnppx4cO33D2SVN/qBqXYHBeo9uwCxxVkgjWVimaGjynoq54PzeVqmAAoB6/JiBjjswVlFGke/w/LstCXx7iWE/ng5ejz6CB/aQNd8muLN5eItjudCotY/EUjQVkaghaWmPRduZ+M99xxjvxJPpHcnq5+Ih6cDh+CoiwunlFTSoeFEbfkFdXEwy5j7jwZWy2XTbgVQBEQDihUeheSOqeGrUtx
X-Exchange-RoutingPolicyChecked: dEB+QDqVT7RG97pWm5RXc9yD6EYV57qNJfKy6ZqujE847YValc00VutX4FagCnUKuvgEZ4Jx6kh9pW9076WW96FbDMoEcmpB87ZPoi6Y9bPrrAYmtPSEML0RVRAoSUVgmyTae3/h0tQcx9ELwPSr0wIdjbQzT0n9zI0FK1wh9feLlsxA6/V0+nBpq/86wAA1WfMca7JFd4ZbzJY4HL43nGqsYuYMQe6XBuWnBxm1+urGGuXMVWiIrP2aS/1TW8v9Kk5WpJaGJMTz5POyIbgrldZfRZ/aL7eflDUQLre73+VbzNHz6eaX8YeJL9q6REnawW1J62MliQ8fHxcOuT2eDA==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:56:22.5249
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5110b791-8137-4e7d-c0a7-08df52384a35
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001658.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPFAE1A1621A
X-Proofpoint-GUID: 8OGZSwCuakodYIWAgYYBCANlvbcsmuLK
X-Authority-Analysis: v=2.4 cv=NvxE4MdJ c=1 sm=1 tr=0 ts=6b130cda cx=c_pps
 a=MCVANC9+7Y5oazsiooDUXw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=iGHA9ds3AAAA:8 a=0gcC27t9AAAA:8 a=k-42gJp3AAAA:8
 a=sozttTNsAAAA:8 a=USpkkhP5lkLhEoEMmAsA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=f5sM90hAhNS9OGT-JDKn:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-ORIG-GUID: 8OGZSwCuakodYIWAgYYBCANlvbcsmuLK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3NSBTYWx0ZWRfX3MPoKEPCIFRm
 cbRa+0Y0UWEgpmJBy2b5+p53G0mVIcM+V1OyzJwrVG/d3Lda5yReBOIAJiwv9NH/tRJa6VWPmAk
 2mHWBovRvxAZgXWNZWfaRXsHbOeenYyMrnzb01OO/qKUPO9kP1GWnPaNXttGfSWoauy3grcibrh
 /hiCtqeoFeKiTRLVEze6sayNmGE3K3ySRWvpMRi5kBVeOjLwELLM9n7EfeTYDQ8QdwgYl+l4OKz
 0sVBfp9swy9oQcWpHKIo4Wv3KE/Yy+TW8Ryz11Y/Um9yGcSASoSKm5xhxrwI/9DLAsbCvEHWlYn
 jc9qy37PgiGfQ/cTwnE0oB/iztcQ6csebSCh7LmgZGrTQKSTa3MQBetdEbZMKPaPaY6zcCBQWhm
 YAtlD4ChObtueSRvQ3ATHxI7SEDZSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3NSBTYWx0ZWRfX09sRuP2XVT/y
 Nv2mf+B/lEP/Zk9626+zK3FI2ll+FqKd8bTPRhA3TNvh/JxwsLgj8mhF9LrowQO1oh11+lEQN4o
 DjxgYferau8qqwQ7as8tIIUaCxcJqzE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 suspectscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2612040075
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Fri, 04 Dec 2026 18:56:39 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17788
Content-Type: text/plain; charset="utf-8"

meta-arago / na / 20261204184008.13349-1-denis

PRC Results: FAIL

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [master][PATCH v2] meta-arago: migrate to the new layer config format
    WARN: Revised patch missing a comment. (REVISION-1)
        patch
    
    WARN: Missing Signed-off-by by sender in commit message. (SIGNED-OFF-BY-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: FAIL
=========================================================
master
=====================
Summary:
- Patch Series: [master][PATCH v2] meta-arago: migrate to the new layer config format
- Submitter: From: Denys Dmytriyenko <denis@denix.org>
From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
- Date: Date: Fri,  4 Dec 2026 13:40:08 -0500
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 43b63cbb609a73e820ae87958ae48b9243461bee

Applied to:
- Repository: lcpd-prc-meta-arago
- Base Branch: master
- Commit Author: Andrew Davis <afd@ti.com>
- Commit Subject: wayland-protocols: Do not add wayland-drm protocol
- Commit SHA: e9590d8729ba5982bd2f9da36d56c1a52ce5ef21

Patches
----------------------------------------
FAIL - [master][PATCH v2] meta-arago: migrate to the new layer config format
    error: patch failed: meta-arago-distro/conf/layer.conf:1
    error: meta-arago-distro/conf/layer.conf: patch does not apply
    Applying: meta-arago: migrate to the new layer config format
    Patch failed at 0001 meta-arago: migrate to the new layer config format



