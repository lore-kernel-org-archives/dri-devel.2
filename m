Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56696606A332
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lrpzoYyp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F87310E9D5;
	Mon,  7 Dec 2026 05:29:42 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013042.outbound.protection.outlook.com
 [40.93.196.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADA6110E9D5;
 Mon,  7 Dec 2026 05:29:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JqQpKkMUpnlwiRqckA5MMRNpYT84C7g9wJQupTOqu5JA2kBCPBSYpJ7WVqwLXc0bjuNFLBe2IftRJ/7z2jLzqYlPxNCC27ZxexzdV0sOhzjphvKjv5g6iyysprVZOH8eKU9QyZDrGhE++QJn6ravB6GIastdFvn5dY6zdADYeTolza9wGuqN1YjQW7G/bXEEnwR8xJ4/FCcI5WXhaVEATc6hLv/DzXApO3GM86ogVEwkjv4dGGyzN8zjj90IiV3e7RMNv4YKvk024yX08Mvr3szIk7zVpeop1rvV4E7hgnmAc2vjghj1IbB7DbT2p/byYIM6pnm6SUJlf/FloPDQVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i0RVpk0YU8HV3rBX6ad79DiKYv3fo8BescszhWCxpZs=;
 b=jJuJrw7j7XiL8MGKOU9970AVAIPHikmtWokfyDSmSAAD0i9HyHYjGGMP9kR2RLR9U3X4M21k2J2QvmOuap4AmfT1s608aAmhViqMjs5z37ALBvdvj+ETGnZv/WpTVEMi2haj2g9jjRmJv0+V0yQighraKnbigIJ76dzMvGnWCm3zhghWgj20YRXzp38odxomTnRuEXXX0Kksxb/X01dwnW1g2VKt8u58RAQ4IDNXHPT8s/uqnxCL0XCzS7OTtC31pi9OaHwEn4+sTLFRDMtoy7cBxm1lzCkdEkL9AnpsAIN81ae3Agsy3AlUKYhrP0iiuklxCft7KMLPI7UiOkfAtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i0RVpk0YU8HV3rBX6ad79DiKYv3fo8BescszhWCxpZs=;
 b=lrpzoYypKBs6xWwOkUKwhbVIs3pNZ42xp2Aq29SDxEfAIleIiwSGWY5vM37cwoEDF/T3gVErjCYPfNJNw1MsT/X3/m6sqKLkRDHD1fkWahkvPk9ffyHwPEgWyG04GSHjVx0hehp5UkG7j2//crn0cw+WaV2jjNlljM91tSteg9ZQk7S4PZd6pDneWRVKlgj/hvWHPzoEBwzm6anw5ZmzSy/rqIw/xllCVazu5YSpSsDWTAbEYr42WcJCVpgXtAUkwO4OLAnj74xok7XHkkogLy2BPshka1Ltx/NgXlpuMMeMhRGb0+RqoSXb3fDlliKjW4FVuaZqe1V9fzKU+p14Dg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 DS2PR12MB9637.namprd12.prod.outlook.com (2603:10b6:8:27b::15) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Mon, 7 Dec 2026 05:29:30 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 05:29:30 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 14:29:26 +0900
Message-Id: <DNE94DDQMTCC.AN7CTITP65WM@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Zhi Wang" <zhiw@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 5/5] gpu: nova-core: gsp: boot: ignore events that are
 not load-and-execute
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Benno Lossin"
 <lossin@kernel.org>, "Gary Guo" <gary@garyguo.net>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
 <20261204-r000-followups-v1-5-17164ae87e31@nvidia.com>
In-Reply-To: <20261204-r000-followups-v1-5-17164ae87e31@nvidia.com>
X-ClientProxiedBy: TY4P286CA0078.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36d::19) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|DS2PR12MB9637:EE_
X-MS-Office365-Filtering-Correlation-Id: 55ae87cd-8c38-4ed1-1054-08df54231140
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|7416014|376014|10070799003|23010399003|10067099003|56012099006|261009223027099003|261021123027099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|22082099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: lqi2bHnPWFvMTFk++vPfh86scTSeEbaHvYIZeYnkKNXJtcL1zCcwwTb6NeW/1gcULadtSwUUYxagI/NdZMt8zo+4rHkVBGTmOmUjq/tUzkUKZfGL2Wm0qeXmyorlY0d5ampxoeoloSwE+zYTjEoYhcOWNXQ9NAYXChNTfBXoa94hgmRIOt2WjHre2ELyNb1ERFsG4lfxpk8J/7VhhZIn/9O6EpBcilkrgZ/2db8ZrtX1AFWSXTD1shRt00Upo3QlZEDhDtqSVpT7vl+gmOh6ad6f2LUj9MD34hs60bOVk4d2V8+3YRGQy8kCikjMZ5fJPGeSfaTp9nro7kg8HXVORUESOO03oIlJbPFET+y6fwOixRrdzbTEHrxlcyIQau25ZKvr9QkMG3fiv0QDjoG0S0f0HPUugm27Ooduc7nkxIKP20HOpCE0ZE1aCwvdW9qTGWoTvr8xQCoSLSHecQ6GkvwHM/PnragHm76tBQIRmIFP6qaqkFYUvVXIyOlfdhwPLrAoPKKbcrLXXs8pk0+eDUyPEIljO7HFNriDh7faYwQzKoBQFH9cuka4lPYzno+PIqD7hdrUJkmWeUL4hC92fVuOd77WZ21emFhuP4LmhzdG5a7ZmkbOPHI9RZ8ZlmmRoK1TLk28Xisay2jXU2TJ/skWc7abBlCE7xAx/MaDuVU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(7416014)(376014)(10070799003)(23010399003)(10067099003)(56012099006)(261009223027099003)(261021123027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z2lYcVZTWjBxT2hUUjdxVSsybUtWUDRwSGoxNS9vQ3QrTDRIaEsva0VDbnNa?=
 =?utf-8?B?Y0E0bnlmdldoVGtsU3J4QkJ1ZFJhcVNDYU0vbEcwaDFmMFlRc0NhN05udHZV?=
 =?utf-8?B?eUxJTitSRE9ZUTNRR2sxa3dsdVFBRHdVSHZVSzl3aHhRTndUWiswemd3OTh2?=
 =?utf-8?B?YmJXR2ZxeWRuSGp5Y2QydnB1dWs1dDZ2cm9VVXg4L2hQRlFHZU1EaUkxK1Nl?=
 =?utf-8?B?WE8va1JzbVgzaHI5V0NzMUhmemwyZDdvaStnS1kwVHVSMVgvMjVSMnVmK2RO?=
 =?utf-8?B?ZW4za1Z6WC9lbDBDaXBELytGN29hSmZabklMdTBmMTZFNVdlZDJnV2pkN2ZG?=
 =?utf-8?B?aldQWG4ydDUrRWlvYlhmYlkxQTBlZ0lUTnFQUkg5MHk1d0pTY3UrRHBmNHBo?=
 =?utf-8?B?cWt3Nlg3NWdtY1NoZWVnK3JGRkoxUlRUQTNDYndtZEVDd2cvOUk5UWxyMzk2?=
 =?utf-8?B?emZwNTM0c0hxbm1FZVhwazlUSFhIY0JjZml3b3pzbGx2aHcwSW82b3ZyTEJJ?=
 =?utf-8?B?QmllQUphVlk2SWRUR3UwUnJ5MzNtcVRlaUNyQXdsTzcwcWN5QkppOXlwN2E5?=
 =?utf-8?B?aTdpM0FHZitoZFNHeUtJV01UeTlLdUgyQml6QVVZeXJwTW1oL2t3dDhBdm9r?=
 =?utf-8?B?ajc1dk05YVNkaE9Ha3dRZGpHWFJjWDVTNlF1SGJBbkl0SlU4cVlXckx5eUxu?=
 =?utf-8?B?TEVZNDJHUnY5YVo1aldqQzViUHVFY1l6bUo5aEx3WkM4WUZwZWp0WWcxVThI?=
 =?utf-8?B?Z1E0Wi8vdWZOdGp4eG0wQUhZbjQyNU5VMi9PZlJjREdDWFFwa2huWHU2QnBz?=
 =?utf-8?B?cW0ybitzRVk0L2ZQbncxUnZMQzZEZGZxdFZEU2VlVlB1SUI5eVUzS1BJSFVv?=
 =?utf-8?B?YTFNY2ZrNTgrUUUwMzYreDFkZ1JibTU2RE1McFdpTlRzYUIyWGFCVTVlNWN1?=
 =?utf-8?B?dWFUWk1mbjU4aWZIVmk1K2pkUzdqWlNSVHlzTWZhOFA1aXNOaEo5MytKVEh5?=
 =?utf-8?B?YUl3ckxMYktiZkhkWW9rc1FmWWhNMjJHbWRLZTY4Mmg4cnlUWjRnZldqTmta?=
 =?utf-8?B?T0NsT0Z0SFkyVDV5TTRLU1RxOVFyV1VpeU9RRERtREdzS0FzU3kwM0tSbEx1?=
 =?utf-8?B?L2hHU0twM2IvUGJDWG5KdUd6YUpRT2lSQU84N3RVM29LMGQzcWNGZ1NIWlBN?=
 =?utf-8?B?UmFucWx4Y2VuQnJIYnR6SThoaGxPdUdSWnpFUUxoTCtyMFpES3ZHaC9mRFVY?=
 =?utf-8?B?RVdyaHFLTGcyL3JhbEpuSDNoNGMxL3Y2eU1iUUtvOGhiT1plRHVJeEJ6UW4r?=
 =?utf-8?B?RzNQcmhLNmxJY2dMdGREZU5jQ3NyRUVJck4rMjk5cCtKRVd4UWdKRFJVYkNE?=
 =?utf-8?B?UlZvaU9EamNjTzNjcXArS1Q4ZlU2NE5OblBoZDdlazRHR2NrbVdxdkxNcDhH?=
 =?utf-8?B?R0VZM3d5R2U5OTNDbk1ydFZoR2kvMm9KRUhlcy9VbXFzMHBvQUVWN1NBenVC?=
 =?utf-8?B?L0djVXVGalRZMlhMT3laRXkzVHRYKzNaMGEzcVpJS1hvNS9vUmhnNGxDUURD?=
 =?utf-8?B?L1l1aC9icmJoUUdadFZycVlNNXlqSjRLeDgyTzBMVjlTL3dDZHVWcUFRd25S?=
 =?utf-8?B?SUxreCs0c3hNY3BSQjVLbmJCdFBLTHh3ZC92Vk1BcFpRcU8zYlpGRkJ6b1Jz?=
 =?utf-8?B?Ujd6MDFvOURDdkJ3bG1RaUhkaXJiZDh0d2QrS0laNXN1dWx0Q0VNeGh4RWJB?=
 =?utf-8?B?TDNoZDJKZGdxdEZybzh0MHI3TnF0ZWxXSmRMOW50dk95MVFUWUpsM3RmQldV?=
 =?utf-8?B?UmJJdXI5MDkxRHhMR0NrMjhYODl1ZzFTYzF6VEROQnVwSXllYmIwSkk1ZG5q?=
 =?utf-8?B?eG11UTBSOUdqSmt5NUpnWG9iY2dLb3hIMXVWNGhSUXdvZGp1UTNmVzJtQ0dL?=
 =?utf-8?B?aFpzOGFLcFVObmZOY1QvTmF6OWdGaHRad0FVMGRrVGFIcnFBNk5rbXJpTmV3?=
 =?utf-8?B?b1RHQ2ZjT3BqQ3FvZFZKd2t4bXZLVW1DTDNYMmxlN3Jtc1F3ekNyMmhtNC9k?=
 =?utf-8?B?Q0ZkSjRnV25ZOGxKdnd2VElGMlNPNkQrcDJXT2RnNmNHYjZGQzBWU0JmaG1O?=
 =?utf-8?B?RnRLMDNsMjdOOC9jak9hQTJXUVVOL2hQbHZWQ3RGUFZ4d1NaRGlBUHpnYzFl?=
 =?utf-8?B?VlYzUm11L2VJTk9OeUhDNGt5WmFYV0pTR0l3VUVkWktVMU1qMEs0TzhBeVlG?=
 =?utf-8?B?K1dXOWRPS3dFZC9NeFRhbHVTOXlReHMxRmVhMGJiaWRrV2Nkb3JlSXBTT0sw?=
 =?utf-8?B?T29RRVg2TDQ5cDRZN0tDQ1Z2UVVhKzRjR2lzV0R2R1VPN0hTNGQyT1o0cDNP?=
 =?utf-8?Q?WFcqys+C6VY/83qfLqMEwLNoQ1oh/gU69kq+8YfpRB3Lc?=
X-MS-Exchange-AntiSpam-MessageData-1: teWRk9Itg10J8w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55ae87cd-8c38-4ed1-1054-08df54231140
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:29:30.2147 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SqGwOJIprbpaRvnbhlCPAdaCfhWQYwDnlt/W4zjhR/5PePuxvr5KQcQEfF8CJzH25I7IKJglIMenBGAEB8fb/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9637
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 1:16 PM JST, Alexandre Courbot wrote:
> Every GMC event received while waiting for the GSP_INIT reply currently
> goes to the load-and-execute dispatcher, which rejects anything else
> with EINVAL. An unrelated event thus fails the boot, where OpenRM
> carries on.
>
> Rename the dispatcher to try_handle_load_exec_event() and return None on
> unrelated events so boot() logs and ignores them instead. A failing
> load-and-execute handler remains fatal, as it leaves the GSP halted.
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> ---
>  drivers/gpu/nova-core/gsp/boot.rs      |  6 +++++-
>  drivers/gpu/nova-core/gsp/cmdq/gmc.rs  |  2 +-
>  drivers/gpu/nova-core/gsp/load_exec.rs | 20 +++++++++-----------
>  3 files changed, 15 insertions(+), 13 deletions(-)
>
> diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/gs=
p/boot.rs
> index 763dbe1f8fdb..1f5a6682b768 100644
> --- a/drivers/gpu/nova-core/gsp/boot.rs
> +++ b/drivers/gpu/nova-core/gsp/boot.rs
> @@ -92,7 +92,11 @@ pub(crate) fn boot(
>          let static_info =3D self
>              .cmdq
>              .send_gmc_command(GspInit::new(pdev, chipset, ctx.vgpu.state=
())?, |event| {
> -                ctx.handle_load_exec_event(libos_dma_address, bootloader=
_app_version, event)
> +                ctx.try_handle_load_exec_event(libos_dma_address, bootlo=
ader_app_version, event)
> +                    .unwrap_or_else(|| {
> +                        event.log(dev);
> +                        Ok(())
> +                    })

What if we just call event.log() in `await_gmc_reply` before calling
`on_event`? Then we don't need to handle this here, we don't need to
widen visibility of `log` and we don't need to make
`handle_load_exec_event` return Option (just have it return Ok(()) for
unrelated events). Because `log` only logs for weird/error states like
unmatched response / unknown id. If we can maintain the invariant that
it's ok to call `log` on correct messages and that it won't print
anything in that case, then I think it's simpler this way.
