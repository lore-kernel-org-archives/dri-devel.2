Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC14F606A323
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=deV2T77C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4231510F7F5;
	Wed,  2 Dec 2026 05:27:17 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012023.outbound.protection.outlook.com [52.101.43.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 31C4C10EA34;
 Wed,  2 Dec 2026 05:27:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sZ0aJubYS9dfo8TR+9XAasy6Q+lyPZFE6QggMz6pLLYI5IJ4RM7ffI5NgjhUQP/LteqOLSCsO36CfhgIcT0BiYm49U4PF4uF4HFiB7Rx+RPRXtEVNoO8V+aCLkkiscUfslTLEwBD/2tZJc3GOSrUHN0AXNI61UjqWzaZ+FqeUKKb/+GR23tbx5/btZ55cXqVVpiYmaEMfztyS/i6intNOxusFQDJTYj42S2T7ZRmLnOg+9y2CjkJww899dGKYHvGTg6PyZH5yeXZ8QQqefIE3QQToKnANROGvnvJPawAbAdFzkNIu3tcRcnxd2ZpU920tAWC4sJmV8tOC04nr2SU9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pHrYgFe28+OIrO1VV07JTS5fwkO4hDGS1o/s4baZstM=;
 b=vGLChtVnhGoj/EnDaXg0kjFdbMDoWtE4pJ4acTC2hJtFyAxUgUWHJXsFHaryMPmPC6MetMkEMxdqqtitUYsMlkg97Pv9oJNnNfiyjSG42oDTNx95Hu506R+0OU0b/0FuBYL9Dp1pu4gVaQzF3slJd0D/hYoMZUODyeMsnB33cEY+fmFrTW0Yvhp0fpZmojF3glg1YAwtf7GaQsWsiWjObgtYYqZXoDQZsNSJx0Ulej4LwiHQ32QtnJv9VTT4JgM16FjXEpYPlNGqa5iWYrjncwbCgXxsejokjdY89etpJLRa3FnD3m7lQzQcCCK5nKzmB6hqy3Wvg994lfHQHIQdmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pHrYgFe28+OIrO1VV07JTS5fwkO4hDGS1o/s4baZstM=;
 b=deV2T77C7zUjkwxOVeaguZXltZbMeCx1s/yBUYLWbCx/nGK/0b6ZpsgQV4s93HqH+Z0XPjv9s4HKmG2KLhuo9EGgE4RqwukgaN1l2GX7XekWD1wxphyHRoKOSXjxdYFdXKuM2BkrVQ7cLMPbQzozsXPBpKLIG7dlowr6WmTT3+wral32M2AtxPPMo0G3iqqWoL9NT+J5ZSBCp/W9+117soTIHgv+GQYc2hT3aZJtDI8wGTTbyzSZ1Tf+yb03AD27LOoh9traMi5Z7Clpa0LhZmbqdHYzCrOTBHWchp7uXq3AJcb8l30ZIfjIrUWrIGkMYqZMviqU3jOdD+VoD/3hag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by BN3PR12MB9595.namprd12.prod.outlook.com (2603:10b6:408:2cb::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 05:26:57 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:26:57 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:22 +0900
Subject: [PATCH 04/19] drm/nouveau: Program aperture field where necessary
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-4-758af3553ef6@nvidia.com>
References: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
In-Reply-To: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, Mikko Perttunen <mperttunen@nvidia.com>, 
 Thierry Reding <treding@nvidia.com>
X-Mailer: b4 0.16-dev
X-ClientProxiedBy: TYCPR01CA0169.jpnprd01.prod.outlook.com
 (2603:1096:400:2b2::12) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|BN3PR12MB9595:EE_
X-MS-Office365-Filtering-Correlation-Id: 21c0e8be-d89e-40f3-34d6-08df5034e22a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|10070799003|18002099003|22082099003|261009223027099003|261021121427099003|56012099006|11063799006|261021123027099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: b1vmt6swAlabp3OhiyjknPBhb2nxvJseGwa3N+3QIrzN7S+BmpKSCr1hTSrZcXe9iv4SuokSQ9oXmTts4lDXLHljoUqyuYtrZ/18EepJlJ/3e3ar1Gj3bddWzPW0JVXseofTuhMopTyXAvOXuhGZpDr1pl4UbB9He1H0SVGAF1GHU5k19of7qh4w0J988aYl63HmCnVvmt0Vwe71p5tOrXaQv8Mp4kOc1rbibrsSYXEQsWkxCZSV9p/jyfTd86Cvs7P3dYEkWdDfymUQcwwPnN65j4ckcho4JCLPOguW6CeV0neQk67c5RQ7Cbw6rZMH3aDbKbQabI08XgQZ1svuLokhQQoU81ApYtr85C0kyYzlwP8SvKdtsZmxrl9sflV9lD6pbq+l2TJrt97U625bAgIebe8KFBCP4+Xt4IhYfav7wknorcyyl21/+8rfe2F7PrCN6kPP7IBUAsUNgqYxGVnf/YqSEsmppfsZCPS/19Vlk79vmNFZp+gh0owBkqDOcqU1PtRO26w0924my1ww8tqorday1iM4SlVow15BIW9hD4rga30KTuyScreB8CU6zqTzrXXO5Oktmcpm+eRZI/K0EBGoWlZoWCdV81crZxElWxg97EdJD68YzHYDG/ozzmTWPCpBI53mS6aBV7gFcfsuAWB/yzrbTl2R6nuhJf4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(10070799003)(18002099003)(22082099003)(261009223027099003)(261021121427099003)(56012099006)(11063799006)(261021123027099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V3FybXQvWGpxMCt3S2QreDJ4S0hWeFcwNDA1ODBEZm5qbGVjYVAwRmhsaWcy?=
 =?utf-8?B?Vjdka20vZndVeHMvZ3B1WVRyWDlMWWlzbXhVdy90R1FjdG5Vd2JVL09oMTFN?=
 =?utf-8?B?cTJqOUtlSVZtUzRJaHZHMnA5emx4cFBYQzhWZDExSzZ3N3pTVi8xbnFzYVU0?=
 =?utf-8?B?cHRtODBlcGYvWm9WT2M2RjVGVU1MQjJWUFJIa2RlUHB2VWkvdWxYbkpkNFdv?=
 =?utf-8?B?Z2ZzY3dLOFZ5MEtEd2dEV0EzMjIxdHZvc1NKMjZJbUhWNU1DZUR4djVHcWQ2?=
 =?utf-8?B?NE1oaEdpeGtEMmM0bkxvM3RmNUtBeFNvVFEzVFc1ZWQydEdxLzU1ZVBWdGpZ?=
 =?utf-8?B?UW9SNkQ0NDdnbmFMNTAwM2R4ZGFxUW9XMjVPaEloR2lqczJST3U1L2dPWjhT?=
 =?utf-8?B?L2RVelU4RlhtSzVtRXdkS0tpRm5MZXIySTA2aXZTemZCODR0dS9EbWVzb2lN?=
 =?utf-8?B?ekJBMFNXSENLemFSa2k1R2UyZGJYWlloRmhnbHkxYnY5eERrTlFFNGZacG9X?=
 =?utf-8?B?NjVDcWk4YzlEdUhzWXNqbmliNkw5enVWOEhmOElBeXVtTERFV1hxRlB3bzJy?=
 =?utf-8?B?blB0VmdRZW85M21NQzZYWmhlVERzd2k4MXdvcnd1Z0x1THhTRFR5RVpkL1pm?=
 =?utf-8?B?dG5aNHJySWZnTVIvOEpJRmhNYWJ4RUJzRWJMbXdxdHF0ZE13UVlBdWVYT2Ri?=
 =?utf-8?B?ZW80TldaNEtGb3VXeWxWRXpkSG5CTW9rQVZBbGhJem1HT3lidmhldEVUUDFI?=
 =?utf-8?B?aUxna3V0ZE5oWmZVVUlTby8xYkFjYlhqcWx1VGpZbWZrZTEwTHBMTkVSUFZl?=
 =?utf-8?B?OXRObFcxaHBzQXNTSFpGSU1FdSt6NUYxKzU0S1h4dmlGL29RSDF1aXo3SnVN?=
 =?utf-8?B?ckRaMDd5elRrZGNkVUJJTW1kUGNudUlwd3FvV1p6OHpZeElDT056U1lsUjFQ?=
 =?utf-8?B?dXFPdGZYbHdxdUJDUXFQT0lpNzI4bUIrUVRtZWVVdXpoTWhEa3VwdHpDbTVM?=
 =?utf-8?B?Mk9EdEY0elI4Si9ValQ4U2JOYlVORUp2bSttM0NSangxekc4MzBNUm8vcWlU?=
 =?utf-8?B?N0F4VWIwOUR2eXA5SE9aeUVOcXlxWVdvVENxQ1pibmtSdVRDekdtVHlpdHJR?=
 =?utf-8?B?a0Vsdm81ejdkOFI0RDAxWnpQSDJQQzBneW1BTHBlLzY0NGlvc0tMaFUyelp0?=
 =?utf-8?B?VUhNRGZhemRNZFo5cUY4MWtERG95VkIwbUM0N1grdlhQbjZtaUFwZUVWR2lR?=
 =?utf-8?B?c2hiQ05FQ05paGk4cXRlTzFBRndERmg1cVZYUWhVZmJHYnJKQWJUNHZuYnJ0?=
 =?utf-8?B?Q2diTjZGNlUrNDREOFEydmsveW5HRlV2L1IxSUxtMFZ1Ui9QalFyVC80aGM3?=
 =?utf-8?B?SEI0bkQyZlhBK1dQbjg3dFhKR0R0TjFQZUhHZXh1OW11cVNuVGl6Qy9hNUxB?=
 =?utf-8?B?ZUxSd1pUNHZTb1pXRnIrdkNHaHV1UFBldm9ycTAwM1pWQ1RGcjY1czd2UXJB?=
 =?utf-8?B?RW5rN0F2bndQV01PbHNjNzRIWEtqUkJXZ1ZyMnZOMEdxK1h3cEovNWV2S21l?=
 =?utf-8?B?VHJPYWNyQldaUjRCb3FPeEdoWE5teXFOVjZibkFQQlQwVWpRKzZxZjNiQU1j?=
 =?utf-8?B?UnRmZTVhcEc4cmd5WjVOQk02VWZzREF3RmRSdVVLSlpMNndmWVhrN0xSQTVB?=
 =?utf-8?B?MDBDSUNRR1VLWG5JdFJOczVWbXk3NjdkeTBTdENSTUl5M2dwdHZMWk1ndHJ3?=
 =?utf-8?B?Um5FblRnb2dUR3J6Q09DeTljM0pIZnpXLzN6Vk5Vb2pmeFhCdjg2NXFSQU5M?=
 =?utf-8?B?QkNPVHFaMVovSVVlTUx3TS8xYzJJMG9Nc0oxSHhqcTNZTHJsMk8waTlwSERT?=
 =?utf-8?B?a1FVNzZSOW94Rk9Oc3AySEpxTzVjWWtJeWR1VE0vVG1lNGIvT0UwOWRPNmVS?=
 =?utf-8?B?UEQ4U0daMmxFMGpTZHVjVXM2MTlwN2ZMMXVNMlcveXBxNUJuV0wvUEdEd2dL?=
 =?utf-8?B?QVkxNTAxakVxaC8xZFVGWWdlbm5SWGlVaVd3OUJDMXVsOUswRERKYTNKdytM?=
 =?utf-8?B?Q2h5dGtYdTZtUFRTejdGWmljWi9MaEw0bXlKeEpETGNvUzZhaVJGdkV5UnpY?=
 =?utf-8?B?c0R6dkJLZno2VXlCUWNmOWF3M0MxZ1E2S1BqNHBYOTBwQVIrcFpCNEZLNXoz?=
 =?utf-8?B?RFd1aDJHcHN2WWJQRFRQR1gySUppcGpUZTRQRmpvdmcrU0Z3N1Y1RWpIMXl1?=
 =?utf-8?B?WnMwL1VhQlFid0Z0TWcvekZRVE9vOHByRWlKMVM3ZFFqUFo1MXJLQk1ZMUFE?=
 =?utf-8?B?d3NDdGJSenFVV01UaHV4M013d2xTZExWaTVjSlo1TWFMc0hrRXhJM3RORVJ5?=
 =?utf-8?Q?1nSKIr3xfzi8PfLjpqAfYlk+xsS5DUMYJ8237sC1uNmSy?=
X-MS-Exchange-AntiSpam-MessageData-1: bSaggJRaoK/wnQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21c0e8be-d89e-40f3-34d6-08df5034e22a
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:26:57.4878 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v+z0b+YVIZwU1r6w2nHItBlpsQztGBHqlx5f3zRZV5BTI/uXBiFpgaXQ/KW9R2sWxQKgg0JD50qyKaSN8OVlpQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN3PR12MB9595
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thierry Reding <treding@nvidia.com>

Some registers and instance block entries need the aperture to be
programmed correctly. This is important on recent Tegra GPUs where
the GPU actually checks the value of this field and faults if an
invalid aperture is programmed.

For example GV11B no longer supports VRAM and all memory is already
allocated from system (coherent or non-coherent), so make sure to
also program the right aperture.

Link: https://lists.freedesktop.org/archives/nouveau/2019-September/033800.html
Signed-off-by: Thierry Reding <treding@nvidia.com>
Co-developed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c | 7 +++++--
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gv100.c | 8 ++++++--
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.c  | 8 ++++++--
 3 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c
index fc1f65e54c46..4248eed29463 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c
@@ -64,8 +64,10 @@ void
 gk104_chan_bind_inst(struct nvkm_chan *chan)
 {
 	struct nvkm_device *device = chan->cgrp->runl->fifo->engine.subdev.device;
+	const u32 aperture = nvkm_memory_aperture(chan->inst->memory);
 
-	nvkm_wr32(device, 0x800000 + (chan->id * 8), 0x80000000 | chan->inst->addr >> 12);
+	nvkm_wr32(device, 0x800000 + (chan->id * 8),
+		  0x80000000 | (aperture << 28) | (chan->inst->addr >> 12));
 }
 
 void
@@ -83,9 +85,10 @@ gk104_chan_ramfc_write(struct nvkm_chan *chan, u64 offset, u64 length, u32 devm,
 {
 	const u64 userd = nvkm_memory_addr(chan->userd.mem) + chan->userd.base;
 	const u32 limit2 = ilog2(length / 8);
+	const u32 target = nvkm_memory_aperture(chan->userd.mem);
 
 	nvkm_kmap(chan->inst);
-	nvkm_wo32(chan->inst, 0x08, lower_32_bits(userd));
+	nvkm_wo32(chan->inst, 0x08, lower_32_bits(userd) | target);
 	nvkm_wo32(chan->inst, 0x0c, upper_32_bits(userd));
 	nvkm_wo32(chan->inst, 0x10, 0x0000face);
 	nvkm_wo32(chan->inst, 0x30, 0xfffff902);
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gv100.c b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gv100.c
index d7f046c03cfd..f30fe0c17f1e 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gv100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gv100.c
@@ -42,9 +42,10 @@ gv100_chan_ramfc_write(struct nvkm_chan *chan, u64 offset, u64 length, u32 devm,
 {
 	const u64 userd = nvkm_memory_addr(chan->userd.mem) + chan->userd.base;
 	const u32 limit2 = ilog2(length / 8);
+	const u32 target = nvkm_memory_aperture(chan->userd.mem);
 
 	nvkm_kmap(chan->inst);
-	nvkm_wo32(chan->inst, 0x008, lower_32_bits(userd));
+	nvkm_wo32(chan->inst, 0x008, lower_32_bits(userd) | target);
 	nvkm_wo32(chan->inst, 0x00c, upper_32_bits(userd));
 	nvkm_wo32(chan->inst, 0x010, 0x0000face);
 	nvkm_wo32(chan->inst, 0x030, 0x7ffff902);
@@ -183,8 +184,11 @@ gv100_runl_insert_chan(struct nvkm_chan *chan, struct nvkm_memory *memory, u64 o
 {
 	const u64 user = nvkm_memory_addr(chan->userd.mem) + chan->userd.base;
 	const u64 inst = chan->inst->addr;
+	const u32 userd_aperture = nvkm_memory_aperture(chan->userd.mem);
+	const u32 inst_aperture = nvkm_memory_aperture(chan->inst->memory);
 
-	nvkm_wo32(memory, offset + 0x0, lower_32_bits(user) | chan->runq << 1);
+	nvkm_wo32(memory, offset + 0x0, lower_32_bits(user) | (userd_aperture << 6) |
+		  (inst_aperture << 4) | (chan->runq << 1));
 	nvkm_wo32(memory, offset + 0x4, upper_32_bits(user));
 	nvkm_wo32(memory, offset + 0x8, lower_32_bits(inst) | chan->id);
 	nvkm_wo32(memory, offset + 0xc, upper_32_bits(inst));
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.c
index 6950801d2e03..1e353e9ad57e 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gf100.c
@@ -54,7 +54,9 @@ gf100_bar_bar1_init(struct nvkm_bar *base)
 	struct nvkm_device *device = base->subdev.device;
 	struct gf100_bar *bar = gf100_bar(base);
 	const u32 addr = nvkm_memory_addr(bar->bar[1].inst) >> 12;
-	nvkm_wr32(device, 0x001704, 0x80000000 | addr);
+	const u32 aperture = nvkm_memory_aperture(bar->bar[1].inst);
+
+	nvkm_wr32(device, 0x001704, 0x80000000 | (aperture << 28) | addr);
 }
 
 struct nvkm_vmm *
@@ -75,9 +77,11 @@ gf100_bar_bar2_init(struct nvkm_bar *base)
 	struct nvkm_device *device = base->subdev.device;
 	struct gf100_bar *bar = gf100_bar(base);
 	u32 addr = nvkm_memory_addr(bar->bar[0].inst) >> 12;
+	const u32 aperture = nvkm_memory_aperture(bar->bar[0].inst);
+
 	if (bar->bar2_halve)
 		addr |= 0x40000000;
-	nvkm_wr32(device, 0x001714, 0x80000000 | addr);
+	nvkm_wr32(device, 0x001714, 0x80000000 | (aperture << 28) | addr);
 }
 
 static int

-- 
2.56.1

