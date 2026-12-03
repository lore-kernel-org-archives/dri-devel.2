Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEF6606A335
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N8o8pyfB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92E551126CC;
	Thu,  3 Dec 2026 00:34:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 984C910EB2C;
 Thu,  3 Dec 2026 00:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796258061; x=1827794061;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=8w73oFLbsknryI1QvI95pkfw5CPYi2UUKNd2VFDpKm8=;
 b=N8o8pyfB+uyWUFeeRnypVN9ilqxhnJL1bXTj3czbj7Cg/T4gQEc9/qko
 ZkAykayfKpuQXSsLQ/A+RmJtyOufNpZAfJxIsTUPs1LQxcSV8K92bGDIQ
 ExVzHU7WsD92AxPaNQTaRXHshFxKRhpTqnNAPd1dWRl28EPcpRsQtetxO
 0Sdoo+Xv+xtMF65hMAx+peu2a5CZdwWhso7pmyClqyvoss2R1jRLkrZ8p
 XbPlqKQOI69cY2HUtBMRLySL7t065kWmmi4AYQOGhXPo4RHIDNGHRzj2T
 EBsYNqdFurG1g8sbd6rg5ffz3b9rwQARLP2ZbCjI8dhBgWHHg8+1SeJPh A==;
X-CSE-ConnectionGUID: idXfhNzEREqzmi8/sjIn5g==
X-CSE-MsgGUID: +LSfU8aNTN2AVYDiBJHzGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5118462"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5118462"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 16:34:20 -0800
X-CSE-ConnectionGUID: 2p5fMJiyT1KxUHgK35dLkw==
X-CSE-MsgGUID: SktnUcMRSeepgo3v0ZAKMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13538091"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 16:34:20 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 16:34:19 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 16:34:19 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.0) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 16:34:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vybnpDqTcmtyDMvgHVF7BopqYsQIuj3obQCP+0yZis40hiZ5yFV0X2Oqtkb+1FnUMuXTManpPK67XYXPVXjOTwz3X0ZIsH55L70U4BEThMjqvPEZtCqqVIUw+5PFYmbaIukVTdCHB/gREkSAXaKmdy9XfedNiDZk4GJJ0xuyPcnZ9Q8nJxL0cVQ76brOcQIgxBstf1gzrqbajJqQezoolHWUJbZ5imXQG8Z5uCUyu8JIszwbZ7u6s2t//qj2ASXQbOrYDkF+v+koHgAo4pG1LeJkmvtrvvvb1nCmttBP+f/n2/ZIi9U+d0c0Kqt6TAHVnalZURp+dS8pqL9/t2sNUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XG6ZVYLMFlw8gOrEEs0N0mZIDQ/bPWz5ROFG9J9+cOY=;
 b=NDGiQwh2VZ6xeqyphGDZXxikT6alHBv7mHcb5ok4M8u7+xrnHx51QsTZOLogSvuBNJQMfGQVdh0ovCCR6ZuRoaC86IRMwoJdXAc5MXyuHZwigVIpYIyAbI00tPsmwp5U3ALNTPhZBI6EkGHo+bb3zDSu4vjeYhtnTO51eP+osPY9yw+Ab2rqPaiInK96vkBIaXa6ne8V2o5zF5s/wPh5R/E3VI2P1nzzOTrR+kAt9T5SYnlwzlhYipdab1WQyr8P88IX9lt6YSKXFoBhoQQjaO+RqopZ6dL8v6aVEBhy9k1nb8gNS86+Qepw5ZFIAhHUxvit3oNl5Q7JZifcXYwuvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4792.namprd11.prod.outlook.com (2603:10b6:510:32::11)
 by DM4PR11MB8132.namprd11.prod.outlook.com (2603:10b6:8:17e::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 00:34:17 +0000
Received: from PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289]) by PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 00:34:17 +0000
Date: Wed, 2 Dec 2026 16:34:14 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v5 14/36] drm/xe: Track BOs backed at a sub-optimal page
 order
Message-ID: <axC5BjlWPts614qr@gsse-cloud1.jf.intel.com>
References: <20261202233323.3743190-1-matthew.brost@intel.com>
 <20261202233323.3743190-15-matthew.brost@intel.com>
 <sashiko-outbox-246781@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-246781@kernel.org>
