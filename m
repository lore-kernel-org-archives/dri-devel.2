Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F013B606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=cHUh//kW;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=cHUh//kW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D48E113505;
	Fri, 11 Dec 2026 16:08:54 +0000 (UTC)
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazon11011063.outbound.protection.outlook.com
 [40.107.130.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00D1F11351D
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:08:42 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=vgLqFosAn3zyMv5bxUDhvy9JJVwoN20B4ZbnDMH9eMQF5ozFDhGagez72detdHz67ZDT/PGxTIEOkP657Pq1mKnV5sc5MnN0FIXcfM9yQS4uWUUGS6Pa1ny5xvnnwtlZXhVUiAueR6B2Fe+rpowIDrPtNah13X5f4t/7gh9wS11JMvUnuuUst8fC2HNx0eC1GNv2CcEYQvO8Shngpv4b7NgF18cL8NQ6JWCH8+Xmfk65xVEnofXmACt00eo73fItmpCzlrN7AHPmvpkBXhPcK6lMa5+rPtH8oHuaHiPs4N+VhCDIIA23SjoPhXoVOvcYBOa7YukSY+d3h5BR4xd/Vw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JNnl3xTqtlACxrexfJY9ZePb0o1ejO7jUwZIg8wjmOA=;
 b=B1tuUfsnmQo7mr4ctcAT38FE2+yNE1b3AV8dtHMmEzyHcC43on6uWfJZBiJoEwnMv4sy+rae2jxKiLCrP2n29budC1XXEQb6lgTzje1uXxpeG5Txzhf9/DMe3yCbQeGAZOQ0vwUWu0v2lyt+k80A634mDROsy+azEQDEuYCwjMFZFsyQ65u6UIxdcu7SPi6yhgJwTSoEujf/SvPbPD+28vG1sTGMsspAtngY/oMQN3rlbdNkdZAX4F1loo9b1jEFYZi6N2hFziQV6RdbPqIuig4Q2Z/dCrisUuGp+fjPRU+PPP10QQtolWIKrDHV8jPO+xzGjoh/KjA6tuRMUH1IHw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JNnl3xTqtlACxrexfJY9ZePb0o1ejO7jUwZIg8wjmOA=;
 b=cHUh//kWvP+WT2uRN6TUVkxe33blGeDi7Gs4Wt8KV3TGSVcHZfzQ7A15ErFIVxYdDqeEqBlrngsIOvllh3khdP4v81W55mEnRJGtOG6Q0+vylgbQLAB8p3fRYzZgMqDO/31wQg+eFdNDWDrUQJk1CiQqzY+BqPM9O8itibFGpPM=
Received: from DB9PR01CA0014.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::19) by DU0PR08MB8424.eurprd08.prod.outlook.com
 (2603:10a6:10:404::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 16:08:34 +0000
Received: from DB1PEPF000509FC.eurprd03.prod.outlook.com
 (2603:10a6:10:1d8:cafe::77) by DB9PR01CA0014.outlook.office365.com
 (2603:10a6:10:1d8::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 16:08:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509FC.mail.protection.outlook.com (10.167.242.38) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:08:33 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y/hVBLFXEVYKPZpHUAAAwZOxQW9w1c9gYKIk0Vxz/EJAxxulx8wKvxxLDaeZ5AcAuK6Kt9thl/jPNQdOLwYfZFRmbPv/AHNrIaYVcdVfMc8AK1TFgCKA5DSwU/7OTY5DZvNhFRMQWrSV3V18cYIVETCjpGzDGEGvkvHcIteBGd8ujOr207xeMarWlPsqG7l6IZ8AnXIb44B+gQOjba7ZjBMPgBYQCh8WuGO8BVmx5SSmyZe9euAVZlBwZ8D0qC5TvEY3AhigR8zR7UX2cyyhqbdChNAb2mopX0aTeGxouS1QALB3d2ZglKaGbNFMB42a6+tnQcE2hFZRv+ZJDnE70w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JNnl3xTqtlACxrexfJY9ZePb0o1ejO7jUwZIg8wjmOA=;
 b=KGOGl/E+K3CGL0AyRNtACPG4oubtQJ1D+9bIGGEOP5hfYLaT7FgV+wzozKVhbpNgXLeQHST+A+FzbQ1x5T/j/0JJF7qWlzLLc6vnpZi0NLTq0/wJpFfwRc3t2ix5Ygqxyk8peWN+3+RUo6Ekzfn2/uUG7k8qrmNzUsoBDCtsb7NX1E/lzriSNU9msg0gaNYl7JISi9jyBpuBD+Z9VI3aIgAiELzu/rX8vomccfwgD4V5f6IyxPXf3VSWafxr6vwrV0oTfakgWiG8jiqTw/IZWlVge6XL95W/+S+SUudZd3HVEidcaAeAXpWOsu9zQ4CVjkx4kZGKLzmfHhs2xMZpCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JNnl3xTqtlACxrexfJY9ZePb0o1ejO7jUwZIg8wjmOA=;
 b=cHUh//kWvP+WT2uRN6TUVkxe33blGeDi7Gs4Wt8KV3TGSVcHZfzQ7A15ErFIVxYdDqeEqBlrngsIOvllh3khdP4v81W55mEnRJGtOG6Q0+vylgbQLAB8p3fRYzZgMqDO/31wQg+eFdNDWDrUQJk1CiQqzY+BqPM9O8itibFGpPM=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com (2603:10a6:190:53::6)
 by AS8PR08MB6629.eurprd08.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 16:07:47 +0000
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28]) by MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:07:47 +0000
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
 Simona Vetter <simona@ffwll.ch>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>, rust-for-linux@vger.kernel.org
