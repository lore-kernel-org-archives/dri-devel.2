Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BC8606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=LP89Qpro;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=LP89Qpro
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 89D6911244F;
	Wed,  9 Dec 2026 16:17:42 +0000 (UTC)
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazon11012038.outbound.protection.outlook.com [52.101.66.38])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B70211244A
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:17:28 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=aen13k6upqwZJszdpAex6v+ag3u501Lhzi5eWoRmVRIF3xFCugwtFDQ+44GzxS0PR6VdWnBbW9NFQHapfJpPVn6klUGMkz7YjxFF/EupO22IzCrmxKwUT5mFoG4UfcR24trGIq6huQtfq8HUQOQp2mTYIiY30aILBuY81XrqV7OuxHA8zuSZ4WNzVZ9ux2AyqTQ11aV7WjncaTqjKI7vP+sI89qf2z6WMQEYKRcRFutyPxHcxX9AxnDpwfyi/keaoWImPedIcEJVGc3hkx8riwYl7iF63nIsGn/6+nvRJulJe4H2VOML2wdomuo0akpg8qb+rvxoYp7geGuTqznTug==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E17IqINVkHbc4xGwI1j8S23SSyo46XlKmEFl9Kt4OCc=;
 b=tmEEDo44o4xUY+K7zWTLj9/tJYulvG6MSSVZUwT8Q2xQ7YlCccQt/blWbpg/omKwB3+1Frsn1So9fJ2W/Lp2pWeP+oUCtshSa7trypHzGD97lOsEghjrQ8ACZ2C2hI1Hq9okquZMFOlCT5qK3XwbD2iO0+AIIxQu1aeZXmk97plhvT6bJo4tvYoVwJv8GOMOsTD9PRECogVIlPxXDCThH/McgIWO120kEowpWxjQd86ZOqVQFLGF6tvabsY+o1H8bN5Q3H32YXMhhMLFW1CbgGpMkcZSSn+VOxNd/amo8dVNUtOtniwNUsNSzBXUWrEv5Rtca4e/BjWuTaOdoX26yg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E17IqINVkHbc4xGwI1j8S23SSyo46XlKmEFl9Kt4OCc=;
 b=LP89QproVu3wZfi9p+N8wEzONty48e5P0r+ZtW02Ft9Ni/yK4UrqKvt+IWcAdffycXrDPRGeQDCt+yIG2OOhBtWKWU/oSP+wPcwQ8qhGjBG7MFVV+XR0EOzmIp+mda4ExzvWh5r4l4g9tIS96VeXny+MkP41wSIbUVTlk8Ssf+k=
