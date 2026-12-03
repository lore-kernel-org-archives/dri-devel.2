Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68403606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LR4PO/QR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C71A01126F4;
	Thu,  3 Dec 2026 01:15:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 083B81126F4;
 Thu,  3 Dec 2026 01:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796260527; x=1827796527;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=fSVsjZAY6Pbs6sQIY0vZfMKhiXl8CnboJxtKyKgvbXY=;
 b=LR4PO/QRLxiuQsUiIEMCR0P2lXtr5ttX9bjSDS9f+GpM4lkZNkKpXlLY
 M/599NVzoQzBU9N0SbgD1A727yAJreUwiMetScBLVNmRNTHbMjurj/qXa
 tJ4oPrayg/K9fmpYqtRNZ8rmqGR/jvTtP3+ZNaq+6y5oQBsLUCDOHfYGW
 a5JnPQHdYGhI1qZ14vcEAANEpmPYoHaTpZQLrFe1AionpuAnurRCTRx/Q
 V0yqx1o3O8vzxxPUAVdteuuaVijkWMeHaam+GzAgOHwh1EKY+wbkKu9MT
 KN2CdDGyOq5k8/91KicIBPrOtxC/oA3l9qbWMYOkcjEWKnNaJuJzcSWRV A==;
X-CSE-ConnectionGUID: gVDdN7PfTDquKLQOPF8X9Q==
X-CSE-MsgGUID: uInikh2HQOOPYrkX4O7ulg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5142901"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5142901"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 17:15:26 -0800
X-CSE-ConnectionGUID: zLjGU6knRgmuWFVGyrM7Kw==
X-CSE-MsgGUID: rDACmqKkRjK2kRSenxPDvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13919358"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 17:15:27 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 17:15:25 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 17:15:25 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.16) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 17:15:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LDqSgkwOY0bJOIGchNRLEf9JqGLGH7iFa2CHq8TGuNTBKSpBvWW71ByucxO0Se3+pIj2XjRWc1frYg7w+Vxfab+k0E48n2pHCPPtafLH9zGIl+tn7IbnXjJNgCXKL8+f+MAQxHfWjJrkcqoG6jRYmcaSHlKcDmHIEmA55B+nb2qP1c2YVvICI00uG8mfqlXJ+ObPDgJbBS4EtVR1G5DRKKFr1wAUSOd+ntVYuHNJrxs82MUkq0jkbPrdr9jB1zozqrkF9QoNSeoq04rXauBYrqT11byHWMZEl6MtjxSVC9I24/g5rhuvzLZRuM8Dc1//gQzRWQ12+ueiylzOOqRGfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vswhrIuNS+CaLwFy3iuGbNEaUzdVZZVWJdjnCFPMxdI=;
 b=B5DCKZCfV6PYYrEzVCN3dnwImFsrslQKqdhoDk7rN4rCEFzubLSpXLMJbJVpDsfeu2t+WZ6s9MzIZAYbsMsg1KJlZEKt1fwAJSq0jlDwPe0RwqOoEe/tvbQ4Ou/xQbImpqAsmQ3eZhDlkO3gOfBR6Q+b8LLX295ifXog+MSod9vTxall5RENUA8tmylZ/1fIvF2P5JxZjPJOvfQqIDPYZx0j200IsI267u1+tgN3GHQ/IlFOyvxOHdMn5awO9pb9cnHgjA/M3Sw4AIlDlL500DYqAYgXPL75lHh4bPBoSWVYN6XJI1kaL/DTEXqHXpT/eS0OamDbBQDhfYZdb2W6pA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by LV3PR11MB8529.namprd11.prod.outlook.com (2603:10b6:408:1b3::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 01:15:17 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 01:15:17 +0000
Date: Wed, 2 Dec 2026 17:15:15 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v5 33/36] drm/xe: Finalize defrag-IOVA moves with
 post-copy job
Message-ID: <axDCo2tGORvaMssy@gsse-cloud1.jf.intel.com>
References: <20261202233323.3743190-1-matthew.brost@intel.com>
 <20261202233323.3743190-34-matthew.brost@intel.com>
 <sashiko-outbox-246822@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-246822@kernel.org>
