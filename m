Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37684606A325
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 04:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ivWbaFCj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9ED0B10E776;
	Thu, 10 Dec 2026 04:15:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9E2A10E776;
 Thu, 10 Dec 2026 04:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796876128; x=1828412128;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=OxRgvX14OQdzDy1AUrOd+oyMeM/rSoQzr0AtC5hZxIY=;
 b=ivWbaFCj6A8tH3jOwQMNZCODxJbsqrijVF6kLojQ47AAX4SPTuen5r8s
 kRpwSMdbfUt9oHZVwc+mxQxBL73D5O3l4EdCR2Ext2Ud72FqTG2sjOVH9
 BmL5sLx6y18NDPyWHzn9Zl6OmdHm3tCa+/ECJsRwur/pNj1KWaXSxl0aW
 q3YQTpvPqAmi21RV/4T9NYtjbXSbykAG8u/fsOq1IIkkHu6TmApJngjOD
 j8yb9YlyCY9rFu3oydZ+6+htA7H64DnhDbqhf61qEspmy64iTbv8NSiXc
 hHCLqVQEQXHq8fqavqjv5OCW2ixFVtENSyDGM/zt13rxXSR3JQi77haZM Q==;
X-CSE-ConnectionGUID: rWs7tZ2CSkSkQmuXsP+esw==
X-CSE-MsgGUID: 4aKRZKbARDqtSiUAi8dBLw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5770287"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5770287"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 20:15:27 -0800
X-CSE-ConnectionGUID: ioy/VULgQqq5JqSMFW1HCA==
X-CSE-MsgGUID: kUqm+wapTVqBeGIvmJuWbQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17428851"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 20:15:27 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 20:15:26 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 20:15:26 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.4) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 20:15:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d0U8Zcima36xe+CBx3av+kHgkUExqX+KeC0n0EBomsD+gN/JACzvf560/BeAVDQOVfrBOUqHScvAUxGk48/VBlKbBH4VL4yKJFc60bKhj7JPRu7jQYKL9rq6Tif+wXzXvVry7ujldJazkPwJ06c5b8dhjlsvSLuxyW5oMLtf87O+fPJNHPOxQ6P/IhGdn2DkgrpoFhsrL278+CtEt/OcFXq4wJr6BoQ76Z9i5sInugvAoafy8wP7fn+babMCvzJxeJ/tzRcehk0zMTz0nnaRfTLJP1Ff2toOb35A3dLYnEzlBuD6bblrx1lPuwDTuATzJpWi/IBfvlhKYu7fbw6K/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OxRgvX14OQdzDy1AUrOd+oyMeM/rSoQzr0AtC5hZxIY=;
 b=wB31zPPLmb2mTRXzN8rvpV1Dy6jpT56QSDLHF0JQH9uikJbsKxnp/ihJHrP0EMvl2kQnhOJtoFG8H8Gro1M6LeqEjXkcOspqTvdUefscLHAdWlNilHIKBk6enhda90u4aDofEqq9zGxm+e36yu5H9wFjvgdR9X242Ebk4KHFyaaCxoV8UodoMUNLMalzxdDuHB6webEp9FgG8s40BTHj2BsVu3xeuv/CFzUptO2M6vgmhq69D4WAGbSPJu3xvPDJMoOuReRPJU/6D8H2F6d0lBBsYST3vZowSxKW/sc91qfFH/ytevQk2OWOsMFoCJb6lr6FYbhZMmreif2Zn5ihcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by DS4PPF2D9C959A2.namprd11.prod.outlook.com (2603:10b6:f:fc02::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Thu, 10 Dec
 2026 04:15:12 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 04:15:11 +0000
Date: Wed, 9 Dec 2026 20:15:09 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <hanindhito@bagus.my.id>
CC: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH 1/2] drm/xe: Limit the sg segment size of dma-buf
 mappings of TT BOs
Message-ID: <axonTU2xuyd+3fW/@gsse-cloud1.jf.intel.com>
References: <20261208-xe-dmabuf-segsize-v1-0-e2c3d54001b5@bagus.my.id>
 <20261208-xe-dmabuf-segsize-v1-1-e2c3d54001b5@bagus.my.id>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-xe-dmabuf-segsize-v1-1-e2c3d54001b5@bagus.my.id>
X-ClientProxiedBy: MW4PR04CA0078.namprd04.prod.outlook.com
 (2603:10b6:303:6b::23) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|DS4PPF2D9C959A2:EE_
