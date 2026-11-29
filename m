Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED66606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 02:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PDBxCFdx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B2D910E0B8;
	Sun, 29 Nov 2026 02:56:33 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012027.outbound.protection.outlook.com [52.101.48.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21F8610E436
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 02:56:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F7c6ALDT5ndcrI6st7rlTMGAQ3CPuKMqok55sh0WFpQwSSoCplp1uw2qYKXgMfTKH/nPoLvVAREG8aEwMZ8xSRBZI7poQbn/STUUOjvbCe09VRGSz6YWhe2SyvXfn9BD6NtHfnFrgEbzl4TZzdrmoUgm0PN7ryWZz5lq2kE5yD9UoL6YqV9t7KpzNRbzfwf9KWoHxdU9GL2Oc3qszWpDY4krV4rnsBs3rSN/aC7pzl9TMA/n005gCONeehm14+0UAP1e9QX3jYZO0M9IUh4w+317lJhYa3WYswsILYYO+DxNriVn0hEGEGmGGG4PP1CbY9pJzHiZpmSNJ2OthRr4MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vrEKjscrdRVcCKhshKszExHOnDp858BwO3TpZ7v89PE=;
 b=WTXfFC/V87NdxGXLUA3w23W5hu7Z0mCG1xJhs25aOqp7/Ag+OojnMgjYdjo+OWPr7NhrpWW/UFLUgCB6eVQpnp2Q1kugjY8wtZI+7FLog7PxVcntz5p3FoCpmLdK2gBvcoOIxPaeP4wWQJBlCrDVtvYEdyn9eDReMjEpA/zjRRsDGoPZlJGXhkn91m3Ju4goXSKV+yFx14znKsaOw45ho3z6nuOXrDhiHZW9PA6QkuGOmnGpy2HddUjQE7Rk6NQ8GnZvnKV9xvt2muhZuvZR4NccHpaaE+LA8JJ6j2oxtFCPyJRriIXozbtOoWQ8Y3kqRGowASMCNNUQK2+eSDITNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vrEKjscrdRVcCKhshKszExHOnDp858BwO3TpZ7v89PE=;
 b=PDBxCFdxkNoWs800+onsTBi8Q6qQdbxUIZIC0b06jfizJRUXr+Xj4325ouGQuoSpQhxRxuMMMyJH+pJJnQ0TnfFHS1f0F73S6yM0EL/zIb3nxdCrHs0lwuJ3pLIqYsm469vjYDPqQVOp9+IXGjdhfibWK7W4RGRAGTHRKJ7zUpvWubAIYfZ8X3eLcetp1z2amGzxZxJzX0UrgosE+ohqldZ99gJAkNy4uI6jSMqJd1mMUei2rJCr5LY87g450MAfqPQZRIT8tJNMqMm+ejAMx3SmLMXSw0tWkeCejQVezmTLe0K+cAik/zQAhzk2U+XCzj6Pks2nkfEmSKMpXbz+aQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SA1PR12MB7221.namprd12.prod.outlook.com (2603:10b6:806:2bd::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.11; Sun, 29 Nov 2026 02:56:16 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 02:56:16 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Sun, 29 Nov 2026 11:55:49 +0900
Subject: [PATCH v2 5/6] gpu: nova-core: falcon: add `FalconImage` for
 `FalconFirmware` trait
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-boot-rework2-v2-5-622f3560e18a@nvidia.com>
References: <20261129-boot-rework2-v2-0-622f3560e18a@nvidia.com>
In-Reply-To: <20261129-boot-rework2-v2-0-622f3560e18a@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TYCP301CA0080.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:7b::9) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SA1PR12MB7221:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a101ca5-c63d-4664-7376-08df4dc455c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|10070799003|1800799024|22082099003|18002099003|3023799007|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022115727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: E5EYYEMF7HKS+vNuPyV3LLli7LWs7aG7y3mnv3Ir0CNrKQM9w8uAjhn6213DASsv0fX13R3ryuTHNdZ3t8BI0HRMdHa5lwS5qpsiUEp6IezkOpAMJmevP6UloAkuFWfqiFwyCvwh42TsDqtKFw4A9EkGxz3Cx4WUJ9MDv018MEvevNlacEjEzxGp/7nccEQx9ns2nNJjFH8BWLiFBEsxOR4MUjAfveT3z1k07ISmJh4c6XyddTOgbg+2sS0byrSQgpYhZclezZ2OqPfRYNAy6W++n7lxdID1psXcfPoj4IUa1njkHLtiud7pD5Rg4KYLKJU3ps54zCN/WxGZfuARaZsKmXYKQcv+mKuGzbmiKWfKTf+ysOk82rEEJ6x/SYj7gTSU3EWvL1JIq5F9JPKgnqb6WHlzjpdR7Tj7VunX0eFMQ0BMxlL6TG9ERnIUdVYCCe78nviBm5v1CTMdDjmpA8l/2gTCnNaBh/iCW2oJRrTiVFwYudYp7YDY7PADWVTzRRKCPVzAKz3Il7XFdjlvCdgh9Y6+/XBO1F6WG+THda8cr7cpf3qHe3BnxbKEGGr+7tvFiHC/cNmmKCKcVGcsQ6nB/NbgF0YSGxYM193Fc8Eeo35+gNk6MpaQ534zwbdH7YpcQmbGZzEE8vdpDTW93XC1rPwoFUnDh3huryf+iSY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(10070799003)(1800799024)(22082099003)(18002099003)(3023799007)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022115727099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VWFucGkxZlo4cDZ1RGYvQ09udXJXbjY5RlFod0JjZEFrakhua3VXS3hNRXU5?=
 =?utf-8?B?SnpzdUNqTHd3aWhlczJnQXNRRUd3UkZPQWxLYlRqOGJMRVFjd2tGbklIR0lI?=
 =?utf-8?B?QjhGVzllVUpTMmtldlBTUGpoL0VlaUthK2pvMTlDNUQzT3RPcitDN0U5bU85?=
 =?utf-8?B?bXlRdXd6RkJSQUdYaFZjWUwweGg1aUVvWUF4UjlhMW9wcnFuZEhrYitRNytB?=
 =?utf-8?B?bCtIMmNMUndLRVRLb2RYbGovVkJ3NEtCYk8xcmdVTU5iaENacHZHS1lIZG5N?=
 =?utf-8?B?blF0VFRhb0xpd05YM2hocnhDVXlzVkFpSTdlUjNDY2VxcUFRbXlibUJxeG1J?=
 =?utf-8?B?WkF1NWRBVlRnZ2RkM1BKMmc2c0E2ZTZwb01OVWdwbm9MSXVydGd3MGxncWZY?=
 =?utf-8?B?UHdoRmtXd3pGcW9vYjZmNVFnbVdkRkFRSUdyenZlK3hFTUY4QXBHRTh4SmJV?=
 =?utf-8?B?L0VaNHByQklCZ3hmbnA4NFoza1NqRDhGcjB0UzVnRFBHVms2TklaRThFZnV0?=
 =?utf-8?B?ell6VkhLWWlFNE9YdEoxcjRHM3JXQnAySVc4T3FDd2E4UittTWEwcDYzZnRE?=
 =?utf-8?B?UVRlN0RNWjFEY0ZJUmVxZVpqQ1VmOE51eFQwQzRXZE5FakJzRU95QlNmOGYz?=
 =?utf-8?B?QVBOT3lNSzh3R3EvVmJGYWtDQ0VoNll3ek85dUhjRURvMW1MZllORmtXMmM2?=
 =?utf-8?B?N21ud1ZpOWFUYXdUeXcxKzFKT3NGWFRYNnJ0YkpFRHFrcjFubVVZMllpRDFw?=
 =?utf-8?B?WVBONGYxUHhTbTRGYWNMam5ydlNCMHdrRWE4ZmFxdzA4OUM3VjR5ZnB0RXBR?=
 =?utf-8?B?bkFJODRKbUF5R2RoMHplM1hFVWNSQllIVExrYi9mcU5aMnJjaVZIcDc2dWo0?=
 =?utf-8?B?bml2cHY5Z2tOYStNMGk4UWtTQXY0ZjMxc2tSMmhBaTRhRG9saWFEblM0Y0p5?=
 =?utf-8?B?YndBSENiSGl3a0tIM2czR2R1LzRBdHhiS3NwRnRFaVE0RjN4WWtuNmdBYVUv?=
 =?utf-8?B?c3ZXTU9hNFJRdlBOcDU4Y2VpWE1sK2IxbW41b2tmUVJMVktQOEJoM3dVU1Az?=
 =?utf-8?B?Z2lLdmIxL01ac1J6cnZ3U241a1FLUHZxNnFEejZuVVZ4d0h1N20vNXFYRWpS?=
 =?utf-8?B?NVRVUWM5MTNCc3BkUmdqSExKVnFycStMUkZVMUJ5WlM4NWZvMHVVWEV1V2Ji?=
 =?utf-8?B?ZzdETUNxeG05d1k4WGp6YVVpNHIxMWdxNm5mNXpsN056TjhYL21XcEkwOGN1?=
 =?utf-8?B?S09XOXcxY0V0OUt5NS9ha0ZKdnVRYnlZTE55aG1pL3l0clA3alQ4WnFRczYx?=
 =?utf-8?B?UzlqMHpUUDZVN3ZrUW9NNzl2N1NNMkUyYU5rWmkzZnRNQU13aVZxZHZvZ1hL?=
 =?utf-8?B?WUw2dXRHTFBxM1JEN1UvYnhuRkpndzRuNlJ5NEdDS2JrQXNIODFBUXVNWnFh?=
 =?utf-8?B?SmxMdkhwSzZmTnBsYm1IU1lGd1l1bDFzZ3Q3dDBMNlVQYmtxTW9hMlQyanY1?=
 =?utf-8?B?RVUySzEvWGdGWWFCUHllRE1RN01DWVUrYnRwR2JzLzRlV090K3k1ZUZBdnVi?=
 =?utf-8?B?emxqczlTVVRveDZoUWdDQkJrdVRZWitCbjBTTFc2aEVpallLNE5LblFDL1Fl?=
 =?utf-8?B?Ylc5d3FXeFk0b3laQzY2NTBrbWZ6eFhnak1NZGRrcXpmR3Y4VFgxWWlUNkFO?=
 =?utf-8?B?OFlOQ2w2MmpaSnVvZ2xkejZpWVAzaVZlUkp6Q3JEWFRkZno2YjNsMEdKYVVH?=
 =?utf-8?B?YjlYOHBKK2FoZ2NrU1Z4dnZub2RvVHNmbHZKdU1kdDd1dDRGcDJLNzhTWXZX?=
 =?utf-8?B?SVdnTDdmcjY1ZGVadURVU05WTWtMdUxQWjZ2Z2VXSDIwSDRaeVV3cDFVM1pr?=
 =?utf-8?B?ZTBHZVJQTk1tVTkxK0VwTWxlaGJ0SktiVHhGT25FWStMQ3VWQ0VGRDFhK1FQ?=
 =?utf-8?B?NEtEaWpDNDFGcHNVUko3TFRmU3JLQStsblZ6VVRWOWM1Y1QxZ29IOWpONjYy?=
 =?utf-8?B?cXVhd1RLQldQVGhQbTFxV0tSN1FPYVdNcVRsRGRuaG1HU0prWWdDcUV6NmdY?=
 =?utf-8?B?UXl4a3RiLzhWd21DYzhmQ294NWNoZ2ZmbStOR2VvKzhIL1lFZEEwRjdlZS8y?=
 =?utf-8?B?WXZQMHZWbEVmWFBMbnY0bm13NGRibnk5N2JXb1c2K1RWK2hGL0RIRDVTbWZs?=
 =?utf-8?B?Y1UwR0liN2ZIUkY4WXBSblI0VXVYQ2VWdlFKZjFBd1FFNEs0cXhPMFIraVNX?=
 =?utf-8?B?b1B5MWg5aEpiQUcrdzVRbklySWdyOWhncHBNZE1uMUI2QW8wUENQN213NmRI?=
 =?utf-8?B?WW1abENySEUzTUlpUnZHNjh5WVVNb3JYR1RmbzhlbjgrNHJqOTVFRnE3aDFt?=
 =?utf-8?Q?XN7mTHup+FuvRDOkNJkRd8SZ9xo6Xvuy70Zpe8kZjJpVS?=
X-MS-Exchange-AntiSpam-MessageData-1: KpQyE+pkjCmcnA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a101ca5-c63d-4664-7376-08df4dc455c9
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 02:56:16.1036 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +uXcgOgouM5rJuVhUDddooun9W50r/0UL7v9ddtjey3dYsQpbvEV53FXJ1QLWmmNgbAb58tfmCr7XHlkeyoLUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7221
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

Introduce a new struct `FalconImage` which holds each segment (secure
imem, non-secure imem, dmem) that needs to be uploaded to a falcon.

This replaces `FalconDmaLoadable` which mixed the locations/source of
each segment with how it is given to a falcon. This makes it easier to
add falcon firmware loaded from framebuffer memory, which is needed for
r000.

Since this decouples storage of segments from the way to send them, we
can also remove the PIO adapter, separate PIO specific machinery, and
`FalconDmaLoadTarget`.

Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/falcon.rs                  | 317 ++++++++---------------
 drivers/gpu/nova-core/firmware.rs                |  74 +-----
 drivers/gpu/nova-core/firmware/booter.rs         | 118 +++++----
 drivers/gpu/nova-core/firmware/fwsec.rs          |  52 ++--
 drivers/gpu/nova-core/firmware/gen_bootloader.rs |  57 ++--
 5 files changed, 233 insertions(+), 385 deletions(-)

diff --git a/drivers/gpu/nova-core/falcon.rs b/drivers/gpu/nova-core/falcon.rs
index f5696b48df74..c2fdb9e0f123 100644
--- a/drivers/gpu/nova-core/falcon.rs
+++ b/drivers/gpu/nova-core/falcon.rs
@@ -17,10 +17,6 @@
         Io,
         Mmio, //
     },
