Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0724606A680
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 15:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=g5QrwZoj;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Pmcsu0Rj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F18510E70A;
	Wed, 23 Dec 2026 15:26:12 +0000 (UTC)
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18FC410E70A
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 15:26:01 +0000 (UTC)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
 by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaNFs2194320;
 Wed, 23 Dec 2026 09:25:56 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=8Aw5g+8D8D/vfdBC1iOwwGDGxeoCMGWh5+sgfWLVK
 f0=; b=g5QrwZoj4Zlka5eZ3+JshsUutZVa3naELgUknOX0PfnJRwdnGkcjJrF+p
 e8fraciDHa84UnB/QpdZaKAmBZAow4d48Rme4Bj951039EUcAQ+6DqQYViNzbISF
 QzKQrQRIa4gfexgcTqGuRrUB1IJrzhH8Vlg7A2iXGB+tZ6fRwBhjMxQSjFMnjGbV
 3/w0+N90Z16aJ3vVMV1EwDyf5rH9yA5s9kSPaCtEB2Gf6RGTz1MiYeQorg7ib2FE
 3nz0agQplyuF5rM/X5nA9T16Ntcbe/ziSYB1gt1eyrCJy9tcVLK/vk5ipJujPgQL
 BYrtEzXxr/KHO/mTKtpdk70kCJf5Q==
Received: from dm1pr04cu001.outbound.protection.outlook.com
 (mail-centralusazon11010006.outbound.protection.outlook.com [52.101.61.6])
 by m0380145.ppops.net (PPS) with ESMTPS id 4jr8002snn-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Wed, 23 Dec 2026 09:25:55 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yi9IZ3XOnM3EfMmU/Mev08kPJ7rVEpLPbzaCHaEKSUixn1x+6ycWT1OVeFL7M54saugzD2AfDy7nBH83sdnRF4LvqzNli2Vz1XyxFTnQ2UOFx8DZJQE1CYy/Gynv9U8l77wUT2Sn2KmAvcyVaQU1yDuOqc7XA2OYJ5XV/iH5t62JsboNRl/hNtTBGzfRrUQ+pGU25L53mmFlf0cjEeMr9+jXQgJyreqKt1hncKFIPgZYLWCQt6g8BU0N7g5Ghz17gWDWwh2+0+euPz8gXOTmpl48bRvBi2azistJBNISlI0m4+QVmAzXQmDb0Dh+5xtj1tmZ0b1Y1bdJKPZn4oaKbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8Aw5g+8D8D/vfdBC1iOwwGDGxeoCMGWh5+sgfWLVKf0=;
 b=rylDCvakIvoAZgEX3RnJns/2ZwJryW9Z2Lv7TmmNuTJUSy5VddmBWDx215bQMqepKGhmmRlCnPXKYsR0kePQ+HjTI2zlNA8tHdJw/p4ErLxIotmZGngrjllor6BQWAHvp0VAX1JInvV1krp95C3su1G5uEh7CZvrn3HfEq8yEQv81TmKD5itmgqGVWW0aKOsonAzaVY9scyLm8+cBpTe1PbWdlsdTfW+iI+IA8P94PGrWVexhpKr8EZ0cS94Vcg28Az+Us93pL0Kcbwxyse/Zw1ffN8mzJG5is+gwrxWuy+F3LQ1l3eXWE1/fOUNrZPizA2rgtpqg45uG+cpgsuL/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=linux.intel.com smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8Aw5g+8D8D/vfdBC1iOwwGDGxeoCMGWh5+sgfWLVKf0=;
 b=Pmcsu0Rj33J0zaY0uvdzCPseNlMmBdrP3j3Ee8+kaVKDVHPe0aW7/HEBnk9uVF+4n3I6wrxM6aKW9Q1HPT9TwGMuQEv19zbUix+3FKPlxloFkYz7s1/ItF4nY3eTJwD4xS0Sr7T13tHpfxL6xoRmn0uIIeNjc97LRLOjEsUPvlI=
