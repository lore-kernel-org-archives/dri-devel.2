Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC5D606A325
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:28:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mKmFM++3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E52A10F80C;
	Wed,  2 Dec 2026 05:28:04 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011035.outbound.protection.outlook.com [52.101.52.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 217EB10E93D;
 Wed,  2 Dec 2026 05:27:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LbQM3QW6Ob2ya01UrTobw/jx7JvstCpwnYalVBVLtS/O0VETn8JZuN3G6mo4TcrbwH81cc5akE3x0gX+rTJooAHVIFo5vr89jODW9rzUnBrCrY+aCAuAJeLvy/XW7LSZcTCq2CwY6NFJ2QFZL1s7W2nfeVO+XiaWN6PoVm65LgpX+o1ppOi21cyfZft+J3oMhESRh4VhdmyDHET57pF/3Dp+lubH+YQoH4TVEo+c2q6bWKuqHoal7iy7X/fPFIKRs3FTkkuc/0l6uj+wxCbHFbih75anJ0qgH7dis1UM2/7G8Y16adVAR/p0nCMF/GuDJqqZGYriyp/oPXItgqZmvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fX6v04hVl5cQpUXZBKbCyB92ZoJNPNLv4sypmL4Sz1g=;
 b=IuyZ1kkTVt/5bNW+b7PtNuTzkGjbiQd3gxilEiIzAMp675/KK5xbzJgjlisTm7IO5bq7e9cz4uyt/orgXwnV64Q7fP/OHm6KIMK4Ctb4+gqABRsjkRxPcgOa8fhKC7VmdFfqBD1FCfNzIZsifo7mrWN4lAZgR6JP/3Z6g5ztB69Oz0p5YQRXWPpl3AfwDw2xAhO/nquDQAi4p8D7o2IvhXDIeWZeDtpcqir8STqf6QbHsNCEJbv7r9i5eZTggaCiUD89TxbzuKVXs3sPa03h4yuJUXuSkpx8h9OxqxOyQTQebppC5+U4NreqeAJEWAzKFZtl/TjEcDMcPcPVp9Ce6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fX6v04hVl5cQpUXZBKbCyB92ZoJNPNLv4sypmL4Sz1g=;
 b=mKmFM++3EQJEAX0Dp5SOUQW28CgqBa1o9X2ezrZTqo2NPnzZNl/2S1XlsDIl3z5E5lESizAkEjgbyTk8/3B6qwqPhG9C6ru62GrD9iS834xf1MBQAwdw74rDyvtDpFP7subK9cdgeeFn2OMH3aCTDQ5woWfjCuAcqbtVFtZh30gjzYus7j+feELKT/Ij/ObOdctGxPRcKXlvYYbMkcRj8J8SAnj96cCjAT1YOOcNARNjfbIpTXbtg40mAns6lIWzvTyFvm7mFdNLG+0QqCn5slkmu7XA9ksUH2StIjFydvTj/Z8xRJ3+SPCoFnRMGnyR09Luz6oKaYN8MDh/AHSpIQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by DM4PR12MB5819.namprd12.prod.outlook.com (2603:10b6:8:63::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:27:45 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:27:45 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:35 +0900
Subject: [PATCH 17/19] drm/nouveau: Add GR firmware and context support for
 GV11B
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-17-758af3553ef6@nvidia.com>
References: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
In-Reply-To: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, Mikko Perttunen <mperttunen@nvidia.com>
X-Mailer: b4 0.16-dev
X-ClientProxiedBy: TY4PR01CA0018.jpnprd01.prod.outlook.com
 (2603:1096:405:2bf::7) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|DM4PR12MB5819:EE_
X-MS-Office365-Filtering-Correlation-Id: 3eabab0b-8f4e-4bbe-ae96-08df5034fe99
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|7416014|23010399003|10070799003|22082099003|10067099003|56012099006|261022075727099003|261026140227099003|261026121527099003|261022105027099003|261022113327099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261009223027099003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info: xqoDillNxm1P8DovM9Lc1hBoKjjFUYHXiuz1RQyH/a59feV4efHXyJCqm6v9C0eXMusfbgavhdzzSiueejfPEGLx7rHZVbYn0QGbX9HYDtiwUV2QSJcN2+sGR0BF+jbcJcSD9JfVoMzq3bArdqQmakigbr8FXaHiC+Xwt1/7RbX2QW69AHl4UnvQLgIeopgBIPXw06CU0+Nd1rq0xuJaRWxIN/dzWlpbGQN5vMwNah5eFHQLUm+NVRprGZdybMmT7J1R6aYbRQjYZgWFw6fhkcHvpUPUyTbg96E2rnSbzoOLenotnAi9lwyKwptDuBlCGP8uLJWcNWo/dHkSnxHrzF7329Gai09dq0e6EZboiC1KUCbbKXVwQGZQVoT0kO4if9OGJB0chCh8/h3yeRQdb4AbxA1ODouzTeLKB+q0yMDN1fC3+cdi4ki1Ye7pfUB/lLBuOpeAFnoegHcc2iWteh551zX1vvKvtnQb8NW1ZcFdsJbzECVIsnanDdape2iEdrUJVfy+0XBiyMU8mOY6pXg0RK0ZAk06REtPG7FZsgEwMRu+VXUox6jg2PGYdgcBD+x8zgYBplT6TTRpacF17sDU8o7GlXcdR/2zvSdV/PQhMi3CP37VPpdAq0h45ZkfqDFvGL/Aw8TFs7N4vUtABhwBO1B1SFanm5us+Lb8Yis=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(10070799003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022113327099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261009223027099003)(11063799006)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YlVydTV5bDVkSm5lS3pVTFVHNHZmbjhuUnF1TnU1SVBVdVdDWVdZUThYWUwr?=
 =?utf-8?B?NnJKVFlTem5Hc1k1YTdKMjIrTjQwVlU3Q1Q4a1FNWSs0NHNxVTUyZXZwZ1lR?=
 =?utf-8?B?Y2dyNjM4cTBPUEk3T3BZTDg4UWRTQ09VZFJDZjlHUXFmV2lXcjZJNTBZcDNY?=
 =?utf-8?B?bkI4WXExYWlFbmFXVGUrYmtkalo1c1h0VElLaVJGWFNHVW42RWZYaTAwZHdP?=
 =?utf-8?B?UloxQm5pekwzZ0s3ejVHSWdIaHRma0pJV1p1Nk5TeDVLcmo2allaa3JJOHdX?=
 =?utf-8?B?ZEZLV2l0Z3BpdzIwOEJyandTc0xLL1RINjZyZHY0NEcxQkYzN3hha0RjeGZy?=
 =?utf-8?B?Nk9TWkRuRGdkSzFEOFdtSXUxd2JVWU1lRkJNNmJlNFZaTFpOLzlyaUJ3UlVw?=
 =?utf-8?B?RkQxa0cwUnlSTTZBRzlEbjR5RnRLWTAzT2FSenQ0Y1hhaVZuenV3N2pvQ0hC?=
 =?utf-8?B?N1FCSlc5UTZ2QUsxUHpRRzl3QWFTUXVobHZWT2VPZjBJWVJJZUEzREszUzBu?=
 =?utf-8?B?eUM1eEpmWS82dXd6cjl6SVY3Y1BjWEhJZnhrYUI0RkFNcVV4ajFEK2NhTG05?=
 =?utf-8?B?L215ZHl1YnhHRWpVd3VqdDRFOEQxUGtEaU8yZGdWWWxPN09senpZRERyck1t?=
 =?utf-8?B?TTc5Mk1HZXFPZStiTEdIY2gwM3hMUHFZRjh3N0tDbXRaNzJKREo1N2I4czgv?=
 =?utf-8?B?WmZuWDJMb291dzJ3RTVBeDgzME5TbEc0dldjOFowSkxJTGR2dnNXS1ExaWhR?=
 =?utf-8?B?REF2ZUxITFBLQ1JZRXlLSXlzN3hESzdJcTJaMk1ZQUtNSWlQS1hoZEk2bFdy?=
 =?utf-8?B?RXJjMzdZcFZSTTR3eFhPMkZ2di9jYWQ2UFhJdS9jOS9Bd2ZVYnZWa1VqK2s3?=
 =?utf-8?B?bVVmbmpJQjJPazcxK28vb3hEeUlxcy8zam9qUFJTUGZSclh6TGs4TVF1eEZw?=
 =?utf-8?B?TEltTHFhU2o5OFNqSXUyOFZTOTZZUU9NV3AzL0ZISzNrUUE2c1AyL3JNVmZG?=
 =?utf-8?B?c3FWbDQ4bWRoQ0Nmdnhhb2RvMjVUMnRKWjlpMlZRZURxNDBPTytESFI0ZXFD?=
 =?utf-8?B?UnJFV2VIYzNpSVljaWJkU01KZGxNekNOTDNsVHpHNkwrK3B1UStEbFRUZlhW?=
 =?utf-8?B?Qzh0SCtKTkVHL1NMRndOaWJoV0UvS2doQS96QWhZSG9vU2lvM1h6QjVpQkVL?=
 =?utf-8?B?SnFmM2ZVbDFETnlSZ1F5RitRMlQ1Y3diY2x2WVM3SlBtZW5FZGdFeWFSdmdq?=
 =?utf-8?B?clVIWlpUYk4zTVQzYUZzdEJjc215WkJLMTdtRWprR1g5M0ppQ3VTeG5oNmxl?=
 =?utf-8?B?Zk1RMHo0V2IyMHZYcFByenRIZjd4MThYbEpQdzgvTlR4Y094SEtwM2NMYUxF?=
 =?utf-8?B?dTlZSlZ1S3BiY2d4dmRBQzh5QjEvbTJGUW1zR1NSREZ4TWJ4UlZwM2F0b01D?=
 =?utf-8?B?S09SNmFPUEt4WmlLUE1TZjcvY2llMmN1ZEVicThFejQ2a2xWWUdWQXVONVd0?=
 =?utf-8?B?cFdFTnJwZWpqMU1CaU9xNlYxVlpWZXdHeS81QmRwZjJGU29XOE5YcFpDL1B2?=
 =?utf-8?B?bVpieFNIa3NjY0RkVCtBNHRlMUo5L3ZidGdodnR5VEVYMGVldFhxWjZWSXZZ?=
 =?utf-8?B?MEx3bmZPVm9xVDBqQmNEdHNKU2xWa3hJVE8wNTJib2lGRGhwOUxML3YwcXNy?=
 =?utf-8?B?MHUyNklEcC96dUtocjkvb2Z1QVdkRjJMMGxJdnJGN1E0bXNtdjBvdGplaGtx?=
 =?utf-8?B?T3FoK1hjNU5VWkdIQlVxYndTOTM3ZDBvRnZVT1orNFZZcHJmdUdKZHIzdWhP?=
 =?utf-8?B?dWZPV1RWNzNVMW5aYUVqTUpGNmkvbCtCUldGekRtTGJyS2NQTFI2R2tMTkxV?=
 =?utf-8?B?UkcxVTFibnQzQ001VHgwS2FQRlFKbXk5RVpCb3FDZXpXNmROa1VyOXpDMk1H?=
 =?utf-8?B?b25IanpnZUVSOXBOT3pOWkVhYkdXZE1JTnhyakpSYjVRTm80R1UxTzlPd3I3?=
 =?utf-8?B?ZjY0S0lEU3dJWklMZEx2NjhqWmxDbHBOWEMxNEpaMVVUV1VEdFlMNTNEeXpH?=
 =?utf-8?B?VGV1YlVITmZJeWV3czRWYVZiR3B0aWtYVXNGSCtHalk5dnFoS05mS3NUcG5j?=
 =?utf-8?B?Y3pMTFA5VFEvZjdEcWgrOE5VYmZNMWUxNjExanpuWVhndlQrUkgraDNHK2dH?=
 =?utf-8?B?eXAyMmszZEw2TzRWZ1BFWHlCY1ZLMXd4Z1VINUZOb2ZIOG03dnhqdUxvUFl3?=
 =?utf-8?B?UGZyQVNWNFJiSnhaUW9Ia2xVZ3pJWElpc2pUM1VLUjZ3MTFUOThYL2lSa09G?=
 =?utf-8?B?MFBPZlRhcUJZTUJXanZaVGtzeERoS0dhZGlFRWRscUNVK2dETENXQ213VkFm?=
 =?utf-8?Q?3+XUzxNVZfOB5LGnXo0HF6lMDpsnoNSxjup7ZV/C/70aV?=
X-MS-Exchange-AntiSpam-MessageData-1: /ea0KbjaJcd8lA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3eabab0b-8f4e-4bbe-ae96-08df5034fe99
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:27:45.2054 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BYFUQVYTIFqrgCkJDXZv7c+6Lqrs5e5D9MqTZcImcRwKZmpeKFH9MYo2icbK0HN9e7BDQ2MHMYEkqt48u0GsiQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5819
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

Add GR firmware and context support for GV11B using existing
implementations, while enabling FECS watchdog init acknowledgement.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/include/nvkm/engine/gr.h  |   1 +
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c |   1 +
 drivers/gpu/drm/nouveau/nvkm/engine/gr/Kbuild     |   1 +
 drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgf100.h |   1 +
 drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgv100.c |   2 +-
 drivers/gpu/drm/nouveau/nvkm/engine/gr/gv11b.c    | 113 ++++++++++++++++++++++
 6 files changed, 118 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/engine/gr.h b/drivers/gpu/drm/nouveau/include/nvkm/engine/gr.h
index 490ce410f6cb..91464dac2a90 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/engine/gr.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/engine/gr.h
@@ -72,6 +72,7 @@ int gp107_gr_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct n
 int gp108_gr_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_gr **);
 int gp10b_gr_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_gr **);
 int gv100_gr_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_gr **);
