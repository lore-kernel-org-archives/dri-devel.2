Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A20606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ttKIHf5o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8357810EAB7;
	Wed,  2 Dec 2026 05:27:42 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012023.outbound.protection.outlook.com [52.101.43.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4483510EA34;
 Wed,  2 Dec 2026 05:27:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eC9ehozUKK+HR8/REOAIFCONKuet0eogPqAvbL86jPb0Dj0RzZxeKZ3vNehns1qvPb5O8Ym4CUSzJ75/Ba4ndg5ojqCf9vnjri4Lowr7iCOW4XZTsuUZ23uwcS1KUHiN+3AlCT70Tduu5sRmnPGC0UJd6AB5Y45SuBl66/0dWzCxv8cENnBN/NuUCCvHPpTrko0KZ2eudNg34miV34jCds/thvmypsolu3R9cnDfyuuUR1F+lpHFF2gnVDHtJs/NJVl7WXvOt6lkugNbdso4V0t9vD2VMCH+A57PqVmv20br7vZXyZST6pMWmosBJtKRX0VrKkOD1IqxwhKZYHs7Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ElCyRbHx0HW5LtUclAA5q2NX5fFfaOzWkyGuJW9aYKs=;
 b=aHe0bRrwtbPOxnR5Sw6JLpzuFG/+q97LouNNazb6r8Ryck0ion9XZjFbztyDPdP+ys/ldrJgkLTgfADISTmCQuPiZYUpfY5WFM3Ocy4oUJiqHIaJfhRA+iF0lEYqBKDfLHmy58hblfUlO3PxSq9gVaOx16I6mFCXAP+Xgo/NIG5ZMu6kUpEi8X3VkjPsrXCYS5IL+DaHWh4qcChBmswmmujPPLaBKfFB87cDVGog3xDKarqbe+vRli2x3RVcGVgZjgQlSsbs7nlyBPBSBx3yHHnsPV/n/qeqh6eJZHNSx2RO3C3Vq4naMwVOinn1tIGZNqKPmt6gHdgOxyGiy0XUPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ElCyRbHx0HW5LtUclAA5q2NX5fFfaOzWkyGuJW9aYKs=;
 b=ttKIHf5oVUZp7zHS53mtd777ucMMaNIel5Ib3Jm4985kP9wbJv1nuAA7cCVxoUr354+D/b6EKIj3ETv7N+VOBSdHhcSFmZd49nS5mWJrACd4SX4wcYpC0UODiFQdi0koEGVUvscfxanHqdEAGzdanQl1HdTLdkUs41OFHNZWOwBaLWb+oXzqtH31IMlZxi1Nj+i+rdwYY1HJK0WnZYDQLDub7HCD+aYryzbIe0vfr/y5MupXQuiB+FPkwm5xf8gMQtgU1UqJnPsdNHJZ9qG8WTQo0LVYXuZIbkG0WBdfDeG0dVcPLS8n4MBdMcLu4LOeOap7Cq4B80/UT3+2W8n9EQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by BN3PR12MB9595.namprd12.prod.outlook.com (2603:10b6:408:2cb::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 05:27:18 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:27:18 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:27 +0900
Subject: [PATCH 09/19] drm/nouveau/fifo: Allow coherent host pages for
 USERD
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-9-758af3553ef6@nvidia.com>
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
X-ClientProxiedBy: TYCP286CA0033.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29d::7) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|BN3PR12MB9595:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c30e4b9-cdca-4a91-f38a-08df5034edcc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|10070799003|18002099003|22082099003|261009223027099003|261021121427099003|261022105027099003|56012099006|261026140227099003|11063799006|261028144727099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: j61Q5hwPHjdzDggYXh2gmzjF4SGqOWC3lnruBX76mJtv3hSwlF6+gamxW4u34MGOmPUslZKb1si6AJL0swvdcvrGrMj/MxH4Y1oM5K88QJ2HZE8rq8l1hmtb01Lmx05GzOwHZu6Rp3fPAR0jurLhDtGpkrxvDLuB/01z0k+9JbjMsUvLGwQdzfBuKK0BRfcoVyFDDgiKUHlwdFOBsV4VEl3+6zWWjP+zxAJUTN5WfRDjPnlqmewwl9P+XXzMGiZOjeYibjkVX5rmNzArfVxsIHGgIqCne/ruDT43y3FW+eCOWgTLDGeJU3Lpt90LkTK9R2kwXCJevKpPOHSIyh8v8PblBYR+KBAFzUySBg9n/0P5OnbmRlcwTHMXwxEjuJqnyRSc9fQ3kcZWdVXNPvGlIEzIjA0XHqmgGWWudfi1sVW+uuHcCVO+++gbFlfz8FyaU/2L6RJ/RcXt7RnVXsA4V1DgD3iLNo352l+U8h3KJrLciV/f5iKc3dBstzwJR+lTR/kgEk1htEKGFU6RxTDMsnZ6ggtsAOO1R6SSlY6l0wXdXldAnjVD75bLAM+Sr4DqmPUFXMDRU2gkOqPG41eUmxjRE+4X80KztH4VcTi2nLsENz32Olz+D2SGxjxl/cV6QNHRR60N9RwIuOvxEqSHDRBljHLEZHIgm/NkQZu5e64=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(10070799003)(18002099003)(22082099003)(261009223027099003)(261021121427099003)(261022105027099003)(56012099006)(261026140227099003)(11063799006)(261028144727099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UmpTQm9ES2N1WGNrdllQdmNaM3lwNXJVbUQyRTdybDNPZUZDNW9Md0FJdnVB?=
 =?utf-8?B?T1ViWXNQZzJGc1l0b2pPSHc3TVk5a2hpdStMdEM4L05la3k0TFpQM3hsUkto?=
 =?utf-8?B?SU9odFVvam9xNW1mMmloYk1JUk15YVcyYkxReGlSYmZ0K2tKNHFWTm9tbk9N?=
 =?utf-8?B?cEFkcTk4a1BtUm9hWG9XUjVLekgwaXY3MUdPNDlhUTgxTEpiS29TbWRmWGxF?=
 =?utf-8?B?R3MybzBVejhmM2FncXJmY0dkdGtVdXNyWjVHamhWeXlHdklTMm1wR1VJZ2h2?=
 =?utf-8?B?TmExMmxwTGJ2dVgxQ0NQMUhwamsxWFJhdWxzdW0vUVpmYzB5WGJCMmdDU1FQ?=
 =?utf-8?B?L3FqY2QxNjFYUjJNNWUyVUdWNm4rSGlDTEo1QjE0ZmJ3aUtkNExGeTdQaEEz?=
 =?utf-8?B?bnRlWWJqV1dFQS93NURhN01tenNISFZiQW8zOVVHM3UxZVdNc1dvaUNHdXQw?=
 =?utf-8?B?bXhIK3RYaDFKcW9OZlNGWUx5ODJ6dGdhYURVVTlLL3UwWFlRVSt4UkovRHA0?=
 =?utf-8?B?eHNwYTRwcEdrY1BhN2FSNFRia1F4eUJBbHV1T2tOMjVsTUVOWGdqTk0wa3pV?=
 =?utf-8?B?TUxwVThNNGFrTkx3VnRxYkpJSnZWcm85eGNoMi9zc2QwZnExUk1XbHdvRUx5?=
 =?utf-8?B?bStFT1MyUGlhZjdnTU1oUTd5cEU5RkEzZitDMkJaUTkzaDJMODZ0VGREY2tU?=
 =?utf-8?B?amhyY0xFMHFhUVg2ZUliL3FlSkUzaVFKRnlHcEwyeVp3Uzl6MVdLc1RCWFpv?=
 =?utf-8?B?emZ0WG9VMTVHUEJud21kdjVPc0RVQUVzRno4NFc2ZSsvUUlKdnNsL3laUkt3?=
 =?utf-8?B?Z3FnNEc4Zjk5K2J0RHJhTVVqd3VpVjVnSGhDTDlBalk0OHJMNHhsWnd4ejNv?=
 =?utf-8?B?TXpBL0tiS2QxNklld0YzMEdiODNJOUtsUXZxR3hzVGg2cWZmRWxQaFVWSFdJ?=
 =?utf-8?B?L3orYS9JVWJNdUVveDVNUndnQW5MTkFJNmt5a281RFZuUlVFdE5uUjd0QnJn?=
 =?utf-8?B?L2FYTysyVGZielV6M3pYKzBaUGQzSUhmWHMzS0Jxb0pXa1E3NGF0blQvRUxp?=
 =?utf-8?B?SHF6bGI1WVR0TVpSSzFYMlZlNktGOVp6S25SK2xvbUNqOFQzYk81WGNDamk2?=
 =?utf-8?B?c3plVXV4eU81Rk5scEQyZE42N1RMeCtQai8rOXhKTzh6c2RNeDRyYWRUZ0Rw?=
 =?utf-8?B?eHpXZjMwQTYwY016bjFyWTN6NEE4dzFJb3hIT2p5YkJJTGVIYjhJSER1R2dZ?=
 =?utf-8?B?dnRJK2gxOEI1dkgwZzBpRnJjeG9raU1Qb2h3b2I3bGxubzByeXdyZVJaYmR2?=
 =?utf-8?B?UVVVNmtlNXk1SlFqSk9nQm15TThtQ1NFNTlhemJiREFKc3M2VXNBMDlxVTFO?=
 =?utf-8?B?eTFRVE1wUXNoZXBqUHgwN1V4TFZ6S3lib3V6R2luOFV2T0ZXTW5DVlpNN1Jh?=
 =?utf-8?B?S212RjNReU5pc1plT1g5YjBLd0V3aFFrTGtHeXM0KzlFM0JKYloySUw2Y2N2?=
 =?utf-8?B?UG5lUFk4RUx1a1RUcUQ1dmUwUHhVRSsxdnlkMG4wK0RNOTV2eURHWGtsQm5o?=
 =?utf-8?B?SmJ0MFJNcmg2K1hWNG5YbWtmeFF5OGpWK2cvOEMvcEhzRjlNc2o3THRRUzFt?=
 =?utf-8?B?ZGlwTmlnbnlpNjlvb3MxUms3RzQ3cDZPZkoyZHA2dVFRdHArd0EwWm1GV3cy?=
 =?utf-8?B?WGRwMmlUS2dPR0g3ZFRhZElWd3RKQjl1bkxETTlSMW55Si92QzNXcUxvYmZl?=
 =?utf-8?B?QnVOZFhZa2luNWtKNjRiK0dMWDVmblV2RXNtMUw2aElJZmljc3hTR2E4c1dC?=
 =?utf-8?B?M3RHTmtNMWE4S3VNdHVRbWpzQWFpek1LUkFRT2lhTVdZZER1SXIvZnpjQmVa?=
 =?utf-8?B?RCs4cmNFb29ZRHkydTRBSE9DY1hUSXJqaS9qeHJQOTRadmNPSmFCUXkzaEkr?=
 =?utf-8?B?ckVyUU9qTWtkcUJPTTlJaHYrVGNXNGgyMm5Yc29NRkpoS2YrZ05JUWVERTZH?=
 =?utf-8?B?YTZ2UGhlNFY1RFVRMXhYSzlFdFErOXg0NW5oMkFMU3JXcG14cUxJZDhMM2ln?=
 =?utf-8?B?dExXSUhPNWw3S0QxVTk2VFJoUG1SS2Y5a1RWd1RPRGxhcHpzQWY2anpJRGk1?=
 =?utf-8?B?ZWNTM3NGOWlsdjZVZFRvRFYzb1JyNHVlSlNDcUZrTjFNdVlwOHBnY1lYL210?=
 =?utf-8?B?dzBpTEM5QVhPL1ZNUlRrdXJuTzduaHU3WXA5RURieVhvSlRyNkhRQWVjWkhn?=
 =?utf-8?B?MUFia2c5c3lXQ1BSRFJYYitWRGdOb1E2emNRbDdSVktsNXhRQXJPOWxuMHZn?=
 =?utf-8?B?MEFIMWNrS01iMTdNcENxY3hhZzJ1WEpCbkhTSGEvR29xNUFUb21lcG1Vc3Mz?=
 =?utf-8?Q?1gp6NOsAkqi8N7ccJlxf+2/kdTpI2KHz5bzAqefhJpeTR?=
X-MS-Exchange-AntiSpam-MessageData-1: qRlPNTORBAK8iA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c30e4b9-cdca-4a91-f38a-08df5034edcc
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:27:17.0590 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J3M3pZfVUDZBPgdDSvZrGiJ0Dzjlt3h33YKrjrV+mQYhKxMK4yKSjc1UepUWln1EbzFfatZqz5kVrAJEElJF+A==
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

Allow nvkm_memory_kmap for a single driver-allocated host page in the
coherent aperture when its DMA mapping needs no explicit
synchronization. Map the page locally for each 32-bit access.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/mem.c | 63 +++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/mem.c b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/mem.c
index 81fecf852e98..acd93bc89c48 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/mem.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/mem.c
@@ -22,6 +22,9 @@
 #define nvkm_mem(p) container_of((p), struct nvkm_mem, memory)
 #include "mem.h"
 
+#include <linux/dma-mapping.h>
+#include <linux/highmem.h>
+
 #include <core/memory.h>
 
 #include <nvif/if000a.h>
@@ -96,6 +99,59 @@ nvkm_mem_dtor(struct nvkm_memory *memory)
 	return mem;
 }
 
+static u32
+nvkm_mem_rd32(struct nvkm_memory *memory, u64 offset)
+{
+	struct nvkm_mem *mem = nvkm_mem(memory);
+	void *map;
+	u32 data;
+
+	map = kmap_local_page(mem->mem[0]);
+	data = READ_ONCE(*(u32 *)(map + offset));
+	kunmap_local(map);
+
+	return data;
+}
+
+static void
+nvkm_mem_wr32(struct nvkm_memory *memory, u64 offset, u32 data)
+{
+	struct nvkm_mem *mem = nvkm_mem(memory);
+	void *map;
+
+	map = kmap_local_page(mem->mem[0]);
+	WRITE_ONCE(*(u32 *)(map + offset), data);
+	kunmap_local(map);
+}
+
+static const struct nvkm_memory_ptrs
+nvkm_mem_ptrs = {
+	.rd32 = nvkm_mem_rd32,
+	.wr32 = nvkm_mem_wr32,
+};
+
+static void __iomem *
+nvkm_mem_acquire(struct nvkm_memory *memory)
+{
+	return NULL;
+}
+
+static void
+nvkm_mem_release(struct nvkm_memory *memory)
+{
+	dma_wmb();
+}
+
+static int
+nvkm_mem_kmap(struct nvkm_memory *memory, struct nvkm_memory **pmemory)
+{
+	if (!memory->ptrs)
+		return -EOPNOTSUPP;
+
+	*pmemory = nvkm_memory_ref(memory);
+	return 0;
+}
+
 static const struct nvkm_memory_func
 nvkm_mem_dma = {
 	.dtor = nvkm_mem_dtor,
@@ -104,6 +160,9 @@ nvkm_mem_dma = {
 	.addr = nvkm_mem_addr,
 	.size = nvkm_mem_size,
 	.map = nvkm_mem_map_dma,
+	.acquire = nvkm_mem_acquire,
+	.release = nvkm_mem_release,
+	.kmap = nvkm_mem_kmap,
 };
 
 static int
@@ -217,6 +276,10 @@ nvkm_mem_new_host(struct nvkm_mmu *mmu, int type, u8 page, u64 size,
 		mem->mem[mem->pages] = p;
 	}
 
+	if (mem->pages == 1 && target == NVKM_MEM_TARGET_HOST &&
+	    !dma_need_sync(dev, mem->dma[0]))
+		mem->memory.ptrs = &nvkm_mem_ptrs;
+
 	return 0;
 }
 

-- 
2.56.1

