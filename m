Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE315606A686
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 00:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T/97Y1BE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20E6210EB37;
	Tue,  8 Dec 2026 00:39:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4778F10EB37;
 Tue,  8 Dec 2026 00:39:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796690350; x=1828226350;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=ZsnxgUnGV9aPPzPz0C+Qme4Pd/4hsOYVGaGIr2ESiu0=;
 b=T/97Y1BEzWy+f2FVy7D3jHNJIAjKE/ZuVX8J6Vumv844d/+muhKgnylh
 EB0GtUQJ4lPwSL4dKEyuqjd/HhZYt6TVPSwVQg1/uZL+2bNcC3pV1iAkk
 GC05vb/ksIx4oLJecQsVu6zkk94FF5f/9fGdXkXmojXTZRaAG9nuCdYE8
 P9frHfZzNUnstdBEBv7UQxm322S8yrTWnnHOJ8Owa7dYZ2mlcV8xeIkDm
 fizyypmNc4NxnuAlPC6AJ1ZH7XprwgDz/oHuFQ5Tx0y8BRriw9OpURPhj
 7JUYu9U/c+7nIkddPczvWFmJzaWPIyGFewpBjOu6D7H38MXln/Kx//WJQ g==;
X-CSE-ConnectionGUID: cG+PqIZcS/qqLqBgwRwj3w==
X-CSE-MsgGUID: A7jrFrGbQR2hGzMMMTWSXw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5543390"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5543390"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 16:39:07 -0800
X-CSE-ConnectionGUID: H9SO4lYCSMmjfoMWJGz7jg==
X-CSE-MsgGUID: jNiLkV3VQZyQ+DRif1DIpQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14626775"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 16:39:07 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 16:39:06 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 16:39:06 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.17) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 16:39:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kiUyEVB6xZ8CoGqggvMjLr92EDJtkhoqZZVMU4jJDkQ9kbx0oSLD4QdJDlSwopGtQgPEK/RLl5YqJE2WbB1XoApnOvK87ku9o95ifW63I4q096yjMOiLAv0qLyJgsqmxphbryPcTp2zpueT7E7GPyYwtrNlnJI86unwhzUyvcZJI0RJFa4Ml+OY8Uiy+w37VImXrZ/Z2sl+F0CSABle42ECwqLS6aDDbQVTzhDe2dJUyBx7PVem94jUy9Hij0wkouQJUBafSnzj/TuG2LctQ9fyPF4/il7b70cSwjE6v5mW5ApnUHdmKts+wdsJQWEp8cmp+jb96LOcp9rCFYuASaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=74j/yPjLaZf5XPDbsHdtgJgNfeXdqGmXpROjOriWDoo=;
 b=iym6wnuCzw9g5/Ta93pmI5zA7QHE5bOjO/Y6dpoCwUDN+phsiQ6Q9c8YKvuCw5h5xjMdlOAOa7D+Vi9RTyiP3LCmEndd/Ggy+5rkO4nCi2OEeF6nWnC89plr0jiAK9/OAcJQySNQF4nTmQzXM+wAWV83frpc7F613vA0b+/ZlWnC8RbfYFx6moE5Oo3m2rifJb6c+HvnJ3z1EW34pAA0+PwI/GNmLdqZqvQBiQ/+kAGOCwLLYUukOwsMOSTlqgCW5coNCX/RiRV611wPAdAZGctSZ1YYns5JN8L08PuFkXRvZ9CRC2RKRSA9jDkZzy/eNlKRoixlxm+GnVkZ5MDytQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by DS6PR11MB458385.namprd11.prod.outlook.com (2603:10b6:8:499::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:39:04 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 00:39:04 +0000
Date: Mon, 7 Dec 2026 16:39:01 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Natalie Vock <nat@pixelcluster.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>, "Arun
 Pravin" <arunpravin.paneerselvam@amd.com>, Matthew Auld
 <matthew.auld@intel.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, <linux-kernel@vger.kernel.org>, Thomas
 =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>, "Niranjana
 Vishwanathapura" <niranjana.vishwanathapura@intel.com>
Subject: Re: [PATCH v6 04/35] drm/ttm: Introduce ttm_pool_alloc_iter for
 __ttm_pool_alloc()
Message-ID: <axdRpZWqlBQ4VQav@gsse-cloud1.jf.intel.com>
References: <20261203202352.4153159-1-matthew.brost@intel.com>
 <20261203202352.4153159-5-matthew.brost@intel.com>
 <PHvoYfH5RmO1pJSdg2Sx6g@pixelcluster.dev>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <PHvoYfH5RmO1pJSdg2Sx6g@pixelcluster.dev>
X-ClientProxiedBy: MW4PR03CA0072.namprd03.prod.outlook.com
 (2603:10b6:303:b6::17) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|DS6PR11MB458385:EE_
X-MS-Office365-Filtering-Correlation-Id: 64cb5236-67d2-4bd0-eb62-08df54c3a8e3
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|7416014|1800799024|11063799006|4143699003|261009221227099003|261009221727099003|261009223327099003|261009220027099003|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: ZgZWbNBZHPq8KodQEk7ijH+ShKfWidlyjUCJ6Mxup1p91U6WjFoEq/7jZoxpPgQ2DNXBBldnk3TKoJU3ELXSQy/z3yNnifTZh3d8GSu0GQqg2+0qjbsyS/XkLgSjMutJNr60/3uZB1tFlOcq2FjwJj/saaAkAOI87PpMKBbd1Skxr1H2BtKTv9iDKntdHmtoLKDH1Xdh8xxe3+g1vp9TEAr28CvbwjngLTtPISuzCJ5ldKOU7p2ETeVYNT0DJGRNmMrFiyd6tnAVxgLopPHiymOX5V2C6lsHozA/rISlLCnrzOLk1D0nCyXP1PFw6oAm7WcFxD4UEDPzF0o4iu6NdiBbeP2zM1MC98bIhPr+2VfCjC2vQ7BWKwETLsl7hkkdcsm+iEGT5UuvGr1i+yLyJJ9y5ZCtXir8u36lc/WLnaeMyf0DiopW83lwJ6LUVe30lg9eVVcqviOEDWgo8SoCgxleaCJsXM2FGU8Xlr5QHD+PCDGjkHGYvtF608ofbpPsdIn4Ru+XztVF4Cnf5joqeZq3wUwSjtQ8xy962BHmGBQ+YAZ5pS8bQ7PzZiqKvHgKBO7cPgWIFfDkUWfgDQJd0MMs+AIHvZE7XVAwjg4CyUhjyD538ezVh3Nv8qHVt7pG8vY5u/FaTIEAWilbv4dFigBgEk0Yn6lcE9J0DK2yNjM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(4143699003)(261009221227099003)(261009221727099003)(261009223327099003)(261009220027099003)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?Own0WgKmn6oE7fLtdibh2wOc5pzC/CnH7LiQ/TsDe61crQgDX9EamMUkNH?=
 =?iso-8859-1?Q?xHNNo7IEwHSCLTK7/5lyrqVc9hPoAwb7ggVp1j0+RfoPOd02u1qt2ajlw4?=
 =?iso-8859-1?Q?47c7syQrY8ydACT2JG7qYvSdFRmYEIQW+AJm//HYuzct44cSjvvzXZ2OGC?=
 =?iso-8859-1?Q?RB5x2jfC/QTegB+nFv0pXtYU6wWPpNSaRbCIc0czncUYvZDtImcy2w/tUF?=
 =?iso-8859-1?Q?WSWyyxQVBgmZcotwfLnFyTE4b5/ElUrhLHm41uD/5vFVV87iQMcIC6fBqF?=
 =?iso-8859-1?Q?b/jhEfUs8y+1Q6okec1xkwq+d56J+GLgMsGkUmQCKyXUYAPfzvigBl5i4N?=
 =?iso-8859-1?Q?OOlqHKUlqIuBZaxACICYQo0v6/H8mtREENr50GY5JRBkGUGh4xsll0f4xo?=
 =?iso-8859-1?Q?+WnVFo6CrGI097hgrm5iWv9Fitoe3MSfAEqAjX0EGPaoN5+/mjSvzLnP+d?=
 =?iso-8859-1?Q?DXBEaiY7FgQH5aHwHQzgN9gFvOSEVVCV0xjPfYjUqvYl2DfcDQEPW0ZWz9?=
 =?iso-8859-1?Q?OskYttJ2fGjN+ehruiWWUgJOy3MDTxwmLh/dj2BkyKdh9MIzHjSWGYxd+s?=
 =?iso-8859-1?Q?TLHtX29ySfKBIe4QoZt04+V81Az6RNDlnqWSdwYGS05oAVwTVKYmkcMOVt?=
 =?iso-8859-1?Q?zfrnY5S4zN3P+WDgPcZhb9h709VGvowIJLM0YZxyAXFE/JoVLeqtpAgNDC?=
 =?iso-8859-1?Q?mqmtIaQI0p/BysaS17oy84z0fWnlN1hQTpGFw5KfpPAmDoCHtjlo7LdzmR?=
 =?iso-8859-1?Q?FBHXa+Ig7jU6jKX+FvRrA4NlR1Dw76vlQ1oMdzvnwtbaiqxm+jgielS/Q5?=
 =?iso-8859-1?Q?DuC3f4ldMxPMCw0a0B/Ki0XMlIFpBRqpzzyWiEADYCYpNoYn5AYR26PoWf?=
 =?iso-8859-1?Q?8+abR8csbg4wOVkOpxJ2Tr0VFFGT7hUdZDv/DSTd/z973WArcjcqGT5dAJ?=
 =?iso-8859-1?Q?nzqTaiiNDXrVoI0U44xp7XW4APR8Wv2viYf8OfkfqTpGnWkE7K9n9FymO7?=
 =?iso-8859-1?Q?nnVgn5BmEPstv1NR6A/MtR8qfVveleNiMmZSuFH8aLrPypQd/JUttTIzB3?=
 =?iso-8859-1?Q?J1Kb3NNoqQkZNy7D03vTO22ML/HLOYr1IhrOJxwBXNfFe7oorJwvQ5B5u3?=
 =?iso-8859-1?Q?c2mAv62GmgITNizvThy/35z5RfRIZkhy3Ny875DbGXY5m9aBY18dsKqS4g?=
 =?iso-8859-1?Q?n1Fk7Rma3ot1U+9xGKWqrV7kVXk57oiM0E7f/R0/GW5m6dw7F9nDzjkq9P?=
 =?iso-8859-1?Q?0HJPyLVJiDUCBIQtkuL3pZdxwUywSl1XjiCqVaTL+YlwBUI9/kmMhZEoCA?=
 =?iso-8859-1?Q?y/eM7r3m7UPkrz9PCTCRxDVWS4Acp8mGNkyEye+H7gZEtXLmXECBzetuU4?=
 =?iso-8859-1?Q?qHZl/MH4celHETNIlpbahn3FDlCNu8zEXaHPCV/4eYcVjg8nxQHGQKQAnK?=
 =?iso-8859-1?Q?Y3hDjhPCpdpV+B9qjcC5O0R4hBZL7JZnWmZaycEPvkBBzzLBjWP/b5l3yR?=
 =?iso-8859-1?Q?Q78o8p1PBvrbBrJozrzpGi3RKUlMFxJJRWLPlKUbic106QzO7tKKwkE9bk?=
 =?iso-8859-1?Q?KHQWvv9T/ZFmCBQRHTty3IP/lY87qE7Tc4cvsltso4lQbK0CU9iMJTfJ1D?=
 =?iso-8859-1?Q?aElB34Ia9pJ3Ten9IV5PFfz8CSa2KGGKENlVuSpfnTXPDZGxcQMg4iNRIP?=
 =?iso-8859-1?Q?cKVS+m1W2D9V4JRtckN2fbKXX0lfaLrvlHxBqws+K/Zcyw/Wxk/acK0b3/?=
 =?iso-8859-1?Q?VosO8lAylHf4zAFPzKMHT+fHH8brlXpyhUCPmFE0pdRTsgb6y5afBo8Zc3?=
 =?iso-8859-1?Q?Dag3QzywGQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: DfPhDeHEix7IJqfZXtFi4CupbL4Xuq8/2/zoEL+7yCDfgyFFgfVgyfi5m5Sv6O0GOO5nPTwrkqQDLEmSxUdfdIq51IvTQ+/AEUOlFcLPMaSo1SI6QHHYRvN1XBuxkfYcldweckfpO1D1/R48rUVuLgQIBSgMR55ZCEKCPC4dpwDYJ56axpmgPQAjxlxUQ0NSSlmEPZvW0i7R+CwPEtEr/d/aJPfEbI5rv4ZwM+mwm/X5uHERnndXQMTP3bdV62Qwgj1y5+vHzFNISIFrqDHFdkamDWZYdsriOUv0n6J/lTC0NEdyTxBceembcvlL8bEVOy0BzG+nVZBVabkmg4o0eQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 64cb5236-67d2-4bd0-eb62-08df54c3a8e3
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:39:04.1252 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2lpbRTr0Ji3WNZ8OP/JBaF5elZ27aBiRttc7CS3SVGAcWpr3d3+z5Y4Y/eoDeQMbHPhE1G+yoRbNHgP27uJpDg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB458385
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

On Fri, Dec 04, 2026 at 02:39:19PM +0100, Natalie Vock wrote:
> On Thursday, 3 December 2026 21:23 Matthew Brost wrote:
> > __ttm_pool_alloc() walks the page orders in a single loop whose body is
> > about to grow several defragmentation phases (reusing old pages, a move
> > budget, out-of-lock preallocation and fault injection). Left inline these
> > interleave into one deeply nested block of gotos and combinatorial
> > conditionals that is hard to follow and extend.
> > 
> > Factor the loop's working state into a struct ttm_pool_alloc_iter and
> > pull the per-order page acquisition and order-fallback into small phase
> > helpers, so the main loop reads as a short sequence of named steps. This
> > is a pure refactor with no functional change; subsequent patches extend
> > the iterator with their defrag phases rather than nesting more logic into
> > the loop.
> > 
> > v4:
> >  - Drop restore field from iterator (Niranjana)
> > v5:
> >  - Drop kernel style comment (Sashiko)
> > 
> > Cc: Carlos Santa <carlos.santa@intel.com>
> > Cc: Ryan Neph <ryanneph@google.com>
> > Cc: Natalie Vock <nat@pixelcluster.dev>
> > Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
> > Cc: Matthew Auld <matthew.auld@intel.com>
> > Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
> > Cc: Maxime Ripard <mripard@kernel.org>
> > Cc: Thomas Zimmermann <tzimmermann@suse.de>
> > Cc: David Airlie <airlied@gmail.com>
> > Cc: Simona Vetter <simona@ffwll.ch>
> > Cc: dri-devel@lists.freedesktop.org
> > Cc: linux-kernel@vger.kernel.org
> > Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> > Signed-off-by: Matthew Brost <matthew.brost@intel.com>
> > Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
> > ---
> >  drivers/gpu/drm/ttm/ttm_pool.c | 157 ++++++++++++++++++++++-----------
> >  1 file changed, 104 insertions(+), 53 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
> > index e06bd3cf6855..a053d78191f6 100644
> > --- a/drivers/gpu/drm/ttm/ttm_pool.c
> > +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> > @@ -807,18 +807,100 @@ static unsigned int ttm_pool_alloc_find_order(unsigned int highest,
> >  	return min_t(unsigned int, highest, __fls(alloc->remaining_pages));
> >  }
> >  
> > +/*
> > + * struct ttm_pool_alloc_iter - Working state for the __ttm_pool_alloc() loop
> > + *
> > + * Bundles the immutable inputs and the mutable per-order state that the
> > + * allocation phase helpers share, so the main loop reads as a short sequence
> > + * of named phases rather than one deeply nested block.
> > + */
> > +struct ttm_pool_alloc_iter {
> > +	/* Immutable for the duration of the allocation. */
> > +	struct ttm_pool *pool;
> > +	struct ttm_tt *tt;
> > +	const struct ttm_operation_ctx *ctx;
> > +	struct ttm_pool_alloc_state *alloc;
> > +	unsigned int beneficial_order;
> > +	gfp_t gfp_flags;
> > +
> > +	/* Mutated as the loop walks the orders. */
> > +	unsigned int order;
> > +	enum ttm_caching page_caching;
> > +	bool allow_pools;
> > +	struct page *p;
> 
> Bit nitpicky, but I'd leave the struct page out of the iterator.
> Its value is temporary for an iteration, and each iteration overwrites
> the value with a new page.
> 
> Then ttm_pool_iter_acquire_page returns the page directly, which we can use to
> make the control flow a bit clearer.
> 

I agree that will look better. Let me rework this.

Matt

> > +};
> > +
> > +/*
> > + * Acquire a single page for the current order, leaving it in @it->p (NULL on
> > + * failure). Tries a same-order pool page, then a fresh system allocation.
> > + */
> > +static void ttm_pool_iter_acquire_page(struct ttm_pool_alloc_iter *it)
> 
> static struct page *ttm_pool_iter_acquire_page(struct ttm_pool_alloc_iter *it)
> 
> > +{
> > +	struct ttm_pool_type *pt;
> 
> 	struct page *p;
> > +
> > +	/* First, try to allocate a page from a pool if one exists. */
> > +	it->p = NULL;
> > +	pt = ttm_pool_select_type(it->pool, it->page_caching, it->order);
> > +	if (!it->p && pt && it->allow_pools)
> > +		it->p = ttm_pool_type_take(pt, ttm_pool_nid(it->pool));
> 
> 	if (pt && it->allow_pools) {
> 		p = ttm_pool_type_take(pt, ttm_pool_nid(it->pool));
> 		if (p)
> 			return p;
> 	}
> 
> > +
> > +	/*
> > +	 * If that fails or previously failed, allocate from system. Note that
> > +	 * this also disallows additional pool allocations using write-back
> > +	 * cached pools of the same order.
> > +	 */
> > +	if (!it->p) {
> > +		it->page_caching = ttm_cached;
> > +		it->allow_pools = false;
> > +		it->p = ttm_pool_alloc_page(it->pool, it->gfp_flags, it->order,
> > +					    it->ctx->beneficial_reclaim_backoff);
> > +	}
> 
> 	it->page_caching = ttm_cached;
> 	it->allow_pools = false;
> 	return ttm_pool_alloc_page(it->pool, it->gfp_flags, it->order,
> 				    it->ctx->beneficial_reclaim_backoff);
> 
> Natalie
> 
> > +}
> > +
> > +/*
> > + * The current order could not be satisfied. Lower it and retry, recording a
> > + * sub-optimal backing (so the driver can later re-defrag) when we drop below
> > + * the beneficial order.
> > + *
> > + * Returns 0 to retry the (lowered) order, or a negative errno.
> > + */
> > +static int ttm_pool_iter_lower_order(struct ttm_pool_alloc_iter *it)
> > +{
> > +	if (!it->order)
> > +		return -ENOMEM;
> > +
> > +	/*
> > +	 * Failing to allocate at the device's beneficial order means we are
> > +	 * about to back this object with a sub-optimal (smaller order) set of
> > +	 * pages. Record it so the driver can later try to defragment the object
> > +	 * back to beneficial order.
> > +	 */
> > +	if (it->beneficial_order && it->order == it->beneficial_order)
> > +		it->tt->page_flags |= TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
> > +
> > +	it->order--;
> > +	it->page_caching = it->tt->caching;
> > +	it->allow_pools = true;
> > +
> > +	return 0;
> > +}
> > +
> >  static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> >  			    const struct ttm_operation_ctx *ctx,
> >  			    struct ttm_pool_alloc_state *alloc,
> >  			    struct ttm_pool_tt_restore *restore)
> >  {
> > -	const unsigned int beneficial_order = ttm_pool_beneficial_order(pool);
> > -	enum ttm_caching page_caching;
> > +	struct ttm_pool_alloc_iter it = {
> > +		.pool = pool,
> > +		.tt = tt,
> > +		.ctx = ctx,
> > +		.alloc = alloc,
> > +		.beneficial_order = ttm_pool_beneficial_order(pool),
> > +		.page_caching = tt->caching,
> > +		.allow_pools = true,
> > +	};
> >  	gfp_t gfp_flags = GFP_USER;
> >  	pgoff_t caching_divide;
> > -	unsigned int order;
> > -	bool allow_pools;
> > -	struct page *p;
> >  	int r;
> >  
> >  	WARN_ON(!alloc->remaining_pages || ttm_tt_is_populated(tt));
> > @@ -835,59 +917,28 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> >  	else
> >  		gfp_flags |= GFP_HIGHUSER;
> >  
> > -	page_caching = tt->caching;
> > -	allow_pools = true;
> > -	for (order = ttm_pool_alloc_find_order(MAX_PAGE_ORDER, alloc);
> > -	     alloc->remaining_pages;
> > -	     order = ttm_pool_alloc_find_order(order, alloc)) {
> > -		struct ttm_pool_type *pt;
> > -
> > -		/* First, try to allocate a page from a pool if one exists. */
> > -		p = NULL;
> > -		pt = ttm_pool_select_type(pool, page_caching, order);
> > -		if (pt && allow_pools)
> > -			p = ttm_pool_type_take(pt, ttm_pool_nid(pool));
> > +	it.gfp_flags = gfp_flags;
> >  
> > -		/*
> > -		 * If that fails or previously failed, allocate from system.
> > -		 * Note that this also disallows additional pool allocations using
> > -		 * write-back cached pools of the same order. Consider removing
> > -		 * that behaviour.
> > -		 */
> > -		if (!p) {
> > -			page_caching = ttm_cached;
> > -			allow_pools = false;
> > -			p = ttm_pool_alloc_page(pool, gfp_flags, order,
> > -						ctx->beneficial_reclaim_backoff);
> > -		}
> > -		/* If that fails, lower the order if possible and retry. */
> > -		if (!p) {
> > -			if (order) {
> > -				/*
> > -				 * Failing to allocate at the device's beneficial
> > -				 * order means we are about to back this object
> > -				 * with a sub-optimal (smaller order) set of
> > -				 * pages. Record it so the driver can later try to
> > -				 * defragment the object back to beneficial order.
> > -				 */
> > -				if (beneficial_order && order == beneficial_order)
> > -					tt->page_flags |=
> > -						TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
> > -				--order;
> > -				page_caching = tt->caching;
> > -				allow_pools = true;
> > -				continue;
> > -			}
> > -			r = -ENOMEM;
> > -			goto error_free_all;
> > +	for (it.order = ttm_pool_alloc_find_order(MAX_PAGE_ORDER, alloc);
> > +	     alloc->remaining_pages;
> > +	     it.order = ttm_pool_alloc_find_order(it.order, alloc)) {
> > +		/* Acquire a page (pool / system) for this order. */
> > +		ttm_pool_iter_acquire_page(&it);
> > +		if (!it.p) {
> > +			r = ttm_pool_iter_lower_order(&it);
> > +			if (r)
> > +				goto error_free_all;
> > +			continue;
> >  		}
> > -		r = ttm_pool_page_allocated(pool, order, p, page_caching, alloc,
> > -					    restore);
> > +
> > +		r = ttm_pool_page_allocated(pool, it.order, it.p,
> > +					    it.page_caching, alloc, restore);
> >  		if (r)
> >  			goto error_free_page;
> >  
> >  		if (ttm_pool_restore_valid(restore)) {
> > -			r = ttm_pool_restore_commit(restore, tt->backup, ctx, alloc);
> > +			r = ttm_pool_restore_commit(restore, tt->backup, ctx,
> > +						    alloc);
> >  			if (r)
> >  				goto error_free_all;
> >  		}
> > @@ -903,7 +954,7 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> >  	return 0;
> >  
> >  error_free_page:
> > -	ttm_pool_free_page(pool, page_caching, order, p, false);
> > +	ttm_pool_free_page(pool, it.page_caching, it.order, it.p, false);
> >  
> >  error_free_all:
> >  	if (tt->restore)
> > 
> 
> 
> 
> 
