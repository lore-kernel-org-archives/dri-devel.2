Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371E4606A33A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=arj4JbPR;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=arj4JbPR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C49A112411;
	Wed,  9 Dec 2026 16:16:24 +0000 (UTC)
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazon11013008.outbound.protection.outlook.com
 [40.107.162.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E68F6112411
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:16:12 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=EZfDPgEVNd3xHAtzAbuwon9dx3MUg5KWC9fE2vlA3Wg2R1Du1DMEHilLEiTNgXViTGMyiJ8sZLFzqUpt84EVVep9VFpe/LukCGJBUOfeX3tdnslEANk6ganvLrZcIptl1mo2wk63VBJpohscTQkyo+0k/KEkjRBERTnFxLkoo5gfJIRzUtZu4qdpoBUky8p5WJBgwWE0TltrbW9lnFn9ZfcJxoU3R4rkUppLSx9hi9SbdoXBvaTIbxwqT/go7zXOQSImxYS6L1OFi/TJsupGUKm6L5yB9HGkeoAdR1lon5LMDbS4bsaVkzmbA+dXTd5e4hyXC9Wexylu7kM85tMYyQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T1j+PNeWWnS9W7XMUoC01kJAdtLluz8UZTqzsvTacdw=;
 b=FPp5JPqqSn4uyni4uF0mu3KYYBgE6oTlNp+IzVBrmGq2fIIckWohWcDEje8p1cmD5xOz7MSlAbnKaoR+F8M35WMfWwSBWS56J+TN0XIdMmssYhjQfZDv35an2kchF3Cjn3uyww1t84NRdvRbo/xfvmMN707zcW/xLtC7aX5U++N64G6FEpANxg2//h0cK+y0wUAuuQyyVBEWvcgVIsLNYmdf1rtulvwvP6n8aRlq3dHDgniNqnGYJGFezIky7XrRiF2QX1C0op68NVe5B52hurCiqNPgLWPZjsrLTdRSSpQEYE/u4PqtdBDTzQCJaX1oPF75SKqfV5S3vpLpxfUxjA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T1j+PNeWWnS9W7XMUoC01kJAdtLluz8UZTqzsvTacdw=;
 b=arj4JbPR+QzfmW0VdQ837SGep6hr+XtEFM+K0SKtznp+jl4vQPADGCHYg9f9WdPS9pmVmx98Uqo8bAwXWJlOt0KxwRVZQscwI8s1u1AB1YSQdC7K/UzdZLUOj+LmIgAGx940Ooww5Fhd+DaYU76z6FNLamXWCXTYcMgvCT/J0EY=
Received: from AM8P251CA0017.EURP251.PROD.OUTLOOK.COM (2603:10a6:20b:21b::22)
 by PR3PR08MB5754.eurprd08.prod.outlook.com (2603:10a6:102:91::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 16:16:06 +0000
Received: from CPH1EPF00000529.eurprd05.prod.outlook.com
 (2603:10a6:20b:21b:cafe::8b) by AM8P251CA0017.outlook.office365.com
 (2603:10a6:20b:21b::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 16:16:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 CPH1EPF00000529.mail.protection.outlook.com (10.167.241.164) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 16:16:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Aj0tQs8PyQdxkloWgqThsoYIUWtO2B7jpKsMx6VqNfXJIkzVENZdhh0P9ER/NQsAblfbZ7R5/TNg4HVH26z8F+QYP0zI5UJ/jbajcY+WUSEqQZM4swJN0cU+nTRmBEXKghRi9kf6e+NxB3g/Cc1GxBY96rLqObpkAECIYbjfoFmKIp9Y1I8Wz2mJ5Ky6XEqxOoJTWHnJ9IF23NTqV909IM0plqEMH8cFAx1fvIAVduwq4nJO+K+FK8e2n68CqZflPNkzpnw9uOsxJ2islangl6j3jonf83UOnoUXSJ4fRQS31g275AIARgC3fCXWKkmhRUlYgH7l0KlCwur3ua4cDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T1j+PNeWWnS9W7XMUoC01kJAdtLluz8UZTqzsvTacdw=;
 b=qAloLJJqp9PzV8Ntr9/4TyPatbnEquS05wQKk3KNm0FMWBPBLegGzDf8emxuW6dVOd65XhAJfDUzTt+uahKhvXb5E5GpI6AmmnZCmFzDrJtOi4Sv47yHNbm7CD49rm+F280Si9SSvdhFhnvIrDF2SMZnsbvGZnjVaYx2D2OuyMMGRGyt4IJe/BUmUX4RGQXNoalqDUDyfbkSTNLfGMljjaFID1Wvs0ctMW685+twDTplUSftV7/2/wXjRwSrRQROB47RYUkBVGky/Gl/JX4+90Bz/3mwRVZUjqkU/65SzsydRLYjIALCpmM/2d1yQfvZqc0iftKiYU9z79CAMcEwlQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T1j+PNeWWnS9W7XMUoC01kJAdtLluz8UZTqzsvTacdw=;
 b=arj4JbPR+QzfmW0VdQ837SGep6hr+XtEFM+K0SKtznp+jl4vQPADGCHYg9f9WdPS9pmVmx98Uqo8bAwXWJlOt0KxwRVZQscwI8s1u1AB1YSQdC7K/UzdZLUOj+LmIgAGx940Ooww5Fhd+DaYU76z6FNLamXWCXTYcMgvCT/J0EY=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16) by DBBPR08MB6220.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 16:15:32 +0000
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2]) by MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:15:32 +0000
From: Karunika Choo <karunika.choo@arm.com>
To: dri-devel@lists.freedesktop.org
Cc: nd@arm.com, Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 linux-kernel@vger.kernel.org
Subject: [PATCH v3 00/17] drm/panthor: Add virtualization support for Mali v15
 GPUs