-    num::{
-        Bounded,
-        TryIntoBounded, //
-    },
     prelude::*,
     sizes::SZ_4K,
     time::Delta,
@@ -132,7 +128,6 @@ pub(crate) enum FalconMem {
     /// Secure Instruction Memory.
     ImemSecure,
     /// Non-Secure Instruction Memory.
-    #[expect(unused)]
     ImemNonSecure,
     /// Data Memory. If `tag` is set, a transfer into DMEM also tags each block with its source
     /// offset, which is then the DMEM virtual address of the image.
@@ -186,28 +181,6 @@ pub(crate) trait FalconEngine: Send + Sync + Sized {
     fn pfalcon2(io: Bar0<'_>) -> Mmio<'_, PFalcon2Registers>;
 }
 
-/// Represents a portion of the firmware to be loaded into a particular memory (e.g. IMEM or DMEM)
-/// using DMA.
-#[derive(Debug, Clone)]
-pub(crate) struct FalconDmaLoadTarget {
-    /// Offset from the start of the source object to copy from.
-    pub(crate) src_start: u32,
-    /// Offset from the start of the destination memory to copy into.
-    pub(crate) dst_start: u32,
-    /// Number of bytes to copy.
-    pub(crate) len: u32,
-}
-
-impl FalconDmaLoadTarget {
-    /// Returns the data that should be copied to the falcon from `blob`.
-    fn data<'a>(&self, blob: &'a [u8]) -> Result<&'a [u8]> {
-        let start = usize::from_safe_cast(self.src_start);
-        let end = start + usize::from_safe_cast(self.len);
-
-        blob.get(start..end).ok_or(EINVAL)
-    }
-}
-
 /// Parameters for the falcon boot ROM.
 #[derive(Debug, Clone)]
 pub(crate) struct FalconBromParams {
@@ -236,141 +209,36 @@ pub(crate) enum FalconSegmentSource<'a> {
     },
 }
 
