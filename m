Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5121606A33B
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=UvhhgguS;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=UvhhgguS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0377A112439;
	Wed,  9 Dec 2026 16:17:19 +0000 (UTC)
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazon11010056.outbound.protection.outlook.com [52.101.69.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C878112432
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:17:04 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=JGJJq+qKZGoCOqcf/DoEjqRkN8EEYO7udNw0fqdBrsC2BouPVpoWDrQLetOnEnOx8T8xsjjgNhab+fJW/zlR8opaXPpZc2ijJn8JOZd7c91+0NQ1u78frqPSYlEpvcBfx4SUC2FYsHb240ji/Xqe0tcP6hfK9mC7avgzF2aSAP9x8X0WKFP6CGIEkbAMZA6j50gvOfe+EQZ0Ubok2tl1LgOKFDVYR5QdAKe0EsbseBU7gBss9xwDzCdwKhEO9OAc2krNHtkDn/Z2HSe+nP3S2eoJ1laMtN7lxfqZaIiYPYH7yAa1YuVjiDYu/96wnRpokoA3Dv5iheb1Qy5BKnx8AQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n1oEe2yEeYiDpIwcVN9Fq2tXw9BWsVE2w62X1Nr17d4=;
 b=mNgfpASVHXhRh0ctNY76eX7Yu6o4xR8NH2Y/pM4I3IGHqlImDd1f0AsJWsHhmw1o2zz6spJsBQUVJkrqXlozoyBDl0nJEZlxgRkP1IYkgMgqoE1H8cCHS0TnR3qvCvKtvZ8grSqzgjNXyhUnB6nCT7V/V6MXnnL0WylY05Cj9LZNbJbK2nmaE2Lv6SSKrYpl/CaPqyNGtQYVpxuAEn3/KETjthugyfjS80OylMfxMffdPX/HPnAwzK5yIYcSlNkguXfSvhYvMtXZBMB5EXyWH/fYtYZL4eU68EkbOZ8CSXXWgxO+1vH+pTUJbBTXD2O43jv7k1g5q5zKjvKUB47yRA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n1oEe2yEeYiDpIwcVN9Fq2tXw9BWsVE2w62X1Nr17d4=;
 b=UvhhgguSbyZkpz/fELPNt7nQUHxqHZMIs21wiHIC7Wf2ZlNavqooNROKcXZV3PlY0BcKuIJDW7CADsEAqGu4bKlSxjUQK7VnEy+fzditbFUGrHrcjMvmma40I6Y160yBKvzLw54zbLjzCWKF5c6OF2trBry0MINAhNiGjrcKFv8=
Received: from DB9PR06CA0023.eurprd06.prod.outlook.com (2603:10a6:10:1db::28)
 by AS2PR08MB9452.eurprd08.prod.outlook.com (2603:10a6:20b:5e8::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:16:51 +0000
Received: from DB1PEPF000509FF.eurprd03.prod.outlook.com
 (2603:10a6:10:1db:cafe::47) by DB9PR06CA0023.outlook.office365.com
 (2603:10a6:10:1db::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 16:16:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509FF.mail.protection.outlook.com (10.167.242.41) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 16:16:50 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dDeblp76GAE+HIMbrVh73jZa5dMEywuVBMJc1eR7FIEitXA0ZyndUDW4jZibgw/iFr2gA5g5cP3F8GJ4+SS99QyBZq/3UDllvs0Yf3llBVX/ZS9U9p4NOoSJDtrhY/WK9YK0vWMPhx3BeZGMyTBtweJ9QP7SrKBf1eXcRpCRnvAumYYbwL++WrVDHUxAQEtqAqrUdiWxB1mglk5V/JzqpvPNrD30SKgfB7iCNC4FqNXMomALVkQV4B9BoEwozTf9zyHMWQidaltspSn1IvHilvmlW/VvjZuaPwnEhCS/+0a55SEP8Ku41JtnWxobx5S+l8ZKlhSdFWjqvk0HorNcwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n1oEe2yEeYiDpIwcVN9Fq2tXw9BWsVE2w62X1Nr17d4=;
 b=xhkLfEjDy/ifLoFHqcBVN2/il7ole8EeYyk/YUfeBzMQxQYe7gL+PvLMZtUUJFs249UBnD5dbSfrQScqai33ZpMKx95JoQgsI2lUPIBs/HuANq8Gr2rnHCVcJLM8m+hT4ODSrEH8zp/tpDnF7Jur0sPcbH6S6po5lLuuWAr3QyUbj5D5t22CGs+7+SXdzDOMz2NKMep7SSQTDo3LK7JK/iva99vffLihIKg0TRQVIL3Cl5KH8grsDr9WzvTmgCCYGugevOmq0gUfBgcAhnWi31y3XK0msSA/hqL7pT95/71jaR/Jd727mXbtjWqYvHLJdM5gOWvQ9wOdPXlMGHSfBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n1oEe2yEeYiDpIwcVN9Fq2tXw9BWsVE2w62X1Nr17d4=;
 b=UvhhgguSbyZkpz/fELPNt7nQUHxqHZMIs21wiHIC7Wf2ZlNavqooNROKcXZV3PlY0BcKuIJDW7CADsEAqGu4bKlSxjUQK7VnEy+fzditbFUGrHrcjMvmma40I6Y160yBKvzLw54zbLjzCWKF5c6OF2trBry0MINAhNiGjrcKFv8=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16) by MIWPR08MB092353.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 16:16:17 +0000
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2]) by MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:16:17 +0000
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
Subject: [PATCH v3 09/17] drm/panthor: Handle partition control
 INVALID_COMMAND interrupt
