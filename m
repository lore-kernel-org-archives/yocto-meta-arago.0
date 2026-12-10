Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.23050.1796916138515884388
 for <meta-arago@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 07:22:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=h4Z2ZWbr;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=in43+8Va;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAB8FxN3142145;
	Thu, 10 Dec 2026 09:22:16 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=QWnCp8MkIZ6BeY3khvWXzTdbNTiUCd44VGXG9Svd3
	BU=; b=h4Z2ZWbr/BdpzJTyTnae7k1ne99siAGa9vckDq+Ob4+569HzDTOK70iwn
	AyMA6h+6/wTWwAht6EFvO7VYnCB2/I7PYRJEYUF4yqDtn651MyfrjzY17L60D+yB
	FL/sToUmHrgXWuzIm7eWab0fM6L4B6z614FBqDMEto9wUJ4Tjae/l/qYlgjH+gVb
	AbzV4rltQKpDzCRJr/UBKmYrlEKRy9l0xw0cXToE2wB1LW1b7h9rUjaynaeWdQhS
	D/ymtvRvM7IM7jrrJkVLLzFOefadJiRoLmvAG+3+EYjehVMYaUefTTdNyBmErKZ6
	SH/fZ7aSQbylrj4M/N8tUI9TkZJCw==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011049.outbound.protection.outlook.com [52.101.52.49])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jfkrdurcn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 09:22:16 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sTLLMZK7fPA7p+Ym6fS5VB8nK+O6aZ+FTEbjMEB3JvCOIiq6u4I4/PXMVvFRUXPNkTL7Gzpec9Wm5RCtYddWOYmRuO270oChvAtWcREhD6mIDxeH6HE9dtCErhjj6X1fIANCj7LzEnveozO0mcTDMj9R7pL7RxSHDRySIm4MsKHz+24buAzBEqs4OmT0FCv57zFHMECjlcDhaJsruLq6OQXtDiryCKeXwSn9twPsXwhOdToqGi+LxQqxjVPGP06XB2YeXJmQwk1x4rfjAqqRnLW7FQpI7+kOmuPIJA0ZJmnAJZpwH3OfRD7+qU2d/AjYTlnB5d4sPF/EC33LE91Biw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QWnCp8MkIZ6BeY3khvWXzTdbNTiUCd44VGXG9Svd3BU=;
 b=vSAo0vGchYF2H6RmERmd5yO3D7UEKLbEBJ8LofNUdVuxtrmDKYFN0y9Qn7g6C2UEffzvhhFjhUlYCrv3+C9Nt+tQNGOJYGtB8W7n4+3IA3knhhcOvdWTx1pFH0l1pq4O9w7l2VVDQASb8ci4yfXdzBfs5NgUO14SNXr9a21rflu5d9aVfuweEVjNIqLLcUedzBJzT0BkjJGOG0spiwnPOeCDHde4g2ilMjPoLXaEOqWE/YxAf3AaK4MBjw4XfR0PxnMEU4k1rUHH+KqeLXGQbNUbV0GyYFE5N3SLwaojNWkGMCtU6bal1Xei2gv8HxTaUdvccKw7UibzL6laosp/2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QWnCp8MkIZ6BeY3khvWXzTdbNTiUCd44VGXG9Svd3BU=;
 b=in43+8VaV9w4nQxzK6n0YE7l5uc4sxCxHDDJE5Deap/2g2ObnM0bIG80qq41TqvkzxhKyrU7J0z2NNXq0Nu0iC5wqzS5rJQ2fm0V0XIuO+plvgf6D/NjaEPm7iw403/6IQ5fPohz9XwvGIw7CbCd91mOQAawUF7zIE6mZiONA8Xi7JbCOM73qeoDU6G4CoIRCXLAsgvhxaCNHcKXmxCNiOtUhugiJs/sFXEJWWctmqfq7/IkiO1nJWgyb83E5WnC0YVg+4vcYqm8OCaezvReX03IFLkQtRai0RcYPPtwgYhAevncQX4VO1sin33Tw7WNf/YtxbvfdWsAyYFQzGq35A==
