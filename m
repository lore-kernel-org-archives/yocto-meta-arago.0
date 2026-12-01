Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12155.1796136089998943023
 for <meta-arago@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 06:41:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=EEfe1kwt;
 dkim=pass header.i=@list.ti.com header.s=selector1 header.b=vxkQoAMC;
 spf=pass (domain: list.ti.com, ip: 148.163.154.28, mailfrom: prc@list.ti.com)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1MF74101263;
	Tue, 1 Dec 2026 08:41:28 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=dwRuuzR1lfGPyxhp2TOGLm/Gx8C+pcZ5mO63k/V3+
	rY=; b=EEfe1kwtzKkkc/72IZcFdhl5eiswMQFHiEoxofcuc0foNgvR1XivXRl24
	c/i1Bb7DZ6XyKtrg4zEbfNNa1Yq2CbO5DCGLeI9TFdi/Cy4drjfsaoNSk6o7l46c
	OWiQlIZvkrA9E2ZIn+at9bsjFQfPOp9RRm5QnuduJnbA0Mgc6s4jQvezfspHkd3I
	YfpDZKe1riIVPzZtZYmkmI3c3V/L8FSwb28PHZnnPX5V4Jzt15DV2VayjpH7JiXC
	YBiDKsIM/IruhICwgJss+h3sep5w3Trum0oBxY0ADhdZQAwYcett5L5dCUWcjpIw
	D2K3Py+/IBEob5jB95PgmQr1AKrMQ==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013001.outbound.protection.outlook.com [40.93.201.1])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j9q36b0rw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 08:41:28 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bWDNWpNHwWfc7Ra12un/+YGIL5sqVqyQW2OomWPDJGtMRgY41pakdM8Gqa26zeyGOLkrIeCccHBmVZAaXtNteZK8EoMY/cUd34OocKDKYNB2BammrNLQDfylRRyaHCNe5YAvYnTbah/sE7euUuUEIj8Kx/5Nx8xxTLwEg5S9j2aZPF9+gFEB2PsIn/uj0X0rSOWEbLEqDo3Dl+rmAGxb0HSNISve90soFqzEY24MiODxY7Pz+e2/T/XE+aJaOtiNH9qEkMYE1uAW4Do7EHUGZzDYdGVWnHPmwt5zpUYg0WiWJ+JgfRL48hTduWY+X6t2IJtqnXd7Y9ZX5svYrAUDmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dwRuuzR1lfGPyxhp2TOGLm/Gx8C+pcZ5mO63k/V3+rY=;
 b=P9XHvtNEfuyJgjJgPzZKlRo3+XbVH6yiY9CnqEc6jc4QtroJ2jwiJY428vDpgVGD6ZrecKnPtRXKdRYmK2u8crtM5sTYsD2Zw8D7wrA1KiW//cijdbGuCj3NRpXcH7ttNQrXiTygsC1G7sN+WKsc5Sn0gz7619OsCxMDV2BYRB3CjPzorVRd44hEqVOk7JrFPIQq1zj30CavmIN9Rz1KgYhK2xhQ0IL2pgWbyLQ1GC1KthKgkx9OGdLc8qQVpbfc29xKiZJpbxxrYAl7e9kW23JGIVpC1STJFdKpXPoJFRTqzoZzcx+U99PSlAMpfCbe1NZ77xTkUXc+IcSNEEkrgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org
 smtp.mailfrom=list.ti.com; dmarc=pass (p=quarantine sp=none pct=100)
 action=none header.from=list.ti.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=list.ti.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dwRuuzR1lfGPyxhp2TOGLm/Gx8C+pcZ5mO63k/V3+rY=;
 b=vxkQoAMC0pJ3a5FM25eZg4tFoxHBotM55VVnZ2INBS7bnexdSmbHPue/+j/RO/f8r2xH/91rO5//U21ozO3PdMfKwjjeFW1LpGWHafWxIvm09GCy6O5iprymhwt8FuH9btcVR303LKeaW4W0lwcLyGEvE5CDo8j8DuninJzZwjUB7gCflX+0JNZ3TdsLG/3fqTSlTreWq71ByA11hDQ7pJzzXp2xEm9MCE2OqFiHcawwOPY1O5CR3EELv6rTRhjlvtq4eKBVC8m8RULQu4bKeccJL1sdWazubvQCo4nPHUA7l13FQ2hMYUvkqdMM0UBWWqRREbh5Kb6JtCHkixhtdA==
