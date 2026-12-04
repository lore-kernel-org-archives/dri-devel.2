Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49099606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NULkXZ7w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92C5F10E5C9;
	Fri,  4 Dec 2026 04:06:51 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010048.outbound.protection.outlook.com [52.101.46.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8158F10E643
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 04:06:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JUcEJ2fXmFDWVvnfqszpv0nwo2tP45u31LhyukaCmwL7VMeTdKF+h82UidTi4QXQcAX/yJFizeQoWNbr20VF/+g6RPAMLEKHiYYhanBKntOxd9+pdQ275h4aZrBmSTkmg7eOF0PhgWpsk7ONKb50aHgXRyT+H9mbShcVQiv4j3i/AH5HwDgYsQyHVMBgE9yvdteWTIfObG2Nl3tW663FJWNmABxosLDuuZ+/vtz6uUSpOWNTbfKt67c/cAdp9g2Suhch0ebCvll1DTkugW3jd4IpgEZ+PCKU5Lrhpd5OngvXxVzWiT/zI7P4vuIql1CBiVI0/PFGuZNhl/FTj0+Hbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HzHx8rMKSn6XpwP9KDNzuoHzn/eYQWjPVsSwHm1uqCc=;
 b=swzZdQ7K3MrbaD4yuEfIuax88BCgKM1TM0N2c51+MiB8GJasSxVEtEv0i/kIccyldLdY06MH894aKRJi3Ffr3vYU5TxLXtWF31TIeVuGfwP+KinxUh5VyYb6xCw5BrnoySyFbjaY6Nm74Y7ay+dnGaxURvQIUOPuHl0gogL/dj6bSsHEXBIS52Zv57VE56icJe3enP7j2/+GepRwb05X8Yi1QK5qOnNDuqRW352Z0Mq6mi9mYzSGFOML3Z7a06U4umVuV3GtLwXE1VE+3D7JRYxaKboymxl0fvhk16+N5cIK3Mm7wZpXzj5dDs4oN0H+Y2KQFpAyivRGPn8Y5zNkPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HzHx8rMKSn6XpwP9KDNzuoHzn/eYQWjPVsSwHm1uqCc=;
 b=NULkXZ7wdltJJLjPGtrWhQfBfgXdprpnxQXJgYNJywRC7cc6y8aLZdH5en9AsoUmZBdZx4j+4Gg//z6iOtNGgIizOWRC/Wp+M8LhcyJxE+oBA8EILpWlnGJ2sGow/lVa1YWfRpqvUJEfirv0XTxs401jZGC2dct2V84m9YKjFKBznX9ZD8zxWCXNWt477L1Kv0nRepimE2dQRv7b2PEE8glSZJxjCbwQVqXECvLrTUUA0lJ/dn1/lLPOGaejlVAZ8yZR0yjZJE7JPSkVW/38RpN5P7lBasWLuDghzbvYCifbU0bdZdo1XKahxHCoZZXRz5N0wFSmE1LmUYj3OjPJUw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by SA1PR12MB6893.namprd12.prod.outlook.com
 (2603:10b6:806:24c::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 04:06:41 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:06:41 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 04 Dec 2026 15:06:13 +1100
Subject: [PATCH 1/2] gpu: nova-core: gsp: Add compute properties to
 GspStaticInfo
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-nova_gpu_static_info_v2-v1-1-162bc6bf0a4a@nvidia.com>
References: <20261204-nova_gpu_static_info_v2-v1-0-162bc6bf0a4a@nvidia.com>
In-Reply-To: <20261204-nova_gpu_static_info_v2-v1-0-162bc6bf0a4a@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>
Cc: John Hubbard <jhubbard@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, Alistair Popple <apopple@nvidia.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796357190; l=5479;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=7wOV/YSg1hwAZN+5zXF/iBIQHBmF1ImodvAPg+hCVkI=;
 b=djDA2ZYO15RmL0z9odvDwdstBpaz3fLKatwFrrXaT1RKeP8mOqkOsDi9WHoVqKxDr+z88ENLN
 VgVM5YYtgEhDMqJskm2szBdNbCSKkUBToWeUKn0yQRAcn440wA8WjYu
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P282CA0108.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:20b::14) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|SA1PR12MB6893:EE_
X-MS-Office365-Filtering-Correlation-Id: 151c97ff-9882-4b9e-9e46-08df51bc0042
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: xAaBBHsk2kiAoyrl0vfiIyDQk5JOp+PYQdqZyfex3L5W4xJjI9WkmVJhStQJoZ8CG8qwZUL7xhZHFcf/2Fsppm5SAYOQHTkERUHmabZXM8Kzeh7C1L8ZaFL0ylr5tUf0Sulps0VkTuYsSxxrRWUerLc/PTuSESGweJeSdNEJbd0TOfcm+zvgeCuMLycWasx2kQ9LA/o1ndrPBD4BFrDjv0S8ghpaZGu62BjtbK5aWncmog2HUbQyM0Cw3PxpUhExN2M+ZPVzrTGwN0DwxU4uww40b9bf3zOzA4GlO+LqH7ujBZHb4TxxwgCQCtNTCLklA/bh0P4SCFR1Ilgpq04bjAz82q/3OB43B6EdPRCxuH1avf0/ACmjwkDNxTfnYYHwKPgljLMVFWr/EXpsrY758qG4JO+WJJso5UonAo8iR8axV5vnQqrYJYJJVYEMmgXs5DXU9upgsDqrp6EYXjfoTcLdkQGCxRfkNR3uUyXi0ULDCDH2L1Qk8AmbeHyTx6juf2cUmF4rqX4shKSBTdLHcyqVQAbz061MWyFlS35daMN31Xvbpy384fP70/433YJHycGVg0WYABnWdpVaP1al7ZVusIIXV/LCl2lSBzoIKgV+1lRzLVwy89LRqlUdXvsQ9/BsYFrD99JJJehDkLc4oCtd04rk3pfp8FndH0x/+Gg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR12MB598757.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dVg0VTdBR1pEMEdQTmdDejRZUG5nN1BwTVViNmQ1UlhpekE0aUpTZHQ5UHRM?=
 =?utf-8?B?bnZQRXM3OEF1QkhGMTlIaHlZcFZ4cGE4U2ZRUnhsL0NpVDJZYzdaeEpMNEdh?=
 =?utf-8?B?eVo4WVJtR25iR05TaWxvUGxJN1BBaHgxZVorTHJHYVpYVXRISnBoaGcyTGNG?=
 =?utf-8?B?cWlkNkNudXpBTk1NZC8yOHJ5K2ZSZEVQK0tVWmRvOXlCWW9Hbjh2QWVqbmFz?=
 =?utf-8?B?NEpiVjdRSGtFNFdFWG5raS9ZNytnZUNmVVZmcnQxTXB5SXZwaGRwWjFsc1Np?=
 =?utf-8?B?ZXU3dnVhZVR4NndTRkVRZWlMdit0Qmp0NHFkUkRmUkIwNlIvc2NPTVlGdjhY?=
 =?utf-8?B?aXlqanh2U3ZuaUFRdURsdjNOZVZtcUg0VHg4MkNGMHN5SnRBa2wyYXJWQkUr?=
 =?utf-8?B?TDRoSEMyZjdIUUJmZmtXQzY1RElVZHNnWjcvdWNBNjFIWUVTWURGVVFtd1Nn?=
 =?utf-8?B?TzdvS0V2Qm9pb2poTjJ3YmlKZG1nTVIzVnVUSnBGQkdoMzQ3QW9HYmdVZTZG?=
 =?utf-8?B?TEZ6WFI0cnRSVHFJNHFEdEFhVkNsZ2NkN2tpUEdDQzJQM1VXeUN0TDEraGZJ?=
 =?utf-8?B?ckRtK2xaUlpZaUh6cnFHVUVIek5YaWM3dHluekpybEpPR1BOY3pZc0U4RzFF?=
 =?utf-8?B?TlhGeHVzRk1IQ3ZMODkxMmdYdHRVcTR1TTZjbkdWMmdjWGNUSVJCSVN6V2kr?=
 =?utf-8?B?ZnlDZzB0MDJId0pXZGtnMVNoNG5lUktteDRKV29PUVhtdzlzaFVhcG5ZVnRv?=
 =?utf-8?B?MmJxT0tOOEZZb202bnB1ZGZjUE1qQ3lDRGs4aHp4cE5xNUVlc01EcWFXOGlI?=
 =?utf-8?B?cU1kTUtaTGthRjF1MnVYVlVqZTlPT0pBdkU0YitsQm5qTUgxM1NYOW9PN0V0?=
 =?utf-8?B?WG5uRnVDRHVrUHd2cnhTRjlmZC9sMnREVHlxa0FKeVk0aFBzajUveTVaanp0?=
 =?utf-8?B?dEFyYzJma2t5L29TZWM3YXJlS3RRcUlRdWV4UjluWHdHSXFsNzRlNlpVTjda?=
 =?utf-8?B?MktQZlMreUw5SHg3WjJhT2J6RXBuOVlSMmEzZm9KQ2dKR3VZcC8relBRejN1?=
 =?utf-8?B?MUFJdHdxK054ZndYa0FwQm5aVFlyWHFiUmxvUFdZYTl3V0VFVGF1d05uTmlq?=
 =?utf-8?B?b0xrTkxScnBKRnF6Z1V2TXcvUDZLN2o2RXBrRk5xV0pQTzM2Wm9CZzdTd3JT?=
 =?utf-8?B?SlhtZUdoYjdpc0N6Tm9JY0IrdnFueDJFRDBXY2JDSm9QY2U3NEk3SUlid2tO?=
 =?utf-8?B?TG5JWkZyUDBOSGY5anZUajJDcGwwRHRGYUJhUGtsa1BLOXMzS0xCdlRFZ1hM?=
 =?utf-8?B?cVRwM2tsZmFoSW1ZTUpmVmtyc3VaMmxsUkJySHF4WFRxNXUwK2MrcUw5UTN6?=
 =?utf-8?B?UjkrYUhkbjVCMWtiYW96VElBWDFyek8vRUE5aldGVUF3OS9sK2hSUHREbTAr?=
 =?utf-8?B?UWF3YzBjZXRmd1N1YXBjUXRneXZrSTNITVc1Tm5aUGNGZ04zblBrVXBYYXhq?=
 =?utf-8?B?VURFZm9INkdhNUlweUJudTVNQTZKeGd6eHlIcjFiSGw1L3FHeXdLaUIyY3hW?=
 =?utf-8?B?ZmpiWURSWTJlY0dDb3dyN3VENklia1MzeERnKzBqeEFNTjlRVytZR2RYN3R3?=
 =?utf-8?B?eG9YU3lubzhEL3RUOXU5Um9qQWJrZlpCdHpMR3NKTCtiU25xK1A1OEVwd2lq?=
 =?utf-8?B?bkluL0lwV1lWVDRrY2lRUWs5VTFpMGRabTNUNjBJUzhYZCtXZms4dC9WaUtE?=
 =?utf-8?B?V0lZS2dZWUhKeS9MMzVNUzBZTHF3Y0l0OXpMQ3NiZlNXWkJQN1hVc3FaeEk2?=
 =?utf-8?B?M0dJR3dHQXQvcllIYnBxUEtaSUdWdjkvQk01TzhBYjk5N0FPSHkxSEN6YzIw?=
 =?utf-8?B?MXlSeWlYL1BRTXlQVThPMEZGckJPZW4wY0NDNTBZSTJEamV4QkRxQnphRnMr?=
 =?utf-8?B?WlArUkM3KzBRL0pmMVdDUmZDSWZrY2hObldtdy9UNEdyaHFvN0pyQk1TbmtZ?=
 =?utf-8?B?Y2VSYWNFYVdmVVZGL3lzZVU5ZTlMcmx5cVNVdDBrMnl4QnZUTFlaaStPRVFr?=
 =?utf-8?B?VFBPYktpdW5RU3NLdmpTaVQvOUR5bTB3NnlIUktydEthNHJlVnNHOGlkRmlN?=
 =?utf-8?B?ekd2Umg1NVBPODVXY3NnSnI1UUNZS2FLRVByUTdEZEIvT3kwUXAwUHdXdUJX?=
 =?utf-8?B?MmR3T3hOZ0FMZndIcFNzZ2VlK3hZRWJYeHFlN0o5K1FacG1qZk1wT1dMVm45?=
 =?utf-8?B?WGRJb1lHVmNEVGZaY3ljTnQ0enN2ckw3MFppak5VbUIzempXc1R3Y2hxaFMw?=
 =?utf-8?B?RERWY0ZFN0Z6MTFOZ2RCVFFXUjZIOGEwU0R5ck9iSGdDQVBJVTYzQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 151c97ff-9882-4b9e-9e46-08df51bc0042
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:06:41.2212 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Mc+rWLrh6AzwBoY8aPMXzrBnxR+6QQqDWWzuaTFVkfPpFD5moOljV7b8qhu37NQ2COshtLaF9qlJswmvX+6anQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6893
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GspStaticInfo holds the static GPU configuration which GSP returns in
reply to GSP_INIT, such as the GPU names, the GID and the FB regions.

GSP reports these as keys of the GMCAPI static config, so add them
to the GSP_INIT response schema and to GspStaticInfo. A subsequent patch
allows nova-drm to report them to userspace.

None of the keys are required. Firmware which predates a key does not
send it, in which case the value decodes as None. GSP also reports zero
for a clock it cannot determine, so zero means unknown for all of these.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/gpu/nova-core/gsp/commands.rs     | 14 +++++++++++
 drivers/gpu/nova-core/gsp/commands/gmc.rs |  5 ++++
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 42 +++++++++++++++++++++++++++++++
 3 files changed, 61 insertions(+)

diff --git a/drivers/gpu/nova-core/gsp/commands.rs b/drivers/gpu/nova-core/gsp/commands.rs
index 985cfc2a958e..e7281fb8997e 100644
--- a/drivers/gpu/nova-core/gsp/commands.rs
+++ b/drivers/gpu/nova-core/gsp/commands.rs
@@ -23,6 +23,20 @@ pub struct GspStaticInfo {
     pub(crate) usable_fb_regions: KVec<Range<u64>>,
     /// Exclusive end of the FB physical address space.
     pub(crate) total_fb_end: u64,
+    /// Number of streaming multiprocessors (SMs), or `None` if GSP does not report it.
+    pub sm_count: Option<u32>,
+    /// Width of the FB memory bus in bits, or `None` if GSP does not report it.
+    pub fb_bus_width: Option<u32>,
+    /// Size of the GPU L2 cache in bytes, or `None` if GSP does not report it.
+    pub l2_cache_size: Option<u32>,
+    /// Maximum frequency of the graphics clock in Hz, or `None` if GSP does not report it.
+    ///
+    /// GSP reports zero if it cannot determine the frequency.
+    pub max_gpc_clk_hz: Option<u64>,
+    /// Maximum frequency of the memory clock in Hz, or `None` if GSP does not report it.
+    ///
+    /// GSP reports zero if it cannot determine the frequency.
+    pub max_mem_clk_hz: Option<u64>,
 }
 
 /// Error type for [`GspStaticInfo::gpu_name`].
diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
index a6cc5759c2a2..0b19acbdbed7 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -190,6 +190,11 @@ fn read(payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>) -> Result<Se
             bar1_pde_base: reply.bar1_pde_base(),
             usable_fb_regions,
             total_fb_end: reply.total_fb_end().ok_or(EINVAL)?,
+            sm_count: reply.sm_count(),
+            fb_bus_width: reply.fb_bus_width(),
+            l2_cache_size: reply.l2_cache_size(),
+            max_gpc_clk_hz: reply.max_gpc_clk_hz(),
+            max_mem_clk_hz: reply.max_mem_clk_hz(),
         })
     }
 }
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 9083175ee6e5..48a327082358 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -26,6 +26,7 @@
             Encodable,
             Encoder,
             Key,