Received: from BN9PR03CA0608.namprd03.prod.outlook.com (2603:10b6:408:106::13)
 by IA3PR10MB8467.namprd10.prod.outlook.com (2603:10b6:208:582::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 10 Dec
 2026 15:22:12 +0000
Received: from LV8PEPF0000006B.namprd03.prod.outlook.com
 (2603:10b6:408:106:cafe::6b) by BN9PR03CA0608.outlook.office365.com
 (2603:10b6:408:106::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 15:22:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 LV8PEPF0000006B.mail.protection.outlook.com (10.167.248.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 15:22:12 +0000
Received: from DLEE202.ent.ti.com (157.170.170.77) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 09:21:27 -0600
Received: from DLEE206.ent.ti.com (157.170.170.90) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 09:21:27 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 10 Dec 2026 09:21:27 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BAFLRKQ452105;
	Thu, 10 Dec 2026 09:21:27 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id B3CE39A9C3; Thu, 10 Dec 2026 09:21:26 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
Subject: Re: [meta-arago][master][PATCH] check_yocto_rules: Adjust to new layer changes
Date: Thu, 10 Dec 2026 09:21:26 -0600
Message-ID: <20261210152126.4063450-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261210151637.4144871-1-reatmon@ti.com>
References: <20261210151637.4144871-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8PEPF0000006B:EE_|IA3PR10MB8467:EE_
X-MS-Office365-Filtering-Correlation-Id: 27cf314c-4967-4cb7-8fdb-08df56d15d73
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|261009223027099003|18002099003|10067099003|22082099003|261026140227099003|261022105027099003|261028144727099003|56012099006;
X-Microsoft-Antispam-Message-Info: OFOZqBqKbVjR1ZZoOSRBsX8iqZsCPsDCX+oYrqYNgRL+8kfgnRxQNZl0+NGORsnbdaJPvVgGC40CgFStoZywUpxlmSXANf79n1MBaOGcoxgl+IkMH3/QLLOygpKiQvvLb646hvzzBPqwEDEfueeX5InxLe+pndrCdpQW2y7/kf1zX5noKllc39ZnzUck+BzCmPbGv01K9k33Drso+IPaxLkHUug0JgqcNmnj0f+1lO0JLlra8MrFC3vHvVNCk9/qRdekFWlPnXszLnMKqxznKKatBzQP3XCGbbM2SP0apZVVCQWpakQFYKA1sQvfBbE7GFhtSiPpQgihSk/vWKd9L3G+5Lt25vJuZF8JEn3QwsVV2+Hf4iLnQJ3RSv399F6nPYtJ4ZAVjsFrcNLuBIAMoRx/5m7H4SAZgsr7gALZqyg67F/vZEvGhjxbQ97Ota3PU2nFhkN/BOBSq9zoc8AOuH1cp99aHwHgh7RONMPovUFA2sp0A9QZz/FFGjWIxaHbKjqKyZUuJjqVE9D6herW16nqGtPy6TadDM2R8eOturQvij/3WtBips3i8TxwTtgf2R3SdIVUEeo6DrCZEPxCUFxWbHeAjsMYr9PQh5jKfSA5/0F3KKmnOtljg7a+n/HfmY7wIV95HOiS7GRfyG+XP0P7SuOaQ+njwKhA7l7BIKoxo9Y6H836bzRFkncgj/yUegXCGoYuHFihlXuMnMxZwQ==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(261009223027099003)(18002099003)(10067099003)(22082099003)(261026140227099003)(261022105027099003)(261028144727099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: E5oaZMyLdlY3WGUTTEW/98dfU15oRHzNaUs73aPbs54K49pcU2KeYvYzoXyGOxzdSoyG2ifzgcsX/3ME64p3QJV33YcWNIUC4kdWvk2Uab5c3bpSRXgHNpa7EKsbxvHBOlaKSz+ahMlh4hsMrDv6b62Oee88rTds98gQpYKZk34f4AzHUtIOr5ZCIb6MqDewr7nC288zjS8MJl5ONOBVnXUAKxyuk5G8LtiThw+Icbl5Zs8fTJ603diMTsIucaGotGI+BblSbEYGIXuFJXPuONmVHG0BBk9aeuPf99gx4i2qs8rO1K57SD5bmj+ZaQkfmbbV3Io6TR4mQnfyyfrZrxakACRDg3MOOInXnIAUZw4jjYyKRSVHBj2sEC36WTDQN/BrslTd9MURHTeLi9pTVm7LcyahFyb4mDBXkl/Xrt7TbO0UtF6XU5SqeQXanOFh
X-Exchange-RoutingPolicyChecked: D4OBV7C7zyV4x6CXtQxV8W9NBIyJBzj84hp6w+sKK38FH2ZLI3BMtm5HOfNpacdHcPbOToePn3f6F9zugpIIKfsn7qgqRWRLymGmVkEIsRMfbramDgQLcgRpJaEuNdHGbvd3uEVtbhuDfezSKPJog5If7hTVgDx1cEOitLmY637Y0E6aWlQIfAcaSNdHr+cCp2nzCQ12Xb8er+EH297QfgwEzk9TIttWRucoUiQsorgPtqfGIxSYRJ5BxHBrfKDg7AL9OzUtN3Yqaa8onhS1xyG/2EuH/ADpS1NnvZJ9ZF0CwaFQMPJG5ui3W7eiTim3fgnOtakqGXZmX3kai/7lfQ==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 15:22:12.4658
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 27cf314c-4967-4cb7-8fdb-08df56d15d73
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: LV8PEPF0000006B.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB8467
X-Proofpoint-ORIG-GUID: QYsRRksnuZUrSlugsUc6ZvmxCng4b-Z5
X-Authority-Analysis: v=2.4 cv=acz0Dhot c=1 sm=1 tr=0 ts=6b1ac3a8 cx=c_pps
 a=23BBZRleo/1KOgyGqX6yRw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=vwngPbH611gxItpKw0gA:9
X-Proofpoint-GUID: QYsRRksnuZUrSlugsUc6ZvmxCng4b-Z5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX07OR0FRuiny/
 J22f6lKUMYPzAWsRgL3v/JmirebRDbZMBWDUGf64J/gixLrDDFHdDOF56O9Vf5+ftui8BSbZ5jk
 Cv7Xtf8+Cv5AEpXGNvMYk1dw5SXghx68YXDAvNs/DLY8LiLhE1Dc6ThyRGD3V0hd0NP1Y4C/dQK
 pKou3XlWtKZifFdPR8MR4BfQ09ckWfjsGofXs2Tln1rJ+yhblzlEBtGMTNsOMTLj9vsKJGVr8g7
 7ajQoKiTtxuDuwFMRie3T3HbAtZVQEig4Dnc/4FuWT9Q77H/M9N24/zNEexrTALXUiLxVzmK6Mv
 jwhhvklWY5D+xODd1fqin4+nOcEdoEGrrETfFv+kSYI83p7iDuADLYs9zxkye7c8QBNzTlNlBH+
 QWv6PEdt27ENuEyFB8W6/hBIFCuGlw5LHL7t5qYQ5SQjtdnaOdRQ1PggbNaK2T+sC9ReqUe7g0x
 9kFxAJLCZdH9qoUZe2g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfXwkbdqE1fA3pX
 NH24Z7bmfgVrJZsrU0MKFO2UXkoZZOlMNhGUXgMZEF23TYOZvzt4g+O+/EyLG0K/Ye+Hd+8knM4
 8BkX6AE+oxJHcaSRF7TwvpvEBbt5/70=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 suspectscore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Thu, 10 Dec 2026 15:22:20 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17795
Content-Type: text/plain; charset="utf-8"

meta-arago / na / 20261210151637.4144871-1-reatmon

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
All patches passed



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [meta-arago][master][PATCH] check_yocto_rules: Adjust to new layer changes
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Thu, 10 Dec 2026 09:16:37 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: afc5f338c1eb61c5b809bb3e19c55aa780bafc18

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



