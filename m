Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.102964.1797349628248670708
 for <meta-arago@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 07:47:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=n+kOacg4;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=ZU8yAxWy;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFFgFtJ1078890;
	Tue, 15 Dec 2026 09:47:05 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=gtnGemu6RWeKI7i6mfEBxvlNjm+46S+lsH47rwx01
	wA=; b=n+kOacg4LFmorEzU6hfoINBykdDGuMYbsb0JSPiPZH0q+89fssFxzUYDE
	nxNZozDB4DYKVvmFv3lO2D5JUCP82LJMppQE+51p9epFQG8pc9wrA7MPJX3Mrs9s
	Kw9QS9kTQ4fZ/MhqkqCnGJGz3XWBL+UIXN4v12r+AKpotknV2EjnQ+mIT1mUoFca
	TGHf0fVM1TjjaNNmqC1VnKxpDTaF81SBaf4rkb4Uv+KGZuUZhrIRRjgvC8RzdVb5
	NTVkd2WJs0BSEGHIhCTS+yZl8v2Zf5dx2rZ4FSqjH4MYNkbNtdblfzx/T4ibD97u
	xPDDPrhaD+WTBINfuDJXCMEDoto9Q==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012001.outbound.protection.outlook.com [52.101.48.1])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jjyr7u1sf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 09:47:05 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AbTk4rNZp4s72GFfSmkPWW3zIk1QcXXQ2llr8euT8URF1AxnHXtha7lo+15laPVxw/X13hQJqIW6q5q5Kfhvym0gZ/SHHC3fliimAKac4+Vh9fB+Sut9hK/EjgBd7q1Bt1QHe1ExesdMM4E2IBWaIiL9i5qImsEJkTIdto+70F2OPe9+jzbuYLLKDZ1gIk22p14j4gDiLTtn04VGNC908Tn0KMvImEJZSR2TES90qZ6P6fJOLEKgs3JACBFZ0tJzqLcJm/xSxqPlU1HU2s/vcU0GN3SqQq/Rv0UsM1Jq0klFyJtGaCGU4yLWW8qbc9n++42DYpHoiPZv7weFf9xzkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gtnGemu6RWeKI7i6mfEBxvlNjm+46S+lsH47rwx01wA=;
 b=dbISpm3rszCt5cXsRtNOHYRdGz/XbsVPgkAtKRuS6WAYKVBV/RcU/ZGu8fGkj2S34BZd1wZF9+BT9984w1gl7wFdTfnKVejubnpiyhxmUNTsUwDKU5AApE4FGVaEsDS5Idtg0sfi6pKiy2VYV2bFP24S3dmRNiGY67BybkMR0ozHZtzcLn709p7Q2RbUvoJMrMAN2paCXH4CI3D4n3t+DbIJEQo/yVDxAewHXEX4Ig5CnkN1Ve7RypskMqDiqasEK82oAt8ciAvmNdhxNuGHrJyLaSayWyc9T+pVqKKioVMn0D3symQcm0M9hupVPqkf1U3mCMMuRM9ZvZG+CA8kPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gtnGemu6RWeKI7i6mfEBxvlNjm+46S+lsH47rwx01wA=;
 b=ZU8yAxWysB30kW5lSv7tYsfU2iFRyoZZXfJkAr49UOxVwUOivg5Xf1N9u7WeOgp2KfGXOhrz8naOGOLISNk0mePu7qfOXuY+VbUUX/Swmu0ugO+5GwKxEecATiXCtOBWzS4X5xR3gDKnt0+/D5mZGso8ZrsszZ/aC2wbZEpE/o3PAEECkDFgyST9Vtp6bD72Pccwscd3+SyjQy5eMhq00BYw1yauSOc9J2LZgRgGc2Q82ZVrmDSX7TEuUqMMA0mG16VLhd86ph2g0lkTzinkKnI7Mvi4PAk5dVjneoCJ8auzoYKASs9Sh30jUKxhgb1P93n4TXx8v53zVm+EIVL4BQ==