+            Optional,
             Required,
             TruncatingArray, //
         },
@@ -334,6 +335,11 @@ pub(crate) struct GspInitResponseSchema => GspInitResponse {
         fb_regions: Accumulated<FbRegionSchema>,
         bar1_pde_base: Required<Key<u64, 0x1020>>,
         vmmu_segment_size: Key<u64, 0x1050>,
+        sm_count: Optional<Key<u32, 0x0400>>,
+        fb_bus_width: Optional<Key<u32, 0x0401>>,
+        l2_cache_size: Optional<Key<u32, 0x0402>>,
+        max_gpc_clk_hz: Optional<Key<u64, 0x1060>>,
+        max_mem_clk_hz: Optional<Key<u64, 0x1061>>,
     }
 }
 
@@ -345,6 +351,11 @@ pub(crate) struct GspInitResponse {
     fb_regions: KVVec<FbRegion>,
     bar1_pde_base: u64,
     vmmu_segment_size: u64,
+    sm_count: Option<u32>,
+    fb_bus_width: Option<u32>,
+    l2_cache_size: Option<u32>,
+    max_gpc_clk_hz: Option<u64>,
+    max_mem_clk_hz: Option<u64>,
 }
 
 impl GspInitResponse {
@@ -402,6 +413,37 @@ pub(crate) fn total_fb_end(&self) -> Option<u64> {
     pub(crate) fn bar1_pde_base(&self) -> u64 {
         self.bar1_pde_base
     }
+
+    /// Returns the number of streaming multiprocessors (SMs), or `None` if GSP did not send it.
+    pub(crate) fn sm_count(&self) -> Option<u32> {
+        self.sm_count
+    }
+
+    /// Returns the width of the FB memory bus in bits, or `None` if GSP did not send it.
+    pub(crate) fn fb_bus_width(&self) -> Option<u32> {
+        self.fb_bus_width
+    }
+
+    /// Returns the size of the GPU L2 cache in bytes, or `None` if GSP did not send it.
+    pub(crate) fn l2_cache_size(&self) -> Option<u32> {
+        self.l2_cache_size
+    }
+
+    /// Returns the maximum frequency of the graphics clock in Hz, or `None` if GSP did not
+    /// send it.
+    ///
+    /// GSP sends zero if it could not determine the frequency.
+    pub(crate) fn max_gpc_clk_hz(&self) -> Option<u64> {
+        self.max_gpc_clk_hz
+    }
+
+    /// Returns the maximum frequency of the memory clock in Hz, or `None` if GSP did not send
+    /// it.
+    ///
+    /// GSP sends zero if it could not determine the frequency.
+    pub(crate) fn max_mem_clk_hz(&self) -> Option<u64> {
+        self.max_mem_clk_hz
+    }
 }
 
 nvkv_decode! {

-- 
2.54.0

