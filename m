Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC76F606A6B4
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PPJnFYNg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E56C3112E00;
	Thu, 17 Dec 2026 08:35:29 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010061.outbound.protection.outlook.com [52.101.56.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC3FB112DED
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:35:10 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=la4yB93TzqdEIoUXYwcvMZ1FPde5fIDExKalilPUB0K38DWLB/FWQlDzqIagKwxoGMPp3qrluRj6DA6R5JzTbl0D4YbEWOJYyO35SfzFGDssUX4C6bR8fK85BTMVIIGxGMFURjkz09anTq58RFcy7WocApc14PFmNdUevTfF+fMGmi9o1ezIasVFCXaeAsd1m9crWh0XuoDSUchQdUCatqJZ2UbFpjcpQzTj8FoAGYvAHz9b27HYNbo3/PdsCdLYJ8vtufc8kNtUBb72XyGXGxUcTfwfg4Cnz7V7am4sSKMoJzHFWWwY5G29MHwPLJMvoRyxyl5MtlYemHUzitYGhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Pr/KmZ+9taIDCk2CG6aNlziqFwxq0zgwgYD//Vcc6to=;
 b=XCYMhM60h46oe9Va0Glp3feK4HnnWAfLqD5YH0am4m1WY+4M4gYH0WaR5SLxUgSsGuEmTfBk59yEvnP2nP5YeMHipISYIaExNxRF9CHVkC8Zb9LIH4dmSbULeaeFwddw2GylwNQpZyqWudIe+/IhfEbwSoqQKQAGFxkQVOjz+m2t281TwI56RSHAWLmVHbqtdPEQTf9FlVtG2jFnNy+wzX9RnNufgNXCST9l+f3uZE4ZZTyzTlEdRIhlTeEYXk5xOu5wjcp21poL1UQEzc+NYlmdWFuLMpqy76go90O3zSWC1wYRpFZW3zTqQTLbfYOizeWeXCTXthWqXfoH7qDjIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Pr/KmZ+9taIDCk2CG6aNlziqFwxq0zgwgYD//Vcc6to=;
 b=PPJnFYNgycKrySsRcGeGLasloz/2s9UMJWlg1roGl6HEguMnhRRMjCwvl3IywOxn8k/HG1zCH2l+vmq+ZjH1jg9UMUoq8X0Gh94fOQmQ1nSRptGsHVGNvuOGkafREHuHChKRMNcmtMfANNiUpdg4mcK95CjeQhFUc5vmvl7MWAPvdvYQx4x7y+IOL/EYJ67ECKWdUavsQIymBuREVxWGmblY51B9gODHk3htMQDXihrKmh47U+OvK+D9tc7TyVBiCLtRFhV+6/f+XYcWLBbMrKkCcvj804FkHIixqYSF3OOH5+axGO4DPLaZu4DwdpQwzFnr6Ps70KOQTcZN5c7e3Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by SA1PR12MB7247.namprd12.prod.outlook.com (2603:10b6:806:2bb::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 08:35:04 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:35:04 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 17 Dec 2026 17:34:35 +0900
Subject: [PATCH v4 09/18] gpu: nova-core: firmware: add the ucodes firmware
 loader
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-r000-switch-v4-9-5bdb5cfe3d4a@nvidia.com>
References: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
In-Reply-To: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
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
X-ClientProxiedBy: TYZPR03CA0008.apcprd03.prod.outlook.com
 (2603:1096:405:1d1::20) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|SA1PR12MB7247:EE_
X-MS-Office365-Filtering-Correlation-Id: dd78d1a2-6336-4c22-5d48-08df5c18a5fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|10070799003|1800799024|376014|23010399003|366016|56012099006|11063799006|261009223027099003|6133799003|921020|22082099003|18002099003|261102123227099003|261022075727099003|261022113327099003|261022115727099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: G5Xr2uLQ3tadpJlxDdxDo2EpmJDMHTjS2UCHv8j9mN/xEnJ0LciPDGfTmYA/DbWB5LXMToKT/qClDG6uTPrX82N56ME+8rpJ70ctwwt4cZg+hp+IUgLkYtKH0i96Vlv4sq6EA+q1/KogKz4K9PAuELbsiqldFD7iJ3vcryZB/ezChD453c8E5Gc0wmqO3ddZnkoCJuYq1KiRBrpEE74MOG18v32ULtm0lPNFQ8w28ZCeBxM7xJGHNa8tmQD/ihN7IqIlqyspryrhdUc+4gREP6Lxg4T2AnibOq+mYO0WeLAtEz2KI8qgDMNZeRPoGYPTaxdvaB/kry604XEC9yaeV/100NTT3fmrNgZ+AesYwlAw2oGfgpinVNDfv0LZLlRJgFliNIvD+rhE1bI5IhaVu8JYtfwNukNKRVvvYGSE8CDRlcbBNpHqFon0Qz+cXUF/jiXoKy9dkXspnPt/emhETEEbY/e8ABWnWcIznK9s6vP3WFRpbkpYkaXgkfGhDKkHAqvXYaJrz/vKWBC0y5JXE8sEGnlOHs4Qzs/0GukXTJy/Vyo8vcnYgB8czQezNt4k1R9yE7+hcsYo6+HpPO3/BXmLc+g1jbVgFpJCqLIbhulaYZNK+m69KhgdSH9kayVNFgippVPcw0+vd5H6oDlsz69giopVfP0lDCqyqxJOci9tM0fUBSvyYy6NXdwBuAcKMMrZbTK4S/vkFUY6xmiFLQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(10070799003)(1800799024)(376014)(23010399003)(366016)(56012099006)(11063799006)(261009223027099003)(6133799003)(921020)(22082099003)(18002099003)(261102123227099003)(261022075727099003)(261022113327099003)(261022115727099003)(261026121527099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZXJ0dFY3bERuUHlTSWIwaVFadWRhYVcvSzNQSnd3cTRVRE1sQ3FpNExtdkp1?=
 =?utf-8?B?SjVNWE45L2o3WUhrR3dKOVlRMHF5T2JIbGoxL2tDRnZiNE5GVnRQYWNCdHFS?=
 =?utf-8?B?b0g4SzNiTG82Nnlzanc2UitJbzU1eDNxQUQxV2ZqNUtCZTNTNS9iNWhJd3c2?=
 =?utf-8?B?bGNscVpLNWN3Ulg2UWdxeVZxbHlIVzcvR2pIbzJsRDcrVDFRdVJFa1ZTQ1p1?=
 =?utf-8?B?OEpiWUQwbDFJb1J1TnUyZ2JteDRzcS93ZXJSWEJYenF4QzcvRHRnWnFVV2Yv?=
 =?utf-8?B?NDMrNTJITndhMk9jWUZSZmlhVU9TZXg1Z1h2U0ppVjZEeU44OS9ZeDNxKzVX?=
 =?utf-8?B?alc5R2h6V0dXWEJkdFNyNmR1WFFhejJhNlJQQis4WjFkMWlNeldXZVhENytM?=
 =?utf-8?B?cFloWFluZVFlUmpwRlh3MWR5bURtYVBsWUR5UUFIaVZpMkI1V0hTZy9hUjNz?=
 =?utf-8?B?MXlxYVZMUnVGSGVDdnVzam15UmxsWjV2KzRtdEtrR25hSXdzcytHVloxTjhF?=
 =?utf-8?B?QzlIQVpZa1daRkJqU0tBaFBTcUc5SWtmcGl0Y0I2K3NhdkNlOGtobzYyS2Ju?=
 =?utf-8?B?UkN2eEVaNDJkSjdUSHZDRndhd2ptS2RUamt0OUlNVUg4Z0VZckFielpaZzFL?=
 =?utf-8?B?bU9UeXBERk5vQmo5eXZwRHhHWTJqa3ZVTUd6MU00dmNuay9KVVpZSEMrY053?=
 =?utf-8?B?bTFsL0xzWFlMUm9mdEZKNjRvbFl0OHpTTFRlU0N4bnVPa3Jic3Y0a2NGKzJn?=
 =?utf-8?B?WEh0T1lEK0FmaWJYa3pPT2Yyb2FUTlh1R1ZXQUNaNzBoeCsyNUpxR3VCcVlN?=
 =?utf-8?B?ZzVYM3plZHdqaGJQVzFwVnVwMXY4UEFhTVRKNlFsRk1acUhXMmVmYmh3WElO?=
 =?utf-8?B?Tm9lRUF1OXl1OGpEbjVmM01VK1l5YzdzMUJFdld3d0xhTXdLSHVHM1o5aGdQ?=
 =?utf-8?B?Uk1aVUtLdXhiUFNQbXJPOFNFSVRoNXkrNU43MjV0Q2xwVVdQdm5BVTVlMFg2?=
 =?utf-8?B?Y2M1S1pKYS92MzhMOWJzekpIWXBzbWlKbDVjNisyL214T1F2TEh2MnhTdWNN?=
 =?utf-8?B?L1RzdG8zYlZWZ3JxSGU0ekZQQ09TUHpEUitkczUwS3NEYzVnQjMvcEZtRVg4?=
 =?utf-8?B?ajlpd2FPNW5LZXRMMmsyaHpjZms2MDRhWjBLbG1vdStlNVY3MDIzTFR5akEw?=
 =?utf-8?B?NGhhanhpYm0yRnNMZmtnWjVDTHNxeG01aElBYWZwYVRCYlAzZUZXbEtnRTZN?=
 =?utf-8?B?WHFPZTdvYlI4eWl0Z1A4Y0hZSlhSVGJCcndRTjZuc2plb3dEd2JFQ0szeG9n?=
 =?utf-8?B?Z0NSVERQM3NBNUNvZWpuQm5jRU5xMkRId24zQUJ3QnNDdThMMGtSR0I4dGJS?=
 =?utf-8?B?dFczdW40OHFNRUU3d2Q5NDIySUtCSXVLTlBMZ25KRm51VjlId1VHeUdIMDlk?=
 =?utf-8?B?NnJwN2o0N1R1SDRudFdycnpnaVcxMWN2dUF2Rk16M0E3cFhxOVNmb1kzTnc5?=
 =?utf-8?B?MGsvS2UrMjZFaitXOFhlYVFXVTMvT0FFZFF1VU9QNmtxVmxFa2RYL1ppWExX?=
 =?utf-8?B?ejBWL1lnenExY3puZmJMeFVkTUN1aXg4TjNOUjVjNnk2bUxreGh3VzNVY0ZH?=
 =?utf-8?B?V2k0LzJoMDY1cENTbFpHRC9rbm1QMmI1UVZBUUdFV01jNGxkUU1mS3p5MDla?=
 =?utf-8?B?NUR1WW12T3dWM2hNMzBpT3pIc2pnWW9QbTZ6RW1aNUtyWXhFTTZ6VXBiQzBY?=
 =?utf-8?B?Y3FyM3pIRzRVSDdMeWJyUHNuU0lqbzRuVTI5SEw4TzF6ZDBaaUNxV1Zpc0tz?=
 =?utf-8?B?eml4OVFGYW81VjZONWh0eWZnMXkweFV2MFByQUJLcUx3QXJuZzRSZmlUL3Vq?=
 =?utf-8?B?YkdnU01ML25reWk4VXVENWRMNnZiQm8wSVk0WWhyUit0RGNQNTdVUnlrUkxW?=
 =?utf-8?B?MzlZMWtrVlhXMENKU3NEajB3RDNuKzVsZ2dVTkdxS1FERE5CbnFSQTFZUGl6?=
 =?utf-8?B?SzNKQXVLUFVQS1RpRGF6TSs5RTNTUXZ4bUxHNVNsdkxNWTFMZno2b29JdFJO?=
 =?utf-8?B?WjVaMnR6ZjY3Wkh6bzVLRGcxSEVRUUNFaktOek9oOVM3NjFVYzVvRmRsRHhK?=
 =?utf-8?B?VTdDL1RlQ1NJQnBQZlBsVzVmRmVzYWtlYnZ5UjJkTlY1b1JQM2t2Rno1dGdW?=
 =?utf-8?B?RVNqVnBoT1AwVE1VVlVaWVdoRWFpaUNoelFCd1dCaHRJT3NYU1k4UDB4NURJ?=
 =?utf-8?B?VE9hd2ZhUjBYZC9jQk9QQ3k3S08vaWtLZXVDT0o2ckQrSnNILzNvVHdwdk5u?=
 =?utf-8?B?NHdJZThiU3RwbHlHOUlDUjhDdTlJTzJubFFUZVJjL1dFYmRCN0xUSndlNkti?=
 =?utf-8?Q?HvS3qHJHrmq5sShTsmn8dMwexD/9un0VCBNx8iHT2rWyv?=
X-MS-Exchange-AntiSpam-MessageData-1: qsfeTbi68WRVHA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd78d1a2-6336-4c22-5d48-08df5c18a5fd
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:35:04.5902 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Qs1jrS3WO1ipLY9q3VDEYeC/iy03LuP9OVH6FifPM0AQSwkzs3YWpob2vjDERNpj9GtVbWKjXImU/D6t3KlibQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7247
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: John Hubbard <jhubbard@nvidia.com>

The r000 GSP firmware includes a ucodes image, microcode that GSP-RM
loads at init time from a buffer that the driver maps for it. The image
is described by a TLV whose FILE tag names a separate file and whose
SIZE tag gives that file's length, which is the convention that the GSP
firmware image already uses.

Add the ucodes loader on top of the TLV parser. The loader maps the
image through a radix3 page table, as the GSP firmware image is mapped,
and the image is required on every chipset that nova-core supports.

This is part of the r000 support, and dead code until the switch.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Timur Tabi <ttabi@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/firmware.rs        |  1 +
 drivers/gpu/nova-core/firmware/ucodes.rs | 66 ++++++++++++++++++++++++++++++++
 2 files changed, 67 insertions(+)

diff --git a/drivers/gpu/nova-core/firmware.rs b/drivers/gpu/nova-core/firmware.rs
index a67c1b5b6459..9b32fecec8ca 100644
--- a/drivers/gpu/nova-core/firmware.rs
+++ b/drivers/gpu/nova-core/firmware.rs
@@ -27,6 +27,7 @@
 pub(crate) mod radix3;
 pub(crate) mod riscv;
 pub(crate) mod tlv;
+pub(crate) mod ucodes;
 
 /// Structure used to describe some firmwares, notably FWSEC-FRTS.
 #[repr(C)]
diff --git a/drivers/gpu/nova-core/firmware/ucodes.rs b/drivers/gpu/nova-core/firmware/ucodes.rs
new file mode 100644
index 000000000000..95e1c20b5c13
--- /dev/null
+++ b/drivers/gpu/nova-core/firmware/ucodes.rs
@@ -0,0 +1,66 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! Loading of the ucodes image, the bindata blob of microcode that GSP-RM loads during
+//! initialization.
+
+use kernel::{
+    device,
+    dma::DmaAddress,
+    prelude::*, //
+};
+
+use crate::{
+    firmware::{
+        radix3::Radix3,
+        tlv::{
+            request_tlv,
+            Tlv, //
+        },
+    },
+    gpu::Chipset,
+};
+
+/// The ucodes image, mapped for GSP-RM through a radix3 page table.
+pub(crate) struct UcodesImage<'a> {
+    /// The image and the page table that maps it.
+    radix3: Pin<KBox<Radix3<'a>>>,
+}
+
+#[expect(dead_code)]
+impl<'a> UcodesImage<'a> {
+    /// Loads the ucodes image named in the `ucodes` metadata file, and maps it for `dev`.
+    ///
+    /// # Errors
+    ///
+    /// - `ENOENT` if the metadata file is not installed.
+    /// - `EINVAL` if the metadata is malformed.
+    /// - `ENOMEM` if the page table cannot be allocated.
+    ///
+    /// Errors from [`Tlv::load_file`] are propagated as-is.
+    pub(crate) fn new(dev: &'a device::Device<device::Bound>, chipset: Chipset) -> Result<Self> {
+        let firmware = request_tlv(dev, chipset, "ucodes")?;
+        let tlv = Tlv::new(firmware.data())?;
+        let image = tlv.load_file(dev, chipset)?;
+
+        dev_dbg!(
+            dev,
+            "loaded ucodes firmware v{}\n",
+            tlv.get_string(b"VERS")?
+        );
+
+        Ok(Self {
+            radix3: KBox::pin_init(Radix3::new(dev, image), GFP_KERNEL)?,
+        })
+    }
+
+    /// Returns the DMA address of the level 0 page of the page table that maps the image.
+    pub(crate) fn radix3_dma_address(&self) -> DmaAddress {
+        self.radix3.dma_address()
+    }
+
+    /// Returns the size of the image in bytes.
+    pub(crate) fn size(&self) -> usize {
+        self.radix3.size()
+    }
+}

-- 
2.56.1

