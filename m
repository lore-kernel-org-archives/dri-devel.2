Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8019A606A336
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Q17UOzkG;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Q17UOzkG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E50C5113507;
	Fri, 11 Dec 2026 16:08:00 +0000 (UTC)
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazon11013019.outbound.protection.outlook.com [40.107.159.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92B3B1134FB
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:07:47 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=saNxb99dtuANL7K8aYDH21X9NBtlDMvMYq3G3D6HAZ0VIpIH7xFUX/MgBfolAbRqZX5puxHe2fd9Aff6OqxzjSQWUhzItfEYppLP7zsYjQfcBwNUPjGB/2vkvjcrMW5hAbXTMNrFgIXWA3AzxVNyYX/2ZU21zJfjDMdKA9LCPUtEk4B8mrzeKnYzzOZtMMmByPn1MH6Jlw4dKIFzzBkeV/mQr8Z4SRqeF6yBaUNgHzV+HwpyvL44qDw0i/1DSDY876xvU39Qyw4HrexQoSYHMQXyyjS0hf9qPuaraUKw6PR8tQ9EB27vZtBAqjj5q4Qf9B18LroQ/AIrUcsh9YmrTA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tj2O9aJNGSYSUCJHxhB1iQ304q8UKETOKbyxvc8EOxs=;
 b=oD6YryiXejNrbYXCltrD+ic2V/fVR5NflDnMJUiuJPsUvHr9y5N56JypNnbeMFHJV9mKG0cqjXjd+2LMJZiq9Y3U5vpuMNFqN68juw/uHL4TBqA46FRyK0I5qa1NkTiqKmxPLbmP1iBQkvbH8HrwdAi1wyXIZ7g1HsVenuHGmdbVFKbve1U9c2D+0vHQqyMLdpH3JbOiTW3j5Ee+dBjGySfe+ghFJWpXvEzxtOeJF7baZbTx7wtNGMItdkVt6WRbo+U5nrnfdaA9PAXiygw0VS3Zc++jNDgRW2Kwp8V4y098mG+TOZTPzIZnIn7NVNgTIglUDbpewRKerBN2t/3/OA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tj2O9aJNGSYSUCJHxhB1iQ304q8UKETOKbyxvc8EOxs=;
 b=Q17UOzkGp/0/sOQXcJeDJf3XuJxkS4s8L2pu7ZkIl2xR59p3Yrjmx01f8OZJfW4jQqCL2VGn7X6YKB7aJSc2OrT44DRXCQ+DBZUvGVICoottMgRUOihwEVesOiEyaRdyXmqqCD2ZCq547NFju4lKnczaVsxbD/u71feFNlIotb8=
Received: from AM7PR03CA0005.eurprd03.prod.outlook.com (2603:10a6:20b:130::15)
 by FRZPR08MB11163.eurprd08.prod.outlook.com (2603:10a6:d10:137::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 16:07:39 +0000
Received: from AM1PEPF000C1ADB.eurprd02.prod.outlook.com
 (2603:10a6:20b:130:cafe::67) by AM7PR03CA0005.outlook.office365.com
 (2603:10a6:20b:130::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 16:07:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AM1PEPF000C1ADB.mail.protection.outlook.com (10.167.242.106) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:07:38 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bqct5oAFMTB7ZxYGnF7R8SCPPlUObr31Ha1cA6PaFEO/bm9hqNKei4E7TRpurEmCxWNKws7annpfTO9kI/6tWcuZCdBL4OBRRri1i8EqrNwYnFqrqneQbz3+EG+kima13ua46QEhufwMB/dDU+ZLh+1wtZEqFJ/SQm9yzK03Tmg66iM6BXbwY7S+Nr5pCtg1JaBe/NA2HOx+yJODuYaLRGhkgIpXv4KJ1X+8mznWSDdfkMKFb+YTRMbzLXjCcHhRJ7tGfAaELecz39P+GSHH88gJPtO+bSxFlqxrbgZ9KUwBjFT8/ObgsmYyh6HqK+iGJs3u+cxgEoTuyYl8ElRNFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tj2O9aJNGSYSUCJHxhB1iQ304q8UKETOKbyxvc8EOxs=;
 b=zGTimQ7bTiGlCy5oTaOb7MGPiqknV1t2Vtb4Hbarw+sivoXfsU2J5aEEMrUECu5yDkwsp1qrqBru9YQum17yrI6w42L+Dz5Mu+TGux7rXkdszv+LeEujZcQYVV7/+iNWxzA8AfiHRUm+ch5ul9NOWgFtB5QU8NbBID9ecl5SjQC7LpPTDnGNrfvuPkLMOxhVA5roV6mIgCKDY1pkOLBJh8xoOTXHWgWs929i8YWpeHn4Uf2NRl0/+znmkUcKFsgVMT09zX46hn+PU2AqnjeEQQ4VJG/IP/4EisbFeQBPSEAVUOByeOx1xRzlObuyEfl8MHUYDWgZzk9qR1vvDXu+xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tj2O9aJNGSYSUCJHxhB1iQ304q8UKETOKbyxvc8EOxs=;
 b=Q17UOzkGp/0/sOQXcJeDJf3XuJxkS4s8L2pu7ZkIl2xR59p3Yrjmx01f8OZJfW4jQqCL2VGn7X6YKB7aJSc2OrT44DRXCQ+DBZUvGVICoottMgRUOihwEVesOiEyaRdyXmqqCD2ZCq547NFju4lKnczaVsxbD/u71feFNlIotb8=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com (2603:10a6:190:53::6)
 by DU2PR08MB10067.eurprd08.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 16:07:06 +0000
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28]) by MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:07:06 +0000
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
Subject: [PATCH v1 02/13] drm/panthor: Add support for v15-AE to panthor-system
Date: Fri, 11 Dec 2026 16:06:24 +0000
Message-ID: <20261211160642.652431-3-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160642.652431-1-karunika.choo@arm.com>
References: <20261211160642.652431-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0068.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2de::14) To MMZPR08MB669593.eurprd08.prod.outlook.com
 (2603:10a6:190:53::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MMZPR08MB669593:EE_|DU2PR08MB10067:EE_|AM1PEPF000C1ADB:EE_|FRZPR08MB11163:EE_
client-request-id: fe05a6ed-9319-42aa-8bd3-a02984e39f0a
request-id: 7c122b7e-38a4-4370-0d74-08df57a0cd8e
X-MS-Office365-Filtering-Correlation-Id: 3920771a-f27d-42bc-e0a2-08df57a0e0fa
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|18002099003|56012099006|3023799007|22082099003|261022075727099003|261021123027099003|261021121427099003|260925021311599003|260925022911599003|260925021911599003|10067099003|261028144727099003|261026140227099003|261009223027099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info-Original: MxD1Od/VI7BNZXmaIMheeEfwSgPXK45U/M3Ybs65xxO2yufC8JaW8kn4G4u22yNEONZZlFMQ3i9QH4zAee0ccQ5xG6u/qKK9/RCfWreBc0WeWGZqZ8viqI3G9p1wO7PtOTpA49z1pN0tOIvunYo4Z/ZJ0eoFoGsuq/lytbpoaavHdP+KywqdfdjCYenWAmk2ZuI5FKsXHKCYBsu5Rp3D49JhJQ+B3xpRap5/XO7bBlDfEg2XWnDnFQburFG6veoynxJvyVPGXErmL/W8yFR5Zr8JKx0tk3X3oJ6ajLtl8Eag65Xk00Itar+KBXsmakkWbPEaKxNcro07ZaulOXqxmjoT+9LEgs/YrDyAjOM+toFWBOgAJDMvMnmk6fHNxRBHAJhy1chagdkYsDqyDdtJ4quWVNzgnS8GfoSvPPkcscfoZBcfjNvdET1kp4YVyRRHeqCIFXx6OpqDWB0iZJKOMj4hIm2xxF7yB7O+5HDpR7EZARUqyI3oOY0KK41FhtKLnmbKJT+JGFdVnFIBlZoTo4SNKXK+JcZHjCMXnCFkW/9T7BLatuwUwndOezbnnaBQ1S0YCf0dub/q4ZvUd3KKU0PL0fWlSZER24gvub3SU23bFblwCzIt3ezhKlJCobp4kI0bMs7GgzyoeZtj71ED0McKrhS2eRRrXhAwkDm5i8Y=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(18002099003)(56012099006)(3023799007)(22082099003)(261022075727099003)(261021123027099003)(261021121427099003)(260925021311599003)(260925022911599003)(260925021911599003)(10067099003)(261028144727099003)(261026140227099003)(261009223027099003)(261102123227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: Lvn/48jaEFeBJ/VDpTNNRhiYCFsFE5FjvW+M9dgE++uPtO9bU1VPZWHZPngraltUJAI9Sr+1PGxz9a3002rTz9yUONGBxcWNE2oV2zKzzLpsisTqayF1qavWKZt14W5rYhqsNhXhe6H/nKyQs+OO/67g8CT5oHl2LifhWUKJ8mxle99KyOLdqz0OqbBpHhrWuQUahnHIHS2k1K0w6uUHYQGqwFGDzDIcMYQTxM/h5hBgJiNf+aHDH0LziqPEy9xJYcEy1/tPxufqay4iOfHSZR3Ou4+ZKyyZzkAz9+D0yKAwYmQ4dzOhBsmFerlh/3LaGgQ69WUZ3Cl/skkNEUlBuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR08MB10067
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: AM1PEPF000C1ADB.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 7c122b7e-38a4-4370-0d74-08df57a0cd8e
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|35042699022|376014|1800799024|14060799003|23010399003|82310400026|261028144727099003|260925021911599003|10067099003|260925021311599003|261026140227099003|261022075727099003|260925022911599003|56012099006|261021121427099003|261022105027099003|261102123227099003|261009223027099003|261021123027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 2t3KPd7YvlbfG7C7uJgJuRVXmKlf7NwsTgwgcl4h1SO7NVWgKrvXjKWDouWfPaiikeFUc1EaHqFRwaihQk/YiZ0fB6exqsDvM0cQFITnlZv7fDwDNkHh5BRr4KZg9IOdNj9UqaaEcZJicu5/lXt/BQF9bNX3Xi0bwUQC8vRAxH4e+cL6y6fXjh4OjoqrqXSlVRCdjJXEx55SmmAOX6meZr6uhGKmsi2yqHLy3OA2SDXiZkWpIxx0vdiTExMg4iKYW92zkSa8ajbhQffckv6p4bQeKCRBLNDZezVeUhOwcG131KBu7SIfcn2gqNHoe6GAQeCXdZqDC7I8ORwbY+fmJokLA85qZeW7GM+piNae93QZskK2T5edcwWrZTIMcwTs4yS9mFpprWlLaUH4Gb/8+ui+KC3VM0KBEyyOyX0pDkDkWNBx1h0LFKRMq4+1TJge/aCyjg5RPGTENBgs/T+bwr3i9+7tlV3jpbaAu+rhXUcc0aFAK4rpY9d06oVKMx39NBMOwFRX+7dpGvm5/RF5Ene8vLLGZV1AyjqVKk/gk0VxokeDV+AnbQ0vX64bJWIuS+jgFeql7KIypEQtyaXAMaECwOGkc/2YOeRU0G017Q5hDhL3uQ7YJJNr2xSmXN1qPIj1ganhq8BqlcTR7Nkdj/a24nKDTZ4Nzeg0cfkwbf77y8KwX5FvYETmo3tPlFwgi9dCmSfT3rkq5Rn9o8BXsQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(35042699022)(376014)(1800799024)(14060799003)(23010399003)(82310400026)(261028144727099003)(260925021911599003)(10067099003)(260925021311599003)(261026140227099003)(261022075727099003)(260925022911599003)(56012099006)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(261021123027099003)(18002099003)(22082099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: jQhhPEEVpx2DtRLVtlhgrtMzYKyRO6fcnZp1Bo8J6c/g+e+a/F5t9wuqQND0q1vgtzhMNHGxZ/WZbO7CrndpwnuzTrOZ16GdA4vH80FGDUKpgSvd5qzzXiaXHb/Xdzibldy2GW12R0DRW38YGiPNyPyCplZiyh/5KFATxoXQ1jaNUCXxfcyys7B4+o++8uiL4OJGnuOl/W7VDuTs77rfQwM27cu/1LFohMtV/CKrxCy/1qxyIVTLIksrFtOsA02OztILGWgyna3+pabrxMuTlKR1ykWY4njGm/xxQ47gC4ks4b3Y61DwqyHY0GRVKhp/nXQlOuq27bO2A+lelHZDjqAI2/tdqu5PLkUx/iVhAJuxzhkxYLsxBTcZNPe75JJFsMBvIYBiDNKOh9HZyA5eODtxsWu0RoLG6iLYNZlzH12pe7dCcQOhFrj4N9pLlrZg
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:07:38.9924 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3920771a-f27d-42bc-e0a2-08df57a0e0fa
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1ADB.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRZPR08MB11163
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

v15-AE moves the IRQ_CLEAR register from 0x4c to 0x48 and introduces
per-resource-group configs.

Add helper to clear IRQs depending on if the GPU supports partitioning
and set the coherency protocol for all available RGs.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
 .../drm/panthor/system/panthor_system_drv.c   | 52 ++++++++++++++++---
 1 file changed, 46 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/panthor/system/panthor_system_drv.c b/drivers/gpu/drm/panthor/system/panthor_system_drv.c
index ee1971178734..e076b1753da2 100644
--- a/drivers/gpu/drm/panthor/system/panthor_system_drv.c
+++ b/drivers/gpu/drm/panthor/system/panthor_system_drv.c
@@ -17,6 +17,7 @@
 
 #define AM_SYS_IRQ_RAWSTAT			0x40
 #define AM_SYS_IRQ_CLEAR			0x4C
+#define AM_SYS_IRQ_CLEAR_AE			0x48
 #define AM_SYS_IRQ_MASK				0x58
 #define AM_SYS_IRQ_STATUS			0x70
 #define   AM_SYS_IRQ_RESET_COMPLETED		BIT(1)
@@ -31,6 +32,9 @@
 #define   AM_SYS_CMD_HARD_RESET			0x11
 #define   AM_SYS_CMD_AW_RESET			0x12
 
+#define AM_SYS_CONFIG_BASE			0x1000
+#define AM_SYS_CONFIG_STRIDE			0x1000
+
 #define AM_SYS_AMBA_ENABLE			0x300
 #define   AMBA_COHERENCY_PROTOCOL_MASK		GENMASK(4, 0)
 #define   AMBA_COHERENCY_PROTOCOL_SET(regp, x)	FIELD_MODIFY(AMBA_COHERENCY_PROTOCOL_MASK, regp, x)
@@ -67,6 +71,27 @@ struct panthor_system {
 	atomic_t probed;
 };
 
+static void panthor_system_irq_clear(struct panthor_system *sdev, u64 mask)
+{
+	u32 reg = AM_SYS_IRQ_CLEAR;
+
+	if (!sdev)
+		return;
+
+	if (panthor_am_has_partitioning(&sdev->am_info))
+		reg = AM_SYS_IRQ_CLEAR_AE;
+
+	gpu_write64(sdev->iomem, reg, mask);
+}
+
+static u32 panthor_system_config_base(struct panthor_system *sdev, u8 rg_id)
+{
+	if (!panthor_am_has_partitioning(&sdev->am_info))
+		return 0;
+
+	return AM_SYS_CONFIG_BASE + (rg_id * AM_SYS_CONFIG_STRIDE);
+}
+
 static int panthor_system_regulator_init(struct panthor_system *sdev)
 {
 	struct regulator *regulator = NULL;
@@ -157,7 +182,7 @@ static int __panthor_system_reset(struct panthor_system *sdev, u32 cmd)
 	u64 val;
 
 	/* Clear stale RESET_COMPLETED IRQs before issuing reset */
-	gpu_write64(sdev->iomem, AM_SYS_IRQ_CLEAR, AM_SYS_IRQ_RESET_COMPLETED);
+	panthor_system_irq_clear(sdev, AM_SYS_IRQ_RESET_COMPLETED);
 
 	gpu_write(sdev->iomem, AM_SYS_COMMAND, cmd);
 
@@ -182,7 +207,7 @@ static int panthor_system_reset(struct panthor_system *sdev)
 		}
 	}
 
-	gpu_write64(sdev->iomem, AM_SYS_IRQ_CLEAR, AM_SYS_IRQ_RESET_COMPLETED);
+	panthor_system_irq_clear(sdev, AM_SYS_IRQ_RESET_COMPLETED);
 
 	return 0;
 }
@@ -195,17 +220,18 @@ static void panthor_system_coherency_init(struct panthor_system *sdev)
 		sdev->coherency_protocol = AMBA_COHERENCY_ACE_LITE;
 }
 