X-ClientProxiedBy: SJ0PR03CA0052.namprd03.prod.outlook.com
 (2603:10b6:a03:33e::27) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|LV3PR11MB8529:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e6b77ec-50c7-4ee6-cfc9-08df50dae468
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|261022105027099003|10067099003|56012099006|261026121527099003|261102123227099003|261022075727099003|261021121427099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 2McjH27a7XfyptatTuU6Yp2XkfQPaA4lXgiWacEkDWLfE6Ey9+8J9Nqo9sYUgkV/d1ZUn0fjLXzJ2jwo6ocj59qOTjPLiohXQU2FLM713KUq37zHxyVLBQadENI2QEpTeAjL7N/9tNtL5UASf/Nz71xtk8l7l3Z/LhKMe9oxnx/fwk2UYY3fFCqnH6JY4TmFv+dAX2MVOvSX6MjeHfH+jyr+oIXqTAPGPHnJN9ffBcePZIkA/pUHIhqUKtPATAvmxADVzyr9JMxmh52Z87AWSoprETe6+nvKHBQJuT+zogK9RWVZDsOdb/QmhxnosUZzMYZIn0F77SzdbgTsBS4XTwG//MV+qRiPsN5I+26moGlwF+yvRAYbcq7kIrqcIvcbJJkp7b+UiY0asWi3pdm2MjJp/rZuInhd3FgFTkksSESnpYT5jIbOZF0G1bzznYsGeADhM4mAi7OFKfihG218u6o0mCaVMb2k56EONCxQxpTjyJC/1IvgPPUlyspEraSQ39SofflNAPAWFl7pbWYQ2f4V1PHXOkicd6lOnqRoVz7o5T6bYRVGcMFWcL5CuTI3xI/8d8VXYSj26/LSfC7nfdAsYIx++x1rAZSPiXGiBmQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261022075727099003)(261021121427099003)(261026140227099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?DIEhr8zTA7nDemF1dPo5RTuS5OaOhVBtshv5IaGYHFN7SMLOtzmKOUCMPf?=
 =?iso-8859-1?Q?WnG5XhYA3lT2sbok3SLknpsl7iJCIsNPZ6/bK1ObHBXA7P7fHDT3GX9Arz?=
 =?iso-8859-1?Q?mgmzkY3rFrGSCxaBi63mT2o8JQBPRuOwGTiY2KrPym3xxjNKXYnZ9f3ac+?=
 =?iso-8859-1?Q?18Xrdp4sxQmzG8eS+aGWi91u/eYdRe/8apNhnFC0VY2R4WIlRXKqZyIP7T?=
 =?iso-8859-1?Q?EspTrWqCiR1xp31OMjU0juaxnJ9cSGLOjonNvE50s3EhObrTSdpzMkCVQv?=
 =?iso-8859-1?Q?EI8XANF+44VmphhZolht3NfnAqHEWDEvM0rk8U3egixDVn2mpLwcNMfgrS?=
 =?iso-8859-1?Q?LpMSh90haZ5zT5BQkgo0BJHeEDW5wZoHpOONuiGHb2xmCmF4Mu5tkDGWgI?=
 =?iso-8859-1?Q?GByCqY6IxNdCr1GmPUxPClNE6aKZjKYBji+7MqDK1vTEl+EDndAOJpxRoZ?=
 =?iso-8859-1?Q?grejxDOTxqjOgJ+38Ww11a+6OxdhURA+E8TWB1eK1FvHm3fvDWgKqbHsCE?=
 =?iso-8859-1?Q?aXrns0CWyxaQ1oeLqsNTj4uVPoOgoBqIGv+EKOSMVMzNJgXM18OZkqrqDj?=
 =?iso-8859-1?Q?9a7IZmr4fc0GeaQwg4dRCDIwbEWyRPv3dNc1lCM7iXqL1XjKL1Lg+nQqrA?=
 =?iso-8859-1?Q?8Q7AoGSpL5aI3gF4asKZ411sX0eGp4ztvKwKG9J0ejjWbehq0ttJ+BT4AZ?=
 =?iso-8859-1?Q?rANXyQUmu23cE0ZoeDaLcs4P9S3vuK/0Zd5E6CtMsDwi6tUvNXyWRqDGtk?=
 =?iso-8859-1?Q?J8a9MTWysONXsxbpVSdW6QW5w7U+ePAhkeefcyeB5Vikf/HBLsp9cEZWul?=
 =?iso-8859-1?Q?bSsGGyaU1ZIuQg2ys2xeuiatz5BcWUHk/+dBGWTxM7Rx/nKdsGH0MxdFoo?=
 =?iso-8859-1?Q?oW1GZ4C1nIa2aE81/ziUFoetFlNTVxk7jTSjo0Gfi1E+aeAoZ2k7yVx9nU?=
 =?iso-8859-1?Q?/rr/BF68ZbU4aYZl6cGzLeWoHunOjxyqy1IibUJCkxGrJv7XfQWvf/6Ccl?=
 =?iso-8859-1?Q?M96RZz1E1aiBuOpl5eLzLfjQY6hKUW3pDqQRczmAWGuOv/5AfonjNZvfRe?=
 =?iso-8859-1?Q?cjSEM9J/ZHExcduxiydR8TNk8xishe7A59WEApArItVLG7wOyeul7j0jPJ?=
 =?iso-8859-1?Q?P/umCCF7pDlBV6k0Q+xN8HpJcqG5CZNdrY2EuJTPLFcmboyNxWeHmfBeV1?=
 =?iso-8859-1?Q?3zgDoOA1fD8BamHWX1GSHjbx5KcR1iJki+bBFExP8DX6W0XtCo+o+r22Pm?=
 =?iso-8859-1?Q?5/CStqQIz6TLBE2adSJqdfd24SWs9t+eA1rlBLpPAvK8YVNafoyisWlsNj?=
 =?iso-8859-1?Q?otOpZAGS2Zx5nZoTPTkAoYTNL8QgAs9pbe45+blHgPSYEhGhjWpMcxnQXy?=
 =?iso-8859-1?Q?2F4EuFd432P0z06YqNepEV7Q/VMrTefyOgVP81WDEBabRb7mg8z83N2Qyg?=
 =?iso-8859-1?Q?etilfKBNUuCZzCBmeJzxqeIzHnFiOPionbzzz8xilEPciUuhaKXEzm0PHn?=
 =?iso-8859-1?Q?2Vhj0aB+zBE9rkCC+cTYf5+qtH9w7/j+ApkRS+4GaHNcbAUxnv45ZkgtkF?=
 =?iso-8859-1?Q?cGTE7K17/pb+M+j4i8eoILOXJT/w9uu+AOMhWUIpjFM2xGd1End954yMaa?=
 =?iso-8859-1?Q?zWAnDcbZbNe7xfikkvexRO/usrutZ5rIT3NqrWEYqiwvdQ4DG1+O1aAJQs?=
 =?iso-8859-1?Q?S0MZNCvtyV1wTo2n/gF5mWw9ppVhWYrJZWPWoal8qse066m3M/4h4RN+BR?=
 =?iso-8859-1?Q?HxwbdWLSKAGzZEtm8j/avkMBnOYZchByTCLPYoLr1raZEf/U6UmoToWgeI?=
 =?iso-8859-1?Q?dgICNOZeoq9kARZPSSAZN2IOKNs5Cz4=3D?=
