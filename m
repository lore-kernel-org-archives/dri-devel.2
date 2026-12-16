Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6CA606A687
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Edo7rYSj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF9081127F4;
	Wed, 16 Dec 2026 12:14:29 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011040.outbound.protection.outlook.com
 [40.93.194.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF44F10E968;
 Wed, 16 Dec 2026 12:14:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IzUPDXnP1DpayU7GaxezBXNLvT5rUZSwhcZcmyhuUAFEmTzJMP0o/L8KbvehsFXdtn3HUgWR9aIkW5BK+aL+DlFJq4y0myqD3wjui8+39LOa6DYtTR4CYzIEE7ntdD0Ho8R8D+JUk8YcQgGp9rYl0y9hTNsLvq3yNmN552b3/ZzAenTFBD6SR6P/sIjckvUKtnj8pv61ko9dpW5uZ1AQIV9l84ATUbEztZVSnvH5KO9Umde3vWSQ0nO3IrXlvLdb7/OdmaKvvQzLn3zdjkGrCbPZbI1appyNupk4TbMR8t5XsZ8rGnORZG0KpYKmUdqoGZB6B4YSOf+9sifZ4O971w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q7yH8G2cjHZMrgKMXfApbGH/8xX7dkwfS1mOcvppm7I=;
 b=IJz1WyhUdN9RG3+feUBGFtN0UHPc9vQO3zBXSKZYkgD5wvnOtv+NvSvY7PGMvSjB0DBz96Awy515bnLi6YjVRfnOJeP5GEgx4dXs41rT+qSyK+KeIskckNkvShbiN8QoLFs3KRTCsrQGTUJz05tJN5mdnJ4vz2WUb5vXKPFqyr/uFZ7gbYDLf7u6dsYkrI8WO8iUyEM1z2H/Uo1ROepCNBpatt95+aTsdLfyvvzuNorsqsnlyU7OnNseDW6zoFRSMm7N4nN91W4VPTBJmZ7jImfvkuI/+lXnlxjXKuK3zwSs1kyR74zefZLpfkqFeYdT29VHDvZc3gg9ouVO2QynCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q7yH8G2cjHZMrgKMXfApbGH/8xX7dkwfS1mOcvppm7I=;
 b=Edo7rYSj+f/R5zQJqPrMf8+zJIPiXL8fUGIbAnLqSdeeNnZcd2xTfr0MXCXxgBwinAWWTYfcsvpugSFBflLiMtQg9fMhiGM/7Z71wtp7toLYYBygK74D98PjSuf+HNIlr0r7RlI7zwm0QaKl+aIyfBr1mwZR1GS8r54sDpdtKpU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS0PR12MB9446.namprd12.prod.outlook.com (2603:10b6:8:192::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 16 Dec
 2026 12:14:18 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 12:14:18 +0000
Message-ID: <0ff0f498-d5c9-40a0-8b67-bc84483186b6@amd.com>
Date: Wed, 16 Dec 2026 13:14:13 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/prime: Respect the max segment size in
 drm_prime_pages_to_sg()
To: hanindhito@bagus.my.id,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 intel-xe@lists.freedesktop.org, Matthew Brost <matthew.brost@intel.com>,
 Robin Murphy <robin.murphy@arm.com>
References: <20261216-drm-prime-max-seg-v1-1-7d2d3894730b@bagus.my.id>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261216-drm-prime-max-seg-v1-1-7d2d3894730b@bagus.my.id>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BLAPR05CA0015.namprd05.prod.outlook.com
 (2603:10b6:208:36e::15) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS0PR12MB9446:EE_
X-MS-Office365-Filtering-Correlation-Id: c17039af-01c9-4520-0d2f-08df5b6e1bbb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|7416014|18002099003|22082099003|10067099003|261021123027099003|261022105027099003|261022075727099003|261021121427099003|261009221227099003|261009223027099003|261022113327099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261102130727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: xduAZbTExhZlDuvfPiw03h4aH1EgIB0dYaORxOMO86AFPhhBQ+Gi7SPoOZl2O0UWhwFSI0AE9BxVtrOX71O+4JxcQ0D/lox8TxzYy0ghFHdQR6YYExssOgUl+bJCO6qGqd4mrjWC3DPDafK3TNEwp2GqTsPWMX6bXyg6U8oXyO7yuPHc0dyCUdrWkxXWPO7h8UD+QKEyGZYCtjOYb6a3eQzJcYOyiCd1maSC/n/leQZ4/nT0Qu0xLWYybrRk3Zm4Fkx69o00gTU2prkTrlYH6IG3k0c9F4FJNO9VJjBPSJkr3gknZ568GM/Nx+v83DeqD3jdHpKmozjNNVNVyZf1yr+tpr91a3Wp6iaC4HebDncVUrT467wh3SxAMLfLQbKtugOHLMslTqGuYd+8clioaXRui142LF107bROnIZOKCFkn0oJfs3s4U0s/KoxWPClmsHqlkfcxEbniQoEWYFlyK70daysCN7VPX1TZAAvR3DzpJQTwXpxvyQ/V2aux8fhjFexUcj/5Bz+hEotAbTtSsfehp26sXWh+NCORR+3q3V/nSSXDhtOK6kCBDd2ItAgF+jMTPWRVKsiCgQVwECtOLjC8UFtDK2VwG2DQKBi5BPxRN4EEaBLKQqbQiJMUxWn
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(7416014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261009221227099003)(261009223027099003)(261022113327099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261102130727099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R3A1WSszUXBqZHdBUkV5TmgybGQ2MzlMZDNKTnRKSFBRNmQ4VVlpQWdNQW9S?=
 =?utf-8?B?QmxMSy95THZFTGUySGQ1UGtXOElLVHArYTJPb2RXYWM1UHpCNkM5VXlTMjIv?=
 =?utf-8?B?ajBqbXFaaXI3SnBEc2ZZbUR2Z3ljMzdlT2dYLzRPY2w3ck5QWWFGb25lckIz?=
 =?utf-8?B?ZTBRMkpsQmhFVmRGU2c0cllUd1VIRG9lV0ZWc1piMXYxSldpeXgwTEZUSXRT?=
 =?utf-8?B?NW1PK0JjbzRsa2tTNUpLbDY0ZE5ERnNWaWV2V2crTFpqdjhHUVBLRlVyR2lW?=
 =?utf-8?B?VXhYVUxqZFZ1YjBpNGFVNWprS0g4MzJIbFFEMDRBTGttaDlhaEFsQ2Z2NGVF?=
 =?utf-8?B?bEtmY0l6VnIxNGhxVjNnUk4yTFNpRFljY1RVZkVXaWJ1TzFoQ0pVTkh3VW5Z?=
 =?utf-8?B?a3J4eC9NS2FZQUdYU1g0cWUyNzExVlBYVFZvbTlEcVVWMS9oNDdsNHpPajIy?=
 =?utf-8?B?WXZBcUlyWExUWVRONWFYSWtYdFlCZXlvT282SzZtUTIvT0FhdjRSbGdOTDFv?=
 =?utf-8?B?TVRsQ3BnNnp6MlU5bk0za3I5SnRhK2lJcmNLLy9ORzhBWUJTeFBmQWowQ0k0?=
 =?utf-8?B?YzNEaXJXTE81eXB5M1RlYTVzNzVyY0htREJsT2luVGtzbktXMlEwRGpTdlFn?=
 =?utf-8?B?cERMNEpQeHkyN0U5T0dDQVNmanlBaHZyM3JSRXRES2tNSXRTZ3BHMmtUQ0pq?=
 =?utf-8?B?djVVNmo1c0JSajFzbmxWRmRhd3pRall2dHRtV0tCOXZUSHV0dnoySDE2bGpZ?=
 =?utf-8?B?Y3djUm42U3NSS2YzenM5cTI0aDJtMm9UcXVtM3Z6VUtBQ2VXcWJVelZuelJZ?=
 =?utf-8?B?M29VdS9IRUU3K013cldFYnpCRUhWSFBwOEs2NzFUU2Zjc1c5UXh1T296cXdo?=
 =?utf-8?B?ZnZ0eTVTWVZoZ2I2dXdGNk1pMmUwZnJVUFR4YjFRaGpQbXhlemVEK3Rxbitj?=
 =?utf-8?B?VXJxZUNqQWluSFVFaU12cENxc1lKTXdnanpMYWFOakI2WXpFV09GUFRHOXFl?=
 =?utf-8?B?YVlFT1JGU2RsT3RxdXhPak1zb2xxaUd1bjhWWTdIZnducGJaZ3ZVRUtSbGQv?=
 =?utf-8?B?d2xuekI4Zms1MTN3SlFzaGQ2Y01qb1NLOG5HWFM0UTd6Y0puL1BnRUltdytt?=
 =?utf-8?B?VmRvbVU2RGhSMlo2ZkVOSlRBL01XN2ZqUkZMNEhFRlFLSElPVnZpUC8wSDhr?=
 =?utf-8?B?UmJQcTRrTjVaUjllTFVQRStCdWZnVXgvOGh2UllwSU1aalNkUlU2dmZaOWkz?=
 =?utf-8?B?RTVnOTZGUUFqNTRiMFZYNUhJNGg4dHdGVFB3NHlPZytaWE9oUTZGUjdCUXlx?=
 =?utf-8?B?L2pOOG9YZE1OMitQY011RjRGbmlnZ1lJck9ELzBHSytnMzA2eEFCMHRLUzY4?=
 =?utf-8?B?VG84RG5Cbml1OXFQWjhZVkIxKzIvclgrUk53T29yV0NIRnhQcnd0VS8yem1h?=
 =?utf-8?B?UzMwcEZXS1ZhVUQyZ2lKYVJGUnJnYklaMzFjdEtmbXZqdVhVbUFiOXh3djdx?=
 =?utf-8?B?TTNmcUdVcE5BenRXelBNZFVYNzZnaUZPbXhUbHhuMmtJNFZ4M1ovM1B1OGNq?=
 =?utf-8?B?K2NXMVg2MGxIc1RFblZvcWpTcE5ydWgxTFphTjg3MlcvckhpaXZET1JrSWlB?=
 =?utf-8?B?MnJaVjlRU3hzY2o0Y25xaW9wMGxEVnJMZHdnNGF3WENBREY4L0o0N20rT3Ex?=
 =?utf-8?B?ZkRqK2oxTm5qd3JYMHFqUkRUQXQyWVh4clJ3T2FwM0c5S2xlSWhqN2E5eDJp?=
 =?utf-8?B?UlhRMDBWc1ptODNRaEp6MGdhSkRTZjVIMXFzWExTS0kxUTNsRDhsRytwdEtz?=
 =?utf-8?B?QUJPSWs0alpXV2FOZnpwVTlnbEdKRGRWRnAyaHlzZXBjaDdGRTg5YlZ4ZWI0?=
 =?utf-8?B?Z3o4VUN6b2ozZGU1TkptNUxYVFRzR3piUmhIbTMzSlFhSWM3TlFJeFkxa244?=
 =?utf-8?B?ZUhEWGRRSE5hYlVGNHpJKy9VQncramFCeEtkZld6ZnQ3U1AxbndMM2ZtTCtJ?=
 =?utf-8?B?a0I1NThHYk9DT3M1bFlkT2wyWnYzbVByVndSaGtPczBGRm5SUkZCVlpDeUl4?=
 =?utf-8?B?MWZDWGZZTjhnM0F2MXJsTkk4RmVvV3NvOGt5T251a3JORGF4ZmNLQnlKdkdz?=
 =?utf-8?B?YUNncUxpV3VBcUt5MjNWMGgwdVlOdGNWTE1tWFlPeUV0WlVHeS9DZUZHZDZD?=
 =?utf-8?B?a1pMYXA1UHVrVUxsZDlEVCtqb20ra1c0dHBEMjYvd2lJVnBZVkN5Q2ozb2dW?=
 =?utf-8?B?ajdMZzArTlpBamFWS1VHWTdTWTc1bnpBVjlrSWZENUVyMWFPSkpiajFtNWRy?=
 =?utf-8?Q?BbqDHxBTQAqaE7ec02?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c17039af-01c9-4520-0d2f-08df5b6e1bbb
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:14:18.1487 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E2JaKRdVRrUWQyFlOIW7QEVceT6uxWUfUtFg8X1uv+lOyTEyDJxlBC/zTH9U1Ox8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9446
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 04:49, Bagus Hanindhito via B4 Relay wrote:
> From: Bagus Hanindhito <hanindhito@bagus.my.id>
> 
> drm_prime_pages_to_sg() limits the segments of the sg table it builds
> with dma_max_mapping_size(). That is the largest mapping the DMA backend
> can handle, and the direct and IOMMU backends return SIZE_MAX for it
> unless swiotlb bounce buffering is used. The segment size limit that
> drivers set with dma_set_max_seg_size() is not used, so physically
> contiguous pages are merged into segments of up to 4 GiB - 4 KiB.
> 
> xe sets that limit to 2 GiB - 4 KiB, because with larger segments the
> padding that iommu_dma_map_sg() adds for the segment boundary can
> overflow the 32-bit sg->length. Its dma-buf exports of system memory
> BOs did not get the limit, and a second GPU behind an IOMMU failed to
> import BOs larger than 4 GiB. A pending xe fix builds that sg table
> itself [1].
> 
> Use the smaller of the two limits, min_not_zero() of
> dma_max_mapping_size() and dma_get_max_seg_size(), as suggested for
> the same code in videobuf2 [2].
> 
> Drivers that do not call dma_set_max_seg_size() get the default limit
> of 64 KiB, which is also the PCI default, so their exported sg tables
> can have more and smaller segments than before.

Yeah that is clearly a no-go.

> 
> [1] https://lore.kernel.org/all/20261215-xe-dmabuf-segsize-v2-1-bfeb50d8494d@bagus.my.id/
> [2] https://lore.kernel.org/all/deb735ce-7de1-e59a-9de4-1365b374b417@arm.com/
> 
> Suggested-by: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Bagus Hanindhito <hanindhito@bagus.my.id>
> ---
> Matt suggested this as a follow-up to the xe dma-buf fix [1], which
> works around the same problem inside xe.
> 
> Tested on two Arc Pro B70 GPUs with the Intel IOMMU in DMA translation
> mode: a drm-tip kernel with this patch, but without the xe fix, imports
> host buffers of 1 GiB, 4 GiB + 4 MiB, 8 GiB and 12 GiB on the second
> GPU, and the copies to and from them are correct, with no DMAR errors.
> Without either patch, the 8 GiB import hangs in VM_BIND.
> 
> Two notes on the effect on other drivers:
> 
> - amdgpu, i915, msm, panthor and vmwgfx set the limit to UINT_MAX, so
>   their segments do not change.
> 
> - Drivers that use this helper without calling dma_set_max_seg_size(),
>   for example radeon and nouveau, now get 64 KiB segments.
> 
> [1] https://lore.kernel.org/all/20261215-xe-dmabuf-segsize-v2-0-bfeb50d8494d@bagus.my.id/
> ---
>  drivers/gpu/drm/drm_prime.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> index e27bda342..e35274db7 100644
> --- a/drivers/gpu/drm/drm_prime.c
> +++ b/drivers/gpu/drm/drm_prime.c
> @@ -858,8 +858,17 @@ struct sg_table *drm_prime_pages_to_sg(struct drm_device *dev,
>         if (!sg)
>                 return ERR_PTR(-ENOMEM);
> 
> -       if (dev)
> -               max_segment = dma_max_mapping_size(drm_dev_dma_dev(dev));
> +       if (dev) {
> +               struct device *dma_dev = drm_dev_dma_dev(dev);
> +
> +               /*
> +                * Respect both the largest mapping the DMA backend can handle
> +                * (limited when swiotlb bounces) and the segment size limit
> +                * that the driver sets with dma_set_max_seg_size().
> +                */

SWIOTLB is *NOT* supported by DMA-buf and therefore shouldn't be supported here either.

Regards,
Christian.

> +               max_segment = min_not_zero(dma_max_mapping_size(dma_dev),
> +                                          (size_t)dma_get_max_seg_size(dma_dev));
> +       }
>         if (max_segment == 0)
>                 max_segment = UINT_MAX;
>         err = sg_alloc_table_from_pages_segment(sg, pages, nr_pages, 0,
> 
> ---
> base-commit: 49f94d85d71d12f81dd98decf285a86d757a41ab
> change-id: 20261216-drm-prime-max-seg-484fbd665604
> 
> Best regards,
> --
> Bagus Hanindhito <hanindhito@bagus.my.id>
> 
> 

