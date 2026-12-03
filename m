Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E04606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 18:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aJ7cmpE/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2CC5D10EAD4;
	Thu,  3 Dec 2026 18:46:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2C5610EA67;
 Thu,  3 Dec 2026 18:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796323603; x=1827859603;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=O5dhHL1EybB4bbvvSN9AkwmODWYf+f2oF5/bRCn3fOg=;
 b=aJ7cmpE/SBrk0OGf5SHeyxSpUqeSOLuHpaezbA6+CVp9ZWiavHq2XKOq
 +heToQ7c4If8fhEwH/PbCeZPpGimnAUU46z2QmuTyVMYcdsUN3dtLkrBq
 XBFj+YCTNHIcFXVUJUIeqFil3FLlO5k3ulAtMXIK8zdD0WPg4xq6cyqvI
 oqe0/uCQKQUvWQeqKj8kovcOfHcYz/2Mw++m70M9lE1g4xPjcOyw76eh5
 0obmitkC9QH6U5xa2XxcmE+oK84xlENde+ojTUM6M+2va4WixXjzUTHJH
 yl7RNlvCn4xyK/+x2Qd1j0AeeQNxusryi/r1fPeYds8Doe2WbppK7B/Ta Q==;
X-CSE-ConnectionGUID: S1Sax0aXS+yUmOcMGPKl4g==
X-CSE-MsgGUID: tAiYZx7MQsGOaAiqsDH5hg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5293015"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5293015"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:46:42 -0800
X-CSE-ConnectionGUID: purI8djZT0+WJfTNcxWULQ==
X-CSE-MsgGUID: oBnYEbvSR6ib4pZGN80b4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15539000"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:46:42 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:46:41 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 10:46:41 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.69) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:46:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nBdG79/9b+zC7bljgSP8dWgLYwdIa3355Vo3qFlTZBLePlCmTcges8SIpran0pmm4bA4S9lEomsDA4m5BKQMBfduSTYyXbibsVOS2EX20/K6O5lYtDN+ai5zGIrS1CgcwxtpN1JNZKra0WfmxsOwdM1JA0tX4T5YBmsky4GDtCyMcitdD0hCSqS0cHUpsszNMAKzXgh0/Zw4dJTMjNbxQSC0MpvGNUhf3mkCzWj6jvE7x6YK8nn/95vGaIJXIXNycGZOnqsjbVLDSAerd51vGJNY+erQAprv/fgEyyRqxfR7wyNPan0IJwEERQUox1zr6IHEnmH6Y7DYJyiqwiK+0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8QHjrncjGUqeSNCJkpYYZ4CxLKJekMSanaqbU9Myw0o=;
 b=Rbwwh/3Ehgz4mecEWD6FhKqSkexbfi4C5EbhNLoEhS9r8OrL7oDXZUI9IgDCjOXp0/I4qfo30QRJBGKFVntOh4M9rnh8eo/BPs7pfLzFbM0pgPk/JSVPXFqdEgMtYy8c6ipEC5woLJCexaX+u+FqVY7xaOcb9BYh8OsuvN+NJww1YjuXOi80P6VY91Reo/tmJIYLlpHjjzeUnjyUZDgdYumy29wkrYiKOzitvAL+09OHrwXEqa75WVHX2uBkqIpSTun8yDTl6Win8mYVkxhA1ozcnHayweL5krKHvwFL06850LCgQsS7SiKE0gcPhz4hzF+Ro5KC11ah7ibGL7Iadw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by IA3PR11MB9111.namprd11.prod.outlook.com (2603:10b6:208:57d::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 18:46:36 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 18:46:36 +0000
Date: Thu, 3 Dec 2026 10:46:33 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v5 21/36] drm/xe: Defrag using out-of-lock page
 preallocation
Message-ID: <axG5CUOpGaZ/v/Fi@gsse-cloud1.jf.intel.com>
References: <20261202233323.3743190-1-matthew.brost@intel.com>
 <20261202233323.3743190-22-matthew.brost@intel.com>
 <sashiko-outbox-246786@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-246786@kernel.org>