Subject: [PATCH v1 13/13] drm/panthor: Report max partition core counts to
 access windows
Date: Fri, 11 Dec 2026 16:06:35 +0000
Message-ID: <20261211160642.652431-14-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160642.652431-1-karunika.choo@arm.com>
References: <20261211160642.652431-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PR1P264CA0110.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2cf::16) To MMZPR08MB669593.eurprd08.prod.outlook.com
 (2603:10a6:190:53::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MMZPR08MB669593:EE_|AS8PR08MB6629:EE_|DB1PEPF000509FC:EE_|DU0PR08MB8424:EE_
client-request-id: 0da61e1b-b60d-4dbd-9448-e0e0ac4738ec
request-id: dec30738-3820-46f9-3355-08df57a0e5db
X-MS-Office365-Filtering-Correlation-Id: d476c37d-8018-4841-fcea-08df57a1015d
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|1800799024|7416014|366016|23010399003|11063799006|6133799003|18002099003|22082099003|3023799007|10067099003|261021123027099003|56012099006|261028144727099003|261021121427099003|261026121527099003|261102123227099003|261026140227099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info-Original: tNhLvwgBJWsYkpTnZIt9i6xl+qCxDFiJWqx2lo1RUH0TALpL7c72RJ4chfc3bAtvaFGeYBBZoFjkVouHFlQBtUfGWGn0Sf9FHxGhPqm3kvqCH0x9GKrQwUL3wwqVdx+MLpD+Insrw1IQEvdHRnPi3wAZy8OlFq61YN4fjaTzPDiTbJj5jEvSPN0ocnq7fpkWG8kiMvGT+bOY8IC4H0DjMBhCDcy2tBcdphqauC1ylHyzxQCJT8dbwvJihQWJMyxyKChZknwTzCWKsDsEmczprLqvuIN7qkrQDtQD6qXb81/0+jzgB+xTa3c11zw09UtzThSBI5YU/31fZEVxUFICBOtNbbzT4tbmEtyDYOqIUkwgtkxlH5P4d58XvojAKGo59NcWIRFwoEiWL7ET4XZ5n+wWFAEiiIpJ38MOoYGKo7e8k7WylHBsIzi9bACc3jVkTIdLp4pQfHGkYHakJWHMGUBzVQp3MMq4K57sEKnbimbLwcPeWRggEBftoqE63wHehpVusXBCVrX08EGWaR7/IB9Ut6IV7KoVQUbbZS5DwCU9y80dUUv1/2n5tSP3Ahc+0pHFXTlCo85Dw7WyVlP77wsSqKsYgo/IFCarnNMisKsqr2tF0zpvxN2yxVNbALcPCLDEXFMjsU4sWoT/LBc8BOzNY8XdlLjgc4eVI0HY8kA=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(7416014)(366016)(23010399003)(11063799006)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(261021123027099003)(56012099006)(261028144727099003)(261021121427099003)(261026121527099003)(261102123227099003)(261026140227099003)(261022105027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: SanmAv5wwhgvKJBuOaFcd5osHCH/7GyU/Mh8kvlLtWS5S3dDyEv/7s2sqkoDYIUoqbWk//vZGywxOU03JozIxT9IgL1yBcoKdvcy57FIdGfP9WJGpXR7qe10zbxIhtmLMgJgfsgZdlAm6jWKKtlsg8iAAQ7qP/z+UDLXm+C+/17EDci7s5d16EBxG5Wbfjqb4wLQp2fF2UAvMrOFcbnB7xGmQ3iwEzA2r7UBoRxBVnipV5PqjbvblfyoHH+F1D5p7beTEQKU8eblGCzbAawgBeSGU2jaY6P8XAmsgcvYJOluix89rS4NUFjbHTV9tt1fk4DkopszIytb/vthMnOi9A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB6629
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB1PEPF000509FC.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: dec30738-3820-46f9-3355-08df57a0e5db
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|7416014|35042699022|1800799024|376014|14060799003|82310400026|22082099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|10067099003|261026140227099003|261028144727099003|261026121527099003|56012099006|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: M6F5Z8U9Ob9CxlSWStE6+RLtC1omkH91BagJ6kCKTTKlt16gV1lgq4VUFo5QaxFakYQP9LnwguykPJXNp4rD/cA3snD/vgccY9a4MPxed93+x3fXMPlyGvfEog7QeleOQo7rJK8e5MYAz6HqrDNvvFfvacVTHPxzZFUJARHcdImXsE3cXoDzMmIQ/w/+gDfWkJ3TciuMXRuhhPcZW89JiOcL4u1Qm2Vi0hQbRDQ6x0F+pjtcqAdWRdGErKf1rsaB0OSi1CDUOgT8VL1gLv4T3Cd7uFrLUmVB43cBZxtJ1VScz15ry/GLldYWAclmtpcVuP7fD8m1uzbx9IbnFD7e4LhdXLHMqiPzIrwstMKYToOwBOSqOdCEpwsJtPU5/qRCX2tx5Qt4OUqps2MYcw/wk8BtXdoADiRhDHz9M+m2dV7OegnhhB3VIJqGi+FDuwuwnHPal2AWGGkvB0L1Av/0D96uO4Zy33GnValbC7vfZMJbvbH2nmKOLrEOlZ+WtrUqDLxSGcvyzOWxWcRONY5DRe4r/LtM64q7MPdrzMt3iHLkXR8zfL0ucntnvmq5WIBwJHkEmXPNA7jwpmQr51KeHAb1G4vsC+MdEWtmWxhRtt06U/YTNJky2h+PUZHW54IfnpCLUqQppRMV6nVtElarTvEvIgpsAmGFdya2y/jiZU9Hjly6pi0LMFH4Aqev9lD2F9RrHwZ0iykgZmguhVVOVQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(7416014)(35042699022)(1800799024)(376014)(14060799003)(82310400026)(22082099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003)(261026140227099003)(261028144727099003)(261026121527099003)(56012099006)(18002099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: X4uO/9T4ummslzxo3l/ShHOLdxOr58EOngjfc1j2zVFtr5w5YUs7mB+sOYnzcGYCp3QIghfID3veS1M1XLE01tK/P55/N0ekun/24PtJyjdS1F9jjCbz21XzbFpk9Cglxj6kQEPuoKP11OWYvgyr6iO5O5cSNKpw6/rvbspCdWsVGZ6l1OUsskOXIA1CFyWfSUvkIKVZxvvuPEXb0jsbT5ImPCyy/3kuGvs9sdCwIVYE6Pa7kvurNch+UW0nq+t86KA4txEU96AQnGq+N4sgdz6cd3oEjXSwFJoU23gVYm4vrV+vwY3PFCOjth2OUoDoDhMx3sBgcWwvPuLNay6TR93X7XavjmHwDPxvtio3PKxfPv8lPWTe4czJuruFUvF2nlVb/RPoJjQ99hLDF1r5JInbIxiJfWJsNePqkw9YugIHwgEu6OsW76WYA29Vtcoh
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:08:33.3104 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d476c37d-8018-4841-fcea-08df57a1015d
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509FC.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB8424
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

Partitioned GPUs need to advertise the maximum shader and NX core counts
available to a VM, based on the contiguous slice ranges assigned to the
resource group.

Extend the arbiter messaging protocol to v3 with max shader and NX count
fields in the init message. Compute the counts from the resource group's
assigned slice mask and per-slice core counts, encode them on the
arbiter side, and decode them on the access-window side into the GPU
info exposed to userspace.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
 .../arbitration/panthor_arbitration_sysfs.c   |  6 ++-
 .../arbitration/panthor_resource_group.c      | 50 +++++++++++++++++++
 drivers/gpu/drm/panthor/panthor_am_discover.h |  1 +
 drivers/gpu/drm/panthor/panthor_am_msg.h      | 11 +++-
 drivers/gpu/drm/panthor/panthor_aw.c          |  5 ++
 drivers/gpu/drm/panthor/panthor_drv.c         |  3 +-
 drivers/gpu/drm/panthor/panthor_hw.h          |  7 +++
 include/uapi/drm/panthor_drm.h                | 12 +++++
 8 files changed, 91 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sysfs.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sysfs.c
index f03ed8ae2d89..8a36b7133e2e 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sysfs.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sysfs.c
@@ -53,7 +53,8 @@ static ssize_t shader_count_show(struct kobject *kobj,
 	if (ret)
 		return ret;
 
-	count = AM_SLICE_CORES_GET(mask, slice->id);
+	count = min_t(u8, AM_SLICE_CORES_GET(mask, slice->id),
+		      AM_SLICE_MAX_CORES_PER_SLICE);
 
 	return sysfs_emit(buf, "%u\n", count);
 }
@@ -72,7 +73,8 @@ static ssize_t nx_count_show(struct kobject *kobj, struct kobj_attribute *attr,
 	if (ret)
 		return ret;
 
-	count = AM_SLICE_CORES_GET(mask, slice->id);
+	count = min_t(u8, AM_SLICE_CORES_GET(mask, slice->id),
+		      AM_SLICE_MAX_CORES_PER_SLICE);
 
 	return sysfs_emit(buf, "%u\n", count);
 }
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
index 08223fb8b6cc..25fa5589880e 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
@@ -37,6 +37,9 @@ struct rg_resource_info {
 	u32 am_slice_mask;
 	u32 am_partition_mask;
 	u32 am_aw_mask;
+
+	u8 max_sc_count;
+	u8 max_nx_count;
 };
 
 struct rg_aw_data {
@@ -132,6 +135,14 @@ static void rg_send_init_msg(struct panthor_resource_group *rg, u8 aw_id,
 {
 	u64 message = ARB_VM_INIT_MAKE(ack, version);
 
+	if (panthor_am_has_partitioning(&rg->am_info) &&
+	    version >= ARB_VM_PROTOCOL_V3) {
+		struct rg_resource_info *res = &rg->resource_info;
+
+		message |= AM_MSG_INIT_ENCODE_MAX(res->max_sc_count,
+						  res->max_nx_count);
+	}
+
 	rg_send_msg(rg, aw_id, message);
 }
 
@@ -307,14 +318,53 @@ void panthor_resource_group_term(struct panthor_arbitration *adev)
 	}
 }
 
+static u8 rg_get_max_contiguous_count(struct panthor_resource_group *rg,
+				    u32 slice_mask, u64 slice_counts)
+{
+	u32 max_core_count = 0;
+	u32 current_core_count = 0;
+	u32 slice_idx;
+
+	for (slice_idx = 0; slice_idx < AM_ARB_MAX_SLICE_COUNT; slice_idx++) {
+		u32 ncores;
+
+		if (!(slice_mask & BIT(slice_idx))) {
+			max_core_count = max(max_core_count, current_core_count);
+			current_core_count = 0;
+
+			continue;
+		}
+
+		ncores = AM_SLICE_CORES_GET(slice_counts, slice_idx);
+		if (ncores > AM_SLICE_MAX_CORES_PER_SLICE) {
+			dev_warn(rg->dev,
+				 "%s: slice[%u] core count (%u) exceeds maximum, clamping to %u\n",
+				 rg->name, slice_idx, ncores, AM_SLICE_MAX_CORES_PER_SLICE);
+			ncores = AM_SLICE_MAX_CORES_PER_SLICE;
+		}
+
+		current_core_count += ncores;
+	}
+
+	return (u8)max(max_core_count, current_core_count);
+}
+
 static void resource_group_resource_info_init(struct panthor_resource_group *rg)
 {
 	struct rg_resource_info *res = &rg->resource_info;
 
 	if (panthor_am_has_partitioning(&rg->am_info)) {
+		u64 sc_count_mask = gpu_read64(rg->iomem, AM_SLICE_CORES);
+		u64 nx_count_mask = nx_per_slice;
+
 		res->am_slice_mask = gpu_read(rg->iomem, AM_SLICE_MASK);
 		res->am_partition_mask = gpu_read(rg->iomem, AM_PARTITION_MASK);
 		res->am_aw_mask = gpu_read(rg->iomem, AM_AW_MASK);
+
+		res->max_sc_count = rg_get_max_contiguous_count(
+			rg, res->am_slice_mask, sc_count_mask);
+		res->max_nx_count = rg_get_max_contiguous_count(
+			rg, res->am_slice_mask, nx_count_mask);
 	} else {
 		u8 aw_count = panthor_am_aw_count(&rg->am_info);
 
diff --git a/drivers/gpu/drm/panthor/panthor_am_discover.h b/drivers/gpu/drm/panthor/panthor_am_discover.h
index e60a6db5ae73..653e6a98a60c 100644
--- a/drivers/gpu/drm/panthor/panthor_am_discover.h
+++ b/drivers/gpu/drm/panthor/panthor_am_discover.h
@@ -20,6 +20,7 @@
 #define   CORE_MASK_STRIDE_GET(x)		FIELD_GET(GENMASK(7, 0), x)
 #define AM_SLICE_CORES				0x18
 #define   AM_SLICE_CORES_GET(x, n)		(((u64)(x) >> ((n) * 8)) & 0xFF)
+#define   AM_SLICE_MAX_CORES_PER_SLICE		0x4
 
 #define AM_MAX_RG_COUNT				4
 #define AM_MAX_SLICE_COUNT			8
diff --git a/drivers/gpu/drm/panthor/panthor_am_msg.h b/drivers/gpu/drm/panthor/panthor_am_msg.h
index bc828e254517..de1642b427d8 100644
--- a/drivers/gpu/drm/panthor/panthor_am_msg.h
+++ b/drivers/gpu/drm/panthor/panthor_am_msg.h
@@ -15,9 +15,10 @@
 /* Protocol versioning */
 #define ARB_VM_PROTOCOL_V1			0x1
 #define ARB_VM_PROTOCOL_V2			0x2
+#define ARB_VM_PROTOCOL_V3			0x3
 
 #define AM_MSG_MIN_SUPPORTED_VERSION		ARB_VM_PROTOCOL_V2
-#define AM_MSG_CURRENT_VERSION			ARB_VM_PROTOCOL_V2
+#define AM_MSG_CURRENT_VERSION			ARB_VM_PROTOCOL_V3
 
 #define AM_INCOMING_MESSAGE0			0x0
 #define AM_INCOMING_MESSAGE1			0x4
@@ -37,6 +38,11 @@
 #define AM_MSG_ACK_MASK				BIT(8)
 #define AM_MSG_VERSION_MASK			GENMASK(15, 9)
 
+#define AM_MSG_MAX_SC_COUNT_MASK		GENMASK_U64(47, 32)
+#define AM_MSG_MAX_NX_COUNT_MASK		GENMASK_U64(63, 48)
+#define AM_MSG_MAX_SC_COUNT_GET(x)		FIELD_GET(AM_MSG_MAX_SC_COUNT_MASK, x)
+#define AM_MSG_MAX_NX_COUNT_GET(x)		FIELD_GET(AM_MSG_MAX_NX_COUNT_MASK, x)
+
 #define AM_MSG_ID_GET(x)			FIELD_GET(AM_MSG_ID_MASK, x)
 #define AM_MSG_ACK_GET(x)			FIELD_GET(AM_MSG_ACK_MASK, x)
 #define AM_MSG_VERSION_GET(x)			FIELD_GET(AM_MSG_VERSION_MASK, x)
@@ -47,6 +53,9 @@
 #define ARB_VM_INIT_MAKE(_ack, _version)	AM_MSG_INIT_MAKE(ARB_VM_INIT, _ack, _version)
 #define VM_ARB_INIT_MAKE(_ack, _version)	AM_MSG_INIT_MAKE(VM_ARB_INIT, _ack, _version)
 
+#define AM_MSG_INIT_ENCODE_MAX(_sc, _nx) \
+	(FIELD_PREP(AM_MSG_MAX_SC_COUNT_MASK, _sc) | FIELD_PREP(AM_MSG_MAX_NX_COUNT_MASK, _nx))
+
 #define AM_MSG_DEFAULT_FIFO_SIZE		4
 
 struct panthor_am_msg {
diff --git a/drivers/gpu/drm/panthor/panthor_aw.c b/drivers/gpu/drm/panthor/panthor_aw.c
index 7227be300647..93d8e96043b4 100644
--- a/drivers/gpu/drm/panthor/panthor_aw.c
+++ b/drivers/gpu/drm/panthor/panthor_aw.c
@@ -227,6 +227,11 @@ static void panthor_aw_handshake_handle(struct panthor_aw *aw, u64 message)
 			 "Msg protocol version less than minimum supported (%u < %u)",
 			 version, AM_MSG_MIN_SUPPORTED_VERSION);
 
+	if (!ret && panthor_hw_has_partitioning(ptdev) && version == ARB_VM_PROTOCOL_V3) {
+		ptdev->gpu_info.max_shader_count = AM_MSG_MAX_SC_COUNT_GET(message);
+		ptdev->gpu_info.max_nx_count = AM_MSG_MAX_NX_COUNT_GET(message);
+	}
+
 	if (!acked) {
 		u64 reply = VM_ARB_INIT_MAKE(1, reply_version);
 
diff --git a/drivers/gpu/drm/panthor/panthor_drv.c b/drivers/gpu/drm/panthor/panthor_drv.c
index a26f2d087324..3e289f1c8625 100644
--- a/drivers/gpu/drm/panthor/panthor_drv.c
+++ b/drivers/gpu/drm/panthor/panthor_drv.c
@@ -1791,6 +1791,7 @@ static void panthor_debugfs_init(struct drm_minor *minor)
  *       - adds DRM_PANTHOR_VM_BIND_OP_MAP_SPARSE flag
  * - 1.10 - adds thread_num_active_granularity, gpu_rev_wide, l2_features_wide,
  *          and gpu_id_wide to drm_panthor_gpu_info
+ * - 1.11 - adds max_shader_count and max_nx_count to drm_panthor_gpu_info
  */
 static const struct drm_driver panthor_drm_driver = {
 	.driver_features = DRIVER_RENDER | DRIVER_GEM | DRIVER_SYNCOBJ |
@@ -1804,7 +1805,7 @@ static const struct drm_driver panthor_drm_driver = {
 	.name = "panthor",
 	.desc = "Panthor DRM driver",
 	.major = 1,
-	.minor = 10,
+	.minor = 11,
 
 	.gem_prime_import_sg_table = panthor_gem_prime_import_sg_table,
 	.gem_prime_import = panthor_gem_prime_import,
diff --git a/drivers/gpu/drm/panthor/panthor_hw.h b/drivers/gpu/drm/panthor/panthor_hw.h
index 8a966cacb0e1..5412b143dbf4 100644
--- a/drivers/gpu/drm/panthor/panthor_hw.h
+++ b/drivers/gpu/drm/panthor/panthor_hw.h
@@ -112,6 +112,13 @@ static inline bool panthor_hw_has_gpu_discover(struct panthor_device *ptdev)
 	return ptdev->gpu_id.arch_major >= 15;
 }
 
+static inline bool panthor_hw_has_partitioning(struct panthor_device *ptdev)
+{
+	struct panthor_gpu_id *gpu_id = &ptdev->gpu_id;
+
+	return (gpu_id->arch_major == 15 && gpu_id->arch_minor == 14);
+}
+
 static inline u64 panthor_hw_get_l2_features(struct panthor_device *ptdev)
 {
 	if (panthor_hw_has_gpu_discover(ptdev))
diff --git a/include/uapi/drm/panthor_drm.h b/include/uapi/drm/panthor_drm.h
index da9f8f82413c..6a1a6c60127f 100644
--- a/include/uapi/drm/panthor_drm.h
+++ b/include/uapi/drm/panthor_drm.h
@@ -395,6 +395,18 @@ struct drm_panthor_gpu_info {
 
 	/** @l2_features_wide: 64-bit L2_FEATURES for v15 onwards */
 	__u64 l2_features_wide;
+
+	/**
+	 * @max_shader_count: Maximum number of shader cores available to a
+	 * partition in this resource group. Zero means no maximum was reported.
+	 */
+	__u32 max_shader_count;
+
+	/**
+	 * @max_nx_count: Maximum number of NX cores available to a partition
+	 * in this resource group. Zero means no NX count is available.
+	 */
+	__u32 max_nx_count;
 };
 
 /**
-- 
2.43.0

