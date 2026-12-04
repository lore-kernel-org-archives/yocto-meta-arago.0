Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1530.1796403456416057016
 for <meta-arago@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 08:57:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=Oc4zpXNv;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=FIvJMut6;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4ESqmH181482;
	Fri, 4 Dec 2026 10:57:32 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=8Qo0iHuaYUoRZiTZjnMMwtIjY09tcNuX6g9y8MWfz
	+0=; b=Oc4zpXNvFPNMKNf+xTSmIblXmHIG25sOEoFckomFPCIPNfY600D+MszSb
	RwTtMO5YJc15IqaHBwBgduYw1hTKz/Hha1zo4UEGSTu0IXDTkA97zN4czU7zAC1j
	XUcpL3H6hdwTqrQRLkDV9Y7llEBErvMS2AOOZ2WBkkwFmJfPecem+/bqoT0aRVDX
	M85J4jFOGjzhnCmFaA/fxcSz/6QCHZsVr6VmFfXPo/EzL4RiJtJEdEpGB056Duql
	jhwj0FUXQpHj8ODehhAbqc6VcLua5GFqo6BbZ0e8yVp7bU19S/Kn4nt7iewy/tAx
	bmaQeWAmNzQXs39P/HfU8H3fnMCuw==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010064.outbound.protection.outlook.com [52.101.61.64])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jbq9s3fwx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 10:57:32 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tIDsb2Z4QfQCjuz/1wY9TB9uZ9wFqCcQL64i2o16sb+ES5rZ/RY7J2AMDazUt8PGK0GMOVL3SD1hJunGoaquBCTTqGH6DIEHS9aL4arZvVazKJ5aDJHa1Qf+XuXsDuCR7aJrg0XFjk/zZ3AoXwuJ+N/WD25zd8hZB2cy3CKY4ZWhYZu3U+Jy89x7coQTIQWgbInQWhRjg5dP4miyPl4nrX/rvRjnmzUkzyWSQxge5sRtOjSO6iKHExyfQrUsNnWzzA8IdNVgzUkLuUG+SnyHCsbxX7F3ptBBjP1frexUiC59QbKEzO2BLNogXziDrkMnTt44oHiU8TDE0iSuUiEzeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8Qo0iHuaYUoRZiTZjnMMwtIjY09tcNuX6g9y8MWfz+0=;
 b=jo47mzhEzaWFzCnBAAmJcEIFJHivYeoBMVPflKTmJ2q+Eau5FixttKzZPNmmkwgpLvGy3DVbOPSt0BaGGc+EgCXpr2QqdJm7HbZI08gOPn351u+cKLv4v3NNWEVV0LAp2NYCAujrhJ73rrPi1o5nXf48Z8kh6FhSBvYncWMinfPgb/11xLmSICl/ebqJx6M/oOzYGQ/kELrxMHsHoeISE47IJM6G+jzLw5aoJBhda5Y0zsuyh0XgTapJR2F+p/5ScpKeFw+JOIA+8VfdGRmQ/ZaZjCxgnpBTyzYpfSz6A0BYZMlcefZ1SjIJeRJjfmIwNwcte4UANxCvQDyvwqdrrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8Qo0iHuaYUoRZiTZjnMMwtIjY09tcNuX6g9y8MWfz+0=;
 b=FIvJMut62NIkTWGyXEgcRMq/PYOynNSAbujrbo+Lohh8tz1Ga55CegOVemlRmFNUU8HypYACysgY0DX6k7lej/x0YE/kYWyMB6+8g+UhfmFdua777XIQlXYsY4wz9gnL7Y2qVR1i2EV1Yhytip9Otp01CBiNEzDTjreU8vfLq64BBBHzGhQSRaKocK3GrO10k8eqWs+C08c21rTD5PpwjPqUlcwB0mxJmu0Lq20BGmGOcmAC5PpERlkcEDw6iVxS7j4nfWgHYfrEA9DKYnIq3H31KOsi+b/KBM/8N/Y2toeVuz1CYs+ByoMZuU1ZbVteDEXnFBgE1WJLSwDd5LWMJQ==
