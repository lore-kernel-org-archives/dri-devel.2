Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D93606A681
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=YULjSJxa;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=YULjSJxa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F73E10E8A3;
	Wed,  9 Dec 2026 16:16:49 +0000 (UTC)
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazon11010069.outbound.protection.outlook.com [52.101.84.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADFD711243E
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:16:38 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=lT0jVR++U3pzbfz/32OPkwuqjAeTiITSHMwkUI3YgvBP/V9XJuDdAHw3u9J478x2qXMLLy0atYG3qi3Kerz/JfOgCLhX9ggooiXeoT9K4z4bWa1KrR8MXD7unkSpV5xeTjGGMw7p5GZ53A8tycbqCtaBRN78n4f/u4OE9mBbw9C3ojWQsXuhaTFOIxetuSj0lWF+HMIz6xOv1FQ3f5QWp+5RLetXCB8oeLgbx/kRaxVZujwuUrnTNmip+occvvQd1pvWL4y9xNzSAbV9jLftRtfelzjDF2wgtSm8+BCYnIWKVPr3XTo4iXcXTUTat0pGODkypz67R2vT9gnfyWoENg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OPe9+0BZUtD/0aRSK2RoG13yuFMpVmWCIdgFGzMfoaU=;
 b=fKyFIJftj4IvSwJEI9UG+G1ZyJLrWTPTq8uizgoePV8rGSQo15KCuJtsyMF+TY+LoIGDBNlKJ4sYx9DeSqlyStbZeSqa8J8uydvaOscLzqO1sVl/5nlsgLGNWJhUlU47NLaTXJxb9rIAEfw2/W/g8k/YgKcOsk8tkxujKkf5JbIW7hthmXwK+CJnh/XjatPAS/JQs+Cly5ewxTvcQEpZkO58LYaAQWKnOR/K6gjgERYM1PYSTyx2ygHF1MFGlPQEsCpBbToKafuFQuNXRDTQ2NVcNlhpxjBHP8BGZb7uFIo0w313xbtN3J9dmngt1q2LZhVNzF683Osh6lJ/i6jjwg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OPe9+0BZUtD/0aRSK2RoG13yuFMpVmWCIdgFGzMfoaU=;
 b=YULjSJxasZfgtcpZG3GOmHOsiAPVPpGFqlKkDpvULqWSvdsnH9haYOmNBU0brtgiC3tFZEjCX5b7dziR5Mcida4zMxoDRAJlyMsqk1bTSDeue2aoIQzV3qh5IK941mQ9bwE5TN3PHlVlo+1oSIr/UvJRlKkRnTwRgoHc9H9NYyI=
Received: from DUZPR01CA0073.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:3c2::11) by DB9PR08MB7606.eurprd08.prod.outlook.com
 (2603:10a6:10:309::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:16:23 +0000
Received: from MAD0EPF000008B7.eurprd04.prod.outlook.com
 (2603:10a6:10:3c2:cafe::81) by DUZPR01CA0073.outlook.office365.com
 (2603:10a6:10:3c2::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:16:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MAD0EPF000008B7.mail.protection.outlook.com (10.167.241.139) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 9 Dec 2026 16:16:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kE9duoGeMXAaqAMlhH35PV1Px2D0MfFxnLQ/97AXJuQbcel0WFtGPfp3w5lL0JQPUoayAhrjYqbJwLrJFRD1jFIPumlYF30i5S8vbwx3VrFNVP+nuB3cgt+pZVfdJwA5iomdYl25wMuop4oHpSb7plAYT4wltRdKe5gLLCEHbK1BxRiKmkx8hdyRzjDrlKJPYSOFaxUAddJkKusZ4FvZ/cYr0GCjA3ekDNvQTNN5W0xbG+6/AKT67hZUqRq9vFX03BELX3ZiMgi22U7EppaiUiKomTuTEhNEWEa59bBJm1yg1piBM00JtWoJV87//zI8BNVljLqI4VSOXVvHocv2Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OPe9+0BZUtD/0aRSK2RoG13yuFMpVmWCIdgFGzMfoaU=;
 b=rbyor97LzDwm060A936yIDHCkxk2rrykvRxq9+UIJRdpI9GRRVRC6RsNfofawSZndwFE02kRAWrSey8HpHtdlmMOO3CUsJCmAAGOnxGf8fxS/K5bXk1Ej+CubVS0eJJho92KazBYHsXkolcD6/qf9taLU5ED/Gb8sw9tS8H2g1eb89wGikl9+cUnL8Vpi/I/rsDmgWmfNMizhvxA593BAaYRKl1fSqkg63sbCurMyrPpZ/bE/X1AStgW4HXJNWxmq7knDKzke+gXHvnqrT7x90ttClkQcHkGP5kgJtqzoRCcusaFTFjLu9WKv6qAihrPlA0OxqGUBbWSsPDk8aG9Fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OPe9+0BZUtD/0aRSK2RoG13yuFMpVmWCIdgFGzMfoaU=;
 b=YULjSJxasZfgtcpZG3GOmHOsiAPVPpGFqlKkDpvULqWSvdsnH9haYOmNBU0brtgiC3tFZEjCX5b7dziR5Mcida4zMxoDRAJlyMsqk1bTSDeue2aoIQzV3qh5IK941mQ9bwE5TN3PHlVlo+1oSIr/UvJRlKkRnTwRgoHc9H9NYyI=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16) by AS2PR08MB9665.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 16:15:46 +0000
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2]) by MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:15:46 +0000
From: Karunika Choo <karunika.choo@arm.com>
To: dri-devel@lists.freedesktop.org
Cc: nd@arm.com, Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 linux-kernel@vger.kernel.org, Akash Goel <akash.goel@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Subject: [PATCH v3 03/17] drm/panthor: Add AM_PARTITION_CONTROL support
Date: Wed,  9 Dec 2026 16:14:55 +0000
Message-ID: <20261209161518.3540772-4-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161518.3540772-1-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P265CA0068.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2af::22) To MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MIWPR08MB568805:EE_|AS2PR08MB9665:EE_|MAD0EPF000008B7:EE_|DB9PR08MB7606:EE_
client-request-id: 02cd0ca2-3ff1-43fd-9762-9bdc29674a82
request-id: 99f8f2e0-073e-4517-d0fa-08df560fae90
X-MS-Office365-Filtering-Correlation-Id: f5a4ba80-232c-4d85-3c58-08df560fc484
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|56012099006|11063799006|6133799003|3023799007|22082099003|261022113327099003|261021121427099003|261009220027099003|261021123027099003|261102123227099003|261009223327099003|261028144727099003|10067099003|261026140227099003|261009223027099003|261009221727099003|261022075727099003|261022105027099003|261009221227099003|261026121527099003|18002099003;
X-Microsoft-Antispam-Message-Info-Original: Sa8XWZYuEegfPh/CDaoO1PMQ68p5La8MgiDdqCeh4WdbT4vyAzdDF7oVKrPKEg7tswj81HOK42y8WFAmVJ8JAnb2DQ7jTS4E3Y/evThW3xn5Xbj4fRk6et5qIelhU0xI4++YawDfgiBEtKcxZYQ17n44yPvJEnPpBq1uU/14OV7ePu6dk+KRDzrvgf9fUVWU6OaeWDsNGGXAyu0fLilx1r+xkLacbc1Kva5xnT0yG/x+3Zlbw7hBaJ0ZDU6yvP3PAo40P36Ps4fQ1e+HYOxrqmbVGuKj+eXOIGsmCm/Cz/U7c2wy94tjVcMso4g212NcvOzw6XU8sqFMpBZ4n2mKsoLdRCdwBOIpLIbplnbDaNadKKyD9Y5aOi5n+eFb6yqS49qbyg2S9eOCpIRo7BtSib2RhLgG5orJj4WaR6rRcVjbbGrii7dsEuonmP8UdWzU4CEBvTA6i7sf/tk4KjMIYNywCfGrbuy0AGz1SAuQCDe0j6KbDIn/4dsq2/I2o3tRI5YWHxaNJFs88lVDM4SPd3AujLQQFlSa8WsNbTDXCKEMwS0/LEskWukzsC6rsZ/HXNXTc4fZtJVDJP415LfHQBRGa6+mulxvLMUjl5X6PRW+itBEVfrmGCfV2RsBPlUA
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(56012099006)(11063799006)(6133799003)(3023799007)(22082099003)(261022113327099003)(261021121427099003)(261009220027099003)(261021123027099003)(261102123227099003)(261009223327099003)(261028144727099003)(10067099003)(261026140227099003)(261009223027099003)(261009221727099003)(261022075727099003)(261022105027099003)(261009221227099003)(261026121527099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: Ba2ThvrfPBAsMnnJs9NFNC7XQcNFOWz+tp/60EHrxLDZhKeTfUTssXXpp6EVLEDGksYFevZFZgaTMq3DUyVxNmtkuujKpBnbe4sI6NGhCbHbywmqe2KQEr1EYCtwmWA9WaUXrhvd7iKxWn2PRkwbL8QSfKgPgBz5eHUMpzZFcfCKsctMCNY1VXyDA/3hpz7wixZN2JnMKhT300T1LmhMLWkRs+TXpuHnhU6OFl1MZlvICw7pAEEFHYrQJDKEsnkMDAYgQjNIdeOpIQO4aIzKEHMLKzKIEB5GkHbNePhMzWXAktD1BSwvz/VCbrMikZj4Wv62TgRKCwpTq/Jrz+k1pQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB9665
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MAD0EPF000008B7.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 99f8f2e0-073e-4517-d0fa-08df560fae90
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|14060799003|82310400026|23010399003|1800799024|376014|35042699022|56012099006|11063799006|6133799003|22082099003|18002099003|3023799007|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|261009220027099003|261022113327099003|10067099003|261009223327099003|261102123227099003|261009223027099003|261021121427099003|261009221727099003|261009221227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: KWY+KaBopDmft7iorGqAWCYVgW12YYo1JTHellXeD/MZq4X9HeiqpauVEjV2ba5OCeDEqr0DQhJP7NtaPsa1onWbbmIQUZv9EYKHqfrGCci0uSUVTbclTOcR75utkPT8BXGMQM+2s3acX78MWzlr4kF3GNaNkp1j0GfAPm4YV8JjtkX9/XHwjCdzqVaXxthMazmgbyYMVcmVOI20XJYiOsnF1HeF2qL2ohQ9iPw2ObR3Ng0ZeSHQ467M3JzD/pGeiJhvwJpDqZ5KXRNyOiv6Ps1jnQfdkGEJqHpf7ESwMguFjhbtNSeOuKZStSL5jeW/xNKJOo4myJiRxFd/Aphl4juRmZqlyVMcVSL9LsoFhNiKkF5zZxL3dBviwB512UMWa5SzdXVL49k0mc73pujakLsEMCea0cQJWtPCboDNtnVhs+52WAz6YO+rU/JY8KpXZI+DzGOAEhvGiM9zS5GR5Xk/9TE2Bf+Sb98uhXi0nA+k/2RFKbtBJU9PfQ6HAEm8jwiz9f3n0Ygg6UZ1bTAh6phN6D/5hYZN18xRh7GketWHy+ZDBTRdROZTdrKckcpsMNQ3Sid7yvt8y7C7Cmgk4NkJRtG9vHypzsOTKJUYvLHLNmCGrmEHAg+PQeHSL9Uy9+pPGBJ91Lp9MO0ng/Rc9okTIoARvUkCYS4ddFMykRI=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(14060799003)(82310400026)(23010399003)(1800799024)(376014)(35042699022)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(3023799007)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261009220027099003)(261022113327099003)(10067099003)(261009223327099003)(261102123227099003)(261009223027099003)(261021121427099003)(261009221727099003)(261009221227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: fwiBdgx/BDZjPfPPVggGShyDF70FZpiJ3GXwGqYT1fLAvXawhuNYObRlOTuaOQaWIbXTT5H+FIt8hUZCEAE6eT+p1jPjrZH5F0+POdKqtUo1NDlmYi0Okw0dw+wQ4qMZlTYdikUiBIIIRncBeCMo9zEK/OWDrXERo0Ttd96IB4LybbZ4B9s/kgJiZzDdNCs2k9Ar0swU5JMaJ/YFypglBYfLPjSjyNO7I4x9GZeD60LQOmGhUBN+Hw3/V9Uzw9FpcJidY1Pm68oLOWj03GrJx2HtWBfo78POLXFi/gBDN4+smDhL3CTWydWy7yn3AxeWHynabxUsZUBal4Hh2PlUlrhnJ4ISBUskYsMXemx9enr+fVEkQtqJo7N2wE9rVPfsqFtCP7AURLOQJtA8/EaFvumPfb0Dad79Uupx2YTxmvuBir/UzXo/LZOphyyxlfzA
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:16:22.9527 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f5a4ba80-232c-4d85-3c58-08df560fc484
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008B7.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB7606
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mali v15 AM GPUs expose AM_PARTITION_CONTROL blocks to manage partition
access windows.

Add a Panthor arbitration platform driver and connect it to Kconfig and
the build system.

Get partition-control register ranges and interrupts from named
resources of the arbitration device. Use pcN names to identify
partition-control blocks.

Provide helpers to open, close and yield access windows.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
v2:
- Revert child node discovery changes from v1 for register and
  interrupts.
- Fixes the following issues raised by sashiko:
  - Use DEV_PM_OPS and MODULE_DEVICE_TABLE macros
  - Change %llx to %pa for res.start
  - Simplify and clean up runtime PM handling.
  - Relax read_poll_timeout due to longer timeouts
  - Extend pc->lock to state checks to serialize against state changes
    triggered by partition commands.
  - Remove implicit close during window_open.
  - CLOSE_WINDOW during termination only when runtime PM is available.
  - Add irq_lock to prevent MMIO access as a result of shared IRQ  while
    GPU is powered off.
  - Add check for allocation failure from devm_kasprintf.
- Link: https://lore.kernel.org/all/20260922205802.1AC3E1F000FF@smtp.kernel.org/
v1:
- Updated DT structure and accompanying parsing to handle child nodes
  instead of named platform resources.
- Add child device population/depopulation.
- Remove blocking waits on partition open, close and yield operations.
- Adds YIELD_IDLE helper.

 drivers/gpu/drm/panthor/Kconfig               |  10 +
 drivers/gpu/drm/panthor/Makefile              |   1 +
 drivers/gpu/drm/panthor/arbitration/Makefile  |  13 +
 .../panthor/arbitration/panthor_arbitration.h |  27 ++
 .../arbitration/panthor_arbitration_drv.c     | 142 +++++++
 .../arbitration/panthor_partition_control.c   | 379 ++++++++++++++++++
 .../arbitration/panthor_partition_control.h   |  29 ++
 7 files changed, 601 insertions(+)
 create mode 100644 drivers/gpu/drm/panthor/arbitration/Makefile
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_partition_control.h

diff --git a/drivers/gpu/drm/panthor/Kconfig b/drivers/gpu/drm/panthor/Kconfig
index e17c93035e8b7..04b11b933290e 100644
--- a/drivers/gpu/drm/panthor/Kconfig
+++ b/drivers/gpu/drm/panthor/Kconfig
@@ -30,3 +30,13 @@ config DRM_PANTHOR_SYSTEM
 	  AM GPUs. This block provides GPU-wide control outside the main GPU
 	  register window, including reset handling and management of shared
 	  clock and regulator resources.
+
+config DRM_PANTHOR_ARBITRATION
+	tristate "HW-assisted virtualization for Mali 5th Gen AM GPUs"
+	depends on DRM_PANTHOR
+	depends on OF
+	help
+	  Enable support for the arbitration blocks found on Arm Mali 5th Gen
+	  AM GPUs. These blocks manage partition controls, resource groups and
+	  access-window scheduling, allowing multiple access windows to share
+	  GPU resources under hardware-assisted arbitration.
diff --git a/drivers/gpu/drm/panthor/Makefile b/drivers/gpu/drm/panthor/Makefile
index 488a5e03efbc4..5d4d0ae64952e 100644
--- a/drivers/gpu/drm/panthor/Makefile
+++ b/drivers/gpu/drm/panthor/Makefile
@@ -15,5 +15,6 @@ panthor-y := \
 
 obj-$(CONFIG_DRM_PANTHOR) += panthor.o
 obj-$(CONFIG_DRM_PANTHOR_SYSTEM) += system/
+obj-$(CONFIG_DRM_PANTHOR_ARBITRATION) += arbitration/
 
 CFLAGS_panthor_gpu.o := -I$(src)
diff --git a/drivers/gpu/drm/panthor/arbitration/Makefile b/drivers/gpu/drm/panthor/arbitration/Makefile
new file mode 100644
index 0000000000000..b0b6b2e3edf8d
--- /dev/null
+++ b/drivers/gpu/drm/panthor/arbitration/Makefile
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0 OR MIT
+# Copyright 2026 ARM Limited. All rights reserved.
+
+obj-$(CONFIG_DRM_PANTHOR_ARBITRATION) += panthor_arbitration.o
+panthor_arbitration-y := \
+	panthor_arbitration_drv.o \
+	panthor_partition_control.o
+
+INCLUDES = \
+	-I$(src)/..
+
+ccflags-y += $(INCLUDES)
+subdir-ccflags-y += $(INCLUDES)
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
new file mode 100644
index 0000000000000..fc3610aefae29
--- /dev/null
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: GPL-2.0 or MIT */
+/* Copyright 2026 ARM Limited. All rights reserved. */
+
+#ifndef __PANTHOR_ARBITRATION_H__
+#define __PANTHOR_ARBITRATION_H__
+
+#include <linux/ioport.h>
+#include <linux/fwnode.h>
+
+struct device;
+struct panthor_partition_control;
+
+#define AM_ARB_MAX_PC_COUNT			1
+#define AM_ARB_MAX_AW_COUNT			16
+
+/**
+ * struct panthor_arbitration - Arbitration device
+ */
+struct panthor_arbitration {
+	/** @dev: Device pointer */
+	struct device *dev;
+
+	/** @pc: Pointer array to partition control data */
+	struct panthor_partition_control *pc[AM_ARB_MAX_PC_COUNT];
+};
+
+#endif
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
new file mode 100644
index 0000000000000..a27d24c3679fa
--- /dev/null
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
@@ -0,0 +1,142 @@
+// SPDX-License-Identifier: GPL-2.0 or MIT
+/* Copyright 2026 ARM Limited. All rights reserved. */
+
+#include <linux/module.h>
+#include <linux/of_device.h>
+#include <linux/of_platform.h>
+#include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
+#include <linux/types.h>
+#include <linux/of_address.h>
+#include <linux/of.h>
+
+#include "panthor_arbitration.h"
+#include "panthor_partition_control.h"
+
+#define PANTHOR_PM_AUTOSUSPEND_DELAY_MS 100
+
+static int panthor_arbitration_runtime_suspend(struct device *dev)
+{
+	struct panthor_arbitration *adev = dev_get_drvdata(dev);
+	int ret = 0;
+
+	ret = panthor_partition_control_suspend(adev);
+	if (ret)
+		return ret;
+
+	return 0;
+}
+
+static int panthor_arbitration_runtime_resume(struct device *dev)
+{
+	struct panthor_arbitration *adev = dev_get_drvdata(dev);
+	int ret = 0;
+
+	ret = panthor_partition_control_resume(adev);
+	if (ret)
+		return ret;
+
+	return 0;
+}
+
+static int panthor_arbitration_probe(struct platform_device *pdev)
+{
+	struct panthor_arbitration *adev;
+	struct device *dev = &pdev->dev;
+	int ret;
+
+	if (!pdev)
+		return -EINVAL;
+
+	adev = devm_kzalloc(dev, sizeof(*adev), GFP_KERNEL);
+	if (!adev)
+		return -ENOMEM;
+
+	adev->dev = dev;
+
+	dev_set_drvdata(dev, adev);
+
+	pm_runtime_enable(dev);
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret)
+		goto err_disable_pm;
+
+	ret = panthor_partition_control_init(adev);
+	if (ret)
+		goto err_term;
+
+	ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
+	if (ret)
+		goto err_depopulate;
+
+	pm_runtime_set_autosuspend_delay(dev, PANTHOR_PM_AUTOSUSPEND_DELAY_MS);
+	pm_runtime_use_autosuspend(dev);
+
+	pm_runtime_put_autosuspend(dev);
+
+	return 0;
+
+err_depopulate:
+	of_platform_depopulate(dev);
+
+err_term:
+	panthor_partition_control_term(adev);
+	pm_runtime_put_sync_suspend(dev);
+
+err_disable_pm:
+	pm_runtime_disable(dev);
+	return ret;
+}
+
+static void panthor_arbitration_remove(struct platform_device *pdev)
+{
+	struct panthor_arbitration *adev = platform_get_drvdata(pdev);
+	int ret;
+
+	if (!adev)
+		return;
+
+	ret = pm_runtime_resume_and_get(adev->dev);
+	if (ret < 0)
+		dev_warn(adev->dev, "failed to resume during remove: %d", ret);
+
+	of_platform_depopulate(adev->dev);
+
+	pm_runtime_disable(adev->dev);
+
+	panthor_partition_control_term(adev);
+
+	if (ret >= 0)
+		pm_runtime_put_noidle(adev->dev);
+
+	pm_runtime_dont_use_autosuspend(adev->dev);
+	pm_runtime_set_suspended(adev->dev);
+}
+
+static DEFINE_RUNTIME_DEV_PM_OPS(panthor_arbitration_pm_ops,
+				 panthor_arbitration_runtime_suspend,
+				 panthor_arbitration_runtime_resume,
+				 NULL);
+
+static const struct of_device_id panthor_arbitration_of_match[] = {
+	{ .compatible = "arm,mali-gen5-am-arbitration" },
+	{ /* Sentinel */ },
+};
+MODULE_DEVICE_TABLE(of, panthor_arbitration_of_match);
+
+static struct platform_driver panthor_arbitration_driver = {
+	.probe = panthor_arbitration_probe,
+	.remove = panthor_arbitration_remove,
+	.driver = {
+		.name = "panthor-arbitration",
+		.of_match_table = panthor_arbitration_of_match,
+		.pm = pm_ptr(&panthor_arbitration_pm_ops),
+	},
+};
+
+module_platform_driver(panthor_arbitration_driver);
+
+MODULE_AUTHOR("ARM Ltd.");
+MODULE_DESCRIPTION("Panthor HW-assisted virtualization Driver");
+MODULE_LICENSE("Dual MIT/GPL");
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
new file mode 100644
index 0000000000000..330d0bf5fd375
--- /dev/null
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
@@ -0,0 +1,379 @@
+// SPDX-License-Identifier: GPL-2.0 or MIT
+/* Copyright 2026 ARM Limited. All rights reserved. */
+
+#include <linux/bitfield.h>
+#include <linux/interrupt.h>
+#include <linux/iopoll.h>
+#include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
+#include <linux/property.h>
+
+#include "panthor_arbitration.h"
+#include "panthor_device_io.h"
+#include "panthor_partition_control.h"
+
+#define AM_PART_IRQ_RAWSTAT			0x40
+#define AM_PART_IRQ_CLEAR			0x44
+#define AM_PART_IRQ_MASK			0x48
+#define AM_PART_IRQ_STATUS			0x4C
+#define   PART_RESET_DONE			BIT(3)
+#define   PART_INVALID_COMMAND			BIT(6)
+
+#define AM_PART_STATE				0x60
+#define   AM_PART_STATE_GET(x)			FIELD_GET(GENMASK(11, 8), x)
+#define     PART_STATE_RESET			0
+#define     PART_STATE_WINDOW_OPENING		1
+#define     PART_STATE_WINDOW_OPEN		7
+#define     PART_STATE_WINDOW_CLOSED		8
+#define   AM_PART_STATE_WINDOW_GET(x)		FIELD_GET(GENMASK(15, 12), x)
+
+#define AM_PART_COMMAND				0x100
+#define   AM_PART_SET_COMMAND(x)		FIELD_PREP(GENMASK(7, 0), x)
+#define     PART_CMD_YIELD_IDLE			0x10
+#define     PART_CMD_YIELD_NOW			0x11
+#define     PART_CMD_CLOSE_WINDOW		0x20
+#define     PART_CMD_OPEN_WINDOW		0x21
+#define   AM_PART_SET_WINDOW(x)			FIELD_PREP(GENMASK(11, 8), x)
+
+#define AW_UNASSIGNED				-1
+
+#define PART_CONTROL_IRQ_MASK \
+	(PART_RESET_DONE | PART_INVALID_COMMAND)
+
+#define PART_REG_POLL_SLEEP_US			10
+#define PART_STATE_TRANSITION_TIMEOUT_US	5000000
+
+/**
+ * struct panthor_partition_control - Partition control data
+ */
+struct panthor_partition_control {
+	/** @dev: Device pointer */
+	struct device *dev;
+
+	/** @name: Resource name */
+	char *name;
+
+	/** @iomem: CPU mapping of the partition control IOMEM region */
+	void __iomem *iomem;
+
+	/** @irq: IRQ number */
+	int irq;
+
+	/** @irq_lock: Lock protecting IRQ state. */
+	spinlock_t irq_lock;
+
+	/** @irq_suspended: Flag indicating if IRQ was suspended. */
+	bool irq_suspended;
+
+	/** @lock: Proctects partition control state data */
+	spinlock_t lock;
+
+	/** @current_aw: currently open access window */
+	int current_aw;
+
+	/** @closing: synchronous closing of the partition */
+	bool closing;
+};
+
+static void partition_irq_suspend(struct panthor_partition_control *pc)
+{
+	scoped_guard(spinlock_irqsave, &pc->irq_lock) {
+		pc->irq_suspended = true;
+
+		if (!pm_runtime_status_suspended(pc->dev))
+			gpu_write(pc->iomem, AM_PART_IRQ_MASK, 0);
+	}
+	synchronize_irq(pc->irq);
+}
+
+static void partition_irq_resume(struct panthor_partition_control *pc)
+{
+	guard(spinlock_irqsave)(&pc->irq_lock);
+	pc->irq_suspended = false;
+	gpu_write(pc->iomem, AM_PART_IRQ_MASK, PART_CONTROL_IRQ_MASK);
+}
+
+static u32 partition_state_get(struct panthor_partition_control *pc)
+{
+	const u32 state = gpu_read(pc->iomem, AM_PART_STATE);
+
+	return AM_PART_STATE_GET(state);
+}
+
+static u8 partition_aw_get(struct panthor_partition_control *pc)
+{
+	const u32 state = gpu_read(pc->iomem, AM_PART_STATE);
+
+	return AM_PART_STATE_WINDOW_GET(state);
+}
+
+static int partition_state_wait(struct panthor_partition_control *pc, u32 state)
+{
+	u32 partition_state;
+
+	return read_poll_timeout(partition_state_get, partition_state,
+				 partition_state == state,
+				 PART_REG_POLL_SLEEP_US,
+				 PART_STATE_TRANSITION_TIMEOUT_US,
+				 false, pc);
+}
+
+static int yield_now(struct panthor_partition_control *pc)
+{
+	guard(spinlock_irqsave)(&pc->lock);
+
+	if (partition_state_get(pc) == PART_STATE_RESET)
+		return 0;
+
+	if (partition_state_get(pc) != PART_STATE_WINDOW_OPEN)
+		return -EAGAIN;
+
+	gpu_write(pc->iomem, AM_PART_COMMAND,
+		  AM_PART_SET_COMMAND(PART_CMD_YIELD_NOW));
+
+	return 0;
+}
+
+static int yield_idle(struct panthor_partition_control *pc)
+{
+	guard(spinlock_irqsave)(&pc->lock);
+
+	if (partition_state_get(pc) == PART_STATE_RESET)
+		return 0;
+
+	if (partition_state_get(pc) != PART_STATE_WINDOW_OPEN)
+		return -EAGAIN;
+
+	gpu_write(pc->iomem, AM_PART_COMMAND,
+		  AM_PART_SET_COMMAND(PART_CMD_YIELD_IDLE));
+
+	return 0;
+}
+
+static int window_close(struct panthor_partition_control *pc)
+{
+	guard(spinlock_irqsave)(&pc->lock);
+
+	if (partition_state_get(pc) == PART_STATE_RESET)
+		return 0;
+
+	if (partition_state_get(pc) != PART_STATE_WINDOW_OPEN)
+		return -EAGAIN;
+
+	pc->closing = true;
+
+	gpu_write(pc->iomem, AM_PART_COMMAND,
+		  AM_PART_SET_COMMAND(PART_CMD_CLOSE_WINDOW));
+
+	return 0;
+}
+
+static int window_open(struct panthor_partition_control *pc, u8 aw_id)
+{
+	if (aw_id >= AM_ARB_MAX_AW_COUNT)
+		return -EINVAL;
+
+	guard(spinlock_irqsave)(&pc->lock);
+
+	if (partition_state_get(pc) == PART_STATE_WINDOW_OPEN) {
+		u8 cur_aw = partition_aw_get(pc);
+
+		if (cur_aw == aw_id)
+			return 0;
+
+		dev_warn(pc->dev,
+			 "%s: OPEN_WINDOW(%u): Already opened for aw=%u, state=%u. Closing...",
+			 pc->name, aw_id, cur_aw, partition_state_get(pc));
+
+		return -EBUSY;
+	}
+
+	gpu_write(pc->iomem, AM_PART_COMMAND,
+		  AM_PART_SET_COMMAND(PART_CMD_OPEN_WINDOW) | AM_PART_SET_WINDOW(aw_id));
+
+	pc->current_aw = aw_id;
+
+	return 0;
+}
+
+static void partition_handle_reset_done(struct panthor_partition_control *pc)
+{
+	scoped_guard(spinlock_irqsave, &pc->lock) {
+		pc->current_aw = AW_UNASSIGNED;
+
+		/* RESET_DONE from CLOSE_WINDOW */
+		if (pc->closing)
+			pc->closing = false;
+	}
+}
+
+static irqreturn_t partition_irq_raw_handler(int irq, void *data)
+{
+	struct panthor_partition_control *pc = data;
+	u32 status;
+
+	scoped_guard(spinlock_irqsave, &pc->irq_lock) {
+		if (pc->irq_suspended)
+			return IRQ_NONE;
+	}
+
+	status = gpu_read(pc->iomem, AM_PART_IRQ_STATUS);
+	if (!status)
+		return IRQ_NONE;
+
+	if (status & PART_RESET_DONE)
+		partition_handle_reset_done(pc);
+
+	if (status & PART_INVALID_COMMAND)
+		dev_warn(pc->dev, "%s: Invalid command", pc->name);
+
+	gpu_write(pc->iomem, AM_PART_IRQ_CLEAR, status);
+
+	return IRQ_HANDLED;
+}
+
+int panthor_partition_control_suspend(struct panthor_arbitration *adev)
+{
+	for (int i = 0; i < AM_ARB_MAX_PC_COUNT; i++) {
+		struct panthor_partition_control *pc = adev->pc[i];
+
+		if (!pc)
+			continue;
+
+		partition_irq_suspend(pc);
+	}
+
+	return 0;
+}
+
+int panthor_partition_control_resume(struct panthor_arbitration *adev)
+{
+	for (int i = 0; i < AM_ARB_MAX_PC_COUNT; i++) {
+		struct panthor_partition_control *pc = adev->pc[i];
+
+		if (!pc)
+			continue;
+
+		partition_irq_resume(pc);
+	}
+
+	return 0;
+}
+
+void panthor_partition_control_term(struct panthor_arbitration *adev)
+{
+	for (int i = 0; i < AM_ARB_MAX_PC_COUNT; i++) {
+		struct panthor_partition_control *pc = adev->pc[i];
+
+		if (!pc)
+			continue;
+
+		partition_irq_suspend(pc);
+
+		if (!pm_runtime_status_suspended(pc->dev))
+			if (!WARN_ON(window_close(pc) < 0))
+				WARN_ON(partition_state_wait(pc, PART_STATE_RESET));
+	}
+}
+
+static int partition_control_init(struct panthor_arbitration *adev, int i)
+{
+	struct panthor_partition_control *pc;
+	struct device *dev = adev->dev;
+	struct irq_data *irqdata;
+	struct resource *res;
+	void __iomem *iomem;
+	u32 irq_flags = 0;
+	char *name;
+	int irq;
+	int ret;
+
+	if (adev->pc[i])
+		return dev_warn_probe(dev, -ENODEV,
+				      "partition %u already present", i);
+
+	pc = devm_kzalloc(dev, sizeof(*pc), GFP_KERNEL);
+	if (!pc)
+		return -ENOMEM;
+
+	name = devm_kasprintf(dev, GFP_KERNEL, "pc%d", i);
+	if (!name)
+		return -ENOMEM;
+
+	res = platform_get_resource_byname(to_platform_device(dev),
+					   IORESOURCE_MEM, name);
+	if (!res)
+		return -ENODEV;
+
+	iomem = devm_ioremap_resource(dev, res);
+	if (IS_ERR(iomem))
+		return dev_err_probe(dev, PTR_ERR(iomem), "%s: Failed to ioremap", name);
+
+	pc->name = name;
+	pc->dev = dev;
+	pc->iomem = iomem;
+
+	spin_lock_init(&pc->irq_lock);
+	pc->irq_suspended = true;
+
+	spin_lock_init(&pc->lock);
+	pc->current_aw = AW_UNASSIGNED;
+
+	irq = platform_get_irq_byname(to_platform_device(dev), name);
+	if (irq < 0)
+		return irq;
+
+	pc->irq = irq;
+
+	irqdata = irq_get_irq_data(irq);
+	if (irqdata)
+		irq_flags = irqd_get_trigger_type(irqdata);
+
+	ret = devm_request_irq(
+		dev, irq, partition_irq_raw_handler, irq_flags | IRQF_SHARED,
+		devm_kasprintf(dev, GFP_KERNEL, "panthor-%s-irq", name), pc);
+	if (ret)
+		return ret;
+
+	adev->pc[i] = pc;
+
+	partition_irq_resume(pc);
+
+	return 0;
+}
+
+int panthor_partition_control_init(struct panthor_arbitration *adev)
+{
+
+	for (int i = 0; i < AM_ARB_MAX_PC_COUNT; i++) {
+		int ret = partition_control_init(adev, i);
+
+		if (ret == -ENODEV)
+			continue;
+
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+int panthor_partition_control_open_window(struct panthor_partition_control *pc, u8 aw_id)
+{
+	return window_open(pc, aw_id);
+}
+
+int panthor_partition_control_close_window(struct panthor_partition_control *pc)
+{
+	return window_close(pc);
+}
+
+int panthor_partition_control_yield_now(struct panthor_partition_control *pc)
+{
+	return yield_now(pc);
+}
+
+int panthor_partition_control_yield_idle(struct panthor_partition_control *pc)
+{
+	return yield_idle(pc);
+}
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.h b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.h
new file mode 100644
index 0000000000000..9a688d7bbdb1f
--- /dev/null
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.h
@@ -0,0 +1,29 @@
+/* SPDX-License-Identifier: GPL-2.0 or MIT */
+/* Copyright 2026 ARM Limited. All rights reserved. */
+
+#ifndef __PANTHOR_PARTITION_CONTROL_H__
+#define __PANTHOR_PARTITION_CONTROL_H__
+
+#include <linux/types.h>
+
+struct device;
+struct panthor_arbitration;
+struct panthor_partition_control;
+
+int panthor_partition_control_init(struct panthor_arbitration *adev);
+
+void panthor_partition_control_term(struct panthor_arbitration *adev);
+
+int panthor_partition_control_suspend(struct panthor_arbitration *adev);
+
+int panthor_partition_control_resume(struct panthor_arbitration *adev);
+
+int panthor_partition_control_open_window(struct panthor_partition_control *pc, u8 aw_id);
+
+int panthor_partition_control_close_window(struct panthor_partition_control *pc);
+
+int panthor_partition_control_yield_now(struct panthor_partition_control *pc);
+
+int panthor_partition_control_yield_idle(struct panthor_partition_control *pc);
+
+#endif
-- 
2.43.0