X-MS-Office365-Filtering-Correlation-Id: 993eb5e9-43d7-4cbd-dbc9-08df56742f18
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10067099003|261022075727099003|56012099006|261021123027099003|261102130727099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003|261028144727099003|261022105027099003|22082099003|18002099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: zlu9WA3Ks+ZHE7+pucZqGqOEXaaTCNJNsBFqf5wOJDjcIMPnUkU8Fp3fre7F7uQPigi5HjKJkFhH8N9OKAFl/KgA+3vDKNK2u/40x/azGd1IX7tMnrE9mk/vPLpZtGvo71P5afF87Fl0VfwcedYRbJaQJoXfPU/2I5nPXdu2wwhgKrh9bNrTsQfnMJxNPQEvExhKZIDGd3C/8tys74CyJymvRy7xp8Fo+HO3teIBiHf/YuqGqg/PMw8cjLm199k/nPw2m/KgEno2KQCV4nz6Izt4ksydcd0ZvAeyE9Jt5ccQDq9icRDhu5no2wylz4WoVXj4XOw1xp7dPyCfQPyXz2yKkrGxw2Ze4IXTMrhs9vMtU0PUWV8PeQNBq7yfmVRxt72eGCkXNutiKjwLfDp4f5cdPhJJdlgZKOStwMXi5ez9c5q6uIMzOoVmiLAUn2M9273JOArzsiQkTSj49VMndW0bX3Pu6Q5aTVE5SrARG/t6fFnGKAFnXO754Bu81VOH15mLZTlGYyGxgaWmMCnnduVTv9udxUkFxRoRHex/dJa8LDyo3fUj8kzjCDAKxhxVl7U+/H4gBSMC+qfeVKanU/FZG+v/xW7CC8FQ8lKlnVD4WuBBr5DMBl/NJR1FtZ+n
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(261022075727099003)(56012099006)(261021123027099003)(261102130727099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003)(261028144727099003)(261022105027099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ya69+OmntK00CUL1Eq6uMW4sgfPnD5YCTHHAZ3i/prdXV2hwm16+Jh/rZ/dd?=
 =?us-ascii?Q?1QC4Sy8MdYZQQP+WYg75IFDjBtcceY24JFWLKIlKxzpEVzWYoHvz0G+Xqxw7?=
 =?us-ascii?Q?IQE4oe6h+xPcAJpgAexTgR+TNYZNxSc0PFr0ee6+ir3HiJdQiZML1XD4i/n/?=
 =?us-ascii?Q?m+V8x13mnoHXXTXoSAGVWkOTiNo6c0wrhQ1AkojuQE/2+5wGzzkpHbn5yrGR?=
 =?us-ascii?Q?ohsIoB502Y/W0VkyRCVSNesRd5XPHD9QK5/0i7ACXbIhZOlI9BttXPXtQ8UI?=
 =?us-ascii?Q?uy97Tdxf9LCUiYAUUgXI0QAKkO7Oh/qVsVBUXtXRGiHeAqbchcrzoViPZS95?=
 =?us-ascii?Q?kvR79q8vHLJ07mQyHTAgHeI/UBJhrjTpfzvQYPo415cVd5YP/hLbVarU7Bbw?=
 =?us-ascii?Q?nIi2EBO2EttlwVyngE/kH7EdVY4ViwtHe7Z0zCNs3AfUhzEOp5PrI/kVB3Ir?=
 =?us-ascii?Q?egV2jTSwZsnGfVcaRXsj93IKxBKjr0e83tdpxB6hEwVe3phXuar5RAR21mpN?=
 =?us-ascii?Q?IkF/HJajEeEkDzJusSQcSvMIncKPFD0McbmYLX9RzfNeDB6YcB/fVom2NO63?=
 =?us-ascii?Q?2zNJwOnPf+IVBSnB64EsDaFayxNcyiWwmL4KEmXPrjW3VSUh1fFdIZRQmEBh?=
 =?us-ascii?Q?KUqfuIrx9FpplPzTHPG/S7dUt5j2yI2LtewXkJMJaw4qT2wHyi8yebWCI/fo?=
 =?us-ascii?Q?K8UWAgjv3EUPpl7ejllgZBJenojIOvTKOzDESA0qSqGmSU5CEsDFdzpFKUed?=
 =?us-ascii?Q?oZxpIsp/bePC8Cnp/+0SJKBvMLCCB94hV46oj9tk2MJEEU6h42uXUt7T6K0P?=
 =?us-ascii?Q?FjYkh6Kq2aeQjATfwWPqebUXUgnhmRqk5UI5/vAV+3fOiKGtUhA4RCgIo0xY?=
 =?us-ascii?Q?3tz3Sf9HhN5zKeg44Ghveu0yiY9E6QCiDIvLnD1stCeRxVeIzAadwcmO7ffY?=
 =?us-ascii?Q?IYj04/K6FJoPR2FCJtX5/s50ZmUPMndqVfKD8w2+68DLTcWznh4ghL6M94Mw?=
 =?us-ascii?Q?Lqy5IGh2QxPWosika/lCKxPDqPfWIxeOyqB04cT8/d4F558+K2k6Ru6wSEco?=
 =?us-ascii?Q?sQDfxMks/ndVVsIGsxOygzGwvy+ugCz8hTURPYM4yp+PCkxqBwhL4SzcxKKC?=
 =?us-ascii?Q?au7wEqJJoKwQ8wV29ZqGjjQ3dM6UNeXTq4bF3OCchAoTAr8GhbwakLN6jEqN?=
 =?us-ascii?Q?DyR/e/mbXruN0ZACJ7Zeu6r+dxQ6njCBBVfd+fiBFWA8PrvE8NrGL7oxJjCS?=
 =?us-ascii?Q?hvcYtQed0K1d6uwTObnQ0xrQEs+rbXBqiiBCn3KyhD8rP54kTuFCSiXf8epk?=
 =?us-ascii?Q?jnEXWs3ihEm7k5FyCZrFrPUQj4sVtzEP4vUhAhw2mZ/bCdRS6xnHC3AJkG99?=
 =?us-ascii?Q?//RKPpzuFX6GooqlncQvY3098DNSTd7OKe3K+EuRDGREA5QRsa9KTPaS2ZRt?=
 =?us-ascii?Q?PtCPZBeE/4ateyprA56A0CUX+NoEB+ihgyhaCZlcDU6G9ErZMEuHgEIJp1jL?=
 =?us-ascii?Q?eRan3qLB10DmZhNzlOMxT40NWI/JnXf54Nx8/g3EkWxFdWGOLyFyadCVUmNb?=
 =?us-ascii?Q?SqN389uHnUzQCJb+oQjrJWf7qq3HL1B6cYSb+tgtg28VNzgsN4O8QywehAHO?=
 =?us-ascii?Q?baFFHj2G+enFKpywPaz/0jHChb5JYAz7GeYBYJY+hr0YZKRReMYqzctRCYJd?=
 =?us-ascii?Q?/zVjeBhLt0oia+7UguE77bz2BP6D55QJQvtzTtfOJBDzjz1S7LE6keLD50dU?=
 =?us-ascii?Q?whGk8ffhRNqBy0HuqaRw1UvgjwmIwFc=3D?=
X-Exchange-RoutingPolicyChecked: PtEUSVzfh+8fT/ErQWHBiR8dVkJXc8Gh6u3gNJlSjZyOO+EzObIXGtA+XRuWi1X9Vev97SG8Yw8nWHEtLeq3Ho0tzVNB0URF8l2JXyK5Ak5P1LyL4RpsU5VA19ndkBFXdX3g3ic/5p5qcfhFH6xpaiUOMNeemr8+MhS8kkOcFbznpDqz6l/olE1WMnaC6uWG3yWMZBMZ+eiVGjRd7Td5azuZqnyQgjBrD9CvuqFnXQvIa7ehAjn3olozEzyL5dFw8pmLfh9u62PVy8Zn7KsnqexOUAZh3ZYgG+E97+fwYyY4nWsgKum83sDXb4tsb3KYYd/SsYHiDYzXgZMdAWdDaQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 993eb5e9-43d7-4cbd-dbc9-08df56742f18
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:15:11.7768 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zM4zuCFa8ze9CAcHXtjZVFjovRNrJYDe31W6Vwt7stPYYQgVCvCjRr315JV+2tYuvC61kRzLDS/cdgpsjgXRkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF2D9C959A2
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 07:55:24PM +0000, Bagus Hanindhito via B4 Relay wrote:
> From: Bagus Hanindhito <hanindhito@bagus.my.id>
> 
> xe_dma_buf_map() builds the sg table of a BO in XE_PL_TT with
> drm_prime_pages_to_sg(), which merges physically contiguous pages into
> segments of up to UINT_MAX & PAGE_MASK bytes. When the importer is
> behind an IOMMU, iommu_dma_map_sg() pads segments so that none of them
> crosses the importer's DMA segment boundary (4 GiB for PCI devices) and
> adds the padding to the length of the previous segment. With segments
> larger than 2 GiB this overflows the 32-bit sg->length.
> 
> Without commit 1c8f6308e557 ("iommu/dma: Catch scatterlist length
> overflows") the length wraps, iommu_map_sg() maps less than the
> allocated IOVA range and the error path frees the IOVA range without
> unmapping it. Every retry of the mapping then logs
> "DMAR: ERROR: DMA PTE for vPFN 0x... already set" once per page. With
> that commit the mapping fails with -EINVAL. Either way a second GPU
> cannot import the BO.
> 
> This is the overflow that xe_sg_segment_size() already avoids for the
> sg tables of xe's own TT mappings. Build the dma-buf sg table with
> sg_alloc_table_from_pages_segment() and the segment size limit of the
> importing device.
> 
> Seen with two Arc Pro B70 GPUs and the Intel IOMMU in DMA translation
> mode: an 8 GiB host USM allocation in a Level Zero context spanning both
> GPUs, used from the second GPU, made VM_BIND on that GPU fail. With this
> patch, host buffers of 4 GiB + 4 MiB, 8 GiB and 12 GiB copy correctly to
> and from the second GPU, with no DMAR errors.
> 
> Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
> Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9944
> Cc: stable@vger.kernel.org
> Signed-off-by: Bagus Hanindhito <hanindhito@bagus.my.id>

I'm little confused by the problem here.

Xe set dma-segment size here:

 677 static int xe_set_dma_info(struct xe_device *xe)
 678 {
 679         unsigned int mask_size = xe->info.dma_mask_size;
 680         int err;
 681
 682         dma_set_max_seg_size(xe->drm.dev, xe_sg_segment_size(xe->drm.dev));
 683
 684         err = dma_set_mask(xe->drm.dev, DMA_BIT_MASK(mask_size));
 685         if (err)
 686                 goto mask_err;
 687
 688         err = dma_set_coherent_mask(xe->drm.dev, DMA_BIT_MASK(mask_size));
 689         if (err)
 690                 goto mask_err;
 691
 692         return 0;
 693
 694 mask_err:
 695         drm_err(&xe->drm, "Can't set DMA mask/consistent mask (%d)\n", err);
 696         return err;
 697 }

And drm_prime_pages_to_sg should fish out this value, right?

 850 struct sg_table *drm_prime_pages_to_sg(struct drm_device *dev,
 851                                        struct page **pages, unsigned int nr_pages)
 852 {
 853         struct sg_table *sg;
 854         size_t max_segment = 0;
 855         int err;
 856
 857         sg = kmalloc_obj(struct sg_table);
 858         if (!sg)
 859                 return ERR_PTR(-ENOMEM);
 860
 861         if (dev)
 862                 max_segment = dma_max_mapping_size(drm_dev_dma_dev(dev));
 863         if (max_segment == 0)
 864                 max_segment = UINT_MAX;
 865         err = sg_alloc_table_from_pages_segment(sg, pages, nr_pages, 0,
 866                                                 (unsigned long)nr_pages << PAGE_SHIFT,
 867                                                 max_segment, GFP_KERNEL);
 868         if (err) {
 869                 kfree(sg);
 870                 sg = ERR_PTR(err);
 871         }
 872         return sg;
 873 }
 874 EXPORT_SYMBOL(drm_prime_pages_to_sg);

i.e., after Xe calls dma_set_max_seg_size, shouldn't
dma_max_mapping_size return the same value as xe_sg_segment_size?

Matt

> ---
>  drivers/gpu/drm/xe/xe_dma_buf.c | 24 +++++++++++++++++++-----
>  1 file changed, 19 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
> index 90c9b90de..1339b0b48 100644
> --- a/drivers/gpu/drm/xe/xe_dma_buf.c
> +++ b/drivers/gpu/drm/xe/xe_dma_buf.c
> @@ -138,11 +138,25 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
>  
>  	switch (bo->ttm.resource->mem_type) {
>  	case XE_PL_TT:
> -		sgt = drm_prime_pages_to_sg(obj->dev,
> -					    bo->ttm.ttm->pages,
> -					    obj->size >> PAGE_SHIFT);
> -		if (IS_ERR(sgt))
> -			return sgt;
> +		sgt = kmalloc_obj(*sgt);
> +		if (!sgt)
> +			return ERR_PTR(-ENOMEM);
> +
> +		/*
> +		 * Limit the segment size for the importer: iommu_dma_map_sg()
> +		 * pads segments so that none of them crosses the importer's DMA
> +		 * segment boundary, and the padding of a segment close to 4 GiB
> +		 * overflows sg->length. See xe_sg_segment_size().
> +		 */
> +		r = sg_alloc_table_from_pages_segment(sgt, bo->ttm.ttm->pages,
> +						      obj->size >> PAGE_SHIFT, 0,
> +						      obj->size,
> +						      xe_sg_segment_size(attach->dev),
> +						      GFP_KERNEL);
> +		if (r) {
> +			kfree(sgt);
> +			return ERR_PTR(r);
> +		}
>  
>  		if (dma_map_sgtable(attach->dev, sgt, dir,
>  				    DMA_ATTR_SKIP_CPU_SYNC))
> 
> -- 
> 2.51.0
> 
> 