Date: Wed,  9 Dec 2026 16:15:01 +0000
Message-ID: <20261209161518.3540772-10-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161518.3540772-1-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P265CA0109.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c3::13) To MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MIWPR08MB568805:EE_|MIWPR08MB092353:EE_|DB1PEPF000509FF:EE_|AS2PR08MB9452:EE_
client-request-id: e9aa96fc-5771-4db8-bb56-ad3a31592df8
request-id: 2bcfcefa-9773-4a25-c55a-08df560fc11f
X-MS-Office365-Filtering-Correlation-Id: ae345e79-bfa1-45e8-f691-08df560fd510
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|11063799006|6133799003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info-Original: 5l1yg50NsYfN4A/1kM+poKzsrCkgA5bUmHzRCipbGV4Tu+hB7u+mA1dGm8ltQCfCUCInx0e9qHIZMEAXnGuljgHcTUSRMA5uZtWGEAgTMUzbdeQu1fPfTRu555kOoAwAHfNAFacRQ+z0kCnJ5uFrNJkbDXTklRbOxrsf1psRF7/lkyyMCUD4q3v/8lyaPx8eDxOT8x+cmhZP/h8kHRR5viNrVHTiRxZX4YB3x+MxKJ+7qSFHnKmVbojPbPT0HnFmIOljFLqXHoQgDZrCoXlQwaXg1bENFjTMXXWsTuLX8i5rrz+E1LF2LTEmR7dQYl1ZJM3+jhteJUTG1U/AVN3VNIQ4bKba2bU6H8V3aQl4B9QFhI7Zn/Bc7DWufwxT2rr8UZEG96srdic0zZwad3Lth+p/H5dMRZDPHem0AAdsP23BC5icqbSDSpnHQ/okMqmLXGIgfV8+hK02V94kTsYSGofoQQQQlcGjWxrBGQTlyEfL4icy9YQ0ci4douId0yjcl76rIQ9jClWbtgWlHn4VfFx4Q77u2B/rVXdwz7YXzDvVU4w4aV8mprjVRm0jG41yq5lpOHch3cu8FSn6BNT4o/zPxqcX15ItYlQGQNZLfaFg8r72BblPNLd0UC8wdc6jlTTOBtLvnXrzZgx05q0UHpZi1kT7PfQKBm0JLYJb0Gc=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(11063799006)(6133799003)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: aRwf64fuEIYaLN2Kistgqy84eSETzAL1c30Wh0nmIlk85eIKMh8ov8R/1mVOJVtIHjgrtuJEw60pdet37MhBFpUM2gnxhV++6RrEjA8r1k8oERZkdIYFnvpK11tbLPuHr+n+eZVbL4p2SQgkQmHxowz26LArl79ruU1pyvow0sagnmV7SWug73i40KYyHVMYHtXOXmWg2neXtEPvFK/d+A3R+NqKU0kSS4msYw9AJnPVHyMUDATprVv50xWTA4v3+pPqi60f+sg3X9+Pg26xJ33gX+KyounkHnh7Ii9yRNS/kGR7RJ8kQ11GENvpjDlDBClCyRihwMZmS5i7BhiS1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MIWPR08MB092353
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB1PEPF000509FF.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 2bcfcefa-9773-4a25-c55a-08df560fc11f
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|14060799003|82310400026|35042699022|376014|22082099003|18002099003|261021121427099003|10067099003|261026121527099003|56012099006|261026140227099003|261021123027099003|261022075727099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 4vyEZfjLIkVUzxSJALTU0WO21XYQHeo0iPuvNqab+TGeskXhbWFirLwy41vnlceKmzCJitTCPP6Ucn2D4NNf6A9Pi5cWcIqrHGSyrOUdq5A8k8FC4ndXTdSgQZIyJhi/Aw+ruI7LmuJdSk3O1SYrsTa+oK79tSkq/59GKw4qx7d0Yq3LVLA2kO/u6yOdQOZS+8q7JDqY4/53OW+Xa0HvE869PH6Anq4CINdsbnF6vwb8Qzu+U1tQPlJ7+2Zo76ltoiFjYQeM9smQqBaMiKJkvqZXYLTzTgvddtnphvx4dd2rrPsthvdajPMDLWX+CttSQ4qILL9nQlB9ZmOOVCfhGS0sRox7Vg3oxHxesDtTQsS5XQTgUYCTiZlMGXgRcnNgRZOsV/qM1FhnQiRkEn2X3zin7lPgEm6wi8miwz88KQLiZZbEo9gMTYEMEokIGcMz8uG88m0uzlzdzvt66T+pXQmyTlEhe5zNgaLHSo/EDvKeSCuYFUlh+0nkxdDvzGkqeBglSmA4yc44X43u84b9h1Gn9IJTzzb7yQKiiIUC4x43lWfssCNTTnB026aAUj9vi8aEjLKixLdvfN59iZ4wV5FjcVqtOLpbGpKeEkLTRTEwPdqRsnnNUEmcKS2aXhnfSZ7wv8hV8BdGrO7q2umh/1YY7dnHQPmHtlIzqtKzazOq9Z73ZwYYlAtvr7ogyPaSZsUFrMxsEtizuqtbDYibuA==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(14060799003)(82310400026)(35042699022)(376014)(22082099003)(18002099003)(261021121427099003)(10067099003)(261026121527099003)(56012099006)(261026140227099003)(261021123027099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HBIeOf3zZWdx+0pWEszcXPo+zAdFiYsVuGYBGFkr5UQ/0PSMcTr6zYQ3npkfktDZyt8mClyGyBnYa94nWMnNF5n7XBYg+LnjDlAaBuh8AkxMlS22k9vqhJTAc+SyyatMnGRXtxA+KgWcKiCs0cW5ulfwx65GZ36Np2ymsFJdNaog+J47npuh6BlH4v8RRVkMKJ7N6eUslpchBz5DksSlHTg9l2bZbA1/TztpH03+NaGe8Ya6PZCfgrQnkkDAtGxYndbhaE19bH6kpmMMdszHVrHjcR9RTDSjpXTIV7piDlkJcoA32h8Rf24lsHQa0J7HgrxcRCo5VZ7dKuO2HnuaUEA4CQwk/tqArzrV/9YavyjwUr7FlxHY51E4VK6llzK+X36P0ppk7f3KHegeTVyoSCIMZGgwaIIydeqvr96snrXkfKMP80XlTlZexhi11Cj8
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:16:50.7950 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ae345e79-bfa1-45e8-f691-08df560fd510
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509FF.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB9452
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

Partition commands can be rejected while the hardware changes state.

Track the latest command and its target access window. Handle
INVALID_COMMAND interrupts without waiting for state transitions
in IRQ context.

Retry yield and close commands unless the partition is in RESET.
Retry open commands unless the partition is in WINDOW_OPEN.

If an open command finds the partition open for a different access
window, request scheduler recovery.

Handle INVALID_COMMAND before RESET_DONE. Clear the saved command
when handling RESET_DONE.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
v2:
- make error notification hold assignment_lock during sched_id lookup.
- Track YIELD_IDLE and update invalid command handling to prevent
  untracked commands from triggering the interrupt for valid commands
  that pass.
- Move invalid command handling before RESET_DONE.

 .../panthor/arbitration/panthor_arbitration.h |   2 +
 .../arbitration/panthor_arbitration_drv.c     |  16 +++
 .../arbitration/panthor_arbitration_sched.c   |  10 ++
 .../arbitration/panthor_arbitration_sched.h   |   4 +
 .../arbitration/panthor_partition_control.c   | 109 +++++++++++++++---
 5 files changed, 128 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
index 9a6c251d962de..02e1debf1d75a 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
@@ -67,4 +67,6 @@ int panthor_arbitration_on_grant(struct panthor_arbitration *adev, u8 sched_id,
 int panthor_arbitration_on_stop(struct panthor_arbitration *adev, u8 sched_id);
 int panthor_arbitration_on_close(struct panthor_arbitration *adev, u8 sched_id);
 
+int panthor_arbitration_notify_err(struct panthor_arbitration *adev, u8 aw_id);
+
 #endif
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
index 737dad522503b..f422d2cd240c6 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
@@ -318,6 +318,22 @@ int panthor_arbitration_on_close(struct panthor_arbitration *adev, u8 sched_id)
 	return panthor_partition_control_close_window(adev->pc[sched_id]);
 }
 
+int panthor_arbitration_notify_err(struct panthor_arbitration *adev, u8 aw_id)
+{
+	int idx;
+
+	guard(spinlock_irqsave)(&adev->assignment_lock);
+
+	idx = to_assigned_sched_idx(adev, aw_id);
+
+	if (idx < 0)
+		return idx;
+
+	panthor_arbitration_sched_reset(adev->sched[idx], aw_id);
+
+	return 0;
+}
+
 static int panthor_arbitration_probe(struct platform_device *pdev)
 {
 	struct panthor_arbitration *adev;
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c
index 95a7685a5b3d6..16bd0fac2514e 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c
@@ -838,3 +838,13 @@ void panthor_arbitration_sched_disable_clear(struct panthor_arbitration_sched *s
 
 	sched->disabled &= ~BIT(reason);
 }
+
+void panthor_arbitration_sched_reset(struct panthor_arbitration_sched *sched, u8 aw_id)
+{
+	guard(spinlock_irqsave)(&sched->lock);
+
+	if (aw_id != sched->active_aw_id)
+		return;
+
+	arb_sched_queue_work(sched, &sched->reset_work);
+}
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.h b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.h
index 187124ac39a5e..7e192dfc7756b 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.h
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.h
@@ -6,6 +6,8 @@
 
 #include <linux/types.h>
 
+#include "panthor_arbitration.h"
+
 struct panthor_arbitration;
 struct panthor_arbitration_sched;
 
@@ -34,6 +36,8 @@ void panthor_arbitration_sched_disable_set(struct panthor_arbitration_sched *sch
 void panthor_arbitration_sched_disable_clear(struct panthor_arbitration_sched *sched,
 					     enum panthor_arb_sched_disable_reason reason);
 
+void panthor_arbitration_sched_reset(struct panthor_arbitration_sched *sched, u8 aw_id);
+
 int panthor_arbitration_sched_on_request(struct panthor_arbitration_sched *sched, u8 aw_id);
 int panthor_arbitration_sched_on_idle(struct panthor_arbitration_sched *sched, u8 aw_id);
 int panthor_arbitration_sched_on_stopped(struct panthor_arbitration_sched *sched, u8 aw_id);
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
index d8fdafbf31864..3b472403f49d1 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
@@ -29,6 +29,7 @@
 
 #define AM_PART_COMMAND				0x100
 #define   AM_PART_SET_COMMAND(x)		FIELD_PREP(GENMASK(7, 0), x)
+#define   AM_PART_GET_COMMAND(x)		FIELD_GET(GENMASK(7, 0), x)
 #define     PART_CMD_YIELD_IDLE			0x10
 #define     PART_CMD_YIELD_NOW			0x11
 #define     PART_CMD_CLOSE_WINDOW		0x20
@@ -43,6 +44,15 @@
 #define PART_REG_POLL_SLEEP_US			10
 #define PART_STATE_TRANSITION_TIMEOUT_US	5000000
 
+/** struct panthor_partition_cmd - Partition command data */
+struct panthor_partition_cmd {
+	/** @cmd: AM_PARTITION_COMMAND value */
+	u32 cmd;
+
+	/** @aw_id: AW ID the command was sent for */
+	int aw_id;
+};
+
 /**
  * struct panthor_partition_control - Partition control data
  */
@@ -73,6 +83,9 @@ struct panthor_partition_control {
 
 	/** @closing: synchronous closing of the partition */
 	bool closing;
+
+	/** @last_cmd: Last sent command */
+	struct panthor_partition_cmd last_cmd;
 };
 
 static void partition_irq_suspend(struct panthor_partition_control *pc)
@@ -118,6 +131,23 @@ static int partition_state_wait(struct panthor_partition_control *pc, u32 state)
 				 false, pc);
 }
 
+static inline void
+partition_command_write_untracked(struct panthor_partition_control *pc, u32 cmd)
+{
+	gpu_write(pc->iomem, AM_PART_COMMAND, cmd);
+}
+
+static void partition_command_write(struct panthor_partition_control *pc,
+				    u32 cmd, int aw_id)
+{
+	lockdep_assert_held(&pc->lock);
+
+	partition_command_write_untracked(pc, cmd);
+
+	pc->last_cmd.cmd = cmd;
+	pc->last_cmd.aw_id = aw_id;
+}
+
 static int yield_now(struct panthor_partition_control *pc)
 {
 	guard(spinlock_irqsave)(&pc->lock);
@@ -128,8 +158,8 @@ static int yield_now(struct panthor_partition_control *pc)
 	if (partition_state_get(pc) != PART_STATE_WINDOW_OPEN)
 		return -EAGAIN;
 
-	gpu_write(pc->iomem, AM_PART_COMMAND,
-		  AM_PART_SET_COMMAND(PART_CMD_YIELD_NOW));
+	partition_command_write(pc, AM_PART_SET_COMMAND(PART_CMD_YIELD_NOW),
+				pc->current_aw);
 
 	return 0;
 }
@@ -144,8 +174,8 @@ static int yield_idle(struct panthor_partition_control *pc)
 	if (partition_state_get(pc) != PART_STATE_WINDOW_OPEN)
 		return -EAGAIN;
 
-	gpu_write(pc->iomem, AM_PART_COMMAND,
-		  AM_PART_SET_COMMAND(PART_CMD_YIELD_IDLE));
+	partition_command_write(pc, AM_PART_SET_COMMAND(PART_CMD_YIELD_IDLE),
+				pc->current_aw);
 
 	return 0;
 }
