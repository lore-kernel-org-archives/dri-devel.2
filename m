Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054B4606A687
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JdBj4la4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3AF5111365B;
	Fri, 18 Dec 2026 12:38:11 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011015.outbound.protection.outlook.com [52.101.57.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE3B011366D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:38:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ry5iPoCC6IH11agOy7kfDBa8JziJaMMZOMvVhQFtJ3f5tNkLwJX9Rz7oR7PS+09GhWltKD/V0UKsfMPEzcRz2bqpZNK5lSFuUGtC6QHrFOpV1Oe41PWkQVMS7RSfzZjnBKSeT7cFpM6OvFSmNrdcSkRn78rXiHT/1D1Ac9+KwT/LUD7wm4cITTPtkjLMd9bbegX6hDN2n10KJ1x2yOcWcEujAMeSRc+KnMfoQwoKFe8ET5fARRbj2ioT0ihlDVl0hREYdIEg010Hsum/Z3e91j8Z/thgy2ZwDo3hQtWCbQ2IxHWn7o/4jv7w2qYw4ksLwZ5weDRFd7FeGACPqfnGtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HxoY2KuKqGLy9g0fq+yrD6H40JZeILJAtUKexhRgi7M=;
 b=q0/Oq4woBqfRG3zlRBMhN9YI6j+EiaTN1wZn/bWo+gb5nvRcjwVgD4dMVzc+/PdNFr43Q58bKWTktBExZ2Iv1xMogfvIUsQYkWnAZBZVK/IgDX0QDc2Nje2CrYxff5ttqRBo6s5+SASmP+YFjm8HeE4IWrvUGrmMJTzI7h4ApNPsK/FRT8kXmi8C2m+r+vgMbGjzW2mIlBMFx4HTBy5/iC9Apa8LHs5FuXalp0IsQ24/lTsV+QZ5AwPJD1XWwNIJt3kIuoRmwnkYKGoxz0M2cjx5yf6kK0hWcULxdQB66CtVfliWLe88om3CKko0dn0Bw7L6KYLj7ATbQYn6Q4n3lA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HxoY2KuKqGLy9g0fq+yrD6H40JZeILJAtUKexhRgi7M=;
 b=JdBj4la4o8/elaaVzGS26tVfyXTyM0HhbqdNLqvJKnTN1cHngG6SPuoiw3UMgN2N0FF8F6FaNHix7GvaaOBbUrZ1072WgwHfT/gFRoX5tvkwu7iU/V42myMz3W5L4oVE7QALv2xuCg5O+i24h/ZJ0o+4ZPCnGENZi89vLKKN2LOaQf3DLU2D/B38Yq7+6hm+awHM7j7Yc4bIW2wYNnol21ooxyOZW88wK1YUE6dwLJeXzdUQmiBTgXnPaEGWe5EIT5GiN5UI7q72AkhjUrzdYX10a6p/RAyR6MfsLkaJn5iDGrzfMBNkTIVzVqoVYKc9g1JAqVs8855sbNA2qgL8Tg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by LV1PR12MB028288.namprd12.prod.outlook.com (2603:10b6:408:515::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 12:37:52 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 12:37:52 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 18 Dec 2026 21:37:41 +0900
Subject: [PATCH v2 3/8] gpu: nova-core: fsp: compute the FRTS offset like
 OpenRM 615
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-r000-followups-v2-3-208594460e07@nvidia.com>
References: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
In-Reply-To: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
 Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4PR01CA0026.jpnprd01.prod.outlook.com
 (2603:1096:405:2bf::12) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|LV1PR12MB028288:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ef1d1b0-be1e-4c96-096b-08df5d03bb82
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|10070799003|1800799024|7416014|23010399003|366016|11063799006|56012099006|6133799003|3023799007|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022113327099003|261009223027099003|261022115727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: AMSTOg0Ze9h2scmOJ6tnax74eoV1ENIxNV5C6ACTxVKwuN9fFuc1JUWeIKB93a5V1qQjHyVnguR5TW3elPHzFeKh1aoMXlSxyQkWX4vLBoaN2be/+IdU1fn8Qp18FT7jmoIcHbWL3ppPAi3ri7OVqtlbmZr5+46q+qLs8izoY/xxemXyqojqjmgoxR0dvEvousJE7UsNnne7+kCoT49htwRBpQe1yEafIJ08osKIzbwwxhEYxOJkCTuDZO9Z/G/Tz4tLRWzfOh42xHY2IMaog8pfemypQmqxgx39et3+wzPhKwhbsDpaUNw8wbLm3kbkNcETLpCSm6tF/6DYHeNS9hwVq8WwFoKMf82vwW6tIyxoI9olVX4i767IMtuBis//4wcCyiJlRxeJn1iFDfjyStjbcMrQBTWCg5FXx9oEHYwFZG0FSlQCJe17JpMFn7zJ4OstOk3PVy2qLiDGZn9lNXFRnKJ+NYai1gOz6pLOMPv3EBydZDyarLRHw5ctWSgiJymW6ap0CEs0Xb8y3sqC9BBlhPmejdTGf2Rz0bFaJlJP4gxOR0VzFuMP1ptUKYa+jA6BftvZV3zq2QdlHDZtr2wX4gdZURWGYMN75zMCccnSlwTuaO3wFXlrZ4jL9FIFQH2aoJQG27gXPczJc6jR6X+RasyIN1zUq12Wbm289gU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(1800799024)(7416014)(23010399003)(366016)(11063799006)(56012099006)(6133799003)(3023799007)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022113327099003)(261009223027099003)(261022115727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QXluY25lQWdIbG5XR3lQSkxDeHFpei91UGJZVG9aMVgvZGtrTWdnd05NWDNH?=
 =?utf-8?B?VGFoK2c2aElQNXMyRXUyRmt1UjZyNDRqWFoydzNMcmtXQmVBL2NEL1lNT29H?=
 =?utf-8?B?TTR5aG5TSUhtbS9zRVlPL2ZkOERzT2FsUkpQMXVLODgyOE5hcTdhc1dGVkQ1?=
 =?utf-8?B?cjlsVDN2bm5YTk1kV3crWEkvMFNNakRzK0Z2Y0ZxL1J0Rit3ZHFtUFQvcDRa?=
 =?utf-8?B?alRsaHdrYWpydkltcWlramxDVVJ2QVppVU5uNEhMOC9XT3J6QURtNFNiVjVF?=
 =?utf-8?B?SThBN2VQblFGZVZPajRIZW1Uajh3cDJOYTI5Ri9VaVdKdkFWeEZMSWJGMGN6?=
 =?utf-8?B?all0bkJycExwNS9oNUtCcmpIdGI1NWtodWh4Q0ZkdkMzSlhUY0szaWVDb0xQ?=
 =?utf-8?B?VjhBMitBRFBVcXNyeHgyNHJkT3pUaDFnY3BIdTRoUUF4YjR2R2hYeEJ3VE5B?=
 =?utf-8?B?TTlsV25pZDFQZERjaENCenpuczJuWUp6TjJyN01NeVVNOEtGOWdUZEt2N1I5?=
 =?utf-8?B?amZMVjQzWVY5S0J0R0JNMDRUNnI5WmFlV0hrV1MwMnQ5Y1dkSmFkZGE2ZDhB?=
 =?utf-8?B?ODhrNURONXZoQXdCRWdhWEhYaDZlVC80emFUdWFIbXJYNlRKVDFCRGp6MXZx?=
 =?utf-8?B?M1dTWlVuUzQ1bnNiY2tNY0RpeEQ4eHRESmNvN1cwb1hub2luelNSM1g0UUVu?=
 =?utf-8?B?bk52Qm81K0xHQnAybkpYOUNFK3dwVW1XNTByMklObzhpR3hzQ2JnZEdWQ3Nq?=
 =?utf-8?B?elFBVjlzVENoZzhUMUVnbm9vU2lRTjVmcVRJSVJlVmkvNlFybktMQjBKRnBP?=
 =?utf-8?B?Q2xXbXVRQmNOM1F1Qjdkb3hIbVZMVTVMdDNXYnpsSnBEM29YOWJ2UWNaS0pJ?=
 =?utf-8?B?d3JRUzJBenhaS2lPOURKZzhFTTRBTEVkVzJTcFVFcXE5MlpweFVHWlBsam5U?=
 =?utf-8?B?MmJabHZLbG83R2FZZWlRTzFid1JIY2d4S0FXbUhtQ095UFdDMDZucFhRUnpM?=
 =?utf-8?B?UTVnd0x0YURjUGUydnV6TDVvNGhnWUUzTGQ1dEQzZHM1UCsyQ29ScHFaa0Ny?=
 =?utf-8?B?MTcwMkM1ODVOR2hLRW5ZWHE4bHYxdVN1SDRYU2NIdHNZeE1jd0lON3d6Q0F2?=
 =?utf-8?B?dEhQK2xQK0I3TXo3NzRyaGdVRUN5MGdTZDErencyYldRbmFQc2tIdGhyOElm?=
 =?utf-8?B?K3NtR3hva0lrTWFZT0VQRzVMbVY4TVRLRzNlN3JVY2hlY0U1THZ3ajF5dGZT?=
 =?utf-8?B?THhPcWZaSWt4VjBySDZGM2lqNUYzZ20yU1Y4c1NEY0hYRDNjdmRIVmg4bmpF?=
 =?utf-8?B?QWRSaFpSSVRyMk0rUnBrK0JZMm9OTVZSdVZ3ZHJJdWIxV0d4ckZweW9qUmpO?=
 =?utf-8?B?cEF6VHF3ekhWbVg4SzRseGlscnhMM2JZKzlkUy9VeDZHV3pYODYxakZWWUhF?=
 =?utf-8?B?L3FUSlZEekZ2TE9ma1FmUUpHMzhZWSs0Y2x4NkRLSXoyL1lVYkkvdVVnVEh1?=
 =?utf-8?B?Q2J2TnFPVEtwRHhwR21IMjBtNDVFazRIR1dJS1c5Y3ZGMi9DK0FYekNadE5r?=
 =?utf-8?B?QU1HRGlCNWlhOWI1ejdIeUpFc3ovRU1Dd2M5bTlmSUhaejhiTDJsd3FLMnUz?=
 =?utf-8?B?N25tR2QyTkRSVUxSUDR4N1NkbzFyZnhldjNlUE9URGRRSnkzMGNZdFhMNXlK?=
 =?utf-8?B?OVNXbENNU1JiN2xydXo1clEwZko4SXZGWVhnRU5rNjVnZWtETkJPOU9DaWJl?=
 =?utf-8?B?VGM5SWMzVHcxYTlrVjVzNFNDUERrbFVSQnh0V3ovTThTODV6T2pqWVJEaGMr?=
 =?utf-8?B?YVpqR1QwOCtkTjh4Y3IxRlM4bTZMOGR6TDdQa2hFd2FubFNSVjVRU1MxTHFj?=
 =?utf-8?B?dmJkSDZnVTV1MWUvbzVsVFhjbzkrWG8reWVNUHdBUEdrMEI0ZWw5YXVDcDlL?=
 =?utf-8?B?TTIwc1lWU2MyVkhGS3JZMSs5NXdCMWZsdHZQNXFQVWFJNWVGMk1yYzl6Vlp4?=
 =?utf-8?B?Q3VrOUcwQmRHRnJMaGEwbHg0UUluZ04wTGxVczJkeE5aKzllSXBwWU14RmQw?=
 =?utf-8?B?cU8wOWN1SkZOYWtLQkZ3QW9sOE52c1BGRUswc3dDTGExTFJoK1JRNXFWTVp5?=
 =?utf-8?B?Z1BOTzkwMHV4TE1ySkpHT0JnMURYQS8xQTV2d3VCNjJScFVEdWN2ZDc5UVZC?=
 =?utf-8?B?WUlCSndKQTNiRWFJanRTUVcrZ2RjZHdoM3lLSW1BOHBheVAxbUFnOEJMdCtE?=
 =?utf-8?B?YzNwZ2JoRURYY29QeUtTZXpQS3NJSklidmI5ZVdleTNMUC8yR3FNbUdaemw5?=
 =?utf-8?B?L2syQTN3aFM0UTNPT0JMRmVBVzZiWDkwbGQ5dVV1OWIwRWRlNXNTVWgva1JH?=
 =?utf-8?Q?TkWVUL4XkdUda7CQRQvMFJBr/sZui2oa/v52XlsOBGmSL?=
X-MS-Exchange-AntiSpam-MessageData-1: nyq1T8bJKnwtLA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ef1d1b0-be1e-4c96-096b-08df5d03bb82
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:37:52.3312 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0RVcyk4MoohZguWBKwUoHzVm4ctlJpANhvj+8+6OBtqLzw4u99TjMmOC4i5PGRCaJ5tG57YtLStHD6EZNXLpjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB028288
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The FRTS offset sent to FSP is still computed the r570 way: an estimate
of the memory reserved at the end of the framebuffer plus the PMU
region, aligned to 2 MiB.

OpenRM 615 (kfspPrepareBootCommands_GH100) starts from the 128 KiB VGA
workspace instead, and aligns the result to the 128 KiB WPR granularity.
Do the same in Nova.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/fb.rs            |  4 ++++
 drivers/gpu/nova-core/fsp.rs           | 21 ++++++++-------------
 drivers/gpu/nova-core/fsp/hal.rs       |  4 ----
 drivers/gpu/nova-core/fsp/hal/gb100.rs |  6 ------
 drivers/gpu/nova-core/fsp/hal/gb202.rs |  9 +--------
 drivers/gpu/nova-core/fsp/hal/gh100.rs |  9 +--------
 drivers/gpu/nova-core/gsp/fw.rs        |  6 +-----
 7 files changed, 15 insertions(+), 44 deletions(-)

diff --git a/drivers/gpu/nova-core/fb.rs b/drivers/gpu/nova-core/fb.rs
index e815c521c14c..e2243b87a1d6 100644
--- a/drivers/gpu/nova-core/fb.rs
+++ b/drivers/gpu/nova-core/fb.rs
@@ -333,6 +333,10 @@ pub(crate) struct FbSizes {
 }
 
 impl FbSizes {
+    // TODO[TLV]: move this into the firmware TLV metadata.
+    /// Size of the VGA workspace at the end of the framebuffer, in bytes.
+    pub(crate) const VGA_WORKSPACE_SIZE: u64 = u64::SZ_128K;
+
     /// Computes the framebuffer region sizes for GSP-FMC boot.
     pub(crate) fn new(
         chipset: Chipset,
diff --git a/drivers/gpu/nova-core/fsp.rs b/drivers/gpu/nova-core/fsp.rs
index c85975b0d67e..74d66fc00f72 100644
--- a/drivers/gpu/nova-core/fsp.rs
+++ b/drivers/gpu/nova-core/fsp.rs
@@ -253,18 +253,13 @@ struct FspCotMessage {
 impl FspCotMessage {
     /// Computes the FRTS vidmem offset for the Chain-of-Trust message. It is measured backwards
     /// from the end of the framebuffer.
-    fn frts_vidmem_offset(hal: &dyn hal::FspHal, fb_info: &FbSizes) -> Result<u64> {
-        let mut offset = hal.fb_end_reserved_size();
-
-        if fb_info.pmu_reserved_size != 0 {
-            offset = (offset + u64::from(fb_info.pmu_reserved_size))
-                // Must be aligned to WPR granularity (128 KiB); 2 MiB satisfies that.
-                // TODO[TLV]: move this alignment into the firmware TLV metadata.
-                .align_up(Alignment::SZ_2M)
-                .ok_or(EINVAL)?;
-        }
-
-        Ok(offset)
+    fn frts_vidmem_offset(fb_info: &FbSizes) -> Result<u64> {
+        // As per OpenRM's `kfspPrepareBootCommands_GH100`.
+        (FbSizes::VGA_WORKSPACE_SIZE + u64::from(fb_info.pmu_reserved_size))
+            // FRTS must start on a WPR boundary.
+            // TODO[TLV]: move this alignment into the firmware TLV metadata.
+            .align_up(Alignment::SZ_128K)
+            .ok_or(EINVAL)
     }
 
     /// Returns an in-place initializer for [`FspCotMessage`].
@@ -276,7 +271,7 @@ fn new<'a>(
         let hal = hal::fsp_hal(args.chipset).ok_or(ENOTSUPP)?;
 
         let frts_vidmem_offset = if !args.resume {
-            Self::frts_vidmem_offset(hal, fb_info)?
+            Self::frts_vidmem_offset(fb_info)?
         } else {
             0
         };
diff --git a/drivers/gpu/nova-core/fsp/hal.rs b/drivers/gpu/nova-core/fsp/hal.rs
index babd2996ada9..600121770b07 100644
--- a/drivers/gpu/nova-core/fsp/hal.rs
+++ b/drivers/gpu/nova-core/fsp/hal.rs
@@ -20,10 +20,6 @@ pub(super) trait FspHal: Sync {
     /// Returns the FSP Chain of Trust protocol version this chipset advertises.
     fn cot_version(&self) -> u16;
 
-    // TODO[TLV]: move this into the firmware TLV metadata.
-    /// Returns the size reserved at the end of the framebuffer, in bytes.
-    fn fb_end_reserved_size(&self) -> u64;
-
     /// Return if the bug 3957833 is affected
     fn is_bug_3957833_affected(&self, _bar: Bar0<'_>) -> bool {
         false
diff --git a/drivers/gpu/nova-core/fsp/hal/gb100.rs b/drivers/gpu/nova-core/fsp/hal/gb100.rs
index 7cf53aa3d1ff..42f5ecfc6400 100644
--- a/drivers/gpu/nova-core/fsp/hal/gb100.rs
+++ b/drivers/gpu/nova-core/fsp/hal/gb100.rs
@@ -1,8 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 // SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
-use kernel::sizes::SizeConstants;
-
 use crate::{
     driver::Bar0,
     fsp::hal::FspHal, //
@@ -19,10 +17,6 @@ fn fsp_boot_status(&self, bar: Bar0<'_>) -> u32 {
     fn cot_version(&self) -> u16 {
         2
     }
-
-    fn fb_end_reserved_size(&self) -> u64 {
-        u64::SZ_2M + u64::SZ_128K
-    }
 }
 
 const GB100: Gb100 = Gb100;
diff --git a/drivers/gpu/nova-core/fsp/hal/gb202.rs b/drivers/gpu/nova-core/fsp/hal/gb202.rs
index e380bbc5d58d..1091b169a645 100644
--- a/drivers/gpu/nova-core/fsp/hal/gb202.rs
+++ b/drivers/gpu/nova-core/fsp/hal/gb202.rs
@@ -1,10 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 // SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
-use kernel::{
-    io::Io,
-    sizes::SizeConstants, //
-};
+use kernel::io::Io;
 
 use crate::{
     driver::Bar0,
@@ -24,10 +21,6 @@ fn fsp_boot_status(&self, bar: Bar0<'_>) -> u32 {
     fn cot_version(&self) -> u16 {
         2
     }
-
-    fn fb_end_reserved_size(&self) -> u64 {
-        u64::SZ_2M + u64::SZ_128K
-    }
 }
 
 const GB202: Gb202 = Gb202;
diff --git a/drivers/gpu/nova-core/fsp/hal/gh100.rs b/drivers/gpu/nova-core/fsp/hal/gh100.rs
index 7f6c8e404f30..f00ca29ca2d1 100644
--- a/drivers/gpu/nova-core/fsp/hal/gh100.rs
+++ b/drivers/gpu/nova-core/fsp/hal/gh100.rs
@@ -1,10 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 // SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
-use kernel::{
-    io::Io,
-    sizes::SizeConstants, //
-};
+use kernel::io::Io;
 
 use crate::{
     driver::Bar0,
@@ -31,10 +28,6 @@ fn cot_version(&self) -> u16 {
         1
     }
 
-    fn fb_end_reserved_size(&self) -> u64 {
-        u64::SZ_2M
-    }
-
     fn is_bug_3957833_affected(&self, bar: Bar0<'_>) -> bool {
         bar.read(NV_GFW_FSP_UCODE_VERSION).is_bug_3957833_affected()
     }
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index 5872d24604d4..3a70f45090b1 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -192,10 +192,6 @@ pub(crate) fn from_sizes<'a>(
         gsp_firmware: &'a GspFirmware<'_>,
         sizes: &'a FbSizes,
     ) -> impl Init<Self> + 'a {
-        // TODO[TLV]: move this into the firmware TLV metadata.
-        /// VGA workspace size to reserve at the end of the framebuffer, in bytes.
-        const VGA_WORKSPACE_SIZE: u64 = u64::SZ_128K;
-
         let init_inner = init!(bindings::GspFwWprMeta {
             // CAST: we want to store the bits of `GSP_FW_WPR_META_MAGIC` unmodified.
             magic: bindings::GSP_FW_WPR_META_MAGIC as u64,
@@ -217,7 +213,7 @@ pub(crate) fn from_sizes<'a>(
             gspFwHeapSize: sizes.wpr2_heap_size,
             frtsSize: sizes.frts_size,
             gspFwHeapVfPartitionCount: sizes.vf_partition_count,
-            vgaWorkspaceSize: VGA_WORKSPACE_SIZE,
+            vgaWorkspaceSize: FbSizes::VGA_WORKSPACE_SIZE,
             pmuReservedSize: sizes.pmu_reserved_size,
             ..Zeroable::init_zeroed()
         });

-- 
2.56.1

