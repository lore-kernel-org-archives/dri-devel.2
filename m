Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0E0606A68D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=oTcw0ap5;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=oTcw0ap5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 18325112448;
	Wed,  9 Dec 2026 16:17:20 +0000 (UTC)
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazon11010047.outbound.protection.outlook.com [52.101.69.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB886112439
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:17:07 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=xB7eBANBVeBYWTbntHTEc4gC4FuUNPOi/eSPQLbsfJIl/0Xq9Q/f+U3c/7XxhB6aw251+myDglBunkZ4i1gHEJpXgQUwdP8cRPsYawFl8vzw2tqraple4XXZH1elogKnp9/dUk3vh/5dqCQI9EzL9+VdILkqzZ6hylJNVyRLuul0W5VPJOxhLSXcj4+jR2xESKBy2Els0YnYorBdCM2hbA2zFCovRl5WlYl2t434lGrTGXuoHvbV9P6I6FUpTDfQL5AdphsBX419gg9UoCHINwbmTMUszsbUbW8B1d8mucpZtWZaVSwkWPbh95jTHldKpR5LGQ8UJXoce0hjiB/DzQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/50neV71854VnTr+IbZGbQ9RRQ3sL15v9U1o26kc5BU=;
 b=W+Fbipm5UbgqfMZcgjpl2oSz1HAbTKJvewf3TmDgFvwmWKkRfyba15Fn+6kJRTDPeFNkdbv4ZdquS1Z4neLIw5MTw02KfyvPjtCuHPSNyuXjN/dDNMG+78GVH0tJRd/ZeHH2oaWE7wQPhFiifKo/zF2NM0phM1Uu/uG6C6EfJHP4CQTSdPJfZoQ/NZ4Xo3BXneU2TjxH05PUzl/heHQ0bpHCB3dCL4VwLZUVdxqrUR6MraOMwTVqWodEyNk+yrpkr7BPozLu1tP7Y1XT+sQFGdsRuxe/3wy8zNzjnGZJstojeCpuQtBZ2zi7IhNnF4qwbdvTe4RjwKOf27jAw/c7fg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/50neV71854VnTr+IbZGbQ9RRQ3sL15v9U1o26kc5BU=;
 b=oTcw0ap5w5NeJrH5KYTadtv1ejpnAbxvQRAG1T8kenp4rioM00Eg99Se3E8xAwnviEg9MdeuyIELKEpnd60cXZLkjmh/lOXV0twF04QHUYETSlZlwrsbelRwm6AAEA04mVNtqMnoqCmlhh9Cqc1z/8T0euuOOSZj224UrN8WWwY=
Received: from PA7P264CA0299.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:370::10)
 by GV2PR08MB089002.eurprd08.prod.outlook.com (2603:10a6:150:380::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 16:16:58 +0000
Received: from MAD0EPF000008C1.eurprd05.prod.outlook.com
 (2603:10a6:102:370:cafe::6d) by PA7P264CA0299.outlook.office365.com
 (2603:10a6:102:370::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:16:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MAD0EPF000008C1.mail.protection.outlook.com (10.167.241.197) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.3
 via Frontend Transport; Wed, 9 Dec 2026 16:16:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wN1U5wOm5xgcAn4msbKPwud/tkI31MiMuVj6sTBd0ST5YY3l3lpeKaSrHHArNZK0DYvh4xcZ+hdeYAOUml563nWQJdGgpb5X2kZjXZLvhJgO/HVW8MNTg2otcZiC8nzP6YXHMR2cJMM6LcAOGVQHPLUPaSQ5hSDQbw2tvjif31AWqMy0oSGkq1XQm3iWTU4yDybuq46rHliuH5AT/7H9Dkmu9nOZn+44pDuv67r89KSlEE+xmhKlmJLvHqNzUX0zsgTFO7KQesyjCuPUfR2cvHHqzgGVRUep7s4gcL8onFLXgeEgZeblpIuF3Y9SJfTqvY6hvbucrJllbhCHHqmFag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/50neV71854VnTr+IbZGbQ9RRQ3sL15v9U1o26kc5BU=;
 b=bj77Q1z0yKn7CgP+KeasHwSKrRc94w1AN1tYDn2Pyh9s+Y6SVEH2utaTCRUKMsmud1EoW9sSTA68nb84wt764aF0D5rhl/wyiH8LoX/CaZQBVpQjoDbA1Ic6jmX6cQtYxQ4tL2WP9mMVYAUVh3j6yRL4Ie+qqvXgIWrdhETEBI0LWgpqSwKNEjAL6DcQJg9U6V/mXRu9QCB7mrARAj89m+zpiQicIgjGNMfORwG353EQqiuoF95OgqzDjGV5rlu81t6fTkSztK8/I57aHykoN+efvvNqxsvO1c5z1ejJWSPfeB/Ef/EQUatJ7Eu6ufwaeWdhoSlcRy+r5lYqYDL5fQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/50neV71854VnTr+IbZGbQ9RRQ3sL15v9U1o26kc5BU=;
 b=oTcw0ap5w5NeJrH5KYTadtv1ejpnAbxvQRAG1T8kenp4rioM00Eg99Se3E8xAwnviEg9MdeuyIELKEpnd60cXZLkjmh/lOXV0twF04QHUYETSlZlwrsbelRwm6AAEA04mVNtqMnoqCmlhh9Cqc1z/8T0euuOOSZj224UrN8WWwY=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16) by AMVPR08MB11973.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 16:16:23 +0000
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2]) by MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:16:23 +0000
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
Subject: [PATCH v3 10/17] drm/panthor: Request AW to yield GPU access on idle
Date: Wed,  9 Dec 2026 16:15:02 +0000
Message-ID: <20261209161518.3540772-11-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161518.3540772-1-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P302CA0018.GBRP302.PROD.OUTLOOK.COM
 (2603:10a6:600:2c1::14) To MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MIWPR08MB568805:EE_|AMVPR08MB11973:EE_|MAD0EPF000008C1:EE_|GV2PR08MB089002:EE_
