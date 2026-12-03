Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4637E606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fTxbEGOw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A0E71126FD;
	Thu,  3 Dec 2026 01:20:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 816C710E098;
 Thu,  3 Dec 2026 01:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796260817; x=1827796817;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=RUEvqg4mZ9yrQNm0BuL2aX0okHCPEKIvaOG33kzYBS8=;
 b=fTxbEGOw218YNoqGm1hbxdxvhE+LsmzNOE+5Jaw30VUY4Yu2fR2uC8pQ
 udB89DZ/uiTwLMzPlxXSGYH9myWrCQPEAyJJ5h7VwtCNXXNUvUVprIxV8
 yXp7oLKm1n7Vpg7QwDaPlYOM3Yvmh30SXj6UEsHqJ4wu6rZKrjrDUjfIZ
 khjGRP8ZmISyXP0ZVFXV3cpH2+IwaiNvDeCRMNkJ1KOiARA0Nji+BijUl
 NEGKS8mKL3QraUPDAiGgbttREmoycpL5To85foLnbdRfgOkWY+Rfoye5B
 Da/2T6FjMRsJuSDCRiohVwjrTvttGqX79pfZ2wEBAUy3OelpyyvsYzs8K g==;
X-CSE-ConnectionGUID: VVuY5x6/SGObJ20qk59brg==
X-CSE-MsgGUID: 6lXR6ShzQ2ekqP8QMJ3o1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5119331"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5119331"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 17:20:17 -0800
X-CSE-ConnectionGUID: QEWV+1lsTtqjYTUevTo0YA==
X-CSE-MsgGUID: rrk6vCx1T5+sAyDNUwhLrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13657376"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 17:20:17 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 17:20:16 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 17:20:16 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.31) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 17:20:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eozowhotdGPtmJp/XzgPqqwr97JhZs2w3zTjYMRapn1FFkzc4g0rMDZ9e/AcqCeKwjZkF0Kdm3ewKOycEQXZ5jVVinmZC9fK+dw0wzfMBa7e68VwpdV0QnaYb9jkB7gtylU8sTVzGTQJ5AsOQsU4+t03OvuyQz3XhFGNaqMHCq+tPCt8RRVV+qMCM5CT08VeKSWlOfsVfa56P03JkG+s+UQueZj84de1HKjJOK4CMviABSyO2kjyDRdyCy5A0mN2zJBJ/fsFpE9R00PyDGLIAhLza9WFAVcVsVDXoL/QK5NaFe1tsnNYa/2+QCHVUKTlGA+bTrNfq0E3F6S99JFVyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zePnMaVBixhy1cWVTlXfalH6mnVdP0IlWfnVDlJWdUQ=;
 b=RJ+AP6oihGf2f0KLuv58qkSHMpJG1nWv49293Zv1KsZI1Iz99V5pCKQJjLfQQea/dBatuTLimYaTnTKjD5pVQEh2FZO/u7SSbseS5zbo7QIn5d6BMOaTJpI+ZKSf50UAiLRrT3epefJ9gXDdnFU3+LxPqN/Ez+/VyKXvSY+fTmEfw3UnmTM0Qt3Zb/gGak6Hbad6Pts7kl2jMWjIgH4ReTXS9vYpPD8ONfd+VRhGC4yADfvU63uS72EBaIppG9TYfZr2a1ujJJVpGtqJ1U3sXxuTf71uquQ51n9PilwmaQ1+3j2C8RaIMMBgBIw617FZJfJg7zMzSCffF/nsCy1psg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by LV3PR11MB8529.namprd11.prod.outlook.com (2603:10b6:408:1b3::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 01:20:09 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 01:20:09 +0000
Date: Wed, 2 Dec 2026 17:20:07 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v5 29/36] drm/xe: Use IOVA-based DMA mapping for eligible
 tt BOs
Message-ID: <axDDx4Iro+7ZStct@gsse-cloud1.jf.intel.com>
References: <20261202233323.3743190-1-matthew.brost@intel.com>
 <20261202233323.3743190-30-matthew.brost@intel.com>
 <sashiko-outbox-246802@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-246802@kernel.org>
X-ClientProxiedBy: SJ0PR13CA0139.namprd13.prod.outlook.com
 (2603:10b6:a03:2c6::24) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|LV3PR11MB8529:EE_