+int gv11b_gr_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_gr **);
 int tu102_gr_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_gr **);
 int ga102_gr_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_gr **);
 #endif
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
index 6b017eadad67..472fb3bc6f40 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
@@ -2355,6 +2355,7 @@ nv15b_chipset = {
 	.ce       = { 0x00000007, gv100_ce_new },
 	.dma      = { 0x00000001, gv100_dma_new },
 	.fifo     = { 0x00000001, gv100_fifo_new },
+	.gr       = { 0x00000001, gv11b_gr_new },
 };
 
 static const struct nvkm_device_chip
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/gr/Kbuild b/drivers/gpu/drm/nouveau/nvkm/engine/gr/Kbuild
index b5418f05ccd8..c61729d515e5 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/gr/Kbuild
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/gr/Kbuild
@@ -39,6 +39,7 @@ nvkm-y += nvkm/engine/gr/gp107.o
 nvkm-y += nvkm/engine/gr/gp108.o
 nvkm-y += nvkm/engine/gr/gp10b.o
 nvkm-y += nvkm/engine/gr/gv100.o
+nvkm-y += nvkm/engine/gr/gv11b.o
 nvkm-y += nvkm/engine/gr/tu102.o
 nvkm-y += nvkm/engine/gr/ga102.o
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgf100.h b/drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgf100.h
index de161e7a04aa..76096d1f5a19 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgf100.h
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgf100.h
@@ -160,6 +160,7 @@ void gv100_grctx_generate_attrib_cb(struct gf100_gr_chan *, u64, u32);
 void gv100_grctx_generate_attrib(struct gf100_gr_chan *);
 void gv100_grctx_generate_rop_mapping(struct gf100_gr *);
 void gv100_grctx_generate_r400088(struct gf100_gr *, bool);
