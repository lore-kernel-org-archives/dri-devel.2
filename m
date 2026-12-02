Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F7BA606A323
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=B2HxeK2s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 117FE10E386;
	Wed,  2 Dec 2026 05:27:58 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012023.outbound.protection.outlook.com [52.101.43.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A2AA10E386;
 Wed,  2 Dec 2026 05:27:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nu6YoHpQvXcWGCDZv8NxI6voXu3xmQAsitIuC2CHGqQERnA15b/LJ2x/FGeNfN2ohhmrIFOvRTHAxk7o30IVTVSsEJIowjQ4O//JIVXa9cVrgSrAWHy8ZjBaE8/rBwOmExGC5v7WNe/tG0/hQMyzeRLMc4+bVG2t8nkLzSRFFQVCJMneIo5iMwQPNw9axNgpBbKhkCUMtfXNX1pR0hXycodIgdTO8GZPZAi4ryDuSt0CM7kVMgU0s+hrwZRU7zi1zS8S7pbC0B1LF1WK2/TYbMExo15UJtW2NWd+Udk2RarKGo0J9uXEKWiKPoUF5yrjb3uZEj251xUR9voRAr2P/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U3yDTAVBrLWkJM/h1igM12ab2tSw/dWvii/v7LyjHsY=;
 b=sdoTP3LAWo1PYQTLTBtxu0SGjvayQKIFSkXcWeZe3rgTc08uVjXCzpMN5/tD+p7BUT4zp9a3u60dK5vMJ+F6nAIFQvN/FK2tXCJlbqJYsg0lcRgFMoUkhinLBiSuEM3lcJhtckLt6P5K3ix4Mh9Y0uWbeexALXSOwPyzIq/7gs8ha8TOkFqCJx02msFVIVSIE9EoUfj5Dr7xM9c8eXOFWyVWn1NNA6+4qtTy0kYgDFJel8YSbPXYfi2EG9Kg1tqS6OURsEEshM9FXab3wDLzNMvEm2oy2JzUddtkiD6CrafGzpwprqL/LK04AitHQz9YxcX8yJy+uPdaBFKcTc0xvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U3yDTAVBrLWkJM/h1igM12ab2tSw/dWvii/v7LyjHsY=;
 b=B2HxeK2sYZ7AbxKqIAfWjgLuUzNRREGd6WWt5YsrZ2sfsSpcznwa8Q94hV/k1DVIQHP7KhJJfnkviXj9do6rCWjpPjbZ/2usbPsiH8jYpLKqrhDRq4OpHgI2fP+X1vy3uOWs+PRw7MhTQ2vrztaAMcQi0fdEg08ZoT71vGjHicfS0HJP27izTHJfwUbDyd03qZeJASXI7h0q7verbX8B4cSUaEu8ZjQZ3ZEQaiJM0+GSlNi7JSU0gRXxNRVFkw38oqFfk2Pfeh1qc3ZXDhemcrfLq5tvyGeq0sHLi7lAvK4nX1iNIlJqvE3NiEG0voUK+MU9o3FWwBSCzbbDVI14EA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by BN3PR12MB9595.namprd12.prod.outlook.com (2603:10b6:408:2cb::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 05:27:26 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:27:26 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:30 +0900
Subject: [PATCH 12/19] drm/nouveau/fifo: Map Volta copy-engine method
 buffers in GPU-only BAR2
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-12-758af3553ef6@nvidia.com>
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
X-ClientProxiedBy: TYCPR01CA0169.jpnprd01.prod.outlook.com
 (2603:1096:400:2b2::12) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|BN3PR12MB9595:EE_
X-MS-Office365-Filtering-Correlation-Id: 4134afb9-2454-4030-5d43-08df5034f3a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|10070799003|18002099003|22082099003|261009223027099003|261021121427099003|56012099006|11063799006|261021123027099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: WX7ibpHmkeT8s20dmcWJyA5p6AEeDqFFzKI3bBZVfG2rZ+Xs7aMp94Zx8ToZtk75FHJFo2ylr+opSTfrcdLduBdRzjQkQvpMXMPVMoXYu1KXuHJ9dac0TM07pksrKaAIfIYX05S0uh2unKRWCPhZ9Nu3TjMUKJMFSfK6S7qPJH1Zn3zoSV9PaKUAR90XEMschwznAC+sn8IpLxsb1rCpkAULcoGLDwYalQafMZ+NMRt3R05H8WokN4jADM7yJRXNukN9KwH/Fxo0dBu2smJCWgmejeGClNQJEiwD6awF/jHuKEv9v0dG3Wfxx6PTENrPY0LfVdtyJQL8ix2aIUq3bZSHxwdOCTgomAD6pH1s00mmF4DjQ4vxSu8mDXnmX8FXBZOn3LCqdb/E/w1Q0xmRztpNO0g6UKCr2espLlY5GwtmQLsdQz6mIub3UVynqB4+O+ir6NAk7+F0QuYm/tEW0rIkMdh1URa1ZwTeYug24MxtwBdG8NkpTu1rGSZwvQOz+ffSXtRQBZCN5AJJcmXQ3/YqN4Hw51ZXW4AgOmXM60b9MesxAxPb8DYEBk6NN024G1h8FYzU6L6zIpN7JgX4dFaq0LZShbnoHxEIwDnCLoWt3ZXW3LyrPaBCb4bD1uYcx/klIcuS0E3EY/q4FOsuiyAH5OcjaeDGbyaCMT/7CT4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(10070799003)(18002099003)(22082099003)(261009223027099003)(261021121427099003)(56012099006)(11063799006)(261021123027099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aGRNVkN0djFyRHJ3Qk8zUzhNNlozZVVDeFpIcGFKTFhDdWJsMHM0aVJ2dWNY?=
 =?utf-8?B?T010enhmYm9xT21qRVI4eFNQT3IxOXpuMjZSYkhhdm5BY2FBOWt0ZWFROGYv?=
 =?utf-8?B?ekljNGt6U25zMVVxN2pPLzU5VnNRUmp0SDBKemlWTlppQ3hxKzEyN3RxdkdJ?=
 =?utf-8?B?RmFlb3ZQZ3dDdEhaMzNCeW56U1pJZXlNV3lKTFdjSnp2YlUrS0JTNFZ0MW1B?=
 =?utf-8?B?bUg5Uk9TeWQvcFRLNCtDUWMwM0JQNjFyOHZiUUI1d3pXelVJWjdSdGpwanNJ?=
 =?utf-8?B?eXNRaXltaGtnNGlJZENZKys3NHFTcjlvNm1Fcm1XUW9TRGVCYWphY2tBU0gw?=
 =?utf-8?B?M0NUTlJoRERZcmNLa0pZOHZxK0ZSWldtYy9naGszQTkrRmdoVThYWU9ORjgw?=
 =?utf-8?B?NGpnVFY1bkZWUnMxaVFLVFlQS0x5Mk1UdVk4MjVXZUs3bUU3STN1VHA1YzQ2?=
 =?utf-8?B?WUU3bTN0eGN0cDA5SWFTZm5SUGFJTFF1azJVK3N2R0NkS3FoOUhUYnJZbGNs?=
 =?utf-8?B?N0RPbytCdDIrZjYzeVpPMTN2WXQxVUlkUTVRT3lqSkFNQ2draHNNdWtEektL?=
 =?utf-8?B?MDJ2ZTBFTmR6MUVtK2ZVczhnQ0trRExQY1QrT3B1bkNjVlZ1eEZRWTFIYVFw?=
 =?utf-8?B?RHRQcEw1TnlkWm1JNGxucFYvNXhCVzFoK3RVRTBYUHErQUpPTDZadE5sL2Mw?=
 =?utf-8?B?dTVSeE5JNG13M3lFYndFNzRTSC9iMXlJY1N0ZXl0M1Uxekx1VWxmZm9kMno4?=
 =?utf-8?B?bEdxckhFajRiUXBVU2RLQXRNUHhySFh2T2lWOHZwbml3OUsxRXFvTHhwNkh2?=
 =?utf-8?B?U3MzVExNQ1pkU0ZrbktrU083VFZDR0ljYTNSUHRaSi9qRW1HcFlUVSs1SG51?=
 =?utf-8?B?ajdmNFN6T3VSNVBCaDJQbEVJc3dkZnRSc0IwUzkrY3VLbzJqa2xMRkx4WHIx?=
 =?utf-8?B?d1NWcjJrVjV0SHVueGgrUlJGbFo4TnVuMHQ0WG1FWXFoRU5CR1dzYzlnWTFz?=
 =?utf-8?B?MkhMRUxXQTNRYnZvdDdBUzBLZmxCd21ldWZNSkxIQmIyalpiOUhyTmdXTmtp?=
 =?utf-8?B?dEZ4dHJScXkzSzVzazcwODBCRCtPaGZrOEF4S3YzOURlNlIyQm5WbVlCZTc4?=
 =?utf-8?B?QXZPNG9xc21Xbkw3ald4MW1mOC9vV2QzY2hDZlBNZG9tdFkxZGw5WUhsRU5m?=
 =?utf-8?B?RU5lbmRDSTFpd21OOFR3SHZvWWpiTEl4QUJmMEpjQkRjRTlTL2VjcktOWlY3?=
 =?utf-8?B?a0QvQ29HRU5sajdTZTR2K0NNaFN6aTlodjM1K1RDR0hpRS9uUVQ0ZGJ3MHdk?=
 =?utf-8?B?cnUrRy9jYTN5L1JkOXUwRGVxcU0wNkUxdTZvcFRGL2plMnR4dXZFb0dFVjlG?=
 =?utf-8?B?UGVIam4rTHZaNFQ2RlBUZ1VudkIySXRUOVZKTFRSaC9KZFFFU29EWTB3bnZO?=
 =?utf-8?B?dDdzQzNUNmEyZklSVTY2b1NnWnVPeEFYd0JkVDFaSlZWTjhGcnFNQzhiaURR?=
 =?utf-8?B?dHlOem5uMnc3Nk9UYXQ1NTNSSm9yNzYwMkZHVnYwWFlNUDY2NkFmcFZIcFM1?=
 =?utf-8?B?dDUvbzBJUUVRT2ZsWEFhaEkvZ1hhanZVZmtYYjBwbFBoOC9HUThtWWYyRW9N?=
 =?utf-8?B?RDkzZ2lFTFZEaUk1QWt4d2NEVDg4T2xtTm5UNkw3alRvbTZnL20xcDl6bC8r?=
 =?utf-8?B?MWhkNVd2WGsxV0dWN00zWWV4Z1UvTjVwelN2N1hIanJyMERQT0IzSEJZL2Zl?=
 =?utf-8?B?OXZNYnRkQlZOSnF1a051MkxqcFdudDFRcVRTUWRpMy83Mjg2YmtRNmN5R3Jt?=
 =?utf-8?B?R3RyNVY1bXVockFmWTE5QUtYZ29rS0VpbWpRQjR0V1JsOHpKVGVKQTh4cUl3?=
 =?utf-8?B?SUxaelBkKzMwYTBLalU2Q3JnRWtWcW1VSmxsQm1YQXhKaGNTeVBFam0vc3FK?=
 =?utf-8?B?eG00ZXRFd2h2Ujc4Sk1mSlNHbzRCZDhqb3BrR2pwUzJ5T0dhQjFXL3BnaXNn?=
 =?utf-8?B?UFZUQW9LcTVvRUFrWlVrYyszbWJ6bVhsSkovQ3hnbVIxWGgwMXZ5allMY1or?=
 =?utf-8?B?Wkh0dW1rUUxyWDJ1eTBiYitKNUsxdVh6a1h3YlAxb0I0YWlXQUFGY0ZwZDgy?=
 =?utf-8?B?Q2dHUnluaDFSdUFaYi8xTmxNaTdtRENadzN1cXVNNU9BdTdpRHVrNmprYVJ2?=
 =?utf-8?B?VndtOW5tdkN5SzdreW5HZjFxWTFBZ3NrKzNaeGRTNEQwNHViT08vb0hjVThG?=
 =?utf-8?B?aU1wbkovRXVReFUxdHhxUmVqbllERmE2Lys0SWRibC9YbWFpWmRNSkRKSStD?=
 =?utf-8?B?RVpSMXlIelJEUFFrSkZUV1ROV04zVnRQaEsvaHlsN1JWSnNUdzVLVmhCaGxB?=
 =?utf-8?Q?Lxu6MvNpJhjFbZmAo1xq0iqEMGFl8plu+kxR4t4ZQFBJ1?=
X-MS-Exchange-AntiSpam-MessageData-1: akgGoXSB2oEzUA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4134afb9-2454-4030-5d43-08df5034f3a5
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:27:26.8038 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3DcIrKyxkQj5IMVlEYGwqpoj+LSTSHmpXSfp8wk/H47iIfzFJSazNVmRi7EOk8/4E3bUqRSbWn2INVGOIOqDzA==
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

GV11B instance memory has no permanent BAR2 mapping. Allocate a VMA in
the device's BAR2 address space for each copy-engine context that needs
one.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.c  |  4 ++++
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.h  |  1 +
 drivers/gpu/drm/nouveau/nvkm/engine/fifo/gv100.c | 20 +++++++++++++++++++-
 3 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.c b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.c
index 7e2d5711a1cb..dbdc60e79925 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.c
@@ -26,6 +26,7 @@
 #include "priv.h"
 
 #include <core/gpuobj.h>
+#include <subdev/bar.h>
 #include <subdev/mmu.h>
 
 static void
@@ -100,6 +101,9 @@ nvkm_cgrp_vctx_put(struct nvkm_cgrp *cgrp, struct nvkm_vctx **pvctx)
 		if (refcount_dec_and_test(&vctx->refs)) {
 			CGRP_TRACE(cgrp, "dtor vctx %d[%s]", engn->id, engn->engine->subdev.name);
 			nvkm_vmm_put(vctx->vmm, &vctx->vma);
+			if (vctx->bar2_vma)
+				nvkm_vmm_put(nvkm_bar_bar2_vmm(engn->engine->subdev.device),
+					     &vctx->bar2_vma);
 			nvkm_gpuobj_del(&vctx->inst);
 
 			nvkm_cgrp_ectx_put(cgrp, &vctx->ectx);
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.h b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.h
index 5f6abd59a6ff..186cfdcf8383 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.h
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/cgrp.h
@@ -12,6 +12,7 @@ struct nvkm_vctx {
 
 	struct nvkm_gpuobj *inst;
 	struct nvkm_vma *vma;
+	struct nvkm_vma *bar2_vma;
 
 	struct list_head head;
 };
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gv100.c b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gv100.c
index f30fe0c17f1e..11d29de7f6db 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gv100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/gv100.c
@@ -27,6 +27,7 @@
 #include "runq.h"
 
 #include <core/gpuobj.h>
+#include <subdev/bar.h>
 #include <subdev/mmu.h>
 
 #include <nvif/class.h>
@@ -116,7 +117,11 @@ gv100_engn = {
 void
 gv100_ectx_ce_bind(struct nvkm_engn *engn, struct nvkm_cctx *cctx, struct nvkm_chan *chan)
 {
-	const u64 bar2 = cctx ? nvkm_memory_bar2(cctx->vctx->inst->memory) : 0ULL;
+	u64 bar2 = 0;
+
+	if (cctx)
+		bar2 = cctx->vctx->bar2_vma ? cctx->vctx->bar2_vma->addr :
+		       nvkm_memory_bar2(cctx->vctx->inst->memory);
 
 	nvkm_kmap(chan->inst);
 	nvkm_wo32(chan->inst, 0x220, lower_32_bits(bar2));
@@ -128,6 +133,19 @@ gv100_ectx_ce_bind(struct nvkm_engn *engn, struct nvkm_cctx *cctx, struct nvkm_c
 int
 gv100_ectx_ce_ctor(struct nvkm_engn *engn, struct nvkm_vctx *vctx)
 {
+	struct nvkm_vmm *vmm;
+	int ret;
+
+	if (!vctx->inst->memory->func->bar2) {
+		vmm = nvkm_bar_bar2_vmm(engn->engine->subdev.device);
+		if (!vmm)
+			return -ENODEV;
+		ret = nvkm_vmm_get(vmm, 12, vctx->inst->size, &vctx->bar2_vma);
+		if (ret)
+			return ret;
+		return nvkm_memory_map(vctx->inst, 0, vmm, vctx->bar2_vma, NULL, 0);
+	}
+
 	if (nvkm_memory_bar2(vctx->inst->memory) == ~0ULL)
 		return -EFAULT;
 

-- 
2.56.1