client-request-id: 8882432e-9171-4b33-89a3-7caf8a93612d
request-id: acbba11b-1ca2-4e7e-c692-08df560fc4b4
X-MS-Office365-Filtering-Correlation-Id: e74b2fa3-a1d5-4d74-e6cd-08df560fd91f
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|6133799003|22082099003|18002099003|261102123227099003|261026121527099003|261028144727099003|261009223027099003|10067099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info-Original: pZehYMzd/9z1yIg4n86ljLUqc839RvGwS47hJFvWxhM5n4UAUmbXBN6YIorqa40EqE4+9GcsWoECVUmbMVyK3gCYvpJ3vYSNrK4s4zfNXPnw73xN8aXfHnbReJNRE560t45RkPKS0WEn6S3PU36PGm0UkegH6EOKL1XZWFZo/grXZi/BsgqmWhVhbacXZq8tYdAPyNGUXDKnYRX9P6G5jiJVeWkUZe9gG/cHA4TwqtuC9t3zt8cd3S01FfrbXay47ew+dYlPojjVLauxJlxgLmLv6RZCt6Ih/uZpVn9QxncQlfpQF7YwIbEZr9B9MyRYq2tPe/dzbwB0BADGJRgNyGlgIuLboUhqCkaNwjAYpVQO7CevtEEihzcAFHMPKfh8VFUT0byDfoyKcjGhTTrKLOVqb9/AJtCqNHsCgaHkXh5WqZMWelZgyVnC/7wnTVABwS9S94MHnjHUiPgmcgH+QBoRgpOyGpGp2G3Zq+9j8egxZfV3TZnvh+HTs1hKPGe0TJy1hK3E6T6tqPC//75JR0zfdZU7b08Bvrvt4OD++6UbDEUnla3EjA/dMr2sc67j+ZvkUlPq0ltHpiNq71VN2Qbtsp8Vz/gzK/qn1cHs5R12pT8xXmf4szdkMC76PlOF4hWGnTJeUOOlpxWbqWt1Ac41t8yYZkIUlCcFnJ4bObI=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261102123227099003)(261026121527099003)(261028144727099003)(261009223027099003)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: o3lr1d0kjdRtvqhubpfmRsevzUifI3wOhHaY+eGU5+ShTNW+EDYh1Gbb3rBE1L55xe85wY0uzkShlp2XQzkiwU/DDXEJXoCN+YUVNKkFq9DP+LxW+T2Coec5z4wI8fAIbYm1p8fo98emLhRLOj9ElIB/9iROENhG8xuIu5K+S+Bmfu7zRvn5FPW7tYpelWpe8vKbWwv8fAoZdpMfgX7LeF54gEFn+O2bjScUhMHz4xSb2zwjTozq2HlfEkf3PrbLUCpx5WbxvBrC3lRcdkUEFc5vf67GY5Wp6Oz1zknUxIN7fOntZgXPUg0lzJhVqaTU+AGVyor273PRYIA6auLI6A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMVPR08MB11973
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MAD0EPF000008C1.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: acbba11b-1ca2-4e7e-c692-08df560fc4b4
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|82310400026|1800799024|35042699022|14060799003|36860700016|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: BM6PqtAvwthrPpdDmqdtoZWpNOR8ukjqzxbcZHav2ozTUpEx5BCTss5bA+GiloMpetcp9+oDMwe6/5Gk9e4UKnN+RbMzFje0AX+cwct/jJxBGlbQMXB+YUl2QrQRVpo4OFZaE2VeG0XAIryQff8WxFbYFqWvW9TOj+WdJRNZUa/ufZ0zIdcDd2bX4Ko0el0iUVAph/tohDb5ItLZ/OkBNCWLjT0KgRuPJkLdpfT9kb+iFldpKhGtJygmdN3eI2NJ4PMK3n1Hk2XLEKvq5cYNikWxHfY7a1P8Pl/dbwxMxSy+47S7v61+6W36CAGFx1AuU62sSQU76rsHdgbYFZ/UtgHsgLOliYc1ksA7HpJX8D0OOYo6ikq09WT9dvg/IQEBoLqdrHjP4bBY0PX12/rRJwgtAHJH0K4b88s6MQ1tTel9G5fYJDUax5NtP+THYhL9deQKUJeH4d4Ngr5s1WPG7ZF+MHPMHTgZJTHmzA8hqva9uBP8YjwCgzQIeaxphTeEzkM3ZTxZm2lebS7Xp2nDFZhPvUrwnpRhv+ggnFlZIT7UK7Urp2tI+vn5eANUh/8/9SVjGiDfKAr8xPGfK3BBfO86hVeokfpbGGAldo+zripjY1FYr0NCjIxAXGfgcX2ecFyFDSxe8uFGGBPA3pvRJmjTB0PsSrRV1ytELvf5Zb1gzCZNLA1j0jngqyJNyLSDGd6nfg7/j1DfNPV+E8UKeA==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(82310400026)(1800799024)(35042699022)(14060799003)(36860700016)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mWtRtp73O74oE6NMjcTroh5zJrwZALuFlb4bdV8murOA45sUR+hGYXqiWNUnd/U29gsHnqgoVnWDyaqPPwQJ6bbi998/g6p6iGdnVUKVo9imTrQqpaso5kOUk8tRd/CvEVUv4ej1CI4eveWSd0H4DhskjRVEYwbQyWqOltjZ6iyLLVQNvDozd17RLuRpco7c9HTmEnsEziU50svLZBr46I3DrbIYKhXTQ1bOKcYcJhQoPqoNY2SwheNbf7BkaW3Y1zlcOVGq3AU2rsDhbtKHLT5GTEELkaW3wDfzOnkt2aUBhh1r2nKs80yodriFyO7bn0mfuoHCEGNOUWHNrIbdgTa8KTUtDmRdcCaoDGTZJ+wQ0sA0nAMXdQZATcDwwRn8IRPAI+LXHL0hpPe+oLkOYtVAGCq7GCF8kkYyNAcNqmqMLYoe8MxtOa50Cu6ly+wv
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:16:57.5280 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e74b2fa3-a1d5-4d74-e6cd-08df560fd91f
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008C1.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR08MB089002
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