X-ClientProxiedBy: MW4PR03CA0130.namprd03.prod.outlook.com
 (2603:10b6:303:8c::15) To PH0PR11MB4792.namprd11.prod.outlook.com
 (2603:10b6:510:32::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB4792:EE_|DM4PR11MB8132:EE_
X-MS-Office365-Filtering-Correlation-Id: 707ed5ba-3e8c-498f-9c68-08df50d529fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|261028144727099003|10067099003|56012099006|261026121527099003|261026140227099003|261009223027099003|261022105027099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: ai7LJkdMRizdbMW6io0goqAsD9SaeQkqOyHBvrYrJ64zZNBNKSfTHMCe9xBO+tipoxFmj34X58OHuAwSsELDuF/UVY6uiAu+/9ncNK8B3fdldpk4+IwodlNyy3rN6Q5iOmA9kJvX1k1rIu57Cu86Sm6VeOFSQ7IhjqJ7ILb4K3HWHwLPf+M7LwkDjh8BlN6V5vXn7yt7cI1TsZtkiCSZncV8RcvOsTRvbxfYG961jp29p27FvAE7+XlWcHy1mon8xqkUuhA9TrcY7WGAp1J58cm5tCw1aWdqEB9ZbRnjb5Wl16u5OoesUMKKFhTy3+y6uT7uzSCrtQdPearAs+VUKXu/v4m0fzPrsrSIxlfqsIsnq4OYQ0r8oN9Gh5CTN1ZTpZRbLnVrC5ZlmDm3pgX6EGh/DjUD1cE3NHKWNYwd7rZIPvrLz1CGWbZYOXX9ntvhTlPfvxUPQB0Mkbt9mGLl0GpU5csTUi/X9KaCyebeVrJWwla4ub7npH7hNrZRkYzAKz8SX3uzlKADC1YBcMNh9CUNmx0fCGNbBTb1GnX1g06O6n8voo3yZRbBcC28h54a3AfKwAVcoXjysa1QvLS4u8KdAh/eyA2esPTt8luQCPU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB4792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(261028144727099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261009223027099003)(261022105027099003)(22082099003)(18002099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?1kH8Jxli7VZynYUjw2l2jNEBkT8BnSrq0zoLKNY+8hLJuPkv/iIcxohzVs?=
 =?iso-8859-1?Q?Gh7KZPE/kyDwPYCzIE5XI9b7DbnhQksTn9p3c4VvN4KpvlHMAPPnW9xZpS?=
 =?iso-8859-1?Q?pukpEX90uVppqXoNEmJ1NmUUdBv/Xaqf4WZg7w6V6JvyJ2zAKQp22BE8Gb?=
 =?iso-8859-1?Q?lILUwuR7dL/hFN0FBv5wSdSzwUfP9GGbgO38G/tMeT6Bqi76mjiUnGMrVf?=
 =?iso-8859-1?Q?1iXYSDzFLmdekaUirH/NZVKLn3vAZ6qQP7Zwv8rtAzWm3+wA/SQWgxO8om?=
 =?iso-8859-1?Q?P9K11ZwrmLkM5S43lX2QkPOhKs2/aSd/g2zGpiWXoRhzLJwP6Q0DfmMxjH?=
 =?iso-8859-1?Q?KlBmrE08owRlOF7UQYvpDpmb/ef+P/oNVqET6BPJ7Em0Q6TcaFaPnhivlV?=
 =?iso-8859-1?Q?iJl744PBAmQzBkzbLUbmeHLhpsC0SMirpFZwAI2v6xm1q/EIcm8XdOvZAs?=
 =?iso-8859-1?Q?7SYkN1d4dL4dYLjLtGGqlyeDETmUL/sI+K0uKByHoF6wwWP7Dyk6BDIzv0?=
 =?iso-8859-1?Q?zebDCXnxlGnsP9qDAg/KhiX392DrPMVobiQd5UwFwKQ4qda956NhAeNBtB?=
 =?iso-8859-1?Q?waXqVGBpLwsN2dmnt0Hu9npDPvCBNTha253Fn2aOjXKpmHiaUgScbjhsp5?=
 =?iso-8859-1?Q?QtJxqjYb/X7MzKJpRDb4lCcqHpHom5j62WZjfSRHDoF+nxkXrek2hDdOHG?=
 =?iso-8859-1?Q?8yWEihxtzeezh9zYOAGEUtwfSQg1iyNjZvAX8xxoFTp6y/C8kU847zbsEL?=
 =?iso-8859-1?Q?CQuKS/eRVKD17WXLPQCTNEt8bkz+18Ejd46oEiRH0/oLCXmasdhSfhRQ2J?=
 =?iso-8859-1?Q?+14+iOIar5Y+Hsrmp+Es4TGRmzHLvWgGGgZRATgVph8NxXI+zqrYb5mie7?=
 =?iso-8859-1?Q?Z977+DYqd9J97cAMVxisuJu/WZADIXD/h4VyHIFl817ghbrNdtWUOPKD3C?=
 =?iso-8859-1?Q?Prv3ZaJs13FI721h/7PQshQKGQd3ke1HqODhxWVMBfMv3waUmMAsaYNmya?=
 =?iso-8859-1?Q?ZoenI9U8a6q59nya/XR5znvuZUoPKuvTjP0sOz8i1J4xS4wIiE7LZQpZda?=
 =?iso-8859-1?Q?NtLDoVjcDPyQarXzUlAGiVyC/YoisV0z+EQgnMYX5MdK1xwUqPA3A+Tjur?=
 =?iso-8859-1?Q?2yK/+zCez93JsTHAdZg0g/rPvGKmlSbQ8o80RQXqqDmiQQAPzV3qBWwfyn?=
 =?iso-8859-1?Q?6jvRzPRavJjhnd3RXstfhu2llNyw0AiFE6x1VXk+Wa0wztkv0L9OIn1b8Z?=
 =?iso-8859-1?Q?Xg4Wyz9hNnplE84sPMRduN+yca04YHWm86bceNhhlH4L0Maz/WsamU3BlX?=
 =?iso-8859-1?Q?ju/R9qHNLE0zsOKySEACh/z5eSYrEJy7E7ZVp5eFGecl3hnjh34hjbSJQQ?=
 =?iso-8859-1?Q?GqMnz9+A3jcItHELimpYdHNR196YRMiZYAolg028/hsH2EZ4R11dtgk2QW?=
 =?iso-8859-1?Q?GxpD+hcwv08VDfu9SJBwmZgp6dvKZUPG+N3GHR6JhJk82ihmtphFY4mnpZ?=
 =?iso-8859-1?Q?nGsRMrT/1dv5+w8xWTIgP1huPpzzgIHBQ5wSBpStnacyxW18szjjkmRBSj?=
 =?iso-8859-1?Q?5w+LGRqPgfmB2FipQ3yb3aT5mZcHsdK9ZHYBKgIfWLdJIDtla9ODjNG2jQ?=
 =?iso-8859-1?Q?UWY+g3Mf4y6elCok8YNjcPQ1LmQyHEH0YY/2w5mM/8W0MV+hojm0N+oAiP?=
 =?iso-8859-1?Q?Gf4EiJHf2x0DK522+oKzMgT/3Vua3VoaabtbiwhVJAfJLZvyDwKlPiiYb9?=
 =?iso-8859-1?Q?sIYJIwFQiN44F4TWAg6d6Lz30oXrvd9bWhRbpl5EOBwoxAh2xuZwPOksP/?=
 =?iso-8859-1?Q?1H62BjD4nWY8deECevrvC8qLYpUJT5w=3D?=
X-Exchange-RoutingPolicyChecked: MDKexlJXfM/l0rnGfOZSQHigHHVFzPMvlPvhlAE9e+e8LoRMtobHrpIc8qYut8RoTHYvdE439UBEOELkJGH3Q0PVt3KPyq5Ccxi7H/Bg9DC0sIWwfoHWnuFbEbRusPXWzf0wphmdib4QzqYLG08Q5AybmIHky4Eq31QzSdNGOmCWnm1VXQ2idk5K4gIBdh2MaRWLrOq0yPu/4VJ2AWMzYsyD51LqperVPFozFqWbfPzTeLC3jVbsc9z+3npCR5DDjiZEHaSRgvBLZrETz+uKTUAT6sSWsVL34E60QvrWS36NY5BjhNb70CHCM+thGLlTBS29FUwJZx441WS/XVFYmw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 707ed5ba-3e8c-498f-9c68-08df50d529fe
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 00:34:17.5894 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kauJ4uzE15iIq6LP9tt2pZlWRkv0W9MZHJXztI3u0FylnpKGOggsOD6g7hG5Eb8/2hZJV5A/2gieF9GQz5hnnw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB8132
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

On Wed, Dec 02, 2026 at 11:53:58PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/xe: no-op xe_bo_defrag_update() on CPU fault in
>   xe_bo_fault_migrate()
> --
> 
> commit 22495e3a9f5a9f486e4a553586605bb281ab160e
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/xe: Track BOs backed at a sub-optimal page order
> 
> This commit adds per-device tracking for buffer objects whose backing TT
> pages were allocated below the pool's beneficial order so they can be
> candidates for future defragmentation.
> 
> > diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> > index ff5610ba4b740..98c0b32e95439 100644
> > --- a/drivers/gpu/drm/xe/xe_bo.c
> > +++ b/drivers/gpu/drm/xe/xe_bo.c
> [ ... ]
> > +static bool xe_bo_needs_defrag(struct xe_bo *bo)
> > +{
> > +	struct ttm_buffer_object *ttm_bo = &bo->ttm;
> > +	struct ttm_tt *tt = ttm_bo->ttm;
> > +
> > +	xe_bo_assert_held(bo);
> > +
> > +	return xe_bo_defrag_supported(xe_bo_device(bo)) &&
> > +		ttm_bo->type == ttm_bo_type_device && tt &&
> > +		!xe_bo_madv_is_dontneed(bo) &&
> > +		ttm_tt_is_populated(tt) &&
> > +		ttm_tt_is_beneficial_order_failed(tt) &&
> > +		ttm_bo->resource && ttm_bo->resource->mem_type == XE_PL_TT &&
> > +		!xe_bo_is_pinned(bo);
> > +}
> [ ... ]
> > @@ -2245,9 +2379,14 @@ static int xe_bo_fault_migrate(struct xe_bo *bo, struct ttm_operation_ctx *ctx,
> >  	int err = 0;
> >  
> >  	if (ttm_manager_type(tbo->bdev, tbo->resource->mem_type)->use_tt) {
> > +		bool populated = tbo->ttm && ttm_tt_is_populated(tbo->ttm);
> > +
> >  		err = xe_bo_wait_usage_kernel(bo, ctx);
> > -		if (!err)
> > +		if (!err) {
> >  			err = ttm_bo_populate(&bo->ttm, ctx);
> > +			if (!err && !populated)
> > +				xe_bo_defrag_update(bo);
> > +		}
> >  	} else if (should_migrate_to_smem(bo)) {
> 
> [Severity: Medium]
> Can xe_bo_defrag_update(bo) ever add a BO to xe->mem.defrag.list from
> xe_bo_fault_migrate()?
> 

This is dead code and we actually don't have to call xe_bo_defrag_update
here.

The CPU is free to fault the buffer + populate when in SYSTEM but before
GPU can use we move to TT which will call xe_bo_defrag_update in
xe_bo_move. So I'm going to remove this code in the next rev.

Matt

> Any BO resident in XE_PL_TT is already populated before xe_bo_move() runs,
> and all shrink, swapout and deferred-backing paths leave unpopulated BOs
> in XE_PL_SYSTEM.  When !populated is true here, tbo->resource->mem_type is
> always XE_PL_SYSTEM, and ttm_bo_populate() populates tbo->ttm in place
> without changing the resource's mem_type.  Because xe_bo_needs_defrag()
> requires ttm_bo->resource->mem_type == XE_PL_TT, BOs populated on a CPU
> page fault at a sub-optimal order will never be added to the defrag list.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261202233323.3743190-1-matthew.brost@intel.com?part=14
