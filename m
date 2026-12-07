Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F6E606A68B
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 13:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cosO7vkS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC2C110E9FE;
	Mon,  7 Dec 2026 13:39:46 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010043.outbound.protection.outlook.com [52.101.56.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9AB910E9FE
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:39:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OlJ6JJUxzAZDf06nJ48x0qFvWr7LfQpiCQCGkzckU6KJEZgmePiZYJt7BHVukwYZ4iplrMHMQwJKRIWUEocn/T4hFRVJnQ10x3dc4Q+X7wrgovq8kkGbV9OkOu4mvi+pKhi7v6uKiUlITuzxY3mhcfSbekypJXWiXtDYPy+EEuBc+T+8Ld1PTPAazZQPSc/VvrxELt0SxTRpccNcZAJo6ViDSKNXgUeDpVBBkRrZw1q3CMBHIT4hzcZJUlgXSTLdpKnE9XUCTffF6YDAoLZ/zq7bNHjZE18M33aqI387IvGjYpC0mltdkG3CorvgzRO5LVDFcACLLb6JjNtEyBCFFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7NNZs4X/nQ71hKHlzu2s3RswntdtJVBc01v57DeojqI=;
 b=vOrJE9+Kyx2IfG38yJMdWs1OM7QSp8VTsI3KiKu3R89szt5yM5gF6bnP0bq7v/TD6KUouAFDYMPGCytMIIG9AL6MSIkTYwpVR2xdiVK97WOxAKSTqk1emV51krgdmYGmrf2iG9O5kv8A16o8TkgD82wSMWCiyD+hbMT3zYeAKHZcW4HyOzWk+4s9WGCigFO6sZWx65CZWgkhc9T9u+gyAHFQvLrNXmU1OvFlPlF0BgL+AXw4M7iqlLmCHoTlYUW+L5SL/PGK2Dx4ChwTqeROmIHduJT4TmT0C0aj3eNIVSkeMU5LHsz5bwt6PRDsDOxsSinjHj1oZ6i6hQYIm9OCmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7NNZs4X/nQ71hKHlzu2s3RswntdtJVBc01v57DeojqI=;
 b=cosO7vkSMDSFpoHreuqh30DT2jcCUl2dB2mfr4bf+duahaEXTMc6P1BcKWLz17+Ha1W5QBf34Y8b6RToWQHQJl8lNae/FDGJRZqe/pl2h8fdyXhP3PTo+2sNhyBLo/sbMMYgU7ApGXCaU2y3Xo8xWaZ1bAeGRBafHpNf57r6qD9U4OXxnuXCId99nCal+ewzx4yEFx9S+35wqPWz+Ju9CxAlUKNHLLk4sVSBKKJzwNjZ5+NtVHcnMX5nP4DD560qzvs8WExTHIC2oXd2XerbY/l24ABo09ACzq8otJ4jJLaTgz/1GHqAy2ZRUJLsXNPWURbuaHzblYutrHcCSR28Bw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 DSVPR12MB999174.namprd12.prod.outlook.com (2603:10b6:8:389::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 13:39:36 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:39:36 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Mon, 07 Dec 2026 22:38:33 +0900
Subject: [PATCH] gpu: nova-core: gpu: return None for GB10x PCI config
 mirror range
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-gb-pci-v1-1-c7b7a8891002@nvidia.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBCF4avErBPSrEVXiRapk00LE60IxLtnt
 fzgfy9BxEAYYagSBLwo0u4KeF2BXmdnkZEpBtGInotGMquY18Swl4Z3apZatlBiH3Ch+zsap9/
 xVBvq411Dzg9bofXiagAAAA==
X-Change-ID: 20261204-gb-pci-e64d15ba4c43
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TYCP286CA0116.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29c::8) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|DSVPR12MB999174:EE_
X-MS-Office365-Filtering-Correlation-Id: 60721e04-70b5-4bb1-e8b3-08df5467887f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|10070799003|23010399003|10067099003|56012099006|261022113327099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: c42txWKUaOnft6Tk1luEk5M2iJf7cMGl/ub5yy4t10cNn6OMYZ+CQebhnn4KmV6AKIFE22mfrBp2Pw5PRSPNGlLYdoOWqgGYaQvYKkPWaa1ts0QMWzT1lz6zUMqfLO9vMtFk2hM0zoi8aDPvZLyJPzQ35FPxV1XieE/CMhBnOqMZo6RuyU7UTO4rtXGK59TlxVJ8xnfOzcEqmCDVCLNOIjM09Q9qftlH8c+s7oTL8VlIKBC+ypqD9sNVhnAbJ3UqxXoE1LZ+wZ/IM3N3T+ACeMtoWlG8XrOL9OtFUKTOEo3oBIg3+IpbF2bgQu77b9Lll5JrJCz6kb8hXRZKfCuFJZUyLmXBduKJZcQw/wvQpMUcjhjAXGeMJGgco+g4yiKPzY4nQLy22QQ4GXJ+i9CiYjyE2HcI6M8nMiutLuRlPwnVDYNmsnVZAOMhURXXUDIZjfgZHVyPYZ4qe+Fji2kqjksWwMz6FjvyOiabwSejBbHBX1T+zayw38WnD4e6gyIY0nvMjNAou27ohdC2GbnzdcQp/0gqqnkKWxHuVT1eTwvZngqB+ZPdJfidp2NU/8wAEd0EujpsUDorEnzAyFzGWMgbiJ8IHdU5WJB+JdMX+Gw2d/7d+GuQdWgAiUVjdONhBU+cUvDjYRa9Zcjv+jVhhdNvpcYv9KDy0dplVPr7WS0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(10070799003)(23010399003)(10067099003)(56012099006)(261022113327099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q1dTWWljZllTV1F3VmdTeUJZRmNnWlhLNkpjMk1xK0RXNlljd1ZiUUlSd1BK?=
 =?utf-8?B?OG9Ud20yanRDdlJtSmZKQWJOTmd6akdSa2dub2VZMitvNElsKy9wSmJMaDV6?=
 =?utf-8?B?V0RHS20xTVE2MGEzbWNnNHNDYWUxblFVMFRXMzFXbEZqMVZZUWJyQk5veG9Y?=
 =?utf-8?B?S1JjS2hyWUJnSlZwYWw4MlRTTnd6UHl5aC9rUUlOYk53OXEwQ2FWNXI4TDhy?=
 =?utf-8?B?N0pDQ1p5Q3BLSU5ac21IRHhFdGFiY3U5a2JOd0kvRkNDek5pT2poKzRDZEpu?=
 =?utf-8?B?dDBFQjJtVHBYcFcwVkJTV3h6ell6NFY0eUpMd3ltWER4S3ZLU2tXcFJNWG5x?=
 =?utf-8?B?VVMybFBDU3ZRT2hzZHNYdmFPNVRsK1YySzhoMXo2Smd1RnNnYlIwdllDZXFn?=
 =?utf-8?B?Y1BPeUJIb0E5TmFwUFFYdm1ORWVtMU1JRkcvUUJIQ3M4TzNqSEdnRnM2Sm5F?=
 =?utf-8?B?ckF0NnU5VFR1bWx3Sm45QnlSVEVrei85bjdvZTlEemx0WVAxVnVkYlF1RFJr?=
 =?utf-8?B?SDllTFk2d3FIdUc2TSt5WFZxbUN4WTF2ai93bkF6cmVWWFJ3VzJTV1NTd2lD?=
 =?utf-8?B?MFFON2tndW9odHY3Z0Z5YTZpSVFkZ1U1UXFRWDhkenRjbzArUENyVFhMU0Fi?=
 =?utf-8?B?MmJoSGxCc1ZZRG5SM09jdjFrQWFjazI1Z2t4NlVlKzUvRHM2aGFyQVVUUnBD?=
 =?utf-8?B?eC9JbWNyaHdPRHNYeHRhS1k3Yi9mb2pPbSsvWFFGVGxoSjNraHB5YVA1RkJw?=
 =?utf-8?B?MVdIdmlpT2MzckJYMS80QjFVSm5tR0RPMHpzUTROelhCcjJtcXowcStISHVI?=
 =?utf-8?B?Q1pBY2tqckhqdW1HaHExU25nV0FyWDFiZkEzNVdmb1c3b1NSNFRsM2k2WHcw?=
 =?utf-8?B?TmxoUDFKVnFYQ3BuWmJWajlpemdmdVhMMy82UHBDNXRXM09lTXhIcnJjKzBY?=
 =?utf-8?B?QlVBZTluVWNkODhUWXhxVGJKa3JKOG5ESzBYSC8wRHNWMEF4YzFka1MzRkZN?=
 =?utf-8?B?TXpyTE1UMXM5NWdvYk5HWU5jay9Mc2o4N1d1RzBDQ3lKNHNDQUJzY2NVMExz?=
 =?utf-8?B?ZmR5cHM0WVl3WmNRaWFhSDdMcWZ1d0NRM1FUTkQ3WWJDc1RjRHo1TVN2YXRr?=
 =?utf-8?B?Q1BDSG95QXVRVm1IZzBHck1CWGIvVDdSdHdHZGVEVTZrT1hmTE1ONmtKY081?=
 =?utf-8?B?YkdiVTUzdGFwRW9ONzcyT3ZZM3d2LzhpSWhIYkN0WEFwTHdPYjFyQ25Ed3h4?=
 =?utf-8?B?bjN0KzhUUVQvOFMwQmxRSDNLdFVOS3pxbUpHWHlmc2xMYUNKdVUva24yY1kx?=
 =?utf-8?B?QkNhRDVVdjZuR3lubWdDTWpiWkp4RWVOU2FsSjM4K3dmMEVaYWJzWHBNYmhV?=
 =?utf-8?B?S0NaWEQ1cDZZb3g3VmhOMjJHalQvbXY1Rk82R1J6blRLUEliVVF0NXNnNWRq?=
 =?utf-8?B?SlpjN3NYVjk5Y2F1UjNxUnl0WGtyNmltRStMRXBYMFBydzJBVXdOQUszTFBw?=
 =?utf-8?B?dTNQSTgvWjZqaHRLdXd1WjdjbVB0TkNCTy9Bc0djNUZtQjJDcm53WXU5RkRK?=
 =?utf-8?B?bmFvOWNBTHAvZm5zV2g1RmNaQ3BDRzRhV3paczZHK1BRZ0dQN3NISG5IcXBl?=
 =?utf-8?B?eElwKytyNmlLSTVhRXlLK3RuQzAxeVRUQkhyL0tpcWRidUgzL2ZWUGlaa2pQ?=
 =?utf-8?B?L2JpTFJ0TmZYR0Z6WndUdzNxZXppZ0hpRlJ1VjNRNTV1UmtCMTZyaDc5Sk55?=
 =?utf-8?B?SUhpbXJHbkJHaWlJcGlZenYxWkpmSHNYSHlNa3lJODJiU2J6dG9zWUZPaity?=
 =?utf-8?B?bFhuVVlSTEFDUjVYQXBOTE4rVzBPaU9JQVNuVEUwY0xNZk9WcE0yejRFbzNq?=
 =?utf-8?B?Y0IzV1ZUR09sTDlpM055eWFLUlUxeXpnOUdtWWRnZ2FWdC9ZM0J3Y05XbnB1?=
 =?utf-8?B?VTJwMHBFMDhVV1hqZHBNVzNBU1VFQlBwVzkzN2IxZzFXYW04OUx1ZEkwS1c4?=
 =?utf-8?B?SmNxaHhPZDVxeGx4RVBSMEtRWFJGdVN4RVJTZUhGYXRTY0VFUE5TbkhHcngv?=
 =?utf-8?B?QU5GeFhjMmJsZCtQclRTS3d2clJwcWZFeXZvSmVnalhkcHY0SFdxcS9PQ1lT?=
 =?utf-8?B?TVJ1eldNZHYxNmZQMnhKZ29PNUNOcHFCNndNTHdKWVVQeFFXRG1pcjBkWE55?=
 =?utf-8?B?ZDRSL25jdHhteDdnOTI2d2FnNnE5aU56ZXBzR2NGNFRtSmRjN1BGRkw0em16?=
 =?utf-8?B?cUk3SGwzUkhQYVR0ZDRTc1NwOVBULzk1RmVXMytFT0VpQ1dZRmFYSU9KOExR?=
 =?utf-8?B?KzJYblJ3dlArR09KQm9HUWJVdFlNdENtUG4rM1ZTRk03ZVVqdnBQWmFPMzFU?=
 =?utf-8?Q?1ZphBdK8J7ZXIumfKoXEOLnRk5qHulrepFD1y1vSVZP0P?=
X-MS-Exchange-AntiSpam-MessageData-1: U+jt1eaS5ovuLQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60721e04-70b5-4bb1-e8b3-08df5467887f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:39:35.9944 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: te2D6KSY+tcFQ2/8cMsWyRH2xMpu5NzW7O4gbW0D2WuZNvjpv4DQwzx48hckdLW+CUxPqLG8bY0Z25q2wMoZoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB999174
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GB10x do not use the PCI config mirror range. So, make
`pci_config_mirror_range()` return `Option<Range<u32>>`, add a `gb100`
GPU HAL returning `None`, and map that to a 0 base and size.

Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
I spotted this while reviewing Alex's r000 switch series [1]. Just
checked this builds, has not been tested on GB100/GB102 hardware. This
matches OpenRM behaviour.

This is based on drm-rust-next.

[1]: https://lore.kernel.org/all/20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com/
---
 drivers/gpu/nova-core/gpu.rs             |  5 +++--
 drivers/gpu/nova-core/gpu/hal.rs         | 11 +++++-----
 drivers/gpu/nova-core/gpu/hal/gb100.rs   | 36 ++++++++++++++++++++++++++++++++
 drivers/gpu/nova-core/gpu/hal/gh100.rs   |  4 ++--
 drivers/gpu/nova-core/gpu/hal/tu102.rs   |  4 ++--
 drivers/gpu/nova-core/gsp/fw/commands.rs |  8 ++++---
 6 files changed, 54 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/nova-core/gpu.rs b/drivers/gpu/nova-core/gpu.rs
index 11fee3415050..ee7ee97b0009 100644
--- a/drivers/gpu/nova-core/gpu.rs
+++ b/drivers/gpu/nova-core/gpu.rs
@@ -169,8 +169,9 @@ pub const fn arch(self) -> Architecture {
         }
     }
 
-    /// Returns the address range of the PCI config mirror space.
-    pub(crate) fn pci_config_mirror_range(self) -> Range<u32> {
+    /// Returns the address range of the PCI config mirror space, or [`None`] if
+    /// the chipset does not use it.
+    pub(crate) fn pci_config_mirror_range(self) -> Option<Range<u32>> {
         hal::gpu_hal(self).pci_config_mirror_range()
     }
 
diff --git a/drivers/gpu/nova-core/gpu/hal.rs b/drivers/gpu/nova-core/gpu/hal.rs
index 3f25882d0e56..e412e2f3ac4d 100644
--- a/drivers/gpu/nova-core/gpu/hal.rs
+++ b/drivers/gpu/nova-core/gpu/hal.rs
@@ -15,6 +15,7 @@
     },
 };
 
