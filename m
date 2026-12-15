Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3179.1797361582118335761
 for <meta-arago@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:06:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=pO/H84bb;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=mu5jFkQJ;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BFICeiX248939;
	Tue, 15 Dec 2026 13:06:18 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=C4pL2xdHlhxGM5kTDz6VcRDPoIhI0kI4BmYezKcjW
	j8=; b=pO/H84bb9akf2fZ2vqEvJAoXR8wbOgQKbvoc8dVI6uiKaYciigyOf6hLv
	Pu7Kof/OvtCaTFCDMv7jE0/GuvjpGJuvtOfo4wtpJTh4mAcCwd21vn1XPi41RJ/p
	8zYr5rbw/DtG7Lv2ZaCzJAwFOB/QkFglxXcPm70Oz96hupMqylUytBVPv4vuCzzn
	kLYDW7DW4CqLquf3s9y8fAich9SKPxs2XxfsxkcNDVIjOj28qL0LwCbxDf+T1USy
	kFdT1TzYfdundA3PKfcYpVBaYH/PgNXM9F8Hk18RZIAeBI1hDBwLaVBjQCRXgvPB
	sg64CCTZYsK9Wt6pZi1lmYTY0owCw==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012070.outbound.protection.outlook.com [52.101.48.70])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jk2sfkdmm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:06:18 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mSKy0YYeMJVqz5gpVZreLXO1hShtzgOCBBUglTkBV3BoHJ6d7xdmFY2A+VOMq5vZfLKuMTfguOYmIMCwtzNypgY/tugIf05l3AJJhwZfjxWSn00hXIGKDeWFvwOK67YbCwXvF7pWsnp0fj6XaZwN0iifhnmsx/zTm+Gs4TOST2ISzkcgg1//M7rkpNHRpLTvY6oHR8bPCDh1OgHvcHYWL7sqQ3lcoHjXAw/GSbEpmzi/klyP+z3qCk6nnyjyPj2WSQdnqERHYb8B7tKr5VCmZb1xxnrboRF7GrblK1E7ma56lBwgzfKOuxgd7eI7Nvijtf5YOwN5wfX9L3mVrL9GOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C4pL2xdHlhxGM5kTDz6VcRDPoIhI0kI4BmYezKcjWj8=;
 b=VPWAZ/mCRBdWFXQP6j6TNz2+m/y2lWZQjsJGbCAfQnefsNmTF2c28VJfo+VkHbnBQOEMNTBpw2qPexKYcwWDxPBx+S8keMXWKuZSJekFOGlwjKVxZOOwqLCgZXo20UXFg5Bu/CWuQXJF0fDr7jLd2zQDzVFiQiAoIAWVrBx+nTx24ZM/o730A1TW2YxAAN9t5R8iqiLlRcs6j5CgMTfgl2AtPo3ihTvESCFyc61NxJbr4MgzHOICGqsO0Siqp8q2xLbnYRhIoi7UIJ5bg/60VUs853GK7jirLYEgGMMbls3irGj3mDInTv3/AgZoQrNj6235+AnHq+kOJBeS6AO0Zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C4pL2xdHlhxGM5kTDz6VcRDPoIhI0kI4BmYezKcjWj8=;
 b=mu5jFkQJHeQ0hY2lHJq8UXoEFXLCNQcK6GKKauqxROgzrFJjyBQCeYeoPwzfCYi9sjM/4NJe7Mbhqqek6yndtC0d7Hjeftom/OHu6N2BueD556R08dHfkd+FhafHKEbfDeu6HCUscO6hAI6Zy/ZtsSzOXhz1WFkB4lIl2Eg1RMw=
