Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D794606A6A5
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=P+fldMie
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05DCF10EDA7;
	Mon, 30 Nov 2026 08:43:15 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010069.outbound.protection.outlook.com
 [52.101.193.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4548C10ED93
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:42:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qsotrQ5GG2gI3LSnRDPSKt+GA7kjvsrzYC1OFYB8uSyvOuEFs8wJdUCysXc1O3DBnfqkxr3C6IURGUgkUXw7MYASPBSd9NoBCDbW72wf3K5s2BrIDPO+MjNUUY4K3nx97SEXFgRBGhpt9xUAjD6tII08L/SV3XxqUjuqzG2kzDlZxXLHzj6FtN4uMWgbPlMtSpNNIeWX5twZN+c5A+EpeKREuK066yT/fydbDF2r2pSwEVW5AnP3koG/NkRMTvaBJ4Mh+37lnVblJRotnh1/8RgzA0aZ8U5LMp6BPvdaepsoCQYE5CrV8ihS1EaSUTCshtaMmiN4Llixoc9KK1i+UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=unP8ZTI7QFY5N1z5AZfZgklwy6LV/8HPw88tMcRahkc=;
 b=JqKMHJfkD127UbI/EV4cgjuofn93WFU+1W7BMAaQvP9tFn1TxQXyyJDqNKms0iJcICPloEqZsKUL5VSa66rzb0f/7cQEuuyOCLZ+E0/JhE6qT0XVFxpra4eorOn9z7WG/dIm0Hc4dcJvLgc12etaFXpOsAT9Q90ThccZuKxH+S+FPOwP/YxSlJEsKk3s/uz9uj8T5CbP/n0s7VDnp4Ju3iCsWSJ1H7RWLd6gqxz12iCdGLi/2rYy7/hdoISPCxpDeUucig4CLW++OUclx6GZklpSL4L7V+KzNeHJEJPqbwymTktKyXxsW4N9qqXFVMG9Dh7VoWS40ZUgVCuTtPJiOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=unP8ZTI7QFY5N1z5AZfZgklwy6LV/8HPw88tMcRahkc=;
 b=P+fldMieGjOa5p/OsXRwPegwHA7A88S1UPN72pwT3DmE8TslTzlpReAuoXqbYjlGxdMcVU6UsA+4dXmm4hTlF1r+MRuDH8HJqRjB0o2bZMUG4NWbnmJZRNUk856Y+uIEuGFztHrnAXoyuFlZur38GzDzXMoic+E7i6B+ITem5Kty6k4S0z9/J4m4Kj/mXkM8ZHpOFZyrWhb+YxoI87b+qUfEf/mDECQVP8ToAI+PaSsD5G82DGW4W6ft/DHvAYNJF2TchTjF9hIBLtgLKFx7DiEi//4fWZkS3eGdZ+5CNPXtiP0owu2gi79f0TaL++9BP/H7SVO0OdtsV50yCYSgRQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS7PPF5A996E821.namprd12.prod.outlook.com (2603:10b6:f:fc02::946)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 08:42:45 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 08:42:44 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 17:42:30 +0900
Subject: [PATCH v3 04/11] gpu: nova-core: gsp: add the short name and GID
 to the GSP_INIT reply
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-r000-staging-v3-4-55aceca8e958@nvidia.com>
References: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
In-Reply-To: <20261130-nova-r000-staging-v3-0-55aceca8e958@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYWPR01CA0018.jpnprd01.prod.outlook.com
 (2603:1096:400:a9::23) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS7PPF5A996E821:EE_
X-MS-Office365-Filtering-Correlation-Id: 29fe3787-9762-4386-8b21-08df4ebde758
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10070799003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: cjiWN5+VS9hzAgB33jcvTl09DGH86wNjYMPXW/sJ3phISQ+za4OKajYulUt0cnz4PBDx6LnRSqp0v3UqFlNltbsBzwb7H2cI/rZ7y6CTGtEBeWZBQj3ssKQGdUVwXTiLOmUgNYnkgCmsOmhATS/lP/wcBJBvCn4ssecQdt7tsX6o5wy/B9zj/2wHcG95CzddV4Unw5mYHBPr5FfzdHg/32fgPbAROMx6Tlu0rxYmlpcKfE640snwzAPf5UrbM+JkmXBiNWsGJ3baBJ+HUnzUHS6IF5vQbXXo9GQH+UifNLVlu+PZgBOeEPMw9A7rq7qxSmXrsO9qZ9XFkzoBt3efvlbZBY/lGJpvOrLwgAV9KrxrmFByEJlVA7RFT0DpLN4BMEyyV+5sV9LQURmP4OFGEBlN8M5wBIQtrBJKdFJaX1VbrJoUF/3epBlKrr4dt7cwQyE6ngojK1I5rxp/6Dt+WPLQQfkdWRixh6UidlmtHl5NTer7C8omYrN70al/9g9KpkiODJ+QKYzkr5hnSmi8jVCqjYENk7bPHlG1+xd+DxRV5o92BdRALPJvn2Ask4/8bsOfuYy97l9kCKXXgNOXiKcHM9oO12mdptehFwl/B6XikLBRkgTQ4u3/r/New0rdcVQcZea8QRAw1fSArhsVJ5c3rI4Ly3hxx4looOX/qnE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10070799003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(13003099007)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Wk1lTzJqNGdIdEhEYnJCUDg2WWkvT1F5VjF0UVk2WG1QZk04MW1helZlTnhD?=
 =?utf-8?B?blJrdmZwS09CbXRmTW5VY3VHVXpGRzZTRkFnL25rOVhyYXVUSzZYOEwvM3Bw?=
 =?utf-8?B?aS9jTEJxd0loMS9sam1WbFVDTW9weE1QQ1ZHMDBlS0tRNXVpOXlkQW01d1NV?=
 =?utf-8?B?N1NmVUR0OHBrSmZRQ0VsaFRLUlVSa1RobGlLSFBreG56QUJESUV4RFYxcXE4?=
 =?utf-8?B?amJDS3JPSGJabHBKT2NKWHlVZG02Z01DcTdxV3Z0YmNwVFEwcE5YaWNyVFJh?=
 =?utf-8?B?d05PZElUbytSNEtHakNid3VEQlc3NjhDQmtzUVROTDdTS3ZESGhrZVFEenhu?=
 =?utf-8?B?RW41em55SDhRcTdnVUp0MGRvektMSDhSVnlwZ1RWaTdqMjdHNDlvc3NTa2E5?=
 =?utf-8?B?TXFRU3BiU3YwaWFQTXRuT0NJWWUzYS9TVXNJQlJiMU8rQUlURnBYN3ZPZ3Ur?=
 =?utf-8?B?a3BBMlRQQlFtdmFnTitaNmZrY1NKcG9xL2pTZnp5K3dFT2NVdGN1N29wRndm?=
 =?utf-8?B?ZkNqNG9IMC8rTUp0QzA0OUVlNnNLTi9nRkZETFdpNmlZQW1hWVo2bW1kVVcy?=
 =?utf-8?B?T0FaMDAydm0yZjdObGN3SExtcEFja3dJQmlpNW9UN042bjdob200SkNpTjBF?=
 =?utf-8?B?K21ua0x4UnRoOFN3SHU1SHhkS2VIeUsxN0E4WDg4MTl2VTZ0TlFQL3B6dGNH?=
 =?utf-8?B?UWVEU25SSWovT1lGYk8rUVZTSTVGbmp1dU9FWCtGdlo5MDcySHZ0OVBFVjR3?=
 =?utf-8?B?MEhSL0pDaFdQMk9XNDltMHBRdFdSVXhZb3A1eTVoZWhtWnJlVXVYOTFDK3Iy?=
 =?utf-8?B?RWhhalM4YytPTDZMNVBtdVp1ek9BRVpRVStxdHRnNmk5L3JYS1Jkd0grcW40?=
 =?utf-8?B?dlZxSTdETExQY1IzanFOKyt6cXNWSHljSkU4UHZnaUpYbDNEMmoxcGxTaTVY?=
 =?utf-8?B?eFp0YkpEYVd3eGdtdHF4c3dMb3FTYmJiQ3NWalNDaExUYlp2alNvUFMzcUdW?=
 =?utf-8?B?ZHdOZklHUjBzR1c0ODNmRmlCc0c4MmpqU0dkUlZhRXE3WDZnZ2YwVGNkTE8r?=
 =?utf-8?B?MXdHYkxDOUdvd0d1RGh4MmloRTR3MEhsVktVbmE3b0tSU2duUWE1REcwSHgz?=
 =?utf-8?B?d3FEVXc1YWNMSFk1QlQ3d2F2QUx2YkxCSmdRREVGVm51WTE0RmhtVnozVzlm?=
 =?utf-8?B?K2ordUh1bWpBcExiZmhqeHgvRGlGSytaKzhjekduaEN3L0h4TmtVSGdJaVdt?=
 =?utf-8?B?VFhzbHpCSmFhZWJwRHI5cUhGcUVHcHVBQlkwOTdKZVZVRW1td2VIbHlWalVw?=
 =?utf-8?B?RG9saFZxSEE5OUVlajVvZFowOWNXZFB0UFlQY3dQWG9nOVRWSDlWbklocDh4?=
 =?utf-8?B?R0pDdmhtMHd1TkhWd0k3NTEya3VnTHNPTEhUN0VkWE1WVTBtMUFvcHBBRDl5?=
 =?utf-8?B?SHBQZFFsZzZrRWVleVF0d21ZVDVGQVIyNE9JZnZRQTFrV1p0cXYvZjYxOFFJ?=
 =?utf-8?B?K20yVDZwNysvOFFIR1ZlNFJWRWdWb0YwVnlKY292L095K04wb3dvZkNpcFBP?=
 =?utf-8?B?L3BLRkROdkJPWGI0Uy9rQmxlOEloTjhJWXplUTRvbWlzMzA2MUlRRSs2cGhM?=
 =?utf-8?B?aFBxTUttNk9wNUIxUUROK2hwSVVwY1ZaV2lRWmVFRkswbGlDWTcvQkdLZHB4?=
 =?utf-8?B?dU5oUHY3U00zUEMyUE1RZy9acWx2QUcwR2tXWXF3WDFDRjFFaVVvV1Nnc09u?=
 =?utf-8?B?M0NRWnFPL1p3ZkI1MkNKblRybDNhZStFRk5qcVg2dGM1Z2dKeWVjQk92ZDB2?=
 =?utf-8?B?dXFlaDVRaXVYQ1VoaUFHYlpLVXBQdEdkQkRqbElNcEFPV2VSYTlERk4vd0ZL?=
 =?utf-8?B?ekpla0ZJRlhmM05Qa3lXYUh3ZTQ5WVlnUVRLaG5sZ1RJTDRCS1J3Ty9vb0xj?=
 =?utf-8?B?NUxjQ09FYVZNWXFzQjR4OHNteFFlSEpYZytjL1NoVTVsWGxXTnF2bkh4MEY0?=
 =?utf-8?B?aHBtN2drdThmT0VKVk1RZVhRbFRmV3NxalRxb0s3QjZOSjNXbUNHcGFROFRj?=
 =?utf-8?B?eDRaaTNjakhoVUFZNWVWd0FYckUyZ1BPMytSb0dyd1Y3TFZDazNCZUxYSmlE?=
 =?utf-8?B?d3RoRG5sTy91WTNVWlk4WkJOS0lyeUhjaFAyVmFCaUtjbDFHUnU3M0dwbFc5?=
 =?utf-8?B?cU9hMlJrVERsdDVrYzdjWE11eEhjL0R4ZlFydWJueU91aVhvRTNFdkNnYzJi?=
 =?utf-8?B?YTM2YlRncHduSXJIcEp0U3Z6bW5iM0xIeFYxUFMwUnFacTlBa00zTzhYVkJ2?=
 =?utf-8?B?cjFEVUF6S3g5enBvaG4weFVqeGdWOEg0L015bTRwbWJrRnJ5QTRKbFpReVVi?=
 =?utf-8?Q?6jUNeDdGjriJOuW2zLjhI+Nat8MonUsqB7ZPdZk6u/POd?=
X-MS-Exchange-AntiSpam-MessageData-1: xX8bug8bONF6SQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29fe3787-9762-4386-8b21-08df4ebde758
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:42:44.8047 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kr6WjI7LOJ5Ty5dqREPLa7n6DxR+AM07Zsm1x23pdQ9J0lVYCutF73IuonAGNpqZmkwAiOH3VYry0s1A8BD9GA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PPF5A996E821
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: John Hubbard <jhubbard@nvidia.com>

The static GPU configuration holds the short name of the GPU and the GPU
identifier (GID). Nova-drm reports both to user space, and the r570
static-info reply provides both.

The r000 GSP-RM sends both in its reply to GSP_INIT, and nova-core's
schema of that reply has no key for either.

Add the two keys to the schema. Move the lengths of the names and of the
identifier onto the static configuration type, so that the schema and
the type share them.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/commands.rs    | 11 ++++++++---
 drivers/gpu/nova-core/gsp/fw/commands.rs | 23 ++++++++++++-----------
 2 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/commands.rs b/drivers/gpu/nova-core/gsp/commands.rs
index 095fc0a3d972..91f63f704e55 100644
--- a/drivers/gpu/nova-core/gsp/commands.rs
+++ b/drivers/gpu/nova-core/gsp/commands.rs
@@ -14,10 +14,10 @@
 /// The static GPU configuration, which GSP-RM reports in reply to
 /// [`GetGspStaticInfo`](rpc::GetGspStaticInfo).
 pub struct GspStaticInfo {
-    gpu_name: [u8; 64],
-    gpu_short_name: [u8; 64],
+    gpu_name: [u8; Self::MAX_GPU_NAME_LEN],
+    gpu_short_name: [u8; Self::MAX_GPU_NAME_LEN],
     /// The 16-byte SHA-1 based GPU identifier (GID) reported by GSP-RM.
-    pub gpu_gid: [u8; 16],
+    pub gpu_gid: [u8; Self::GID_LEN],
     /// BAR1 Page Directory Entry base address.
     pub(crate) bar1_pde_base: u64,
     /// Usable FB (VRAM) regions for driver memory allocation.
@@ -37,6 +37,11 @@ pub enum GpuNameError {
 }
 
 impl GspStaticInfo {
+    /// Length of the buffers holding the GPU names, NUL terminator included.
+    pub(crate) const MAX_GPU_NAME_LEN: usize = 64;
+    /// Length of the GPU identifier.
+    pub(crate) const GID_LEN: usize = 16;
+
     /// Returns the name of the GPU as a string.
     ///
     /// Returns an error if the string given by the GSP does not contain a null terminator or
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index b4bdbddad79f..d6926709a368 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -18,6 +18,7 @@
 use crate::{
     gpu::Chipset,
     gsp::{
+        commands::GspStaticInfo,
         nvkv::{
             nvkv_decode,
             nvkv_encode,
@@ -176,12 +177,12 @@ unsafe impl FromBytes for PackedRegistryTable {}
 
 impl GspStaticConfigInfo {
     /// Returns a bytes array containing the (hopefully) zero-terminated name of this GPU.
-    pub(crate) fn gpu_name_str(&self) -> [u8; 64] {
+    pub(crate) fn gpu_name_str(&self) -> [u8; GspStaticInfo::MAX_GPU_NAME_LEN] {
         self.0.gpuNameString
     }
 
     /// Returns a bytes array containing the (hopefully) zero-terminated short name of this GPU.
-    pub(crate) fn gpu_short_name_str(&self) -> [u8; 64] {
+    pub(crate) fn gpu_short_name_str(&self) -> [u8; GspStaticInfo::MAX_GPU_NAME_LEN] {
         self.0.gpuShortNameString
     }
 
@@ -189,9 +190,9 @@ impl GspStaticConfigInfo {
     ///
     /// GSP-RM reports the GID in binary SHA-1 form, which occupies the first 16 bytes of the
     /// GID info payload.
-    pub(crate) fn gpu_gid(&self) -> [u8; 16] {
-        let mut gid = [0u8; 16];
-        gid.copy_from_slice(&self.0.gidInfo.data[..16]);
+    pub(crate) fn gpu_gid(&self) -> [u8; GspStaticInfo::GID_LEN] {
+        let mut gid = [0u8; GspStaticInfo::GID_LEN];
+        gid.copy_from_slice(&self.0.gidInfo.data[..GspStaticInfo::GID_LEN]);
         gid
     }
 
@@ -386,7 +387,9 @@ struct GspInitRequest {
     // https://github.com/rust-lang/rust/pull/154377
     #[allow(dead_code)]
     struct GspInitResponseSchema => GspInitResponse {
-        gpu_name: TruncatingArray<u8, { GspInitResponse::MAX_GPU_NAME_LEN }, 0x2000>,
+        gpu_name: TruncatingArray<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }, 0x2000>,
+        gpu_short_name: TruncatingArray<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }, 0x2001>,
+        gpu_gid: TruncatingArray<u8, { GspStaticInfo::GID_LEN }, 0x2002>,
         fb_regions: Accumulated<FbRegionSchema>,
         bar1_pde_base: Required<Key<u64, 0x1020>>,
         vmmu_segment_size: Key<u64, 0x1050>,
@@ -398,16 +401,14 @@ struct GspInitResponseSchema => GspInitResponse {
 // https://github.com/rust-lang/rust/pull/154377
 #[allow(dead_code)]
 struct GspInitResponse {
-    gpu_name: ArrayVec<u8, { Self::MAX_GPU_NAME_LEN }>,
+    gpu_name: ArrayVec<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }>,
+    gpu_short_name: ArrayVec<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }>,
+    gpu_gid: ArrayVec<u8, { GspStaticInfo::GID_LEN }>,
     fb_regions: KVVec<FbRegion>,
     bar1_pde_base: u64,
     vmmu_segment_size: u64,
 }
 
-impl GspInitResponse {
-    const MAX_GPU_NAME_LEN: usize = 64;
-}
-
 nvkv_decode! {
     /// Schema for one FB region of the `GSP_INIT` response.
     struct FbRegionSchema => FbRegion {

-- 
2.56.1

