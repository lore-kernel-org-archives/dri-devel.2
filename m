Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691E7606A338
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:17:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=hLfUVL7w;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=hLfUVL7w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7321D112443;
	Wed,  9 Dec 2026 16:17:30 +0000 (UTC)
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazon11010015.outbound.protection.outlook.com [52.101.69.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C9971112445
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:17:16 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=doOkcn4DXXQ8TeCckf7eS3UcMV1BHPkhbetKb+SEE9kgwjh/xWkGB5IUUFhGjaCbCyrTWnW/ixyrhxTSFD6yq+zELwgM46jZjnl/SWm0hchooeOdYdrfo0zElrkqR5Qu5Oym3p3dTr9W6qMzcY+kr035M7D+W2cysoO/1hf17lBEg/jNFQc6fi2KzdVgiJktgejN0ZCQNY9lep9k8Ln9TiH14nsDpmTPW4Gm0/XPdXlmts6cc9b1TXXgmwudYUZ38+ES3E6IS5+VTuUF0WsKKZ63K+AC1GqqGAEV09J/D9iqsJyjtD2PIWMje6n22GF+72/KckofpyLnnUYm1et5fw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a85NiAA3Z9FPpFMGH0HSnqoZeBT1aj32GL2axGMPw0E=;
 b=FrXWMEGaEMaz+QISacnTfvLLw2ZfbZUIcrvyB5XpNIqdu7A6wwGSbuW/SiWdAhQL85ybVer8OH5u4uMN+Alg1HqcqIfK4BUNiSmbC7Ierr7wCg9FoDDUWrU8SSyZeVTpXMih2cW3q+8cJmvJ9wbebrt7Vgk56+J8A3bu66r+MvgfH0IMp8JUlCnujVmpk/7DSNm1kgpzlR0WbzHQafOVQFCz56D83uYmhE0vU4jI8gAcHwnkHuDc1K4vLDXD2VAjrt1riCj7mf96MSt59J783/E0xc8CgVRqb6lDSa4xdMqKGZWiZkIXeH2O64f9oB3tXcJ4bSCgxno6W0IOMgxDVw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a85NiAA3Z9FPpFMGH0HSnqoZeBT1aj32GL2axGMPw0E=;
 b=hLfUVL7weL54M9d+txWf1ZM/sQu3Uy+5SYwF8NywbdKP0DqZwZlxsUIu6YxGthCr8xifo4kalBL+pTDCHpNQuL7e0SVW7Bi/qdT4plycEn7w6BSKGeMOzu+C+DzF53jz8+Yi3a09AU/32sqnYiGx/skTg1iBG2AOX6u2kVmOGP8=
Received: from AM0P190CA0027.EURP190.PROD.OUTLOOK.COM (2603:10a6:208:190::37)
 by PAXPR08MB7597.eurprd08.prod.outlook.com (2603:10a6:102:23c::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 16:17:08 +0000
Received: from AM1PEPF000C1ADC.eurprd02.prod.outlook.com
 (2603:10a6:208:190:cafe::ae) by AM0P190CA0027.outlook.office365.com
 (2603:10a6:208:190::37) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Wed, 9
 Dec 2026 16:17:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AM1PEPF000C1ADC.mail.protection.outlook.com (10.167.242.107) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 16:17:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f8Ikquk1hPZo3u60EXgl7ctbpQ1/zxygVX1Q9RMD/WSLsBbm2QzLhVn/ESAtbacCjudfczipVA20LFD3SbLbez9cV4ry4bHmFSQ5xw4is/8GnX/izGTQbRbRNVw0Gczr5ni6rKGrcCfipCR6xyWAuy87mB25rEZWCbfz5stvog3Nt0ljZw01FF462qjVTJiwTmo5FnebmijTB/pSKqALy4TkCy4LocecHV6FwNZFQ3HJaE9FKPoU4ZRx1oxXzmf0AEAIhfAACshuCPwedqek4NCOOUg4YAdxNICwBqHPd6lWaPvqBklPISaLf1/mmptUp0ek7eMDcF15FCROWAkHVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a85NiAA3Z9FPpFMGH0HSnqoZeBT1aj32GL2axGMPw0E=;
 b=JNqaujb9ripiVqrIrYy76HfCnuBNPUEWfJHAGM67zGlfGfPrYSoLlVYPedHZDdCca2Oz8paa+m1TqIeBJ1wwtZyBl6kOnjES045Ni/XepAsR4QZvGOyWMJCDuX6di9oIf+DTr5qL/n0kBQ3xdjb8/TnZkunYsDYaAQUjStEf5rM9jHtRq50YkW3VfzPLorU0LBPuwDymnIgFof5ggK3SkZbodjyIjlcv2bCwl2qmPb5vRUWC6M2aDPOrtiZZzJzAoTp3EKqLS/vqCdY9ZMmyHzvDs5UTYUmMN9e5hpdKT0C7HApYsKdGLaTIhf5VjaaF65tLPHtTd+Wqw7beJ9ynqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a85NiAA3Z9FPpFMGH0HSnqoZeBT1aj32GL2axGMPw0E=;
 b=hLfUVL7weL54M9d+txWf1ZM/sQu3Uy+5SYwF8NywbdKP0DqZwZlxsUIu6YxGthCr8xifo4kalBL+pTDCHpNQuL7e0SVW7Bi/qdT4plycEn7w6BSKGeMOzu+C+DzF53jz8+Yi3a09AU/32sqnYiGx/skTg1iBG2AOX6u2kVmOGP8=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16) by DU2PR08MB10229.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 16:16:33 +0000
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2]) by MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:16:33 +0000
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
Subject: [PATCH v3 13/17] drm/panthor: Quiesce scheduler tick during system
 suspend