+mod gb100;
 mod gh100;
 mod tu102;
 
@@ -25,15 +26,15 @@ pub(crate) trait GpuHal {
     /// Returns the DMA mask for the current architecture.
     fn dma_mask(&self) -> DmaMask;
 
-    /// Returns the address range of the PCI config mirror space.
-    fn pci_config_mirror_range(&self) -> Range<u32>;
+    /// Returns the address range of the PCI config mirror space, or [`None`] if
+    /// the architecture does not use it.
+    fn pci_config_mirror_range(&self) -> Option<Range<u32>>;
 }
 
 pub(super) fn gpu_hal(chipset: Chipset) -> &'static dyn GpuHal {
     match chipset.arch() {
         Architecture::Turing | Architecture::Ampere | Architecture::Ada => tu102::TU102_HAL,
-        Architecture::Hopper | Architecture::BlackwellGB10x | Architecture::BlackwellGB20x => {
-            gh100::GH100_HAL
-        }
+        Architecture::Hopper | Architecture::BlackwellGB20x => gh100::GH100_HAL,
+        Architecture::BlackwellGB10x => gb100::GB100_HAL,
     }
 }
diff --git a/drivers/gpu/nova-core/gpu/hal/gb100.rs b/drivers/gpu/nova-core/gpu/hal/gb100.rs
new file mode 100644
index 000000000000..960d59929c91
--- /dev/null
+++ b/drivers/gpu/nova-core/gpu/hal/gb100.rs
@@ -0,0 +1,36 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+use core::ops::Range;
+
+use kernel::{
+    dma::DmaMask,
+    prelude::*, //
+};
+
+use crate::driver::Bar0;
+
+use super::{
+    gh100::GH100_HAL,
+    GpuHal, //
+};
+
+struct Gb100;
+
+impl GpuHal for Gb100 {
+    fn wait_gfw_boot_completion(&self, bar: Bar0<'_>) -> Result {
+        GH100_HAL.wait_gfw_boot_completion(bar)
+    }
+
+    fn dma_mask(&self) -> DmaMask {
+        GH100_HAL.dma_mask()
+    }
+
+    fn pci_config_mirror_range(&self) -> Option<Range<u32>> {
+        // GB10x do not use the PCI config mirror range.
+        None
+    }
+}
+
+const GB100: Gb100 = Gb100;
+pub(super) const GB100_HAL: &dyn GpuHal = &GB100;
diff --git a/drivers/gpu/nova-core/gpu/hal/gh100.rs b/drivers/gpu/nova-core/gpu/hal/gh100.rs
index e3f8ba0fab33..309e4927afe9 100644
--- a/drivers/gpu/nova-core/gpu/hal/gh100.rs
+++ b/drivers/gpu/nova-core/gpu/hal/gh100.rs
@@ -22,11 +22,11 @@ fn dma_mask(&self) -> DmaMask {
         DmaMask::new::<52>()
     }
 
