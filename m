Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11036.1797470230848161020
 for <meta-arago@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 17:17:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=cYj1zYs7;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=NZi2tdvA;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNtKNx658212;
	Wed, 16 Dec 2026 19:17:09 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=VxF0jxgC9/nGB0+YK8IIkwNtgTaaiDykrW2uaF/M0
	5Q=; b=cYj1zYs7k+Kmv8eKztoynUXXmAEI4HAdVd82L0gArljuKsBxs0r7+2kS8
	JaNRJFQRsTkz8zk8U6f8jbgEoL0KlDSMGMZuoOy551sHEiZUptPejoZw9Pu4rXMp
	pWK9IgPmixAwmDrxjGJ4sK+0Zym3HBQuAd0wgbHceieNoZfevjL6U6MDyD0I3kHF
	tpBKkYLv2E077XJzZXQ5fnQdYKaCb8GaqP6ND1RnyDlwELRbBTGSxPisONmsw2N2
	pWkeUfUWDErRMzC+FY8M9HF+sUDphPteISTiTFkkZFoD5wCgsyZI/cqUNFaA8ztg
	+2X2g5X6Oq4uPASrJPcNZwX2d48hQ==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013065.outbound.protection.outlook.com [40.107.201.65])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jkqwpn2uh-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 19:17:09 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MGTMPQqt0K1WneZjWwkJT/d3016HTeLE7qhT94U61h3yLwWhQFNDcJY1ZfjQRZeHi16Pg0QyRp8XMUpyodm1IDTUG5GcM9l+hDBAml03Py9ULX1YOvTliNp14+QXpiD1nrDdOjTUJ/d1UTFjdIJbCOa+WLaqvhVrG3u4SpkSeRykdIWmQDsuz326bMA6GjezWMCXujs8eX6kvzS17J32iCGbtSWBdgrHwofqCiDplrbQ6St+PdiXyyn4sKacLmffnvA7/tChKsnyzUwk9gmhd4y6LYQAr8Lwo1YYjUAWnjlmz6wNamcaT3E+ywma84Xa3L3b5e2LE6qes7KF5WuNCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VxF0jxgC9/nGB0+YK8IIkwNtgTaaiDykrW2uaF/M05Q=;
 b=Wm8PXWGpdNLeIKBIthPU4wdBWM3z2Sa9uelQyeHuBEOQ9Sr4sZ/OXKokOsGCmWbpZWESD/9tDGnXCc72DRc04igrEN5y0oQc/Si7BVhFEOkYLm7FycNcks5tOj9u83W6dB8vQx3Uc5GC+kOJ9fEcP3zixCIYtl2yhEQR8bLASCvxkIlIMi8ePR3JFSR0olJTM4Fn1Q5hvwuQLYlcVQOh13Rl/KoaWgqfU7JPQacTOXKkLNGVu4kEvSmdl8w7aZGyGMz/hY07umMWwMkAEBofGLRMXMjvK/26PkkKuVa2rUNNr9YKmaoWp9XiWRBMqUn4E/KrALhrQVBJZ/QRp3/gxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VxF0jxgC9/nGB0+YK8IIkwNtgTaaiDykrW2uaF/M05Q=;
 b=NZi2tdvAh7PVeUKeg4Cm6QJljplA4wKzITBDOlFxRvAdHW3YpJ9gigydKcXVuzyQEnVdO+IA55oKu/VhITNgXqjbTo+N9d7jK1LH92ZfXMxeVyfcYV68dP8WD06eJiNl/a1t+6OOkQxOoziSb1ver4vOYf+uwiFP8Q+fLe3MQlwJj9QQcEYi50AlMu0PaLn3uPWG8uLNxxZcjJegN/nZKOp1y1fBCSgTohyg6hnLJ1Zl8Mu9Ghz6snhe575EKvatRfgJqbpspx6gMIPe9sRG8hKiKh8r11PfuQA2aJuCFiwWMe5bdrLCDB/gLuU+B9DRHTkIHVq3w/tbe6CuKoSgAg==
Received: from MN0PR02CA0010.namprd02.prod.outlook.com (2603:10b6:208:530::8)
 by PH3PPF730141699.namprd10.prod.outlook.com (2603:10b6:518:1::7ab) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 01:17:02 +0000
