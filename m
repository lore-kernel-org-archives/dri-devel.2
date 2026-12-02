Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114F3606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=k/BXMkLI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7309410FC3A;
	Wed,  2 Dec 2026 06:56:17 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013044.outbound.protection.outlook.com
 [40.93.201.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08D2410FC3A
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 06:56:12 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OotVAQVVx8ANOX09BBFXg0kW+R6U3TusXL/e9jsNG26FBrCGZTHpAJ0mMSJwJSgWaikgG1auOjreT43RrNJb5Gx75G2xnASujZ5yBDExS4SBF60ADaizB2KgwaIde4AMMVbvrOvFTe7RgYvfWvc/P+WoiMrlmueMY46oKzk4uO+imS999WocgEztH0/Oi1CeJkerUubhnuxlsu0v/opn0m0M/D/SiuN+gTdW2fcvIq5PHpCufLRiBUkRGNQ6exdhOH3xq8ac9nxge7/DBfaD80CWdQ5wvwQwzQ9h4KuVEscwZu+LQWZDe7R75xYyxBJBtmGwvroHUZx0bjTQAsstoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vwpQXEqjNBlTjNZo3tClL3MKL5tQjJyCn7EzX/V/hfs=;
 b=gYtOvVkLZvsJQbTh3tFxXJhitvvr30t/w5DzZ9rB1pM546Jfn1KF99PcIXTImdaXfb8coOIri9SZGcbRPaeEtgGDQN34Q1F5SBPWGMfjtPyHflVr+uEwaGMRpeBi8QZyukbvFXESy5H70rCGui7hhVSK83BQvOXPxgaH5tgee7clzr5kzUUMuPeM61T/CE/zLVepcFRzfBBErQ/+GXgu17/JnGjyDVyIrpFCDpHws02mgReUYaMhd4+7N+pzoyW45BvVxVi50JVSlcvToQdYPTK5xiiSAUX9skVDuC8Qmrx0pvW1BE7GXulEUDx1fAB4IEp1n2ytRriWMoPI/0UUDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vwpQXEqjNBlTjNZo3tClL3MKL5tQjJyCn7EzX/V/hfs=;
 b=k/BXMkLId/N2IzGBU2fCgSdaHz1CmbsZyLvxgp65rrp1rHA7PVFxJqcfRrWxs5ZpEO/ATHex0Uj8zOvy5paOkQys1r7PVNmtZczwgaBk32M6U2qEN5qmrpKN3/DWtrckzkwutU7L8e6Uk556k9OZIRKlf6GH2QOmYl9cmR3ZRpKA8gZFi1EguTNVJ1uw1fteZi0zYQVwaz9H5CiGdV1neIWsn2HfcG/4jUSmkxdLsYRvLz21fChcNiGctmlGCZR6q9vkdnImbh0PvCDYHMtdAJMqt/HewJORTVPU6kZHQuCY4Am5QpjKfvTizLLDHGElOUEwyQPq1Hf6IaHub3SVzw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN7PR12MB6862.namprd12.prod.outlook.com (2603:10b6:806:265::22)
 by SAVPR12MB999144.namprd12.prod.outlook.com (2603:10b6:806:4e6::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Wed, 2 Dec
 2026 06:56:08 +0000
Received: from SN7PR12MB6862.namprd12.prod.outlook.com
 ([fe80::32e3:f2df:4b2d:fc11]) by SN7PR12MB6862.namprd12.prod.outlook.com
 ([fe80::32e3:f2df:4b2d:fc11%4]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 06:56:07 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 15:56:03 +0900
Message-Id: <DNA1TZ0WZKWN.1F08MI3NYYCZA@nvidia.com>
To: "Gary Guo" <gary@kernel.org>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>, "Gary Guo" <gary@garyguo.net>
Subject: Re: [PATCH] gpu: nova-core: migrate to `kernel::num::casts`
From: "Alexandre Courbot" <acourbot@nvidia.com>
References: <20261130-dev-nova-num-v1-1-6f8e19907b9d@garyguo.net>
In-Reply-To: <20261130-dev-nova-num-v1-1-6f8e19907b9d@garyguo.net>
X-ClientProxiedBy: TYCP286CA0326.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3b7::10) To SN7PR12MB6862.namprd12.prod.outlook.com
 (2603:10b6:806:265::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR12MB6862:EE_|SAVPR12MB999144:EE_
X-MS-Office365-Filtering-Correlation-Id: 53040a37-d9a8-4d72-0ce7-08df504156fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|10070799003|366016|1800799024|376014|11063799006|261009223027099003|22082099003|18002099003|3023799007|56012099006|261022105027099003|261028144727099003|10067099003|261022075727099003|261026121527099003|261026140227099003|261021123027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: uvURK4ff8VgIX7ZCf8mlot+PVfG/VgLDlkpPmBpnBTjGMXNh0lXh2fnZOTDbQXsHNfcSB0E7HvlJ2MjB2zR2jDCGXEXHjKGBgJMLiJKdk1l0+nEf/zvza/KhjVNPbBU5GfT0COrSSAFsuSFTD7z2/OP5yHthGHf3uEMzfEfoqOBTxGFv1muawtn0wDEC4aEi6NqoxZ5DQoaxu19Q1/3h6UwCNrOWs2gA5D6tH7er8vSdUV7gjElF/P+vrcXFUV5i+ox9ePbTw445Bclt6sPN0jJ3pUIiqeAYaqL6MzUgwry+MpzWqlHYLQcseakOEWc7ld1khU7YkW10Vb9SEq7IotL7goPRK2+Ww/WW0dokmBE5igA2ICiTWLYF/qBo349ugwup9TPk114Yw1guAghMv484QBXFHxXR4gyFAmhAKeIYVCxngiKZA6H8YEtHnbPcgQ5Zkb+2WovKVnvGWXeQZBZSq+QmHp7hlJY06J7f6TcpIVvOiyg/vPCJeiOKp70Yw/EGoAZDkGx2VxPCIWn8l/3AcQZ/rIibnKWZbzYKlKfz33xK9pIYMv16vlh0K3ovlZqyS02Yip4S3bwCf9G6bUury0pl25rCsXoGx2oX4eRN0/XLhCPttwSHX7zOGezQPntbPWesZi+CCaILSOK4fpRraFdUdBpBuygJNF10yMg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR12MB6862.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(10070799003)(366016)(1800799024)(376014)(11063799006)(261009223027099003)(22082099003)(18002099003)(3023799007)(56012099006)(261022105027099003)(261028144727099003)(10067099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eU5sUjlvTGZyazlleDA0ZVB6c2lKUGFiT2tzeW9CL05jNHgxSWg2TDZSalBu?=
 =?utf-8?B?aXNDeE5tN3pHb2RIeSsyMEFJbHZFTmh1NERPV1MrbXJuRXhKblN1bEh3OTB5?=
 =?utf-8?B?RElTeWVsMFdOc3lnMnc2OW9kMGU0ZUJLTEEybGJENjVlQUNFVW52NTV6Qk4v?=
 =?utf-8?B?T3BrMVZVQ05MUC93QWlTdzlxWG05VkxDSTU1eTRaNVZqNHJoblJxS0x3YjdZ?=
 =?utf-8?B?Q0VUbFB3VWNUeHhJMkxqM0FkNmdvdUNaWi84bHNZV3lnbzBaMHNGaTByU0ZH?=
 =?utf-8?B?NHRiZUhZOWNFbkRrWjRsOUllU3dPYUpTaU9sM2Z2SDFSWDRzVFFIMElxRHly?=
 =?utf-8?B?RjUyYWJ0RlFic3Q3Tk5sVHJKMmxYSjY1U001Vy8wL2p1WU1DN1VsbTlxOGNx?=
 =?utf-8?B?Q0V2SnRzNjlzSElTTDgvNTJRSVFtejhVZHp5STlzSG9ubFVsVkdrMG5BZG44?=
 =?utf-8?B?UDM5Lzg5QjV2ci90T21wQ1NzRHlOaE12TzFMdjNoYkI3MkRlTlVJSmMzdGFh?=
 =?utf-8?B?czJpdk9YS2ZOU0FzcEZqM0Y2SEY2VFJFZHUzSHJHYlVDQktpUW5VRUhJMW1S?=
 =?utf-8?B?TjIwL3c0ZUY1RWdzOEFDU1h3Nm1hbjkyY0xvVzhnOXlVcERZV0hOSDBDY1FS?=
 =?utf-8?B?U1dEVDAxcXpUOEFLK1g4MGJXT2gySXlrWlg3OVlpdlJSaUU5RHBQUDV2Szc1?=
 =?utf-8?B?S2Y0MFNIZUc3Vk9LbTIzdkpXS0w5MTh2Y01YN2RWaFRlZXJHcmxub0xZS0tC?=
 =?utf-8?B?TXZmYll1THEzVk9nZm9nUTl0RzJtOXN5OVpPNkZZMXAzU2IvYitod2xNVFpq?=
 =?utf-8?B?Yk9TZy9lUndmNkhhZW1iSk01MEhQOG9YM1V2ZXBVdEF3M2k2bW04c1RkZWkw?=
 =?utf-8?B?ZWtFZVdUYmN5NEd2dGc2OVhRbzFyWWtxYi9ZVGg0dmpGZ2pvc2JMUFRXK0tC?=
 =?utf-8?B?eDRad3hLS2U4WExGenV2YlFkY25ZK3RGdzlIZXVDTHFVYVBRT3VCaUFGUFpl?=
 =?utf-8?B?MCtrWnliOFJmQVZxMDRCSHZNRE9pY3oxQis0cTZyUWVoZVBIbk1BNGhQQ091?=
 =?utf-8?B?YmUxYmMrUGk2V29qcUJ4dnZzWHRPT3NsNDFlajRwSmtqcW9zMTNZTEtUcXM2?=
 =?utf-8?B?d2RKeHdIa2VOeERQQ1MwQ0RScVQxMUk0L0h2WVZ0OWxTb0J4SmxjeDN6dmhU?=
 =?utf-8?B?VUxSVmNzSDU4dWczZUo5VTg4anJrS1pIZ2ZoUzRTT09KN0FYbGZJV2o4bnV0?=
 =?utf-8?B?ekF4R1YwTkpBbWp0eW15LzB2RWkzeVhTRXhLQlpVM3VQNWNLdU1DdnowU2RP?=
 =?utf-8?B?UExvNE1Fd0RuY1UrZWVUaVRrdVVwY2NEdCt2Sk5UVXZsRUpVZmVheTlXdzV3?=
 =?utf-8?B?aUtnc0xLQmRMUUFoaFZ1Rit6UGhJV21wQlZ1RnYrRTVDU2hrSTlRMCs3Z3Rq?=
 =?utf-8?B?T2RUdFNidEdRdkltSHdONlI0QjZXSzljNjQ0aTVZTEpSN0I3NThKUUlncDVi?=
 =?utf-8?B?RkZCVmRNQ283U2pPbDFha2FXWFVjMGJhbXpOWHBHZnVWeW4xQUlwL1owdnVH?=
 =?utf-8?B?VkZqN0dDYWkreXBvZWRFeUdaanJZS1daczNhQWJGTG9jenhyZEVMSkZCOHU0?=
 =?utf-8?B?aWdHVmZ5TWl3SEhRZTZpbHphK01oVk5XTHJqUytUVEVmeVFsclJuMWxlWVBB?=
 =?utf-8?B?MlhhTWgrS2I3bTlXTkVPalBMbXQvbThrdTFPTWxUdDEwUFRPQVhSd3VCenpt?=
 =?utf-8?B?OXRxMVNzcjA5QlZGRFRsSHduL2RwQ1FjS1dMNzZFbjhhQkpya1dUeU9nbnhl?=
 =?utf-8?B?aE5wQmNaUldQZlFkS0RWSUVzMnM0cEh0NHR1Y3Fqc2ZpbmNIUDR3MHNtNjI0?=
 =?utf-8?B?TDFzYkRsVUdVelRKK253TG1qYXdTelVLWHVVd0hlMUgwVE1uS01va0VoTWw1?=
 =?utf-8?B?UWNmUFhUTE9YdVdmbkVwdmE2bUZIZEtDRHI2bUJhWWpwVWtITjl6S0tJcTF4?=
 =?utf-8?B?OVNPOXB1cXNaeG05WElsaWlBNFF0MEJ5aXpTZTB5U1p6dG11bE54cGFwVGNp?=
 =?utf-8?B?citmaFVIUmJMNzdFMnVWNmtkR1BXVkQxQ0YxQWtwa05uc0cxL3F5aW9mOGxU?=
 =?utf-8?B?NjluNEp3dkdzMzR0b3llYUtzMUxzbzNmVXlrc3lIeHBoSVczVVVzVjAxZ3Fk?=
 =?utf-8?B?cU03eVdjNlJ2U28yK21WUDkyV1B6MWRpdzcvc0VieEtNbEFnRi96WFpudzVk?=
 =?utf-8?B?RXJxNVRrQ0w2ajRmVk9ubVRPT1JmUDlCeGFkN3ZCeE1CQmF3eldudjM0R3Vh?=
 =?utf-8?B?eWxvcWtqbkJTeFBuWFBOTStIR0Z5RXhDMHhSamgwZVRsMXRaMnlla0V0TFBr?=
 =?utf-8?Q?ZUXgyATZ2Cj+HTa4Havgh0YIMd6oGLjTRXz5qY8c6xObW?=
X-MS-Exchange-AntiSpam-MessageData-1: eZDlR0FeM14Icg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 53040a37-d9a8-4d72-0ce7-08df504156fb
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB6862.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:56:07.5522 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qT0U1e6SKelyBhE2KCx2kyiOzUMav8wyU2NLRDy8SMUDS4o9PM1tLmqFlOERof3/fvDUmtyA6vtEdNUnP5ayJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAVPR12MB999144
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

On Mon Nov 30, 2026 at 10:07 PM JST, Gary Guo wrote:
> From: Gary Guo <gary@garyguo.net>
>
> Migrate users of the Nova's internal `num` module over to the
> `kernel::num::casts` instead. `FromSafeCast` and `IntoSafeCast` are
> migrated to the same-named traits or their `Arch` variant; `uX_as_uY`
> methods are migrated to `FromSafeCast`/`IntoSafeCast` outside const
> contexts and migrated to `cv!` macro inside const context.
>
> Signed-off-by: Gary Guo <gary@garyguo.net>
> ---
>  drivers/gpu/nova-core/falcon.rs                    |   2 +-
>  drivers/gpu/nova-core/falcon/fsp.rs                |   4 +-
>  drivers/gpu/nova-core/fb.rs                        |   2 +-
>  drivers/gpu/nova-core/firmware.rs                  |   2 +-
>  drivers/gpu/nova-core/firmware/booter.rs           |   2 +-
>  drivers/gpu/nova-core/firmware/fwsec.rs            |   2 +-
>  drivers/gpu/nova-core/firmware/fwsec/bootloader.rs |   2 +-
>  drivers/gpu/nova-core/firmware/gen_bootloader.rs   |   2 +-
>  drivers/gpu/nova-core/firmware/gsp.rs              |   2 +-
>  drivers/gpu/nova-core/firmware/radix3.rs           |   6 +-
>  drivers/gpu/nova-core/firmware/tlv.rs              |   8 +-
>  drivers/gpu/nova-core/gsp.rs                       |   4 +-
>  drivers/gpu/nova-core/gsp/cmdq.rs                  |   3 +-
>  drivers/gpu/nova-core/gsp/fw.rs                    |  14 +-
>  drivers/gpu/nova-core/gsp/fw/commands.rs           |   2 +-
>  drivers/gpu/nova-core/gsp/nvkv/decode.rs           |  18 ++-
>  drivers/gpu/nova-core/gsp/sequencer.rs             |   2 +-
>  drivers/gpu/nova-core/irq/interrupt_tree.rs        |  20 +--
>  drivers/gpu/nova-core/mctp.rs                      |   7 +-
>  drivers/gpu/nova-core/mm/bar_user.rs               |  20 ++-
>  drivers/gpu/nova-core/mm/pagetable/map.rs          |  18 +--
>  drivers/gpu/nova-core/mm/pagetable/walk.rs         |  24 ++--
>  drivers/gpu/nova-core/mm/pramin.rs                 |   7 +-
>  drivers/gpu/nova-core/mm/vmm.rs                    |  17 +--
>  drivers/gpu/nova-core/num.rs                       | 158 ---------------=
------
>  drivers/gpu/nova-core/vbios.rs                     |   2 +-
>  26 files changed, 94 insertions(+), 256 deletions(-)

There have been a couple of efforts to do that already (most recent
being [1] IIRC), but landing it has been tricky and pending on the
availability of `cv!`.

And with all the code landing in Nova at the moment this is going to be
difficult to apply, actually this already results in lots of conflicts
on today's drm-rust-next.

If we want to get this in soon, I think a good point to land this would
be after the r000 switch and before we start landing the vGPU patches. I
can point you to the tree once I have a better idea of what it will look
like, or I can revive my own patch if you prefer.

[1] https://lore.kernel.org/all/20260828-nova_num-v1-0-e21f17ba4127@nvidia.=
com/