v15 GPU introduces a YIELD_IDLE command/interrupt to signal an access
window to relinquish GPU access as soon as it is idle. With FW v2, the
GPU is immediately yielded when it detects the GPU is idle and the
YIELD_IDLE interrupt is raised.

For latency and CPU scheduling reasons, we want to avoid constantly
yielding the GPU the moment it goes idle when there is only a singular
access window requesting access. As such, we only send YIELD_IDLE when:

- The GPU is granted to an access window and there are other access
  windows requesting GPU access.
- A new GPU_REQUEST was received and the currently active access window
  was the singular requesting AW.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
v2:
- Align with arbitration scheduler retry work changes
- Align with sched-to-AW interface changes.

 .../panthor/arbitration/panthor_arbitration.h |  1 +
 .../arbitration/panthor_arbitration_drv.c     |  5 +++
 .../arbitration/panthor_arbitration_sched.c   | 34 ++++++++++++++++++-
 3 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
index 02e1debf1d75a..0fcaf393a7d33 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
@@ -67,6 +67,7 @@ int panthor_arbitration_on_grant(struct panthor_arbitration *adev, u8 sched_id,
 int panthor_arbitration_on_stop(struct panthor_arbitration *adev, u8 sched_id);
 int panthor_arbitration_on_close(struct panthor_arbitration *adev, u8 sched_id);
 
+int panthor_arbitration_notify_yield_idle(struct panthor_arbitration *adev, u8 sched_id);
 int panthor_arbitration_notify_err(struct panthor_arbitration *adev, u8 aw_id);
 
 #endif
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
index f422d2cd240c6..4bbab9c57024d 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
@@ -318,6 +318,11 @@ int panthor_arbitration_on_close(struct panthor_arbitration *adev, u8 sched_id)
 	return panthor_partition_control_close_window(adev->pc[sched_id]);
 }
 
