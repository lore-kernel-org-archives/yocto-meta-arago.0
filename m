Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2509.1797359882526535144
 for <meta-arago@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 10:38:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=EeU3UWkJ;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=CkT0goVc;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFICgwb2155977;
	Tue, 15 Dec 2026 12:37:59 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=tJODESNWE+AV5F/RyZ4rCUh9lCcJhhUG8dq3DAPrq
	rQ=; b=EeU3UWkJIxubJePB+EcUnKo6Cmk9X4vbrbkFaUUcSZUAZt9n7wJaWzQGh
	oZlL+eQtSwygrpEij8mNqtTZVoB2+xQSSXk/4N7fit8BjCQzIHr6wXyV5Vto7lpe
	O5EazS4a0Go8mrzFkttUp8zKNjOskcQib862pY2aL5Osbt2PhbZVmdrp4znyCXiF
	cqiMEC2R3I702u+jydc1iKWq17/Yu84d9L46QyPerAikg6Xno4LPuAIvbpc835UV
	1/ALBhEn+vKjhYenQ9+rk0tGsiw1J8G35O1qsPsqNsb9IiVSzWdbUQy5Yfk17EYQ
	D0hkAeCctrpq5QvL85JZtbSEiq3EQ==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010026.outbound.protection.outlook.com [52.101.56.26])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jk1ebukqx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 12:37:58 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e5wSdMAXORIesgraiEDp+1p8mGB1098KEIIUUqXklmD4GmhboA212CVp7AlnQ4+hwiI+10P+S+sYvVNIS5rcLcedY8YDeUVcxag5aTTaHfUbpdqLv6tm89BnYXo+65UL0CLAM07FtDvr6f/jmuAcG1d5mcVNcC8pu9EHDRjK/qNF/BLXChQ93hSduWU79h38btHKJ5f5uGiNBKwJEPtlEXLFkx8LjX4wS6Ds3bgj+4KzyTnn/qj8kIy4aCs1Pcry6Zfyw+yv7t6XjGHMWTYdXeCOrnEJDWSoF4RaQnqmdtrJWO8364rFRcBkUiehrpj8AHY4t0KtXvFIHoK4KAww6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tJODESNWE+AV5F/RyZ4rCUh9lCcJhhUG8dq3DAPrqrQ=;
 b=J2skZDoFbzonTt3ER3RaN7svuAN6zWHjrE8ByNRf389jtmo9YdxteP5w+/xkyu1WWwZgMmoLq2+J6mSfUqs3WX4AIHwR65QNahXSxcki8nqAe2PNKbqDgABxIfMm59xYBxOnpqSRR9W7qQIyRkChSXvxtdZPN+7PIgymQlBUrqx+lOwaXtDHdMkFcMAHV3aGq6FlhOqV+TNJvJEStEMabso6C1ICJYkhJ6RHx3qY37N56ltpFjhltOSLcsVHlAX6J8bx2PLOsbVpPIja1V6PVgSg0OW+MzdyNKQKMd01p/SQulFnIucdsucdef1sMsLFMxz4RuVAgal0Zia6NScwsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tJODESNWE+AV5F/RyZ4rCUh9lCcJhhUG8dq3DAPrqrQ=;
 b=CkT0goVc58H7t1MwOy0kJoXLgnXhbTosdmZZPHk5iQP/JJ+OG8RBaphN/p3uE3bpifq7DydDMFHrL04/kIFCplx4t7lgowzpTC/9nmqsRzt1MuL50l/8wk5qR/vZGgmsNa3nCt1UVT0vXjTouOxAaa9Hn6+YLd0VKBwDowxMRl4=
Received: from CH0PR04CA0047.namprd04.prod.outlook.com (2603:10b6:610:77::22)
 by PH3PPFE1281F37D.namprd10.prod.outlook.com (2603:10b6:518:1::7d3) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 15 Dec
 2026 18:37:52 +0000