X-Exchange-RoutingPolicyChecked: DUmaNFjlt/rqaMPEywf7WALZHj8ITXC3IOWPzdWDjIehb8iScrJYfaNkWexqIqsglxu6cKIofkvSn3rxX4oKrMgPbOxwNFgFbflDXzBBjGp3cCxDOUuJH/nwqyTy8JKsPnVX1CsUDcIvrT9S/Zi2YXki6ErnTf7pv/nMjUYccCtml0innR4snIeuv8bohevZKkGZrj+fiLwUPcaq98zfUzoylTeVXSeleXyCTa4MQzlbpZRxOQ2M60O2YHu3bILMz6txQAzd8EAAWRZeK/yu5oTDMp+6Y+mBRVbVhE9FwimdmhO89uZfiUumelS60EcxT8yH6OEgZXl7qU0ma8fhkg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e6b77ec-50c7-4ee6-cfc9-08df50dae468
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 01:15:17.6918 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AMyacmuEd16Cq7tGq8dQ2p14wqxzEX3hzfb4b6l96C4Lx1alMgZQeU/iqhbv+d7ebtZVNiM1ES2FeY9s7AEG6w==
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

On Thu, Dec 03, 2026 at 12:18:43AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/xe: page range mismatch in xe_bo_defrag_iova_copy() with
>   CCS extra_pages

Valid and will be fixed in eariler patch.

Matt