-    fn pci_config_mirror_range(&self) -> Range<u32> {
+    fn pci_config_mirror_range(&self) -> Option<Range<u32>> {
         const PCI_CONFIG_MIRROR_START: u32 = 0x092000;
         const PCI_CONFIG_MIRROR_SIZE: u32 = 0x001000;
 
-        PCI_CONFIG_MIRROR_START..PCI_CONFIG_MIRROR_START + PCI_CONFIG_MIRROR_SIZE
+        Some(PCI_CONFIG_MIRROR_START..PCI_CONFIG_MIRROR_START + PCI_CONFIG_MIRROR_SIZE)
     }
 }
 
diff --git a/drivers/gpu/nova-core/gpu/hal/tu102.rs b/drivers/gpu/nova-core/gpu/hal/tu102.rs
index b0732e53edea..7635d7f18efd 100644
--- a/drivers/gpu/nova-core/gpu/hal/tu102.rs
+++ b/drivers/gpu/nova-core/gpu/hal/tu102.rs
@@ -88,11 +88,11 @@ fn dma_mask(&self) -> DmaMask {
         DmaMask::new::<47>()
     }
 
-    fn pci_config_mirror_range(&self) -> Range<u32> {
+    fn pci_config_mirror_range(&self) -> Option<Range<u32>> {
         const PCI_CONFIG_MIRROR_START: u32 = 0x088000;
         const PCI_CONFIG_MIRROR_SIZE: u32 = 0x001000;
 
-        PCI_CONFIG_MIRROR_START..PCI_CONFIG_MIRROR_START + PCI_CONFIG_MIRROR_SIZE
+        Some(PCI_CONFIG_MIRROR_START..PCI_CONFIG_MIRROR_START + PCI_CONFIG_MIRROR_SIZE)
     }
 }
 
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 76f8d4a75562..385fe7e3f879 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -84,7 +84,9 @@ pub(crate) fn init<'a>(
         vgpu_state: VgpuState,
     ) -> impl Init<Self, Error> + 'a {
         type InnerGspSystemInfo = bindings::GspSystemInfo;
