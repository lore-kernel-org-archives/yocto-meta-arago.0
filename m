Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3632.1797362966123629024
 for <meta-arago@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 11:29:26 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@ti.com header.s=proofpoint-05-2026 header.b=QsmkCwEx;
 dkim=fail reason="dkim: body hash did not verify" header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=DEvVCYbY;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BFICqj7249396;
	Tue, 15 Dec 2026 13:29:25 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=JPYgOXxnaequDQ7n1O5l6RJoFR5pgWTyLFWOqXWhg
	b0=; b=QsmkCwEx+qUzDmnRhTMsBZ3Q2yw0VwZcq5dkkj+WpPOF95f77f3gSRyN5
	9IoTuOnNu7L2XVOGiYVFMkaMqWXx/sD2Oao3U+J/RQ9vAXy81DRiOyAb43fC3dou
	Zl1WonOVluRm83ATKzJpMfgcOXJInjvON4qSkgJzbOEQl/iSMn6adkHllGo/vF7z
	UgqYEdJkbo0HR5WxrFRX3njV5wfHCX70jG+3ZuEuRIgr6+/D/HuzG4wuE7Ask3sS
	HsXVPRdj3BIIBQE1SPvgHwIMH6iHjwFPOrGD6vcnnE8mFrAkvuvQedyTtjhR6hn7
	+wEujwIlF4wmOn04ANJNg1Dt74+EA==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011056.outbound.protection.outlook.com [52.101.57.56])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jk2sfkh3a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 13:29:24 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n4hNucqVAipNTccPV3eEOeIbHkQo3FtjCKaseN2RQufP55n9dGL0MuFnYGcGntOWjFoOtZ1DXc2SxHYvvTTgLzV2IHPZz/LYzuofrD0saZH4m4DnCgWSiO6w3NYSRslHM715pyXt9U/oEYJYzYtdU5zWV+b7QF7xYAm0Ub6/k4DgBOBeKigEfo9dMbF4KQogLXCfb0RaavZmll8QE4nJr97LCn49b98Hm+AKjuc2rR/1YzgCLsu7Fz8waqMc/6q+8KY78nfCwermKv73+xorc3vyabbDKavsYVZJwT0mN4IpxdGpCwn5bKQrfBctOA1OlmYf44aIvC0Gzyb2SuUMhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JPYgOXxnaequDQ7n1O5l6RJoFR5pgWTyLFWOqXWhgb0=;
 b=C5nCrRhHMCvtFLfl8suFTvJsVYemSbQWo/pW2WuJJZGIBYkuCVifHuvNwl6nVLkQglfI5OP+PsRuUZdBIFeZaiOJ1XO2zcoidkgbi2/nf97ood1iki8bLr2jGisTMA3FoYvpwbCzWhy42YORnU9Gx1eN+eQZqQMRjwNyzAOSbppgL5x4FhdGDclKPeXasv1vB6mclvcTZtASvTpAXkDXgvZu0Fvol1QbxIpVpQwfdS3LpeH6MUZWbQp5so9IwzorVw6T/fJdN5h9i+pvxmX2XNKp33YiM9GdsnljhsF0tfFZ4xNTiYA5oB32Yc+WMVybCLGq4u2x98ugdA4RKZUzyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JPYgOXxnaequDQ7n1O5l6RJoFR5pgWTyLFWOqXWhgb0=;
 b=DEvVCYbYsjnvOzeecMiTWV+NOwMUZon4wWYRXeUXAkM2Lj+P8rEK4s28wSQBtgxfuTSnuj7CkFih/I8+7kzVPwmhcV/dgON9pgV3Jhj2dZd0eMeZbbRXtwh3nRtAo7ShAk1yIXCk8M30eHBmWNeZX9fbDPqG0rmxWeIiPo+pU6g=
