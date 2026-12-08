Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72DA606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZoGkK7J/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23C6410FCB6;
	Tue,  8 Dec 2026 16:16:19 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013039.outbound.protection.outlook.com
 [40.93.196.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCAFC10FCB4
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:16:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sp0G4ywfb56py1M0LouqmrK33C+T2WdInvPNIeHKF9qgVjlhPGDGS+mHEjD11bFuLxGm761qQIZqGAQMMzKpeUJkwZFqGIM7eSEVOmOLPAjM5r/G4e4Weg9oLtg+6vzUT7rGhJ0NPbRtv0hteJ0NdqpV83Qgu+Ajn7a4ku6EnFWIJ7WU5OXaSmwS8NHCxBmA16tnTsBpP0Sw9e4i1hT+LqKOUb+ZbyJuzXUQcTZ2sEbNLx8OA/siQRWstZvCaCElhmbKyLslrtMnGT7ig6gzNs1yLkNwx7cyJqMa1v0kHu3wr4rbsFA6JYzpU0E7DRok26SSqz4ZK370jU0C9Esx4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1NfqBJF/2WIEzDqx17pgXbHsYSUXVuJ1vOgwXWmveIE=;
 b=WCWojFpphuMX3SUaOWfmAZWki8VPn1/Evz6Mq77FWOXTGIkE+u0BC6XOGV5HSzZpIOgzKS/ZS7nZ2TRorPQNGxwPxGkLH4EVVGNjArkmeqeKKMwkSeuATqy2mI6bovQfjwkoLrtMlIJfSDBNvPEoTiDDDheDQzqRLptJEUNT/z3JRnk7pR3T5mhProv/Y3/dWCJ71WZQKxk3wBl8ERZ+//I27wqtQI4e8vRQTs0mwyddmoO8RKNw48lH2nCTvrarWFiqcLzIiXLB5vNhUejf/15K6LsqRHMkfs9AxbOnX8OSIU2mKsWWJd2uFM4S9U8AHZli+e5bcN7kYyRoR8ysbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1NfqBJF/2WIEzDqx17pgXbHsYSUXVuJ1vOgwXWmveIE=;
 b=ZoGkK7J/u82XRGClD5dHqx/NTnzooh1+kMknXn52vsOXiQ2uL/wYtgpdsoc8dPjc5Xj6Cj6Sn7dAmzmi7ydVPPro1Z4/Tb3Ryt3Gg6VjDm76KcOr/WdZFsLLrKS+0TyVj09FcgSMdSdZtLx88hb7VnirWCfIk5ZlApRrt6s9Egt+YF+xTXDddXPvq9o2C8fl1NCLH9gkJxrPWrQRptDu7fJXCH98YafGJvHTYThJs0tpddEFvZ7sL4yhzEsKjbEQ6Z2BiabaznbeioXfYJfbwc8oUlf9JGjkiEbRdLDclvYg8NNJnjK7+4axxFu4azz/g+31kVE1t9KjN1CMQ28R8w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by LV0PR12MB243158.namprd12.prod.outlook.com (2603:10b6:408:3fc::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:16:08 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%2]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:16:07 +0000
Date: Tue, 8 Dec 2026 11:16:04 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Alexandre Courbot <acourbot@nvidia.com>
Cc: Boming Kong <michaelkongboming@gmail.com>,
 rust-for-linux@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net,
 Danilo Krummrich <dakr@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Yury Norov <yury.norov@gmail.com>,
 Boqun Feng <boqun@kernel.org>,
 =?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jakub Kicinski <kuba@kernel.org>, Alex Deucher <alexander.deucher@amd.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Jens Axboe <axboe@kernel.dk>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2] rust: bitfield: implement compile-time bitfield!
 overlap check
Message-ID: <axgtRAuj74s18vxn@yury>
References: <20261204034830.117532-1-michaelkongboming@gmail.com>
 <axQVXbwbR-U8aMIp@yury>
 <CAPmuOwBgk9Nkvxw=oHfr9zXwzS3NWSNvSM6_5G-Q9Ji6w6D2uQ@mail.gmail.com>
 <DNFF0QTH8LDF.19U1486HZMO7R@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNFF0QTH8LDF.19U1486HZMO7R@nvidia.com>