Received: from DB8P191CA0008.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:130::18)
 by DU0PR08MB9106.eurprd08.prod.outlook.com (2603:10a6:10:470::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 16:17:20 +0000
Received: from DU2PEPF00028D13.eurprd03.prod.outlook.com
 (2603:10a6:10:130:cafe::74) by DB8P191CA0008.outlook.office365.com
 (2603:10a6:10:130::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:17:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028D13.mail.protection.outlook.com (10.167.242.27) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 16:17:20 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ogmkAaZ7OW3LJOSaWCmxDOdPEqwNNYMV1eBWgBCgutFc/IDft4DjyPYLkcF81mmLzvXW2C6wN1WSfIAIfMygZp4uE0BdH0lhEsCc6IfskOhtR0o+22DIyBP8BRkzHbTEGhxHNweC+8LO9IXv275Z54tjgll9dCJOygYex8nylpuhd1pb/o9UNdG6R34Agu/LS+0KLMuakFUIxa4sgwEfFfARnFwjA5j+ALeC5wF4RFpoBn5JLlLUb4o5xAbrsJO8lXCrLVv2cH7VDDQN5N1cO3FqhHUFTSLKVUslRyUtlS90+q9AUePXzQhqnWZeAve4IHCKrnl1oIW9rjl3EL403g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E17IqINVkHbc4xGwI1j8S23SSyo46XlKmEFl9Kt4OCc=;
 b=gEP9c9k+0F/D0GkC8LaUkaqT9Hi5zfvHcsX9xCfsVYojiiUC0EueZWJXcP1Bsf+UPWH/QCcrurDr/y0mvpyQG6tUCakxaBCxlITR574f3HjJ+qNrcR8KhEH5m+M3cMW2No0s4aXHDqRrD5HdFqqS/R0/ZN0vS2NBARiApF45QbMC06h/CjX5Xnu8dV+DBTgPbeuqpyTKoBl4beYEi4NbFt+cpaODNuQZi6MzwTNoYhsRCCgS1HWBxl7gCkE6FwBJkjbuSZkoIbny8JKXRK2hzIFFxr7ZirUZ1NjMFmLALkxfxgq23ujq5em1FvCbgKAXzg6h9OPN8z0p2HA2hO3ddw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E17IqINVkHbc4xGwI1j8S23SSyo46XlKmEFl9Kt4OCc=;
 b=LP89QproVu3wZfi9p+N8wEzONty48e5P0r+ZtW02Ft9Ni/yK4UrqKvt+IWcAdffycXrDPRGeQDCt+yIG2OOhBtWKWU/oSP+wPcwQ8qhGjBG7MFVV+XR0EOzmIp+mda4ExzvWh5r4l4g9tIS96VeXny+MkP41wSIbUVTlk8Ssf+k=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16) by VI3PR08MB235487.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 16:16:47 +0000
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2]) by MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:16:47 +0000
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
Subject: [PATCH v3 17/17] drm/panthor: Reset partitions before starting
 arbitration
