Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA86A606A32C
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L5bKdWd8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1865210F37A;
	Wed, 16 Dec 2026 02:29:21 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012018.outbound.protection.outlook.com [52.101.53.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92FEF10F543
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:29:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E3WUv2TNh8ZMoPgImnjPFa+rcrj7+7xab8gXUKlP1QcAy5q2dKm5U1uTdp84uKLMJzyDgnqILM3vmO5Zc3VOw7ttxE0/JN2F1bSPNuEDjTwNus3TsOKyG7c/1Y+OjSlz6PcROeE9CJHiuqF4tI6xugk+9gk12DxY3jjDbOHrY6NqyujHRk7225WIK/crncy2wWvim+aEqWJeq1c1BvRAPIqEIxpd561XxeUriBXwy0iHnQxaAICAGNIgV0aJNbLybQdy8ueozG7k97TzUCJy3SV6eZxmk+w8F2vDXfUtBTCOBwQYN3E04w2hoIt4Nd+WbZ7AsfvWlcb3AIaF9Kkwbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vbZ3UUZdsEQKM3T7qJYki4bd3zGVoZvXhEnEUnNd2LE=;
 b=RnhGhpSJIHO2ZFQjOH9eRHPGKQIjEZtaAqycijEa22ZVx+Gl4p8fRR2Rgo/z4ngqkpEMMCo0AgtJUGmJzmp/tGJ51S45M/aLa/9Or9skauuW5HtL/EXUULy1gMhcec3/EoFeZIJ0T8BsCkcB2YQWXoxPCgnEXEq6LiVDDqj6+d14Jj3IeSBGor/EoHAiGKjcXbkw2KV+JgiVfaT9o5KPwa0C1insXCPb2FakHeP4hco/Cx0wBuqm3s1sx09fp/pZK71/5ouPZEWIvAnIUgoyxWBEdPSEzGgkx6fg0ZIBNrAB+993ORW7g3yt/U5sAdC+lqf7TmlLGOLtuvToF6lvRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vbZ3UUZdsEQKM3T7qJYki4bd3zGVoZvXhEnEUnNd2LE=;
 b=L5bKdWd8gfr6OvN5s/czqB+Y5BRw0ld1pg9YHz7QQqHffF8XDRBDYrlYcoFkXO0JUmPBYoN8BWwEVw+aW5w6ODcgGUisAGHXZzwdkiHCrtxo8V2qLoMrQqtYB1qdqnQMQqxtIJptWqLC7KVflZpiNoarUEENnNTewOMkTP2DmqjQiohZcqHNiXHktMiGHJsdiFuB5fR+f5h8kCFB4kyp0clHnjmBkxEnOpuUv3FH8bPBhtNof65YoLc4vhYawb+lioMx81RHPRbTCvXK6XNpfJ8EXHdO8l01wS5NcQDRqrLXEEHStc3UMbEhcf5dJgpKeVMIwagmVa8P0De9mSKZdQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS0PR12MB8069.namprd12.prod.outlook.com (2603:10b6:8:f0::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 02:28:55 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:28:54 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Wed, 16 Dec 2026 11:28:39 +0900
Subject: [PATCH v3 04/18] gpu: nova-core: gsp: add the GSP_INIT command and
 its reply
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-r000-switch-v3-4-613f7bf5ec08@nvidia.com>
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
X-ClientProxiedBy: TYCPR01CA0134.jpnprd01.prod.outlook.com
 (2603:1096:400:26d::13) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS0PR12MB8069:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f7fa1ca-e03b-4a66-9968-08df5b1c544c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|1800799024|376014|7416014|56012099006|11063799006|6133799003|3023799007|13003099007|921020|22082099003|18002099003|261028144727099003|261026140227099003|261022113327099003|261022075727099003|261026121527099003|261021121427099003|261021123027099003|261021135927099003|261102123227099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: dOh0yQMAE+efZW1H9Ag3mUUTd7+pVVxqxR+8EH5HAHccuoQtmFJpnpYcPl34w2dFOEWyg1T1mRQTNenDwifsBQCwa8dnCUZ4HjrEKfDCbzuED4hp5UtZ7TwcZrLNXZiGUAwbL39Z2x7f680+QOvC6r5qP6bw/jzRxScNqioHxk6cn1MC+SiNSyoKtSwRAWRWdwYCyxe8CCLuk/dxVDDJHTv6ogu7c+cjd5y9rZ4xfENNMwNmVREZgBM0jHdfMVA/486MJK6IrW2vsruyjCq1erb+1s5dqCVzgBBhJdu74ucEntfkVTo0fCUMqBnQ7U5NoF2d2L1NU7ba6kqeOW9IaMU8x3yiS7C1ILaANOUou5wAd70UQrf6APaoG2r3QA0lk5Dvnx4q/drWPi8XxApVCDSnRyuEYv4C3JEsvwvSz0FW8S31+yGyCthkwH5O5wgeYagwGbHdEtaA3x9eSthxrR+4Tzg0kM59RHueKvqRvLji2LHwQV2E3TSITIFQmSIGqz0QKIIRqCtVluve1jidNyGlyzrXG66SIyLgyLh/umUAHYBnI0CstNUvglct3D7E99NHnlizuec4PEbizwSdKktNwwanD7B/sYLZAxcol6Xl+LZoXtil7ARHdVO34HfGz/+7y7riVCs9svrLjeKKZ/UzuopFhC4iaTG1dioPe+KmRIQ6FZgeqWt4nxmm2lKBKM6zMnF5bRVo4lTCcfBDhQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(7416014)(56012099006)(11063799006)(6133799003)(3023799007)(13003099007)(921020)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261022113327099003)(261022075727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261021135927099003)(261102123227099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NFR5cnptcFBablhpeDh2NmZ6Q3JjK01rSkFPVHhUcDNkZmF5T3dZQ2hkbG5a?=
 =?utf-8?B?ODZKM3dpVThtbFlBT0o2MUJUQk5wTDBSNjdOYlZ6Q0xJZmFXWmI3K0hCMEhi?=
 =?utf-8?B?QlhIbVVwVzZaZDNFTVRqbDlFZHVCSkNEY21ucjNteGQ0Z1BDMWhTQmEvT3NX?=
 =?utf-8?B?MmdNdVRZdVJESzhPRnRvUFlydnRoQklWV1Q0SUxyOUF0dzJWOFhScnFxYkdu?=
 =?utf-8?B?YzM5NWRSMlIxVUJaWG80OUlNWEpBM0phVnNhODgxaURNekVWZkxIMjAzQWdE?=
 =?utf-8?B?S29EMnBITVVJK3drN09xT3JseXFtZ1RaaE5tTHNIRm1xTWUvbUtxQXpRUDBo?=
 =?utf-8?B?bzdUOGw0bEE2a0JrUFhEcWpQWDNER1BWNjVrQ3BYM2xxWVN4Zjg4TXczeGNX?=
 =?utf-8?B?b3FmeVZXVzlIOWROTjE4c1A4M1BweVZoYjFqWTVsZmlPYmJrajdsdGlTd0Vr?=
 =?utf-8?B?NUJHbVRLQ0UrL2NOYmRqNEoyaUlya2I0emZjTTByRWFBVmQ2NXkxZEJLVVZx?=
 =?utf-8?B?YUZyY3J3cTh1cHFLTWUwM1hHZXJJbitBTytwUkVDcC8rSThjWGdVS1hTOVIz?=
 =?utf-8?B?SWtxTzBWVVp0WDhEZ3dhRzQ2M3RRQTZ0K2NWcnBmM2J1RlZuYzc2T2Vva2J0?=
 =?utf-8?B?NjFoOWtlcjE1OTRtSEdmZVlLMi9oNm43Y21NVmNWWjhYNnpXQjF5N2VJQXh0?=
 =?utf-8?B?elB0Y2JqNnBMc2VicGM3YjMrRnZHQlh5RWpGNDdMTVZ0cXNUSkhyVTJubUkr?=
 =?utf-8?B?RHBBcENhMjkvRzVHR3VTNXhNWUN5eFpPQ3Y5Z1JBWkNYcGd2NUdvRU56b3pZ?=
 =?utf-8?B?ZGJ1SzFpQkdYWWhvNUh1dFFwczdEWnJIR2lpWDVWenE1M3ZtcG5XSWlYZCs2?=
 =?utf-8?B?bkl6SDkyRFVwSlVROFFHUzQwVENKeG8zM21RTVhOOGdLbTVDdXMvWE1PTUxr?=
 =?utf-8?B?djg0WkNpVVVZNjBOaHVaOTI3WUdZbTYrZHEwcGx4M2l6c29sZ2FPT2MrbGdt?=
 =?utf-8?B?NGhaNjdvZGlCVS8xRk9WMTVIek5jeXJTVHk1S0I0RUxJdlowbTUrckhpaldM?=
 =?utf-8?B?Y2dyVUk0bWh3ODFXeGxHWHArNFNEMlNZZU1ILy9vYjdIWk9YdkR6NXVNanFT?=
 =?utf-8?B?cHRmbS9KazQ4UXZMOFVnSUN1SFN0MzZpLzFlayszV1UrSkppcUpEZytvOUYr?=
 =?utf-8?B?R2YxdkczWkVscFdZMnY5dndKalFPVmYwZHpvZzRyY1JiOXFOR2F1OGNweXAy?=
 =?utf-8?B?SnhrKzgvMjhxZHJhbnB5dm1UVjZ4N1R2dUN4aHV6Wnh6dnlsZ2ordCs3NTBX?=
 =?utf-8?B?UkpVUGpCby9wd05pSURmQmZsb1hkOSs5OW9LRTRSQkhHeXRNNnRHTHBWNDkv?=
 =?utf-8?B?L0EwRXk2NW9FQXNDSC9zWVovU2ZXZTIvTW5PQllqcHQzaW1DNGdxUytJZHE0?=
 =?utf-8?B?cUswQzFHbGxYZW5nbnYxN0MyTDdJcnFaek1QUWkrZDFoQ29ZZ1pRaDJqSXpL?=
 =?utf-8?B?REZ2Nm5xZEg3VGJJcWhkWno0bllGVitFM1I4ajFvUzVOQkREbktWd00zeW9R?=
 =?utf-8?B?KzdidXk4TitzZXg4MExLRDJXc2dwdTZUS2F6ZlJwYlF4akRwVGM1Q3JzMFl5?=
 =?utf-8?B?WXVaQ3VHaWF6SmU4WU1yZWdEZWRBZ1lqYmZHeDJoOGVvTzJIczFzWEpIUnYv?=
 =?utf-8?B?Ym43UDlVdzkrRkdPYjIvak03NnJyenhwUHF3TkNBeUU2aWE4dEN1SjBzYWFs?=
 =?utf-8?B?QktDV2U4VCtXcXZ4RXdReFpVMk5FdFV3YVFPbXdkZHJqbGMwUzVjY3V3NTRD?=
 =?utf-8?B?UHhUVkRld3E5UENFZTdaQ0xXV0daY1g4RVM4USsyLytUamNCMmtja0hMdkNW?=
 =?utf-8?B?TEI1RlBKbVFLTTdlWFJDd3NNS1VOaDM3WXFZWkhvTGU3b3R0aFpOcGd5UnZv?=
 =?utf-8?B?dWhUUnB6T0pUM01VUi84VWFrRzdoa1pXaHRNNXF2QTh3Qk82ZmQ5bEZxbTEy?=
 =?utf-8?B?c3NBdnh2THNYdVRYbVFvZXA0bUhNT2VOWS9UdVprdVREZDZ6ZlA5VFBEM3Jo?=
 =?utf-8?B?WUpTWjNJdmxOcXpydVF0ZndjZjVZT2xMV3E1TDV4NE0xM1c1TmRhRDBhRmkw?=
 =?utf-8?B?R3huVXRJWCtsa01PemptMGxtU1lzWEpkM08rMUcyamlQYk0rY3hDRmxKWXAy?=
 =?utf-8?B?VkhSOTM5SEVpejA5OTF4NjZGWE5aL3pHdjVHdmdWWTAyd3NYUFlDZWl2bWxx?=
 =?utf-8?B?NmNtRDRZMGJNWGJjZlN6ZTV0ME1YWnp6d0d2UTlpUWJYZFh2dFdNaVUrcUVG?=
 =?utf-8?B?WDkxYWJXR0dQZStWUWVabkxETUVraGZwNWNYUlA4WGFrazU4MzFOendOSzd3?=
 =?utf-8?Q?jBMzeafEykP+eQyvgly3pmQBpGtaX0JBtRCEtdSMDu8m2?=
X-MS-Exchange-AntiSpam-MessageData-1: yWV5xMKHqDyTwQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f7fa1ca-e03b-4a66-9968-08df5b1c544c
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:28:54.2448 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: t3B8/XoGVFMKZ+hFjmVvjIm2VytEJV1i8UrlD78uDN0pXWpZBxeGlmJgyOktzff3il2HyZ05Pt0g2ArwYeoXuw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8069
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
X-Spam-Status: No, score=-25.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: John Hubbard <jhubbard@nvidia.com>

The r000 boot protocol replaces the system-info, registry and
static-info RPC commands with one GMC command, GSP_INIT, whose payload
is an NVKV stream of key-value pairs. GSP-RM answers it once it has
finished starting, with the static GPU configuration.

Nova-core has the NVKV codec and the GSP_INIT schemas. It has no code
that fills the request schema in from the PCI device, and no code that
decodes the reply into the static configuration type that the boot
sequence returns.

Add the GSP_INIT command, whose variable payload is the encoded request,
and decode its reply into the static configuration type, so that the
rest of the driver reads the same configuration whichever firmware
reported it.

The request carries the registry keys that the r570 registry command
sends, and it reports the architecture that the kernel is built for.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
[acourbot: declare `REGISTRY_ENTRIES` as const `Key`s.]
[acourbot: avoid double-copy in `read`.]
[acourbot: use `CStr` in `RegKey::new`.]
[acourbot: return fixed-size arrays from `GspInitResponse`.]
Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/cmdq/gmc.rs     |   7 +-
 drivers/gpu/nova-core/gsp/commands.rs     |   3 +
 drivers/gpu/nova-core/gsp/commands/gmc.rs | 132 ++++++++++++++++++
 drivers/gpu/nova-core/gsp/fw/commands.rs  | 222 ++++++++++++++++++++++++++++--
 drivers/gpu/nova-core/sbuffer.rs          |   2 -
 5 files changed, 349 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
index 8de8e93ddd7f..fe02773b1cd6 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
@@ -29,13 +29,18 @@
         fw::{
             GmcApiHeader,
             GmcCommandId,
-            GspMsgElement, //
+            GspMsgElement,
+            GSP_MSG_QUEUE_ELEMENT_SIZE_MAX, //
         },
         GSP_PAGE_SIZE,
     },
     sbuffer::SBufferIter,
 };
 
