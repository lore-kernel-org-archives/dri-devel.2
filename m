Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD041606A69B
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QaeDqoRz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B26110E523;
	Fri, 18 Dec 2026 12:11:23 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011017.outbound.protection.outlook.com [52.101.57.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A6B5910E523;
 Fri, 18 Dec 2026 12:11:16 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ya+cd4NwNudDU+vksN9CAAVQZSQ7KYFK3GHqZs7xTWIDxwtYtok5QY2U2S8RR6/v04d5W1WxgJ+KzFrBY9p3aiUdj30nEG7A7Kg1shAqvO1M8oYl+RJi1uA7knUdDGzx+BwubNasRMdolEfb/HmyxB7hmRLtu3ZuG9Soz8U5+1RM1ZKoYSVcFCQ8dlavd/V1F7yDx9zqR0xJeHMxRcj2kwOpf15eC7N5yH2v2QahUBBLxJUCtY1fLgaIWaDmZ93+EG4A4Hry0YY09DD+RfF8hvs6u6zu2j21TrY/u7UYWXA0D1Jo5wlM6wJSVbFhheepbWKyEZfapFrmNuW01IXXwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f7dxgfJ8ZJF/trRnMJAvXG5AsQGi4yaGv9OTnsbfgNY=;
 b=IxYTzvVpK0cMMubO2TFupemzWR8FKhT1wWctBC4kNgwTj0rBlizU36bhnd2hgCYWDb+Lni3ieSCfLJnQt7Rv3MbJzWpTuXI6X7XnO3p75DApqDsnxOWug/ccYOEQbGXFl1gpFVgqnuWPQTVQ/tzp0vWWjN++A1kZnWs69fq2gY5DX8/m9FLmFdr7J2Tq6MaXNjjebJZcBa1Lnjb64DNFUAtAg6pdRZEwIEsawhVJm5+fbJ/tnmufCj68MBjEMKjaMIgr+dGXvumrdhOUP1KAXdd7HYPMu+zMqcRjWIRB9IreIL3XGU0B5Pdv+mMgbMXvI8W9bHf3Yc8xY3KpJKuzOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f7dxgfJ8ZJF/trRnMJAvXG5AsQGi4yaGv9OTnsbfgNY=;
 b=QaeDqoRzNS5Pgf3DpHQhj/mhiEF2dXV8qyshGlBt9ZKCGNfuPr2QCDiyWz1YHaUyJIG8pKDYtWqcfygJaeSTkVQflyEFuF12I6FPIuOxjiidigXC1+VfILTO/gJai8XR3b7zI1sOTSH3V0LlTaEQJvQuFtP8plZv3MsarRdpCD1tIb/eq4FS62gA1SJVYJwhaGfSkQC8NQMc6AVRJ4IZdjTBVhQJ1BdIVU2ZyykPMByU5XndmilWVusRRm93GNROQj9xf6cceoHWig9RSTphaB9hqt2bxMEojXHqBB3bG9+Vs7zYA9Yrq4AOO/ZKvYCHGnOWH6k4E+UIlg/FGBBKwA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by LV8PR12MB9208.namprd12.prod.outlook.com (2603:10b6:408:182::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 12:11:10 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 12:11:07 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 21:11:04 +0900
Message-Id: <DNNUJVTFHBM7.G47IXKAV4ORI@nvidia.com>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Danilo Krummrich"
 <dakr@kernel.org>, "Alice Ryhl" <aliceryhl@google.com>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Benno Lossin"
 <lossin@kernel.org>, "Gary Guo" <gary@garyguo.net>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>, "Zhi Wang"
 <zhiw@nvidia.com>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
Subject: Re: [PATCH 5/5] gpu: nova-core: gsp: boot: ignore events that are
 not load-and-execute
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Eliot Courtney" <ecourtney@nvidia.com>
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
 <20261204-r000-followups-v1-5-17164ae87e31@nvidia.com>
 <DNE94DDQMTCC.AN7CTITP65WM@nvidia.com>
 <c82e3ff1-a0f9-4138-bd9d-c532d94d5b7b@nvidia.com>
 <DNEI11EIK28E.3RC1Q6PDMB5A2@nvidia.com>
In-Reply-To: <DNEI11EIK28E.3RC1Q6PDMB5A2@nvidia.com>
X-ClientProxiedBy: TY4P286CA0017.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:2b0::19) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|LV8PR12MB9208:EE_
X-MS-Office365-Filtering-Correlation-Id: 2d7c1d12-514f-480c-1cb7-08df5cffff0d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|366016|23010399003|1800799024|7416014|376014|11063799006|4143699003|56012099006|6133799003|22082099003|18002099003|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 5IMDQwmSjn9POo7sa4HzkZBiJ/ESGCXggsZH80X93TNu9buc8EyBUwkhyIGyAklbYpxn6VEIt7evMNCnTr2N5CBspNdoJR8q7OUMalK8tkJbb57lN7BsqvDstvty/5m10BYY3NVKrwYWJwPTFLR3s48tmKyyDnzISpNJ4HTkgRhDkhH3xNhfAvfoqBpQWQY3S9wbPryEI6CqZExMubKG0Yk2UAYoMtcp2ypHpwpwz+jf6hIYfeESRbo+utGFimPIm6zqTYBPIZY5/JCy6G+QTaEIzkOaCbJ7q7aXH1T9yS+Vc0W/7YHDk/efVmW4LjyQ9Ct2n9E7SbpEGDby+mQzASdFAQE8uSNPy4Xha3JEzErJqKpcrjGp/8VCDprkGlS1yKHZspE9Nq+rQ/+KDlrTrdFnbZpV1AvExBr3vrSsvvK/bsqz7a2ZIVFn8oK6Wxn4ro1ACsjH0j+Mk/Chec71+C845xdKjtG5qjVBvLXV6Q5hHzc17PPNAylMwtXrGyyR4vAf4PAbQ3AvigO0kHpBWK8+O8rlAxnqWGrGOrcmaJFQmFa39VWyvOTUYKtuEmMk71xWk3gsEIeMvswER9pi866oi9AVcbcR/JVqRvp2Nqthff8V7h8dk4xG39geJZBZcnmsEBrCYXE8C0UUCg+iUyuzKw3wYjgEDX3tuOeSoa4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(4143699003)(56012099006)(6133799003)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dC9oUEhFV01CM2VuQ0ZvU2FtWmdZbUFUeCs5cWNwTjBxaCszMUltT3VMM1Zt?=
 =?utf-8?B?endvR1QzSlphKzlpTU50ZTlhYzVycmt5T09Gem1jQ2lGVUxGOTQ1cnR4a1BE?=
 =?utf-8?B?RkF5b2d0anpvREt4OWU5aEp4N2l6cTRmeXBJV0JuRWlnMFhtUUsyNlFZQWlZ?=
 =?utf-8?B?Q055eUJxVXF3SkRTV2xBVVlseGFzMGV6eXcyV2FURFh4R3ZCanJFczYxMlN0?=
 =?utf-8?B?UndNZVlGeHAzTEdQblZuM05LRFR1b1Z6U1pHY3R1T1BMNC9yUk8xSVhuU3Fr?=
 =?utf-8?B?WWR2cC9YajNQUWtxMC9rVUNORHUxWE1BZkVkODJUdk5OYlovb01WQndSNFk4?=
 =?utf-8?B?VFNaSjAvUEhnOGJOdkhSb01NVkRxNnRZTHdoR1ZXVE5wbnowTnZWbWk3N2Jn?=
 =?utf-8?B?ZXBQVzU4SXEzZXZJWVp0bTk2bGxnVTNxU2RVOXFSbkZsb0ZVVEpsTzFFZU5u?=
 =?utf-8?B?YjZpQ3FQU1drUlNxYjg5RGJudHZ5VnJwNGZiN3J0S0RhUFEwd0ZBRi8rR2ZM?=
 =?utf-8?B?K1Fhb2dNQTFlWjNwUW1Jb2RDRldUVUo4ZTN6ZHQ3RUt3MDB0MUJ3SjFWeXhl?=
 =?utf-8?B?aitLeldaNDJSamQwS3VqNXlENDVFVjNMWFlHYy9IVEVmVi85S3htank3djlL?=
 =?utf-8?B?azcxRUZiaUh4bUJURFJJU1lua2wyTjFtZmljaHVidTl0VTRtS1VuakpaWXYz?=
 =?utf-8?B?SEdiSDNCSzgwVTZyU3oxMnFqT2wxbVkyZnRickE4OEtvSFRiTERkOUZpd1pJ?=
 =?utf-8?B?TWlCWHozRmNUc0EzTjlSL3NGQ05IR05rb25iTE8zODdSRkhBOXRkeXY4aHFx?=
 =?utf-8?B?OXBZRXF5Vm8ycEhLZXpkZm1Bc3hhSUJ2YWdIaUlkTTRyVG51R2hiN2Y3VS8r?=
 =?utf-8?B?VjVNSXpKNzFKTUFzQjk5cWMvK2FvRXBSU3RENW9Dei8wUlZlVEprNDEwWGRi?=
 =?utf-8?B?b2E1TmRDR2FzeVI1ZVI5N2FCK0NuaGhlQlNIZXc2dUE5VThWOWJQUzVNc0p1?=
 =?utf-8?B?YmNpYWtyR3NGdE5hdDZ5RFZQRjZTcnM1TmswQStPY3dTcThYeDlYTG5Dbmpv?=
 =?utf-8?B?WWdzU1RFRWNkRFJ0TWkzVnpEbVNDMDJtZkduQ0kycFRwNDl3S1MxK3oveFJX?=
 =?utf-8?B?QWxZMjNFZmI2UDlZcjV6Yjg1OHF1S0c5VFJTSjZtVUdzU2xKTGwvZmcxTDFa?=
 =?utf-8?B?UzJWQlhobzNHNHVybFhnWmdVOTlWMHFtU3MwRVJKdytzVklOTU5zVEZKdDZP?=
 =?utf-8?B?cVUzZXVuNElLZXZIQXpVQ1NLNUljK1ZmalhSQmJhNGJDdks1cSt0QnRBWGdl?=
 =?utf-8?B?YlV6ZXRWRVJxeFR4RGRiQjFERnFGTi94aThPTFNNSWFyUHdOdXFZZFJZcXl4?=
 =?utf-8?B?WGZ3UmpYcVF3MUlHMjVnVXJSWXNjY1pqMWNTclJ4WERyZ2Q5cWQ2b2cyUVFj?=
 =?utf-8?B?Yk55ZHE3UXZCMnBqOElrMXF1TnIxb2pNRGh2d1Z3Tk9DbmpsOFU3Tnhrekph?=
 =?utf-8?B?TnB6ZUVZeFhKRS82ckhjYTBxQnc5dDFqb1NpcVdrZHpXWGRKMXRycVZxZVBi?=
 =?utf-8?B?cVZULyszM2pzcEFuc0JQNDBOcTV1UlNYZEI0MzdEemo2MTErekpDQXljWEpN?=
 =?utf-8?B?YjBUSWNBMXBZMjB2eldYd1lENTdNUTgvTkR4d0NlR0xrU3VnMjJraGZodHM3?=
 =?utf-8?B?SkVPR0VJWDhnbFgwazU3b0JSY2RJVitVYjBqZjFJakZ5L1A3UGR5Q3RYditR?=
 =?utf-8?B?WnJ2Y0FaUDVUc05vRHNHV3UzelU5bUdPUWpsQzZOTXBHTlEzcjJEVTVxZDIw?=
 =?utf-8?B?R3BDdEt6cEtvUFQvWVR5ZDZxM2VtaHpsUEt0NU1QaXRYbFJ2N2xPNkY5Mity?=
 =?utf-8?B?V3JMMjM4NmpCT2wvQTZYMGVGTEZmZTRjRkFVN0E2UDBGb2g4ZG5rU0ZST2VE?=
 =?utf-8?B?ZHpZTWRKQk5jdzdKN0tZcjBvbDZad0xZYzRKRVI2STdkYnh4TTcxQk5DaDk2?=
 =?utf-8?B?a0huRWJPSnlCOVV2OUtZVnBwdWQ2WlRiai9XSDlaQ0NuTzVoNUk0RUQwaVdm?=
 =?utf-8?B?NVpVdkIwTnNuS2F3bmpwNDRpUzQ0NlpEdk83OTNtYXpkOUtuRkNNZ2d3bFRM?=
 =?utf-8?B?TlZRTGVNYWhUWGx3WDlxc003MlpxMjFpaExQQ0E2dS9Ib3ZrbHlZZWI2QjZN?=
 =?utf-8?B?QzFjR0oyb0liazFLTnNMcXRGMWpzQm1mUk51anBJTXpjTi92YlRyQnhjK2pL?=
 =?utf-8?B?WXI2L2dsMk43TXJIeDBOU1hYZ293ck54dFFidEw4VkhPL0gyOXNvak9DRW00?=
 =?utf-8?B?c3JqV1QxYUtPbWV1T0JxM1ZOR1ZnR1dzNWhIZkRpTUdZSG54d3QwVEdHOWRs?=
 =?utf-8?Q?ocvtX9YiM9GZIJ62lQgNfdO9wrfJD5hySSGZw+kT9eKQq?=
X-MS-Exchange-AntiSpam-MessageData-1: Yv9Vb8Q36ZFa1A==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2d7c1d12-514f-480c-1cb7-08df5cffff0d
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:11:07.7270 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8pO2jpseGnI8/TKyuyDNlTWmVP1/GXwrSEocC+x8h1OpYCUqAn6vylFpteunLZwend7MRguoTLgyhjl5Eb1dzw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9208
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 7, 2026 at 9:28 PM JST, Eliot Courtney wrote:
> On Mon Dec 7, 2026 at 2:36 PM JST, John Hubbard wrote:
>> On 12/6/26 9:29 PM, Eliot Courtney wrote:
>>> On Fri Dec 4, 2026 at 1:16 PM JST, Alexandre Courbot wrote:
>>>> Every GMC event received while waiting for the GSP_INIT reply currentl=
y
>>>> goes to the load-and-execute dispatcher, which rejects anything else
>>>> with EINVAL. An unrelated event thus fails the boot, where OpenRM
>>>> carries on.
>>>>
>>>> Rename the dispatcher to try_handle_load_exec_event() and return None =
on
>>>> unrelated events so boot() logs and ignores them instead. A failing
>>>> load-and-execute handler remains fatal, as it leaves the GSP halted.
>>>>
>>>> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
>>>> ---
>>>>   drivers/gpu/nova-core/gsp/boot.rs      |  6 +++++-
>>>>   drivers/gpu/nova-core/gsp/cmdq/gmc.rs  |  2 +-
>>>>   drivers/gpu/nova-core/gsp/load_exec.rs | 20 +++++++++-----------
>>>>   3 files changed, 15 insertions(+), 13 deletions(-)
>>>>
>>>> diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core=
/gsp/boot.rs
>>>> index 763dbe1f8fdb..1f5a6682b768 100644
>>>> --- a/drivers/gpu/nova-core/gsp/boot.rs
>>>> +++ b/drivers/gpu/nova-core/gsp/boot.rs
>>>> @@ -92,7 +92,11 @@ pub(crate) fn boot(
>>>>           let static_info =3D self
>>>>               .cmdq
>>>>               .send_gmc_command(GspInit::new(pdev, chipset, ctx.vgpu.s=
tate())?, |event| {
>>>> -                ctx.handle_load_exec_event(libos_dma_address, bootloa=
der_app_version, event)
>>>> +                ctx.try_handle_load_exec_event(libos_dma_address, boo=
tloader_app_version, event)
>>>> +                    .unwrap_or_else(|| {
>>>> +                        event.log(dev);
>>>> +                        Ok(())
>>>> +                    })
>>>=20
>>> What if we just call event.log() in `await_gmc_reply` before calling
>>> `on_event`? Then we don't need to handle this here, we don't need to
>>> widen visibility of `log` and we don't need to make
>>> `handle_load_exec_event` return Option (just have it return Ok(()) for
>>> unrelated events). Because `log` only logs for weird/error states like
>>> unmatched response / unknown id. If we can maintain the invariant that
>>> it's ok to call `log` on correct messages and that it won't print
>>> anything in that case, then I think it's simpler this way.
>>
>> So it's really acting more like
>>
>>      event.maybe_log(dev);
>>
>> ? I don't have a strong opinion about code structure, but I don't think
>> we want code that seems to say "log this", and have it not log anything.
>>
>> thanks,
>
> Yes, and yeah agreed. I think you are right that this is odd. The
> knowledge of what went wrong/right is currently oddly split - log()
> detects some conditions to not log (e.g. known command ids), but still
> requires callers to only call it sometimes since e.g. it doesn't know if
> a response was unclaimed or not. If we take this to the logical
> conclusion, i.e. make the caller responsible for knowing the context of
> when to log, we can do this instead of patches 4+5 of this series. It's
> essentially encode reply vs event at the type level, and get rid of the
> 'maybe_log'. That looks like this (rough shape, AI generated but I
> reviewed it):

That's quite a large diff right below, it's too big to help me get the
idea of what you are suggesting.

But I do like your initial suggestion, and it is not making anything
worse since it only leverages the documented current behavior of `log` -
it *already* acts like a `maybe_log`.

Long-term I agree we will want something a bit more robust, but we need
to overhaul the way to manage events (by e.g. having a chain of handlers
which last link is `log`?), but for the time being I think this is
elegant enough.
