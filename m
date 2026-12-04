Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3691.1796350342056681504
 for <meta-arago@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 18:12:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=SYygFxmH;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=c4iq6elx;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B40jTSw3165053;
	Thu, 3 Dec 2026 20:12:17 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=u2SoNh2QV+vNmUQVZ3Mn6f2J08405nzxS0bCDfyil
	6k=; b=SYygFxmH+1ZZkw4sS9F1nI3ed5CmsVnIMOpdZahHHhjQgB3eeO/bGcFgv
	D6wFpR8jEawAqnJl88tELJYrH1UonkaMXyxbNWpcuLiaGZpjKvRswfHgp5W1xpQL
	j/Mdh8q/BdM4vlA18+oylsS2F/IN/g3VHbt239yy7yGKDJlbuz1Lzgm8YYl0G1BG
	iLS1fXAMwWGDUxe08gI6jjAI2CugFy9JOL/udCI11CWLk+1FwnL6WMz7YVF61SVr
	tr0siC+5uf8EJVRK50GxVgdgBNwt/r/WkzC+fGYWCm63hkQMglfC++LXtNtPD/Rh
	nRbKlMIuC1ZJBwyIdWO5EfO8y+xEQ==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010028.outbound.protection.outlook.com [52.101.85.28])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jbg4613gg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 20:12:17 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SYhga8BBHjwASBpeFqJ3u9/NGYidqK0AZBDqJFMFzhitO/XaAbJIx1lPe3ODC8K2x5chWOeQjlAeNk8XMitVJms7SNXZ12UlEa0iELKEoPlc9HSKsna1wJGMcO3D4X79cH/RvKKb19hRj84tyzyIShhaG56tHFXL4RzFJnOI1rMblc7cdxSS1C8hbO1t4qAccjq3vQ7lWh/iZwZ4AkYfN3NTTROBWgkELpI6c8Ii0Un4nXeD260n4b76LPteMt/XMKgj6W2vPT9ledltzhD/GPJdPJUjEWQ1NKlOSY0KnvTWy1cBXCmlfbLShUiVkQcyedlaOR61OeY6jJD1O3m7dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u2SoNh2QV+vNmUQVZ3Mn6f2J08405nzxS0bCDfyil6k=;
 b=gj/jbXO6ow5wsO3oiiRlKjP6nq292RZM3Wpw9QTLzVeZoO6u4KzcrlBd9fQVs2qSL9180HoyyCfsA2K55bQDSBiZ6O2nfyXYiA0Pj+kE2f1cVQiseHlPAdMqHrMjGRyfmmijGDxqryjdz5QVSRCQJQf6awotx6xv7CnYLuOQF46whcJTjsMrwZMpFGh+fmiNG5Q5lpgHEME0OAQdNGYgzr8cKMApl+dQIgN7be7+puc3calfjLWCh6VDixYCYndHxo/aA7ERbj+mrYohvhue604n8BkmFwzmFT0BiarECvhhYQm5X8izeWnnMemzlLJWKsJ/OPKZuJe1FkRLtvCFag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u2SoNh2QV+vNmUQVZ3Mn6f2J08405nzxS0bCDfyil6k=;
 b=c4iq6elxajSVfVsuX0K4dwVwTXn/1PmmTpFb0FvCH7fYcPwkSJ39lOhU2GrVHcJrciReamvo3JzBBAFUwjEjHS9DkSZoHKarZ0BaZiW26h0Nh5bwS+oWk/YrDinqvTBE8Lwo6BmzQC0OIN8ajUpVUad7bpsAHOAPFR3AWgt0Vr1j3mwROJRRtbf/46a0ZCgcxVSJh4W3dFb7UHwVd/yPS1Fr7B39eGzKxx8uv/qxmlE68ckrP+JD6ZV7c00YTWKRrutL+Lldj8f2hiSxZTq5fMoZmjUBZ7Q9ffKvVXzhenCli7GkxXd8nHQBbqQ35RGl0DrTnyfONP+ws3VsgDXo+Q==
