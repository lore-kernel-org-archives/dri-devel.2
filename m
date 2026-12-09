Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C197606A334
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=NvrfdMZr;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=NvrfdMZr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3E0910EB34;
	Wed,  9 Dec 2026 16:16:49 +0000 (UTC)
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazon11012040.outbound.protection.outlook.com [52.101.66.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DD8911242E
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:16:37 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=TdBXa57lmVFBA7S49fcEB8NSgQ0HnQxdDxT7Z5XQN/7+yOtk3Tg5piTDdDCpDNSXqshEDMTx5Pe5baob7lX2hfdJ2jU+9/YGeYQ6CPFttUvUhiqGc/gy2t2ZezqC5qo40/TZ4UE3KoNaeD/SoXlVj+76hBhU1M3qaQ4P7SE90ivnIP2vXhvbtrb8lsfFAJ4FfB1xbZrBhScxbWrR6xFUrRllJtiZttZaukDIqnaW4Omz2c3bolqvH6s9u8JsE56XBsFNb/rF2f4O6a0xEXmT4s10sR+ndYZ7qVClg1Gw52Eo250cl/tL9qdx6kzUfeG5StuRlbivZIy8mqhqtBTiCw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bo+OlT5Z6Zi0gN6S/Iso5u/Q3onwUZvyr14jU17OCi4=;
 b=eYiWEjlVB+DI7mR6yWFQLBC2tR4JH8KmzFXB09Na6LSMS8FpZfGe427wpYD0zwC6rWcTys8gjaV/E83jLPqnAPDcpCwP3uTNpMJmPK0bQbkNa+cEIDg/U3qtHnKQoXM7pVWDarvzOb3Wf5OIpeyaR75WR3SfJQWm5tCcz70MS7kzOvV21rGv10rOfe2wOBrpXR39XZmSJtirA5g7Yt1wOFblADoAKudWyiwaGGRL5VNoTUPsMZWI6uQ3Js1jfqRG8ooY7jJSMkOLEZ+yke1TVxyUYKmTWCRSNj5UnsU/Bffs8Cu2UTEGlJag9x71S01uvX4iqjdiLBRPPjTaIAhi2Q==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bo+OlT5Z6Zi0gN6S/Iso5u/Q3onwUZvyr14jU17OCi4=;
 b=NvrfdMZrAk9VjNkjcncnftm+4+TZXVnJeWXq7D3/Uesr3jo1yNwvlpssq6KSF6FbsB5A4LA6dPULoiLCARr+B86DIGEORXnbU1cCFRqJX1JE6gIXMgaKCmihTlXXSSJ7xtb08FMWvg+mdR7ht1SyZvuWb0Oo6SI1ZpdcTpOsLvE=
Received: from MAD0EPF000008EF.ESPP292.PROD.OUTLOOK.COM (2603:10b6:140::31c)
 by PA1PR08MB247993.eurprd08.prod.outlook.com (2603:10a6:102:54f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 16:16:31 +0000
Received: from MAD0EPF000008BA.eurprd04.prod.outlook.com (2603:10b6:140::1a9)
 by MAD0EPF000008EF.outlook.office365.com (2603:10b6:140::31c) with
 Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9
 via Frontend Transport; Wed, 9 Dec 2026 16:16:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MAD0EPF000008BA.mail.protection.outlook.com (10.167.241.169) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Wed, 9 Dec 2026 16:16:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ctd8WOgNbYMbEuOifUQc+AgxkI0WuzdYJnyLPu3ZLQ9mOWwhT6yoL6OaAUNoF/sZfanldXsxC0YtAHt1twqwHMCxoMpwREyqbJusBZ4QlJYt9cp3gnYdOYGNEmcd0ywrCCmvVz4F3VY7Dl8ULKhFDa1t45s/eEi62atcgMwL/WyZWHOlU9Hym/eJFh0XxVcIeK5Tpis1c1whlyhkTezoYVYqov2Jja1ZNkJTSzFKay+13YTXShFGjmP/jv9iL0iC6EJc3tF9vV0C9s7i9Bi56/3HZQ1RZvCzkqVHKg/tYGQPhUCgdY6YyahPvrBEnfMIlyIjK2TlpPGR201GVcngJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bo+OlT5Z6Zi0gN6S/Iso5u/Q3onwUZvyr14jU17OCi4=;
 b=SdQSUven0wjR8f9C4LZwWXhrH/SfsIQWshYIhohbevCg5Et37+FpZhMxjtQbB/IEqgaSBZ+4GAKNX/+KEmcPj/DgDmG9AoGL1bWkxcLM+tbWsh1+p8xWqoqSmU7ERLqYF7KL6ndXSUb1s1ALXs5uS5Hfgdf+Q4T7aeAodxDJJaQvd9JBcRXIuQHPPUxbVoRA1+DM6Lm6JFn5TqQNNsJzby7Bgfgox84aDNVxYdtRRpod3dTpx+yA7waX1atb81cW16TXXaKsAt0e1+qx1Sqj9/t0lJgVRealNBO2BpZnmPKLe8wqrO33gXzoOGbCy4YNG4audWO0uQYAECMtsdF/qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bo+OlT5Z6Zi0gN6S/Iso5u/Q3onwUZvyr14jU17OCi4=;
 b=NvrfdMZrAk9VjNkjcncnftm+4+TZXVnJeWXq7D3/Uesr3jo1yNwvlpssq6KSF6FbsB5A4LA6dPULoiLCARr+B86DIGEORXnbU1cCFRqJX1JE6gIXMgaKCmihTlXXSSJ7xtb08FMWvg+mdR7ht1SyZvuWb0Oo6SI1ZpdcTpOsLvE=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16) by AM8PR08MB5732.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 16:15:56 +0000
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2]) by MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:15:56 +0000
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
Subject: [PATCH v3 05/17] drm/panthor: Add AM_RESOURCE_GROUP support
Date: Wed,  9 Dec 2026 16:14:57 +0000
Message-ID: <20261209161518.3540772-6-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161518.3540772-1-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0147.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:188::8) To MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MIWPR08MB568805:EE_|AM8PR08MB5732:EE_|MAD0EPF000008BA:EE_|PA1PR08MB247993:EE_
client-request-id: cb4ad9e7-525e-49f3-a31c-94fa07b435c2
request-id: 5457b251-4a8f-42fd-6c65-08df560fb497
X-MS-Office365-Filtering-Correlation-Id: a12b55cb-541f-41c3-853a-08df560fc8a6
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|10067099003|261022113327099003|261022075727099003|261009223027099003|261021123027099003|261009221227099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|18002099003|11063799006|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info-Original: LVXRWORCSSPyuWaJAGxdJK4m185ymAe8oW5WI4/Ggb/FW9UrcyZ4SYFQfjEBmOuJTIvxe+u/DzO9s0fHjyZWCPLhbvnjQ2zMQFDSNe9V4IdIFOv1BGSaS3V4CYUQYMTn7Dj+lAzu6UJ2QPHs/SaWrcolLDLSiEVHy/Qenwa3HChOcHAIBCkzF10jwMhOYJ+Uhsr3X025BzsbozH6c+gclvhn0M1lIpLj8pM2sDJHMOZAvefru8qA0Nrel3qjCnItprgxMxq/8Wi8zyC9m5jLjD4Gy2QJLpdY78jsJab60Y/BqiO/5OLUmZYOD/V+r23RW08akZNTszJ9D13GKNtN1pc+C5dXr73ZhtJ/8gdy8M5/m0blIg1ayzw67Wb60hPZv3OAICjN+HNpYuqDxfXXpVMYKtZQ/qdvx3Rq8fBwpbG8pHTemu/e5LHRx51R3OJU6pTOGWFGt9yOgbEyn+jLrxZIoWq0LMC/4zdq01mVVYhN3E85Xyeko3BDLeqj1MMlkUm5CWDEwNKIMLe4b8S2CwE3EOm5CgSwrQHpVADOyR0yy0YurEIMr16pYg+kBbOtyGx4sE39+idMlp9hmWY994xTDn3xzNsbPF8Z//Xkgz/ynVxN+R4bdX1kTgX2Vjdj
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(10067099003)(261022113327099003)(261022075727099003)(261009223027099003)(261021123027099003)(261009221227099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(18002099003)(11063799006)(56012099006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: HopKhlPevHhbKVfEd5koHHl4lc9xiy6iACKNADwLiViyXKcRTWCPG0oq+6QBxByezVbfD41tpA72CNu+EkGZqa4gtZUtTpz2usWuGWfVBiMUc5/PYbBkjGXRROciqtUDlKPZwT3DRp+XGVDf+mgGF0W5aoe1lF+c8MxzKaW90XhfDKaueBO6AhQiWvjGfv/u2GBTXZWrV99nzQK2wgUPqrmzxGwsNlIfMH3AYrS5iw9oX6C29hzuUe3oY3J42ktkCex7FiB2Dv1VsI+AsbsdzHbfy7ID1VFot+QAwS+Vj7aaWn6ifKO8/jm1l/+B8N6mghDLZQcRS1gty0XSRpjwWA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR08MB5732
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MAD0EPF000008BA.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 5457b251-4a8f-42fd-6c65-08df560fb497
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|14060799003|35042699022|36860700016|1800799024|376014|82310400026|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022113327099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261009221227099003|11063799006|6133799003|13003099007|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: Tz/CU3DDjV037flHbfKQBwwBYii3yLY7/o37vCS9o7wmQr+cRNL7NzpMKB2Ooyw4ro74ZjBlNibQ4YPoks+VzX3/s4+QFdF65MlkwHLiLzkNOUs+ZPTDZGiFFZ0NnsnXCF0Qln7vDqlPf2LaCXlsEdRrqSPEv7ODoXC9ruihBYxg74No30/ZFVLkFMryTG90lkvrOobKmlS/S76D5ncgE97LN7S5NCgrLqx9Am6YpTHgdvVoXlAn/OJR/e5nCNaYqROljruM6HL8YNbRlck/Iopz1Y6yfctEYtMa6LOtNWXLA6Ju2f2B7GYe53TsTJZCzI3NNfZmIpIP29uR6vXPTLgsOzJ/Mj/qEkC08wmwv9As2des6pDdgNZxjCRtjnb/rvO4/i8gl8K7r0BbwXogwRAO5Rpm7VVQw+4rEB6Jct67ExnGtQDpfbBEkj2xRODNT4e+CU9j5UNgGI+m7cOxJV4Wzi4z6gJRntBnFRxf6DeP2CC1JubOxj5nGgnPpBGEtj4G+76RJYxMl8rVBSesUAP4U0dggkkXnxm5MQ9i30yoUU9+s95PZS1Jk7mdta67wsbLeYdjSlOM7Jj8S/Az2x98zZ6dd2APM/uT+VpYL4rIymzjhjnE+JIIDLWXXc+uAh9QNvMwXwmHzJpd4lhj6Q==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(14060799003)(35042699022)(36860700016)(1800799024)(376014)(82310400026)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022113327099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009221227099003)(11063799006)(6133799003)(13003099007)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jgqUqAAxIsfAdJkL+GgxHhaMa0FRvg03HFxJe+k6DG+gpeZJTRm0sCc2jEhgjVRUfex6qRTnpEVwFGlo2qxG6Ea3B/sDSvuRiN//v9Z/O5LJcmNUPp++FDeLbfpfPXVqMXftAPZlMBzPzRNrENKvKI8tphj0MeVCeH5+nUge4xJFyWY//s1ZsJHMRdO1BlS5EGv903Fge4/gFYTQyfiJd4ozNrX3T8wrOtZYll46GJCFS1DM42PGW6AbUsTa+SoqFqKbDSPZAAxX+wHHiemGqDYt4Q6tYTJdzAZotbUAQXCPDBY8nTCOn9zD2Nj5lK1UjzP+50QuNE853/V+oFU61MVlHM9sBNglqkORW+DSgGVfV3q9XRdfsxQ3SDWomSUcyhicoGm+CAut+URioRcyZNMA6S8fZrPjkRYI079XBBZyZxyr9Tgy1t2b8b9PUgfm
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:16:29.8886 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a12b55cb-541f-41c3-853a-08df560fc8a6
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008BA.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR08MB247993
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

Add resource-group probing for the arbitration device, including MMIO
resources, IRQ handling, per-AW AM message helpers, handshake
negotiation, and retry work for deferred outgoing messages.

Hook resource groups into arbitration init, teardown, and runtime PM.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
v2:
- Revert child node parsing from v1.
- Tighten protocol validation and reject incompatible messages.
- Drain pending messages on suspend.
- Fixes the following issues raised by sashiko:
  - Simplify and clean up rutnime PM handling and termination paths.
  - change message retry work to delayed work.
  - Add irq_lock to prevent MMIO access as a result of shared IRQ while
    GPU is powered off.
  - Fix irq number storage.
  - Add check for allocation failure from devm_kasprintf
- Link: https://lore.kernel.org/all/20260922205638.7B1DE1F000FF@smtp.kernel.org/
v1:
- Updated DT structure and accompanying parsing to handle child nodes
  instead of named platform resources.
- Hold runtime PM reference during message retries.
- Fix suspend resume ordering.

 drivers/gpu/drm/panthor/arbitration/Makefile  |   3 +-
 .../panthor/arbitration/panthor_arbitration.h |   5 +
 .../arbitration/panthor_arbitration_drv.c     |  15 +
 .../arbitration/panthor_resource_group.c      | 373 ++++++++++++++++++
 .../arbitration/panthor_resource_group.h      |  20 +
 5 files changed, 415 insertions(+), 1 deletion(-)
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_resource_group.h

diff --git a/drivers/gpu/drm/panthor/arbitration/Makefile b/drivers/gpu/drm/panthor/arbitration/Makefile
index b0b6b2e3edf8d..2d2684321d978 100644
--- a/drivers/gpu/drm/panthor/arbitration/Makefile
+++ b/drivers/gpu/drm/panthor/arbitration/Makefile
@@ -4,7 +4,8 @@
 obj-$(CONFIG_DRM_PANTHOR_ARBITRATION) += panthor_arbitration.o
 panthor_arbitration-y := \
 	panthor_arbitration_drv.o \
-	panthor_partition_control.o
+	panthor_partition_control.o \
+	panthor_resource_group.o
 
 INCLUDES = \
 	-I$(src)/..
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
index fc3610aefae29..9612bfc6c4417 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
@@ -9,8 +9,10 @@
 
 struct device;
 struct panthor_partition_control;
+struct panthor_resource_group;
 
 #define AM_ARB_MAX_PC_COUNT			1
+#define AM_ARB_MAX_RG_COUNT			1
 #define AM_ARB_MAX_AW_COUNT			16
 
 /**
@@ -22,6 +24,9 @@ struct panthor_arbitration {
 
 	/** @pc: Pointer array to partition control data */
 	struct panthor_partition_control *pc[AM_ARB_MAX_PC_COUNT];
+
+	/** @rg: Pointer array to resource group data */
+	struct panthor_resource_group *rg[AM_ARB_MAX_RG_COUNT];
 };
 
 #endif
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
index a27d24c3679fa..0e8ffd3c1e6da 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
@@ -12,6 +12,7 @@
 
 #include "panthor_arbitration.h"
 #include "panthor_partition_control.h"
