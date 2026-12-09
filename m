Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F241606A330
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=C53tqaeY;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=C53tqaeY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3295B88E45;
	Wed,  9 Dec 2026 16:16:47 +0000 (UTC)
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazon11013047.outbound.protection.outlook.com
 [40.107.162.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5345D11242F
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:16:35 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=KnRJG1zyEn6Esdy2AWAguESgfXLDnIsX479dsZdDQqqqs7O7nSMSBwZYGuZOrzxFs6NpXF7LL/frD1fI6UhSXGjYmUFSc66p30GVA4mNXjapDf1DyKyp1wCYOtiqQ0Hpj9IFOrpqzLrZQOGj9pXHgNI6Q+chuE55wStcxr0CgnFr3jgMCTDgjYV1lI+P98Ye3si4CIUH9FPhSYntPaPyh6G9saq1k24lomDIhvE0fzOs55iwOQ0YF8mKOfNwVys+tkSEf0FmB6htrL0rviHiHo5s1Y6MGuRJ0PYZNN0fBE7L37WMcEQz9yy/3j9WgaYi9m1x8yGupREc66UP6UurFQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VAmlq3b8Z/kLvFKWGpSn0QxeUUuncxHaNR/0l9rW8Mo=;
 b=BnbXrq2WWv55sRblmqqVQZWybqmEyHwy3duxNJF9I/O+drgRFuOUTa6jcgWISnvr7vzrl4BdOfJRCb2wgSHSoVwbxVjP8fghvmy/y1I//Yp68ZB6YSUkcngemavNuYOe7W3W1a46FtgstUA8T0DrhnpdJA1pCt0Lhm8GeMHJ4sG6KjIqxoTVnrrpepobxQTZIRPVCzhc5kFh6/KQQW8QPwdlTQkF8giS5rEpxLKusjEZJvsRR+G8oHOnq1D9ga3XJfNrVc1eOslqEcHRrC4Bbq8WzzULb7gG2cYxPe9LB2RQahxGOjfyPikI8bO+EF1CWAPYjMCGie0cx7AwNg/igQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VAmlq3b8Z/kLvFKWGpSn0QxeUUuncxHaNR/0l9rW8Mo=;
 b=C53tqaeYUcBP56oopH4J+LuVKTN3rD/77zH0Z6djjvzpG0MnpQwY0b89sCJLR8j/YqhIMLEYh+1kQfFuqFrb1TfTrrTSUWSHXQftsU9AVHXSZLYozNmVzdyCHZnxZOw4/eip7Rhsw5kxo0b1Yfv90k46QzZx6aBa2XnlkPWHnL4=
Received: from DU2PR04CA0355.eurprd04.prod.outlook.com (2603:10a6:10:2b4::34)
 by AS2PR08MB10154.eurprd08.prod.outlook.com (2603:10a6:20b:62e::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:16:10 +0000
Received: from DU2PEPF00028D0D.eurprd03.prod.outlook.com
 (2603:10a6:10:2b4:cafe::74) by DU2PR04CA0355.outlook.office365.com
 (2603:10a6:10:2b4::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 16:16:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028D0D.mail.protection.outlook.com (10.167.242.21) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 16:16:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DtHEh0YtmSTqVGR1qUYsDEzA2Akc9W4dHj+yJjdlcYcV4hmxTsJF2+H19YhLT8Od14n6653WdM4wu0OdOMfmIWStUzl/TwdDsuD4NSiQml0pr64PRt0sIwwgSVEWTtwXazmG+xNNAD6R+Imfgirxo365mvVAhoXA7jMrOGSwSxAqLld5xcOyliTnJ05YJyR5aIO4U9N4AuKvKv+H225c0zSQddIfo33yBUQN4LEVzcHixK8oKuXdWY634A0XLr9MfiuvXJn4QX8c17bIYGZzkhlsVl3NdnlcKX/TjIoeV2SpImyzPTMs/PVxDX7B9ETvlxfnjA3+xKikJBinbVjvGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VAmlq3b8Z/kLvFKWGpSn0QxeUUuncxHaNR/0l9rW8Mo=;
 b=IDuk7bEboNd6truccv2rAHkY2PASuGoMOjvCU8aG0+srr7VMyOTkciKt2eVMni6BDtuUFhGKnX5MDfK+2+kbLs760yaHljfnGNfpu0wVNmQNSacJYvHGFvdhSGfx0jOQuphPS+HjBPANTl38zqQmOuQ8zA61lFa+E0rF0ePyYYf6c0IOM6xLwKMjrBDm+YhmedNmiZ7tQ2bjB7FZPoEOZaxgFDchygtyMT1ggRW70qMiLQd0m5PkehQk5QRWTJJ7UXIyIMeLtAU3hKodacrvhlYOzj2zDkGcnXgB58vxw3sF+uwyFTlOTRB+wLDPfblwTzrKuLWwYFqUfM7DtBUcag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VAmlq3b8Z/kLvFKWGpSn0QxeUUuncxHaNR/0l9rW8Mo=;
 b=C53tqaeYUcBP56oopH4J+LuVKTN3rD/77zH0Z6djjvzpG0MnpQwY0b89sCJLR8j/YqhIMLEYh+1kQfFuqFrb1TfTrrTSUWSHXQftsU9AVHXSZLYozNmVzdyCHZnxZOw4/eip7Rhsw5kxo0b1Yfv90k46QzZx6aBa2XnlkPWHnL4=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16) by MI9PR08MB153305.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 16:15:37 +0000
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2]) by MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:15:37 +0000
From: Karunika Choo <karunika.choo@arm.com>
To: dri-devel@lists.freedesktop.org
Cc: nd@arm.com, Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 linux-kernel@vger.kernel.org, Akash Goel <akash.goel@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
Subject: [PATCH v3 01/17] dt-bindings: gpu: panthor: Add v15 virtualization
 driver schemas
