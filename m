Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6335F606A335
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GGuKsksC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AAF1310F0B3;
	Mon, 30 Nov 2026 14:00:05 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012062.outbound.protection.outlook.com [52.101.43.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5179910F0A2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:59:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FTE6ENOFpvDrTnB3W7K5d87LcUl/AIA1dQhzNIhs8lGvo/nvVtceUKxl5ZcPF/2znDYSPxQYKxxzru+ihbSfXauYtcF7ffFcyAgmWCfYITjsVaPTfoC/jGRvSqYlbN2AxODFgXuA8VZEg5gv/ApTTuDFTlyT+u4NIrxbKcuJhM6mRE9A2mPeKpMcyn5mXB3j60qH+TP57IwxYi7Ytrt07pNYzvYPJT7zplmqqWAAU0yjsAwSL7AQelRC8+U3bj818zdnZzwxEOrvQ+zwV5rcby66p7E3gPAiGFhWvfOWWWDA7t8Yi+ue23s/gVD/47Eq63eCWWK9WCAbvCKo1O+xbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/FUy/8oKUh3PlphkIyx5YUvhM4E0UCbNMK1pbXUvQUw=;
 b=ldPCk9y49QVi1duHxZW+Ae4I/7j1NsMm/1LyHsY5ZRXw+4ZmENeux6P5gZ1wcFFoWr2Me/BRDPluokawEfdxi56aftt7zPEhTAW4mOltXXXOglwb13mIpmZ0VJ9wURaDDq8fDhIiBIAoMgR5GpkfAX8TDucr84iNQU334HICjsCY9tH1326ZzXOGpFQfwMlpjRxtzLFyJP8UI9snLxq+t6phkXpsDDtegBsOwY+RnV7bNPK0us7WbnZNfsd8bDFQ/GOMPAWoLUfuXWiShcYrVDX+BD7YXewSsYgWkVrnP9+kww3VkcpW8TnAA4tP1wqCoubTaPXSRpHaAY1aZPSt0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/FUy/8oKUh3PlphkIyx5YUvhM4E0UCbNMK1pbXUvQUw=;
 b=GGuKsksCtW7BVZQ/fD20pZR74BgNzx9vNpNomlvPh2zlPTz0/ALB51Y3bOA0af/Jxan+cI5YXbSX5nK5jDc2eXcycMXSLoPXPzEIQkYegYiPiUApd9zrM70AyXD/8PyzbE6agMbxXZt2FxRobjoQgjhlmQJQ8fSu2g6IlI7Z8xLbQ/1hgWjrlc5UvuCyJNwL+cV9YzajA9qVP9WMBy2KGfcxwsME+nDUA9R0b8F9xWJD4ifhjbqnHU7jX1qmkx6WbiDbe/xwCyRxlRyZG33bp6BLGOixeV0W6KI8J1BwhyQg8//FfjUtTthw5/iHqKICPkYISM+1yvzr9LvyaIJc1A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CHBPR12MB790180.namprd12.prod.outlook.com (2603:10b6:610:33d::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:59:27 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Mon, 30 Nov 2026
 13:59:27 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Mon, 30 Nov 2026 22:59:18 +0900
Subject: [PATCH v2 1/3] rust: bitfield: add missing doccomments for
 associated constants
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-nova-gsp-dbd-v2-1-63473d4c2bce@nvidia.com>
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
X-ClientProxiedBy: TY6P301CA0011.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:3be::15) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CHBPR12MB790180:EE_
X-MS-Office365-Filtering-Correlation-Id: 9591f280-c664-4f3c-e603-08df4eea25ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|10070799003|366016|23010399003|11063799006|6133799003|22082099003|18002099003|921020|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: fJgdflYxjhtZFnDNSNtM/0gmHJJI69Sc7rLViF0yz4Y3AxXNyQsOpwCzm3y8N9CvpGH7AGnrXR22ue7MjFSfFFMCFeysjY4d5L8ECTtSd8dfkway6oWozLSTZif9t5RRm9t9E+wjO1AzZZGYGSPsjd9Rbh//dbK9Din5pBwkl2MLFUJwyrqPa9KPk2DtL2QMvE+Grvop6yxyzJKygZ7noh9Sdx1K80OJExVGMObI70IOG0lPlP7kOD4CXI1fjL7AR4SDqcvKVPdQpy+HmFvxHlZcNnDhMNDkbE1PB/67Zwib6f5TyXuOU5SJXfAKllYjDIPr1nzxYTY4mC7+kdeydQ3RWrxvIi/+YEXkxaN+2gAEJuSIN09q+yIqUpv5I4DoE0bRR1cizPtWaPY/GQlUnZ5ZMg8ItwN8Bi8V5LcwlLy6DRdi4MHRQ6tm8//7h1Obh6AkfGpfgNXUhCQhqcETdbppzJbz07vg9neZy85PfiEOgNzYgJlTWqqL6xMagh608VmiPtryuk8+JA0XDK9om1DQpSfiswqFYT8T7iykX4As3m3qvijA+eLWB83//L8b3BxmlllZuYUuVYxPxMtgRYrToSs/x/wJtKmmGa9j4haWClPX0WjXp/XXomMGkzTZ4i654cJ4hqnNBGLQRW+6zarsmglYZGzoVamND56oO2BPJPnZ9FRo7eDhVoD6VzCvHnZAvWEmOMDY0Af4FEZZFg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(10070799003)(366016)(23010399003)(11063799006)(6133799003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RG1oVnhnSzgza2pDazBId2oxVGFSczhvd3RDMDNtTmlUWTBVRmdFYW1ZRHNa?=
 =?utf-8?B?NUI2Ulo3enEyYXZTY1V0cGYzK0dyeEx5dm5PY0FIRk1FSkF4SXBOc2dqb01Y?=
 =?utf-8?B?UmVPZnN5TXVlbDJMdnE1NDV4N3hnRkE0ZER0L1c5MnFxNU1BVUVHZlFuUThV?=
 =?utf-8?B?d2xpNmV2K0ZhYjdzZTZ3a1N2dFI3bnFkMjdjcU85RElxa2Q4OUlHZkdydGQy?=
 =?utf-8?B?bGc3UjhDTFN3NVowLzZ3RURHRHNiSHdJVEJwWU50a3lVa01PZ0UvTGdqSlU3?=
 =?utf-8?B?MytoRDBvbSt6ZUpDWGFUSkRPcldkb0RyNmZReVNucE9kUlEwNXNTZ1ZxL3Nn?=
 =?utf-8?B?WmZzWU1YZnE4YzVnM01IOWI2MS9RcWowOXd5TEFuTFBYQ1RsYTJkbFp0TTBs?=
 =?utf-8?B?cFgyQjlkTXJLdGVSSTU4U3huYlEwdUVKZ0tnZGJ4TTVUTmNrUlZ2S2RCSWdw?=
 =?utf-8?B?dXE1eG1yV2FDajZKY3p3LzhNTE4vZnlPZ2dISngwMXNkSkdWRE52NGo5UDlM?=
 =?utf-8?B?SHVydHNIWXptams5NEI0WVQ0QTVGSmI2NjhLNG9venpFdUlhVWFjczkrMWdX?=
 =?utf-8?B?ZklkYnpvK0t5VXJXVm93am1XQjN0ai9LWEppMG81RDBiMGtyd2xDMWFGdFZ5?=
 =?utf-8?B?WnREaTNiSlZmQmxrSTBybkdtRVpZbTNLOWZxMlRzRjJ3TWgwKzJFeTVDdjgy?=
 =?utf-8?B?VlBHRWNzMXVYYlQ5dmlMK3NpQnlDdUI3eDFmTzJjTGl3WVFqWGc2ZFIxTmpJ?=
 =?utf-8?B?Q3U0cFRHRzJsNjFzcTBVYjFzSGhtci8zTFc2Nm9abVpJUjArSUFBekd2MGdV?=
 =?utf-8?B?akZSNiszUTYwRVBmRSt5VHRDd3FLMVVLeDNVVDZseFc3cHppNk8wT3FCTGcv?=
 =?utf-8?B?T3VmcTRJcno1NVBJamJ0V2VObTZuZ1FmV2Zud0t6TDJXS2ZmYjdIZW5zdWZB?=
 =?utf-8?B?d2U3dEJoVEtvb3I2dnBRd25qOXBjdndickRKRklNTFQrSXRsTjA4RUt6azlH?=
 =?utf-8?B?T0FhV2xlaEFNM2FnekNVc0JGK3V5T01RMFVWU2dXcnlpczExVXJFT0FsOXlI?=
 =?utf-8?B?dnVxKzBSZERsdnRTMUtJaWx3ZEFjcEcvT09DT1E5YUxRNE5HbmgzYTJhMjZz?=
 =?utf-8?B?T3FZL05qWHlwTEVIZzNTbkxEQ1RIYVlBUEdxdGhqekJpcmszRkJBbmhZTjFX?=
 =?utf-8?B?SGZVd0tqTWlOYmxKVnZ2SFNVTmZlVU5yZXBiZ2x3SGJmU1QxYm45Rm43Um1M?=
 =?utf-8?B?Q21KOSticHd5b1FFUmhGckdtTXpZMTMreVQ1OG82UVdJOTZwRG1vZ1JHNkFY?=
 =?utf-8?B?Mmo5OWN3SzlNRzB3Z1g3UHp2d2liVXo4OG94aGI5aVBkNWpySGZiWTBjV1hz?=
 =?utf-8?B?dU1OZUhmYWJWQ1hNZzFzRUJ0RFpESGtiVDBzVDRFNHpxWDVxMmgrakxYRnBW?=
 =?utf-8?B?d0hCT1VhQy83UmFsQ0ZBZ2ZXcUtvUnE0WU9kSEtMVU42RTluNC9BajIweDVZ?=
 =?utf-8?B?VEd2VnJpM3MyN3FyaElYK1VMUTQ5Nm1NcTZ5NnhqbXdGWDZIWG5BNHZyWmxD?=
 =?utf-8?B?TGh4SmN4ZVZWMnBZUW9LMmxTbTlJQWxBYndkdy9mVWRVMXo1R25kbWZCL3BU?=
 =?utf-8?B?dE9IT1ZBYlhMRmtpeTNrMVpEMW9icVJ1WC8ydlpzeGtXWTlWbVdkK2ExTWMz?=
 =?utf-8?B?WTRvRDVWZ1BkV0E4eHlISDdsWUlvS2pNanZDVmZHMFcrdStrQnJnbVd0T3Nj?=
 =?utf-8?B?RFVndHJMaHU0dzViYXFlNlJTOXAzdEdNV0FISEJlV1dyVkJiSFNVRk5jbnR6?=
 =?utf-8?B?SWg1NVpsdWVkS0NQMS85N0p0dWZvZVJqbEt3TEEvV3VRcTFMMGxxQVB1RWxa?=
 =?utf-8?B?Y1VoYmd2OXFsT1VEK1FpUHpQcHVuK3VFYlhqZE5Zd3JVR1NjQlVPb2wvdzNY?=
 =?utf-8?B?VWF6WVgrS21ZS0s3RTJac2xHTXJtbFdrdnp5QlNPKzJIWHQzRVFoeG51bTRm?=
 =?utf-8?B?eEljNVQwZUpQSkRvWjVoOVQ0YmNBYkJiUGNwSC9penJqaXV2V3VDaGt2UFJZ?=
 =?utf-8?B?MVBKRmRZOHdzTTVpSXVrNjhGbHE4K1plZitXRy9GaWxtWnArNjg2dFhCN0pT?=
 =?utf-8?B?UTNYdkt1OFVyWkJkcWtsSnNsZlloRzJjS1YxRW9SczgvdW5tbW9MQjNlSWdq?=
 =?utf-8?B?V3AyeVR1aGZvdXR2NTZpeWNwTkJLYmFYWVJLakRnQm1ST0ZETTk1aVgza3Y2?=
 =?utf-8?B?cm9nVCtOZ2toVnA0UStqWllTaW5McnQyTUg4NkpCbmZXQWxRSGpTQXNaTmNx?=
 =?utf-8?B?ZmptNXJjd0J3LytTWkJmemNhZ2VUMDFtR0lBYXkycjlWbVlCQllCY1Vndksw?=
 =?utf-8?Q?Hj23lvCs49hrv+DmB+lGZMpM+A3KFKNNivlyAixwvjXJo?=