-/// Trait implemented by falcon firmwares that can be loaded using DMA.
-pub(crate) trait FalconDmaLoadable {
-    /// Returns the firmware data as a slice of bytes.
-    fn as_slice(&self) -> &[u8];
-
-    /// Returns the load parameters for Secure `IMEM`.
-    fn imem_sec_load_params(&self) -> FalconDmaLoadTarget;
-
-    /// Returns the load parameters for Non-Secure `IMEM`,
-    /// used only on Turing and GA100.
-    fn imem_ns_load_params(&self) -> Option<FalconDmaLoadTarget>;
-
-    /// Returns the load parameters for `DMEM`.
-    fn dmem_load_params(&self) -> FalconDmaLoadTarget;
-
-    /// Returns an adapter that provides the required parameter to load this firmware using PIO.
-    ///
-    /// This can only fail if some `u32` fields cannot be converted to `u16`, or if the indices in
-    /// the headers are invalid.
-    fn try_as_pio_loadable(&self) -> Result<FalconDmaFirmwarePioAdapter<'_, Self>> {
-        let new_pio_imem = |params: FalconDmaLoadTarget, secure| {
-            let start = usize::from_safe_cast(params.src_start);
-            let end = start + usize::from_safe_cast(params.len);
-            let data = self.as_slice().get(start..end).ok_or(EINVAL)?;
-
-            let dst_start = params.dst_start.try_into_bounded().ok_or(EINVAL)?;
-
-            Ok::<_, Error>(FalconPioImemLoadTarget {
-                data,
-                dst_start,
-                secure,
-                start_tag: dst_start.shr::<8, 16>().into(),
-            })
-        };
-
-        let imem_sec = new_pio_imem(self.imem_sec_load_params(), true)?;
-
-        let imem_ns = if let Some(params) = self.imem_ns_load_params() {
-            Some(new_pio_imem(params, false)?)
-        } else {
-            None
-        };
-
-        let dmem = {
-            let params = self.dmem_load_params();
-            let start = usize::from_safe_cast(params.src_start);
-            let end = start + usize::from_safe_cast(params.len);
-            let data = self.as_slice().get(start..end).ok_or(EINVAL)?;
-
-            let dst_start = u16::try_from(params.dst_start).map_err(|_| EINVAL)?;
-
-            FalconPioDmemLoadTarget { data, dst_start }
-        };
-
-        Ok(FalconDmaFirmwarePioAdapter {
-            fw: self,
-            imem_sec,
-            imem_ns,
-            dmem,
-        })
-    }
-}
-
-/// Represents a portion of the firmware to be loaded into IMEM using PIO.
+/// Code to load into `IMEM`.
 #[derive(Clone)]
