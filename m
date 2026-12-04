Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B11606A33E
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 21:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QoPFkL5a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 631BD10E5CA;
	Fri,  4 Dec 2026 21:34:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97F5C10E5CA;
 Fri,  4 Dec 2026 21:34:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796420048; x=1827956048;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=fABs+fnu8N6FtHxrFryM9QfiovCbPozFZuaLe5jTUQ8=;
 b=QoPFkL5axvJbdGB9ZJsaDC9UoYf2tKh4OvM7OgKaZ/hb5oJdXz3exnSx
 8x7lWvjrnN/4CHT/J6oXgnvx2N0b7v1/ugG7loADrMRA2JYyCpGkJ9j27
 umQ1uyBJgnUC1WLgW3yIQc/wrLVJFoe6s+ki0EJAoRYmzXlt/K2ANIplR
 dvlT2VknZW8svV1CqlUpLoRHAwpP/x8azvbAU+w4qL2quYjBVtm6Nqrq0
 T4oZ/KarTRoB5pboMmoiOSkwhUGHNqm09r04WcMvv0fwnbHeqknnxvMpj
 T2GO68JJlYdwZg3Q6m16Zc6H4hL+Dcf4/Wo0Xzg5ScABaYn03cU62F/+X w==;
X-CSE-ConnectionGUID: MUxlAuAlT+KNDnXEytcAqg==
X-CSE-MsgGUID: 90f5HfAeREOFgujW5FwGqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5387444"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5387444"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 13:34:07 -0800
X-CSE-ConnectionGUID: MYvVd2SkQFWKqna4G49LVw==
X-CSE-MsgGUID: DNnrcpHuTaCk3aThFKThMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="13976267"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 13:34:07 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 13:34:06 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 13:34:06 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.51) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 13:34:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wE76A80zGJpuD76oNXa1M+zlGMXWnj8eI5v36ayRjc++UPSfuxe3O+Al4UT9px2iFQ8Lho7qOUaJf4scDIukTEfzm15FYHKCEjlj+Ou3UCyCGkvqDAY42wn9X3RWHtBmtvawUD/dcYNPBL6A1DViVnKnLDd62IXJeWJ/UJSttETmBWW7itNYqmLcBAsaLrDE7dfCNqGpktRGVlC4D+jcsgFAvHKNvcFmRK/wsdqkj213eGUIwAiQl4x5QVilmofsf8RmiXeCY5b9VbMBL2FpsERtIj3ZVy+Kf3EBtz8YEzBZs3ZQ8iItJW4+CsqMPyfPSYMT6IgugmfHzkdbnLu3kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VHJ8pEIzV/MVr8r1P5yoVYJge0YwAItpck+bKlsdvhU=;
 b=W5zlrKfLC6JMuepWqGZ1bv5nC7RiW0ciSF56MNNZ4EnxZx/o0jz9m7nrH+X1p9AhHdpJMr4YDwzhZbpmILm4bGvWmav1iG+vzgQiePxj8/8LdDXa0Txj9lL8XTmWYNzrMwOuXSVsoU+ovlNHBtstYJQjS8d0c9GALysOy7iBUYLokmQc7Up51I9Dt7UxY6kyLAmrp68Yv+cBG3qHBTZZlx6bCBJxOvBFXunXgEo4zUHlfpezA99LSg2W8X+ejS2YdOM0EDMPlDsasYfBCUOAjP08mrXpkULJof9hdivVAzyl18XQgV73nDxzMTSJaxPgsSM+9V4PTXIOexhcCNlVdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MW3PR11MB4684.namprd11.prod.outlook.com (2603:10b6:303:5d::14)
 by DS7PR11MB7807.namprd11.prod.outlook.com (2603:10b6:8:e3::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.12; Fri, 4 Dec 2026 21:33:56 +0000
Received: from MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315]) by MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315%7]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 21:33:56 +0000
Date: Fri, 4 Dec 2026 13:33:54 -0800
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
Subject: Re: [PATCH v6 21/35] drm/xe: Defrag using out-of-lock page
 preallocation
Message-ID: <axMxwr1pvzWwQrVq@nvishwa1-desk>
References: <20261203202352.4153159-1-matthew.brost@intel.com>
 <20261203202352.4153159-22-matthew.brost@intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203202352.4153159-22-matthew.brost@intel.com>