-static int panthor_system_coherency_set(struct panthor_system *sdev)
+static int panthor_system_rg_coherency_set(struct panthor_system *sdev, u8 rg_id)
 {
-	u32 reg_val = gpu_read(sdev->iomem, AM_SYS_AMBA_ENABLE);
+	const u32 base = panthor_system_config_base(sdev, rg_id);
+	u32 reg_val = gpu_read(sdev->iomem, base + AM_SYS_AMBA_ENABLE);
 	u32 new_val;
 
 	AMBA_COHERENCY_PROTOCOL_SET(&reg_val, sdev->coherency_protocol);
 
-	gpu_write(sdev->iomem, AM_SYS_AMBA_ENABLE, reg_val);
+	gpu_write(sdev->iomem, base + AM_SYS_AMBA_ENABLE, reg_val);
 
 	/* read-back to check if value is accepted */
-	new_val = gpu_read(sdev->iomem, AM_SYS_AMBA_ENABLE);
+	new_val = gpu_read(sdev->iomem, base + AM_SYS_AMBA_ENABLE);
 	if (AMBA_COHERENCY_PROTOCOL_GET(new_val) != sdev->coherency_protocol) {
 		dev_err(sdev->dev,
 			"Coherency protocol (%u) not supported by device (%u)",
@@ -217,6 +243,20 @@ static int panthor_system_coherency_set(struct panthor_system *sdev)
 	return 0;
 }
 
+static int panthor_system_coherency_set(struct panthor_system *sdev)
+{
+	const u8 rg_count = panthor_am_resource_group_count(&sdev->am_info);
+
+	for (u8 rg_id = 0; rg_id < rg_count; rg_id++) {
+		int ret = panthor_system_rg_coherency_set(sdev, rg_id);
+
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 static int panthor_system_suspend(struct device *dev)
 {
 	struct panthor_system *sdev = dev_get_drvdata(dev);
-- 
2.43.0

