Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57421606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DH3+mex3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF51610F97D;
	Wed,  2 Dec 2026 06:08:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A9E410F798;
 Wed,  2 Dec 2026 06:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796191692; x=1827727692;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=Cek3U4dbNGF5cRbsSH0EnDnO2l5zywnYygW2eaovhxE=;
 b=DH3+mex3A8V4XOklR0CEIVuWIJjn2iI+jIDwNZq6WlcGPzqGv2MlyaUm
 Cz9OuZ4UNAacZWv68zQhc05cUammiLXKo1IB3GrVT2IIU4AgG5o6ux/ws
 /LaKPrvz6hdOEQ+ngRNXGhA7+byyGs6wW3u0YIn3r6J9DPwXYRPCTWmzt
 cs6nTtqcuvo7NOBhbU8+e+G9LNTbj35Th08zRY454EneidDnNBPLwtxln
 stApR2fluUP9y3HRQTmzlHJfO8ESmzcm8FEOn01Lnehlm7bclgRqe0W1Y
 fnC16SoBHHydrSgpPGDGdJCuOuEVjqItKwRDYBxqhfyHoFZDRCHNm0Aad w==;
X-CSE-ConnectionGUID: rxSBsvlnRvyOZPBLMC1a1A==
X-CSE-MsgGUID: 73qye7zSS9y2admiueyxBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5005858"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5005858"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:08:11 -0800
X-CSE-ConnectionGUID: ld7oSD3fQj6fN2AIzlyAcA==
X-CSE-MsgGUID: iyja4O2GRZyQn5LCm6xURA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13423730"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:08:11 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 22:08:10 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 22:08:10 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.41) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 22:08:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V4+H0sgKgEHVGUn/SecV3OhVmzLa0i6b6MKcLJHqbTQwoUmcsADOwld4F/PxX2gOG2g5F7oXEbzh9HjwkZIZUFfwU9Xxqk/INBu0fLQk/pMS69ntWBA8PGTpzQsJu1tzySM/uvlU/y5P7s4BptojdEX6CKdl80eP2O1KzzZavq/L2CikFy/VPxrowBmaYHMj9p7bcZ1oJcEPlfnB0Dp147W9iOY7w69S6DztgS9UHWrHsznoQYTE+aIKGdK83gAkblHsriZKT59bd9NoCtbNcPHuWN8ePYhVgczMkFrJ9TPZhjJWslwj1pJlrNQs7yjS0Hz4VmfrtN/1QaIgIsYoEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X3dkF8L1oDFv37g07dL8lw3+2wvaloSdZ6m1T5lJXew=;
 b=tPhrWSyX2y9MHBMn53u7GUwfONA7zEkTSj3iDX+B5zRIYMgbLZpPhKoyeBXO3WZOfkI4kQY3lNpiQ7W8tnOCJ5igKhPyW0pMC8Ulw5D94ovLs0MeTImBu5xLCZmrJNfJWmizSY/0J8ebPYq48p02Jibh7scnzcrsOJtMo5sZrP3SkLo7lNkXh7QTf6Gz9T+nDdzQV7/Dl2C1dleC/+w2NEdv4+KXbD//YXPCTEu1APxQ2E3UzSnGN+7o9KiaVVBD4GiEV0ze4M4NzdDwasBp+jREvPl8gdYLzFywTmsFskyM84aFIz1uyHnAI75MvzRkAfUn2IexXUWxtqPLX2Mf5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4677.namprd11.prod.outlook.com (2603:10b6:208:24e::23)
 by CH0PR11MB5236.namprd11.prod.outlook.com (2603:10b6:610:e3::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 06:08:08 +0000
Received: from MN2PR11MB4677.namprd11.prod.outlook.com
 ([fe80::5b69:f9a9:3a17:ceb9]) by MN2PR11MB4677.namprd11.prod.outlook.com
 ([fe80::5b69:f9a9:3a17:ceb9%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:08:08 +0000
Date: Tue, 1 Dec 2026 22:08:04 -0800
From: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
 Natalie Vock <nat@pixelcluster.dev>, Arun Pravin
 <arunpravin.paneerselvam@amd.com>, Matthew Auld <matthew.auld@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 <linux-kernel@vger.kernel.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v4 04/33] drm/ttm: Introduce ttm_pool_alloc_iter for
 __ttm_pool_alloc()
Message-ID: <aw-1xLHho4n9J4zX@nvishwa1-desk>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-5-matthew.brost@intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201234915.3305331-5-matthew.brost@intel.com>
X-ClientProxiedBy: BY5PR03CA0006.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::16) To MN2PR11MB4677.namprd11.prod.outlook.com
 (2603:10b6:208:24e::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR11MB4677:EE_|CH0PR11MB5236:EE_
X-MS-Office365-Filtering-Correlation-Id: 9d7b2b1d-bb9b-46d0-0e29-08df503aa2dd
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|10067099003|56012099006|261022075727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261009223327099003|261009221227099003|261009220027099003|261009223027099003|261009221727099003|11063799006|4143699003|18002099003;
X-Microsoft-Antispam-Message-Info: GfsPdESzonyFsfCo+gz5kajaAjeZ18x+0koJyHPWYqwvMeyRA+xn+vmQ0IWbam5LSth+yemTkKOBc6hY3ciwkojOeLvwH3S+I9Jri2aakT5wNMkupMYgH4b+91yZxmF+YEQVuv5/5/sOG+ZrEYs2OIwBNMFLm0MbKbG2ReqvYrNMQnAy/dDbjsuKHny5PiEe81kO+cQUZpTi2pBBzAhuhm5pbhH0bOgG+FYDUoLbEqKsAAMEgFtpPqFv52CTcEBaE83IF5M64goEkP9uMsdDufx9kRAwBuZoER9oEGWQgEsijlRFfzsI1eVDLk6m+AqJxR8lTCo341Wj5/96gIfnc2Rv0A7fnGZ+XKqsXCm663YFj3YXLBTeFhWAt6RUETjwiptgOqa+he4X3yG8QCY2wQocAcXULvdVnJg+vaLtwxxY5d7C3ao1PfPk2Zr4n/4X6d9VLpBHyvZaGOSTbIJyufTLceA2fLu70Cc4ku+beK8Te/6anMYoJEDyHnxZ2hbg7J8n319StbnAsASLnsRRfboaZniAItBhXjWW741ANHNK5D8LpVLrqbeFKntzsbVpxF4A39rK0TgnwErWdIwmN+dByA3j1MLw4qtITraRmfhT9MOGSfhWbAjUrnNxGw8rYi3PyeIrIEzaPHpWmuSAdJc+YFzGbAbEo2YLBfKGj1A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR11MB4677.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261009223327099003)(261009221227099003)(261009220027099003)(261009223027099003)(261009221727099003)(11063799006)(4143699003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?7SXQG7Jtpsn+yCGje6F59T81vGactH0fP5QxWnm07PTF2kp3Q7UueMaKQT?=
 =?iso-8859-1?Q?vdghEOEwAX2ernA+UGMkoNysz56Hy4zq1XrIt+DIaR9oopQv4YS2Ejlifv?=
 =?iso-8859-1?Q?3BcDSv6un95UjPlHLzypEGZAwxEe11wDCTSfNp+5zfOGVAWoPnyll7eAOI?=
 =?iso-8859-1?Q?wjYVmMJlV1+egjPuh9GnKJoXFmSdoye5zqiT5nWxVXqE+iMfsh3JAxM3J8?=
 =?iso-8859-1?Q?oKcGaUYPjbGk/ulYqrLFr+joQCF13PfQ+J6r+7UUHCPtueNln5tdT+fMDx?=
 =?iso-8859-1?Q?7/SDdy+6snez4h/iOrnHiV0vBw4bx4UwRez9hxieMOLJV+LXFaYlB1ulcv?=
 =?iso-8859-1?Q?uoPf78rDbeHpK/cRaQSLkaEMo0MULmAwnwDmS1r5Gy7/4TsE/yh0GR57Mi?=
 =?iso-8859-1?Q?jR0+zALTk0FxfhWwqWSrVAcmrWO3vUoIWpY0dnLtd1FCTbk50ZNF+Q2YX9?=
 =?iso-8859-1?Q?eMmsbjDUsQpOeF6LmSqhz1sSATxdltA+Ws21LnmL+2iFYMrTlC53clqgnz?=
 =?iso-8859-1?Q?7M9jEStQu1z/WkwTIxOnYgVjUrXAbiHhQOGAh825e+HnM47vtyj8ViY837?=
 =?iso-8859-1?Q?8pEKn9nNF1cL+wHA/k92UaOuHwvOiGKA/cZrIsJYvNXi+OXPpqX9HW4rC5?=
 =?iso-8859-1?Q?um0cyDCufOyH/IzYqdstjtvadNfHb575jWkbUsE3obIE2LVfr6VdfHDpI4?=
 =?iso-8859-1?Q?0+wxJhwSrYOggnYstUxkpyHbVqE4ONo7Z/cDy80PnkQvloLjTk9XeTroUQ?=
 =?iso-8859-1?Q?ieotqCcsIhn3YdPuFg2S4qtx94QyFTy8+wNms+TRCM9cFBTRqNhxm3iGg4?=
 =?iso-8859-1?Q?Ce/+JNY9CmYG+y3uAuc+lN3h1JA09RET1Cy5/ZUBWTinfiHQlPAnKcj7Eo?=
 =?iso-8859-1?Q?Sv3It8MI+hViH4ceOCwy+NwVhJTvnPb80lw1Oxvp6+jpMFQJd3UUQKL560?=
 =?iso-8859-1?Q?pRbk+7eZzT/Du1RQnVDX/Sy4GGzsOe5t+oK+Kn29SOYJgp/ybUSgGiMAHh?=
 =?iso-8859-1?Q?q44p2ILFKlcmo2Anrb052ZzQookqjGMZ/z9YFk1rSwJU26lA79jTDEyzM+?=
 =?iso-8859-1?Q?lRyTb1LWw9c3WnasfO0++fjKWKGTWqUDJ53Xw5XPeW9taL9NZ4oz7jHtNI?=
 =?iso-8859-1?Q?SS1KOqWZsXJkoktzEc4bHz2wCQvC420ef1XEOT6tinRkGWlTR/yO3S8PBP?=
 =?iso-8859-1?Q?GeoAFeOqXfRsN3FDlBc9RHJc7W8zzoPiGuInRFx1oYHx3LAtWMdG7KJr9/?=
 =?iso-8859-1?Q?OkapOKBdMtQnVTgN5euaoyNViaxKNxk/qZ/eI639CJBwZC7nkaDMV5DXBs?=
 =?iso-8859-1?Q?dHAHnzvCGVuxOn+Gi+02F6jE5c1qdpysCqEF9QKibg+cRjUPjhrzM6m6MN?=
 =?iso-8859-1?Q?0FE3tw5upzqSlV4kuxuf1iKY10kUkknNkhMlq/ByVgz1c06qeWNhZCkXLW?=
 =?iso-8859-1?Q?zJ6lN5PHw6KWkGAm9flLMLdgtcz4EIOIi5jGbdrugsz+LJsKZYldhn3eS+?=
 =?iso-8859-1?Q?BB0BE0ZV16dUz2+/P0jNb9eHFPS9IXJ/K4b3HoQe/W8tGbfLEdw62zxdiR?=
 =?iso-8859-1?Q?D03lIWiSeDLSTKF1zhaHsktK1kgSXoX+UV5HF1j85DAw526UGBp63yXeG2?=
 =?iso-8859-1?Q?7LTowtbdUK7RSa40z0wtRjAhCHJyHWMYxJz5f6TYqF37jtEUCMt6BuKoSK?=
 =?iso-8859-1?Q?E/HvHe6GKOCUovGUR2jJfg06Tpbq6ZXCKD7/giEeTGgL7vvRmYgh+ZUKlN?=
 =?iso-8859-1?Q?yeGfsj4a35t0Jl7zu5fz/tHAIsrA0qx8/ZBCAZ/I7fzea6nvUbZO2nReJ5?=
 =?iso-8859-1?Q?Tph4JjHbft7c6c96rNZkZWWw2aTDGz9kvbMQsdcr1DCUHI14imNN?=
X-Exchange-RoutingPolicyChecked: mMzzpxIc+hvk+uEzHpmgNafsjU3B6redOWP/N6vb6WRBQEcPG29F8yNGqZRv0T8z9SbIWwMrP8e3gKdc2P6hjGLOg49xUlOLjCMG7ecAlTrPZ81/2ANBcqdNaeker1C/W+SmzAYhvfFqGnVFIji1AiPbBI2mX1SWWiRaUliMV/hRVMJvEPjw1A8sZW3s8Y497h4TM2RKbDajcb1wmbs/RrjCB1+pvhV+p0sDMWl3XlhBSRXYtKbdnlUIxfWQThzv9KZOsuFY3ke62eQjQtCggapgWIG/Ny1eipFxpI9QbmgxI5Ccd4Qf/h7mpm2AxAr+oph9/GpXYpV8CQ7TwGolRA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d7b2b1d-bb9b-46d0-0e29-08df503aa2dd
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4677.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:08:08.2439 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +Y4sCwp4ILiD7W/8aQ/uPWsXViDAjzfmkOaP5HTjC0m8a9saktgyroYLCSw7nqwgWZhDfzSt7jdpGMPJWfLai6kyZASXBxAjyG9vhkfG7m2KPowJjUQgeB0qUbyi9LQb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR11MB5236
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 03:48:46PM -0800, Matthew Brost wrote:
>__ttm_pool_alloc() walks the page orders in a single loop whose body is
>about to grow several defragmentation phases (reusing old pages, a move
>budget, out-of-lock preallocation and fault injection). Left inline these
>interleave into one deeply nested block of gotos and combinatorial
>conditionals that is hard to follow and extend.
>
>Factor the loop's working state into a struct ttm_pool_alloc_iter and
>pull the per-order page acquisition and order-fallback into small phase
>helpers, so the main loop reads as a short sequence of named steps. This
>is a pure refactor with no functional change; subsequent patches extend
>the iterator with their defrag phases rather than nesting more logic into
>the loop.
>
>v4:
> - Drop restore field from iterator (Niranjana)
>
>Cc: Carlos Santa <carlos.santa@intel.com>
>Cc: Ryan Neph <ryanneph@google.com>
>Cc: Natalie Vock <nat@pixelcluster.dev>
>Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
>Cc: Matthew Auld <matthew.auld@intel.com>
>Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
>Cc: Maxime Ripard <mripard@kernel.org>
>Cc: Thomas Zimmermann <tzimmermann@suse.de>
>Cc: David Airlie <airlied@gmail.com>
>Cc: Simona Vetter <simona@ffwll.ch>
>Cc: dri-devel@lists.freedesktop.org
>Cc: linux-kernel@vger.kernel.org
>Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>Assisted-by: LLM
>Signed-off-by: Matthew Brost <matthew.brost@intel.com>
>---
> drivers/gpu/drm/ttm/ttm_pool.c | 157 ++++++++++++++++++++++-----------
> 1 file changed, 104 insertions(+), 53 deletions(-)
>
>diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
>index e06bd3cf6855..5b0a21a1f0c2 100644
>--- a/drivers/gpu/drm/ttm/ttm_pool.c
>+++ b/drivers/gpu/drm/ttm/ttm_pool.c
>@@ -807,18 +807,100 @@ static unsigned int ttm_pool_alloc_find_order(unsigned int highest,
> 	return min_t(unsigned int, highest, __fls(alloc->remaining_pages));
> }
>
>+/**
>+ * struct ttm_pool_alloc_iter - Working state for the __ttm_pool_alloc() loop
>+ *
>+ * Bundles the immutable inputs and the mutable per-order state that the
>+ * allocation phase helpers share, so the main loop reads as a short sequence
>+ * of named phases rather than one deeply nested block.
>+ */
>+struct ttm_pool_alloc_iter {
>+	/* Immutable for the duration of the allocation. */
>+	struct ttm_pool *pool;
>+	struct ttm_tt *tt;
>+	const struct ttm_operation_ctx *ctx;
>+	struct ttm_pool_alloc_state *alloc;
>+	unsigned int beneficial_order;
>+	gfp_t gfp_flags;
>+
>+	/* Mutated as the loop walks the orders. */
>+	unsigned int order;
>+	enum ttm_caching page_caching;
>+	bool allow_pools;
>+	struct page *p;
>+};

Sashiko report suggest either not to use Kernel doc for the structure,
or add documentation for the fields.
With that taken care of,
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>

>+
>+/*
>+ * Acquire a single page for the current order, leaving it in @it->p (NULL on
>+ * failure). Tries a same-order pool page, then a fresh system allocation.
>+ */
>+static void ttm_pool_iter_acquire_page(struct ttm_pool_alloc_iter *it)
>+{
>+	struct ttm_pool_type *pt;
>+
>+	/* First, try to allocate a page from a pool if one exists. */
>+	it->p = NULL;
>+	pt = ttm_pool_select_type(it->pool, it->page_caching, it->order);
>+	if (!it->p && pt && it->allow_pools)
>+		it->p = ttm_pool_type_take(pt, ttm_pool_nid(it->pool));
>+
>+	/*
>+	 * If that fails or previously failed, allocate from system. Note that
>+	 * this also disallows additional pool allocations using write-back
>+	 * cached pools of the same order.
>+	 */
>+	if (!it->p) {
>+		it->page_caching = ttm_cached;
>+		it->allow_pools = false;
>+		it->p = ttm_pool_alloc_page(it->pool, it->gfp_flags, it->order,
>+					    it->ctx->beneficial_reclaim_backoff);
>+	}
>+}
>+
>+/*
>+ * The current order could not be satisfied. Lower it and retry, recording a
>+ * sub-optimal backing (so the driver can later re-defrag) when we drop below
>+ * the beneficial order.
>+ *
>+ * Returns 0 to retry the (lowered) order, or a negative errno.
>+ */
>+static int ttm_pool_iter_lower_order(struct ttm_pool_alloc_iter *it)
>+{
>+	if (!it->order)
>+		return -ENOMEM;
>+
>+	/*
>+	 * Failing to allocate at the device's beneficial order means we are
>+	 * about to back this object with a sub-optimal (smaller order) set of
>+	 * pages. Record it so the driver can later try to defragment the object
>+	 * back to beneficial order.
>+	 */
>+	if (it->beneficial_order && it->order == it->beneficial_order)
>+		it->tt->page_flags |= TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
>+
>+	it->order--;
>+	it->page_caching = it->tt->caching;
>+	it->allow_pools = true;
>+
>+	return 0;
>+}
>+
> static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> 			    const struct ttm_operation_ctx *ctx,
> 			    struct ttm_pool_alloc_state *alloc,
> 			    struct ttm_pool_tt_restore *restore)
> {
>-	const unsigned int beneficial_order = ttm_pool_beneficial_order(pool);
>-	enum ttm_caching page_caching;
>+	struct ttm_pool_alloc_iter it = {
>+		.pool = pool,
>+		.tt = tt,
>+		.ctx = ctx,
>+		.alloc = alloc,
>+		.beneficial_order = ttm_pool_beneficial_order(pool),
>+		.page_caching = tt->caching,
>+		.allow_pools = true,
>+	};
> 	gfp_t gfp_flags = GFP_USER;
> 	pgoff_t caching_divide;
>-	unsigned int order;
>-	bool allow_pools;
>-	struct page *p;
> 	int r;
>
> 	WARN_ON(!alloc->remaining_pages || ttm_tt_is_populated(tt));
>@@ -835,59 +917,28 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> 	else
> 		gfp_flags |= GFP_HIGHUSER;
>
>-	page_caching = tt->caching;
>-	allow_pools = true;
>-	for (order = ttm_pool_alloc_find_order(MAX_PAGE_ORDER, alloc);
>-	     alloc->remaining_pages;
>-	     order = ttm_pool_alloc_find_order(order, alloc)) {
>-		struct ttm_pool_type *pt;
>-
>-		/* First, try to allocate a page from a pool if one exists. */
>-		p = NULL;
>-		pt = ttm_pool_select_type(pool, page_caching, order);
>-		if (pt && allow_pools)
>-			p = ttm_pool_type_take(pt, ttm_pool_nid(pool));
>+	it.gfp_flags = gfp_flags;
>
>-		/*
>-		 * If that fails or previously failed, allocate from system.
>-		 * Note that this also disallows additional pool allocations using
>-		 * write-back cached pools of the same order. Consider removing
>-		 * that behaviour.
>-		 */
>-		if (!p) {
>-			page_caching = ttm_cached;
>-			allow_pools = false;
>-			p = ttm_pool_alloc_page(pool, gfp_flags, order,
>-						ctx->beneficial_reclaim_backoff);
>-		}
>-		/* If that fails, lower the order if possible and retry. */
>-		if (!p) {
>-			if (order) {
>-				/*
>-				 * Failing to allocate at the device's beneficial
>-				 * order means we are about to back this object
>-				 * with a sub-optimal (smaller order) set of
>-				 * pages. Record it so the driver can later try to
>-				 * defragment the object back to beneficial order.
>-				 */
>-				if (beneficial_order && order == beneficial_order)
>-					tt->page_flags |=
>-						TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
>-				--order;
>-				page_caching = tt->caching;
>-				allow_pools = true;
>-				continue;
>-			}
>-			r = -ENOMEM;
>-			goto error_free_all;
>+	for (it.order = ttm_pool_alloc_find_order(MAX_PAGE_ORDER, alloc);
>+	     alloc->remaining_pages;
>+	     it.order = ttm_pool_alloc_find_order(it.order, alloc)) {
>+		/* Acquire a page (pool / system) for this order. */
>+		ttm_pool_iter_acquire_page(&it);
>+		if (!it.p) {
>+			r = ttm_pool_iter_lower_order(&it);
>+			if (r)
>+				goto error_free_all;
>+			continue;
> 		}
>-		r = ttm_pool_page_allocated(pool, order, p, page_caching, alloc,
>-					    restore);
>+
>+		r = ttm_pool_page_allocated(pool, it.order, it.p,
>+					    it.page_caching, alloc, restore);
> 		if (r)
> 			goto error_free_page;
>
> 		if (ttm_pool_restore_valid(restore)) {
>-			r = ttm_pool_restore_commit(restore, tt->backup, ctx, alloc);
>+			r = ttm_pool_restore_commit(restore, tt->backup, ctx,
>+						    alloc);
> 			if (r)
> 				goto error_free_all;
> 		}
>@@ -903,7 +954,7 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> 	return 0;
>
> error_free_page:
>-	ttm_pool_free_page(pool, page_caching, order, p, false);
>+	ttm_pool_free_page(pool, it.page_caching, it.order, it.p, false);
>
> error_free_all:
> 	if (tt->restore)
>-- 
>2.34.1
>