Date: Wed,  9 Dec 2026 16:14:52 +0000
Message-ID: <20261209161518.3540772-1-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0137.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:193::16) To MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MIWPR08MB568805:EE_|DBBPR08MB6220:EE_|CPH1EPF00000529:EE_|PR3PR08MB5754:EE_
client-request-id: 2e885382-0e6a-4c08-8a96-35efaa3f1608
request-id: 14c57c00-a709-4f3d-8919-08df560fa5fe
X-MS-Office365-Filtering-Correlation-Id: 5862c1e5-f41a-47bc-7254-08df560fba2d
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|10067099003|56012099006|261022075727099003|261022105027099003|261102123227099003|261009223027099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info-Original: RzIgosZnu8GCXAC74/SD5Irx6KsWhD8rm5XBQYRmZF87Mt/8yGU8LaONPkl8jOE0x9keVCQpuxzOMtDs0WJgJNy3IwvucC7T+FYxlOO+kvs44ARVyTbB973P3/Ao0OrdpaFArBqNiHY+q8Pn2jVKK6FPsiMp36JIkJwWPPrYY/J9Xkq/C1deAyfHNKeI4Hn6uSljZuGRyLpfaR5Dvtqnm6kQiWHsMwC8X87F43QGxOC27lIdyo+BE25JoU7rrkdz/6PnmMrfLqb1ItgKNDtHQFeNXQenrfFJ7b7fW6A4NlFN+cnPkUG8S+kieI2iA8Qaq/M5ozVb/ZutkYbcLIlj0l0WC9x7GouUSory0Qegx80B7mB3JZS2+L6fyXlXWwZfwywyiisxCCkGo5LPg10RlEmHcT++h57hCfESP/eVyy8LrzX5HGMabONBIEc5n81muRXYQhiFJToGAa3uKf4iyJu45SgbuPvG+oZxByM9xkpHWuLw0dsLEoc8LLpm1pcaCz5QHXewpQGviqBmofgsE0JZSl1i08qu9W/s8DRHUy9TUGUkcuB/CvLv7SvpuVUQ8wqWGFxG4M0+/Kz26LwaqVZh+WVk6ZitVKcUdRGCoUVSXU61BU8oTB9pdWjJzzdS
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(18002099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: OfzdXXR1nHu61ylFeQLP28F6tWJnxN9tr3c1HxrrqUFchxKhHm6DMRXIGnu46qu54LL4iwLyJ9GixYZU1cMkpskKI1mEUMttZUXuAgZQUjXB9LVTpevduSrR5uMzT845lAYA1E7hCw9mavCwyXInM7epTNfG9LEWh33yWCRdcEtE3ygq1X2Fxt7hhBSjJJ6pW2VBkF0joJlu+RBTHcXBv8YxWIrGmdce+BlmcKLi6MT6nlHSI0ahG9Vx+uC6kXttCCFkIIw4i1tbSN84ylx12HWRaTazQlWSwC3wGfzPd4wlCMoRhPoV34YiAQ6Ae4Ne2MgC38vTjBqOd4frvikOgA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR08MB6220
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: CPH1EPF00000529.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 14c57c00-a709-4f3d-8919-08df560fa5fe
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|14060799003|82310400026|1800799024|376014|36860700016|35042699022|23010399003|11063799006|6133799003|18002099003|3023799007|13003099007|10067099003|261028144727099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: ebpqnRWaFAcB5P0FWjTeBUUFkGLq86Jq1Pd750KFUr7uf25jxr9S6zjWcBuipua+GZYnoiUsyIWZ6jnwbHb7DT457gmfi5ZuEsERtW0cd10G1KwS+gDV64NM+9DEthYV71ftfA5IM98lHnGXXzQKII/0JYqrC42HyxSPrAU0D05FEhm+enD5ZDFMZnHduimg9niVT5iw61Vjl9++JKOUeo3s03mvWawxbbBwM7wB4HoDXfL1Dow/4AoWDXR01zz6fRiG6HCiJCtuQJSJGmwwGv9Zr/TwxL/hHj802REdQSaBcnCjgkQRFmQvtUrm8Cn4QklvCWUavDaqARtBL1Q9EZKWJIsC5C4+ug0I5eDnKiea5Q/rKdUK74NWKkVnrFp7J9D55EZLXIK0rCLO4OwOk2U1XHxkNJeU52v9lFjenUdOgbwkH005oOo0Txh24/ctBYruZF30nkbYlx2lmcLBxAFanMCFyE1zZxAQJaB4ZcbgZ4ZMW+MrM3rCo+zCfCGhqyIb99VPzQTQvpUw5bz+xyWZZggK2ukzi2rMHbRStMdk+pHf3E/k/fKTBJq0UDVzhmEBjD6loCHroqWA6PZQ218js6w/G83ZG8cA6w+cvSq7fe66XcamaqQCsVFs1xS4UNDo5AiiedFW94dyxqIp+0lyuqSgprRwHT33zLy6GzM=
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(14060799003)(82310400026)(1800799024)(376014)(36860700016)(35042699022)(23010399003)(11063799006)(6133799003)(18002099003)(3023799007)(13003099007)(10067099003)(261028144727099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: msyNNufPNr3m/jOczdETYcmozjuC+XK0Aw/jF3aZRBCaX4l0am9/iMku7S8tH+beRtQc4xRXVy+4B1ogw9FHXD/J8V2Zv2lhSsmfGKQYD3VOd3i/Ue+bV8Umutgg4DiwZEZjrHVLsNn79SrdIzxLyK7bZ3dwN/UXWUVu/bIfSuTFCqj9NbFYEJg9qW6qetSr0Kh6t2Z5CH561JYbU2Afz5uvV5OBNhcsm8wqRCIf3JPdzd8LhBxnI3nNGyJ+8RLSMW5+i0y3zbTJpSjYv7zLmN1ytiqiuggYFwpXThQa91hCvX8SQf8JazONnmA1tM8CO++pgBd62UTwkc232YYtkI06APgVIQOxeMmrJLIiLkF3OClKHXJ+qLSclOZ7odV/uRVjZs0SV3FalAdtZ7rlmMBztHVj8Dtku93CZ4x7knPgQpd8HCow1lF5Zs2M6ukL
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:16:05.6253 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5862c1e5-f41a-47bc-7254-08df560fba2d
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000529.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR08MB5754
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds HW-assisted para-virtualization support for Mali v15
GPUs to Panthor. It was split from the original Mali v15 series, whose
hardware enablement patches have since landed in drm-misc-next.

The arbitration driver assigns access windows to the GPU and schedules
access among them. Panthor requests a grant before resuming the GPU
and yields access on suspend.

base-commit: c157bf895df548f74ff90cc1ae63067ee5acac68

v3:
- Split the virtualization patches from the original Mali v15 series
  and rebase them on the hardware support merged into drm-misc-next.
- Combine the AM system and arbitration DT bindings into one patch.
  Describe assignments in separate nodes referenced by phandle and
  resource-group or partition-control ID. Add a partitioned GPU example.
- Update the arbiter to parse the new partition assignments. Reject
  duplicate or out-of-range partition-control IDs and malformed
  access-window masks.
- Configure AM system coherency from the DT DMA coherency setting,
  verify the selected protocol at probe, and restore it on resume.
- Quiesce access-window msg retries before power-down and restart
  them on resume. Recover from a missed window-close interrupt and
  avoid waiting for the window to close twice after a failed resume.
- Link to v2: https://lore.kernel.org/all/20261110153907.3241978-1-karunika.choo@arm.com/

Kind regards,
Karunika

Karunika Choo (17):
  dt-bindings: gpu: panthor: Add v15 virtualization driver schemas
  drm/panthor: Add AM_SYSTEM platform driver
  drm/panthor: Add AM_PARTITION_CONTROL support
  drm/panthor: Add AM message helpers
  drm/panthor: Add AM_RESOURCE_GROUP support
  drm/panthor: Add arbitration scheduler
  drm/panthor: Route arbitration events
  drm/panthor: Add AW assignment tracking
  drm/panthor: Handle partition control INVALID_COMMAND interrupt
  drm/panthor: Request AW to yield GPU access on idle
  drm/panthor: Add access-window support
  drm/panthor: Synchronize HW component PM transitions
  drm/panthor: Quiesce scheduler tick during system suspend
  drm/panthor: Route HW component PM through access windows
  drm/panthor: Tolerate access-window loss during HW waits
  drm/panthor: Prevent missed post-yield cleanup due to reset
  drm/panthor: Reset partitions before starting arbitration

 .../testing/sysfs-driver-panthor-arbitration  |  18 +
 .../gpu/arm,mali-gen5-am-arbitration.yaml     | 167 ++++
 .../gpu/arm,mali-gen5-am-assignments.yaml     | 152 +++
 .../bindings/gpu/arm,mali-gen5-am-system.yaml | 229 +++++
 MAINTAINERS                                   |   1 +
 drivers/gpu/drm/panthor/Kconfig               |  20 +
 drivers/gpu/drm/panthor/Makefile              |   3 +
 drivers/gpu/drm/panthor/arbitration/Makefile  |  15 +
 .../panthor/arbitration/panthor_arbitration.h |  73 ++
 .../arbitration/panthor_arbitration_drv.c     | 466 +++++++++
 .../arbitration/panthor_arbitration_sched.c   | 882 ++++++++++++++++++
 .../arbitration/panthor_arbitration_sched.h   |  45 +
 .../arbitration/panthor_partition_control.c   | 525 +++++++++++
 .../arbitration/panthor_partition_control.h   |  29 +
 .../arbitration/panthor_resource_group.c      | 373 ++++++++
 .../arbitration/panthor_resource_group.h      |  20 +
 drivers/gpu/drm/panthor/panthor_am_msg.h      | 182 ++++
 drivers/gpu/drm/panthor/panthor_aw.c          | 706 ++++++++++++++
 drivers/gpu/drm/panthor/panthor_aw.h          |  57 ++
 drivers/gpu/drm/panthor/panthor_device.c      | 110 ++-
 drivers/gpu/drm/panthor/panthor_device.h      |  44 +-
 drivers/gpu/drm/panthor/panthor_drv.c         |   8 +-
 drivers/gpu/drm/panthor/panthor_fw.c          |  20 +-
 drivers/gpu/drm/panthor/panthor_fw.h          |   2 +
 drivers/gpu/drm/panthor/panthor_gpu.c         |   4 +-
 drivers/gpu/drm/panthor/panthor_hw.c          |   8 +-
 drivers/gpu/drm/panthor/panthor_hw.h          |   2 +
 drivers/gpu/drm/panthor/panthor_pwr.c         |  34 +-
 drivers/gpu/drm/panthor/panthor_sched.c       |  21 +
 drivers/gpu/drm/panthor/panthor_sched.h       |   2 +
 drivers/gpu/drm/panthor/system/Makefile       |  13 +
 .../drm/panthor/system/panthor_system_drv.c   | 406 ++++++++
 32 files changed, 4605 insertions(+), 32 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-panthor-arbitration
 create mode 100644 Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-arbitration.yaml
 create mode 100644 Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-assignments.yaml
 create mode 100644 Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-system.yaml
 create mode 100644 drivers/gpu/drm/panthor/arbitration/Makefile
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.h
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_partition_control.c
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_partition_control.h
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_resource_group.c
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_resource_group.h
 create mode 100644 drivers/gpu/drm/panthor/panthor_am_msg.h
 create mode 100644 drivers/gpu/drm/panthor/panthor_aw.c
 create mode 100644 drivers/gpu/drm/panthor/panthor_aw.h
 create mode 100644 drivers/gpu/drm/panthor/system/Makefile
 create mode 100644 drivers/gpu/drm/panthor/system/panthor_system_drv.c

--
2.43.0