X-ClientProxiedBy: PH7P223CA0024.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:510:338::26) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|IA3PR11MB9111:EE_
X-MS-Office365-Filtering-Correlation-Id: 05d3a5a1-87fe-4c7c-27ed-08df516dc220
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|4143699003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info: w+gZI3Fip1HR4ZSYQFPZudDcn6wMuFQ7i3j+FG6mehov5buxdbigMHi4lH6XEzvTUfFWbqdWRQKP1kMdkKi1TPkCcsIUR1azBeWj5sf/pXhuyClUxikRcwEdjh/KLWPfI0fE+DXICcyBqAf8lpghsEXG2CxUhy5Clt9KMNpLBJgZ/6sZRQgyLsQI9WSYLDUJknoa36MVALbuPQEOe7+jodaVyv4AvNQ0ZWB8kvs7WY6qZrYd/tmEy4+uMwqOhuZ46YilZc42gG9pvu+BYrKBpfFr+dwlIVQoSQAQVmCdbbZ9RnGp2JJeh9n4cy36366HBKCu+kpa9um3/qzjc0awBJd7mmFbBn0kQ+eWPfSBaCLJ8DsrLagXBSb2Ai1NPC8Av0o6X1eJXAnG4EmWgIGsWfbpzTFelXWz4Y80Chq4+OC2fF3wq9w6/YdgJka0o4Oen9nsg1kWRk81ufbVfpjXH+x8I0N1q637gR/zsxrluMTXrViuBLaVE3d5x+3EFVEJ8STOH46qVhjT6ZAwfoepedM0rgcjwcA7tgS0njRBPXAfM+aj+dQfcN1ayBPr9w7QdEbYiFhJD1AAbnsZlDppvaU6E7o8Z06Hl4wAJyhIHnU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(4143699003)(11063799006)(5023799004)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?22pbDlGUGc9ikGngOff0x+hHn1/oCh5RIsj4IMTntbecHkZYyKCBn/lyTn?=
 =?iso-8859-1?Q?EXOZNMbALzSn1+F/DLe0NHf6c2Fzy3aiUadYzhSRh80DgbDNMhzEcStfLH?=
 =?iso-8859-1?Q?weolLFvZdR193cpVErKxTo1cm3gnFBZjpb9raF4XAUSlP28Crkz1pqZzBF?=
 =?iso-8859-1?Q?34+EN2rxWhY36Jn2M202p+usCKA7iQuRpS2Mu548IxGtNYDywF6fks2W01?=
 =?iso-8859-1?Q?sAIkvL6YIHjYKxkEHexFLZvorC/x2+EQmx7j3eDSQu1w4HpiiDqdJiOL2r?=
 =?iso-8859-1?Q?e3oZtE7IwWU1ErQgnftlLXXHbij4d6/IQFG/xKYu0BFst6Y0UvuE/IKdK6?=
 =?iso-8859-1?Q?xS9PTbjxfX/JmYNG2T6lK27U0a7zC/90GMLVCANaS3j22pBz230oS+cd6h?=
 =?iso-8859-1?Q?SmMQCgXktE6yp1TXCxka9vdHRisluJe+Y0todGNE2OtehOIq2Fu6kYyB4c?=
 =?iso-8859-1?Q?K4rdIddZwIA4EORJzvlxucbCk+RBTSj7zDxhlob4y7QYXB4x3LRUsgMC3Y?=
 =?iso-8859-1?Q?10GoBnZa8tOmgkljTmkRzourzNVO/sn3dRyfGq+vKpmhdxtfbIN36AMcGj?=
 =?iso-8859-1?Q?MWq2NlPq1C+xmcjgpErFk2CfOpyFOzCwJpbU+qtliHZ94bfhz2dYpDxFaH?=
 =?iso-8859-1?Q?0jWJDOC2NXXWovP+JAcpglrMydupq9n0m43lCxVJx5QFSidPAluIwoZIen?=
 =?iso-8859-1?Q?/qfo8y1Gn4tV5JD4Ww7Ok8mzzBpMJp5BdwV/455zDzDxYy+fcS9NoX5t+D?=
 =?iso-8859-1?Q?8LhaMKDQot8ldMk+aJqJjuAETYxDruzPKEe6bnKRCrj1NGIroCDHtonMQ6?=
 =?iso-8859-1?Q?cZSKG5G2GbEqSlcWAozjB7EjnhEgGNGqvbzme0EyYP3Z1m36Ea8y8JBHgY?=
 =?iso-8859-1?Q?fYEtX3z9QV7e7wU7DN84mg/nNTiPCjqnrDu38We35wI4uGPuRHsxnVUD+l?=
 =?iso-8859-1?Q?QRN3AXZNq0230Ufv0FqR9eJ2t4GObI+Fz09B0XUlafO4qOexmYIMLGODGo?=
 =?iso-8859-1?Q?s3/IbskT0VJ1h03XLPh6mmgCzLDikuQoGGs/BVYdfDX6neLF4OJK9cemZK?=
 =?iso-8859-1?Q?EUv9FhoC0LjyPtE6+Cs5wd272X77P6sL+ENnmFCUUhdH4DFVfsA3yA25Yh?=
 =?iso-8859-1?Q?YupVbmA9v1ZKWAUl0Z13fn/E8x3TMxnxpm+rA+vW36EwKi8TrLbFR2qeUM?=
 =?iso-8859-1?Q?Na4V58HLSUAFrok791POXMEMdfp/d+5nRQ2GngwiVdUy5rboWOKgWNA8zD?=
 =?iso-8859-1?Q?pOiDsjchBMdRhgpBKcO4xLXEK/eWzeBvyUvugLQhiqfqmlAWDszVr6jP9R?=
 =?iso-8859-1?Q?07eTK8VXHtaphZ+5i0N70BnIfH318BRHcOsy+j9x7dKI3ZiXj1RGa7mg7c?=
 =?iso-8859-1?Q?7Ur1LAzL73J5okwiO8Jc5JIXiwaXFi1/blTepDcuDMVrPtE6LFIJAqXY5c?=
 =?iso-8859-1?Q?RU2omUcwJvsck3HLldaK4pU1qJUTh0uZSw/rn23CGcX+ah7bq/BKvt7mvy?=
 =?iso-8859-1?Q?L+1OZW4gWRQefd1HqxvNWoh7fD4JAiCc+ndxz2WGG5d60XJpUst/osoSrc?=
 =?iso-8859-1?Q?w2B7yaWz6G99Xg7ndBtuMo5GoGJ9ZLFYIUADG3klzI5B+tK+YsI314uzPg?=
 =?iso-8859-1?Q?LdDIBlnQ/WBpNS2dOBlqrvMBRdAlXLFZLDbK/UN7+B8KQQcIBOojZ/F0oR?=
 =?iso-8859-1?Q?jUm/GdMdf+i37QboJFqCkjii6oT5D71mvgWeoQGPzkny192jAh0psw2FXC?=
 =?iso-8859-1?Q?zirpQQoEWKeJ5gsb6S7QMTh423APVtGjXkzeCAAENpzYgAUA3y46pusUZ9?=
 =?iso-8859-1?Q?tZ/4yhb24jF/SJtNEdOEJAS7gy7gTjw=3D?=