X-ClientProxiedBy: BY5PR03CA0008.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::18) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|LV0PR12MB243158:EE_
X-MS-Office365-Filtering-Correlation-Id: a1474a01-4e09-4191-dc84-08df554690a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|366016|23010399003|1800799024|10070799003|4143699003|11063799006|261009223027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Akw1jwrFQrJd0k1vfsSZNMXjTGpewFOCtlxFurn/XWVsdOvtwLYDPJGEGWt0IssAryBHG8w8WRHTvLTm7zbCCIOdSGxbnqHDCZ49XUrBbKzeSrZAtLX0Iv2pa9oKJMgSplYFym+gyGHzYYnOqHM9ZbpfLrWchE/07ZvZFByyqvrFCisv+7pi4p1wHPpOlnRblKYLwzWYg3/OQ6aqoV6UN1MjrXuxepqw1zxU5KhZpQyIBundYIgVhmllbKo6lw8Zf8Dh8jwHvJvBrwnor0rRHAFn9Sg3enstL5/RrMHMkj6gRDD9iWyRBeB8SD07Zqftc6km3Wv05nvNfp2v/agKyMZTG2XtcVjnBJal6pkeX9v6UKOHXw3feDO68L210yxJ/jFLaxYgjrgXPlk7cnuvqxo9LV/4AxpNWEiTUrryygVzpqgIOScL+ExBnhWUJUwl8toPNZRsKc/SnilNy98qshjtYNHCn9x7J7ZCo3kvRq0XRU9VRIyyQjANhG7UB5GH+YzI7KLZTjbwwNNQu3kZnsl/87dV68XsWuaYmirHdCxdcSZBN8DqOtSTwHnMCoGdl2WChyjqaY+sxHEk+6gHKCbwbT5LD9eMINduJ0gTmtUY1y+y5MMayW0Ulwm3++SrMlxMmx4npCtPxGQWFDgkY8YvCU8rPDEgRiiPwrbdcF0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN6PR12MB2814.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(10070799003)(4143699003)(11063799006)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MpC07Rtj3eafpJosafklbB+Uf5GLFKrHYTZsQ8EM8W3qUfieReVSYT33nV3U?=
 =?us-ascii?Q?Wx3e0OkZMZy6I2iX65nOEmYm5AE9uvL0X6YngW6P10W4rjOkrDlt2VD3+gzs?=
 =?us-ascii?Q?Qegrk4dfwmvbiwLr2krPS5X+NpTGPr7IMuITzrSesCBdSd54J523aja4PSbL?=
 =?us-ascii?Q?okUBphEVi0vEShW90Yf7rLQuf70BRc97KqcVeSMWd1cNuSNCr4u3Bza7jqv6?=
 =?us-ascii?Q?zE/WBRA0CHey1Emlp8I17kT772nH5JLXJP6ir8Vm9PCdBt38P2kdpAh4aK3u?=
 =?us-ascii?Q?q1Tj7DrQmo8DY+dsL/f4XuBPmsVGULYMjiJdh3mR1NvTwilYtqmaowlgMDz3?=
 =?us-ascii?Q?vFgXMBhJ9o/dudgx324sJlspqLe4rXV28/FgyRmmzJma3Dw5GbC8iK2lJR7v?=
 =?us-ascii?Q?B8Uzz6jxhQ++nZDs0ict5BMJcmF28KVUw01Y9n8ws9Q3CwllBByVSz+Fr7vN?=
 =?us-ascii?Q?gm4G1+wHSguFciHwz+mbOrIDf3smp3mdaHGjXZAYvTnctMbhFkkr3IuFBUC5?=
 =?us-ascii?Q?lbaDVirN+ZM3BVh9Zg5DJQnCqYlDILgfZ4dUhl99FwLPrLse8GL4ptOZQJVN?=
 =?us-ascii?Q?hCPlrUvA1vKXY6Vj8YQSMvR8x6rS7/6/DDt4seJnjho1w6ryUU90ZOAPywBy?=
 =?us-ascii?Q?pk0jtHsYK2VsiDApBrkcguEIJFhkOSABx+y7cOR9sb1QLasiHyW2oZmpCasP?=
 =?us-ascii?Q?nzEBQxC3AmPJtnGYp8vImtiOrUnHHa+0uG6n61MUqciSrdhEDKhQ1lwgMwFm?=
 =?us-ascii?Q?mw26hBrllav8J+qcMT7Pb6QCz6YVWDteWi/iQyA7aQcqfl7tuhijwNNf3dHB?=
 =?us-ascii?Q?NGWuWvCMA08q9kw20T++fr9CDeuwxVv5MDIPMZptMkqY8Ta5a0VFQ7G05+VL?=
 =?us-ascii?Q?bG3IRxk1wgbusIiam1Ztf43hHZUhoJDt1rub8EREFVUnr6uVA6Bxi2XCgLSF?=
 =?us-ascii?Q?2P68c5VTryhykDiIUJqcy4aJd8/m22+WUpSAzO1x6R7XjJT6ZRAED3SlhMFz?=
 =?us-ascii?Q?5nTYvxUGFOdLYZlOx2cxQ4DKBp60MicFvmyKOAMp4GSAAa7C3HcLEIBZwN9I?=
 =?us-ascii?Q?1XFFbRIs/ibTgyofFBpUR7mp9RcRgJ5Q6sVEr1aNjB0qWEEBPipNwHBq00k3?=
 =?us-ascii?Q?N0f9ynyVCp5ggd5TF55BSKh6/zWhNxCE3NbrPs6TkFPonXbmmCrQjZLVFkXv?=
 =?us-ascii?Q?6NFpH5gHFM34l14+GIaaxRoTVyh87BwBWfcImlZoAdzyaA+wL767QAScfohq?=
 =?us-ascii?Q?5ML4aWp5pVysnTyIKPimGFOlcaoal6g0uIFQIXfLTG7HG2x18e4lHbYsoYzw?=
 =?us-ascii?Q?WzEAGw7SN7Pjh4USOVgPR3XbqmaS7ardzsEorOMV5Gy8a433vkbhazIRDzYs?=
 =?us-ascii?Q?EmeUDC8ne6oEiWdm/mTOsu3WOtRNZApDuM+NJZc8ZVbe6gvv8xCejVL5mi8u?=
 =?us-ascii?Q?QOP8BHa9Cr43AF1Hmqmn+/v1duMyQ53qughB1tXZDBpoun5N+nRz2LK+m1f2?=
 =?us-ascii?Q?wac/un/hhXGOGNtn6SW6smcQcKI6An10uLbl/T9LxllTvgRC8kdQ38NfzqY3?=
 =?us-ascii?Q?/cGUgSjw170si2azin7vp9ozzO+D0Wdwu5RpTyyvY7K50ggfclzzKXfwupT1?=
 =?us-ascii?Q?XdiT/ayDEFshR3L8GKKntJU9v3/HYOYPoS3iATPyKJcyv/+43ZlnPhYsu+/r?=
 =?us-ascii?Q?2zOUikFvdnQj+TPswmDxXIWm3wAY1cT6DyIGeSPfJUId7mIr4w0AFq3y5fqG?=
 =?us-ascii?Q?+25Rg1ky7zL4ldfjxnBdVQ645oIjD+y27HYTzkSARYI4m1SgKh50?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a1474a01-4e09-4191-dc84-08df554690a6
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:16:07.7147 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +AMVj3coo6T0sAYZCSxqYpolvHo7WfHBGCkiOyOr7mgNI5RA5ap0B519+pro0sGjY8BDrry3LhhTqAa0U0a3Jg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB243158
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 11:19:28PM +0900, Alexandre Courbot wrote:
> On Sun Dec 6, 2026 at 1:42 PM JST, Boming Kong wrote:
> > (Resend due to html message)
> >> Unfortunately you ignored my comment in v1. Repeating it here.
> >>
> >> This is not overlap, this is embedding, and it should not require any
> >> annotation. If it's overlapping like
> >>
> >>           53:8    table_frame_sys => Pfn;
> >>           32:0    table_frame_vid => Pfn;
> >>
> >> then yes, it may need stricter rules.
> >
> > Sorry for not addressing your comment from the v1 thread. I agree that
> > it is more reasonable to exempt embedding from the check, and will do
> > so in v3.
> >
> > Regarding the choice between #[overlapping] and the #[overlaps: foo,
> > bar, baz] syntax you suggested in v1 thread, I'd prefer to keep the
> > simpler `#[overlapping]` for now. There's no place in the current
> > kernel tree that has real overlapping fields(the one in
> > mm/pagetable/ver2.rs is embedding), so I would keep the syntax simple
> > and extend it when a real need for it appears in future.
> >
> > I will also add documentation in v3 documenting the difference between
> > embedding and overlapping.
> >
> > Alexandre, Gary: please let me know if you disagree with exempting
> > embedding, otherwise I'll send v3 in a few days.
> 
> I understand Yury's argument, but I still think that both embedding and
> overlapping should require tagging. The reason for introducing tagging
> is people making mistakes when writing bitfields; embeddings are not
> more protected than overlaps in that respect. Say you want to write:
> 
>   15:8   high;
>   7:0    low;
> 
> And inadvertently input `0` instead of `8`:
> 
>   15:0   high;
>   7:0    low;
> 
> ... and you have an unwanted embedding that goes unnoticed.
> 
> There is also the fact that 1-bit fields are very common, and for these
> every overlap is also an embedding, so that's another class of mistakes
> we would not detect.
> 
> In practice, we currently have 2 structs with embeddings out of 234
> bitfields/registers in the code, and zero pure overlaps. This says that
> embeddings are actually not common, and that if we don't take them into
> account then the proposed `#[overlapping]` tag would have no user in the
> tree.
> 
> So I don't see the benefit of distinguishing between embedding and
> overlap and think we should detect both the same way.

2 out of 234 is roughly 1%, which is a lot.

I'm totally fine if you implement that on register level. Doing that
on bitfield level is simply over-restrictive.

That said...

There's at least one in-kernel example of overlapping fields in the
NOUVEAU driver:

 #define NVC36F_MEM_OP_C_TLB_INVALIDATE_PDB_ADDR_LO                       31:12  // only relevant if PDB_ONE
 #define NVC36F_MEM_OP_C_ACCESS_COUNTER_CLR_TARGETED_NOTIFY_TAG            19:0

And much more in non-gpu code. My AI found over 75K in-tree examples,
which is 1.06% of the individual bitfields covered by the scan.

For the hardware register described with GENMASK(), the number of
non-disjoint cases is over 7K, or 0.39%. In C (structures + unions),
57% of structures have overlapping: 12,669 of 22,163.

Thanks,
Yury