+int panthor_arbitration_notify_yield_idle(struct panthor_arbitration *adev, u8 sched_id)
+{
+	return panthor_partition_control_yield_idle(adev->pc[sched_id]);
+}
+
 int panthor_arbitration_notify_err(struct panthor_arbitration *adev, u8 aw_id)
 {
 	int idx;
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c
index 16bd0fac2514e..f137b73deaa32 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c
@@ -53,6 +53,7 @@ struct panthor_arbitration_work {
 enum panthor_arbitration_retry_work {
 	PANTHOR_ARB_WORK_STOP = 0,
 	PANTHOR_ARB_WORK_CLOSE,
+	PANTHOR_ARB_WORK_YIELD_IDLE,
 	PANTHOR_ARB_WORK_COUNT,
 };
 
@@ -186,6 +187,17 @@ static void arb_sched_queue_retry_work(struct panthor_arbitration_sched *sched,
 		arb_sched_queue_work(sched, &sched->retry_work);
 }
 
+static void arb_sched_yield_idle_locked(struct panthor_arbitration_sched *sched)
+{
+	int ret;
+
+	lockdep_assert_held(&sched->lock);
+
+	ret = panthor_arbitration_notify_yield_idle(to_adev(sched), sched->id);
+	if (ret == -EAGAIN)
+		arb_sched_queue_retry_work(sched, PANTHOR_ARB_WORK_YIELD_IDLE);
+}
+
 static int __arb_sched_stop_locked(struct panthor_arbitration_sched *sched)
 {
 	int ret;
@@ -382,6 +394,10 @@ static int arb_sched_next_locked(struct panthor_arbitration_sched *sched)
 
 	arb_sched_grant_locked(sched);
 
+	if (sched->phase == ARB_SCHED_PHASE_GRANTED &&
+	    !kfifo_is_empty(&sched->queue))
+		arb_sched_yield_idle_locked(sched);
+
 	wake_up_all(&sched->waitqueue);
 
 	return 0;
@@ -431,6 +447,12 @@ static void arb_sched_retry_work(struct work_struct *work)
 		return;
 
 	switch (sched->phase) {
+	case ARB_SCHED_PHASE_IDLE:
+	case ARB_SCHED_PHASE_GRANTING:
+	case ARB_SCHED_PHASE_GRANTED:
+		if (test_bit(PANTHOR_ARB_WORK_YIELD_IDLE, work_tmp))
+			arb_sched_yield_idle_locked(sched);
+		break;
 	case ARB_SCHED_PHASE_STOPPING:
 		if (test_bit(PANTHOR_ARB_WORK_STOP, work_tmp))
 			arb_sched_stop_locked(sched);
@@ -551,8 +573,18 @@ int panthor_arbitration_sched_on_request(struct panthor_arbitration_sched *sched
 	 * Grant timer for the current AW has previously expired, request it to
 	 * yield the GPU.
 	 */
-	if (sched->grant_previously_expired)
+	if (sched->grant_previously_expired) {
 		arb_sched_request_stop_locked(sched);
+		return 0;
+	}
+
+	/*
+	 * GPU was previously granted to a lone requesting AW, YIELD_IDLE was
+	 * not sent to it. Send YIELD_IDLE to it now that multiple AWs are
+	 * requesting for the GPU.
+	 */
+	if (sched->phase == ARB_SCHED_PHASE_GRANTED && kfifo_len(&sched->queue) == 1)
+		arb_sched_yield_idle_locked(sched);
 
 	return 0;
 }
-- 
2.43.0