Date: Wed,  9 Dec 2026 16:15:05 +0000
Message-ID: <20261209161518.3540772-14-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161518.3540772-1-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P265CA0231.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:315::17) To MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MIWPR08MB568805:EE_|DU2PR08MB10229:EE_|AM1PEPF000C1ADC:EE_|PAXPR08MB7597:EE_
client-request-id: a6e86494-41ad-493a-932e-8157ee3d7f5c
request-id: 059b929c-d39b-48d5-0c19-08df560fca71
X-MS-Office365-Filtering-Correlation-Id: 9211341a-11d6-4384-4f4a-08df560fdf87
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|56012099006|22082099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261021123027099003|10067099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info-Original: i4rFMDZsU/A4rG09cLRpCeWDBiftC0ZXY+b54Xe50asEi/VaUuaVmIVxDdfzNdiafRpg7MA3ZqFsq5BEkSR5BoHM8kmRgzR5kg7g8jFApvZWD2YdvaUqD8QkW5rkmnkBiKGQEjQhq5b5tBG0R2YtP3OpGWQfpihvCOVqbgSruRTo5GKxP+DDGtlh8Ds+BFSJgKsg1GcysVYHrYjFMCngf8txyYNedaUuhk4Vuf6ANVqkVW9zd8G/4dPmUA3T4LQ27jCluvrfv6Mi8bXkPIBsvIKLjCtfvJl68jpT7kV8Tt3VyWzGf/Fh7IMGdBX0LnRH6zANv/ZypwwGKBxA0Fy9cgaPRlhkKIgHDJu6WmjsupeiWKO+mDY6sksWV9D+eJOBrcLjNRDrFurwqKkfqfqFFJ34NOX0DBa9OTz+18YAJ6S9HeBzx7qaWCpWnRKZUwC68DXteZGbkTsh5BVCY04XxgiaFXIOVd2EdYyT3foIa0Tqi6AlVVCgDEyzxVCbT+9YRRsFN6LZhJLmoNBSa25NCpjL5SpWJB6m8V8K1S9WR97hiHrt7mJ81Jym+ixFEKD1/pisa8Gu6dDz4YQjr1fOPq8kgBfRls57YyeiDBrzghFYzymt0gGCyxi7+I0N2oxENvtrYq8cGLpl7CTA+H/CsTJXolG35nc6IfZ/1UCV5eY=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(56012099006)(22082099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021123027099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: dZqF3xsPXz6IT6Qmp6G8b5YDw7nUhGdcVhXCZVOMrmyqwboCkmy1aExrBaXnCXOX6gz5Kq2AzJ11HlVpN6RYXTh742hF7QHmMJbMrkQrnzWfV1L2G5byPtDEtihXwmkLY31czvutBHNzpiEnt0DCvTWeVv599l8UEmsvV34mnTv0oR5Szua8nacAlQL4J2VnT9rbAHv2G0P4r091JDu8F1VAy60fB3NCQWaDfDmMG23WiQBW4S3MVCQuvTQiTB1gL7BNKgEl96gwGSmWgXyP3LfZveBSCOHHj5hSyETdyY48W94wvuWWxcpEP5T941hrM81KWT1BCtMlvIY2oQRguQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR08MB10229
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AM1PEPF000C1ADC.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 059b929c-d39b-48d5-0c19-08df560fca71
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|35042699022|14060799003|36860700016|82310400026|23010399003|376014|18002099003|22082099003|261021123027099003|56012099006|261102123227099003|10067099003|261026140227099003|261021121427099003|261022075727099003|261028144727099003|261022105027099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info: gGbIZ6vrL5jypWG9HflOqM4nCXO1BKw55olVgNYNQhlP75Ji54hrfsHtS6mlJrViXcYQvk0BorNun8EooT4zgQg7ZirDjDV/c/gwwECcX0Kr9eIPKRBeJ+DGLUxoWGsDI90gMu6ToFfm6xLF4WFpqZ18GmNr9lCs4PT5IAIV8K4OcRKZhwO+bMrEVQFoQff+doaX7/wJLgXFEPRll0VKGrrGCSk/4RAAUWdKKSc/kxu3IyE0ujKKMpwct/dVsXEBH7f3Iv8vRunZLifMNdlUC6v6XaFE4f/CKWjNUM/czRFn55IbUS3UmQcxWhrK0SqbY4++HR6aX7yJgbQjpibd/LXnY2KR8Uq8XjIBZ8Etq4a7Vrkq1CCjpgn09q6Nn445FAcwqnSMgkii39J+HYAYhPi8Vvd+VQTK0AwCKmJhGm2tuVTSOtYSbYkthHj2djEcSNeqCzy3P0JintUICm+gts5GoKnoQKLLlpBL6GZfiI5s7tSHVC2L5AonFOFTAKKFeN1faQO7I2A2zM2eUFwyMNDJL3DCKSG4LRMwtAA1ou2S1+iv/rzXFucRDPNa7XknCGJiiOCa4QD7A89EzEaOrFGe+JM91Yi/fxr6LKCo51ZeVE5aNGNRsaKj5ICzPCrtdixPtNwS3yRcXN9LXwnz/5THYMJfXiZIbyHla0ozS5w5VF2/EwxxoTDe3g7DndMt7hj2Snr1ixHqoE8T3+uUjg==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(35042699022)(14060799003)(36860700016)(82310400026)(23010399003)(376014)(18002099003)(22082099003)(261021123027099003)(56012099006)(261102123227099003)(10067099003)(261026140227099003)(261021121427099003)(261022075727099003)(261028144727099003)(261022105027099003)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 0YZcTuOyN3iGvUOCIoccEwbFBVpevCJFBwiB2YPNIvosfLAaCsLfHdXjGdYrELOO4d70xpIjVGBjRe8aI8G1r+dq7SajFjP1J56AxAYzObCOAqq7yhT+yA0cGK2xmeyPLOD+rP/BQVjggeg+aPsOYV+Zbg7s5TUqBOZyY/e8OMuyHzvJlsxbxde2RFviLXdXCKUberifwMDoEJ3I2ARPmrWvTFb85aIGpdi3vjTWR2sMYI68tKZjf7fy6svYV4M21XZ/oE6ij1wQ9IfuqYBg9K3tafyVExmyUlv9HuIGaYhHjG4MkaE1PF4o0GkqgvCHzH4Wu3MUxtxfuFxGanjDCRRKzsSSOLM54BowUjcgj84QtbdzMUFbdLVj/3ga7jAv7wvGys4KlV6Vrilv13AzN5iBCHmsyno6VBvWnyWsMyytr9hxRrMzI2ib9fhZIVnF
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:17:08.3670 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9211341a-11d6-4384-4f4a-08df560fdf87
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1ADC.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB7597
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

A scheduler tick can run during forced system suspend and access GPU
registers after the clocks have been disabled.

Add system suspend callbacks that disable and drain tick work before
forced suspend. Re-enable and queue a fresh tick after forced resume or
when suspend fails.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
 drivers/gpu/drm/panthor/panthor_device.c | 26 ++++++++++++++++++++++++
 drivers/gpu/drm/panthor/panthor_device.h |  3 +++
 drivers/gpu/drm/panthor/panthor_drv.c    |  8 ++++----
 drivers/gpu/drm/panthor/panthor_sched.c  | 15 ++++++++++++++
 drivers/gpu/drm/panthor/panthor_sched.h  |  2 ++
 5 files changed, 50 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_device.c b/drivers/gpu/drm/panthor/panthor_device.c
index 2ccd8ad6318d1..ba5252c27410f 100644
--- a/drivers/gpu/drm/panthor/panthor_device.c
+++ b/drivers/gpu/drm/panthor/panthor_device.c
@@ -662,3 +662,29 @@ int panthor_device_suspend(struct device *dev)
 	atomic_set(&ptdev->pm.state, PANTHOR_DEVICE_PM_STATE_SUSPENDED);
 	return 0;
 }
