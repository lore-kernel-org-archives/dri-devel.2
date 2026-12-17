Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DFA8606A6AB
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mYVGoryc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A2EB112E08;
	Thu, 17 Dec 2026 08:35:43 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010061.outbound.protection.outlook.com [52.101.56.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8B74112DF7
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:35:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RVDf6uUqdZZbGbRMT58qgYq7Bpxowx5ZYfGROiCKAYNxQk+WFscfjNTE3VQ1HuC0jk16/gmRvX1+Tqumjrb+QAwDjKEpM7GPJZr7unvCjOoyjns52zKj2KOIntSW/CIGmDJiMbEvEVQOe1DM7///NlsoLCx3cbV9iOOVgHRthsjHODQNMbfAcmKpB0Bth9Lf/NBi5TtQ7je47iF+Fc3BVZcyqC+yneAzrDSiEdVBFgLCQ66Vyf1XB1UqG+iDMPuqiUXqq9kRXSUWzZvs/hVfbmsJPMyhvtijbKVulq/jZ2Ap5JoXbjUk5MbFbkGxsTtcTN26IyC+CqM8PL2XtM2j7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VEjPW9GRQf/P9bidfdw1NTHnpApMTrOXMUnzUY3VQAQ=;
 b=PAgjssaSo8d4yY9i81vfqGTkgtmYffLwL10Mv+cf+kaWhkNgIHjQKK46DP+lw9FjNINq/W02+UGrZ7GYdjvE5tVP473dYhbZjbYgIUSwTXVptKrKZKSNi0xHzvVA0B3o8OpgDfoAmjRUonfPidBgcgrA3HSIVt+1XU+Qti+V5j3loH3rYsLLsZi/M+W0UO/AgIjP4v5I/mV+GIxCPY+zaOsEUTdGZ714nM9HLrIZ4z3G5sMcM9d5nXXve3K+8DmCMcOvb4dXFuyncpqRyjQxYAu98PueytDFo1mI0uS7qttI3yctl9CVqNP20lMrMyZ87vjTiZCPpu8qBajsgm30oA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VEjPW9GRQf/P9bidfdw1NTHnpApMTrOXMUnzUY3VQAQ=;
 b=mYVGorycAUzLHy3M10yLIJxqtjt41cJKQzT6Vubu64TL0kCyI4r9ZP4dYWLWGXzD0YKvVPF53zViPNU0ymsHQnKF36D3w4prSH++6M/bcuTdepiviACBRwnNaRXMiHoXAmHMSciQJe6GCJ3Ao7Ss1xwIVm0JxY+qtIBWcDQk59yiM52sx7u7Kr2V4MjVZZOQ4NOeQLPCZQhsCcSsqxnlYthbHbdiep3yfdYIMKL3QEzCcLlrozADk1qhm36B/Cdmb04bjPqEmv/oPsicuAN1E4S1bbGTWaRF6gfwfLGhmzXG23jroVuTd+oSXCGVTBbyw3CRA/7dXJzueNrgF9//DQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by SA1PR12MB7247.namprd12.prod.outlook.com (2603:10b6:806:2bb::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 08:35:15 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:35:14 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 17 Dec 2026 17:34:39 +0900
Subject: [PATCH v4 13/18] gpu: nova-core: gsp: zero-initialize FMC boot
 parameter structs
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-r000-switch-v4-13-5bdb5cfe3d4a@nvidia.com>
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
X-ClientProxiedBy: TYWP286CA0019.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:262::6) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|SA1PR12MB7247:EE_
X-MS-Office365-Filtering-Correlation-Id: a84b4d67-7008-4ec3-b2f9-08df5c18ac34
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|10070799003|1800799024|376014|23010399003|366016|56012099006|11063799006|261009223027099003|921020|22082099003|18002099003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: cGlbdyFgI5nGyq+PiM56aEd4fXvTBuRUiAgvyAYPVkIhdkJrFMXAtGd/4mOcV44ChmhJMCb/wlutDABqKJIsxaM+OX0mwYCegvI4nXmiMh2eNV4fWdeEuSB0nIH13GxkpbY/RcRRhPqxeoGwOipqUCyDCTBHj5zMRw+tXyUhpLwAcbKJATCbS8cgIDXsfYqvLCN2+mblacA7gVfHvCtiazmMYLvpbx1ckBhCI/v70HkOQ8+eqFCmuLrq5zeqd9k7YRY87aj8RADn9aO4//1GT3ZjB3q8yqDuloXhQvX6lhZUnt9FH5dOitgFx4VLigVefkjMTTh2ZmPs9oqe9OIzRBj6As0Xj7pt3ArgxDc8EIzPfExgS6gopML+GTN3b+5lFIkku86HFBXRYLGNM1aEb+rOVqFmjM0AsgyGaIHgK6QfC6a/cBBn87NKtTAzGhHcaxZryjk5A5FmaeoP7I2ctZUleXLCrBjHvaH2McP6SAWLkq72f9PJ4g+Ucb7+cK5tahjvpBOpvHnmz8JMiaZilxOgVRN7L7AWiBgOp6AyHRNW34+/XMyYrxfO+rH5k2fmnTFPCOl0aFDLooO0Ou+3olzNl3M0BtEyglMp13KBTtGNvrkKG5vg1B15KI0ESi5JyVH+oX7PWl6/Vn5h3M4kHGxIbS9uF3RzluLTm7ztXpHtwwOP2ZKRJblvcqLcYqB9DPcINnkdLUfXXi47pk1hKA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(10070799003)(1800799024)(376014)(23010399003)(366016)(56012099006)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?blNLNXFqSU5aTkJDVWdwSkwxbDk4SjdSNmd2T0RVYWMrQ01manNoRE5qeEo0?=
 =?utf-8?B?cmM2SXh1NGZUODZ5VlM3aXlHMGZ4QVVzMllGQ3dZcGxyWkM4ZDBsdGdXc09l?=
 =?utf-8?B?NmtQMktEdWQ0Z3pBam0zNXdNN1ArS3lmTGdzYy9HWDJYOUFaTncySmFjcENp?=
 =?utf-8?B?ckV2NDhTNHpsQ3J6NEFUd2dJTmpZWmd5YXFPazgwSEgxVWpYZXNuenMrNGlk?=
 =?utf-8?B?c2NrRkYxOU1YeGtBcVlaM3dWNCtKS1BlV1BxY0xid3lnVWtnQnhsb3VaWEhl?=
 =?utf-8?B?RUNZRHRVYlF1c1NpajF5RkFKSC9BRVBtRUQvUXZ2TEZnQWlNK3RwcU9ZaThF?=
 =?utf-8?B?cVpLaSsvRFZReGROQ1IrS24ycmVVbTlHcG50eEQ2MkUrUUpOM2Z0MzRNZkN0?=
 =?utf-8?B?Y1JoSW1mMDhLekczZ3dPbGR1OHByRWUzNnJTYkE4NW4vTXFSTVRRMVFac0pY?=
 =?utf-8?B?a3pJYk9WUmlHQzBicEF4ZTZRalIzTzNqdDlzaFpSN3NiZWVwZGRQYVNhT0Jk?=
 =?utf-8?B?UUxLSk40QllZQ2diemM2NEtVTjRJS3hDd0lSTVNGeG0rdHNvVVVPajM4U0FI?=
 =?utf-8?B?QlZPY0UzdzZWZjBLSkd1ZHdUYUYvdS9YemhicVllSW9vbFRQRWlGM2VPOHZm?=
 =?utf-8?B?S0FrUktVUjJwVEU5RFJyMWExbjB0TVRsZExscWV5RGVJSzd6SGNmR1dWeCsv?=
 =?utf-8?B?UXZPNmlDbGxmdnRRaHAzMk5GUTVLejl3cWVKcjMvaVFtVHNIYUNxbU9GbXBL?=
 =?utf-8?B?aXFXQzVBdUJ6ek5Pb0JXaG0rR1VYTzFrZU5oUzJwaWg0MlJzS3YvbkJ6Mndo?=
 =?utf-8?B?WEU4MVk5d21TY0dwVnkxcDR0bFpMQU1VRW5sSHFpd3VEdys4V1duN3lUYjhu?=
 =?utf-8?B?enR5K0JIQzV6V2QyUWhuYkJPVndGUzUzbjV0ODhLbG5jT1kvbFZkdThWSEtM?=
 =?utf-8?B?Zy9OcTVMVEdzRUJkUmtQM2FhWWZsZXVEdTZLL3F1WitvOVErVjQ4YWtZNUZz?=
 =?utf-8?B?NFFiVmNOcmpGRWhwMnNDc2ZRWTRPNUxRQ3pjM2p2K0N3R3Axb0FxTW9VNU5R?=
 =?utf-8?B?WG5VOWpVN3ZUczFVZ08rL0QzTktUbGowQ1JncUVBM3VSMlFXRXROcjZ5NmtF?=
 =?utf-8?B?QzlYTE9naTE5UVRBajdvRlQ5QVRiMjBDWjU3dHBzc3dPZkVvZzFDTkJDbXo0?=
 =?utf-8?B?NytKZm1OQ2NVWVBUaTNYdmpsWUlqWUhvKzY0SlRtd3lWcEkweGpiS3EzRko1?=
 =?utf-8?B?d2E0OFY2SDNyVG16ZGxBcU1CdzZ6TElvTFNOQ3U2NXpWVVB6VS9lbnN4M3Nl?=
 =?utf-8?B?c1pWYmFlRHpFL1pOSTRMaXFSVkxPbkxoa2NnQ1NvaWVXUXBuVWpwdllmN0Zn?=
 =?utf-8?B?YlBLNjUzbWx5eXp3c2lPbmhKeUFDUFJTd1AwSnp0b0FGeDJLaERHU2l1aDZv?=
 =?utf-8?B?ZlRGMjdkYTQzSzBwV0J5NXZ2T25zRUIrN2lMdzlPZndLQWM4T2V2eFNmbVRm?=
 =?utf-8?B?ajNoSGMxRGVtZ2ZWMmtJaTd0ZnZpTXM0WTlSYTNWNTN6V1ZwTXVtbDh6bTd3?=
 =?utf-8?B?RW5adWtHbXVXUSsyVWV1M2hqNEtuT2l1WDNoZjdrbjJoWFBlUmNNbHJwT0Vw?=
 =?utf-8?B?Y3RHSHVxdW84MXNvajZsYWJSTXBzOFAwS0s3MkJNUkhIT0J4YTc0ZGczOTUw?=
 =?utf-8?B?bUxOS3dlWXdqQm9Qc2h1ZnlBbFRBZzlwbFcrTGtuSUp6T2QzZXV6RU84M0wr?=
 =?utf-8?B?ZnpnMGR2UGk4emo3QWNmRDZ6bVg4aTd2a0dVbTJCTE5DL3FJbU56c3dzb25O?=
 =?utf-8?B?YjhFc2xwYlZDQTY2VUQ4TDczUERmT2ppZGwyK3pWTjY4S0dKOXpKQmE3THdV?=
 =?utf-8?B?N3htRlpEU1hYU2ZWVEtRR3liaHZrb29hUGs1dWlLd1FLZnBBbENmbnU1bXpD?=
 =?utf-8?B?TTl4bDRvVDdMRTZKT3Fmd0IvRngvNk5aU0ZxQ25MV0FhKytvMTc4Y204RFZS?=
 =?utf-8?B?SDVzZk1heWtGVjJIeGhaTUs2UFBiUUtwRHBuVUU3bW5vbGJvNFc4TzhocUUx?=
 =?utf-8?B?MC8zS0Fqc1RoTlMzbUI0MHdWeXZYWmF1VkdsZEhzaHQ4bHdHVlZxQXhrZkJx?=
 =?utf-8?B?QzNWRkV1VTQzcmxBTWg3ZkN4a1ZweVFweVpvTUkwVFlrelltOTUvMlVxZUFz?=
 =?utf-8?B?dm9sSm9PajVKVWFaOU4ycmpqYzI2ZHg2QU1HY2VqRnFYS0pBd1Z3UlMzM2h5?=
 =?utf-8?B?RGZiVDRuY0JxMHh4MHVsU0xza1ROYlN1R3Q2cDJBeElwYnJDMmlJV09EQTJY?=
 =?utf-8?B?dFRvRFZCVG5oeHNYbUtQTjVjYWc3OENna2V3QTM4QUhCbGg4T3V1RCt6OEEv?=
 =?utf-8?Q?n+/hBRfE0o67YXb7z1BwJL5L5M0CUk4rLzXW4lNppACLr?=
