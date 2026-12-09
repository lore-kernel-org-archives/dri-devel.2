Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B15B606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 23:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kypF+/BF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7861D10EC1D;
	Wed,  9 Dec 2026 23:42:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FC8B10EC1D;
 Wed,  9 Dec 2026 23:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796859745; x=1828395745;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=df6Rw8GxaQ/ZFpyeNrD6HvjVkWj90xz5V4or2vygdas=;
 b=kypF+/BFMKTletZu/3VlEcsMcHjYh0xaGwIEtyaWsQmfgdXAiiqfIX94
 0KmdsNFNAnrC9Cpwxqpu4wuha6LIrGNVGA1Rhpr0iYe32ORE0JBfJvqSk
 qno3XlZa2vNgOibUQjkN8seqAbD/8eNTMzY/Z22fF56HQzAg1jrAZDTgW
 cm2l7Ultvkz37SrWPEUVG3N37i2z1tP3U9Wn08g2Jkgx7CBaM1zVNahh0
 LhagODcJY7FPxRgnFwPFv44VIWvvjLyl5O1ZlyAY5DClaX7dER4u5UskJ
 jz5Sn1qi4pk0yRyX+bDmzhvHIcWiDtHcUoyXd56zqSqrAe3I5sqDWlf7K A==;
X-CSE-ConnectionGUID: 4wjRMWlNT722bH1vzSF/SA==
X-CSE-MsgGUID: GlhuK6rCR16LTacp40CExQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5958835"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5958835"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 15:42:24 -0800
X-CSE-ConnectionGUID: wmnw3pWwSm+te3HgRl0XxQ==
X-CSE-MsgGUID: FTCC+J+qRnmUAvpsY2KqZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15450328"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 15:42:25 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 15:42:24 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 15:42:24 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.20)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 15:42:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ytPLEUVVXYcTqIqWq1oemk884cL1IjRJh+OPGGSfHEkg/kOgbFBvRgNt0mo1D/Zmxrin3Vkfs4lFOXyLQx7BsdFStDKZjeennTsenFUDkySoOS9nVa0e5Q1bvTjgpM5mr+OHOa+0VwVP0YgwzhfTWM04UxlbEi9onXsWoHQEp/qWXiwUSMDnIHtq04m8+2iEfzeTVIlW0B0DQC127cvESsBDlsjC0GYW/aqozCBhaAQQ1ON9HsZPZLNPu5zm0yTEyVD6vLFut4zwk/JGAn42WXLv51enZZE/hQCjIm7Zz7A/21WbHZ6tBsuE9POdsicW+vwE1+wuZ5vqwKirMtQPnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CXpf1uOEmpeE0P4TUlcNc5/J9/MoBj+4f6oOYv6vyWs=;
 b=FNKsuisr+z60j//I4v1PWVZNCnqIQJ7pFi/4RiRGZwlbMNFVCMoFxiyc34N7lSyjNJvnwHj+e5LD6L8h/8Ql0ExL9fwUGBy2kUmPkao2WA87012fXznYHwMMuaeAGy8qktqioetAJqWi95mP9+wl4E5AuysAx6xvIobekebFeElud/yt21RkF8u2PzXMZV9uMdGAP3GFSEeeLc8TuxZRbjY+39QUdOi16GnQ7LpjiobKZV94KEP/DgJK+oSPb78s1JCSQ31KN0p9kaOD/fi27qJLMWCnhBj1wt/MPCDz2wNZFt5UlBwkT3vP1hoEpy+ZLjYfG+z1b90MMGUxXxiIhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SA1PR11MB9681.namprd11.prod.outlook.com (2603:10b6:806:4df::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 23:42:21 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 23:42:21 +0000
Date: Wed, 9 Dec 2026 15:42:19 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Arvind Yadav <arvind.yadav@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <himal.prasad.ghimiray@intel.com>, <thomas.hellstrom@linux.intel.com>,
 <rodrigo.vivi@intel.com>, <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v2 2/3] drm/xe/svm: Fix VMA use-after-free during AUTORESET
Message-ID: <axnnW/MHLurXqqvf@gsse-cloud1.jf.intel.com>
References: <20261209083755.3298600-1-arvind.yadav@intel.com>
 <20261209083755.3298600-3-arvind.yadav@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209083755.3298600-3-arvind.yadav@intel.com>