X-ClientProxiedBy: SJ0PR03CA0053.namprd03.prod.outlook.com
 (2603:10b6:a03:33e::28) To MW3PR11MB4684.namprd11.prod.outlook.com
 (2603:10b6:303:5d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PR11MB4684:EE_|DS7PR11MB7807:EE_
X-MS-Office365-Filtering-Correlation-Id: 819ece60-b7cc-4f20-9f92-08df524e4d10
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|23010399003|366016|376014|1800799024|11063799006|5023799004|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261021123027099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: uJrm62/PR3LO8E3twpsBm+BUhOKoPJKWCayknUIRMBLzuSyHrlVljLAfKliJjvW4JMfMV9VM/V1ZLOIC8KdnqKHN/0SiVkUKwJNNQF6DOET00vFV6qkNJSprJef8yxFT7quSvTodMTmq0xpa9IXJsbeOnj8XiwX+kITvT41WXhfxXhq+Nh72YQ7ezcHIU7Mj/5ERFOSNJSBgNQrCrYjvDsf6yiwYg9u3wQjIgb+6o7OrnknYcUtEh0Y7n2yfGEZpkUzIWeVegH3+5AWaMgSzKxlsdrIt0ukAVtan5yDyGiJDx05RG34hbTJJKJI7EB9J96HO2Vjbalz3vdMu4DOrkXCDGde9zVZnHFDER2bY7nxAJj585FInq1G94CGWCEb6IaJ4/XXnwdtSnKc/UMlvOvwuUpQUwU4j9ABov/4kOEBzRjiviJ3JHHtCWQu8hYFhZL+hwUVkxRwer4OhWmPRpzjsYFk6UyHrPeYbEKJDe/YUrSizt9wByC1cDX534vdjpZFDDGHIWle63TJQwhjXUIcOYmMkaaAzKLAuAeP5Xlc+aTUyj8VAU5svQj+7/CEBblQ+MwLhF2CNkgPBNzgYjDjnCDWVd+GFgjvp9FMWeMdR7mTaww7zQfnj/dDkihxQv3EmF9gUFsxSs/ju5P9vtZT4T4Kukvnu7ttyHBNhPlI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW3PR11MB4684.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(11063799006)(5023799004)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?rCNZmpAmpyxkXTxUE2UgxN1q+hyQycrjpd+KiaoxpWpRTuQbgyppyyLEG4?=
 =?iso-8859-1?Q?gFncawdpbpjq5iKsQVurBQjakoi7Gi9Kk/JymBvvl7Nue6x5fGgcFDmPiV?=
 =?iso-8859-1?Q?aB6/wQT+yUkAN0JADpr2ZEB9mhNAPxPrczUlcFPSVK2fph4B8TqmxdLwV9?=
 =?iso-8859-1?Q?Yu/yRqFgMYS2/3nJECmdBCKtA/Fs7WZczJsIZrsD1gb5OORgsbCvp+LrYO?=
 =?iso-8859-1?Q?oLIAoA6glrwpqqRCvjG7M+R8TKpzrJJgOPaDJN2OPCAW/wo0iFZ9ByJMCX?=
 =?iso-8859-1?Q?qJNGrJR8CimOy8eFHXrD2waJKqZkPbPJcaJrsz9Y4PJaaggBxNU4tyHdFf?=
 =?iso-8859-1?Q?xxRyOJZTEIJ1qCvkKHyAMAv3S4LTiVGDHlSyYDLxUatL802uyIaSM6kgiR?=
 =?iso-8859-1?Q?DgZkiIj12wLBS6PtVgK9DXEsSdUi3aypZ2JlsGqhNX4AtRfP/XVw8PEzWJ?=
 =?iso-8859-1?Q?C/rBVU9ZhnS8vhSLZnnE6nrMKdNAgUO4RoM1TNo1+PDmI3AfFamH/kv2ct?=
 =?iso-8859-1?Q?TpNMZnIFecrZ8iyH4ad4MOxGLCqVNOZXeJbwrIGC991OJN5JKH4cvIanEG?=
 =?iso-8859-1?Q?BQrmxxweF/sMTCRc/XVdNYT7iRwjBA9LHEN62pwpDN8PuuF5tLYZdpcwT+?=
 =?iso-8859-1?Q?saNYLRjpYK76CQVF3lhl9sxlwWxhrR7W3ckzDhJZRdlytI+mgLxBZBISxG?=
 =?iso-8859-1?Q?U5gc7KKKdSq0ekjiQGrzj1X7spUZKipo/r1uOIzHnW+uaeBJd13GN0fF++?=
 =?iso-8859-1?Q?RZnq+SjgiZM+LXMsj4sDMA/oeQQmQM7H9Cyf4uba191LTihlWF8Rpot9ze?=
 =?iso-8859-1?Q?IFBvTDdTAXvdHDv0/mVC5/SodOpIAS1zMWDjd0JCqC4DwS5kQNhBZldaf+?=
 =?iso-8859-1?Q?XQzxTSOcQHF/n3QjPEUc/C0ZL2P8oeJ/VgBz+qPtdCMs8qAPFC9muSp84F?=
 =?iso-8859-1?Q?ieRdm2aMDIu+DCWYcMT9OLRe3OL+OLi2yMxbLq0uyr6JEVO5u4yo/Kp4G5?=
 =?iso-8859-1?Q?6NAHK6r3X2VfNhWd5udOoizQ3tFHaojm49mg9Nppeb1X/aHFsyXwu3/u5d?=
 =?iso-8859-1?Q?EtJ1HNvWsj49AjrYn98GwkBnxR7ITPFAXlUfk/n5MWhVIl0oVb5kR7/XtN?=
 =?iso-8859-1?Q?vNuKV0m5dqdtjAdLoAilvbexulyHRjv6Tq3fSEfucaqiNSnHxeJSAUd0N9?=
 =?iso-8859-1?Q?QEQzH80XCxSW0FXvI2mL3fNnHrhT+HCcaRIkCuNL0wh8ijZm4w+TzeHV/+?=
 =?iso-8859-1?Q?fClKXFw02qftJa0k47K1muGsnSNAus/IQtb2CTY5dDILO6ej3tfSqH/2XP?=
 =?iso-8859-1?Q?XPabh4ZTJSqhj6PloRYjxrZJDzDHUhCHaHguNvpd3fFHqLmKvgrdbaKhAd?=
 =?iso-8859-1?Q?i9wMgTfIZk1GNSVsQI8B4BmFLMCArFiQT9tXg/NDfHTjXJFKggOH9shoe5?=
 =?iso-8859-1?Q?/MA4sCSIj+x7fgHbzH0iI+dx0TbpGqg/VCfl9V7zrNtSc0Zx6PjVTzwr4o?=
 =?iso-8859-1?Q?LbMH7BL6UhyxLL1vzOnnRmtnl4XIVFPz/AaYhQ2s2CSH0gc4kUMgJQPA8h?=
 =?iso-8859-1?Q?fwMp4wRJMpNLWaa97canp1difHxFoT6vTMaMVEE/D0P2ZUt1DplHH7LmGa?=
 =?iso-8859-1?Q?J1Sy0rHw2WD9kDbsmbR+SLLfjiw792ox7bxcffuXNFs2T6LlRv8C0+mMSe?=
 =?iso-8859-1?Q?fnbSuMtDZXzsvweg9w7s179GwUMTkiPir5ccM41fTDbIwDJuBcJ9aUCQrw?=
 =?iso-8859-1?Q?SezoEUy9Hg6a2qt+FdjFNZYS0xoFd7THI2hpIsCsg2iKTsEim+FDhkreJI?=
 =?iso-8859-1?Q?eksxOIXbaSCjeZsU2aF1mvUu648MvLc+Bl61SpxS6we9T5K3Po2e?=
X-Exchange-RoutingPolicyChecked: aKUuVksgT7B7sU4o9QYdRdjcD1ClsYTY3eHuUJcf8XWVMStvzdvhgHYUBRKzUKxJEFFlEkW7aRzK5Y6Ok7HZMKPKGCVKB1EMAFpBZgxNOV15fUvZt1bKDwh+vbp2TiR574l0CJ6y0h+ECiYjhjoVglivCXY7HcTbLC4OMn0OPcBIBSqvRBXt5EKjfyCu3HrT7l8RIe1qKTp2ikfS2eo/zr64tWao2+/pgZtJpH7exxynPo4rhL1BS9wkRINeaHxLGcyesNwHmQoPxDa3B+UfcKyJSKmpkzUOSed7azRuD9jZbDgpqk2CoDKLm3AbQMwRsNw9KR/HL4UBhRMMvcauow==
X-MS-Exchange-CrossTenant-Network-Message-Id: 819ece60-b7cc-4f20-9f92-08df524e4d10
X-MS-Exchange-CrossTenant-AuthSource: MW3PR11MB4684.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 21:33:56.4853 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZFbvWTlT8yX/mtiHUTBxmj7b2Vg/H6Hkhnmwq+6hkBS/ghJEf8PvCNS7zigwQw3x8C5wWAV8om7KYEys3d2EKAEqzMbj9LD6pAgWKeOSamZBEDXKwF3DHSPI2O5dLhGm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB7807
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 12:23:38PM -0800, Matthew Brost wrote:
>Convert xe_bo_defrag_one() to a three-phase scheme that moves the
>expensive beneficial-order allocations out of the BO dma-resv lock:
>
> 1. Under the lock, re-check eligibility, capture the tt cpu-caching and
>    read the exact sub-optimal page count (ttm_tt_suboptimal_pages()),
>    bounded by the run budget.
> 2. Drop the lock and preallocate that many beneficial-order chunks via
>    ttm_pool_prealloc_fill(); reclaim/compaction stalls and the cpu
>    cache mode change both happen here, outside the lock.
> 3. Re-take the lock, re-check, and validate consuming the prealloc bag.
>    Any shortfall harvests the old backing instead of reclaiming, so the
>    move never stalls under the lock; the BO re-queues for a later pass.
>
>With both allocation and caching hoisted out, the BO-lock held time
>drops to copy-bound (median ~0.27ms, p95 ~2ms); the remaining tail is
>lock-wait behind active rendering, as intended.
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
>Signed-off-by: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>

>---
> drivers/gpu/drm/xe/xe_bo.c | 55 +++++++++++++++++++++++++++++++++++++-
> 1 file changed, 54 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
>index 2ccf873cbcc0..99dc4ffc67b6 100644
>--- a/drivers/gpu/drm/xe/xe_bo.c
>+++ b/drivers/gpu/drm/xe/xe_bo.c
>@@ -1521,16 +1521,65 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
> 		.defrag_bytes_remaining = budget,
> 	};
> 	struct ttm_buffer_object *ttm_bo = &bo->ttm;
>+	struct ttm_pool *pool = &ttm_bo->bdev->pool;
>+	struct ttm_pool_prealloc pp = {};
> 	struct ttm_placement placement;
> 	struct ttm_place place;
>+	enum ttm_caching tt_caching;
>+	unsigned int order, want = 0;
> 	int ret = 0;
>
> 	*consumed = 0;
> 	*needs_more = false;
>
>+	/*
>+	 * Phase 1: under the BO lock, re-check eligibility and estimate how
>+	 * many beneficial-order chunks the move will (re)allocate, bounded by
>+	 * the run's byte budget. Then drop the lock so the high-order, possibly
>+	 * reclaim/compaction stalling allocations happen unlocked.
>+	 */
>+	xe_bo_lock(bo, false);
>+	if (!xe_bo_needs_defrag(bo)) {
>+		xe_bo_defrag_remove(bo);
>+		xe_bo_unlock(bo);
>+		goto out;
>+	}
>+	tt_caching = bo->ttm.ttm->caching;
>+	order = ttm_pool_prealloc_order(pool);
>+	if (order && ttm_bo->ttm) {
>+		u32 suboptimal = ttm_tt_suboptimal_pages(ttm_bo->ttm);
>+		u64 cap = min_t(u64, budget, xe_bo_size(bo)) >> PAGE_SHIFT;
>+
>+		/* Prealloc only the beneficial-order chunks the move replaces. */
>+		want = DIV_ROUND_UP_ULL(min_t(u64, suboptimal, cap), 1UL << order);
>+	}
>+
>+	/*
>+	 * Nothing the move could upgrade: TTM would fail a defrag move that
>+	 * allocates no chunk, so drop the BO rather than retry it forever. It
>+	 * is re-added if a later populate backs it sub-optimally again.
>+	 */
>+	if (!want) {
>+		xe_bo_defrag_remove(bo);
>+		xe_bo_unlock(bo);
>+		goto out;
>+	}
>+	xe_bo_unlock(bo);
>+
>+	/* Phase 2: preallocate outside the lock; */
>+	ret = ttm_pool_prealloc_fill(pool, tt_caching, &pp, want);
>+	if (ret || !pp.count) {
>+		ret = ret ?: -ENOMEM;
>+		xe_gt_stats_incr(xe_root_mmio_gt(xe),
>+				 XE_GT_STATS_ID_DEFRAG_FAILED_COUNT, 1);
>+		goto out_err;
>+	}
>+
>+	/*
>+	 * Phase 3: re-take the lock, re-check, and validate using the prealloc.
>+	 */
> 	xe_bo_lock(bo, false);
>
>-	/* Re-check eligibility under the BO lock. */
> 	if (!xe_bo_needs_defrag(bo)) {
> 		xe_bo_defrag_remove(bo);
> 		goto unlock;
>@@ -1540,6 +1589,7 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
> 	place.flags |= TTM_PL_FLAG_TEMPORARY;
> 	placement.num_placement = 1;
> 	placement.placement = &place;
>+	ctx.prealloc = &pp;
>
> 	/*
> 	 * On success the move reallocates the backing at beneficial order and
>@@ -1591,6 +1641,9 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
>
> unlock:
> 	xe_bo_unlock(bo);
>+out_err:
>+	ttm_pool_prealloc_fini(pool, &pp);
>+out:
> 	return ret;
> }
>
>-- 
>2.34.1
>
