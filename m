Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21738.1796912166594027540
 for <meta-arago@lists.yoctoproject.org>;
 Thu, 10 Dec 2026 06:16:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@ti.com header.s=proofpoint-05-2026 header.b=DDjIkZec;
 dkim=pass header.i=@ticloud.onmicrosoft.com header.s=selector1-ticloud-onmicrosoft-com header.b=dINR5Br1;
 spf=pass (domain: ti.com, ip: 148.163.154.28, mailfrom: reatmon@ti.com)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAB6Jgu3919358;
	Thu, 10 Dec 2026 08:16:05 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=wJt5GVO8mwgwh
	2TRnK3JiCnrFwcXem/7Pc97qaei3TQ=; b=DDjIkZecvzVigQlWbkyFwlaUTL6oV
	LlMFTr1v5nZxSBVI0ZdYtESK3zaltCG4v1SziTrW8gI30+rx8KWoMhv2D1DKnWq6
	j3W4+pk5IM81yt7jQEeLbuGDYFdKbViMM9ilUr2kzig+ydO4jRATR3riJBMFoGAg
	E58H7ZhUVnacL4qbLQRwdA/bFn0Yv/AdgUdz0/9523JomiLj4DDrEyb+DIIqYyZX
	j7wV9u9XLeXqhZzpQfamrKa2xntXgUj9LmomIsPEKs1OuyxgD7met7cQhj29Qvff
	oePJuLV9oV28CZdaTd9DPzJXkupLd3BE17LYHZnbtpvTA9Fp+1h8JIgxQ==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010011.outbound.protection.outlook.com [52.101.46.11])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jfku2u91u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:16:05 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dqp3ToNTHoMKNIOyxbmiugPyAI7Is9Ebwtfw3DokAxhzwHxPrroiT0FClwSxa+iO/Bvtb6ApldZQqPUqjkxSyYKdxD32PJ9vOxs0O6wgAV8yF9OZWDiJPzQklV8L4ITMobOTZTvlVg6FjPJp8kkVBaR+Vr16Bul20XNlm4XyHGTZn8bS20QvQK+a2cRpNzg32EQbPM2GYIvVzNdjl2+sS/BYhCGfROUbShPxKp5qR3/pI6X+jHQQA2sO5tWBRRAYu5wUs0SgxQR3pY1z3dF6zAI302w4KMuk1/+nt0bODRccb43huUGe4irB24EyuSz/JR7A8wDqKeZ+VI1P1WjGng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wJt5GVO8mwgwh2TRnK3JiCnrFwcXem/7Pc97qaei3TQ=;
 b=X/zLikr63fhdxn9NDaHSxnw97AHdzObEIMEhedDpM78M0x0BRm7BYTngRG/aAUio3hHSMKYklR9qDQNy7mUrJCGrcUtrnrZ1SGPwrtL/Yw/mjxkwjAyf4K6rVU7P+UTzUmnWEJzAQgh+6whXBowXBR9lNI0QOenJ+etQFSS0EXZefzL7LKHOWJ7/MTsGoOthBbAnZAkczehbZPc5iQmyWjitOF0fosHU/m87IjCNfl1sEIa2mvzzYuNnu/efvkcSKlQODy+lsyYdbh/nlxErICOGwknD/nKUs8UCk709uwqEkYGHAVReNTdV0EgibCEeRL07kXoqXhhz248E5fTjrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.yoctoproject.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wJt5GVO8mwgwh2TRnK3JiCnrFwcXem/7Pc97qaei3TQ=;
 b=dINR5Br1l82B/+1UIuDU/Vq/pMnKCk3XpC2j20Zvf16Sv+VVPO5wgPOnsxOjOSW0/++7WnCMZJvVmx1xiRRvV0HqqHL25meT8cv2KdMzOZ5ducbm4kzGq7ptWvMROeC5Ra86gbcmH77WJMq45WKTlEz2PhCqyAVYnF0w0YO9kaE=
