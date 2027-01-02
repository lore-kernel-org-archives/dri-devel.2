Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5246A606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 00:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MVk1W9RK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F63E10E54E;
	Sat,  2 Jan 2027 00:59:17 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011043.outbound.protection.outlook.com
 [40.93.194.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4993C10E54E
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 00:59:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LlGXnRpGqEAq0uvxSVVjTH1dvzsQMDAmZd6Eo8nI0WvzynONXk1jitNQQ/e2IsAy/1d2/lpPLqufKbfIHRzLo8X3gipOBYZmZLhroDOcrAUT8/TM/rhPh+PaQ3ilw1L4dsDXMDGmqKvNZmekW5wFL82jDBdGwcyXyrDqR7XZINjRxGaTZ7rLXk3DbQ8pyI3561ANDgIW5eAp8WYPGAMUQZzbisd3btIO7QV0YJA8PUv2n8EE4eaxIdjZCOPTh5auLdDCyNK5rBSa5zVc5nu9HIVcj/NlxkUf0abR2dn8wzkbDE8iSkzJ5sTerb8fLoxVOFOiATbGjtQ+k8G7Y8jo9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Si0j/DihVo85D1xl8ur9QsULefbBahcEp003RwQVKDc=;
 b=KKEoVQD1pTh8XyEv8yMnxM/DiOok61253rZ5kzCq4bqOyufzMHm4HCnQtBpxnDt1KidtaLH75WCjWi6iBz2dCIC5tgldzHiFFLambo2wwPLDXg175pQxecARJjDuGjeMtrbVtahMl0UmSpzECB6GYwi06bxTire3rECtg9lZFBEdd8A5l6tHOaIMgCAZon1+skNXw4NbjUKwW+VW5+h18nchPIcIPUITBdKF8cQbwKV9/8KvDF7bbIoVw3cGwdromnyLcmBNw1iSTOgLF+IhkGld0OHxaZp/huE3FIT3zxi8viBnwFbju9Lt+Z3WN7sUEv4GSZyA45OsO2CCemD8oQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Si0j/DihVo85D1xl8ur9QsULefbBahcEp003RwQVKDc=;
 b=MVk1W9RKLYZZ2ARsUtLPkoZMOuA+6ntPlKsim83ODA3fA6A8cxpo8k178s2YGL//DkOa3+JHMjuV0LK0lawMjYcgqL6eU36siLVRYUPDuoW9N1Wbm/CCxhyO2ir4sB/f1eTJLOTprfxTgkqDTHihoHxXrKAyp/GGZweNc+uWbiep6o8IUEFEripB+n/Ckm26QHKFzyJagZ9bsgcIcrVVItGfQf2UqCXiXR5b+6vKxELfnRH+cLL538i0Tm2FGqMu7ASnz+EG3hllWAzy2zVC0f9gI2gWIvpJoOYzEhMKVJSIfG+bp4GyWvkbn0ZWwYZcNEDlNKmlb3vcxnN3bol1Og==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by DM4PR12MB7598.namprd12.prod.outlook.com (2603:10b6:8:10a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Sat, 2 Jan 2027
 00:59:05 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0779.010; Sat, 2 Jan 2027
 00:59:04 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 02 Jan 2027 09:59:00 +0900
Message-Id: <DO07NHD4DT05.8RBT6S3WEZG3@nvidia.com>
Cc: "Danilo Krummrich" <dakr@kernel.org>, "Alice Ryhl"
 <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona Vetter"
 <simona@ffwll.ch>, "Dave Airlie" <airlied@redhat.com>, "Maxime Ripard"
 <mripard@kernel.org>, <nova-gpu@lists.linux.dev>,
 <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH] drm: nova: fix comment referencing ObjectRef
From: "Alexandre Courbot" <acourbot@nvidia.com>
To: "Amin GATTOUT" <amin.gattout@gmail.com>
References: <20270101-fix-comment-v1-1-633eebc1d9a3@gmail.com>
In-Reply-To: <20270101-fix-comment-v1-1-633eebc1d9a3@gmail.com>
X-ClientProxiedBy: TYWPR01CA0005.jpnprd01.prod.outlook.com
 (2603:1096:400:a9::10) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|DM4PR12MB7598:EE_
