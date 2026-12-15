Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3409.1797362221013917221
 for <meta-arago@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:17:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=GeACnUu1;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=UinkNDr8;
 spf=pass (domain: list.ti.com, ip: 148.163.150.75, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BFIChXe249013;
	Tue, 15 Dec 2026 13:17:00 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=O+w5RcrpXy7FCJh8pTYKqhLXOpTwhq97aJHrk1VCq
	EU=; b=GeACnUu17x3Q1bZpZIFJyjPoIkbwh+nWAMOJLdiWjU4SX3A51uu7iob+a
	FjOxYpM4bkICx2+MHHWam+Y4xDBTb8LlpfwmysNVBgl8GNJw+4v9c8k1oQ3+SvpZ
	t9TCk+4gS+KYOHqlckopXS8yZq2iC0jh76Xhuxssi8F/doCa7jOjKQiJyykOkXur
	jQg2W0kQLGKgml5INrBzmnlkgGo0rMI9r6x738wSeYNpT8sL03xErgtGw7VGlJFF
	F0+mgKvjZZ9iYtHD2Kq0fmK8UlDtoZdcA2d3bZmweLtcoy1SuJ7X2axdycTtEWjI
	HChJpbinxThl2mTSKMu1SBELKg45Q==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010029.outbound.protection.outlook.com [52.101.46.29])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jk2sfkf7v-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:16:59 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VvuzYaidwXjQBrTwqhGRr0HxjxOog27H2yv+Jpvsa09qv5kZgyXg+DaS0JX3q4FjCbjr5RBpy6dSuYmPMzIh3+K97pz+av000RkxiOr1P4gbtPtSK3eeY0c2bzp464PNLQtkc7TXaCuPioVwKzJC1JmMNUGvU0ZeOdpQuyeNjBBdmVQKqIv9nR3D6VWcafiiR6EndKMyYsZ94FoL9EFso/xLkC19dsjNzotdsx+vModNkxkwtvtNuyal5Gd6UEDWxJIweGdbrsGz+jfhIjiiwCk/1D8YELikXph/sLxj2M/80NUu5+KH6DV1vQffzopsIrc6eJBWbiDMqU+TgQLqzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O+w5RcrpXy7FCJh8pTYKqhLXOpTwhq97aJHrk1VCqEU=;
 b=iWoT8hm3XiK88ACjlJdNFxsQ6HSttCFBywAvQdEZyEqXBF0sAtIr2o7T9J4SLb+5eU86gCUtWgExJyzDxaFRaxhTk816p375Dd7nUSE0QoaXjaxr3cGGgpkFsxkU/EoZIKQFypw4QTnQv0xgqBluhxTCcTuzkfu3xe2fO63tj7VttPZAfPI+lu69gumljSnMis/ZTjdqDEmTgjluLQvTn9kPIe8BvgLxmQEFXMu+xIFJDIRE9nozuay96izm/0jMHBI9Ie82pHQYurzJ6co2TsDCUhzqR7xbs8WbsDPEsnxpbj4gFwGPmBmHB0sVeggrMpZ+WgMOkq7w1/EOF/kRjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O+w5RcrpXy7FCJh8pTYKqhLXOpTwhq97aJHrk1VCqEU=;
 b=UinkNDr8fMnXeJmZtjROVwgLge25HnnvhYo9Gd0KcjhN51kXF0HASJmPU1YwXM0ROUctrSAikegEAuvSPzdsu1Oesa8ORFCI3wvKoqac3z9FJ5neYuiCu0daGNTSvEjbrUZyhZtt9aJdK67EXrlMkgvsEVY7/zwvvO+stSsvUt7pDf2bwfqyLzh4dDi26Pj5S9sBHD5lYX19VQ9KsCqg6bKCQh00Bfwso6V3iIc1JS9RHcRsF9itYySMMMNz2JT4nqD63GoBoBYL9hY87NJBq69+1JdaX/amjduEVMEI4nZu1KTCgXBGZKXRFlVoUHpRQ/zEAX6NeIRmtru1uczm9w==
