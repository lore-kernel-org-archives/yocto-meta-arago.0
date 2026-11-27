Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.493.1795798448312601744
 for <meta-arago@lists.yoctoproject.org>;
 Fri, 27 Nov 2026 08:54:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=fBE62U1l;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=Be/G2HhZ;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6ARFoPvO2517178;
	Fri, 27 Nov 2026 10:54:04 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=x9ay0BiaS3KeYB1Sj3pXPFtBj7ehjQw/xyB9G37Fk
	gQ=; b=fBE62U1ldr2IDD3556Yzvu5U2InMgdNYTsGY2oxIrtef4LOvOAKn+MtW8
	mnMevwm25FLYwAn3Qd3t6dqj0lWzvKreV3qmybWAosW8rB7Z/7AxE7CHmcsIyRGd
	9u03YZ7R2KOdAikT04Git+G33Gm0nTSUbZrW3wjwGdA4grA6eWHkHNvJip5x39mr
	JxSwpl5pfSen9/RPoxIGGMhLplbAnZy7592ZON0O5bhX2uNGwwJ9py5yy902owUC
	cKC/60cILgOIJ9aOR2qFOymsPoEvF0X060/fkl6Il+mfRR32CxjWIwJd2mMEEyjX
	Wq33+k9ebJvcR/tJxEoWpfGVRc+oQ==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11010044.outbound.protection.outlook.com [52.101.193.44])
	by m0380145.ppops.net (PPS) with ESMTPS id 4j768paa8c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 27 Nov 2026 10:54:04 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ps5rWKO59Ldj+iBDdnSji+IwVIR7wZJDDqdRSpf/WW98tWYoUiTOntDuRJZlenZdTH2jzpg9+6Rc0/haHch34RUwyH3kBOUmF8Js8+Rk07sv8cgmMt4SwHcGFvUcEGzOJOaYhKPRGLsFsfV7Q7Sfb+JRrjYutLAmHSmbUWhk/VfMpFeIn1N/LkRZOsc+bDzuG9kM5/YWjjVdsnEsx7SyX6iK13fhJsDw53veKQOJM1u4v7rscqasZL3AFndAT2zNcbcYwjLJ0DgpxDBAsy6RMb5N72STqTwiJsM/Zsp5cAvIN8RPcmav2yF09/evcW8mAnvLjmlTKgVjpUD5wqgb+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x9ay0BiaS3KeYB1Sj3pXPFtBj7ehjQw/xyB9G37FkgQ=;
 b=oaFbMDkiNFHhaCSvG7XfRAUPOepG5FF2jXD6hiShvA+SO99YmW13Iewtdn0A4NnLC0azW7dpTiagm5X6lFB7vnIU19XdsLiJKhLb4+6oKXzPWf8Q/B2KCSbYjAbKctKCeSWJOtNRL19GG+OUOvY0j1fb++okEglU8miGSPUxhY43/7/zJ+mfE/Lh5gt+xkvxb4RPlVLb6q2ZYJcMNT7YXoypOjyoUbEAxdRHb0gFLl4MF7S6Yg8xxu2WIIGGrB7DBQkw8D6sfly+tb2KukOMJ/OI9A9+brsaQybPheA3j/c5Ke4fzn6hYGl2iBollvgQXeTYPPqcwq+4JGavqlXgJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x9ay0BiaS3KeYB1Sj3pXPFtBj7ehjQw/xyB9G37FkgQ=;
 b=Be/G2HhZ3cM1JmonmI7OTU5cqX1ZSQ+rB7zu0szSAI3cRCT/ntXuPyhcZ6u5acMxlkMT9qw6VUNEie7kfsH27MWpMBmdWmebeSQEf9JZcxYQDV8zPlCwzpRljsCEvrf+d3wdztEU4BiSUrijFKhrHUszKp37Quh9AyQ+nwnhu//mCL5VGOOCADAVmOPFi56IPp9hhDaSG8xJsVtHuXsyCmuL7xX2qidpPjeqV1Y2hIHVeUgbXmbzgH8zd0b9NBKzPhZxBxtLtqDWBLqgp0v9EhriX0fHJ/4ir2Ar3R/aaeLV21IEdfEgfE+RX7cJvv2dYkZK8iZYN7ZAOE+Q8iCDkQ==