X-ClientProxiedBy: MW4PR03CA0121.namprd03.prod.outlook.com
 (2603:10b6:303:8c::6) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SA1PR11MB9681:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c31bb43-60ce-4965-ee30-08df564e1172
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|261028144727099003|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261009223327099003|261009221727099003|261009220027099003|261021123027099003|261009223027099003|261009221227099003|261021121427099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: n9+CcIkhfCpnwyx/c1SPU2y91Zlzems+BoaJX0EzSkDTSSFER8gHACiKnxYCWxIDkvGBSJrm4FiHBbLdov2tdZ+W3QkRiFpcnsdX/TpqSjVN5tOkuYdF9fXfFEmL3051yAsL+/owQoaw0oo9oWYRJkni805/WjR/GAZQZk5AV1HtLQ/SYTp2YUy0KKOqu0Y/3XqB1O/20CGKx2s+z3QMUlLm7n7vIb6rA0rU6BqePhX96x9QPmAw7Iavd6LMHD64Twe6NIZX0ZGm2zdmTThy+PWFfqwl2x9BIIPIYfvmBoeYeyjyOtgXaKH2Ou7rUFmmMujYt3MM2FzjV2OHZtefm5GbNxJhAVxcoxyjTx/gLAePbrSDWl/K9LJN1JGqjN2vqrXHstbH59udWm8po0jG6hdoIl+lrqDEQ0etfGkG65bBXRyIpkr+dsGzUxXjgklQ/niryc706rzMhJwhSaP5eL6DcDxOtE7LZaASsR+oxgkriRyvtKd/A2vQ7MKSuT6rt2ptwnjjfUIY4VjWsyWw2MNiQIEALNUVVw29NT5JrJRNb8yh1dfRXdvZjYaYEVJSMrkqkXjE2kNHS2Z/FLq5TlC+J2tPoQGhynJ/iJJCjnwSkyL6BKOfLDwWwVKwZg9W63/UNNHn1J7qxApclVsj6LXH9Z/XLmnE7YIWG8YbKRY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(261028144727099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223327099003)(261009221727099003)(261009220027099003)(261021123027099003)(261009223027099003)(261009221227099003)(261021121427099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?hjKyxR4wUEiZsagKc0W0Wi2mcILe+uW1NTZR7aH4wW7NvGfbe8XQTz5SJr?=
 =?iso-8859-1?Q?ghmfKioxWwLncrjh/8RG62caiB6yzy8wU3DbrCuhd+5Xyu6xYq/4VHrLrY?=
 =?iso-8859-1?Q?kudCWFJtGJKyBHklsKaeY6obIAJ40e7TQkx9AWgDEF2wuC61xX9GVUkjkC?=
 =?iso-8859-1?Q?WSre0tu14eE4T42xUSZjbJIDNK+iXo6nDxI82+Di6KjC4qxRx0Ua5FSCmE?=
 =?iso-8859-1?Q?l3KHWVx4+Vteq8s5YrUd9XfdJiAQDiuomqVIXH5Nwf1EsniVfeSl1GfxYS?=
 =?iso-8859-1?Q?ud4AByrpkZR9MSnHQr8OdPYF5p728k2Yb7kti5Q/8XoyCAIM90Iy2txg/P?=
 =?iso-8859-1?Q?ptTsEbiLGVDCfHRHpYug+vU5OA1+V88CUoPktRIzLYx6vXPqeIgl7PBhpt?=
 =?iso-8859-1?Q?+OqOCxbU8zUhyxFBSzyVvFx4RfVL1HVBb5bmhGr1tFSgJLEbVoa0By5RyY?=
 =?iso-8859-1?Q?UVCWSsN+Ut9OirCa9TzNKYa2SmCQMwxC6VsvR1Tl5A/igat84Z6imY3vtB?=
 =?iso-8859-1?Q?QQQTgJqMEbryl9N59A++vl8v02NopGaJYIb/fGg/+Lu2v286Y4HLTGrZQD?=
 =?iso-8859-1?Q?cuWTUmZQdT4Qn1OuROTih6CXfFhuxyxL6ZCBHMsefD+28peLZhLMa9jbP5?=
 =?iso-8859-1?Q?lbPBAUKWOXoQVlwqcU+WTtVT1DGdQWBym+v31OqB8HkLjomz1N10CfdTpc?=
 =?iso-8859-1?Q?3MVKEzNDNiLiMzoFkS8J9Bx0IexqC4WQXRlaW4Rcr4YkWXt3egyVnW32P5?=
 =?iso-8859-1?Q?zROg5dcW53jhF5TsEGp9EcHm9YpkXTpLF02cEmivH9SX16GxBVD7jqh7pE?=
 =?iso-8859-1?Q?Z+ycK+t+iqkvXSfFXzFhTRIn5yWHSox2Nwwc/Xznme79oYDjZ+oiBiCpff?=
 =?iso-8859-1?Q?PAIEyKkFyzqAX0YuySMh0HflRuku4AN11TElOdjVtb3UfUPXWWB8PYmGtC?=
 =?iso-8859-1?Q?yQM6A+orKiGYNCw2tEKP5b2/Uv7Wg5Cmt2Fe67634aa1/ORBvv3QaqMxv1?=
 =?iso-8859-1?Q?6WSz18kwzmJCaoPFmqyvqPmQtGMF4ZZ81TatQlOPHNyysXFlE6yq8qra8l?=
 =?iso-8859-1?Q?Ubi/yk7aimRFIvzseolpSMras8vWHJxlRl/cMLZG0r2Gss9uMvnF82+A7a?=
 =?iso-8859-1?Q?FRezp7qHaS/E8MBBUkR4KbQJqVKUAMZBBzk4BjmJ1LjlVI9MXCUxZLdx63?=
 =?iso-8859-1?Q?EOFeV8ZsQjwU1OG2EcShr39Dq9GQWu0EV4UaaLWzoMZ2QqGdujb8ZO7DBG?=
 =?iso-8859-1?Q?MaXG/IKnZLd14z9yFebJyYx22o6VKoJUZlzvoMnc5bWEBTB6Yp9lc8irE3?=
 =?iso-8859-1?Q?wZldVGLm/jPdXi6jCYk/15MXME3y+AMWm6ZnQHeIhm7pcoPmSV2ueLUFyZ?=
 =?iso-8859-1?Q?MBzYefr/TR5oq8W2Dg5lYY8Eb/bPYmaHph+Sw4KNgxWaGgnmIzKa8mQcCw?=
 =?iso-8859-1?Q?H5HU8mR9ReLDO65PF6bkt1dXJoJkCuoacroNXV94gTm1pEiUCgAtfMX5X3?=
 =?iso-8859-1?Q?poYizmgONW0eTzSCLtK2mhoK67DtRklMncuWj1tAHtT46Mn7YJ7vHk13EW?=
 =?iso-8859-1?Q?D2XGL8XsXVBRM9nwZzQ4yskN5EZMEqxyCsATNWfxSmxz5LpCY/T7v6anMo?=
 =?iso-8859-1?Q?TcJkofnsXoC0OgEDJUSoFLs3KUMV5oFfzjlyImW01Gt0GKAU9iwpHUX2MY?=
 =?iso-8859-1?Q?EQiwxUHHZLJbpo2zIkkpLPNhDIyG8H7lYL9VIEVDVqf1dAt6F1eq6xHhF3?=
 =?iso-8859-1?Q?ABwSVuA4Le8qiAVlozfxCPAPiqepHKRdGOoDNMFgP+bBrPulTt012G2aq4?=
 =?iso-8859-1?Q?HuIU3KmyAGYj/G4vJekOdKdOPAuUjB8=3D?=
X-Exchange-RoutingPolicyChecked: dckbtK/Wlwfi0xq75UXxfnavTD1IzvddFmDnkTl/f8y8vwPutyI061Z6tNVHYhOJsKNrJzOPKUJR4JakbNQb+7jBUT7V3XuQKwiNH6tcsfJX+oskzYrKHwP/iFoAVczv8LhhG01yBmPJ3mZyCYg7v7omor6/D9IDaIwLybEVfIyG6s8mBIauu+R79Rl1oUOusOyFJyG1N6T4ETcsQXq0YzlafB4nyrsJSakLtx4+S2e3zVeG5CqIffihhry6s7oYX+Kiv8ET4q08DEqzEU1K1KxFHpYNB/NdpB10B5A9c5G0+vSIY4PPCqyrvZQVmo8A7P1y7mfXbW9S+TtOy11Hnw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c31bb43-60ce-4965-ee30-08df564e1172
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 23:42:21.1746 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ob9n1QSHC2bcbaYgU49CXVfMePYg2/iR3EZIDBOEYFIpLgrsKXyV3WtCwSqqoNdSSZCG4vbLQivoBpEEoZEdTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB9681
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 02:07:54PM +0530, Arvind Yadav wrote:
> Fault service and SVM garbage collection both hold vm->lock for read.
> AUTORESET can replace and free a VMA while a fault worker still uses
> it, causing a use-after-free in __xe_svm_handle_pagefault().
> 
> SVM prefetch can also retain VMA pointers after xe_vm_bind_ioctl()
> downgrades vm->lock, allowing GC to replace those VMAs.
> 
> Hold VMA references during fault handling and SVM prefetch. Keep the
> fault reference until error tracing is complete.
> 
> Replace AUTORESET VMAs instead of changing their attributes in place.
> Under the GC mutex, check that the fault VMA is still current before
> acquiring an SVM range. If it was replaced, look it up again and
> repeat the permission and memory placement checks.
> 
> The VMA lifetime race was reported as:
> 
>   BUG: KASAN: slab-use-after-free in __xe_svm_handle_pagefault+0x297/0x1460 [xe]
>   Read of size 8 at addr ffff88813f879b70 by task kworker/u65:3/3115
>   Workqueue: xe_page_fault_work_queue xe_pagefault_queue_work [xe]
> 
> Fixes: 941bcc1a4bbf ("drm/xe: Fine grained page fault locking")
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Suggested-by: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_pagefault.c |  5 +-
>  drivers/gpu/drm/xe/xe_svm.c       | 94 +++++++++++++++++--------------
>  drivers/gpu/drm/xe/xe_svm.h       |  4 +-
>  drivers/gpu/drm/xe/xe_vm.c        | 76 +++++++++++++++++++++++--
>  drivers/gpu/drm/xe/xe_vm.h        |  2 +
>  drivers/gpu/drm/xe/xe_vm_types.h  | 11 +++-
>  6 files changed, 139 insertions(+), 53 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
> index fdc20ddfac27..5597f1ca47b9 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault.c
> +++ b/drivers/gpu/drm/xe/xe_pagefault.c
> @@ -308,7 +308,7 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
>  		goto unlock_vm;
>  	}
>  
> -	vma = xe_vm_find_vma_by_addr(vm, xe_pagefault_addr(pf));
> +	vma = xe_vm_get_vma_by_addr(vm, xe_pagefault_addr(pf));
>  	if (!vma) {
>  		err = -EINVAL;
>  		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_VMA_NOT_FOUND);
> @@ -325,7 +325,7 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
>  	atomic = xe_pagefault_access_is_atomic(pf->consumer.access_type);
>  
>  	if (xe_vma_is_cpu_addr_mirror(vma))
> -		err = xe_svm_handle_pagefault(vm, vma, pf, gt,
> +		err = xe_svm_handle_pagefault(vm, &vma, pf, gt,
>  					      xe_pagefault_addr(pf), atomic);
>  	else
>  		err = xe_pagefault_handle_vma(gt, vma, pf, atomic);
> @@ -336,6 +336,7 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
>  					xe_pagefault_addr(pf),
>  					xe_pagefault_get_error(pf), err);
>  
> +	xe_vma_put(vma);
>  	up_read(&vm->lock);
>  	xe_vm_put(vm);
>  
> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index bc6902b5bf57..ca06c692b922 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c

