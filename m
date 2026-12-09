Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3074E606A33F
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=RVJxHFOr;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=RVJxHFOr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BBE8112438;
	Wed,  9 Dec 2026 16:16:37 +0000 (UTC)
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazon11013052.outbound.protection.outlook.com [40.107.159.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAA3D11242E
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:16:25 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=aiml9jBflz6TQM6/E7K3E+ibZXXs77X9T8h3DIks9+K4zlGlAgz+Ok7NOvEja2Su6eOx66qhaTWuSNsyP+UIuzDt0+yneZ+VgiCY9PajF1MWRbxBQgHPmNYkSHjcujgJqULB3f85y2ETsAoov3ZZUYk4GkF+yEPXqcJLoVdYA/hpvVSFK/3CI4PDC/ka+VcObUGXuLr2zZjgLQTcWevYnBuLFST6lw8W3jcIb7zQCOdSJv8htXRKLtdUDplfDoZq3m/SAOckXcT2KbxE3M0ZLt3v0X7+W5qupBOsg5pI57hpiA113z95T9QpAh3U8fuydrp0S50qF2MX4IV81wCkNQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bgQnNEsjc7bBMHaNBkP5m3/si4eVnFzgn0e5llSKo3E=;
 b=d2Gwy9CBc2yU1SWgxHhhj3gQhPi0uTieO2OoEE02uTVc4xc3G11+5rJO0YOY3LDacJgrD/y3DNTmBB5lW8GjH2WljTnezptgVSoThSWc82koqTVRUFuOi84uPmk2Cp3Y+EkmbOK9D2KOFol5pO+CzWZFc5mDbl18cBJqEtt0A3/OtYNwEdGcNNjLYl9P1Snub6lQHkXZExTe2OKTi/nXDp20q3Hq3UUb2pO73O9Oi71jerRm/zNJCbBYFZS4BgTLS0boWw4VC7spBUNO+V/C/7C4v3s/bVRLKdnqaQiqB3pHofzRpTAUK+aXM0VDjjjOX5r/0kLMFWaG0fL/kY7pkw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bgQnNEsjc7bBMHaNBkP5m3/si4eVnFzgn0e5llSKo3E=;
 b=RVJxHFOrEhRAoyVqdMALMyeg2/fybfZLahweIW3XL2rFY/P+JpciADAGIx9tyRZ+J4K1pDvLUluf4Fhc2m7igVDzt2WubkHl9CqjVcpbitonKCaYtrMz73/fJlbHrJbL8mGmNixrpRR3bpc0tbk6ChS0TLR24KWtfdxTFw1mN+A=
Received: from AM9P250CA0028.EURP250.PROD.OUTLOOK.COM (2603:10a6:20b:21c::33)
 by PAXPR08MB6733.eurprd08.prod.outlook.com (2603:10a6:102:15e::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:16:16 +0000
Received: from AM1PEPF000C1AD9.eurprd02.prod.outlook.com
 (2603:10a6:20b:21c:cafe::70) by AM9P250CA0028.outlook.office365.com
 (2603:10a6:20b:21c::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 16:16:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AM1PEPF000C1AD9.mail.protection.outlook.com (10.167.242.104) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 16:16:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mQeQMz1mkX8921aRohVhrxxYCpdp0s2PWwH718cvzPHCzw2xJepv0yqOfIuhl46FLyW/OKafXIAqD9RH5ai9viR+kpsvEcCOPqxdb9IuIYp86P+IPcc5WUAAH222shL+YldPvTSNkYFp4/57ILsw2tgmHNifptf7ogfnXKi3/FBVGacmNpGW6myaF8P9WNkZvWBxRY+sm7NDh2DqwKMzhN5VuQgjD6guyMrRazhoFYaAMSZ3+01p3DCxUP3nm6lGZUunITP6KqiS3ieINyKaES2AJ6IaodGhAQIvuZ2eaRH/2jeI10ZBfkpCMpoIGNOPs1fpUoL4qmzOzak//MLmiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bgQnNEsjc7bBMHaNBkP5m3/si4eVnFzgn0e5llSKo3E=;
 b=m5HJjFe+b2Z2s11Hg4dgXOqrOrdRf8PYLenJuycVVQQJDfcFBOyCa8X5FxvryyeSt3RUAzQ5OG4XQe2Epsm0asTm0+ZkRXSbmE2cwfXhR0x3dBLn3VAAW9Jc/7KNnpIvlWpWvqRjqokbDKkO4igCHG8esJVM+drQuYeeBxIHKC7a7YuYXfYpOgPCZQjqQHbm+kZRGHqO+PrStH+0MvBK9nv/OXsxXsRHwcdmbbDx77ZY6OXLj2PsWTRaxwaadJm743hiLOIHyKrZgQBSXnL5grtI5fyRdVirt3J4b/JTz64k/fd688kX4cmW29xHOQ+/i/W4ASW9hg3OElD+/8kQRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bgQnNEsjc7bBMHaNBkP5m3/si4eVnFzgn0e5llSKo3E=;
 b=RVJxHFOrEhRAoyVqdMALMyeg2/fybfZLahweIW3XL2rFY/P+JpciADAGIx9tyRZ+J4K1pDvLUluf4Fhc2m7igVDzt2WubkHl9CqjVcpbitonKCaYtrMz73/fJlbHrJbL8mGmNixrpRR3bpc0tbk6ChS0TLR24KWtfdxTFw1mN+A=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16) by AS2PR08MB9074.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 16:15:41 +0000
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2]) by MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:15:41 +0000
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
 Simona Vetter <simona@ffwll.ch>, Liam Girdwood <lgirdwood@gmail.com>,
 Mark Brown <broonie@kernel.org>