X-Exchange-RoutingPolicyChecked: fsY4qEo7gxj4V5l2cmgSGv0QhpOFeDfCHiZRgBG1a5vAuj8uBBKspLOx51iGR9nCqRogDQMT1sg4kccuMVCun882fsAxfMFnBYCsp60kj1BcYpXzhZdrLGLlYjCzYHfPOQExPB8FSk22rSGhNTB+w+q6VjGLzCcCU5esyaNFbKdL5jXEiwZSnMyy9U0DB+W/FEtHUOc+G7P7dT0gickZKrF0hur1oX+fJxtlO6WfUv5Sn20V0am3BrQc2FSQhOPC7e9nJeP/XaIJ8q6/HHUUMUUrQVkZ9XpFspqVUJmf71fozC9BphR7DlSgCP1yIKLe3hCKE6OU+OU0mx9NldLRPQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 05d3a5a1-87fe-4c7c-27ed-08df516dc220
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:46:36.1850 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XLo+qgZ+ehlXOPC17hiUsJl5t4tQQqGv0bxapcraXE1ZaubsxgojAEUc2dcVdjyCLutFT9oRmpq3cGnPh0YLBQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9111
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

On Wed, Dec 02, 2026 at 11:56:10PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/xe: FlatCCS extra_pages size mismatch in
>   xe_bo_defrag_one()

This one is valid and fixed in another patch.

> - [Medium] drm/xe: TTM WC/UC page pool bypass in xe_bo_defrag_one()
>   preallocation

This is intentional choice, IMO if we fail on higher order allocation we
really would like aggresive reclaim / compaction to run in the core MM
to hopefully restore some health to the core MM, thus we are bypassing
pools here. Also as this occurs in the background, if the allocation
take a bit longer there is little downside as it done outside of any
shared locks which could interfere with page flips, etc..

Matt 

