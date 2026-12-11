Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0816606A69E
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ezBtuGnP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BF6710E53D;
	Fri, 11 Dec 2026 06:10:18 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010058.outbound.protection.outlook.com [52.101.46.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5823D10E53D
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:10:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oan0QyvBwjvzt+l8KTs1xQ+L/e/EzQLiO7Ckg34134a6UesEuh1GFXLzv3BaZV15vKNCEGliYpXqw0ezUiY6MkVBOhCEzgyi9qNqfXpDQfEJzF9UmvuZiVxifHxR5yiF6gpSgxqMmPkOFOF08tqzKlYN/NJwtri/XjQ0ccB1K4CbZjj1ncJZQORFidOnGBKK6e43DqxqLltyewoioKO/2Innr0iISLH34jgzqmVJ8dhbtvJcczgUm3mSMx4CahC1tn/P+/cXJahdEkJA2QI48LNvdWcObaXWqXZue8kFnd01QOwu4NsmbXsx+JCcwMDBd7lc0EgKAsxc1OYLtTv1XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2rdbo3JH0vE+umIaVXGxKf+K1pnEcmH9zBrFtD02irs=;
 b=Tp74MmVCmeAkfNouTB09ME6btWZ6Nk8uN2NTDTqjDiXUyGb11cwxwXt/bIpM0c2mA42amOu21akaSKsFYBPiqsAnEEKtVP/O5L1otFe2IvxOs/5Rn3nk8dlOmMQlx+Df5V1fGHcSt4qJNyaFkTaVMdV0khgoNtaK5fvYMGHRcr2vJM6vc7zpnyAX/5pkQQojgmm35YHVkOIvle7b9ZlCoGlbyuB8xnjoAi0rOOV3XC+OpAkYDWtUFsvby/jFft2lbzQMiqhPFKVvvOKzai+Olek9/8f2PcwoFDcMjr29iZo1zTtO+85+50/SvV3U+GZryjEKu75RL7+4yfBPJvyuQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2rdbo3JH0vE+umIaVXGxKf+K1pnEcmH9zBrFtD02irs=;
 b=ezBtuGnPvWGkaATMGkTw6TIclbW8biOeB2JNZ8Qoccqhz2xtH3+tOIhrNTbK4g8TM+18epxJu69jXGbui4uBtJIEkUcrAHVavUtpxotzSuS1ReCMe4i+55bqiBe6GQoQl6ZfPtnk327EnRy/CTZthmwW3do7WjXEZ9+bvRWBiTe+3eo+GKzcN2/rgtABNgLKZtCn8LH4oo0joMz481uxAB5/hzM7Rp5PjcUpO71XdnashvhPjzQvUk3aKLGU/3ejgLY4kYRJGTkm0414+fIUl+mrToymo/ONK3+J8mU151geBx38Kq8nLwLGddr9SK310ybUm2J6HIyv4aIuAnDNHw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by MW3PR12MB4427.namprd12.prod.outlook.com (2603:10b6:303:52::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 06:09:58 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:09:58 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 11 Dec 2026 15:09:34 +0900
Subject: [PATCH v2 05/17] gpu: nova-core: send GPU timeout defaults in GSP_INIT
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-r000-switch-v2-5-0b869dcbefec@nvidia.com>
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
X-ClientProxiedBy: TY4P301CA0117.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:37e::8) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|MW3PR12MB4427:EE_
X-MS-Office365-Filtering-Correlation-Id: 517c39f1-dd34-4d24-990c-08df574d6224
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|7416014|1800799024|10070799003|18002099003|22082099003|10067099003|921020|56012099006|261028144727099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: m87WwVvjr9VJeUA9kP8ia+MogLQpIcHISVhYSRcaCUItwoduJlq3xWz0GTDqRWdf1QBZd2wMoyqgZvXIEdB+nWtAmSD5fX/naBjFSLNCfEqHQ48Xmn8aqU0fV563QQuTnhZTzoJyOiS4AhD+XA7DAV+A0+/C+bsu4fR05hlKoyK02VB0uUvpJUi6MCp8gCX3u2iBfH8Ampc0UHDLww448381ogS9p2iftfT820ZP16DF7xjjzUo8H1bWGlwogF/KQjbkhaFTdQrasVc7ukfvqmTq1Jh6fS1/P3ptMKvwbw/Wd3gjlZArkHE2HNgF9noc1xl6tzD9bkAh50s/jCBnUFzoumy5z0EHpwvR+m2bBaYVENg3HRyDAfoetYRC1MTmTu42OdnEn9JtpPn1slfTgF5U2P3wy7KZDFafus0PAy7iGJLHd/DL68lC3KhrX/E+JBCtnXLCVllNmwXfSWBHXjsu0X9zIlmfpdyYRZTSEWIrRRbQWU0uSe6k4Wxg+jEiKT0IpFScxhBVx7opeCF08nf2uOjv2VNysY2DtnjKNOjigSeu8zlHiKQbe8845fJcJr2gIm9LP8qZb5Tp8atLMO4E7suP3EYleJ0138OzBj2aDE8K/hgEMSCS/VO4pn7T6CMl62n250Eb0vkIuLy+8AcAzlv7dU4IJeYcdqRryfsx8u1swvBaob48QH3vLqkU73/IKceFNba+rve8BWuwkw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(10070799003)(18002099003)(22082099003)(10067099003)(921020)(56012099006)(261028144727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bEhUdHlkUWhMSGxPODVhVXdhZkE4MWVZR1BvN2J1UitYZEtwd1hJaG5iUEwx?=
 =?utf-8?B?QzQzZjRDa25qR0psdk84OUdoUkkvZlcwbGlGaENvUi9GU1MzZ1pJNVg2RnZy?=
 =?utf-8?B?bVAzZDZvSWtEeEZvZ0p4N042T0t5REx4a3hHcUJmQVViaEl3ZzBxbU1QWUhC?=
 =?utf-8?B?bnlPWTJTK2FIYlplazF5bm5HM3ZzUHAwSnRmMUhWNXFtRk1ZYXhYWkowTk8x?=
 =?utf-8?B?K3Q2RncyM1FKbm1Uci9mcG9wZDlzbE9BNk1PeUFJa3JkTTRIYzFiTG1ZSWQw?=
 =?utf-8?B?SHpPakhLb0cwYmlEeXpmZGwyaklRZGxXaGVtVUN2Qk0wTHJtZWszZGh1d0Jl?=
 =?utf-8?B?OGg5RmJZZHFSSzZ5N3k2ak1DZ0VDY3VMbDJPTzNieXBhRHEvdjUrc0w2U0Ru?=
 =?utf-8?B?OHZVbEJ2bFAxZEhyRzJhVk9lNjJaa1RIdzVMRUROVTB0NTN2Q3hEUEg5NDVZ?=
 =?utf-8?B?L3h3WThubUJDeFFNSG54OS82MjlVU1JPU1F5elVjaElUL3hLZG9WOUgyNzZZ?=
 =?utf-8?B?dElKajVNSWFybFZGaGROcGZFMjBvb0FEblBpQms2ME9tNzVwMThkbkdHNkxt?=
 =?utf-8?B?OGJjeWtSRmZRb1VnZE9Va1pYL0NudGhTSk1ZVlNJcFZRdFhSWU1iQy8xVjFY?=
 =?utf-8?B?YVpzQjYvMTV0SjcxU003aXhwYTlxU2JmbTRZZnNyamdHcjJ2clVzdzhpOG9Z?=
 =?utf-8?B?QUZ6c0liWkVjenpsWkc3MmdKd2pCSkpTTCswYjhxOERJRDRMeElPZzNOeFQ4?=
 =?utf-8?B?MHdrWk1wZUJucDdQZ0d1OU9IZ3RjUG42emgva0Q3eWI3Z3plOWc5ZnkwZ0JM?=
 =?utf-8?B?VjEvUnowTENZRytuc0t1am9CbElUb1R2b1hIYTFTVjBRenBtMnNNbkZ0Ykta?=
 =?utf-8?B?dmtseUVvbnpZbDZNNHBGWG9yM1ZOY0NBQUVHVEdKdE51VmlCVG5WNlcwQXRK?=
 =?utf-8?B?WkE3NVN1bDhzUkpIaml2ZWxUVHpYNDYwSFg2blZsK0Jyd2JjZzNwUWZhVW02?=
 =?utf-8?B?SDd5MS9qQ09UZlA4QXpqL2p1VXh0VDAzbFZMbCtaSkhKVWd6bTJxRDBhcUk3?=
 =?utf-8?B?djJTRWd5bFRpMHFRNlZYNFZJeFFCZkliaWRhSk9rUml2djRsbTFzMExvM3Y4?=
 =?utf-8?B?WStRcnI5Q09uOWVvV05ZMGlwQ3Y5SXdITk9VK05aM042VVdSNG5vSnJRdmJq?=
 =?utf-8?B?eHcxSGlWNGJLTDVtZ3Y3aHBNQWZadUZzOVRmK2l6Umd3YTVja3BBVlBpUmFU?=
 =?utf-8?B?OVdka21FemRDZXpZQXc3WWRTV2E2VEt2bHo0eS9ieGszZHJaYmlZVW5SelZ1?=
 =?utf-8?B?TFlCTm1EZEdKcWtwTDVCejdORi9TQlBkTGd4NTMzZGVXVUMwZEVONXRLVEdz?=
 =?utf-8?B?cEg2d3U5Mkw0SlVUWGtja2R4bVZ1S0pVZTlMUUhsTW1tRFdaNE1iQ3Z4blBI?=
 =?utf-8?B?YU53ZWJZVHJkb0hIOCtxOW5sWEVsd1JLeWp6ZFQ4M0d5VVhXTmZGRFdMNEQx?=
 =?utf-8?B?TW51Sm02eHpXSE9ROEw0NUp2ZVhqclJCYmp2NjFveEI3Uy9INTA1ZVZzdlNQ?=
 =?utf-8?B?TVZjakVJSDljY1RKRmNodjdSWVJkbE5hVmM4RURXdUZlWlBNNkkvT054TWxK?=
 =?utf-8?B?UThwQWxWN3JBQlJUMGdvc3EyYW0xMVhvTWViYm1jL2k4dHJTdHZ3Ukc2bU11?=
 =?utf-8?B?K2FnWFdQY3pDZC8wTStYd08vdGthR0FJRmIvMllpd1hEQ2IrbU5UVFlUd0Mz?=
 =?utf-8?B?SlRUWlA0YjlxYWlWcnN3SU9CUzRtdmYwZGE5SlNLa05uRWtqVG5LNVNVMjZp?=
 =?utf-8?B?eWVMMW1Pa0JUMkt1b3NMMWh3eUlreWE2c3lQUE12Qm9iNXJhQXhFcHRBcGRQ?=
 =?utf-8?B?RjRzYkhnYlNXRk9iOEpHSmp2YU8rdm1rekZSNkhUWk4zVlI4aDNzNWs5N28x?=
 =?utf-8?B?aCtFYnZKMEp5b2w2dTVxRm5QUXlCZExZT1NNbUp6ZCt5OWtHdGlzQlIraXp5?=
 =?utf-8?B?aXlPTDZiYVhnNnZ6OHpMamtsNk1LWmRKZ0RPdit4UWEwZVlXZ29NdVNxYmFC?=
 =?utf-8?B?a3FkcHpwaDNuS21aM1BMblIwbU5oYUdEZ3MrdzJtbndzYWNzQmRMdEpTOFkv?=
 =?utf-8?B?UXhHaFczZ25JS2J2b2lZR0dpQzFMNEtuRXdzQmljRHc2U25SWVhHaHpqQS9z?=
 =?utf-8?B?R3FjdUdnQ3ZpeGxxeDBzQU1HMlpqY2ZOTW9CdUlMalRpeVFQTk9VODlJUlZJ?=
 =?utf-8?B?WkdCeFhlb0FQbmxvdlNPZVJGd3piWk9UWFlPN0JqVEZLdkJXUEdhcU5vWXVl?=
 =?utf-8?B?dTNMTTNCTWhBbHhKcXFTUm9HWDM5SmprMjBpWnhQOEg2Y0lSZkNCd29RMS95?=
 =?utf-8?Q?oTuVrrI5YyYA3f4QST5urSEs8awcShcSLeaqxij2eDENP?=
X-MS-Exchange-AntiSpam-MessageData-1: vdlf+SgjwsSYwQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 517c39f1-dd34-4d24-990c-08df574d6224
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:09:58.3208 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +xMhJlbVfRYenFLwmugQS4bOrYHcqzX9bXs2eGW2Bb+GT9nOY2r8yQoEx6ouHIBuooQ8kKM5dYzhbK8ZOrKSjw==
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

From: Alok Kumar <alkumar@nvidia.com>

GSP firmware requires a nonzero vGPU timeout in GSP_INIT.

Populate the NVKV keys as u32 values:

  0xA0: vGPU timeout,          1,800,000 us
  0xA1: graphics-mode timeout, 4,000,000 us
  0xA2: compute-mode timeout,  30,000,000 us

Signed-off-by: Alok Kumar <alkumar@nvidia.com>
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Tested-by: Alistair Popple <apopple@nvidia.com>
Reviewed-by: Alistair Popple <apopple@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/gsp/fw/commands.rs | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
index b3413e0b2411..78d307d75622 100644
--- a/drivers/gpu/nova-core/gsp/fw/commands.rs
+++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
@@ -449,6 +449,9 @@ pub(crate) struct GspInitRequest {
         gpu_phys_addr: Key<u64, 0x1010>,
         gpu_phys_fb_addr: Key<u64, 0x1011>,
         gpu_phys_inst_addr: Key<u64, 0x1012>,
+        default_timeout_us_vgpu: Key<u32, 0x00a0>,
+        default_timeout_us_graphics_mode: Key<u32, 0x00a1>,
+        default_timeout_us_compute_mode: Key<u32, 0x00a2>,
         bus_device_func: Key<u64, 0x1020>,
         max_user_va: Key<u64, 0x1032>,
         sys_timer_offset_ns: Key<u64, 0x1040>,
@@ -499,6 +502,11 @@ impl GspInitRequest {
     /// Host OS type value identifying Unix/Linux systems.
     const HOST_OS_TYPE_UNIX: u32 = 1;
 
+    // GPU timeout defaults in microseconds. All three values must be nonzero in GSP_INIT.
+    const DEFAULT_TIMEOUT_US_VGPU: u32 = 1_800_000;
+    const DEFAULT_TIMEOUT_US_GRAPHICS_MODE: u32 = 4_000_000;
+    const DEFAULT_TIMEOUT_US_COMPUTE_MODE: u32 = 30_000_000;
+
     fn build_vf_info(dev: &pci::Device<device::Bound>, total_vfs: NonZero<u16>) -> Result<VfInfo> {
         let sriov = dev
             .config_space_extended()?
@@ -570,6 +578,9 @@ pub(crate) fn new(
             gpu_phys_addr: dev.resource_start(0)?.into(),
             gpu_phys_fb_addr: dev.resource_start(1)?.into(),
             gpu_phys_inst_addr: dev.resource_start(3)?.into(),
+            default_timeout_us_vgpu: Self::DEFAULT_TIMEOUT_US_VGPU.into(),
+            default_timeout_us_graphics_mode: Self::DEFAULT_TIMEOUT_US_GRAPHICS_MODE.into(),
+            default_timeout_us_compute_mode: Self::DEFAULT_TIMEOUT_US_COMPUTE_MODE.into(),
             bus_device_func: u64::from(DomainBusDevice::new(dev)).into(),
             // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems wrong because
             // TASK_SIZE is per-task. That's probably a design issue in GSP-RM though.

-- 
2.56.1