-pub(crate) struct FalconPioImemLoadTarget<'a> {
-    pub(crate) data: &'a [u8],
-    pub(crate) dst_start: Bounded<u32, 24>,
-    pub(crate) secure: bool,
-    pub(crate) start_tag: u16,
+pub(crate) struct FalconImemSegment<'a> {
+    /// Where the code is.
+    pub(crate) source: FalconSegmentSource<'a>,
+    /// Offset in `IMEM` at which to load the code.
+    pub(crate) dst_start: u32,
+    /// Virtual address of the code, used for tagging.
+    pub(crate) va: u32,
 }
 
-/// Represents a portion of the firmware to be loaded into DMEM using PIO.
+/// Data to load into falcon's `DMEM`.
 #[derive(Clone)]
-pub(crate) struct FalconPioDmemLoadTarget<'a> {
-    pub(crate) data: &'a [u8],
-    pub(crate) dst_start: u16,
+pub(crate) struct FalconDmemSegment<'a> {
+    /// Where the data is.
+    pub(crate) source: FalconSegmentSource<'a>,
+    /// Offset in falcon's `DMEM` at which to load the data.
+    pub(crate) dst_start: u32,
+    /// Virtual address of the data, used for tagging, or `None` to leave untagged.
+    pub(crate) va: Option<u32>,
 }
 
-/// Trait for providing PIO load parameters of falcon firmwares.
-pub(crate) trait FalconPioLoadable {
-    /// Returns the load parameters for Secure `IMEM`, if any.
-    fn imem_sec_load_params(&self) -> Option<FalconPioImemLoadTarget<'_>>;
-
-    /// Returns the load parameters for Non-Secure `IMEM`, if any.
-    fn imem_ns_load_params(&self) -> Option<FalconPioImemLoadTarget<'_>>;
-
-    /// Returns the load parameters for `DMEM`.
-    fn dmem_load_params(&self) -> FalconPioDmemLoadTarget<'_>;
-}
-
-/// Adapter type that makes any DMA-loadable firmware also loadable via PIO.
-///
-/// Created using [`FalconDmaLoadable::try_as_pio_loadable`].
-pub(crate) struct FalconDmaFirmwarePioAdapter<'a, T: FalconDmaLoadable + ?Sized> {
-    /// Reference to the DMA firmware.
-    fw: &'a T,
-    /// Validated secure IMEM parameters.
-    imem_sec: FalconPioImemLoadTarget<'a>,
-    /// Validated non-secure IMEM parameters.
-    imem_ns: Option<FalconPioImemLoadTarget<'a>>,
-    /// Validated DMEM parameters.
-    dmem: FalconPioDmemLoadTarget<'a>,
-}
-
-impl<'a, T> FalconPioLoadable for FalconDmaFirmwarePioAdapter<'a, T>
-where
-    T: FalconDmaLoadable + ?Sized,
-{
-    fn imem_sec_load_params(&self) -> Option<FalconPioImemLoadTarget<'_>> {
-        Some(self.imem_sec.clone())
-    }
-
-    fn imem_ns_load_params(&self) -> Option<FalconPioImemLoadTarget<'_>> {
-        self.imem_ns.clone()
-    }
-
-    fn dmem_load_params(&self) -> FalconPioDmemLoadTarget<'_> {
-        self.dmem.clone()
-    }
-}
-
-impl<'a, T> FalconFirmware for FalconDmaFirmwarePioAdapter<'a, T>
-where
-    T: FalconDmaLoadable + FalconFirmware + ?Sized,
-{
-    type Target = <T as FalconFirmware>::Target;
-
-    fn brom_params(&self) -> FalconBromParams {
-        self.fw.brom_params()
-    }
-
-    fn boot_addr(&self) -> u32 {
-        self.fw.boot_addr()
-    }
+/// Firmware image to load into a falcon.
+pub(crate) struct FalconImage<'a> {
+    /// Non-secure code.
+    pub(crate) imem_ns: Option<FalconImemSegment<'a>>,
+    /// Secure code.
+    pub(crate) imem_sec: Option<FalconImemSegment<'a>>,
+    /// Data of the image.
+    pub(crate) dmem: FalconDmemSegment<'a>,
 }
 
 /// Trait for a falcon firmware.
