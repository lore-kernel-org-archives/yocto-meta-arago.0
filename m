Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29135.1796030617020067038
 for <meta-arago@lists.yoctoproject.org>;
 Mon, 30 Nov 2026 01:23:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=Fpq2fkF/;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=WYj8U9c/;
 spf=pass (domain: ti.com, ip: 148.163.150.75, mailfrom: p-deshmukh@ti.com)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6AU9NLrP956909
	for <meta-arago@lists.yoctoproject.org>; Mon, 30 Nov 2026 03:23:36 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=proofpoint-05-2026; bh=hqQ/NbQ7LKpnyvT
	UtW4ytBSAEuqJTosj5RVOaolNh2k=; b=Fpq2fkF/jpwJqHv++F8miO4vz116q4e
	QXUKbZvXXDZH4M0+hkeLCC2eJz1K/z7iF3k5nlBmJSnu3Ck2rTI1Zaw82uW6ORkq
	NaN24OK+66GFUsT6EznMjUpGHprVlejONFNFHuU3Qo7QihTrANws5Udkj5k6Db5A
	cozwyfl2Le5+9/+KVwq9MdHqswxPoxvVKeppqYNGQahk5SYj3ta/DGb7ZvQjrQ0S
	moz1FIhyJz+5fBpnUHvGPru6hF6cK8FRxm8mUBVQz59YO/cr2SCIsI6kFs0uCo2n
	BAP1tf7GPd30wvRnNB0JmkxOhqgUeRo5/DjEpO2wTllULOFB9S1R3XQ==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010051.outbound.protection.outlook.com [52.101.46.51])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j93exh0r6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <meta-arago@lists.yoctoproject.org>; Mon, 30 Nov 2026 03:23:35 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fa9aRSbAi5kqEh2Vm5FA/30av/x+ZlRmQrke8p7jMHu1+rxRm5gVZYybOlzRz1IS6dImLLEjEOm38K/kinMQKHEmVEQZyUNDxEWIW2FqPpvTm9eV1KWkEy8e51j6cKwmJy7vfNr0qET1qd4wfSfhmi2gu+GMiZNg0Fb9A/dAcakwcz9S9Qd7xtJQJzQStlEBTobl4tukquhkkjSn9ptrZzwhs1pL2imnk4xQ6hGoziLVW1dJYPi14icbvMz7gaAT8L61hvtU36jZqHAAjl/RK9h/UAxoNXPnvAkapv9fX67KGWlXpKlnNtLmyyEX1fFjkFZ8ab+MyPhaTeGieLtKMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hqQ/NbQ7LKpnyvTUtW4ytBSAEuqJTosj5RVOaolNh2k=;
 b=NoZ+K+vgeqkVf7M1jH/SQVwxvv7C7WyetegaiQ5ySCeWwqoSlOTlxJY9mQrJITQSdSw72+0+VaEqdmA4kMBhFCKrp45H/rmJvmTcZBViO5PVo3UPdMvwzij3OJRLpYAY4GpmD8S68YHPzsqj1r+uSmC5/AALxr12h6e1DKh4v2pjHAlSax0275r4qZCpy5YWoCFXqMoy2PhQ/zllEJ4inBRpig0SraGxrIXo5n3w2SazaTXaT51qd+ORxMrZ3XjaMNFaT8+XGJakM3jj9Da9a1tykihsH1Y23FCzg3qqG1Vp+KbG07VViPhZWdHMHlFFJ+He2IxdjxZlLV/Q4fVgtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ti.com; dmarc=pass action=none header.from=ti.com; dkim=pass
 header.d=ti.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hqQ/NbQ7LKpnyvTUtW4ytBSAEuqJTosj5RVOaolNh2k=;
 b=WYj8U9c/aH4abQYxBJi1h1nXMt6PF/ds6UKfQ8hH2mQCKjPmYJX/A9cRgLGWIeov9MjYDe+MEiRXVNH7fP8tWGLRHWVJ5nwKNfO9Wi68IRmUJ0NSbSpm11j4cW0WMBqOlGXVazfxgGKFNBS2EZ3TmDUNpUtEcA4BWsraRxc9Wwk=
