Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70190606A681
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:30:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=S0yor0Nr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BABED10EE09;
	Mon, 30 Nov 2026 09:29:54 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012043.outbound.protection.outlook.com [40.107.209.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A7A0210EE06
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:29:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aRKqhyefo3krDy4Tprg22c5YxUs/tBB4opOs5MOyQf7aZqyTH15Nl3QZ+KUs5jXFbCMzSKkToRYrTgy3kPvhAwWa6Awwq5NK3Z8xy5W9iwvvsdocucrwNGAw2cXn+eQoUkwY9kbFEJcYrZEADK3HqdEhcB1MV5IyD0n50EDp3sypcJrNV4awiRyimrih25GEEGQdnxAEayy1xKEPngCOtDNamXTOVPQWgd5z1Em0CqkbH88uufwtXwYYDCYwCNMaz3EGZaUEBCv5CzRxcIt9aX6w5OA3ZIXosQcyDACK+CGWqtaU2kGaRkV1yQMdglcLTHQMTH/UHnNxyTRnIzTh8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GDw5xqSTOj9uVRrmVcwUMt1kv/VdEeh1uhUVwUPNSqs=;
 b=MliEhtzDCxEvYTjFeO4+XvXSw5/RemS+Z7TpEGuoPIEJNFrIOJd+jvahxUeDIh+DdT81+vzAw56cCS3PLn6Ff1TbkM+jmgZh99K+rk8iG6eUXuArRYFZdFgbYxqGFyH6EcgdRJkicJEkAvQ11WU8/pCnWeapEgzdzuqyq9CodPXpEN72020XcaSp1Tdbcf6xSHbN22I12piF1ThpCmtQCtYVFyP2AiMxgPSXI5KZbpZZgTO8Euxi4cyTMYQu4Aqv/sHq/T0VYdZPGwEBKaO5rXk9NB3o51v/bWSaGUfduD3KjdY74w5g1zReFhR1M3zn218AhbnwAyT4AqK7TIVrJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GDw5xqSTOj9uVRrmVcwUMt1kv/VdEeh1uhUVwUPNSqs=;
 b=S0yor0NrP/fAD8pXdx17O2NFtZ9ka7OBfFj6oCcQPaaGiCuHkYtMYNT1rhziflVXVO2365HGoKEey6Eu8XXo6rgJiafvH0K/Hw7uxl6RBCEe4cY177JC2YBaULQ7qBBf+KocgdH77JOeTlBjxmtJqe9knlCHZfdKgCAkAZnwgTUQiNyoB5tV6sI+52T3PikIiI0SscR1RYlvWmxE/WM8XvIf8RTjBvJAQEFo0jr/JCrsA51l9g/qbW3DeRrgABgqGMFkq8IBxj98NWFoNCMpLPqpIFbp6ubSMpDs9cQITYdAO64xLKnKlVqVvgwVROEiEJ/n8yMhHocR4OgS/6G38Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 PH0PR12MB999113.namprd12.prod.outlook.com (2603:10b6:510:38f::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 09:29:22 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:29:22 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Mon, 30 Nov 2026 18:28:35 +0900
Subject: [PATCH 11/14] gpu: nova-core: falcon: select the BAR2 engine ID
 for framebuffer DMA
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-falcon-v1-11-cb94f87b5674@nvidia.com>
References: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
In-Reply-To: <20261130-falcon-v1-0-cb94f87b5674@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TYCP286CA0186.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:382::14) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|PH0PR12MB999113:EE_
X-MS-Office365-Filtering-Correlation-Id: dac3e615-9c57-40f0-3694-08df4ec46a7e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|10067099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: XVt7d9JGjy18wsjliHvzK9EbC3LHWREeqdZ2bE+I1RO4wKt7wuyRJX5c4/Qkq1cWcLj13lL6gPlO1Bt3qGJihuynj8eF0bpr2PgQTRnB0bPK6mLRV5tYfOP73XF+70qJhg7v/xPol44tgtBs4T6UuJ0vUuuG8Zmwvw9pui6eUN7vwTiTwKxoswP6la7+Ju7KpOecsitBhVbxnUY4L4nCYaA8WxN1QwAfe9vBTZ0L9p/fD2bHGHe231fEouUDz1r56x5fXS7ur7HuyBQO9kln2r6OJWvQmGuZshB8A5qR4US+/bpTlwDg8e4mbWMs3vb4+2qlPGp/4Eh88VxXKjSRlJnhkx29a7d6/TFwBdyloTo8o8ggX7IxX6gwxYifJBX4qjwLB+lXAu/eZnj5HF8qjqS9VpTBouaNTAb6/2Wdagp9CRYsjTwppCP3WzLI/tV3tTdbjRT0ql/lP3xOHHL7gYH1ii5xh32t/x3LEjkUQLtZX4BOp4U4vsWqjDN8DvCHROqkA+W42u4q1gM9uRmFuXpLUX80R/SPJEhIuPN5l6Zym+PIDAewa0jPQCX1PQ7xTmt3BLZLx0DBBC4kPbgGnpfyWUtnFhnaE3azntUiaoKto9tNxfZGRfIQ+Nx3EJjy7Ufz8C/PhZruPE1Ukj2L2ckAoPt86144k7mL0bad+IU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UXhMVGUzRFN4cXhjdlAwc1hhYXprcDFuKzViK2lvMkxIT1pmN0NneHArYTdG?=
 =?utf-8?B?M2J1ZFQ5N2hGSWtBVWVEeEdjQnptQlBoUGtuQVRMajgwVVdORHRFNzJGMUIr?=
 =?utf-8?B?aDFUNnZiM2tKT0NsNVFjdUFNUXFvL3J0bjRtdlA2UUFmdE9Wb2hibmJNNVlU?=
 =?utf-8?B?QlJBaFpoajdrRG5ab0c5bEF3QlQyek1tRzRtSlZkR05UTjF6WjBqeWRNaWJa?=
 =?utf-8?B?NXN2QlFNVnZ5NWRhakZJVGFCS3ZiZTRhdzE0WGdrMW9ia090Y29PcXN5MVBX?=
 =?utf-8?B?b1B4a0Rxb1NUaUFkeTdIYTdvZTl0dC9KL1NoRVNOY2VuMU5FSFZQS282MHNp?=
 =?utf-8?B?dmxRUmJPQXVlRDJPZEREek9iQzBXV1h5UjJWZG0rSmtPUzF5VU1XV1ZSdlkr?=
 =?utf-8?B?ZlhZRkVLY0lzTk9OUllPaEgxVkloVHR0ZnpxUUlDVFlQeUNpcUlzenlid3ZQ?=
 =?utf-8?B?ZHQvV1hWUGZ2SzNvSXVTSkpsWktBL1ltalU4R0VnOEF2MUlRS0psZVljYk5O?=
 =?utf-8?B?ZFJSVm9NSjVSOUY0Z0tiSUFRSGJWaGZxb0xIbHROdTBKV2JFeGJ3aEV2V1RL?=
 =?utf-8?B?eWh5RzlJcGtXcS9TbXhpanZyUi80Q1FIV2VHN2ROMzFqTUZLMVlNRU45di9J?=
 =?utf-8?B?dXhZcUgrTVBDcTVlczF0NlQ3UGV4ZWNncUhwajdFNzNSYUZjZGdPRlp4NEdE?=
 =?utf-8?B?M1hPWXc5U2hLNWVOUFM5blg0THVacVZCOGVlenYxN1Q4VzFEaTlvRXFzTkVY?=
 =?utf-8?B?cE1lRHdsbmlkUGdzbzh2SEErVkZNaDJtclBtWG42WGxGci9sK1l1b0g2a0JN?=
 =?utf-8?B?OHd2Vk9oOUpXNTZQUnBTSXlPZEd4MjBMdXYxaW1rWWhpQkUxeGxIcnlwdjhH?=
 =?utf-8?B?RXJTMTFKbEFuZ2QvdEZLVm5NZFpFajk0RmFVQ3JSWmR3eXNWQW1ubnNDczZz?=
 =?utf-8?B?SzFxbk5Zd0h3azdNeDFveVR1MmVBM0ZncVMzUWZQaWM3dTk2RDN1a0dIZVhW?=
 =?utf-8?B?R2tUUWVJbWtqbitZSDlZOHlvQ3FHbXB3RkN5SGoyMDM4eStOeStac284S0Fp?=
 =?utf-8?B?VnFkNnRvNmpldzNBN1NJcXh2VnhOWGNyeXNUbkJMSXl2UHB5WmpBaW1oeW45?=
 =?utf-8?B?WE5IRDlPUjhFNFFGNDFCMjhZYTJpNWhWQ09KN0VLU0dwUXZxR0ZQdE9tT0FS?=
 =?utf-8?B?TFNablBWUmZNak1NSHBYcjdmR29lQUlhdTZ4Y3poR09zQ0lpcnlwRGlrejlR?=
 =?utf-8?B?S05WaTAwamFhNlRtbzNNclJ1M2FPUWM1Q3NKRnNHa1R5ZzJIZmFsdjNVb3Zn?=
 =?utf-8?B?Ly84OUFTcnc2QXpOVFFEMmFWMGpZT05HMFJEdVBVUTl2aTlMYm04azFYNGZO?=
 =?utf-8?B?K0cxZTRrdFlSS2VLbzF2dWtITlNxK2dYTkVxWHFNV2hQbWpkMGxPTy92R2VK?=
 =?utf-8?B?TmoybHNIcExjWGFuTHdQbmVHM2FDUXJNOHdBd0xMNVdnNWE2Wko4djdYRWdr?=
 =?utf-8?B?M2xuOHQvU285Y2ZEbFVPRXlhbGFPaUtHaktUYm90Y25KMG9KZUJ6UzlzUE5i?=
 =?utf-8?B?ZWR1bDVta2dKVWFsR0sva0RRNVBFak9HOW9FUUxUL1BZcVpuZUh5QUJmVDBp?=
 =?utf-8?B?VEFpNUozR3R1clhZTW56b1Y0UkNXSXc3K2pub3RpSUNQQXVqby91dUxjSU53?=
 =?utf-8?B?ZjBsdWFWbEJzeVFwVjdUNU1vOCtQV0JOdGo3ak1zQnlZUUtMUEh3TFJmZEFz?=
 =?utf-8?B?c2FlT1lZL3J3b1dIbjlXWHBCaHZuNTNyTFRhM3FKUDZjMktwUjZMRGlKYi9y?=
 =?utf-8?B?eHBqUXJtaHZnUWJZRGlBNzlxdE1YZnViVWNSRFR1UVhYRi9ZQXpIQnVGSDRp?=
 =?utf-8?B?SVFaUXlJSFArQ1hxaE9wbWZDU1JOMkxNT2I0SUJ4K2dNeTdhTWdoYVAydW5C?=
 =?utf-8?B?ZWQ1WmRFU2Z3MjNBcnd4SnJWTWwrNTcxeHZ0YmJ0ZXRlay9QYlV4MWdTL0VB?=
 =?utf-8?B?QkthbEVFMXFDK0xTKzBXak5aaEZZZU9Uamp6QWlxLzUxWWJNSHVPYkl0bHB2?=
 =?utf-8?B?VzFnRkpsa0VFdG5WeVBaVzcrTjNIV0FBS3U2NFBDOEsvT0tsdzBVRk00YWND?=
 =?utf-8?B?d0NJb0U2eGNVdkxFeU4vc0FJVUpaVXo0UEJoK25wczNpTUNYdThFdHhvY0Nh?=
 =?utf-8?B?TDhkM1FPMnhVYWQrcVJlQ3NINXlmTlEya3lCZ1c1NDNaenJINWpDWGE3eFlP?=
 =?utf-8?B?bENXMnRKMUo5REVERXRTejZBNVdQMFlTcmlZMEdRTnU4L0lERGlxb08rNGts?=
 =?utf-8?B?SkdMMkJxRytWZW1acGdqc2FsYlRybHVYM05SS0xJSHdoRENyMnI2U2RkblVY?=
 =?utf-8?Q?pe4cZUKnJyPRoEbK7d9Ssgn36DtG7egt5Ip1UKBPVu5tq?=
X-MS-Exchange-AntiSpam-MessageData-1: Vj23bodaSqu0jw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dac3e615-9c57-40f0-3694-08df4ec46a7e
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:29:21.9979 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fF9ZOtn+oSMY9qrAkaXQU6K1S7RTacLqb3F9xfgwDEDev7JjbvG684qTpXoZipD9Tk8LaxxQWWe9cZ+j/G3pIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB999113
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

From: John Hubbard <jhubbard@nvidia.com>

When Open RM loads a binary from the framebuffer into a falcon by DMA,
it selects BAR2 as the MMU engine ID of the transfer, in the falcon's
FBIF_TRANSCFG register. Nova-core's definition of the register has no
field for the engine ID, so the DMA transfer code has no way to select
one.

Add the field, and select the BAR2 engine ID for a DMA transfer whose
source is the framebuffer.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
[ecourtney: match on `FalconSegmentSource`, which replaced `FalconDmaSource`]
[ecourtney: set TRANSCFG target and engine ID together in one `match`]
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/falcon.rs | 37 ++++++++++++++++++++++++++-----------
 drivers/gpu/nova-core/regs.rs   |  2 ++
 2 files changed, 28 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/nova-core/falcon.rs b/drivers/gpu/nova-core/falcon.rs
index 0a375394f71a..fe6a84509d09 100644
--- a/drivers/gpu/nova-core/falcon.rs
+++ b/drivers/gpu/nova-core/falcon.rs
@@ -160,6 +160,19 @@ pub(crate) enum FalconFbifMemType with From<Bounded<u32, 1>> {
     }
 }
 