X-MS-Exchange-AntiSpam-MessageData-1: 7DTPdOb0ABoHsA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9591f280-c664-4f3c-e603-08df4eea25ae
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:59:27.3337 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sHXolt6uwyYN5W7Z/gC3Ms8Q9OFHgcxAogHEziEBJ1wj9xxQHlM6jVpeM7OD1YmcGQT/VAAthvu3QJXdR/M3oA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB790180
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

The associated constants describing the range, mask and shift of each
field do not carry any doccomment. This triggers the `missing_docs` lint
on bitfields declared with `pub` visibility.

Add a simple doccomment to get rid of that warning.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 rust/kernel/bitfield.rs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/rust/kernel/bitfield.rs b/rust/kernel/bitfield.rs
index 8d7d78175336..22b1575c177c 100644
--- a/rust/kernel/bitfield.rs
+++ b/rust/kernel/bitfield.rs
@@ -386,9 +386,12 @@ impl $name {
         @private_field_accessors $vis:vis $name:ident $storage:ty : $hi:tt:$lo:tt $field:ident
     ) => {
         ::kernel::macros::paste!(
+        #[doc = concat!("Bit range of the `", stringify!($field), "` field.")]
         $vis const [<$field:upper _RANGE>]: ::core::ops::RangeInclusive<u8> = $lo..=$hi;
+        #[doc = concat!("Bit mask of the `", stringify!($field), "` field.")]
         $vis const [<$field:upper _MASK>]: $storage =
             ((((1 << $hi) - 1) << 1) + 1) - ((1 << $lo) - 1);
+        #[doc = concat!("Bit shift of the `", stringify!($field), "` field.")]
         $vis const [<$field:upper _SHIFT>]: u32 = $lo;
         );
 

-- 
2.56.1