+#include "panthor_resource_group.h"
 
 #define PANTHOR_PM_AUTOSUSPEND_DELAY_MS 100
 
@@ -20,6 +21,10 @@ static int panthor_arbitration_runtime_suspend(struct device *dev)
 	struct panthor_arbitration *adev = dev_get_drvdata(dev);
 	int ret = 0;
 
+	ret = panthor_resource_group_suspend(adev);
+	if (ret)
+		return ret;
+
 	ret = panthor_partition_control_suspend(adev);
 	if (ret)
 		return ret;
@@ -36,6 +41,10 @@ static int panthor_arbitration_runtime_resume(struct device *dev)
 	if (ret)
 		return ret;
 
+	ret = panthor_resource_group_resume(adev);
+	if (ret)
+		return ret;
+
 	return 0;
 }
 
@@ -66,6 +75,10 @@ static int panthor_arbitration_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_term;
 
+	ret = panthor_resource_group_init(adev);
+	if (ret)
+		goto err_term;
+
 	ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
 	if (ret)
 		goto err_depopulate;
@@ -81,6 +94,7 @@ static int panthor_arbitration_probe(struct platform_device *pdev)
 	of_platform_depopulate(dev);
 
 err_term:
+	panthor_resource_group_term(adev);
 	panthor_partition_control_term(adev);
 	pm_runtime_put_sync_suspend(dev);
 