Date: Wed,  9 Dec 2026 16:15:09 +0000
Message-ID: <20261209161518.3540772-18-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161518.3540772-1-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0414.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:189::23) To MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MIWPR08MB568805:EE_|VI3PR08MB235487:EE_|DU2PEPF00028D13:EE_|DU0PR08MB9106:EE_
client-request-id: 4714c409-2ad2-449d-ae01-57da38547122
request-id: 2cf46d64-6122-4233-bea6-08df560fd31e
X-MS-Office365-Filtering-Correlation-Id: 3aa9e634-6971-4e9c-66ee-08df560fe6de
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|6133799003|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info-Original: 2yQxLfVngitjv3tSPG5I2BdqaH6wZLAPp8n6tlihRokxwLaudNhySc5uYsKkPJ5f/mDSS9Zm455p+p69Nnr3lDKZIV6t9u5qyQgmN+SgKcyAXV5UaqugzCEvTjBqKeAEWlZ2lQmtdDi25z9bLKlkyqoh0CccCc5wMtxZlk8JhG6vd7xEFKyYdJGYJYzIalagLePuzYqgr5b9hXfJLWEI4bTenQOQohaul3u01+69o4azpjl2dQuJsaDahh2s/bVAXlHxS3lMPjb5N1kP3cbavQ5T/dhXiwI45cno4zrkSlwuQr40nVY7n884ovCaRUUb3drATxdLCgtJdY5JiETONrj+PoqWAIxvT+3j3JGG1ZsV/R1qX5dABMSPDyYCyL4HthPoo8NCTI+utRJj0/OihBp3kvnysx0txGZu6/q/+9p+l1gUxYe68aS3OYgG7wNBTTob0nNnHDvs5vqsBB8NuvHjL1jqPFmLpX41wZEwGS3nuSSny5wTbu0OcOL6YctOPvTIOZCO59c928Glnci5Tvi4ij5wQFxNjVRy4qOrmlhElj8W/hape26PnAXMpGhRlbRG9V6ukHewSGdUgH5PcS+hqZpD/nou+2xD/kNwqpibc4WeKFwHk3XWbEt7QnaBcGQRI+BtlVhEqg5KE5wok9VrVRdU3tvxJZPH+KOLcOE=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: lvkVKWJyrD+TO6vMEq5BBANOj48/z4KzN2e3vELtCyf4BTT64HqO654zyLS3GhkRzViYVhqGjaL30gNyiZkN5/7NsWcGT9PPZMfkzWpu9TssMlKMpldcfrWJUg1JeD2wOJ5jEYw31hjpBROd5CcnGU7BAcYSMjNAmWmGP98tI270kAbkxq6gZb5lkds7vlb1/Z3iT38usdg75pfH+iaejbi0Cfx9lBq7hYR8G6OdE5Yrk8HGdfyST/BOacGgCga050nWp1oveGgv4uUOZg8b3S6z0kOG61e48GZP4H4pAJO6RlowMrhZY+ToUDriQAXufC0im+JkLZz1NZh1fmOEFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI3PR08MB235487
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DU2PEPF00028D13.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 2cf46d64-6122-4233-bea6-08df560fd31e
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|82310400026|14060799003|36860700016|376014|35042699022|11063799006|56012099006|6133799003|18002099003|22082099003|261028144727099003|261022075727099003|261026121527099003|261009223027099003|261022105027099003|261026140227099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: lDnQ3KbrW29DaR6aEMRfb87k5lyTYvQFjP2IxwasWZVDjNsrw5JrH3lM3y1XYrkIimWhSc/9lwaV/pSqMHZMflcVM0wEZFZ0RCU9B+/i3FnVaDlLu9AAMrW/n4IjuOjyEkoqEbLFusr5vy7BGgp/f0j/Iw8rOJnfOSUs4rVxgpS6a1w5q/SZJou9onDvWh/G1AQdpsag+ayv6vto2TCfQibzxWe+w0BAVVf3sO0VcNUZQSZgf4cna5RcJJFqe5dcpuChQoTjqSykXW1k3ecuFEn/5zE81ULWtib0PMJAhckYu/VnKm+d9zW6gMeJ6C9m3lJIsJPjh2tMmbTRzKF7gSNqPK6rMCHqyxqYXWEdyNDTmM0whHiCWdNbkAP+KJNemAf0uPRHcWLHiSGvAM/TyN5gdvm8/LdAdjSrKa7mfaP3eY2BuQcbbxvd+BcBjOKvgtcGx3NZYFjcEZ40EoGe6xvi+g17w4JjfSo1J1NkWcenyXqcUNdYrn359l58P7eGEUAYhaPeJgAB+B+G28fx4Fu83dYU+qixyZUi/7/Dc64HVj0d3XuACZ9kcz78WjguW0JGZ4sw/U7mYKcl7ZS3RLNL+qqS3JN/FSWyiIk0c0myTaeuiX/So8otLB2vkvIQSmjhVNq7evWREwzarCOJaoZsT7uCscVjMO75dqj7zE1O6CXCRJvnDz07Tykd87sbv7SwP5SaAawXcLkc2X8l9A==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(82310400026)(14060799003)(36860700016)(376014)(35042699022)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261022075727099003)(261026121527099003)(261009223027099003)(261022105027099003)(261026140227099003)(261102123227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: gucSKJklxUIptMokdMwZLTDmmdV8Co+0cQ4YD72l88wkMOiacj7qyBY50k2qvoeuF2y+HnRqYrA72hpuloHk6KxAVluTHd5P9SG2dMMw6vIpW8UZMbgKhbro2Vw9MuCY5+3yv0jfQoSYCE4ewFgtcmYR0hWlErOQDCDIzymrjOuzglS3zC9NNkQ4RxCCRSWd6v4ZeGHuH40AM4kZZhWJ/xsvjJH9XLd2cAjdRBAGZCR/AdOh1jfIWhI0Vd/pYCUIFmc3/KjBhJ1E1Nm6M3gln1LFYDQhcAhX5LsUOciKIXWXiv/SOXctADIGrNmrpT3pWMxzDh5oeTvWYQbohyovoOVjlZz53sy2EXqPakJ59UUKIGU9LCnpoo08PDS8m3FBYJdkNwh8roqiSHMt8O+Luc0yk5McgrH7f69buINWherLKhtfSuZEPsCpfKtHs1I2
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:17:20.6539 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3aa9e634-6971-4e9c-66ee-08df560fe6de
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D13.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB9106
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

A partition may still have an open access window when the arbiter
starts (typically from restarting the driver), while its software state
assumes no active window. Starting arbitration in this state can leave
software out of sync with the hardware.

Recover each partition to RESET before enabling its interrupts. Allow
open windows to yield, fall back to forced close if necessary, and bound
recovery attempts so failure aborts initialization.

Keep partition interrupts masked during recovery and clean up before
normal operation begins.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
 .../arbitration/panthor_partition_control.c   | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
index 3b472403f49d1..2c0f8dc0b3bfb 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
@@ -43,6 +43,7 @@
 
 #define PART_REG_POLL_SLEEP_US			10
 #define PART_STATE_TRANSITION_TIMEOUT_US	5000000
+#define PART_ENSURE_RESET_RETRY_COUNT		3
 
 /** struct panthor_partition_cmd - Partition command data */
 struct panthor_partition_cmd {
@@ -368,6 +369,54 @@ void panthor_partition_control_term(struct panthor_arbitration *adev)
 	}
 }
 