Received: from DS7PR03CA0256.namprd03.prod.outlook.com (2603:10b6:5:3b3::21)
 by MN2PR10MB4126.namprd10.prod.outlook.com (2603:10b6:208:15f::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 19:29:20 +0000
Received: from DSM2EPF0000000E.namprd02.prod.outlook.com
 (2603:10b6:5:3b3:cafe::90) by DS7PR03CA0256.outlook.office365.com
 (2603:10b6:5:3b3::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 19:29:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 DSM2EPF0000000E.mail.protection.outlook.com (10.167.23.8) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 19:29:20 +0000
Received: from DLEE206.ent.ti.com (157.170.170.90) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:28:55 -0600
Received: from DLEE214.ent.ti.com (157.170.170.117) by DLEE206.ent.ti.com
 (157.170.170.90) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 15 Dec
 2026 13:28:55 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 15 Dec 2026 13:28:55 -0600
Received: from [10.249.64.135] ([10.249.64.135])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BFJStqf2976395;
	Tue, 15 Dec 2026 13:28:55 -0600
Message-ID: <cdbbbe90-1573-427a-a89f-117709af7c3d@ti.com>
Date: Tue, 15 Dec 2026 13:28:55 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [meta-arago][master][PATCH v2] classes,recipes: Adapt to new
 boolean variables
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
References: <18F18325EC83FB1C.928337@lists.yoctoproject.org>
 <18F183AB51A2F8E7.935895@lists.yoctoproject.org>
Content-Language: en-US
From: Ryan Eatmon <reatmon@ti.com>
In-Reply-To: <18F183AB51A2F8E7.935895@lists.yoctoproject.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000E:EE_|MN2PR10MB4126:EE_
X-MS-Office365-Filtering-Correlation-Id: eeea11db-bdd7-49da-dd7a-08df5ae1b78d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|1800799024|36860700016|376014|261021123027099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261022115727099003|56012099006|261009223027099003|261028144727099003|261102123227099003|261102130727099003|4143699003|18002099003|10067099003|22082099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: ZMc9g0AGRYTQypwSVzcNgbdViQPf2fz46zbGq4Wyyy9VJ77KCyFJDw+6DOb5QANeHhQMgyOXvzMoMCG6RtgywhgaZiJtNtE35nbj2CT5Cq5SMZWx7ULgFAmBPRtS7WyLy0cSlABdIqGKzHWa+Tk14TK47U9zTKf3UhO6PeFb4EJJSQ+rYY1yShW0iXZBd039hv2nutgFANjIdgrtcnkk2wE0yi6TVEfeT2tNlejUyQncNsTSsrOuNOKdeyPX/zusEVWjWTebZ7GRrwNMMue6LwfT7BN7Vr5vvEJz5Ze7mBfpUn+JuVaif+gHHrH81C0WORpEXHZ9t2FUwnrLouD7/IihZpqqpL0Kg78xsAjRbwNzcV8A61smWphMnkllYP5gycjT49MW7Ny8n10Ux3FhFkwaMoYNtYIDIFNnW85bIQ1iEMEMwXhUjdmQgg66kenrI1syDb+TWGPGaoT7ovup3RxMdvZEwPXZ+OXZbwIFpCzMYZV6itoJlWk13vQCDgXYG3o+cIBgwDQJkkH6zu2pymUNyckqz4SAtfHJwLcizngVP3mCEHUZ7Tk0lO40mt+MZ7BHNMdUNNQt5TgzattbBP0Ku81LKejSC+OJSBxfZWZmz2bKY0s/70S2zZ+xKlfuk6E80Rhjb4KeIZC/rNEUdCaJRAorIEv8mR8wiRJ2xlQ=
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(36860700016)(376014)(261021123027099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261022115727099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(261102130727099003)(4143699003)(18002099003)(10067099003)(22082099003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: TZvO7LqJXGb1RfAgamL54wT2HFkpnvdDkIQLXJ3EgdYJ/QiXo5NcJoalIA13b+IHZ6Loh+TtDrHBN4DAgtlliy40u+7zlAF3vHRFoEEnYhYI+hyx6o9ZImJAYKSHhOpNc0Sb8Zzw9KARgSvpz7jXBuZ8jFrxuIWDqtWy8RAGCiXgEQxKTxN3ehfeLPb1+/mvHyA4VpVuvPSbZXaFVbGyCLRTgOwGy0SSASRUGkJjJ8kROS40kJeqyKq+9fU5qDal0iJQzs1QJI6ZGO3+lEvR+0RruwapfQhnllXHouMEwtEMyDXHSlf6Ykf9atnwY1P6iFedekv2uP9SdoDr12/zlWxeETn9OPJSUqztaYH+H4ndXD+JPxiSmKuqMFMLceepc5zi4l1GylJCBUF4jkbWSfGLKRBQLxzcDOR8RN9QSqfmtKo4StTmtogPTPTXl8fC
X-Exchange-RoutingPolicyChecked: HjYP60e5ITS5IcY3gph8HXaXXaeS3Ly6cAJ8KRkdPoypQKVj801AFetSLYbiDIHORlgIa2KFAwn/Qa3nnLqUWBD90gFihIlPWCsZByjKGDeK8ncbt5XwxxNxhn/o0nSp4kFYQjaZ5idyg4kG9zzvJ8basPsN5FHi9veObbjRe4zwvApKB6f9PltL7hy3UuAhDQuOzMqLEnxWMHnTf2cD+nFx/nhIth9+XowvJm3ni/sSSSHa3Mz09APIy8KBr2Hr00o16SBLSzfJ8YNuk+DOvKrJowbE3Y2t7X+euZXmdJk0Bnv5e5aLmfSzK1hqwf43rPPdG1Pp42JCDPfzEsxwag==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:29:20.2502
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eeea11db-bdd7-49da-dd7a-08df5ae1b78d
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DSM2EPF0000000E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR10MB4126
X-Proofpoint-GUID: nemXpegeq_W_3hzeztN8MZf-JgR60yKw
X-Authority-Analysis: v=2.4 cv=YIAKWhGx c=1 sm=1 tr=0 ts=6b219514 cx=c_pps
 a=P8hJoqhRnqo/cwUvmyxmUw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=Q4-j1AaZAAAA:8
 a=sozttTNsAAAA:8 a=h_t0mQKpLKQbagnV1lUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NyBTYWx0ZWRfXwCwOBLq4lz/e
 BXCfxeWk3YNjpGfJkCnYTDqHettxnHXN2VCfvW/TtfzhjrbeD43XkIk+c0qtOD0Cgs996QJS2oR
 nJqFu5zUYvNzVLjF04Ets/fklZjfI1+6Gp0/2WYNuGd8A9dRtxk829U1Hr44pM5i18PzxpNmair
 yNtFu1hvkSaoxgcJ6wDyt4hZiZRkSogJeVbGoijY3tM6NwSEyTiAXO4WN1kQzNcb9nQ0rDAO6ss
 Ge8i8MF3/gaSE9oa02ZnwLl9Less6DjRVLB87PISzR/MW5p8rAKptGtfOTYhNc5uKuKcvQFjl6A
 ZW3a+pf7VW8c7RdckvGLvGjELvmbfTNEO2ALuZbM+7ucMZpdX9sr6HhROJtlmDuRaDXmeuNy8o8
 q56q0SdSXnBL+L+35NTvbcbJO2U+QtgxtNraDqleI1nEW23tH5Vc56qwbyF59cP5Jrxf4PNuX7L
 BJYwvU9k4yhHZrnEGow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NyBTYWx0ZWRfX07+fuzIj49jU
 KozPWO0bAXeiFqW/bcUMjh1F80AVBrYXBvtFhOtkjFx7GX6JNLgmmCrZAGUlNsig0rkVs84m7Nu
 4Yz+e+5aRwvlPnakVIDCgIrg57+vo+8=
X-Proofpoint-ORIG-GUID: nemXpegeq_W_3hzeztN8MZf-JgR60yKw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 impostorscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150077
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by m0384305.ppops.net id 6BFICqj7249396
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Tue, 15 Dec 2026 19:29:33 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17811



On 12/15/2026 1:20 PM, Ryan Eatmon via meta-arago wrote:
> v3 incoming.=C2=A0 I dropped a manual change by accident...

Oops.  I meant this for meta-ti not meta-arago... ignore.


> On 12/15/2026 1:11 PM, Ryan Eatmon via meta-arago wrote:
>> A recent change in bitbake [1] introduced support for boolean variable=
s
>> and follow on patches started requiring the use of boolean True/False
>> for certain settings.
>>
>> [1] https://git.openembedded.org/bitbake/commit/?=20
>> id=3Dc65a1a3eb2ca0096b16050872599028a2873a3b1
>>
>> Signed-off-by: Ryan Eatmon <reatmon@ti.com>
>> ---
>> v2: Fix bug in script.
>>
>> =C2=A0 meta-arago-distro/classes/tisdk-bundle.bbclass=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 2 +-
>> =C2=A0 meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb | 4 ++=
--
>> =C2=A0 2 files changed, 3 insertions(+), 3 deletions(-)
>>
>> diff --git a/meta-arago-distro/classes/tisdk-bundle.bbclass b/meta-=20
>> arago-distro/classes/tisdk-bundle.bbclass
>> index 0d18f846..38cce021 100644
>> --- a/meta-arago-distro/classes/tisdk-bundle.bbclass
>> +++ b/meta-arago-distro/classes/tisdk-bundle.bbclass
>> @@ -23,7 +23,7 @@ PACKAGE_INSTALL =3D "${@'=20
>> '.join(oe.packagegroup.required_packages('${IMAGE_FEATUR
>> =C2=A0 RDEPENDS:${PN} +=3D "${@'=20
>> '.join(oe.packagegroup.active_packages('${IMAGE_FEATURES}'.split(), d)=
)}"
>> =C2=A0 # "export IMAGE_BASENAME" not supported at this time
>> -IMAGE_BASENAME[export] =3D "1"
>> +IMAGE_BASENAME[export] =3D True
>> =C2=A0 # SDK images are unique to a machine
>> =C2=A0 PACKAGE_ARCH =3D "${MACHINE_ARCH}"
>> diff --git a/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb=20
>> b/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb
>> index 0b98e2e1..0017e2a5 100644
>> --- a/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb
>> +++ b/meta-arago-distro/recipes-graphics/emptty/emptty-conf.bb
>> @@ -2,8 +2,8 @@ require emptty.inc
>> =C2=A0 SUMMARY +=3D " (Default config)"
>> -do_configure[noexec] =3D "1"
>> -do_compile[noexec] =3D "1"
>> +do_configure[noexec] =3D True
>> +do_compile[noexec] =3D True
>> =C2=A0 do_install () {
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 oe_runmake -C ${S}/src/${GO_IMPORT} DES=
TDIR=3D${D} install-config
>=20

--=20
Ryan Eatmon                reatmon@ti.com
-----------------------------------------
Texas Instruments, Inc.  -  LCPD  -  MGTS

