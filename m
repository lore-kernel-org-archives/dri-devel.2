Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A16606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AFhr9CRB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD3D310E2AB;
	Wed,  2 Dec 2026 06:07:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8986310E2AB;
 Wed,  2 Dec 2026 06:06:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796191620; x=1827727620;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=Szjp5Slu5LcYnnyREpPRg/WeS0raUSRKBfhtY4qIFjE=;
 b=AFhr9CRBmgLZEyODYsqLeF/TQj9FnWedvQARIYIdqyoWYV+CiBU/Urz3
 k20ToH+eHTmK0tQiW739JUbI9I9nnSbNNJcoIn3vUsX1bB5s0ROUz3Vvb
 4MQNMLGnhHQ6cJogSRB4CJsU81YXZwTBOcWIfwzZhG0VXY9FyMN9Qu9TI
 5lBdfSSWOOcc5trwtBeEAPuoS+C2ypo0AS0iuLdlwtpORTS+7vQGRg45R
 l3lzQilkLqwumY163pjHUxqtMvYHosrEvM6vfqolhLQQ61DbQlqYl1g04
 wccFdFe94zL2YXLr2JCNc0uCiA+Fo0XOOCgeZPItZD5vPMvemFTDt5KvP w==;
X-CSE-ConnectionGUID: l3d7oY8lR8+hzvDVes2gnQ==
X-CSE-MsgGUID: oADS0YBRT5y++YntMd7kUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5114702"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5114702"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:06:59 -0800
X-CSE-ConnectionGUID: jZNjFkgTRPaVywp20yUTcw==
X-CSE-MsgGUID: 3AP7BuZTSrG5GHq9jDwOog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4889471"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:06:58 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 22:02:52 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 22:02:52 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.65) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 22:02:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YXG0SOJgjb7PMotF3HUldleEkOm2CzXlgDbwHRazqlaNI2fvcJd+V42dEQaVSgqtNCtAHsdIYXWVmI+XOvaJDp37JZJGNAW4Nt+fhRa0hVAC4iwEFEe4pnl5c45G9Hnk32Ysyq6C/bKKIsSC1qMpK6zwP4r5I2NFDxJt4EWNQGvRBTNUu5NnnffTh0dePT1MTGvUrVhOLjhlkg8x7zzL9Ui9eA7og28DAoNN9yORCymfSF0MBM/TqIrDehRmvGN5JkSCYKC33SCziyUFLfScJPI9Df5rIxheywm/1F0rdKZCCqxITuJykQNGduL9QEN+rluephQVPrcd6KZhfc7wxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N2yY1MV3vPyufzIGWprTVvJOYSVtpdFjQAb+uHlpjy8=;
 b=wV5N95c9voBDV3tR65KyGBlfAqXFct7o3RJV/8xDupa2jbWbLxQofF2ROHbALUyuPEWSii5/bCKDNz8W3RH3JMlToOIg7n8lPoY66LBZ4YGxRvur+wCiaox4V7XDAyr67NgANMRsWnzuKRPDYLo6vhVmzSCemwbvUrLVT0Y0b7xp9e9PEc6fC+ZNiUmU0h8Xp+9CZ8s9s9gTlJC8SkQNkaYECnPK6xQXpFdmAg5QY7LJkhuIV2AtoJHnlWVXtw7oxXKRZaY4Ys93+0S1gxDfkmNTQxdJfDASnG64JYE5wQ9GnQi0LkDvstG0vM/XSyjZBJWDNW9SCTc6+5/0bUJzEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4677.namprd11.prod.outlook.com (2603:10b6:208:24e::23)
 by CH0PR11MB5236.namprd11.prod.outlook.com (2603:10b6:610:e3::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 06:02:47 +0000
Received: from MN2PR11MB4677.namprd11.prod.outlook.com
 ([fe80::5b69:f9a9:3a17:ceb9]) by MN2PR11MB4677.namprd11.prod.outlook.com
 ([fe80::5b69:f9a9:3a17:ceb9%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:02:47 +0000
Date: Tue, 1 Dec 2026 22:02:43 -0800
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
Subject: Re: [PATCH v4 03/33] drm/ttm: Record sub-optimal page order
 allocations in ttm_tt
Message-ID: <aw-0g3eaS8qXh54e@nvishwa1-desk>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-4-matthew.brost@intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201234915.3305331-4-matthew.brost@intel.com>
X-ClientProxiedBy: BY5PR20CA0015.namprd20.prod.outlook.com
 (2603:10b6:a03:1f4::41) To MN2PR11MB4677.namprd11.prod.outlook.com
 (2603:10b6:208:24e::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR11MB4677:EE_|CH0PR11MB5236:EE_
X-MS-Office365-Filtering-Correlation-Id: 6918d5db-f2ce-4bc0-3738-08df5039e37b
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|10067099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261009223327099003|261009221227099003|261009220027099003|261009223027099003|261009221727099003|11063799006|4143699003|5023799004|18002099003;
X-Microsoft-Antispam-Message-Info: UvB+CaOzF32t3/oAd7Mezw+/pNUNZDXN/PtzXgNBbBDJy9txCihuLaA/NKHLYgm+Stypbx1F/6whCP8YfRYiKDV0Sp4ca2QXDnUGIT3KrjVE0YzVNJK5uC+m6mJJ84K8xl82C/HxuqU39xsRrRUWScogFNw+tNp3oxSYyKLNbU9yIHCx0tKh+Wd/FQJs8vrHh2hZJjzj1AxDcazxEFBN2Ht47rrX392MLFSqU0dZsDvM3Cv0KAgjC6/AcTZCgezfWwFffPFFbt4/Q+0ChcNc6IT7G9pjP+/XD9Gh9Z7ZkvGnGsn9SV8Ezy5ghPcFxXfPhZDezv5owIOYqw25nzPqakpTO7cJ9s4KCX67Q6tMYYoKkZKlvZauwSVViLebex3KOB2+DZ9jvE9D3RHB3z5lFJDX80uWRIlU9vkJkafvt6dNYl1AbgzT/JpT5dbWaT72sft4M9awuyn7PLzPtkOUK/Eeh4GSxSTQN5yuOf1ywRxRYCWj+k9FdgnrpWyvY5nROB+1HY3cLZAowiBd5IgxjOxsfE8kvtmoppAZukgaVBjvjJJIp3S3jS3/zzGV5VlXmk/NSWdoJyn43uJyoa3cMJnn6F8j9QNwCHA5+km5qUjVlYiuS260IPvktwebjtmrb1PRXxAHe+wTutUQR0zGTOSbTYezUQuRVa53aSvytWc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR11MB4677.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261009223327099003)(261009221227099003)(261009220027099003)(261009223027099003)(261009221727099003)(11063799006)(4143699003)(5023799004)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?2VeFREQsJBLLRj+IBObu7nrbVxu1vROfNb2A6Za3fAo6kNCmn9m0uBCaNh?=
 =?iso-8859-1?Q?fEB27IkZEZA2fCn3E5HTUf1apBPCp59H9wYCfXyk3qgZ8wOrVrbI9PXzXv?=
 =?iso-8859-1?Q?k6Y7WNaAcwgOmvoLB5pLrIm+7rKNIsj6RrRGDoe7+U+vARGM8txg24bTNC?=
 =?iso-8859-1?Q?OT4cMsB1Y3gZezppTlHD1Qm53ckHQjlAE8KCg2LlPqIDR7kaf2eQOmlHa+?=
 =?iso-8859-1?Q?E/Gy3b5gRHlMOgs4Ik6czavPjWUbA7M/sWGNCoegMl5iJcsAHC4+7hwidm?=
 =?iso-8859-1?Q?pJ/rqzHMhtkiujaraE7nfo66gSNAYLqQVlJJvElBhVDAB6kVhSUwhnVnHh?=
 =?iso-8859-1?Q?nkpsg0Tcr8nXOp7f3VHKbrUIa6HnJkOsxePU4Ht3Ag6wPlQQivY6GrFAmp?=
 =?iso-8859-1?Q?oy9lY9etPI1iCn4hnKT3aDtCiOdcVzk3MU4sUX1XnEBRTg8/jwcdyVHqNB?=
 =?iso-8859-1?Q?UP2NrKPtV35lvPTXR7zTbUHX5TdJ7+VHYkVMyOOaWtVq5IMD8pzEvHEmm0?=
 =?iso-8859-1?Q?malu+7VTqNRuQbcauD+n1YmTMEy5NxKDFAdl0f1m+UcxozOGoatApJpdDg?=
 =?iso-8859-1?Q?9Dv4fs4aZuu9EpWzLd1Xk0nsJm96sD8RFp1/6yF/m9M2JE4Z5WxlhyPrjj?=
 =?iso-8859-1?Q?HlHqDbTrYv2qxEVoFxtcNwEHHd+taZAW3hOhLdaGmzMWzHGmcG8N8KARQ0?=
 =?iso-8859-1?Q?SX8LS5wBS+QzOBRo0O/S0n/8VQuzs2Vo2rUzvVYf3FFwufAgxQ7rsbGEZY?=
 =?iso-8859-1?Q?MZlN9R8khLHlrfD437o+EnHuJVN7vixnfYhyli7pJgJAp6tvcNLqS7MW06?=
 =?iso-8859-1?Q?9Oppf4WqYibJtT8JU/rdBi/qZXTdfoW2CUndRAe3+r27TP+TG0pGjiIA0D?=
 =?iso-8859-1?Q?1bnfc5IE4MwGk0DJDILsKhYFveNdYqKCGTUabZCvEjScq7QrknJpN5VqYU?=
 =?iso-8859-1?Q?VMvhsnrbcCNqxU3iEfM/D7lKbJaSKCBXyIOjqUt24TJL1uLUdEc1PaqVeN?=
 =?iso-8859-1?Q?okZ306HhphVbD1hK3J+LdhSoOJAWl2HjnZwuY2A4FVehWgfrWr+L0MmSSz?=
 =?iso-8859-1?Q?Bj0++BBjlPe6NH1SI07/iUk572IQnpIv7FY4k0I1tDSkxF17W2JhKyty8l?=
 =?iso-8859-1?Q?HUcVxEuiHLAlWnDpSdB+m5Ru09B5jLBNVslY1fS5O2Fqih2Cn7b7uL0nPG?=
 =?iso-8859-1?Q?Ib3xS9kMLOqksnkmLup9gBN1kcIzHX0XbA1FlCKOx6i2X+F4SzAwldYCS1?=
 =?iso-8859-1?Q?q8SmU8QqQD1UlJr0SXDG7K73P3xiYPe8ytQqPh38M0XGH0WQ7nx59OUxt8?=
 =?iso-8859-1?Q?DmPgxtCM94b67sXemQDdrr0Zg3wsyUcB4fLf3kA6gwTSc3Af6TLMHTlbDQ?=
 =?iso-8859-1?Q?ElqzguQdZaN+uPB5zIUyXnY4X93oY09XnDHdbRhR2mLqq1Bcf4wPw+kfbr?=
 =?iso-8859-1?Q?ZOPm8bKu2C9b9UgmJXKg8jtsnra3skjq0TNSTmEOel1D9pgiiYzZEh+fTt?=
 =?iso-8859-1?Q?3is26b3HSL3+DnEZ3tN/ADtYHMoSXPLeMiH0mbzyUIFBphFU9n9P2y3I3C?=
 =?iso-8859-1?Q?ofX+9APaz01AlHQUavCa8YlR3iBj85zjn20t8mpSzYTuL3ZUanPDZIXtDz?=
 =?iso-8859-1?Q?jnPX1Gf9sLF0Shm9i44OVR6QfzgMjPS1NCJquv1biUMdGems2rK61IfVYF?=
 =?iso-8859-1?Q?i3qOa2dDrsGGKQg1q5pHJvfBPUvwJXKNOTymfDSwetIVVmGSDMyoXTXWCm?=
 =?iso-8859-1?Q?HiNF+8y42lYqLp994pJBoIkc/6nzK2QHw1KQrk4MBMdzO8SGYzsJlb9BVJ?=
 =?iso-8859-1?Q?YRAsZnSWAweft+R46nlf63T2I8FUHfOgDYDC2E+2KuvDpD9qDRNt?=
X-Exchange-RoutingPolicyChecked: JwU3dpm92BcEHFANLvPIsJBu4RFaJdHTsUhsnuHFCeEOzC9N+wBAETDEaS7iCzX25vyLLoCc4HXyByd+n9AQN4/axK22UFP38kgxPHwSwrpxnFEBZ/p1393X3cElCujYv+v6YcvDmDlIlREg4Mc41KekzjLZWXH0uDanD3h8n1b4v6KtIqdGP1W/QfisEcDeSWiRJ7mEDoWBgUnMhLPJ4lrhK1BLEk3GE4cH5jcnhEA+ZC1Snkr7E1zQLQHIUBT6jU5cOdmCHTTuFZSSbC15yqDB8kMwHGlnkHk3At1i4iTU3wS41YhX9RoVdD2Em8vi2u/A/CzlrkPgmzQz8H6BmQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6918d5db-f2ce-4bc0-3738-08df5039e37b
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4677.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:02:47.1014 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pXj5WQ4X0SxGQTbNHhucHntEGM3nyagyLncv6NWr68/rDznDwPi1wkcPbIesbgSwk9iG8qrkIEXzAuu4gawLC3YKBlOKC1OE59qSOWv9UuKaLV2V/VXtINl9CB+fWbGW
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

On Tue, Dec 01, 2026 at 03:48:45PM -0800, Matthew Brost wrote:
>When __ttm_pool_alloc() fails to allocate a chunk at the device's
>beneficial order and falls back to a smaller order, the object ends up
>backed by a sub-optimal set of pages. Nothing currently records this, so
>a driver has no way to know an object would benefit from being re-backed
>with beneficial-order pages later.
>
>Add TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED to struct ttm_tt page_flags,
>cleared at the start of every fresh allocation (in both ttm_pool_alloc()
>and ttm_pool_restore_and_alloc()). Set it in __ttm_pool_alloc() when an
>allocation at exactly the beneficial order fails before dropping to a
>lower order.
>
>Drivers can use this hint to queue the buffer object for later
>defragmentation.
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

Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>

>---
> drivers/gpu/drm/ttm/ttm_pool.c | 13 +++++++++++++
> include/drm/ttm/ttm_tt.h       | 24 +++++++++++++++++++++++-
> 2 files changed, 36 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
>index c6fbcdba9bdb..e06bd3cf6855 100644
>--- a/drivers/gpu/drm/ttm/ttm_pool.c
>+++ b/drivers/gpu/drm/ttm/ttm_pool.c
>@@ -812,6 +812,7 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> 			    struct ttm_pool_alloc_state *alloc,
> 			    struct ttm_pool_tt_restore *restore)
> {
>+	const unsigned int beneficial_order = ttm_pool_beneficial_order(pool);
> 	enum ttm_caching page_caching;
> 	gfp_t gfp_flags = GFP_USER;
> 	pgoff_t caching_divide;
>@@ -862,6 +863,16 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> 		/* If that fails, lower the order if possible and retry. */
> 		if (!p) {
> 			if (order) {
>+				/*
>+				 * Failing to allocate at the device's beneficial
>+				 * order means we are about to back this object
>+				 * with a sub-optimal (smaller order) set of
>+				 * pages. Record it so the driver can later try to
>+				 * defragment the object back to beneficial order.
>+				 */
>+				if (beneficial_order && order == beneficial_order)
>+					tt->page_flags |=
>+						TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
> 				--order;
> 				page_caching = tt->caching;
> 				allow_pools = true;
>@@ -926,6 +937,7 @@ int ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> 	if (WARN_ON(ttm_tt_is_backed_up(tt)))
> 		return -EINVAL;
>
>+	tt->page_flags &= ~TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
> 	ttm_pool_alloc_state_init(tt, &alloc);
>
> 	return __ttm_pool_alloc(pool, tt, ctx, &alloc, NULL);
>@@ -958,6 +970,7 @@ int ttm_pool_restore_and_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> 	if (!restore) {
> 		gfp_t gfp = GFP_KERNEL | __GFP_NOWARN;
>
>+		tt->page_flags &= ~TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
> 		ttm_pool_alloc_state_init(tt, &alloc);
> 		if (ctx->gfp_retry_mayfail)
> 			gfp |= __GFP_RETRY_MAYFAIL;
>diff --git a/include/drm/ttm/ttm_tt.h b/include/drm/ttm/ttm_tt.h
>index 406437ad674b..ce7533677d77 100644
>--- a/include/drm/ttm/ttm_tt.h
>+++ b/include/drm/ttm/ttm_tt.h
>@@ -90,6 +90,14 @@ struct ttm_tt {
> 	 * TTM_TT_FLAG_BACKED_UP: TTM internal only. This is set if the
> 	 * struct ttm_tt has been (possibly partially) backed up.
> 	 *
>+	 * TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED: Set by the TTM pool allocator
>+	 * when at least one chunk that could have been allocated at the pool's
>+	 * beneficial order had to fall back to a smaller order. This indicates
>+	 * that a sub-optimal set of pages was chosen for this object, and can
>+	 * be used by drivers to queue the buffer object for later
>+	 * defragmentation. Drivers should access this via the
>+	 * ttm_tt_is_beneficial_order_failed() helper.
>+	 *
> 	 * TTM_TT_FLAG_PRIV_POPULATED: TTM internal only. DO NOT USE. This is
> 	 * set by TTM after ttm_tt_populate() has successfully returned, and is
> 	 * then unset when TTM calls ttm_tt_unpopulate().
>@@ -101,8 +109,9 @@ struct ttm_tt {
> #define TTM_TT_FLAG_EXTERNAL_MAPPABLE	BIT(3)
> #define TTM_TT_FLAG_DECRYPTED		BIT(4)
> #define TTM_TT_FLAG_BACKED_UP	        BIT(5)
>+#define TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED	BIT(6)
>
>-#define TTM_TT_FLAG_PRIV_POPULATED	BIT(6)
>+#define TTM_TT_FLAG_PRIV_POPULATED	BIT(7)
> 	uint32_t page_flags;
> 	/** @num_pages: Number of pages in the page array. */
> 	uint32_t num_pages;
>@@ -179,6 +188,19 @@ static inline void ttm_tt_clear_backed_up(struct ttm_tt *tt)
> 	tt->page_flags &= ~TTM_TT_FLAG_BACKED_UP;
> }
>
>+/**
>+ * ttm_tt_is_beneficial_order_failed() - Whether the tt is backed at a
>+ * sub-optimal page order
>+ * @tt: The struct ttm_tt.
>+ *
>+ * Return: true if the pool allocator had to fall back below the pool's
>+ * beneficial order when backing this tt, false otherwise.
>+ */
>+static inline bool ttm_tt_is_beneficial_order_failed(const struct ttm_tt *tt)
>+{
>+	return tt->page_flags & TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
>+}
>+
> /**
>  * ttm_tt_create
>  *
>-- 
>2.34.1
>
