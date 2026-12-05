Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.206.1796492157397823094
 for <meta-arago@lists.yoctoproject.org>;
 Sat, 05 Dec 2026 09:35:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=J7JB3Uoq;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=QasWQdet;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5GoLUD3119719;
	Sat, 5 Dec 2026 11:35:54 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=WhiB6l9s71Y3cIcjaAf/OALFpcuxJMCCV4qdJ4HYq
	R0=; b=J7JB3Uoq4VgIuMxQhxtrRX/tAxKy7B26uIOjtHznQ9EnveCiujw0M2CsE
	pBzexexhgWG3+aWVn4MFkbss1SjdQZnywBSCljNx2+zmZFz6dBbOzPjyXPryq/AF
	v0VjfP+1DMV5945cy5qA1tcosPyTCRETiDQPIy/5YgEi3+K6RwZIEKssyLt6bRcx
	UVC5aXhTebQQepdlV7PrihcQwPm04j3IovE1n94gqfZx7eXCI6hh8JpycCnDPfAI
	x5kdtwcqK7rwFYztPJAjEHZcqWJeS5OD0zlrHjJawIZ/AULxNerLIjxfa+HMRv86
	5EkOWrjxQ/AAaZH2lzVi2fSX9Z2ug==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013057.outbound.protection.outlook.com [40.107.201.57])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jcbmxht33-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 05 Dec 2026 11:35:54 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yiiPZiGzzVsZpUrv6V0PgGoealAFxdjphfF8kDyXxSfmHiQOpkz6Rhs51WXkwk3XFJNVDbzRllSP3HV+iGg6JTFAPbndrRHn52g84BGgzSKJC5hcOIh1vQUXnlKOF3ldfefbtAI5MuZRMNAx+g0jDKJ5DDXM3L1044a/HTRtsZCA3jXa7T03GyHjrDxuKMlO8u/ichCpUufVy+X/0JPis9Nl8J1pXVapc9WAM604oNpbskkvUQqsACXYlT7cTqV5FjMnaJVgWILifYOF8s5DD5AV7f4sOBXUKeCqloo6hg5T0QWz/TAtP+GXXwcJnRsWCaIsS7KRLMYoo090dUytmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WhiB6l9s71Y3cIcjaAf/OALFpcuxJMCCV4qdJ4HYqR0=;
 b=GPpO7Frv3PhILPVyALuol8b865b1ZYNwboODA/0fIWxuimJdHGOmUqrkcuaraAsTvxJkoynElYuowxc/5owN7Z5U8fyZ3/O2S7KYyV7m9z4kLXnr0yeeY+L/YTO+xb9b/+YdiEOdctRtmTYcut9KWlDSclQt3It9acZ58eQGvoLqWupwQoIv45IheKpMdSzh/WdUk3XdNWRExLkjkG3P3GMvQFwkoA+AbvFJVEerNogSFcgbcP3DPUcK+aNUhc9Kq9FCoiyNzxdcO9aaKQES3aL+A5byjxDI0zRBxPXudqo9L0x/GwqEnSWuJRRJiIoNqvMnQRtDbwFZ+xcWfWRyLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WhiB6l9s71Y3cIcjaAf/OALFpcuxJMCCV4qdJ4HYqR0=;
 b=QasWQdetzFXcqFl9zBqBQza+Zbjgl7ZCiKryebGwAy5qRRWDPcmlh8uIyF31BjXlcqO7EKc0Z0zW9NxxR9uaIzvP2Um53RUgxdGjcb/ys2Or4oBbQEibkjY3S7Ti6je+WwZYidJd0bwAmfLFbkV74XumC3llp+yYpEjkUNj74rbe6Y1esTMCLso1wZXWopkod+NNrypkUMPRtvGN5lXHG/aUQWLpy1Ge8mqE5LiDuq1x1r1/h8M7goUM8seKungQoOwZW2MGUgKVOQmpIF7RH8WpsPKEZVUTjEUifUiPnbMlFA1P3OeXqetoJZ83OTG4OMRMUO+HzvVlu0xtXB9znA==
