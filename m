Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2041606A323
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Fzp07ru4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4AAE710EA80;
	Wed,  2 Dec 2026 05:27:32 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012023.outbound.protection.outlook.com [52.101.43.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5C9210EA34;
 Wed,  2 Dec 2026 05:27:25 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HQoiw2Wn0Af9wQHiVcIxTJwT8tuVbpw8RKceg6wXvbpY7EGl9Nwo5jfAjyexI73jBQPOMIJetN8t57+Md4N7G7Pm1BqQCLoyAfx6SVlr/xmPcTrbUSsCf4xiu32gmkZUf3ouPjJmyXmY4gOJAtc5UTkKGepFE/TRkv6shpcZ2Q3sRDmdTPjsLC/f7BCAFQ7OvPVOggb7L6TOsHF/i1lkbYjry6T6Vyufdv7mWD+Ys+Utvt81N7Pt6moQZC5mQTpMHUOqgdGxY+P+cn52rRYnfvwMMR4YrcaEeQGbN64p4LCNn2nbfYW7UTFJH6E/KeTcinkbnXVkStQ3YfqmENS8Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kj+jQbQ4gVt+u4trI2KXswG0nnbDQN0duMh+7mFjnGA=;
 b=JzbbBkuXQPZblo/9Oxkt7wpWkjotPVu6S4GaL7F0TR0fVFDLiveizyQbazXWmWvPDThEWA4f1VQnl8iwss9LOsYSs/bAa5Hb6d9Bffp+ooi5eUuXnGpAsv6uJCUVf+/LVeKG6KsEHFF4TuQAvk4/gVEjyGcPqIlXftfVeLpJZJIFKN2PvI8ZFtOAtrGX+1GOzVrjoiWlMWYzLBobWoL6VYdelBBahJv2V0uDZWzCNP0fQtfqzrjaLU4b/20gEcVJDfKkrcj8zIvRDH6cxgX3VPGskNVaXKEM+Gav0y0hHeUPr29jabHPxubJJWqpaZYC2Dg0iWdWVpCPXMC6AuQc0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kj+jQbQ4gVt+u4trI2KXswG0nnbDQN0duMh+7mFjnGA=;
 b=Fzp07ru4Vv6COQeXtquqURmMXapNu5GreLmCy1mjw5ko8+BUryhL15X2XVVHmogKe5vYy2ip6iRXnJukpJUBHH0AFAhWj2pnmVkYR52m5U9OjhY8IKuhYl59MSVAlCEtQ4Xrj853FBHweRBfQceqQRlc2vCPUtVyaXjT9yiCk19HzvjLI+i5Cptps9zgh1QolIkdhl2gT+NKP0DFZQV7DiQg+eCl6HzvTbEOitTFsalddxxvBNpkqYCs8/1upR8/A1H9UasUYKARAv/imhW3xHuuep2i33uL+arENTQjObTp8YSNrvr2OLvy9wYNoHyrXLj+0buO9rIJx0HHWGDnNA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by BN3PR12MB9595.namprd12.prod.outlook.com (2603:10b6:408:2cb::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 05:27:10 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:27:09 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:25 +0900
Subject: [PATCH 07/19] drm/nouveau/instmem: Use the coherent aperture for
 DMA-coherent Tegra allocations
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-7-758af3553ef6@nvidia.com>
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
X-ClientProxiedBy: TYCPR01CA0174.jpnprd01.prod.outlook.com
 (2603:1096:400:2b2::13) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|BN3PR12MB9595:EE_
X-MS-Office365-Filtering-Correlation-Id: f4426bf9-1104-4e4b-2a51-08df5034e8fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|10070799003|18002099003|22082099003|261009223027099003|261021121427099003|261022105027099003|56012099006|261026140227099003|11063799006|261021123027099003|261026121527099003|261028144727099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 8i6GIi/F26s993+49hlNuXU9fjjTFKBIKUh5NWlClvr9oOxB3vr2FYLutytvdWE4+VOVG3G4nnZkkt5DsVDKArJj3dn9NX2pBCUOLvWggapaGrLj36x+taBjigGJVGIdxxio60DBRdrXd+TQJQPrw4GJ4P94ZdlWxWXcQ0t/6vzUqaqlxgfMTJklz+KYt1KMaV5/9vzVSq581BNfNOs8YQdGPsFs8yuj97nH0tKkFfnxlvRFZfwAJV1OH5GN2O4kbFerNMgsRg6Bbv7qzkUpzamab0dHiPcpqGcnHt1QRMNCeb8Qn2O6aesoQDSxheNP3T2EFNvfYpCO0aahDnJ1ri+b/LUfeVtQcPvKQad+CKxHdz0Mm1xHtOKTTPGjmq4GyY4dRfAmYikMb82G91c9C6PgMzbGrnA6rJhiU5jHAOusB2Dlv0pnz1B1Haear9NMee9HPtCdF+zqFLYsXSD/c2uM+g/ZviveQ+KuT8v1P6bBmpbcMSsCV6Gc1LER/FCjrlEOY4z339nU0CFjgtpoRt2YJlgrCSL3YGV5ZfWTyWVwdZIebwDfho9Oa+0w9oVkEMpniYONOtJ+zdb0+HZXe+t/djB1O4CcUfyt2KVkdXuiy6xhls0euSMjpLQgmVeeExUA/li2L41sQNX2CdvUqWo14O0W4mg3MzO2PcI3YfY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(10070799003)(18002099003)(22082099003)(261009223027099003)(261021121427099003)(261022105027099003)(56012099006)(261026140227099003)(11063799006)(261021123027099003)(261026121527099003)(261028144727099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VTU1eXhBdEk0Z3hvN3F3MitsWkk3UzkyQzZlMHIxdll6a2lSbFpHNTdheG5Y?=
 =?utf-8?B?eFlmT1hkZEk2MUlZYkdQREc4RmZhSFAyc3U0NEROcEVxbEFQNkQraGV2UUJG?=
 =?utf-8?B?bzBsd2ZZc2IxSk9YL0xRT1BsOXlxbURvdVdtbGFvamJFWHdibElWNHpsQ29J?=
 =?utf-8?B?b3hTaHhONlRyNG5ZaDNxcnNxRlJFcUh2RmRRc29IQkc2byt2UFdSVVdUaEMx?=
 =?utf-8?B?WlB4VjR4K1I0QXExTG5sSnBMWlFDZzRycHhzRG5iOVQxSXFsZEowQWdpL1Z0?=
 =?utf-8?B?V2V6cThFc3grQzFZQ0pNWGIvQlljWHRhaWtvOUt4NVI2eUpDU20vTEdXbVp1?=
 =?utf-8?B?ZDg0S29rK0Z4WmYvZVJRejVsOFd4OGtVTXFKT0hkY3dWNmlFNlhnekM4K0Vw?=
 =?utf-8?B?ZVdVcmYwWFAzemxobXpxeEMxcXdiQmVlTVB0K0lJRHVXazVqREF1dWRJYzZi?=
 =?utf-8?B?cGlpTy9wZ2tKLzdaUlBUTjEzSGdKdit5YVNhU0VnUUtaZGxTc2ZTb3dpaEd2?=
 =?utf-8?B?WjNrY0VaSEJvSU1SMWVvK3FEU0dpdVBHK0psenpUa05jTXI3TlcydW8rYWlw?=
 =?utf-8?B?KzNHdzJSK1djSWlqMkcrbjNPdmpxMGNkNXJQaHRSUkhPdmNweG1SdlhlSEJ6?=
 =?utf-8?B?Z0xmTGpSbCtwUENUUVBOTkdyNGZoMWpVTEJUbzhsU0FQbktwQjg1NFBBTmxu?=
 =?utf-8?B?aFo1YTlBUndKMEFtbDM2WnkybzRmWVpLeEl3b21nb2NvK1RWNlhzZjh1VFBq?=
 =?utf-8?B?ME94SGRTMzlScGRjTWd4TERqV3Z0cVJFcE8xTy83aFdtR0pNMTJ2VlMvWGta?=
 =?utf-8?B?WU01K3pJOTRRN2p4TlNhZncycG5ZalBWaCtFeDVmbE0rTnZjUytQVklzS2lo?=
 =?utf-8?B?QTJqUHRGRGczaHcwdXBDb3lZUmJScG5LbG5nY05zK2hMNWxlZHZGcE1PV2Fs?=
 =?utf-8?B?dXpUUUxkZDV5V1dOVmpRY05RV1BqTnRpUTBxazlOVEI2ZzR4c3FQbFp6Uytk?=
 =?utf-8?B?WUI5REZoTDRwZWprWU05Nm1SRnNPQkoyMm1YRUZqZTl5aXRoZDVicUV1VzAx?=
 =?utf-8?B?dUV3R1ZaNHV5UVk1ZmpvWVdlTjNoaXdxWWhpQlllalVjWmFRdkt2S2lIVzdM?=
 =?utf-8?B?cGpaNmdYOEpxclhOTHluS1JwOTRRZnI5ZkN1ZXZreUE0Q2p1b3lCZFo3VUJR?=
 =?utf-8?B?QXZZTDFsVWRJWXFWSmVTRlNxQ3MzSndVVnZHTks0T2cyMWR4cC9LTlN4TUsw?=
 =?utf-8?B?UEl4TFg1VWFyaFlFVHNNNFYzZlA3ZHRMOFltL0FxT0xnVmdCeTNJcEYxc25N?=
 =?utf-8?B?T293NUtKMnViNG50UlEvTjJMZG5VMjd6WisxaGlBbWRtaHNqY0lYblNwNHhC?=
 =?utf-8?B?eU1GcWF1OTU5dys2QmIwVm9IVmZQNksyVGJrRFl5YjZpTFVLWmc2VlhzSXBs?=
 =?utf-8?B?TGpCSG1ZcFVGRnlscS9yQXFqTjZpYmdFMlZmT3Q2OXlZSE9tRmRwZzY0SHFt?=
 =?utf-8?B?aVh5Rk1OSlJTa0UvUHdzWGtaSHZsZ3Rvd2htb1FvbEtiNkVoQ09jY1haZHVq?=
 =?utf-8?B?bTlrVS82QVVROCs1dHVrR2V3dWdYL2lsT1RGNEVxcnpZRU9PU3JHNTRwajRG?=
 =?utf-8?B?ZVNvQVhINEtKYWlSMDMycWxHRTNIaGQxeGRNTnhWQ20wY2U2SDVFalFXV1NN?=
 =?utf-8?B?REhRcjRwblA2ODlpSWIrUW5PamZ1NkRPTjR3L3RDRit2a085TTJQR3VBVW5q?=
 =?utf-8?B?amx3Um04N3lEU3RUdURaVzZaRk13SXdRWFJ5WFA2RWdDYWdxWHdMcE4yM0Fn?=
 =?utf-8?B?dTFDSjhVRzd2YzBvdGJKS0lhb0U2V0pUTE10Umo5ajNHdFMvbG5MbnBYQzRC?=
 =?utf-8?B?OTF1bm1TVzJFY0hQNzNVRHZTRzJ1bHBIZC9FSExENXVMVVNPdWlmVE9VblF5?=
 =?utf-8?B?RUVhamxDdWZLb3lLeHg2SHM4SDR4MUt0NXV0YlNnbzN2NTZMd3VsR2l6U2VS?=
 =?utf-8?B?M3dhOXJTZEljdmVnN2RSMERuZlpYQlZ3QmFoRGUycFdoY3Jnb0NFZ1hYM2pN?=
 =?utf-8?B?ZnlwVVRZMUdsYnpmUW9Uck5yRUphSUJQK2NPd2owZnU4SWdCeU1ybTh4c3NS?=
 =?utf-8?B?aFc3ZE1rNncvQk15Q1pGUlpqVEd6YXhWR0prMEhkMlRXRVdpVjduY2RTWmFO?=
 =?utf-8?B?N0JldWFuOC9vU1JZdU81dURaY01LWmdybTlNZEpsSk1FMFRaZzRoaS9TYlYw?=
 =?utf-8?B?NDlLZzZ6NHRES3A1a2k0Qnp5SnIzT0VhdGs5QXRWVjBPMklmdFBvS2Jmd3hp?=
 =?utf-8?B?RnRTYVdraXpDdjhKd2tnUnJ2eGVNWStBWkdyREJLZ29sdnJlU0krVlZqdGg0?=
 =?utf-8?Q?HsuHz95RtZ/61Aiy4mJPhZ3eOtsKg0JAKs8UffNdbJGy6?=
X-MS-Exchange-AntiSpam-MessageData-1: rs/3emSz5OzHPA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f4426bf9-1104-4e4b-2a51-08df5034e8fb
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:27:08.9749 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4s5lV6kWdQhYdpVT5pK7uRGJbpmamCVAqFb/sOeJ2h7MaLRBEJwWJtkpOXdXWa0hd7SwgMw7bxaCfHKDCdNO9A==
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

The DMA backend can return CPU-cached instance memory on a coherent
Tegra device. Report the coherent system-memory target for these
allocations to the GPU.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/instmem/gk20a.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/gk20a.c b/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/gk20a.c
index 8f85fc88bdb6..1e1d71a32bc0 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/gk20a.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/instmem/gk20a.c
@@ -32,10 +32,8 @@
  * 2) If no IOMMU unit is probed, the DMA API is used to allocate physically
  *    contiguous memory.
  *
- * In both cases CPU read and writes are performed by creating a write-combined
- * mapping. The GPU L2 cache must thus be flushed/invalidated when required. To
- * be conservative we do this every time we acquire or release an instobj, but
- * ideally L2 management should be handled at a higher level.
+ * CPU reads and writes use a write-combined or DMA-coherent mapping. The GPU
+ * L2 cache is flushed or invalidated on every instobj acquire or release.
  *
  * To improve performance, CPU mappings are not removed upon instobj release.
  * Instead they are placed into a LRU list to be recycled when the mapped space
@@ -112,6 +110,15 @@ struct gk20a_instmem {
 };
 #define gk20a_instmem(p) container_of((p), struct gk20a_instmem, base)
 
+static enum nvkm_memory_target
+gk20a_instobj_target_dma(struct nvkm_memory *memory)
+{
+	struct gk20a_instmem *imem = gk20a_instobj(memory)->imem;
+
+	return imem->base.subdev.device->cpu_coherent ?
+		NVKM_MEM_TARGET_HOST : NVKM_MEM_TARGET_NCOH;
+}
+
 static enum nvkm_memory_target
 gk20a_instobj_target(struct nvkm_memory *memory)
 {
@@ -352,7 +359,7 @@ gk20a_instobj_dtor_iommu(struct nvkm_memory *memory)
 static const struct nvkm_memory_func
 gk20a_instobj_func_dma = {
 	.dtor = gk20a_instobj_dtor_dma,
-	.target = gk20a_instobj_target,
+	.target = gk20a_instobj_target_dma,
 	.page = gk20a_instobj_page,
 	.addr = gk20a_instobj_addr,
 	.size = gk20a_instobj_size,

-- 
2.56.1

