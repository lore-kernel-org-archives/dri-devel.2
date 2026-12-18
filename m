Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D633C606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 01:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QMoXnGs0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A60310EAD5;
	Fri, 18 Dec 2026 01:33:27 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012005.outbound.protection.outlook.com
 [40.93.195.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B12E10EAD5
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 01:33:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kqBxXHbG42JHthpUc4xsMrKGqp6K4hdYSSPxuNvgsCavaXwg7XW6PAFyWwqdexRc9uEKNmncYr0j6w91qYtuC66/BQ5LS9j0RoFUBQs87RrEo2MGMBuC2I94vsS4sB9Hjc773fteg3FQPY1hsWkrNFvgoVCFkyxurZ/pPA0acH04IahWc7LAFN3TXuEQpGQFXIr0V1uDtfjF0AfCtL7eugT2go85FHe7K47eWBfq/6EuAZjFgNBnLO4XqbW3UGQLnlIjq0YPyZhqHgCD3vikPBJvLwDJ+vMzDeWl2vBpIRqY1kweRVGjcNRv1V2Is5jKqsEm+BDcRQNw2lq2nF34gA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qz0g1Ry5jLshds7f1KOck02aXo622nq4h0diF/6x3E4=;
 b=wvmYkc2aMyyzlk1lfi9FCvjpQPKqacacCxJuNwe8rmQNaYBvGQW2B+TOg9e77wQch/wWzoRI93FFSDO48Q9ifo2ZKqqceuPCgDNEpRjM/y0MYD440/tYNZoVo824ZfYdfPKbbDBpX33nwoGBxUZ9dMUtOi8sDw0H69a/CdBinSPlEDrEcF60Oh7b/QcxuLLR9iu7EHYl4W4dnCjsN3U3j5KULkWEzQHKtaR7gVnocYh7cKFY4SDmGMfrrh2KiSKZ1xX6UpCDZP8/sbiWyw7i5KZZBzkDXxfkORYW0h0ekUAw0XMq7z0We1nleQ3bczT1UVQk+8TXa7U8eZUMOnpIHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qz0g1Ry5jLshds7f1KOck02aXo622nq4h0diF/6x3E4=;
 b=QMoXnGs0eZO1p2mLuDV+pEVbpILKH02TodC6ve+8+hFJgeakxhnqKtwtzDtOLWgC5pGN1qU5OshHf1ou2T/i6Jh1XDPBDXtHXBVEg6/9RcdQhAio+710u1/v+UXj/hcn7P2Xko9UGr2XJp4nFpYueWi3VdPsHQliLO/yHxPhk0ymFHPB4Gie8NitCGA1KrZfgGoh1A0w/v3Yws2QbjKv4wWzu4nQ0ZG6k6fXvSIcUuFDCqWpIp95MnTG1IJJfqAqa0BltLDH/WqSjENp1Gq6RRZ1aNz5v6IVmqbXpWui1uBsVUy6PiVECM86a42oJ/DNhKmQSwIhHGEaYB6uuTCbSw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by LY0PR12MB903988.namprd12.prod.outlook.com (2603:10b6:404:214::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 01:33:17 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 01:33:17 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, Björn Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, Onur Özkan <work@onurozkan.dev>, Alexandre Courbot <acourbot@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Timur Tabi <ttabi@nvidia.com>, Eliot Courtney <ecourtney@nvidia.com>,
 Zhi Wang <zhiw@nvidia.com>, Alok Kumar <alkumar@nvidia.com>,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
References: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
Subject: Re: [PATCH v4 00/18] gpu: nova-core: switch to the r000 GSP firmware
Message-Id: <179755758060.992955.16197277139495745287.b4-ty@b4>
Date: Fri, 18 Dec 2026 10:33:00 +0900
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TY4P301CA0030.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:2be::9) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|LY0PR12MB903988:EE_
X-MS-Office365-Filtering-Correlation-Id: af29de45-18b5-4758-57f9-08df5ca6e403
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|7416014|23010399003|10070799003|366016|22082099003|18002099003|921020|261009220027099003|261026121527099003|261009221227099003|10067099003|260925022911599003|260925021311599003|261021123027099003|261021121427099003|261102123227099003|261009223327099003|261009223027099003|261102130727099003|261022105027099003|261028144727099003|261026140227099003|261009221727099003|260925021911599003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: RsKBGqUC6TzkTKIKl7nxD7n4orG4sFuFqesuW1nYzl6ZPgrpLxXi7onFY2hS+cpbVxqJKA9isxgfXepVu9rPOrf1hEAyL76hTNUcL4PHvpBYTvItdgODW0p6WV3CzVB4P6j2aDcZ5+d9GgWlFYMH6FdRjYL3eLW7euHtmpRRwLd0OItE6LP7Lnn5gk7i5Gq+0Kclj6dX5MGauIvJhTLEkzFTWPJR0w27QQZynESUfUSG4/CdNAIbNVcu+eQx5xM04tDpMtvEXbKjyHpR2IFHKN1LvdnE0bG2GtKy3kE7YN9dflJS+vtAVw2Jq79yUuP4P0Asoyady58VxY4Kcb4Lkh+WwW1+NAcqwW8qqtAMgutBa1d96sjTMUzUAW9UcuWThTOQ1k3UVRsV80i7ug9sVU1C58qS7kAThUtvtTBXZBzssfu+KlPRPWU69nhu7576iUEU5gJY2xPXhF5HqiMpBqjTsyH9cHWe6pAUcC4XpdDPaLHRjS0sW//EXRJMpVYuDNCgpyjcsupY2bIFNhH97VKmT5kPWMNOZ/WyS+H0uvommN6zaSV4gh0cfmp7Xx/rCZOix1251O5aZvdgoxArML43F9nCmIN7O6vO6V8Ji39u1NOkJX+WMgAkHiryV6ByiZHbJxJ+3abHcCvZ1Y0zuJyu1oeldKoZUitIVfJxi5P1468SxZpMwLzlX5nP9IXMa5H1VSfdVD0FOWT8yIrqDQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(7416014)(23010399003)(10070799003)(366016)(22082099003)(18002099003)(921020)(261009220027099003)(261026121527099003)(261009221227099003)(10067099003)(260925022911599003)(260925021311599003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223327099003)(261009223027099003)(261102130727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009221727099003)(260925021911599003)(6133799003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RytIUEVqK3YzUFVKczdJYUpQVnJzdU52NVluUjRQRGd5dDZOWmFtakd3Ti9q?=
 =?utf-8?B?WmN4TTVUNDl5dWtZU1lWQmRJeUl6QU5VRnY5N0RmbTF5U3VncFZDZ3RvNkVG?=
 =?utf-8?B?MnBMM0dNbHRhbElLMDZ2WGlNYXpTYWdXbDllSlIvVmh1USs4cExPKzRMMWNM?=
 =?utf-8?B?blluN3RidjQ3c1lpa0h0a1JPendvWjRxMTVHZ2h2Zms2dXRneEJWMC8zQ1A3?=
 =?utf-8?B?K0Y0V2RBcjRqOVhZU21BZ0ZaUDVKV1FFNjM2SDZIc3lnZWplSGNCSFgrOFJ2?=
 =?utf-8?B?T0ozOXFjNTJ1OENHNTJCd1gzSHhrWlJuS05uSTR5SXdWSm41ZVYrb0s1RkNH?=
 =?utf-8?B?OG1LbEREaWF2QVBQTGhEcGRmM1IySCtLSmtwcWxKc0laaDU5UnkraWZKSndZ?=
 =?utf-8?B?TnRmWk5wclExcXlaWkN1YlFiMjl1WVRDUEtQS2F5Y1FYT3N2RmQzbFRzSTJG?=
 =?utf-8?B?Unh3NVF2VjBhU0ZVcGJTMVMwbXh1VllZUEFLeFQ0WUZGR0lOZFJuald6SENS?=
 =?utf-8?B?cG9yL091c2VKWWs2RWlnWmhEbHBnZ0REcnNGc1ZSa0sxWVorLysxZ3NCRGx5?=
 =?utf-8?B?T1VBd3ViTFNkdzloWHRSc1p2MzRpT1Y4bE44WFNJUXFFL2tRZG9iRFZma0Nm?=
 =?utf-8?B?QndtS0lnRHc4RldmMk11Zm00K3U3SUFGVFgrRmdxQlEzMXdIdkVoTXNnd0ZJ?=
 =?utf-8?B?Y3huUlF1dXJleEdwRjNXVUxYcDlEWk1aZ0FiMzVkNHN5dWRQNjF5N3FjOEYy?=
 =?utf-8?B?cVhCQ2p2RU13S3ZrT0NNQWxlOTBPLzZmZnBVSzhBdkY5bEpYcEdNMFVQa0E5?=
 =?utf-8?B?c2wrWEU5b2NmMUthZEpsS2MxUGIwUzVpR2ZpVFBUS0ZjditMZWgrbTRIYW03?=
 =?utf-8?B?emtOcEFGa3Nva3B3OS85VnROR1RQQm5YR0p5UkJic05NaVU0MWRLNkNiUFNq?=
 =?utf-8?B?RU9xeUpvOGNUejlBZWdWNGNIOEtjTmhYdHlVQWFESVk4YTkxVmF0N2V2MEIw?=
 =?utf-8?B?aml2VGp1VHFsejJQaU5SZ2ZsWEcxb2N0T01TWVZSTnY0MHJNSTJmcmUzUURz?=
 =?utf-8?B?SFBKS2xBNENXcFp2VVR6UXNFbzF4MWRWWW0xOUxTNVA2NEE0ZG1Pd2hGdUlX?=
 =?utf-8?B?RUdMdVV1Qnk3Y3RVS1RpYTVVbzZIb1N5cHQzSlpOcjNBNXNoWkpOd1lkR0lv?=
 =?utf-8?B?R0syam43MGdLR0FTdmVySDcwa1dDMnFvTjF4dEVXbG5iZ2RsUlN4Z2lEczE2?=
 =?utf-8?B?ajVzMHB0dzQydnQ4bHZEa0FDNUhHVDJBbG10OGREWG56SE5qMjhxKzhwYXhG?=
 =?utf-8?B?U0hBa0twMm5EUzV5ejhPUEZ6VXNwdzNSMlBsRTd3bTRwTEJZc1RxTzZjb1dt?=
 =?utf-8?B?dnE0VUtFdm5ack9JMG1hVnRPZEk4Lzc5eTdLYUNkaVdRb3UvS3JSaDdoRTNz?=
 =?utf-8?B?K0xXVnZoVHZ5b1VINklPN2JhWXVKbnNWbUtZaGVJbzg0VTEzRzY3N0IrUjla?=
 =?utf-8?B?M1pFUVJyRzFiWmFmYk5FMTNIQ1I2TU9rYm9LWVZieEZVMldySDlIZFh3ajNn?=
 =?utf-8?B?bmd4M2JhcWNyWHhFT3I2QzlJK2FKd3JsbEVCYlQxV3ZucUVwU0dxZ2JhQTRC?=
 =?utf-8?B?VWFHMmF3SDZJYzBQUlpaNmFncU1wTnNVTXozSGtRTTlRSDRiVmpJR0J3VzBZ?=
 =?utf-8?B?V0NtQjhTclpwV0RsYWZTRmtQVDVsZWhHOVB4KzZHN1A3UGo4N3U5QkV6SGZC?=
 =?utf-8?B?QUhIYUptNi9oK2tETHVSUk0zbU9FTC9NSHpHRVdYN2NLblUwa09JNVczUTds?=
 =?utf-8?B?ODNUUkhPdFIwNVFXbDVoWWRIMHRIblVMZ1gzakpzenRDSzNGYkY0bmYrL01a?=
 =?utf-8?B?ZWphYXB1eDZVNHBmSTZ2TFJ2NS9Pc1pMU1V1R3ZhZUVsNDhMY3Fkb2xlb3p1?=
 =?utf-8?B?UUtkSjd4QlRLQTIxcmF4dFRlV2dzWEVseTY4d2JWVU9xMDVCTmNod3NlV2Vp?=
 =?utf-8?B?SjFMeUJOWk80MjJIWVZyTWEvSTYrWFlOZldLYklmc20rdEZXamZibEFCVXd2?=
 =?utf-8?B?SWZlQUpYTjBtQmpzZnlvblNLMzdVSDFIeEFMV1dTekE2YlZ2TXpvZ3NPZFF5?=
 =?utf-8?B?UkdrS2lsUkZ5U1E3OS9Fc2xzaWNlWXYweDZuRUtKUW9xZzA1b2ZENGFpeGtE?=
 =?utf-8?B?UTNSdUxUdngrcXVqK0ZNZVl5WjJWVGZDMW1XZ0tzamZoQSt4VlQ3cnU1OFor?=
 =?utf-8?B?VzhJS2FBUDlDd0hjMlpIWXhqQm5vM0owQzRIbHF1Y3kxRjd6VW1ZQ0JHaTlz?=
 =?utf-8?B?ZFJpWks1ZG10ZFlCMldvc0FJemwvZDk1SWlPY0w5dDUvVlhJQi9sMjZBeVVz?=
 =?utf-8?Q?5XDGNl1kOuzX+LOL1Cyp4yqp121ysO8YGgS6YDw97tatP?=
X-MS-Exchange-AntiSpam-MessageData-1: DI7uBvnzMUP+PA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af29de45-18b5-4758-57f9-08df5ca6e403
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 01:33:17.4117 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IyNfuQatvqJaWNhFgnYU2/BNAU2JNG20F2oR7bZGZjqD7u5FHOYoQIXOMQOG1Cp1IyhNeTXu52qbA92/r0bBWA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB903988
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,TRACKER_ID autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 17:34:26 +0900, Alexandre Courbot wrote:
> This series completes the work started in John's r000 series [1] and
> switches nova-core from the r570 GSP firmware to the ABI-stable r000
> firmware interface (used by OpenRM 6xx and later).
> 
> Because the driver boots a single firmware format, the incompatible
> parts of the protocol (queue pointers in BAR0 registers, MCTP/NVDM
> element headers, GSP_INIT/GSP_SUSPEND GMC commands, load-and-execute
> events, ucodes and state monitor buffers) must switch together. To keep
> that switch commit as small and reviewable as possible, everything that
> can either run on r570 or be compiled ahead of time is landed first, and
> the removal of r570-only code is performed in follow-up patches:
> 
> [...]

Applied to drm-rust-next, thanks!

[01/18] gpu: nova-core: resolve PCI resource index for all GPU BARs
        commit: e173228a10bd99910735fa2cd1a8d1448ea2897b
[02/18] gpu: nova-core: gsp: nvkv: add const constructor for Key
        commit: a9b499de341b46cfbb36c37ab4177be32aeca770
[03/18] gpu: nova-core: sbuffer: add len and flush_into_kvvec
        commit: bbe90ee5061261da446c762d64a8f28abbfb7087
[04/18] gpu: nova-core: gsp: add the GSP_INIT command and its reply
        commit: 3b2557512656619eb05f4d829b632f3ca93b2d91
[05/18] gpu: nova-core: gsp: populate VF information in GSP_INIT
        commit: b78e7e61df7f4a0fbc75528dcdc63dd9a2209639
[06/18] gpu: nova-core: send GPU timeout defaults in GSP_INIT
        commit: bbde588ef622a4c9103d28c0b9863ae6c2beb20a
[07/18] gpu: nova-core: gsp: re-export PowerStateLevel from gsp::commands
        commit: 2d41fe2ff763ffaf3cb9a27a0fc8f00c18fff838
[08/18] gpu: nova-core: gsp: add the GSP_SUSPEND request
        commit: 536899bd6a02883d2fd21977ca47d8c0888c1fdf
[09/18] gpu: nova-core: firmware: add the ucodes firmware loader
        commit: b0b60bdc8c71336394ca5b3765122e45af2b6969
[10/18] gpu: nova-core: gsp: define GSP_MSG_QUEUE_ELEMENT_SIZE_MAX without bindings
        commit: 3e93a5bbcc7d2120645a25d2c8d2a1655a3efc61
[11/18] gpu: nova-core: fb: increase Blackwell reserved memory sizes for r000
        commit: b1fdc1053b469feddb00de6d001a488c4ca7a986
[12/18] gpu: nova-core: gsp: drain the message queue while waiting for GSP suspend
        commit: 35e3cd7c2de9cf37e8e8b278f5652a2988ed629e
[13/18] gpu: nova-core: gsp: zero-initialize FMC boot parameter structs
        commit: 07cd69ce190de0901745ba3d8b7bab961d49dad9
[14/18] gpu: nova-core: firmware: add r000 GSP bindings
        commit: 29ae1743c307c8fab5cc4cef2e8f2b15af31d502
[15/18] gpu: nova-core: switch to the r000 GSP firmware
        commit: f22436b834a7be22395908cdf11f3d091cdeda09
[16/18] gpu: nova-core: gsp: delete the GSP sequencer
        commit: 5bee3010c0dca5e3cf88e06095272ce71a0adf06
[17/18] gpu: nova-core: gsp: delete the r570 RPC commands
        commit: 5ef84d7687c1632180149a5c8fa88724f639bc1b
[18/18] gpu: nova-core: firmware: delete the r570 bindings
        commit: 562b7341939a5de390de1b340d1bd0ed825d9b0d
