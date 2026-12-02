Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E08D606A323
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=i8IPOibR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C631710F1BD;
	Wed,  2 Dec 2026 05:27:58 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011035.outbound.protection.outlook.com [52.101.52.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D779E10E93D;
 Wed,  2 Dec 2026 05:27:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V2kVTnWFACYs1exAuHX43PKz+VlpqTA/B9LJ7NbymcUa4M7ZwGulSBwocGPpCFW1eAFqlhk1XNe79nrDvLsIk5bcG1c6sn0JBVK4ZSmHUjHDJaoqXHzdZ7nShaKvkPf6f7upywh1QZnVYn6XNOBwt8rH0pQXAOTuCtQincbjuqu4C7P3eT52ExI/JgFk6T1ehqBWuYxsKhuorw+0MXLIHn+RNmhawVLip2rzXNp+/U9TBRHCcj3F5WImO4sGasP6SCROUqEnmc4yOp0+WW8kNT2/Aoup38KDK4oBUf25hRYyyudONGoBgwTCg6BJKMMhcOsj1xJxniH9JnOQTni+tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Vh5bVsa4uDQ5dn/tWYLQvk+HFXqfQbjilrZlDq/m08w=;
 b=bNvWo9SVzRQzykKVfVcuu8FFZOex/oJq/MnDIp6aeHQl4vwP+q5Tt7z8Y11zAG0vJp5YzjnjGILdJbF0aHhehr1IVMLqylVjZZuse60sfmsB6DaPkF5F1hQSuom3pXjUDnQyWMLYfKqe4me0lwFZYDneXSCHlhTUGAusrn4dhm3GE8DSbJsDM7V/4ZdpjhYo1jcrGAoRncE0S9AHVzEol6+CK5xRwjSWuSsiTMShQIH0CcXqVQcl7p2YfZk00sMKz4x3fPcDId1qh5LMvC/0xZ5022ZPvA2Xj6toAX9I4J5XaR/nHUAoLyXOSE6iVcw/KVjF65NUwHIj+vYcgCA5Jw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Vh5bVsa4uDQ5dn/tWYLQvk+HFXqfQbjilrZlDq/m08w=;
 b=i8IPOibRPHouBxaZIbLWIXpM7t99wx8OHsM9mRXDM6abM3BBODaYgTsl2vYNGnfJeUyfJ++B35GC/XF8UxnIJXbkX9Aibwv7SYoUBYpRbLiSVJ4J42VG0N8eoDdeobpEiEVFOoMhwDO4xCgzysxctrtF3qKJriv8lm1GmsGCxVzVnDe1ykEbqbmYMgt9sOEOIMnQJEMeloqVyaeptDApNhcyQwTmlMuI1uCpqzXP8tNcI1lq4JMN4WoDEsvPRy5HmIhb/axWlKfl+VA6cea8CIEbeupkQCaAC5CKYHHU7isEdKd+mPIynrbrHn7rpzyT4U2w+8HqPz3CeeyL7rpErw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by DM4PR12MB5819.namprd12.prod.outlook.com (2603:10b6:8:63::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:27:41 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:27:41 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:34 +0900
Subject: [PATCH 16/19] drm/nouveau/gr: Wait for FECS watchdog timeout init
 completion
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-16-758af3553ef6@nvidia.com>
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
X-ClientProxiedBy: TYCPR01CA0209.jpnprd01.prod.outlook.com
 (2603:1096:405:7a::14) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|DM4PR12MB5819:EE_
X-MS-Office365-Filtering-Correlation-Id: 07444ec7-24a8-4a02-a292-08df5034fc6c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|7416014|23010399003|10070799003|22082099003|10067099003|56012099006|261022075727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261022115727099003|261102123227099003|261028144727099003|261009223027099003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info: 2xxC7fj/dyOop4f8WJmvo95EDvbC3UdlQfrxBw8o1MTwF3MfhgWFylH8v1WVC6W6FmACYwd8Txi55kR60pYGeQVMol4a80N0bvFmIQotweYlaaETX/JLggRvmvDqSBEp5lxLciZsHlQjBv+BWq5M3xw9zuxoHkXhR52EBDt1+FvEg5ntOb2tIWz+0ta3Fc14SQ7oVRTARLmCRfagICqMYDyyQ4scENs/Y5oPeSdotzCGp1mL6smdoaoPzL9KwbnpGIT40Pbbw72GIEm3Yom7c/DnrM9to3Bc84OF+qploYcpjMMr2MrErazri3j7WnEhfx3TtKNgmukddn0M2tfx6NLTloE2AO8AtHMrCBct18MTZ45vgdgSgw/l4uHIb3MgjfFI3w86a1JKWn0lMoSfCDKBQormnlDJwBRRYgcPbDIhptNDroBErFs83z/OKFZbUE8SHZa0cre0ZIfflJolj7j6e1efITCDXcK03zEesl/UQhVM3cE75OvQ2ZT4jfuVXwHH6nB//2udHu1W4AssTxSVs2TPTCK5UktO/l7IwOkG79puTKaLo5rojIt3UxpMzzrpvqmgECpDpFoTEHZLeUDL3ZUDKKeKJC5ijiVu4jlTI9qJcOAHPqZ1rLj+WSLAd1UU/l6S8NLS2zVBfwT3CjpcYOOawAQvHNqbtrDb9mw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(10070799003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022115727099003)(261102123227099003)(261028144727099003)(261009223027099003)(11063799006)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VTFIMTNoQUxiU3pjeGhSM0dyc0drVWg4enNydloxMUt0NEQ0K3A1WDBpWFNl?=
 =?utf-8?B?dXFwZzdqcUUySGtOa0N3WWZvRjdFZkVuUjRGSjU0M2FQdURtNDV1cDVmMHV2?=
 =?utf-8?B?ak94VlhZaFNuTlhJd1Y4cHpjWk5uekRMYyt4RmZFTWRJRVAxMmI4cHZXdHlB?=
 =?utf-8?B?WUFTZ3Y2Sm1aK3ZudzUvclh2N1VMSDIwbDB4RWg3ZmVDN1I2eFdFbVMyWkxK?=
 =?utf-8?B?d3RES2hFUy9ENnMwekROdjg4WHRldVpIdWh6N2RXOGw5YkVUUzQ1eWRiWW9Z?=
 =?utf-8?B?bGJ0WEpNY3ZXajRURHZoWGpoK3U2NVNQRUo2aGpiOSs4eWFrVHAvV0lWenRO?=
 =?utf-8?B?S0RGQm94REpqUkhDSVhEeFpoOUZKdU5FRTdCVnE3TkNQZmQxdXdWV0FjL1N0?=
 =?utf-8?B?bkNnVHppU2M1dTRldWJMNnF6R2FLbXYzV3FMbUdkbWswOEVhaVBUMFltMjE4?=
 =?utf-8?B?eDArK1UvWTdFUUJWMDl0dWhsYVhxeUhyQjFBN2ZySWQxZXhlNGVWQWVmYS9D?=
 =?utf-8?B?bkZPMDV5anpiY1pScUFFT1RkejVJTXE5VThYMjZZcFAyM0NhQWFqU3UySkQx?=
 =?utf-8?B?OTU0dUFMYkpVYXQzSWdhVmVBK3JzNkZXSjVoWWZ1eEo0VHdtUVhDanVCa05T?=
 =?utf-8?B?OGdxc29BemY1VHI2NkN6TU5JUUdDaS9URXVHZGpacmVRdVFPREhuUXpQNlpv?=
 =?utf-8?B?SVlGZWFLN0srSXFVV2QzYTNqNC9LLzVCYUhWY0ExZC9ycWo5c3hGcTkxUW9Y?=
 =?utf-8?B?VFhmNkExY204S3h1YmdTNzBtVGtkcGc2dkVpK2NidTZsQUIxa3owMzBhTk5X?=
 =?utf-8?B?V2d3SkNOUVZScGVKTStnVC83MHZpWmpyeDdyYk5kSlBIZ2w0RUlCQ2JJa29D?=
 =?utf-8?B?NTJicGErQzVZcGw0T0JjL1JtcjR0YkxxUmV5VVgwRVVYd1kxLzM0TGdqcWd1?=
 =?utf-8?B?Q2dTbkM0cDc5TVo4VVdjVVQ3Y3ZtZmRXWDZiUjB2V1d1SDlHMmlSb281cnBQ?=
 =?utf-8?B?R2g2c3Bzb0VRVDhRWFhZY0tvT1RSYjAyZGcwN1NUUjRoV1hpRTlZWjhCQUhW?=
 =?utf-8?B?V2YwUk5YeU4yWTZIbkc4YUhjekxJVHRXQ3hJYnUxN2tMeDVGNCtLT2dUaTRL?=
 =?utf-8?B?QXN6ckg5aFJrUGxCSkkvQ2FRaDlJZHpIZkRJM2JyTWZTSzdmWjN0aFM4S2Z5?=
 =?utf-8?B?MndXQmdyRDFvekdXdFJBN1ZXTy80VVJUL1lqd0xwUEJMeGhuSTBHYzhCaGNV?=
 =?utf-8?B?cnNxSDRsM1lYTTVwVzR2bGpxYTVpR2hXNElwQ3hIQVNhVHcvamRhZ3BQOUMx?=
 =?utf-8?B?MHpuYTBqZWRQWTFBOEVmbGt6MHhxMDlzK3doRkVSTWpsV0MrcG8vUkE5bU5t?=
 =?utf-8?B?MVV0UzdDOXZnUGdjdEhFYlVkYmloUGhjczB6TW5zNldtcStkT1IwSVFreGNY?=
 =?utf-8?B?UFd1UU8wMmJtNERHTjZXa3d4dWRCeEVzcENqR2YvZ01oZG02b0FqdWFWTVJ1?=
 =?utf-8?B?RHpVOTBoYThwZDNpdFBRWlUzNWJQK3puZWRBd0hka09CRXRPcWtPQlZ3VnM1?=
 =?utf-8?B?OEJhRFRPbjQ1M0NNVStkOTUwL29wWmRuRUdxampsNjNMQzF2NTVnaGkyakV0?=
 =?utf-8?B?T3BuU3preGhzRUx2STZmWTNRQ2ZKa2lmT2F3dmVsZmZEK2w4cnhCdExmOVJ4?=
 =?utf-8?B?dGNGSEN2V00xQkF0d1pidllJUkNwaFRyNG5XN0d3UmI2bU5kWm4vQ05sZjg0?=
 =?utf-8?B?a05FUzZNZ0xCSjY1aUtsaytldEltSjRuN3YwQkZtUjFQa2lNbG5RSVJsc3Js?=
 =?utf-8?B?bjJCWVVHN1hKRnN4dmlZQjhLM2ZRUE9MZCthMkFqREFYekEvU24ya0xVWjlx?=
 =?utf-8?B?dWdXd2Q5K2NDanFSNnVBYWwvblFTb3NFQUthY1BPckEyVDcxVXZDTzBmY3Ix?=
 =?utf-8?B?dCt5RVUvZmVYRjNhMTFUT003Qk8xREh4V1Rta3UwSXNSbmpHT2ltb3NPaC80?=
 =?utf-8?B?eTBpN3VXd1FMS0lpR3k3WEN2VGFMTlJLQ3hsbUc4VVl1bXM3VUtIcVkzd0Q0?=
 =?utf-8?B?MUhlYjVocks4SWdDMkl2L2h4Z3VPYWswKzNVLzg5NE11TUZlcnVOeEhIMjhS?=
 =?utf-8?B?N1VRdUcrWnVQM0ZWbHdRSkIraGxSanBFYUlzZEdJTTh4UXV0cXZFVTl2Zkd3?=
 =?utf-8?B?N2c5MDNOcE5aNThLclJDTEhJRHlHcGpaLzc2d1pyamVwQ2FxYUVWa0hYM3g1?=
 =?utf-8?B?N0NHZUl6aXFGREl2NFlNM2R6Y1FTYnova1NGdWk1SXg2TU9UUjNILzlQcS9a?=
 =?utf-8?B?M3N2NTlaN0x3dEtDNjQxQU92dk02N3BqVDRieEo4MTVzN3lSWVJYd29jUjFO?=
 =?utf-8?Q?en2Xlg4SIpO8hyBqEVHWOO0PlHg+GvJp8yQ/Q5JvQVpx3?=
X-MS-Exchange-AntiSpam-MessageData-1: YyMF8JmTIeIJPA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07444ec7-24a8-4a02-a292-08df5034fc6c
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:27:41.4412 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pgbuOsfZi/C1yFRfXfFanEXTSEXa/H+M0EYIc/fuzhIPelPQwKi8w0KGpoFlQ07QnL7JpQofqYf4EvpyljuKng==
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

GV11B FECS acknowledges SET_WATCHDOG_TIMEOUT by writing 1 to mailbox 0.
Without a wait, the next method can read that response as the main
context size. Wait for the acknowledgement before querying context
sizes and propagate a timeout to the caller.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c | 15 +++++++++++++--
 drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.h |  1 +
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c
index c2a9dd9018b8..76f922e24284 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.c
@@ -969,7 +969,7 @@ gf100_gr_fecs_discover_image_size(struct gf100_gr *gr, u32 *psize)
 	return -ETIMEDOUT;
 }
 
-static void
+static int
 gf100_gr_fecs_set_watchdog_timeout(struct gf100_gr *gr, u32 timeout)
 {
 	struct nvkm_device *device = gr->base.engine.subdev.device;
@@ -977,6 +977,15 @@ gf100_gr_fecs_set_watchdog_timeout(struct gf100_gr *gr, u32 timeout)
 	nvkm_wr32(device, 0x409800, 0x00000000);
 	nvkm_wr32(device, 0x409500, timeout);
 	nvkm_wr32(device, 0x409504, 0x00000021);
+	if (!gr->func->fecs.watchdog_timeout_ack)
+		return 0;
+
+	nvkm_msec(device, 2000,
+		if (nvkm_rd32(device, 0x409800) == 0x00000001)
+			return 0;
+	);
+
+	return -ETIMEDOUT;
 }
 
 static bool
@@ -1796,7 +1805,9 @@ gf100_gr_init_ctxctl_ext(struct gf100_gr *gr)
 	) < 0)
 		return -EBUSY;
 
-	gf100_gr_fecs_set_watchdog_timeout(gr, 0x7fffffff);
+	ret = gf100_gr_fecs_set_watchdog_timeout(gr, 0x7fffffff);
+	if (ret)
+		return ret;
 
 	/* Determine how much memory is required to store main context image. */
 	ret = gf100_gr_fecs_discover_image_size(gr, &gr->size);
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.h b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.h
index 54f686ba39ac..351595966dd8 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.h
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/gr/gf100.h
@@ -185,6 +185,7 @@ struct gf100_gr_func {
 	struct {
 		struct gf100_gr_ucode *ucode;
 		void (*reset)(struct gf100_gr *);
+		bool watchdog_timeout_ack;
 	} fecs;
 	struct {
 		struct gf100_gr_ucode *ucode;

-- 
2.56.1

