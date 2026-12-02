Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01866606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:27:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JqFmEodJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B7E110EA9A;
	Wed,  2 Dec 2026 05:27:10 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012023.outbound.protection.outlook.com [52.101.43.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B9D710F034;
 Wed,  2 Dec 2026 05:27:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=blcvHSTYvgkPOaK1OFVsMWMh3R7fU+EJ7xLPtcXhlMDUEh0ji6DQOs1clooPQ/po9Rlo7O5ljkR3mu7d9DiZ9hlob6mj4mjAWMYFofUhyDHyfiCZIYQYLVXkIFp8TiOvQsmw7OHmp710zXCUOvFqV+GihiUR/pF0c1Vp5WCHHuy4jMtbMizLfe4DBMVEy4YbqVsu8AO81nBBAUHE564sbgdWBw9uM2RErtrDXGpeuZOMLAcETuAp1jAU3yN+Q7uVOxXuNZgSbQyw3k1bOb83yvL/K3Cn4khXmNRoAC8KcS4slD3Rv1b1lRzQpfQVq7xG6ukBGsilJNdYyqA8+Jr8xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z8hMwHblv+Jqh/NQ84nn2LGVkBYSPDccHhBhwAusnbE=;
 b=RNnJwa5TfOChSA3e3ZiOenDUjCMDVF/CWtiApvzTfoPDijXihjBA6LYkn9TIVRVQUeX7LvtXnRPoeNZL9r4GztXI/3lIRef08kfqktHmWczAytw2yGsY7agGAdDyLXMkc4Kpo8cBDwTu+jpaVzCVj90etIuYxp3b5iNhx1HGLAuPt6RR03Eh3efSQUPgBPAGlF6T3JUnxW84KlwIyvGvhW9JD/JpvapHa1Y3H+8xbMwgtVUijH7uyvfNM8G9uU7TkKKj7iqqzR/cP3tWoi/dsSjthYye8u1a/pLdzp373QYd0sU5K4coO7iDzwIcsG5LByOONZLIa+RvsNeDAZJffA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z8hMwHblv+Jqh/NQ84nn2LGVkBYSPDccHhBhwAusnbE=;
 b=JqFmEodJYL70Qc93cMjdslwD/ZZVC5hIpwpGoFdf+apzm/nNCw78SV7WjhvbNrLEPk59AVy9bj85cbTXeGDTbB8FwRXYd+wS2qHqgaL3iIZjcu8BL2jReJJs9zdcM8EEQ/OlFgi5pf45hr3zxvB0YIfSKAhMNW/mihkFif1J6OC1tfv+K/1kGlflP1SaQppzh9AAXMDyMiJYvprQVrZOCifkDvqSYGiWXEBa0SzlmQTrzVbBo7V5lRcs9ju80vqCuP/W89wKSDD/AkP/5pXahsviqImOI1d9lSAM8H2v5Ef5an9hidOLf+o37p9Ny8zJEYUZdrssT75JLPvvJpb35Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by BN3PR12MB9595.namprd12.prod.outlook.com (2603:10b6:408:2cb::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 05:26:54 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:26:54 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:21 +0900
Subject: [PATCH 03/19] drm/nouveau: Add helpers for getting memory target's
 aperture
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-3-758af3553ef6@nvidia.com>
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
X-ClientProxiedBy: TY4PR01CA0026.jpnprd01.prod.outlook.com
 (2603:1096:405:2bf::12) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|BN3PR12MB9595:EE_
X-MS-Office365-Filtering-Correlation-Id: 38b74a90-fc7f-40a5-32d0-08df5034e03c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|10070799003|18002099003|22082099003|261009223027099003|261021121427099003|56012099006|11063799006|261021123027099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: RjCgQFfQcZ1zda3/7TGv7DaV/FZDron/CgMHCnDOI3K9wLkl8AShUjFz01s00LUTgpMZJ357MERHsImxq2HtPxLXnlpde4EHUbnLKuLhohsahmncH46XGVuwT/LIkj5fHNHwqjiLV9/fazJzUm9TpEmtBFBVqMGI1/mh0ZkXcUDfxCAgv2Tw1s0ECL9JRuyZSS/QziOGyFffEdOHSBxcfEdV/tCeGan67c3pjnNJwyFomaJ3aePM66Ryfq0I1XoOW4ZxcCpkDRRYHAWMHqCBje2jDFJaBXoxcptJeqjIyxtshL7hkmO05ApoOjsmiYd415hKB7gx3vmQLQK2qzHiArLdqB2Jfq8iuqAN69z/pgwN1pA2LLZ54F2givX/vfU5hzq4/TiKkUwlzTB1Uqfc8aQk9dRr+h4msv4T9dm0Ka9JBP1S4HvA30jxYTspwsxKIcVlt57FJPaUCgYWkGVJNthyOCPERh3jzIRR/AAUUr2ZThZFMO/xj4TCWx0ItFsMH/JqkuK3EYqtg2my63CpoS7ulxeUjVH+435KcB6Uu+M5P1LyOo7jMBeFNI2F8JupgSfsdQhfUV4uHtCN7SUQfWVAL/IODIA3PyTjPaFCVYeIs3qZNJbx73FWGRIy2rwAkTR8YYiDo4a37g1v/QWBClc9RyMhnv7aNUjtAZep0Ew=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(10070799003)(18002099003)(22082099003)(261009223027099003)(261021121427099003)(56012099006)(11063799006)(261021123027099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cnRCMUk5MzA2ZFhuV3FwODd0S3RaanNtOVllNkRad0pOT0VPa0xPbzZmQVJE?=
 =?utf-8?B?RzVPdVV0eGxjQ1hGSFBYV1FuU0xmMDNmWFpxMW03d2xiNXI2bnljUm9XbjMv?=
 =?utf-8?B?QVhHN3M0dUtpU0EyNHlTNkFrZVpkbnBSdVFjK2piOGlyWE8ySXJ0dUlMZEZG?=
 =?utf-8?B?bW81MmxiYlFwMmNjdmdWdDBsR0FYKytHOVNYZm9pWThlTlJLcVg2SXFiRmhT?=
 =?utf-8?B?MUNFRjEwVTZOQ1dnVnNWbTBvR2N2Y3NUV1QvOEVpMGtMVmo0Uy9yQldYb3NR?=
 =?utf-8?B?RHhLSDlQeXVSMnVqQ2hxUGJXdDF4TGNnOGxLL1c3YTg4M3E3dWplQTgyT0Jh?=
 =?utf-8?B?aVAzQVdmamtqdGQ5aWVRTTJTa2EyS0VMbnR6YVRoaDZkdm80OWtxRDdtU1FM?=
 =?utf-8?B?enZ0NFJhQTN5ODlhbHVMT0xlc0tzTVp2YVBLLzk5R0N1L05CREpUaG94MWZO?=
 =?utf-8?B?aldFbEUvRGNwT0YvQmJvYVUyOUFPbEVrNWpHTmJXMitJNHQ3eVcyMHdoYWVy?=
 =?utf-8?B?ZUViUDNkbTQ4aXZtQmdpWWlOZzBQZEE2SEJhUmlRZWhSd0RBcEp3V3V4L0Rt?=
 =?utf-8?B?Ykx0aXNXRkdrS1prN0wxZlpOaWNEOHRmYWxkZUVjeVhFNGgvRVFqcWtiOEZL?=
 =?utf-8?B?TzhKLzk1Z1dKZzFqeUtKM2Zvb2FnZ0FZZ2RuNEdvTkZEWktuVjhwR0xtZFhL?=
 =?utf-8?B?dXlac0VEK1ZYcVBmNExDN01uOEVjVXlVcmZnLzdDOFl0WnBmZEg5Nnl6QUs2?=
 =?utf-8?B?TlF0ZTloZjRjb1RHWEdHd0FhMjBLMk5vc3lZd2V3aG5IcmkvMHVRdnVMNUwx?=
 =?utf-8?B?MlBBbGp0UlMzdW1qOEw1blpoc1UvdVBrQ1J3OUI5Ny9iYkhHbmZCRDFuL3VD?=
 =?utf-8?B?TFN1ekNaZlFCb05TRHdBRVhxc3BNREpBdEZqTnd3Z0lFUnREZ2hxL3ZCaWVV?=
 =?utf-8?B?WElmQVU1TndTVXZSSm1xblJuWlcrSk1ndlVSbXk4TFQrM29iZStDNUhxZWNE?=
 =?utf-8?B?V3BLY1ZoQlZOTGppc3c3L3orV2d5SWdNSmJJR29YYTVPK2Z3QXZEcnFGcDZ3?=
 =?utf-8?B?bHRuTmVBc2xqa1paNzlvUHNUNDg0cDB0Wk1naGs1ZExVQVdoVWtvcHpZVGw3?=
 =?utf-8?B?eUtVM3pjaFZWQzF6VXBuNk4wSTUvdFk4QWsrNEhGdFNaQVhqRDRlRGN5MmZn?=
 =?utf-8?B?R240aWVmLy9hWDRldk80MUJHSzBkTDRUQ2R1M0l2T3RPckRqeS9RcTdRaHF6?=
 =?utf-8?B?ZGZRUFNYMEI1dG1CdmxoQ2RmbnA0TENWM2c2R0NoSnhyNmRhYm9UZ0dzTll4?=
 =?utf-8?B?cFYwVS9zRit1SnpMQ21wSDhkYnM0dnRkU0Q5OFZyeGpHdlVVQnlnYzZBaElP?=
 =?utf-8?B?NFNkUlo2L1g0TitzZ0lQckcyZG50WWRMODJod3grSzZTL21vaktYczgrUmdI?=
 =?utf-8?B?RlpsbHFxNHByK2VNbklPTG1nTFMyVUwrdGZuQXdLalE0aEhFNXdwdTFTUlA4?=
 =?utf-8?B?b0poVkN0dnFpeWxLaHU4dFFERHd4bDBZcHBrWExvYm84U0lVK2QzU2cveVQ1?=
 =?utf-8?B?SjQ2Q1Uvb2t0QWF0b0F3bTdqdWJPbjU0RUxwc2RQaGpPb1BVQzdFM20xdlVF?=
 =?utf-8?B?RmtBVjdkRUN4bG13NVlnQ2tRaG9ZWDJJSlRqNzBHR1VVb1VlbXJHN0I1YWJU?=
 =?utf-8?B?NFBKRVROdnp6LzZ2dGlUaVo1Nkk0L1c2QU1HWDFDWGpad1hCMTlPczFnY1Iv?=
 =?utf-8?B?SDNDUmMwZUg4MTNxYVA2em5lVHVyL0Z4NkNycWVIRVpyem40bEVGYVFqYXdm?=
 =?utf-8?B?dU1Mb2xsSjBiL0g3L3YzNjBxYnNBVXRXYVk0d1FwTUV0a01WUUdqMGdhUDlv?=
 =?utf-8?B?YUZoZ29zUlNqZHVkUy9RU0ltd1hKN0NlNzV6Y3BhMzNIeHNuVnRpek85TjBO?=
 =?utf-8?B?TjVjSHBWZW5rOWpTaU1NK1ZLSHk2bkJSL2t4UHdNUWN4M1FSc1FCblJVYjQ2?=
 =?utf-8?B?R1pQZVJ3elo3TmtxOTVRK0VoeXd4Tjhwd05BMzJKbzd6ZkROb2l1VDU2dHNr?=
 =?utf-8?B?Tnd0UEdDNGpGTmhVVHE1VWh6QXA4ZWRrMkhVTGhUVkExK0dwMlZOQzk3UWxK?=
 =?utf-8?B?RWgrZnVXZ29qSW84Vk11ZEZGNGpDVHYrNFBGSVh2ZStWbzhzVlAySmFRdFk4?=
 =?utf-8?B?b2tORFc0TzNWQ2srbUI1WkFSdWtLT0dDczgveU5raU9sLyttWHowbDBhUmVh?=
 =?utf-8?B?T09zZ3QzTjhENnoxUUZzdm5IRE0xV3dQUjE1Um5oOTZKRlFvTjljcDV5M25T?=
 =?utf-8?B?b0hCSHBIczUySDFKWHh5bDZjTUJORytVdVRDelR4eDluQi80ZnlKS0pQRno3?=
 =?utf-8?Q?kNHI8uYLnmwN0f3DWnk1BRlWIenGcIWw/LAMuKYnRTeb+?=
X-MS-Exchange-AntiSpam-MessageData-1: jL+f9lrbOmP17A==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38b74a90-fc7f-40a5-32d0-08df5034e03c
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:26:54.1704 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z/2sv0W3kFNPcqIIn7ebc7N8oOzo44K+nZTQjsjyv7keM3/uqRltTeW5bUE71Bhvyuj0RLKJtNKfnAb3YvJG1w==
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

Various places have often slightly different switch cases for getting
the aperture ID corresponding to a memory target, where 0 encodes VRAM,
2 coherent system memory, and 3 noncoherent system memory.

We're about to add a bunch more of those, so unify these with a helper
function, nvkm_memory_target_aperture. Also add an nvkm_memory_aperture
function that simplifies common cases where a WARN and fallback to VRAM
is more appropriate than error propagation.

Based on Thierry Reding's earlier patch.

Link: https://lists.freedesktop.org/archives/nouveau/2019-September/033798.html
Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/include/nvkm/core/memory.h |  6 ++++
 drivers/gpu/drm/nouveau/nvkm/core/memory.c         | 25 +++++++++++++
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gf100.c   |  8 ++---
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c   |  8 ++---
 drivers/gpu/drm/nouveau/nvkm/falcon/gm200.c        | 11 ++----
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmgf100.c | 35 +++++-------------
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmnv50.c  | 42 ++++++++--------------
 7 files changed, 61 insertions(+), 74 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/core/memory.h b/drivers/gpu/drm/nouveau/include/nvkm/core/memory.h
index fc0f38981391..89e4bb61535f 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/core/memory.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/core/memory.h
@@ -46,6 +46,12 @@ struct nvkm_memory_ptrs {
 	void (*wr32)(struct nvkm_memory *, u64 offset, u32 data);
 };
 
+/*
+ * For hardware fields that encode VRAM as 0, coherent system memory as 2,
+ * and noncoherent system memory as 3.
+ */
+int nvkm_memory_target_aperture(enum nvkm_memory_target target);
+u32 nvkm_memory_aperture(struct nvkm_memory *memory);
 void nvkm_memory_ctor(const struct nvkm_memory_func *, struct nvkm_memory *);
 int nvkm_memory_new(struct nvkm_device *, enum nvkm_memory_target,
 		    u64 size, u32 align, bool zero, struct nvkm_memory **);
diff --git a/drivers/gpu/drm/nouveau/nvkm/core/memory.c b/drivers/gpu/drm/nouveau/nvkm/core/memory.c
index 548df7b76f02..1f42782536c3 100644
--- a/drivers/gpu/drm/nouveau/nvkm/core/memory.c
+++ b/drivers/gpu/drm/nouveau/nvkm/core/memory.c
@@ -26,6 +26,31 @@
 #include <subdev/fb.h>
 #include <subdev/instmem.h>
 
+int
+nvkm_memory_target_aperture(enum nvkm_memory_target target)
+{
+	switch (target) {
+	case NVKM_MEM_TARGET_VRAM:
+		return 0;
+	case NVKM_MEM_TARGET_HOST:
+		return 2;
+	case NVKM_MEM_TARGET_NCOH:
+		return 3;
+	default:
+		return -EINVAL;
+	}
+}
+
+u32
+nvkm_memory_aperture(struct nvkm_memory *memory)
+{
+	int aper = nvkm_memory_target_aperture(nvkm_memory_target(memory));
+
+	if (WARN_ON_ONCE(aper < 0))
+		return 0;
+	return aper;
+}
+
 void
 nvkm_memory_tags_put(struct nvkm_memory *memory, struct nvkm_device *device,
 		     struct nvkm_tags **ptags)
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gf100.c b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gf100.c
index e4a4fad2eafc..423bac7159ae 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gf100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gf100.c
@@ -403,13 +403,9 @@ gf100_runl_commit(struct nvkm_runl *runl, struct nvkm_memory *memory, u32 start,
 	u64 addr = nvkm_memory_addr(memory) + start;
 	int target;
 
-	switch (nvkm_memory_target(memory)) {
-	case NVKM_MEM_TARGET_VRAM: target = 0; break;
-	case NVKM_MEM_TARGET_NCOH: target = 3; break;
-	default:
-		WARN_ON(1);
+	target = nvkm_memory_target_aperture(nvkm_memory_target(memory));
+	if (WARN_ON_ONCE(target < 0))
 		return;
-	}
 
 	nvkm_wr32(device, 0x002270, (target << 28) | (addr >> 12));
 	nvkm_wr32(device, 0x002274, 0x01f00000 | count);
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c
index 912eb6c3a13d..fc1f65e54c46 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gk104.c
@@ -447,13 +447,9 @@ gk104_runl_commit(struct nvkm_runl *runl, struct nvkm_memory *memory, u32 start,
 	u64 addr = nvkm_memory_addr(memory) + start;
 	int target;
 
-	switch (nvkm_memory_target(memory)) {
-	case NVKM_MEM_TARGET_VRAM: target = 0; break;
-	case NVKM_MEM_TARGET_NCOH: target = 3; break;
-	default:
-		WARN_ON(1);
+	target = nvkm_memory_target_aperture(nvkm_memory_target(memory));
+	if (WARN_ON_ONCE(target < 0))
 		return;
-	}
 
 	spin_lock_irq(&fifo->lock);
 	nvkm_wr32(device, 0x002270, (target << 28) | (addr >> 12));
diff --git a/drivers/gpu/drm/nouveau/nvkm/falcon/gm200.c b/drivers/gpu/drm/nouveau/nvkm/falcon/gm200.c
index 7c43397c19e6..7ca506379ab7 100644
--- a/drivers/gpu/drm/nouveau/nvkm/falcon/gm200.c
+++ b/drivers/gpu/drm/nouveau/nvkm/falcon/gm200.c
@@ -256,14 +256,9 @@ gm200_flcn_fw_load(struct nvkm_falcon_fw *fw)
 
 		nvkm_falcon_mask(falcon, 0x048, 0x00000001, 0x00000001);
 
-		switch (nvkm_memory_target(fw->inst)) {
-		case NVKM_MEM_TARGET_VRAM: target = 0; break;
-		case NVKM_MEM_TARGET_HOST: target = 2; break;
-		case NVKM_MEM_TARGET_NCOH: target = 3; break;
-		default:
-			WARN_ON(1);
-			return -EINVAL;
-		}
+		target = nvkm_memory_target_aperture(nvkm_memory_target(fw->inst));
+		if (WARN_ON(target < 0))
+			return target;
 
 		falcon->func->bind_inst(falcon, target, nvkm_memory_addr(fw->inst));
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmgf100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmgf100.c
index 5e857c02e9aa..7aad34ef08a1 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmgf100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmgf100.c
@@ -189,7 +189,6 @@ gf100_vmm_invalidate(struct nvkm_vmm *vmm, u32 type)
 {
 	struct nvkm_device *device = vmm->mmu->subdev.device;
 	struct nvkm_mmu_pt *pd = vmm->pd->pt[0];
-	u64 addr = 0;
 
 	mutex_lock(&vmm->mmu->mutex);
 	/* Looks like maybe a "free flush slots" counter, the
@@ -201,15 +200,7 @@ gf100_vmm_invalidate(struct nvkm_vmm *vmm, u32 type)
 	);
 
 	if (!(type & 0x00000002) /* ALL_PDB. */) {
-		switch (nvkm_memory_target(pd->memory)) {
-		case NVKM_MEM_TARGET_VRAM: addr |= 0x00000000; break;
-		case NVKM_MEM_TARGET_HOST: addr |= 0x00000002; break;
-		case NVKM_MEM_TARGET_NCOH: addr |= 0x00000003; break;
-		default:
-			WARN_ON(1);
-			break;
-		}
-		addr |= (vmm->pd->pt[0]->addr >> 12) << 4;
+		u64 addr = ((pd->addr >> 12) << 4) | nvkm_memory_aperture(pd->memory);
 
 		vmm->func->invalidate_pdb(vmm, addr);
 	}
@@ -323,13 +314,7 @@ gf100_vmm_valid(struct nvkm_vmm *vmm, void *argv, u32 argc,
 int
 gf100_vmm_aper(enum nvkm_memory_target target)
 {
-	switch (target) {
-	case NVKM_MEM_TARGET_VRAM: return 0;
-	case NVKM_MEM_TARGET_HOST: return 2;
-	case NVKM_MEM_TARGET_NCOH: return 3;
-	default:
-		return -EINVAL;
-	}
+	return nvkm_memory_target_aperture(target);
 }
 
 void
@@ -342,18 +327,14 @@ int
 gf100_vmm_join_(struct nvkm_vmm *vmm, struct nvkm_memory *inst, u64 base)
 {
 	struct nvkm_mmu_pt *pd = vmm->pd->pt[0];
+	enum nvkm_memory_target target = nvkm_memory_target(pd->memory);
+	int aper = nvkm_memory_target_aperture(target);
 
-	switch (nvkm_memory_target(pd->memory)) {
-	case NVKM_MEM_TARGET_VRAM: base |= 0ULL << 0; break;
-	case NVKM_MEM_TARGET_HOST: base |= 2ULL << 0;
+	if (WARN_ON(aper < 0))
+		return aper;
+	if (target == NVKM_MEM_TARGET_HOST)
 		base |= BIT_ULL(2) /* VOL. */;
-		break;
-	case NVKM_MEM_TARGET_NCOH: base |= 3ULL << 0; break;
-	default:
-		WARN_ON(1);
-		return -EINVAL;
-	}
-	base |= pd->addr;
+	base |= pd->addr | aper;
 
 	nvkm_kmap(inst);
 	nvkm_wo64(inst, 0x0200, base);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmnv50.c b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmnv50.c
index 5217ce64d005..10fd79355f41 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmnv50.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmmnv50.c
@@ -108,6 +108,8 @@ nv50_vmm_pde(struct nvkm_vmm *vmm, struct nvkm_vmm_pt *pgt, u64 *pdata)
 	struct nvkm_mmu_pt *pt;
 	u64 data = 0xdeadcafe00000000ULL;
 	if (pgt && (pt = pgt->pt[0])) {
+		int aper;
+
 		switch (pgt->page) {
 		case 16: data = 0x00000001; break;
 		case 12: data = 0x00000003;
@@ -126,16 +128,11 @@ nv50_vmm_pde(struct nvkm_vmm *vmm, struct nvkm_vmm_pt *pgt, u64 *pdata)
 			return false;
 		}
 
-		switch (nvkm_memory_target(pt->memory)) {
-		case NVKM_MEM_TARGET_VRAM: data |= 0x00000000; break;
-		case NVKM_MEM_TARGET_HOST: data |= 0x00000008; break;
-		case NVKM_MEM_TARGET_NCOH: data |= 0x0000000c; break;
-		default:
-			WARN_ON(1);
+		aper = nvkm_memory_target_aperture(nvkm_memory_target(pt->memory));
+		if (WARN_ON(aper < 0))
 			return false;
-		}
 
-		data |= pt->addr;
+		data |= pt->addr | (aper << 2);
 	}
 	*pdata = data;
 	return true;
@@ -234,9 +231,11 @@ nv50_vmm_valid(struct nvkm_vmm *vmm, void *argv, u32 argc,
 	struct nvkm_device *device = vmm->mmu->subdev.device;
 	struct nvkm_ram *ram = device->fb->ram;
 	struct nvkm_memory *memory = map->memory;
-	u8  aper, kind, kind_inv, comp, priv, ro;
+	enum nvkm_memory_target target;
+	u8  kind, kind_inv, comp, priv, ro;
 	int kindn, ret = -ENOSYS;
 	const u8 *kindm;
+	int aper;
 
 	map->type = map->ctag = 0;
 	map->next = 1 << page->shift;
@@ -257,25 +256,14 @@ nv50_vmm_valid(struct nvkm_vmm *vmm, void *argv, u32 argc,
 		return ret;
 	}
 
-	switch (nvkm_memory_target(memory)) {
-	case NVKM_MEM_TARGET_VRAM:
-		if (ram->stolen) {
-			map->type |= ram->stolen;
-			aper = 3;
-		} else {
-			aper = 0;
-		}
-		break;
-	case NVKM_MEM_TARGET_HOST:
-		aper = 2;
-		break;
-	case NVKM_MEM_TARGET_NCOH:
-		aper = 3;
-		break;
-	default:
-		WARN_ON(1);
-		return -EINVAL;
+	target = nvkm_memory_target(memory);
+	if (target == NVKM_MEM_TARGET_VRAM && ram->stolen) {
+		map->type |= ram->stolen;
+		target = NVKM_MEM_TARGET_NCOH;
 	}
+	aper = nvkm_memory_target_aperture(target);
+	if (WARN_ON(aper < 0))
+		return aper;
 
 	kindm = vmm->mmu->func->kind(vmm->mmu, &kindn, &kind_inv);
 	if (kind >= kindn || kindm[kind] == kind_inv) {

-- 
2.56.1

