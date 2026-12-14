Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013CA606A32E
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 01:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AqO07RY+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5972D10E111;
	Mon, 14 Dec 2026 01:53:07 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012028.outbound.protection.outlook.com [40.107.209.28])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8258510E111;
 Mon, 14 Dec 2026 01:53:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mjWf7B0Q9UCWAX3mhXApm9lqVd7p8joiliI8aI2Nuy/jaREHgzUOHlNSVBHgcJyxPS5rk8gwlwt19o6oOuUJmn9mCj0CCrf+SMd/rQ4H1mBIPMpBYm9FFQQHfiN1whzMB2Fm8baOrvfR2VbRTXch2pZd6SDZSgb+NqaDUPLsgptdZ0Oau7xOTjCZmcPM6TYKH1NU5kCqCNqGAIHmpXgRDee+tDrNAZ+qf+blt31JoVGr6ICLvr7xoRkVodEq5yesP/gFRvXhdSQQt2KlXNnDpiFzkqDvHy1+Q5104idbvvNIVBob7EW1axIQ1mDD8IGvUlhH6M5Jpuzm9jFU8yXt4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8+GdCPv8IYVcjXGOeEHMDrOcTzdAqP1oSu/ywZp0byw=;
 b=pUA5HNKYBHauBysNIIdimxFwbQ6xA7/9cEs2iqDSdDROGtXmdhSYfEVaupvzJE+M0uYs0BKaVgasoAVHL+01ic++4xNn9PfmEHmsVhdKNS9E9NZlLkm6BXDmFjLp1V7Zm0Zm6J6dmbtXBe2GVUz/LrTYRDvPZBxoK2NDNUfLcHZhL+LLvvztXmalVPWPHDEHzS7esCTpIpM44rX9i0r+ZP0S5uHGMgVvGqs7ZrDBwNjw2J0Lp5eSWny/vo2cIXpwnkXGM/fv6zv2w3R/ZI5NDa0YeJYdQ6sPCIX6frsWKUgS8EuacymD/PbnA3ZmzhwUTEl5OhRlk3wOqq9v0xfx8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8+GdCPv8IYVcjXGOeEHMDrOcTzdAqP1oSu/ywZp0byw=;
 b=AqO07RY+SrmXt16jENJxx3tbue9xXVA6ayYCrqXL6huiy21dDZ9xV7r9VYWwKu2BtPd1rTdYde0C+pNYWfJqfAUCi+440phflZunun4CgEyy+M9ng4dIzCUgr7PnqDSq8fAytXnQj43CSUw4f63H42pAM14UXs8VLdrRQHjyuomY/D7cy4abPB7B6SISDBfAf4MCO2PV3/ZotkVPkbBtzg6o+wGsl0g0/9tGr70bxY0rSsk+1uoSLAK20uwlMRBakPfWonU7mMTqDpiUJOtGENfr2j5YWE102Q3BlkSVxxkQG9hL7Ng8ct7JZAaQjP8emTcpOrDG5t1dJxgcfOLyOA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB9322.namprd12.prod.outlook.com (2603:10b6:8:1bd::14)
 by SN7PR12MB7978.namprd12.prod.outlook.com (2603:10b6:806:34b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 01:52:55 +0000
Received: from DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd]) by DS0PR12MB9322.namprd12.prod.outlook.com
 ([fe80::92a8:28c9:d1f3:babd%2]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 01:52:55 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 10:52:51 +0900
Message-Id: <DNK2WD515VY3.33V7DGXMQPNLD@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>, "Alok Kumar"
 <alkumar@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <rust-for-linux@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH v2 13/17] gpu: nova-core: firmware: add r000 GSP bindings
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel Ojeda"
 <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-13-0b869dcbefec@nvidia.com>