Received: from CH0PR10MB4892.namprd10.prod.outlook.com (2603:10b6:610:dd::22)
 by CC6PR10MB186480.namprd10.prod.outlook.com (2603:10b6:170:207::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 09:23:33 +0000
Received: from CH0PR10MB4892.namprd10.prod.outlook.com
 ([fe80::d62f:498a:4e88:c0d7]) by CH0PR10MB4892.namprd10.prod.outlook.com
 ([fe80::d62f:498a:4e88:c0d7%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:23:32 +0000
From: "Deshmukh, Pratham" <p-deshmukh@ti.com>
To: "meta-arago@lists.yoctoproject.org" <meta-arago@lists.yoctoproject.org>,
        "Deshmukh, Pratham" <p-deshmukh@ti.com>
CC: "Dmytriyenko, Denys" <denys@ti.com>, "Singh, Vishnu" <v-singh1@ti.com>,
        "Eatmon, Ryan" <reatmon@ti.com>,
        "Shilwant, Chirag" <c-shilwant@ti.com>
Subject: Re: [meta-arago][oe-layersetup][PATCH] configs:
 processor-sdk-analytics: Add new config for Sitara AM62D SDK wrynose
 12.02.00.07.04 Release
Thread-Topic: [meta-arago][oe-layersetup][PATCH] configs:
 processor-sdk-analytics: Add new config for Sitara AM62D SDK wrynose
 12.02.00.07.04 Release
Thread-Index: AQHdfmoBEh3iXvKsB0Wt+BrvAXiw67dGWvzc
Date: Mon, 30 Nov 2026 09:23:32 +0000
Message-ID: <CH0PR10MB489258300E6B8ECCD2421D60F44E2@CH0PR10MB4892.namprd10.prod.outlook.com>
References: <18EBE658ACB86343.1980616@lists.yoctoproject.org>
In-Reply-To: <18EBE658ACB86343.1980616@lists.yoctoproject.org>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ti.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR10MB4892:EE_|CC6PR10MB186480:EE_
x-ms-office365-filtering-correlation-id: 9993e1e3-7654-49c1-8d74-08df4ec39a75
x-ld-processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|4022899009|376014|20052099010|38070700021|10067099003|56012099006|261028144727099003|261026135527099003|261026140227099003|261026130827099003|261026121527099003|261022115727099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|22082099003|18002099003|6133799003|13003099007|8096899003|3023799007;
x-microsoft-antispam-message-info: t1lPxcuPODv6qk6gj+5QJY6gqAKp78fYeynIKfN5HwRcr8G+3qwuow0Uf+OWyO10MxRg+id+H/BRBNrfvuMEUHZdmW1uuv6P4rgzcv57eNR0OJRozUUnR07uWp45F55d20NaMro2m8GLbDJ8LxOI0b3LW4Hza2DQHnB0BDgbIKfCKEVMU+pEW/Fgk56hW36x+AmkN4qJhQgAUcrY87N7+US7f9QOiPQEkcjSJIh/X13l9ZSEX0ygf36HjnZCTK5epuE5h7uIUSF4akA3I3oEASe4s5q48LhKNl8nUAbN8l8/IkQ/tWsmqLIPiAHt+PYcZ2ccmihZpP6RyEqwQviQRIn8oSLWRNYOe3fySXg94TZciy0MJrApm/3ibmaR9xID2rqtQSsE8XAt2y8dZtIpSSMIAha6FYW4meSyC6GgpcC71tc4+r/2iYnsOn97uV+R0FbdczbGdwJWY536EC6GYAoD2LDbgFdHXcEcWQlX1OTwdRw4ZPMQ3ewyTYXPe8/nXu+pyJi5y2pkw7Z2iwmUW7F2c7V4R2LRkJtWYiT5qpQdPbnCovlb6VRzhPG5Y19S1dKsEklyHRLvtL0LTflqUAoonHsdeC51h0LX1wDkn7H0B9YDy2S9G8f5J7k0xeJNZxhQJl6yEiCTZpzGjW6OU+gpIEhZT+Y4Mq8fSpWfYxg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR10MB4892.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(4022899009)(376014)(20052099010)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026135527099003)(261026140227099003)(261026130827099003)(261026121527099003)(261022115727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(6133799003)(13003099007)(8096899003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?4igdNdYAayeBp0UtoU8o0GErlZA3PzNO4psU8EiHF7PLImrfnn45S2LBqkdf?=
 =?us-ascii?Q?ullrImj1TrN/FoCna47/toX+V2vmWGoiZ6sva8f8b2Ap/4/M1N5qpTV9XKUa?=
 =?us-ascii?Q?uWAFDSh52KDC6DX+W+b1Af+NiQCMT49q7rjpw3DFOWxPq9yV4HCGcn7AEHFY?=
 =?us-ascii?Q?r/mM2V7/25jN/w3SL7uRpQ+RrAolh2Qsegr9yuJPOGN0N2xdX/POH4KPir/0?=
 =?us-ascii?Q?exTRgqHUfwCmb8fXcTN7jYP57lfGU32bvnKUH80O/DiMx8M4EbPVQSlXnYSs?=
 =?us-ascii?Q?7QmrczUU7ROZ8+1mfMKJJIopUHRAEhDUvE3Wj3vCi52wqHIUKzff7QX0e1Ro?=
 =?us-ascii?Q?oMbStRllzmDs8pwiAKPneq5JDaPAP/+bPN21+ASjpSDSNGOauI8yq7lu8c7K?=
 =?us-ascii?Q?+OmkN09WVHTR0Gvh1x9cpuLVOhWTXyQFFyXnGrbIg0fEzBasxujLx7nIpxtm?=
 =?us-ascii?Q?vlIvIOxr38Utk+PcYND0TQgYm6XlyQ/GCcmyUVciHJnhLTx4aYe94pDlQbTV?=
 =?us-ascii?Q?O9iJooY1J1dznrZZq8qSqZyyqZQ6ROB6dDwexkK4SCTcK12jOMSBlkQOV2/v?=
 =?us-ascii?Q?iC28MNIXBdVm9rzrfqCjNJKPYXXCV8wvZtYqenaNln+JDDCB719BAuth08wK?=
 =?us-ascii?Q?2pI0ZfaJD+1BrpYBev7opeFH9OnPUKLCUPIw1+dntXCfVpjroD5jXpGDoZ4c?=
 =?us-ascii?Q?Y9ajbnKiKDnUXdjP3ZissfQNMfaSMJooCTM7Q1wqYxbH6jG2xzZ9LbUKrjHr?=
 =?us-ascii?Q?1Md2SN1oIy5cOpPgyzZhJgBM/H9+8zvJHqeUuEj9fzFosWj43IvCBWkXsh43?=
 =?us-ascii?Q?mMpcj04lbXdVBqaSCudiYNyPOdmotm3w0rku0xwNzouQz8nHPcdNVB8dKerg?=
 =?us-ascii?Q?2LPmH1LLXGsowZ3K4thRYQypMsXo5ewbf+QQrDZxX2b6LDzLRptrGaYTcB0z?=
 =?us-ascii?Q?BcYGamsP1zzvByHhqxeuyegjn48SSJbIvBc7/d3kLBL2TmHDxLhMNBMZbIb/?=
 =?us-ascii?Q?wWuiMqzxUvf+Dsu4Yzxhhpwv484YFz5TzYieDA6jNuqlmfrlp3WXrBvs3BLQ?=
 =?us-ascii?Q?JxDwbA8SqafHUCvWx8pocrwptXOjoGVVQzPgP83ISt2LcrdzMQAol7f9Wx7S?=
 =?us-ascii?Q?LABm0MIjwMo7WcIuCWzNwRu7T4eiCXRQSpF7bxXIOyr2F/JV0tmEi2iQmnT0?=
 =?us-ascii?Q?+svg01+JymmVBJusAJXLrny8NZ7yk5wOsMkGEH9xLSeUmltTSdN97Wdv8+68?=
 =?us-ascii?Q?Xl+Xf0H+V1mJYEf+b0QNIinSbQkJhwu5rbLDavmeBB7z6veBvfClILbEMRib?=
 =?us-ascii?Q?3PRsZphXaFmjST96eS34jZQLGOI9eOO13/fSUX9at1XpYaZFyd6ZxrBy6DpN?=
 =?us-ascii?Q?k0lV/AiEpCGWwGiY6HsPb5q1WyzhcJbd/oD0pg2oS+2px7rjD2SWWdM1pLg6?=
 =?us-ascii?Q?jPFSh1YXYPLOZW6lo5dckUy9bJiFYV5CUufm4zVvOzPAKQO14KE2wI5Dfsdq?=
 =?us-ascii?Q?FjbT2IYI3r8nF76NeEBNTIdGsLiwRA4vprb0NeUXutxQd9tGkJTVECzMCaM0?=
 =?us-ascii?Q?Q7HAzzDH0e7NhEUfeM+Yl2zbIGeTPKSAhrmpON/wqndpq6jOUwR9dXa0qfVa?=
 =?us-ascii?Q?iJa8+Djf3v64m9YRh//mNGuNC8fMejHX0ylTyjGUN3DK1mY7+MTSj1fxk2eg?=
 =?us-ascii?Q?H6sA44Rb69NDBO8ID9+C477Mpv7XhzfiEFdGJ+mmuA0XkPUC?=
Content-Type: multipart/alternative;
	boundary="_000_CH0PR10MB489258300E6B8ECCD2421D60F44E2CH0PR10MB4892namp_"
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: m4imaYmbD/eDz06ye8XsMSpbL9oFi0ItiyQcbMR+zHFR3BR/2ZzHKtzOeXn1sR1tf3OC0slxTetPwhKZLzMLWC/f3mS6dGHaBtu73M2UM2wDvs6ynvv+Rk0l/96c8e4yDWNqPf2mrjhu/IIrod4rSPRgqhbf/CPXlvca6l2yG+OLs5XA0qLSILafxZCtK1SJ6uNwDl/tibTruF8WOM63IyZcGoXb/Mde9pE/zloPca1AYlFPYG/dj4ndczxGQJnRRO96+02yX8CEmmfzq9pAxqhSm/TiP2pgJ4zRxazN9vLtatQNrOWkkEbKeIcKC1/MPYQBb03NDRbV3z5dkWHhtg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR10MB4892.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9993e1e3-7654-49c1-8d74-08df4ec39a75
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 09:23:32.6488
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /7cJ5uyseHBbnwX3kwO3yyWDE1CNTpBw55dGLW/twOkTRPZBbaPH2RapzzhydrsReWneSkA4SBYdd1eq2rGGfg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR10MB186480
X-Authority-Analysis: v=2.4 cv=NuRE4MdJ c=1 sm=1 tr=0 ts=6b0d4098 cx=c_pps
 a=6wX/tLcgNF/HagpTIcwFsg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=zJRp6_cAMcgA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=Q4-j1AaZAAAA:8 a=NEAV23lmAAAA:8
 a=iGHA9ds3AAAA:8 a=SSmOFEACAAAA:8 a=DQloRBHuP8GLb0yYTsgA:9 a=CjuIK1q_8ugA:10
 a=8JbXOxKP83FXSzbvK1sA:9 a=mHYgZXH5pqBOyNR1:21 a=frz4AuCg-hUA:10
 a=_W_S_7VecoQA:10 a=9H3Qd4_ONW2Ztcrla5EB:22 a=nM-MV4yxpKKO9kiQg6Ot:22
X-Proofpoint-GUID: YkmF4KRnV7oOMADN_xbFCyr-L27rdcSF
X-Proofpoint-ORIG-GUID: YkmF4KRnV7oOMADN_xbFCyr-L27rdcSF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfXyL3030uvyEfo
 oJwCmTt76k1Kf0qENWJxuo8mXcpRDOC+9XHhLi2U48Ja11s7HolVOVMsVQZGZoAef3VVXcZiCNb
 kLu+W6p+cmeluCvcGpxcFB92juK3brw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfX8/9PEImo/kwG
 vreSx0gUOLglL3yD0t22PiqKX1kTSXtvAiA/HaypaeLV4hdnc4iCDJcIYS6AKMsWjbkecYnSBFc
 O/rS1pgrnqH4sIjX8c2XiX/OKop8XCh+aQeKkHF+yHeghtKpzrL3FFQiUlnf3lHC94DFwKGtGa4
 BWdg3SV8hJNMZ8KESAq0quBjwqu+JCnBPMcgWXwDTMu3lRon5ip4mLfTVRqvYGN5+qWLt8Trtdr
 tt9icZBzigT7WvDFW/13k3VMdxisg0oEUFviL1QkmLTituSIm1GM6d2xU14e4gxSqGCUA0uiJK8
 yOt0dZOY0fyqTTDIhguDX2nr70afv/aKDCQc6IlwXyx3AX5lmazlnHkQ+VA8Y1ZPOvxlxOMwkxv
 Coj0myQpgKpfogWlIYbEvWve2+4YaUR0Nqzi+UueHf16dOJg2XA0xIya0qB5vHggfW7wp2BWDr9
 Hg3rAIWAQJ+gm6Ka6AQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 spamscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300037
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Mon, 30 Nov 2026 09:23:45 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17777

--_000_CH0PR10MB489258300E6B8ECCD2421D60F44E2CH0PR10MB4892namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi all,

Please ignore this patch. We are moving forward with the 12.02.00.07.05 rel=
ease tag instead, so I will send a v2 shortly with the updated oe-config.

Thanks,
Pratham
________________________________
From: Pratham Deshmukh via meta-arago <p-deshmukh=3Dti.com@lists.yoctoproje=
ct.org>
Sent: 27 November 2026 17:51
To: meta-arago@lists.yoctoproject.org <meta-arago@lists.yoctoproject.org>
Cc: Dmytriyenko, Denys <denys@ti.com>; Singh, Vishnu <v-singh1@ti.com>; Eat=
mon, Ryan <reatmon@ti.com>; Shilwant, Chirag <c-shilwant@ti.com>; Deshmukh,=
 Pratham <p-deshmukh@ti.com>
Subject: [meta-arago][oe-layersetup][PATCH] configs: processor-sdk-analytic=
s: Add new config for Sitara AM62D SDK wrynose 12.02.00.07.04 Release

Add processor-sdk-analytics-horizon-12.02.00.07.04-config
used for building AM62D.

Signed-off-by: Pratham Deshmukh <p-deshmukh@ti.com>
---
 ...cs-horizon-12.02.00.07.04-config.conf.json | 136 ++++++++++++++++++
 ...nalytics-horizon-12.02.00.07.04-config.txt |  16 +++
 ...nalytics-horizon-12.02.00.07.04-config.yml |  87 +++++++++++
 ...nalytics-horizon-12.02.00.07.04-config.xml |  66 +++++++++
 4 files changed, 305 insertions(+)
 create mode 100644 bitbake-setup/processor-sdk-analytics/processor-sdk-ana=
lytics-horizon-12.02.00.07.04-config.conf.json
 create mode 100644 configs/processor-sdk-analytics/processor-sdk-analytics=
-horizon-12.02.00.07.04-config.txt
 create mode 100644 kas/processor-sdk-analytics/processor-sdk-analytics-hor=
izon-12.02.00.07.04-config.yml
 create mode 100644 src/configs/processor-sdk-analytics/processor-sdk-analy=
tics-horizon-12.02.00.07.04-config.xml

diff --git a/bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-=
horizon-12.02.00.07.04-config.conf.json b/bitbake-setup/processor-sdk-analy=
tics/processor-sdk-analytics-horizon-12.02.00.07.04-config.conf.json
new file mode 100644
index 0000000..3ff490c
--- /dev/null
+++ b/bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-horizon=
-12.02.00.07.04-config.conf.json
@@ -0,0 +1,136 @@
+{
+  "version": "1.0",
+  "description": "TI Processor SDK vwrynose-horizon-12.02.00.07.04",
+  "sources": {
+    "oe-layersetup": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.ti.com/git/arago-project/oe-layersetup.git=
"
+          }
+        },
+        "rev": "master"
+      },
+      "path": "oe-layersetup"
+    },
+    "bitbake": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.openembedded.org/bitbake"
+          }
+        },
+        "rev": "2.18"
+      },
+      "path": "bitbake"
+    },
+    "meta-tisdk": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://github.com/TexasInstruments/meta-tisdk.git"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-tisdk"
+    },
+    "meta-arago": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.yoctoproject.org/meta-arago"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-arago"
+    },
+    "meta-virtualization": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.yoctoproject.org/meta-virtualization"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-virtualization"
+    },
+    "meta-openembedded": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.openembedded.org/meta-openembedded"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-openembedded"
+    },
+    "meta-ti": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.yoctoproject.org/meta-ti"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-ti"
+    },
+    "meta-arm": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.yoctoproject.org/meta-arm"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-arm"
+    },
+    "oe-core": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.openembedded.org/openembedded-core"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "oe-core"
+    },
+    "meta-edgeai": {
+      "git-remote": {
+        "remotes": {
+          "origin": {
+            "uri": "https://git.ti.com/git/edgeai/meta-edgeai.git"
+          }
+        },
+        "rev": "wrynose"
+      },
+      "path": "meta-edgeai"
+    }
+  },
+  "bitbake-setup": {
+    "configurations": [
+      {
+        "name": "arago",
+        "description": "TI Arago distro build",
+        "bb-layers": [ "meta-tisdk/meta-ti-foundational","meta-arago/meta-=
arago-distro","meta-arago/meta-arago-extras","meta-virtualization","meta-op=
enembedded/meta-networking","meta-openembedded/meta-python","meta-openembed=
ded/meta-oe","meta-openembedded/meta-gnome","meta-openembedded/meta-filesys=
tems","meta-openembedded/meta-multimedia","meta-ti/meta-ti-test","meta-ti/m=
eta-ti-extras","meta-ti/meta-beagle","meta-ti/meta-ti-bsp","meta-arm/meta-a=
rm","meta-arm/meta-arm-toolchain","oe-core/meta","meta-edgeai","oe-layerset=
up" ],
+        "oe-fragments": [ "oe-layersetup/localconf/local-arago64-v3" ],
+        "oe-fragments-one-of": {
+          "machine": {
+            "description": "Available target machines",
+            "options": [ "machine/am335x-evm","machine/am335x-hs-evm","mac=
hine/am437x-evm","machine/am437x-hs-evm","machine/am57xx-evm","machine/am57=
xx-hs-evm","machine/am62xx-evm","machine/am62xx-lp-evm","machine/am62xxsip-=
evm","machine/am62axx-evm","machine/am62dxx-evm","machine/am62lxx-evm","mac=
hine/am62pxx-evm","machine/am64xx-evm","machine/am65xx-evm","machine/am65xx=
-hs-evm","machine/am68-sk","machine/am69-sk","machine/beagle-x15","machine/=
beaglebone","machine/beaglebone-ai64","machine/beagleplay","machine/beaglep=
lay-ti","machine/beagley-ai","machine/j7-evm","machine/j7-hs-evm","machine/=
j721e-evm","machine/j721e-sk","machine/j7200-evm","machine/j7200-hs-evm","m=
achine/j721s2-evm","machine/j721s2-hs-evm","machine/j742s2-evm","machine/j7=
84s4-evm","machine/j784s4-hs-evm","machine/j722s-evm","machine/pocketbeagle=
2" ]
+          },
+          "distro": {
+            "description": "Available distributions",
+            "options": [ "distro/arago" ]
+          }
+        }
+      }
+    ]
+  }
+}
diff --git a/configs/processor-sdk-analytics/processor-sdk-analytics-horizo=
n-12.02.00.07.04-config.txt b/configs/processor-sdk-analytics/processor-sdk=
-analytics-horizon-12.02.00.07.04-config.txt
new file mode 100644
index 0000000..505ecbc
--- /dev/null
+++ b/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02=
.00.07.04-config.txt
@@ -0,0 +1,16 @@
+# This file takes repo entries in the format
+# repo name,repo uri,repo branch,repo commit[,layers=3Dlayer1:layer2...:la=
yern]
+
+bitbake,https://git.openembedded.org/bitbake,2.18,6e260eb6ab1631607ea414d9=
ff8ede1155faa5d9
+meta-tisdk,https://github.com/TexasInstruments/meta-tisdk.git,wrynose,12.0=
2.00.07.04,layers=3Dmeta-ti-foundational
+meta-arago,https://git.yoctoproject.org/meta-arago,wrynose,12.02.00.07,lay=
ers=3Dmeta-arago-distro:meta-arago-extras
+meta-virtualization,https://git.yoctoproject.org/meta-virtualization,wryno=
se,f27e2594ab43f4e596eb8e287e7e446ef4064810,layers=3D
+meta-openembedded,https://git.openembedded.org/meta-openembedded,wrynose,c=
0fcd7cca3760ef24e087ac4a31b8f357cb204da,layers=3Dmeta-networking:meta-pytho=
n:meta-oe:meta-gnome:meta-filesystems:meta-multimedia
+meta-ti,https://git.yoctoproject.org/meta-ti,wrynose,12.02.00.07,layers=3D=
meta-ti-test:meta-ti-extras:meta-beagle:meta-ti-bsp
+meta-arm,https://git.yoctoproject.org/meta-arm,wrynose,673e8d7c5dcd14de580=
92eb73e6ecc5eee5c1735,layers=3Dmeta-arm:meta-arm-toolchain
+oe-core,https://git.openembedded.org/openembedded-core,wrynose,33a6bd6cc8a=
9a976902081642414bd67adc74879,layers=3Dmeta
+meta-edgeai,https://git.ti.com/git/edgeai/meta-edgeai.git,wrynose,12.02.00=
.07.04,layers=3D
+
+OECORELAYERCONF=3D./sample-files/bblayers.conf.sample
+OECORELOCALCONF=3D./sample-files/local-arago64-v3.conf.sample
+BITBAKE_INCLUSIVE_VARS=3Dyes
diff --git a/kas/processor-sdk-analytics/processor-sdk-analytics-horizon-12=
.02.00.07.04-config.yml b/kas/processor-sdk-analytics/processor-sdk-analyti=
cs-horizon-12.02.00.07.04-config.yml
new file mode 100644
index 0000000..ba52a76
--- /dev/null
+++ b/kas/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.=
07.04-config.yml
@@ -0,0 +1,87 @@
+---
+header:
+  version: 17
+  includes:
+    - kas/templates/bblayers.conf.yml
+    - kas/templates/local-arago64-v3.conf.yml
+
+target: tisdk-default-image
+
+repos:
+  bitbake:
+    url: "https://git.openembedded.org/bitbake"
+    branch: "2.18"
+    commit: "6e260eb6ab1631607ea414d9ff8ede1155faa5d9"
+    path: "sources/bitbake"
+    layers:
+      .: disabled
+
+  meta-tisdk:
+    url: "https://github.com/TexasInstruments/meta-tisdk.git"
+    branch: "wrynose"
+    commit: "12.02.00.07.04"
+    path: "sources/meta-tisdk"
+    layers:
+      meta-ti-foundational:
+
+  meta-arago:
+    url: "https://git.yoctoproject.org/meta-arago"
+    branch: "wrynose"
+    commit: "12.02.00.07"
+    path: "sources/meta-arago"
+    layers:
+      meta-arago-distro:
+      meta-arago-extras:
+
+  meta-virtualization:
+    url: "https://git.yoctoproject.org/meta-virtualization"
+    branch: "wrynose"
+    commit: "f27e2594ab43f4e596eb8e287e7e446ef4064810"
+    path: "sources/meta-virtualization"
+
+  meta-openembedded:
+    url: "https://git.openembedded.org/meta-openembedded"
+    branch: "wrynose"
+    commit: "c0fcd7cca3760ef24e087ac4a31b8f357cb204da"
+    path: "sources/meta-openembedded"
+    layers:
+      meta-networking:
+      meta-python:
+      meta-oe:
+      meta-gnome:
+      meta-filesystems:
+      meta-multimedia:
+
+  meta-ti:
+    url: "https://git.yoctoproject.org/meta-ti"
+    branch: "wrynose"
+    commit: "12.02.00.07"
+    path: "sources/meta-ti"
+    layers:
+      meta-ti-test:
+      meta-ti-extras:
+      meta-beagle:
+      meta-ti-bsp:
+
+  meta-arm:
+    url: "https://git.yoctoproject.org/meta-arm"
+    branch: "wrynose"
+    commit: "673e8d7c5dcd14de58092eb73e6ecc5eee5c1735"
+    path: "sources/meta-arm"
+    layers:
+      meta-arm:
+      meta-arm-toolchain:
+
+  oe-core:
+    url: "https://git.openembedded.org/openembedded-core"
+    branch: "wrynose"
+    commit: "33a6bd6cc8a9a976902081642414bd67adc74879"
+    path: "sources/oe-core"
+    layers:
+      meta:
+
+  meta-edgeai:
+    url: "https://git.ti.com/git/edgeai/meta-edgeai.git"
+    branch: "wrynose"
+    commit: "12.02.00.07.04"
+    path: "sources/meta-edgeai"
diff --git a/src/configs/processor-sdk-analytics/processor-sdk-analytics-ho=
rizon-12.02.00.07.04-config.xml b/src/configs/processor-sdk-analytics/proce=
ssor-sdk-analytics-horizon-12.02.00.07.04-config.xml
new file mode 100644
index 0000000..5916fee
--- /dev/null
+++ b/src/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-1=
2.02.00.07.04-config.xml
@@ -0,0 +1,66 @@
+<?xml version=3D'1.0'?>
+<config>
+    <description>TI Processor SDK vwrynose-horizon-12.02.00.07.04</descrip=
tion>
+
+    <xi:include href=3D'../../common/distro_arago.xml' xmlns:xi=3D'http://=
www.w3.org/2001/XInclude'/>
+    <xi:include href=3D'../../common/machines.xml' xmlns:xi=3D'http://www.=
w3.org/2001/XInclude'/>
+    <xi:include href=3D'../../templates/bblayers.conf.xml' xmlns:xi=3D'htt=
p://www.w3.org/2001/XInclude'/>
+    <xi:include href=3D'../../templates/local-arago64-v3.conf.xml' xmlns:x=
i=3D'http://www.w3.org/2001/XInclude'/>
+
+    <bitbake url=3D'https://git.openembedded.org/bitbake' branch=3D'2.18' =
commit=3D'6e260eb6ab1631607ea414d9ff8ede1155faa5d9'/>
+
+    <repos>
+        <repo name=3D'meta-tisdk' url=3D'https://github.com/TexasInstrumen=
ts/meta-tisdk.git' branch=3D'wrynose' commit=3D'12.02.00.07.04'>
+            <layers>
+                <layer>meta-ti-foundational</layer>
+            </layers>
+        </repo>
+        <repo name=3D'meta-arago' url=3D'https://git.yoctoproject.org/meta=
-arago' branch=3D'wrynose' commit=3D'12.02.00.07'>
+            <layers>
+                <layer>meta-arago-distro</layer>
+                <layer>meta-arago-extras</layer>
+            </layers>
+        </repo>
+        <repo name=3D'meta-virtualization' url=3D'https://git.yoctoproject=
.org/meta-virtualization' branch=3D'wrynose' commit=3D'f27e2594ab43f4e596eb=
8e287e7e446ef4064810'>
+            <layers/>
+        </repo>
+        <repo name=3D'meta-openembedded' url=3D'https://git.openembedded.o=
rg/meta-openembedded' branch=3D'wrynose' commit=3D'c0fcd7cca3760ef24e087ac4=
a31b8f357cb204da'>
+            <layers>
+                <layer>meta-networking</layer>
+                <layer>meta-python</layer>
+                <layer>meta-oe</layer>
+                <layer>meta-gnome</layer>
+                <layer>meta-filesystems</layer>
+                <layer>meta-multimedia</layer>
+            </layers>
+        </repo>
+        <repo name=3D'meta-ti' url=3D'https://git.yoctoproject.org/meta-ti=
' branch=3D'wrynose' commit=3D'12.02.00.07'>
+            <layers>
+                <layer>meta-ti-test</layer>
+                <layer>meta-ti-extras</layer>
+                <layer>meta-beagle</layer>
+                <layer>meta-ti-bsp</layer>
+            </layers>
+        </repo>
+        <repo name=3D'meta-arm' url=3D'https://git.yoctoproject.org/meta-a=
rm' branch=3D'wrynose' commit=3D'673e8d7c5dcd14de58092eb73e6ecc5eee5c1735'>
+            <layers>
+                <layer>meta-arm</layer>
+                <layer>meta-arm-toolchain</layer>
+            </layers>
+        </repo>
+        <repo name=3D'oe-core' url=3D'https://git.openembedded.org/openemb=
edded-core' branch=3D'wrynose' commit=3D'33a6bd6cc8a9a976902081642414bd67ad=
c74879'>
+            <layers>
+                <layer>meta</layer>
+            </layers>
+        </repo>
+        <repo name=3D'meta-edgeai' url=3D'https://git.ti.com/git/edgeai/me=
ta-edgeai.git' branch=3D'wrynose' commit=3D'12.02.00.07.04'>
+            <layers/>
+        </repo>
+    </repos>
+
+    <tools>
+        <tool type=3D'oe-layersetup'>
+            <var name=3D'BITBAKE_INCLUSIVE_VARS' value=3D'yes'/>
+        </tool>
+    </tools>
+</config>
--
2.34.1