X-MS-Office365-Filtering-Correlation-Id: d306256d-c72e-4aa2-bf3b-08df686b98eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|23010399003|366016|10070799003|1800799024|11063799006|56012099006|18002099003|22082099003|261021121427099003|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|10067099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: eEjN7o7bF5BMGnjFNU0EBpvdRpCL75ai/JrNebBVHswx6kEG88m3NmRXI63X5rqROvPIbLFtZOwLc8qsTdN0hnh6kCkOCsaDtxhM5Swao+LrxRzD4geIjzMAvNtJEPaY7QQ1PzOGPBCKtsCB3YdmfO46H9K18WiMl7GaA8JdyyXVFyKnpNbhJtp7bou1NskyBBAtZiAKqrE2l7oF7SyzvShUdhLJIYPK3fKAgph2eCe3hpfueFwpTf5fwmuC4HM1DYtGVEwSfavm+K4jNBabeWh8Y2EK6nPyQ5aJ3D40ezFacUzuusVX64SRNwcEL/Ch5ke0cGMTr4bVCGsyejgtoGRgMcU5gnzc1Iox376a1JE3InopMarohexMBjcmQXKbJFPRchRI8W6J5QidisjCOv/BjO5v2VCNSssasJFAZgWcwshj/7nWh1WBnUdLLSVUCfY2gynJmMtvJ/285wHqK9mfANvxu8Mz23iATl9+HoCb8aA80wLwmxJyPMNtSVUntDe9SbbSXfpNRfdesnX7m++py7abXTP6UOBGAplCpF3MpkBet1oC/oV86Wshv3smkQJ44xKC2I8U2IMVyN7EIhl6AO5An82q7/DwDyNPQ48nHnfDjH/XCCkWWoZE4P4aiI/NRwIoYJReO5vHujGhUr//129Tr6jj4xt7mK5eZ1A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR12MB6873.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(23010399003)(366016)(10070799003)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(10067099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cmVpVFRHd1NFOWZBQmdENmxDcG9HT3hucGdPbGlwOFhoR1A5aVRRWnV6SFo1?=
 =?utf-8?B?QmM1QWxUc3NqeTBpWEo5ZVN5RnZDTjVjUHJOeWVlV2Fjc0xQY3VnUXBYeGls?=
 =?utf-8?B?T2daZTFScXJHQ0VTZ0E2dnlpbmZPN2NqWXdNU0lRaXI2eVdLaVFsZzAxbjNz?=
 =?utf-8?B?S0tmWW5FdzUyR2xTdEozaTljYTF4Y1JMSkI1YXMrN2Q5MWNpcWZSVHJkc2Rt?=
 =?utf-8?B?T0t6WGlXRVZBWlBrZ1E5VE5jV3lUdC9YQTA5WU9CM0FEY29wRFFSM1c5M2xU?=
 =?utf-8?B?dlZ1Um9WMDRSTGdOQjU5N1krRlppdkpjait2Y2pCM3J4Vzl2U1doSjRpNGZ3?=
 =?utf-8?B?L3QyVVpkYzV3bnN5dTNINEk3NlhwWEQyMVFDbFlYdmJ1UVdkMWVNOXdpRng5?=
 =?utf-8?B?KzZOakU0VnBkWm9JanNJMU1HdWtXNFlnTU9rdDNoTVIzeVBBd1VUS21nVlBE?=
 =?utf-8?B?MXhtZUJDV3hsMkU3SXhYNE1TRVNYNnZManZWT0VxVW1LUWo1MmNOOGlxTHov?=
 =?utf-8?B?KzNUbnVtSjlxZkxUYmNJRUpkemN3c2YxZk03YUZZdTFJSGNBbVVYSHBYK3Zt?=
 =?utf-8?B?Q1Rub3kxaDY1ektoUVBuM0NqbEx6T0N3STd1dEIvc3VyaUtXU0JyUU45Y1pw?=
 =?utf-8?B?UktXbURuUzQ2WFQ5VnR5SXNEemJVNUR0cUVibkRXWWlFOFN2dDJrQVhvYVM3?=
 =?utf-8?B?Njd4WTlrUU5keWV0dVB5U3RZd2NzOUtNNVgzOXBYZktGMEU0RCtIMVU3emx4?=
 =?utf-8?B?bDN6RHZGdWNuM1M4UnJZa2NDeWlnWUdMYm5vVHBCSGh3SXlUWVp0WWFVUlgz?=
 =?utf-8?B?YjFaRW5EaHZOcHd2WURMMUs2TVlrU0lPNERpZStENkhTeGlRWGdiYTU0SnpO?=
 =?utf-8?B?VU5QY094Yml0VTI1TWlNYjNKaDYyaDQxbjYyRnBtZ0lLUi9CTzJzL1VycG9P?=
 =?utf-8?B?a1hhWWFrZFNndFNJZ0p6VzhsNUozVkw5TlZNT2s1L2ZYNFRjYnFLSUIwclIr?=
 =?utf-8?B?dVEvbFR5K2pnRVVYM3pNb1R3R2xyRWVXU1FtVDhaQUR0OVVBK05ZdGE0ejdD?=
 =?utf-8?B?RUZVbjMzamUzbE9ndE9TNUtwaEpvWmsxZi9WcE9DcjdJTTVRMnhRQjgwMjlH?=
 =?utf-8?B?Y0lxd1Axc3VEYlp6ZnpVc0R0RlFyaEhpWG1KWG9IRHM0S0RQYVk3TkJsM0lj?=
 =?utf-8?B?aG5ZUVQwVUE1bGRaWVNWWlpJM3F6Mmc5d0dNempjSEtDRXlHTkFFRzEyVkN1?=
 =?utf-8?B?b09FTlRDVkdMRUxuOHpOWVFhRkprOHVTTHhqWENZKzEzZlJZZFdETjNRZUpa?=
 =?utf-8?B?aTBDcytINXl5aTJUZHo1aHR6dkRZUm9tZFZac0FES2c0aXNBdlI3ZTRyMndT?=
 =?utf-8?B?V3pvNTBPcW8xZGJQSGN1dHgrZGpkWkJaRWZtdGRiN3dCcEIyd1NqTjJQQnBR?=
 =?utf-8?B?Zm1VWTQ5U1VDUlo2anZTODd6R05nNUpmVEVGY3Y1MHRYeXJ2MXlRYk8rekpB?=
 =?utf-8?B?ZDlyVXd1OG1FZTFrSDkzc3hiUUoxbm5ta3BXUVVCZVpDdE41TEVnem9IY1ht?=
 =?utf-8?B?eVlhWkVxTHpoTTNaRGxqUDB2MDI5c1VlTHlJc2EreDNSaGJBTWxSNWt0a2No?=
 =?utf-8?B?STUraW54c1k3TWNWRW1mSWUxbkFrcUZpQXRxVkovajdla2Z2YU5EUE43RUFU?=
 =?utf-8?B?UjVvWlJZM2hTT2V6akpoQ0N3ZDVUUHp1NWpwNm1PZ0xXTGJNL2owR1ZUT01P?=
 =?utf-8?B?VFdNT0xPclcvZjhNWURuNUxVWkJFSWdRb0lrazBDTUg4NnlSdTR1MVJ1YTRu?=
 =?utf-8?B?OWp1UW1FNnBudjdVV2w0VWlqVFg3Y0RSQTc4ODR5VmNpTzc3Q2xMNmpTQjl3?=
 =?utf-8?B?Tlk0UFlkOG9QVE5YeVNubmtRK2E4VzlyL2g5cWNkcGx0OVNYdFo0anVJMDhX?=
 =?utf-8?B?bW1DNGkrZWFCTkwvbFN1UlUyWUh4L0N5aThpeFloNTVsKytkek1mUFUxMUdG?=
 =?utf-8?B?WllubVRMWTR4QXFUV0hNaTg0QkJoMWpIcHhGTkp4ODM3c1JvblNXazc2RXFz?=
 =?utf-8?B?bjdLUldOV2ttcmJhajhvTkgzaUFpNUM1SWF4VFc2TVB2dVJlWEwvOERybFd0?=
 =?utf-8?B?T2ZFQkNRSlFULytQMlV4b2Mra083OHNzTzZBSjBRb1QxMUQ1bFdYcHZvNzNE?=
 =?utf-8?B?LzBLSzZ6NVkwa3FhQlljVy9JSDBWM1V6TXVkTE5YRFlYUnVHSVdkVlpRaG00?=
 =?utf-8?B?V0NvbmN2OFZ4UkpReHNvQUtKblpLWU4ycGUwMWMzK0VWdHl1aU1NNUIwV1Js?=
 =?utf-8?B?bTY3L1ZxaEtDd29XbFJpTzRLMW1OVk1Kb2M1Y21rcEsvMytXQmQ2V0JkUnRw?=
 =?utf-8?Q?SWnKSlX70SOag/2pOLnk3h4USXEb0j+p5qbfN0cwX+P5q?=
