Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA4DC606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=i+22aJjt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 119A710E27A;
	Mon, 30 Nov 2026 08:07:27 +0000 (UTC)
Received: from BN1PR04CU002.outbound.protection.outlook.com
 (mail-eastus2azon11010051.outbound.protection.outlook.com [52.101.56.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5320D10E27A;
 Mon, 30 Nov 2026 08:07:21 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bB618biPEBdp3K4n0U/zvPI/yzFwLr0QdMYONH61SM92Ysrv7Uo5anU6t3T9f1J4Tn1nT763/ZGrK9xLbSTQyQ7EIjGW6Y2L4HcpcL47rkLZnzuvbE1uJvEfYszG6ZWVJtuimDWkjJNot0mT7S4yOLD9KkcHYn5OEZnPCCieoZOq3myrFbWhruhQda67P4mV96pwLMe+QfpOht4bMVgl/C1tVXTjuY2JpCMtO+ZxzLCipOFpOwSJW1O7b9HQM0PsGtQ9nwPOJWsQemlwci9hpUBxH+vo8a+jb2cMvocoqRS+PD3ZjbMhEDugPp2KOX0ckNY9PEV1GnxbOFIlWEHGWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3mYay2fTIOsSNKOs0N/C1tLmZHYI+TsIdacd85sBgSo=;
 b=n98axdnwQUX9wv79R3tZpj50tYEqAsN1GVYUAnEBS9A34O9p+xmfpEX+JTdy42FZZvotCJHf8lYZ7AxBzjirBoMVyihtDy54Rar/Im+Zy62yPVkbbuAWeDVdX94tvtxnevBoIK0rDNyvKCa3N20OOqXON4ldnb5/dueOWO5jPJp2CD6sCAhgUN9GKlnqyJkxfR7ICWB93yZB9T90f0EwmF0ov+fHXF7x1kATiZUcB0dQp2Rw09ovmELUG5YZ5O1Yj22uHDshIxvr51Kab24G/MMAM9PXXGaU7epf47Z60SfBQuCGXtyIv0kBrsrgWK1ZmIXUX270NWEgFgGTQ1tlKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3mYay2fTIOsSNKOs0N/C1tLmZHYI+TsIdacd85sBgSo=;
 b=i+22aJjtESJHtED+sBgbAcP2CuYzKWL+6jQEVPWcP6i9avZkO81oAB1X4HCfp2YMiRqMKnk9UwjvDI+D9lbq3AqkTJqUa7S+4BdeFlzLcv39/hTraxv4FdRqTmepMpMiuNBDvSnqyfQSn1iwmxS0mzxPJR65RNYgwA4kKS/0MOLh1Qkz8dUfmmTberEgrtBek6rnOIF6lKxxtvRbgaYMDW/w6r67Odx5DpU+uzyHgGqiIH0H0iaoIISbP86Ue/tLZj+4j983OVcJXvh7uK2wzqo9njHDTAVgQJoHmYo0bt1LahGxbSzUwCFTWNwNi2Djvha7yqQ1E9lOQnqycEtbmQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 CH3PR12MB8709.namprd12.prod.outlook.com (2603:10b6:610:17c::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 08:05:16 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 08:05:15 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 17:05:11 +0900
Message-Id: <DN8E1TI5QHGC.1JO7UXJTL9TSI@nvidia.com>
Subject: Re: [PATCH v2 3/6] gpu: nova-core: remove some dependencies on
 FalconDmaLoadTarget
From: "Eliot Courtney" <ecourtney@nvidia.com>
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Eliot Courtney"
 <ecourtney@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple"
 <apopple@nvidia.com>, "Timur Tabi" <ttabi@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "dri-devel"
 <dri-devel-bounces@lists.freedesktop.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129-boot-rework2-v2-0-622f3560e18a@nvidia.com>
 <20261129-boot-rework2-v2-3-622f3560e18a@nvidia.com>
 <DN8AC95F9GL4.ZO000FYJDN3E@nvidia.com>
In-Reply-To: <DN8AC95F9GL4.ZO000FYJDN3E@nvidia.com>
X-ClientProxiedBy: TY4P286CA0066.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:371::10) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|CH3PR12MB8709:EE_
X-MS-Office365-Filtering-Correlation-Id: 028ae34d-43f8-4638-23be-08df4eb8aa55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|10070799003|10067099003|56012099006|261026121527099003|261026140227099003|261022115727099003|261022105027099003|261022075727099003|261028144727099003|261021135927099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: Xd52h9qc/saEqfr+Mloo4o1MUYK8R8zNqfn/BNRF+spE/Dypokejowib3epxxGEwb/jy0P2IlEcX2SmBwu4rXO9NaO2540LqoEuUIXbDM/C2UMxVu/gV2QAl+vdoOule3rWjboAJeHiKSEGjoFHK9CGyM0jh0bj6RRASYcDsGDZSITNiZd2u1kaQaBP9cUHhApABXV4vNakkoQ1Shqt3iA7djnSrnoSSWYaExZTxf5ozlZ1yq7c6Un6H5ZTp1Sz/FufX4z4XdDDnJSeI/U8OMGd/4FOGEp1ALGoeK6BbI+GnEycUoIKEHLFxujL5H3spvJYdroVk/9NJTguSKQklUKEHiIQssuUxVFXVTaqFNxchzpfQOvtBTh5JLlWWiU+INDKgo0ge+wgWchz/IyGfNMGOERkjW/bzqdcKUHOj8uoZHigppq9BMHGOtJfxK6NvlV8LcIsULRckVx7xd+pCf8mHAHt38dC9KPy15cB5gNHLTuTZzpwb2zOkOmOl3zR/pt/BO0d+7s4kaG0iXdbvcP+0uI5CZIuoEaTdowm+Pzxf7uhzm9Pj6ClyZ8SDvmj5pcm6ZOsefSg3Elnkja32Exejv22geF99N6eoqJSlyDQPnYldCBTaONNHuuOGyEufnLNmP/Yw7JMwTrdZqFg4EgnwxXJUln2RP6SEfZ2pOpc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(10070799003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022115727099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V251NDdob1FySVNhYUlYSXFEZTg3ZjhzTXNmU21oa0w0blNkYnlrS3dCZjlB?=
 =?utf-8?B?M3JyRUdjSXdtSTVrSjR4Q3dqWUJGemNrRStuSHQxbUpzZkZMTmJOOGJEUFk0?=
 =?utf-8?B?Y2ZVd0h0T1p2cWZVMDZuU3VGMkNzSFhOaHFsTExYSDhwNVZ0dkpzNTNNNkhL?=
 =?utf-8?B?UVJSR1BmL0VSQnpjb25CNWMvRnliRkZBdm9TSkJ6ZStmTG5IeHNreGgzVFZP?=
 =?utf-8?B?and4cjJYVUtWa1YvNEg5U0M2a3ZiOE9KNWU1aUt0ZHhtdUxNQUFPNnhqaVlK?=
 =?utf-8?B?azJpZklDSElCY20zZGc2L0JtbGNYZTJhRE0xUWRkR1RYRlMwWDBlTWRhREdo?=
 =?utf-8?B?bERVYzIwa2JCejRWaG5sTERKZnJFd0dmZDdyRXRLRnYwZyt5QXdaWFRwWExE?=
 =?utf-8?B?Qm5LUUJwczVuNmRST1YrV0lUZHFPbzdLRGVKc1FWQkw2WFk3b2tUSW5SMzRD?=
 =?utf-8?B?azVLU2ZEMUZzNTJTVFRvMEdQRnBHMStMV1Yremw0d3pBTTF2WUp1UTB2KzRo?=
 =?utf-8?B?aXVLL2FzTnB4cWxEaTFQdXJCR2pjaXFSRHc3QjFYVFJuK3gvNkVZTnhBMEtB?=
 =?utf-8?B?VEhjRXRmYzNSSS9hTUphUWk3VDZDVzJOb3VJb0Yxbm5sOFdYbWRvZUl1MXcz?=
 =?utf-8?B?UDlnTHlPNHJ3VERDQW9Ua1ozMEIxR2lnbmRxOTNZR2dVQkZtRVJudFJDU0tt?=
 =?utf-8?B?SFMrMXUrK3lPK0cvMXVIZC9VWC83aHVYbGwzS1hjZkgzQ3NXQ0E4SHNIT2M4?=
 =?utf-8?B?Z0E4TS9ERXFJNTBDRW9NcGNLWkRYaTZVb3pEVW1BQVBOTjRORE84VjBCeUhI?=
 =?utf-8?B?dnVwLytBOGZHZTVEblgyWVNhem13MlhZWVpTMitiaC9NYkpOLzNuWm9MTHVC?=
 =?utf-8?B?TTNsb1czQllYR1ViUWFTOWs3d3N5a1laL2tmWElvZm1yendFNFhwb24zMWJh?=
 =?utf-8?B?ZDkxcDdhSWF1eUUydDdQNWNiZVV5S3FxMXU3bjhScWM5U3NrS1BCdWNrajkv?=
 =?utf-8?B?SzY4blRra1p6RVE4M0lqa0pZLzMya3dXY044QjBXWVgra2xVYzZxUHFPSmlZ?=
 =?utf-8?B?U0p1NCtmUXk2bFhWYjA1VU0yRDJTSVAyWnJyOEdscVBXbjdrby81MmNtN2ZT?=
 =?utf-8?B?Qmg5aGEvOWdtMUxRM1pER0NGRkFsQm5qaDlMSVMya0cwNCtYSUNiWHVHL09T?=
 =?utf-8?B?dnk3c2VxdmsyRmh1UC8zMnFQN1lCOTZIU29OMWU1blBSUzZ1OWxZdmxyYkVI?=
 =?utf-8?B?Y2NtUFBhcDllWWlQMXBBUUM1cE9LUWc4WW8vWitpUTV3WlAreFh5RXRJUTNq?=
 =?utf-8?B?bUZ6bVBNeU9qSk1ZSjRGYVdnYW5ZeVY0Smg5N1AwNkNTWllwQVVtMVhQUWpP?=
 =?utf-8?B?dnFmVWpUWDhBVTk1WS9zOE1MNkRkU1Q0bEUyb293eUZOak5XVTFkcDBRWGgy?=
 =?utf-8?B?andRSG9PVEpCV0RuNTE5ZHU4WU10WUMvZDFiNVlmSzNqcjd6SmRiQjUxbjRO?=
 =?utf-8?B?Si8yMUpnQ05JQlRoV05VejEwekJQSGt0anJ0UXpKME1yQWFGcTFaZlFiL0sz?=
 =?utf-8?B?RXYvVzA4Z0UweDFGZmwrVk5wUDFPS3VKTFFodjgwQlNGSmZxNEdSR0tZdXZv?=
 =?utf-8?B?cHZwZWNHSzk3L0plRE9Ca1JwdytxM0hZb2pmdkxiT3F3bmRrNGVvVVdkUmla?=
 =?utf-8?B?TU5DTUVTUVZidzNISWtIOCs3MmpWeDRXZDdhTEFHTEFmNUZaSTBDdG85elJ6?=
 =?utf-8?B?aTYxSytreEd4Q3lkTWF6T2R5OFNxbm9vWUlaWmh6ZHlFaEg2KzJqYzh5MHBJ?=
 =?utf-8?B?cVh2NjgvVmdIUjdhUWgyR1dMU2l3RG90Snk5MG1uaHRhK0RwYTlSUXdtLzla?=
 =?utf-8?B?R0V4WXpXQnFnRUsvSFk2Y3hIR1pjbDNYNHdSK1hYNzhOaWF2SUpIVzRHR2VJ?=
 =?utf-8?B?aEpQWW9Ob1lwTE9iZS9MYytKdnBmQ0J6RDV4eXpuTnpQNDF4bFRIaWFNZit1?=
 =?utf-8?B?UGZDWHduaGhYR1d3ZzM4RjNKRzJyc0Y4MlZNV3I3dEl2ZXp0THk2VXd3R1Er?=
 =?utf-8?B?UzVweVZ1emVUTFJZMlAxZWtvVmpvWkdGWFJlODByQ01VZXpyWnpSM2hIam9O?=
 =?utf-8?B?c0d3ZEp2dUliMkhnMnc4cmMxYXh3NktvMVhBMmFxOGZMOVlqNzhrYXZMcUpB?=
 =?utf-8?B?em9pK2xIVE5YOTNGRGNwMjlXVk9VL3hhNitYNFNmaGQxemtiUkJkWUVqenF6?=
 =?utf-8?B?ZmpBbUNNRGZKbzFmaUhDcEZWUmlHRVFTQ09aS3RjYzFudFltYkE4dUdTSDM1?=
 =?utf-8?B?SElGcUczSU9kUHVDRGRVMlN4amFSTk4zVEZPT2xmeXprQlo1M1NPeUNvaVpn?=
 =?utf-8?Q?RKLUkDU97Q0CcZasL2DZm0n1fH4+yoZT2sG3nt+5KJOZS?=
X-MS-Exchange-AntiSpam-MessageData-1: wvZ3C0cNUTgz+w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 028ae34d-43f8-4638-23be-08df4eb8aa55
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 08:05:15.1359 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x/F705lxws/V3gLiEZCp3AoukyyyNadZC7Km0YD0RRoJI7YugjRsUrPK+WeUTgblgvtb9TViR9zZ2Ac1vkiJXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8709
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 2:10 PM JST, Alexandre Courbot wrote:
> On Sun Nov 29, 2026 at 11:55 AM JST, Eliot Courtney wrote:
>> In order to remove `FalconDmaLoadTarget`, remove usages of it in
>> `FwsecFirmwareWithBl` and `BootloaderDmemDescV2`. `FalconDmaLoadTarget`
>> ends up non-orthogonal with `FalconImage`, `FalconImemSegment`,
>> `FalconDmemSegment` which are added in a following change. These three
>> new types take over the job of denoting where code/data uploaded to a
>> falcon is stored and where it is sent to. This is part of making the
>> locations of where the falcon data/code is represented separate from how
>> it is sent to the falcon. `FalconDmaLoadTarget` conflates those two
>> things.
>>
>> Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
>> ---
>>  drivers/gpu/nova-core/firmware/fwsec/bootloader.rs | 49 +++++++--------=
-------
>>  drivers/gpu/nova-core/firmware/gen_bootloader.rs   | 42 ++++++++++-----=
----
>>  2 files changed, 38 insertions(+), 53 deletions(-)
>>
>> diff --git a/drivers/gpu/nova-core/firmware/fwsec/bootloader.rs b/driver=
s/gpu/nova-core/firmware/fwsec/bootloader.rs
>> index 461e5e6f7899..1efcf7a8624d 100644
>> --- a/drivers/gpu/nova-core/firmware/fwsec/bootloader.rs
>> +++ b/drivers/gpu/nova-core/firmware/fwsec/bootloader.rs
>> @@ -19,7 +19,6 @@
>>      falcon::{
>>          gsp::Gsp,
>>          Falcon,
>> -        FalconDmaLoadable,
>>          FalconFbifTarget, //
>>      },
>>      firmware::{
>> @@ -28,6 +27,7 @@
>>              BootloaderDmemDescV2,
>>              GenericBootloader, //
>>          },
>> +        FalconUCodeDesc, //
>>      },
>>      gpu::Chipset,
>>      num::FromSafeCast, //
>> @@ -52,61 +52,44 @@ pub(crate) fn new(
>>          dev: &'a Device<device::Bound>,
>>          chipset: Chipset,
>>      ) -> Result<Self> {
>> +        let desc =3D match &firmware.desc {
>> +            FalconUCodeDesc::V2(desc) =3D> desc,
>> +            FalconUCodeDesc::V3(_) =3D> return Err(EINVAL),
>> +        };
>
> I'd just add a short comment to clarify:
>
>     // Bootloader-loaded FWSEC is only used with V2.
>
> And actually, this signals we can simplify the code even more by
> matching against the header version in the TU102 HAL, and calling `new`
> only when we matched against `V2` (passing the V2 descriptor to it
> directly), as there seems to be a strict equivalence between "V2
> descriptor" and "needs bootloader".
>
> This would then let us remove the `needs_fwsec_bootloader` property of
> the Tu102 HAL.
>
> I'd do that as a follow-up though (i.e. not in this series), this patch
> is correctly scoped and does a lot of simplifications already.

Yeah very nice idea, I will send a follow-up for that.