+
+int panthor_device_system_suspend(struct device *dev)
+{
+	struct panthor_device *ptdev = dev_get_drvdata(dev);
+	int ret;
+
+	panthor_sched_pre_suspend(ptdev);
+
+	ret = pm_runtime_force_suspend(dev);
+	if (ret)
+		panthor_sched_post_resume(ptdev);
+
+	return ret;
+}
+
+int panthor_device_system_resume(struct device *dev)
+{
+	struct panthor_device *ptdev = dev_get_drvdata(dev);
+	int ret;
+
+	ret = pm_runtime_force_resume(dev);
+
+	panthor_sched_post_resume(ptdev);
+
+	return ret;
+}
diff --git a/drivers/gpu/drm/panthor/panthor_device.h b/drivers/gpu/drm/panthor/panthor_device.h
index 25e43117a9780..fd7787a5ddffe 100644
--- a/drivers/gpu/drm/panthor/panthor_device.h
+++ b/drivers/gpu/drm/panthor/panthor_device.h
@@ -451,6 +451,9 @@ int panthor_device_mmap_io(struct panthor_device *ptdev,
 int panthor_device_resume(struct device *dev);
 int panthor_device_suspend(struct device *dev);
 
+int panthor_device_system_resume(struct device *dev);
+int panthor_device_system_suspend(struct device *dev);
+
 int panthor_device_suspend_hw_components(struct panthor_device *ptdev);
 int panthor_device_resume_hw_components(struct panthor_device *ptdev);
 
diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
index 5ab62981461d1..a26f2d087324d 100644
--- a/drivers/gpu/drm/panthor/panthor_drv.c
+++ b/drivers/gpu/drm/panthor/panthor_drv.c
@@ -1896,10 +1896,10 @@ static const struct of_device_id dt_match[] = {
 };
 MODULE_DEVICE_TABLE(of, dt_match);
 
-static DEFINE_RUNTIME_DEV_PM_OPS(panthor_pm_ops,
-				 panthor_device_suspend,
-				 panthor_device_resume,
-				 NULL);
+static const struct dev_pm_ops panthor_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(panthor_device_system_suspend, panthor_device_system_resume)
+	RUNTIME_PM_OPS(panthor_device_suspend, panthor_device_resume, NULL)
+};
 
 static struct platform_driver panthor_driver = {
 	.probe = panthor_probe,
diff --git a/drivers/gpu/drm/panthor/panthor_sched.c b/drivers/gpu/drm/panthor/panthor_sched.c
index c46f69ade7a06..a9863070ea0b2 100644
--- a/drivers/gpu/drm/panthor/panthor_sched.c
+++ b/drivers/gpu/drm/panthor/panthor_sched.c
@@ -4047,6 +4047,21 @@ void panthor_job_update_resvs(struct drm_exec *exec, struct drm_sched_job *sched
 				DMA_RESV_USAGE_BOOKKEEP, DMA_RESV_USAGE_BOOKKEEP);
 }
 
