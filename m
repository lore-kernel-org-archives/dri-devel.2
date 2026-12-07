Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B1A606A695
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Qh4hofHN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1257A10E495;
	Mon,  7 Dec 2026 12:28:33 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013002.outbound.protection.outlook.com
 [40.107.201.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC62010E495;
 Mon,  7 Dec 2026 12:28:26 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lyHqoigrrRvjQirnymeuWR4k85bgTCtqIEKP+2qzvY56uOIxTOYi90YaBYB7c/zm9n/bpH6RmsWhiavMATLocg78xau4VsXOoFKU3sLUerKohu4/BmF2o1sP29sd5gez5RUj/Bsxp52yxan+T0mU4HewB0p8zkf1LfLxzZ5aJa+cmVwQLKiS8Tv7oOZJkemuRd2YR1OaUWD485Uf+864mxyhJKegIvuXCSnyO5Uku5mj2kYfvTUc20KiLxqSxjr9OTmOjL3n8Us6TNDuwxr3V+TJeEvU9XpXiPnpI58V9fN6PBxeF72qjNqNEAs9P/v+z0Xkz9dpdmKqbo++hYeJaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TgNrSSjAXtEuD22mmid2vG4hTzmlf3c+tZg5uveS2C4=;
 b=EW1bUATYwAqbKiROzoS0LKaWynaD0hF/hJ/4v7LTNZ/zsUa7ZHCp7NkAjPtOgma9FH4r1IpSqKBXYQakdB7JoYU9qQ6lhfJJGy9d1Tze/veLhMaIIdMEdGJ35yR4+q60JC1rcKH4e/cCj/leMXbh7uhw/kxeNA84kZKEsoOQ5Q0/daSg5uRY/ywmFLgAaUkOgIwcYyX6S2L6ei2j5co+BL1xmuGTi+lJnIUHMe6cWYgZ3ly6ss4Rr1MgiSwOGYbuqE8ozqKdeQq1vTYmpeUENKKSZG/MCjuZcUvtAGLmXwSga4uxQcO7imAR++OjO2Jb1us+ijgQTn88xrbw2lN7IA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TgNrSSjAXtEuD22mmid2vG4hTzmlf3c+tZg5uveS2C4=;
 b=Qh4hofHNXvrrzkNGB7RFI0rB8zcE1EV3tXa0W6yN+/WQA3YtmduVYDlt/NKanCpO1SrZtLsiqawQI/lmvlfmZ6msBBV20ac1BejSXQAC8qzE1GXhdfKokZuiSGkh8Dks9C4gr0SdDBkOjcu4oM+DYRkhQdIFIXdkG7qMBAXcXMbWjetbzjwvOEuGCR2Rb3fiOyPwZ0txIy0GG2bkG93Np4tBA9H5+PTpsyWB3zFU9lK9GBrOTC5D/VOMEHcGJv+ndOSeFQw83rFb7k6hwQoFd6yKOlS8Av1rQtNQav1ojGKaQ0cmV5w0U2djcwuxIwKca14sHm92hSZMy7wEaGx48w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 CY8PR12MB7708.namprd12.prod.outlook.com (2603:10b6:930:87::19) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 12:28:19 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:28:18 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 21:28:14 +0900
Message-Id: <DNEI11EIK28E.3RC1Q6PDMB5A2@nvidia.com>
Cc: "Alistair Popple" <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 "Zhi Wang" <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 5/5] gpu: nova-core: gsp: boot: ignore events that are
 not load-and-execute
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "John Hubbard" <jhubbard@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>, "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo
 Krummrich" <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Benno
 Lossin" <lossin@kernel.org>, "Gary Guo" <gary@garyguo.net>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
 <20261204-r000-followups-v1-5-17164ae87e31@nvidia.com>
 <DNE94DDQMTCC.AN7CTITP65WM@nvidia.com>
 <c82e3ff1-a0f9-4138-bd9d-c532d94d5b7b@nvidia.com>
