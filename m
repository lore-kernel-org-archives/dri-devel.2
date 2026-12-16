Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18936606A6B2
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mUOY0rr3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E03910E7EE;
	Wed, 16 Dec 2026 02:29:12 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012018.outbound.protection.outlook.com [52.101.53.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A29FE10EDEF
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:29:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CaFeu8TqK9V5pZVfFny3rteZSC1sVpTHUxOz1s5rAQwAISkPD4v9hZ7UKEiwoSszRdxlDNcbsPKLZCocSV/uiePD7ldd85wLY2da+YIKy02cxyySHqkEoy5xb3MloXJfOQQ8z3g3k1SQ3YllqanrpQ+eXbDvnjY6oT6umSxqe3L0MRXUBCvmMxS241BoEeTro4cQ6ZKW2DqDDcQ/bABkRPqMftZ7SR4hMHOhoTvrbmyD05px9rp2fV6Q7rAKH43GAeEubUpKTgv3xLX3sAFn4l6JjXENAJVCdcngqbhRZ4NZu8arrBLEdBfWa5Ghck56xPG7Vuq4tDuIWDoaNx36WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=REEBTcsBKLY88yiELJ5QwdkMvpeelUwv9MkfUYbQkF0=;
 b=VYiZwC+vX/Mf1Vds/ngukmJGn3rCd5ghlrQ4Oh72XqMqqU8voMuNonnZQW9WS33q3BL9GdUMcrMa2aHy8dAEEe8buTjueAPQyrhucl+LB7xX6b/P7F654KMr+OwD2L/f6QVY+9g2tKx5s3MbDzR2Uu5b0E+807LFf2y33lKdkVxLrizFVSoUr4mk0T7EQP+ldZ3Dm4+lr/3kEq3m5qLlspY+0wqZjYuLdgq4PzjUyzlWmcTl9iORfRRYcjrOVWvgQQdKP0FKHOxsGex3Pd3tSobSabhG3reGEoICtXb8aEpEsDc9OMdRrf9QY1QMRah/zgAMTf0f9urqyxXYT/qx+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=REEBTcsBKLY88yiELJ5QwdkMvpeelUwv9MkfUYbQkF0=;
 b=mUOY0rr37oVzHqbe7GY3ZjmsPc8CMqU41s9ifpzUKuEjh1qqFKOY26X/4uSiQZCOX9KN9UoAqpXjqXPgGk/8GbfcL4d8Xa5B+utF4oEpO/jO41kAAPdvr91862MUXU7GAHWwnlWbr81jwUnOq6hiPEAP5r2CH4M9J7hBWwpsl5omaBdqGN6WYgSMqg00XOWu+OPiEo/s9gQYZ34CvO+e0Y0R3IPaSmk8vRIVOe5X4QbGL9kJxdQ4Pw3/2JgkdvTBi+B7sLX48wmGWCKg7IGzRzizqtJmz1MAzNrat8lIYNeEgL0OZk3BkG5WDxS1glMEWhht6TKOgF3WGs9YjxJXnA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DS0PR12MB8069.namprd12.prod.outlook.com (2603:10b6:8:f0::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 02:28:50 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 02:28:50 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Wed, 16 Dec 2026 11:28:38 +0900
Subject: [PATCH v3 03/18] gpu: nova-core: sbuffer: add len and flush_into_kvvec
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-r000-switch-v3-3-613f7bf5ec08@nvidia.com>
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
X-ClientProxiedBy: TY6PR01CA0015.jpnprd01.prod.outlook.com
 (2603:1096:405:3bb::11) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DS0PR12MB8069:EE_
X-MS-Office365-Filtering-Correlation-Id: 80fecd63-e297-4c7e-3f26-08df5b1c5243
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|1800799024|376014|7416014|56012099006|11063799006|921020|22082099003|18002099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: TvZbzMz8VBkHlaWPYdkXLJd1arUvQDeXQiW7my3d+bItAE+lZ5M0kodSQPuB+gpIUKv6eqUivJTKi8LiTqLVwUdG0la4gKPKqXMjeZ2NKbs+8CmUlgBpvPf7GMj6HuxUCrYIMB6YDGlNH1hhPvg1QyJ669l6Q9yqtVyWwV847ukDC+w9vb8yMSKQsEHpam4PyiOY8o4KVAxwai61WD7OYIKj/m2kyiHn7joEP6PpQ7O2/lruwY9DN4OQQwvrefRofEiND3HxUgR9/N5c1h9QkD4zc6qMuZBjlCfuxuM0SJZiQ5QRO/w3lyw3TDbg/40XH1BWrBdTHzBz29HjNP5tPNecd42cVZu/ZzrRs1Ll2Z0I1/VKG3kFSG5wmUsvFp69IktIQWRuF4a4yH/rvXqQGIRsoh6mv8zg0tH4YTeBk+N+gS9VBe+yDTVUqFgH1oroYOpqnInH/KeQowiM6XhS5lbtWOtAHlbcisPWoGqnStQCR5Z4h0Y/sTYt3oEqUCndTgTNZEX1VUfvQzDPvXXFQzvZEOaFDY0699xQ/Bii/hXfsJulIPGNJFcb3+Cbb4qEb2KjfyU8w6+i9VUXkKlJG+Ox0zNYI/nd7VzoUlxp6jXpFdJMZ/LRKbFnzKEI2ATH+UNFqB+ouhiAvuZpGC9wOCG04nw/SAoAwvn8CSw75sd4DNT4Xb87B83epomYHCKPWFaOlU8992GcfDM9zTeIFw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(7416014)(56012099006)(11063799006)(921020)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VGxyTGhRN0xCUjc5ZVUzaEJ3MG5BVisyVWZFbXk3YTUwZE05MkpheEJRNWtE?=
 =?utf-8?B?M3Q0TnlMYUZyZGdRK3M0WmFIN1VDMEtoRTNTQytGVmxXcUJOeUJWY2NDeEpB?=
 =?utf-8?B?YXNCbm1lK24xS3I4ODlmbjRLbzlqMG9mNUZaWWUyZktBeW1lVkRoeGtnUmpI?=
 =?utf-8?B?QUF6WU9jb1lZV3BaMUNZY3dUeVZIYU5sdndaSzQraTh1NDlDdFlDOE9tdEJn?=
 =?utf-8?B?ak8rUk4yekJxQkhuK0FKSGRlWHFjVDFYem44MGJtMjF5a1dTSllqbHZ1QjZQ?=
 =?utf-8?B?T1M2UHBvZFB0TXZBNTdQYXpuc09qUVpGUCtwUVppNjR6NHNkTk9oQ3VmdTc5?=
 =?utf-8?B?Zk5SVUxFSGlFRWZmSzV5dXNsNUVXZERkVEhpN0RBTmNCSlhNRzBtSkNUR3NB?=
 =?utf-8?B?YzNSV3hMck5LSHozbm5rNTgvWDRYc2N4ZVU4WlNFbVk5YXppVDBPUGo0TnhH?=
 =?utf-8?B?M2FCaStTVFZxMDNsWHJnSGgyUUJRZmtsWVc1TFgxdXdYWkxRSjA3N3RlZjhl?=
 =?utf-8?B?L1FoSE80ZnNYR214d2tLYys4REoyTTZhVkpmcWd4UEJzcjRKcnVIc283TzZr?=
 =?utf-8?B?ZENpWCt4Z25oNzFWK0JTempma0tMa0U5MVlCVys0azE1djJGaGlCRDlZb1hr?=
 =?utf-8?B?QXFBL21sLytpUERQaGJqMnJGdHA1N2Rta2NaQlRlSW44MzZ0UlE3Z0RVbW53?=
 =?utf-8?B?WkVWajhNbDdhKzBYUkVmUXRVSVRYWGg5VnJ1ektEdlFkaVBDbGZ4MDdGRkNj?=
 =?utf-8?B?ekh1aHJNL2NBaW9CMDBrcXJYUHhDRHR4RENiZU5rODZ2anZ3bVk3Z295ODI3?=
 =?utf-8?B?dC9TYkJIc0NlZW1IZ1d4citJOWpJbS96SUg5amcrZWRILzZpMzhkSERldGdm?=
 =?utf-8?B?R2tickROSmtxdWU4OThoemI0Z3J1M0p4VU5sRDVaWW0xazlrWVI1SytXd1Q1?=
 =?utf-8?B?VndHSE5Ud3FEOVRocFhnLzVOTGJlUWFET2tqQkFrOHZsbTFnbDJjS0kzL0wx?=
 =?utf-8?B?NE9HSkR4MEVZcEh5OU9TR1ZKVXNlcVUxZ25HSlpzOTExb0diTVhCOXBSOHQ4?=
 =?utf-8?B?TUxSakhXdmhyK2ZFeTZwRm1aNitNOE1YNGlTVWNPdkV2RTlPTG1pcDd6VU54?=
 =?utf-8?B?MmIweG1JWXJZWTFBY0x1Z08yK3BRalRMNUpkTEkzSDlrSGxSY0l3NytJYmtX?=
 =?utf-8?B?NmFQd1Z5ZTY0R241NEFOcDE4U2VsaFIraldsajJnZkdrWWYxZCthRW51bW9W?=
 =?utf-8?B?bVBud1FxdWhzWUljZG9LR0FCd2QwZmE2eHZTRWdmMjlSZFFKSEhQUXFUY2JY?=
 =?utf-8?B?R2tQS1lUS3BIZlVTOUtPZjF4QXhHRUNmRWd6UkJISkJ3dUpCdkIvamp2by9s?=
 =?utf-8?B?N211V0tnSllLcXhNUFBBRzYrQXc4QkxobVRVYzNRaG1Vb2tSZjVHZUs3azkx?=
 =?utf-8?B?WURmT2lHUkwwQWN4UjQrUDFva2YwU1lvWXlmdjQ5QU1ma3E4K3h3bUNMeFB1?=
 =?utf-8?B?SW1CSS9hVDMwWExwVGpyaW54ZXpWdE9ialk1bm9QanQ0d1lja3BpTHBZdGxw?=
 =?utf-8?B?KzhCRGllNTRHR1VGSkJla2RDQWc4TklWc21uWXM0U3ZrZHZwZHRHM2wvcnVz?=
 =?utf-8?B?czZxVGJxZnIxR25RZjhoQ1RDcVJOZnNnOHFLL3ZLQk9KR3F4aVd5SEJ4N011?=
 =?utf-8?B?ZDJwZHcxYlpFQXlqZE1WMWp3ZytuR2RhdXNoY2Rhc1NMSWVjVjRqbVhNL29F?=
 =?utf-8?B?TmVLVUlJWCtjSlRrb00vQ2xOVWRPTGphZkZ1d3dvY3VtWXlWYmVRR2wrVE1P?=
 =?utf-8?B?WjN6WkN2cHYwLytmRGhqNTJqL3N6azVIYklRS1U0SE4wenYyUmVIWFFVT1hN?=
 =?utf-8?B?M1RoTHhaNU1FQlJqektobFhoNXlKcXdMSnJaNGpyYlBWVDdRSHNhakRuKzhU?=
 =?utf-8?B?WjR0QmJjNmNjREsvSC9LdmUrZ3A4NTIyOHNCa0hkN3I5Z2dJeUQvQVM2TkZU?=
 =?utf-8?B?ZzFsblZpTjN2MmlHVWdvZ016V3lxMDY2VHNzMzlYRW9MTmg3YmV5T2piUDlZ?=
 =?utf-8?B?RGp3NkVDdG1vSVFHZWtXcjI1UHRhQWk1L0h5bkU3N0o5UCtnc1k1MURkSzhN?=
 =?utf-8?B?YVdINS9qUXRjckVVSVlzaHZkSjhuTmVVa1poN3VML1JJUjF5U245Ny9ydzMx?=
 =?utf-8?B?T1BPSU5weHpacXRHMzN5U2pBK0ZXMXdoU2QxdE50Q0c4R3RNUUJSdkwyZjBk?=
 =?utf-8?B?TlAyK2hUMWd3QnFDSWxCZU5tVjVTWGZHZ3lDbUhrREp3RGFJd3lHUXdGWTZh?=
 =?utf-8?B?VXJJVGlQbWFGZTIyT0xBWC8zV3o5b0xVbmV4RWZ0S09XWW1ZcFM2aVZYT3dG?=
 =?utf-8?Q?g0R9t2E9AoE98Ysxfdwj97MCF7xNqW86oyDz66yCKOPTr?=
X-MS-Exchange-AntiSpam-MessageData-1: im6e7OnjNBdacA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80fecd63-e297-4c7e-3f26-08df5b1c5243
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 02:28:50.8693 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lybk6P0MTnf8lZfkjXt5KRdujpKlxQend9RSwlaXWZ0KkK3hjRI6u8OQkrixM2pVXHvn1eXj5M2+3CGzQj5qtg==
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

NVKV replies carried in GMC messages are decoded from contiguous `&[u64]`
buffers, whereas the command queue hands payloads to readers as a
discontiguous `SBufferIter`.

Add `SBufferIter::len` and `SBufferIter::flush_into_kvvec` for iterators
of cloneable readers so callers can easily flush a non-contiguous byte
buffer into a single preallocated `KVVec<T>`.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/sbuffer.rs | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/gpu/nova-core/sbuffer.rs b/drivers/gpu/nova-core/sbuffer.rs
index b8c01104c255..438b0015691e 100644
--- a/drivers/gpu/nova-core/sbuffer.rs
+++ b/drivers/gpu/nova-core/sbuffer.rs
@@ -178,6 +178,44 @@ pub(crate) fn flush_into_kvec(&mut self, flags: kernel::alloc::Flags) -> Result<
     }
 }
 