Received: from BN0PR02CA0052.namprd02.prod.outlook.com (2603:10b6:408:e5::27)
 by LV0PR10MB998113.namprd10.prod.outlook.com (2603:10b6:408:398::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 02:12:15 +0000
Received: from BN2PEPF0000A88E.namprd04.prod.outlook.com
 (2603:10b6:408:e5:cafe::7e) by BN0PR02CA0052.outlook.office365.com
 (2603:10b6:408:e5::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 02:12:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN2PEPF0000A88E.mail.protection.outlook.com (10.167.248.180) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 02:12:15 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 20:11:59 -0600
Received: from DLEE211.ent.ti.com (157.170.170.113) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 20:11:59 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 20:11:59 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B42Bx9S565550;
	Thu, 3 Dec 2026 20:11:59 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 73A399ACF4; Thu,  3 Dec 2026 20:11:58 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Denys Dmytriyenko <denis@denix.org>
CC: <meta-arago@lists.yoctoproject.org>,
        "Denys Dmytriyenko (TI)"
	<denys@konsulko.com>
Subject: Re: [master][PATCH] arago.conf: don't append TCMODE to TMPDIR
Date: Thu, 3 Dec 2026 20:11:58 -0600
Message-ID: <20261204021158.2822168-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261204020926.39155-1-denis@denix.org>
References: <20261204020926.39155-1-denis@denix.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A88E:EE_|LV0PR10MB998113:EE_
X-MS-Office365-Filtering-Correlation-Id: c03cef91-d822-4529-1ad0-08df51ac0454
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|18002099003|22082099003|56012099006|261028144727099003|261022115727099003|261022075727099003|261102123227099003|261021121427099003|261026121527099003|10067099003|261026135527099003|261022105027099003|261026140227099003|261009223027099003|13003099007;
X-Microsoft-Antispam-Message-Info: Bl82/xmAGARxRctI4X2LYv8qXOlPXA3kK1AZVi6AOmoAOYZHlnZnwJamRtnXIRP16ils9FMTA0k7nFIE0M5zDDRIB7oEP54t1Q7v9b3w9yra2g+lHXFfIMoxBb3mCHkyU4r0brul3XmybEcOi45gxa6s8+oPsYxVWY9sOEN7JPy7GuKg0tTMqpRxXohL62A7gVqYKnwyDpxxP6pSyBRGkXljmfHdOIiB3FbqixL7YWzNKbsVQg/Sm/kvedgvwcA0xp+3z6mTIHKPbbV4Qos8M9cAZPYWTM2wPwgW2kU0xmalCoQTz/YdMh6yMxEK/opBVFM78FzB0LALYg0/IRd+8E38JbZlQeyj2YGqbjVNomTSzX3WQAfU+8P/c3Lrnx+uxIwXqWOMfYPfJwkgY8nJ0xA/BRAsiBHVMEi4PmC6AyxbKA6PxzcERVBI+IVN98sPjdMCbXl+VynqIdMBBn1U9L3vlu5axOoFHDphNrGKaI6VBE9//5FF9lEnim0wFoWjFWWYYp1LBUY/LPbUTuMrknN6sDnheydNFFLrpeM42pXpyqVw5+9w7m4yA52pkYvweOnbRqYIUZj7ebs2hkmPnj6TrEtcVfrn4WV8UciZs8ETYdMfWed0mEXJxMwPv2wUnBkezO88NW1ne+5Nr/7cOw==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(18002099003)(22082099003)(56012099006)(261028144727099003)(261022115727099003)(261022075727099003)(261102123227099003)(261021121427099003)(261026121527099003)(10067099003)(261026135527099003)(261022105027099003)(261026140227099003)(261009223027099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: IBz9MoYQWxuBqjQROi8AYabRs0BWfhHUpSbVsvqUcYr0z6CuM0HFShvq5txYFg01sGtQgirnlsWDcT4pUA8e20mCW5SvB3CGmyzGcNk3B1bnYA/xbp2p146y8tu+hvsHNDDjbOjKwa1rNl0feYS7UaRNUoRDTnLNwuW5DlOdLzBS1UubrnWYc73gaR970cWXs1KUfdmyO7rN4Pu4bKQ75S1Bq8lelm299y6lnz2/G3u4Tcoqss8ZMC0Nu3mAp5V+seU5G4k+exCOnBAxmP7IwY1wSpHOOI2Mn83pe8N2wxN2buu+QCB5Lu8cKtjGxmnHEyCRAXudBf1gshiPKuCWujWRUVtDC68KbDC9oZVtPYJXzGIA0OrTzMEE/m9/V72vTwuuENi59fXyfldBevcP5nXztvhg3vabJtGDuYKLUgBZHz4ZxYUOFT5qc4h7z8Aw
X-Exchange-RoutingPolicyChecked: Dl5gbHiRweMuebOdOAHke2UxKN/ojTedyilp+QD0NTesQMKI881a1+Gig8eu2D19F6EbBHKPDEBMUKcw5svrxbZMJ4zch6nX5OPAEblA0byM0a9qrxnb732RVDm8dPx2jhWEBfD6sjVRqbMe+VCGKdWpfHqlsxkvO6pnfGujLrHxx62J9n8VBjW4TvOsRmgTTcQeEaX7Tt76Rz4FTc6EveqA9CXBt5au5tLnO+pD2VXlb4ac2aq87gHHRA3wufqAnWGvV/VQC3lEVkBJ3nCPTjLMpvhRDETMq0yOSw9nKzBgNeXLCh66zROPSph6l8bVgVlSWLE36ENX6QyPzM3Pyg==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 02:12:15.7452
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c03cef91-d822-4529-1ad0-08df51ac0454
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A88E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR10MB998113
X-Proofpoint-ORIG-GUID: ytrdd1Q5A06QdAOgAZUYRJVbBdaQIbVw
X-Authority-Analysis: v=2.4 cv=fZQ4WEQF c=1 sm=1 tr=0 ts=6b122181 cx=c_pps
 a=mniIB+Hk/8HPdz+5sH7poA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=iGHA9ds3AAAA:8 a=0gcC27t9AAAA:8 a=k-42gJp3AAAA:8
 a=sozttTNsAAAA:8 a=5_9pklWL-xjDJ0vatD4A:9 a=nM-MV4yxpKKO9kiQg6Ot:22
 a=f5sM90hAhNS9OGT-JDKn:22 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAwOCBTYWx0ZWRfX9Iwcl9h7u1oP
 IM6tZYz7s20NmmeV9Kb58q6kD7DMhZQYEXBG4olge5tmvLkeLjrXPf+uvaHTFAozqJvPVxaSUk2
 fM5GXQxxb7M6UF8dppcsYrqy94zv69TPt4IKSFS9lJ1Vavv4SRJ3J+Bz6NFBsDExCERmiBfxBUb
 dfmdmBm6AJQW6EKBaaKbgeTcfmyy8O6A8z1rLZTlXJsixbm/OALRN11ZqPFNBcHCi0nr8nGsD00
 zaKGofgV9/J10v8plBW1V6wljA+h9gS0cp2q9vzZCzv5v78knXVdlMghjn9cWCJlfT5NqpWXbaX
 k+MAP9C0Z3AMMCBFJGl5j2939RaTUVW6Mu7t09e8VMNP7y+e6g/w2q3/A9kpJkVKnP2LKEBpG8U
 ZG1A/NcjyOvd1XINHkHTmgP16fXauwafeBxpAl3kb3Ov94Pp3rp7Ntpt1juAaBcO3oG47/w9ICE
 z0PyTCM6M7MBJPiLMkw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAwOCBTYWx0ZWRfX9fLcPb3+JCiB
 feBJ1FbkaBUNzgxtXbDgvCJhKlgIT/B3EKjVwBOW8bO5EAFSRdPudG06O2nwhfBsoxuCeBoW+U5
 zfwbQX4XtU547DBJTQBVAZzZ6+IHWuk=
X-Proofpoint-GUID: ytrdd1Q5A06QdAOgAZUYRJVbBdaQIbVw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 impostorscore=0 phishscore=0 adultscore=0
 bulkscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040008
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Fri, 04 Dec 2026 02:12:24 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17784
Content-Type: text/plain; charset="utf-8"

meta-arago / na / 20261204020926.39155-1-denis

PRC Results: FAIL

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [master][PATCH] arago.conf: don't append TCMODE to TMPDIR
    WARN: Missing Signed-off-by by sender in commit message. (SIGNED-OFF-BY-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [master][PATCH] arago.conf: don't append TCMODE to TMPDIR
- Submitter: From: Denys Dmytriyenko <denis@denix.org>
From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
- Date: Date: Thu,  3 Dec 2026 21:09:26 -0500
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 0d237eb97b5ac2f6d416b237ffd779dd346b31ac

Applied to:
- Repository: lcpd-prc-meta-arago
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: meta-arago-extras: migrate to the new layer config format
- Commit SHA: e65999bdf63ce50a64072eb88e0701daef58cd86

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