Received: from BN0PR10CA0005.namprd10.prod.outlook.com (2603:10b6:408:143::19)
 by PH0PR10MB5660.namprd10.prod.outlook.com (2603:10b6:510:ff::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 19:16:55 +0000
Received: from BN7PEPF000000AB.namprd05.prod.outlook.com
 (2603:10b6:408:143:cafe::a7) by BN0PR10CA0005.outlook.office365.com
 (2603:10b6:408:143::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 19:16:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN7PEPF000000AB.mail.protection.outlook.com (10.167.245.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 19:16:55 +0000
Received: from DLEE210.ent.ti.com (157.170.170.112) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:16:21 -0600
Received: from DLEE213.ent.ti.com (157.170.170.116) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:16:21 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 13:16:21 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFJGLiI2960251;
	Tue, 15 Dec 2026 13:16:21 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id B73CC9ADAD; Tue, 15 Dec 2026 13:16:20 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
Subject: Re: [meta-arago][master][PATCH v2] classes,recipes: Adapt to new boolean variables
Date: Tue, 15 Dec 2026 13:16:20 -0600
Message-ID: <20261215191620.3412213-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261215191101.2735443-1-reatmon@ti.com>
References: <20261215191101.2735443-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000AB:EE_|PH0PR10MB5660:EE_
X-MS-Office365-Filtering-Correlation-Id: a0537fdf-5721-49f6-995c-08df5adffb80
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|56012099006|261009223027099003|13003099007|18002099003|22082099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 4PNigWl/pFf/4z7A8xFF+pHfDB/EpDGSgwIw7cKp9GfqdqP/GttT9yKSLc6vsA67Bwh5TBhKkN8dggxhentb4fAKLD+Bg865IXD8w4Xr1JyQGCTJ3qp3B6Xj/6IYSkbhhX/PQ+TJIn9rNZehqqteTdY5Smgp1wSQM21L0bYMKxHSVVH6aJGzlGps4BqpryoXVWwTYrfWi8bkNAV1SdOWFENsOtOybnTJDtEla2YZGz+Rq43q/ENxMVnAKR1mGXZOU22Hk8hiCpBrvNkMBibj0cwdkm6zGo8B4OBfNIq/zCiwapVnRwxj3hSFupauXkcvN8sETgCVY/ABP8oZb2aauNgsgJEFTyc+vofqlao4/1CicfuTVRCI1+H+8rznqgSfno7Fyd0YScaC5mSz2CBk1aDeyu3jMEEMpJ6iFonPQn2O/9b9lFxMQ5c3NSukCQJpjFqXjalFr8Bg3F8xrBkvWV7awuFl5IvmYecCwpvI9UeM/wzJ8Z4+lVgJROEwyLYSoRQXfK7lNDJb5Jnxc1de23wGwdQEWvoSofJoXXjHav9PGyZwtGYNZ1/2X5uuopj5MxFfFa5R1D2Rf5bPKcprn49KxaXS3TIRzgBp/mNqtLJJlTeHeTXMUb259Jm0xGGBBZ60ev62/tNb9Db/SwS8KgvCFso1fLxiQY3MdS+UMVw=
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(261009223027099003)(13003099007)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0/3OsC59RfTlWfmc0qtn5Oi3Kl7FTZSEH66/ZyfpDbSPs6tqKjU9x+pIuFSQDKlVjq3xQ63Wo99lr+XskmSVa9w2Wc9R2xhN2iLwjrlXsbSXM1Hfh15loRqt3Y0rQ0mOyV4UuiBIKCUWMyiiiWw+jJhzce8CVqeri+BiVVzkNZldHBn4NHgoOsCi6UkSbpa0T6y5As+cukbbKu2m7ERJ1mV8JbOg6uObxnA7yciG0qd/W7pFMAcCehsJQaCa+12rKGcsI+q8qzLEcF6RSc/gkwmWalPjSYyhkPwlA2p0RmlDbFIW2V6gDP/6Ihtr1azPyavaW2tUhG6QpY/hy/zkUXhHBShpYUGytdz/V0MTMhh6Tb6lWPrR5bO9Nb0q83M0QCJd4cxLOMHHDS1d9qSSojzc/lOm8jxVaejBx1C6QRjBkgOQpm7H/U/XAhDQumeO
X-Exchange-RoutingPolicyChecked: n0ao7yHPDsffTAUAow9nIGYpcN/DSNzSJJ8HODfDwHeqX25RebOs8mUrBNAFCK+7NZvFawBINOGGTw0FL+WtO9ebPsgIfdQ/bfvyqge/k9pXP7Qx3eSC93cCOif+aZMzy12Xij0Xk9hlxTLbaeOIMAnAaJE7W7pr9IzZT/SH6FwyODcOySjI7gjtU4rLH3R5xhOaigcf3mKVwvJm6+9WptbS2OOSlKOkF21jS0JKeIqHr5GQq66ELenkfRCdeHBKnJjVc0t2/CRaZZWA3YbEmbvTZPRnJUkJVWhYhyVWxmSK7CKNY/qXtO4SRSN5qEVfjmIm7abyQX+2jIWqoh0BKQ==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:16:55.2364
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a0537fdf-5721-49f6-995c-08df5adffb80
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000AB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB5660
X-Proofpoint-GUID: K25BaGfSkbMOHl7ts3L9dUCvtjTOfoK-
X-Authority-Analysis: v=2.4 cv=YIAKWhGx c=1 sm=1 tr=0 ts=6b21922b cx=c_pps
 a=V3ntuBz9Vw3KuD7vyzUphg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8
 a=XCsBKfo5AZsbsLSWEgQA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NiBTYWx0ZWRfX6/f1M3LH6+0E
 V30D57v2TfLvDAiRl7TjY2Bnc2YgReLyeafxJMK2LR4jTX7U/sTEyaNY+gh9I+/PvnP3z/IqnR3
 pCHA5sZ1DXo02pAJaCAH2uCUDfF95WLwcSUtmb6r7Vl2SABPlSuhtgfFaaLRFa206VRY4vu1MLP
 XQdRs/+33VU0EXptDirTxWxeqRro2ZiwFwHmq6yFtoplHtxIAWicSMvlYiHWniMbfV+Q/TgFGTe
 eylkKKhNk+O2qixZ1XjVfgUVm3zaNlhRgCennCUE9reqdrh+NbzuOEsjeLsqZMettzCgII0msYZ
 CduthT3Z+21v3774ytLnT1fnXTWHnIPwVZzGZWQn3ubswDSWaqqM9y7bwbFh10aumWEtIHdDcJU
 hihjfnvW5KZuVKsCZAxATQVv6g7P3jw1pmyfPGw1wNxx42DiDGblSK2nfWj6ketQ4OunV2U18qJ
 al27bobO2ccrYtmJsaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NiBTYWx0ZWRfXyVwqBi6j8zf8
 jQR8N+GeikbobgDpODfLVUGi+8m+uUoEt7V2Cxl2nghBTo6/en+zI0Bjs2RE19MjSAFsbQvykhq
 QGZB6GYi9zrS6Dfgq0XxFTrpQ6AVm/c=
X-Proofpoint-ORIG-GUID: K25BaGfSkbMOHl7ts3L9dUCvtjTOfoK-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 impostorscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150076
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:17:02 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17809
Content-Type: text/plain; charset="utf-8"

meta-arago / na / 20261215191101.2735443-1-reatmon

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [meta-arago][master][PATCH v2] classes,recipes: Adapt to new boolean variables
    WARN: Commit message does not include file/recipe name: classes,recipes: Adapt to new boolean variables. (COMMIT-MESSAGE-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [meta-arago][master][PATCH v2] classes,recipes: Adapt to new boolean variables
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Tue, 15 Dec 2026 13:11:00 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: 60c62400020f11b3ada2603d9eb7e995e4a1ad3d

Applied to:
- Repository: lcpd-prc-meta-arago
- Base Branch: master-next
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