Received: from BN9PR03CA0327.namprd03.prod.outlook.com (2603:10b6:408:112::32)
 by DS0PR10MB997624.namprd10.prod.outlook.com (2603:10b6:8:315::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 14:16:01 +0000
Received: from BN2PEPF0000A992.namprd04.prod.outlook.com
 (2603:10b6:408:112:cafe::6b) by BN9PR03CA0327.outlook.office365.com
 (2603:10b6:408:112::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Thu, 10
 Dec 2026 14:16:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN2PEPF0000A992.mail.protection.outlook.com (10.167.248.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 10 Dec 2026 14:16:01 +0000
Received: from DLEE209.ent.ti.com (157.170.170.98) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 08:15:31 -0600
Received: from DLEE211.ent.ti.com (157.170.170.113) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 08:15:31 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 10 Dec 2026 08:15:31 -0600
Received: from grumpy (grumpy.dhcp.ti.com [128.247.81.229])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BAEFVKY1278957;
	Thu, 10 Dec 2026 08:15:31 -0600
Received: from reatmon by grumpy with local (Exim 4.97)
	(envelope-from <reatmon@ti.com>)
	id 1xbevj-0000000HM2O-1N3f;
	Thu, 10 Dec 2026 08:15:31 -0600
From: Ryan Eatmon <reatmon@ti.com>
To: Praneeth Bajjuri <praneeth@ti.com>,
        Denys Dmytriyenko
	<denys@konsulko.com>,
        <meta-arago@lists.yoctoproject.org>
Subject: [meta-arago][master][PATCH] arago.conf: Add native overrides for pipewire-jack dependencies
Date: Thu, 10 Dec 2026 08:15:31 -0600
Message-ID: <20261210141531.4136280-1-reatmon@ti.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A992:EE_|DS0PR10MB997624:EE_
X-MS-Office365-Filtering-Correlation-Id: b571d291-f2fa-4201-ea9f-08df56c81e77
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|261009221227099003|261009221727099003|261009223327099003|261009220027099003|261009223027099003|18002099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261026121527099003|10067099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: dBm7IOTmR2XfWrpj86ziv9OQkQrYkqW5KLR8JXazx0t62VwoJc+UDtjRatoyhr3NlvM14Aej7weeEYM29sIXkgeW4iSzElwVQooWoh7j74HUwV/ESB04Dp7kwYmXp1lkAEzWPB6Con/RpGml7QiRrY26V6g4CN48WTJmxE8fvUrdQVHMY2MrbESYpBpK7+pD8nuPQ87LmicT1sHyMAMcRIgkh4VWvZyfmPWLncr1DTx6dG2E/3Gk706x+vhj+xI/y5HIHEuKk8AW69DyVO3yiXva53GhNoIevUAZSoew03QBMTfsEQXiWA+b9D2ljdSypPdT7p0VK/Y0EnsMlNfrN+g4sGOAE3aZlA97v/VUyRHySJR8UTFgNv4TSNHGeHvKvdqKcziygFQuJKtXmGFa00RMlGAuBOgxQMzpJI4KDpSusNB1xv7I+8L0QeYpmZYqedHmLd0FCH8KXcEoD7XgGyZYyPJBCsoAJijKQebGR/xZpuK0w5aguXSmnrt5d6BTvyaPpiPI0koQ2npHX4A9dmQAvlRbRDL6f4hqwc7BDehB/rQbnQvQSOHdjKBdfnw6jDpqTfNrRUfEEJqjlNyL0VhdmNXtiR/OOSplNnWZzOCITinUQmO0K6BBCeS3mxmPEHYUEgBd5r6wk8hOEyOl/3AO03klQ/EKHtC2BC+4EBg=
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(261009221227099003)(261009221727099003)(261009223327099003)(261009220027099003)(261009223027099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261026121527099003)(10067099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 8ehCTvSmTuRg4gtNhnhEFuuUd5dxFCQ1oRaa5RlXJa5/bGIHzYbTIRDRwdy2z9AW7D1XjGDZ0uxr0hhuGpIqigBc9hqAGJkEVPvy71FquLKdLztXMlphmni3UWWAkW5z/8RcHQvfusQTpl2ZNfeuHpTYtHXFIoO9d7qjKR8/ZrEAYXMzA8StWhsu+BPkkLfkPp1zR88BbmtoeF5NkYdUBWRRg2wL7bsK1YQUwMjAp9ouRlw6Twhwmb56uti0XLqmxSz17LH5YWzxQaLACwkPN95psj5HZSpngK95YC0ujXfxxmpQTa8ZCWu41MUEoN4iW/o2p3MldFbH9knUOzZg4NRffAsbn6UGUU+PvYOOZh/J0xBax4AqnBMwB1HfTmIJmfzf+q5nTyf2syzLjx/mln/cWeFxqx4MIeFIhOq9WPweLIXq87GGdrnD7KfAEcYZ
X-Exchange-RoutingPolicyChecked: ch91hHRXDMPY4Tiu5BIBksa3QRKOmokZvSRKnm2NiUuWtbUtkPmRt8TSEuzVzdtZnOnp+xTKtF6dbHGQ+EiUUnybzyPNCGYsLD9D8rvp4fPJLauEuMjcdAVbazg0xUtd6ZUeFoypf8J23ZzPerupMVdbr5nadj3YNHzfvAJ8sTO12BPT3z22qIHR3fD081aM0t4EjwXM8v/eauwCcI4GmwGkx0q7BSMWWOP/fHgFHEoxVg29V49N/I9h8spMEsGKNdlmZbPAJaxsWGwuPO7rYdKJa5GhqHXqAImEPe31dMCT7Ao/QpCKPgwjhGY6ybgVhFutYhsFmIqO+o84OKuqRg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:16:01.3398
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b571d291-f2fa-4201-ea9f-08df56c81e77
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN2PEPF0000A992.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB997624
X-Proofpoint-ORIG-GUID: a64Kw7jQmi6KAWNJGEj9G-mzgen3Jm2g
X-Proofpoint-GUID: a64Kw7jQmi6KAWNJGEj9G-mzgen3Jm2g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NiBTYWx0ZWRfX0M/yFa3v6hbS
 zX+eGxk+wKADPHptxWG6moO/SWDsyhqS7EvsxkuUGhs3EQA0637q+Vw/xlE1JslY0D3ZpIhrarh
 i5Eck8M/ay42pdPrWo6BnBXBiBmGczw=
X-Authority-Analysis: v=2.4 cv=L+qI0OT8 c=1 sm=1 tr=0 ts=6b1ab425 cx=c_pps
 a=kVQeibrV0jayZGAE3rze0w==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=Q4-j1AaZAAAA:8 a=sozttTNsAAAA:8
 a=jF_5AjpP4TFbvTAYak8A:9 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NiBTYWx0ZWRfXz4SzF1NWs/fV
 sYSnT14xnjPlq357HepuEg0dRpQh340ntaEYY9kV5ZnHBGIvlN1nnoNUQV1F7LbSawEajk9IEQH
 GTNmEYzeUUwpNddAc1UTmIqZLVCg5UXHVj9bzCVop5z/qsHXIXDtSO5k5XKMDDp1mF1cBGn609N
 p4QMNTpA8hx3+Jr9IHVJqnEAEmN19RZnz62kWYsKkUdEStPrF9ejA8nR4ERA1hqqkhFFDfhULN0
 jTW1GGi5GD/7+J6VoPk+csqMmWG36mbX8epayopgcAyhcsl4pp+ASLbBCfDjj/ra/udj4K25bmN
 aw9n4vbtypcqz3r9O13sP5EFD9oOEXquvKUWNgHzCGtqYLyHTuBeLiNb5kHQUs17sNnP+MknYg8
 iaEVTgAHMydraUkfOH5oYpaW4AKudE+fWeH5oXQEyLzfKpH7ymao2DBD9ZUO0V3j/nnl0QqRsMM
 be6Vow3wfaRGjzy7zFg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 malwarescore=0 clxscore=1011
 phishscore=0 adultscore=0 bulkscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100056
List-Id: <meta-arago.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <meta-arago@lists.yoctoproject.org>; Thu, 10 Dec 2026 14:16:07 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/meta-arago/message/17791
Content-Type: text/plain; charset="utf-8"

A recent change in oe-core [1] has reworked how the pipeware recipe is
done.  This seems to have created a situation that if you turn on
pipewire-jack then the pipewire-native recipe depends on the jack-native
which does not exist in the upstream recipes.  This patch just turns on
native for all of the needed recipes.  There might be a better way of
doing this, but this was the brute force way of fixing it to get builds
going again.

[1] https://git.openembedded.org/openembedded-core/commit/?id=328082e3d0c07a64d4eb275a58455368669f1ce3

Signed-off-by: Ryan Eatmon <reatmon@ti.com>
---
 meta-arago-distro/conf/distro/arago.conf | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/meta-arago-distro/conf/distro/arago.conf b/meta-arago-distro/conf/distro/arago.conf
index 46e13d1c..3b203318 100644
--- a/meta-arago-distro/conf/distro/arago.conf
+++ b/meta-arago-distro/conf/distro/arago.conf
@@ -150,3 +150,12 @@ SKIP_META_VIRT_SANITY_CHECK = "1"
 LICENSE_FLAGS_ACCEPTED += "commercial_ffmpeg commercial_gstreamer1.0-libav"
 META_TI_TEST_FRAGMENT = "meta-ti-test/accept-commercial-license"
 addfragments ${OE_FRAGMENTS_PREFIX} META_TI_TEST_FRAGMENT OE_FRAGMENTS_METADATA_VARS OE_FRAGMENTS_BUILTIN
+
+# Because we turn on pipewiare-jack the recipes want to build pipewire-native,
+# but a bunch of dependencies do not support native.  Add that support here.
+BBCLASSEXTEND:append:pn-jack = " native"
+BBCLASSEXTEND:append:pn-libsamplerate0 = " native"
+BBCLASSEXTEND:append:pn-libsndfile1 = " native"
+BBCLASSEXTEND:append:pn-libvorbis = " native"
+BBCLASSEXTEND:append:pn-flac = " native"
+BBCLASSEXTEND:append:pn-libogg = " native"
-- 
2.43.0