In-Reply-To: <20261211-b4-r000-switch-v2-13-0b869dcbefec@nvidia.com>
X-ClientProxiedBy: TY4P286CA0138.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37f::12) To DS0PR12MB9322.namprd12.prod.outlook.com
 (2603:10b6:8:1bd::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB9322:EE_|SN7PR12MB7978:EE_
X-MS-Office365-Filtering-Correlation-Id: 7d4843b5-0deb-4027-2dba-08df5984f8b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|366016|23010399003|1800799024|376014|7416014|56012099006|5023799004|11063799006|4143699003|3023799007|921020|22082099003|18002099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 7d9Y4cFajkfVLnrCpBVdc0Efxd2LgLBqUB3Yfk3hW5I5FBqzA61JTaU5EHSOpZir0Ff2XOONOyYj2T9Pw8leJ8LdYC3cD0kGrDRsgKMVSNck+NRcxjtTmkKuoIFyVIzvO660EUjTydj8+ft9wS1zQaN2oAo0IDUk2LVxh8OZfx7+lFLWlpkHUYLgQeftqm7ycuPDKd8VAx3ng5Wq2nr43QV+D8Byx6gDMEkxGiz36fueVBxPRnrY/gh4/+eLEbUoXDyIUGpaquqn/7cnlGUdKDXqhZWjxsefx8JfL9oJZgcgvZ5xgsopa0d6ko4BCWDbxrG1SqtYRMSTyUxX/io+sWJs5RghAeQDOcTL6dDvEjGdYNsialy/ATegVS6fQZTwLjPbvuWGVL3xmdba1qpkD7yZra9ROxdHcGoSVupg+x/J7/P0FV1rSiZShlhMQcfGEM6uc/5j2ZdHealdKAvz7di0khHunC8BF3MYF3mMmRbX4g61VaB2J6+wbW0ykSqEX2QlQv+ojIvAA4NAnkNFBPdnd5Csp1J93QXId84i/6emx9Slcn7aIMxU24mbEqurHWUDhU6Bix+fmZVxQrxyXKHUovGORKwWdTyE9MVjvsy7tJZs836lIo2dea94JMwllr7DoAtFY7BfokId97UCXIkyV9rRN76kdwkOazLz8ulME+m/Q/ZYQxtu/1w65i2r8vvgbOUCxpwHlRvgrR7JAQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB9322.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(366016)(23010399003)(1800799024)(376014)(7416014)(56012099006)(5023799004)(11063799006)(4143699003)(3023799007)(921020)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aExyb1RaOUd0YUh1S1FqTW41N1V1THpTYVlON2RHb2ErNGZmMWpZM0dwaGFl?=
 =?utf-8?B?SmZITm5peGxkRCtkMll4WGlSWlZseE5nV09OOENhdEFtdjJxdVlDakpEN1l2?=
 =?utf-8?B?RlBETW5yVUFXRmVSZlRlMDQ3L0hxbXg4WjdSOTcvOERqcWkzNFpLOUR5K1ZP?=
 =?utf-8?B?ZHBENyt1NjhsMGJZR0VyaUZFeDdlTmN0Q3hTczc4Z0ZWV2dGaU5KV3ZRM2ZM?=
 =?utf-8?B?OUl3eUVpNzQ4WXZhOWY5OEprbUpreWpyblhaK2h5UWtSNS83Z25qRnZEUkNJ?=
 =?utf-8?B?N0UzcnhTSUZrUVFpUDdSK0ZIM3Qrd2wrWnpwKzdROE9FdmMySDRVd3RkTWlu?=
 =?utf-8?B?YXBiUTRnRzhkNWM5ZWtxZlQ3OGxENm5XbSsvL1QxUDg1MXNraHBaUG5YMmtY?=
 =?utf-8?B?Qk9NVmxvS2hvWHRMcDFEb0pHRW10Q2RlQVdqVHk4akNVS0hlUHUzOXI0TDJJ?=
 =?utf-8?B?SkZVVWJ2VVc5UHRjYUQxYU1BRytBekxuOU9UNzZXbnZVeHZCdUY5ZjYxOWFp?=
 =?utf-8?B?TGtNaU1xY3d5aFBuTldwWUxjejZIVmNiNnFKMTB5eXR1T2FPR0lIMVF6YXBJ?=
 =?utf-8?B?dkxBa09yaWxPQ1ArRnBWRCtFYVMwTTMyTlhpT3U2bURQL0w0eFJFQ3JBc3N6?=
 =?utf-8?B?cWU1eHJMNHNKOUwyUFFHOVFNcUxUd3FXZklOeG02R2V6Z2JHdE1qVHp5THVU?=
 =?utf-8?B?WWxqWmhwQ1RSbGFKWXNKb2h1UW84Mzd2eDdqU1dycFFneXg2SFpwTXk1d2hL?=
 =?utf-8?B?WTdFYXFsYWZURlNVTG9PMHora3I2ZzIrNC9adUwzWndKU0lGYmZkVHVmN0dp?=
 =?utf-8?B?NGRsQTlTeUhyaW8xbDZsM1VycFFwT09xQXVTVjhSWGpram42aWRaeEtuTzhO?=
 =?utf-8?B?dWhzVmtLTStZeldzWnhPbVhseVc2WWs5cERLdTNrN2NCdktUNGY3Wmo0Z3g4?=
 =?utf-8?B?TWNFS1Q0K0t6cnRtdEp6SzhWMXdaNmlYcnd3ZkZvVUt4cTJiMm1ncDBCeHFP?=
 =?utf-8?B?eFN0NlpwOWV2MytDR014T1orbE9sbUJRd3Zocmx3S2Y0Zk03a29vekoyN2JF?=
 =?utf-8?B?dTdLUDdQM0RzWTlhbjJKRUk2di9zLytObUx3c2s3Q0RmNFJRVDFHVFNpRDBF?=
 =?utf-8?B?cXdlc0Rsa05lS2hBUjVTUWpRSzNkVkF5ak1wQmt5NWVRdmU3eGNCcjEwNkdL?=
 =?utf-8?B?RWVnMXlyclpWNDZYN2poU2xSR0lpbWhZL2d6K0hkQk9hMklhcVNMT1pIc3cx?=
 =?utf-8?B?MWMzNWg2WHNyek9EMHlkang2YTJieW55d0ZYQzVhSVdhcHFPc3V6cExlRnl0?=
 =?utf-8?B?Sk1ZYUlJcHN5Q05rdFJuVHhrWFpVL0NxWVg5VHAwTkNsczZRclk4Vm5RQUJi?=
 =?utf-8?B?N1FodWlzeHF2Z1JzODVFekRoYkRRNWVIZTlhSktob240T2pYYkJnTllFcWIy?=
 =?utf-8?B?WVZucUhHRWZuTi9XK2szWmk3SDJsenlpQ1NzZmladzg0b3hTQXFtNWp2T2lt?=
 =?utf-8?B?V0pFUW9vNCtDT3lSc0IzTWkxWU5VWDZNMTVncWpMOHEzV1gxWXIxMXZuY3k3?=
 =?utf-8?B?Wlh4bzB5UjUrV1NtVmdwWjVzOXY3NWlSVFpibUdKSDZyeGNhdnNxSDRETFU0?=
 =?utf-8?B?ak4ySTNyTU02aXRFcWhiVDNDMWFYV1pndXNwNC9FdE1ncWtPT3Rqb3lhTERM?=
 =?utf-8?B?OXJoWGdYOCtxNjFRZlFOMWRqMmFWS1RkNTJRVFpNdG1KdDh3dUZHRTF6YzBY?=
 =?utf-8?B?NlhhU083NitrMllibmRnem1xYmMvZ2xaRjArWmkyaU8waDFUdDVqdkZUd1kz?=
 =?utf-8?B?OHZEaGRlMDA3dHJNZXFlMDRYdlNZcC91TVl2K0pybEZHTkxudS8waFdjUUl5?=
 =?utf-8?B?UGhNclhCOHBoL1l6WThVQk9qTEtPanVwdDI2UFpyb2o2Z1N4M043ZWNTTVdN?=
 =?utf-8?B?Wi9MczVHV25oYVBqUjBUTWsvcDk5WkdJaE5ZR1F1ejh3S04zUnhTUkIrbC9P?=
 =?utf-8?B?VkpIbS9DeE11VzdSalJyZjZxMm1wM2J6OWdDaU5reU1oMDYwNnVwSmdOZEVE?=
 =?utf-8?B?ZkJlSCtuVDFlbnYxeU5aYm5XZ2hpbk84YVZSL3NZUktIZjUzQlJ1SE5NMlhC?=
 =?utf-8?B?M0gzNWN4NTdKejJhc0FhVmo4a3ZPRkNEM0NGZDVBKzB0dFQ3T3J5K0tYMmxs?=
 =?utf-8?B?eEtTbVZGSGpMWDVmbThTY2ltOGUrVEVNRWkvOEx4UkV4R2loTEtXWDRPcEVZ?=
 =?utf-8?B?MkhZT2o2T0F6NXQ2ZGx6d2ptVkNiL2F2T2E3MVFkMnh0cTNETmN3QW9kMmRW?=
 =?utf-8?B?MDJ6U1U0SzE4bVZHczc1ZG5yaFJPVkdyamlONTFzSzhmQ1RXNlQrU0ErWnpl?=
 =?utf-8?Q?ejEblwRx/dG87tdEQjZVpsfTvIqsd7t3Brs1OyikvKmqh?=
X-MS-Exchange-AntiSpam-MessageData-1: UtMuCrvf/8DVeQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d4843b5-0deb-4027-2dba-08df5984f8b0
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB9322.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 01:52:55.4929 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lzqhPpWrfVCyx8hqAA3ATtkR/GCPV/dDQTPWtUIu5po45GtyaAbuHFQy4w2ba/M4NTfxIg82WgNydUx7E5yLIw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7978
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 3:09 PM JST, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
>
> Add the generated r000 GSP firmware bindings required to switch the
> driver from r570 to r000: heap parameters, RPC header and function/event
> codes, WPR metadata, LibOS memory region arguments, msgq TX header, GSP
> startup arguments and FMC boot parameters.
>
> Nothing uses these definitions until the switch to r000.
>
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
> ---

Still r-b but it might be good to clarify in the commit message that
Timur's upcoming series will delete some of these (or we should remember
to delete). Because currently these are r615 specific and change in
r620, which doesn't make sense for a stable binding.