+void gv100_grctx_generate_sm_id(struct gf100_gr *, int, int, int);
 
 void tu102_grctx_generate_unknown(struct gf100_gr_chan *, u64, u32);
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgv100.c b/drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgv100.c
index 957ea9d6bad4..9e25534c82ff 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgv100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/gr/ctxgv100.c
@@ -156,7 +156,7 @@ gv100_grctx_generate_r400088(struct gf100_gr *gr, bool on)
 	nvkm_mask(device, 0x400088, 0x00060000, on ? 0x00060000 : 0x00000000);
 }
 
-static void
+void
 gv100_grctx_generate_sm_id(struct gf100_gr *gr, int gpc, int tpc, int sm)
 {
 	struct nvkm_device *device = gr->base.engine.subdev.device;
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gv11b.c b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gv11b.c
new file mode 100644
index 000000000000..310aa49dadf3
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gv11b.c
@@ -0,0 +1,113 @@
+// SPDX-License-Identifier: MIT
+
+#include "gf100.h"
+#include "ctxgf100.h"
+
+#include <nvif/class.h>
+
+static const struct gf100_grctx_func
+gv11b_grctx = {
+	.unkn88c = gv100_grctx_unkn88c,
+	.main = gf100_grctx_generate_main,
+	.unkn = gv100_grctx_generate_unkn,
+	.bundle = gm107_grctx_generate_bundle,
+	.bundle_size = 0x3000,
+	.bundle_min_gpm_fifo_depth = 0x302,
+	.bundle_token_limit = 0x380,
+	.pagepool = gp100_grctx_generate_pagepool,
+	.pagepool_size = 0x20000,
+	.attrib_cb_size = gp102_grctx_generate_attrib_cb_size,
+	.attrib_cb = gv100_grctx_generate_attrib_cb,
+	.attrib = gv100_grctx_generate_attrib,
+	.attrib_nr_max = 0x800,
+	.attrib_nr = 0x800,
+	.alpha_nr_max = 0x800,
+	.alpha_nr = 0x800,
+	.gfxp_nr = 0x1100,
+	.sm_id = gv100_grctx_generate_sm_id,
+	.rop_mapping = gv100_grctx_generate_rop_mapping,
+	.dist_skip_table = gm200_grctx_generate_dist_skip_table,
+	.r406500 = gm200_grctx_generate_r406500,
+	.gpc_tpc_nr = gk104_grctx_generate_gpc_tpc_nr,
+	.smid_config = gp100_grctx_generate_smid_config,
+	.r400088 = gv100_grctx_generate_r400088,
+};
+
+static const struct gf100_gr_func
+gv11b_gr = {
+	.oneinit_tiles = gm200_gr_oneinit_tiles,
+	.oneinit_sm_id = gv100_gr_oneinit_sm_id,
+	.init = gf100_gr_init,
+	.init_419bd8 = gv100_gr_init_419bd8,
+	.init_gpc_mmu = gm200_gr_init_gpc_mmu,
+	.init_vsc_stream_master = gk104_gr_init_vsc_stream_master,
+	.init_zcull = gf117_gr_init_zcull,
+	.init_num_active_ltcs = gf100_gr_init_num_active_ltcs,
+	.init_rop_active_fbps = gp100_gr_init_rop_active_fbps,
+	.init_swdx_pes_mask = gp102_gr_init_swdx_pes_mask,
+	.init_fecs_exceptions = gp100_gr_init_fecs_exceptions,
+	.init_ds_hww_esr_2 = gm200_gr_init_ds_hww_esr_2,
+	.init_sked_hww_esr = gk104_gr_init_sked_hww_esr,
+	.init_ppc_exceptions = gk104_gr_init_ppc_exceptions,
+	.init_504430 = gv100_gr_init_504430,
+	.init_shader_exceptions = gv100_gr_init_shader_exceptions,
+	.init_rop_exceptions = gf100_gr_init_rop_exceptions,
+	.init_exception2 = gf100_gr_init_exception2,
+	.init_4188a4 = gv100_gr_init_4188a4,
+	.trap_mp = gv100_gr_trap_mp,
+	.fecs.reset = gf100_gr_fecs_reset,
+	.fecs.watchdog_timeout_ack = true,
+	.rops = gm200_gr_rops,
+	.gpc_nr = 1,
+	.tpc_nr = 4,
+	.ppc_nr = 2,
+	.grctx = &gv11b_grctx,
+	.zbc = &gp102_gr_zbc,
+	.sclass = {
+		{ -1, -1, FERMI_TWOD_A },
+		{ -1, -1, KEPLER_INLINE_TO_MEMORY_B },
+		{ -1, -1, VOLTA_A, &gf100_fermi },
+		{ -1, -1, VOLTA_COMPUTE_A },
+		{}
+	}
+};
+
+static int
+gv11b_gr_load(struct gf100_gr *gr, int ver, const struct gf100_gr_fwif *fwif)
+{
+	int ret = gm200_gr_load(gr, ver, fwif);
+
+	if (ret)
+		return ret;
+
+	return gk20a_gr_load_net(gr, "gr/", "sw_veid_bundle_init", ver,
+			      tu102_gr_av_to_init_veid, &gr->bundle_veid);
+}
+
+#if IS_ENABLED(CONFIG_ARCH_TEGRA_194_SOC)
+MODULE_FIRMWARE("nvidia/gv11b/gr/fecs_bl.bin");
+MODULE_FIRMWARE("nvidia/gv11b/gr/fecs_inst.bin");
+MODULE_FIRMWARE("nvidia/gv11b/gr/fecs_data.bin");
+MODULE_FIRMWARE("nvidia/gv11b/gr/fecs_sig.bin");
+MODULE_FIRMWARE("nvidia/gv11b/gr/gpccs_bl.bin");
+MODULE_FIRMWARE("nvidia/gv11b/gr/gpccs_inst.bin");
+MODULE_FIRMWARE("nvidia/gv11b/gr/gpccs_data.bin");
+MODULE_FIRMWARE("nvidia/gv11b/gr/gpccs_sig.bin");
+MODULE_FIRMWARE("nvidia/gv11b/gr/sw_ctx.bin");
+MODULE_FIRMWARE("nvidia/gv11b/gr/sw_nonctx.bin");
+MODULE_FIRMWARE("nvidia/gv11b/gr/sw_bundle_init.bin");
+MODULE_FIRMWARE("nvidia/gv11b/gr/sw_method_init.bin");
+MODULE_FIRMWARE("nvidia/gv11b/gr/sw_veid_bundle_init.bin");
+#endif
+
+static const struct gf100_gr_fwif
+gv11b_gr_fwif[] = {
+	{  0, gv11b_gr_load, &gv11b_gr, &gp108_gr_fecs_acr, &gp108_gr_gpccs_acr },
+	{}
+};
+
+int
+gv11b_gr_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst, struct nvkm_gr **pgr)
+{
+	return gf100_gr_new_(gv11b_gr_fwif, device, type, inst, pgr);
+}

-- 
2.56.1

