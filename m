Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1D8606A687
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ZkqP0mZx;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ZkqP0mZx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8099C112441;
	Wed,  9 Dec 2026 16:17:08 +0000 (UTC)
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazon11010062.outbound.protection.outlook.com [52.101.84.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B384112418
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:16:57 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=bPTRBQGnh5Mzb43Chd08vBuvnzH7Tk/dLzbYQ1AcJAbJKbA8En/faJdqWcVxHXx/uLjXNtg53LZ8gpdxNW3OQIwVMVUVCqNtYOPt5qgIrrv3b3spM8v8wBCSzSk7ZUAzRiu1ff+CB3qK8ey67UB8LtQHe0gJuaD/xiC+B7gA3PlZom+S0X96QrhiI7RMIHwXp8fCIfOrMaYwzi1QuvhO29q7bZjqdeebGEQf+7JQG3v64YdnDfdX9I6/KyOCPiE4ffVpAVJK4aOulaHrhFjaY7VbiQRhbimyaST8ChxTE0G1m7iGzMTGxHNRWNcz5yrf2xdKIM23F36Riy87lV1p0w==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zFc3shLk28Z1PEq1wBzM4nQKFfcSFN3pWONyanmNTQA=;
 b=wEqnlJWW+mEgNfc2m4ObsaS/QO12mg+TIb+96hMG+pKlENjKVMNae7b0lEG8YX8hzeTCZgC65jKpT7aNmBxy/+z3R9iTSGGa/O+/tUqTYNOx8aNRdvsxcz5WhzcC5GHyA+WMMJGADjIB4x4fa9ahNdkcVKwXzkq6jTYzoiQO9KGTN7cI4RfaX8CoHVGPoUlOmtKXHF5X4pa8JvlQ898lxjQ8kptJvR6+tqseh3Q2MRG8d8JrO41vD2NzhtH7hn6fpcxgv298U2Ukn8RjrjFgNyNplhWkTBiovUo/sNx+v9WN0Mdz8w0FmI9gtLVuiNv2gXeYnmqAixLxOEXJs7dgTg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zFc3shLk28Z1PEq1wBzM4nQKFfcSFN3pWONyanmNTQA=;
 b=ZkqP0mZxmRTFv322KAkFCqnRf+9LzHEjfYvFYJkh/vf67jgyzdDUyUHwziR52wMkX0G9vba0ndRze8CiLe8ltUMy+fZlKa4mTNtH+2f3bAzRP7XwygZzIByl4GKJ2a+cTkVexnlfDySpymCAgr5OCnQLXFKHVfkulCYli4ThX/A=
Received: from DUZPR01CA0312.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4ba::8) by DU0PR08MB7994.eurprd08.prod.outlook.com
 (2603:10a6:10:3e1::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:16:47 +0000
Received: from DB3PEPF0000885B.eurprd02.prod.outlook.com
 (2603:10a6:10:4ba:cafe::8f) by DUZPR01CA0312.outlook.office365.com
 (2603:10a6:10:4ba::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:16:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB3PEPF0000885B.mail.protection.outlook.com (10.167.242.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 16:16:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OaseunFXktS0VuZu+CY9xTa6pTXC1x9rvG35W7/aYs/WG8P0aRCk4YA9Z/pvJattnvYUiwNrwNcGuCYEjRKAIKfOSWVuwlepvdMqL8Jin2j8p3J9gRmxehiby0JFdfug0R5Z1SI5kvzv1DzeblVuwFPJCuRqIfduD5WOmCVDApbaThxhg4gZz3OvZs98jiCbJ2Rm1d453voumyRloCvQem99Y56mA5Z9RN/MYyCH3EUMsLoX4GR95ATFLGbFxr6cvXVJh1grBcuwpEwxSJnLHosFo9UZnH5ZZ8taSFjVtf273V7RD5qeVQ3/6yX+2Pm0eKodu62QUs1sJJNvCUiKIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zFc3shLk28Z1PEq1wBzM4nQKFfcSFN3pWONyanmNTQA=;
 b=qafim6wuUTtYMlPHUV9AsT1KOzyMS4Yyla7bfTXfm/Ga8rnhq8fZgrs1ld0PVsZTgGayttFp7fHLmP3JZXnBQlUtUz78MJNQQTAUpDku0OLuMeqWroaC0tXTGuRygVc2RIQT9P2tIYGiwrREjVNLX2UwDVltOu3nLjFsPCu/CzefvVwh8X+zmsRISazwOc15UbufOd+EJFI5tR8xheXVk3NTAM7H1b4a8euKeDXNagZzh1jM6/amZ5Kx1rjgtnm4mjnkEztezK3Q4WOKpNfxkcINfw7+0UKFzHJaf/EgVrBUdArJCt/Cdur6e1jv1AHKK6Zu6w3gQKR023B7+hA7Kw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zFc3shLk28Z1PEq1wBzM4nQKFfcSFN3pWONyanmNTQA=;
 b=ZkqP0mZxmRTFv322KAkFCqnRf+9LzHEjfYvFYJkh/vf67jgyzdDUyUHwziR52wMkX0G9vba0ndRze8CiLe8ltUMy+fZlKa4mTNtH+2f3bAzRP7XwygZzIByl4GKJ2a+cTkVexnlfDySpymCAgr5OCnQLXFKHVfkulCYli4ThX/A=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16) by VE1PR08MB5727.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 16:16:13 +0000
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2]) by MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:16:13 +0000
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
Subject: [PATCH v3 08/17] drm/panthor: Add AW assignment tracking
Date: Wed,  9 Dec 2026 16:15:00 +0000
Message-ID: <20261209161518.3540772-9-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161518.3540772-1-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P265CA0161.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c7::8) To MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MIWPR08MB568805:EE_|VE1PR08MB5727:EE_|DB3PEPF0000885B:EE_|DU0PR08MB7994:EE_
client-request-id: fb0e3cfd-5c36-4503-9a7b-04acd606678b
request-id: 37d0aeae-3302-49c1-a423-08df560fbe75
X-MS-Office365-Filtering-Correlation-Id: f7dc7884-d76b-4398-4fbd-08df560fd2d0
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|11063799006|56012099006|6133799003|261009223027099003|3023799007|18002099003|22082099003|261021123027099003|10067099003|261022075727099003|261022105027099003|261102123227099003|261021121427099003|261022113327099003|261026140227099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info-Original: NIvofYOO6oamG07Nq31ig/8363/PWPMjNTw+25vxblGcT5vgKXXsEpRjKUCuvBqwjQmN6/uVrH9AhQenJrHXgffO/XMQFNNxHlIgb+eIeitGDUNbLh5oO8gBOZFqfmNUYPT3tOOVk6ZK14Z2FPE3D8uJO0Q++vEDmqTUjioO8R9q5n1WTmCs5GrIf8xOgZUkXtEQs5orin7FDA25ZIjQm8nubcyMN/KFdP0MtaaWCjROLcllETNuURzOJxxronbKX5Op4GFvLDceZfI1IKcx71/PM88AbQVxRiIFf+E6s8tNfGCo62IRzC5G6Gnm+M8MvGzFiongbDq6KUX76Dm7tvUh5K4RTxkWvqzGBVbeHSknv/7ocw+G2ViNZqj1jdDpOp2ndZXkXsFPGXxtqKQdhdciONrO/7Bs4PiNU2gKkUI1bk/6PEoqa0WAo+ar02DKgml97I2sjFgJ6sD0GER622NLe05EW8/LiDzaUbja9723mbU4XYkVrLjQ7KiWdk9tPHE3QA7oqOYjLty3qe3e/9S59t2/0GGojbre1GloaEQXHnzJYB96LcEkvLz3NP0iGdtDj5vEJw4kd0jAUOv8utm0PT3Drf4IPYevfP/lkh/NqzRMrcfl5aIOsQBff/Gx1/uQO1Jb2zRAkLR3zayfRZJQph62WZ6qUVR1R9568sc=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(56012099006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261021123027099003)(10067099003)(261022075727099003)(261022105027099003)(261102123227099003)(261021121427099003)(261022113327099003)(261026140227099003)(261026121527099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: juiPuWhtDHQ6ZMvRm6tEud5NdDaSSibzzmysQriyzYfDUWk6JfmcKnFWh9C2cgZovVTe+5p5QBNtYxzzUORLRo6yXSLtLd2B4jIP7Lig+LjKdvxJmB+ofG7s+7MoLlNX17E+HkyrEO/Er06ojZgHHWFm8JH0NPrfRaFXrd7nuKhcZTdr+R3jV4HGPaX0jm4HzJFJPuiH/s3vMddGleRtHGErhj/UBfdIRxulB9hmEGlx1FB9B3qEMY5BcjhGcd1uWxEfHBEZJMVERvvT8D5oklGGPIRTjD6EeT/NNJJJ1MPrhKwJipa0GP1HmiW8ZaEjJUpSiPo9kx5i8vUayTXhhg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR08MB5727
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB3PEPF0000885B.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 37d0aeae-3302-49c1-a423-08df560fbe75
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|14060799003|82310400026|1800799024|36860700016|376014|35042699022|11063799006|18002099003|56012099006|6133799003|3023799007|22082099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|261026140227099003|261021123027099003|10067099003|261021121427099003|261102123227099003|261009223027099003|261022113327099003;
X-Microsoft-Antispam-Message-Info: J54cnu9j8RN9fHrdiFefg8tKK0qTCaCCbvtmvxtMifPd5QINOU4/sWQHR/wTs6SPiah0zG+KJeMkFUdMCn6G7tXPBJg1hWnk9Dl6khYSiWQroN4vf8ynWuYYtjb1WE2DQ7Zvq/gSQeGNtsOX1H/EQOPw6+DtbcPbKbW6p/LdMKChm2AzYnTblP9wbgJkh7r6MGxHYw5RJpazmhbCpZRx303s0Ztuqywth0jGaP/KIHogSsK4I+qZG8p2mwz4HomJKU0ci5m2bQkEf8lIakgZ6drEuEZHaiYoHkwxcgXlgM/7ocBlQLNhs/ci0PnIwmOiT2f+0vRZXnKKGSHS7PdcQ8caJ5DDvbTgyv1zHL6lcdrxVw/kRm9UIwEiQHkiBMp5YpkRGTt8JMeKWN43QmY4p9gMAkDZ8I2T4aK7SHM2CHuk0CCqLImDkIYAeKSxHGIBMvJVJ1lh6SCxVWGAoVlCyAZ9gGAiQ78+alOdGDc0+LA5zFGlnc49zUkErRmjyXNMZzbiJvy657mzzYS0GDoPbub+siVLrZkxWkYF44MZWQT9VtIkV/NWh4AdPQtFUytPprRfziuTvOdmRElIXX0jxh4oeAWfnW9Ic+7HNrjbmvEIFNlApQHANGtWD75ZE27AWuDe0Wa42EvdAwVVMLG98fJPyDNljADdx9/GYp1cIhWwlyC514RiEm4BqOn25IqlDwPV6eyidHcrFCbTVs6ILg==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(14060799003)(82310400026)(1800799024)(36860700016)(376014)(35042699022)(11063799006)(18002099003)(56012099006)(6133799003)(3023799007)(22082099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021123027099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022113327099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: DZ/aboFLmZmql3yenUPkwV9Y1+6GiaZS+Zxj+i5j0AxVNJGoLFl8Hkk8CuNbSxjcAIS5MIHCz0EeO6obj3M8kdMRe1MAlAm73KRXN/nDsYQ7Vhix5W3Q9Ru94leJo0nip7biWGpqJm/0vWelZMDnlk8naf41dmdpp8mwn4/GDeKu0hkh8V0rzU8SbsqVZTmVUjhWUsqizZNccZGR6qb6bYsJKgxzxFoVyGz98suL3dxzh3+uxpstBjbrnVYQO0B8xCNtq/bgyLMDgAvrt2cggfoAgBtHDZzpA6F1JcyU8ZKyf1cNx7IazGwYH9Q1+TucqCNAwW9GYcT5CPu50yqwMwypyehqKXTg2hJXx/y9p3Uu1SPQPOElG0BEsmlgGEuFCQagD/5pP+VdfsTrA2KZ25lZJ4XJi3EOgKQrESloQ3ZVzy24/kI8ErEwNKlA19t6
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:16:47.0135 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f7dc7884-d76b-4398-4fbd-08df560fd2d0
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB3PEPF0000885B.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB7994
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

Track the scheduler assigned to each access window. Parse
arm,partition-assignments as pairs of an assignment node phandle and a
global partition-control ID. Read arm,access-window-mask from each
referenced node to initialize the mapping.

Use the AW mapping to route request, idle and stopped events to the
assigned scheduler. Use the scheduler ID to select the partition for
grant, stop and close commands.

Record requests from unassigned access windows and forward them after
assignment. Keep schedulers disabled while they have no assigned access
windows. On non-partitioning GPUs, assign all AWs to PC0 if its
access-window mask is absent or zero.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
v3:
- Read arm,access-window-mask from the configuration node referenced by
  each <phandle partition-control-id> entry in
  arm,partition-assignments.
- Fail probe on duplicate or out-of-range partition-control IDs and on
  errors reading a supplied access-window mask. An omitted mask remains
  valid.
v2:
- Assign AWs to pc0 by default if no arm,access-window-mask is 0 or not
  set.
- Introduce assignment_lock to protect assignments allowing serialized
  lookup without the need for READ_ONCE or WRITE_ONCE.
- Add pending_aw_request_mask to track and replay pending requests
  arriving before AW assignments are initialized.

 .../panthor/arbitration/panthor_arbitration.h |  23 ++
 .../arbitration/panthor_arbitration_drv.c     | 259 +++++++++++++++++-
 .../arbitration/panthor_arbitration_sched.c   |   2 +
 .../arbitration/panthor_arbitration_sched.h   |   3 +
 4 files changed, 275 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
index 1350a5982a93b..9a6c251d962de 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
@@ -4,9 +4,11 @@
 #ifndef __PANTHOR_ARBITRATION_H__
 #define __PANTHOR_ARBITRATION_H__
 
+#include <linux/bits.h>
 #include <linux/ioport.h>
 #include <linux/fwnode.h>
 #include <linux/types.h>
+#include <linux/spinlock.h>
 
 struct device;
 struct panthor_arbitration_sched;
@@ -16,6 +18,12 @@ struct panthor_resource_group;
 #define AM_ARB_MAX_PC_COUNT			1
 #define AM_ARB_MAX_RG_COUNT			1
 #define AM_ARB_MAX_AW_COUNT			16
+#define AM_ARB_MAX_AW_MASK			GENMASK(AM_ARB_MAX_AW_COUNT - 1, 0)
+
+struct panthor_arbitration_dt_info {
+	/** @default_aw_masks: Default per-partition AW assignments */
+	u32 default_aw_masks[AM_ARB_MAX_PC_COUNT];
+};
 
 /**
  * struct panthor_arbitration - Arbitration device
@@ -32,6 +40,21 @@ struct panthor_arbitration {
 
 	/** @sched: Pointer to scheduler data. 1 sched per partition */
 	struct panthor_arbitration_sched *sched[AM_ARB_MAX_PC_COUNT];
+
+	/** @dt_info: Properties parsed from the device tree */
+	struct panthor_arbitration_dt_info dt_info;
+
+	/** @assignment_lock: Protects assignments */
+	spinlock_t assignment_lock;
+
+	/** @aw_sched_map: Tracks assignment of AW to sched instance */
+	s8 aw_sched_map[AM_ARB_MAX_AW_COUNT];
+
+	/**
+	 * @pending_aw_request_mask: Bitmap of unassigned AWs with pending
+	 * requests
+	 */
+	DECLARE_BITMAP(pending_aw_request_mask, AM_ARB_MAX_AW_COUNT);
 };
 
 /* AW to Arbiter events */
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
index 48016d0d88557..737dad522503b 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
@@ -1,11 +1,13 @@
 // SPDX-License-Identifier: GPL-2.0 or MIT
 /* Copyright 2026 ARM Limited. All rights reserved. */
 
+#include <linux/bits.h>
 #include <linux/module.h>
 #include <linux/of_device.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <linux/types.h>
 #include <linux/of_address.h>
 #include <linux/of.h>
@@ -17,6 +19,29 @@
 
 #define PANTHOR_PM_AUTOSUSPEND_DELAY_MS 100
 
+#define DT_ASSIGNMENTS				"arm,partition-assignments"
+#define DT_ASSIGNED_AW				"arm,access-window-mask"
+
+static int to_assigned_sched_idx(struct panthor_arbitration *adev, u8 aw_id)
+{
+	int idx = -1;
+
+	lockdep_assert_held(&adev->assignment_lock);
+
+	if (aw_id >= AM_ARB_MAX_AW_COUNT) {
+		dev_err(adev->dev, "Invalid AW ID (%u)", aw_id);
+		return -EINVAL;
+	}
+
+	idx = adev->aw_sched_map[aw_id];
+	if (idx < 0 || idx >= AM_ARB_MAX_PC_COUNT || !adev->sched[idx]) {
+		dev_warn_ratelimited(adev->dev, "AW%u not assigned to any sched", aw_id);
+		return -ENOENT;
+	}
+
+	return idx;
+};
+
 static int panthor_arbitration_runtime_suspend(struct device *dev)
 {
 	struct panthor_arbitration *adev = dev_get_drvdata(dev);
@@ -57,42 +82,240 @@ static int panthor_arbitration_runtime_resume(struct device *dev)
 	return 0;
 }
 
+static u32 arbitration_get_sched_aw_mask(struct panthor_arbitration *adev,
+					 u8 sched_id)
+{
+	u32 aw_mask = 0;
+
+	lockdep_assert_held(&adev->assignment_lock);
+
+	for (int i = 0; i < AM_ARB_MAX_AW_COUNT; i++) {
+		if (adev->aw_sched_map[i] == sched_id)
+			aw_mask |= BIT(i);
+	}
+
+	return aw_mask;
+}
+
+static int arbitration_dt_parse_assigned_aw(struct panthor_arbitration *adev)
+{
+	struct panthor_arbitration_dt_info *dt_info = &adev->dt_info;
+	struct device *dev = adev->dev;
+	u32 seen_mask = 0;
+	u8 seen_partitions = 0;
+	int ret;
+
+	if (!device_property_present(adev->dev, DT_ASSIGNMENTS))
+		return 0;
+
+	for (int i = 0; ; i++) {
+		struct fwnode_handle *config __free(fwnode_handle) = NULL;
+		struct fwnode_reference_args ref;
+		u32 pc_id;
+
+		ret = fwnode_property_get_reference_args(dev_fwnode(adev->dev),
+							 DT_ASSIGNMENTS, NULL,
+							 1, i, &ref);
+
+		if (ret == -ENOENT) {
+			if (i == 0)
+				return dev_err_probe(
+					dev, -EINVAL,
+					"%s requires at least one valid entry",
+					DT_ASSIGNMENTS);
+
+			/* Dense list. If we hit -ENOENT, we assume end of list */
+			break;
+		}
+
+		if (ret)
+			return ret;
+
+		config = ref.fwnode;
+
+		if (!config || ref.nargs != 1)
+			return dev_err_probe(dev, -EINVAL, "Malformed %s",
+					     DT_ASSIGNMENTS);
+
+		pc_id = ref.args[0];
+		if (pc_id >= AM_ARB_MAX_PC_COUNT)
+			return dev_err_probe(dev, -ERANGE,
+					     "partition %u >= %u not supported",
+					     pc_id, AM_ARB_MAX_PC_COUNT);
+
+		if (BIT(pc_id) & seen_partitions)
+			return dev_err_probe(dev, -EINVAL,
+					     "partition %u already present",
+					     pc_id);
+
+		seen_partitions |= BIT(pc_id);
+
+		if (!fwnode_property_present(ref.fwnode, DT_ASSIGNED_AW))
+			continue;
+
+		ret = fwnode_property_read_u32(ref.fwnode, DT_ASSIGNED_AW,
+					       &dt_info->default_aw_masks[pc_id]);
+		if (ret)
+			return dev_err_probe(dev, ret, "Malformed %s",
+					     DT_ASSIGNED_AW);
+	}
+
+	for (int i = 0; i < AM_ARB_MAX_PC_COUNT; i++) {
+		u32 aw_mask = dt_info->default_aw_masks[i];
+
+		if (aw_mask & ~GENMASK(AM_ARB_MAX_AW_COUNT - 1, 0))
+			return dev_err_probe(dev, -EINVAL, "%s[%d] entry exceeds max AW count",
+					     DT_ASSIGNED_AW, i);
+
+		if (aw_mask & seen_mask)
+			return dev_err_probe(dev, -EINVAL, "%s entries overlap",
+					     DT_ASSIGNED_AW);
+
+		seen_mask |= aw_mask;
+	}
+
+	return 0;
+}
+
+static int arbitration_dt_parse_properties(struct panthor_arbitration *adev)
+{
+	return arbitration_dt_parse_assigned_aw(adev);
+}
+
+static int arbitration_sched_try_start(struct panthor_arbitration *adev, u8 sched_id)
+{
+	struct panthor_arbitration_sched *sched;
+	u32 aw_mask;
+
+	if (!adev->sched[sched_id])
+		return -EINVAL;
+
+	sched = adev->sched[sched_id];
+
+	scoped_guard(spinlock_irqsave, &adev->assignment_lock)
+		aw_mask = arbitration_get_sched_aw_mask(adev, sched_id);
+
+	if (aw_mask)
+		panthor_arbitration_sched_disable_clear(sched, ARB_SCHED_DISABLE_RESOURCE);
+	else
+		panthor_arbitration_sched_disable_set(sched, ARB_SCHED_DISABLE_RESOURCE);
+
+	return panthor_arbitration_sched_start(sched);
+}
+
+static void arbitration_retry_pending_requests(struct panthor_arbitration *adev, u32 mask)
+{
+	unsigned long aw_mask = mask;
+	u8 aw_id;
+
+	for_each_set_bit(aw_id, &aw_mask, AM_ARB_MAX_AW_COUNT) {
+		int ret;
+
+		if (!test_and_clear_bit(aw_id, adev->pending_aw_request_mask))
+			continue;
+
+		ret = panthor_arbitration_on_request(adev, aw_id);
+		if (ret && ret != -EEXIST)
+			set_bit(aw_id, adev->pending_aw_request_mask);
+	}
+}
+
+static int arbitration_resource_init(struct panthor_arbitration *adev)
+{
+	struct panthor_arbitration_dt_info *dt_info = &adev->dt_info;
+
+	/*
+	 * If arm,access-window-mask is not defined or set to 0, assign AWs to
+	 * PC0 by default.
+	 */
+	if (!dt_info->default_aw_masks[0])
+		dt_info->default_aw_masks[0] = AM_ARB_MAX_AW_MASK;
+
+	for (int i = 0; i < AM_ARB_MAX_PC_COUNT; i++) {
+		unsigned long pc_aw_mask = dt_info->default_aw_masks[i];
+		u8 aw_id;
+		int ret;
+
+		if (!adev->pc[i] || !adev->sched[i])
+			continue;
+
+		scoped_guard(spinlock_irqsave, &adev->assignment_lock) {
+			for_each_set_bit(aw_id, &pc_aw_mask, AM_ARB_MAX_AW_COUNT)
+				adev->aw_sched_map[aw_id] = i;
+		}
+
+		ret = arbitration_sched_try_start(adev, i);
+		if (ret)
+			return ret;
+	}
+
+	arbitration_retry_pending_requests(adev, AM_ARB_MAX_AW_MASK);
+
+	return 0;
+}
+
 /* AW to Arbiter events */
 int panthor_arbitration_on_request(struct panthor_arbitration *adev, u8 aw_id)
 {
-	/* TODO: AW to PC assignment */
-	return panthor_arbitration_sched_on_request(adev->sched[0], aw_id);
+	int idx;
+
+	guard(spinlock_irqsave)(&adev->assignment_lock);
+
+	idx = to_assigned_sched_idx(adev, aw_id);
+
+	if (idx == -ENOENT) {
+		set_bit(aw_id, adev->pending_aw_request_mask);
+
+		return 0;
+	} else if (idx < 0) {
+		return idx;
+	}
+
+	return panthor_arbitration_sched_on_request(adev->sched[idx], aw_id);
 }
 
 int panthor_arbitration_on_idle(struct panthor_arbitration *adev, u8 aw_id)
 {
-	/* TODO: AW to PC assignment */
-	return panthor_arbitration_sched_on_idle(adev->sched[0], aw_id);
+	int idx;
+
+	guard(spinlock_irqsave)(&adev->assignment_lock);
+
+	idx = to_assigned_sched_idx(adev, aw_id);
+
+	if (idx < 0)
+		return idx;
+
+	return panthor_arbitration_sched_on_idle(adev->sched[idx], aw_id);
 }
 
 int panthor_arbitration_on_stopped(struct panthor_arbitration *adev, u8 aw_id)
 {
-	/* TODO: AW to PC assignment */
-	return panthor_arbitration_sched_on_stopped(adev->sched[0], aw_id);
+	int idx;
+
+	guard(spinlock_irqsave)(&adev->assignment_lock);
+
+	idx = to_assigned_sched_idx(adev, aw_id);
+
+	if (idx < 0)
+		return idx;
+
+	return panthor_arbitration_sched_on_stopped(adev->sched[idx], aw_id);
 }
 
 /* Arbiter to AW events */
 int panthor_arbitration_on_grant(struct panthor_arbitration *adev, u8 sched_id, u8 aw_id)
 {
-	/* TODO: AW to PC assignment */
-	return panthor_partition_control_open_window(adev->pc[0], aw_id);
+	return panthor_partition_control_open_window(adev->pc[sched_id], aw_id);
 }
 
 int panthor_arbitration_on_stop(struct panthor_arbitration *adev, u8 sched_id)
 {
-	/* TODO: AW to PC assignment */
-	return panthor_partition_control_yield_now(adev->pc[0]);
+	return panthor_partition_control_yield_now(adev->pc[sched_id]);
 }
 
 int panthor_arbitration_on_close(struct panthor_arbitration *adev, u8 sched_id)
 {
-	/* TODO: AW to PC assignment */
-	return panthor_partition_control_close_window(adev->pc[0]);
+	return panthor_partition_control_close_window(adev->pc[sched_id]);
 }
 
 static int panthor_arbitration_probe(struct platform_device *pdev)
@@ -110,8 +333,16 @@ static int panthor_arbitration_probe(struct platform_device *pdev)
 
 	adev->dev = dev;
 
+	spin_lock_init(&adev->assignment_lock);
+	for (int i = 0; i < AM_ARB_MAX_AW_COUNT; i++)
+		adev->aw_sched_map[i] = -1;
+
 	dev_set_drvdata(dev, adev);
 
+	ret = arbitration_dt_parse_properties(adev);
+	if (ret)
+		return ret;
+
 	pm_runtime_enable(dev);
 
 	ret = pm_runtime_resume_and_get(dev);
@@ -130,6 +361,10 @@ static int panthor_arbitration_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_term;
 
+	ret = arbitration_resource_init(adev);
+	if (ret)
+		goto err_term;
+
 	ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
 	if (ret)
 		goto err_depopulate;
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c
index 23768739e9ef5..95a7685a5b3d6 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c
@@ -662,6 +662,8 @@ static int arbitration_sched_init(struct panthor_arbitration *adev, int i)
 	INIT_KFIFO(sched->queue);
 	sched->active_aw_id = -1;
 	sched->phase = ARB_SCHED_PHASE_IDLE;
+	/* Scheduler is disabled until its resources are configured */
+	sched->disabled = BIT(ARB_SCHED_DISABLE_RESOURCE);
 
 	hrtimer_setup(&sched->grant_timer.timer,
 		      panthor_arbitration_sched_on_grant_timeout,
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.h b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.h
index 4d0f72838d218..187124ac39a5e 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.h
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.h
@@ -15,6 +15,9 @@ enum panthor_arb_sched_disable_reason {
 
 	/** @ARB_SCHED_DISABLE_TERM: scheduler disabled for termination */
 	ARB_SCHED_DISABLE_TERM,
+
+	/** @ARB_SCHED_DISABLE_RESOURCE: No resource assigned. scheduler disabled. */
+	ARB_SCHED_DISABLE_RESOURCE,
 };
 
 int panthor_arbitration_sched_init(struct panthor_arbitration *adev);
-- 
2.43.0

