Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27716606A32A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KF14uOxf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 745F810F05E;
	Mon, 30 Nov 2026 13:59:44 +0000 (UTC)
Received: from MW6PR02CU001.outbound.protection.outlook.com
 (mail-westus2azon11012068.outbound.protection.outlook.com [52.101.48.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E44F310F095
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:59:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gUednseoHG2xzZjqWyztIQKiU20KI1U2Ygwzu1nU19DWPU6xbkGVcgQKt6QVQ1V4dQ1m9ZnNSTAuX2q4KhzzWXJ4d+v/GS0BqlW/AvSPCdBFzVgGknVfyoTWvme3r1zUSR/YmwBUY4XwYm/IzcwEJP9bYL5PtbydDs3ig9XdpjcQ0u3AgXppKxmQO4LvH8jleaMWUCAtQOuBoaigxmtdqaAqVsf0SUL4tlYhFVKE/M8CHpgnqhTxx+nqgF2X27vG1kzXexHYLtziw1687dpEw4jyIjAWKOVd9FjzP7vXTN6h2QwS0Yqm3gVm2YRpu7tzJcaf36DcMOjQqinTrd3mTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qW0FO3ejFHmDpvuBpVBy8gDci3hhP1XO7d8C9kI+TTE=;
 b=HkGzQUpzC7cIyehuKPUwcwT9RJR2CZnhKefbnbJQi7qzKEWhTANccd6RhvriBQ/TmfiT2M52t5iWH5cUxeDFzLXv80zryoQ7CFRAB/FqKMbF1rqSI2g8RxgPrgOLJtdYcUgtSpe96p+fRj1m2Y4uDWJBnZbfYbbexm5NugowKdm1lLrDK/vW2aqwFYgwLe7/6lFwtW1pPy2JeA4G7Z3GpAk9gMp6XdJoxF+sXPlQ3x4Yjf/mWzsDirm4ev7oysToIGn+LyvuenLdKvC77S4slFD0bz4VHsjcgbplmaCBdt7tThhRiTzKvmEpZThgQAfe8YjH+ju8jl/xcR6IqKPccQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qW0FO3ejFHmDpvuBpVBy8gDci3hhP1XO7d8C9kI+TTE=;
 b=KF14uOxfHKSa4gdVMivEAejYbfsJXRuaYICUVIiF2wTOeXS8EWofCVB8UU+buw17ZCZA9dir6zJd5nBqGY1WLl6qRYJoT3xRP74IMntqrZnRH0BgNwqP0Hzu7XDfCxF9WWuwvlFBpcUzRd0MxLyxuamia/vDPyHZgaUMmxlUoxN8dRfxtPq9hMkexhkAX4hogbHGvJZK8WbfRiVoAeDsRdx85aNXMEQ06zojW5MbWg3iOhVDRDWwUzhND4ySyWy4sGv4pzZWF/VfWN/u9z8KqIx03MDW7QujF5bEDUAKw97aIBKQr69NF4iR2blmdCcjgQegKOkhY9b3yq7/d8S5Hg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by PH8PR12MB6939.namprd12.prod.outlook.com (2603:10b6:510:1be::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 13:59:30 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 13:59:30 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 22:59:19 +0900
Subject: [PATCH v2 2/3] rust: pci: return a bitfield type for dev_id
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-gsp-dbd-v2-2-63473d4c2bce@nvidia.com>
References: <20261130-nova-gsp-dbd-v2-0-63473d4c2bce@nvidia.com>
In-Reply-To: <20261130-nova-gsp-dbd-v2-0-63473d4c2bce@nvidia.com>
To: Yury Norov <yury.norov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Alistair Popple <apopple@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-pci@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TY4PR01CA0055.jpnprd01.prod.outlook.com
 (2603:1096:405:372::11) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|PH8PR12MB6939:EE_
X-MS-Office365-Filtering-Correlation-Id: 90c558b9-84cf-46e9-994f-08df4eea27a9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|7416014|376014|10070799003|23010399003|1800799024|921020|10067099003|56012099006|260925021311599003|260925022911599003|260925021911599003|11063799006|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261022075727099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: mrBy7wokjTXNIkTRdl1ZQa86leddTdY8WgYau/9+RjKsKw0SbZAVEUefOBhAgBV3ngAZ3T2+S+oKKJtqsZXECFWLgWNVuoFp8Fwx/rqstCILdJbye71qbN/JMI2hvwg9UGVEDTwthNslDcjbwXBftbzo4u7TX93zPCLHRkjYnLPFHDtfSuDu3dNMdmiOqnQq3qXHwpuK+F6jw+T1m4wTMNy4qFZTGPBnOOw0hnYyHPsV3BvzlR8PlPuSRyeHkYPLsbtxNwLSvHEr+UxdZRRnu27p6eszJEqx/mgCT7PghK3qp40vs7J1v7uiGl+WoOwZOE7VRF8hCC7ZrzmynnCgKFy87uh5xiupZaGY+edQRKeSfcU2IF0lz6jI4egou96Wu7k99s6gW0/9cRp7YqK2+TvFXvkBXWwuqnce0JNf+nH9yTh42y9xSAAQf0qBYLUzf/wCXr3pl0dpp1yxKphyIAGvRlVapPgJPHomlgOzHX2LPk+TL0Qu+VnqzIQaRKq+zY3zCCYxSwoUgGdI197531Vx+xgOSr/zgIfY6QK8+u7ZKYTZSCjxwdj436V+2fQ5Vtzvksz5TL9wTEuuQU8B6zELPuZtSQj+dr45Ns2oPa3Uyv2cvTvhRPsVnSgAykZt6gDO32rYSFuxnR3JdH35xY09gxy3FJf8ByL6Wk/w2isYGQTR3kXiJGxknf3xGp7iiCH/R6kDhWogrbMnvfQNgQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(7416014)(376014)(10070799003)(23010399003)(1800799024)(921020)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(11063799006)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022075727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QndvZ1ZFNnd2NU5nQWlpZWtoWWVGak50VkN4UW5PaUxTMUxoOS9WamdReEFp?=
 =?utf-8?B?Tm44clB1V0toT0NDekVYMURSVUppeGVYYXI0NXhPc1lpbklXTFI5elIxeVE0?=
 =?utf-8?B?cEdWekJhbmVodG5FVE5YSmRnZEhORTFvcHFoeVo1dWM4UVhJK0dzSlBmTXBK?=
 =?utf-8?B?bHl0elFqTDhSMUt3Y29hRi9aNWIvM3EzNG91bE1MUzd5U0FtVU1aWXNlZUZB?=
 =?utf-8?B?ck12RkZ5UzVtaDViSExGWWZnMFNnbzB0T2l6ZzBFeTVYQmk2Vm85dkN2cmdm?=
 =?utf-8?B?WTdhc1VHMHhHR3BON2w3c2p6bzl5Z1pWa0dXZTU5bTd2NG9CZWhrbUtSWm0y?=
 =?utf-8?B?SDMyd0dIOGQ2RVZzYUI5cG9RL1RvZFVTNUtHelllTElwZG9aR2xlaU1pekxu?=
 =?utf-8?B?UFV0VXZRbWhNZVlYWUNlQ0g4RTRKTlVFSFhrRG8wMWxSZHkrc1RPR3JiSStp?=
 =?utf-8?B?M2pXZW9mMFI4SDQ5a2drb1dMOUNYR1M3OS9KRTFubkxmSmRzMDRHVkFLN1FI?=
 =?utf-8?B?R0c4ZFlCR2tQMUpvVS9IOVpXWVA3YnozUTQ0QTR3clVKYnhQQURVQU1jMy9L?=
 =?utf-8?B?eTFDMVdjR2VhNXZIcjV3cEVodjRzL1lOY1h4NitVaSsvTEhyR3FHajMyZUVJ?=
 =?utf-8?B?MVpJT1BIMDFyQW43ekhPUE9xUk9UZFdLZ1FWRXcyUFEzNlp4QXorNFRudVJt?=
 =?utf-8?B?Vlh6OGJneEhCeExOM21QcjZDY2FrR2hBNFdhNEtFWUI5VmpHWGsrNm9TeGVt?=
 =?utf-8?B?WGpxUFBCTjZ0R3FrMnZJSXMyaXpQQVdpWTdqdUdXd0Zqajc2YVQ3WVgxd0dK?=
 =?utf-8?B?ZzZIMWs1WFJlUHloKytEc1M1WnhvTVNkTyt0dHRpRXBHVkdCYXFIRERaS0R1?=
 =?utf-8?B?WjV1ekcwWTUvRkRzUkFWNFdlbkxaY0hGUzFLM3loVmZSLy9WQTVkYnFYTFU4?=
 =?utf-8?B?TVZxY002cG40eHNtSTBacG5MRVV0QzdOeGwwQkRpcmJrVENpdGFLY1FUY0la?=
 =?utf-8?B?QTgwRzNmWGgyZUxPUndWbE5YcDFiYXlJSGhZWHBHcnUvbkVvbEdYUHVPMGd5?=
 =?utf-8?B?b3diNkdLdm05MlRkMkFiVGZNREFvMk0zMXRoSjZhMWxKT3lTZ2dUY3cxbDdi?=
 =?utf-8?B?a0NkSjR2cDdURk5IcVdEK0tReHZEaHdEWGlreXJZbFBLbUQ1amNEYWh6UmJj?=
 =?utf-8?B?Z1hlNmlXMm0rRlcwdVczcERoeG1pQ3JOclBPbEpNUTA1TWprWGt6SVZkZVg0?=
 =?utf-8?B?OENiNU1iN2k2Z1M4Y2p6R3hzZ2FHUldiSkRoT1ZBeDVnZjZIZVlxU3VtdGdO?=
 =?utf-8?B?K3pUL0xhS2lUMzFJb1ZhcEZBU2NCeVF6UllSa0xndFZtMGo0cDhoMWhUNnY3?=
 =?utf-8?B?a2M2ZS9NdVRtR3dyR0xiMWF6NUxYVlorc3cyc25KTVVKV21uQzlRWmdabUdJ?=
 =?utf-8?B?aktYS2xCWFY5TFhERDNBc0I0SzdMRTNPYUtadUoyMXFYR2IrOFM5NklUTHRC?=
 =?utf-8?B?RlcwUEZEZm5uRjZlektHS3pMaXh2WVM2Z01IYkIyTWljVXBjK082ODMrUVBF?=
 =?utf-8?B?OTN5aUp5YzVTWW5tTlg5L2dyeFdvMTlHcXVOa1B3S3lWeHhiZkRpd3lHWEY1?=
 =?utf-8?B?eVI4SHZhSkwyZUxNcHNzbHFobVpJbE12V2FmWXFFMFF4cnNEK3dKOXQ1NFdS?=
 =?utf-8?B?aHYrVmtxaHZVWnU2Z202b1JZWUE0V1JXRGx6RlNtYzJKYWwrTy9COU96YTRv?=
 =?utf-8?B?NzB1dXhJbmVSN0F4TzdQLytZdkVrRmZjV2ZEWFZCVGlRSE1vZGxmK1o2SHlD?=
 =?utf-8?B?L2ZoZnlRNUpmL3RWbk50ZXNSbDJVaFMwekhnVnFNZGhNcW1pQmxHUG9rTjJy?=
 =?utf-8?B?WHZSVndxeVFWelhLWVlVSFJTV3NpTFliNjdRUkpONG9HdUF6bFpBME9mUUpK?=
 =?utf-8?B?NDVCWElodEdScnRUN0tIeXljcEN0emErRFpPcCtkS093SGp4akRvSGtkNnc0?=
 =?utf-8?B?TlZBOEVLQW9kajBTdHVNdTZ4OGtVU2NEMEJ4M2I3bkFVeFhDSWFEUnRBY2sr?=
 =?utf-8?B?ZGZuRHBhV0V1TnoveEdqVHpCVFJkNW1SYmdKOG8wSmlITnVtQ1JuRU9HbTNt?=
 =?utf-8?B?TUJTeEZaVWdVUEsrK0srdXl0djQ5STJqWUs1N2lXeEdqUkV4ZUZsSzBiQnBl?=
 =?utf-8?B?K01RckZrZWN0S20vQWhLMloyelhKVmdzN1cvN3J0WHduNXFLWk9QSkQrL0Z5?=
 =?utf-8?B?VGE2OFJXSTFFVmhhYnZvQlpCZE55bFVlVUdhWGc0S250Z1FmVW1rb3NKYU5J?=
 =?utf-8?B?YkdXb0hraWUvRGtwT0hMWGRQMjJRSm54MWlIZzlXaWVFTzE3c0VMVFIrWXVv?=
 =?utf-8?Q?0n9F+ZeQWftcfHVjER8YtgVBlDrrfFqL9yWIoJbtWYZt1?=
X-MS-Exchange-AntiSpam-MessageData-1: NGyUp0wAhtTmIw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 90c558b9-84cf-46e9-994f-08df4eea27a9
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:59:30.5609 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OR9dZI3/BGz2wBHm34GH5ldgcFxWgYLa2Q4mDvUUX5de4SkTxlBrbaVkh4T5216qRYrcZmBD6kPaXfXe8QV9Wg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6939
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

The return type of `dev_id` has a well-defined bit layout encoding
the bus, device and function IDs of the PCI device. Add a `Bdf` bitfield
defining that layout and make `dev_id` return it so users can benefit
from it and are not tempted to define their own BDF type.

Also update the current two users of `dev_id`.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Acked-by: Danilo Krummrich <dakr@kernel.org>
---
 drivers/gpu/nova-core/gsp/fw/commands.rs |  2 +-
 rust/kernel/pci.rs                       | 34 ++++++++++++++++++++++++++++++--
 samples/rust/rust_driver_sriov/pf.rs     |  2 +-
 3 files changed, 34 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index b4bdbddad79f..37b89e62387f 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -88,7 +88,7 @@ pub(crate) fn init<'a>(
             gpuPhysAddr: dev.resource_start(0)?,
             gpuPhysFbAddr: dev.resource_start(1)?,
             gpuPhysInstAddr: dev.resource_start(3)?,
-            nvDomainBusDeviceFunc: u64::from(dev.dev_id()),
+            nvDomainBusDeviceFunc: u64::from(dev.dev_id().into_raw()),
 
             // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems wrong because
             // TASK_SIZE is per-task. That's probably a design issue in GSP-RM though.
diff --git a/rust/kernel/pci.rs b/rust/kernel/pci.rs
index 04a6d240afb2..078da469d98a 100644
--- a/rust/kernel/pci.rs
+++ b/rust/kernel/pci.rs
@@ -6,6 +6,7 @@
 
 use crate::{
     bindings,
+    bitfield,
     container_of,
     device,
     device_id::{
@@ -17,6 +18,7 @@
         from_result,
         to_result, //
     },
+    fmt,
     io::resource,
     prelude::*,
     str::CStr,
@@ -279,6 +281,34 @@ macro_rules! module_pci_driver {
 };
 }
 
+bitfield! {
+    /// Bus-Device-Function ID of a PCI device.
+    ///
+    /// Uses the same layout as the C `PCI_DEVID` macro.
+    #[doc(alias = "PCI_DEVID")]
+    pub struct Bdf(u16) {
+        /// Bus number.
+        15:8 bus;
+        /// Device number.
+        7:3 device;
+        /// Function number.
+        2:0 function;
+    }
+}
+
+/// Formats the ID as `bus:device.function`, like the corresponding part of C's `pci_name()`.
+impl fmt::Display for Bdf {
+    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
+        write!(
+            f,
+            "{:02x}:{:02x}.{}",
+            self.bus(),
+            self.device(),
+            self.function()
+        )
+    }
+}
+
 /// Abstraction for the PCI device ID structure ([`struct pci_device_id`]).
 ///
 /// [`struct pci_device_id`]: https://docs.kernel.org/PCI/pci.html#c.pci_device_id
@@ -700,10 +730,10 @@ pub fn revision_id(&self) -> u8 {
 
     /// Returns the PCI bus device/function.
     #[inline]
-    pub fn dev_id(&self) -> u16 {
+    pub fn dev_id(&self) -> Bdf {
         // SAFETY: By its type invariant `self.as_raw` is always a valid pointer to a
         // `struct pci_dev`.
-        unsafe { bindings::pci_dev_id(self.as_raw()) }
+        Bdf::from_raw(unsafe { bindings::pci_dev_id(self.as_raw()) })
     }
 
     /// Returns the PCI subsystem vendor ID.
diff --git a/samples/rust/rust_driver_sriov/pf.rs b/samples/rust/rust_driver_sriov/pf.rs
index 8f9958683528..c367c891abf4 100644
--- a/samples/rust/rust_driver_sriov/pf.rs
+++ b/samples/rust/rust_driver_sriov/pf.rs
@@ -34,7 +34,7 @@ pub(crate) fn submit(vf: &pci::Device<Bound>) -> Result<u64> {
 
         dev_info!(
             pf.pdev,
-            "Handle PF request {} from VF devfn {:#x}.\n",
+            "Handle PF request {} from VF {}.\n",
             request,
             vf.dev_id()
         );

-- 
2.56.1

