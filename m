Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2628.1796329616958271920
 for <meta-arago@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 12:26:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=XiEq+y5B;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=mTmR2Tpk;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B3K7VSF2053891;
	Thu, 3 Dec 2026 14:26:53 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=mHdzCrEAQrL2L2R0vL5I4LVPoYLpJ/6vZW12AwMqO
	WI=; b=XiEq+y5B/ppDbys0im1xs0CVA8vaDDeNs8SI2v3C2rKybQ3SI7ecK8Yo6
	DnzlG+oPUB4elINJOcj5BDila25Sp3rxQ7gvaBR4CRa0P6xXSfoSkgz9XhMC45nW
	FLyYdJHMWNyG2dTp29zWPoHDb9wIciIrt7/gJ5IGVY1LNdT7hdy8lATgGAM6rF+B
	34OZUuOL/XEitRQ8yQSFGuq2oPp0Y+0GAS/4Hh59pYSJEe2F6nb3d/z9NYfyy91S
	pwoaf1GBMsT3lICwIv+YMqZrGgdkO4VzaShnyX9J3lq5XzUxy7FLGHJt8d7FixjD
	aDBmr4c3YHRj63gSOk8CR5/1CuXmA==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010002.outbound.protection.outlook.com [52.101.61.2])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jb874jt8m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 14:26:52 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pPY9m4EtP0vD+Ld1Lk1QuBkBJ7ImvEFyKm5zZfgiU06d3jjTafY5PKmcCNJXQ/VUdsugtnaUFZwdOBP/FCcw4+rEaTd7VBgvJPphijjelwRHdVW5c0+y4VA1AqsbKC7FTuJWEyl3xDltyBrw0spjddcHQ7xeTEk3ahyNVkZ3FNiHkeIPEbJNG4uV7czmpl3pSweVPaNiN8hq4VCUlrGzQpBhcMMEMAYfsPN9zdIQgQv3b456WlcT4GUj64yWxUEW6jdU13Bo+NwzLxFXW7ZYDFAxJgpPWJHPQnX7rLw304QVrQmjxdbLF5RUNSrEuowVACLpyGGn5im2DAMGn5xMaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mHdzCrEAQrL2L2R0vL5I4LVPoYLpJ/6vZW12AwMqOWI=;
 b=Pmzo5qDrkZ6ARpIZCjE5StnBqbbDpKHNo9dVNO+jVsjBmEkl+DuZx9Rp21nb/wbm9eBXI4ycP2ini7PDoOhC16rfCkh+ocAgB4spwtfdhEZVhQ12XLvI9tBhUBTjkl7nnQoaYLC9wfdXlSIJP3n7I6TR0NfWxJWgYxovRXGong+6+BrR8CPVqzYwdesw5r+8fcX2gfBCoihNbkxIRFpyWKNDOwKqT1mX27XjKJmIkDKAlHDevju5t417NW4Hg6+64nLfVR7fdKfPhglN0JX3xcHQ7VmRpNLeboob9yfvB0GVoPs3SgeU+7MAxUrrX1f7vAm9bElzgVZiO7NjT/7+gA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mHdzCrEAQrL2L2R0vL5I4LVPoYLpJ/6vZW12AwMqOWI=;
 b=mTmR2Tpkt+UJ41Ag8gtMHJPMjLzn9n/A6wq2p7zmUQBbN4LqRYcMA09nH2I8LTNQaeOmbxMuLdCqUXk9hcOhgBmjLWmeBkDYk1IHJblZZxii14STmYgaxLPpdwaKciEt2+4JGGjjSBt2LTkRQN1a8Kr9GAZoN2AEVz9VAVJDG3HjJezO8kM0nrep7qO+8GhVDA3fl3rM0Pg4X5VtUlCCZs3WgVfLeJiJQ7PcXoyQiVzj+/o709nTZ0sOKhtnkb0EuII/PuJxHlTv/kW6jzwuBc7oYA9xdmfjTC58b7b8PVQ9kPGKhw5FGojxumHgwn4tfHYCsKqP7OuZGNnm8UN91A==