@@ -380,6 +248,9 @@ pub(crate) trait FalconFirmware {
     /// Engine on which this firmware is to be loaded.
     type Target: FalconEngine;
 
+    /// Returns the image to load into the falcon.
+    fn image(&self) -> Result<FalconImage<'_>>;
+
     /// Returns the parameters to write into the BROM registers.
     fn brom_params(&self) -> FalconBromParams;
 
@@ -448,25 +319,32 @@ pub(crate) fn reset(&self) -> Result {
 
     /// Write a slice to Falcon IMEM memory using programmed I/O (PIO).
     ///
-    /// Returns `EINVAL` if `img.len()` is not a multiple of 4.
-    fn pio_wr_imem_slice(&self, load_offsets: FalconPioImemLoadTarget<'_>) -> Result {
+    /// Returns `EINVAL` if `data.len()` is not a multiple of 4, and `EOVERFLOW` if
+    /// `dst_start` does not fit in the `offs` field of `IMEMC`.
+    fn pio_wr_imem_slice(
+        &self,
+        data: &[u8],
+        dst_start: u32,
+        secure: bool,
+        start_tag: u16,
+    ) -> Result {
         // Rejecting misaligned images here allows us to avoid checking
         // inside the loops.
-        if load_offsets.data.len() % 4 != 0 {
+        if data.len() % 4 != 0 {
             return Err(EINVAL);
         }
 
         self.pfalcon.write(
             Array::at(Self::PIO_PORT),
             regs::NV_PFALCON_FALCON_IMEMC::zeroed()
-                .with_secure(load_offsets.secure)
+                .with_secure(secure)
                 .with_aincw(true)
-                .with_offs(load_offsets.dst_start),
+                .try_with_offs(dst_start)?,
         );
 
-        for (n, block) in load_offsets.data.chunks(MEM_BLOCK_ALIGNMENT).enumerate() {
+        for (n, block) in data.chunks(MEM_BLOCK_ALIGNMENT).enumerate() {
             let n = u16::try_from(n)?;
-            let tag: u16 = load_offsets.start_tag.checked_add(n).ok_or(ERANGE)?;
+            let tag: u16 = start_tag.checked_add(n).ok_or(ERANGE)?;
             self.pfalcon.write(
                 Array::at(Self::PIO_PORT),
                 regs::NV_PFALCON_FALCON_IMEMT::zeroed().with_tag(tag),
@@ -485,11 +363,12 @@ fn pio_wr_imem_slice(&self, load_offsets: FalconPioImemLoadTarget<'_>) -> Result
 
     /// Write a slice to Falcon DMEM memory using programmed I/O (PIO).
     ///
-    /// Returns `EINVAL` if `img.len()` is not a multiple of 4.
-    fn pio_wr_dmem_slice(&self, load_offsets: FalconPioDmemLoadTarget<'_>) -> Result {
+    /// Returns `EINVAL` if `data.len()` is not a multiple of 4, and `EOVERFLOW` if
+    /// `dst_start` does not fit in the `offs` field of `DMEMC`.
+    fn pio_wr_dmem_slice(&self, data: &[u8], dst_start: u32) -> Result {
         // Rejecting misaligned images here allows us to avoid checking
         // inside the loops.
-        if load_offsets.data.len() % 4 != 0 {
+        if data.len() % 4 != 0 {
             return Err(EINVAL);
         }
 
@@ -497,10 +376,10 @@ fn pio_wr_dmem_slice(&self, load_offsets: FalconPioDmemLoadTarget<'_>) -> Result
             Array::at(Self::PIO_PORT),
             regs::NV_PFALCON_FALCON_DMEMC::zeroed()
                 .with_aincw(true)
-                .with_offs(load_offsets.dst_start),
+                .try_with_offs(dst_start)?,
         );
 
-        for word in load_offsets.data.chunks_exact(4) {
+        for word in data.chunks_exact(4) {
             let w = [word[0], word[1], word[2], word[3]];
             self.pfalcon.write(
                 Array::at(Self::PIO_PORT),
@@ -511,27 +390,6 @@ fn pio_wr_dmem_slice(&self, load_offsets: FalconPioDmemLoadTarget<'_>) -> Result
         Ok(())
     }
 
-    /// Perform a PIO copy into `IMEM` and `DMEM` of `fw`.
-    pub(crate) fn pio_load<F: FalconFirmware<Target = E> + FalconPioLoadable>(
-        &self,
-        fw: &F,
-    ) -> Result {
-        self.pfalcon.update(regs::NV_PFALCON_FBIF_CTL, |v| {
-            v.with_allow_phys_no_ctx(true)
-        });
-
-        self.pfalcon
-            .write_reg(regs::NV_PFALCON_FALCON_DMACTL::zeroed());
-
-        if let Some(imem_ns) = fw.imem_ns_load_params() {
-            self.pio_wr_imem_slice(imem_ns)?;
-        }
-        if let Some(imem_sec) = fw.imem_sec_load_params() {
-            self.pio_wr_imem_slice(imem_sec)?;
-        }
-        self.pio_wr_dmem_slice(fw.dmem_load_params())
-    }
-
     /// Programs FBIF context DMA slot `ctx_dma` with the value that `configure` returns, runs `f`,
     /// and restores the slot once `f` has returned `Ok`.
     ///
@@ -673,26 +531,64 @@ fn dma_stage(&self, data: &[u8], offset: u32) -> Result<Coherent<'a, [u8]>> {
         Ok(dma_obj.into())
     }
 
-    /// Perform a DMA load into `IMEM` and `DMEM` of `fw`.
-    fn dma_load<F: FalconFirmware<Target = E> + FalconDmaLoadable>(&self, fw: &F) -> Result {
-        let blob = fw.as_slice();
-        let imem_sec = fw.imem_sec_load_params();
-        let dmem = fw.dmem_load_params();
+    /// Load `segment` into `IMEM`, as secure code if `secure` is set.
+    fn load_imem(&self, segment: &FalconImemSegment<'_>, secure: bool) -> Result {
+        match (segment.source, self.hal.load_method()) {
+            (FalconSegmentSource::Sysmem(data), LoadMethod::Pio) => self.pio_wr_imem_slice(
+                data,
+                segment.dst_start,
+                secure,
+                u16::try_from(segment.va >> 8)?,
+            ),
+            (source, _) => self.dma_wr(
+                source,
+                if secure {
+                    FalconMem::ImemSecure
+                } else {
+                    FalconMem::ImemNonSecure
+                },
+                segment.va,
+                segment.dst_start,
+            ),
+        }
+    }
+
+    /// Load `segment` into falcon's `DMEM`.
+    fn load_dmem(&self, segment: &FalconDmemSegment<'_>) -> Result {
+        match (segment.source, self.hal.load_method()) {
+            (FalconSegmentSource::Sysmem(data), LoadMethod::Pio) => {
+                // Tagging not possible if using PIO.
+                if segment.va.is_some() {
+                    return Err(EINVAL);
+                }
+
+                self.pio_wr_dmem_slice(data, segment.dst_start)
+            }
+            (source, _) => self.dma_wr(
+                source,
+                FalconMem::Dmem {
+                    tag: segment.va.is_some(),
+                },
+                segment.va.unwrap_or(0),
+                segment.dst_start,
+            ),
+        }
+    }
+
+    /// Load a firmware image into Falcon memory, using the preferred method for the current
+    /// chipset.
+    pub(crate) fn load<F: FalconFirmware<Target = E>>(&self, fw: &F) -> Result {
+        let image = fw.image()?;
 
         self.dma_reset();
 
-        self.dma_wr(
-            FalconSegmentSource::Sysmem(imem_sec.data(blob)?),
-            FalconMem::ImemSecure,
-            imem_sec.src_start,
-            imem_sec.dst_start,
-        )?;
-        self.dma_wr(
-            FalconSegmentSource::Sysmem(dmem.data(blob)?),
-            FalconMem::Dmem { tag: false },
-            0,
-            dmem.dst_start,
-        )
+        if let Some(segment) = &image.imem_ns {
+            self.load_imem(segment, false)?;
+        }
+        if let Some(segment) = &image.imem_sec {
+            self.load_imem(segment, true)?;
+        }
+        self.load_dmem(&image.dmem)
     }
 
     /// Wait until the falcon CPU is halted.
@@ -804,15 +700,6 @@ pub(crate) fn is_riscv_halted(&self) -> Result<bool> {
         self.hal.is_riscv_halted(self)
     }
 
-    /// Load a firmware image into Falcon memory, using the preferred method for the current
-    /// chipset.
-    pub(crate) fn load<F: FalconFirmware<Target = E> + FalconDmaLoadable>(&self, fw: &F) -> Result {
-        match self.hal.load_method() {
-            LoadMethod::Dma => self.dma_load(fw),
-            LoadMethod::Pio => self.pio_load(&fw.try_as_pio_loadable()?),
-        }
-    }
-
     /// Write the application version to the OS register.
     pub(crate) fn write_os_version(&self, app_version: u32) {
         self.pfalcon
diff --git a/drivers/gpu/nova-core/firmware.rs b/drivers/gpu/nova-core/firmware.rs
index 358c9b8db0b8..97d6b1d83967 100644
--- a/drivers/gpu/nova-core/firmware.rs
+++ b/drivers/gpu/nova-core/firmware.rs
@@ -13,10 +13,7 @@
 };
 
 use crate::{
-    falcon::{
-        FalconDmaLoadTarget,
-        FalconFirmware, //
-    },
+    falcon::FalconFirmware,
     gpu,
     gsp::boot_firmware_files,
     num::IntoSafeCast, //
@@ -148,10 +145,6 @@ fn size(&self) -> usize {
         const HDR_SIZE_MASK: u32 = 0xffff0000;
         ((hdr & HDR_SIZE_MASK) >> HDR_SIZE_SHIFT).into_safe_cast()
     }
-
-    fn imem_sec_load_params(&self) -> FalconDmaLoadTarget;
-    fn imem_ns_load_params(&self) -> Option<FalconDmaLoadTarget>;
-    fn dmem_load_params(&self) -> FalconDmaLoadTarget;
 }
 
 impl FalconUCodeDescriptor for FalconUCodeDescV2 {
@@ -182,37 +175,6 @@ fn signature_count(&self) -> u8 {
     fn signature_versions(&self) -> u16 {
         0
     }
-
-    fn imem_sec_load_params(&self) -> FalconDmaLoadTarget {
-        // `imem_sec_base` is the *virtual* start address of the secure IMEM segment, so subtract
-        // `imem_virt_base` to get its physical offset.
-        let imem_sec_start = self.imem_sec_base.saturating_sub(self.imem_virt_base);
-
-        FalconDmaLoadTarget {
-            src_start: imem_sec_start,
-            dst_start: self.imem_phys_base.saturating_add(imem_sec_start),
-            len: self.imem_sec_size,
-        }
-    }
-
-    fn imem_ns_load_params(&self) -> Option<FalconDmaLoadTarget> {
-        Some(FalconDmaLoadTarget {
-            // Non-secure code always starts at offset 0.
-            src_start: 0,
-            dst_start: self.imem_phys_base,
-            // `imem_load_size` includes the size of the secure segment, so subtract it to
-            // get the correct amount of data to copy.
-            len: self.imem_load_size.saturating_sub(self.imem_sec_size),
-        })
-    }
-
-    fn dmem_load_params(&self) -> FalconDmaLoadTarget {
-        FalconDmaLoadTarget {
-            src_start: self.dmem_offset,
-            dst_start: self.dmem_phys_base,
-            len: self.dmem_load_size,
-        }
-    }
 }
 
 impl FalconUCodeDescriptor for FalconUCodeDescV3 {
@@ -243,29 +205,6 @@ fn signature_count(&self) -> u8 {
     fn signature_versions(&self) -> u16 {
         self.signature_versions
     }
-
-    fn imem_sec_load_params(&self) -> FalconDmaLoadTarget {
-        FalconDmaLoadTarget {
-            // IMEM segment always starts at offset 0.
-            src_start: 0,
-            dst_start: self.imem_phys_base,
-            len: self.imem_load_size,
-        }
-    }
-
-    fn imem_ns_load_params(&self) -> Option<FalconDmaLoadTarget> {
-        // Not used on V3 platforms
-        None
-    }
-
-    fn dmem_load_params(&self) -> FalconDmaLoadTarget {
-        FalconDmaLoadTarget {
-            // DMEM segment starts right after the IMEM one.
-            src_start: self.imem_load_size,
-            dst_start: self.dmem_phys_base,
-            len: self.dmem_load_size,
-        }
-    }
 }
 
 /// Trait implemented by types defining the signed state of a firmware.
@@ -328,6 +267,17 @@ fn no_patch_signature(self) -> FirmwareObject<F, Signed> {
     }
 }
 
+impl<F: FalconFirmware> FirmwareObject<F, Signed> {
+    /// Returns the `len` bytes of the firmware that start at offset `start`, or
+    /// `EINVAL` if they are not all within the firmware.
+    fn bytes(&self, start: u32, len: u32) -> Result<&[u8]> {
+        let start: usize = start.into_safe_cast();
+        let len: usize = len.into_safe_cast();
+
+        self.0.get(start..start + len).ok_or(EINVAL)
+    }
+}
+
 pub(crate) struct ModInfoBuilder<const N: usize>(firmware::ModInfoBuilder<N>);
 
 impl<const N: usize> ModInfoBuilder<N> {
diff --git a/drivers/gpu/nova-core/firmware/booter.rs b/drivers/gpu/nova-core/firmware/booter.rs
index 7a0163a00285..159d647e4293 100644
--- a/drivers/gpu/nova-core/firmware/booter.rs
+++ b/drivers/gpu/nova-core/firmware/booter.rs
@@ -18,9 +18,11 @@
         sec2::Sec2,
         Falcon,
         FalconBromParams,
-        FalconDmaLoadTarget,
-        FalconDmaLoadable,
-        FalconFirmware, //
+        FalconDmemSegment,
+        FalconFirmware,
+        FalconImage,
+        FalconImemSegment,
+        FalconSegmentSource, //
     },
     firmware::{
         tlv::{
@@ -48,15 +50,21 @@ fn as_ref(&self) -> &[u8] {
 
 impl<'a> FirmwareSignature<BooterFirmware> for BooterSignature<'a> {}
 
+/// Offset and size in bytes of a section of the Booter image.
+struct BooterSection {
+    offset: u32,
+    size: u32,
+}
+
 /// The `Booter` loader firmware, responsible for loading the GSP.
 pub(crate) struct BooterFirmware {
-    // Load parameters for Secure `IMEM` falcon memory.
-    imem_sec_load_target: FalconDmaLoadTarget,
-    // Load parameters for Non-Secure `IMEM` falcon memory,
+    // Section of the image to load into secure `IMEM` falcon memory.
+    imem_sec: BooterSection,
+    // Section of the image to load into non-secure `IMEM` falcon memory,
     // used only on Turing and GA100
-    imem_ns_load_target: Option<FalconDmaLoadTarget>,
-    // Load parameters for `DMEM` falcon memory.
-    dmem_load_target: FalconDmaLoadTarget,
+    imem_ns: Option<BooterSection>,
+    // Section of the image to load into `DMEM` falcon memory.
+    dmem: BooterSection,
     // BROM falcon parameters.
     brom_params: FalconBromParams,
     // Device-mapped firmware image.
@@ -148,30 +156,20 @@ pub(crate) fn new(
         // GA102+.  The extraction of the IMEM sections differs between the two
         // versions.  Unfortunately, the file names are the same, and the headers
         // don't indicate the versions.  The only way to differentiate is by the Chipset.
-        let (imem_sec_dst_start, imem_ns_load_target) = if chipset <= Chipset::GA100 {
-            (
-                app0_code_offset,
-                Some(FalconDmaLoadTarget {
-                    src_start: os_code_offset,
-                    dst_start: os_code_offset,
-                    len: os_code_size,
-                }),
-            )
-        } else {
-            (0, None)
-        };
+        let imem_ns = (chipset <= Chipset::GA100).then_some(BooterSection {
+            offset: os_code_offset,
+            size: os_code_size,
+        });
 
         Ok(Self {
-            imem_sec_load_target: FalconDmaLoadTarget {
-                src_start: app0_code_offset,
-                dst_start: imem_sec_dst_start,
-                len: app0_code_size,
+            imem_sec: BooterSection {
+                offset: app0_code_offset,
+                size: app0_code_size,
             },
-            imem_ns_load_target,
-            dmem_load_target: FalconDmaLoadTarget {
-                src_start: os_data_offset,
-                dst_start: 0,
-                len: os_data_size,
+            imem_ns,
+            dmem: BooterSection {
+                offset: os_data_offset,
+                size: os_data_size,
             },
             brom_params,
             ucode: ucode_signed,
@@ -207,36 +205,50 @@ pub(crate) fn run<T>(
     }
 }
 
-impl FalconDmaLoadable for BooterFirmware {
-    fn as_slice(&self) -> &[u8] {
-        self.ucode.0.as_slice()
-    }
-
-    fn imem_sec_load_params(&self) -> FalconDmaLoadTarget {
-        self.imem_sec_load_target.clone()
-    }
-
-    fn imem_ns_load_params(&self) -> Option<FalconDmaLoadTarget> {
-        self.imem_ns_load_target.clone()
-    }
-
-    fn dmem_load_params(&self) -> FalconDmaLoadTarget {
-        self.dmem_load_target.clone()
-    }
-}
-
 impl FalconFirmware for BooterFirmware {
     type Target = Sec2;
 
+    fn image(&self) -> Result<FalconImage<'_>> {
+        // Booter code runs at the virtual address equal to its offset in the
+        // image.
+        let imem = |section: &BooterSection, dst_start| {
+            Ok::<_, Error>(FalconImemSegment {
+                source: FalconSegmentSource::Sysmem(
+                    self.ucode.bytes(section.offset, section.size)?,
+                ),
+                dst_start,
+                va: section.offset,
+            })
+        };
+
+        // With the non-secure code, both code sections are loaded at their
+        // offsets in the image. Without it, the secure code is loaded at the
+        // start of `IMEM`.
+        let (imem_ns, imem_sec_dst_start) = match &self.imem_ns {
+            Some(ns) => (Some(imem(ns, ns.offset)?), self.imem_sec.offset),
+            None => (None, 0),
+        };
+
+        Ok(FalconImage {
+            imem_ns,
+            imem_sec: Some(imem(&self.imem_sec, imem_sec_dst_start)?),
+            dmem: FalconDmemSegment {
+                source: FalconSegmentSource::Sysmem(
+                    self.ucode.bytes(self.dmem.offset, self.dmem.size)?,
+                ),
+                dst_start: 0,
+                va: None,
+            },
+        })
+    }
+
     fn brom_params(&self) -> FalconBromParams {
         self.brom_params.clone()
     }
 
     fn boot_addr(&self) -> u32 {
-        if let Some(ns_target) = &self.imem_ns_load_target {
-            ns_target.dst_start
-        } else {
-            self.imem_sec_load_target.src_start
-        }
+        // Execution starts in the non-secure code if it is loaded, else in the
+        // secure code.
+        self.imem_ns.as_ref().unwrap_or(&self.imem_sec).offset
     }
 }
diff --git a/drivers/gpu/nova-core/firmware/fwsec.rs b/drivers/gpu/nova-core/firmware/fwsec.rs
index 45b088f30b76..143f79a559ee 100644
--- a/drivers/gpu/nova-core/firmware/fwsec.rs
+++ b/drivers/gpu/nova-core/firmware/fwsec.rs
@@ -31,9 +31,11 @@
         gsp::Gsp,
         Falcon,
         FalconBromParams,
-        FalconDmaLoadTarget,
-        FalconDmaLoadable,
-        FalconFirmware, //
+        FalconDmemSegment,
+        FalconFirmware,
+        FalconImage,
+        FalconImemSegment,
+        FalconSegmentSource, //
     },
     firmware::{
         FalconUCodeDesc,
@@ -180,27 +182,35 @@ pub(crate) struct FwsecFirmware {
     ucode: FirmwareObject<Self, Signed>,
 }
 
-impl FalconDmaLoadable for FwsecFirmware {
-    fn as_slice(&self) -> &[u8] {
-        self.ucode.0.as_slice()
-    }
-
-    fn imem_sec_load_params(&self) -> FalconDmaLoadTarget {
-        self.desc.imem_sec_load_params()
-    }
-
-    fn imem_ns_load_params(&self) -> Option<FalconDmaLoadTarget> {
-        self.desc.imem_ns_load_params()
-    }
-
-    fn dmem_load_params(&self) -> FalconDmaLoadTarget {
-        self.desc.dmem_load_params()
-    }
-}
-
 impl FalconFirmware for FwsecFirmware {
     type Target = Gsp;
 
+    fn image(&self) -> Result<FalconImage<'_>> {
+        let desc = match &self.desc {
+            // V2 FWSEC only boots through the generic bootloader.
+            FalconUCodeDesc::V2(_) => return Err(EINVAL),
+            FalconUCodeDesc::V3(desc) => desc,
+        };
+
+        Ok(FalconImage {
+            imem_ns: None,
+            imem_sec: Some(FalconImemSegment {
+                // IMEM segment always starts at offset 0.
+                source: FalconSegmentSource::Sysmem(self.ucode.bytes(0, desc.imem_load_size)?),
+                dst_start: desc.imem_phys_base,
+                va: self.boot_addr(),
+            }),
+            dmem: FalconDmemSegment {
+                // DMEM segment starts right after the IMEM one.
+                source: FalconSegmentSource::Sysmem(
+                    self.ucode.bytes(desc.imem_load_size, desc.dmem_load_size)?,
+                ),
+                dst_start: desc.dmem_phys_base,
+                va: None,
+            },
+        })
+    }
+
     fn brom_params(&self) -> FalconBromParams {
         FalconBromParams {
             pkc_data_offset: self.desc.pkc_data_offset(),
diff --git a/drivers/gpu/nova-core/firmware/gen_bootloader.rs b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
index 5dea98220e9d..1095b8acfa78 100644
--- a/drivers/gpu/nova-core/firmware/gen_bootloader.rs
+++ b/drivers/gpu/nova-core/firmware/gen_bootloader.rs
@@ -22,12 +22,13 @@
         gsp::Gsp,
         Falcon,
         FalconBromParams,
+        FalconDmemSegment,
         FalconFbifMemType,
         FalconFbifTarget,
         FalconFirmware,
-        FalconPioDmemLoadTarget,
-        FalconPioImemLoadTarget,
-        FalconPioLoadable, //
+        FalconImage,
+        FalconImemSegment,
+        FalconSegmentSource, //
     },
     firmware::{
         tlv::{
@@ -176,17 +177,6 @@ fn boot_addr(&self) -> u32 {
         u32::from(self.start_tag) << 8
     }
 
-    /// Returns the PIO parameters that place this bootloader in non-secure IMEM, at byte offset
-    /// `dst_start`.
-    fn imem_load_params(&self, dst_start: Bounded<u32, 24>) -> FalconPioImemLoadTarget<'_> {
-        FalconPioImemLoadTarget {
-            data: self.ucode.as_ref(),
-            dst_start,
-            secure: false,
-            start_tag: self.start_tag,
-        }
-    }
-
     /// Runs the bootloader on `falcon` to load and start the image that `dmem_desc` names.
     ///
     /// The bootloader and the descriptor are loaded by PIO, the bootloader in the last blocks of
@@ -231,15 +221,15 @@ pub(crate) fn run(
                     dmem_desc,
                 };
 
-                falcon.pio_load(&fw)?;
+                falcon.load(&fw)?;
                 falcon.boot(&fw, Some(mbox0), None)
             },
         )
     }
 }
 
-/// The generic bootloader together with the descriptor that it reads from DMEM offset 0, as one
-/// firmware that [`Falcon::pio_load`] accepts.
+/// The generic bootloader together with the descriptor that it reads from DMEM
+/// offset 0, as one [`FalconFirmware`].
 struct GenericBootloaderLoad<'a> {
     bootloader: &'a GenericBootloader,
     /// Byte offset in IMEM at which the bootloader's code is loaded.
@@ -250,6 +240,22 @@ struct GenericBootloaderLoad<'a> {
 impl FalconFirmware for GenericBootloaderLoad<'_> {
     type Target = Gsp;
 
+    fn image(&self) -> Result<FalconImage<'_>> {
+        Ok(FalconImage {
+            imem_ns: Some(FalconImemSegment {
+                source: FalconSegmentSource::Sysmem(self.bootloader.ucode.as_ref()),
+                dst_start: self.imem_dst_start.get(),
+                va: self.bootloader.boot_addr(),
+            }),
+            imem_sec: None,
+            dmem: FalconDmemSegment {
+                source: FalconSegmentSource::Sysmem(self.dmem_desc.as_bytes()),
+                dst_start: 0,
+                va: None,
+            },
+        })
+    }
+
     fn brom_params(&self) -> FalconBromParams {
         // The bootloader is unsigned, and the falcon HALs of the chipsets that load it this way
         // write no BROM registers, so these values never reach hardware.
@@ -264,20 +270,3 @@ fn boot_addr(&self) -> u32 {
         self.bootloader.boot_addr()
     }
 }
-
-impl FalconPioLoadable for GenericBootloaderLoad<'_> {
-    fn imem_sec_load_params(&self) -> Option<FalconPioImemLoadTarget<'_>> {
-        None
-    }
-
-    fn imem_ns_load_params(&self) -> Option<FalconPioImemLoadTarget<'_>> {
-        Some(self.bootloader.imem_load_params(self.imem_dst_start))
-    }
-
-    fn dmem_load_params(&self) -> FalconPioDmemLoadTarget<'_> {
-        FalconPioDmemLoadTarget {
-            data: self.dmem_desc.as_bytes(),
-            dst_start: 0,
-        }
-    }
-}

-- 
2.56.1