Subject: [PATCH v3 02/17] drm/panthor: Add AM_SYSTEM platform driver
Date: Wed,  9 Dec 2026 16:14:54 +0000
Message-ID: <20261209161518.3540772-3-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161518.3540772-1-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0276.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:373::15) To MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MIWPR08MB568805:EE_|AS2PR08MB9074:EE_|AM1PEPF000C1AD9:EE_|PAXPR08MB6733:EE_
client-request-id: abce7dee-2bca-47ca-91ec-0c7d570163e2
request-id: f02d5c8f-6bc3-4225-c36d-08df560fabc0
X-MS-Office365-Filtering-Correlation-Id: 4ee09ff5-4864-4d63-9366-08df560fbfec
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|7416014|366016|1800799024|23010399003|11063799006|56012099006|6133799003|261009223327099003|261009221227099003|261009220027099003|261009223027099003|261009221727099003|3023799007|18002099003|22082099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|10067099003|261026121527099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info-Original: j6WDL76WI2MecVpATRIxIX6Tk0v1TTn2YHj7wpsacBaw38EPTgV3uINsfTvYCckbLtxh6/4Ew5qNeViKe2ICm8b9xL7bzNolUQ+WT8D8ADiQjaVrL9N5i4R5N1+XBs+3aKBwXGpR/5xutB2VY/2nnc5Ckj3YPAzQ4WYaoaYPVQ59z6EVHrl1cCfyrXpEI8t3jfTGxoztkqFayHPuC05eUsm73OFCAt4q0fAZhQwuyX6M5d2BwYazvsf5Z6fFyAEabQhhYRBzlf7oR2Faifocv3UElgqZ6MYc5syRTKewg8SSRpn4cgKLumMccoPcpeB7zLf7ggrsWEBCyQIZy3esqcWXIj6U4SzMkfV9vOS5FDbVLL8st2bM3O5E7o4YR1MVvyGs0Y8BJLnpxWXuuIfG7jUitV+AqzzhPSAriOOkLK0i5voERQG7EArgHqGa1mgyVNA/6uN65RzTrfgGZjVC5YMyNiuzPzKpr0hHoZyKg7rerxD5KoosMIv7EY9nOl6WDy7vYdlBguXhlAxWVec3Y4avYULX1hN+MzAHgfIzlNdx5eSVp39/DXZwq8i3washP1U9VtAhYVsTwpef1z5bMREfkxHLQwMjGjmgXxLCvbQhmklpkbACoU9NuHgBGxQj
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(366016)(1800799024)(23010399003)(11063799006)(56012099006)(6133799003)(261009223327099003)(261009221227099003)(261009220027099003)(261009223027099003)(261009221727099003)(3023799007)(18002099003)(22082099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(10067099003)(261026121527099003)(261021121427099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: QQQ+Lfj2ZMZb85XWSJWUB8hZy9Fteim21VSY+mHUAKJVbhQk5js7kQeand/3G+AI5NqOU9ToUqAW7nNo5mqSralW5kiHuGSVRRENamCYj7454Z/BEFfxFSr9LFFZr5RwCIbUiubZl5F1ynqG5NwRSt/859aepRHSHPCa5MYtIws6nmTesRaDuDtKkxVRcIg0PD4u+rtPnnk0eqt1ETHfk7S8S3BvdmC+fXytVcCY4UWy4MNIc7LsktI12ibBp6aU66JX6SJOIiBwG2+67EXiJDCZn4Anm7WMekcCDlCKrftDaKFHv5CsPKZRLKCqr/wp6e+mSXPD+MsBiPGqh//jLw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB9074
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AM1PEPF000C1AD9.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: f02d5c8f-6bc3-4225-c36d-08df560fabc0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|14060799003|82310400026|1800799024|36860700016|7416014|376014|35042699022|11063799006|18002099003|56012099006|6133799003|3023799007|13003099007|22082099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|261026140227099003|261009223327099003|10067099003|261021121427099003|261102123227099003|261009221727099003|261009220027099003|261009223027099003|261009221227099003|261022113327099003;
X-Microsoft-Antispam-Message-Info: PRzJUznM9A0jfTGDkr/20bq2Sk5USbrMU97y0JS3cUJP3OdvCkFZ/mggq7hETbCpWL8NjBumZRmj3A8T+GLZIgkqpSk8EGRgTqT5E4feGJqJThWKl6LYvYPe/CBlxCt7Gpz+xpk2rW9X91Pdw4s2ViEUZsyDoSrY1NwY6O8YxOP0NsG/uU3YSRmDrJJF22ZOwkBWpbcLONmnstBBNaz+trk5t8AYxeGGVTMeHMwv16lYuCEx9oNR99XUeBJkgS25pJBAD4CkjI45LqtMVLwrp/RxsAGxsGERwkmcjh4k5hOlGsrERyARNGrKnBTMwXck0PGDPnZGDarViMNkaktliu0NWlg2XDK3L0QPOEWoOIJ6ISY/pu1+Dx+JuTL1NMLCV8qFPCEKtIevX0HYJVkgcokqWvOYHKtIbGYBOkgA9tQ1scdvMg4zDtdZaiuFsjjY1uxS0Hj68uvm3AmB3176/A14fFj90ARX5ct7M1XBVgqfBtmkLpha2J4rexE2HJJrHcejmmYRzZhE8Df0I4du1vLThjT16YAToPhpw9U5j7gZXP9mT0l04rl4YTJpBwT0R55V3u6dXYAvo4JIDU05gIkMLYHIV/z20OB3tYxlujyRZ8f/grmWOGVOZD/FqI+PNr/oLQV3Yq44/DeuBmzo3ZVVAiXVdKF9vWMXiljgWGI=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(14060799003)(82310400026)(1800799024)(36860700016)(7416014)(376014)(35042699022)(11063799006)(18002099003)(56012099006)(6133799003)(3023799007)(13003099007)(22082099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261026140227099003)(261009223327099003)(10067099003)(261021121427099003)(261102123227099003)(261009221727099003)(261009220027099003)(261009223027099003)(261009221227099003)(261022113327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: e1PTDEg1WM9dBWWvchCSFlTLbTaawNWErMe2JJPC7CKvBmTwAqa95wEMZAldvpKCzie41TWh7hwIN2bKTDSf+a3fdCFM0ryxAuFv/P7KwQTD71CCiiJ0OG9SFje1H8mfNRIZzXoF+UOzTzxYmOzzDSHnAmWbZli1mOmFwZn3xTqfJIsf29M1jIsZsNJKBkqfJPgaS/oUTA4inMLBGkvwhG+BdZi1lImKaYNi7pWwKFEOs7bNAYTc9LdtWRCKLMwY19LlJNX87stCXYXdPanUyj77H8iXI4sYRpZTdFtn969X3RXbabWZGo7jpHXt+NDQmfxQEeDFaV5px83sf7MehM4vU9aSY4LFtcVydfa/vVlpyKNtAj3WfxotfcmOx40wRmn3SJMTnZXgERBc+Ej6OayAAk7hVJfVV0fhGszfFSjskvu8U0r9Hoto9Q3C/Z7T
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:16:15.3349 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ee09ff5-4864-4d63-9366-08df560fbfec
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1AD9.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB6733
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

Mali v15 AM systems expose an AM_SYSTEM block for GPU-wide control.

Add a small AM_SYSTEM platform driver, wire it into Kconfig and the
panthor build, and use it to manage the GPU clock and regulator
resources. The driver also performs the initial GPU reset sequence and
coherency protocol initialization during probe.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
v3:
- Add basic coherency handling support.
v2:
- Fix driver suspension during init unwind and termination paths.
- Handle cases where CONFIG_PM=n
- Fixes following issues raised by sashiko:
  - Add rollback handling for failed regulator suspend.
  - Use runtime pm ops macro
  - Add module device table
- Link: https://lore.kernel.org/all/20260922205909.5648C1F000FF@smtp.kernel.org/
- Register size comments are unsubstantiated.
v1:
- Renames panthor_system.c to panthor_system_drv.c to facilitate adding
  another source file for v15-AE support.
- Explicitly obtain named "system" IOMEM resource.
- Explicitly use "gpu-supply" regulator instead of inferring it from the
  "clock-names" DT property.
- Populate/depopulate child devices.
- Clear stale RESET_COMPLETED interrupts before reset.

 drivers/gpu/drm/panthor/Kconfig               |  10 +
 drivers/gpu/drm/panthor/Makefile              |   1 +
 drivers/gpu/drm/panthor/system/Makefile       |  13 +
 .../drm/panthor/system/panthor_system_drv.c   | 406 ++++++++++++++++++
 4 files changed, 430 insertions(+)
 create mode 100644 drivers/gpu/drm/panthor/system/Makefile
 create mode 100644 drivers/gpu/drm/panthor/system/panthor_system_drv.c

diff --git a/drivers/gpu/drm/panthor/Kconfig b/drivers/gpu/drm/panthor/Kconfig
index 911e7f4810c39..e17c93035e8b7 100644
--- a/drivers/gpu/drm/panthor/Kconfig
+++ b/drivers/gpu/drm/panthor/Kconfig
@@ -20,3 +20,13 @@ config DRM_PANTHOR
 
 	  Note that the Mali-G68 and Mali-G78, while Valhall architecture, will
 	  be supported with the panfrost driver as they are not CSF GPUs.
+
+config DRM_PANTHOR_SYSTEM
+	tristate "GPU-wide configuration for Arm Mali 5th Gen AM GPUs"
+	depends on DRM_PANTHOR
+	depends on OF
+	help
+	  Enable support for the AM_SYSTEM block found on Arm Mali 5th Gen
+	  AM GPUs. This block provides GPU-wide control outside the main GPU
+	  register window, including reset handling and management of shared
+	  clock and regulator resources.
diff --git a/drivers/gpu/drm/panthor/Makefile b/drivers/gpu/drm/panthor/Makefile
index dd15d52a88bac..488a5e03efbc4 100644
--- a/drivers/gpu/drm/panthor/Makefile
+++ b/drivers/gpu/drm/panthor/Makefile
@@ -14,5 +14,6 @@ panthor-y := \
 	panthor_sched.o
 
 obj-$(CONFIG_DRM_PANTHOR) += panthor.o
+obj-$(CONFIG_DRM_PANTHOR_SYSTEM) += system/
 
 CFLAGS_panthor_gpu.o := -I$(src)
diff --git a/drivers/gpu/drm/panthor/system/Makefile b/drivers/gpu/drm/panthor/system/Makefile
new file mode 100644
index 0000000000000..018b569655b67
--- /dev/null
+++ b/drivers/gpu/drm/panthor/system/Makefile
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0 OR MIT
+# Copyright 2026 ARM Limited. All rights reserved.
+
+obj-$(CONFIG_DRM_PANTHOR_SYSTEM) += panthor_system.o
+
+panthor_system-y := \
+	panthor_system_drv.o
+
+INCLUDES = \
+	-I$(src)/..
+
+ccflags-y += $(INCLUDES)
+subdir-ccflags-y += $(INCLUDES)
diff --git a/drivers/gpu/drm/panthor/system/panthor_system_drv.c b/drivers/gpu/drm/panthor/system/panthor_system_drv.c
new file mode 100644
index 0000000000000..5810a4e09147a
--- /dev/null
+++ b/drivers/gpu/drm/panthor/system/panthor_system_drv.c
@@ -0,0 +1,406 @@
+// SPDX-License-Identifier: GPL-2.0 or MIT
+/* Copyright 2026 ARM Limited. All rights reserved. */
+
+#include <linux/clk.h>
+#include <linux/iopoll.h>
+#include <linux/module.h>
+#include <linux/of_address.h>
+#include <linux/of_device.h>
+#include <linux/of_platform.h>
+#include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
+#include <linux/regulator/consumer.h>
+#include <linux/types.h>
+
+#include "panthor_device_io.h"
+
+#define AM_SYS_IRQ_RAWSTAT			0x40
+#define AM_SYS_IRQ_CLEAR			0x4C
+#define AM_SYS_IRQ_MASK				0x58
+#define AM_SYS_IRQ_STATUS			0x70
+#define   AM_SYS_IRQ_RESET_COMPLETED		BIT(1)
+#define   AM_SYS_IRQ_INVALID_COMMAND		BIT(2)
+#define   AM_SYS_IRQ_INVALID_ACCESS_MASK	GENMASK(31, 16)
+#define   AM_SYS_IRQ_INVALID_ACCESS(x)		FIELD_GET(AM_SYS_IRQ_INVALID_ACCESS_MASK, x)
+
+#define AM_SYS_STATUS				0xC0
+#define AM_SYS_COMMAND				0xC4
+#define   AM_SYS_CMD_INDEX(x)			FIELD_PREP(GENMASK(11, 8), x)
+#define   AM_SYS_CMD_SOFT_RESET			0x10
+#define   AM_SYS_CMD_HARD_RESET			0x11
+#define   AM_SYS_CMD_AW_RESET			0x12
+
+#define AM_SYS_AMBA_ENABLE			0x300
+#define   AMBA_COHERENCY_PROTOCOL_MASK		GENMASK(4, 0)
+#define   AMBA_COHERENCY_PROTOCOL_SET(regp, x)	FIELD_MODIFY(AMBA_COHERENCY_PROTOCOL_MASK, regp, x)
+#define   AMBA_COHERENCY_PROTOCOL_GET(x)	FIELD_GET(AMBA_COHERENCY_PROTOCOL_MASK, x)
+#define     AMBA_COHERENCY_ACE_LITE		0
+#define     AMBA_COHERENCY_NONE			31
+
+#define AM_SYS_RESET_SLEEP_US			10
+#define AM_RESET_TIMEOUT_US			(20 * USEC_PER_MSEC)
+
+/**
+ * struct panthor_system - System device
+ */
+struct panthor_system {
+	/** @dev: Device pointer */
+	struct device *dev;
+
+	/** @iomem: CPU mapping of the AM_SYSTEM IOMEM region */
+	void __iomem *iomem;
+
+	/** @regulator: Pointer to device regulator */
+	struct regulator *regulator;
+
+	/** @clk: Pointer to device clk */
+	struct clk *clk;
+
+	/** @coherency_protocol: Coherency protocol. Default is AMBA_COHERENCY_NONE */
+	u8 coherency_protocol;
+
+	/** @probed: flag to indicate probe is completed */
+	atomic_t probed;
+};
+
+static int panthor_system_regulator_init(struct panthor_system *sdev)
+{
+	struct regulator *regulator = NULL;
+	int ret;
+
+	regulator = devm_regulator_get_optional(sdev->dev, "gpu");
+	if (IS_ERR(regulator)) {
+		ret = PTR_ERR(regulator);
+
+		/* Regulator not found. Exit */
+		if (ret == -ENODEV)
+			return 0;
+
+		return dev_err_probe(sdev->dev, ret, "Failed to get gpu-supply");
+	}
+
+	sdev->regulator = regulator;
+
+	return 0;
+}
+
+static int panthor_system_regulator_resume(struct panthor_system *sdev)
+{
+	int ret;
+
+	if (!sdev->regulator)
+		return 0;
+
+	ret = regulator_enable(sdev->regulator);
+	if (ret) {
+		dev_err(sdev->dev, "Failed to enable regulator");
+		return ret;
+	}
+
+	return 0;
+}
+
+static int panthor_system_regulator_suspend(struct panthor_system *sdev)
+{
+	int ret;
+
+	if (!sdev->regulator)
+		return 0;
+
+	ret = regulator_disable(sdev->regulator);
+	if (ret) {
+		dev_err(sdev->dev, "Failed to disable regulator");
+		return ret;
+	}
+
+	return 0;
+}
+
+static int panthor_system_clk_init(struct panthor_system *sdev)
+{
+	struct clk *clk = NULL;
+
+	clk = devm_clk_get(sdev->dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(sdev->dev, PTR_ERR(clk),
+				     "Failed to get clk");
+
+	sdev->clk = clk;
+
+	return 0;
+}
+
+static int panthor_system_clk_resume(struct panthor_system *sdev)
+{
+	int ret;
+
+	ret = clk_prepare_enable(sdev->clk);
+	if (ret) {
+		dev_err(sdev->dev, "Failed to enable clk: %d", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static void panthor_system_clk_suspend(struct panthor_system *sdev)
+{
+	clk_disable_unprepare(sdev->clk);
+}
+
+static int __panthor_system_reset(struct panthor_system *sdev, u32 cmd)
+{
+	u64 val;
+
+	/* Clear stale RESET_COMPLETED IRQs before issuing reset */
+	gpu_write64(sdev->iomem, AM_SYS_IRQ_CLEAR, AM_SYS_IRQ_RESET_COMPLETED);
+
+	gpu_write(sdev->iomem, AM_SYS_COMMAND, cmd);
+
+	return read_poll_timeout(gpu_read64, val,
+				 (val & AM_SYS_IRQ_RESET_COMPLETED),
+				 AM_SYS_RESET_SLEEP_US, AM_RESET_TIMEOUT_US, false,
+				 sdev->iomem, AM_SYS_IRQ_RAWSTAT);
+}
+
+static int panthor_system_reset(struct panthor_system *sdev)
+{
+	int ret;
+
+	ret = __panthor_system_reset(sdev, AM_SYS_CMD_SOFT_RESET);
+	if (ret) {
+		dev_err(sdev->dev, "SOFT_RESET failed, attempting HARD_RESET");
+
+		ret = __panthor_system_reset(sdev, AM_SYS_CMD_HARD_RESET);
+		if (ret) {
+			dev_err(sdev->dev, "HARD_RESET failed");
+			return -EIO;
+		}
+	}
+
+	gpu_write64(sdev->iomem, AM_SYS_IRQ_CLEAR, AM_SYS_IRQ_RESET_COMPLETED);
+
+	return 0;
+}
+
+static void panthor_system_coherency_init(struct panthor_system *sdev)
+{
+	sdev->coherency_protocol = AMBA_COHERENCY_NONE;
+
+	if (of_dma_is_coherent(sdev->dev->of_node))
+		sdev->coherency_protocol = AMBA_COHERENCY_ACE_LITE;
+}
+
+static int panthor_system_coherency_set(struct panthor_system *sdev)
+{
+	u32 reg_val = gpu_read(sdev->iomem, AM_SYS_AMBA_ENABLE);
+	u32 new_val;
+
+	AMBA_COHERENCY_PROTOCOL_SET(&reg_val, sdev->coherency_protocol);
+
+	gpu_write(sdev->iomem, AM_SYS_AMBA_ENABLE, reg_val);
+
+	/* read-back to check if value is accepted */
+	new_val = gpu_read(sdev->iomem, AM_SYS_AMBA_ENABLE);
+	if (AMBA_COHERENCY_PROTOCOL_GET(new_val) != sdev->coherency_protocol) {
+		dev_err(sdev->dev,
+			"Coherency protocol (%u) not supported by device (%u)",
+			sdev->coherency_protocol,
+			(u8)AMBA_COHERENCY_PROTOCOL_GET(new_val));
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int panthor_system_suspend(struct device *dev)
+{
+	struct panthor_system *sdev = dev_get_drvdata(dev);
+	int ret, clk_ret;
+
+	panthor_system_clk_suspend(sdev);
+
+	ret = panthor_system_regulator_suspend(sdev);
+	if (ret)
+		goto err;
+
+	return 0;
+
+err:
+	clk_ret = panthor_system_clk_resume(sdev);
+	if (clk_ret)
+		return clk_ret;
+
+	return ret;
+}
+
+static int panthor_system_resume(struct device *dev)
+{
+	struct panthor_system *sdev = dev_get_drvdata(dev);
+	int ret;
+
+	ret = panthor_system_regulator_resume(sdev);
+	if (ret)
+		return ret;
+
+	ret = panthor_system_clk_resume(sdev);
+	if (ret)
+		goto err_regulator_suspend;
+
+	if (atomic_read(&sdev->probed)) {
+		ret = panthor_system_coherency_set(sdev);
+		if (ret)
+			goto err_clk_suspend;
+	}
+
+	return 0;
+
+err_clk_suspend:
+	panthor_system_clk_suspend(sdev);
+
+err_regulator_suspend:
+	panthor_system_regulator_suspend(sdev);
+
+	return ret;
+}
+
+static void panthor_system_fini(struct device *dev)
+{
+	int ret;
+
+	pm_runtime_disable(dev);
+
+	if (!pm_runtime_status_suspended(dev)) {
+		ret = panthor_system_suspend(dev);
+		if (ret) {
+			dev_warn(dev, "Failed to power off during teardown: %d\n", ret);
+			return;
+		}
+	}
+
+	pm_runtime_set_suspended(dev);
+}
+
+static int panthor_system_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct panthor_system *sdev;
+	void __iomem *iomem;
+	int ret;
+
+	sdev = devm_kzalloc(dev, sizeof(*sdev), GFP_KERNEL);
+	if (!sdev)
+		return -ENOMEM;
+
+	iomem = devm_platform_ioremap_resource_byname(pdev, "system");
+	if (IS_ERR(iomem)) {
+		return dev_err_probe(dev, PTR_ERR(iomem), "Failed to ioremap \"system\"");
+	}
+
+	sdev->dev = dev;
+	sdev->iomem = iomem;
+	atomic_set(&sdev->probed, 0);
+
+	ret = panthor_system_regulator_init(sdev);
+	if (ret)
+		return ret;
+
+	ret = panthor_system_clk_init(sdev);
+	if (ret)
+		return ret;
+
+	dev_set_drvdata(dev, sdev);
+
+	panthor_system_coherency_init(sdev);
+
+	pm_runtime_enable(dev);
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret) {
+		dev_err_probe(dev, ret, "Failed to resume device");
+		goto err_rpm_disable;
+	}
+
+	if (!IS_ENABLED(CONFIG_PM)) {
+		ret = panthor_system_resume(dev);
+		if (ret) {
+			dev_err_probe(dev, ret, "Failed to resume device");
+			goto err_rpm_disable;
+		}
+	}
+
+	ret = panthor_system_reset(sdev);
+	if (ret) {
+		dev_err(dev, "Failed to reset GPU");
+		goto err_rpm_put;
+	}
+
+	ret = panthor_system_coherency_set(sdev);
+	if (ret)
+		goto err_rpm_put;
+
+	/* Probe any child devices */
+	ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
+	if (ret)
+		goto err_depopulate;
+
+	atomic_set(&sdev->probed, 1);
+
+	pm_runtime_put_sync_suspend(dev);
+
+	return 0;
+
+err_depopulate:
+	of_platform_depopulate(dev);
+err_rpm_put:
+	panthor_system_fini(dev);
+	pm_runtime_put_noidle(dev);
+	return ret;
+
+err_rpm_disable:
+	pm_runtime_disable(dev);
+	return ret;
+}
+
+static void panthor_system_remove(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		dev_warn(dev, "failed to resume during remove: %d", ret);
+
+	of_platform_depopulate(dev);
+	panthor_system_fini(dev);
+
+	if (ret >= 0)
+		pm_runtime_put_noidle(dev);
+}
+
+static DEFINE_RUNTIME_DEV_PM_OPS(panthor_system_pm_ops,
+				 panthor_system_suspend,
+				 panthor_system_resume,
+				 NULL);
+
+static const struct of_device_id panthor_system_dt_match[] = {
+	{ .compatible = "arm,mali-gen5-am-system" },
+	{}
+};
+MODULE_DEVICE_TABLE(of, panthor_system_dt_match);
+
+static struct platform_driver panthor_system_driver = {
+	.probe = panthor_system_probe,
+	.remove = panthor_system_remove,
+	.driver = {
+		.name = "panthor_system",
+		.pm = pm_ptr(&panthor_system_pm_ops),
+		.of_match_table = panthor_system_dt_match,
+	},
+};
+
+module_platform_driver(panthor_system_driver);
+
+MODULE_AUTHOR("ARM Ltd.");
+MODULE_DESCRIPTION("GPU system driver for AM GPUs");
+MODULE_LICENSE("Dual MIT/GPL");
-- 
2.43.0