Received: from IA0PEPF00000040.namprd04.prod.outlook.com
 (2603:10b6:208:530:cafe::3b) by MN0PR02CA0010.outlook.office365.com
 (2603:10b6:208:530::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 01:17:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 IA0PEPF00000040.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 01:17:01 +0000
Received: from DFLE20.ent.ti.com (10.64.6.57) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 19:16:15 -0600
Received: from DFLE206.ent.ti.com (10.64.6.64) by DFLE20.ent.ti.com
 (10.64.6.57) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 16 Dec
 2026 19:16:15 -0600
Received: from fllvem-mr07.itg.ti.com (10.64.41.89) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 16 Dec 2026 19:16:15 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr07.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BH1GF4a2473345;
	Wed, 16 Dec 2026 19:16:15 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id C3D8F9A9C4; Wed, 16 Dec 2026 19:16:14 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
Subject: Re: [meta-arago][master][PATCH] classes,recipes: Adapt to new boolean variables round 2
Date: Wed, 16 Dec 2026 19:16:14 -0600
Message-ID: <20261217011614.1074965-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261217011318.2044027-1-reatmon@ti.com>
References: <20261217011318.2044027-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000040:EE_|PH3PPF730141699:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a02345e-8db1-4e98-2694-08df5bdb746c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|36860700016|82310400026|22082099003|18002099003|10067099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|56012099006|261009223027099003|13003099007;
X-Microsoft-Antispam-Message-Info: Xha5SITLQLdZ7KTDCwIb/xpgecAKMPce+Pz/Iz9A3IV0uQ6vuVxe49hGyqohX0TDl6IFFRnyFbwyCwuv3iiLQA5Qowez61/BETQlL2DlFzJ/mZaXbnFqOrm4CVuudUugdP4UMTklbr23Lw2ObW8qijqzfT+UvY3VFRQEV4sE2eUccnlIrbBhqULAdBt/j2IsZcqPIRshUlmXeEDUyxqEnGRalqwipH1tneXq3Ph+GsACbycMwCawjNopHAJYV+nLX0rwjLK/ZhHq7RFWgOPHwNTcuucKbRYPYKYNlaHfxhgVaSyTb9yEv+nuMCpmPtLzyz/TLmSLtPbaSgF/I5SPyfxArHBggIm9hXMETJLZhreYkI4RmW+oGhmOS/+DIawIAZURWfQoz3pq+r8Pf8aGrX0gjGiE/iPuZI1A4XUnMBFBYc+BsnYSjUa6Zgy69ygZypnjTr5w1k8rIRY1+ZqG13vwo4ix3xmBNaB1ARh/KPVgMaArlBtO6/+DAZYpIr9JE8FVQlvPGP1JWQQRV0T25l0UK9mKTdFzKEEORgOM+OwLWX0o2gN/hErN2rr4GFuL5/dqM49NK8i+pnq3O5hZ0li3qZ7G59eIhM7403M5puqJzQQG+Skgv6HqPACqaGulTrN6HyAidbyHODNudWHUMUA/fsS0DF/gd/Jzguu/bGg=
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(36860700016)(82310400026)(22082099003)(18002099003)(10067099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(56012099006)(261009223027099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MHxt+pqo/MU6JSER0FME8Ud0y5a357BHHNTaD1BS3wF6OBzdCDkGeCMmjaCDhnFMFfpEnAQdS2UKoyOpEDVWe9bz3PJm4woOmDPwCd4afM82s/KwJC9pQe7Bj5r1Ye2bpK4/UFh2cCWujikJn2RYDvWEAKR7XJZlv9WnQ5x1+n8Vw/rGWHjHzCYY+jkoYzbWF8saaftmxuTInEV4JEgrYrU56A3Xqcx1JiL0vE4zo3uE5xnilaz45FcFqkNPFn2bbM1LPjQ+9jWmgmHXFMQm2X56b+bBE+a0fcL3sjLjzLD8sZlFe2LT+7nqTlw/uomAJ3z6yldyS8YVSy6CyKAjlxlnfW29J6XiRpfVi8VxhQIbaQj0+V6W33gY4682omw2NptgoM5FQlwUASCHiB4h5i3P4QeGOlOWQV+emrhONu2QBJCHBMtDt66xfqI4rYYA
X-Exchange-RoutingPolicyChecked: aPRnjOlZJ80MaL2U2IbPz/wDxud8DVi86HPFktH9FAqLpHwX5b70Zx9Nn8VtHlIBsTYiX8NaEyCZ7qVmzhinnet+oLl5wCEKOSNuzxVrQvVoE2Giofd2fBJ0c1WxoK8GrWvIweEKUXiSkQ9lu4WYwxKjss5bfPSN3QUvXeUF554e8UTUV/xebjXqwsuzyAy6lYGKBJi0VK8fOxBQvcoTSTRF29KXM5vRc7q6gWg03Obs6WRHz4AzKc0fhDtYmk4+aSDLTKz7C0Wirfcec5eQqe5JvxYdQOEiAte8VMAvjnVprNaa38il+7i0lzASZn2pzxMxaAcEAsXpvYlqz4kpgw==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 01:17:01.7968
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a02345e-8db1-4e98-2694-08df5bdb746c
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000040.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF730141699
X-Proofpoint-GUID: 17fA2vlr_BRG2Ocn_piR1JTbGmBrAicb
X-Authority-Analysis: v=2.4 cv=aKtlOr9m c=1 sm=1 tr=0 ts=6b233815 cx=c_pps
 a=GhmtI3pHzNGJg3++3mR9yA==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=Vs-ZokuVWRQA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8 a=U0NYbN4Itz2NuH0q-ocA:9
 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-ORIG-GUID: 17fA2vlr_BRG2Ocn_piR1JTbGmBrAicb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwNCBTYWx0ZWRfXw3s+3D65eiZC
 5QRm4QHLSaXUdQLYdeJ07tsQmvi+d6oR0MTymokr6ggstWR9mPJ4eXnRbt+89YT2UKOlICyEpUV
 S0/oedDDGk11m39gK7qbVMIJV0oitTCq/0XhXJA1q7zl8u68rjrZVIucnvgFf/Wc2SH+PO6CHO0
 jXoNGG4GFI5CcD/xgLd/Arn42lBf7WIGqOVpwjcFGA8yZcmY/t+j5Dd59FcdLWrR4FL1l/oZy9g
 b+P/AeVC5FyBWJOAYxwOgFGgQQ/Mz7EUj9+XvG7XzGKZGXBJVbYiaB9ymXOmkbNP9gn6WVfeZMp
 +V24VJ997TlFNEwzo8nEYg5dMIP1tdHiwVaLw3/OTBvA90YW/FDcQQJOsC6HFuxQllLOVpQfls0
 hQVweP3dE7mjtweVu9jQ9krGJ+QimcrnaHGS8pDGX2UOzQOI0Y87SrBuPvVtBZNMa5VoBQ0J3yF
 Ve2YAnpkIENpuFIL37w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwNCBTYWx0ZWRfX76EmqtUGGdQz
 uqYgYLs2+CYGIyZrjMZtTkhhW8Iu+X/FwQG3mq/t3HoqsYDlUvn36SSifipq8FSOvIsj+kGyEdm
 KVYBy4iVc5cIx5WwxaGdcuevJulyURo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 clxscore=1015 phishscore=0 spamscore=0 suspectscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170004
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Thu, 17 Dec 2026 01:17:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17813
Content-Type: text/plain; charset="utf-8"

meta-arago / na / 20261217011318.2044027-1-reatmon

PRC Results: PASS

=========================================================
  check-yocto-patches: PASS
=========================================================
Patches
----------------------------------------
WARN - [meta-arago][master][PATCH] classes,recipes: Adapt to new boolean variables round 2
    WARN: Commit message does not include file/recipe name: classes,recipes: Adapt to new boolean variables round 2. (COMMIT-MESSAGE-2)
        patch
    
    For details on the above errors/warnings visit: https://lists.yoctoproject.org/g/meta-ti/wiki/40887



=========================================================
  apply-yocto-patch: PASS
=========================================================
master
=====================
Summary:
- Patch Series: [meta-arago][master][PATCH] classes,recipes: Adapt to new boolean variables round 2
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Wed, 16 Dec 2026 19:13:18 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: e2d6f80ededae831af4a1a0e37a89ce686d8de6b

Applied to:
- Repository: lcpd-prc-meta-arago
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: classes,recipes: Adapt to new boolean variables round 2
- Commit SHA: 1195c3341abbdd034ee9b17eda59a201ca6c65e0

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



