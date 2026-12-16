Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B9FB606A33D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=g/X9O4WE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 148DC10E091;
	Wed, 16 Dec 2026 06:32:21 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012034.outbound.protection.outlook.com [52.101.43.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4744A10E512
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 06:32:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b6GqisxG4x4xF0CzNOnCULF6J25Vnvu0j2bcWUHo4ZyO67O/Gw9Z9xHcnpThKoRlQ8o8O5m8FN3EnxaHVgv8O2Ldc4IwB92iQFcfJHhe7OnFCF5AdTsbVfoy1lxC44CeOVLrti4DBAi9yvNtjpOEpTIY8J061pgiraHU/tw1FUa413D5XQyplYSP843Bf68atdFZrFRA1qPbeU2vlyYPJgr+O5heZ+nMdTpcgC5s22NiBWau17+H4CrFaakhfzIfYm/6dLmJ51uoNmljD6e2Y90vlaWfN87z6Ru6n7MdIm25mmPCo5N4312tOS6aV1R4GC3abChs7ykDBiitUp2FZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hzSCZAa9I7RQEKj70kuECCJa8q9GIRHjExh2hhM4JN0=;
 b=kCkpDzlWsCH///ixWfKQisr7rm+KK0ENXX52C6n/FdV5GJ/SF11kYiHgC3D1nk3m8Oo/IE81CuuTGvf8YRtrKUqzIKBgsfpAi8NQlDAYL1Tc85yytLIxwcKF5fz9i4x3SQAZ4xQNesd1w1zCzB5gAqhcwd2wtMIT2kSZ5o4Mk977kSno2B9DAvK/5XcADeRcWTKDA0+/hkHUNx3iGngyw8kqBxM5ofjCNbST7nNqhsQoZVcA9bzHf3fOGqqeaDmG3T+txqlqGSEG+uPs4r1zQFfAxt84LzeB6pFg1c78G7TPxseb+jEVCq7FJdx2KuZ27Goi8JeSVkPjg3eIZyLJnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hzSCZAa9I7RQEKj70kuECCJa8q9GIRHjExh2hhM4JN0=;
 b=g/X9O4WEuHs0zITCQojtCRx3NNNle/o4oY4RydJJrwJklTKTCfrfQNbjgD0erYuW4g5VWoK1ICvvNpRvY9LmMvZmSIlXYvWZX1EC2Y+HWyDRhyqGQ5fq2BEGRsFKXNDDoDaVt2nhfwI5YOSv/31cMuhHva7cTcLk3fqMa7Ibq8wgkzBrx3EZQyFEu4g1w9VzF9Yig0f3pnyi+d7qnRiYNJfACAeUvtWDIDD4w9U92pGRy1udLIAHvpeseQsIuvIONwJC2wchTcKilUB1pBWLgBwYEOrdCGz4S20sNaw02ZL70jzrOZaSDCOUrKzhS78nsrVgps8dikNgdcA0sfnm9A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by DS6PR12MB613404.namprd12.prod.outlook.com (2603:10b6:8:4f6::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 06:32:09 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 06:32:09 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
To: Thierry Reding <thierry.reding@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Christian =?UTF-8?B?S8O2bmln?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, linux-media@vger.kernel.org
Cc: Thierry Reding <treding@nvidia.com>,
 Simona Vetter <simona.vetter@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-tegra@vger.kernel.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, stable@vger.kernel.org,
 Artur Kowalski <arturkow2000@gmail.com>,
 Artur Kowalski <arturkow2000@gmail.com>
Subject: Re: [PATCH] drm/tegra: gem: Fix mmap of arbitrary physical memory
Date: Wed, 16 Dec 2026 15:32:05 +0900
Message-ID: <Eo7puitFSwGNra8ShXie0A@nvidia.com>
In-Reply-To: <20261128-tegra-drm-sec-fix-v1-1-81b9ef6d3185@gmail.com>
References: <20261128-tegra-drm-sec-fix-v1-1-81b9ef6d3185@gmail.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: TY6P286CA0014.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b8::12) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|DS6PR12MB613404:EE_
X-MS-Office365-Filtering-Correlation-Id: c3732bcc-4516-47f1-1a16-08df5b3e4fb1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|1800799024|7416014|366016|376014|23010399003|56012099006|11063799006|6133799003|3023799007|921020|22082099003|18002099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261009223027099003|261102123227099003|261102130727099003|10067099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: unRAx1EVQPZ5/BpvjAW/Ny3UDA34y0V76dXPCx8c/r9I912IUAdxYfmPODQctDMYbRq0iVICuUBiHd+QdOrGb/BOC2vewP0ryHnnfDMgzSfB/6MRAU5mZziKxdSs2YW8cC3RejXVpsvjL51Rg/FrKAP4o2I+J+bJUh6JFOniPWAzmaTk3ZO3R68DI2VnI7otIrH8KiMF813lP48S7D3jSmmdE8g4nKKfJeZVrOoidZrpctP5QKbkIeHT1leUByEW52VoHtnEhYqSD2S3F1+oBt6vYy8Ddtvvd2DlJRTaXbt74WowPz6Z8jb73Yh9tkNVggYE4XNls2U28Z/ds1xtkLPS/P6/ndWxe0WvW/Aw+/nrP/dwmbcBwYLYRTG20HHQoYrNe50C5shNB6B2d2tg6PTEvMzPHn8Ee4XnxWly+MdT/0gpF5TCPJZToL5CTe7OXuvatmmePByp59KrzKpZjsP/iD8BVr62RX3A06HjJgT+jUjVDc5zfcuamQbmoQvkjOcZoecA+ZJDQG4l86cs2Ei3Byy3nAmi+z8mG7H/BBszzizK3aPWWj0aTQaMxwwDBooApTVhGETpkjvlI+Jbj36czd9Jnq3/+8fJKY7CtGSTVqakrC/06WOH+Qm6hkUIVz+0t8WgPbUQuZlm27w9o6+sF7kA3zIUnghOMYm9merpKkaEL2XAbKVxWA8VOwEOYOj22fptzcWWO7y+c6omSw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(1800799024)(7416014)(366016)(376014)(23010399003)(56012099006)(11063799006)(6133799003)(3023799007)(921020)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261009223027099003)(261102123227099003)(261102130727099003)(10067099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZjJ5K21xbFdNaFVNUVNFeG1peGJWM2duUW83V3ZXOUVJalZVaFhPZnB1Q0dw?=
 =?utf-8?B?dm1OaG91R2t6TWRPWCtmZno1MHBjZTVQTkI2U0ZBNFJLZm81OHpGaE9GL1hT?=
 =?utf-8?B?Q0hLT04wNUdSbVhlbFl4NXpERlduZVVSa1NOa1IzS3IyZmxSbFhFN2dlRndS?=
 =?utf-8?B?dVBSL1VBZTJUbzE2QjM3WjVKOTJHVGpoSmdZUXBQL1EzV25XZEh0MTVCU1E0?=
 =?utf-8?B?VktzcTAzNERUUDVEOFdTVWhKU2VqcFJmcms1bkRITWcrL3pyV01DdzNhaFhP?=
 =?utf-8?B?WkZsclVZUlpkMGtBemxtTWg2bFJFTDNEbEx6ZHprZk1hZzFTeTArdGdndlE1?=
 =?utf-8?B?RE5acEFja0dqTktBcENjcEtIcDBNRXI0elpHYjZjV1N6TDJlZkRISFlLd2t5?=
 =?utf-8?B?YVVwUExxb0tRNnR5eHlJR2lIbGJNWkdia3cwRHlqZklDZkJQYkJES1dmbkNC?=
 =?utf-8?B?RVpnN1hmQ2l0RW9HWisyTjlDY2lGQXlFQktwL1R4NlNtL0swTklXaldsNWVL?=
 =?utf-8?B?VGZQSFRQMWNXcm9EajhLRGxKUy9mL3FWc05sTFJBZ1pFc1JOUEVkSVE0K21s?=
 =?utf-8?B?ZTgrOWt2OGZsVThBVG01Nzd0cWl5SzdoUkY5WVNzNlFGcWdMajBTbmNTcFZO?=
 =?utf-8?B?WnNiMk1xRGJQRVREY2JPWHE4anFQemduUzlycnprUnlZRDc2VFhOL3BuQUJE?=
 =?utf-8?B?ZXZKc1NSNEpiVWY4ZEp1eDFzSEk4aHc5VlFsZlQ3bFpmL1J3eExZK1Q4djlP?=
 =?utf-8?B?NXJPenhPWmM0Um9RMnVvMGMxVWJZVFNjcG1KZURaRTE0aWY4a01pWFZteGxv?=
 =?utf-8?B?cjlXSi83MjJRUzBJSW1EU3JPTGJ0OHZjQXRtWGRNMFdwaUxSdHU4Z0xBaW9t?=
 =?utf-8?B?K1N0TmZsNUk1eDZndFpvUlpLdEdiZU5FTTRoZlNwWjhmKzI4Z05OdWtoQzI4?=
 =?utf-8?B?Y09SMExXZHNnWW9nWVcxdkRRM0c3QmNHUHg5Q0FFKzRDTmp5TU9UMlppVlFI?=
 =?utf-8?B?T1ZNMCtoTysvcWRVOXJBSnRhZkJvbGNSUFBjbU9adWVTRTEwZlBNZkkrWmpS?=
 =?utf-8?B?bytuT3ZkWnc4YnlRenhESWFFaHMveEVHWHdQUDZ1YXdpdjV6UlIxdVdZbVJo?=
 =?utf-8?B?T3lHd0NYbDVEN1ZHMkJKeWo0ZTdrMk1RMjV6WW1WWUp4OEplejJNWG5qV2JB?=
 =?utf-8?B?UTBxOFRWbnFnQmtpRWtiSU52TS9uN1RkTlQyR24zVlR1M1RQOHlxWmpkTEJ3?=
 =?utf-8?B?aFdLZFZFQXlxNVJLV2VZNDdoN3diTnVVR1RONGluTzArSlZiMElYVUd0bXAx?=
 =?utf-8?B?ZDQvNHBGS2FzWFhIdUJlWXFNMEJ1bXh3UWQ3akxva0pVTVdSL01LK3hoRUkx?=
 =?utf-8?B?Y0djYWNxMGsxdnU1TVFNZGFNNDRNZ2hidW53S3hJVjliVGRheDBJbHRoaVR1?=
 =?utf-8?B?VzZlNE5PM3VlaEYxMjRDeUFlSUpYNk1BL2l6T1MrejVpWTlzSFdqNVZJTFdW?=
 =?utf-8?B?TWZSdGpOTWtxcGQrODhuRmRhMkYwcTNEWVA0QnFzMWtabk5Zc0EyZjFTTk0v?=
 =?utf-8?B?ZkllS3lxRE1tYk12N3NGNTJDV2txcUQ0MDRFcFJ5aGl3K0hiOXZHc1RUMHp1?=
 =?utf-8?B?VkJFR2ZJTElHb1RaN2Q0Zi9VbWg1b2pabWRiUHNqU2JIRWRXd01VTjUxVFpF?=
 =?utf-8?B?a09DbDBNSkFheTZWL25keWFNcUNlb3Y3WFRHN2U0b0w1K1Z5ZS9jZTFlakxa?=
 =?utf-8?B?bDRNcTgzelc2akJOVHMxZlVZWUpsN2xud1F1RlhkNEhBWXhRa2pYVTRDWmVz?=
 =?utf-8?B?bGkxYnhRWTRFdDdYWks3SHhvWWhpSkd5UDhjVnlWQ3NmdlJpUHRxRW5JOHZx?=
 =?utf-8?B?ZzNmeFc2SitJWC9QL1FGMHlrMEc2UUMrM0FTQThlYm5jNkdwYTNJRktxRGdm?=
 =?utf-8?B?dDNnVG9Rd1RyelRzditQVlZLeTRWd1VJUWVzWXJnWW9sb2pTb3ZwbkVSa3RZ?=
 =?utf-8?B?NExnZElEQ2dDbk5IM25YUDJZb1FNbFplVDAyWE96TTVXRE1Oc1VqSHFqcXlh?=
 =?utf-8?B?Tjg0dDN0K2NwSXhhQUE4TU5mdDRUMVltU0xINmwreHFvMEk2blk2b3ZJWUxH?=
 =?utf-8?B?OTdnQ0x4bHRXU2hNVlJYWGhqa2M1TFRrN3lMQlZjZ3BKbjJTUGZJby9ZbVF6?=
 =?utf-8?B?SWQ5djBaMnU5WkgvZ1NuRHpGbjhRNEJQYTJWaVlZejk0WncyMWVTQnFFSTlk?=
 =?utf-8?B?akg5SDhIbnZmR3hXU29iRUZXSzVMYU85clgxMUNtaWdBRGc5SktISk4zZmND?=
 =?utf-8?B?dFZPSUxXZjdKc0FsYWphcktFTkRiSWtCb2RtYmFpZEZDbEFwY1U1eEY2YVha?=
 =?utf-8?Q?9vhEZIza14qMRF0tbwGOldI8Q0lIDvhIB5KKKpCjgGrTy?=
X-MS-Exchange-AntiSpam-MessageData-1: +tBjJtTiS68+OQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c3732bcc-4516-47f1-1a16-08df5b3e4fb1
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 06:32:09.5518 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kFe+7NEW/syaU9ECnmBzGk9m9Ke+AWQmLeN1KbMjFCr+pTLyXRIsOFs5iyAroM8p+W1J4Bd1FdRfJtUxElOC+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB613404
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sunday, November 29, 2026 5:48=E2=80=AFAM Artur Kowalski wrote:
> __tegra_gem_mmap() has no handling for imported dma-bufs: this driver own=
s
> no pages array and no CPU mapping of it (bo->pages and bo->vaddr are
> NULL), and on a platform where the Tegra DRM device is not behind a
> driver-managed IOMMU domain, bo->iova is left at 0.

Please first describe the concrete problem that we have and then how we=20
fix it. Further exposition can be in subsequent paragraphs.=20

>=20
> Such a buffer falls into the !bo->pages branch and is passed to
> dma_mmap_wc() with a NULL CPU address and iova 0. On a no-IOMMU
> configuration

gem->dev->dev points to the DRM virtual device, so in fact this is=20
unrelated to IOMMU.

> this maps physical address 0, and the following gem->size
> bytes of unrelated physical memory, into the calling process. The
> mapping is created writable, so a local user able to open the Tegra
> render node and import a dma-buf (for example one exported from
> /dev/video* by tegra-vde) can read and corrupt arbitrary physical
> memory. On Tegra20 RAM starts at 0x0, so kernel memory is easily
> accessible using moderately large buffers.
>=20
> drm_gem_is_imported() must not be used to detect the import here: it

I'd say "cannot be used" -- but maybe this isn't needed at all, see=20
below.

> tests gem->import_attach, which this driver only sets when the buffer is
> mapped into a driver-managed IOMMU domain, so it is false for imports on
> no-IOMMU platforms -- exactly the vulnerable case. Test the
> driver-private bo->dma_buf instead, which is set for every import.
>=20
> Cc: stable@vger.kernel.org
> Fixes: 49f821919bb9 ("drm/tegra: gem: Remove premature import restriction=
s")
> Signed-off-by: Artur Kowalski <arturkow2000@gmail.com>
> ---
> I've seen drivers handling this case by forwarding mmap call to the
> exporter, but its non-trivial so I'm leaving it out of security patch.
>=20
> Patch has been made with help of AI, hence, per security-bugs.rst I send
> it as public. I have working reproducers.
> ---
>  drivers/gpu/drm/tegra/gem.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/tegra/gem.c b/drivers/gpu/drm/tegra/gem.c
> index f76af733ea79..3ed9e8918e57 100644
> --- a/drivers/gpu/drm/tegra/gem.c
> +++ b/drivers/gpu/drm/tegra/gem.c
> @@ -581,6 +581,19 @@ int __tegra_gem_mmap(struct drm_gem_object *gem, str=
uct vm_area_struct *vma)
>  {
>  	struct tegra_bo *bo =3D to_tegra_bo(gem);
> =20
> +	/*
> +	 * Reject mmap of imported buffers. Don't use drm_gem_is_imported, it
> +	 * always returns false on platforms without IOMMU (e.g. Tegra20).
> +	 * Without this check such a request reaches dma_mmap_wc() below
> +	 * with a NULL CPU address and bo->iova, which is 0 on platforms withou=
t
> +	 * a Tegra IOMMU domain, mapping unrelated physical memory into user
> +	 * space.
> +	 */

The full story isn't needed here, a reader in doubt can check the git=20
history.=20

> +	if (bo->dma_buf) {
> +		drm_gem_vm_close(vma);
> +		return -EINVAL;
> +	}

I think a more robust way to fix this would be to change the if=20
conditions to check for the data that is relevant to that path, like=20
e.g. tegra_bo_free does:

	if (bo->vaddr) {
		// ...
	} else if (bo->pages) {
		// ...
	} else {
		return -EINVAL;
	}

We can then in the future extend that with the proper imported buffer=20
mmap path.

Thank you for the patch!
Mikko

> +
>  	if (!bo->pages) {
>  		unsigned long vm_pgoff =3D vma->vm_pgoff;
>  		int err;
>=20
> ---
> base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
> change-id: 20261128-tegra-drm-sec-fix-3598acf641bd
>=20
> Best regards,
> -- =20
> Artur Kowalski <arturkow2000@gmail.com>
>=20
>=20