Received: from BN0PR03CA0043.namprd03.prod.outlook.com (2603:10b6:408:e7::18)
 by LV8PR10MB7821.namprd10.prod.outlook.com (2603:10b6:408:1e6::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 17:35:50 +0000
Received: from BL2PEPF000352D8.namprd02.prod.outlook.com
 (2603:10b6:408:e7:cafe::5b) by BN0PR03CA0043.outlook.office365.com
 (2603:10b6:408:e7::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Sat, 5
 Dec 2026 17:35:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BL2PEPF000352D8.mail.protection.outlook.com (10.167.254.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sat, 5 Dec 2026 17:35:49 +0000
Received: from DLEE210.ent.ti.com (157.170.170.112) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 5 Dec
 2026 11:35:38 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 5 Dec
 2026 11:35:38 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sat, 5 Dec 2026 11:35:38 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B5HZcTb2921395;
	Sat, 5 Dec 2026 11:35:38 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 68F249A9C3; Sat,  5 Dec 2026 11:35:37 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Denys Dmytriyenko <denis@denix.org>
CC: <meta-arago@lists.yoctoproject.org>,
        "Denys Dmytriyenko (TI)"
	<denys@konsulko.com>
Subject: Re: [master][PATCH] meta-arago: also update dynamic layers
Date: Sat, 5 Dec 2026 11:35:37 -0600
Message-ID: <20261205173537.706872-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261205173413.2485-1-denis@denix.org>
References: <20261205173413.2485-1-denis@denix.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D8:EE_|LV8PR10MB7821:EE_
X-MS-Office365-Filtering-Correlation-Id: a4e36a52-a623-44c8-6556-08df52f6341b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|36860700016|82310400026|22082099003|18002099003|56012099006|261009223027099003|261102123227099003|261022075727099003|261022105027099003|261022115727099003|261021121427099003|261028144727099003|261026121527099003|261026135527099003|261026140227099003|10067099003|13003099007;
X-Microsoft-Antispam-Message-Info: slUmMCdxryBppoK/QKwwi/kSwCC3OaLikOgnxVIDS6eDuJCZt0Q1vOjtRa73n7CaeR0koCRBZpMlzdQKdt4ZHJSn5OAUPM4amJhQqdCsMVDYF7iZmvS29BUgAcgtjr8DPIh2YwuqD/T/gDWY9QFInqwGhywdL5kDMoNIaygFsO27tMJ4ietCjNiLggdvwfi5T9CmNYVaEqnQ//oCrdX3GWzIw00ChcKW1y5YoEIfyxA7Pbm7FV0jPh2gURke/XmfeaW/MRLah0qPXJeuWyRsf5HRe8dKRXORKRQkUsxVR58XKGQcagMgJqivy8XL7TBphJaPGHRO7yY6q8uOIE3oJJNJqX5YxxHootNkbQrrnrnhjib/xSJfA1e5pSYBrWD7KAakXsBZxbBhPF0C8i+EDaloi0q1JcZErYyl3ieVJ5KMxJTpLt2wf/5ptGGEa233BPgPvZatFdYVkde1CCIPdZ3RdmvqOMYlLHwGgFk+ZzBS+kjtgCq4q1G6WFPCyEGm1m/oZtMjkwZj+9t8bUWfNfTxeYOZUNLHnCk0k6GcWfbsEkhF9QdJ++VXUy4pk4fJ3A5o4U8uWjijE6mTDARHaJACPSKPSgnWyQRQQjAJrUVD5R3iQFcmPuqvsdp9/7Np1QVxABl/1Zojm24PihsFrA==
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(36860700016)(82310400026)(22082099003)(18002099003)(56012099006)(261009223027099003)(261102123227099003)(261022075727099003)(261022105027099003)(261022115727099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026135527099003)(261026140227099003)(10067099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: w4eszdGEqyxGwcxX4I1iAzWvjilkbHWQ5eruR/spxa2rVrQhzcv3eKNGfS47K2jun6F3SufdIhqqh0OBgXU+4/fyPZMSnrGqvab03MfdjYegexMYQq9ElihbAHjad/UFwmJbB5HG73sz3z7gq8DzmGD6H232YQf7hw2tnkq+aLyyRYJhYUX5H0GmbhOMWRU8oPAS0AQzE4nFPXaW6+6synSJmT86AlSOarX3OUNcMOS2/84gu79/xCF04qelNMb8xGEBwUQFCOf8yisainc31wN3X7d3lKRb+XirQH2/hOun2yXBO3gWucRKeapCEA6dZ0RcLv1rDZP5Q+UO7Jixr1FHkVVk0bwHsWyCejbUgMZ9SLvArixee7KJch2llR0/u26PrNpZtC/q20zFqcuySfCCVov5UjZwiLBWT6H4zxpbK7SzMC716DPoFyEhmTwI
X-Exchange-RoutingPolicyChecked: SjP9brko81ShvL2+JB5WAuMM1ktlUwwxz7FT0jPEH5LZfLdULEvk6bIeKILQpxwpyr05h1/XEVRV6HykPbwNvMb5T7sVPhv1MFqcKGf3xMTdyA/v161ocH3Am9rU+h8dn9TknxQLv56+rF2GmqIjhJgGdzHeGWKVus6lm0yBEXWkaTSXPIjGD7phyCG4/EceFDPbKV17F9BUDOTOTdX3XwFmfPQseLCeScsxOkBilv2AUxCTaAsLgrAXj+eGM/hdkGB+vXRcxJIuf/P4lKApHvDUjGALF+xQkM/PfLdNo7KTww0yiKu8LifIHU5yhN2acHbKESCsuut3ZpmSV99VKg==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 17:35:49.8309
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a4e36a52-a623-44c8-6556-08df52f6341b
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BL2PEPF000352D8.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR10MB7821
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3MCBTYWx0ZWRfX6YLAdI5zHx9e
 yUq4rZCbhfB2sqiT3O9Ym6pIeU6Ff7vrFQvs4ojdy38R68oBWM9uanLcvxpnOTVoAQILlole6Lx
 gW2rC+QDEdaN7bXB0yQhrMuuUhOp3+w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3MCBTYWx0ZWRfX6YSosyQ+z8+R
 +yoidvake9lMY+RNGs8IP9eSIi5iJ0fs1ztDwaPRilI/Ppc3EZxt5oKToLQTnjrBT6tIyfh7o7x
 5vOVSc8nmhOOSInWC4j56yny37sK5KXL3JBwJcLUyhO98pqIGeInNRpZ51yJKoRPdS8xCCY+eyi
 gtvmAvxt5+5Wk7d1hNzSB+/NlIDqdv1I6ADhlHMBLPlhfFut18XKDtDDCXmkIu3KWtGaxJl6p38
 ezSMmLZwAtjBjvEN31cxPUktqj+EMP1kL4wptsoQrXLLqWb9MGD/E2B7PD9MOe9oftoy2xrXqFo
 hCrhcCKA8tsDrPlukr/zhM5yxfSiP1Y8BVbZ3p1Sc+fqAkC62PvNzlSOQf4UcYv5cRRHMSuItMS
 vW0ThBAFSeNhFEeu2t3tfRHdWdWLMImvv9xbWiH2LH/l24ve0oq0Md46vEmdaBPrkm6oqqDBpnf
 kCbOrDcLbWSvSbSQDpg==
X-Proofpoint-GUID: Fbq7qBEaf2QlBleyi6CV6ZzoKlYAULgQ
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b144b7a cx=c_pps
 a=Wsr1RZNaL8V8irrcAsW+4Q==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=iGHA9ds3AAAA:8 a=0gcC27t9AAAA:8 a=k-42gJp3AAAA:8
 a=L-EsjeHT7pfnkWGMUKAA:9 a=nM-MV4yxpKKO9kiQg6Ot:22 a=f5sM90hAhNS9OGT-JDKn:22
 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-ORIG-GUID: Fbq7qBEaf2QlBleyi6CV6ZzoKlYAULgQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 malwarescore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050070
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Sat, 05 Dec 2026 17:36:04 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17790
Content-Type: text/plain; charset="utf-8"

meta-arago / na / 20261205173413.2485-1-denis

PRC Results: FAIL

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [master][PATCH] meta-arago: also update dynamic layers
    WARN: Commit message does not include file/recipe name: meta-arago: also update dynamic layers. (COMMIT-MESSAGE-2)
        patch
    
    WARN: Missing Signed-off-by by sender in commit message. (SIGNED-OFF-BY-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [master][PATCH] meta-arago: also update dynamic layers
- Submitter: From: Denys Dmytriyenko <denis@denix.org>
From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
- Date: Date: Sat,  5 Dec 2026 12:34:13 -0500
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 7f553c7ebd12fb851e433bca1128b62d1ed067c5

Applied to:
- Repository: lcpd-prc-meta-arago
- Base Branch: master-wip
- Commit Author: Denys Dmytriyenko (TI) <denys@konsulko.com>
- Commit Subject: meta-arago: migrate to the new layer config format
- Commit SHA: 00438c4b4afc7b78cc45dc68b514b60c9219d7a7

Patches
----------------------------------------
All patches applied



=========================================================
  check-yocto-repo: FAIL
=========================================================
master
=====================
FAIL
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-arago-distro/dynamic-recipes/meta-browser-chromium/recipes-core/images/arago-default-image.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-arago-distro/dynamic-recipes/meta-selinux/recipes-core/images/arago-default-image.bbappend
    
    WARN: .bbappend files might need a guard to make them check-layer compliant. (GUARD-1)
        meta-arago-distro/dynamic-recipes/meta-selinux/recipes-kernel/linux/linux-ti-staging_%.bbappend
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



