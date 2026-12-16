Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FB7606A691
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=j2Gutwli
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA27310E24C;
	Wed, 16 Dec 2026 02:29:07 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012018.outbound.protection.outlook.com [52.101.53.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6598E10E24C
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:29:01 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lyt8ofMwSqR4tsbTNBL90HOodcF1tAjproKvnUfBanxbNSSfFR9v9IhXV2tI3R0DjO/CtrD7J8c7EdqzkDKfDkHJp4ZLVq134PCuzVR0y3DrS0JhHE9C0F9YeArvXWsnpdDwCOaGtAt3VJWsr5v1kfiplu7qcESE+S+z1HkCyp44OQq0mPi2OXfp2OmOHTkNI9aq2NShLD/6nycqBiphQez7EsAV3gyy9J9sv5FYZFzrA5S61+IgL2MmJeR1ryVQ67ypEEFv3zYhzzGX/gsp+eHk51rcdsyxpGK343flBvWO9h48aDaHlX74P0dd4OOvynGqG9oxOfG6islc/PYjgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ETH24Yy9n6SSpDMB7FP9VGktY0PU+LVaDkKT0amg5Gk=;
 b=ZzO0L6eaXScOpWsWxTVYJ2KXHqqwnfxbRHa0FpmOrdiVCy4E/SaauGuSppt0W/6XdBGui+OEJR3v1B/pum2d6KmWMN2FEsRkHEUeZd9hTwSkn5YBKH6Y7El5CGIYkndHUqeai8RF0O/QUTMkCWSwmQSQUJUnZknyLxQeukz8HwDxZUda1rzhje0EZOGkVwGHDHFSmY6HMqoofZGmwxhxkUS49lwCM+PzmuBH45mVpq6OvhklhmSh7X33QuK52pNbyUIbRTsVqXUukLDA5Rn0SDVzKhU3BpZ+b0ePSZqQtA45xDmZ6YkNDwekW/oBlkWCyD63viJXuQ6BVvY7jqSLZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ETH24Yy9n6SSpDMB7FP9VGktY0PU+LVaDkKT0amg5Gk=;
 b=j2GutwlibKHIa/TQSRiX5S60P+pPJUVaSP5dneaaMrEVuqWRP43mOfUH/o4VOvdgzamcIToY0VbZA5kfbdLbhuXc8CXLf8qW9W4B8lcdez3KfSmcyfcI2ho9zQudpFBeO9VkIPtjSE+1vgbFQisbyDsU9+4ao3xIPHHVTcXSPUglsz04NYFIAmFyGELtQCu2+EbXK3k5zTlNXuZGoDVd3/OJuhGQw2nykZg0Ferweg9bDyxTUUXj7Xb2iY432sC4ejPw1y+q5XAE5y0Lp8w6XFj1cWhg32lmUsEuC9l50JZbC4O6LojdUGTz+8WazlRDF69x4xMQ/LtKhlaf8ITTGA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS0PR12MB8069.namprd12.prod.outlook.com (2603:10b6:8:f0::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 02:28:47 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:28:47 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Wed, 16 Dec 2026 11:28:37 +0900
Subject: [PATCH v3 02/18] gpu: nova-core: gsp: nvkv: add const constructor
 for Key
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-r000-switch-v3-2-613f7bf5ec08@nvidia.com>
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
X-ClientProxiedBy: TYCP301CA0047.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:384::11) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS0PR12MB8069:EE_
X-MS-Office365-Filtering-Correlation-Id: be1af9fb-1dcf-487f-b82f-08df5b1c5048
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|1800799024|376014|7416014|56012099006|11063799006|921020|22082099003|18002099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 558BBDb6Q3cdIVPXBHSxbeWh5RjjPhSjE0JXJGeRd4alNfDyoiBRcKc1H/14qLp0IVaaMyPaFfvO20K5CDkCUYDQnK18fCF+9Mtre9YyhPodMBSVJCPF7u1LcS9H1c/9B/Waxokx33XboN32LIh67wBSRAmjg3b4mXVCaIMTqB0uA9bRY8XpllFW6XVdpjEt4zTpFodEstv+vo+UeOeEv+euIUFmyYfPLnYOIOK4CH3pAelvI3Hf8rbzfnWqkgxuTSCTLwrrklrpAk/lh+R/zCl8yJ5etHEYsBJNvbiSlW9Ky5rYJHjCmpIhtJjewqvNRkUWzjugwbC55+2MrAPTArrtxDLG3MF1Xyb7zkSGYgWvy1klaQDGkuchSFjuBcDkadsTIuA/MVYT8sSG1U9UAB98aySeJE0Cwijr8BZjs7YKMZkvXq0u8K/vtSo0qy8MNdu9q9dVWnKbNX7O37hAX5CP9LWcRMY958DTDGpBZkJxYFHFdKkSz3kC3WU07S+Tymsfd1gXxabe2L+x48kSVYsDRUzRDq+0Otknj3M4AGhBPKxnWikHuvpDEqMsK/1djTszG3i8i4qh8icBgX7UXChthzhfrdIrBP2LHGdaMLNq2bON5v7Ki4rQhSPr5+ozVQj6SHD/GfCfXGLOz2EgXU/ihiX1ciM4iIFyD+bt941LhF1eE2B2iiM5HYYN7CLp/OLHXtoUsQ9HDuyPJBAClQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(7416014)(56012099006)(11063799006)(921020)(22082099003)(18002099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?anJiNkxIZXFiQXlaQXpKTXdLT2JpY2p0a29NRE9McnRyNlVrVVpiSTJWVUw3?=
 =?utf-8?B?WEVmRWtjUy9hRVpkbVNUYzFHMlArWHlXcDY5NE9tYXBIUkJXVFlpUHErS0My?=
 =?utf-8?B?TEpQYUZ6U1NYV0l6TDlPRWVqaFJtWGhyL3Nqb1pJNWVrVis3elJwVzhnRDVz?=
 =?utf-8?B?Z1hQYmVOTkVUbGcySkhqSkN1VWtXRE95bzB0aS9aRENXWjdDSVZiREdMOTI3?=
 =?utf-8?B?UlN1SG05Q3ZrWlpHc0NaREpEWVZ2eE1oUitUenBITFFYZzhmVGlWVCtjbFR3?=
 =?utf-8?B?OGRtNGpoanlXaXdNVngxNUZxZ2o3OUYxWEpIcFIvMVlqaFN4djVwZkhJaVlp?=
 =?utf-8?B?d2F6Q0trRm9wNm4vQUQxSXNWQVFnb3pJOTZOcERRK0kyQUdPdm91U3ZLNmcr?=
 =?utf-8?B?NFFQSTI0MEtURHZldEVEUTcvNFU1cnRKSDdiUGFzSTZPSlBESzVHU0x2djZt?=
 =?utf-8?B?QTZLS285LzQ1K3M1bDc2dzRjUFhEZDhuOVhEQWl0VXpsTk9ZaWhqZDVjOVg0?=
 =?utf-8?B?Y0UraTFmRkpRZGY5NUwyanlDVUZnR0puU1FqU1JsLzZGeU9KTGJaMk95c3Np?=
 =?utf-8?B?UVJ1UDRsandudXM3dUhHSElhRW96K3BlU3JheFZQZGVISHZJRVl3YTJURjFP?=
 =?utf-8?B?UFRPSHY5VWI0YzRGQytCZ0YvUldrdXhQZk1GU3U5RlJEbTJCa1BDNkdhU0J1?=
 =?utf-8?B?VEJCQlpOcy9NSVdpTWpFdzkySHBwNGg0bGtPYXF5WTRRY0UxdkV2MWcwditL?=
 =?utf-8?B?QkVDRGJpVFZXK1p3MDludytqNVpTTnl4TVFVKzB3TkdST2tuQXpLVXhKdnJN?=
 =?utf-8?B?T0ZoTmZhbjE1b0JpNGQzTWhvcjJycWRScjZJUVJsc1BHZGt0blVyQTJiZXN3?=
 =?utf-8?B?cFBzL2tLUFFPMS8rSVJjQkoyRk1mM01DTlhkR2gxZzdwdE9RNzNpak10ODJz?=
 =?utf-8?B?NXQzYlpsTEtxV3RabWpRdHRFVWw2N2VRRWpieVg4cVg1WFRYbFVUNWdPQ3lI?=
 =?utf-8?B?SmcySGpXZWJGR2s5N1pjU2VlRWpWdDdRc2oyU09pU0ZSWW9YWkNGSmg2L2ti?=
 =?utf-8?B?aGNlUVQ1WlcxdDBDRHlmazJxdEdGZWUybldFTzQxWE5VOXdrWjZBbWc2RzIr?=
 =?utf-8?B?L0hrVjlhZmN0KzVIZ3dOakxjQ1FlWldLZEFtQ0VjVTZNZjVLeGRpRlRCKzdt?=
 =?utf-8?B?K1gyanZNWEl5eDZmUEkvbElNM1o4SVVmdU10Q2E0TXA3aGhRRzVvc1ZNQlVS?=
 =?utf-8?B?bkJyS3pPR0lIYVJTTUVTMG9ZcHRkWnR2dWFtNjhUTkxndDFwUU0vczloQ1dY?=
 =?utf-8?B?WWo5eTlSSklIa3dUWmhPR3o4U0hOQWptdTAvSW01ZFVjSU9ZTTkyQkZiTTdW?=
 =?utf-8?B?aHZuZDRhbHRsVFp2ZUJreExEa3Q5MWUrKzg3eVFoeUR5MGpMdEl4K0M0RWYz?=
 =?utf-8?B?RVVEOHNHUDBwNXl2ZmtuclkyR0tNNWZSVEd0dGRqcFNQdVVNUG9DWVIvYlpt?=
 =?utf-8?B?eVR5UlUxVVJZakczN0xIeUd1dllUTGVkVTBDVGFSS0pxKzhCc1ZzZGg0Z1lT?=
 =?utf-8?B?QlJlcXVKRmpZeHdBL0tpdFVWM2JEdXBTOTZmVFl1Kzd1ZVJNRnJYWTZtc3dW?=
 =?utf-8?B?WnZZbVAvY0M1U2FaMkt1MllVY1ora2Ewalh6bjVobTBpVGZxblNPbUJ6TENu?=
 =?utf-8?B?V2NKRXZmK1VaUEpDdXpvZml3ODZDdUJFc1FiQXQzVVRoUDI1VHA5bXZYaGd5?=
 =?utf-8?B?dStzaTZVQlhxWjVDTExhalpBSEJWODF3ZkROUTZhc29mTi9hZ2JhMWRXdEVE?=
 =?utf-8?B?VE9UOTA1dURwOXJ0RGs1d1lMRkJRQ1NTUk8wUWh0NS9ZbWhoRnNuK1FQWG10?=
 =?utf-8?B?NktRd1FuWTZ4dldsb1V0ZCtYZXBpemRWc2w1NXBKS3duWnRHcExCTDdWWDhK?=
 =?utf-8?B?T0Q4N3ZGNjk3M2JqWU1RSzhWTVAxQ0pJNVhzK2tBbm5mTUg3U2ZIMU9mQTJy?=
 =?utf-8?B?LzNPakRTWlMzVndsZEF4US8xRkl0QU5zRHU3MEdIMzVtcnd4bzJQZFg5Q1B2?=
 =?utf-8?B?RFhma2x6MmtuS0hVVVBNdm9TSFpwU3dZYlpLL2tZMXdxTmE1Q0xpaERTcHl3?=
 =?utf-8?B?STlhbm1PdVcrQUlNTlNFczk1TmU0UksxM0FsQ2FGM1ZqckI1bkFLSXk2MGkx?=
 =?utf-8?B?U0dtNEVDc1p0bFJNKzViSko5YVJYQ3BjQ1IzR09WcHZBekZEdloyb0hhRGwv?=
 =?utf-8?B?MzkxbmlwOVR0SUpNUVh4SncxTU5FWFJaNy9BUitSalQ2RXpsVmxtL1k3ai81?=
 =?utf-8?B?a3ZFSzJFQ3VNVDdQejhiQ28rN0xISXpxQi8zTVlaVkFGMTFuUXhUcExRd28y?=
 =?utf-8?Q?jB8ATDIhMNXMjF0/4/ivYnO4/Ayc3NYYyosZApDQwC5zh?=
X-MS-Exchange-AntiSpam-MessageData-1: 0MRx7h0/GA+T2Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be1af9fb-1dcf-487f-b82f-08df5b1c5048
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:28:47.5115 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Qh0gZdAbYysRhTPH7z+QzpuJm230EcSOqq6zc8CHhJugXZXXFpOPXNN+8eeRBaTB+NaSGN5IEPeMO4OWfu1HKA==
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It is useful to be able to build keys as constants, which the `From`
implementation does not allow. Add a const `new` constructor and use it
where relevant.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/gsp/nvkv.rs | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/nova-core/gsp/nvkv.rs b/drivers/gpu/nova-core/gsp/nvkv.rs
index f81a9e60d89c..5338ab323673 100644
--- a/drivers/gpu/nova-core/gsp/nvkv.rs
+++ b/drivers/gpu/nova-core/gsp/nvkv.rs
@@ -50,17 +50,22 @@ impl<T, const KEY_ID: KeyId, As> Key<T, KEY_ID, As> {
     /// The maximum size in bytes we allow to materialize on the stack while
     /// encoding or decoding a [`Key`]. This is checked at compile time.
     const MAX_STACK_SIZE: usize = 32;
+
+    /// Create a new [`Key`] from `value`.
+    pub(crate) const fn new(value: T) -> Self {
+        Self(value, PhantomData)
+    }
 }
 
 impl<T, const KEY_ID: KeyId, As> From<T> for Key<T, KEY_ID, As> {
     fn from(value: T) -> Self {
-        Self(value, PhantomData)
+        Self::new(value)
     }
 }
 
 impl<'a, T, const KEY_ID: KeyId, As, const N: usize> From<&'a [T; N]> for Key<&'a [T], KEY_ID, As> {
     fn from(value: &'a [T; N]) -> Self {
-        Self(&value[..], PhantomData)
+        Self::new(&value[..])
     }
 }
 
@@ -80,7 +85,7 @@ fn deref_mut(&mut self) -> &mut Self::Target {
 
 impl<T: Default, const KEY_ID: KeyId, As> Default for Key<T, KEY_ID, As> {
     fn default() -> Self {
-        Self(T::default(), PhantomData)
+        Self::new(T::default())
     }
 }
 

-- 
2.56.1