+void panthor_sched_pre_suspend(struct panthor_device *ptdev)
+{
+	struct panthor_scheduler *sched = ptdev->scheduler;
+
+	disable_delayed_work_sync(&sched->tick_work);
+}
+
+void panthor_sched_post_resume(struct panthor_device *ptdev)
+{
+	struct panthor_scheduler *sched = ptdev->scheduler;
+
+	enable_delayed_work(&sched->tick_work);
+	panthor_sched_resume(ptdev);
+}
+
 void panthor_sched_unplug(struct panthor_device *ptdev)
 {
 	struct panthor_scheduler *sched = ptdev->scheduler;
diff --git a/drivers/gpu/drm/panthor/panthor_sched.h b/drivers/gpu/drm/panthor/panthor_sched.h
index d87cbdba4d40b..af7ca62125ae8 100644
--- a/drivers/gpu/drm/panthor/panthor_sched.h
+++ b/drivers/gpu/drm/panthor/panthor_sched.h
@@ -49,6 +49,8 @@ void panthor_sched_pre_reset(struct panthor_device *ptdev);
 void panthor_sched_post_reset(struct panthor_device *ptdev, bool reset_failed);
 void panthor_sched_suspend(struct panthor_device *ptdev);
 void panthor_sched_resume(struct panthor_device *ptdev);
+void panthor_sched_pre_suspend(struct panthor_device *ptdev);
+void panthor_sched_post_resume(struct panthor_device *ptdev);
 
 void panthor_sched_report_mmu_fault(struct panthor_device *ptdev);
 void panthor_sched_prepare_for_vm_destruction(struct panthor_device *ptdev);
-- 
2.43.0