+bounded_enum! {
+    /// MMU engine ID under which the falcon's FBIF issues a DMA transfer.
+    ///
+    /// A kernel driver should select `Bar2Fn0`. (Only GPU firmware selects `Own`.)
+    #[derive(Debug, Copy, Clone)]
+    pub(crate) enum FalconFbifEngineIdFlag with From<Bounded<u32, 1>> {
+        /// The engine ID of PCI function 0's BAR2.
+        Bar2Fn0 = 0,
+        /// The falcon's own engine ID.
+        Own = 1,
+    }
+}
+
 const PFALCON_REGION_SIZE: usize = SZ_4K;
 const PFALCON2_REGION_SIZE: usize = SZ_4K;
 
@@ -434,19 +447,13 @@ fn dma_wr(
         // Declare `dma_obj` here so it lives long enough for transfers to
         // complete.
         let dma_obj;
-        let (dma_base, fbif_target, len) = match src {
+        let (dma_base, len) = match src {
             FalconSegmentSource::Sysmem(data) => {
                 dma_obj = self.dma_stage(data, src_offset)?;
 
-                (
-                    dma_obj.dma_address(),
-                    FalconFbifTarget::CoherentSysmem,
-                    u32::try_from(data.len())?,
-                )
-            }
-            FalconSegmentSource::Framebuffer { base, len } => {
-                (base, FalconFbifTarget::LocalFb, len)
+                (dma_obj.dma_address(), u32::try_from(data.len())?)
             }
+            FalconSegmentSource::Framebuffer { base, len } => (base, len),
         };
 
         // DMA transfers can only be done in units of 256 bytes. Compute how many such transfers we
@@ -480,8 +487,16 @@ fn dma_wr(
 
         self.pfalcon
             .update(regs::NV_PFALCON_FBIF_TRANSCFG::at(0), |v| {
-                v.with_target(fbif_target)
-                    .with_mem_type(FalconFbifMemType::Physical)
+                let v = v.with_mem_type(FalconFbifMemType::Physical);
+
+                match src {
+                    FalconSegmentSource::Sysmem(_) => {
+                        v.with_target(FalconFbifTarget::CoherentSysmem)
+                    }
+                    FalconSegmentSource::Framebuffer { .. } => v
+                        .with_target(FalconFbifTarget::LocalFb)
+                        .with_engine_id_flag(FalconFbifEngineIdFlag::Bar2Fn0),
+                }
             });
 
         for pos in (0..num_transfers).map(|i| i * DMA_LEN) {
diff --git a/drivers/gpu/nova-core/regs.rs b/drivers/gpu/nova-core/regs.rs
index dfe7944cf1e7..050054a2b23d 100644
--- a/drivers/gpu/nova-core/regs.rs
+++ b/drivers/gpu/nova-core/regs.rs
@@ -18,6 +18,7 @@
         DmaTrfCmdSize,
         FalconCoreRev,
         FalconCoreRevSubversion,
+        FalconFbifEngineIdFlag,
         FalconFbifMemType,
         FalconFbifTarget,
         FalconMem,
@@ -291,6 +292,7 @@ pub(crate) fn usable_fb_size(self) -> u64 {
     }
 
     pub(crate) NV_PFALCON_FBIF_TRANSCFG(u32)[8] @ 0x00000600 {
+        16:16   engine_id_flag => FalconFbifEngineIdFlag;
         2:2     mem_type => FalconFbifMemType;
         1:0     target ?=> FalconFbifTarget;
     }

-- 
2.56.1

