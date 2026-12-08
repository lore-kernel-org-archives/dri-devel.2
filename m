Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8D7606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=c80mi5WC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 054E310E6DE;
	Tue,  8 Dec 2026 14:19:44 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010013.outbound.protection.outlook.com [52.101.61.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA3F210E6DE
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 14:19:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v0nKEjVyQwUYn+o0jaoa0CMbYAPoVrAWaVGjmtFDOf6htr5lnCVTL5nMqgJjA5xA5Fa1o4DeLNNvQy7uyH6u5MbwHjt9aR+IbkHwOcxcMiMcbbLJS/97w7YVzPRgzwDr9p2FkJGYZygbq7kO8+XYqu6t34z1QfoJcxyortYe4xiwWxtKBvv71A3E1E93yoUx4wYGQHz+ujPHq8t4Gshe3RScleVs+jHEqcRT/dMwUKs3G31KLXa51w577JZZZyQQ6giHda4cJ85/x2kJiwzr9Y8El3GTLtnCeX6H/Gor4nHwOB19+XQ28EDOaojCFyL1Q8Td4I25nVxh1M6uMxO2xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R/NyxNfs1Y8ejlhjeopbWfpD2V6gvpt/R/cbJMuAEIw=;
 b=GsrGuNyJn8DZnhboT91clraj1Af9V77fAz1ppUFa7uf7lhTeEIFzPAKweu668aBb/oOC2mTY0WxY3DzvdRxe4Tl3M/Dqypxf1kzoxLXjwvaeu72oQ2/uVO0Bb2RJNu2iaz2lWOtAjVkVXB+ZeQD50NH3qIjIQ+myT3IPgy8FXX/qBufjNtzNyDvaUqOjO6//wb/mEKO3uH0tF8zwJQR4DZMxHI9/tUbdaj+Fsz5IJB7Wak9q5+hrxMamomWipLCn88QAlkiPbcKjR5k8L6jB5fzXW4fOpnx3EnsUcM1lbwrGPbmUGYQfUUzPa7cMD9PkTv6XEshSbX0D7XW/QSacVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R/NyxNfs1Y8ejlhjeopbWfpD2V6gvpt/R/cbJMuAEIw=;
 b=c80mi5WCBVVJFq3YCdUgbRimQjZdtCtD88sFH40dlJ8O9czZpYJMG+In/HNUQpy50WYUtksxuG8TJSlXdfzI2QMBPNAVIm0+H8bOAe4DqWcX1iJEDd8s4lSocaq+77Tfge6R14AUg5x4a4eprEVhiL3SifNdvEPvBkr3zj2GWrPX9+R6RqTKhTjdCi4BtYwGE2DAt5JvlqxtiYJvg2nbPrgrvs8LHRYgGiIFh01TUWEYEMek36JF/zrxCNxsM1W17D36sx457cJAOaKxYQc0NWWfD0OuXhFEIV2jQlyiVB7u5VkAr/kColuO5DUrUakVJKK39hjdPsP4wn6cLvvqQQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4SPRMB0040.namprd12.prod.outlook.com (2603:10b6:303:186::22)
 by CY8PR12MB7707.namprd12.prod.outlook.com (2603:10b6:930:86::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 14:19:33 +0000
Received: from MW4SPRMB0040.namprd12.prod.outlook.com
 ([fe80::c804:9fea:ed28:49ac]) by MW4SPRMB0040.namprd12.prod.outlook.com
 ([fe80::c804:9fea:ed28:49ac%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 14:19:31 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 23:19:28 +0900
Message-Id: <DNFF0QTH8LDF.19U1486HZMO7R@nvidia.com>
Cc: "Yury Norov" <ynorov@nvidia.com>, <rust-for-linux@vger.kernel.org>,
 <ojeda@kernel.org>, <gary@garyguo.net>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Yury Norov"
 <yury.norov@gmail.com>, "Boqun Feng" <boqun@kernel.org>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, "Greg Kroah-Hartman"
 <gregkh@linuxfoundation.org>, "Jakub Kicinski" <kuba@kernel.org>, "Alex
 Deucher" <alexander.deucher@amd.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Jens Axboe" <axboe@kernel.dk>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v2] rust: bitfield: implement compile-time bitfield!
 overlap check
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Boming Kong" <michaelkongboming@gmail.com>
References: <20261204034830.117532-1-michaelkongboming@gmail.com>
 <axQVXbwbR-U8aMIp@yury>
 <CAPmuOwBgk9Nkvxw=oHfr9zXwzS3NWSNvSM6_5G-Q9Ji6w6D2uQ@mail.gmail.com>
In-Reply-To: <CAPmuOwBgk9Nkvxw=oHfr9zXwzS3NWSNvSM6_5G-Q9Ji6w6D2uQ@mail.gmail.com>
X-ClientProxiedBy: TYCPR01CA0125.jpnprd01.prod.outlook.com
 (2603:1096:400:26d::7) To MW4SPRMB0040.namprd12.prod.outlook.com
 (2603:10b6:303:186::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4SPRMB0040:EE_|CY8PR12MB7707:EE_
X-MS-Office365-Filtering-Correlation-Id: 5302cacf-a453-41e1-ada6-08df553646d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|10070799003|376014|22082099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261026121527099003|261022075727099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: qPzP+DE4pSJpa1G8czRhUtDL31KuXEZ7JmjsuAXEusJufh2LmsWKejZLYK3QraXIFxqk4sdx8xr0y86AB40tK1jjUHVxDbSVYOhztwbDDGJ5L08Xb+NeNPqRSWwua4fIhGaGmXjHzHjPWMlLim1F8Oaompwz8CtYg/sX+eGPTJXyxlGGgZWIKhcDahfGW64VJxfl1MyrWblZyGGUiHmejI/hFt5TBO7VU5nk0ciP8NjroVJoE0njvQwclyQN164JpllyiOW+ij1ZgPITwKf7osXCWzG+GbTmWWfxtSVi5djkTfGEl/KMf1is/L6HyMy6J/KXURfnIsM369Tp/joviX+EAoveOVE6aoXFJMA28ovo7G+80/zGF5XKfsOx92GKaWb7I/EaXUaEPbqJ1sHRzS2y0t+qQi+INtpp1EwqLhbEhanFSBM3Q+dkwZmzWQ6go/m5/LdFrZjG8xvJNZQLv5ZPkqmRmuRIKcRbR0/J5SS5khql9jLb/EtDsgADGKfe+g45AgGIZ8Pwl6UCmaPwpyrO2BKcQDFYmmVQUIOqKyAd7nG6DQZBivBYU5ijx5ymj156+6r/Ht/Xr+TmQJf2YM5+yRw0ujFuV83z0ZMZZPukfF9g/XEbdlpiHtPMRjOppDeyrwqhbYKui53FUibgjgDrMU+FJSEcFqibqMOpeJg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4SPRMB0040.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(10070799003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261026121527099003)(261022075727099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YTZwTlBlU3pYMTZORGJLdGxSd1RsVTN2WnlHcG8yUG9MZ0E5WHJ0WWVVeXVy?=
 =?utf-8?B?ejRWaWFpaHlJS0kvelU4d0RodEozdEk4TTFsK1VkeEwvV2hFeDl5NWZZL3Fy?=
 =?utf-8?B?Rjk4cmIrMzFXYWw4S3oyQUZVcTI1U1lmY3VxaW5QNU12OExSb1ZhWDROZ0p3?=
 =?utf-8?B?NWhLRTFjSENPU0RzbmtrT3B3OVJDd1dZV3VZYzVoVU5jUlVrTE42RE81YTAv?=
 =?utf-8?B?S0E0MFZML3A0cU1zL1oyeVZQQVI2TWdtSllBRUNjdHZEN2ZUU3MvRHpYelVh?=
 =?utf-8?B?MWRaRzlsa2hHc3E5NVV3bjlnL2lsbEU4aW5kdkFpS1ZrVWpiQVlzdjFRNm0w?=
 =?utf-8?B?aEtLSTJqdUVOelo4alpYRisyZVlNYzdqQUFDUjd1TERxYTNBdXNWK3hmdFgr?=
 =?utf-8?B?d3ZUWXFSNkVkbWlSYTFPK0F0bkdqcHZNV1RoWTNQZDNhOElBbFdhRUpiNEpr?=
 =?utf-8?B?WGJnTExEUkdlK2pPVFl6MGZJMkFWeTNOQjlBdmd0cnU0UXZheFk2OWtlMkRw?=
 =?utf-8?B?Q1RqbUlqRCtkWGdIaW1ObHhLSjMvWGR3SWRmcTdJc2dZRCtpUEVnTysxbGEw?=
 =?utf-8?B?bU1SMWxiZjJVV3gwTFZxd05WVVpheVhCZ09pdjJ5Sm1lSHloa0IzR2pLWnlI?=
 =?utf-8?B?bThrNmM0R3BYdW9EbzI0ei9QdnJHNE1EaHBBb3RtaE51eU1EaVduc3hGMVM5?=
 =?utf-8?B?d3ZXdmhaL0VYVVk1dlZHS011U1lPYm9PS3E0YzlVbzN5TVNSWXRzMmt5ZU1j?=
 =?utf-8?B?bndoUDcvdlJwQkpkYzBUbFZ6a3c1TDlTYWFtdURWM3l3bzB6K1lVeEQ5Ni9V?=
 =?utf-8?B?Mjl1Sm1RcWxKeGRIVWNROXorZHJ5RnUwU1phNnVuMDlzdWpJUWpIZmtyQVZR?=
 =?utf-8?B?ZFRHczk5ZGg3YVdXOEF0Vzd5UVNaazBoVXJrVW1Hc2FQcnBSNDdYWTgvNCs4?=
 =?utf-8?B?ektobWlocEFCNlkxYXp0SklwbjUwV2hQdEV3UDNqRmR3dWN3V0NCOW01Rmgx?=
 =?utf-8?B?UmtiR1dPbTRnMkJKRkQ3WHVyaU9ibEtndE41Y2Flc3lhWE5XVjRhcUpkYVl6?=
 =?utf-8?B?N2t1OGU5ejg2b0NvMDNPMi9XQ2tvSGxlOUFYM2J3RzZxeUo3bXd3amU5cFBT?=
 =?utf-8?B?UEJRZ29rZXNxMXRoVlZNaEVBWlhsa3lkNms0TXNXWUg5UWJObEJTN05SOVB3?=
 =?utf-8?B?cDU4VHE5TUdFa25FZ2F0ZXg5Nnl6RU1PN3pWd3lBM09JSnloeXdZdFhadU9U?=
 =?utf-8?B?OHIwcGVCT3djZmwrQWVpNU1oV1YrRm4rRVBTUytGUjZ2UFFtaGpCNG51SEtq?=
 =?utf-8?B?Z0h6QVlVOG11aWZ2bW85L2pvUml2c0lXOG9EMWZjSnViaWdLb2ErTGozZy9B?=
 =?utf-8?B?aUNTSk13K2RzQTZJNEJYbW84Q2s5TFpxOU4vSS9Kc3F2NXQ2Y0svY0lHSmdP?=
 =?utf-8?B?cDV0Wk90SmxLUE5ScVVxakVDNFF0SnYwTnhNMHYrMzUrbWthQzl6WUNsNW5D?=
 =?utf-8?B?bDMvSC84OUNmZzBVbitFZ1BldXQzbnFoOTFyZmtQSjNZbVQ0MFoyV3crcG8r?=
 =?utf-8?B?YnBhMmxHekl5SGM1M0l0WGxuQkVBdThpam5VbmR4TkowZ1J5dS9jZzVYQjFa?=
 =?utf-8?B?K0pPd0xSdDU3Wk1hUmVwYWxJdDhxMjBYNXl4U2RQbEtmUUpRelFEOTJmaUlH?=
 =?utf-8?B?Zk5iM0U2V3hPT0o2THlmK2kvMTlmS0dVQzRJNVhsR085c2xVeGN5eEFyYzNH?=
 =?utf-8?B?MTIyMGZuMGl6VTdOYTJDTEZNM2J3MEVVS0xzb051a1dHYkpCM0kzbXJyek45?=
 =?utf-8?B?eEllSHFrdXVJL3cxUThpTkJPSkNkVGxhOUgvNlFKYWlBOTQ5UzY4b3hUaDJV?=
 =?utf-8?B?QjBDQmd3Tis1UHl1TUlOU3FzdCtXaU1vK2d2VjZUaGwydG9XRjU0MUpuSmVw?=
 =?utf-8?B?Y2I1cGUxZ2JnUE9Zd0w5ZHlUREVJQTFTazd4c1hlYVZWSGQwWEFBYVhhZ2lK?=
 =?utf-8?B?Y3ZURFEwcmRnSTBFNk05aXFqRkl4bnczU09rSmYyWXJ1S1BHUVFIeGNhQUoy?=
 =?utf-8?B?T05WOGh0YSs0eHZFdW9GSEg4MmwyUHlDSWF1RnRCRzJ0M1orTzNYVmdPbXIy?=
 =?utf-8?B?clRlYzU4UkdmVkVJN0VTZ3BwWDVXYzhxeEtuMVNNMWpCaEtDMm1VYzZpV2ts?=
 =?utf-8?B?VE9RZGtkTUVkYThPM1NWN21FL01ZM0ZlNkN0bjhvU0VveEVoamRLNjkzbmUw?=
 =?utf-8?B?eWhSbG5ZYkRNbWFDbGlDcWgrM0VYTytNVm01OUN5UG1jQXgyT2JNemdhQk4y?=
 =?utf-8?B?aFdoNlp0SnJqMHhIZVNBeTFoNnNsQ2UzUlNGNmFtLzNTNjFTL0VjK1A5UDdx?=
 =?utf-8?Q?MXZ5T8qUY81+Hv8Ss7YTmy5BYto3X+L7ef/49Jf2hjVz+?=
X-MS-Exchange-AntiSpam-MessageData-1: mvMRiqgER9z/YQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5302cacf-a453-41e1-ada6-08df553646d2
X-MS-Exchange-CrossTenant-AuthSource: MW4SPRMB0040.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:19:31.5705 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KVHx2mQX90W0vgviSHDcVScxMxb0j7psvVwaqI11AhUbHzuiHX0z/op4Hd+ZwjJ6yAC0+aBbfV+yg0vBA96m6w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7707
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

On Sun Dec 6, 2026 at 1:42 PM JST, Boming Kong wrote:
> (Resend due to html message)
>> Unfortunately you ignored my comment in v1. Repeating it here.
>>
>> This is not overlap, this is embedding, and it should not require any
>> annotation. If it's overlapping like
>>
>>           53:8    table_frame_sys =3D> Pfn;
>>           32:0    table_frame_vid =3D> Pfn;
>>
>> then yes, it may need stricter rules.
>
> Sorry for not addressing your comment from the v1 thread. I agree that
> it is more reasonable to exempt embedding from the check, and will do
> so in v3.
>
> Regarding the choice between #[overlapping] and the #[overlaps: foo,
> bar, baz] syntax you suggested in v1 thread, I'd prefer to keep the
> simpler `#[overlapping]` for now. There's no place in the current
> kernel tree that has real overlapping fields(the one in
> mm/pagetable/ver2.rs is embedding), so I would keep the syntax simple
> and extend it when a real need for it appears in future.
>
> I will also add documentation in v3 documenting the difference between
> embedding and overlapping.
>
> Alexandre, Gary: please let me know if you disagree with exempting
> embedding, otherwise I'll send v3 in a few days.

I understand Yury's argument, but I still think that both embedding and
overlapping should require tagging. The reason for introducing tagging
is people making mistakes when writing bitfields; embeddings are not
more protected than overlaps in that respect. Say you want to write:

  15:8   high;
  7:0    low;

And inadvertently input `0` instead of `8`:

  15:0   high;
  7:0    low;

... and you have an unwanted embedding that goes unnoticed.

There is also the fact that 1-bit fields are very common, and for these
every overlap is also an embedding, so that's another class of mistakes
we would not detect.

In practice, we currently have 2 structs with embeddings out of 234
bitfields/registers in the code, and zero pure overlaps. This says that
embeddings are actually not common, and that if we don't take them into
account then the proposed `#[overlapping]` tag would have no user in the
tree.

So I don't see the benefit of distinguishing between embedding and
overlap and think we should detect both the same way.