Received: from BL1P223CA0014.NAMP223.PROD.OUTLOOK.COM (2603:10b6:208:2c4::19)
 by BL3PR10MB6089.namprd10.prod.outlook.com (2603:10b6:208:3b5::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.13; Thu, 3 Dec
 2026 20:26:48 +0000
Received: from IA0PEPF0000003B.namprd03.prod.outlook.com
 (2603:10b6:208:2c4:cafe::7c) by BL1P223CA0014.outlook.office365.com
 (2603:10b6:208:2c4::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 20:26:48 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 IA0PEPF0000003B.mail.protection.outlook.com (10.167.249.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 20:26:46 +0000
Received: from DFLE210.ent.ti.com (10.64.6.68) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 14:25:56 -0600
Received: from DFLE203.ent.ti.com (10.64.6.61) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 14:25:56 -0600
Received: from fllvem-mr08.itg.ti.com (10.64.41.88) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 14:25:56 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr08.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3KPuad2691205;
	Thu, 3 Dec 2026 14:25:56 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 885F69A9C4; Thu,  3 Dec 2026 14:25:55 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Denys Dmytriyenko <denis@denix.org>
CC: <meta-arago@lists.yoctoproject.org>,
        "Denys Dmytriyenko (TI)"
	<denys@konsulko.com>
Subject: Re: [master/wrynose][PATCH] arago-default-image: disable sysrepo components
Date: Thu, 3 Dec 2026 14:25:55 -0600
Message-ID: <20261203202555.1803536-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261203202239.22801-1-denis@denix.org>
References: <20261203202239.22801-1-denis@denix.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF0000003B:EE_|BL3PR10MB6089:EE_
X-MS-Office365-Filtering-Correlation-Id: bb89dda6-2652-4b65-2013-08df517bc0bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|261102123227099003|261022115727099003|261022075727099003|261022105027099003|261026140227099003|261026135527099003|56012099006|261021121427099003|10067099003|261028144727099003|22082099003|18002099003|261009223027099003|13003099007;
X-Microsoft-Antispam-Message-Info: wotfrJCXpNArsgu8ev/M7ZTAs6QQaUHGpJY49cTyIKY38sD4VkVq1pSgSt26CB1bZE56P8Qkf82DWPZOfPqUFL8cgzv9cXrMhiNqmHJ+q46fbxXlnpXwlYkxNcKI81x1mjGvZlaer5S2kma8wJfoKCOO1KgdatqPYTDQ6XgAEC3fXR2npcEtZAAc8jtGcXFz/6Qum9y2z6zUl/jAHi5GbEb2kVuss/wwimh8NmIlMZKOfL9DVZpNhiWzNucEndtdwrkBv/DplqU7CAusWU6VvbXtHt5AhF4CB2Zcsw8R9iw/BZ0wPC9B7ai1wz8jO1TI66unKdUoAGYDpWpkeId8a7GCUsOeEaVH+lsx1bahjlXuSpgZTQo0LhD2Bc9iUYFLB+Kq2jvQaY81aNreSJoG59NQB/LRihE+VEcvI5fiOb/0E1gIJbulAr7kiZToNrkz9b3yPUf4nuJLzmR51zi/X226L2+vENukzGN80BSMpPOwAOwj9TKG8hpP1elxoEfvWEVLisWWm9jYtaJoIga2WR5+mn3E5ZqR1+t3CANLHvJkyFtVOgk2q9HmbHDEwuuyMsHnPVUQ7qWDfom0Yf8Oj+pbiv4XXziDRIqtsNi3OZaH83o7cEE+4RnLSd1pK0drXR3BwYqggw+KvoybeQHbSw==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(261102123227099003)(261022115727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026135527099003)(56012099006)(261021121427099003)(10067099003)(261028144727099003)(22082099003)(18002099003)(261009223027099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HL0PP6gLZTEv7Ye1lqsq0bhHDkEvYGxSlumO+VuOg6BMp1ksIrOZHIGno1e8VfHYqdKMjDSqJ8o5CR39ygbuOseKtTIs4xo5cyh/bLWae6JG1Ul6LO00MpC6vxWyfF/MdjF8nkLJI4j8AcyUw1//S0JIoDcZjAfQsFgu2YCwToxaKjf5UUgWDxPKAaDcMhoZWUwpksIVqWaqPxNmvOB4tA/7Y2fFLVvDM94P9XMfXbsT21exZwgTbWOYCrMG5YcxPs9LWVkB39rlCO3O8AUC+4H1xT0oRcqoqIV+v50gIbqkJXPEtLSWuaQPWmF9XevMGC+zbOTPJ2SgjLmxGLkOr/7sjMCK9mbbdv71Jr/osBxv16JxlmjAq7BFMQUrwjhOXLNuM0l6MTPpWATDEpgwHX/2HVdxnUYVaGkZ14Y9S6/6p9BkrO72EhWzWU1dkQr+
X-Exchange-RoutingPolicyChecked: BpX12LU5DUTvvcDbC+YxOMM8cyQKlDVqdBC/ALCYUSaE3BxAv4qQYY90meWqPhsEDGhiZGS6H+PW1+JK41+xtQ1cRy6onTjE+RcqFNwBJdIvfgdXqb0qFVgz5KN4709ea1HdOavtA0upNiaJOQ1AhAQHmEjNoK9rLyoYEtXRdFGdH3DBQ+8SqFe5mhXBfpFJOR1HQYox0bW7gA1CEL2brdC9gsNBVs1SnGnmWzsm+d1kS5WIocbdtdIa2Ry9VutpwlQdl9KCDu6leux0/wJ58BppXAnpofA9DQKdS3TLtOEPSd7HXeYDlggqzJyrSF4rUBON+xMX+1NFIJ8lFFmKtA==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:26:46.5035
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bb89dda6-2652-4b65-2013-08df517bc0bb
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF0000003B.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR10MB6089
X-Proofpoint-GUID: xJVw9e1nohxWqe--4TJqc-SzUuYQGSJ0
X-Authority-Analysis: v=2.4 cv=dJQzC+Zb c=1 sm=1 tr=0 ts=6b11d08c cx=c_pps
 a=h3cS895ItAADrFIx/0pANw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=Vs-ZokuVWRQA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=iGHA9ds3AAAA:8 a=0gcC27t9AAAA:8 a=k-42gJp3AAAA:8 a=sozttTNsAAAA:8
 a=92GZVf1MKqWkeGnaID4A:9 a=nM-MV4yxpKKO9kiQg6Ot:22 a=f5sM90hAhNS9OGT-JDKn:22
 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-ORIG-GUID: xJVw9e1nohxWqe--4TJqc-SzUuYQGSJ0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4MSBTYWx0ZWRfX2sKpN3WKjwj6
 PxUEW7WqYYhrKaz24zpyrKTMXntkkzVZ9nvWkTMR8ZE2MKOo8oWzTZqlZW6S0F2khaNBaegknLw
 d6N46al/NXN6geDwIjggo27IEuyajJ4s0CmaKj91RTYJtrLJ6kLrJGC1KUf9LOS2m7mepgjk/0A
 WpJktXsYENAhpnOlYzfq9enFdSr2PTWftz1/QN37Wj+BmsPAkSft1J7BAn8QfEjiAl1nhBhzXc+
 qWATsttTwEHHvbSmFAR2C9M3dYvuNFbNEaWGXE8zqkUne0RY2+PmfMI+pkLUstOL+3E6k7gMdHQ
 ZykCRlX/pS1c/nJR86zbqjLiegb/P55OmSusCjl3ABIhH6XEjZgUiU16oNsDoeVmLK0rj90nVNp
 aXMqCm1Y4+EAsotCKO+qKfqqGRF/oF7FMSaQ5IDbpQ03oOGI9wSJlBcGvlLbHKjZU0mUJffM8Cr
 g7Wo4wKFdqqAannISBg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4MSBTYWx0ZWRfX76kxUgtXr9Jh
 IJb7j4eCP86u85VLhuJox4OZB7AdTtw4f+cD+X/rmUJeBkfT9riF59tQXql+fC07NgEe7pxxwGI
 ziUqikAk61LK6pcHy+BisNCiyNPWNok=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 lowpriorityscore=0 adultscore=0
 suspectscore=0 spamscore=0 impostorscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030081
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Thu, 03 Dec 2026 20:27:05 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17782
Content-Type: text/plain; charset="utf-8"

meta-arago / na / 20261203202239.22801-1-denis

PRC Results: FAIL

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [master/wrynose][PATCH] arago-default-image: disable sysrepo components
    WARN: Missing Signed-off-by by sender in commit message. (SIGNED-OFF-BY-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [master/wrynose][PATCH] arago-default-image: disable sysrepo components
- Submitter: From: Denys Dmytriyenko <denis@denix.org>
From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
- Date: Date: Thu,  3 Dec 2026 15:22:39 -0500
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 97f44f6b29a21ca8e4502ee93d2d717f9d8a5837

Applied to:
- Repository: lcpd-prc-meta-arago
- Base Branch: master-wip
- Commit Author: Denys Dmytriyenko (TI) <denys@konsulko.com>
- Commit Subject: layer.conf, arago-prefs.inc: remove mesa-demos preferences
- Commit SHA: 975ecdaeab3a4a6cbbdc3d5c4f6213fc7d64cf5e

Patches
----------------------------------------
All patches applied

wrynose
=====================
Summary:
- Patch Series: [master/wrynose][PATCH] arago-default-image: disable sysrepo components
- Submitter: From: Denys Dmytriyenko <denis@denix.org>
From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
- Date: Date: Thu,  3 Dec 2026 15:22:39 -0500
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 97f44f6b29a21ca8e4502ee93d2d717f9d8a5837

Applied to:
- Repository: lcpd-prc-meta-arago
- Base Branch: wrynose-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: branding-ltsprep: Change ltsprep to ti-7_3
- Commit SHA: e8ef32cd360c00c9a166287f653e97c0d805e19e

Patches
----------------------------------------
All patches applied



=========================================================
  check-yocto-repo: FAIL
=========================================================
master
=====================
PASS

wrynose
=====================
FAIL
    WARN: You might need a " " as the first character for the :append. (APPEND-2)
        meta-arago-distro/recipes-graphics/emptty/emptty.bb:10
            GO_TAGS:append = "${@bb.utils.contains('PACKAGECONFIG', 'pam', '', ',nopam', d)}"
    
    WARN: You might need a " " as the first character for the :append. (APPEND-2)
        meta-arago-distro/recipes-graphics/emptty/emptty.bb:11
            GO_TAGS:append = "${@bb.utils.contains('PACKAGECONFIG', 'x11', '', ',noxlib', d)}"
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



