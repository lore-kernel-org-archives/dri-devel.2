Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C0B606A326
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Cce8S2CH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A56B310E25D;
	Wed, 16 Dec 2026 06:36:44 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010067.outbound.protection.outlook.com [52.101.61.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C35C210E25D
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 06:36:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q2xEPZpu8u1ZCSknViAJyU2++L7N+KyXEnQQMpfYFsolkI8tiIXIrEWc9RV+zMWpQGRBAwl4w/O9D6bhcD3qDgI6TuIrW/9jlskU4CeM0H6WQdpQ83SOuPVeLrC4KnqpQsyQn4Pv5HLDl11TVHQ8JeJlvMUIvDj26YvwaQrQlsvnajIU3zrhdDPGnBTP3p6P2tszeSrs33MDVwEgrM7aI+O2nQdopdLEtoh0Jz+nxQk/rVh4gNmKsv5/B3LkGTTfI2RNuumKq86fZO2bSlVw1RMgJ5uRouCxh+KO5x5VDrWlAwc07ZIM+yMMtgvDx7A/4Hs6DZ6L9W32BCR7aZNq/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MInEeJfAwqRrB8mrqzE3sm7YmF5A9truDF/eZuRl6bI=;
 b=nAESQk52CgBHwFj5y7C3Dm+UYTttOUcJ48FPp+uSCXVRLQU28apuR0QYDITzVCLNABxUEriFqL/R2RekKXuAMzH35cdSnmRmJtQZPz/TBO3+14kiENxYcG7eFQ/QqpAmqbhJy3Ff9xICrjc9X9pIZ6bn1eZC26B4cpAVxBgl/LgUfwmLV3cqTlEySIHO0pvnfO0mz0wwKcoy9TNfsec9XJ/Yghg3L/G9TTfeWuWVWjMs6alOBhLVC8Rq3nDsP16FrRk7BzpDs3bds1oohBHuXaq5sm7EjBrNNhPxTp08hwDoydoJGalQcgdht+2IJbRZQrDCCCWWw0GLqZLuxBYJ4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MInEeJfAwqRrB8mrqzE3sm7YmF5A9truDF/eZuRl6bI=;
 b=Cce8S2CH0dUiiis5m2LVN9+0/4iJijPzAPdVOqNskSi7IMETs/0oMYgT9YUFu5YEP1TKJBGs1HiHyeKgV+vxVgrdQdbNgGmV76lxnoy9PJ7+3G+c+eskghernwEcRMZoXvo1E6jLrkOFzv86WY4n8hOCxhH7iuMAzKzwLbq01QhjuAT0nWru1bCKnDAk5uYOjek2xl7cebqPGy8RNvQWsaJhAD7RY/5YID37KakoET4hrvHtXyuu3QLAHSFy6hDbJqMfoO5VOOMtIKdiFY4CM8HKgKL09el0D0XHMOncF4FGqJrkBO34/JGLQw6L77YnE0TLzQwxVH5VGV5iB69aCw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA1PR12MB5614.namprd12.prod.outlook.com (2603:10b6:806:228::7)
 by DM4PR12MB6591.namprd12.prod.outlook.com (2603:10b6:8:8e::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 06:36:32 +0000
Received: from SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6]) by SA1PR12MB5614.namprd12.prod.outlook.com
 ([fe80::1a0c:e9e8:f3a5:d9d6%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 06:36:32 +0000
Message-ID: <e4b1ac82-1031-4108-83ab-b38872411aba@nvidia.com>
Date: Tue, 15 Dec 2026 22:36:30 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] gpu: nova-core: fwsec: use zerocopy instead of
 transmute::FromBytes
To: Adam Elkerkouri <adamelkerkouri@protonmail.com>
Cc: Gary Guo <gary@garyguo.net>, Danilo Krummrich <dakr@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org
References: <20261213-nova-fwsec-zerocopy-v1-1-f0ec32ca3506@protonmail.com>
 <10da5f83-e1b0-4d94-8026-b3fc44172b56@nvidia.com>
 <DNL84GGE6MM3.NY1558NYOQYY@garyguo.net>
 <67d0fa3a-4b96-42c4-8616-23563ff6e816@nvidia.com>
 <H0Of-0Sv6GAj8d6UmFSpRx3nRq5fjIXEM5DU1ItT7sjDX43-qfBmDi09JVkpOLwvjOGaGMx1NKsHqEfs5UceBPAQm9JhX4VEuQZn5minogg=@protonmail.com>
Content-Language: en-US
From: John Hubbard <jhubbard@nvidia.com>
In-Reply-To: <H0Of-0Sv6GAj8d6UmFSpRx3nRq5fjIXEM5DU1ItT7sjDX43-qfBmDi09JVkpOLwvjOGaGMx1NKsHqEfs5UceBPAQm9JhX4VEuQZn5minogg=@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0166.namprd03.prod.outlook.com
 (2603:10b6:a03:338::21) To SA1PR12MB5614.namprd12.prod.outlook.com
 (2603:10b6:806:228::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB5614:EE_|DM4PR12MB6591:EE_
X-MS-Office365-Filtering-Correlation-Id: 65360469-1808-488d-c9ab-08df5b3eec35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|7416014|10070799003|4143699003|11063799006|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: uDKiZrUabEANyhCEV16EXmc/vjJD4vLrmYTdkABOe5WF5cFR4GWdL3VXbIaO6EtZ3xAExMvDKwTKUaaM0znmfmbQ/BOPdRlb/Jqe3zbmQYqiKLyyFzWk35Y4e7YCKGQYgh6es/g0/Juzqd6eypKfidt3n6alI13tVOk5AlveLKdvmsepAWH9qwzMmtAQQbQl6WYI6D8RNeGpdRvXrrF2Ps5SAEm1SdHfk3wCrNIHhhlo0PWS8mrBzMg5YwSDOgfPq83gHoaNlzF3ArH8aiHEzlSg5HcEpBz9+ptIbef9aMkKwfwmzVPeoPwGfoimfiPjsof18SVaofTGstx0CQ59Q0jicjsXYjKTss0TPCv5b2vNJBaUkckr/y88wzjiNEN/97YsnXednRr6TEYScqC5oHDGouBEQAPK6N/kMqVITA7f98z8bAUjQb5fWf4Dk27JqAMv8ElIWu2CeIEsJPdSqKCeuPlLWXNwH4BRKqVqB3AoLlem8H7Ekkv9dppI2UrD88sORi4Yb7Ry8LqcHGzb2GQVdpivvERRU8Z8EQUbeLiznwQFDAR+wP7uSUrReIgl0Sq2ZCd+jukkA1pWDHu4XQ7Ox3zFPWjARlRMxPXXpR3Ll2z2H4WUIGh2QyzH8I6DcWbPZe5HIqzfNjT7Ki4nvrxSi2IiBgH7E2268xYbuAU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR12MB5614.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(10070799003)(4143699003)(11063799006)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VWJaQWRkQkc5Mno3eTNYNmRYWTc4WGF5YlBhS3RKZC96UUJDYVR6Vzl2WEhl?=
 =?utf-8?B?ZGx2VDhaUU5OYkw2U2h2TlhyZFRRQm0rb3p4SUg4bVlaZlkxdVE1REFIOFZK?=
 =?utf-8?B?bS8wYytuQ2JJWlBIcVovVTFLWW1waVhMWXNaT1IzSTdsZEI3azlCc2RMb2ZZ?=
 =?utf-8?B?QXJ0Z0IzQThYUk4zMVMzR0VtTHNVTS9vRDhsNGtMZThONUU1TXZtS1VoTzlz?=
 =?utf-8?B?Qml1UFNYeVVqcXIwTVR6NDFJaHpUV3R2QTJqdEo4SUVtK2lqU21GVWxLanFZ?=
 =?utf-8?B?TER6Q2NvZWdKTWtQNkIvVnVYSDFvYWRqRlNMOXhpR1BlZFdmb0R4QU84WVRz?=
 =?utf-8?B?QnVVZkphS2ZxR3FoZUV3alZGTC9yZWVrMTJIcXB0ZE9xckZYYXIrVkFNQUg5?=
 =?utf-8?B?ZjFCOHVqUG8zRWw0dkh1a1RnZEdnMm54ZEcrMUp6eGpjVDFlNUhwR2JxNFVW?=
 =?utf-8?B?THI0bjRiTlcvMGphVkNWeEdJeVdBZG1uWVYvczlQV3lwOXBrWTJ2a1JhV1kz?=
 =?utf-8?B?d3JnZzJMNTZiNDJxd3NNemtnSTBzdDJmSmtJZHU2cUFwRUs2RkIrMnlSVDNL?=
 =?utf-8?B?eXlrY21wbEJMUFdYS1RVUThsL1hIQjdPNGhDb1ErWUtPMzdrdERERHg4UWpV?=
 =?utf-8?B?T0pjUlVleU9PTTdDQm1HVDJaSStLaU1aVVRGNTk1WHkxT0ZXWkFXK3ZGTDcv?=
 =?utf-8?B?OEhET3kzalVpWkk3d0RIbGZzQ2V3RExCODIrcmRmWk0zVE9OVXBxcE1kWkZR?=
 =?utf-8?B?NmZ1T2EwbTJqSDRldUd6Rk1YSkFoNnE4R1N6enpESVZqSTNFYTZxSlJVLzdK?=
 =?utf-8?B?eThBTWVQQmVaZ2lzRlJ4QzBwU002NnBFVDVXK1JWUk0ySFBWUmNoNGVKc1Y4?=
 =?utf-8?B?L1RVNHVNKy8zMzRRM2RYanR5MUJyTUt3RjJjaW9pcDh3ZkkwTHJSbXdNaWtq?=
 =?utf-8?B?c0huTXd1dCtYaEVDUy95SkRqSDhHdExmVGJ0MjdpcU9oais4RXp3dzlIeG5T?=
 =?utf-8?B?eCtEdnhpakxuOVpjaEQ0a2FxZXE1VkxLc0FDWUV0K3dFUTc1U3YrY0dmTXNF?=
 =?utf-8?B?UEVjUmtTWFdBMGppNjQxZmRCNXpReUsyQlYrTk1NeTYzLzg0NjE5N3JnakFm?=
 =?utf-8?B?ZUNUSyttdURVWFR0enhieVV0emJMUERJZTVOLytxS3gxUFViVXA1RXZTZXFH?=
 =?utf-8?B?VWE5dE5xOUlMMHBrcWlLWlBIL2w5MTZ6WVVWeFVlZDlBQzhreFVmK0NGeFBD?=
 =?utf-8?B?Ui80cHpjSzFuN0hwNjB2RVhYamt2YnF0VjRXbmJhVUY1WU0rSjEyUzBScHVr?=
 =?utf-8?B?WDhBN1JpWmtYNDBaR2NOWVRGWTdjNjVaRVJPamk0T3ExK3RsaHVKS1FKQVdX?=
 =?utf-8?B?MTRoRUxab0NqN1JiWVlLQ255RGp5RTNkcHJLYmU5MmhMOWFtZnpMdVNpTkhF?=
 =?utf-8?B?Q1BibmJIQ2JPNTB4ajZNbkRjYTdOWTdYYWt0VWNDVFcwUHA3TEllTDNzNFk0?=
 =?utf-8?B?bk9FeXAvb0gzWDkyaThlWkhPRHNvUjZSQ3dGSTg5OEJWZEVuVmFhMlRsWkZQ?=
 =?utf-8?B?OFRlMXVIdmF5ZXlvR2U2cTM5ZmdMdCtaemN3K09DNHNpYWI5c0RrK3JsL3N1?=
 =?utf-8?B?NjkzU1FscVBKRHhWb0hjWjdMd3RIT3BCZFNpMDZGanVsMFFQdDJPZVdTYklV?=
 =?utf-8?B?R1Q0TGNSTEJrR25COExrUWROMzNXRUt4MEkwUUo2a1lDVnNwb1FncnI3aEUw?=
 =?utf-8?B?dmVVNUsrOUU3SWMxVFMreDBPU1Y0TC94L3I3dVpScHdZUzNLbXlJMmpaUEZQ?=
 =?utf-8?B?RktpV05wN0FlTWJ6aTJKT0h2a21KVUgxZVQwbUxobUY0S01YajVhRHc0ekIx?=
 =?utf-8?B?ZDYyTmFzSkc2QTFOUW1EZkRYcjZlbHBqQzQzR2RuR2hFWSsrM2ZFZUthY2pE?=
 =?utf-8?B?OFBSRmgrbnhqSGJacko2TXBFMGpOUTR6Z0dHaTVmUUdrdzg1SFprNTR6U1Z5?=
 =?utf-8?B?WWlZdTVvQ01ONFlOUEQ1b0tZWnJSSXRDaHh4d2RxSVhuR3YyMjYweVBiVDZB?=
 =?utf-8?B?MWdEd2FQTzJZNHFmNzNPcVhTaTdrcm41ZnBKVS9mN0xpdk0xbnZ4MlNCblFB?=
 =?utf-8?B?S0RXUTlYLzNSQ3d2elkraTM5czZEcWdrRHQxM25Sc1g3Y0M1V0NGczFIWWl6?=
 =?utf-8?B?WkVNR0JjSWNXTkw4U3doREZZdlVSNHRtd2FVR2FiaUhFRVhKbXk5WEYvZmFi?=
 =?utf-8?B?OFlvUTNPV1lvbmNrSS80Y2ZGa0Y5eVpoeWtMd3hJZzc0VVR1ZW1tQndxK3pV?=
 =?utf-8?B?OTYyZnUya3lNbk1HSVFUUnRVWDcwOGd1MFQ0Y2ZHR0psUFFMM3hIVWw3WDRW?=
 =?utf-8?Q?RVz1A04hNBxXYkU8=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 65360469-1808-488d-c9ab-08df5b3eec35
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB5614.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 06:36:32.0149 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M6Cwnto9/P/SYRNj+i/qtnZDq6aIDfav/giBB9KIQkWdZNUIHnDl9J7hNsNvdx/m9Ek9KXDVoj0iVI4DDW04lg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6591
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 8:49 PM, Adam Elkerkouri wrote:
> Hi all,
> 
> Thank you both for your responses, I really appreciate it. I understand
> the concern around AI-generated code, especially since nobody here knows
> me. I never try to send anything that is purely AI-written, I always
> review, and I am honest about any usage. I'll be sure to introduce
> myself on Zulip and check before sending patches in the future.
> 
> I did want to test this, however the only GPU I have access to at this
> very moment is an RTX 50 series card, which does not boot through

aha, I see. Yes, at the moment booting that card is so intricate that
I can see why you wouldn't be readily able to test on it. We are in
an awkward state with both firmware and patches, for that.

> FWSEC. I do have an Ampere card somewhere that I can hook up later for
> future use and to test this patch if that is still wanted.

Gary says no need, for this particular patch, so that's fine as-is.

thanks,
-- 
John Hubbard