+static int partition_ensure_reset(struct panthor_partition_control *pc)
+{
+	int ret = 0;
+	int count = 0;
+
+again:
+	if ((count >= PART_ENSURE_RESET_RETRY_COUNT) &&
+	    (partition_state_get(pc) != PART_STATE_RESET))
+		return -ETIMEDOUT;
+
+	count++;
+
+	switch (partition_state_get(pc)) {
+	case PART_STATE_RESET:
+		/* clear any remnants of this operation */
+		gpu_write(pc->iomem, AM_PART_IRQ_CLEAR, PART_CONTROL_IRQ_MASK);
+		pc->closing = false;
+		pc->last_cmd.aw_id = AW_UNASSIGNED;
+		pc->last_cmd.cmd = 0;
+		return 0;
+	case PART_STATE_WINDOW_OPENING:
+		ret = partition_state_wait(pc, PART_STATE_WINDOW_OPEN);
+		fallthrough;
+	case PART_STATE_WINDOW_OPEN:
+		/*
+		 * Window was left open likely due to arbiter restart. Send
+		 * YIELD_NOW to current AW and wait for it to yield GPU access.
+		 * On timeout, forcibly close the window.
+		 */
+		if (!ret)
+			ret = yield_now(pc);
+		else
+			ret = window_close(pc);
+
+		/* state changed, reevaluate state */
+		if (ret == -EAGAIN) {
+			ret = 0;
+			goto again;
+		}
+		fallthrough;
+	case PART_STATE_WINDOW_CLOSED:
+		ret = partition_state_wait(pc, PART_STATE_RESET);
+		goto again;
+	}
+
+	return -EINVAL;
+}
+
 static int partition_control_init(struct panthor_arbitration *adev, int i)
 {
 	struct panthor_partition_control *pc;
@@ -407,6 +456,7 @@ static int partition_control_init(struct panthor_arbitration *adev, int i)
 
 	spin_lock_init(&pc->irq_lock);
 	pc->irq_suspended = true;
+	gpu_write(pc->iomem, AM_PART_IRQ_MASK, 0);
 
 	spin_lock_init(&pc->lock);
 	pc->current_aw = AW_UNASSIGNED;
@@ -429,6 +479,10 @@ static int partition_control_init(struct panthor_arbitration *adev, int i)
 
 	adev->pc[i] = pc;
 
+	ret = partition_ensure_reset(pc);
+	if (ret)
+		return ret;
+
 	partition_irq_resume(pc);
 
 	return 0;
-- 
2.43.0