I think all the extra garbage collector locks are unnecessary. If a VMA
is looked up and the resulting range attributes are changed by another
thread, the MMU notifier on the range will have fired, which means some
step in __xe_svm_handle_pagefault will trigger a retry. So I think we
roughly want to restructure __xe_svm_handle_pagefault to always return
-EAGAIN on any goto retry, as the caller function already has the VMA
re-lookup logic (albeit without the logic to take a reference on the new
VMA and drop the reference on the old VMA).

Something roughly like this is what I was thinking:

diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index bc6902b5bf57..e6213b4295a5 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -1267,8 +1267,14 @@ DECL_SVM_RANGE_US_STATS(get_pages, GET_PAGES)
 DECL_SVM_RANGE_US_STATS(bind, BIND)
 DECL_SVM_RANGE_US_STATS(fault, PAGEFAULT)

+struct fault_retry_state {
+       int migrate_try_count;
+       unsigned long timeslice_ms;
+};
+
 static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
                                     struct xe_pagefault *pf, struct xe_gt *gt,
+                                    struct fault_retry_state *rs,
                                     u64 fault_addr, bool need_vram)
 {
        int devmem_possible = IS_DGFX(vm->xe) &&
@@ -1278,8 +1284,7 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
                .devmem_possible = devmem_possible,
                .check_pages_threshold = devmem_possible ? SZ_64K : 0,
                .devmem_only = need_vram && devmem_possible,
-               .timeslice_ms = need_vram && devmem_possible ?
-                       vm->xe->atomic_svm_timeslice_ms : 0,
+               .timeslice_ms = rs->timeslice_ms,
        };
        struct xe_validation_ctx vctx;
        struct drm_exec exec;