Received: from SJ0PR13CA0159.namprd13.prod.outlook.com (2603:10b6:a03:2c7::14)
 by DS6PR10MB988189.namprd10.prod.outlook.com (2603:10b6:8:4b4::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Fri, 27 Nov
 2026 16:54:02 +0000
Received: from SJ1PEPF0000231F.namprd03.prod.outlook.com
 (2603:10b6:a03:2c7:cafe::33) by SJ0PR13CA0159.outlook.office365.com
 (2603:10b6:a03:2c7::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5 via Frontend Transport; Fri, 27
 Nov 2026 16:54:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 SJ1PEPF0000231F.mail.protection.outlook.com (10.167.242.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Fri, 27 Nov 2026 16:54:01 +0000
Received: from DLEE204.ent.ti.com (157.170.170.84) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 27 Nov
 2026 10:53:42 -0600
Received: from DLEE201.ent.ti.com (157.170.170.76) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 27 Nov
 2026 10:53:42 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 27 Nov 2026 10:53:42 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6ARGrgpm3102793;
	Fri, 27 Nov 2026 10:53:42 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id B2FB69ACF4; Fri, 27 Nov 2026 10:53:41 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Denys Dmytriyenko <denis@denix.org>
CC: <meta-arago@lists.yoctoproject.org>,
        "Denys Dmytriyenko (TI)"
	<denys@konsulko.com>
Subject: Re: [master][PATCH] layer.conf, arago-prefs.inc: remove mesa-demos preferences
Date: Fri, 27 Nov 2026 10:53:41 -0600
Message-ID: <20261127165341.827573-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261127163527.16090-1-denis@denix.org>
References: <20261127163527.16090-1-denis@denix.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF0000231F:EE_|DS6PR10MB988189:EE_
X-MS-Office365-Filtering-Correlation-Id: 92713310-c07d-4297-4d33-08df4ca709e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|82310400026|376014|36860700016|23010399003|18002099003|22082099003|261009223027099003|10067099003|13003099007|261026140227099003|261026135527099003|261028144727099003|261022105027099003|56012099006;
X-Microsoft-Antispam-Message-Info: yq+YIHd5epqR+EEh4Rj6Bnkpm8n9a0RGaFXCAylo4UVHWJCVoU8bxjH2fAbZlNbDbbAASV97HH1g8HjCQu8u9UGnjxlL9+kG7NwYVM+vNSv+B2pFxjQRs2pwd9VIrgB4bdHuUU4OSJ6Djdn7UplTmT+DFdJtCYqGjPgwcHeHrLiyhJ0wyXQdkEtmXx8ZeU3d9ngfrsLPnt1v35CTdkhDGFDJ0WOpC7hAWPe7u2uud76AnGsprn3VrbJmj1ElICALdN/mHPtbOR61SpCUDAagrbXUCFPvsHs6x/FRXDvcV5dKSNdPHdOPLe/BWnCwRGmuUm2YQ4pmQdNwK3/bSUr4lS1nJHhGqMXH4WWjWN4YxtZ5PAOpc3qeoeeYwM37h9hbZc86YrhuAHsiNh2vt6/Ni7/711vzU7a5iZokuoxksDMBhBnG6BPDSlgyjwYvc6spsn3cF3v1vTWm0ciE1S2f/7s4Wo6DHjJ4M71miXB6jCUXrEYtbPVGeUtuThWpVmd4UBTYKUiJUXm9s9gIodbLqkUKyozrxEqXsQQNv+ZHAM1aj+g9fVuDfHwNHzUfp0PZrbF9r9gtDbP1ioHNVV1nOFeDperrLQHpao9hgVvGAN63K1erO6wQP8Vko/QU7zu0/qaIkT1+VJT2tVZLe4rGfQ==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(376014)(36860700016)(23010399003)(18002099003)(22082099003)(261009223027099003)(10067099003)(13003099007)(261026140227099003)(261026135527099003)(261028144727099003)(261022105027099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: PKwI5F28krUr7GDrgOdRPfXEhd7rt8+nvvcD76ESjT8aAPQ343DfH4XcaQY6IdNVXG/yDnGV4RbLPuFL8RTQ+/pqE3/BWWG2vESLzgc06s7xM1qX90pwbMPgNTuzt2VrqLIstT3jfoMrRx9SpgpdeJNB0kMQdvMBPEIs8Kcs/leEnXtVJQRh49Zn9Z6rNAYym4b64v2ibq4GmZuUrMzC3BGAnfiSuNJCsv8Vz+3U8SbMWZDBcsXrJSB9MwQOmcdbOa9QigtqOXJwy0l3IVrMRshDZpgbF5Elf7rx1b0j9Dzj3nPC+AcH23evnIYSPWg9Cf7lIAvlE73W/KweU3p0EOXlLMiTIDXEzWPtc7l6u4r6u29xBPKwl9E4mozv9y9HJZt6vSdFm32iLl96ABItBNfSyd5RkTgetyBIXh3/DNDfn5XlRHRdAzLY5s3R0Sat
X-Exchange-RoutingPolicyChecked: J0OzgLTjJFm5bH/IGLDZtUReeeTHiGr3qFFwyIrZS0Su9Ikxf5/MkL5KMe4L3n/2AWvr9+w1km5gKRL4hDqolj4P8h1/FWI8jJlRqw4yIegiDxrjthnkUTXA/ahPJMmCnKvz7N3lqyqf0TtWjGkrRYMgN1kqWNoQ/OO1gZYcbrPgJZrhRGul5jaFlsdwGjTN0B5pLWSkr1eyjf7wEHdgFsNp0DhKiIeDXB3nLZRzNlTThZWnSu2J2JmRAXvrATOdPKOAPZkELWaG8ltHQl3ZJfIUjnmT6nGph1KTT28JzSzYLGLPQSxXdAgUbqEVQefV2ye6dEnFBXNtencoi03phw==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Nov 2026 16:54:01.7703
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 92713310-c07d-4297-4d33-08df4ca709e3
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF0000231F.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR10MB988189
X-Proofpoint-GUID: 1NWImeSAcfyRrIm45PY5zz2Tv81onRUx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI3MDA2NyBTYWx0ZWRfX1KUNqx9IfjXY
 hemICXhOgk5v9xty0uWya81CMQTGRKta8/648+clfBU3aXxB5eDUb/Qhk+AjQuCtz48KtDwHj5j
 FccMaoChtnfsYY2HvyF+iIfzrL6Zj7aRwpZCz5fo+yLgOty9oxjOOhcTFWkZlz7pepHS+AFjre/
 C3ozCSPOZCNcR+6o8pV1ZBysPjS9YxJNv28TiRP9Oc/oZVBG63uRvs07lcfXZaPQHQ6VCsi5SQ1
 mXKOVxsjaGHxZ9Bkytme0uz6hkebZNIwHEIoOQbRAQr8m77FvZhvtkHouek2D6VQgO31eJ2m/HQ
 ok8g8+6VxDDLHMyO/q/zDfpSvzcXGpvKf2HFsFscuBHxI0WqHZJvnF17FFdzUffbJ6iySKkGndz
 I2Ac/3RPosRuQBMrl1e95hdV5iGOIw/bL5vAEFWaHIWt3BcyDyEAUZIpELmyPox36ATYxmFUgKu
 HHkLUyySBa0iPTg8wbg==
X-Authority-Analysis: v=2.4 cv=OeENnRTY c=1 sm=1 tr=0 ts=6b09b5ac cx=c_pps
 a=8M1/PN84ODQM9BgHet7h7w==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=iGHA9ds3AAAA:8 a=0gcC27t9AAAA:8 a=k-42gJp3AAAA:8
 a=sozttTNsAAAA:8 a=7kbeqdoHRkzFvkS9AUIA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=f5sM90hAhNS9OGT-JDKn:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI3MDA2NyBTYWx0ZWRfX1i3aPxQtfJ6t
 DhQFb0VwhbthQbdCruQ5UmEj04P28OJEfcKxdW/OpezCc35GeZCQAXlc/NfC/pHmjlxYWBeXLUH
 C+fW9MnegJnB3G4aihbpVYgvFy73PCk=
X-Proofpoint-ORIG-GUID: 1NWImeSAcfyRrIm45PY5zz2Tv81onRUx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-27_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611270067
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Fri, 27 Nov 2026 16:54:09 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17776
Content-Type: text/plain; charset="utf-8"

meta-arago / na / 20261127163527.16090-1-denis

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [master][PATCH] layer.conf, arago-prefs.inc: remove mesa-demos preferences
    WARN: Missing Signed-off-by by sender in commit message. (SIGNED-OFF-BY-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [master][PATCH] layer.conf, arago-prefs.inc: remove mesa-demos preferences
- Submitter: From: Denys Dmytriyenko <denis@denix.org>
From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
- Date: Date: Fri, 27 Nov 2026 11:35:27 -0500
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: aa148edb236d3836e9e44ea0270c8ea5fabac8aa

Applied to:
- Repository: lcpd-prc-meta-arago
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: packagegroup-arago-bootstrap-base: New packagegroup for ramfs testing
- Commit SHA: 9a4ab136cc163b5c4e5d78b8a95ade589f26928e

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