In-Reply-To: <c82e3ff1-a0f9-4138-bd9d-c532d94d5b7b@nvidia.com>
X-ClientProxiedBy: TYCP286CA0078.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b3::15) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|CY8PR12MB7708:EE_
X-MS-Office365-Filtering-Correlation-Id: 153a8a98-fe0c-49bf-6c27-08df545d92fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|366016|23010399003|376014|7416014|5023799004|11063799006|4143699003|6133799003|3023799007|10067099003|22082099003|18002099003|260925021911599003|260925021311599003|260925022911599003|56012099006|261028144727099003|261102123227099003|261009223027099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022075727099003|261009221227099003;
X-Microsoft-Antispam-Message-Info: E/lYzWN6KOMcuM3bWPxuQ4BLvYcQX3RHN4iKJykkuJTcwiMOj1hQkh++gaiysBBu3vwBMEfBizpy9/Qv6U7URzOHD4euO1cgRhLMrIShVD1wRJxbxq0NuhdOK583QLXqtUVvJx8PrDWh1FXHfUfKYBuis84utXd4PAh5VGkjq7lI6eB1ysaAwwZ/Qqt0V8VBwlDWLPOmPWobWznVaKFHcWxXNeLN0ooNUMbthjID2nIT9SWmYp9bgtCbqb9MehP6qmwlf9UjKouEPRG64NmFI17yEHnzvRR0TCmFCWVdZ3I6V2CSTRGl0Jcv8ZXc62QSZj4fBYQsRJwqL8LNJHc9VzsOB69bTixBQyQKsxXhx2qon+0+p4Bmyq3jHEzt02FIgVxCXZRJpzzWiaR5Wox6KFzH7aAdZl31bFqeTKtXmcoi76CUjhRGLzeJDAtQkUxjr87FiESWnOn4euymrB7l1NOUNQI/L1ifUsOs0qophsx4DG/mOrxI5nrmwNnwUk2hlrzXGBri9f6warZvAAiYqdD6sZNwL6zgv88wIH3iRo7vut+s4qdWF/IvMm8y4uxbdXKLfGDmEuovy9ICJKnOJXH0wDxTKSSmtEz6JOmUaVSlDgILb1BweA8XQ4dVZKHEndxAf5QsGVWTR3MJbCa8exKy7zzGOvr7PlOHtXiJ21M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(366016)(23010399003)(376014)(7416014)(5023799004)(11063799006)(4143699003)(6133799003)(3023799007)(10067099003)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(260925022911599003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009221227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MzJFTHVJMkV4bUlqSTNRWkVNYkZEcWh1YjE4NjRFZUM3Rmpxb09kQlRDVDF3?=
 =?utf-8?B?NUNKOE1qWkl5S0RTbVVmR1JkK2pUTGNNZ3M4aTRGZGJ4R0Q2NG1zdklQTHpx?=
 =?utf-8?B?TDhONjMyK0FvN2syeTlQOHlmVnk2ZEVmZWd1ZU1YYWd5Z0hna25peEl1dGhs?=
 =?utf-8?B?ckFsNituU28ySjFuK1FxN1A2dVJGYW5SbDhONDJwMzZQOGdkZ2RGVmh1N1NB?=
 =?utf-8?B?aW4vS2V2a1N4RUFLcmpuWnFhKzVLTDVTWEdJK1hHUTkwMVRDLzVGT0xhQU9k?=
 =?utf-8?B?bnk1OStFc0FRaGp5QlkyN3hxaFBxMzY0L2U2Q3dOS1VZRTRDNVZmNENnemVs?=
 =?utf-8?B?YldPaFNzREw4RjhIOTVvWS9QY1FMQ3UxTytzcExIcDBONFBVOEcxZGh5ajdL?=
 =?utf-8?B?UHBIZlNBSURQbk9wd1VROUV0US9kaFFsQ0IycTVITHMrU2lJcHNSN2hKVTds?=
 =?utf-8?B?emVBckI2QnVMTzk3Y0NSNGtwUDBucFpDakQzMVQ0Q3VyMGxlT00yWUliYzJC?=
 =?utf-8?B?NTMzZ3JWUjFtaWtOcC9jRjFjR3M3SUN6WG9peFpRNWNacktoL1NRVndyK0tI?=
 =?utf-8?B?N0Nqb2l6YVFoUUZtU0FPQWRxZWdIaHlXNHdIQkVIYXloNmgzalZQcHBkd1VG?=
 =?utf-8?B?TWJ1aU5VQmdwT09hZmVzWXZqUFhFc2VPTVUyMk1nS2pSS09zNkJ1aDZ5aHk0?=
 =?utf-8?B?RmNPdXZyTWpFc1RHellDeUthRGo5OFFweGFQaVZNU2JBVTNUTjZQMHloWGRy?=
 =?utf-8?B?ZWdLNWJuNzIyQ3FFTXhlblZCNW9ML0dUWTFVTDZnQkZXdFBlbjBPbkFYY0RZ?=
 =?utf-8?B?REd6TndJUmFpZFZnVUtlSlppSGZCWEl2dmU3cTZhRVhkeGpkbVJKaTNlMmFz?=
 =?utf-8?B?VzN5eWdJYWF6OUMwRTdlYitRdXF4Vlh5d005R2FhZnZXUVhWWUhoaGg5eDFa?=
 =?utf-8?B?T1gwSkQzWm5sZGdYTmVON1lWd3BFL1d2bGs4RG9pN0RmRHkyWEhZVUZCeUwv?=
 =?utf-8?B?cHAwKzB4MzFnK3hva1REN0U4UWFlY0RvNDdJL0FPRXVJN293YWtwbHFRcTJn?=
 =?utf-8?B?MVZDSHpaR2FsTlhUUXF0dmRHc04relpJT2NxN2JPd2ZBVjZxRnU3NVZzdEc4?=
 =?utf-8?B?SytmNVA5cXR5OFZrNWNhNlJCYURpTVVXaG9PQkpJdEEya3ZlSlhlMFRVdHU2?=
 =?utf-8?B?K1ZuRUpjdVQzaCtqeTNkVUFXajdtWXA3bytuV25wSXJaSTB5aVpJRzZUaldC?=
 =?utf-8?B?b0U5d2tvMWEwOGM4TWs0K2l5d2FrMTRpSHB5cHBkQlYxdlBpVUV4bjdSNnlp?=
 =?utf-8?B?K1hTL3J2YkhBOXQ5Mlk3RkJvSVdwK3NuMXFOWXN3MnllSmRDTE5CM1RZcXNx?=
 =?utf-8?B?K0VJZUlKbncyc1I0bU9VT2dZWkozSmVmVlVUVEFFSEFRdnZKVWlqRTRTQTJj?=
 =?utf-8?B?ZjM2a3BGd3BsWXM5SVJ1MGVJaE5HTVJQV051YTlrN1RIRDlGV0FaenNRNTB1?=
 =?utf-8?B?REhEK0cvMDZDTUF3Yk83c1lBUG5lRWdRdmVYRkRFQ2ZxV2pxdWhSSEdHdVZz?=
 =?utf-8?B?Uy9ZaXNNaXQ5SlJYYXhDNHJvRUc5QVIyYnNHNlV4cDkvMzhzbzFrbWlhK214?=
 =?utf-8?B?bVNMU2tvT1pvbnNlcDBpZTdkRTliRExVNUwvMklvN2dWbDI4ZEVKTDJCeUhL?=
 =?utf-8?B?eThybkJqMmZDbGRFOVZyOWdLYXhPcVIvMEZoaldmZXFjYUZJeEJtNnNXdE8y?=
 =?utf-8?B?eFo3ZktvOVZna2lNYmVNV3poUC9PTGxEbG8wNGJMNjlGN1F5S1EyRm84VTZx?=
 =?utf-8?B?Zkd5bDUvVkJIcDA5NXlZeFltRTV1VU9ZUEdaZElJU0MrZWp6aHBuS01SbTdO?=
 =?utf-8?B?OHhrRDMzRjQ5L05hUncxYUh0bEhBK1lRMU9Ba1F2ZUkyNmQvVkVKVW9NNHo4?=
 =?utf-8?B?MmNKeUJTMEMyb0tmRFRuTlBhTWk2Y2NEWVd4VDdkV0RLcFZHcFFjVmVKaFZU?=
 =?utf-8?B?NFcxalNWbnVsWStmUnFSRm93amU2N3NueERaK2wxMk9vZFpTRTI5SEVFWll2?=
 =?utf-8?B?VkpMU2RQaERjMytYWU9mZ1FGZkpvVnRDZmpoOS8zdFZrcXdEM2NrMUZwa3dY?=
 =?utf-8?B?SmpBWFdQYy9pSnNkNWFpZUJ1S0dNNXc2TnowbzVnUDlIbWVCUVVxVTkrRWpU?=
 =?utf-8?B?RE5MeThUZnFlaGdFS09tMEpOYjh4Y1JPdldRTFdiYThGYXBYclgrYmZkcFUx?=
 =?utf-8?B?WWR4N2dPRG0xdGFHcGE5SUJwSTEwZ1kra3lJZnNsb2pPZkFxZmhtQ0NGUU4r?=
 =?utf-8?B?R25SeWlZa2VXUDZCNjJBS091VjdIN0ZPN2g0OUkvVVZFMXYzRjBlalh5MkNX?=
 =?utf-8?Q?HygpOXzN7IB19XuFtOEXgGt9A9HooCDbeWY04mSGy527Z?=
X-MS-Exchange-AntiSpam-MessageData-1: Qew0qSACSxMb1A==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 153a8a98-fe0c-49bf-6c27-08df545d92fd
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:28:18.8326 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +9eY7Wp3AOP0QuhnpQ6JUkVfYjY82uoQ/+vcJYAyqM/mpR1c23AWScDhrxQ4IOvyejMXn0srh5V/HF/CSMnBbA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7708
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

On Mon Dec 7, 2026 at 2:36 PM JST, John Hubbard wrote:
> On 12/6/26 9:29 PM, Eliot Courtney wrote:
>> On Fri Dec 4, 2026 at 1:16 PM JST, Alexandre Courbot wrote:
>>> Every GMC event received while waiting for the GSP_INIT reply currently
>>> goes to the load-and-execute dispatcher, which rejects anything else
>>> with EINVAL. An unrelated event thus fails the boot, where OpenRM
>>> carries on.
>>>
>>> Rename the dispatcher to try_handle_load_exec_event() and return None o=
n
>>> unrelated events so boot() logs and ignores them instead. A failing
>>> load-and-execute handler remains fatal, as it leaves the GSP halted.
>>>
>>> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
>>> ---
>>>   drivers/gpu/nova-core/gsp/boot.rs      |  6 +++++-
>>>   drivers/gpu/nova-core/gsp/cmdq/gmc.rs  |  2 +-
>>>   drivers/gpu/nova-core/gsp/load_exec.rs | 20 +++++++++-----------
>>>   3 files changed, 15 insertions(+), 13 deletions(-)
>>>
>>> diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/=
gsp/boot.rs
>>> index 763dbe1f8fdb..1f5a6682b768 100644
>>> --- a/drivers/gpu/nova-core/gsp/boot.rs
>>> +++ b/drivers/gpu/nova-core/gsp/boot.rs
>>> @@ -92,7 +92,11 @@ pub(crate) fn boot(
>>>           let static_info =3D self
>>>               .cmdq
>>>               .send_gmc_command(GspInit::new(pdev, chipset, ctx.vgpu.st=
ate())?, |event| {
>>> -                ctx.handle_load_exec_event(libos_dma_address, bootload=
er_app_version, event)
>>> +                ctx.try_handle_load_exec_event(libos_dma_address, boot=
loader_app_version, event)
>>> +                    .unwrap_or_else(|| {
>>> +                        event.log(dev);
>>> +                        Ok(())
>>> +                    })
>>=20
>> What if we just call event.log() in `await_gmc_reply` before calling
>> `on_event`? Then we don't need to handle this here, we don't need to
>> widen visibility of `log` and we don't need to make
>> `handle_load_exec_event` return Option (just have it return Ok(()) for
>> unrelated events). Because `log` only logs for weird/error states like
>> unmatched response / unknown id. If we can maintain the invariant that
>> it's ok to call `log` on correct messages and that it won't print
>> anything in that case, then I think it's simpler this way.
>
> So it's really acting more like
>
>      event.maybe_log(dev);
>
> ? I don't have a strong opinion about code structure, but I don't think
> we want code that seems to say "log this", and have it not log anything.
>
> thanks,

Yes, and yeah agreed. I think you are right that this is odd. The
knowledge of what went wrong/right is currently oddly split - log()
detects some conditions to not log (e.g. known command ids), but still
requires callers to only call it sometimes since e.g. it doesn't know if
a response was unclaimed or not. If we take this to the logical
conclusion, i.e. make the caller responsible for knowing the context of
when to log, we can do this instead of patches 4+5 of this series. It's
essentially encode reply vs event at the type level, and get rid of the
'maybe_log'. That looks like this (rough shape, AI generated but I
reviewed it):

diff --git a/Documentation/gpu/nova/core/interrupts.rst b/Documentation/gpu=
/nova/core/interrupts.rst
index a155c0532cfc..bb3509f636a3 100644
--- a/Documentation/gpu/nova/core/interrupts.rst
+++ b/Documentation/gpu/nova/core/interrupts.rst
@@ -581,16 +581,16 @@ reply or an unsolicited event:
=20
 GMC replies match on command ID and sequence number, and GMC events arrivi=
ng
 during a wait go to the caller's handler; unclaimed replies and unknown co=
mmand
-IDs are logged at warning level, and other GMC events are dropped.
+IDs are logged at warning level, and other GMC events are dropped. Element=
s of
+unsupported NVDM types are also logged at warning level and dropped.
=20
 A command's reply must carry the RPC sequence number that nova-core wrote =
into
 the command, as well as its function code to be considered a reply to that
 command. An unsolicited event answers no command, so a caller awaiting one
 matches on the function code alone.
=20
-The read pointer advances past every valid element, whether it matched or =
was
-an event. An element that fails framing or message-header validation, or
-carries an unsupported NVDM type, stays at the queue head and every later
+The read pointer advances past every element that passes framing and
+message-header validation; otherwise it stays at the queue head and every =
later
 receive fails with ``EIO`` until the device is reset.
=20
 The polling path and the IRQ thread both read the queue under the command-=
queue
diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gsp/=
cmdq.rs
index f6bede6a77e7..09df593dab16 100644
--- a/drivers/gpu/nova-core/gsp/cmdq.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq.rs
@@ -428,20 +428,12 @@ struct GspMessage<'a> {
=20
 /// A message whose protocol layer has been parsed and validated.
 enum GspParsedMessage<'a> {
+    /// A [GMC event](gmc::GmcEvent).
+    GmcEvent(gmc::GmcEvent<'a>),
+    /// A [GMC reply](gmc::GmcReply).
+    GmcReply(gmc::GmcReply<'a>),
     /// A [RPC message](rpc::RpcMessage).
     Rpc(rpc::RpcMessage<'a>),
-    /// A [GMC message](gmc::GmcMessage).
-    Gmc(gmc::GmcMessage<'a>),
-}
-
-impl GspParsedMessage<'_> {
-    /// Log the message on `dev`.
-    fn log(&self, dev: &device::Device) {
-        match self {
-            GspParsedMessage::Rpc(rpc) =3D> rpc.log(dev),
-            GspParsedMessage::Gmc(gmc) =3D> gmc.log(dev),
-        }
-    }
 }
=20
 /// GSP command queue.
@@ -515,16 +507,16 @@ fn with_inner_locked<R>(&self, f: impl FnOnce(&mut Cm=
dqInner<'_>) -> R) -> R {
         self.with_inner(|inner| f(&mut inner.lock()))
     }
=20
-    /// Logs and consumes every message the GSP has already posted, and re=
turns without waiting for
-    /// more.
+    /// Consumes every message the GSP has already posted, logging unknown=
 messages, GSP error
+    /// events, and unclaimed GMC replies, and returns without waiting for=
 more.
     ///
-    /// No caller is waiting for a reply while this holds the queue mutex,=
 so every message is
-    /// logged as an event. See "Draining the GSP-to-CPU queue" in
+    /// No caller is waiting for a reply while this holds the queue mutex,=
 so any GMC reply is
+    /// logged as unclaimed and other messages are consumed. See "Draining=
 the GSP-to-CPU queue" in
     /// `Documentation/gpu/nova/core/interrupts.rst`.
     ///
     /// # Errors
     ///
-    /// `EIO` if a message fails framing validation.
+    /// `EIO` if a message fails framing or message-header validation.
     pub(crate) fn drain(&self) -> Result {
         self.with_inner_locked(|inner| inner.drain())
     }
@@ -637,54 +629,57 @@ fn wait_for_msg(&self, timeout: Delta) -> Result<GspM=
essage<'_>> {
         Ok(GspMessage { header, contents })
     }
=20
-    /// Wait for the next element on the message queue, pass it to `f`, ad=
vance the read pointer
-    /// past the message, and return the result of `f`.
+    /// Wait for the next element on the message queue, pass it to `f` if =
its protocol layer
+    /// recognizes it, advance the read pointer past the element, and retu=
rn the result of `f`.
     ///
-    /// The read pointer advances regardless of whether `f` succeeds or no=
t.
+    /// Returns `Ok(None)` without calling `f` when the element carries an=
 unsupported NVDM type
+    /// or an unknown RPC function or GMC command ID; those elements are l=
ogged at warning level
+    /// and consumed.
+    ///
+    /// Once framing and message-header validation succeed, the read point=
er advances regardless of
+    /// whether `f` is called or succeeds.
     ///
     /// # Errors
     ///
     /// - `ETIMEDOUT` if `timeout` has elapsed before any message becomes =
available.
-    /// - `EIO` if a message fails framing validation, or carries an NVDM =
type that the queue does
-    ///   not use. In this case, the read pointer does not advance and the=
 queue is stalled. This
-    ///   is a fatal error.
-    ///
-    /// If an error is returned, then `f` has not been called.
-    ///
-    /// Note that `R` may itself be a [`Result`]. In this case, the above =
only applies to the outer
-    /// [`Result`] returned by this method.
+    /// - `EIO` if a message fails framing or message-header validation. I=
n this case, `f` is not
+    ///   called, the read pointer does not advance, and the queue is stal=
led. This is a fatal
+    ///   error.
+    /// - Any error returned by `f` (after the read pointer has advanced).
     fn consume_element<R>(
         &mut self,
         timeout: Delta,
-        f: impl FnOnce(GspParsedMessage<'_>) -> R,
-    ) -> Result<R> {
+        f: impl FnOnce(GspParsedMessage<'_>) -> Result<Option<R>>,
+    ) -> Result<Option<R>> {
         let message =3D self.wait_for_msg(timeout)?;
         let elem_count =3D message.header.element_count();
=20
         // The NVDM type of the queue element header selects the message h=
eader that follows.
-        let message =3D match message.header.nvdm_type() {
+        let nvdm_header =3D message.header.nvdm_header();
+        let message =3D match nvdm_header.nvdm_type() {
             Ok(NvdmType::RmRpc) =3D> {
-                GspParsedMessage::Rpc(rpc::RpcMessage::parse(self.dev, mes=
sage)?)
+                rpc::RpcMessage::parse(self.dev, message)?.map(GspParsedMe=
ssage::Rpc)
             }
-            Ok(NvdmType::GmcApi) =3D> {
-                GspParsedMessage::Gmc(gmc::GmcMessage::parse(self.dev, mes=
sage)?)
-            }
-            nvdm_type =3D> {
-                dev_err!(
-                    &self.dev,
-                    "GSP receive: unexpected NVDM type {:?}\n",
-                    nvdm_type
+            Ok(NvdmType::GmcApi) =3D> gmc::parse(self.dev, message)?,
+            _ =3D> {
+                dev_warn!(
+                    self.dev,
+                    "GSP receive: ignoring unsupported NVDM header {:x?}\n=
",
+                    nvdm_header,
                 );
-                return Err(EIO);
+                None
             }
         };
=20
-        let res =3D f(message);
+        let res =3D match message {
+            Some(message) =3D> f(message),
+            None =3D> Ok(None),
+        };
=20
         // Advance the read pointer past this message.
         self.gsp_mem.advance_cpu_read_ptr(elem_count);
=20
-        Ok(res)
+        res
     }
=20
     /// Consumes messages from the queue until a message that satisfies `f=
` is encountered, and
@@ -700,7 +695,7 @@ fn consume_element<R>(
     ///
     /// - `ETIMEDOUT` if no message satisfying `f` arrives before the dead=
line, however many other
     ///   messages arrive while waiting.
-    /// - `EIO` if a message fails framing validation.
+    /// - `EIO` if a message fails framing or message-header validation.
     /// - Any error returned by `f`.
     fn await_msg_with<R>(
         &mut self,
@@ -713,21 +708,27 @@ fn await_msg_with<R>(
             if remaining.is_negative() {
                 break Err(ETIMEDOUT);
             }
-            if let Some(m) =3D self.consume_element(remaining, &f)?? {
+            if let Some(m) =3D self.consume_element(remaining, &f)? {
                 break Ok(m);
             }
         }
     }
=20
-    /// Logs and consumes every message the queue holds.
+    /// Consumes every message the queue holds, logging unknown messages, =
GSP error events, and
+    /// unclaimed GMC replies.
     ///
     /// # Errors
     ///
-    /// `EIO` if a message fails framing validation.
+    /// `EIO` if a message fails framing or message-header validation.
     fn drain(&mut self) -> Result {
         loop {
-            match self.consume_element(Delta::ZERO, |message| message.log(=
self.dev)) {
-                Ok(()) =3D> (),
+            match self.consume_element::<()>(Delta::ZERO, |message| {
+                if let GspParsedMessage::GmcReply(reply) =3D message {
+                    reply.log_unclaimed(self.dev);
+                }
+                Ok(None)
+            }) {
+                Ok(_) =3D> (),
                 // No more message pending on the queue, drain is complete=
.
                 Err(ETIMEDOUT) =3D> return Ok(()),
                 // Other errors are fatal, and stall the queue.
diff --git a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs b/drivers/gpu/nova-core/=
gsp/cmdq/gmc.rs
index 6565a8fb0e96..f96a26673a1e 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/gmc.rs
@@ -194,116 +194,120 @@ fn read(
     }
 }
=20
-/// A GMC message ready to be processed from the message queue.
-pub(crate) struct GmcMessage<'a> {
-    // Reference to the GMC API header of the message.
-    header: &'a GmcApiHeader,
-    // Slices to the payload of the message. The second slice is empty unl=
ess the message loops
-    // over the message queue.
-    contents: (&'a [u8], &'a [u8]),
+/// A GMC event received from the GSP.
+pub(crate) struct GmcEvent<'a> {
+    /// Command ID of the event.
+    pub(crate) command: GmcCommandId,
+    /// Slices to the payload of the event. The second slice is empty unle=
ss the message loops
+    /// over the message queue.
+    pub(crate) payload: (&'a [u8], &'a [u8]),
 }
=20
-impl<'a> GmcMessage<'a> {
-    /// Validates the GMC layer of `element` and returns its GMC API heade=
r and its contents.
-    ///
-    /// # Errors
-    ///
-    /// - `EIO` if the element is shorter than the GMC API header, or if t=
he GMC API header and
-    ///   queue element header advertise different payload lengths.
-    pub(super) fn parse(dev: &device::Device, element: GspMessage<'a>) -> =
Result<GmcMessage<'a>> {
-        static_assert!(
-            size_of::<QueueElementHeader>() + size_of::<GmcApiHeader>() <=
=3D GSP_PAGE_SIZE
-        );
+/// A GMC reply received from the GSP.
+pub(super) struct GmcReply<'a> {
+    /// Command ID of the request this reply answers.
+    command: GmcCommandId,
+    /// Sequence number copied from the request.
+    sequence: u64,
+    /// `NV_STATUS` code reported by GSP-RM.
+    status: u32,
+    /// Slices to the payload of the reply. The second slice is empty unle=
ss the message loops
+    /// over the message queue.
+    payload: (&'a [u8], &'a [u8]),
+}
=20
-        let GspMessage {
-            contents: (slice_1, slice_2),
-            ..
-        } =3D element;
-
-        // Per the `static_assert!` above, the queue element header and th=
e GMC API header together
-        // are guaranteed to fit entirely into a single page, so it's ok t=
o only look at `slice_1`
-        // here.
-        let (gmc_header, slice_1) =3D GmcApiHeader::from_bytes_prefix(slic=
e_1).ok_or(EIO)?;
-        let payload_size =3D gmc_header.payload_size();
-
-        dev_dbg!(
+impl GmcReply<'_> {
+    /// Logs a warning that no waiter claimed this reply.
+    pub(super) fn log_unclaimed(&self, dev: &device::Device) {
+        dev_warn!(
             dev,
-            "GSP GMC: receive: seq# {}, command=3D{:?}, length=3D0x{:x}\n"=
,
-            gmc_header.sequence(),
-            gmc_header.command(),
+            "unclaimed GSP GMC reply to {:?} (seq {})\n",
+            self.command,
+            self.sequence,
+        );
+    }
+}
+
+/// Validates the GMC layer of `element` and classifies it as a reply or a=
n event.
+///
+/// Logs a warning and returns `Ok(None)` if the command ID is unknown.
+///
+/// # Errors
+///
+/// - `EIO` if the element is shorter than the GMC API header, or if the G=
MC API header and queue
+///   element header advertise different payload lengths.
+pub(super) fn parse<'a>(
+    dev: &device::Device,
+    element: GspMessage<'a>,
+) -> Result<Option<GspParsedMessage<'a>>> {
+    static_assert!(size_of::<QueueElementHeader>() + size_of::<GmcApiHeade=
r>() <=3D GSP_PAGE_SIZE);
+
+    let GspMessage {
+        contents: (slice_1, slice_2),
+        ..
+    } =3D element;
+
+    // Per the `static_assert!` above, the queue element header and the GM=
C API header together
+    // are guaranteed to fit entirely into a single page, so it's ok to on=
ly look at `slice_1`
+    // here.
+    let (gmc_header, slice_1) =3D GmcApiHeader::from_bytes_prefix(slice_1)=
.ok_or(EIO)?;
+    let payload_size =3D gmc_header.payload_size();
+    let command =3D gmc_header.command();
+    let sequence =3D gmc_header.sequence();
+
+    dev_dbg!(
+        dev,
+        "GSP GMC: receive: seq# {}, command=3D{:?}, length=3D0x{:x}\n",
+        sequence,
+        command,
+        payload_size,
+    );
+
+    // GSP-RM writes both lengths from the same payload, so a difference m=
eans that one of the
+    // two headers is corrupt, and the driver cannot know which.
+    let contents_len =3D slice_1.len() + slice_2.len();
+    if contents_len !=3D payload_size {
+        dev_err!(
+            dev,
+            "GSP GMC: payload is {} bytes in the queue element header but =
{} in the GMC API header\n",
+            contents_len,
             payload_size,
         );
-
-        // GSP-RM writes both lengths from the same payload, so a differen=
ce means that one of the
-        // two headers is corrupt, and the driver cannot know which.
-        let contents_len =3D slice_1.len() + slice_2.len();
-        if contents_len !=3D payload_size {
-            dev_err!(
-                dev,
-                "GSP GMC: payload is {} bytes in the queue element header =
but {} in the GMC API header\n",
-                contents_len,
-                payload_size,
-            );
-            return Err(EIO);
-        }
-
-        Ok(GmcMessage {
-            header: gmc_header,
-            contents: (slice_1, slice_2),
-        })
+        return Err(EIO);
     }
=20
-    /// Returns the GMC API header of the message.
-    pub(crate) fn header(&self) -> &'a GmcApiHeader {
-        self.header
-    }
+    let Ok(id) =3D command.id() else {
+        dev_warn!(
+            dev,
+            "unknown GSP GMC command {:?} (seq {})\n",
+            command,
+            sequence,
+        );
+        return Ok(None);
+    };
=20
-    /// Returns the payload of the message.
-    ///
-    /// The second slice is empty unless the message loops over the messag=
e queue.
-    pub(crate) fn payload(&self) -> (&'a [u8], &'a [u8]) {
-        self.contents
-    }
-
-    /// Returns the status code of this message if it is the reply to `com=
mand` sent with sequence
-    /// number `seq`, `None` otherwise.
-    fn reply_status(&self, command: GmcCommandId, seq: u32) -> Option<u32>=
 {
-        if matches!(self.header.command().id(), Ok(id) if id =3D=3D comman=
d)
-            && self.header.sequence() =3D=3D u64::from(seq)
-        {
-            self.header.status()
-        } else {
-            None
-        }
-    }
-
-    /// Logs an event, meaning a message that no caller was waiting for.
-    ///
-    /// A reply that nobody claimed (e.g. one that arrived after its reque=
st timed out) and an
-    /// unknown command id are logged at warning level. Other events are n=
ot logged.
-    pub(super) fn log(&self, dev: &device::Device) {
-        let command =3D self.header.command();
-        let seq =3D self.header.sequence();
-
-        match command.id() {
-            Ok(id) if command.is_response() =3D> {
-                dev_warn!(dev, "unclaimed GSP GMC reply to {:?} (seq {})\n=
", id, seq);
-            }
-            // Nothing to do for the remaining known command ids.
-            Ok(_) =3D> {}
-            Err(_) =3D> {
-                dev_warn!(dev, "unknown GSP GMC command {:?} (seq {})\n", =
command, seq);
-            }
-        }
-    }
+    let payload =3D (slice_1, slice_2);
+    Ok(Some(match gmc_header.status() {
+        Some(status) =3D> GspParsedMessage::GmcReply(GmcReply {
+            command: id,
+            sequence,
+            status,
+            payload,
+        }),
+        None =3D> GspParsedMessage::GmcEvent(GmcEvent {
+            command: id,
+            payload,
+        }),
+    }))
 }
=20
 impl Cmdq<'_> {
     /// Sends `command` to the GSP and waits for the reply.
     ///
-    /// GMC events that arrive before the reply are passed to `on_event`, =
and RPC messages are
-    /// logged and consumed. The boot sequence relies on this to handle th=
e load-and-execute
-    /// events that GSP-RM raises before it answers `GSP_INIT`.
+    /// Known GMC events that arrive before the reply are passed to `on_ev=
ent`. Other messages are
+    /// consumed, logging unknown messages, GSP error events, and unexpect=
ed GMC replies. The boot
+    /// sequence relies on this to handle the load-and-execute events that=
 GSP-RM raises before it
+    /// answers `GSP_INIT`.
     ///
     /// The queue is locked for the entire send+receive cycle, including t=
he calls to `on_event`,
     /// to ensure that no other command can be interleaved. `on_event` mus=
t thus not use the queue.
@@ -321,14 +325,14 @@ impl Cmdq<'_> {
     ///   arrive while waiting.
     /// - `EIO` if the variable payload requested by the command has not b=
een entirely
     ///   written to by its [`CommandToGsp::init_variable_payload`] method=
, or if a message fails
-    ///   framing validation.
+    ///   framing or message-header validation.
     ///
     /// Error codes returned by the command and reply initializers, and by=
 `on_event`, are
     /// propagated as-is.
     pub(crate) fn send_gmc_command<C>(
         &self,
         command: C,
-        on_event: impl Fn(&GmcMessage<'_>) -> Result,
+        on_event: impl Fn(&GmcEvent<'_>) -> Result,
     ) -> Result<Result<C::Reply, u32>>
     where
         C: CommandToGsp,
@@ -387,8 +391,9 @@ fn send_gmc_command<C>(&mut self, command: C) -> Result=
<u32>
     /// Receives the reply of type `C::Reply` to the command sent with seq=
uence number `seq`,
     /// waiting up to [`CommandToGsp::COMPLETION_TIMEOUT`] from the call.
     ///
-    /// Any GMC event that arrives first is passed to `on_event`, and any =
RPC message is logged.
-    /// Neither extends the deadline.
+    /// Any known GMC event that arrives first is passed to `on_event`, an=
d any other message is
+    /// consumed (logging unknown messages, GSP error events, and unexpect=
ed GMC replies). Neither
+    /// extends the deadline.
     ///
     /// Returns `Ok(Err(status))` if the reply carries a status other than=
 `NV_OK`.
     ///
@@ -396,13 +401,13 @@ fn send_gmc_command<C>(&mut self, command: C) -> Resu=
lt<u32>
     ///
     /// - `ETIMEDOUT` if the reply does not arrive before the deadline, ho=
wever many other messages
     ///   arrive while waiting.
-    /// - `EIO` if a message fails framing validation.
+    /// - `EIO` if a message fails framing or message-header validation.
     ///
     /// Error codes returned by [`MessageFromGsp::read`] and by `on_event`=
 are propagated as-is.
     fn await_gmc_reply<C: CommandToGsp>(
         &mut self,
         seq: u32,
-        on_event: impl Fn(&GmcMessage<'_>) -> Result,
+        on_event: impl Fn(&GmcEvent<'_>) -> Result,
     ) -> Result<Result<C::Reply, u32>>
     where
         C::Reply: MessageFromGsp,
@@ -412,50 +417,41 @@ fn await_gmc_reply<C: CommandToGsp>(
         let dev =3D self.dev;
=20
         self.await_msg_with(C::COMPLETION_TIMEOUT, |message| {
-            let gmc_message =3D match message {
-                GspParsedMessage::Gmc(gmc_message) =3D> gmc_message,
-                _ =3D> {
-                    message.log(dev);
+            let reply =3D match message {
+                GspParsedMessage::GmcReply(reply) =3D> reply,
+                GspParsedMessage::GmcEvent(event) =3D> {
+                    on_event(&event)?;
                     return Ok(None);
                 }
+                GspParsedMessage::Rpc(_) =3D> return Ok(None),
             };
=20
-            // TODO: use `NvStatus` instead of `u32` for status once it la=
nds.
-            let status =3D match gmc_message.reply_status(C::COMMAND, seq)=
 {
-                Some(status) =3D> status,
-                // Reply to another command, e.g. one that timed out earli=
er.
-                None if gmc_message.header.command().is_response() =3D> {
-                    dev_warn!(
-                        dev,
-                        "GSP GMC: unexpected reply ({:?}, {}) while waitin=
g for ({:?}, {})\n",
-                        gmc_message.header.command(),
-                        gmc_message.header.sequence(),
-                        C::COMMAND,
-                        seq,
-                    );
-                    return Ok(None);
-                }
-                // Regular event, pass to handler.
-                None =3D> {
-                    on_event(&gmc_message)?;
-                    return Ok(None);
-                }
-            };
+            if reply.command !=3D C::COMMAND || reply.sequence !=3D u64::f=
rom(seq) {
+                dev_warn!(
+                    dev,
+                    "GSP GMC: unexpected reply ({:?}, {}) while waiting fo=
r ({:?}, {})\n",
+                    reply.command,
+                    reply.sequence,
+                    C::COMMAND,
+                    seq,
+                );
+                return Ok(None);
+            }
=20
             // `NV_OK` is zero, any other value means the command has fail=
ed.
-            if status !=3D 0 {
+            // TODO: use `NvStatus` instead of `u32` for status once it la=
nds.
+            if reply.status !=3D 0 {
                 dev_dbg!(
                     dev,
                     "GSP GMC: command {:?} failed with status {:#x}\n",
                     C::COMMAND,
-                    status
+                    reply.status,
                 );
=20
-                return Ok(Some(Err(status)));
+                return Ok(Some(Err(reply.status)));
             }
=20
-            let mut sbuffer =3D
-                SBufferIter::new_reader([gmc_message.contents.0, gmc_messa=
ge.contents.1]);
+            let mut sbuffer =3D SBufferIter::new_reader([reply.payload.0, =
reply.payload.1]);
=20
             C::Reply::read(&mut sbuffer)
                 .map_err(Error::from)
diff --git a/drivers/gpu/nova-core/gsp/cmdq/rpc.rs b/drivers/gpu/nova-core/=
gsp/cmdq/rpc.rs
index fb7397012804..c410308565ee 100644
--- a/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
+++ b/drivers/gpu/nova-core/gsp/cmdq/rpc.rs
@@ -184,22 +184,30 @@ fn read(
=20
 /// A RPC message ready to be processed from the message queue.
 pub(super) struct RpcMessage<'a> {
-    // Reference to the RPC header of the message.
-    header: &'a RpcMessageHeader,
-    // Slices to the contents of the message. The second slice is empty un=
less the message loops
-    // over the message queue.
+    /// Validated RPC function of the message.
+    function: MsgFunction,
+    /// Sequence number of the message.
+    sequence: u32,
+    /// Slices to the contents of the message. The second slice is empty u=
nless the message loops
+    /// over the message queue.
     contents: (&'a [u8], &'a [u8]),
 }
=20
 impl<'a> RpcMessage<'a> {
-    /// Validate the RPC layer of `element` and returns its RPC header and=
 its contents trimmed down
-    /// to the RPC payload.
+    /// Validate the RPC layer of `element` and returns its parsed RPC mes=
sage trimmed down to the
+    /// RPC payload.
+    ///
+    /// Logs a warning and returns `Ok(None)` if the function code is unkn=
own. OS error and
+    /// robust-channel records are logged at error level.
     ///
     /// # Errors
     ///
     /// - `EIO` if the element is shorter than the RPC header, or than the=
 payload length
     ///   advertised by the RPC header.
-    pub(super) fn parse(dev: &device::Device, element: GspMessage<'a>) -> =
Result<RpcMessage<'a>> {
+    pub(super) fn parse(
+        dev: &device::Device,
+        element: GspMessage<'a>,
+    ) -> Result<Option<RpcMessage<'a>>> {
         let GspMessage {
             contents: (slice_1, slice_2),
             ..
@@ -209,54 +217,59 @@ pub(super) fn parse(dev: &device::Device, element: Gs=
pMessage<'a>) -> Result<Rpc
         // into a single page, so it's ok to only look at `slice_1` here.
         let (rpc_header, slice_1) =3D RpcMessageHeader::from_bytes_prefix(=
slice_1).ok_or(EIO)?;
         let payload_length =3D rpc_header.rpc_length();
+        let function =3D rpc_header.function();
+        let sequence =3D rpc_header.sequence();
=20
         dev_dbg!(
             dev,
             "GSP RPC: receive: seq# {}, function=3D{:?}, length=3D0x{:x}\n=
",
-            rpc_header.sequence(),
-            rpc_header.function(),
+            sequence,
+            function,
             payload_length,
         );
=20
-        Ok(RpcMessage {
-            header: rpc_header,
-            contents: super::trim_message_slice((slice_1, slice_2), payloa=
d_length)?,
-        })
-    }
+        let contents =3D super::trim_message_slice((slice_1, slice_2), pay=
load_length)?;
=20
-    /// Logs an event, meaning a message that no caller was waiting for.
-    ///
-    /// An OS error or robust-channel record is logged at error level and =
an unknown function code
-    /// at warning level. Other events are not logged.
-    pub(super) fn log(&self, dev: &device::Device) {
-        let function =3D self.header.function();
-        let seq =3D self.header.sequence();
-
-        match function {
-            Ok(MsgFunction::OsErrorLog) =3D> {
-                dev_err!(dev, "GSP reported an OS error (seq {})\n", seq);
-            }
-            Ok(MsgFunction::RcTriggered) =3D> {
-                dev_err!(dev, "GSP triggered robust-channel recovery (seq =
{})\n", seq);
-            }
-            // Nothing to do for the remaining known function codes.
-            Ok(_) =3D> {}
+        let function =3D match function {
+            Ok(function) =3D> function,
             Err(raw) =3D> {
                 dev_warn!(
                     dev,
                     "unknown GSP message function {:#x} (seq {})\n",
                     raw,
-                    seq
+                    sequence,
+                );
+                return Ok(None);
+            }
+        };
+
+        match function {
+            MsgFunction::OsErrorLog =3D> {
+                dev_err!(dev, "GSP reported an OS error (seq {})\n", seque=
nce);
+            }
+            MsgFunction::RcTriggered =3D> {
+                dev_err!(
+                    dev,
+                    "GSP triggered robust-channel recovery (seq {})\n",
+                    sequence,
                 );
             }
+            _ =3D> {}
         }
+
+        Ok(Some(RpcMessage {
+            function,
+            sequence,
+            contents,
+        }))
     }
 }
=20
 impl Cmdq<'_> {
     /// Sends `command` to the GSP and waits for the reply.
     ///
-    /// Events that arrive before the reply are logged and consumed.
+    /// Messages that arrive before the reply are consumed, logging unknow=
n messages, GSP error
+    /// events, stale replies, and unclaimed GMC replies.
     ///
     /// The queue is locked for the entire send+receive cycle to ensure th=
at no other command can
     /// be interleaved.
@@ -301,8 +314,8 @@ pub(crate) fn send_rpc_command_no_wait<M>(&self, comman=
d: M) -> Result
         self.with_inner_locked(|inner| inner.send_rpc_command(command).map=
(|_| ()))
     }
=20
-    /// Waits for an unsolicited GSP event of type `M`. Events that arrive=
 before it are logged and
-    /// consumed.
+    /// Waits for an unsolicited GSP event of type `M`. Messages that arri=
ve before it are
+    /// consumed, logging unknown messages, GSP error events, and unclaime=
d GMC replies.
     ///
     /// Events answer no command and are matched on function code alone.
     ///
@@ -313,7 +326,7 @@ pub(crate) fn send_rpc_command_no_wait<M>(&self, comman=
d: M) -> Result
     ///
     /// - `ETIMEDOUT` if the event does not arrive within [`Self::RECEIVE_=
TIMEOUT`] of the call,
     ///   however many other events arrive while waiting.
-    /// - `EIO` if a message fails framing validation.
+    /// - `EIO` if a message fails framing or message-header validation.
     ///
     /// Error codes returned by [`MessageFromGsp::read`] are propagated as=
-is.
     pub(crate) fn await_rpc_msg<M: MessageFromGsp>(&self) -> Result<M>
@@ -361,14 +374,14 @@ fn send_rpc_command<M>(&mut self, command: M) -> Resu=
lt<u32>
     ///
     /// If `expected_seq` is set, then the message must carry that sequenc=
e number too.
     ///
-    /// Any other message that arrives first is logged as an event and doe=
s not extend the
-    /// deadline.
+    /// Any other message that arrives first is consumed (logging unknown =
messages, GSP error
+    /// events, stale replies, and unclaimed GMC replies) and does not ext=
end the deadline.
     ///
     /// # Errors
     ///
     /// - `ETIMEDOUT` if no message of type `M` arrives before the deadlin=
e, however many other
     ///   messages arrive while waiting.
-    /// - `EIO` if a message fails framing validation.
+    /// - `EIO` if a message fails framing or message-header validation.
     ///
     /// Error codes returned by [`MessageFromGsp::read`] are propagated as=
-is.
     fn await_rpc_msg<M: MessageFromGsp>(&mut self, expected_seq: Option<u3=
2>) -> Result<M>
@@ -379,47 +392,46 @@ fn await_rpc_msg<M: MessageFromGsp>(&mut self, expect=
ed_seq: Option<u32>) -> Res
         let f =3D |message: GspParsedMessage<'_>| {
             let rpc_message =3D match message {
                 GspParsedMessage::Rpc(rpc_message) =3D> rpc_message,
-                _ =3D> {
-                    message.log(self.dev);
+                GspParsedMessage::GmcReply(reply) =3D> {
+                    reply.log_unclaimed(self.dev);
                     return Ok(None);
                 }
+                GspParsedMessage::GmcEvent(_) =3D> return Ok(None),
             };
-            let function =3D rpc_message.header.function();
-            let seq =3D rpc_message.header.sequence();
-            let func_matches =3D matches!(function, Ok(f) if f =3D=3D M::F=
UNCTION);
-            let seq_matches =3D expected_seq.is_none_or(|expected| seq =3D=
=3D expected);
-            if func_matches && seq_matches {
-                let (cmd, contents_1) =3D
-                    M::Message::from_bytes_prefix(rpc_message.contents.0).=
ok_or(EIO)?;
-                let mut sbuffer =3D SBufferIter::new_reader([contents_1, r=
pc_message.contents.1]);
=20
-                M::read(cmd, &mut sbuffer)
-                    .map_err(Error::from)
-                    .inspect(|_| {
-                        if !sbuffer.is_empty() {
-                            dev_warn!(
-                                self.dev,
-                                "GSP message {:?} has unprocessed data\n",
-                                M::FUNCTION
-                            );
-                        }
-                    })
-                    .map(Some)
-            } else if func_matches {
-                dev_warn!(
-                    self.dev,
-                    "GSP RPC: dropping stale {:?} reply (seq {}, awaiting =
{:?})\n",
-                    M::FUNCTION,
-                    seq,
-                    expected_seq,
-                );
-
-                Ok(None)
-            } else {
-                rpc_message.log(self.dev);
-
-                Ok(None)
+            if rpc_message.function !=3D M::FUNCTION {
+                return Ok(None);
             }
+
+            if let Some(expected) =3D expected_seq {
+                if rpc_message.sequence !=3D expected {
+                    dev_warn!(
+                        self.dev,
+                        "GSP RPC: dropping stale {:?} reply (seq {}, await=
ing {})\n",
+                        M::FUNCTION,
+                        rpc_message.sequence,
+                        expected,
+                    );
+                    return Ok(None);
+                }
+            }
+
+            let (cmd, contents_1) =3D
+                M::Message::from_bytes_prefix(rpc_message.contents.0).ok_o=
r(EIO)?;
+            let mut sbuffer =3D SBufferIter::new_reader([contents_1, rpc_m=
essage.contents.1]);
+
+            M::read(cmd, &mut sbuffer)
+                .map_err(Error::from)
+                .inspect(|_| {
+                    if !sbuffer.is_empty() {
+                        dev_warn!(
+                            self.dev,
+                            "GSP message {:?} has unprocessed data\n",
+                            M::FUNCTION
+                        );
+                    }
+                })
+                .map(Some)
         };
=20
         self.await_msg_with(Cmdq::RECEIVE_TIMEOUT, f)
diff --git a/drivers/gpu/nova-core/gsp/fw.rs b/drivers/gpu/nova-core/gsp/fw=
.rs
index a576fc86708c..cb6bdd46b721 100644
--- a/drivers/gpu/nova-core/gsp/fw.rs
+++ b/drivers/gpu/nova-core/gsp/fw.rs
@@ -665,10 +665,9 @@ pub(crate) fn element_count(&self) -> u32 {
         self.mctp_payload_size.div_ceil(cv!(GSP_PAGE_SIZE))
     }
=20
-    /// Returns the NVDM type of the message following this header, or `EI=
NVAL` if it is not a
-    /// known one.
-    pub(crate) fn nvdm_type(&self) -> Result<NvdmType> {
-        self.nvdm_header.nvdm_type()
+    /// Returns the NVDM header of the message following this header.
+    pub(crate) fn nvdm_header(&self) -> NvdmHeader {
+        self.nvdm_header
     }
=20
     /// Validates the framing of the element.
diff --git a/drivers/gpu/nova-core/gsp/load_exec.rs b/drivers/gpu/nova-core=
/gsp/load_exec.rs
index 7d379eb13e02..84be03065dc6 100644
--- a/drivers/gpu/nova-core/gsp/load_exec.rs
+++ b/drivers/gpu/nova-core/gsp/load_exec.rs
@@ -41,7 +41,7 @@
     },
     gsp::{
         cmdq::gmc::{
-            GmcMessage,
+            GmcEvent,
             MessageFromGsp, //
         },
         fw::GmcCommandId,
@@ -120,7 +120,7 @@ pub(super) fn resume_gsp_rm(
 }
=20
 impl GspBootContext<'_, '_> {
-    /// Runs the handler of the load-and-execute event `event`.
+    /// Runs the handler of `event` if it is a load-and-execute event, and=
 ignores other events.
     ///
     /// The command ID of `event` selects the handler, and the payload of =
`event`
     /// holds the parameters of that handler. Each handler is followed by
@@ -129,8 +129,7 @@ impl GspBootContext<'_, '_> {
     ///
     /// # Errors
     ///
-    /// - `EINVAL` if the command ID of `event` is not that of a load-and-=
execute
-    ///   event, or if the payload of `event` is shorter than the paramete=
rs of
+    /// - `EINVAL` if the payload of `event` is shorter than the parameter=
s of
     ///   the handler.
     /// - `EIO` if the binary did not start or reported a non-zero status =
in
     ///   `MAILBOX0`.
@@ -141,28 +140,20 @@ pub(super) fn handle_load_exec_event(
         &self,
         libos_dma_address: DmaAddress,
         bootloader_app_version: u32,
-        event: &GmcMessage<'_>,
+        event: &GmcEvent<'_>,
     ) -> Result {
         let dev =3D self.dev();
-        let command =3D event.header().command();
-        let (slice_1, slice_2) =3D event.payload();
+        let id =3D event.command;
+        let (slice_1, slice_2) =3D event.payload;
         let mut payload =3D SBufferIter::new_reader([slice_1, slice_2]);
=20
-        let (id, result) =3D match command.id() {
-            Ok(id @ GmcCommandId::ExecGenericBootloader) =3D> (
-                id,
-                GenericBootloaderParams::read(&mut payload)
-                    .and_then(|params| self.handle_generic_bootloader(&par=
ams)),
-            ),
-            Ok(id @ GmcCommandId::ExecHsBinary) =3D> (
-                id,
-                HsBinaryParams::read(&mut payload)
-                    .and_then(|params| self.handle_hs_binary(&params)),
-            ),
-            _ =3D> {
-                dev_err!(dev, "Not a load-and-execute event: {:?}\n", comm=
and);
-                return Err(EINVAL);
+        let result =3D match id {
+            GmcCommandId::ExecGenericBootloader =3D> GenericBootloaderPara=
ms::read(&mut payload)
+                .and_then(|params| self.handle_generic_bootloader(&params)=
),
+            GmcCommandId::ExecHsBinary =3D> {
+                HsBinaryParams::read(&mut payload).and_then(|params| self.=
handle_hs_binary(&params))
             }
+            _ =3D> return Ok(()),
         };
=20
         result