X-MS-Exchange-AntiSpam-MessageData-1: HEzE2zHx0FtUWA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a84b4d67-7008-4ec3-b2f9-08df5c18ac34
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:35:14.9153 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6kfkjCis1zjwcf5T1Jq5gJU+uCPFmZwrAb0DNF7gZOwjTIzi3jFQeYf2tkAfaSn+Op4eCMSuiLgo1m22uypRfg==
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

Use Zeroable::init_zeroed() for the remaining fields of
GspAcrBootGspRmParams and GspRmParams instead of naming bindgen padding
fields, as the r000 bindings replace those padding fields with reserved
and zero-defaulted fields.

No functional change.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw.rs
index fe4e3e3d3283..08be50cd6eca 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -1263,7 +1263,7 @@ fn new(target: GspDmaTarget, wpr_meta_addr: u64) -> impl Init<Self> {
             bIsGspRmBoot: 1,
             wprCarveoutOffset: 0,
             wprCarveoutSize: 0,
-            __bindgen_padding_0: Default::default(),
+            ..Zeroable::init_zeroed()
         });
 
         params
@@ -1277,7 +1277,7 @@ fn new(target: GspDmaTarget, libos_addr: u64) -> impl Init<Self> {
         let params = init!(Self {
             target: target as u32,
             bootArgsOffset: libos_addr,
-            __bindgen_padding_0: Default::default(),
+            ..Zeroable::init_zeroed()
         });
 
         params

-- 
2.56.1

