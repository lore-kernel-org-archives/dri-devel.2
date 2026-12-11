Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063FB606A339
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=lRyrQcCh;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=lRyrQcCh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62DCA1134F6;
	Fri, 11 Dec 2026 16:08:05 +0000 (UTC)
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazon11010056.outbound.protection.outlook.com [52.101.69.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0781E1134F6
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:07:50 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=vz/kWvoExuLGeRQcH6td7B83rP5qp/XmLpIrKhU5zkdDULRuJBYi1DXoalT4Nrl0YLDnQ9NKHUjNMMQzsWUCyFmKDFm+orOAUf9r7P10xXfqYnOFs35Q13GhZ/tyTO4PQeH5rrjRvso45CoaKyd5Z/QmYtcWlTYJXYnwgCSmIJue/KPADvkk3+suWhAKgEgFy4myvOw98l0/1VyznEk3ryf4QHZUEXmtbbmnTNceSgSRW+eFuNpcscyHZuzwkUA51NDO1ca3zf3SUcD9JWC1rMOOWNJAOR+eIo0eHdcZbOTyoTngff3a9JDLwfrwALupCiOpdSk7Z7VuxN/wHQv5ZA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PPoIVk5Ha0EA3IsErZfwSE9pa+iYr1CPt86LbhCMVIQ=;
 b=NS9aC3qroGjZmEOV/gOQDgfwa+tyrRXNJjzvVMKZseo6XVBo0L4j7C8FkEzUOmDC1WjJzL2L1xd7/vxDTmUWNCY/bWkDPPGgbv7GT+qwXowdB44WjT7A4NeP50WjokECFbbLOd3ps+7ws/vV+QNN+aFhqa4RsL6ry+5UgwFeodzrvuCPrG8vvCkfyBUdRzFyknOW0HwFCxXZfFbUuc0+GADzvLLbfjgDL99Yy9bbYVyVvD1IpTI1s/275CvdC90yIsMl4/52QT4/ym9Z9rtaoyoOiJdSUHyYva8n/r5pL2a6pp5LT1a5DsaU2cpVuLu+KgQOroNB6HL8UyviXMyCbQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PPoIVk5Ha0EA3IsErZfwSE9pa+iYr1CPt86LbhCMVIQ=;
 b=lRyrQcChb/AWJpXk90WzNaE13cE02567VhDG1h0OvdiLQ3jszLfhzUD2ikSaqDgFfEHXYEVArNUkZbAhOUZsbg78vjFHtTA3SBcP8sahCE6bHKHh4wrSCjtcfijbLUcRHOyDxcOoi3fb3VD4IYOQaGQYlPTDKuvgHUAecFbJO4w=
Received: from AM7PR02CA0015.eurprd02.prod.outlook.com (2603:10a6:20b:100::25)
 by DBBPR08MB6028.eurprd08.prod.outlook.com (2603:10a6:10:208::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 16:07:47 +0000
Received: from AM1PEPF000C1AD7.eurprd02.prod.outlook.com
 (2603:10a6:20b:100:cafe::33) by AM7PR02CA0015.outlook.office365.com
 (2603:10a6:20b:100::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 16:07:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AM1PEPF000C1AD7.mail.protection.outlook.com (10.167.242.102) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:07:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hNdnYe9Z0calt4o6rT+2msNlV/uTTdKXkh/Zk4Jn725xap5x8vrkC3jLTzJDw6cjj8iEWR2rTETEHaEUFDHdvuguA0QdrH03M4wdbAkRK8u+Wz47PO/kdzsMAiT961fsRKxu8e7dHzCIUB02B7ZQ0sfLLjR/ijA4bNkAWLUhcu+Inhzbns4AxPxDx/pEW3ipXw4ZWI7r7doHeLP0JxMluL37KFvX76vxV2xId7LeG5Px08CWS4KfW9xcMo2/LxJ63VW+ujTZWWDCYFHl8U+Y0TMXoLdOgYmPfIQtVlewHkYUhwRAkdHzXjlvfwJIiwJz/MvAubyo00JOvs75KN3lGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PPoIVk5Ha0EA3IsErZfwSE9pa+iYr1CPt86LbhCMVIQ=;
 b=xeW4Tcp1Vyw17TWz+GfEXbI6BAWRDai5apM550ZGLZp7+tyJ3dQLkE3/MLj9OxHYohOGfnKdb2I7U+UjDlh1329Q1aByTq70ChNYP89lWYbDKMGP4nxiEsHPNPpQBlmurs5AaijSUdxlE6UBRDb0UsJhEVsRn71eXLtB4Y8yzf8JhjEilvxbOyzxGqvDWwPUQqympqBYu7SlGIDnH4bvyrFTN5QfkGL3pjPVO2WkAXlrAx1iyhFx7TihwipW8yE3cY2jvAgiUTRSr6NYBCGFcxwXkZfAx7q4OIRne9IYBfyk9imE6Uf/20LmiEUKntPHqXp0CTsVh8GRz9k/gqkXfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PPoIVk5Ha0EA3IsErZfwSE9pa+iYr1CPt86LbhCMVIQ=;
 b=lRyrQcChb/AWJpXk90WzNaE13cE02567VhDG1h0OvdiLQ3jszLfhzUD2ikSaqDgFfEHXYEVArNUkZbAhOUZsbg78vjFHtTA3SBcP8sahCE6bHKHh4wrSCjtcfijbLUcRHOyDxcOoi3fb3VD4IYOQaGQYlPTDKuvgHUAecFbJO4w=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com (2603:10a6:190:53::6)
 by MA9PR08MB241936.eurprd08.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 16:07:13 +0000
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28]) by MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:07:13 +0000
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
Subject: [PATCH v1 03/13] dt-bindings: gpu: mali-gen5: Describe
 per-resource-group configuration
Date: Fri, 11 Dec 2026 16:06:25 +0000
Message-ID: <20261211160642.652431-4-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160642.652431-1-karunika.choo@arm.com>
References: <20261211160642.652431-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PR3P195CA0005.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:102:b6::10) To MMZPR08MB669593.eurprd08.prod.outlook.com
 (2603:10a6:190:53::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MMZPR08MB669593:EE_|MA9PR08MB241936:EE_|AM1PEPF000C1AD7:EE_|DBBPR08MB6028:EE_
client-request-id: a77aaf39-e355-4dc7-b965-b90a36116600
request-id: dea62b6d-6a98-4d14-1127-08df57a0d16b
X-MS-Office365-Filtering-Correlation-Id: bebfa595-bbf8-4cf5-9515-08df57a0e567
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|7416014|376014|11063799006|6133799003|18002099003|22082099003|3023799007|261022105027099003|261102123227099003|56012099006|261022075727099003|261026121527099003|10067099003|261028144727099003|261021121427099003|261026140227099003|261009223027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info-Original: PMjjPXgfQkJ/De/Ioo+37+peil2OgyRAf8oyLuaw6C411oV6atl9WEOQrZ6gSq3SIaarsiJK0qr9DeDPpjyNDzyBrvyDzig0zEnKexJkz1NzF1ii1wKfDHJb9TxsPQVy4ktrdMB1X3AePR11XIiDOj08KHwpAGyWSKyUOBCeFYiAuje+XcKQf5lqVY5hbEWf4D1jcYb0dTIAr7x5FMGsixg/RX8DoLi4RnEKqrrYwaRPd9sLY2hzEalo9xNcX1VWmCXfJD8pwSAiIeSciV0cisB9VXE971QhamwDxEVR+mWVWNxAm2NQwAD15X7uk/YO+zVsTtBKffDEA+12rZvMHhByH7APf6AyjjY6c5poWXP+N1kekTJeftU+kDukrqZHYoLif0trvxMAmmlXI5iToAPzW/TR9deuU6HKyQ1tmf3iczYuvSUXcqYT760gpCFSb2GimJ44thpK8ijj3QoVEZhc33daj5ZOPgAmVmXYp1+YgpwKpoUIOJCz13FxEcd8g/CjlVCCX7mfjJFouvdCteEzdWLfU3fRUPwhYctUJssdCdI5tC90pDBDMW2AZeRR0pf4X+6QwqesBqrBVzn7YGFgKhVC6eT/vk7IGl2N/DdnP4+XEceFzbN7xI1L/Tmv
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(11063799006)(6133799003)(18002099003)(22082099003)(3023799007)(261022105027099003)(261102123227099003)(56012099006)(261022075727099003)(261026121527099003)(10067099003)(261028144727099003)(261021121427099003)(261026140227099003)(261009223027099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: pN5hB0rqnopKIT6CdubwYUrBNnol2f11u7Ftltf5GQ4AyQMe+lytebt0/03l1Zes7GM4rYIxnIUvQ6SMoHmubji52eo6JzxkRgn/kv3TdY24Ah7Z5GQvF52jpcNSi4WXQLHsJOvT55yLKTWLU6QYRCULM0w5LQVj/h0TvweVculzP4Vz6/mZ6dHDtwtj/9unUWAsq2zOSfy2KvQF+qpsWr5L5uje0TuJssHK+V5+D1ChoxJRJis7Wx1AFEZRcChNHao3Nrm37AFou0qyzJSIt8n5X+ruVTPDweNRAlIRUS6sfoiuNMI6DnA+MzpMqh03T+tiQhU6dcxi0Cu8lDDZ9Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR08MB241936
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AM1PEPF000C1AD7.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: dea62b6d-6a98-4d14-1127-08df57a0d16b
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|35042699022|36860700016|14060799003|23010399003|82310400026|22082099003|261028144727099003|261022075727099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|10067099003|261026121527099003|261102123227099003|18002099003|11063799006|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: GBRX3VTYm/o8KMkw7F7p3i9pE2g5oWo5RLUoOU2SntCsETg6aziypF8Fs9tKkfiLmtkfmb/vYEtDpzpr8BPPp9N2yLrkZODImIT8L6neRQ59zjgavZWg8GHb1nybgI4j981W9lj0u1BRVY/4z8MmtJMFDZTvxXkwK3EaGXmeIwpD9lfoHZrlwiQTnhzJfAUhouZxhBisXwyAv1BlNT2Y3v7oE0v+tIiCQ958XVoJK3EpAaHpaiiz/LhD+PlREKELFmXPv4ynDcXyZX7dMdXRBYOD8HDkIyrVkqV8ry4F6LihV8GD7tC67cpHLJsD6zmu1la/x3Oi5crpSVdE1qMmsQtHfISLPy4Z6RWoJ6txgOW/n6MDGO/sYnodfHYgWkh0zbLXkAFPhWXZiJmb0znb3cOEIHwbaKicsJS6UKdpsINPPL0zhOy/RRWuf4eRQPnbN2fMzNZgTmqJJ6R96PpL4BvQf1Erz3tfFaagbPlP1orfGQgphaOAvcH8bhCQnG+HdPeyrS0HYQoHB8OYDDsGYIU3Yfe4MHrHMZF9l91H12rIZxSqm35b4r4ugb3+zL46bVmrnLwQxoWc3aTvG1Y5r+PQkgrGNcJUbzgvhuYhBhtFdLPo85TgS332E6/EJxf7YT22EIjnzSigyH0Bf2f3jA==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(35042699022)(36860700016)(14060799003)(23010399003)(82310400026)(22082099003)(261028144727099003)(261022075727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003)(261026121527099003)(261102123227099003)(18002099003)(11063799006)(56012099006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6dlxvXeWpnA5QQ4Dw8MCk4V2P3fBuEshr3DYP//EkzcDCTKrDUDDyIAk64bEQt8bqbGEL46Q7jRGcG51qMppR7A/+C5NtsA4mq2imnN4hc6VAyOi+WelYvyWyeTFj9hQYmbLDJoyaQXT1x869IsrLZZ9hthGEU3S8q4c2b3wxMnZFDvK0wJ4O6KsDH3e8CcTsEds289HpjebKSG1HVlC/V26w2mhxyjd9zjcYM1evObBMFAoQqSAcRIdddny99LiJ8tMlFgaqBd+BDn6wVZzwnh0tcpsveykrPxPJASr/HTqEBervEJI5jWByE3Ta/u9wZ85SOfcNfhJgSUGCiYqMjKoOPPTaMjkLYLbiql6QzGuIJd6w1iSYX1KduhszF56KSWAe9MF+MXwvVo0EvimXkMNCkV5/b9X0EVmB/aXUxHR5lD/8Fu0x/Iwxbcop+qr
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:07:46.4145 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bebfa595-bbf8-4cf5-9515-08df57a0e567
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1AD7.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR08MB6028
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

Extend the resource-group nodes to describe WriteNoSnoopFull
transactions, PBHA propagation, and L2 slice hashing.

Allow AM_SYSTEM to reference these nodes on GPUs with only the
"system" register region. This lets non-partitioning GPUs describe
the settings for resource group 0 without an AM_ASSIGN block.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
 .../gpu/arm,mali-gen5-am-assignments.yaml     | 40 ++++++++++++++++++-
 .../bindings/gpu/arm,mali-gen5-am-system.yaml |  9 -----
 2 files changed, 38 insertions(+), 11 deletions(-)

diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-assignments.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-assignments.yaml
index 6eafdc98b418..ebca6e494895 100644
--- a/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-assignments.yaml
+++ b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-assignments.yaml
@@ -5,7 +5,7 @@
 $id: http://devicetree.org/schemas/gpu/arm,mali-gen5-am-assignments.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: ARM Mali 5th-Gen GPU HW Resource Assignments
+title: ARM Mali 5th-Gen GPU HW Resource Assignments and Configuration
 
 maintainers:
   - Liviu Dudau <liviu.dudau@arm.com>
@@ -55,11 +55,33 @@ patternProperties:
         maximum: 0xffff
         default: 0
         description:
-          Static access-window to resource-group assignment.  Bit N selects
+          Static access-window to resource-group assignment. Bit N selects
           access window ID N. Masks must be disjoint across resource groups.
           Unassigned access-windows will be assigned to resource group 0 by
           default.
 
+      arm,write-no-snoop-full-transaction:
+        type: boolean
+        description:
+          Enables AMBA Issue J or K WriteNoSnoopFull transaction for this
+          resource group.
+
+      arm,pbha-propagate-mask:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        maximum: 0xf
+        default: 0
+        description:
+          A 4-bit mask indicating which bit of the PBHA value is propagated to
+          the external bus for this resource group.
+
+      arm,l2-hash-values:
+        $ref: /schemas/types.yaml#/definitions/uint32-array
+        maxItems: 3
+        description:
+          Array of 32-bit values passed as arguments to a hash function for
+          determining the cache slice used for a given ASN memory address.
+          On omission, the default hash function will be used instead.
+
     additionalProperties: false
 
   "^partition-[0-9]+$":
@@ -114,6 +136,20 @@ examples:
     gpu-assignments {
         compatible = "arm,mali-gen5-am-assignments";
 
+        partition-0 {
+            arm,access-window-mask = <0xf>;
+        };
+
+        resource-group-0 {
+            arm,write-no-snoop-full-transaction;
+            arm,pbha-propagate-mask = <0xa>;
+            arm,l2-hash-values = <0x1 0x2 0x3>;
+        };
+    };
+  - |
+    gpu-assignments {
+        compatible = "arm,mali-gen5-am-assignments";
+
         resource-group-0 {
             arm,axi-bus = <0>;
             arm,partition-mask = <0x3>;
diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-system.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-system.yaml
index 69e4e71aa206..7947f1abf889 100644
--- a/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-system.yaml
+++ b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-system.yaml
@@ -92,15 +92,6 @@ allOf:
       properties:
         reg:
           maxItems: 1
-  - if:
-      required:
-        - arm,resource-assignments
-    then:
-      properties:
-        reg:
-          minItems: 2
-        reg-names:
-          minItems: 2
   - if:
       not:
         patternProperties:
-- 
2.43.0

