Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FAF606A6B0
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qZVLoZn4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16C7810E512;
	Fri, 11 Dec 2026 06:10:04 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010058.outbound.protection.outlook.com [52.101.46.58])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 266F510E39C
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:09:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GxYgG6ohGj+itPPT8Q/61Dh+tBDge5z85YzoFd/N4CSfx9dTNz3q6Y9PZJsWDQvEjkRae+A8FNyDMRcJigyAs9PvY9M1ZPRExYbzGdNVk8etPjJmsqnJSWoNfrbpGS2NP6kE5qMjVy4+iATcfuZcojefpJqxpTVf8tEDIysERBGJ0dqHWdzeQm+4w+ABs0lP7qPltqZG91IxPTF73WNQK/GSHyEY6BIW5CUwVPN240wcPq77rUgduPu8qAkzTAcjWf5xMGvVY5NSClkbLUXWjRRQqI0uRkA8Sf6h0u7fukbdcc3SawfbU/IkurZy1lC4+pAfUUhY2/w39YqKrLoxyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QeeUrjLoyuYhqn5/YAdpHnWaKT0phU5yqCrYUuZYiOQ=;
 b=l1pMJxTxQ1kpNK3CI8CsR5DhWCnRV8tM26f7/kDrN0NYWOi/eeZvRewWBOq+TXmoHzGDj8EkXVQ84ri49KcOTpm8hseoBjRe+668XSbG9eDuzbptliTPv3FrMUUXJWQMSVZ+ns6V3NxriVHT9xG8HWSkYGsnRNQN/2DsXb6D1maqcI0qNVNfIdzPPHeDaq4/84Q5DcHG86txb563woNAcjEYLL/QuvY+ON3lvRH97X8xxJuc+KcGcmsGAAoz2EEjmSGNnA9q8WCbYqmpCY10VPgbojHbmhPea4d87KyKBCWmpbZkGyd/RbUfb506sl96NwGeITyXwqcxzk9mEDe20Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QeeUrjLoyuYhqn5/YAdpHnWaKT0phU5yqCrYUuZYiOQ=;
 b=qZVLoZn4KK71wNQLlT4oDfV2qVgTfi+vkdliEMt+xyPzf7ZsjlY0OU7wSuaHzP4V55zZVtXFyEAXRHNOx9sZP+Ya7xx20iyofKFzfk1rP4GUcWR/dqgc0ch7sRXVhJF6sRtRtjzqTWCpknkS4pp2PW/myjR1ynM1N511Sqv5BqxUJpRE2MOLDQKlTwZtGB02/LxLHTgxMO9IvFrJCndyzHZw77Nrlcyc5fyBNIOuBqCJRGGDXuqadlVa7DrTDmwCDdzTouQ3fKeMwYysPvR4Z6PL+aLO6TraEfyDz1bVNXrIWdMDIc6jEWcobDPDTAzNP5ubuL9cHyx1VB81ii4hgg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB6858.namprd12.prod.outlook.com (2603:10b6:510:1b4::20)
 by MW3PR12MB4427.namprd12.prod.outlook.com (2603:10b6:303:52::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 06:09:47 +0000
Received: from PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d]) by PH7PR12MB6858.namprd12.prod.outlook.com
 ([fe80::a550:dbcf:2fcf:463d%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 06:09:47 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Fri, 11 Dec 2026 15:09:31 +0900
Subject: [PATCH v2 02/17] gpu: nova-core: sbuffer: add len and flush_into_kvvec
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-b4-r000-switch-v2-2-0b869dcbefec@nvidia.com>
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
X-ClientProxiedBy: TYCP286CA0113.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:29c::10) To PH7PR12MB6858.namprd12.prod.outlook.com
 (2603:10b6:510:1b4::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB6858:EE_|MW3PR12MB4427:EE_
X-MS-Office365-Filtering-Correlation-Id: d8ac9a9a-71e9-46e3-166d-08df574d5b8c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|7416014|1800799024|10070799003|18002099003|22082099003|10067099003|921020|56012099006|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: wVdbaeOLAKFIOzLDUOzGniQb3BCjExEAf3hR3d9JVvVh+4vqmDhy99M04Pah19hkANdQyTwT8NJGLGufPKkyZoo4Wb1COCHkmLqk87ujq73gP1duh9Z9ZsRdNeFr3n1+uBoyXZQ4m7bOgwmrborPUDirw6pnUWQEDBSkFatOBFkLc0eDBrjU20iUUdaFuZbmst4/X47eITgHnnC6LV5xmSKFXr9Q9CII7IB32IgQ3N/d5EV2tQYhMwPqd5LTgoEjMzzfZwTF23NR0QEhItZQtUzx1kreFxtWnxsNlaEqxXnH2OLC9CVj46RxUGkVJQlH2YMSsJOcvGDBGf39Qd6JW/CYesrrer9C+fD5afGMnoD1ld+Hd07dlAnBEUb9SnT8ZsCeiqyL0IYzc+iCaqoxD6e/mF2VOUXBq6HI4kHHrsrkuDSUc2ioqIaGSShcqzzvBU7qrUvFAgWpedZNfKMTbS74369BKSrOw5mB3u7puqlH9M26u3153P2W7h+pcNwCTG4f160UGW0xhA76ifvCiSoxf3B+Oguqu90HLW8pIH51isqZMr3kCbn7nXiyeJeZZpp/kzNfSyvpQDxeHZvuHFBAgggCTTgIRcXgCN086iiC+ZDykBik3cGEg+bI6sutYLc6+whilPiYdI2rB5KlzIRGoXBmgCPpwoydZ0F65ajEWfpHGe2K7OzGdCL8oFV5FL+oELmKJvmjwwwWvWmaEA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6858.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(10070799003)(18002099003)(22082099003)(10067099003)(921020)(56012099006)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cXVZeFR3c2JsMm93NTlxSzZ3T3FZdXNDS0l2R3V1dHl6dWdLZFd2eVlwSi9W?=
 =?utf-8?B?Qjlqa0UyNDlZV3pucmI3RzRSekVqaVZyOUxRM1pIWDRzdUVwQm5TelR1emxY?=
 =?utf-8?B?LzBCL2o0VVNBSnc4clVTeVJZQXBVV1hYVUlrZEtQTmRKK29mVTAxZzJRMHJh?=
 =?utf-8?B?ZkZtT2hFelllSmhZYlZQbzg4czhQTTBjU3hwc0NVdFBOUjhZR29TNDRlbGx5?=
 =?utf-8?B?dm5udE92RkdPYVkyQm1yNEMxOSsrcDBSWjVrSGZWb3cvR0pjelVRekFVb05P?=
 =?utf-8?B?R3hTVlNvQ2hFMDdTcFNubjJmTG40bU05NWcreW8vNWcybU40Y05YanFwazhY?=
 =?utf-8?B?a2cwZDFTSXY5V1lPQjJsaU1TT1V3V21OODVza0d3WTg1RE5tdko0eDJCdHNo?=
 =?utf-8?B?ZUc1cDhCNVhnNkt5aDQ0dmRyLzJzQnZHdTdOQTJOb3dlVE5mWGJiSElkVnNI?=
 =?utf-8?B?YnQwbUNjT1hSZ1lqcDBKRjFTcUNHUkJ2ME1Wa3ppQTR3c3o3SXpqL28vUnBq?=
 =?utf-8?B?WmxOVlF1TGpoWFhIRGVHL0YwZjZLM0xSTTdHVWpPTDJsakhOaHdtaHhGcHZN?=
 =?utf-8?B?em55aXVaWFhxSzBUOXQrUmt5andLYThyeDJ5YnNLbXphODRzcVdnTGVGZXA4?=
 =?utf-8?B?RVNVL3VWT1dDcmtvOGdYWnNqdHJwWC9zMGJWOHArSzdZY1hBSDRLYW1mamow?=
 =?utf-8?B?VHBvbFQ0VGN5aHppdWI3WmVJWnFrV1lOai8zQmVtaDdwcGdPTTByaVF2bXVF?=
 =?utf-8?B?YWd0UmpxNFRQSWxjOEd3ZjdiUllKUzNtNUc4Y3c2MmJrZFlwVjBwdkI2UzNQ?=
 =?utf-8?B?WDliZHFKWm81cGZpaWsxQ2Z5eEJIdkNOeTlLd0VmU2RRWEtsVkd3blV2VG5w?=
 =?utf-8?B?YjI2dzZXVnJwbGtGWjVKeVpXbVBOQ0Iwc29VZEUwSitibURIaVpqUHd4Qzky?=
 =?utf-8?B?clJMb2swTVlsak1pRVc5VEFhNlZ5RjZkUUdHTVpPYkdYajZ3UGpwSmg5YWwz?=
 =?utf-8?B?QW4yNUhzOWJldGszdHZ5RFJYZm94K2tFYlJmUUUrYWdBTE9xdW9obFFtRklT?=
 =?utf-8?B?aWxGV2crYi84anNNZmhIYm1WN252ZjJVc093L1B4VlVWUWRVekcyRlFWRjdx?=
 =?utf-8?B?NmpwYmM5Ri9hM25FZ3VGVFNXcWx4NFA1S0did0M4L29FeEhTSHpZTHdpT0pY?=
 =?utf-8?B?NXphLzZiVUxsc0RlQ1NqVWlvWitvejdRWFd3RkJTZjJ5UktaVEdoMEJxOUpl?=
 =?utf-8?B?QjFGdC9iLzF4bXJQenZSYUlHcDZlQkNsWmY2a1RWUk1uQ3FjWHIvanJFc1dT?=
 =?utf-8?B?MFlYWTJqM3ZzeG1rUlFES0xKc2FvV2JweFRLNFJzRzBPTDVwajhia1RKMk0w?=
 =?utf-8?B?SlZmWXJxSzhZWlc4RXdkeXc1ME1scVZ2VlN2VkpHRDFHUWtvdmFuZWFXSCsw?=
 =?utf-8?B?U2JCWlpZQlVyUWdTYXM4NjBSN2lBWmFyNXBLVUZrV042MmlLVHpzVmZCalZE?=
 =?utf-8?B?LzZWNnpaSS9FbE9YOWdhZXp4SnZKR3ExS3dLTXVTMmNEV0o2MmMzMVBJdlNy?=
 =?utf-8?B?eG9KdFRhc252M2dFYVlwMzJ2aXRjRFc2dFdlellzRDdaLy9zWkpJWGg1d2Z2?=
 =?utf-8?B?T1Q5Y2pHeFIrTVIzaEpHK0VVSm8rNzhsNnZKa0NlQWw2YWVpVTB6ekFoVTJk?=
 =?utf-8?B?cVBiZjZkRnF0blZzMk51U1kybVFHdnRtdkNhZmpsNkZzMHliSnB3RDhXeXVo?=
 =?utf-8?B?VDhQTktiOSs0Z0U1TWh0ZlpmL3cvcTg1Y3MyTjMxb3FYajducUZVZEgyK0xh?=
 =?utf-8?B?WmcwaldWb3JvQUluTEZzV0tiQjQ0cjRWeVFpVFBhSWhQL2pqZEc5VFB2QktV?=
 =?utf-8?B?UHZVeGYrWHh0Z1drOXFxaFR0UDBkTHU0aHMrL2ZKRzhwOCt3OVhvazJ2Ym1Q?=
 =?utf-8?B?OCtaUlRUUG5SSzlsa1ZKQ29RdEFhRk5Sdk1CUjVVREFmWVYyd1p1RlJqVFB4?=
 =?utf-8?B?MTc4ZUxhbkZlUjk4aS8vaTNlOUV6Rk9sQTArcnhiRkdMMW1ud0NPRnoxZld5?=
 =?utf-8?B?TlM5YjRVRktoTWk5S2tpdzV1U1djeHlnNUFMYlZjREkveUFmR05USURETmhD?=
 =?utf-8?B?TTdub0dnNjBrQ29RdUFKUEtKM08xWHFRQ3l5TXhxVDlEVCt1MHR6SnNHbFlJ?=
 =?utf-8?B?Sm5OY3AxcTEzb0VpM0JrWU5WaXA1N2c3R3JwSGhiaXRtMStDMWQ0MWdBL2Q5?=
 =?utf-8?B?aURvMXozdkxldi9OdWVnK3FIN3Z3MjVHSFMyaXNMVytwRW1CRlRDR2pkVzZ6?=
 =?utf-8?B?NnV5WVVEdUw5T3IzczhtbisrRFVkd3doWDdOUzJTTk1nRTUzVHVFWWU3WVcr?=
 =?utf-8?Q?YHx9HjDEVimY6XMd96kL4vNzVtaCIKR8eJLFM47LfeOSN?=
X-MS-Exchange-AntiSpam-MessageData-1: fB/9OvzQS1UZEw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8ac9a9a-71e9-46e3-166d-08df574d5b8c
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6858.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 06:09:47.2639 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UrvWLAZtqr8dHV11op3EP2ELrMCBitoehC8cIn9FhLvA07ivLMmfkNi7bgf8kiwV2VJZwSGcQ+4B91GmJbLEEQ==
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

NVKV replies carried in GMC messages are decoded from contiguous `&[u64]`
buffers, whereas the command queue hands payloads to readers as a
discontiguous `SBufferIter`.

Add `SBufferIter::len` and `SBufferIter::flush_into_kvvec` for iterators
of cloneable readers so callers can easily flush a non-contiguous byte
buffer into a single preallocated `KVVec<T>`.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
 drivers/gpu/nova-core/sbuffer.rs | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/gpu/nova-core/sbuffer.rs b/drivers/gpu/nova-core/sbuffer.rs
index b8c01104c255..fdcda7b886de 100644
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
+    #[expect(dead_code)]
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

