Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3760E606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=NzrBk61O;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=NzrBk61O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F17611350F;
	Fri, 11 Dec 2026 16:08:33 +0000 (UTC)
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazon11013009.outbound.protection.outlook.com [52.101.72.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC16A113501
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:08:19 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=L76vx3QMEGVwSEhWJCjhFFYFPtvGcxavXMN1bnlC5M5w2eEqWaM0kKq40Br+i7maQjyYl7PdeYXS8IkpYh7bRWKUBnTarn8d/Wx0gqB7u3nbfZYnElbm6RdnbswamZKSgurQZgvjBa6wFyhAj2Gqwbgq58uaYzAmAeddfi8pDaX3CHOzeyo0f9AUcUwge1wXeJNtXHkm09gnlHBiNqFtM9tlNdh1y4YcsOGrCZRR5WxOjT/dETQdbDRRuEd3hVXzthjqskyoApmHQj2MuLPu7TLghbEZA57N7JjZWqhYeY+//bFk0fumiOGEkmMgz2dfCbF1pQn/N9txivaGyntnxw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p5Jqfad5RUXcBub6+o2JVhr5lPdctQL4OQo4/g0dRyc=;
 b=kEP5yanTp21ntoK4F17WioxNFzTTYNmNJu8P0QWx5jtsMTnv+J3A4eKqolNr8yPZ6BOHfo1l2wFmthoC2jaKqKRu8dXAbqsGy1nB/UoMnyNmK4Ly5zHg79Qzjcon//qfh9u6BC4smxxMvCjNRjiYAU2Qz00HGf6X3qjkfcjGFktUvfOGq96/jRhDmL4RrNbI8rFaEy2dB1kc6Ze6VRyApn8r1/UK1dwqqceD8Y83JwoBopg9EBsW+0dGMfy+Ihw8Ckrg9RSOJiOXZ+XtYdeurkQFAhzLujV/DUtAsGf8fsNj2JMNU7RGBoVv1CKzFOOh8GBRTckWy2X4rnPiKjJjYw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p5Jqfad5RUXcBub6+o2JVhr5lPdctQL4OQo4/g0dRyc=;
 b=NzrBk61OQfVOaBxrO6pp2fFossNQmAUWwyFbRBREh4OVLt7VfB5WoRo8+3zDw7G8WFB+XUwOO7wiN9B9vVjwL0VXWpbgUca4S/NMRb8eDNkks/nbDtp2FE3drd3rofpO9H26WR9AFBkeIATJBSBROgrkiCd6GfowVD+4V6u0xWo=
Received: from AS4P251CA0025.EURP251.PROD.OUTLOOK.COM (2603:10a6:20b:5d3::12)
 by PR3PR08MB5786.eurprd08.prod.outlook.com (2603:10a6:102:85::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 16:08:12 +0000
Received: from AMS1EPF00000098.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d3:cafe::61) by AS4P251CA0025.outlook.office365.com
 (2603:10a6:20b:5d3::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 16:08:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AMS1EPF00000098.mail.protection.outlook.com (10.167.242.69) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:08:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X5vnQgdXf258joabhRXe2P6Fec7kjKpKzM9VesQsyCO2qfq5PNp6bKq0ZsN9dvS5ivB9zloKIzTVCKO/9WauYAU30Byo2wyU4MdaFlZkw3bO3CYltfTlQDrUbIYo165idqBTOPW0e4zPOH+hMtsm90JDltq7l/k3KdsTt+qS/ESJ7dwdYVuOW4l8YGKZAJEqk162dJvKKDP8bzMNUobUfAHLy8hlsXoBqfqDjZpTm6x6rR0n4HDB2o0JcLG72G0h9UKFr3Ey0o3JNPC8al1aqM/II6qzFDDoYrK+Rt+/X32aNXTzMfqKrncV/l2B51ABWPuIz8XDX0iREAS6tir4iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p5Jqfad5RUXcBub6+o2JVhr5lPdctQL4OQo4/g0dRyc=;
 b=cvpXI3gt+oYymyCSKik8UY6Qto2g/T7qjZc2egkhZMln/LDJb7RzzC3UIsHJrDYjrsGwYqjSzRYISHGegb8AscSMwMz77QyWuoUka0eUw1T4uQjSYhxZ8XaRe3rA/ZW7eP95DpzXoxW99eblyZErd4Gh5sl74r1Sv55YaIfp+J5czWDRPcyiX0KCeKTpOD6mW0DpB/k8OjBjSmREDYR7fyfm12+wQ20QyzU5NDL8zLDiGaZ18waVA+z+8TVI0Ovw/GPOgrXTUAIp0P4K4g+/zzgmGw1yErmlHGrL4JAYVBA0xtRx8jpo0gE0S3Kc4+pImUThxwl6T+x8VQQJgNODkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p5Jqfad5RUXcBub6+o2JVhr5lPdctQL4OQo4/g0dRyc=;
 b=NzrBk61OQfVOaBxrO6pp2fFossNQmAUWwyFbRBREh4OVLt7VfB5WoRo8+3zDw7G8WFB+XUwOO7wiN9B9vVjwL0VXWpbgUca4S/NMRb8eDNkks/nbDtp2FE3drd3rofpO9H26WR9AFBkeIATJBSBROgrkiCd6GfowVD+4V6u0xWo=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com (2603:10a6:190:53::6)
 by CPHPR08MB006823.eurprd08.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 16:07:37 +0000
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28]) by MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:07:37 +0000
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
Subject: [PATCH v1 10/13] drm/panthor: Add Mali v15-AE hardware support
Date: Fri, 11 Dec 2026 16:06:32 +0000
Message-ID: <20261211160642.652431-11-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160642.652431-1-karunika.choo@arm.com>
References: <20261211160642.652431-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PR1P264CA0174.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:344::18) To MMZPR08MB669593.eurprd08.prod.outlook.com
 (2603:10a6:190:53::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MMZPR08MB669593:EE_|CPHPR08MB006823:EE_|AMS1EPF00000098:EE_|PR3PR08MB5786:EE_
client-request-id: 1bcb0a12-9329-4c6d-a5f9-4becdf7424f0
request-id: b09a6de3-ae96-4c5f-e5a6-08df57a0dff8
X-MS-Office365-Filtering-Correlation-Id: fb150cde-8b43-4034-81a5-08df57a0f4d5
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|6133799003|11063799006;
X-Microsoft-Antispam-Message-Info-Original: pwgK+/ime+qYRZOrSyCo6wK5Z1IgmuvXn8kC5NI8UXwqiHvRSyer1WOo2nirAmoi2u7bOl1lw137FQsueUSvCDScxT3xdIdwet+cOVXx3TZNpAVhyyW60wrMfmt6QZ3+8Vegcfoquz1wDkiMgxgPoUb06ss8Dmi05PI72NEASvMo2zNFVte3yK5hpMlXwvfWtPWXWc6mHGXT2KFnBUY/MvQ1Vedl7OJEcpW5ngb7ea2rMjP6h+rtmaI7RafMZEGFHx3ery46phk/TzSRl93yNy/gxj69JLIZ10hWeopv3WGf1E8VCdg6cL725ucgvlfMEFbAgI5QRDq7TMZcC3tokWBB4vR3GyYWCusFxQdLX9tPTcsY2lcYIlxKaWUTS20SCl5HY9Jc9fzgueOqFai1lMGDwdKwnFFkg/uu8+BXYRd/nQiwz1don40Nw/WVfM9tEUW/QaPaRXSsjLbujSsvEzExNp6aQm84j+JN2ffuH7UmaMnrDMUsJ5dRBL82PrZAlKNKx2uiB1XIzUKc22FbJTx8UxhgKo6PqDgOJztfc8vKOvuqBw3YBD97y1qVGcH+K4Q3squQMW3gUFaoQiWNFBaX+du26ydlsEs4W53EqrqlWGit/Rc4RyRrJY5c+FnBflTG/MOMlGEl9vdvDMbNvgbKHC5GGmdIulTm18AErqQ=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(6133799003)(11063799006);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: eefE9D4M6FP+9oPDtOF6K6WMIi2upQWtaCpRLJcTa5ejFVIg55Wy6U4WvDaROr+3CYY8o5DZMQMX+AA6S18qDSz+eOyUDQubaJf3Yums5q26rZe+qDMVQ1Skjf9V2KE8l36+Ep6K6XqDEy+w3sJ/QZdUZSLCYOW0oBQcBnNSEmeRSvqiIe7n0rmo3hP/s9oyRFEL2gRmSTgBpRE+tWLwJv0VSZiEM6XF6mCApTUcBikEk6WMnT6ZD6qIYT3IzEhJM7vEIx7eKC5OfP2bF7noxbBPDzA2Y3RXQzZ31XlaexJVmwtb1M51OXUzl6kA9V/AwG/BN8yv5ctJDsuy+vYG4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPHPR08MB006823
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AMS1EPF00000098.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: b09a6de3-ae96-4c5f-e5a6-08df57a0dff8
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|35042699022|376014|1800799024|14060799003|82310400026|22082099003|261021121427099003|261102123227099003|261009223027099003|261021123027099003|261022075727099003|10067099003|56012099006|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: m+6OAOUZpwMdsfSOxf6CeW3ug/etHqZWVRcCDaHC2R4bV7bgKywSEWDrOBwaHUBEdj564yAmzcFp2otCj2RGpxsFyr59Pl3ZHuzFEqpwmviKQSn4smyF3SA3AKN++kncgHxsw1PQtWTlQtK8P8XYx4eSBm27/orxRVrnO9NX7vLBcgInPn1J6KMKpmBSJs6fpaso6ayqVtnvwgClixaYfapbBs1j7mbOZYu64i4fntJFVMHwIHnE8vNDGaSgK4p1Dr5q62NCxUrb4zFKtuboO6bJf3rCy4bclMTKtv26YUbgqYjYcBnhHWubmbsSOlbJ9u9K1lKhgx5q7ar5RFQ7O8n9Rpzx/Ryf/iGEbfRLS3V/Rwv2kcI5tIX8QICLKqC7DTk1E4AsOefHdjgqdhXWoic7r0Mrol0YDnrFSg9R8CEwTyhLl6YR7U1zRByYak1hIKaMe3QjzgNBYnRSZ5/0Lem/1P4NjbmKx/wFMyzRvm5bRDCsMa/qYYTWd5lS2Ic9RpGrvkJvMh4mFKFtDV5QnnFIIl9hMysLjRPEgpPPJIsE3ppbtPlMvAGnAAtMI6wQLxTiK/Fi4nqPx2sWGNRkDyMREAwS172Pz597C/dBf5WhSjJBtTRCqxEuvujCY7w81KVwd2/GFMEiPzn8YUgY/So28RXS1X45QK/SP76vgOa2kmAKsVK9V3RPqUr/yqDzuTWT1PF3QWYBVz4sDxSeaQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(35042699022)(376014)(1800799024)(14060799003)(82310400026)(22082099003)(261021121427099003)(261102123227099003)(261009223027099003)(261021123027099003)(261022075727099003)(10067099003)(56012099006)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: mLAxsOEhWXlfAxlczlxB3jusFkUSYkGHC4R6KiYzb61bYyv+6nr+xw4oIvLwS8Kej4B3B7hnizq+QnGxAfh+LM0lvTL5JgJrfiknIox/6WZGZPCczD7OZCMHsII4ay/h92EUsDTVwbLVh8W14c4LqgXuF9Av0tYfuLGZzxAGMVfHlXVhUNEuZZIiLK6qrpJJp2am6if3o8+SMOnvEFxAJtg1mRBvGh5rYIpZnBSV7XkXrfJtPsOoyTLpzq/nzi/z+Ls9QQygThN+s9hTsxUF9aL1vW86xy0K9gduFVUgh9DLig/GF1TwtJc3ZTYGAPG2x735N+HlxX6HQcM5agxipgvkd/b+bXzsFKSF4JY9CEHCcOdMxQdcO8VmM7W9214hUyxsqyCxVdiaY/8Ff8ZVh74lPjAnB3MEwM4IhBo0BU/bxgSCg2XW7QLvJWk40imb
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:08:12.2952 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fb150cde-8b43-4034-81a5-08df57a0f4d5
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF00000098.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR08MB5786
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

Add the firmware path for Mali arch 15.14 and identify product ID 15.5
as Mali-TMEx.

This lets the driver request the correct CSF firmware and expose a
useful model name for v15-AE GPUs.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
 drivers/gpu/drm/panthor/panthor_fw.c | 1 +
 drivers/gpu/drm/panthor/panthor_hw.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/panthor/panthor_fw.c b/drivers/gpu/drm/panthor/panthor_fw.c
index 8643e7bbfc10..823c353f6fc7 100644
--- a/drivers/gpu/drm/panthor/panthor_fw.c
+++ b/drivers/gpu/drm/panthor/panthor_fw.c
@@ -1578,3 +1578,4 @@ MODULE_FIRMWARE("arm/mali/arch12.8/mali_csffw.bin");
 MODULE_FIRMWARE("arm/mali/arch13.8/mali_csffw.bin");
 MODULE_FIRMWARE("arm/mali/arch14.8/mali_csffw.bin");
 MODULE_FIRMWARE("arm/mali/arch15.8/mali_csffw.bin");
+MODULE_FIRMWARE("arm/mali/arch15.14/mali_csffw.bin");
diff --git a/drivers/gpu/drm/panthor/panthor_hw.c b/drivers/gpu/drm/panthor/panthor_hw.c
index 620ceab0cb3a..5763a6fae724 100644
--- a/drivers/gpu/drm/panthor/panthor_hw.c
+++ b/drivers/gpu/drm/panthor/panthor_hw.c
@@ -240,6 +240,8 @@ static char *get_gpu_model_name(struct panthor_device *ptdev)
 			return "Mali-G2-Pro-NX";
 
 		return "Mali-G2-Pro";
+	case GPU_PROD_ID_MAKE(15, 5):
+		return "Mali-TMEx";
 	}
 
 	return "(Unknown Mali GPU)";
-- 
2.43.0