-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
Links: You receive all messages sent to this group.
View/Reply Online (#17774): https://lists.yoctoproject.org/g/meta-arago/mes=
sage/17774
Mute This Topic: https://lists.yoctoproject.org/mt/122472552/9980135
Group Owner: meta-arago+owner@lists.yoctoproject.org
Unsubscribe: https://lists.yoctoproject.org/g/meta-arago/unsub [p-deshmukh@=
ti.com]
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-



--_000_CH0PR10MB489258300E6B8ECCD2421D60F44E2CH0PR10MB4892namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div style=3D"text-indent: 0px; white-space: pre-wrap; margin: 0px; font-fa=
mily: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, s=
ans-serif; font-size: 12pt; color: rgb(0, 0, 0);" class=3D"elementToProof">
Hi all, &nbsp;</div>
<div style=3D"text-indent: 0px; margin: 0px; font-family: Aptos, Aptos_Embe=
ddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 1=
2pt; color: rgb(0, 0, 0);" class=3D"elementToProof">
<br>
</div>
<div style=3D"text-indent: 0px; margin: 0px; font-family: Aptos, Aptos_Embe=
ddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 1=
2pt; color: rgb(0, 0, 0);" class=3D"elementToProof">
Please ignore this patch. We are moving forward with the 12.02.00.07.05 rel=
ease tag instead, so I will send a v2 shortly with the updated oe-config.</=
div>
<div style=3D"text-indent: 0px; margin: 0px; font-family: Aptos, Aptos_Embe=
ddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 1=
2pt; color: rgb(0, 0, 0);" class=3D"elementToProof">
<br>
</div>
<div style=3D"text-indent: 0px; margin: 0px; font-family: Aptos, Aptos_Embe=
ddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 1=
2pt; color: rgb(0, 0, 0);" class=3D"elementToProof">
Thanks,&nbsp;</div>
<div style=3D"text-indent: 0px; margin: 0px; font-family: Aptos, Aptos_Embe=
ddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 1=
2pt; color: rgb(0, 0, 0);" class=3D"elementToProof">
Pratham</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Pratham Deshmukh via =
meta-arago &lt;p-deshmukh=3Dti.com@lists.yoctoproject.org&gt;<br>
<b>Sent:</b> 27 November 2026 17:51<br>
<b>To:</b> meta-arago@lists.yoctoproject.org &lt;meta-arago@lists.yoctoproj=
ect.org&gt;<br>
<b>Cc:</b> Dmytriyenko, Denys &lt;denys@ti.com&gt;; Singh, Vishnu &lt;v-sin=
gh1@ti.com&gt;; Eatmon, Ryan &lt;reatmon@ti.com&gt;; Shilwant, Chirag &lt;c=
-shilwant@ti.com&gt;; Deshmukh, Pratham &lt;p-deshmukh@ti.com&gt;<br>
<b>Subject:</b> [meta-arago][oe-layersetup][PATCH] configs: processor-sdk-a=
nalytics: Add new config for Sitara AM62D SDK wrynose 12.02.00.07.04 Releas=
e</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">Add processor-sdk-analytics-horizon-12.02.00.07.04=
-config<br>
used for building AM62D.<br>
<br>
Signed-off-by: Pratham Deshmukh &lt;p-deshmukh@ti.com&gt;<br>
---<br>
&nbsp;...cs-horizon-12.02.00.07.04-config.conf.json | 136 +++++++++++++++++=
+<br>
&nbsp;...nalytics-horizon-12.02.00.07.04-config.txt |&nbsp; 16 +++<br>
&nbsp;...nalytics-horizon-12.02.00.07.04-config.yml |&nbsp; 87 +++++++++++<=
br>
&nbsp;...nalytics-horizon-12.02.00.07.04-config.xml |&nbsp; 66 +++++++++<br=
>
&nbsp;4 files changed, 305 insertions(+)<br>
&nbsp;create mode 100644 bitbake-setup/processor-sdk-analytics/processor-sd=
k-analytics-horizon-12.02.00.07.04-config.conf.json<br>
&nbsp;create mode 100644 configs/processor-sdk-analytics/processor-sdk-anal=
ytics-horizon-12.02.00.07.04-config.txt<br>
&nbsp;create mode 100644 kas/processor-sdk-analytics/processor-sdk-analytic=
s-horizon-12.02.00.07.04-config.yml<br>
&nbsp;create mode 100644 src/configs/processor-sdk-analytics/processor-sdk-=
analytics-horizon-12.02.00.07.04-config.xml<br>
<br>
diff --git a/bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-=
horizon-12.02.00.07.04-config.conf.json b/bitbake-setup/processor-sdk-analy=
tics/processor-sdk-analytics-horizon-12.02.00.07.04-config.conf.json<br>
new file mode 100644<br>
index 0000000..3ff490c<br>
--- /dev/null<br>
+++ b/bitbake-setup/processor-sdk-analytics/processor-sdk-analytics-horizon=
-12.02.00.07.04-config.conf.json<br>
@@ -0,0 +1,136 @@<br>
+{<br>
+&nbsp; &quot;version&quot;: &quot;1.0&quot;,<br>
+&nbsp; &quot;description&quot;: &quot;TI Processor SDK vwrynose-horizon-12=
.02.00.07.04&quot;,<br>
+&nbsp; &quot;sources&quot;: {<br>
+&nbsp;&nbsp;&nbsp; &quot;oe-layersetup&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;git-remote&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;remotes&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;origin&quot;:=
 {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;u=
ri&quot;: &quot;<a href=3D"https://git.ti.com/git/arago-project/oe-layerset=
up.git">https://git.ti.com/git/arago-project/oe-layersetup.git</a>&quot;<br=
>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;rev&quot;: &quot;master&q=
uot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;path&quot;: &quot;oe-layersetup&quot;=
<br>
+&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp; &quot;bitbake&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;git-remote&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;remotes&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;origin&quot;:=
 {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;u=
ri&quot;: &quot;<a href=3D"https://git.openembedded.org/bitbake">https://gi=
t.openembedded.org/bitbake</a>&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;rev&quot;: &quot;2.18&quo=
t;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;path&quot;: &quot;bitbake&quot;<br>
+&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp; &quot;meta-tisdk&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;git-remote&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;remotes&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;origin&quot;:=
 {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;u=
ri&quot;: &quot;<a href=3D"https://github.com/TexasInstruments/meta-tisdk.g=
it">https://github.com/TexasInstruments/meta-tisdk.git</a>&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;rev&quot;: &quot;wrynose&=
quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;path&quot;: &quot;meta-tisdk&quot;<br=
>
+&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp; &quot;meta-arago&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;git-remote&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;remotes&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;origin&quot;:=
 {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;u=
ri&quot;: &quot;<a href=3D"https://git.yoctoproject.org/meta-arago">https:/=
/git.yoctoproject.org/meta-arago</a>&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;rev&quot;: &quot;wrynose&=
quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;path&quot;: &quot;meta-arago&quot;<br=
>
+&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp; &quot;meta-virtualization&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;git-remote&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;remotes&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;origin&quot;:=
 {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;u=
ri&quot;: &quot;<a href=3D"https://git.yoctoproject.org/meta-virtualization=
">https://git.yoctoproject.org/meta-virtualization</a>&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;rev&quot;: &quot;wrynose&=
quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;path&quot;: &quot;meta-virtualization=
&quot;<br>
+&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp; &quot;meta-openembedded&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;git-remote&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;remotes&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;origin&quot;:=
 {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;u=
ri&quot;: &quot;<a href=3D"https://git.openembedded.org/meta-openembedded">=
https://git.openembedded.org/meta-openembedded</a>&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;rev&quot;: &quot;wrynose&=
quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;path&quot;: &quot;meta-openembedded&q=
uot;<br>
+&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp; &quot;meta-ti&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;git-remote&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;remotes&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;origin&quot;:=
 {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;u=
ri&quot;: &quot;<a href=3D"https://git.yoctoproject.org/meta-ti">https://gi=
t.yoctoproject.org/meta-ti</a>&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;rev&quot;: &quot;wrynose&=
quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;path&quot;: &quot;meta-ti&quot;<br>
+&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp; &quot;meta-arm&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;git-remote&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;remotes&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;origin&quot;:=
 {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;u=
ri&quot;: &quot;<a href=3D"https://git.yoctoproject.org/meta-arm">https://g=
it.yoctoproject.org/meta-arm</a>&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;rev&quot;: &quot;wrynose&=
quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;path&quot;: &quot;meta-arm&quot;<br>
+&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp; &quot;oe-core&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;git-remote&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;remotes&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;origin&quot;:=
 {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;u=
ri&quot;: &quot;<a href=3D"https://git.openembedded.org/openembedded-core">=
https://git.openembedded.org/openembedded-core</a>&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;rev&quot;: &quot;wrynose&=
quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;path&quot;: &quot;oe-core&quot;<br>
+&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp; &quot;meta-edgeai&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;git-remote&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;remotes&quot;: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;origin&quot;:=
 {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;u=
ri&quot;: &quot;<a href=3D"https://git.ti.com/git/edgeai/meta-edgeai.git">h=
ttps://git.ti.com/git/edgeai/meta-edgeai.git</a>&quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;rev&quot;: &quot;wrynose&=
quot;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;path&quot;: &quot;meta-edgeai&quot;<b=
r>
+&nbsp;&nbsp;&nbsp; }<br>
+&nbsp; },<br>
+&nbsp; &quot;bitbake-setup&quot;: {<br>
+&nbsp;&nbsp;&nbsp; &quot;configurations&quot;: [<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;name&quot;: &quot;arago&q=
uot;,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;description&quot;: &quot;=
TI Arago distro build&quot;,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;bb-layers&quot;: [ &quot;=
meta-tisdk/meta-ti-foundational&quot;,&quot;meta-arago/meta-arago-distro&qu=
ot;,&quot;meta-arago/meta-arago-extras&quot;,&quot;meta-virtualization&quot=
;,&quot;meta-openembedded/meta-networking&quot;,&quot;meta-openembedded/met=
a-python&quot;,&quot;meta-openembedded/meta-oe&quot;,&quot;meta-openembedde=
d/meta-gnome&quot;,&quot;meta-openembedded/meta-filesystems&quot;,&quot;met=
a-openembedded/meta-multimedia&quot;,&quot;meta-ti/meta-ti-test&quot;,&quot=
;meta-ti/meta-ti-extras&quot;,&quot;meta-ti/meta-beagle&quot;,&quot;meta-ti=
/meta-ti-bsp&quot;,&quot;meta-arm/meta-arm&quot;,&quot;meta-arm/meta-arm-to=
olchain&quot;,&quot;oe-core/meta&quot;,&quot;meta-edgeai&quot;,&quot;oe-lay=
ersetup&quot;
 ],<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;oe-fragments&quot;: [ &qu=
ot;oe-layersetup/localconf/local-arago64-v3&quot; ],<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;oe-fragments-one-of&quot;=
: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;machine&quot;=
: {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;d=
escription&quot;: &quot;Available target machines&quot;,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;o=
ptions&quot;: [ &quot;machine/am335x-evm&quot;,&quot;machine/am335x-hs-evm&=
quot;,&quot;machine/am437x-evm&quot;,&quot;machine/am437x-hs-evm&quot;,&quo=
t;machine/am57xx-evm&quot;,&quot;machine/am57xx-hs-evm&quot;,&quot;machine/=
am62xx-evm&quot;,&quot;machine/am62xx-lp-evm&quot;,&quot;machine/am62xxsip-=
evm&quot;,&quot;machine/am62axx-evm&quot;,&quot;machine/am62dxx-evm&quot;,&=
quot;machine/am62lxx-evm&quot;,&quot;machine/am62pxx-evm&quot;,&quot;machin=
e/am64xx-evm&quot;,&quot;machine/am65xx-evm&quot;,&quot;machine/am65xx-hs-e=
vm&quot;,&quot;machine/am68-sk&quot;,&quot;machine/am69-sk&quot;,&quot;mach=
ine/beagle-x15&quot;,&quot;machine/beaglebone&quot;,&quot;machine/beaglebon=
e-ai64&quot;,&quot;machine/beagleplay&quot;,&quot;machine/beagleplay-ti&quo=
t;,&quot;machine/beagley-ai&quot;,&quot;machine/j7-evm&quot;,&quot;machine/=
j7-hs-evm&quot;,&quot;machine/j721e-evm&quot;,&quot;machine/j721e-sk&quot;,=
&quot;machine/j7200-evm&quot;,&quot;machine/j7200-hs-evm&quot;,&quot;machin=
e/j721s2-evm&quot;,&quot;machine/j721s2-hs-evm&quot;,&quot;machine/j742s2-e=
vm&quot;,&quot;machine/j784s4-evm&quot;,&quot;machine/j784s4-hs-evm&quot;,&=
quot;machine/j722s-evm&quot;,&quot;machine/pocketbeagle2&quot;
 ]<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; },<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;distro&quot;:=
 {<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;d=
escription&quot;: &quot;Available distributions&quot;,<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &quot;o=
ptions&quot;: [ &quot;distro/arago&quot; ]<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; }<br>
+&nbsp;&nbsp;&nbsp; ]<br>
+&nbsp; }<br>
+}<br>
diff --git a/configs/processor-sdk-analytics/processor-sdk-analytics-horizo=
n-12.02.00.07.04-config.txt b/configs/processor-sdk-analytics/processor-sdk=
-analytics-horizon-12.02.00.07.04-config.txt<br>
new file mode 100644<br>
index 0000000..505ecbc<br>
--- /dev/null<br>
+++ b/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02=
.00.07.04-config.txt<br>
@@ -0,0 +1,16 @@<br>
+# This file takes repo entries in the format<br>
+# repo name,repo uri,repo branch,repo commit[,layers=3Dlayer1:layer2...:la=
yern]<br>
+<br>
+bitbake,https://git.openembedded.org/bitbake,2.18,6e260eb6ab1631607ea414d9=
ff8ede1155faa5d9<br>
+meta-tisdk,https://github.com/TexasInstruments/meta-tisdk.git,wrynose,12.0=
2.00.07.04,layers=3Dmeta-ti-foundational<br>
+meta-arago,https://git.yoctoproject.org/meta-arago,wrynose,12.02.00.07,lay=
ers=3Dmeta-arago-distro:meta-arago-extras<br>
+meta-virtualization,https://git.yoctoproject.org/meta-virtualization,wryno=
se,f27e2594ab43f4e596eb8e287e7e446ef4064810,layers=3D<br>
+meta-openembedded,https://git.openembedded.org/meta-openembedded,wrynose,c=
0fcd7cca3760ef24e087ac4a31b8f357cb204da,layers=3Dmeta-networking:meta-pytho=
n:meta-oe:meta-gnome:meta-filesystems:meta-multimedia<br>
+meta-ti,https://git.yoctoproject.org/meta-ti,wrynose,12.02.00.07,layers=3D=
meta-ti-test:meta-ti-extras:meta-beagle:meta-ti-bsp<br>
+meta-arm,https://git.yoctoproject.org/meta-arm,wrynose,673e8d7c5dcd14de580=
92eb73e6ecc5eee5c1735,layers=3Dmeta-arm:meta-arm-toolchain<br>
+oe-core,https://git.openembedded.org/openembedded-core,wrynose,33a6bd6cc8a=
9a976902081642414bd67adc74879,layers=3Dmeta<br>
+meta-edgeai,https://git.ti.com/git/edgeai/meta-edgeai.git,wrynose,12.02.00=
.07.04,layers=3D<br>
+<br>
+OECORELAYERCONF=3D./sample-files/bblayers.conf.sample<br>
+OECORELOCALCONF=3D./sample-files/local-arago64-v3.conf.sample<br>
+BITBAKE_INCLUSIVE_VARS=3Dyes<br>
diff --git a/kas/processor-sdk-analytics/processor-sdk-analytics-horizon-12=
.02.00.07.04-config.yml b/kas/processor-sdk-analytics/processor-sdk-analyti=
cs-horizon-12.02.00.07.04-config.yml<br>
new file mode 100644<br>
index 0000000..ba52a76<br>
--- /dev/null<br>
+++ b/kas/processor-sdk-analytics/processor-sdk-analytics-horizon-12.02.00.=
07.04-config.yml<br>
@@ -0,0 +1,87 @@<br>
+---<br>
+header:<br>
+&nbsp; version: 17<br>
+&nbsp; includes:<br>
+&nbsp;&nbsp;&nbsp; - kas/templates/bblayers.conf.yml<br>
+&nbsp;&nbsp;&nbsp; - kas/templates/local-arago64-v3.conf.yml<br>
+<br>
+target: tisdk-default-image<br>
+<br>
+repos:<br>
+&nbsp; bitbake:<br>
+&nbsp;&nbsp;&nbsp; url: &quot;<a href=3D"https://git.openembedded.org/bitb=
ake">https://git.openembedded.org/bitbake</a>&quot;<br>
+&nbsp;&nbsp;&nbsp; branch: &quot;2.18&quot;<br>
+&nbsp;&nbsp;&nbsp; commit: &quot;6e260eb6ab1631607ea414d9ff8ede1155faa5d9&=
quot;<br>
+&nbsp;&nbsp;&nbsp; path: &quot;sources/bitbake&quot;<br>
+&nbsp;&nbsp;&nbsp; layers:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; .: disabled<br>
+<br>
+&nbsp; meta-tisdk:<br>
+&nbsp;&nbsp;&nbsp; url: &quot;<a href=3D"https://github.com/TexasInstrumen=
ts/meta-tisdk.git">https://github.com/TexasInstruments/meta-tisdk.git</a>&q=
uot;<br>
+&nbsp;&nbsp;&nbsp; branch: &quot;wrynose&quot;<br>
+&nbsp;&nbsp;&nbsp; commit: &quot;12.02.00.07.04&quot;<br>
+&nbsp;&nbsp;&nbsp; path: &quot;sources/meta-tisdk&quot;<br>
+&nbsp;&nbsp;&nbsp; layers:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; meta-ti-foundational:<br>
+<br>
+&nbsp; meta-arago:<br>
+&nbsp;&nbsp;&nbsp; url: &quot;<a href=3D"https://git.yoctoproject.org/meta=
-arago">https://git.yoctoproject.org/meta-arago</a>&quot;<br>
+&nbsp;&nbsp;&nbsp; branch: &quot;wrynose&quot;<br>
+&nbsp;&nbsp;&nbsp; commit: &quot;12.02.00.07&quot;<br>
+&nbsp;&nbsp;&nbsp; path: &quot;sources/meta-arago&quot;<br>
+&nbsp;&nbsp;&nbsp; layers:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; meta-arago-distro:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; meta-arago-extras:<br>
+<br>
+&nbsp; meta-virtualization:<br>
+&nbsp;&nbsp;&nbsp; url: &quot;<a href=3D"https://git.yoctoproject.org/meta=
-virtualization">https://git.yoctoproject.org/meta-virtualization</a>&quot;=
<br>
+&nbsp;&nbsp;&nbsp; branch: &quot;wrynose&quot;<br>
+&nbsp;&nbsp;&nbsp; commit: &quot;f27e2594ab43f4e596eb8e287e7e446ef4064810&=
quot;<br>
+&nbsp;&nbsp;&nbsp; path: &quot;sources/meta-virtualization&quot;<br>
+<br>
+&nbsp; meta-openembedded:<br>
+&nbsp;&nbsp;&nbsp; url: &quot;<a href=3D"https://git.openembedded.org/meta=
-openembedded">https://git.openembedded.org/meta-openembedded</a>&quot;<br>
+&nbsp;&nbsp;&nbsp; branch: &quot;wrynose&quot;<br>
+&nbsp;&nbsp;&nbsp; commit: &quot;c0fcd7cca3760ef24e087ac4a31b8f357cb204da&=
quot;<br>
+&nbsp;&nbsp;&nbsp; path: &quot;sources/meta-openembedded&quot;<br>
+&nbsp;&nbsp;&nbsp; layers:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; meta-networking:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; meta-python:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; meta-oe:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; meta-gnome:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; meta-filesystems:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; meta-multimedia:<br>
+<br>
+&nbsp; meta-ti:<br>
+&nbsp;&nbsp;&nbsp; url: &quot;<a href=3D"https://git.yoctoproject.org/meta=
-ti">https://git.yoctoproject.org/meta-ti</a>&quot;<br>
+&nbsp;&nbsp;&nbsp; branch: &quot;wrynose&quot;<br>
+&nbsp;&nbsp;&nbsp; commit: &quot;12.02.00.07&quot;<br>
+&nbsp;&nbsp;&nbsp; path: &quot;sources/meta-ti&quot;<br>
+&nbsp;&nbsp;&nbsp; layers:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; meta-ti-test:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; meta-ti-extras:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; meta-beagle:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; meta-ti-bsp:<br>
+<br>
+&nbsp; meta-arm:<br>
+&nbsp;&nbsp;&nbsp; url: &quot;<a href=3D"https://git.yoctoproject.org/meta=
-arm">https://git.yoctoproject.org/meta-arm</a>&quot;<br>
+&nbsp;&nbsp;&nbsp; branch: &quot;wrynose&quot;<br>
+&nbsp;&nbsp;&nbsp; commit: &quot;673e8d7c5dcd14de58092eb73e6ecc5eee5c1735&=
quot;<br>
+&nbsp;&nbsp;&nbsp; path: &quot;sources/meta-arm&quot;<br>
+&nbsp;&nbsp;&nbsp; layers:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; meta-arm:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; meta-arm-toolchain:<br>
+<br>
+&nbsp; oe-core:<br>
+&nbsp;&nbsp;&nbsp; url: &quot;<a href=3D"https://git.openembedded.org/open=
embedded-core">https://git.openembedded.org/openembedded-core</a>&quot;<br>
+&nbsp;&nbsp;&nbsp; branch: &quot;wrynose&quot;<br>
+&nbsp;&nbsp;&nbsp; commit: &quot;33a6bd6cc8a9a976902081642414bd67adc74879&=
quot;<br>
+&nbsp;&nbsp;&nbsp; path: &quot;sources/oe-core&quot;<br>
+&nbsp;&nbsp;&nbsp; layers:<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; meta:<br>
+<br>
+&nbsp; meta-edgeai:<br>
+&nbsp;&nbsp;&nbsp; url: &quot;<a href=3D"https://git.ti.com/git/edgeai/met=
a-edgeai.git">https://git.ti.com/git/edgeai/meta-edgeai.git</a>&quot;<br>
+&nbsp;&nbsp;&nbsp; branch: &quot;wrynose&quot;<br>
+&nbsp;&nbsp;&nbsp; commit: &quot;12.02.00.07.04&quot;<br>
+&nbsp;&nbsp;&nbsp; path: &quot;sources/meta-edgeai&quot;<br>
diff --git a/src/configs/processor-sdk-analytics/processor-sdk-analytics-ho=
rizon-12.02.00.07.04-config.xml b/src/configs/processor-sdk-analytics/proce=
ssor-sdk-analytics-horizon-12.02.00.07.04-config.xml<br>
new file mode 100644<br>
index 0000000..5916fee<br>
--- /dev/null<br>
+++ b/src/configs/processor-sdk-analytics/processor-sdk-analytics-horizon-1=
2.02.00.07.04-config.xml<br>
@@ -0,0 +1,66 @@<br>
+&lt;?xml version=3D'1.0'?&gt;<br>
+&lt;config&gt;<br>
+&nbsp;&nbsp;&nbsp; &lt;description&gt;TI Processor SDK vwrynose-horizon-12=
.02.00.07.04&lt;/description&gt;<br>
+<br>
+&nbsp;&nbsp;&nbsp; &lt;xi:include href=3D'../../common/distro_arago.xml' x=
mlns:xi=3D'<a href=3D"http://www.w3.org/2001/XInclude'/">http://www.w3.org/=
2001/XInclude'/</a>&gt;<br>
+&nbsp;&nbsp;&nbsp; &lt;xi:include href=3D'../../common/machines.xml' xmlns=
:xi=3D'<a href=3D"http://www.w3.org/2001/XInclude'/">http://www.w3.org/2001=
/XInclude'/</a>&gt;<br>
+&nbsp;&nbsp;&nbsp; &lt;xi:include href=3D'../../templates/bblayers.conf.xm=
l' xmlns:xi=3D'<a href=3D"http://www.w3.org/2001/XInclude'/">http://www.w3.=
org/2001/XInclude'/</a>&gt;<br>
+&nbsp;&nbsp;&nbsp; &lt;xi:include href=3D'../../templates/local-arago64-v3=
.conf.xml' xmlns:xi=3D'<a href=3D"http://www.w3.org/2001/XInclude'/">http:/=
/www.w3.org/2001/XInclude'/</a>&gt;<br>
+<br>
+&nbsp;&nbsp;&nbsp; &lt;bitbake url=3D'<a href=3D"https://git.openembedded.=
org/bitbake">https://git.openembedded.org/bitbake</a>' branch=3D'2.18' comm=
it=3D'6e260eb6ab1631607ea414d9ff8ede1155faa5d9'/&gt;<br>
+<br>
+&nbsp;&nbsp;&nbsp; &lt;repos&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;repo name=3D'meta-tisdk' ur=
l=3D'<a href=3D"https://github.com/TexasInstruments/meta-tisdk.git">https:/=
/github.com/TexasInstruments/meta-tisdk.git</a>' branch=3D'wrynose' commit=
=3D'12.02.00.07.04'&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;lay=
ers&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &lt;layer&gt;meta-ti-foundational&lt;/layer&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;/la=
yers&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;/repo&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;repo name=3D'meta-arago' ur=
l=3D'<a href=3D"https://git.yoctoproject.org/meta-arago">https://git.yoctop=
roject.org/meta-arago</a>' branch=3D'wrynose' commit=3D'12.02.00.07'&gt;<br=
>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;lay=
ers&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &lt;layer&gt;meta-arago-distro&lt;/layer&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &lt;layer&gt;meta-arago-extras&lt;/layer&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;/la=
yers&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;/repo&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;repo name=3D'meta-virtualiz=
ation' url=3D'<a href=3D"https://git.yoctoproject.org/meta-virtualization">=
https://git.yoctoproject.org/meta-virtualization</a>' branch=3D'wrynose' co=
mmit=3D'f27e2594ab43f4e596eb8e287e7e446ef4064810'&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;lay=
ers/&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;/repo&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;repo name=3D'meta-openembed=
ded' url=3D'<a href=3D"https://git.openembedded.org/meta-openembedded">http=
s://git.openembedded.org/meta-openembedded</a>' branch=3D'wrynose' commit=
=3D'c0fcd7cca3760ef24e087ac4a31b8f357cb204da'&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;lay=
ers&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &lt;layer&gt;meta-networking&lt;/layer&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &lt;layer&gt;meta-python&lt;/layer&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &lt;layer&gt;meta-oe&lt;/layer&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &lt;layer&gt;meta-gnome&lt;/layer&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &lt;layer&gt;meta-filesystems&lt;/layer&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &lt;layer&gt;meta-multimedia&lt;/layer&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;/la=
yers&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;/repo&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;repo name=3D'meta-ti' url=
=3D'<a href=3D"https://git.yoctoproject.org/meta-ti">https://git.yoctoproje=
ct.org/meta-ti</a>' branch=3D'wrynose' commit=3D'12.02.00.07'&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;lay=
ers&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &lt;layer&gt;meta-ti-test&lt;/layer&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &lt;layer&gt;meta-ti-extras&lt;/layer&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &lt;layer&gt;meta-beagle&lt;/layer&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &lt;layer&gt;meta-ti-bsp&lt;/layer&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;/la=
yers&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;/repo&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;repo name=3D'meta-arm' url=
=3D'<a href=3D"https://git.yoctoproject.org/meta-arm">https://git.yoctoproj=
ect.org/meta-arm</a>' branch=3D'wrynose' commit=3D'673e8d7c5dcd14de58092eb7=
3e6ecc5eee5c1735'&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;lay=
ers&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &lt;layer&gt;meta-arm&lt;/layer&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &lt;layer&gt;meta-arm-toolchain&lt;/layer&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;/la=
yers&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;/repo&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;repo name=3D'oe-core' url=
=3D'<a href=3D"https://git.openembedded.org/openembedded-core">https://git.=
openembedded.org/openembedded-core</a>' branch=3D'wrynose' commit=3D'33a6bd=
6cc8a9a976902081642414bd67adc74879'&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;lay=
ers&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp; &lt;layer&gt;meta&lt;/layer&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;/la=
yers&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;/repo&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;repo name=3D'meta-edgeai' u=
rl=3D'<a href=3D"https://git.ti.com/git/edgeai/meta-edgeai.git">https://git=
.ti.com/git/edgeai/meta-edgeai.git</a>' branch=3D'wrynose' commit=3D'12.02.=
00.07.04'&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;lay=
ers/&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;/repo&gt;<br>
+&nbsp;&nbsp;&nbsp; &lt;/repos&gt;<br>
+<br>
+&nbsp;&nbsp;&nbsp; &lt;tools&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;tool type=3D'oe-layersetup'=
&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;var=
 name=3D'BITBAKE_INCLUSIVE_VARS' value=3D'yes'/&gt;<br>
+&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &lt;/tool&gt;<br>
+&nbsp;&nbsp;&nbsp; &lt;/tools&gt;<br>
+&lt;/config&gt;<br>
-- <br>
2.34.1<br>
<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#17774): <a href=3D"https://lists.yoctoproject.org/g/met=
a-arago/message/17774">
https://lists.yoctoproject.org/g/meta-arago/message/17774</a><br>
Mute This Topic: <a href=3D"https://lists.yoctoproject.org/mt/122472552/998=
0135">https://lists.yoctoproject.org/mt/122472552/9980135</a><br>
Group Owner: meta-arago+owner@lists.yoctoproject.org<br>
Unsubscribe: <a href=3D"https://lists.yoctoproject.org/g/meta-arago/unsub">=
https://lists.yoctoproject.org/g/meta-arago/unsub</a> [p-deshmukh@ti.com]<b=
r>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
<br>
</div>
</span></font></div>
</body>
</html>

--_000_CH0PR10MB489258300E6B8ECCD2421D60F44E2CH0PR10MB4892namp_--