@@ -162,8 +192,8 @@ static int window_close(struct panthor_partition_control *pc)
 
 	pc->closing = true;
 
-	gpu_write(pc->iomem, AM_PART_COMMAND,
-		  AM_PART_SET_COMMAND(PART_CMD_CLOSE_WINDOW));
+	partition_command_write(pc, AM_PART_SET_COMMAND(PART_CMD_CLOSE_WINDOW),
+				pc->current_aw);
 
 	return 0;
 }
@@ -188,8 +218,8 @@ static int window_open(struct panthor_partition_control *pc, u8 aw_id)
 		return -EBUSY;
 	}
 
-	gpu_write(pc->iomem, AM_PART_COMMAND,
-		  AM_PART_SET_COMMAND(PART_CMD_OPEN_WINDOW) | AM_PART_SET_WINDOW(aw_id));
+	partition_command_write(pc, (AM_PART_SET_COMMAND(PART_CMD_OPEN_WINDOW) |
+				     AM_PART_SET_WINDOW(aw_id)), aw_id);
 
 	pc->current_aw = aw_id;
 
@@ -201,10 +231,16 @@ static void partition_handle_reset_done(struct panthor_partition_control *pc)
 	bool notify_stopped = false;
 	int aw_id;
 
+	gpu_write(pc->iomem, AM_PART_IRQ_CLEAR, PART_RESET_DONE);
+
 	scoped_guard(spinlock_irqsave, &pc->lock) {
 		aw_id = pc->current_aw;
 		pc->current_aw = AW_UNASSIGNED;
 
+		/* invalidate last command */
+		pc->last_cmd.aw_id = AW_UNASSIGNED;
+		pc->last_cmd.cmd = 0;
+
 		/* RESET_DONE from CLOSE_WINDOW */
 		if (pc->closing)
 			pc->closing = false;
@@ -216,6 +252,55 @@ static void partition_handle_reset_done(struct panthor_partition_control *pc)
 		panthor_arbitration_on_stopped(dev_get_drvdata(pc->dev), aw_id);
 }
 