Received: from CH2PR14CA0029.namprd14.prod.outlook.com (2603:10b6:610:60::39)
 by IA0PR10MB6842.namprd10.prod.outlook.com (2603:10b6:208:436::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 15:46:59 +0000
Received: from CH1PEPF0005BD60.namprd02.prod.outlook.com
 (2603:10b6:610:60:cafe::97) by CH2PR14CA0029.outlook.office365.com
 (2603:10b6:610:60::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 15:46:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CH1PEPF0005BD60.mail.protection.outlook.com (10.167.244.249) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 15:46:58 +0000
Received: from DLEE213.ent.ti.com (157.170.170.116) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 09:46:29 -0600
Received: from DLEE202.ent.ti.com (157.170.170.77) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 09:46:29 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 09:46:29 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFFkTX92653651;
	Tue, 15 Dec 2026 09:46:29 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id D07029ADAD; Tue, 15 Dec 2026 09:46:28 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Denys Dmytriyenko <denis@denix.org>
CC: <meta-arago@lists.yoctoproject.org>,
        "Denys Dmytriyenko (TI)"
	<denys@konsulko.com>
Subject: Re: [master][PATCH] arago.conf: remove outdated TI_MIRROR
Date: Tue, 15 Dec 2026 09:46:28 -0600
Message-ID: <20261215154628.3351437-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261215153943.1609012-1-denis@denix.org>
References: <20261215153943.1609012-1-denis@denix.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD60:EE_|IA0PR10MB6842:EE_
X-MS-Office365-Filtering-Correlation-Id: 06187e42-6956-4692-e83b-08df5ac2a781
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|56012099006|261009223027099003|18002099003|22082099003|261028144727099003|261026140227099003|261026135527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: QNmGE3SmTH3C1wZOwaxmCldDh974/7aalAqdFmZje6zXIHKjORCPsrrtvTk+LVFaYG4Q3gcnPo9YxJWc1GtDSn21syuWQw/4Qflu1jKGhhq4PTTlVhhFjrxkRWTM5NrY7Y55AJtzlfDRZad5E0DZGATHg8zk40Sa55NNIBs1yJxdbFlx9+k/Va3pWONEIWclT0qLXPsWuW+Wg+iaI1ROR4OYoPS5WO+qGi3bMImHU4TdfB5+turXD/0XaLePpeSCtD17TFaSqqnD72kJy3C4ey8bTIt4rFh+wqK6tiZrGZqvu0Ld4XbK3o1lvd6SDfalwpg84ZRmkl23IJUTw40rKXYd+kE5HkTgD8SDiIFJoFIZ2zY7ML1/lfpw34hGCGIfKflAbPqR4fijzTTZFTRQHhbfkECwxLOQJdvQSMd4ZjqaJWxbvsUZhY9bq4g1S3CTZ0scMxLXpyvuX+e65LFyxpJNjixf1GusKIc9SwnZWY3nrYMzECHHmi7g9BPg7JWZ5IzBZDwuZpMsken/TPWWSl1+cD4T6exy41bizYZ9tEqlbR2kVzeic6bMKD4fm4p3FCU7hVl7c873R7HqhCUs8ecU1hL9lBTkqZg746MYePwMvbET6S/FdqLBnu68L/q3UbzD6w+rtqh8GXL5BvGABQ==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(56012099006)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261026135527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jWQ2eP8KoE11YigCl0KH6SIFA6VV+qtogBwKcFl1c3qjNE+I9u2WSKC3LUK//wrhlVgh75K05neSst9lYeTXqQiFOi75TFcXNQ7exlHsDxUTSLJIYFnQQMS5opcDFgKRBMKdlfCcvj8sVy0+zkC6KkIAaMVJ0Eo7OO3vxyHM+gnWRzonFjoA4jcfH8o1aVc/Es2wKkGj7lcIumtKRnJ/5p7f4srPHPUrgs1dxXLXptPucdAF19xJBLha2geQ4N/tbtodJyR3uU/a5CwxMv4bYn759FJRLtTRKo8l0/iidPLqxJ0heSESU/Hrpem5kN4ltZzSXgV0xdxmktXiRwUT2Srmaw8cYEwzQQy7O1is6zkL4bcuMx4jbn3AYs5IS8blXjbEc1oAtCNoZUROH3YLm1QKS0LejRzYOOZbgo71ZNC9XPcVPkLuQ1vE1PJn+kz8
X-Exchange-RoutingPolicyChecked: TvGgb75fb7JniF/KVnKA3Usb9hu7Q4FKmDBbcUIfY5707Lz8rC+Xdut5j1yaLhmHrP5KIdeJxEtD44f7ipXBUv4oH3AzBt2o6+dMv+Wi+fAeNRYnvqin4tT6NvbzzO2SWxy65/Lvk4PdoCC99r/4mJ8a6aAz9iMjPbT2nkKZkLjS9VHeh5fBg8ukf30QmEpo4mz521zj5+XGejbTygIj80Y7Cf7SKUk3GIHFof5wtWIiYxNb4CLY7YlHfe/l7KO6Rv3h9Fo2I/1mwrhFEUueapOScmHYtHfyU74494eK0snJ8aGJmRWX882SfaqKwBEcGZkfxJP2/0d3Zfp320wsAg==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 15:46:58.9490
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 06187e42-6956-4692-e83b-08df5ac2a781
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH1PEPF0005BD60.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR10MB6842
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfXwvF23ZkXqi/+
 KIZ+7n9k+EqfZBe1ViegwhcawQLG1QePIe7a8y5umj/PY/N5Qdlwn3RFbG4ikXtwsSGdexbgCEO
 69TAnHJIg2h40xLjfkJdiep7NaFUTWPQn7ZnD93Nkl0v/BAJqNrfkPRoEScnOmyfbvOt9gwTzhG
 oN6l9ayYoVM/tbqAbgZzTfkIkhJ8IdkS5CZTMunA9U+0xAz81zsz1ZE9q4rfl+5J6sOKU7ySe+J
 clSRkbWeEGgvZQcz+ngYzUn57ybQvNSkO2ImjR55mR5c9jukaQcXYAOnNiSz6wrChmmTth/cspq
 mMFuEkWd7rSyPkw98Sq1ACa23uNCC7Ap1TQJ/bMykRSvbytDJpwiZmt6f71JJqa4TAEygBlkArb
 Awj6VGbRYXhm8gFuoDVfLdofoC+8mweRSC/ZEiOGahGMhAsdrr7q9A3SsRW9DsQ/PxrecoNrhYs
 qO85paOiBdxxtyDRpVQ==
X-Authority-Analysis: v=2.4 cv=ZKNCCn7b c=1 sm=1 tr=0 ts=6b2160f9 cx=c_pps
 a=qHyJGWWDR7+eWeZXJqH6eg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=iGHA9ds3AAAA:8 a=0gcC27t9AAAA:8 a=k-42gJp3AAAA:8
 a=sozttTNsAAAA:8 a=OWenVt4jvOmHeB1ydxgA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=f5sM90hAhNS9OGT-JDKn:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-GUID: HDqhTSOr4duLaims-76Bf1f56mBCSxHf
X-Proofpoint-ORIG-GUID: HDqhTSOr4duLaims-76Bf1f56mBCSxHf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MiBTYWx0ZWRfXz3MmpB+0Ayy1
 wHuAPU1b+4AHOEYS3vFbx04vegD8xBIlld/hmithc2Xwmi0q9Na1aQ+/JdCsWXVBFkV+MhfanTp
 K1UKRovzGHLtKgnF8gMj3uPS80CGlG8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 priorityscore=1501 phishscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150062
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Tue, 15 Dec 2026 15:47:13 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17801
Content-Type: text/plain; charset="utf-8"

meta-arago / na / 20261215153943.1609012-1-denis

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [master][PATCH] arago.conf: remove outdated TI_MIRROR
    WARN: Missing Signed-off-by by sender in commit message. (SIGNED-OFF-BY-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [master][PATCH] arago.conf: remove outdated TI_MIRROR
- Submitter: From: Denys Dmytriyenko <denis@denix.org>
From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
- Date: Date: Tue, 15 Dec 2026 10:39:43 -0500
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 16a7e981d707ab03f2c58da9388fee7b51cc7266

Applied to:
- Repository: lcpd-prc-meta-arago
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: check_yocto_rules: Adjust to new layer changes
- Commit SHA: 219b2eb0dde1bf1519c5bcb72321df531ab64c6e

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



