Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28756606A6A6
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oCFdP/Qe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2841D10E9A4;
	Thu, 17 Dec 2026 08:35:04 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010071.outbound.protection.outlook.com [52.101.85.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AF9B10E9A4
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 08:34:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oc1GifprscaaeNMploOU/eHX5+15hxE4D9gAGK/foQE3XAYoH6u3rDDuZBrlV1PchThgL8tT2sHtR0wLsRTNHEXIlUljTdlciGmbE2/PnbI5rHhp00E7JWGYwd/Rs2cElXRUP5itAvst1Pac9PidVbi7laUssjdpicxTsdkFDYfBdaHLOR4Mx77HOygs+bMr+c0pQAPEqt8FS2tIj5O7L79GTnxzdWmP5YxhdSH7NoEOUZla4x9WFHsgn25gEhIb3YoysEYXy+7JrtNEU7BJ9y1xJo9KrgoWKOjmoKQqnUNEL+KN+jfUeFe+1WB30dsRiQnkqbO+KjlfTVdE+DWOew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=REEBTcsBKLY88yiELJ5QwdkMvpeelUwv9MkfUYbQkF0=;
 b=TVIz6ohl/SyVuE64Jh9grmj3Gjux2fiZtTRgu+DClzAo3tBapx6IpCl6128jb/0BI0ZBtr2rdHIcSp3RZ5fCwH/h8WdeLMAMqBpWIsvT460Jj7iPnfRIx6hykeVB4kZvcEOpEh0FOthY13n/7kGlhLMa0mmMgTanLCmSI3AjSrpBka3r6+MbVN1W4kw8n+x3ha6ix/TyN9WpGtlUX9sy4TyexvzIN84u+SHEAPwo2IRfFRD6jOvJc7PUFJbI7X1wEFQrhYEAY+aQmgzReW0xCzHRO+3RRR7FfTP2jBpCLPcHkCiyKPEZE7zbktvT8A7x/BnT3ZWjWfFlRBFKMPWaiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=REEBTcsBKLY88yiELJ5QwdkMvpeelUwv9MkfUYbQkF0=;
 b=oCFdP/Qeaafw+URjyYhHEMti6sFzzU4DtjouLyZ3vmIBrlOKfYYnvlM8IuxngRqBqxo0Xnx0BQ/E2rgFeVOzG5DNR6NGNjjeYr4SBgHIv+EDOoPof5e65P+A6ueLhwdG3gy3/e1qmd+uhyXb5A+4/FF5izEjlayiEKFAIEU5AohloGSbyEWgZ7hhrGGVU29ED5Xvdrdcrycw9JvD/mCmTUgNvcgCz7hW/x4QVkYiG/qN17dSRHW2Jip0H2FAdg9qSSrQ2ljJyEOI9RbSNkLAw+RQAGTD18emr4ZGdkURKYzsrCHsvUJ5+vp0I92H3OQmAkBxHCGsbiOj056/OnCfQQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH3PR12MB8234.namprd12.prod.outlook.com (2603:10b6:610:125::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 08:34:43 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 08:34:43 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Date: Thu, 17 Dec 2026 17:34:29 +0900
Subject: [PATCH v4 03/18] gpu: nova-core: sbuffer: add len and flush_into_kvvec
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-r000-switch-v4-3-5bdb5cfe3d4a@nvidia.com>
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
X-ClientProxiedBy: TYZPR06CA0030.apcprd06.prod.outlook.com
 (2603:1096:405:19d::24) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH3PR12MB8234:EE_
X-MS-Office365-Filtering-Correlation-Id: b2b8c2d2-a63f-491a-a80e-08df5c189913
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|7416014|10070799003|11063799006|261022105027099003|261026140227099003|261021121427099003|921020|18002099003|22082099003|56012099006|261102123227099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: EBMQzOznCGYqOyGKQdbc73wTMMfpx42CJwy7Jbu7PeSvS485cHA6LrlynCNXK+nLWLsfxdSP2DwUSlgHhusa6rf1vBbQP9uVWpJ1ys81fVKMc2jpB+TNSiIkH8mAtK3b0fOCtsnZN29FGwjBzPitCYzIwlO1ROryFmZXbeTTnGQ8R7sDsb5WSX7Xn3q6ejaHSJ91jPD5MQMceB9gxyAyhVkTIUuzk1pZWsLBhIGZpygtF5Rm5UT1GLr4x2+gqKVd0bHl9lTa/x5P4Sl1WK3mGObn8Zd7VAYUeHYk05AjxxHKHYdY5+pakiSKA/zdiI7aY7Kn2u55uiOYAD3n/ztavSI3R+0l8o+BtCaha3SPTByMHOMEs4Hv8n4xW1MTGE9TtMksNByRHF1N53U74ayYEayqcXcjRa3q2YqCDAcpCUupMzt6Z4HE65DIU0WWeXqwIn9L5R5q/M2P3DUkCx/Q8yBrAkWuasEW5AOQPhDAP9zjPYD3bza0jL2da8xEh/J7e1h7p6SraCXzTypSRvBLiLFvk4qhEekTqAiEnicVaBjYm130gx8alDnXbsoI3VmnjccN50xppJUc8MMDVUvp5pHjDKWJqBhzl4K0p4ABg2XVtyfovCg/efc29lTGo3kuNSt6+I+ZEgVi0wpLJ/ism4SbUwxH8RiM7tHCZRQ3icLQaYsdY/8DZCMaS9fX5u7AVlgZIkPc0xtbdbHIirxxzg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(7416014)(10070799003)(11063799006)(261022105027099003)(261026140227099003)(261021121427099003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261009223027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZFcvN0xTOCs3TFpiekhGdGJSSnZBbS9KcU9lTHFHcWFCcWZCU2gzTHg4ckpa?=
 =?utf-8?B?S01mWjlWRmEvOWNiMTBJV21KTjlNc3NKc2ZEUFd5VHZucGNZWmVPcnBYWEVG?=
 =?utf-8?B?UXM2bDNCUVluVWVvdzRLeDVZc0hGbi9MTHlZVm9PYTQxclFKSmg5V2V1UFNS?=
 =?utf-8?B?QmhZL2RtZW4xMVBmekNtRUduUTBBb0lzZUZnZFg3WnRaZS9Yc3BVZDdEYjNB?=
 =?utf-8?B?ZVhkTmttUVQ1YlNtRXRRNHZSd2I1c2N5bXhzc09TNEltWS9jZktkc05YOGNL?=
 =?utf-8?B?RTZCeVJiMVQ0b3lnYmRDRTlqRW53YmJMTHZUL1FSdkt0bkdjZFpNYnpTV1Rp?=
 =?utf-8?B?NTR6ZEdORXV6bklJdUV6b0lhU1Y4aG84NzZXeDREOVI1L3JQZEVPVE5xQVYx?=
 =?utf-8?B?UE56Nnp2RndzQnBUYlYwellOUWVRY1JXcS9DU1dwclZpZzlyQ2EyNEdVRWZv?=
 =?utf-8?B?SGkvTWhVNzEzZ3lzbWJlYlVxY1ZjWkpabGIyQjVCTnIzdStMczdaby9Sazlw?=
 =?utf-8?B?OW5sQkRCV0FyUWdmMGJzZEhLNHB1d2xsZmhHUTBTVDMzak56bk0wKytvTThk?=
 =?utf-8?B?SUYrMGh0OUNqYWVuUVV2blRhdnpxanBSWnovN0RreFFGMW5ybEpGbW9mNmpR?=
 =?utf-8?B?SWtOL3ljaG9JRGFZUmtXQkhBcXNhYlU0dGYzUFZ6MHpQKzhXMmJNU2pPNlVK?=
 =?utf-8?B?MWlGZU1zaldzV2J1OXlBb2RRT1NzNDVPQThGdWtLS1RVRStxL0pUMTVxZGFF?=
 =?utf-8?B?bVBnbjAwRmlSNlg2Y0NyL3pickhtVmNiNzk4THd3aXNVbUExbnZhSVV0b04y?=
 =?utf-8?B?MjFOTmZSdjZUZE5yMW91UDA2OVFGMkRjQUZUNjZOTitTOXg5c09TdGhkNC9O?=
 =?utf-8?B?dFUxRnFUb2dKcGRaQklQYXhZNU0xQ004eEM0VGpkODZDa2ozSm5leFJpckdN?=
 =?utf-8?B?S0JseE1mQUhVMVlObmZ1aHhxNW5JNGJqZ2hJbE0velc4U2ZHV0lqYUhJTS82?=
 =?utf-8?B?eTdwci9WNUQzUlB0Zmcva3JqYW5qanlyNS9YV2FFa2tha1FqbUEvbmJMYWpv?=
 =?utf-8?B?RlZsRVV1Vlc4SXNhNkQ5ejFHWVZBMHpNbW8reFhjUWcyYytEc1RZeG5HNzJq?=
 =?utf-8?B?c0lUck5TSThpNWNJUDhEb0l2bmc2ZTVNejUyempsWlVvRFlNcXdkUlF5c0Jj?=
 =?utf-8?B?OWJ0K2xVd3NUVGZxV2lEYkJRYytpdk1lV1Q1aTlieTRDenlQaDBRa0tZRnFy?=
 =?utf-8?B?STlEdnhqZ2IxU1pscVAwU04zdUpwWUhqYnh0UnM1WndWRW5vTlVCdTJxMnl4?=
 =?utf-8?B?LzhpVG4vRGQwS0JvRXBPNkEyYWc5eGlWVGxEZmpLK3NXbGNWWGVDdG90OXJD?=
 =?utf-8?B?amsya1paa29CTXd4d1g0RzZiNnNRcE9HZm0wTVUvdnl5MUVqN256R2pmamFP?=
 =?utf-8?B?V1J2U2xUSEtSTFdOQVl2aUxiMk8xYTZucCtvam0wMDg3VDFDTGVodnFzL0dD?=
 =?utf-8?B?VXdBbmtVbTVTQzFYTDBCZEdwV2dKNWFEdWd4NjIxUzhzZVpxZUxhODVxVnlE?=
 =?utf-8?B?Qys1Vlg4NlFoeEhBTXBlampKbnF2K1RiZVlYRTdSOVFXa3hBS0hjRSsxYkds?=
 =?utf-8?B?OU90K3dXTFBTRWovTGxFZFVudVkwSDlVT0tNN3RsQmFpcjhyTmVpN3hUNmlQ?=
 =?utf-8?B?M1F1TldObWM2YWxyU1NNTGRlak4yckJ3YUxjS2FBWXVWNzkwZHk5KzA3U0tI?=
 =?utf-8?B?eEhiN1RmaHpZS1g5ejlocTRmaTg0dk9YRlV5a21pb3VKYkhqU2YxclpnZ1N4?=
 =?utf-8?B?dHF0Uk5jM01pajZYalR5UVF6bDIybzZJODd3ajFEeFI3bUs2TllqbzZZaFlE?=
 =?utf-8?B?cDBYVkFpckdxczR6ODc2bFAyNUZJcmVpb0pxajNoZGJLL1V0SVViVkJOUWdC?=
 =?utf-8?B?SzEvZU1GblRyem5scWhSNEdJaFJXamNBRk1nZGo3WkdHUk14ZDNpNloxZUN6?=
 =?utf-8?B?b0h2cksvSnBydHhLL0IwWHg3ZTJGUkVwVy95eVRMdTJNSEYxZlFPOXdtV2FC?=
 =?utf-8?B?Y2lJYWhJUEhMZ0V1aXNKWXBhQkZHV3Y1UWhkT0FaWlRad1VleDZKL0k4ditK?=
 =?utf-8?B?elJFNkkxcHk3VjF3SFJsTmh0Y3JNT1ZMUStyMTVreDRnOWhHZUZocWU1dy9p?=
 =?utf-8?B?ZkZXYm5HQjk5SG8rdTQrSGNaeUVmUDlEOXRzUGpxSUhGekNST29KWUpzRWc3?=
 =?utf-8?B?dGdEM1dKYWNyaERyeHJQaTNuOEdnQ01SN204WXFXR0xjRE81aEFWSUVWSUd6?=
 =?utf-8?B?d2h4cDczUzU0SkVxZWFoaVNLZGpKREdaYVJpSEVvMnQ4VkNPUWZCancvK2o3?=
 =?utf-8?Q?CTx+YB+iXp7KIYCWYZBPzX1RFXLPOcya3DulhS+s+s0IZ?=
X-MS-Exchange-AntiSpam-MessageData-1: SxX6KDPBOjOL6w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2b8c2d2-a63f-491a-a80e-08df5c189913
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:34:43.2969 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RW6zUy4K/0ia1dSBO6HPAAb9VLkduz+ZgW4+iRurxC3ZpXArRcB350hmYpCosjYbaZgGJIPh697dCf+q9KRLpg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8234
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

