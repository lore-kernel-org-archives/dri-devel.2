Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56C2606A33E
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kIn/CHx4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CAC410E56A;
	Fri, 11 Dec 2026 06:10:13 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010058.outbound.protection.outlook.com [52.101.46.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49ADE10E39C
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:10:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N5lA4GAvswh2qP1EtNr2xLwfsHY1WIfpOrqXRSYJ68GpKhT3k3JECPu3Rjngf2/+EvE4cuxGv51G4d51THPf3RQ2/bo6jlkAU1WeL2fqGSfd0r/9gH72d0CkdVzC/ofKlE72A5RQVyzT8Hgk3reKVdP1ZvpBmcGJohYcIPuUWgY/01lgjxsOJ7xoC62Xqd/PsEWn9xIrIb7vnqQxPvVOXokE64Tg5rJg0+UeAg8q9WrAblRbdHpfeRru1OZbSDL2LBNzKIbaYXSD5hEHOe0/ykLXS/59VsL6RHjP0L1/wv1SRwZQUcQiIpUS9/enxTvcz9cMG4/Mf3NYMjV6bgYd0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3WkoSAUocareGy5NHlZXnRrt4dNN6+fQrMAkf1xl1FU=;
 b=RcWtjAN6k6miXnNYhvuL4rGN5Kp2amizms7euhOGYAHdXVaFyokDJyqa6I1tVMLl7PMH1pNQldci6YLqDwrJwEPYCxkUYAZsQH3R/YDv0Xw4cCJioSj0rHfrOAgTt7l7NR/QnB/il8SF9re/yIcPuMHZ/YGoZvcJlDsErvN/F6gDRNCGKZiW/1qxXND0lzn8HjHNXvl19uBIsd+xAdMpyO1nKA8UMEarb0ZlAp02kO6Eos5ccfRBFs2CT2DZwsXafYfno0k7SApJ+N+W3sbvN0LuBvTsxVDa0UX17GTIC/WPgH3mz3IZauVFuYa+I/zlf/9sqCpIrBtLKWI/iAPHCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3WkoSAUocareGy5NHlZXnRrt4dNN6+fQrMAkf1xl1FU=;
 b=kIn/CHx4BmaGMSIq7Flweh0dYEu76pmthQ+5RFJaTrLDa1UMmL6L09K8ocF5KptA4GddTLf1KFRRFOlW7/wQ1Usum/5sNKgSRe0T+E6+LjXSRrTasKJ8q1zt9SO8r2YWYuHs6h0GoNzUvyoXS6cI2STd48li1161c+ZN81sLfGheosAAN6rLznVgupmIiEBgajxDUXnZm9L/etFZNteCDGw6dYx5IWy0Ebw5bugQGvGzskuecSKvwMejh4SJKXIsdUaSvApbUFOi3ws2PjDLQk7Wraa3EJL0q3ICyOzE4q/ZvGBUdJWbaI9+6M/33KUyXEooGKMY65Y8YFOl1pBbow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by MW3PR12MB4427.namprd12.prod.outlook.com (2603:10b6:303:52::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 06:09:54 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:09:54 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 11 Dec 2026 15:09:33 +0900
Subject: [PATCH v2 04/17] gpu: nova-core: gsp: populate VF information in
 GSP_INIT
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-r000-switch-v2-4-0b869dcbefec@nvidia.com>
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
In-Reply-To: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 Alok Kumar <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP286CA0252.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:456::10) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|MW3PR12MB4427:EE_
X-MS-Office365-Filtering-Correlation-Id: 93d69d62-eaf3-477c-0749-08df574d5ff0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|7416014|1800799024|10070799003|18002099003|22082099003|10067099003|261022075727099003|921020|56012099006|261022113327099003|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: nZqdvCZnwtPTtMRA5wC69Au7/lq/uixQUXp0wlOMdWAcpG/WPbnfrb/qwFnrfGD8PeEwHloaEAJKnX4/Nb1OICIFo1GuGJNUPPao4eVVo50gxOK4qHeTcq5lbmvD2wywVteGaMRsgGIFVft04SwACITsgvoIaj1QQOhQRlxieNgmtFMfX7izBGcDxBdN2FOfHCM7TIDf9soH0DmpLR4DDMQnoL2uP+StqIW90jHU834lnwrMbZvG1TX1IlKxwjQmicBtDOF7dckLVbc0dGMCzTR4vEXZ9IGevCw/SD7EndHRqa3njM+E9WKckDGlxNiieWMAGtJnDZqvY4/hdTTgfuSeQPPGTV53cPdOVS7OSNQCnkebxQvw0lpGerSrjVY6VnPmDcI6OOfR8sBs8eCSppyLlSdhrbQPAqoe+uXrFsFQMGyJ+bwZqctY/1240kHlZhf/Tbciqr92/pAN4ZKkV+KPnB/F0Y7ojp7GHW1BXbKsGr72e8n3kJQHZ3rRXRybc40qnMrp6IRo7RHOXScRisp2GOu45tVl0+HJC2Ct1Fo5v+m61MLT6UqXZxjoMYag7GxK14nJYoj0MqSp4J0IqBAwbeOMvMNJvW2j/XEjVUzDCSsdoJX49KXoovyO7ir58Q5EntkhrZvQF6SRI0wdpqAugT5kIwVDJ5UZM3UYPPzUgpyBxVKXa0yHdGnFJ9pctr0NDI5HpCVGMlcpdvr7Zw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(10070799003)(18002099003)(22082099003)(10067099003)(261022075727099003)(921020)(56012099006)(261022113327099003)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aEMyR0ZWdjQzNVRmSjZnNng2clVCd05VZnVJMk1LSjBXcFZ1MWtxUU1jeGJV?=
 =?utf-8?B?ekNWeDZkeUJsbEpGWS9OQkJsK0Q5V2x2Ui93eGNKNk9qbUV5aFZhZ21CeExy?=
 =?utf-8?B?ZGtoeVNSQnVHbWdzdFNwM2tHUGcvcWlCRlZzWTNVV05SZTVUMDlyY2s2bUlU?=
 =?utf-8?B?b3FkekFFMWM1Yi9CazBLTlF2d3FIa3Q0aVBzTThkQkNLWFNvOEE4R0NlTlJk?=
 =?utf-8?B?a3U2cWNlRGIzbWVjYXZTQTgzTmE5WUVza0IyVGJjVDRHQXFMZVpIMnZWYkFq?=
 =?utf-8?B?cVRiWlorL1RsNzFNL2NRSG9wOG92OGlUQkdxRVBKTXpzM2lmODRQVzZXMC9q?=
 =?utf-8?B?TlQ3RjNXdUdHU2pteFp6RktNZWR0WGswN1JoTDRvelZyU2xhVW1waFRYSDBX?=
 =?utf-8?B?U2JRZGtZMERYRVNxVnEvbUpuTTQ1cmt4YXBUd3pNV2s0UXhqYVowZHl2OTFt?=
 =?utf-8?B?UVZ0YlcrdlZ0cnZ1VUVCUGJPZ0N5RTdQd0xYaWRUTDh4SGZzUnF6dXdGallY?=
 =?utf-8?B?eHpDd3R6YmczdjJLMG9GdDh1MHhpYmhQR3hEZ0NzeDVXSVRiU3RXRnEwYUxn?=
 =?utf-8?B?QTlGSlIzeFk5cDdBWS9BQnpiS0RZeWJOY2JpTmsya1FBYklqTkVrRWpBdE5l?=
 =?utf-8?B?WGNQcnMzTzFHUEVWSUh3a2JqdUtwSG4zNHdodE9MWTJTRU1idVU2RHhKYS9l?=
 =?utf-8?B?NE1kRTZYN2FZNDgyWmg3NytySDA5MWt6SFhpWGNHZjBITlhrWHowcUZtcDRo?=
 =?utf-8?B?clJsaHR5UzZSa2lWc01nM3lNTExuSnVsdEdFWER0SkRKVDRqdU56M2VKSGFh?=
 =?utf-8?B?Snh3TjdYU0gyVUMxVlQ2OGtRODRzT2NORW5OZXRCUHdERll6Y0FOWm5ia2R1?=
 =?utf-8?B?TUhoNXJ1Y0JkZlFGS2tWUjdtdDVDK2xvcDVSZ3M4YjdLbEoraWtpL0pIYWdN?=
 =?utf-8?B?Tm15UWhXUWtKbmZjMCtwTityWXB4NWYvZEZTYzZqS0Iwd3NiaUFZc25Qdkcz?=
 =?utf-8?B?OWlDZUZHK2Z5ZTM1NXdmS0ROUFNabnV5bCtHR0tPMHZ1RFNadG0xUEk1QW9I?=
 =?utf-8?B?cWdHS29MMElVQlB4OE43aHVrbnVOQjVnU3NYTWRTME1TUUJ5b2tWV2x4MkxL?=
 =?utf-8?B?Z2tPcjU0TjFrSWhtdFJMWEN6NXU5aU8yeHhMU0EvTm93WmhBRkZGbWNBYXA5?=
 =?utf-8?B?NjgrMjJiOE1zcFlweFJqNnM2bmJKVjQ2MGF0YVFSOHBrb0ZwdUc1WTZhTk11?=
 =?utf-8?B?OTUrNnNjbnR0b3VOdEVxbDVsU08wMzRGZlZ2b3A3MnpBc3QvaVl2VmVnVWdL?=
 =?utf-8?B?OWZ2eDRkNDhTd3R1SENXUkwwNDJia0c0V282TG1kYVh4c2x4U3hMUVJPYjQ3?=
 =?utf-8?B?QXZZU0JDOXJpdFNiNW1vRUJYSlYybHVmNkkyL1BWS2V3WWd2VkJJS3JnM0Vl?=
 =?utf-8?B?R291cVJZNlBIVGlVYVNDamhNZEN2NDFwOW8wRjBGM2VudkV3cnlOVHJEOWYx?=
 =?utf-8?B?eHIrUW9OanN1NDFLUXpJeDdadXhPMnROb1hsd1h1TXVocFpQZmI2UERUUUhH?=
 =?utf-8?B?YzFWS0svNGRsbWhyQ3lHMUtqZjMwTVVtZDBqOE94YXRmZlhQMHlZUEs1YzJY?=
 =?utf-8?B?RllERjRxVWZvenYyYVZSQjY0ZUhYSnFzbFlTaEZJTThaZDA4RXI4YWVVTFNk?=
 =?utf-8?B?RHlkeW9KNzF1QVRZNzVPMTVqWEFMMTAwSkVhbHN3ZHdjZUwvSmQ4RnFPOUxY?=
 =?utf-8?B?NDFIWHBiWStHWmNndVpoL3c1Nk5kek9GZzcrTXo1SFRleWEzWisxZHNydnFL?=
 =?utf-8?B?aVFwQUpMdFBlQ2hzZjJ3d3VhZlRCUllTdDR6MGRNcE9vbGdTajdOZFJuR1hX?=
 =?utf-8?B?WDNVaXlOa2VMQnpZL0dWNkxoSGtaRk80VkVPaHBmbVgwcXJ1QzQ0bmJ3MFZK?=
 =?utf-8?B?S1d1NEpkekVySEVUQmI0SGhZbnlKakdERFAyL1JEQ3R0cmRQZEgxWmVFU2tB?=
 =?utf-8?B?T0pGSmtwV2ZRY3BrVE80aUNCaTk1UXFFZXNHcDFhM1I2L0VhTitYbGpTZ3B5?=
 =?utf-8?B?U3g1bHhSU0xUV3RvVkFzd2JXS2tmWmNxd1hHdWJaUDZERzFQRHNkRi9QSDIx?=
 =?utf-8?B?NzlreTVaTGRadXBuWFVxeGFXOVB0RG9pTmlXWmxCRzBkTjZEMHNoY0p5RjRx?=
 =?utf-8?B?V0pEN1hIa2NscytoRXBqYitaZ1pwbVBnTXBqRWpFdEgzM0J5Z0t0OVRsSkxo?=
 =?utf-8?B?NGIzeGxEaVA5K3dWdjYrWGxGR2pYbVpWbUJ6WVRKaGpkdEtueld6WjNzWG8y?=
 =?utf-8?B?Y2JVc1hzemMxU005a2FGU0hBZm1Zd1BpTTZlZ0RMYnlzcmtEekpkSk5LSU9X?=
 =?utf-8?Q?WXTv3Rs/7D4i9WwXJYaPUtFz03mJePuXeOCkPgkHtZK3/?=
X-MS-Exchange-AntiSpam-MessageData-1: AcfAOjt/FRraXg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 93d69d62-eaf3-477c-0749-08df574d5ff0
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:09:54.6197 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NGRx7LsM5ujk8pR8PR/cYCYYbOgK2cPFxTzaWs54Ac3i5VDs2F3zeqOf8yfAxoXteY3FQhZT2wrWbBGYxjiv4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR12MB4427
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

From: Zhi Wang <zhiw@nvidia.com>

GSP firmware requires the VF BAR layout to route interrupts and doorbell
events to individual virtual functions.

When vGPU mode is enabled, read the VF topology from the typed PCI
SR-IOV extended capability and populate the existing NVKV VF information
schema in GSP_INIT.

Signed-off-by: Zhi Wang <zhiw@nvidia.com>
Signed-off-by: Alok Kumar <alkumar@nvidia.com>
[acourbot: avoid double-match of `VgpuState`.]
[acourbot: use `bitfield!` for `VfInfo::flags`.]
[acourbot: document more returned errors.]
[acourbot: also add `RMSetSriovMode` regkey here.]
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/commands/gmc.rs |  5 ++-
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 60 ++++++++++++++++++++++++++++---
 2 files changed, 60 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
index b0058398b3d0..a2aeadeb9fc9 100644
--- a/drivers/gpu/nova-core/gsp/commands/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -37,6 +37,7 @@
         },
     },
     sbuffer::SBufferIter,