X-MS-Exchange-AntiSpam-MessageData-1: H5JbxkFLqx2JMg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d306256d-c72e-4aa2-bf3b-08df686b98eb
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 00:59:04.8361 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uc/+3lWm64l+DYdo6IEkOIsJjss3nO2tKWUflIXv1Jyw7oynQlbHFiZIhNr1Vatclg1bdr3fB45DdX8ZtVTOIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7598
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Jan 1, 2027 at 7:49 PM JST, Amin GATTOUT wrote:
> The documentation of lookup_handle() refers to an ObjectRef type which
> does not exist.
>
> The function return an ARef, so update the documentation accordingly.
>
> Fixes: cdeaeb9dd762 ("drm: nova-drm: add initial driver skeleton")
> Signed-off-by: Amin GATTOUT <amin.gattout@gmail.com>
> ---
>  drivers/gpu/drm/nova/gem.rs | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/nova/gem.rs b/drivers/gpu/drm/nova/gem.rs
> index 2a21ff8ba579..5dbbf9e97491 100644
> --- a/drivers/gpu/drm/nova/gem.rs
> +++ b/drivers/gpu/drm/nova/gem.rs
> @@ -40,7 +40,7 @@ pub(crate) fn new(dev: &NovaDevice, size: usize) -> Res=
ult<ARef<gem::Object<Self
>          gem::Object::<Self>::new(dev, aligned_size, ())
>      }
> =20
> -    /// Look up a GEM object handle for a `File` and return an `ObjectRe=
f` for it.
> +    /// Look up a GEM object handle for a `File` and return an `ARef` fo=
r it.

Let's also link to [`drm::File`] and [`ARef`] in the doccomment while we
are at it.