Date: Wed,  9 Dec 2026 16:14:53 +0000
Message-ID: <20261209161518.3540772-2-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161518.3540772-1-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0637.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:296::14) To MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MIWPR08MB568805:EE_|MI9PR08MB153305:EE_|DU2PEPF00028D0D:EE_|AS2PR08MB10154:EE_
client-request-id: 76dc49cb-e20f-47bf-a4f6-24b6db4f1145
request-id: c92a607f-e778-4f8d-f259-08df560fa8e7
X-MS-Office365-Filtering-Correlation-Id: 94539d69-d8ee-4745-c62b-08df560fbc74
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|366016|376014|7416014|1800799024|23010399003|261026140227099003|10067099003|261028144727099003|261022113327099003|261022105027099003|261026121527099003|261022075727099003|261009223027099003|261102123227099003|261021121427099003|13003099007|18002099003|22082099003|11063799006|56012099006|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info-Original: 3wSyFzTSjGmcIySjUAB4RE0u2cfJVHGTVIbQuUiZwuIP5qtcbokKMfP511iuuWvfl5eY22sdUKxf4w7uSYB/mst3MmvQCDPh+aQAagY6N0g1mOsz5L7VDDV+/zrCt2pQwU5724HIfgkBXdsV9PpwDOp3KS7snmrKq3PxSnzr3CNWTvSptFBlEUMT2ZD2uN+DPMCG0IpTv1dNo/lFfXf0X00MxZxn7Wn251Vx0RcE0D7VuUllgF/D41tKbVUmC250uJlvwpLKdeIqd82ZqJ5o5NqhDNTojxFAFrWSXApD1Oy3x2JobWDnN44hwmrSxHxZeYMEJV26IPwM6ScuHhVi4I/svY0CLComysyH2rFYv4H5G9ovjpfh+YitS9iBgjDKkTj9R3HPDTt9lVwhP8lN1tX4oHVLN/zpKnEakeG/ViH8Sv/jUZo5NinZcVsIKLo5rjetnqBS6+4tWYblDSFQoacHcw2YMfBP/xdAsqoeqkNHLrQIwGnfwNLcGV3Q/hdXZXti6yHNSGI6oy86DQ2gd681J5laVs5uqjdMAVrk8UuRt6KjgUsQKgSO0VRdKNFIP+BwXX7P3O/JD+8naq3VM8mfKW/9RPBREEG8pgeVavU=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(261026140227099003)(10067099003)(261028144727099003)(261022113327099003)(261022105027099003)(261026121527099003)(261022075727099003)(261009223027099003)(261102123227099003)(261021121427099003)(13003099007)(18002099003)(22082099003)(11063799006)(56012099006)(5023799004)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: B322bcDF1+VsMHb/hGR0KDXW1jOLltneXiHcjvv0YL6dpXB31QeQUUE1zllEm7tg7u4+Bpj/Vqmd+XiZEiaOlV2oo9yOiv5qwuUej0ND3LSL4ECPVIwF8v7aWTw35LqwOV5jxjCC3i0gKAr6LsPRUS28T+jSgZLGEJhCGrdm+Txz4vmBrVZBAhRYF0cxGqf2uDAl7kJnyhYVKn4g9Oa76Kb5RtR89c9lfodRVGjkTBMnQWhQXwEcDOnIkCb6aJ9VFlldVXVODOPz5nOi8jrD1rNhQZAOz2FcZYpVzPJjTUgIX8u7lTyFxcin08O95B6UKmGHEJD0jybPpbR6jmsAWQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR08MB153305
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DU2PEPF00028D0D.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: c92a607f-e778-4f8d-f259-08df560fa8e7
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|7416014|14060799003|376014|35042699022|36860700016|23010399003|1800799024|5023799004|11063799006|6133799003|3023799007|261009223027099003|13003099007|22082099003|18002099003|261028144727099003|56012099006|261026121527099003|261026140227099003|261022075727099003|10067099003|261022105027099003|261022113327099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: kO+VKhhQv6O874Wh41rT/ibSTkC/W+6Hu+PnP5ZP2tPgdnodoMUrCCco1egNDgGhYPHIF15XOvTrF2855CnizZhAdSvDKzHsiN9I7kSi3YOBUrN9+B/uqtVsWLiW8VAkMNWX4wwXX2A6EV95xsgRPIF3Y2kLFn4Zj1Lpm4+2r7TF+ILTcX8sZucsBm5nqWjHxMnvbhG6SGUM0cg0PqCNiD4IgS9ITpo/FTgiPhQz1bs1RaBzrMGrHUoyENo1oZzl0vbe4Ujj6kQWbqWAxoyZSGvgC5vjx2pElln8hS77d3shaEY1Nz3htvbsrEPTZRREzIBDeINAXmMPH/OLmj1LUJSiCTaYizekYMpqkQQA7rV6gGBZ3/P22/AASilF6EIJyy/tvPpj14wdNmvHsT3ds7kHSD0JwifyA9tfyJpyRXaGaPIerSSyOETmsuQTsJWubESurjEd1E5y+JDoD6eWFY1Vi3Z+zOtqHvNbiEn5AQwvau5uACFIZ7E1YFvwNIZl1C3PQZg79zVSF3oG6+uqXdV3hWgVCHGzo/qR5YRA/uCZicZUlhc7Uab/1bPT5sEAvZf8YBz3ci9AgWZbpPu2vnSjDUw1+jYLJ8HgTtmHqQJTJ+tKTiEwtLbO3HMAVw1SUeSPMrT/rrq5h5m9E/5q9A==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(7416014)(14060799003)(376014)(35042699022)(36860700016)(23010399003)(1800799024)(5023799004)(11063799006)(6133799003)(3023799007)(261009223027099003)(13003099007)(22082099003)(18002099003)(261028144727099003)(56012099006)(261026121527099003)(261026140227099003)(261022075727099003)(10067099003)(261022105027099003)(261022113327099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 92mTugahMMQClQGAxWUB+a1YvUXZdbjazkxsU+8tldTmjKZSj3ynCFIXrrgyBBPHQOIF8EwhRq38gryQ4bBqiuGHejf6hNZuvZb3bENMLFMBLwyATpJTEqBVGwBHovqYC3m4tCID6Gx+t8hLO0TJIAplCYo0lCtzp2iBArCQTUszbOCme6sbdPpNEZ6FAM0wuEDPPB3B+BUBodBtJ+cCJQlaFC2wSlO1AfQVCBSDoQM2NY8JDuiVro4nLS8rkwO/CSg33Zy7Rz9DgXR1ETk/7rS3ObLcVnB8EhbYWoX/rhKjiGpgnelbgjXWEiLtYy5fRjFysq2za4cAcVblkp4DKinSOUr++8rPW7j1Qdht19nDECJkyqt8B2jrlk17wx2gBEGQdH8+hpH974hQy2KoRWKkHTPjPgvZuHcDKeF1+9PllnOmmFkjeo47B1nuQnFS
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:16:09.5099 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 94539d69-d8ee-4745-c62b-08df560fbc74
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D0D.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB10154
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

Mali 5th-Gen AM GPUs expose privileged register blocks outside the job
submission window. Add a system binding for AM_SYSTEM and for AM_ASSIGN
(on partition-capable GPUs). Add an arbitration binding that identifies
the PARTITION_CONTROL and RESOURCE_GROUP register ranges and interrupts
by hardware index.

Add a separate binding to describe GPU resource assignments.

- Static assignment of partition controls, slices, and access windows to
  resource groups, as well as the AXI bus for each resource group.
- Initial assignment of access windows and slices to partitions.

The system node references resource group configurations through
arm,resource-assignments, and the arbitration node references partition
configurations through arm,partition-assignments. Each entry pairs a
phandle with the global resource-group or partition-control ID.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
v3:
- Squash the AM_SYSTEM and arbitration binding patches.
- Require the Zena CSS compatible followed by the generic Mali
  compatible on system and arbitration nodes.
- Move resource-group and partition configurations into a separate
  arm,mali-gen5-am-assignments binding. Each arm,resource-assignments
  or arm,partition-assignments entry pairs a configuration phandle with
  a global resource-group or partition-control ID, respectively.
- Document that a partition's slices and access windows must belong to
  its resource group. Each nonzero partition slice mask must be
  contiguous. A zero or omitted slice mask leaves that partition
  inactive at boot.
- Document that the AM_SYSTEM and GPU nodes must describe the same DMA
  coherency, either explicitly or through their DMA parents.
- Require matching reg and reg-names counts on the system node. Clarify
  that arbitration reg-names and interrupt-names must contain the same
  names, but may list them in different orders.
- Limit #address-cells and #size-cells on system and arbitration nodes
  to one or two. Correct the GIC interrupt specifiers in the examples.
- Add a partitioned GPU example showing the system, arbitration and GPU
  nodes together.

v2:
- Add an optional AM_ASSIGN register range and require it when the
  assignments node is present.
- Describe resource-group assignments for AXI buses, partition controls,
  slices and access windows. Add a four-resource-group example.
- Allow gpu-arbitration children under the system node and describe
  #address-cells, #size-cells and ranges.
- Drop the panthor-system node-name restriction and remove gpu-supply
  from the system schema and example.
- Use named register and interrupt arrays for arbitration resources,
  with pc0 through pc3 and rg0 through rg3 on partition-capable GPUs.
- Add partition child nodes for initial access-window and slice masks.
  Add a partition-capable arbitration example.
- Reference arm,mali-gen5-am.yaml for GPU child nodes and move the
  MAINTAINERS update to the GPU binding patch.

 .../gpu/arm,mali-gen5-am-arbitration.yaml     | 167 +++++++++++++
 .../gpu/arm,mali-gen5-am-assignments.yaml     | 152 ++++++++++++
 .../bindings/gpu/arm,mali-gen5-am-system.yaml | 229 ++++++++++++++++++
 3 files changed, 548 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-arbitration.yaml
 create mode 100644 Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-assignments.yaml
 create mode 100644 Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-system.yaml

diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-arbitration.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-arbitration.yaml
new file mode 100644
index 0000000000000..c827197fe0d2f
--- /dev/null
+++ b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-arbitration.yaml
@@ -0,0 +1,167 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+# Copyright 2026 ARM Limited. All rights reserved.
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/gpu/arm,mali-gen5-am-arbitration.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ARM Mali 5th-Gen GPU Arbitration Device
+
+maintainers:
+  - Liviu Dudau <liviu.dudau@arm.com>
+  - Boris Brezillon <boris.brezillon@collabora.com>
+
+description:
+  The arbitration device manages GPU partition-control and resource-group
+  blocks. Register and interrupt names pcN and rgN identify their hardware
+  indices. reg-names and interrupt-names must contain the same set of names
+  but the order may differ.
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - arm,zena-css-mali-arbitration
+      - const: arm,mali-gen5-am-arbitration
+
+  reg:
+    minItems: 2
+    maxItems: 8
+
+  reg-names:
+    minItems: 2
+    maxItems: 8
+    items:
+      enum: [pc0, pc1, pc2, pc3, rg0, rg1, rg2, rg3]
+    allOf:
+      - contains:
+          enum: [pc0, pc1, pc2, pc3]
+      - contains:
+          enum: [rg0, rg1, rg2, rg3]
+
+  interrupts:
+    minItems: 2
+    maxItems: 8
+
+  interrupt-names:
+    minItems: 2
+    maxItems: 8
+    items:
+      enum: [pc0, pc1, pc2, pc3, rg0, rg1, rg2, rg3]
+    allOf:
+      - contains:
+          enum: [pc0, pc1, pc2, pc3]
+      - contains:
+          enum: [rg0, rg1, rg2, rg3]
+
+  arm,partition-assignments:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    minItems: 1
+    maxItems: 4
+    description:
+      Initial partition assignments. Partition-control IDs must be unique.
+    items:
+      items:
+        - description:
+            Phandle to an initial partition assignment configuration child of a
+            "arm,mali-gen5-am-assignments" compatible node.
+        - description: Global partition-control ID.
+          minimum: 0
+          maximum: 3
+
+  "#address-cells":
+    enum: [1, 2]
+
+  "#size-cells":
+    enum: [1, 2]
+
+  ranges: true
+
+patternProperties:
+  "^gpu@[0-9a-f]+$":
+    $ref: arm,mali-gen5-am.yaml#
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - interrupt-names
+
+allOf:
+  - if:
+      not:
+        patternProperties:
+          "^gpu@[0-9a-f]+$": false
+    then:
+      required:
+        - "#address-cells"
+        - "#size-cells"
+        - ranges
+
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    gpu-arbitration@50000 {
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        compatible = "arm,zena-css-mali-arbitration",
+                     "arm,mali-gen5-am-arbitration";
+        reg = <0x50000 0x10000>,
+              <0xc0000 0x10000>;
+        reg-names = "pc0", "rg0";
+        interrupts = <GIC_SPI 17 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 17 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "pc0", "rg0";
+        arm,partition-assignments = <&pc0 0>;
+        ranges;
+
+        gpu@100000 {
+            compatible = "arm,zena-css-mali", "arm,mali-gen5-am";
+            reg = <0x100000 0x480000>;
+            interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>,
+                         <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>,
+                         <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+            interrupt-names = "job", "mmu", "gpu";
+            clocks = <&gpu_clk>;
+        };
+    };
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    gpu-arbitration@40000 {
+        compatible = "arm,zena-css-mali-arbitration",
+                     "arm,mali-gen5-am-arbitration";
+        reg = <0x40000 0x10000>,
+              <0x50000 0x10000>,
+              <0xc0000 0x10000>;
+        reg-names = "pc0", "pc1", "rg0";
+        interrupts = <GIC_SPI 16 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 17 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 20 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "pc0", "pc1", "rg0";
+        arm,partition-assignments = <&pc0 0>, <&pc1 1>;
+    };
+
+    gpu-arbitration@60000 {
+        compatible = "arm,zena-css-mali-arbitration",
+                     "arm,mali-gen5-am-arbitration";
+        reg = <0x60000 0x10000>,
+              <0x70000 0x10000>,
+              <0xd0000 0x10000>;
+        reg-names = "pc2", "pc3", "rg1";
+        interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 19 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "pc2", "pc3", "rg1";
+        arm,partition-assignments = <&pc2 2>, <&pc3 3>;
+    };
+
+...
diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-assignments.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-assignments.yaml
new file mode 100644
index 0000000000000..6eafdc98b4185
--- /dev/null
+++ b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-assignments.yaml
@@ -0,0 +1,152 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+# Copyright 2026 ARM Limited. All rights reserved.
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/gpu/arm,mali-gen5-am-assignments.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ARM Mali 5th-Gen GPU HW Resource Assignments
+
+maintainers:
+  - Liviu Dudau <liviu.dudau@arm.com>
+  - Boris Brezillon <boris.brezillon@collabora.com>
+
+properties:
+  compatible:
+    const: arm,mali-gen5-am-assignments
+
+patternProperties:
+  "^resource-group-[0-9]+$":
+    type: object
+
+    description:
+      Resource-group assignment configuration. The target resource-group ID
+      is supplied by the referencing arm,resource-assignments property.
+
+    properties:
+      arm,axi-bus:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        maximum: 1
+        default: 0
+        description:
+          Static resource-group to AXI bus assignment. Valid field values are 0
+          for AXI_A and 1 for AXI_B.
+
+      arm,partition-mask:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        maximum: 0xf
+        default: 0
+        description:
+          Static partition-control to resource-group assignment. Bit N selects
+          partition control ID N. Mask must be disjoint across resource groups.
+          Unassigned partitions will be assigned to resource group 0 by default.
+
+      arm,slice-mask:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        maximum: 0xff
+        default: 0
+        description:
+          Static slice to resource-group assignment. Bit N selects slice ID N.
+          Mask must be disjoint across resource groups. Unassigned slices will
+          be assigned to resource group 0 by default.
+
+      arm,access-window-mask:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        maximum: 0xffff
+        default: 0
+        description:
+          Static access-window to resource-group assignment.  Bit N selects
+          access window ID N. Masks must be disjoint across resource groups.
+          Unassigned access-windows will be assigned to resource group 0 by
+          default.
+
+    additionalProperties: false
+
+  "^partition-[0-9]+$":
+    type: object
+
+    description:
+      Partition assignment configuration. The target partition ID is supplied by
+      the referencing arm,partition-assignments property. Access windows and
+      slices assigned to a partition must belong to the same resource group as
+      that partition.
+
+    properties:
+      arm,access-window-mask:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        maximum: 0xffff
+        default: 0
+        description:
+          Initial access window assignment mask. Bit N selects global
+          access window ID N. Masks must be disjoint across partitions.
+          If omitted on partitioning-capable GPUs, no access windows are
+          assigned by default. Non-partitioning GPUs will have all AWs
+          assigned to pc0 if value is 0 or not defined.
+
+      arm,slice-mask:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        maximum: 0xff
+        default: 0
+        description:
+          Initial slice assignment mask. Bit N selects global slice ID N.
+          The set bits in each nonzero mask must be contiguous. Masks for
+          different partitions must be disjoint. A zero or omitted mask leaves
+          this partition inactive at boot. Only partition-capable GPUs support
+          this property.
+
+    additionalProperties: false
+
+required:
+  - compatible
+
+additionalProperties: false
+
+examples:
+  - |
+    gpu-assignments {
+        compatible = "arm,mali-gen5-am-assignments";
+
+        partition-0 {
+            arm,access-window-mask = <0xf>;
+        };
+    };
+  - |
+    gpu-assignments {
+        compatible = "arm,mali-gen5-am-assignments";
+
+        resource-group-0 {
+            arm,axi-bus = <0>;
+            arm,partition-mask = <0x3>;
+            arm,slice-mask = <0x3>;
+            arm,access-window-mask = <0xff>;
+        };
+
+        resource-group-1 {
+            arm,axi-bus = <0>;
+            arm,partition-mask = <0xc>;
+            arm,slice-mask = <0xc>;
+            arm,access-window-mask = <0xff00>;
+        };
+
+        partition-0 {
+            arm,access-window-mask = <0xf>;
+            arm,slice-mask = <0x1>;
+        };
+
+        partition-1 {
+            arm,access-window-mask = <0xf0>;
+            arm,slice-mask = <0x2>;
+        };
+
+        partition-2 {
+            arm,access-window-mask = <0xf00>;
+            arm,slice-mask = <0x4>;
+        };
+
+        partition-3 {
+            arm,access-window-mask = <0xf000>;
+            arm,slice-mask = <0x8>;
+        };
+    };
+
+...
diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-system.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-system.yaml
new file mode 100644
index 0000000000000..69e4e71aa2062
--- /dev/null
+++ b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-system.yaml
@@ -0,0 +1,229 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+# Copyright 2026 ARM Limited. All rights reserved.
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/gpu/arm,mali-gen5-am-system.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ARM Mali 5th-Gen GPU System Device
+
+maintainers:
+  - Liviu Dudau <liviu.dudau@arm.com>
+  - Boris Brezillon <boris.brezillon@collabora.com>
+
+description:
+  The AM_SYSTEM and GPU nodes must describe the same DMA coherency. On coherent
+  systems, specify dma-coherent on both nodes unless they already inherit
+  coherency from their DMA parents.
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - arm,zena-css-mali-system
+      - const: arm,mali-gen5-am-system
+
+  reg:
+    minItems: 1
+    maxItems: 2
+    description:
+      The "system" register region contains GPU system control registers.
+      Partition-capable GPUs additionally require the "assign" register
+      region for hardware resource assignment.
+
+  reg-names:
+    minItems: 1
+    items:
+      - const: system
+      - const: assign
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  dma-coherent: true
+
+  "#address-cells":
+    enum: [1, 2]
+
+  "#size-cells":
+    enum: [1, 2]
+
+  ranges: true
+
+  arm,resource-assignments:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    minItems: 1
+    maxItems: 4
+    description:
+      Resource-group assignments. Resource-group IDs must be unique.
+    items:
+      items:
+        - description:
+            Phandle to a resource-group configuration node whose parent is
+            compatible with "arm,mali-gen5-am-assignments".
+        - description: Global resource-group ID.
+          minimum: 0
+          maximum: 3
+
+patternProperties:
+  "^gpu-arbitration@[a-f0-9]+$":
+    $ref: arm,mali-gen5-am-arbitration.yaml#
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - clocks
+
+allOf:
+  - if:
+      properties:
+        reg-names:
+          minItems: 2
+    then:
+      properties:
+        reg:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
+  - if:
+      required:
+        - arm,resource-assignments
+    then:
+      properties:
+        reg:
+          minItems: 2
+        reg-names:
+          minItems: 2
+  - if:
+      not:
+        patternProperties:
+          "^gpu-arbitration@[a-f0-9]+$": false
+    then:
+      required:
+        - "#address-cells"
+        - "#size-cells"
+        - ranges
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    gpu-system@68000000 {
+        compatible = "arm,zena-css-mali-system", "arm,mali-gen5-am-system";
+        reg = <0x68000000 0x10000>;
+        reg-names = "system";
+        interrupts = <GIC_SPI 546 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&mali_gpu_clk>;
+        dma-coherent;
+    };
+
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    / {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        interrupt-parent = <&gic>;
+
+        gic: interrupt-controller {
+            interrupt-controller;
+            #interrupt-cells = <3>;
+        };
+
+        gpu-system@650800000 {
+            #address-cells = <2>;
+            #size-cells = <2>;
+
+            compatible = "arm,zena-css-mali-system", "arm,mali-gen5-am-system";
+            reg = <0x6 0x50800000 0x0 0x10000>,
+                  <0x6 0x50810000 0x0 0x10000>;
+            reg-names = "system", "assign";
+            interrupts = <GIC_SPI 546 IRQ_TYPE_LEVEL_HIGH>;
+            clocks = <&gpu_clk>;
+            arm,resource-assignments = <&rg0 0>, <&rg1 1>;
+            ranges = <0x0 0x0 0x6 0x50800000 0x0 0x4900000>;
+
+            gpu-arbitration@40000 {
+                #address-cells = <2>;
+                #size-cells = <2>;
+
+                compatible = "arm,zena-css-mali-arbitration",
+                             "arm,mali-gen5-am-arbitration";
+                reg = <0x0 0x40000 0x0 0x10000>,
+                      <0x0 0x50000 0x0 0x10000>,
+                      <0x0 0x60000 0x0 0x10000>,
+                      <0x0 0x70000 0x0 0x10000>,
+                      <0x0 0xc0000 0x0 0x10000>,
+                      <0x0 0xd0000 0x0 0x10000>;
+                reg-names = "pc0", "pc1", "pc2", "pc3",
+                            "rg0", "rg1";
+                interrupts = <GIC_SPI 558 IRQ_TYPE_LEVEL_HIGH>,
+                             <GIC_SPI 557 IRQ_TYPE_LEVEL_HIGH>,
+                             <GIC_SPI 556 IRQ_TYPE_LEVEL_HIGH>,
+                             <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH>,
+                             <GIC_SPI 550 IRQ_TYPE_LEVEL_HIGH>,
+                             <GIC_SPI 549 IRQ_TYPE_LEVEL_HIGH>;
+                interrupt-names = "pc0", "pc1", "pc2", "pc3",
+                                  "rg0", "rg1";
+                arm,partition-assignments = <&pc0 0>,
+                                            <&pc1 1>,
+                                            <&pc2 2>,
+                                            <&pc3 3>;
+                ranges;
+
+                gpu@100000 {
+                    compatible = "arm,zena-css-mali", "arm,mali-gen5-am";
+                    reg = <0x0 0x100000 0x0 0x480000>;
+                    interrupts = <GIC_SPI 559 IRQ_TYPE_LEVEL_HIGH>,
+                                 <GIC_SPI 559 IRQ_TYPE_LEVEL_HIGH>,
+                                 <GIC_SPI 559 IRQ_TYPE_LEVEL_HIGH>;
+                    interrupt-names = "job", "mmu", "gpu";
+                    clocks = <&gpu_clk>;
+                };
+
+                gpu@580000 {
+                    compatible = "arm,zena-css-mali", "arm,mali-gen5-am";
+                    reg = <0x0 0x580000 0x0 0x480000>;
+                    interrupts = <GIC_SPI 560 IRQ_TYPE_LEVEL_HIGH>,
+                                 <GIC_SPI 560 IRQ_TYPE_LEVEL_HIGH>,
+                                 <GIC_SPI 560 IRQ_TYPE_LEVEL_HIGH>;
+                    interrupt-names = "job", "mmu", "gpu";
+                    clocks = <&gpu_clk>;
+                };
+
+                gpu@a00000 {
+                    compatible = "arm,zena-css-mali", "arm,mali-gen5-am";
+                    reg = <0x0 0xa00000 0x0 0x480000>;
+                    interrupts = <GIC_SPI 561 IRQ_TYPE_LEVEL_HIGH>,
+                                 <GIC_SPI 561 IRQ_TYPE_LEVEL_HIGH>,
+                                 <GIC_SPI 561 IRQ_TYPE_LEVEL_HIGH>;
+                    interrupt-names = "job", "mmu", "gpu";
+                    clocks = <&gpu_clk>;
+                };
+
+                gpu@e80000 {
+                    compatible = "arm,zena-css-mali", "arm,mali-gen5-am";
+                    reg = <0x0 0xe80000 0x0 0x480000>;
+                    interrupts = <GIC_SPI 562 IRQ_TYPE_LEVEL_HIGH>,
+                                 <GIC_SPI 562 IRQ_TYPE_LEVEL_HIGH>,
+                                 <GIC_SPI 562 IRQ_TYPE_LEVEL_HIGH>;
+                    interrupt-names = "job", "mmu", "gpu";
+                    clocks = <&gpu_clk>;
+                };
+            };
+        };
+    };
+
+...
-- 
2.43.0