@@ -106,6 +120,7 @@ static void panthor_arbitration_remove(struct platform_device *pdev)
 	pm_runtime_disable(adev->dev);
 
 	panthor_partition_control_term(adev);
+	panthor_resource_group_term(adev);
 
 	if (ret >= 0)
 		pm_runtime_put_noidle(adev->dev);
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
new file mode 100644
index 0000000000000..e413cfd9e6d25
--- /dev/null
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
@@ -0,0 +1,373 @@
+// SPDX-License-Identifier: GPL-2.0 or MIT
+/* Copyright 2026 ARM Limited. All rights reserved. */
+
+#include <linux/interrupt.h>
+#include <linux/iopoll.h>
+#include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
+#include <linux/property.h>
+#include <linux/workqueue.h>
+
+#include "panthor_am_msg.h"
+#include "panthor_arbitration.h"
+#include "panthor_device_io.h"
+#include "panthor_resource_group.h"
+
+#define AM_RG_IRQ_RAWSTAT			0x80
+#define AM_RG_IRQ_CLEAR				0x84
+#define AM_RG_IRQ_MASK				0x88
+#define AM_RG_IRQ_STATUS			0x8C
+#define   AM_RG_MESSAGE_MASK			GENMASK(15, 0)
+
+#define AM_RG_AW_MESSAGE(n)			(0x100 + (n) * 0x20)
+
+#define AM_RG_RETRY_DELAY_US			10
+
+struct rg_aw_data {
+	/** @msg: Messaging data */
+	struct panthor_am_msg msg;
+};
+
+struct panthor_resource_group {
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
+	/** @aw_data: Data for each access window */
+	struct rg_aw_data aw_data[AM_ARB_MAX_AW_COUNT];
+
+	/** @wq: Resource group workqueue */
+	struct workqueue_struct *wq;
+
+	/** @msg_retry_work: Work to retry sending pending messages */
+	struct delayed_work msg_retry_work;
+};
+
+static void rg_retry_messages(struct work_struct *work)
+{
+	struct panthor_resource_group *rg = container_of(
+		work, struct panthor_resource_group, msg_retry_work.work);
+	bool retry = false;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(rg->dev);
+	if (ret) {
+		dev_warn(rg->dev, "Failed to resume to retry messages");
+		return;
+	}
+
+	for (u8 aw_id = 0; aw_id < AM_ARB_MAX_AW_COUNT; aw_id++) {
+		struct panthor_am_msg *msg = &rg->aw_data[aw_id].msg;
+		int ret;
+
+		ret = panthor_am_msg_retry(msg);
+		if (ret == -EBUSY || ret == -EAGAIN)
+			retry = true;
+
+		if (ret == -EINVAL)
+			dev_warn(rg->dev, "AW%u send FIFO unexpectedly empty", aw_id);
+	}
+
+	if (retry)
+		mod_delayed_work(rg->wq, &rg->msg_retry_work,
+				 usecs_to_jiffies(AM_RG_RETRY_DELAY_US));
+
+	pm_runtime_put_autosuspend(rg->dev);
+}
+
+static void rg_send_msg(struct panthor_resource_group *rg, u8 aw_id,
+			u64 message)
+{
+	int ret;
+
+	ret = panthor_am_msg_send(&rg->aw_data[aw_id].msg, message);
+	if (ret == -ENOSPC)
+		dev_err(rg->dev, "AW%u send FIFO is full", aw_id);
+
+	if (ret == -EBUSY) {
+		dev_dbg(rg->dev, "AW%u has pending messages, scheduling retry work", aw_id);
+		mod_delayed_work(rg->wq, &rg->msg_retry_work,
+				 usecs_to_jiffies(AM_RG_RETRY_DELAY_US));
+	}
+}
+
+static void rg_send_init_msg(struct panthor_resource_group *rg, u8 aw_id,
+			     u8 ack, u8 version)
+{
+	u64 message = ARB_VM_INIT_MAKE(ack, version);
+
+	rg_send_msg(rg, aw_id, message);
+}
+
+static void rg_respond_to_handshake(struct panthor_resource_group *rg,
+				    u8 aw_id, u64 message)
+{
+	struct rg_aw_data *aw_data = &rg->aw_data[aw_id];
+	bool acked = AM_MSG_ACK_GET(message);
+	u8 version = AM_MSG_VERSION_GET(message);
+	u8 reply_version = AM_MSG_CURRENT_VERSION;
+	int ret;
+
+	ret = panthor_am_msg_version_validate(&aw_data->msg, version, acked,
+					      &reply_version);
+	if (ret == -EOPNOTSUPP)
+		dev_warn(rg->dev,
+			 "AW%u protocol version (%u) not supported (min: %u, max: %u)",
+			 aw_id, version, AM_MSG_MIN_SUPPORTED_VERSION,
+			 AM_MSG_CURRENT_VERSION);
+
+	/* AW initiated the handshake, reply with supported version */
+	if (!acked)
+		rg_send_init_msg(rg, aw_id, 1, reply_version);
+}
+
+static void rg_handshake_init(struct panthor_resource_group *rg)
+{
+	for (u8 aw_id = 0; aw_id < AM_ARB_MAX_AW_COUNT; aw_id++)
+		rg_send_init_msg(rg, aw_id, 0, AM_MSG_CURRENT_VERSION);
+}
+
+static void rg_handle_message(struct panthor_resource_group *rg, u8 aw_id,
+			      u64 message)
+{
+	struct rg_aw_data *aw_data = &rg->aw_data[aw_id];
+	u8 msg_id = AM_MSG_ID_GET(message);
+
+	if (!msg_id)
+		return;
+
+	if (msg_id == VM_ARB_INIT) {
+		rg_respond_to_handshake(rg, aw_id, message);
+		return;
+	}
+
+	if (!panthor_am_msg_supported(&aw_data->msg)) {
+		dev_warn_ratelimited(
+			rg->dev, "Unsupported AW%u (message protocol)", aw_id);
+		return;
+	}
+
+	switch (msg_id) {
+	case VM_ARB_GPU_REQUEST:
+		/* TODO: on_request */
+		break;
+	case VM_ARB_GPU_STOPPED:
+		/* TODO: on_idle */
+		break;
+	default:
+		dev_warn(rg->dev, "Invalid message (0x%llx)", message);
+		break;
+	}
+}
+
+static irqreturn_t rg_irq_raw_handler(int irq, void *data)
+{
+	struct panthor_resource_group *rg = data;
+	unsigned long message_mask;
+	u32 status;
+	u8 aw_id;
+
+	scoped_guard(spinlock_irqsave, &rg->irq_lock) {
+		if (rg->irq_suspended)
+			return IRQ_NONE;
+	}
+
+	status = gpu_read(rg->iomem, AM_RG_IRQ_STATUS);
+	if (!status)
+		return IRQ_NONE;
+
+	message_mask = status;
+	for_each_set_bit(aw_id, &message_mask, AM_ARB_MAX_AW_COUNT) {
+		u64 message = panthor_am_msg_read(&rg->aw_data[aw_id].msg);
+
+		rg_handle_message(rg, aw_id, message);
+	}
+
+	gpu_write(rg->iomem, AM_RG_IRQ_CLEAR, status);
+
+	return IRQ_HANDLED;
+}
+
+static void rg_drain_pending_messages(struct panthor_resource_group *rg)
+{
+	unsigned long message_mask;
+	u8 aw_id;
+
+	if (pm_runtime_status_suspended(rg->dev))
+		return;
+
+	message_mask = gpu_read(rg->iomem, AM_RG_IRQ_RAWSTAT) & AM_RG_MESSAGE_MASK;
+
+	for_each_set_bit(aw_id, &message_mask, AM_ARB_MAX_AW_COUNT) {
+		u64 message = panthor_am_msg_read(&rg->aw_data[aw_id].msg);
+
+		rg_handle_message(rg, aw_id, message);
+	}
+
+	gpu_write(rg->iomem, AM_RG_IRQ_CLEAR, message_mask);
+}
+
+static void rg_irq_suspend(struct panthor_resource_group *rg)
+{
+	scoped_guard(spinlock_irqsave, &rg->irq_lock) {
+		rg->irq_suspended = true;
+
+		if (!pm_runtime_status_suspended(rg->dev))
+			gpu_write(rg->iomem, AM_RG_IRQ_MASK, 0);
+	}
+
+	synchronize_irq(rg->irq);
+}
+
+static void rg_irq_resume(struct panthor_resource_group *rg)
+{
+	guard(spinlock_irqsave)(&rg->irq_lock);
+	rg->irq_suspended = false;
+	gpu_write(rg->iomem, AM_RG_IRQ_MASK, AM_RG_MESSAGE_MASK);
+}
+
+int panthor_resource_group_suspend(struct panthor_arbitration *adev)
+{
+	for (int i = 0; i < AM_ARB_MAX_RG_COUNT; i++) {
+		struct panthor_resource_group *rg = adev->rg[i];
+
+		if (!rg)
+			continue;
+
+		rg_irq_suspend(rg);
+		rg_drain_pending_messages(rg);
+	}
+
+	return 0;
+}
+
+int panthor_resource_group_resume(struct panthor_arbitration *adev)
+{
+	for (int i = 0; i < AM_ARB_MAX_RG_COUNT; i++) {
+		struct panthor_resource_group *rg = adev->rg[i];
+
+		if (!rg)
+			continue;
+
+		rg_irq_resume(rg);
+	}
+
+	return 0;
+}
+
+void panthor_resource_group_term(struct panthor_arbitration *adev)
+{
+	for (int i = 0; i < AM_ARB_MAX_RG_COUNT; i++) {
+		struct panthor_resource_group *rg = adev->rg[i];
+
+		if (!rg)
+			continue;
+
+		disable_delayed_work_sync(&rg->msg_retry_work);
+		rg_irq_suspend(rg);
+	}
+}
+
+static int resource_group_init(struct panthor_arbitration *adev, int i)
+{
+	struct panthor_resource_group *rg;
+	struct device *dev = adev->dev;
+	struct irq_data *irqdata;
+	struct resource *res;
+	void __iomem *iomem;
+	u32 irq_flags = 0;
+	char *name;
+	int irq;
+	int ret;
+
+	if (adev->rg[i])
+		return dev_warn_probe(dev, -ENODEV,
+				      "resource-group %u already present", i);
+
+	rg = devm_kzalloc(dev, sizeof(*rg), GFP_KERNEL);
+	if (!rg)
+		return -ENOMEM;
+
+	name = devm_kasprintf(dev, GFP_KERNEL, "rg%d", i);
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
+	rg->name = name;
+	rg->dev = dev;
+	rg->iomem = iomem;
+
+	spin_lock_init(&rg->irq_lock);
+	rg->irq_suspended = true;
+
+	rg->wq = devm_alloc_ordered_workqueue(dev, "panthor-%s-wq", WQ_FREEZABLE, name);
+	if (!rg->wq)
+		return -ENOMEM;
+
+	INIT_DELAYED_WORK(&rg->msg_retry_work, rg_retry_messages);
+
+	for (int i = 0; i < AM_ARB_MAX_AW_COUNT; i++)
+		panthor_am_msg_init(&rg->aw_data[i].msg,
+				    rg->iomem + AM_RG_AW_MESSAGE(i));
+
+	irq = platform_get_irq_byname(to_platform_device(dev), name);
+	if (irq < 0)
+		return irq;
+
+	rg->irq = irq;
+
+	irqdata = irq_get_irq_data(irq);
+	if (irqdata)
+		irq_flags = irqd_get_trigger_type(irqdata);
+
+	ret = devm_request_irq(
+		dev, irq, rg_irq_raw_handler, irq_flags | IRQF_SHARED,
+		devm_kasprintf(dev, GFP_KERNEL, "panthor-%s-irq", name), rg);
+	if (ret)
+		return ret;
+
+	adev->rg[i] = rg;
+
+	rg_irq_resume(rg);
+
+	rg_handshake_init(rg);
+
+	return 0;
+}
+
+int panthor_resource_group_init(struct panthor_arbitration *adev)
+{
+	for (int i = 0; i < AM_ARB_MAX_RG_COUNT; i++) {
+		int ret = resource_group_init(adev, i);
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
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.h b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.h
new file mode 100644
index 0000000000000..b8633abdd8eb8
--- /dev/null
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_resource_group.h
@@ -0,0 +1,20 @@
+/* SPDX-License-Identifier: GPL-2.0 or MIT */
+/* Copyright 2026 ARM Limited. All rights reserved. */
+
+#ifndef __PANTHOR_RESOURCE_GROUP_H__
+#define __PANTHOR_RESOURCE_GROUP_H__
+
+#include <linux/types.h>
+
+struct device;
+struct panthor_arbitration;
+
+int panthor_resource_group_init(struct panthor_arbitration *adev);
+
+void panthor_resource_group_term(struct panthor_arbitration *adev);
+
+int panthor_resource_group_suspend(struct panthor_arbitration *adev);
+
+int panthor_resource_group_resume(struct panthor_arbitration *adev);
+
+#endif
-- 
2.43.0