Received: from CH0PR03CA0120.namprd03.prod.outlook.com (2603:10b6:610:cd::35)
 by CO1PR10MB4676.namprd10.prod.outlook.com (2603:10b6:303:9e::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 15:25:52 +0000
Received: from CH2PEPF000166C2.namprd04.prod.outlook.com
 (2603:10b6:610:cd:cafe::1c) by CH0PR03CA0120.outlook.office365.com
 (2603:10b6:610:cd::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 15:25:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CH2PEPF000166C2.mail.protection.outlook.com (10.167.244.228) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 15:25:51 +0000
Received: from DLEE201.ent.ti.com (157.170.170.76) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 23 Dec
 2026 09:25:25 -0600
Received: from DLEE209.ent.ti.com (157.170.170.98) by DLEE201.ent.ti.com
 (157.170.170.76) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 23 Dec
 2026 09:25:24 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 23 Dec 2026 09:25:24 -0600
Received: from localhost (ti.dhcp.ti.com [10.24.51.48] (may be forged))
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BNFPNAx2169821;
 Wed, 23 Dec 2026 09:25:24 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 00/14] Add DRM driver for Solomon SSD16xx e-paper
 display controllers
From: Devarsh Thakkar <devarsht@ti.com>
To: Javier Martinez Canillas <javierm@redhat.com>
CC: "Thakkar, Devarsh" <devarsht@ti.com>, Maxime Ripard <mripard@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann
 <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Menon, Nishanth"
 <nm@ti.com>, "Raghavendra, Vignesh" <vigneshr@ti.com>, Tero Kristo
 <kristo@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>,
 LiangCheng Wang <zaq14760@gmail.com>,
 "SAHU, JEEVAN KUMAR" <j-sahu@ti.com>, "Hegde, Yogesh" <y-hegde@ti.com>,
 "Sadik, Shaik Mahammed" <s-sadik@ti.com>, "Bajjuri, Praneeth"
 <praneeth@ti.com>
In-Reply-To: <xlv15wwwp44l.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
References: <20261019213726.4145532-1-devarsht@ti.com>
 <xlv1o6bweu88.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
 <avMWcdpHuf8CX41p@houat> <ff738606-0ca7-44d9-8389-43bafd624b9e@ti.com>
 <xlv15wwwp44l.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
Date: Wed, 23 Dec 2026 20:55:22 +0530
Message-ID: <179803952262.402578.4115549164000027289.b4-reply@b4>
X-Mailer: b4 0.15.2
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C2:EE_|CO1PR10MB4676:EE_
X-MS-Office365-Filtering-Correlation-Id: 33959308-edf9-4ca1-ccf5-08df61090729
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|7416014|82310400026|376014|1800799024|36860700016|261009223027099003|261102123227099003|261028144727099003|10067099003|56012099006|4143699003|261022115727099003|261026140227099003|261021121427099003|261022105027099003|261022113327099003|261022075727099003|261026121527099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: tJpNkScfatv0htvYI3avmrIkBsYfy6ra39bLuJ887LF7hmlXOqXJIp2PxqgUmIbkM/bGRKIwF7tgl9e+OFxXDNAEP3g/WTwufqi42xBWjUu2QX9qQiiSn8SyUbCmjJsUJr2TAzYv5g1dsKd0I/+CIF/DuJubiCbCtnb8tGhOayljJs1glYFfCgBvVfWU6qYmSLckPJgXkeabzMdJuD5uhmAAq3PemxOlTcLq9Gf87wPUGb4QyCAN81fQNX8vHSDNzDr+MI9k0Fxn7C4E28zCwKIZjnpOTfK1m81heahlc+JXYQuZV7gfEldiCZBoAFKKYW+KWgbK5B6rQXvy8kkoRe4s56hbjG/ZcNj7yGQgq9bpk5fdDmafP9n0XSnA076hJOzZj1c6gXecqgwl6cObDj6WB7V0ycdD2iQ9zKJoU5YVWN0VjZgFR4eUegwP1pnl27RRDLubdVutEOslJk36wdnc2hX3PbtTgqczQlXzTuwXIFRYIVCsQwG396iWA6Nb2oFLHt+8UFPyEkhW1OJ/KjlaorI7FKzjG29OlBANAvTet/BH8z5ilyg5D4vvXUH3SvtlNbtlOhO04SvKiSFvjQZSKu53vrHXngflMVf06DlpaeWBjtW6eQfuPkfQUUjPH4tRYQnigSRhOLthAilbNsqdR76qUj0q1oJ6AXJflawAA4rgNl6F9RztXUB2pU7tOFsOb4A/PUd5qSj+9DGTVQ==
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(23010399003)(7416014)(82310400026)(376014)(1800799024)(36860700016)(261009223027099003)(261102123227099003)(261028144727099003)(10067099003)(56012099006)(4143699003)(261022115727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022113327099003)(261022075727099003)(261026121527099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0QZ1o9g8iCfZ4bg+u9bA831JiCaK6bkCJgNXZ2bqyqlwZiAIro4KhWNn+P0DhOdEQrVJqwTkVLm4iTmaYCYQ95UcZXwKe75VuKbFecMCSuXS6isPWGypTlithW3Zpn9682vqOk0uiFBp4qerjj5BgxI5jt2ld943GjwZCjKoX47aVqVwSZ0O45Qaa9i8bioIfYJch7ypxg/HjpXy65dHSzMc4gJkaqIlQUcr1IO13OMIIblNC+A1o5btuApRS35loHLmgV+UwbCvWzEwU7QmcNI6vlS1+Gco3qJ929ZTwtGuFyZs9zZd0OybppuddkzpRxuF7j3JSi2QlqiuxEh+/hMtY4Kng81u4NuPhrdS8TcwYM3k7WccwHm8jGu16TVmG5Dss7V5MTAi76KiSZRVPLZ8UIty61+g9hpNVt8cOR57hrgHCoSOB1XYoX18JBkV
X-Exchange-RoutingPolicyChecked: dn98QZ0kHDd4ITD180syngWDOidzmawyBGK1G6tf6HwsiM78l+CxV9IbtGoVheTlkzng0/fkhW4B5dVukav3DE+knD3xjXcXDk9GvcpCm8bI9l+fb1YN7Jvzg/06O0Zr84iTeRgsbqdHvT8G8ZMMBtbjSLFFTQ3SM1/bzllE9vVTetdNvbQw2nFtomrXCYgBXo/UaeZh82P7unM3+vYI45hCvZyhkIpjvp26rjOVgqU3Cq47ACdlmkdYMH0RPH8MMVP+p+cxgi4+u5qEXCW/UZKJxkGiYXEGzLrcS31o6uKp7Ok/u7RmgWRS3nnzA9oDFizlXiEDAFQG0mcHaa1TeQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 15:25:51.1716 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 33959308-edf9-4ca1-ccf5-08df61090729
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166C2.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR10MB4676
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1OSBTYWx0ZWRfX9JJUqpgdlEgL
 KlVBSqXVG6lrK2YvIU8OapZQtGFVX0RchmAmRwStefE5Tzbyody5XNqKXayW9N+QWijDYH+Tu6y
 HR+waIJJrc4rs9yC3pzhaasqyouN8Rk=
X-Authority-Analysis: v=2.4 cv=auEnmiZV c=1 sm=1 tr=0 ts=6b2be803 cx=c_pps
 a=h5F5dVrtafxD4HcxutFXpg==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8
 a=1QGKMkjJeX_jFGj9UvMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: UtnYdalXgbmrVeK89hEWGOS_CjxII24x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1OSBTYWx0ZWRfX+KV4T2caQlYA
 8TsT80YT7JqFMNMFGN/o+7lF3V3fnrPjXI02riC8QQEFj+34mgbZ4pm9RVb9shL9OSHkO9pHaHx
 D7fa0rLQVvxyhldW+xsJwSW85q5uTCYyrMjBvKucLblZu9zairzvrZD49+UJNW36KBX+nObw/Yi
 FpCWjDKqgZ6zyUJRsmJ5V9jCqdZDA0wmeudoXEDX1tiZpHWuSLZxuvBoNL/kcDbG3dhnTWQiERt
 yPLLhxANp7ZwqovPYIrR8y6/1hqxvfNvvPIXllRJ6QccO3zovKJXxJLtmJUrN81TCiJLpI6JVmo
 0F41SImDiOV5PGOXcvKky5LA3hbIbeHFBJBG/IXzpICZgntqTJhyDZpoSSulZlZO6lv0eH5G2WA
 W1fztXbdthto9+epUdYJ+UOeUy93ip+m7vLpNjt73z/lX8v1wedBotg6gzHmCjQuNHFfiIxLEBE
 1Nw8q0ONu8BAWxDlunQ==
X-Proofpoint-GUID: UtnYdalXgbmrVeK89hEWGOS_CjxII24x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0
 malwarescore=0 suspectscore=0 impostorscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230059
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-14 11:07:22+01:00, Javier Martinez Canillas wrote:
> "Thakkar, Devarsh" <devarsht@ti.com> writes:
> 

Hi Javier,

> Hello Devarsh,
> 
> > Hi Maxime, Javier,
> >
> > On 11/10/2026 6:35 PM, Maxime Ripard wrote:
> >
> > [...]
> >
> >
> > Thanks for the review, and agreed on the requirements. I will drop
> > the three property patches from v4 and use fixed per-panel defaults,
> > so v4 adds no new uAPI.
> 
> Thanks, I think that would be better to get things moving and allow
> the rest of the patches to land.

Thanks for confirming. 

Agreed, I have dropped those custom property
patches and working on v3 based on your earlier feedback on v2 and
also fixing any pending valid sashiko comments.
> 
> > I would also like your guidance on how to make these properties generic,
> > in particular on the open-source user-space requirement.
> >
> > To my knowledge, no display server or compositor targets e-paper today.
> > Users write standalone applications that drive the panel through KMS,
> > and ours are being built on LVGL [1], an MIT-licensed embedded GUI
> > library. I see that its upstream DRM backend already uses atomic commits
> > and sets plane and CRTC properties, so supporting a generic e-paper
> > property there should be feasible.
> >
> >   1. Would support in the upstream LVGL DRM backend be an acceptable
> >      open-source user?
> >
> >   2. Would a generic e-paper refresh mode property, created by a
> >      core helper and decoded by the core, be acceptable in principle?
> >      I would start with the refresh mode alone.
> >
> >   3. Would a CRTC property be the right object? A refresh drives
> >      the whole panel with one waveform after the planes are composed,
> >      so with more than one plane a per-plane mode could conflict
> >      within one commit? Though in general i have seen single plane
> > epaper panels only.
> >
> > Some background: I should have mentioned in the commit messages that
> > we brought up this topic at this year's Display Next Hackfest too, where
> > I presented on e-paper refresh modes and how parts of them could be
> > generalized in a common helper.
> >
> > Similar to drm_crtc_create_scaling_filter_property(), we can create
> > a helper the driver passes a default and the modes its panel supports,
> >
> >         drm_crtc_create_epaper_refresh_property(crtc,
> >                         DRM_EPAPER_REFRESH_PARTIAL,  /* default */
> >                         BIT(DRM_EPAPER_REFRESH_PARTIAL) |
> >                         BIT(DRM_EPAPER_REFRESH_FULL) |
> >                         BIT(DRM_EPAPER_REFRESH_FAST));
> >
> > and the core creates an "epaper_refresh" enum property limited to
> > those modes, and decodes it into the CRTC state, as it does for
> > the scaling filter property today.
> >
> > I have since written up an update of those slides in [2]. It goes
> > through each v3 property and its use cases, and covers which ones we
> > think can be generic and which should stay driver internal at least for
> > now. To summarize, for now the generic candidates are as below:
> >
> >   - refresh mode per update (partial / full / fast); the driver
> >     declares the subset its panel supports
> >   - refresh mode for the first frame of a new DRM master
> >   - clearing the panel when a new master opens, when it closes
> >     (including a crash), and on CRTC disable. A bistable panel
> >     otherwise keeps the last image.
> >
> > These depend on the application rather than the panel. For example,
> > a boarding-pass kiosk must erase the passenger's details on exit,
> > while a conference badge should keep the name shown.
> >
> > I see similar choices exist outside SSD16xx, so in future if new epaper
> > drivers are added they may benefit with these generic properties too.
> >
> > For e.g., The Waveshare reference drivers have separate full / fast /
> > partial update calls [3], and NXP's downstream EPDC driver takes a
> > waveform and a partial / full mode with each update [4]. The out-of-tree
> > rockchip_ebc driver uses partial updates for each frame and a global
> > refresh otherwise, and the PineNote tree adds a private ioctl to request
> > one global refresh [5].
> >
> > Could you please share your opinion on this ?
> >
> > Once the direction is clear, I will work on the generic properties as
> > a separate RFC, so that they do not block the driver.
> 
> I think that Maxime or the other DRM maintainers can have a more
> authoritative answer than me on how to allow the KMS properties
> to be accepted.

Thanks, I will go through provided suggestions.

Regards
Devarsh