Received: from BN9PR03CA0481.namprd03.prod.outlook.com (2603:10b6:408:130::6)
 by PH7PR10MB5697.namprd10.prod.outlook.com (2603:10b6:510:130::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 19:06:15 +0000
Received: from BN5PEPF00046987.namprd02.prod.outlook.com
 (2603:10b6:408:130:cafe::90) by BN9PR03CA0481.outlook.office365.com
 (2603:10b6:408:130::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 19:06:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BN5PEPF00046987.mail.protection.outlook.com (10.167.245.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 19:06:15 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:05:42 -0600
Received: from DLEE208.ent.ti.com (157.170.170.97) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:05:41 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 13:05:41 -0600
Received: from [10.249.64.135] ([10.249.64.135])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFJ5fpd2042489;
	Tue, 15 Dec 2026 13:05:41 -0600
Message-ID: <90aacd98-ddbf-4fac-b28b-f3f5fb1114be@ti.com>
Date: Tue, 15 Dec 2026 13:05:41 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [meta-arago][master][PATCH] classes,recipes: Adapt to new boolean
 variables
To: Denys Dmytriyenko <denis@denix.org>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
References: <20261215183850.2604795-1-reatmon@ti.com>
 <20261215190208.GN6542@denix.org>
Content-Language: en-US
From: Ryan Eatmon <reatmon@ti.com>
In-Reply-To: <20261215190208.GN6542@denix.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN5PEPF00046987:EE_|PH7PR10MB5697:EE_
X-MS-Office365-Filtering-Correlation-Id: de721759-3150-4ff1-1037-08df5ade7e13
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|82310400026|36860700016|1800799024|56012099006|4143699003|261009223027099003|3023799007|18002099003|22082099003|261026121527099003|261021123027099003|261026140227099003|261102123227099003|261028144727099003|261102130727099003|261022075727099003|10067099003|261021121427099003|261022115727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: Ny2Wq7lCVaNaywCMxS+H5+Wvfz8H88dvvulfqcaOEGGSeLhQnFQZda6R1l3vwvT3kB8UTbvN/t9Tgzb2142+1Hl/tLo2Tm+yU06UGxYV9+dqfO8nUZQvaRdytHsLSOI4sx8KgAv6OiSILlgc/G3H9fcmmov7q4AQvdkq51mxxoQNf0MP9tkUHFl5FNgiJdfYhkf7QuP+tyh/GmmMM5DfdXeDFV5u0Ijysqn5cRFmXLUq4icMHHjsGgYcrEE2Y54bW4XxeZK3Ec3a6Ceq4UJ2P8O2R4hN7EOZXLI8A/cB8xhxuKnQwDKTK635otXOe0IBZruaZWu/WPhQm238bJ+NKG48lw5zcfKA9wybbMfzhTdeki1ZzsLmhx+/lvaD8zR8e0UID63dhp3povqHrgkFFx7YEv/29qSbxRPFK1e50yNF0tAbc5BA5ryK4zj8EEphcwIlvewIRx4iaeZTOk/LTxcZrnbLq0E9/Lz7U9TyUxZ4qw1O3rYn9XlWEoj+1oDq7k7kp4nkqz3cMtSBnns4k+s4HRf3nPV9D+BBkUjluF0pfB0M1H6hbRjR00I4lJywtlJgrEPrx9rEA7oNpiFM14GteGzPDMKg7kgi8J3NGY3O2J9mzomc4asFneQ5axjixUoDwa3on0gOihE+V9IFHLHUI0uhG2uMcib7ELbgRPo=
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(82310400026)(36860700016)(1800799024)(56012099006)(4143699003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261026121527099003)(261021123027099003)(261026140227099003)(261102123227099003)(261028144727099003)(261102130727099003)(261022075727099003)(10067099003)(261021121427099003)(261022115727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: BLxcac1pCnEPZwIw1R5dAyGZUFqYfKtFVAA4TfJmkFrKpYxEJB5wL1CzRHkBs0au0eCyeAq/yaMN9J8S0XPt8px11vIvBfrHv21FIRl9YRaXOFJ5K4WG/P8XeE/2pyBlQcah17sLESjFBoFTM9uYfO1McAZV2DhxY2f8U6hb8jb0SQW+QCBIWpTAUTtAp4z/u0gcpG2eCjU/yy9nRSyHp3mj8ks7Cjk8lEIKdE3wMii/xypeQDGKTarcau0uj7op5HwkSwFUgsIvb23Kuqjp27K0jLW9Sn8QsF2xzistJ7Yqv7jFnPNDKtBl2PN5CD7uShiSgjY18I2OL+EfXX1+kORP8ikw9HrKKkFuSUO3cuXPtark6V/NaAHYzuAbQHkoApSHYsYCEruK0yU4mSGijkzBF8iZ6D+SBwPPAjigQ//RLst7tDJ/KEmyZHEzr67E
X-Exchange-RoutingPolicyChecked: M1zYmaT21DAWBJFkWOkmRK03WEYo6T+t3acnOzlgpYfuVrxSqASrl16ikZ6MzGOsU7+2QNeV0Zi2eJ3V7f+Au4D0DKpXZIj0BtzHdPTc56hYIHijhle6QqpttyXfI685Wg2wgDFlvIrg6gNHePtHASkcnxvRJghacKVaL24R4QI+YZ4WmTwU1I5l4bSjWt1uphINpXoeypByOXaOj8LhE9cXy/dDCPPc6vtRNyjeZhR7+WNo1O6yw7QZbL8w/VO62Wr6LiJhRVqjLfwSh0/fovsdaGNM+UL7P2rkw8+S3HUTd3A1CeIkrQAFOu3E2b/1s5hJu30WbJeye53CmCKzJg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:06:15.3059
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: de721759-3150-4ff1-1037-08df5ade7e13
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN5PEPF00046987.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR10MB5697
X-Proofpoint-GUID: s_v84bRS0SGYIVZy6QeeSbMmCxFjZ9Wu
X-Authority-Analysis: v=2.4 cv=YIAKWhGx c=1 sm=1 tr=0 ts=6b218faa cx=c_pps
 a=037dmpTZGv+Xy+TtntRLUg==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=Q4-j1AaZAAAA:8
 a=sozttTNsAAAA:8 a=ug9cDclaYmBox_rJxCkA:9 a=QEXdDO2ut3YA:10
 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NiBTYWx0ZWRfX4PSgoB2jXFKY
 tRKtcd5G3NdjTDEUvVmrJ7WT01Ecv3cTI1j88RMG+oa1u9PIIhjwP76Avn2GGd5Tl67v0VCSdsB
 NczC/xi+MxO4C9kunSiDIj7LDi5OLvspNahbRRJvtw3y7hot3iB6785HOPxbAI2U3oK525gGuyD
 aMIYeonimVbQbSZ+7PXMDjOoBl88iBfkMZBKyJT6oBgH1xUIkUPwk9ZECI/q2X3kz2fGydlR3cm
 +ugyIRlGpvfYf0V7V6G9bf4KqHSRhji6bBeY+l/b0KKEkB5/1n8uX3x5Z09p9cGg4WAtRubr3Tz
 mTLlW5ONR1w+Zmehz29xPQCNqm0DCjFMHRNsj4NkQxYrkqCgIFYKWL9xF3gJpjHs4TpNXiwVALf
 v3XGLBEZFA9yPH6agA9M2kArtTWFwZ1w/mv+JPneB+e7MRvV/QeTr4u3dMqL9nXW1GSWSW4lwHo
 csnQbjHBg6H4zePX4wQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NiBTYWx0ZWRfX69ZZ8pIo1ik9
 IeSpGW2fzTCDux/1at1agOxAWhQCDlASdnHVeEMofRtmEF7h0uulXQArwiUIa4RXvMH7LR3kDZ2
 dfkbQu4V/I6PsKKuAfFYfH7Yxb+3/NM=
X-Proofpoint-ORIG-GUID: s_v84bRS0SGYIVZy6QeeSbMmCxFjZ9Wu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 impostorscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150076
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:06:23 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17807



On 12/15/2026 1:02 PM, Denys Dmytriyenko wrote:
> On Tue, Dec 15, 2026 at 12:38:50PM -0600, Ryan Eatmon via meta-arago wrote:
>> A recent change in bitbake [1] introduced support for boolean variables
>> and follow on patches started requiring the use of boolean True/False
>> for certain settings.
>>
>> [1] https://git.openembedded.org/bitbake/commit/?id=c65a1a3eb2ca0096b16050872599028a2873a3b1
>>
>> Signed-off-by: Ryan Eatmon <reatmon@ti.com>
>> ---
>>   meta-arago-distro/classes/tisdk-bundle.bbclass           | 2 +-
>>   meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb | 4 ++--
>>   2 files changed, 3 insertions(+), 3 deletions(-)
>>
>> diff --git a/meta-arago-distro/classes/tisdk-bundle.bbclass b/meta-arago-distro/classes/tisdk-bundle.bbclass
>> index 0d18f846..91973e16 100644
>> --- a/meta-arago-distro/classes/tisdk-bundle.bbclass
>> +++ b/meta-arago-distro/classes/tisdk-bundle.bbclass
>> @@ -23,7 +23,7 @@ PACKAGE_INSTALL = "${@' '.join(oe.packagegroup.required_packages('${IMAGE_FEATUR
>>   RDEPENDS:${PN} += "${@' '.join(oe.packagegroup.active_packages('${IMAGE_FEATURES}'.split(), d))}"
>>   
>>   # "export IMAGE_BASENAME" not supported at this time
>> -IMAGE_BASENAME[export] = "1"
>> +IMAGE_BASENAME = True
> 
> Is this ^ correct?

No.  My perl script must have a bug in it..  good catch.


> 
>>   # SDK images are unique to a machine
>>   PACKAGE_ARCH = "${MACHINE_ARCH}"
>> diff --git a/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb b/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb
>> index 0b98e2e1..0017e2a5 100644
>> --- a/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb
>> +++ b/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb
>> @@ -2,8 +2,8 @@ require emptty.inc
>>   
>>   SUMMARY += " (Default config)"
>>   
>> -do_configure[noexec] = "1"
>> -do_compile[noexec] = "1"
>> +do_configure[noexec] = True
>> +do_compile[noexec] = True
>>   
>>   do_install () {
>>       oe_runmake -C ${S}/src/${GO_IMPORT} DESTDIR=${D} install-config
>> -- 
>> 2.43.0

-- 
Ryan Eatmon                reatmon@ti.com
-----------------------------------------
Texas Instruments, Inc.  -  LCPD  -  MGTS