Received: from CH2PEPF000166BB.namprd04.prod.outlook.com
 (2603:10b6:610:77:cafe::4b) by CH0PR04CA0047.outlook.office365.com
 (2603:10b6:610:77::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Tue,
 15 Dec 2026 18:37:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 CH2PEPF000166BB.mail.protection.outlook.com (10.167.252.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 18:37:51 +0000
Received: from DLEE202.ent.ti.com (157.170.170.77) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 12:37:15 -0600
Received: from DLEE214.ent.ti.com (157.170.170.117) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 12:37:15 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 12:37:15 -0600
Received: from [10.249.64.135] ([10.249.64.135])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFIbEow2002183;
	Tue, 15 Dec 2026 12:37:15 -0600
Message-ID: <32073d50-7f90-40af-8d86-5ee73571f7de@ti.com>
Date: Tue, 15 Dec 2026 12:37:14 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [meta-arago][master][PATCH] arago.conf: Add native overrides for
 pipewire-jack dependencies
To: Denys Dmytriyenko <denis@denix.org>
CC: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
References: <20261210141531.4136280-1-reatmon@ti.com>
 <20261215182532.GM6542@denix.org>
Content-Language: en-US
From: Ryan Eatmon <reatmon@ti.com>
In-Reply-To: <20261215182532.GM6542@denix.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BB:EE_|PH3PPFE1281F37D:EE_
X-MS-Office365-Filtering-Correlation-Id: 716e04e7-8996-48d9-e532-08df5ada8682
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|1800799024|23010399003|36860700016|4143699003|56012099006|3023799007|13003099007|22082099003|18002099003|261021121427099003|261009223027099003|261028144727099003|261009220027099003|261026121527099003|261026140227099003|261009221227099003|261022105027099003|261009223327099003|261009221727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: xo6auKgfwi1Kx5JRcP6T7IXody/1A6ItD2ZYhmAbdN/w4UPNkjlkYUNVMRe02IHAI8Hzjsw9VHtpImtn7zKX5jSrRQsDtypUoGoPkIFCUqF313LypGxtfnUankGjQ3/fO9yPXpSiVPcQFQx/2DdYCOCdltvSQFEBL1Pl/ZntRfzlN3KKDrKZKiluwjWVyeM+/JH6pY0wOAYcWB+1pMGuIIRQRkFqYpA71cbdQtGBhK5XaI5+AHYbs7C9U3u2ZW/OqtYZej7l08yImxVNiW2yvFbm71oby3vqRHjhCXcNn5xy82/bE22tWinyAYZYiusNNFJoaEzdXAQdUZozUsg8Sz3bB9E7PuCLwMGnd3E7tbfW6CdcNYny7He4AdkGp/C7Pn9fCZHTk7yAfU91NITL8UU30a45/iMVL7gcomsvPV0CWWkkUDGTQVtYRuSpN3EbwIR67CDhnUID+bafpKVQVpknQdCSpThHJ2+usVXwPKHnSZgh7IA7QCksPtJmKJthOekf/44qjULj//SjRz7wjcGT1uzXzYYRa3p+u3Gnk0bDuTLZkgBqm6BpfsyfezNDUV+08jzQ4TJcpz+u0aOmhNHRQlZhKLC/hvsDFe1JagIwPfRTZQwYrfY169B1XXhpsHH1XWfD3ltkQbRR+84iwjVqLOD4XvOC+suctr0gYiI=
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(1800799024)(23010399003)(36860700016)(4143699003)(56012099006)(3023799007)(13003099007)(22082099003)(18002099003)(261021121427099003)(261009223027099003)(261028144727099003)(261009220027099003)(261026121527099003)(261026140227099003)(261009221227099003)(261022105027099003)(261009223327099003)(261009221727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6LMG769taIXoSd892aIHD/DtZom6rJxWly8TxHQgWiLSOmUTBx7mB8k0yKHUMwr9TX9NTV1wfuO1U++7SqgeXPxkRJLmc1iSi1HjHtPBdY7UKBcXzuPoeS97rEZevPAfoDp0QNlLWH4XOvO/6n4pvnKQ+h3pDgbHYmp3goymejG0RGcD0f3rjMLCoyxpCHXC3xXOIinMWEm247ZbT8V9E1MxMsBupOvcKv1CzpO5WChIzSkMupvvgrtv3hWydeQ66fqOXgGcnZZFaqtw7uDCHkUwdotx+mPOP7WRdHV8L+VjK5jPK60VguPKOD2PwdCinBcg4Z5c6dJjx6Skn2ks9/qT9JXBCe+Z5RyhRXqEDngz+wCeO1BZA/K+Ie8UDH/J7ub/v0G5HEM8/kc3MX940Y7ISgSADhJhP2hvM6cRfFzHz7ebwN/wj67G19JnSblz
X-Exchange-RoutingPolicyChecked: aHXIpYfYshLJ52Clv8smmnsJcebq2AWGKG3XHo8Dun2gVVI1KkhXGrOEY5MBKe3+dNDRAlCnmTfTpiWslhNWctNpamK1FvbBqTpslzKlUg+3KPIdufZPZDJC1H1TkL7S5HAYvbD4XKBaAdQyzDQxJiUCHrrx71yROnRzaDffW8H36rDP86Iay1FP3AXDsVEvFGJvWQjO+URvQx5Vb33O3sOOf00FnvcAK5nHYVSRehsSO0NtmzFyMA9By30VXfyjPzhLoXiwln9FvXcSw8OPK+pIyH5ZC4jNlUoOkpGSCjfKXwJwhMp0kzz9fCfimAnkHpY43hHdS1wfSqZwj1Hjew==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 18:37:51.5039
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 716e04e7-8996-48d9-e532-08df5ada8682
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166BB.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPFE1281F37D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXzKsKuAvPlsCs
 tuia82N3lE5GdP5whTyUlbOzQk/4Mp2JE7Dmtr5E1KfxNYRq4sUdGsYjk5uWXRxXLc/MZlgZcP6
 mPSQyZG9yFbHHJu3cP8zl+nXHlM8/is=
X-Authority-Analysis: v=2.4 cv=DfqCOftW c=1 sm=1 tr=0 ts=6b218906 cx=c_pps
 a=zHP1L1ZDY46t+2XtVYLmoA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22 a=Q4-j1AaZAAAA:8
 a=sozttTNsAAAA:8 a=vf4R245wOoGWef-S1n4A:9 a=QEXdDO2ut3YA:10
 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-ORIG-GUID: gISDnJgIM-MB6Ci0Gv_h12UKwyIK8BF9
X-Proofpoint-GUID: gISDnJgIM-MB6Ci0Gv_h12UKwyIK8BF9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX8muvzAUkgyut
 vS8F0q/BFZUDHRVBXbccvwPGIbCMpYCRhJiLuqkvfVcFvSa9MpkX4LimxrpHZ6rDBcQ/LvXR5Wc
 DjQ/M6OxoyQIHPOwmxUsKp4nKHoZ6PqFXRAkXp51KQrqrH2fJ1Pi3gzRKz1NfJc66azo8S9oPAQ
 YfRyVKPCquQ6ulkyaAW4xDjtfiwRZUuuDDjwYWPRSzRDArqMcBRmt+j7UWl24Gfh2TjYKQ///3/
 xH/IlS58MOqLmrE0Z0sL5CS7Vz0yDe8gblrGCDu1HLmS+G8n7aKJPm45FQLtvuFQTztQjuHjw2I
 fXgQejLSnarTnOvnC29xbMF2q0SHZ+S3BovIU4XMJCArlVHQgcDiSeitKU1fl9v8o/bOe9DUF6g
 6noYZQMqvyahMHbrOnunne2Sg9gXtxJTfmoBw7HqtPlF4R/ceMA9gboAMrYv3t90xdjErwVywSo
 BAnJn58D/m/5YAu6aXA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 phishscore=0 spamscore=0 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Tue, 15 Dec 2026 18:38:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17803



On 12/15/2026 12:25 PM, Denys Dmytriyenko wrote:
> On Thu, Dec 10, 2026 at 08:15:31AM -0600, Ryan Eatmon via meta-arago wrote:
>> A recent change in oe-core [1] has reworked how the pipeware recipe is
>> done.  This seems to have created a situation that if you turn on
>> pipewire-jack then the pipewire-native recipe depends on the jack-native
>> which does not exist in the upstream recipes.  This patch just turns on
>> native for all of the needed recipes.  There might be a better way of
>> doing this, but this was the brute force way of fixing it to get builds
>> going again.
> 
> Will this commit resolve the issue?
> 
> https://git.openembedded.org/openembedded-core/commit/?id=64c70fc4c6367ec6b198b19511f7da485f874059

It might.  I need to test it.


> 
>> [1] https://git.openembedded.org/openembedded-core/commit/?id=328082e3d0c07a64d4eb275a58455368669f1ce3
>>
>> Signed-off-by: Ryan Eatmon <reatmon@ti.com>
>> ---
>>   meta-arago-distro/conf/distro/arago.conf | 9 +++++++++
>>   1 file changed, 9 insertions(+)
>>
>> diff --git a/meta-arago-distro/conf/distro/arago.conf b/meta-arago-distro/conf/distro/arago.conf
>> index 46e13d1c..3b203318 100644
>> --- a/meta-arago-distro/conf/distro/arago.conf
>> +++ b/meta-arago-distro/conf/distro/arago.conf
>> @@ -150,3 +150,12 @@ SKIP_META_VIRT_SANITY_CHECK = "1"
>>   LICENSE_FLAGS_ACCEPTED += "commercial_ffmpeg commercial_gstreamer1.0-libav"
>>   META_TI_TEST_FRAGMENT = "meta-ti-test/accept-commercial-license"
>>   addfragments ${OE_FRAGMENTS_PREFIX} META_TI_TEST_FRAGMENT OE_FRAGMENTS_METADATA_VARS OE_FRAGMENTS_BUILTIN
>> +
>> +# Because we turn on pipewiare-jack the recipes want to build pipewire-native,
>> +# but a bunch of dependencies do not support native.  Add that support here.
>> +BBCLASSEXTEND:append:pn-jack = " native"
>> +BBCLASSEXTEND:append:pn-libsamplerate0 = " native"
>> +BBCLASSEXTEND:append:pn-libsndfile1 = " native"
>> +BBCLASSEXTEND:append:pn-libvorbis = " native"
>> +BBCLASSEXTEND:append:pn-flac = " native"
>> +BBCLASSEXTEND:append:pn-libogg = " native"
>> -- 
>> 2.43.0

-- 
Ryan Eatmon                reatmon@ti.com
-----------------------------------------
Texas Instruments, Inc.  -  LCPD  -  MGTS