@@ -1288,7 +1293,7 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
        struct dma_fence *fence;
        struct drm_pagemap *dpagemap;
        struct xe_tile *tile = gt_to_tile(gt);
-       int migrate_try_count = ctx.devmem_only ? 3 : 1;
+       int migrate_try_count = rs->migrate_try_count;
        ktime_t start = xe_gt_stats_ktime_get(), bind_start, get_pages_start;
        int err = 0;

@@ -1297,13 +1302,6 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,

        xe_gt_stats_incr(gt, XE_GT_STATS_ID_SVM_PAGEFAULT_COUNT, 1);

-retry:
-       /* Release old range */
-       if (range) {
-               mutex_unlock(&range->lock);
-               drm_gpusvm_range_put(&range->base);
-       }
-
        /* Always process UNMAPs first so view SVM ranges is current */
        err = xe_svm_garbage_collector(vm);
        if (err) {
@@ -1442,9 +1440,16 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
        drm_gpusvm_range_put(&range->base);
        return 0;

+retry:
+       rs->timeslice_ms = ctx.timeslice_ms;
+       rs->migrate_try_count = migrate_try_count;
+       mutex_unlock(&range->lock);
+       drm_gpusvm_range_put(&range->base);
+
+       return -EAGAIN;
+
 err_out:
        if (err == -EAGAIN) {
-               xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_NONE);
                ctx.timeslice_ms <<= 1; /* Double timeslice if we have to retry */
                range_debug(range, "PAGE FAULT - RETRY BIND");
                goto retry;
@@ -1474,7 +1479,11 @@ int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
                            struct xe_pagefault *pf, struct xe_gt *gt,
                            u64 fault_addr, bool atomic)
 {
+       int devmem_possible = IS_DGFX(vm->xe) &&
+               IS_ENABLED(CONFIG_DRM_XE_PAGEMAP);
        int need_vram, ret;
+       struct fault_retry_state rs = {};
+
 retry:
        need_vram = xe_vma_need_vram_for_atomic(vm->xe, vma, atomic);
        if (need_vram < 0) {
@@ -1482,7 +1491,13 @@ int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
                return need_vram;
        }

-       ret =  __xe_svm_handle_pagefault(vm, vma, pf, gt, fault_addr,
+       if (rs.migrate_try_count == 0) {
+               rs.migrate_try_count = need_vram && devmem_possible;
+               rs.timeslice_ms = need_vram && devmem_possible ?
+                       vm->xe->atomic_svm_timeslice_ms : 0;
+       }
+
+       ret =  __xe_svm_handle_pagefault(vm, vma, pf, gt, &rs, fault_addr,
                                         need_vram ? true : false);
        if (ret == -EAGAIN) {
                /*


> @@ -342,20 +342,6 @@ static int __xe_svm_garbage_collector(struct xe_vm *vm,
>  	return 0;
>  }
>  
> -static void xe_vma_set_default_attributes(struct xe_vma *vma)
> -{
> -	struct xe_vma_mem_attr default_attr = {
> -		.preferred_loc.devmem_fd = DRM_XE_PREFERRED_LOC_DEFAULT_DEVICE,
> -		.preferred_loc.migration_policy = DRM_XE_MIGRATE_ALL_PAGES,
> -		.default_pat_index = vma->attr.default_pat_index,
> -		.pat_index = vma->attr.default_pat_index,
> -		.atomic_access = DRM_XE_ATOMIC_UNDEFINED,
> -		.purgeable_state = XE_MADV_PURGEABLE_WILLNEED,
> -	};
> -
> -	xe_vma_mem_attr_copy(&vma->attr, &default_attr);
> -}
> -
>  static int xe_svm_range_set_default_attr(struct xe_vm *vm, u64 start, u64 end)
>  {
>  	struct xe_vma *vma;
> @@ -379,8 +365,6 @@ static int xe_svm_range_set_default_attr(struct xe_vm *vm, u64 start, u64 end)
>  	if (has_default_attr) {
>  		start = xe_vma_start(vma);
>  		end = xe_vma_end(vma);
> -	} else if (xe_vma_start(vma) == start && xe_vma_end(vma) == end) {
> -		xe_vma_set_default_attributes(vma);
>  	}
>  
>  	xe_vm_find_cpu_addr_mirror_vma_range(vm, &start, &end);
> @@ -390,6 +374,7 @@ static int xe_svm_range_set_default_attr(struct xe_vm *vm, u64 start, u64 end)
>  
>  	vm_dbg(&vm->xe->drm, "New VMA start=0x%016llx, vma_end=0x%016llx",  start, end);
>  
> +	/* Replace the VMA so existing readers keep their original attributes. */
>  	err = xe_vm_alloc_cpu_addr_mirror_vma(vm, start, end - start);
>  	if (err) {
>  		drm_warn(&vm->xe->drm, "New VMA MAP failed: %pe\n", ERR_PTR(err));
> @@ -1302,19 +1287,27 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>  	if (range) {
>  		mutex_unlock(&range->lock);
>  		drm_gpusvm_range_put(&range->base);
> -	}
> +		range = NULL;
>  
> -	/* Always process UNMAPs first so view SVM ranges is current */
> -	err = xe_svm_garbage_collector(vm);
> -	if (err) {
> -		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GARBAGE_COLLECTOR);
> -		return err;
> +		/* Retry: process UNMAPs queued since the previous attempt. */
> +		err = xe_svm_garbage_collector(vm);
> +		if (err && err != -EAGAIN) {
> +			xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GARBAGE_COLLECTOR);
> +			return err;
> +		}
> +		err = 0;
>  	}
>  
> -	dpagemap = ctx.devmem_only ? xe_tile_local_pagemap(tile) :
> -		xe_vma_resolve_pagemap(vma, tile);
> -	ctx.device_private_page_owner = xe_svm_private_page_owner(vm, !dpagemap);
> -	range = xe_svm_range_find_or_insert(vm, fault_addr, vma, &ctx);
> +	/* Check that GC has not replaced this VMA before acquiring a range. */
> +	scoped_guard(mutex, &vm->svm.garbage_collector.lock) {
> +		if (xe_vm_find_vma_by_addr(vm, fault_addr) != vma)
> +			return -EAGAIN;
> +
> +		dpagemap = ctx.devmem_only ? xe_tile_local_pagemap(tile) :
> +			xe_vma_resolve_pagemap(vma, tile);
> +		ctx.device_private_page_owner = xe_svm_private_page_owner(vm, !dpagemap);
> +		range = xe_svm_range_find_or_insert(vm, fault_addr, vma, &ctx);
> +	}
>  
>  	if (IS_ERR(range)) {
>  		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND);
> @@ -1459,42 +1452,61 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>  /**
>   * xe_svm_handle_pagefault() - SVM handle page fault
>   * @vm: The VM.
> - * @vma: The CPU address mirror VMA.
> + * @vmap: Referenced CPU address mirror VMA, replaced on retry.
>   * @pf: Pagefault structure
>   * @gt: The gt upon the fault occurred.
>   * @fault_addr: The GPU fault address.
>   * @atomic: The fault atomic access bit.
>   *
>   * Create GPU bindings for a SVM page fault. Optionally migrate to device
> - * memory.
> + * memory. Caller holds vm->lock for read and owns the reference in *@vmap,
> + * which it must drop with xe_vma_put() on return, including on error.
>   *
>   * Return: 0 on success, negative error code on error.
>   */
> -int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
> +int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma **vmap,
>  			    struct xe_pagefault *pf, struct xe_gt *gt,
>  			    u64 fault_addr, bool atomic)
>  {
> +	struct xe_vma *vma;
> +	bool lookup_vma = false;
>  	int need_vram, ret;
> +
>  retry:
> +	ret = xe_svm_garbage_collector(vm);
> +	if (ret && ret != -EAGAIN) {
> +		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GARBAGE_COLLECTOR);
> +		return ret;
> +	}
> +
> +	/* The inner handler revalidates the VMA before acquiring backing. */
> +	if (lookup_vma || ret == -EAGAIN) {
> +		vma = xe_vm_get_vma_by_addr(vm, fault_addr);
> +		xe_vma_put(*vmap);
> +		*vmap = vma;
> +	}
> +	vma = *vmap;
> +	if (!vma) {
> +		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_VMA_NOT_FOUND);
> +		return -EINVAL;
> +	}
> +
> +	if (xe_vma_read_only(vma) &&
> +	    pf->consumer.access_type != XE_PAGEFAULT_ACCESS_TYPE_READ) {
> +		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_READ_ONLY_VIOLATION);
> +		return -EPERM;
> +	}
> +
>  	need_vram = xe_vma_need_vram_for_atomic(vm->xe, vma, atomic);
>  	if (need_vram < 0) {
>  		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_NEEDS_VRAM_CHECK);
>  		return need_vram;
>  	}
>  
> -	ret =  __xe_svm_handle_pagefault(vm, vma, pf, gt, fault_addr,
> -					 need_vram ? true : false);
> +	ret = __xe_svm_handle_pagefault(vm, vma, pf, gt, fault_addr, !!need_vram);
>  	if (ret == -EAGAIN) {
> -		/*
> -		 * Retry once on -EAGAIN to re-lookup the VMA, as the original VMA
> -		 * may have been split by xe_svm_range_set_default_attr.
> -		 */
> -		vma = xe_vm_find_vma_by_addr(vm, fault_addr);
> -		if (!vma) {
> -			xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_VMA_NOT_FOUND);
> -			return -EINVAL;
> -		}
> -
> +		/* Look up the replacement VMA and retry with its attributes. */
> +		lookup_vma = true;
>  		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_NONE);
>  		goto retry;
>  	}
> diff --git a/drivers/gpu/drm/xe/xe_svm.h b/drivers/gpu/drm/xe/xe_svm.h
> index ffc1cc808102..07b9e44309b9 100644
> --- a/drivers/gpu/drm/xe/xe_svm.h
> +++ b/drivers/gpu/drm/xe/xe_svm.h
> @@ -109,7 +109,7 @@ void xe_svm_fini(struct xe_vm *vm);
>  
>  void xe_svm_close(struct xe_vm *vm);
>  
> -int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
> +int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma **vmap,
>  			    struct xe_pagefault *pf, struct xe_gt *gt,
>  			    u64 fault_addr, bool atomic);
>  
> @@ -317,7 +317,7 @@ void xe_svm_close(struct xe_vm *vm)
>  }
>  
>  static inline
> -int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
> +int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma **vmap,
>  			    struct xe_pagefault *pf, struct xe_gt *gt,
>  			    u64 fault_addr, bool atomic)
>  {
> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index 132c46142f58..9b4f05e4f162 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -794,10 +794,18 @@ static void xe_vma_svm_prefetch_op_fini(struct xe_vma_op *op)
>  {
>  	struct xe_vma *vma;
>  
> +	if (op->base.op != DRM_GPUVA_OP_PREFETCH)
> +		return;
> +
>  	vma = gpuva_to_vma(op->base.prefetch.va);
>  
> -	if (op->base.op == DRM_GPUVA_OP_PREFETCH && xe_vma_is_cpu_addr_mirror(vma))
> +	if (xe_vma_is_cpu_addr_mirror(vma))
>  		xe_vma_svm_prefetch_ranges_fini(op);
> +
> +	if (op->flags & XE_VMA_OP_PREFETCH_VMA_REF) {
> +		op->flags &= ~XE_VMA_OP_PREFETCH_VMA_REF;
> +		xe_vma_put(vma);
> +	}
>  }
>  
>  static void xe_vma_svm_prefetch_ops_fini(struct xe_vma_ops *vops)
> @@ -2424,6 +2432,53 @@ struct xe_vma *xe_vm_find_vma_by_addr(struct xe_vm *vm, u64 page_addr)
>  	return xe_vm_find_overlapping_vma(vm, page_addr, SZ_4K);
>  }
>  
> +/**
> + * xe_vm_get_vma_by_addr() - Find and reference a VMA by its address
> + * @vm: the xe_vm, vm->lock held
> + * @page_addr: address to look up
> + *
> + * Reference non-mirror VMAs under snap_mutex without waiting for GC.
> + * For mirror VMAs or a lookup miss, repeat lookup under the GC mutex so an
> + * intermediate split/merge state cannot be returned to fault service.
> + *
> + * Return: Referenced VMA or NULL. Release with xe_vma_put().
> + */
> +struct xe_vma *xe_vm_get_vma_by_addr(struct xe_vm *vm, u64 page_addr)
> +{
> +	struct drm_gpuva *gpuva;
> +	struct xe_vma *vma;
> +
> +	lockdep_assert_held(&vm->lock);
> +
> +	if (xe_vm_is_closed_or_banned(vm))
> +		return NULL;
> +
> +	xe_assert(vm->xe, page_addr + SZ_4K <= vm->size);
> +
> +	mutex_lock(&vm->snap_mutex);
> +	gpuva = drm_gpuva_find_first(&vm->gpuvm, page_addr, SZ_4K);
> +	vma = gpuva ? gpuva_to_vma(gpuva) : NULL;
> +	if (vma && !xe_vma_is_cpu_addr_mirror(vma)) {
> +		xe_vma_get(vma);
> +		mutex_unlock(&vm->snap_mutex);
> +		return vma;
> +	}
> +	mutex_unlock(&vm->snap_mutex);
> +
> +	/* GC takes snap_mutex: drop it before taking the GC mutex. */
> +	if (IS_ENABLED(CONFIG_DRM_XE_GPUSVM))
> +		mutex_lock(&vm->svm.garbage_collector.lock);
> +
> +	vma = xe_vm_find_vma_by_addr(vm, page_addr);
> +	if (vma)
> +		xe_vma_get(vma);
> +
> +	if (IS_ENABLED(CONFIG_DRM_XE_GPUSVM))
> +		mutex_unlock(&vm->svm.garbage_collector.lock);
> +
> +	return vma;
> +}
> +
>  static const u32 region_to_mem_type[] = {
>  	XE_PL_TT,
>  	XE_PL_VRAM0,
> @@ -3104,11 +3159,17 @@ static int vm_bind_ioctl_ops_parse(struct xe_vm *vm, struct drm_gpuva_ops *ops,
>  					return err;
>  			}
>  
> -			if (xe_vma_is_cpu_addr_mirror(vma))
> +			if (xe_vma_is_cpu_addr_mirror(vma)) {
> +				/* GC may replace the VMA once vm->lock is downgraded. */
> +				xe_vma_get(vma);
> +				op->flags |= XE_VMA_OP_PREFETCH_VMA_REF;
> +				/* Run SVM cleanup even when no ranges were queued. */
> +				vops->flags |= XE_VMA_OPS_FLAG_HAS_SVM_PREFETCH;
>  				xe_vma_ops_incr_pt_update_ops(vops, op->tile_mask,
>  							      op->prefetch_range.ranges_count);
> -			else
> +			} else {
>  				xe_vma_ops_incr_pt_update_ops(vops, op->tile_mask, 1);
> +			}
>  
>  			break;
>  		default:
> @@ -3361,7 +3422,7 @@ static int prefetch_ranges(struct xe_vm *vm, struct xe_vma_ops *vops,
>  	int err = 0, idx = 0;
>  	bool skip_threads;
>  
> -	if (!xe_vma_is_cpu_addr_mirror(vma))
> +	if (!xe_vma_is_cpu_addr_mirror(vma) || !op->prefetch_range.ranges_count)
>  		return 0;
>  
>  	ctx.read_only = xe_vma_read_only(vma);
> @@ -5011,7 +5072,12 @@ static int xe_vm_alloc_vma(struct xe_vm *vm,
>  		if (!is_madvise) {
>  			if (__op->op == DRM_GPUVA_OP_UNMAP) {
>  				vma = gpuva_to_vma(op->base.unmap.va);
> -				XE_WARN_ON(!xe_vma_has_default_mem_attrs(vma));
> +				/*
> +				 * AUTORESET GC replaces the VMA without clearing
> +				 * attributes still used by referenced fault readers.
> +				 */
> +				XE_WARN_ON(!xe_vma_has_default_mem_attrs(vma) &&
> +					   !(vma->gpuva.flags & XE_VMA_MADV_AUTORESET));
>  				default_pat = vma->attr.default_pat_index;
>  				vma_flags = vma->gpuva.flags;
>  			}
> diff --git a/drivers/gpu/drm/xe/xe_vm.h b/drivers/gpu/drm/xe/xe_vm.h
> index 74140ef6cf21..1700c4a72fb8 100644
> --- a/drivers/gpu/drm/xe/xe_vm.h
> +++ b/drivers/gpu/drm/xe/xe_vm.h
> @@ -186,6 +186,8 @@ static inline bool xe_vma_is_userptr(struct xe_vma *vma)
>  
>  struct xe_vma *xe_vm_find_vma_by_addr(struct xe_vm *vm, u64 page_addr);
>  
> +struct xe_vma *xe_vm_get_vma_by_addr(struct xe_vm *vm, u64 page_addr);
> +
>  /**
>   * xe_vma_get() - Acquire a VMA reference
>   * @vma: VMA whose lifetime is already protected
> diff --git a/drivers/gpu/drm/xe/xe_vm_types.h b/drivers/gpu/drm/xe/xe_vm_types.h
> index 4df49b803d9e..cd7eddca3838 100644
> --- a/drivers/gpu/drm/xe/xe_vm_types.h
> +++ b/drivers/gpu/drm/xe/xe_vm_types.h
> @@ -183,7 +183,8 @@ struct xe_vma {
>  
>  	/**
>  	 * @attr: The attributes of vma which determines the migration policy
> -	 * and encoding of the PTEs for this vma.
> +	 * and encoding of the PTEs for this vma. GC replaces CPU address
> +	 * mirror VMAs rather than modifying attributes in place.
>  	 */
>  	struct xe_vma_mem_attr attr;
>  };
> @@ -240,8 +241,10 @@ struct xe_vm {
>  		struct {
>  			/**
>  			 * @svm.garbage_collector.lock: Ensures only one thread
> -			 * runs the garbage collector at a time. Locking order:
> -			 * inside vm->lock, outside range->lock and dma-resv.
> +			 * runs the garbage collector at a time. Also serializes
> +			 * fault VMA lookup and range insertion against GC.
> +			 * Locking order: inside vm->lock, outside range->lock,
> +			 * range_lock, mmap_lock and dma-resv.
>  			 */
>  			struct mutex lock;
>  			/**
> @@ -526,6 +529,8 @@ enum xe_vma_op_flags {
>  	XE_VMA_OP_PREV_COMMITTED	= BIT(1),
>  	/** @XE_VMA_OP_NEXT_COMMITTED: Next VMA operation committed */
>  	XE_VMA_OP_NEXT_COMMITTED	= BIT(2),
> +	/** @XE_VMA_OP_PREFETCH_VMA_REF: SVM prefetch holds a VMA reference */
> +	XE_VMA_OP_PREFETCH_VMA_REF	= BIT(3),
>  };
>  
>  /** enum xe_vma_subop - VMA sub-operation */
> -- 
> 2.43.0
> 