> --
> 
> commit d43bc6ca2ee8e9ea06f7417aee36a16ea7bf5ca3
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/xe: Finalize defrag-IOVA moves with post-copy job
> 
> This commit wires up IOVA defragmentation moves using a packed temporary
> copy mapping and a post-copy dependency job to transfer the IOVA
> reservation and relink changed pages.
> 
> > diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> > index 9f216a7d115ea..65ab974c56acc 100644
> > --- a/drivers/gpu/drm/xe/xe_bo.c
> > +++ b/drivers/gpu/drm/xe/xe_bo.c
> [ ... ]
> > @@ -1191,6 +1308,157 @@ static void xe_tt_iova_transfer(struct xe_device *xe,
> >  	old_tt->use_iova = false;
> >  }
> >  
> > +/*
> > + * xe_bo_defrag_iova_copy - Run an IOVA defrag move with a packed copy mapping.
> > + *
> > + * Only the changed (non-borrowed) pages of @new_tt are DMA mapped, packed
> > + * contiguously into the front of its reservation, the GPU copy blits them from
> > + * the old tt at natural offsets, and a post-copy finalize job adopts the old
> > + * tt's full reservation and relinks the changed runs. Returns the finalize
> > + * job's finished fence (the fence the move waits on), or an ERR_PTR on failure
> > + * with all partial state unwound.
> > + */
> > +static struct dma_fence *
> > +xe_bo_defrag_iova_copy(struct xe_device *xe, struct xe_migrate *migrate,
> > +		       struct xe_bo *bo, struct ttm_resource *old_mem,
> > +		       struct ttm_resource *new_mem, struct ttm_tt *old_tt,
> > +		       bool handle_system_ccs)
> > +{
> > +	struct ttm_tt *new_tt = bo->ttm.ttm;
> > +	struct xe_ttm_tt *new_xe_tt = container_of(new_tt, struct xe_ttm_tt, ttm);
> > +	struct xe_ttm_tt *old_xe_tt = container_of(old_tt, struct xe_ttm_tt, ttm);
> > +	struct drm_sched_entity *entity =
> > +		xe_dep_scheduler_entity(xe->mem.defrag.iova_sched);
> > +	struct xe_iova_defrag_job *job;
> > +	struct dma_fence *copy_fence;
> > +	struct dma_fence *fence;
> > +	struct xe_tt_iova_copy copy;
> > +	int err;
> > +
> > +	xe_assert(xe, new_xe_tt->iova_eligible && !new_xe_tt->use_iova);
> > +	xe_assert(xe, old_xe_tt->use_iova && old_xe_tt->iova_linked);
> > +
> > +	err = xe_tt_iova_copy_init(new_tt, old_tt, &copy);
> > +	if (err)
> > +		return ERR_PTR(err);
> > +
> > +	/*
> > +	 * TTM fails a defrag move that (re)allocates no chunk, so at least one
> > +	 * page always differs from the old tt.
> > +	 */
> > +	if (XE_WARN_ON(!copy.nr_changed)) {
> > +		err = -EINVAL;
> > +		goto err_copy;
> > +	}
> > +
> > +	err = xe_tt_map_iova_copy(xe, new_tt, &copy);
> > +	if (err)
> > +		goto err_copy;
> > +
> > +	copy_fence = xe_migrate_copy_defrag_iova(migrate, bo, old_mem, new_mem,
> > +						 old_tt, copy.nr_changed,
> > +						 handle_system_ccs);
> 
> [Severity: Medium]
> Can xe_bo_defrag_iova_copy() hit XE_WARN_ON(!fence) in __xe_migrate_copy()
> when a defrag slice only upgrades Flat-CCS extra_pages?
> 
> On integrated platforms with Flat-CCS, xe_ttm_tt_create() appends CCS
> extra_pages to tt->num_pages, and ttm_pool_alloc() upgrades and tracks
> TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED across the full tt->num_pages array.
> When a defrag pass borrows all data pages in [0, xe_bo_size(bo)) from
> old_tt and only reallocates a chunk in those trailing extra_pages (for
> example, on the final defrag slice of a >= 1 GB compressible BO where
> extra_pages >= 512), xe_tt_iova_copy_init() walks new_tt->num_pages and
> sets copy.nr_changed > 0.
> 
> However, xe_migrate_copy_defrag_iova() -> __xe_migrate_copy() only
> iterates over size = xe_bo_size(src_bo).  Because all pages in that range
> were borrowed, xe_migrate_leading_borrowed_pages() skips the entire
> buffer without emitting a job, hitting XE_WARN_ON(!fence) and returning
> -EINVAL.  TTM then restores old_tt with
> TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED still set, leaving the BO at the head
> of xe->mem.defrag.list to warn and abort the defrag worker on every retry.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261202233323.3743190-1-matthew.brost@intel.com?part=33