> --
> 
> commit 27539e0916948f7e33871d52a57501de9005f821
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/xe: Defrag using out-of-lock page preallocation
> 
> This commit converts xe_bo_defrag_one() to preallocate beneficial-order
> pages via ttm_pool_prealloc_fill() outside the BO dma-resv lock before
> validating the BO with the preallocated page bag.
> 
> > diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> > index af9bdb7f05ef4..f3ce4e7ed98d1 100644
> > --- a/drivers/gpu/drm/xe/xe_bo.c
> > +++ b/drivers/gpu/drm/xe/xe_bo.c
> > @@ -1510,16 +1510,65 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
> >  		.defrag_bytes_remaining = budget,
> >  	};
> >  	struct ttm_buffer_object *ttm_bo = &bo->ttm;
> > +	struct ttm_pool *pool = &ttm_bo->bdev->pool;
> > +	struct ttm_pool_prealloc pp = {};
> >  	struct ttm_placement placement;
> >  	struct ttm_place place;
> > +	enum ttm_caching tt_caching;
> > +	unsigned int order, want = 0;
> >  	int ret = 0;
> >  
> >  	*consumed = 0;
> >  	*needs_more = false;
> >  
> > +	/*
> > +	 * Phase 1: under the BO lock, re-check eligibility and estimate how
> > +	 * many beneficial-order chunks the move will (re)allocate, bounded by
> > +	 * the run's byte budget. Then drop the lock so the high-order, possibly
> > +	 * reclaim/compaction stalling allocations happen unlocked.
> > +	 */
> > +	xe_bo_lock(bo, false);
> > +	if (!xe_bo_needs_defrag(bo)) {
> > +		xe_bo_defrag_remove(bo);
> > +		xe_bo_unlock(bo);
> > +		goto out;
> > +	}
> > +	tt_caching = bo->ttm.ttm->caching;
> > +	order = ttm_pool_prealloc_order(pool);
> > +	if (order && ttm_bo->ttm) {
> > +		u32 suboptimal = ttm_tt_suboptimal_pages(ttm_bo->ttm);
> > +		u64 cap = min_t(u64, budget, xe_bo_size(bo)) >> PAGE_SHIFT;
> > +
> > +		/* Prealloc only the beneficial-order chunks the move replaces. */
> > +		want = DIV_ROUND_UP_ULL(min_t(u64, suboptimal, cap), 1UL << order);
> > +	}
> 
> [Severity: Medium]
> Can capping want by xe_bo_size(bo) while reading suboptimal from
> ttm_tt_suboptimal_pages() trigger XE_WARN_ON(!fence) in
> __xe_migrate_copy() on integrated GPUs with FlatCCS?
> 
> For compressible system-memory BOs, xe_ttm_tt_create() appends FlatCCS
> extra_pages beyond xe_bo_size(bo), and ttm_pool accounts sub-optimal
> chunks across the full tt->num_pages range.  On a 1 GiB compressible BO
> (512 order-9 data chunks plus one order-9 extra_pages chunk), cap limits
> want to 512 even with a 1 GiB budget, so the first pass upgrades the 512
> data chunks and harvests the extra_pages chunk as sub-optimal.
> 
> On the next pass (or whenever all data chunks are already at order 9 and
> only the trailing extra_pages chunk is sub-optimal), want is 1.
> ttm_bo_validate() borrows all data pages and reallocates only the
> extra_pages chunk, but __xe_migrate_copy() only iterates over
> xe_bo_size(src_bo), finds no non-borrowed pages to copy, hits
> XE_WARN_ON(!fence), and fails with -EINVAL while leaving the BO on the
> defrag list to repeat on later runs.
> 
> > +
> > +	/*
> > +	 * Nothing the move could upgrade: TTM would fail a defrag move that
> > +	 * allocates no chunk, so drop the BO rather than retry it forever. It
> > +	 * is re-added if a later populate backs it sub-optimally again.
> > +	 */
> > +	if (!want) {
> > +		xe_bo_defrag_remove(bo);
> > +		xe_bo_unlock(bo);
> > +		goto out;
> > +	}
> > +	xe_bo_unlock(bo);
> > +
> > +	/* Phase 2: preallocate outside the lock; */
> > +	ret = ttm_pool_prealloc_fill(pool, tt_caching, &pp, want);
> > +	if (ret || !pp.count) {
> > +		ret = ret ?: -ENOMEM;
> > +		xe_gt_stats_incr(xe_root_mmio_gt(xe),
> > +				 XE_GT_STATS_ID_DEFRAG_FAILED_COUNT, 1);
> > +		goto out_err;
> > +	}
> 
> [Severity: Medium]
> Does switching to ttm_pool_prealloc_fill() and ttm_pool_prealloc_fini()
> bypass the TTM WC/UC page pools during defragmentation?
> 
> Before this change, in-line allocation via ttm_pool_iter_acquire_page()
> checked ttm_pool_select_type() and ttm_pool_type_take() first to reuse
> already cache-converted order-9 pages from the TTM pool.  Unlike
> ttm_pool_prealloc_fill_full(), ttm_pool_prealloc_fill() never consults
> the TTM pool: it unconditionally calls ttm_pool_alloc_page() for fresh
> write-back pages from the buddy allocator and converts their PAT caching
> via ttm_pool_prealloc_apply_caching().  Similarly,
> ttm_pool_prealloc_fini() frees unconsumed chunks via
> ttm_pool_free_page() (converting each chunk back to write-back) instead
> of returning WC/UC chunks to the TTM pool.
> 
> For WC and UC system-memory BOs on x86, this forces order-9 buddy
> allocations, direct reclaim/compaction, and cross-CPU PAT/TLB shootdown
> IPIs (or -ENOMEM defrag failures) even when pre-converted order-9 pages
> are sitting idle in the TTM pool.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261202233323.3743190-1-matthew.brost@intel.com?part=21
