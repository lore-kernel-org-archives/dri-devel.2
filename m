Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489F7606A681
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DIMx6LDk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6A1710F691;
	Wed, 16 Dec 2026 02:29:33 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010063.outbound.protection.outlook.com [52.101.56.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 803B510EC83
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:29:27 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eRo+isopPbEOTTh1HwfVJt+WfjKIb7d21MsPCFalprJHek8R/zdJctE0BKpJPJYO1snHqMTT58eqDZWD5KsqhvKLp7ecr6aMZlYx3NJTJIzmM/ToCNrZKW6Tt9PrnvFQt42r2dMM/IS/ZbgZVtK6Rp6NgIBWc5Vzndl94bbEC66FCdwgNNuRPN7Y6yGxogFhhcnTpOryED2Mh77+ez6K3v4R7jfMrbz/n0QxLxBE1bALryt8or2RwDKa7NuqSoREX993+1qMsuNgJV8nlUruB9KJe140FNTofHNZLoCE0wgbHxnHsui0sptrJnIS59shiyB8fvNoKj/ayuCUVvDLrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+VXQlqp4GV+Q4qhnWzkbjRZTJ4OaIrPC5eojwZ0VdFM=;
 b=ySGAccMA9W7qlNzUj6tPQbebIh0oNCEJxe6i9ovHEzILTzk5e8vTwcpFqAmKSwpxN4wGxyDNCwR0ZMSoB9pzDZruAj9ddlQpZFUX/AZpxEvc1WSEVhqqOSr7AG2aMXHKkL2W6fQVFI0+i6CiLyPEk3X4b5kayv620+rldkePHxVhXI7DIFLHtPdEdlmRAdegzZTMqOSbadpRxyumdk59r+hUBMRBSPjwaICzalHamtA2ggyfo8/x3S/ydBmKIclZG/Bts9qw0ZX4bl1qowE1Ohqv2g0WIcf8EYoJd+MNAV0c9JS5PYYbCgSXbbdCgHkOvjYMtckMkb1jC/4YlW+e2A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+VXQlqp4GV+Q4qhnWzkbjRZTJ4OaIrPC5eojwZ0VdFM=;
 b=DIMx6LDk5nGEzhGBLnQrFFP+wwYApBgufSsfsNrTIMEdWN+p7OvB9np9RE/rC8oBxfj+KD2Ya8H12k6VKYxrl54LLqmN6jxRmVik+DhkKg6ub3OJMzT7s3sIKFM9Al/nmCHHiUVciEdR6B0KtagvQNEGh/J2terYKxYbTh7/qmYhiA+pft9bV3/rZv4IH3+lSYDehM7nHJbclZeQhXo14c1XvR9qZCgQA3FPmQqtUyWYFh/JxlPjVHkCkfsDydC5BnXoLB4dqbG4u2D/+WRHgtIOZ/48Ihe3vdOpf5gjlbn2VcCJ/jjZtaSqi/VxuP8J4CW2O4F9RoxLGqjvlUEwPg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8073.namprd12.prod.outlook.com (2603:10b6:610:126::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 02:29:08 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:29:08 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Wed, 16 Dec 2026 11:28:44 +0900
Subject: [PATCH v3 09/18] gpu: nova-core: firmware: add the ucodes firmware
 loader
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-r000-switch-v3-9-613f7bf5ec08@nvidia.com>
References: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
In-Reply-To: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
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
X-ClientProxiedBy: TY4PR01CA0022.jpnprd01.prod.outlook.com
 (2603:1096:405:2bf::8) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8073:EE_
X-MS-Office365-Filtering-Correlation-Id: f38c6408-0a2b-4632-35cb-08df5b1c5ca9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|366016|23010399003|376014|7416014|56012099006|11063799006|6133799003|921020|18002099003|22082099003|261022075727099003|261022115727099003|261009223027099003|261022113327099003|261026121527099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: Fynv/QBOI3ThImzKNxiXJnr0X5BoOr0VUy9eUJJuwT7kRzEwfIwqQ1L8wiX/TgQrhCt1xo4Sir1IoHxvNCFsX+dBNTGkdAYpdoActbfLfzk4ieQI8xwYmng1J4ArHVypulY7XIGOaMFmdFUyVp5mdb+78QihsWMJB4JHYF8WP+PUJ++WMvmT0DoWbs8+dAU6AlMWv5W4Af2qjPZw/EQ0KKaPFztib9IcZ4A2ayUACeKS0prxY/+SVxJW71Iw5tdOTjIDUpSQ18L8MGgQa76Gb+NT88mW9ES0hQzviX3AZ6Pf+akIgPu/iG0zNqFGPvY1QSCuTd+WWbnXxG9H/cczqLbTjAMHLRJnE6rfW48VUoiq5ynSpAfAt8OVuWZGRm8YHW3AgzO9HJhLvAZ0Ek4rBKo4K7JdUuHZmyZOvLgor0pGu5Za9IGhDjoi5wwf57tNLuVYD/zCkyWgI8Ibuwkf4ALKnvNxbMzYsJOsC4UnYRvK+JXRG7rHbFTD/1OEAt0iX9J+OWW4idLVnpMA2GAUUK5+Gw2f6jStXtmCponsIJf77b7CovBdmnohL+mA+juiXbW6iGLOyNTPLVYxQNOIR5tqtfCMWIhPDDEcgP4ftJUh514nf++uW2zvwGwgdM7anhVvdg2MBpLNMDqKj8kXttV45xIKxmAZHhPDFaYC0und0Ku9su7EBBoKtpS0WAsTV3psGjepAoquUs0ft0RK2g==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(366016)(23010399003)(376014)(7416014)(56012099006)(11063799006)(6133799003)(921020)(18002099003)(22082099003)(261022075727099003)(261022115727099003)(261009223027099003)(261022113327099003)(261026121527099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bEZRR29UK0laSTcyUktTQVh0UWR5c0dHdXNKekRwa3FNYjFzRXZLZGFvdFpy?=
 =?utf-8?B?bWh1UHRrVWUyN05WY0xNak9VRG84Q1JDTkF5TWZuK0J3TlhBMmZvUHdEeHRV?=
 =?utf-8?B?Q3FWb1JnbENLUzBlQkxkZmJsdFQ4VlA4Z1pvM3diRzNLbnpXNFhQdVVtQytn?=
 =?utf-8?B?clNWcUt0NktQVzdEK3NlSDN0ZXVoVFBEMXgzdlpuTTBDTldOVmdPYmMyQzZG?=
 =?utf-8?B?M01jcHp6UENXQlY0VjR2ODhscTNSQjM3cVVnVkFSa0pCcTQ1MnJzd3lPM1pM?=
 =?utf-8?B?M1RIb2JUZkZhV0dpVDFRenV0aGVOZGlLVUVPWUh4STNMTGE5bE02L2RvblVj?=
 =?utf-8?B?NXdhRVdLaklYN3REYTRSdmVYQVhEeWpWRVFzQTc1TDRIWlczV0JoSlEzaVps?=
 =?utf-8?B?a2pTL2FsNDZXWXJpWnc1NzJtbzZHNG80NHBCcmZrcGRqWSt5NUtyVXlNUUEv?=
 =?utf-8?B?ZUQ0dzVINVJ4QXJZdThybnFpdWszbGxtTUQ5VC9VSVZNL1VlOUs2bTMwRTFx?=
 =?utf-8?B?anB1eFZoZUhreEpOWm9VTmVlWkhERms2Z1ZNTWExYUYrdHV0dGExWC9QWFZG?=
 =?utf-8?B?VTJXU0tGSEVYYUtTeGVXa2ovSHoyZUhhZGxYOUpCelJ2aElRWlBQZFZUQ0xU?=
 =?utf-8?B?NGFoWDQ2T2xwWWNmaU8xY1NIdDZnWCtsNFJnTC91MC8xS3AvRCtxdGJXRHRN?=
 =?utf-8?B?V2RKSzZCRlo2a3h4c2hTMFBEM01WY1d1WDRWRmdiZkZjVzBMZlJTZ3pjK0FY?=
 =?utf-8?B?aTlxc1VzU1dvV2RURTVKQlo3M1psZHU5Wm1xRXBqZ25EVTZxM2U4RTFPZjJs?=
 =?utf-8?B?Z2xIMmxUYisyODdTenc4c1hjVDc4ZFBFQm5SODhUTVVnRmFsam16SU9yZ2pJ?=
 =?utf-8?B?eWlQY25zZjcydncwUGhTejJneWxPbGc1RzJtWWZkMTUrZkRyOE1CMDBySVRn?=
 =?utf-8?B?ZHMxWXcvOFAyeTJjR1ptOXlDSHhQeFQvV09Kdk5IcUFNTithOUdTODJmQ3Nq?=
 =?utf-8?B?K3dldlk3RktxeUF4QXVvekNiR2dVRTBiZVg1M00xUWJqNUIwcjVtelFXeFhW?=
 =?utf-8?B?NkpuOTRHVXJQQlFtSWo3TlVUWGI5WmQ1M05kNWdOR3B4YmtTSWgxTlNXVFdk?=
 =?utf-8?B?d3dJcy95S21zOGFPN3FUSHM2c0ZhY1BCc3Qwc1h6VHkwRjFORGMwS0J1MDhE?=
 =?utf-8?B?RXNQbnlyZGxRQ2srMFRlMUE3QjVsZmtnOEtZcml4VlVESTU4b0haeUsyL1lS?=
 =?utf-8?B?SWE5WlJaS2NlekpkaThhZ2JzbjF5UkZGVzI5SUpGUFY0U2E5ZWNIRy9NU1Bk?=
 =?utf-8?B?R2czaEhBVHdCWk5NemhiNlhRVXd0eSt5VlEwR0gwdlREVktRd1ByOG03TnBk?=
 =?utf-8?B?RDhHTk5HL0tYNFBWMlpoNGNGd3loQzc4RWVsWUtqOGNxZTlKN3hIeENWWTV2?=
 =?utf-8?B?ajVaekI4MXdlWFdLakF6ZkV0R05vSFllUmM5QkRpUmpmRCs1TXBYMWR0a1Vk?=
 =?utf-8?B?QW9GdDBTUEFqZVlpVDRGN2g2K0VXWUVjRVJ1aGRMeFBvZFd2MVMvN3h1WjNj?=
 =?utf-8?B?U0Z1M04ybmUydDBmR1Q5T2p4VnNYeGk1djBrVEdDY0FtQU1Kb0RBUjhiYVIr?=
 =?utf-8?B?QURGUW5YWDdBbVBSQXVyVXd0SjBxc3RFVXd4eXZEYmFzTGZKOFZTUXVsU1J6?=
 =?utf-8?B?U1NleUlod3NuNWRwTDh6SXd4Z1dBRmFMNURWbUdSUXM5Zm1CTTg5SzdFVVlr?=
 =?utf-8?B?b3ZlRnVERUFHTVJkdDdzSk1xaENtTmNXSENYUi95OW5yZHJja1FSbmg1WStX?=
 =?utf-8?B?aWdPWG05L3JKcFBHS250djNsSFNUc21DcThPVXE1Z3Btd1FrMmxNMFBGQzNu?=
 =?utf-8?B?clFzcVV3ZjVubkJzTUpnbVQwUjlmTlhnRnVTRjVWNjhHVUNjQzArbEdJbU5F?=
 =?utf-8?B?ZjRuQ0N4b3BMcEN0OHFFUDA0VEMyZTBpSEhycElEdUVPZmNwREF6R21XWjRJ?=
 =?utf-8?B?dFg4RnA5Z3pTQzNNNHVDNjZpZTlvdGhwcDYreTVNQ0NWQUdMdWJDaG9NUVdK?=
 =?utf-8?B?TkQxR1owY0tvUURNM1oxSWh4czkxQnF5N2xGMGdhSTNWUTdXRE5iZnhJSjVx?=
 =?utf-8?B?cFRKWm4vQkFmNm5KWWtqY08vMzh5MmF2aldUZDFLeHFTV2cxMkhjM2lKUWFW?=
 =?utf-8?B?VzZHeEUwRHdFMm1BUDFDckxiczhmdjhNTkhxc1FHSExmQlJSTVVOSVJyTHky?=
 =?utf-8?B?QWE4K1dZZWNnYlNqSmZEQnJTdmRjNFJRMmdrbE5jeE5uUENMbGkvcWhoNHlV?=
 =?utf-8?B?TDRoWVo0dUlSQVNFM2hHMmY1MG5iQ1pxWXpvdTdqRWQ2dWVsV25aVXJVUG9o?=
 =?utf-8?Q?1Zr2UuufahYxSw1Qz5SygsEKe07WcDUFQg2JrwQFYZjr3?=
X-MS-Exchange-AntiSpam-MessageData-1: 8KrBoezMRMmhkw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f38c6408-0a2b-4632-35cb-08df5b1c5ca9
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:29:08.3130 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vzi/Aa1M+xiiQmBsftBg23RsOnO++t/G2P105tqx+dnRfmRcqcGPBcLiEqNl3S87DvwStUgzdehp4lrL6A9hSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8073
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 000000000000..153bb5172903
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
+    /// Loads the ucodes image that the `ucodes` metadata file names, and maps it for `dev`.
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