Received: from PH1PEPF00013315.namprd07.prod.outlook.com (2603:10b6:518:1::8)
 by CH2PR10MB4134.namprd10.prod.outlook.com (2603:10b6:610:a7::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 14:41:24 +0000
Received: from PH1PEPF00062F2F.namprd03.prod.outlook.com
 (2a01:111:f403:c95d::f) by PH1PEPF00013315.outlook.office365.com
 (2603:1036:903:47::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 14:41:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=list.ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=list.ti.com;
Received-SPF: Pass (protection.outlook.com: domain of list.ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 PH1PEPF00062F2F.mail.protection.outlook.com (10.167.243.136) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 14:41:24 +0000
Received: from DLEE208.ent.ti.com (157.170.170.97) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:40:56 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 08:40:56 -0600
Received: from fllvem-mr07.itg.ti.com (10.64.41.89) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 08:40:56 -0600
Received: from fllvdckhpci031.itg.ti.com (fllvdckhpci031.itg.ti.com [10.64.72.41])
	by fllvem-mr07.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1EeujB124040;
	Tue, 1 Dec 2026 08:40:56 -0600
Received: by fllvdckhpci031.itg.ti.com (Postfix, from userid 60899)
	id A4FB69A9C3; Tue,  1 Dec 2026 08:40:55 -0600 (CST)
From: PRC Automation <prc@list.ti.com>
To: Ryan Eatmon <reatmon@ti.com>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
Subject: Re: [meta-arago][master/wrynose][PATCH] branding-ltsprep: Change ltsprep to ti-7_3
Date: Tue, 1 Dec 2026 08:40:55 -0600
Message-ID: <20261201144055.3728756-1-prc@list.ti.com>
X-Mailer: git-send-email 2.43.5
In-Reply-To: <20261201143727.4160348-1-reatmon@ti.com>
References: <20261201143727.4160348-1-reatmon@ti.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F2F:EE_|CH2PR10MB4134:EE_
X-MS-Office365-Filtering-Correlation-Id: 44720515-74fe-46ed-f069-08df4fb92c8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261022115727099003|261102123227099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: 37n1r9mW41rqCFRGzsWJuSnIZ29J8Q6LX6GV80PpSnCKsNmRmH3vjTtsjKwRoFVIAV/sOXtDSqUivRD6KdWiMSh0/5aPo5LwLjfGy/3yZK1qLV3MHQaFnFdvb8gl3lBK3sQwNkLPfzr+upiT2Gtad7VACXNLmCMGYMzAIC+wEAF7K07PoV7jUZZZjJv0Us8fwfCb7CwEj0sCKQVmBrvymkNwXRDIY7sRv2scPXArp6jKX+8Tv2tsVNsQgFzcT7Wrnb2K6oWKrJqdDdCc7bpfe8pmd+bMJA5sBtqZyYSIS0NRbf1cHL5DffBjynWjJ8m2bEWSoRKEsvN/W9qycZnLPpXWnrsqekynnK2frvIs2wNaRHkUP2QGZZ4PslTdoX/mb5J6bVh/L5y6tu7w1Val+0A3/wiFH10ASNV6beSp6tQmMVcJ7HKx8pfpSHpFmCIi0Jxhqf+R6B5G3MhJ4/fzxIVhT7shBaKpRZ9vjhnafI07tXVwjGneyjCGLyQ1XUYnELxXmQmlsFz5AIGVA9Md0+qUV2h0X5arDCaqCqtITA/FCWbfneGB/zyvfDFWSyuFwJmRxLE2USbq4hJBmiij0QMb4STEACV4ZtYQIEpqD/yLr7OTuQldVnXzF/Eq5jnCmGUzm+t+Gz4+Ja4pxS657w==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261022115727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: zejfbN7cCLzfjViHSl4q/+MVvpC9AKiXd7Drz9wDka4dUkQQkV5zQJqdo2uJfA3rqb5RSm6zpBrfdgYyX6i1kna5QnO8VCOk37dK8k8TK/rh/OGq7y8fEV2unsjlEnIGWxUFAjx/r2JztaqiKwd1SQYhnp7VUk+OZ+vc9xWgIKUp+NdbTSl7Av0YMxCZRoTrBsOhgEiBnv/6BSFpPsHI/vpd5J1kaTaUIRd1HMB9jqO3O7hUCie7AuzMV8IHALzaTnvl1zdv0cVEGLxcqjMH8Qfx5RW1VL8SoK0jgmS6Pr9xZQhU7mtQ1mlBorOMRG+4AZUnjRnmXK4iX5a+T5C0SJRAxIgTN6M0O9A5m4bcd03n85zWZwUjP7UDRP4+qHnXdAebD8RywMJTyruT6sIis3X+30IZHy2c82evt2H7GBHTEYu9TABLZjRT5hCryU3L
X-Exchange-RoutingPolicyChecked: JyNsk0Tgv177vrakorXPqYLjfnccRX4VdWEhGKDe33Eewvh0vVt5SC8zEmVPgLSgHCsyShENmjSeAT9dFx/OtOBld6GJzElmqrAQrBxNGgY4JRszNllIhwPT/hvNrGSpSNxRK0m/0nuoN7h4oLae0IkaIJwdgMxac8fgDE+IezFmXa9gfAS8Y7lB8VYWD39HLTAUMo21pOLMdAdXuSefsbk68eDVE5mdiwkvnLCsIQn/OD6V1jkaVJbMLgShz66rcqaTD2fuG1+XyTvpagsmyJzZtkE6angpFf/7AJCgM88qR03uFiy6uDeMsBD4A2dHwsWawXFW7R7jmE4fOtqTsg==
X-OriginatorOrg: list.ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:41:24.3830
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 44720515-74fe-46ed-f069-08df4fb92c8b
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F2F.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR10MB4134
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX+sqbW95f1Vfs
 KKyf/EATDgEOWC83oo5hoG7Zw6+bt53oSG74lLmatmT00A1FXXwQsNRZ+h+3EjRyZnGrlI/2OJ1
 oIRDRnS7z5LKjU/oVmmpRbEBAjSHwwzP7zAMJTo9zXpFdKYWfSOLVgHHh6WNyfZsIcV+nYuRM2P
 UvgvUdvk+gHdZUwSgru+MQ3YPs1g9cxrRNlsDzdPSSqjVaRsgo4b0MWb/QBogqw3Ap4CzIhJFQm
 o2AvqUblBUv3rdUQRSIs5gNpWE4ev/X3e1T73h5lLjFohGdg8OgS5sCsMmMbiZyl0v5zW4uawge
 qmyXmntYOFINWTnHtQgCUxsrzNAPW37opKaTm/jhJXVLMDtvVt2/b8Dv6nixqNhDDcX3r0DyrWR
 yh/acZYpCZuhfBQft4TCn0l77qtckkccq/rLE05sAU2IHEYpCoE5ZrfIrsH2onj0JqJ7RRu1y4z
 L89qBhBexAHaYBc7Vug==
X-Authority-Analysis: v=2.4 cv=G62JgNk5 c=1 sm=1 tr=0 ts=6b0edc98 cx=c_pps
 a=/vFeFcp+ixIfR90aQz5jMA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=Vs-ZokuVWRQA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=iGHA9ds3AAAA:8 a=sozttTNsAAAA:8
 a=zbF36WHzadSElzptKMAA:9 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXxOx1h38LDeFg
 aAnD1WvietSW3KGn+Fo2fcEIPP5nh17mUg7aNzUoZ58FBxhbJTlxJVft9TqljV2burOXLGZkC32
 PrMKbblI5K9buRmPaVpVgqplARPiaLg=
X-Proofpoint-ORIG-GUID: EMmK-BHEASML83jR10dG0bFZmF6m9JuR
X-Proofpoint-GUID: EMmK-BHEASML83jR10dG0bFZmF6m9JuR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 clxscore=1015 spamscore=0 phishscore=0 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010058
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Tue, 01 Dec 2026 14:41:40 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17779
Content-Type: text/plain; charset="utf-8"

meta-arago / na / 20261201143727.4160348-1-reatmon

PRC Results: FAIL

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
- Patch Series: [meta-arago][master/wrynose][PATCH] branding-ltsprep: Change ltsprep to ti-7_3
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Tue, 1 Dec 2026 08:37:27 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: a8c305468f44effacda6439c9170c16bbf41f0b1

Applied to:
- Repository: lcpd-prc-meta-arago
- Base Branch: master-wip
- Commit Author: Ryan Eatmon <reatmon@ti.com>
- Commit Subject: branding-ltsprep: Change ltsprep to ti-7_3
- Commit SHA: 619147a3d245f840ecefc3f6ca0c393c8290a14d

Patches
----------------------------------------
All patches applied

wrynose
=====================
Summary:
- Patch Series: [meta-arago][master/wrynose][PATCH] branding-ltsprep: Change ltsprep to ti-7_3
- Submitter: From: Ryan Eatmon <reatmon@ti.com>
- Date: Date: Tue, 1 Dec 2026 08:37:27 -0600
- Num Patches: 1
- Mailing List (public inbox) Commit SHA: a8c305468f44effacda6439c9170c16bbf41f0b1

Applied to:
- Repository: lcpd-prc-meta-arago
- Base Branch: wrynose-next
- Commit Author: Yogesh Hegde <y-hegde@ti.com>
- Commit Subject: arago-image: remove splash for am62lx and am62px
- Commit SHA: 70a176bbac8034514d5eabbb5cf4f92d2f5790eb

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