-        let pci_config_mirror_range = chipset.pci_config_mirror_range();
+        let (pci_config_mirror_base, pci_config_mirror_size) = chipset
+            .pci_config_mirror_range()
+            .map_or((0, 0), |range| (range.start, range.end - range.start));
         let init_inner = try_init!(InnerGspSystemInfo {
             gpuPhysAddr: dev.resource_start(0)?,
             gpuPhysFbAddr: dev.resource_start(1)?,
@@ -94,8 +96,8 @@ pub(crate) fn init<'a>(
             // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems wrong because
             // TASK_SIZE is per-task. That's probably a design issue in GSP-RM though.
             maxUserVa: (1 << 47) - 4096,
-            pciConfigMirrorBase: pci_config_mirror_range.start,
-            pciConfigMirrorSize: pci_config_mirror_range.end - pci_config_mirror_range.start,
+            pciConfigMirrorBase: pci_config_mirror_base,
+            pciConfigMirrorSize: pci_config_mirror_size,
 
             PCIDeviceID: (u32::from(dev.device_id()) << 16) | u32::from(dev.vendor_id().as_raw()),
             PCISubDeviceID: (u32::from(dev.subsystem_device_id()) << 16)

---
base-commit: d9da44362d77bcbf1f5bfd2ba1c514e776fdb07c
change-id: 20261204-gb-pci-e64d15ba4c43

Best regards,
--  
Eliot Courtney <ecourtney@nvidia.com>