+    vgpu::VgpuState, //
 };
 
 /// The `GSP_INIT` command, which carries the system information and registry keys to GSP-RM.
@@ -57,9 +58,11 @@ pub(crate) fn new(
         pdev: &pci::Device<device::Bound>,
         chipset: Chipset,
         sys_timer_offset_ns: u64,
+        vgpu_state: VgpuState,
     ) -> Result<Self> {
         let mut encoder = Encoder::new();
-        GspInitRequest::new(pdev, chipset, sys_timer_offset_ns)?.encode(&mut encoder)?;
+        GspInitRequest::new(pdev, chipset, sys_timer_offset_ns, vgpu_state)?
+            .encode(&mut encoder)?;
 
         Ok(Self {
             payload: encoder.finish(),
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index 5273ed93f5f7..b3413e0b2411 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -1,7 +1,10 @@
 // SPDX-License-Identifier: GPL-2.0
 // SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
-use core::ops::Range;
+use core::{
+    num::NonZero,
+    ops::Range, //
+};
 
 use kernel::{
     alloc::ArrayVec,
@@ -382,12 +385,24 @@ fn encode(&self, encoder: &mut Encoder) -> Result {
     }
 }
 
+bitfield! {
+    /// SR-IOV virtual function BAR capability flags.
+    struct VfFlags(u64) {
+        /// VF BAR0 uses 64-bit addressing.
+        0:0 bar0_is_64bit => bool;
+        /// VF BAR1 uses 64-bit addressing.
+        1:1 bar1_is_64bit => bool;
+        /// VF BAR2 uses 64-bit addressing.
+        2:2 bar2_is_64bit => bool;
+    }
+}
+
 nvkv_encode! {
     /// SR-IOV virtual function information.
     struct VfInfo {
         total_vfs: Key<u32, 0x0080>,
         first_vf_offset: Key<u32, 0x0081>,
-        flags: Key<u64, 0x1003>,
+        flags: Key<VfFlags, 0x1003, u64>,
         first_bar0_address: Key<u64, 0x1050>,
         first_bar1_address: Key<u64, 0x1051>,
         first_bar2_address: Key<u64, 0x1052>,
@@ -484,23 +499,60 @@ impl GspInitRequest {
     /// Host OS type value identifying Unix/Linux systems.
     const HOST_OS_TYPE_UNIX: u32 = 1;
 
+    fn build_vf_info(dev: &pci::Device<device::Bound>, total_vfs: NonZero<u16>) -> Result<VfInfo> {
+        let sriov = dev
+            .config_space_extended()?
+            .find_ext_capability::<pci::ExtSriovRegs>()?
+            .ok_or(ENODEV)?;
+
+        let mut vf_bars = sriov.vf_bars()?;
+        let bar0 = vf_bars.next().ok_or(EINVAL)?;
+        let bar1 = vf_bars.next().ok_or(EINVAL)?;
+        let bar2 = vf_bars.next().ok_or(EINVAL)?;
+        let flags = VfFlags::zeroed()
+            .with_bar0_is_64bit(bar0.is_64bit)
+            .with_bar1_is_64bit(bar1.is_64bit)
+            .with_bar2_is_64bit(bar2.is_64bit);
+
+        Ok(VfInfo {
+            total_vfs: u32::from(total_vfs.get()).into(),
+            first_vf_offset: u32::from(sriov.first_vf_offset()).into(),
+            flags: flags.into(),
+            first_bar0_address: bar0.address.into(),
+            first_bar1_address: bar1.address.into(),
+            first_bar2_address: bar2.address.into(),
+        })
+    }
+
     /// Creates the request for `dev`.
     ///
-    /// The registry keys are [`REGISTRY_ENTRIES`].
+    /// The registry keys are [`REGISTRY_ENTRIES`], plus `RMSetSriovMode` when `vgpu_state` reports
+    /// that vGPU is enabled.
     ///
     /// # Errors
     ///
     /// - `ENOMEM` if the registry list cannot be allocated.
+    /// - `ENODEV` if vGPU is enabled and the PCI SR-IOV capability is missing.
     /// - `EINVAL` if a PCI BAR resource cannot be queried.
+    /// - `EINVAL` if vGPU is enabled and the extended configuration space, SR-IOV capability, or
+    ///   VF BAR layout is invalid.
     pub(crate) fn new(
         dev: &pci::Device<device::Bound>,
         chipset: Chipset,
         sys_timer_offset_ns: u64,
+        vgpu_state: VgpuState,
     ) -> Result<Self> {
         let mut regkeys = KVVec::new();
         for entry in REGISTRY_ENTRIES {
             regkeys.push(entry, GFP_KERNEL)?;
         }
+        let vf_info = match vgpu_state {
+            VgpuState::Enabled { total_vfs } => {
+                regkeys.push(RegKey::new(c"RMSetSriovMode", 1), GFP_KERNEL)?;
+                Some(Self::build_vf_info(dev, total_vfs)?)
+            }
+            VgpuState::Disabled => None,
+        };
 
         let (pci_mirror_base, pci_mirror_size) = chipset
             .pci_config_mirror_range()
@@ -524,7 +576,7 @@ pub(crate) fn new(
             max_user_va: ((1u64 << 47) - 4096).into(),
             sys_timer_offset_ns: sys_timer_offset_ns.into(),
             regkeys,
-            vf_info: None,
+            vf_info,
         })
     }
 }

-- 
2.56.1