Received: from BN9PR03CA0282.namprd03.prod.outlook.com (2603:10b6:408:f5::17)
 by DS0PR10MB997579.namprd10.prod.outlook.com (2603:10b6:8:30d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 16:57:30 +0000
Received: from BN3PEPF00022BBA.namprd04.prod.outlook.com
 (2603:10b6:408:f5:cafe::45) by BN9PR03CA0282.outlook.office365.com
 (2603:10b6:408:f5::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 16:57:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BN3PEPF00022BBA.mail.protection.outlook.com (10.167.248.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 16:57:28 +0000
Received: from DFLE205.ent.ti.com (10.64.6.63) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 10:56:38 -0600
Received: from DFLE213.ent.ti.com (10.64.6.71) by DFLE205.ent.ti.com
 (10.64.6.63) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 10:56:38 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 4 Dec 2026 10:56:38 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B4Gucge957895;
	Fri, 4 Dec 2026 10:56:38 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id 57F749A9C3; Fri,  4 Dec 2026 10:56:37 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Denys Dmytriyenko <denis@denix.org>
CC: <meta-arago@lists.yoctoproject.org>,
        "Denys Dmytriyenko (TI)"
	<denys@konsulko.com>
Subject: Re: [master][PATCH] meta-arago: migrate to the new layer config format
Date: Fri, 4 Dec 2026 10:56:37 -0600
Message-ID: <20261204165637.2952511-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261204165343.33091-1-denis@denix.org>
References: <20261204165343.33091-1-denis@denix.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBA:EE_|DS0PR10MB997579:EE_
X-MS-Office365-Filtering-Correlation-Id: 22b46254-8a33-46aa-a3b6-08df5227ade1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|10067099003|56012099006|261026140227099003|261026121527099003|261026135527099003|261009223027099003|261022105027099003|261028144727099003|18002099003|22082099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: 91rC5l3bHn0xCfiSxkEXSsa0DZfPZdWlRgJefCodKXSMYWJiU9tNxluaQsBYAms5Y6KK0ajr0sntNqoL7MHzguS5Em5vR4i9Ztgm4p721B+PDeaiilunSLLU58+dBk+zl/f9erUmtLy2tVTC69p0AIQEUuuZHY4uUt31fj5T034dy0KFI9nsPq86blWyscM0kN8P4dIpm+qITXDNzwQmZIpwd7HTRijGHw7pmbsOJzMslL6HPAH0I6vNvk5THAUKj0Le1dHtk4T/icM/IerN0d3aSfuWozgCEe/7q5aRaolIT6eRw5SQhz29Qr4FHwjl+2pRh7ulGMQsJ1C4hx3WsmCLN8I6Q9ZvJ4Bx84cYpYzRLxoqZCzmjundfFHGTZRUs5+y35jcW23coXfdIBrxaqfwuxCg3T/Sfm8H/4V02vCgj1oJPPx8tjQBilqRrSraYDUuXMbWO3HEx8SrOBQWkvo9yCiuqGNtVmQemhCTut8b1OIf1nkpKXy6pzo+SPf+Zn36Sk78kL0G67arxZIpEQaxI6bl4sRoq4zNDtWI5WWHLNIRhp+CxpUR/655uUsKkcqAe0RawN3iwfwgY6ejjnMS9ge0WWpeP0FyokdJtRZwYJc5rqkmx6nSzay+WDpCpxpRd6ojrsx4Ypgice7fXQ==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261026135527099003)(261009223027099003)(261022105027099003)(261028144727099003)(18002099003)(22082099003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: neDuQeVyRTwoIo5PxxfUWrw3uFsmRlrrEQXcBKPnMC2kVED53qdiG9xaWQzMSuHrnGAyXm4yYWmk25Ul+gBCPT5/jgd7z+Tqt/bsW42TOyk2BujQM4EMlTIk0CJ+61iw2cHxdQcuJ6vGUFu2318Aw1PzZVzxQnO37lTuAxuxLBsVxeletXu6ky4I5p2Au8b+OOqv6ryvw6xL6VnCwTSB6RVoVyqBzR71lKlbBRZ5baBTAFCLlphQWCMYakD0FfqOxFBAz7YJ5Vyi2y8ubiel6t1hc533d8Dp3WHgNIRxL/HZAaSBCukJH4SaAU5M5h2tAXdfTj96/w8ce+j4B/kjfFs+P4Z6kpmO7w7YnAu13JCPnYbOt0wMtl3w193tzkU18aE6nkBGr1hdmw1ZMaH1jADrSyomwv4p3kXpuF6KWthHtUAtrhU3m+fDiiA2/EQI
X-Exchange-RoutingPolicyChecked: mmDejGxTYg6YvLRjsUrz92BCkp59LsydcAySlfEqDVbtvf/oK4RGam379X8bRhPzrPiXwHmnAEPOx5SVezngRSwJCdEO0qCLBKDviQ/eJ4xPr51qfMnFxd16/UZLEKYWUCGE1DCrqUXee59/L7RxpI6Vqc4y39NWC2F2uc3k/Aavk1Fr1WsuWGld1wQD1pspUAjD8cPq2LccvISSkTXE1IYdylJ6WmzTHS/MjlkptHd+qsCcGTHNoBkP/YNYPVQ9/YiQRJlO+3ZhDx5vnFLP419aT5jH9vdgG3mNjXMzJXT+izi/UIoJai/3J9vsS6I/7RxbMi6ayTflYSVtocW//w==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:57:28.3125
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 22b46254-8a33-46aa-a3b6-08df5227ade1
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BBA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB997579
X-Authority-Analysis: v=2.4 cv=TrJzFzXh c=1 sm=1 tr=0 ts=6b12f0fc cx=c_pps
 a=0b+utHCzfji0ILmZHHcyhA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=Vs-ZokuVWRQA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=iGHA9ds3AAAA:8 a=0gcC27t9AAAA:8 a=k-42gJp3AAAA:8 a=sozttTNsAAAA:8
 a=USpkkhP5lkLhEoEMmAsA:9 a=nM-MV4yxpKKO9kiQg6Ot:22 a=f5sM90hAhNS9OGT-JDKn:22
 a=uCSXFHLys93vLW5PjgO_:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NyBTYWx0ZWRfX/Pj7DKyTVB5C
 B4T2skVI6wxzME/+bUL3Q1KkFdwoGpPbPV+mxiPki5TDbt1IeuJc6AiYHHdu945ImFLK4GiWoim
 g/f6/P+GjomY5McurZQaoC/zINSYDaI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NyBTYWx0ZWRfX5DGIjMldapBD
 98mqhXcockEG31lQrswtwaFlgAM2y1BnW88wc43nKtbiKwQDvSCO+Dw7g76LU4RBxkooHKhjBWn
 mOPn7fJlMvZkYxnN2WItAerSFTpRZaTMJYhfR1WGzPNAPL1i8k/ykfg+iDOcp+iZYFXcn04FeNL
 Rxfhn3Mp1dQwGGpqPZJdorRwSE1iMdNTs177NVml30jDE63bq/+wNAOZyZIOxVUzKXbIP/PvgNR
 We7lRS/5PSDpedYFeNTU4mJkm3m3tcRrVfBbzYLk/iMxbErvPiun2xl9zjH/wG4DB2MwtXvRTN1
 IX4+lswdYe2wXSWJ2dJhtkUy5iX7BCn7+QCoSzRHIw68BY4TyhI55JMFC9EpGELpexIjpBVcLj+
 mATOyTt+SLwI/YaiPgKBtbgZcRkhdl6+jstous9UCLKMaSZUry1aSIkIw5WDlBQavqcAkln1NYA
 u86VaM2Wa6AqJL6ykzQ==
X-Proofpoint-GUID: AiKIvWSgkgXUfCiXKT5scZ7Z7j9z95YT
X-Proofpoint-ORIG-GUID: AiKIvWSgkgXUfCiXKT5scZ7Z7j9z95YT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040067
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Fri, 04 Dec 2026 16:57:43 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17786
Content-Type: text/plain; charset="utf-8"

meta-arago / na / 20261204165343.33091-1-denis

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [master][PATCH] meta-arago: migrate to the new layer config format
    WARN: Missing Signed-off-by by sender in commit message. (SIGNED-OFF-BY-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [master][PATCH] meta-arago: migrate to the new layer config format
- Submitter: From: Denys Dmytriyenko <denis@denix.org>
From: "Denys Dmytriyenko (TI)" <denys@konsulko.com>
- Date: Date: Fri,  4 Dec 2026 11:53:43 -0500
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: c39de586e445c76afe4532274f72285bc3190c0a

Applied to:
- Repository: lcpd-prc-meta-arago
- Base Branch: master-next
- Commit Author: Andrew Davis <afd@ti.com>
- Commit Subject: wayland-protocols: Do not add wayland-drm protocol
- Commit SHA: e9590d8729ba5982bd2f9da36d56c1a52ce5ef21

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