+impl<'a, I> SBufferIter<I>
+where
+    I: Iterator<Item = &'a [u8]> + Clone,
+{
+    /// Returns the number of remaining bytes in this buffer.
+    #[allow(dead_code)]
+    pub(crate) fn len(&self) -> usize {
+        self.cur_slice.map_or(0, <[u8]>::len) + self.slices.clone().map(<[u8]>::len).sum::<usize>()
+    }
+
+    /// Reads all remaining data into a [`KVVec`] of `T` (which must be non-zero sized).
+    ///
+    /// `self` will be empty after this operation.
+    ///
+    /// # Errors
+    ///
+    /// - `EINVAL` if the remaining byte length is not a multiple of `size_of::<T>()`.
+    /// - `ENOMEM` if the [`KVVec`] cannot be allocated.
+    #[expect(dead_code)]
+    pub(crate) fn flush_into_kvvec<T>(&mut self, flags: kernel::alloc::Flags) -> Result<KVVec<T>>
+    where
+        T: Zeroable + FromBytes + IntoBytes,
+    {
+        const_assert!(size_of::<T>() != 0, "size of T cannot be zero");
+        let elem_size = size_of::<T>();
+        let len = self.len();
+
+        if len % elem_size != 0 {
+            return Err(EINVAL);
+        }
+
+        let mut buf = KVVec::zeroed(len / elem_size, flags)?;
+        self.read_exact(buf.as_mut_bytes())?;
+
+        Ok(buf)
+    }
+}
+
 /// Provides a way to get mutable slices of data to write into.
 impl<'a, I> SBufferIter<I>
 where

-- 
2.56.1