+/// Maximum size in bytes of a GMC message payload.
+pub(crate) const GMC_MAX_PAYLOAD_SIZE: usize =
+    GSP_MSG_QUEUE_ELEMENT_SIZE_MAX - size_of::<GspMsgElement>() - size_of::<GmcApiHeader>();
+
 /// Trait implemented by types representing a GMC command to send to the GSP.
 ///
 /// The main purpose of this trait is to provide [`Cmdq`] with the information it needs to send
diff --git a/drivers/gpu/nova-core/gsp/commands.rs b/drivers/gpu/nova-core/gsp/commands.rs
index 91f63f704e55..b48cf30978cf 100644
--- a/drivers/gpu/nova-core/gsp/commands.rs
+++ b/drivers/gpu/nova-core/gsp/commands.rs
@@ -1,6 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0
 // SPDX-FileCopyrightText: Copyright (c) 2025-2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
 
+// The r570 firmware does not use GMC.
+#[expect(dead_code)]
+pub(crate) mod gmc;
 pub(crate) mod rpc;
 
 use core::{
diff --git a/drivers/gpu/nova-core/gsp/commands/gmc.rs b/drivers/gpu/nova-core/gsp/commands/gmc.rs
new file mode 100644
index 000000000000..b0058398b3d0
--- /dev/null
+++ b/drivers/gpu/nova-core/gsp/commands/gmc.rs
@@ -0,0 +1,132 @@
+// SPDX-License-Identifier: GPL-2.0
+// SPDX-FileCopyrightText: Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES. All rights reserved.
+
+//! GMC (GPU Management Controller) API commands.
+
+use core::convert::Infallible;
+
+use kernel::{
+    device,
+    pci,
+    prelude::*,
+    time::Delta, //
+};
+
+use crate::{
+    gpu::Chipset,
+    gsp::{
+        cmdq::gmc::{
+            CommandToGsp,
+            MessageFromGsp,
+            GMC_MAX_PAYLOAD_SIZE, //
+        },
+        commands::GspStaticInfo,
+        fw::{
+            commands::{
+                GspInitRequest,
+                GspInitResponseSchema, //
+            },
+            GmcCommandId, //
+        },
+        nvkv::{
+            Decoder,
+            Encodable,
+            Encoder,
+            Schema,
+            UnknownKeyPolicy, //
+        },
+    },
+    sbuffer::SBufferIter,
+};
+
+/// The `GSP_INIT` command, which carries the system information and registry keys to GSP-RM.
+///
+/// GSP-RM answers it with the static GPU configuration once it has finished starting.
+pub(crate) struct GspInit {
+    /// The NVKV-encoded request.
+    payload: KVVec<u64>,
+}
+
+impl GspInit {
+    /// Builds the request for `pdev`.
+    ///
+    /// # Errors
+    ///
+    /// - `ENOMEM` if the request or the encoder buffer cannot be allocated.
+    pub(crate) fn new(
+        pdev: &pci::Device<device::Bound>,
+        chipset: Chipset,
+        sys_timer_offset_ns: u64,
+    ) -> Result<Self> {
+        let mut encoder = Encoder::new();
+        GspInitRequest::new(pdev, chipset, sys_timer_offset_ns)?.encode(&mut encoder)?;
+
+        Ok(Self {
+            payload: encoder.finish(),
+        })
+    }
+
+    /// Returns the request as the bytes that the GSP reads.
+    fn payload_bytes(&self) -> &[u8] {
+        self.payload.as_bytes()
+    }
+}
+
+impl CommandToGsp for GspInit {
+    const COMMAND: GmcCommandId = GmcCommandId::GspInit;
+    /// Largest reply that the driver accepts, in bytes.
+    const MAX_REPLY_SIZE: u32 = cv!(GMC_MAX_PAYLOAD_SIZE);
+    /// `GspInit` can take longer than 5 seconds to complete on some SKUs.
+    const COMPLETION_TIMEOUT: Delta = Delta::from_secs(15);
+    type Command = ();
+    type Reply = GspStaticInfo;
+    type InitError = Infallible;
+
+    fn init(&self) -> impl Init<Self::Command, Self::InitError> {
+        pin_init::init_zeroed()
+    }
+
+    fn variable_payload_len(&self) -> usize {
+        self.payload_bytes().len()
+    }
+
+    fn init_variable_payload(
+        &self,
+        dst: &mut SBufferIter<core::array::IntoIter<&mut [u8], 2>>,
+    ) -> Result {
+        dst.write_all(self.payload_bytes())
+    }
+}
+
+impl MessageFromGsp for GspStaticInfo {
+    type InitError = Error;
+
+    /// Decodes the `GSP_INIT` reply, an NVKV stream, into the static configuration.
+    ///
+    /// # Errors
+    ///
+    /// - `EINVAL` if the payload is not a whole number of NVKV words, if the stream is malformed
+    ///   or omits a required key, or if GSP-RM reported no framebuffer region.
+    /// - `ENOMEM` if the words or the decoded regions cannot be allocated.
+    fn read(payload: &mut SBufferIter<core::array::IntoIter<&[u8], 2>>) -> Result<Self> {
+        let words = payload.flush_into_kvvec::<u64>(GFP_KERNEL)?;
+
+        let decoder = Decoder::new(&words, UnknownKeyPolicy::Ignore);
+        let mut schema = KBox::init(GspInitResponseSchema::init(), GFP_KERNEL)?;
+        let reply = KBox::try_init(decoder.decode(&mut *schema)?, GFP_KERNEL)?;
+
+        let mut usable_fb_regions = KVec::new();
+        for region in reply.usable_fb_regions() {
+            usable_fb_regions.push(region, GFP_KERNEL)?;
+        }
+
+        Ok(GspStaticInfo {
+            gpu_name: reply.gpu_name(),
+            gpu_short_name: reply.gpu_short_name(),
+            gpu_gid: reply.gpu_gid(),
+            bar1_pde_base: reply.bar1_pde_base(),
+            usable_fb_regions,
+            total_fb_end: reply.total_fb_end().ok_or(EINVAL)?,
+        })
+    }
+}
diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index af1a03a893ab..2f922aad8426 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -8,6 +8,7 @@
     bitfield,
     device,
     num::casts::IntoSafeCast,
+    page,
     pci,
     prelude::*,
     transmute::{
@@ -334,6 +335,25 @@ fn from(value: HostArch) -> Self {
     }
 }
 
+impl HostArch {
+    /// Returns the variant that names the architecture for which this kernel is built.
+    fn host() -> Self {
+        if cfg!(target_arch = "x86_64") {
+            Self::X86_64
+        } else if cfg!(target_arch = "aarch64") {
+            Self::Aarch64
+        } else if cfg!(all(target_arch = "powerpc64", target_endian = "little")) {
+            Self::Ppc64le
+        } else if cfg!(target_arch = "arm") {
+            Self::Arm
+        } else if cfg!(target_arch = "riscv64") {
+            Self::Riscv64
+        } else {
+            Self::None
+        }
+    }
+}
+
 nvkv_encode! {
     /// A GSP registry entry.
     struct RegKey {
@@ -342,6 +362,18 @@ struct RegKey {
     }
 }
 
+impl RegKey {
+    /// Creates a registry entry.
+    ///
+    /// GSP-RM counts the NUL terminator in the encoded name length.
+    const fn new(key_name: &'static CStr, key_value: u32) -> Self {
+        Self {
+            key_name: Key::new(key_name.to_bytes_with_nul()),
+            key_value: Key::new(key_value),
+        }
+    }
+}
+
 impl Encodable for KVVec<RegKey> {
     fn encode(&self, encoder: &mut Encoder) -> Result {
         for regkey in self {
@@ -363,19 +395,49 @@ struct VfInfo {
     }
 }
 
+bitfield! {
+    /// Packed PCI device and vendor IDs as GSP-RM reads them.
+    struct PciId(u32) {
+        /// PCI device ID (or subsystem device ID).
+        31:16 device;
+        /// PCI vendor ID (or subsystem vendor ID).
+        15:0 vendor;
+    }
+}
+
+impl PciId {
+    /// Returns the packed PCI device and vendor IDs of `dev`.
+    fn device_id(dev: &pci::Device<device::Bound>) -> Self {
+        Self::zeroed()
+            .with_device(dev.device_id())
+            .with_vendor(dev.vendor_id().as_raw())
+    }
+
+    /// Returns the packed PCI subsystem device and vendor IDs of `dev`.
+    fn sub_device_id(dev: &pci::Device<device::Bound>) -> Self {
+        Self::zeroed()
+            .with_device(dev.subsystem_device_id())
+            .with_vendor(dev.subsystem_vendor_id())
+    }
+}
+
 nvkv_encode! {
     /// Payload of the `GSP_INIT` command.
-    // TODO: expect() doesn't work here before rustc 1.97.0
-    // https://github.com/rust-lang/rust/pull/154377
-    #[allow(dead_code)]
-    struct GspInitRequest {
-        pci_device_id: Key<u32, 0x0001>,
-        pci_sub_device_id: Key<u32, 0x0002>,
+    pub(crate) struct GspInitRequest {
+        pci_device_id: Key<PciId, 0x0001, u32>,
+        pci_sub_device_id: Key<PciId, 0x0002, u32>,
         pci_revision_id: Key<u32, 0x0003>,
         pci_config_mirror_base: Key<u32, 0x0010>,
         pci_config_mirror_size: Key<u32, 0x0011>,
         host_arch: Key<HostArch, 0x0070, u32>,
+        host_os_type: Key<u32, 0x0071>,
+        host_page_size: Key<u32, 0x0078>,
+        gpu_phys_addr: Key<u64, 0x1010>,
+        gpu_phys_fb_addr: Key<u64, 0x1011>,
+        gpu_phys_inst_addr: Key<u64, 0x1012>,
         bus_device_func: Key<u64, 0x1020>,
+        max_user_va: Key<u64, 0x1032>,
+        sys_timer_offset_ns: Key<u64, 0x1040>,
         regkeys: KVVec<RegKey>,
         vf_info: Option<VfInfo>,
     }
@@ -409,15 +471,76 @@ fn new(dev: &pci::Device<device::Bound>) -> Self {
     }
 }
 
+/// Registry entries that the driver sends to GSP-RM on every boot.
+const REGISTRY_ENTRIES: [RegKey; 3] = [
+    // Enables PCI secondary bus reset.
+    RegKey::new(c"RMSecBusResetEnable", 1),
+    // Makes GSP-RM preserve PCI configuration registers across any PCI reset.
+    RegKey::new(c"RMForcePcieConfigSave", 1),
+    // Lets GSP-RM boot when the PCI device id is absent from its product name database.
+    RegKey::new(c"RMDevidCheckIgnore", 1),
+];
+
+impl GspInitRequest {
+    /// Host OS type value identifying Unix/Linux systems.
+    const HOST_OS_TYPE_UNIX: u32 = 1;
+
+    /// Creates the request for `dev`.
+    ///
+    /// The registry keys are [`REGISTRY_ENTRIES`].
+    ///
+    /// # Errors
+    ///
+    /// - `ENOMEM` if the registry list cannot be allocated.
+    /// - `EINVAL` if a PCI BAR resource cannot be queried.
+    pub(crate) fn new(
+        dev: &pci::Device<device::Bound>,
+        chipset: Chipset,
+        sys_timer_offset_ns: u64,
+    ) -> Result<Self> {
+        let mut regkeys = KVVec::new();
+        for entry in REGISTRY_ENTRIES {
+            regkeys.push(entry, GFP_KERNEL)?;
+        }
+
+        let (pci_mirror_base, pci_mirror_size) = chipset
+            .pci_config_mirror_range()
+            .map_or((0, 0), |range| (range.start, range.end - range.start));
+
+        Ok(Self {
+            pci_device_id: PciId::device_id(dev).into(),
+            pci_sub_device_id: PciId::sub_device_id(dev).into(),
+            pci_revision_id: u32::from(dev.revision_id()).into(),
+            pci_config_mirror_base: pci_mirror_base.into(),
+            pci_config_mirror_size: pci_mirror_size.into(),
+            host_arch: HostArch::host().into(),
+            host_os_type: Self::HOST_OS_TYPE_UNIX.into(),
+            host_page_size: cv!(page::PAGE_SIZE => u32).into(),
+            gpu_phys_addr: dev
+                .resource_start(GpuBar::Bar0.resource_index(dev)?)?
+                .into(),
+            gpu_phys_fb_addr: dev
+                .resource_start(GpuBar::Bar1.resource_index(dev)?)?
+                .into(),
+            gpu_phys_inst_addr: dev
+                .resource_start(GpuBar::Bar2.resource_index(dev)?)?
+                .into(),
+            bus_device_func: u64::from(DomainBusDevice::new(dev)).into(),
+            // TODO: use `TASK_SIZE_MAX` on x64, `TASK_SIZE_64` on ARM.
+            max_user_va: ((1u64 << 47) - 4096).into(),
+            sys_timer_offset_ns: sys_timer_offset_ns.into(),
+            regkeys,
+            vf_info: None,
+        })
+    }
+}
+
 // Decode:
 
 // Should decode with UnknownKeyPolicy::Ignore.
 nvkv_decode! {
     /// Schema for the `GSP_INIT` response.
-    // TODO: expect() doesn't work here before rustc 1.97.0
-    // https://github.com/rust-lang/rust/pull/154377
-    #[allow(dead_code)]
-    struct GspInitResponseSchema => GspInitResponse {
+    pub(crate) struct GspInitResponseSchema => GspInitResponse {
         gpu_name: TruncatingArray<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }, 0x2000>,
         gpu_short_name: TruncatingArray<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }, 0x2001>,
         gpu_gid: TruncatingArray<u8, { GspStaticInfo::GID_LEN }, 0x2002>,
@@ -428,10 +551,7 @@ struct GspInitResponseSchema => GspInitResponse {
 }
 
 /// Payload of the `GSP_INIT` response.
-// TODO: expect() doesn't work here before rustc 1.97.0
-// https://github.com/rust-lang/rust/pull/154377
-#[allow(dead_code)]
-struct GspInitResponse {
+pub(crate) struct GspInitResponse {
     gpu_name: ArrayVec<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }>,
     gpu_short_name: ArrayVec<u8, { GspStaticInfo::MAX_GPU_NAME_LEN }>,
     gpu_gid: ArrayVec<u8, { GspStaticInfo::GID_LEN }>,
@@ -440,6 +560,80 @@ struct GspInitResponse {
     vmmu_segment_size: u64,
 }
 
+/// Copies `src` to the start of a zero-initialized array.
+fn zero_padded_array<const N: usize>(src: &ArrayVec<u8, N>) -> [u8; N] {
+    let mut dst = [0u8; N];
+    // PANIC: `src.len()` never exceeds `N` per the invariant of `ArrayVec`.
+    dst[..src.len()].copy_from_slice(src);
+    dst
+}
+
+impl GspInitResponse {
+    /// Tag of a general-purpose region. Any other tag marks a region that GSP-RM reserves for the
+    /// use that the tag names.
+    const FB_REGION_TAG_NONE: u32 = 0;
+
+    /// Returns the GPU name, zero-padded to [`GspStaticInfo::MAX_GPU_NAME_LEN`] bytes.
+    pub(crate) fn gpu_name(&self) -> [u8; GspStaticInfo::MAX_GPU_NAME_LEN] {
+        let mut name = zero_padded_array(&self.gpu_name);
+        // Guarantee NUL termination.
+        name[GspStaticInfo::MAX_GPU_NAME_LEN - 1] = 0;
+
+        name
+    }
+
+    /// Returns the short GPU name, zero-padded to [`GspStaticInfo::MAX_GPU_NAME_LEN`] bytes.
+    pub(crate) fn gpu_short_name(&self) -> [u8; GspStaticInfo::MAX_GPU_NAME_LEN] {
+        let mut name = zero_padded_array(&self.gpu_short_name);
+        // Guarantee NUL termination.
+        name[GspStaticInfo::MAX_GPU_NAME_LEN - 1] = 0;
+
+        name
+    }
+
+    /// Returns the SHA-1 based GPU identifier (GID), zero-padded to [`GspStaticInfo::GID_LEN`]
+    /// bytes.
+    pub(crate) fn gpu_gid(&self) -> [u8; GspStaticInfo::GID_LEN] {
+        zero_padded_array(&self.gpu_gid)
+    }
+
+    /// Returns an iterator over the FB regions from which the driver may allocate: the
+    /// general-purpose regions that are not protected and that support both compression and
+    /// isochronous access.
+    pub(crate) fn usable_fb_regions(&self) -> impl Iterator<Item = Range<u64>> + '_ {
+        self.fb_regions.iter().filter_map(|region| {
+            if region.limit >= region.base
+                && region.tag == Self::FB_REGION_TAG_NONE
+                && !region.flags.protected()
+                && region.flags.support_compressed()
+                && region.flags.support_iso()
+            {
+                region.limit.checked_add(1).map(|end| region.base..end)
+            } else {
+                None
+            }
+        })
+    }
+
+    /// Returns the exclusive end of the FB physical address space, which spans every region
+    /// including the ones that [`Self::usable_fb_regions`] leaves out.
+    ///
+    /// Returns `None` if no region that GSP-RM reported has a limit at or above its base.
+    pub(crate) fn total_fb_end(&self) -> Option<u64> {
+        self.fb_regions
+            .iter()
+            .filter(|region| region.limit >= region.base)
+            .map(|region| region.limit)
+            .max()?
+            .checked_add(1)
+    }
+
+    /// Returns the BAR1 page directory entry base address.
+    pub(crate) fn bar1_pde_base(&self) -> u64 {
+        self.bar1_pde_base
+    }
+}
+
 nvkv_decode! {
     /// Schema for one FB region of the `GSP_INIT` response.
     struct FbRegionSchema => FbRegion {
diff --git a/drivers/gpu/nova-core/sbuffer.rs b/drivers/gpu/nova-core/sbuffer.rs
index 438b0015691e..3cc77d114a18 100644
--- a/drivers/gpu/nova-core/sbuffer.rs
+++ b/drivers/gpu/nova-core/sbuffer.rs
@@ -183,7 +183,6 @@ impl<'a, I> SBufferIter<I>
     I: Iterator<Item = &'a [u8]> + Clone,
 {
     /// Returns the number of remaining bytes in this buffer.
-    #[allow(dead_code)]
     pub(crate) fn len(&self) -> usize {
         self.cur_slice.map_or(0, <[u8]>::len) + self.slices.clone().map(<[u8]>::len).sum::<usize>()
     }
@@ -196,7 +195,6 @@ pub(crate) fn len(&self) -> usize {
     ///
     /// - `EINVAL` if the remaining byte length is not a multiple of `size_of::<T>()`.
     /// - `ENOMEM` if the [`KVVec`] cannot be allocated.
-    #[expect(dead_code)]
     pub(crate) fn flush_into_kvvec<T>(&mut self, flags: kernel::alloc::Flags) -> Result<KVVec<T>>
     where
         T: Zeroable + FromBytes + IntoBytes,

-- 
2.56.1