+static void partition_handle_invalid_cmd(struct panthor_partition_control *pc)
+{
+	bool on_err = false;
+	int aw_id;
+
+	gpu_write(pc->iomem, AM_PART_IRQ_CLEAR, PART_INVALID_COMMAND);
+
+	scoped_guard(spinlock_irqsave, &pc->lock) {
+		if (!pc->last_cmd.cmd)
+			return;
+
+		if (pc->last_cmd.aw_id < 0)
+			return;
+
+		if (pc->last_cmd.aw_id != pc->current_aw)
+			return;
+
+		switch (AM_PART_GET_COMMAND(pc->last_cmd.cmd)) {
+		case PART_CMD_YIELD_IDLE:
+		case PART_CMD_YIELD_NOW:
+		case PART_CMD_CLOSE_WINDOW:
+			if (partition_state_get(pc) != PART_STATE_RESET) {
+				partition_command_write(pc, pc->last_cmd.cmd,
+							pc->last_cmd.aw_id);
+				return;
+			}
+			break;
+		case PART_CMD_OPEN_WINDOW:
+			if (partition_state_get(pc) != PART_STATE_WINDOW_OPEN) {
+				partition_command_write(pc, pc->last_cmd.cmd,
+							pc->last_cmd.aw_id);
+				return;
+			} else if (partition_aw_get(pc) == pc->last_cmd.aw_id) {
+				return;
+			}
+
+			on_err = true;
+			aw_id = pc->last_cmd.aw_id;
+
+			break;
+		default:
+			return;
+		}
+	}
+
+	if (on_err)
+		panthor_arbitration_notify_err(dev_get_drvdata(pc->dev), aw_id);
+}
+
 static irqreturn_t partition_irq_raw_handler(int irq, void *data)
 {
 	struct panthor_partition_control *pc = data;
@@ -230,13 +315,11 @@ static irqreturn_t partition_irq_raw_handler(int irq, void *data)
 	if (!status)
 		return IRQ_NONE;
 
-	if (status & PART_RESET_DONE)
-		partition_handle_reset_done(pc);
-
 	if (status & PART_INVALID_COMMAND)
-		dev_warn(pc->dev, "%s: Invalid command", pc->name);
+		partition_handle_invalid_cmd(pc);
 
-	gpu_write(pc->iomem, AM_PART_IRQ_CLEAR, status);
+	if (status & PART_RESET_DONE)
+		partition_handle_reset_done(pc);
 
 	return IRQ_HANDLED;
 }
-- 
2.43.0

