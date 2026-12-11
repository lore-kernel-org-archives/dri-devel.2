Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4FE606A336
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=BBxxk6JZ;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=BBxxk6JZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF5C210EE6F;
	Fri, 11 Dec 2026 18:25:26 +0000 (UTC)
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazon11012070.outbound.protection.outlook.com [52.101.66.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6127E10EE6F
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:25:15 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=VOHs5hKp6uxG6T7Shb+G5zX2ooMwFclyPUVsY3gAaI5k1cv3a0Dv8shcqzYP0+vZkkBBfKTrhSlrAy9wFY2HVPWgfbL+qTAThLTp45H2ZX3qVZ+vd3X8bOp/jwkqLQ29m4DArq6iFeMwH9bjyggbVAINF6WAbn+eVYY+7iK78cWXRziazJxk9d1vPD3hvy1hPmbF9nBkbU5/ArTPSWBzhi5xzzZfgOjH99ulocTcpCSxRQxMYBQ15T1AUZ5b5dmhkUQ5hRpXQ7nYre9k1exKeLhsce1xZ9mjLEAsk3nfN2YSY0F634AezG3IyEAhoD4oHMEprx5mp1W5gANrhGGB3g==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iL2BUp/WrTKfgi5OE5S6nniqgKJrKDUB21tQlRacdik=;
 b=ZhB1BIHxWxlYe7vxDTHuc3FZcKl072HpezvGY+eGf6FzPz8LYwwyndhQ4jhhnqr6QjjZAQuJMHQzW/UR4sMKbLI2GCZ/CsnI7a4NdoWxoQDKXgM8EdiVZ5EQyjzS+zFGlej0xQsPitSUsTmQFE29HZcjQNHH5QJH+lFlmrL84ogC1QSBdduYIrePjjf9wccqRu6wDxelVhl0LQkK9xW1Y3fbMU9oYoLlo1nXhQ4CQUY/Gl97X9wOBtxmQC4XsmG+SFqcA8ZDzRk5RC6K7CJfXAM4n7FeJDxIWXc8zd/Qm8Lth8PipNWlPlFp1Xt+qABXgVk9WK5had7ZteLmO7S1KA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=gmail.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iL2BUp/WrTKfgi5OE5S6nniqgKJrKDUB21tQlRacdik=;
 b=BBxxk6JZRkyhR9QCbCgOyg/Gn2n2cv8YEUWxXf5gZI0NTtbMfDGvOIY7lnQjc6fk0syTJavzpC7AABlCJYtJOP3TyeG9VTn+tvkZLWQUITBa+LWb8inrtBCDE0MglKVC7Id1MEklcdP4FImtuI9eJrgkzCyELI2CcYn/eiPCXXg=
Received: from DU7P250CA0024.EURP250.PROD.OUTLOOK.COM (2603:10a6:10:54f::17)
 by PAVPR08MB9530.eurprd08.prod.outlook.com (2603:10a6:102:314::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 18:25:08 +0000
Received: from DU2PEPF00028D03.eurprd03.prod.outlook.com
 (2603:10a6:10:54f:cafe::2a) by DU7P250CA0024.outlook.office365.com
 (2603:10a6:10:54f::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 18:25:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028D03.mail.protection.outlook.com (10.167.242.187) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 18:25:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xBnObZsTKqZ5MLJNaNZWNQtH/LfX6hCH7wwiXuaA64g+dICDcQucZGr27EZ7XGJlYcmn70ttGa+NxjBwdRDYbklpXB/sgjeaBBfWlgh+0P7iWAkcHY/RVIV4+EuAogaWaH8QAKD/E2p08VIEeGVuwERITapAf+vjGT7gurcnhbpgPz56LyrUKDdCBbU2fGhUA1bwg/50Fo0w5yFqlV2aatXCTFTRheqPyY3BWECNbfXk7iagKE4LEgJIqHtiBi1B5typxMnVX5K1d7NOMkKhC95sm+u1Iyp+diSCZACL0NTOu0P/SclvR5BecX8ICFtEZBQyaQ/o7konPGHvSk7HTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iL2BUp/WrTKfgi5OE5S6nniqgKJrKDUB21tQlRacdik=;
 b=Els50YpwOqt62WT9WWxFKff6aF7k0vt8NIxPOfmQbO6xm0EsLLemAv7xGFvjtGyVGVfHjc+awNuwbysjGAAO+5eTjY4+2X9cv5USUeQKZXjf68U+mYGsWs8lnOmY75XISLzaX8CD5IedDF62gL9ECOfvnP/xWS6ZV2kMjgfx5KAco+MQIPyS3BLERCd6Fa+r+gZoQU28KhSXoocxqsTrVYR+alvbQavAPSrisyMycI4L+bdVpWn64fynWOxZdop94fRoL2sV/jJc+44ZiG71kXIj4LfGOPlk58p8L4Yx0t/8If+n5YK79KoGPHI8UydwCrWAo2RQuWgdVxM7weKsjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iL2BUp/WrTKfgi5OE5S6nniqgKJrKDUB21tQlRacdik=;
 b=BBxxk6JZRkyhR9QCbCgOyg/Gn2n2cv8YEUWxXf5gZI0NTtbMfDGvOIY7lnQjc6fk0syTJavzpC7AABlCJYtJOP3TyeG9VTn+tvkZLWQUITBa+LWb8inrtBCDE0MglKVC7Id1MEklcdP4FImtuI9eJrgkzCyELI2CcYn/eiPCXXg=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from AM9PR08MB6052.eurprd08.prod.outlook.com (2603:10a6:20b:2d5::15)
 by DB9PR08MB9753.eurprd08.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 18:24:34 +0000
Received: from AM9PR08MB6052.eurprd08.prod.outlook.com
 ([fe80::5ba6:c70c:1cd:48cd]) by AM9PR08MB6052.eurprd08.prod.outlook.com
 ([fe80::5ba6:c70c:1cd:48cd%7]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 18:24:34 +0000
From: Lukas Zapolskas <lukas.zapolskas@arm.com>
Date: Fri, 11 Dec 2026 18:24:00 +0000
Subject: [PATCH v9 3/3] drm/panthor: Expose performance counter queries and
 ioctls
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-panthor-performance-counters-v9-3-7d063d245dc3@arm.com>
References: <20261211-panthor-performance-counters-v9-0-7d063d245dc3@arm.com>
In-Reply-To: <20261211-panthor-performance-counters-v9-0-7d063d245dc3@arm.com>
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Alice Ryhl <aliceryhl@google.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, 
 Lukas Zapolskas <lukas.zapolskas@arm.com>, 
 Chris Diamand <chris.diamand@arm.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 nd@arm.com, rust-for-linux@vger.kernel.org
X-Mailer: b4 0.15.2
X-ClientProxiedBy: LO2P123CA0105.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:139::20) To AM9PR08MB6052.eurprd08.prod.outlook.com
 (2603:10a6:20b:2d5::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR08MB6052:EE_|DB9PR08MB9753:EE_|DU2PEPF00028D03:EE_|PAVPR08MB9530:EE_
client-request-id: 028e1143-6097-4af7-9b76-8308b9ec9093
request-id: 52bad3a4-3204-42b7-4c1d-08df57b4017c
X-MS-Office365-Filtering-Correlation-Id: ebefde8f-3582-4c96-083e-08df57b415e1
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|7416014|22082099003|921020|261026140227099003|261009223027099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261028144727099003|10067099003|261102123227099003|18002099003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info-Original: bBwvMt45uLvXjvnZdZAk9S2ZGYW1RJbf2jXHukUsNVn00bDEWTrd5PgK/gN1N9r27yMo/EEp2XcFLSGEKMf7xnriHamakO5oA6jFUxU0xEKTLwsGFbMVM5a8YafrEJNqEC95OlYSACCmXDckNKSnhYeCo6S27t1oeE6UsfCoV7MngLRzZY3dQMxhrgwhTA4LqrVVeutnslhDOW70J/TVc7KHgUk8Fx+P/YLhHZ2pPavjXoyYkubW+iTTxQ2hQXR5iKEKEGRzfHesAWEBZM4JVakCrU/ldTIjxvtdPh6qS61dm6KS6RRS2KcI/13PIjlb9KJw4JiBVyShjFePcIIOBjXvDxB5Z2x0JEHYdT+BSN4k+InoKzZ97AA3rU7Wd+O4IX5poMTXumaCA8GAiKh/IWDdDMNozyC4/IbrbupliWpjp1z+IDjgFKKTVFg3MbxEQ386kqSfgswCD2zuC5Kjnfz1ASyCrVwfpOMBxdzcaKCcilwPyugEhpmyhJvqlaivGikrVgThuwThcSdopZfR5iU1XTN7aMB1rqZF0tLaOea791PbmWv6RmbZkm7sUliMNBMiJrJn9OXwXXRBGsGs6L3Xt7XARTv96wh68pKTdCrQaqdjV68xaQSMNHF/PgmRi4eNogBrgyqpeIvtydBM49aaXc62rEgcHyYeeBT0GhKIK8dCxF/uL4FezuF0liMxvWYdcDwFeAfi1ypCuk1bZw==
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(7416014)(22082099003)(921020)(261026140227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(10067099003)(261102123227099003)(18002099003)(56012099006)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: oqxKxGmSjnTZ7z1ogHCzdLWA11w3TzGE1PGbh+GRZEw7RVGgg6VMN0KZ0UgbQvHlWINhq8Nx065A1HSIReOSvxXW2yzTn9tPgy5//NKQJo3wecHtUVHPkUWQRafkMScIdEJwWux24JGsthvqZltcvnE9Xrw9IMOSSyQ2L0Q0XU68Y4vn27tUT/3dl14l3o6WS47wnr6EYo9NtiNvnrtIuneuYGvNQScKjW7wuCwW9xSXVBsYzGqUirWtTgd4cq1qNF+xBX0wsIFnmJe5c1v6HSlN2ii6Td453mpn0doD/kYhYIqdLYnM4kOl0DlCWkbRV0YvosBMYfEixx8qJeg2uQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB9753
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DU2PEPF00028D03.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 52bad3a4-3204-42b7-4c1d-08df57b4017c
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|82310400026|23010399003|14060799003|36860700016|7416014|376014|35042699022|11063799006|6133799003|18002099003|22082099003|261022105027099003|921020|261026140227099003|261021121427099003|261026121527099003|261028144727099003|56012099006|261022075727099003|10067099003|261009223027099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: Wk3jzNlLcC65aeU6C0Nlk7r+4A5hzOzTMqtadawq5+hdAia5ItqCgfsjI15MMCG72ntkg9UeqvrQoH9JNkd4yAYI//4WBlfRx85s4enM268fYVAU0/mmi0Pgd3bmsO9Zu78FziPlLJv7l+eDt6IrGuAq5+2jsBdL0Go0QAG+cR2pNZ+Ob0wsGzheRzYpJhjlYCGqajoI4B5991VsfMBQ1soleOeugOXqtSznOCcsVLfQd3tp4LsTpews8SS5umRp0eAedID5jP57l6wy1o0idyjps7KfjZdZ8hOKbYY8wUSnIWEQmoJg8V+cAC3m0u+kRi/P5yMtrKlf8gRc2uu7nPt9uMGzRkhClR7KMgyTDFhp4A/pPUc/+oEvUv2xSnbZ9HgFFzdWfXUH7xfUCFmym3qysZmCKxaX0PKLRZr9YjwZ45nOS28d9MwjxVRujcnWQ13isq3qyse9YyWcceSDzxp4ULYO1zn7xYsD6X+lWbHigdxV6R/8uw4AOeiCA5TQZA7KWfZQ+m4AZ7XmL/wfjw5mtim66NgoyKey5VEjLEFsoBPFyp5hknwGbyYLaKkY5mEzmGYsR0er7H++PhKXdyAcoDTJSRO0TQdaUTsVxsElh+1YnJyui3oeQ1pXxtkbnqZLjVz75mo6hRTBlOjRcSSNu+bSTe0Hq55b9TpuntDfBkU8PuRcvhCvf8zNyE8DQupPC3vMa+Ivzyd23j8hE0sMeRPmjqMKRMK7PZ5aHRISEi8cikcAfSVA20EDyEQE
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(1800799024)(82310400026)(23010399003)(14060799003)(36860700016)(7416014)(376014)(35042699022)(11063799006)(6133799003)(18002099003)(22082099003)(261022105027099003)(921020)(261026140227099003)(261021121427099003)(261026121527099003)(261028144727099003)(56012099006)(261022075727099003)(10067099003)(261009223027099003)(261102123227099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: CEhtG7NMLNU9Rq8+JtWyqmP8kPbQnzT+94v1+IFe73JJQJeM6GdsgmHZVmNZdQlui0X1jVzGWyQ7kNgyMlGnaZ7F5IfU+rp3m6+XjxivCTpcqWToOXH+gTT+UEQIgIJDkP45jfhJXywK4+JAB7PXwQJCJGDqMd/recEm90PzAiJJVU645FhxgJVeNGHlhqyHipYL7aQHt/gDgAWMRBqY4e3jhiEEJ2SkyWBDTcqJU0JGWZ4JfryAfkSAaL5xbOr0ZEaz8+iRhzpn8vFQegicY7PJAUbifHOtJbJFJbFSer0kDxufpEcmVGlINQD49yG1xE54VOHO05rxsFtS7eaC8WUEn5Q8KgdNV91WqTawyVUMZYLlkTOYNUOfHoNbnIM9uBqjHMhUu4vbISu3EnpQwO22bMu/kQk6jayy1kkPJ2k6jv9rsdzSWdk62T71U/Ap
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:25:08.1603 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ebefde8f-3582-4c96-083e-08df57b415e1
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D03.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR08MB9530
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

Expose DEV_QUERY.PERF_INFO and the five performance counter session
ioctls with documentation. Introduce a small scope-based wrapper around
drm_dev_enter() and drm_dev_exit() to ensure proper cleanup.

Signed-off-by: Lukas Zapolskas <lukas.zapolskas@arm.com>
---
 drivers/gpu/drm/panthor/panthor_drv.c | 119 +++++++++++++++-
 include/uapi/drm/panthor_drm.h        | 258 +++++++++++++++++++++++++++++++---
 2 files changed, 355 insertions(+), 22 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
index 09cc3f699154..844fa1955f54 100644
--- a/drivers/gpu/drm/panthor/panthor_drv.c
+++ b/drivers/gpu/drm/panthor/panthor_drv.c
@@ -7,6 +7,7 @@
 #include <asm/arch_timer.h>
 #endif
 
+#include <linux/cleanup.h>
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/of_platform.h>
@@ -182,7 +183,8 @@ panthor_get_uobj_array(const struct drm_panthor_obj_array *in, u32 min_stride,
 		 PANTHOR_UOBJ_DECL(struct drm_panthor_queue_submit, syncs), \
 		 PANTHOR_UOBJ_DECL(struct drm_panthor_queue_create, ringbuf_size), \
 		 PANTHOR_UOBJ_DECL(struct drm_panthor_vm_bind_op, syncs), \
-		 PANTHOR_UOBJ_DECL(struct drm_panthor_bo_sync_op, size))
+		 PANTHOR_UOBJ_DECL(struct drm_panthor_bo_sync_op, size), \
+		 PANTHOR_UOBJ_DECL(struct drm_panthor_perf_info, shader_blocks))
 
 /**
  * PANTHOR_UOBJ_SET() - Copy a kernel object to a user object.
@@ -959,6 +961,10 @@ static int panthor_ioctl_dev_query(struct drm_device *ddev, void *data, struct d
 			args->size = sizeof(ptdev->mmu_info);
 			return 0;
 
+		case DRM_PANTHOR_DEV_QUERY_PERF_INFO:
+			args->size = sizeof(ptdev->perf_info);
+			return 0;
+
 		default:
 			return -EINVAL;
 		}
@@ -992,6 +998,9 @@ static int panthor_ioctl_dev_query(struct drm_device *ddev, void *data, struct d
 	case DRM_PANTHOR_DEV_QUERY_MMU_INFO:
 		return PANTHOR_UOBJ_SET(args->pointer, args->size, ptdev->mmu_info);
 
+	case DRM_PANTHOR_DEV_QUERY_PERF_INFO:
+		return PANTHOR_UOBJ_SET(args->pointer, args->size, ptdev->perf_info);
+
 	default:
 		return -EINVAL;
 	}
@@ -1590,6 +1599,101 @@ static int panthor_ioctl_bo_query_info(struct drm_device *ddev, void *data,
 	return 0;
 }
 
+static int panthor_drm_dev_enter(struct drm_device *ddev)
+{
+	int cookie;
+
+	if (!drm_dev_enter(ddev, &cookie))
+		return -ENODEV;
+
+	return cookie;
+}
+
+static void panthor_drm_dev_exit(int cookie)
+{
+	if (cookie >= 0)
+		drm_dev_exit(cookie);
+}
+
+DEFINE_CLASS(panthor_drm_dev, int, panthor_drm_dev_exit(_T),
+	     panthor_drm_dev_enter(ddev), struct drm_device *ddev)
+
+static int panthor_ioctl_perf_session_create(struct drm_device *ddev, void *data,
+					     struct drm_file *file)
+{
+	struct drm_panthor_perf_session_create *args = data;
+
+	CLASS(panthor_drm_dev, cookie)(ddev);
+	if (cookie < 0)
+		return cookie;
+
+	return panthor_perf_session_create(file, args);
+}
+
+static int panthor_ioctl_perf_session_start(struct drm_device *ddev, void *data,
+					    struct drm_file *file)
+{
+	struct panthor_file *pfile = file->driver_priv;
+	struct drm_panthor_perf_session_start *args = data;
+
+	CLASS(panthor_drm_dev, cookie)(ddev);
+	if (cookie < 0)
+		return cookie;
+
+	if (args->pad0)
+		return -EINVAL;
+
+	return panthor_perf_session_start(pfile, args->handle, args->user_data);
+}
+
+static int panthor_ioctl_perf_session_sample(struct drm_device *ddev, void *data,
+					     struct drm_file *file)
+{
+	struct panthor_file *pfile = file->driver_priv;
+	struct drm_panthor_perf_session_sample *args = data;
+
+	CLASS(panthor_drm_dev, cookie)(ddev);
+	if (cookie < 0)
+		return cookie;
+
+	if (args->pad0)
+		return -EINVAL;
+
+	return panthor_perf_session_sample(pfile, args->handle, args->user_data);
+}
+
+static int panthor_ioctl_perf_session_stop(struct drm_device *ddev, void *data,
+					   struct drm_file *file)
+{
+	struct panthor_file *pfile = file->driver_priv;
+	struct drm_panthor_perf_session_stop *args = data;
+
+	CLASS(panthor_drm_dev, cookie)(ddev);
+	if (cookie < 0)
+		return cookie;
+
+	if (args->pad0)
+		return -EINVAL;
+
+	return panthor_perf_session_stop(pfile, args->handle, args->user_data);
+}
+
+static int panthor_ioctl_perf_session_destroy(struct drm_device *ddev, void *data,
+					      struct drm_file *file)
+{
+	struct panthor_file *pfile = file->driver_priv;
+	struct drm_panthor_perf_session_destroy *args = data;
+
+	CLASS(panthor_drm_dev, cookie)(ddev);
+	if (cookie < 0)
+		return cookie;
+
+	if (args->pad0)
+		return -EINVAL;
+
+	return panthor_perf_session_destroy(pfile, args->handle);
+}
+
 static int
 panthor_open(struct drm_device *ddev, struct drm_file *file)
 {
@@ -1674,6 +1778,11 @@ static const struct drm_ioctl_desc panthor_drm_driver_ioctls[] = {
 	PANTHOR_IOCTL(SET_USER_MMIO_OFFSET, set_user_mmio_offset, DRM_RENDER_ALLOW),
 	PANTHOR_IOCTL(BO_SYNC, bo_sync, DRM_RENDER_ALLOW),
 	PANTHOR_IOCTL(BO_QUERY_INFO, bo_query_info, DRM_RENDER_ALLOW),
+	PANTHOR_IOCTL(PERF_SESSION_CREATE, perf_session_create, DRM_RENDER_ALLOW),
+	PANTHOR_IOCTL(PERF_SESSION_START, perf_session_start, DRM_RENDER_ALLOW),
+	PANTHOR_IOCTL(PERF_SESSION_SAMPLE, perf_session_sample, DRM_RENDER_ALLOW),
+	PANTHOR_IOCTL(PERF_SESSION_STOP, perf_session_stop, DRM_RENDER_ALLOW),
+	PANTHOR_IOCTL(PERF_SESSION_DESTROY, perf_session_destroy, DRM_RENDER_ALLOW),
 };
 
 static int panthor_mmap(struct file *filp, struct vm_area_struct *vma)
@@ -1794,6 +1903,12 @@ static void panthor_debugfs_init(struct drm_minor *minor)
  * - 1.8 - extends DEV_QUERY_TIMESTAMP_INFO with flags
  * - 1.9 - adds DRM_PANTHOR_DEV_QUERY_MMU_INFO query
  *       - adds DRM_PANTHOR_VM_BIND_OP_MAP_SPARSE flag
+ * - 1.10 - add DRM_PANTHOR_DEV_QUERY_PERF_INFO query
+ *        - adds PERF_SESSION_CREATE ioctl
+ *        - adds PERF_SESSION_START ioctl
+ *        - adds PERF_SESSION_SAMPLE ioctl
+ *        - adds PERF_SESSION_STOP ioctl
+ *        - adds PERF_SESSION_DESTROY ioctl
  */
 static const struct drm_driver panthor_drm_driver = {
 	.driver_features = DRIVER_RENDER | DRIVER_GEM | DRIVER_SYNCOBJ |
@@ -1807,7 +1922,7 @@ static const struct drm_driver panthor_drm_driver = {
 	.name = "panthor",
 	.desc = "Panthor DRM driver",
 	.major = 1,
-	.minor = 9,
+	.minor = 10,
 
 	.gem_prime_import_sg_table = panthor_gem_prime_import_sg_table,
 	.gem_prime_import = panthor_gem_prime_import,
diff --git a/include/uapi/drm/panthor_drm.h b/include/uapi/drm/panthor_drm.h
index 314ad00dd4c6..99d5e7927488 100644
--- a/include/uapi/drm/panthor_drm.h
+++ b/include/uapi/drm/panthor_drm.h
@@ -154,6 +154,23 @@ enum drm_panthor_ioctl_id {
 	 * This is useful for imported BOs.
 	 */
 	DRM_PANTHOR_BO_QUERY_INFO,
+
+	/** @DRM_PANTHOR_PERF_SESSION_CREATE: Create a performance counter session. */
+	DRM_PANTHOR_PERF_SESSION_CREATE,
+
+	/** @DRM_PANTHOR_PERF_SESSION_START: Start a performance counter session. */
+	DRM_PANTHOR_PERF_SESSION_START,
+
+	/** @DRM_PANTHOR_PERF_SESSION_SAMPLE: Request a manual sample on a performance counter
+	 * session.
+	 */
+	DRM_PANTHOR_PERF_SESSION_SAMPLE,
+
+	/** @DRM_PANTHOR_PERF_SESSION_STOP: Stop a performance counter session. */
+	DRM_PANTHOR_PERF_SESSION_STOP,
+
+	/** @DRM_PANTHOR_PERF_SESSION_DESTROY: Destroy a performance counter session. */
+	DRM_PANTHOR_PERF_SESSION_DESTROY,
 };
 
 /**
@@ -256,6 +273,9 @@ enum drm_panthor_dev_query_type {
 
 	/** @DRM_PANTHOR_DEV_QUERY_MMU_INFO: Query MMU information. */
 	DRM_PANTHOR_DEV_QUERY_MMU_INFO,
+
+	/** @DRM_PANTHOR_DEV_QUERY_PERF_INFO: Query performance counter interface information. */
+	DRM_PANTHOR_DEV_QUERY_PERF_INFO,
 };
 
 /**
@@ -1357,6 +1377,68 @@ struct drm_panthor_bo_query_info {
 	__u32 pad;
 };
 
+/**
+ * DOC: Performance counters
+ *
+ * The PERF_SESSION ioctls enable sampling from device-wide counters.
+ *
+ * Using the interface
+ * -------------------
+ *
+ * 1. Call DRM_IOCTL_PANTHOR_DEV_QUERY with DRM_PANTHOR_DEV_QUERY_PERF_INFO
+ *    to obtain &struct drm_panthor_perf_info, including sample and header sizes.
+ * 2. Use DRM_IOCTL_PANTHOR_BO_CREATE to create two BOs: a ring buffer of at
+ *    least ``sample_slots * sample_size`` bytes and a control buffer for
+ *    &struct drm_panthor_perf_ringbuf_control. Set DRM_PANTHOR_BO_WB_MMAP on the
+ *    control BO so both CPU mappings support atomic index accesses. Both buffers
+ *    start at BO offset zero. Obtain their offsets with
+ *    DRM_IOCTL_PANTHOR_BO_MMAP_OFFSET and mmap() them with MAP_SHARED.
+ * 3. Pass an eventfd, the BO handles, counter set, enable masks and
+ *    slot count to DRM_IOCTL_PANTHOR_PERF_SESSION_CREATE. On success, the ioctl
+ *    writes the session handle to &drm_panthor_perf_session_create.handle.
+ *    The session starts stopped, with both control indices initialized to zero.
+ * 4. Call DRM_IOCTL_PANTHOR_PERF_SESSION_START. It waits for and discards a
+ *    clearing sample to exclude counter data from before the start command. Then
+ *    use DRM_IOCTL_PANTHOR_PERF_SESSION_SAMPLE to request samples asynchronously.
+ *    Only one SAMPLE request may be pending. Wait on and read the eventfd, or
+ *    poll insert_idx, then consume samples as below.
+ * 5. Once done sampling, call DRM_IOCTL_PANTHOR_PERF_SESSION_STOP. It waits for
+ *    a final sample to be published. Once the final sample is published, and the
+ *    session is stopped, either call DRM_IOCTL_PANTHOR_PERF_SESSION_DESTROY
+ *    before releasing the BOs and eventfd, or restart sampling with
+ *    DRM_IOCTL_PANTHOR_PERF_SESSION_START.
+ *
+ * Reading samples
+ * ---------------
+ *
+ * The indices count samples modulo 2^64. ``insert_idx - extract_idx`` gives the
+ * number of samples available to userspace, with sample i at byte offset
+ * ``(i % sample_slots) * sample_size`` in the ring buffer BO. For example::
+ *
+ *             extract_idx % sample_slots  insert_idx % sample_slots
+ *                    |                            |
+ *                    v                            v
+ *     +--------------+----------------------------+--------------+
+ *     |              | published, unread samples  |              |
+ *     +--------------+----------------------------+--------------+
+ *
+ * See &struct drm_panthor_perf_ringbuf_control for the memory ordering requirements.
+ *
+ * Each sample has the following layout::
+ *
+ *     +--------+--------+------------------+--------+------------------+-----+
+ *     | Sample | Block  | Block of         | Block  | Block of         | ... |
+ *     | header | header | 64-bit counters  | header | 64-bit counters  |     |
+ *     +--------+--------+------------------+--------+------------------+-----+
+ *
+ * Each sample starts with a &struct drm_panthor_perf_sample_header containing
+ * timestamps, sample flags and the command's user data.
+ *
+ * Each block starts with a &struct drm_panthor_perf_block_header identifying its
+ * type and index, followed by counters_per_block 64-bit counters, as reported by
+ * &struct drm_panthor_perf_info.
+ */
+
 /**
  * struct drm_panthor_perf_block_header - Header present before every block in the
  * sample ringbuffer.
@@ -1380,6 +1462,9 @@ enum drm_panthor_perf_sample_flags {
 	/**
 	 * @DRM_PANTHOR_PERF_SAMPLE_OVERFLOW: This sample contains overflows due to the duration
 	 * of the sampling period.
+	 *
+	 * Counter collection has lost data. Further SAMPLE requests fail with -EACCES
+	 * until the session is stopped and restarted.
 	 */
 	DRM_PANTHOR_PERF_SAMPLE_OVERFLOW = 1 << 0,
 };
@@ -1415,11 +1500,7 @@ struct drm_panthor_perf_sample_header {
 /**
  * enum drm_panthor_perf_counter_set - The counter set to be requested from the hardware.
  *
- * The hardware supports a single performance counter set at a time, so requesting any set other
- * than the primary may fail if another process is sampling at the same time.
- *
- * If in doubt, the primary counter set has the most commonly used counters and requires no
- * additional permissions to open.
+ * If in doubt, the primary counter set has the most commonly used counters.
  */
 enum drm_panthor_perf_counter_set {
 	/**
@@ -1437,53 +1518,81 @@ enum drm_panthor_perf_counter_set {
 };
 
 /**
- * struct drm_panthor_perf_ringbuf_control - Struct used to map in the ring buffer control indices
- *                                           into memory shared between user and kernel.
+ * struct drm_panthor_perf_ringbuf_control - Shared ring buffer control indices.
  *
+ * After CREATE initializes both indices, userspace owns extract_idx and the
+ * kernel owns insert_idx, with the expected memory barrier semantics outlined below::
+ *
+ *     Kernel                                Userspace
+ *
+ *     Write sample counters and headers
+ *     store_release(insert_idx)
+ *     wmb()
+ *     eventfd_signal()                      Wait/read eventfd
+ *                                           load_acquire(insert_idx)
+ *                                           Read/copy published samples
+ *     load_acquire(extract_idx)             store_release(extract_idx)
+ *     Reuse consumed slots
+ *
+ * The kernel writes the sample, then store-releases the insert_idx to publish it.
+ * The following wmb() orders this publication before the eventfd notification.
+ * Userspace must load-acquire the insert_idx before reading samples to ensure
+ * the published sample writes are visible.
+ *
+ * To release slots, userspace store-releases the new extract_idx. The kernel load-acquires
+ * the extract_idx before reusing those slots. This prevents the kernel from overwriting data
+ * userspace is still reading.
  */
 struct drm_panthor_perf_ringbuf_control {
 	/**
 	 * @extract_idx: Number of samples consumed or discarded by userspace. Only
 	 *               modifiable by userspace.
+	 *
+	 * Userspace updates this after it has consumed or to discard samples from the ring buffer.
 	 */
 	__u64 extract_idx;
 
 	/**
 	 * @insert_idx: Number of samples emitted by the kernel. Only modifiable by
 	 *              the kernel.
+	 *
+	 * Userspace must read this before reading samples from the ring buffer.
 	 */
 	__u64 insert_idx;
 };
 
 /**
  * struct drm_panthor_perf_session_create - Arguments passed to DRM_PANTHOR_PERF_SESSION_CREATE.
+ *
+ * The ioctl may return:
+ * - 0 on success, with the session handle written to @handle.
+ * - -EACCES if neither CAP_PERFMON nor CAP_SYS_ADMIN is held.
+ * - -EINVAL for an invalid set or control BO, or @sample_slots below two or not
+ *   a power of two.
+ * - -EBUSY when the device-wide limit of sessions has been reached, or when there is already
+ *    a conflicting block set configured.
+ * - -EOPNOTSUPP if performance counters are unavailable.
+ * - Other error codes are possible.
  */
 struct drm_panthor_perf_session_create {
 	/**
 	 * @block_set: Set of performance counter blocks, member of
 	 *             enum drm_panthor_perf_counter_set.
 	 *
-	 * This is a global configuration and only one set can be active at a time. If
-	 * another client has already requested a counter set, any further requests
-	 * for a different counter set will fail and return an -EBUSY.
-	 *
-	 * If the requested set does not exist, the request will fail and return an -EINVAL.
-	 *
-	 * Some sets have additional requirements to be enabled, and the setup request will
-	 * fail with an -EACCES if these requirements are not satisfied.
+	 * If the requested set is unavailable, the request will fail and return an -EINVAL.
 	 */
 	__u32 block_set;
 
 	/** @fd: eventfd for signalling the availability of a new sample. */
 	__u32 fd;
 
-	/** @ringbuf_handle: Handle to the BO to write perf counter sample to. */
+	/** @ringbuf_handle: Handle to the BO containing samples, starting at offset zero. */
 	__u32 ringbuf_handle;
 
 	/**
-	 * @control_handle: Handle to the BO containing a contiguous 16 byte range, used for the
-	 * insert and extract indices for the ringbuffer. The BO must be created with
-	 * DRM_IOCTL_PANTHOR_BO_CREATE and DRM_PANTHOR_BO_WB_MMAP.
+	 * @control_handle: Handle to a separate BO containing
+	 * &struct drm_panthor_perf_ringbuf_control at offset zero. The BO must be
+	 * created with DRM_IOCTL_PANTHOR_BO_CREATE and DRM_PANTHOR_BO_WB_MMAP.
 	 */
 	__u32 control_handle;
 
@@ -1491,7 +1600,7 @@ struct drm_panthor_perf_session_create {
 	 * @sample_slots: The number of slots available in the userspace-provided BO. Must be
 	 * a power of 2 and at least 2, to leave space for a sample and the final STOP sample.
 	 *
-	 * If sample_slots * sample_size is smaller than the ringbuf BO, the setup will fail.
+	 * If sample_slots * sample_size is larger than the ringbuf BO, the setup will fail.
 	 */
 	__u32 sample_slots;
 
@@ -1534,6 +1643,105 @@ struct drm_panthor_perf_session_create {
 	__u64 shader_enable_mask[2];
 };
 
+/**
+ * struct drm_panthor_perf_session_start - Arguments passed to DRM_PANTHOR_PERF_SESSION_START.
+ *
+ * Starts a stopped session and waits for a clearing sample, which is discarded.
+ * An already active session is unchanged. Ring indices and unread samples are
+ * preserved.
+ *
+ * The ioctl may return:
+ * - 0 on success.
+ * - -EINVAL for an invalid @handle or nonzero padding.
+ * - -ENOSPC if fewer than two ring buffer slots are free.
+ * - -EBUSY if the session is stopping.
+ * - -ETIMEDOUT if starting has not completed. The transition is not cancelled
+ *   and may complete later, so resuming the operation by calling the ioctl again is possible.
+ * - Other error codes are possible.
+ */
+struct drm_panthor_perf_session_start {
+	/** @handle: Performance counter session handle. */
+	__u32 handle;
+
+	/** @pad0: MBZ. */
+	__u32 pad0;
+
+	/** @user_data: User provided data for automatic samples. */
+	__u64 user_data;
+};
+
+/**
+ * struct drm_panthor_perf_session_sample - Arguments passed to DRM_PANTHOR_PERF_SESSION_SAMPLE.
+ *
+ * Requests a sample from an active session. Sample availability is signaled via the
+ * eventfd passed during session setup.
+ *
+ * The ioctl may return:
+ * - 0 when the request is accepted.
+ * - -EINVAL for an invalid @handle, nonzero padding, or a session that is not active.
+ * - -EBUSY if a sample request is already pending.
+ * - -ENOSPC if fewer than two ring buffer slots are free.
+ * - -EACCES after overflow; stop and restart the session to resume sampling.
+ * - Other error codes are possible.
+ */
+struct drm_panthor_perf_session_sample {
+	/** @handle: Performance counter session handle. */
+	__u32 handle;
+
+	/** @pad0: MBZ. */
+	__u32 pad0;
+
+	/** @user_data: User provided data that will be attached to the sample.*/
+	__u64 user_data;
+};
+
+/**
+ * struct drm_panthor_perf_session_stop - Arguments passed to DRM_PANTHOR_PERF_SESSION_STOP.
+ *
+ * Stops an active session and waits for a final sample to be published. A stop request
+ * on an already stopped session is ignored and produces no sample.
+ *
+ * The ioctl may return:
+ * - 0 on success.
+ * - -EINVAL for an invalid @handle or nonzero padding.
+ * - -EBUSY if the session is starting, a sample request is pending, or no ring
+ *   buffer slot is free.
+ * - -ETIMEDOUT if stopping has not completed. The transition is not cancelled
+ *   and may complete later.
+ * - Other error codes are possible.
+ */
+struct drm_panthor_perf_session_stop {
+	/** @handle: Performance counter session handle. */
+	__u32 handle;
+
+	/** @pad0: MBZ. */
+	__u32 pad0;
+
+	/**
+	 * @user_data: User provided data attached to the final STOP sample.
+	 */
+	__u64 user_data;
+};
+
+/**
+ * struct drm_panthor_perf_session_destroy - Arguments passed to DRM_PANTHOR_PERF_SESSION_DESTROY.
+ *
+ * Destroys a stopped session. The handle is no longer valid after this call.
+ *
+ * The ioctl may return:
+ * - 0 on success.
+ * - -EINVAL for an invalid @handle, nonzero padding, or an active session.
+ * - -EBUSY if the session is starting or stopping.
+ * - Other error codes are possible.
+ */
+struct drm_panthor_perf_session_destroy {
+	/** @handle: Performance counter session handle. */
+	__u32 handle;
+
+	/** @pad0: MBZ. */
+	__u32 pad0;
+};
+
 /**
  * DRM_IOCTL_PANTHOR() - Build a Panthor IOCTL number
  * @__access: Access type. Must be R, W or RW.
@@ -1584,6 +1792,16 @@ enum {
 		DRM_IOCTL_PANTHOR(WR, BO_SYNC, bo_sync),
 	DRM_IOCTL_PANTHOR_BO_QUERY_INFO =
 		DRM_IOCTL_PANTHOR(WR, BO_QUERY_INFO, bo_query_info),
+	DRM_IOCTL_PANTHOR_PERF_SESSION_CREATE =
+		DRM_IOCTL_PANTHOR(WR, PERF_SESSION_CREATE, perf_session_create),
+	DRM_IOCTL_PANTHOR_PERF_SESSION_START =
+		DRM_IOCTL_PANTHOR(WR, PERF_SESSION_START, perf_session_start),
+	DRM_IOCTL_PANTHOR_PERF_SESSION_SAMPLE =
+		DRM_IOCTL_PANTHOR(WR, PERF_SESSION_SAMPLE, perf_session_sample),
+	DRM_IOCTL_PANTHOR_PERF_SESSION_STOP =
+		DRM_IOCTL_PANTHOR(WR, PERF_SESSION_STOP, perf_session_stop),
+	DRM_IOCTL_PANTHOR_PERF_SESSION_DESTROY =
+		DRM_IOCTL_PANTHOR(WR, PERF_SESSION_DESTROY, perf_session_destroy),
 };
 
 #if defined(__cplusplus)

-- 
2.43.0