X-MS-Office365-Filtering-Correlation-Id: e3e017cf-f069-4191-b484-08df50db922a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|261022105027099003|10067099003|56012099006|261026121527099003|261102123227099003|261022075727099003|261021121427099003|261026140227099003|261102130727099003|261028144727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: NeL5aYHoUNBZaqtq65pN3RlvXUiKATOLkcg5fUShXquQS/OL9NB1cailm1kISC0eKTqWwFvZhV7sgFVchzkYk3rkq/DHziH/M4AZ1/9wpj3dMT7F5BdSFIx9E4G+SrZIe5nzCApQN9YQdEfwF3yBH6C98x9uzZW0/gyuwoK4t7UWD3OGyujw1NVGe4W2j+YbU7+JqtDwqnxaF8j4WMXI+kFD6Ujv/pioj0EW+j6qwV93cZfFxURTTQvsMHWwwD+tqsYOfKpldYytzW0KMLFhu9FLCQnG9+MHxcUcz3vtXii2N+QLaeDhQ7erSjGrtZTSh8f7OvkruMU+HzdfomjUzbzXANAOCip06r22Dx9yqQ1Z0IFMjX7DQytK5+ZomD4oSLqENF5Rll0phBYe74KdTpr1EBTKBKH5rMLy9iJf/YKQNa0sLHy0iqXeu6ut2X9SyLNk1LshjVI1oTbrXmU3IUYhFkX9P22LdNemKarodF/0X8musD0API3sMaWkxNJ3/iyGhtSRsfVz6rlszSA0ksW2f79twI2YXcTy/tEyEgrFGZOqRjjvPcxHM2FGDALK/wkyJV1CV91FsfcAIyxMKcwtKw1/Z3GtdOHO9/B9X78=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261022075727099003)(261021121427099003)(261026140227099003)(261102130727099003)(261028144727099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?0g7xE6TycuqsVDWVB4N2Nlb8iFERwuPPAMDGOwJDbw+BMW1uyo++/Pn7Ug?=
 =?iso-8859-1?Q?Oine3HGcMSEg/cXwIy+gnyz0MYnl7jtBI4AhJNBS+7kfM5TQ0PpX6eTLhB?=
 =?iso-8859-1?Q?GNevsaexGIJZp70xQ7Zna+PUXHx9OT/ZudCtZRpY0RlX+curA5vxo1jjKZ?=
 =?iso-8859-1?Q?7c6zvYoAgXsrIQty+4E1Q6MG8vZZV+LcMujHaRiesJvrMzEk5NzlCFjXSk?=
 =?iso-8859-1?Q?tyNTu8qfDMVJ1oYSRMsLxRaPMeVZI42/oPzcHM91DFmpCL/ngFx/104+LD?=
 =?iso-8859-1?Q?afLOHmJulGU9Mg8vBnrueP0zALbNonaLsYhInfO4PH6sax3HQtOAoT3HL2?=
 =?iso-8859-1?Q?7zi2xWpvc1eDRuPWL7nFsv6XW0k25VVLWDayG7pGsuRNARVUQ0PigIDivh?=
 =?iso-8859-1?Q?XBNmw/HMpx6O7O1JqMGHPBjw6DET7U1w9KA08KOK6Z7YGwjrNwYoqcoy5R?=
 =?iso-8859-1?Q?/N5ApaO5cJgFcTsE7yAVZ1xcCqHc9jiBsMKq0PCcj5hOHtapdr+PLS7hhr?=
 =?iso-8859-1?Q?rHJ65YRlSq0j9EaPjwZ7X7QhALy06hpmxVxd1hor350PkUntK0O3M2WP60?=
 =?iso-8859-1?Q?knjb4UhtznCwSBwtwpNlE8Tg+QSVlwFU/knSeBpmmnXG8wc/huVRwT9XRb?=
 =?iso-8859-1?Q?5hL97d9xpNHJrOt9g9lvzoG4DJwgKoyQYZXggYp7jbn6W4FCFzB++xESwh?=
 =?iso-8859-1?Q?kHp+Nsu+TxMJ5+JCctj6Ld1NI7F583JHyxnjjyCCITA+asymVFeyNuSVTl?=
 =?iso-8859-1?Q?D4E8PlNWv+CZKcPorXwKvECTDWtGGBjiUCXm2LQ79mBqeSCbcNXVaAq5+n?=
 =?iso-8859-1?Q?29U8cW1Rwvf1yrY04oGZtFU++blldUv3VoxglbX7iAvxpoMwCfgi+f+jEl?=
 =?iso-8859-1?Q?Rn1w2fX6VX3lKqXKi2Pn2emJEksHlfK3s4yJ28KUJTyqVY2T5/dlb4T9hT?=
 =?iso-8859-1?Q?1zK0Gni5+MAYq5ZsXfzTPYKmxmPkYUCp3r/hoKkUt9lPonqb6BHRmvAFPw?=
 =?iso-8859-1?Q?66gvvT5priPI0S1eKh1r7V21M9vI4rw4k8Yhd5YQcemYfzyjKeexWWNpJF?=
 =?iso-8859-1?Q?SROHsEoUy34Qkx/KWiTd/ZfCIkGAAaCL6JLomlWnF1VCcIiYvUDTkRk6kG?=
 =?iso-8859-1?Q?fiTZEDn4ui3C9PaIT2ZID2dTO1RVmVCtFryBRFZSgSrsRjr/4PnKsZCinm?=
 =?iso-8859-1?Q?cS9UvxpGggBgtdbinpWSHCrw6OQXqB/WK5OC4lEleWVSh1wc3LoELrXyyU?=
 =?iso-8859-1?Q?rtJiXocYkLQ/gIAKqQFpumncP/8LclPOxdm0tcOyuhUvZVgsuy6SqKGJ5r?=
 =?iso-8859-1?Q?hEpPal1+8JdKlt9ZYsNX7ewyQnz3qNTzMSTiKLxnQSrJe82F6sNlTnEgs3?=
 =?iso-8859-1?Q?3xS089kdpKhDKUVx65gYrQ384H1+eQaA6AZYMCk7itGoigTVwNqwZH8H3c?=
 =?iso-8859-1?Q?cWFyVIwwZXYPY8iXPzXga7n/HZl+2wKFXKxeT1AUXdUtKqeekxVX+P5Q2S?=
 =?iso-8859-1?Q?B2648T40E/koleQ9bsNbjqVgdqsLvaA1NPacpF2d7F+Nwfiy0OZ/adBfkP?=
 =?iso-8859-1?Q?bRj0uZgER0yeWjA0UbsREzlekoGufCuhOzcAVWLGFFVQ4hW2IA0KQP3Bbv?=
 =?iso-8859-1?Q?in3KSm6cYgeWeYG+SBDN0Ulo3uC08ZJoZ6GsFGdg5CmNOBEyPid61X+TNt?=
 =?iso-8859-1?Q?66H+VyJa7E3QURp1Pv5WZJj9QOmXBF203xNiIv/y7sztN2FBzEkx73CaU1?=
 =?iso-8859-1?Q?2tAAHB//3V+O+0zAptDumwawJOx0u7Q/1FBSGV1ehYxaWz+Y7aRFkCiAS7?=
 =?iso-8859-1?Q?A7ZDhdWNvfauAzSAEvWMcejl5tzzyW0=3D?=
X-Exchange-RoutingPolicyChecked: RNiZmAAYH/eNvovD999RkvcqhENSKcqYfzN22SO3HXfb6KZJRLDclfCeBdax6Yf6aiSYQPJePHUeK6Ay8dNaEg3pfA5Uby06HPq4lxGgScf2/qipn9Q4mPShOOdZPJZ+gp1C/MRBSooKR6Tc2LdrU7rW/U/fPkZ0E6HwbNhHFhYaT87FCfVKp6e1N9GyQ79I16Y4aC8PTVFzrauGDy8C0bhSgLjmMpM1P79SaTYwsBKkMPtU3PS9KnpvRB5PAQXoOUTFqaE6RRlCQI41aAXhFDWYQjutS3U7KkJMvoC8RwjwYxc8Ofc2di38lQRm9OyphjM+xHa4mm3FLbcSyXhA6A==
X-MS-Exchange-CrossTenant-Network-Message-Id: e3e017cf-f069-4191-b484-08df50db922a
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 01:20:09.1814 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: synLMFiKr1ex0qcU30wz/7PsRoPAA9xUKUpEGvSj85J/uJLdjmKV02Bxb/xM3rYXCiTm8g54x/7rhUWyGUbDLg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8529
X-OriginatorOrg: intel.com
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 12:06:56AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] drm/xe: xe_tt_map() returns -ENODEV during unplug VRAM eviction
> - [High] drm/xe: IOVA mapping can escape xe_bo_pci_dev_remove_all() on
>   unplug
> --
> 
> commit a2fdff5ea39545a2086c69c17159fb3fb9d84d16
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/xe: Use IOVA-based DMA mapping for eligible tt BOs
> 
> This commit adds support for DMA-mapping eligible ttm_tt objects with the
> IOVA-based DMA API as a contiguous alternative to scatter-gather lists, and
> switches TT resource cursor users to xe_res_first_tt().
> 
> > diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> > index 878a1b0e7dac3..e2a725c790d8b 100644
> > --- a/drivers/gpu/drm/xe/xe_bo.c
> > +++ b/drivers/gpu/drm/xe/xe_bo.c
> 
> [ ... ]
> 
> > @@ -543,28 +616,207 @@ static void xe_tt_unmap_sg(struct xe_device *xe, struct ttm_tt *tt)
> 
> [ ... ]
> 
> > +/*
> > + * xe_tt_map - DMA map a tt, using IOVA when available and sg otherwise.
> > + */
> > +static int xe_tt_map(struct xe_device *xe, struct ttm_tt *tt)
> > +{
> > +	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
> > +
> > +	/*
> > +	 * Once the device is unplugged, xe_bo_pci_dev_remove_all() has dropped
> > +	 * (or is about to drop, under each bo's lock) all DMA mappings. Don't
> > +	 * create new ones, e.g. when an exported dma-buf moved out to system
> > +	 * is migrated back to TT by begin_cpu_access(): such a mapping would
> > +	 * outlive the device's IOMMU group and crash on unmap.
> > +	 */
> > +	if (drm_dev_is_unplugged(&xe->drm))
> > +		return -ENODEV;
> 
> [Severity: High]
> Does rejecting xe_tt_map() when drm_dev_is_unplugged() is true break VRAM
> eviction of exported dma-buf BOs during device removal?
> 
> In xe_device_remove(), drm_dev_unplug() runs before
> xe_bo_pci_dev_remove_all().  When xe_bo_pci_dev_remove_all() evicts an
> exported dma-buf BO (tbo->base.dma_buf != NULL) from VRAM, xe_evict_flags()
> skips purge_placement and routes the BO to XE_PL_TT so its contents can be
> copied to system memory.  That hop calls xe_bo_move() -> xe_tt_map(), which
> now fails with -ENODEV, aborting ttm_resource_manager_evict_all(),
> triggering drm_WARN_ON() in xe_bo_pci_dev_remove_all(), and leaving the BO
> and any remaining BOs on that VRAM manager's LRU unevicted.
> 

Valid, flagged in earlier patch and will also fix this here.

> [ ... ]
> 
> > @@ -2603,6 +2892,8 @@ int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
> >  					  DMA_BIDIRECTIONAL);
> >  			ttm_bo->sg = NULL;
> >  			xe_tt->sg = NULL;
> > +		} else if (xe_tt->use_iova) {
> > +			xe_tt_unmap_iova(ttm_to_xe_device(ttm_bo->bdev), tt);
> >  		} else if (xe_tt->sg) {
> >  			xe_tt_unmap_sg(ttm_to_xe_device(ttm_bo->bdev),
> >  				       &xe_tt->ttm);
> 
> [Severity: High]

This looks pre-existing and I'm not going to attempt to fix this one in
this series.

Matt

> Can an IOVA-mapped user BO in XE_PL_TT escape xe_bo_pci_dev_remove_all()
> if it is unpinned concurrently with device removal?
> 
> An exported user BO created without a VM has neither XE_BO_FLAG_GGTT nor
> XE_BO_FLAG_PINNED, so xe_tt->iova_eligible is true.  If a dma-buf importer
> pins and later unpins that BO while xe_bo_pci_dev_remove_all() is running:
> 
> CPU0                                  CPU1
> xe_bo_pci_dev_remove_all()
>   ttm_resource_manager_evict_all(TT)
>     (skips pinned BO on unevictable)
>                                       xe_dma_buf_unpin()
>                                         xe_bo_unpin_external()
>                                           xe_bo_account_unpin()
>                                             list_del_init(&bo->pinned_link)
>                                           ttm_bo_unpin()
>                                             (moves BO back to TT LRU)
>   xe_bo_pci_dev_remove_pinned()
>     (misses BO, no longer on
>      pinned.late.external)
> 
> The same miss happens without a race if the user BO was already pinned for
> display scanout via __xe_pin_fb_vma() before xe_dma_buf_pin() ->
> xe_bo_pin_external() ran, because first_pin is false and bo->pinned_link is
> never added to xe->pinned.late.external.
> 
> In either case, xe_tt->use_iova survives PCI device removal, and when the
> BO is later destroyed after the device's IOMMU domain has been torn down,
> xe_ttm_tt_unpopulate() -> xe_tt_unmap_iova() -> dma_iova_destroy() hits a
> NULL pointer dereference (and trips the xe_assert() in
> xe_ttm_tt_destroy()).
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261202233323.3743190-1-matthew.brost@intel.com?part=29
