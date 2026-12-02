Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5FB606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 19:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UsSo9us9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F91B10EA11;
	Wed,  2 Dec 2026 19:55:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9CC410EA11;
 Wed,  2 Dec 2026 19:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796241319; x=1827777319;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=PYAujzR28U2wGn+9Y6gKKEx7GLhrW8jlo+A8fivndo4=;
 b=UsSo9us9wZnXIJBrn9TYa+PKWaYfJKeUmBgOtpiDH5rMrEmP8XBosJtV
 KmpxfVC6q1ebtqFpLEko8NNpUX2/WLkVXEqcUgrXeHVI5tRS84HPOHxrk
 6VZXQwb8F9zYa1JVYuO+nWJ8dfteEexbo5l/5Y1CO4hVDVjdSmeOUoMt1
 ZjvKWfz0rjdVvdY9YxeBGCn4vGUP7adi8WFQ8bv3gmc1jHfOAzfCt0k3j
 WGLitTKLn7v3Az8P08kUb153lmRnukhgLK0a/GCNHQUsg6kZmKs0yBg9V
 kWFj4pMjIqpyioyjtSyqka142DVTIlXmuf2UvKItmxpUl3NdrSSUpMLtF A==;
X-CSE-ConnectionGUID: LuAagB7PR6SuA1OwscGwOA==
X-CSE-MsgGUID: nffcpWq5SlWFJDNFqHuXsA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5145312"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5145312"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 11:55:19 -0800
X-CSE-ConnectionGUID: qrnxJ4jRSAq/XXRweN4kvA==
X-CSE-MsgGUID: DVqEiCsBTWqvzEdnK15cRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="14182131"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 11:55:18 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 11:55:17 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 11:55:17 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.38) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 11:55:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T006Nn5X476ptJ9mREli4RZfnOQeZaHk4xQvw1cmOJ+ZYqdZ2Tgn7P0vmlKV+rluq1MJG0aMXFeSPCgZpTTMekU/L1mf9UGjhbllhT6iBPAiZt4P8hjkgVC13/Yc5rTG/SHy/ClJEfPXmuGZ0Kl3d0Rz+A9RXElZWmsDCvwtAfu2Z7pGKX6Nf//U9rbugt0pSgZbPpALBrour4N8nzt+KIU7eLVx793IAfGDVeqMDul/zEgHxByFrCXgz9rWrSNjc1EEVM6bQSBMJTRjoV5sAtnzyjwv9uujux+yp2In71YgJg0dPyf1hfJHVUiWrw+6vQHodjkDWunpfkPOMhs+vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=irtGnRFSBkp6tlJi7HUrgEItz9ouxy0zutZQ14NEIpw=;
 b=IxWIRmBdpkPyScCWABpR+b6eeJfAh4qQnapI6gKZRe4erRgNL8fQuvp2A9WLLTMFuUP0X2G60a5kmZLeVPka07y5v0W500wtWhgWpqHh2X0hcaINZIevZljU7Vjlo2//dgkb6jl0IMr/god9XjE9oSFub8FJbk+/rhtLYtP/18MM8MvqvWLWmOoKpRCwWAbUgspE6/5JRKgYrcKAKS5xHNLkVZaOCEHqkJB8sYVaYcGZEvEmu/qyLRdkMYPBOqSAznblhQmyUmc6Y2M7+dt/y5OXVfstHXTwk0uhcXoztbID2jDiVL6DNoBpd0flvvskqlgIxmubYxjVOWUSoh0asQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by BL1PR11MB5318.namprd11.prod.outlook.com (2603:10b6:208:312::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 19:55:15 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 19:55:15 +0000
Date: Wed, 2 Dec 2026 11:55:12 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v4 09/33] drm/ttm: Preallocate beneficial-order defrag
 pages outside the lock
Message-ID: <axB3oOcqUviq6jcm@gsse-cloud1.jf.intel.com>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-10-matthew.brost@intel.com>
 <sashiko-outbox-244495@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-244495@kernel.org>
X-ClientProxiedBy: PH8P221CA0062.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:349::14) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|BL1PR11MB5318:EE_
X-MS-Office365-Filtering-Correlation-Id: 20f0b605-6904-410f-121e-08df50ae2ecd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009223327099003|261009220027099003|261009221727099003|261009221227099003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102130727099003|261102123227099003|261026140227099003|261022075727099003|261021121427099003|261026121527099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: tLNWAjZ280LhJRELEHV4pis+frJg9IxjJLFZHp/gLG6K29O7Ud0ouQspUv5DEJIGa8qDPsUnAnewrgvv10s/sDxt4yAezAy4tYIjrstHLFSlLe7dpiwoQ1UgFCKijxT2n02xb+NtS837xLSzUMK+Funfr4zba7+S/AZUaX4uqOK3nR+bkyp75lpHd76UABkeTafsCimXpq5Jw9XUjuZw3cRjBhErmlyIHothidCmApyvhkoECbr3Psdg6ymYFANqs41NZ/BOAyRNEhjysAJhA9SWoT36ZtogIo6js+PY6QPFf8zxlnCyRa1mOKQUen7M1zpUGHD4s5Ei6lJiG1wnRvHAcdOnu5SiOlhZgd4sa3mudxP0uw7HvIhBfvjlgkNf+etxLxXtOmnJvtK2H3ueWGVWI2tw2li4kzhS1H1ZYtp1+nFP7a+P6TXw0brXB5aDONrkcbdhRgF0GZ+I5Wlsq0t4F2tRdOoBpMayvdfV+oh6AH1DIcjXyIu/SlOKcGwnfPo+6RSd7YyvaCdNhbxeDzp7vdttnvO8KXkTRoEDITatc1xEgCGK4sYYs6+yGKLL8RgOsPn2CFTKrnbZx/dDCL5sVJ9ntTn8hMzH02chfZQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223327099003)(261009220027099003)(261009221727099003)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102130727099003)(261102123227099003)(261026140227099003)(261022075727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?Kq5Vk7exuT55G3BchvLHMc/zGa59Pr6Ncf97SJRQovPcK/+Pj638VuhCTi?=
 =?iso-8859-1?Q?IG5Qo5kYAGToB9BwhGGkj1bLuKNl5G9doSi+BaQwaUw1jlayaBJOmSku/K?=
 =?iso-8859-1?Q?+rtNPaHcxkgLfrsx8T7GbRMKJyfk+rgAoByeMWcBJD1vJ78EAWGHGTihO6?=
 =?iso-8859-1?Q?Bn22jdiVvRnNu/GenHdddz/IgDTaqT/tysGE2u+NwIb8cPMprommdfb7ww?=
 =?iso-8859-1?Q?hJRt2U654LP/ty36X8v8WJ4RIpLWnXSDUyIlZPmhm9lPqFS9mvQWFX7pnH?=
 =?iso-8859-1?Q?OVvCEvkK/r+8wxXMI7xlc9hJOO3kHFSfX26hWM7EdjqnVLQ13tdYwy8ctX?=
 =?iso-8859-1?Q?W/NmZC5PiyYe8hJf3Q/dJM074d5NjTXAHrgAUKxNEvRVnRLSQdii/mCB/w?=
 =?iso-8859-1?Q?svEIpI7pZv0jpPnI8KoUEBwVF+839sPw3ZkX6u9ZE9RuJs59BbL6qcJABg?=
 =?iso-8859-1?Q?3LD/t9RUl5uHLgM6MQkPk47YxrkmW+tSABaGBxVgWFy4wTmeqemuTE1yUR?=
 =?iso-8859-1?Q?SkH/MfYSSP/mwS2p+K5/3643DhKEteMI/twD280uv96INJ/qsaEKMICtmG?=
 =?iso-8859-1?Q?A/thhNRyDrJkslryqAU9QLiM6Nqh5Uhfk/codw991RiA9k7h21iE1ntmEN?=
 =?iso-8859-1?Q?6RcPu5EFlqMXZIvp1z9VnZq/RQ6xCcdq+swLZpkzFEFt2c3K0jOGrrGPwe?=
 =?iso-8859-1?Q?GcNPwZQgvGGbvQyo/J/4uO1brkTmIKNu3JSfjIqeJIegthlYPmQGmV6ZDC?=
 =?iso-8859-1?Q?lYuTtmkME+15OYoP/SuAjeC9wbXe/dW5vMnfcq0kfiCDdC2a3qaXl0rDT5?=
 =?iso-8859-1?Q?CY51727/GfrD1dHZDKJlr2gDo7JSocLqhEn9rBZTBZFE4PKa9an+smusY3?=
 =?iso-8859-1?Q?AR/qb/FG9xG11Mi939L0UQ2ATDsZNfevdFOAeY3N+o6JcOamkBSxzn+jmn?=
 =?iso-8859-1?Q?EssPH13Ztx1VTTYH8Gt/F0UW1Hb57O0oBcSDuxJ9NEFPFa6FbJ0y6ky95k?=
 =?iso-8859-1?Q?ErUMrDN8HCt+7ZTsQn3R4TJHxMuz4S4ymxw401pNL37Bm9emOsP7jnt0zB?=
 =?iso-8859-1?Q?6KHDrBK3rpvTooipGgCoqbYLyD1aYIoAX4ERBLszKyxke3cG/6Z7qRMyrj?=
 =?iso-8859-1?Q?FaoY5G/TPXMsrlWeq7oyxAlBxCyeNX1n8p5PtphmPFnkD62LN5Y64cLKSv?=
 =?iso-8859-1?Q?+4NwkdcGdWX9dp59oNAZ3U8UrAo2+hY4wJ0OkIYGhXWpmyPVY3w2VWOMhA?=
 =?iso-8859-1?Q?gJZvOum4knbGuwoYm3IlK6xZq+W8zsqUG10jeNLGJkCCq+EDxHKd3ob0cd?=
 =?iso-8859-1?Q?RhTAlr4iZ7KC0SvDwJq0PPyWAy8e5RD7k2SVoBU0MzHEXeYsogwlVHQnkb?=
 =?iso-8859-1?Q?dG3zlgWj7d0oVgIzRNkjApiiEVcTqBm6HUqMtBQP7tEdkZ5sx1tAuWAuJ9?=
 =?iso-8859-1?Q?57EoDIz+VIavelY2La0g4SnywohED9noF7tmRC5kGgwJHc92uKuH15+FgF?=
 =?iso-8859-1?Q?zG3rwN3xC/PkqwMDzdmY1RV58OZk8R1GitLf5DbahBEQy+YrKi1c5mGlKN?=
 =?iso-8859-1?Q?9i06AN3JaYXTkSmxXY1m0Iuf+5XazRUxNRm+bGd0mhTRNZkaT1G4zLeupZ?=
 =?iso-8859-1?Q?lfBdGyn7rMARQgd0xlmOHI1zu3r7YMsebwfCf50rKximcjvna86ghqjCj7?=
 =?iso-8859-1?Q?sKsT+O6a/+bvDLyNoOvFT6Db1VlGifK4FuZxTzkh2qquvSDKbh2h9x1gEH?=
 =?iso-8859-1?Q?1xalZeIlfq+LKa5x+isLidFG/fIbJKhhK72H8/ifxYlTDan3zygjvUGW6f?=
 =?iso-8859-1?Q?oWEkdMJ+4A=3D=3D?=
X-Exchange-RoutingPolicyChecked: WcAuK0Xzfuq1j9MWK4UrII9Xb3nzEY1tq24qhXIb/uJqIzVAIO4Ut5nOGAgmULBs3sq5BtzVP4nN9a7i3AS8z99Xz2aqx7xnnrRxSKHSm7XmJqDW5IaRuGffduRhoF1odH8f4fAltumtEW/Zx33v/rxDAg9J6cJljDWH7/ZHgBILZm4Bu2anX65kCp5uVfjC1+DdAbyp+8vkGlwZb9Twx3r8xsRHLaGaLJwQ1fiZK0/sfUPkI40oxqcreD0pmP+xMCkpMSthxzwMIfA/pC0TKXiIM2VzI6CQZA4eWOpCK8zu/ZTjGAnN5fXk/PJF6nVqLEhomApf/quzLvnDfBRO/Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 20f0b605-6904-410f-121e-08df50ae2ecd
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:55:15.0952 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ktb9cvRd6laOLFMUNon5oVVgnJ0waZH/EPrYmWVaO5ohTYanmtoxc8m9ilGOUwcnryNXpusNY2r6GYTfVL7WWA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR11MB5318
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

On Wed, Dec 02, 2026 at 12:23:07AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] drm/ttm: lost nr_suboptimal_pages in restore->snapshot_alloc
>   on restore retry
> - [Medium] drm/ttm: nr_suboptimal_pages counts unupgradable unaligned
>   tail chunks
> - [Medium] drm/ttm: ttm_pool_iter_harvest_rest() succeeds with zero
>   allocated pages
> - [Medium] drm/ttm: ttm_pool_prealloc_fill() and fini() bypass WC/UC
>   page pools
> --
> 
> commit 9332f88fafed52e6cb7db307cefb6601ea48bda1
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/ttm: Preallocate beneficial-order defrag pages outside the lock
> 
> This commit adds out-of-lock preallocation of beneficial-order pages with
> bulk CPU caching updates for TTM defragmentation moves, and tracks the
> number of sub-optimal pages on each ttm_tt to size the preallocation.
> 
> > diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
> > index 9e95e368ff829..7dcc79458b5ee 100644
> > --- a/drivers/gpu/drm/ttm/ttm_pool.c
> > +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> 
> [ ... ]
> 
> > @@ -903,6 +909,9 @@ static int ttm_pool_harvest_page(struct ttm_tt *old_tt, unsigned int order,
> >  
> >  	alloc->caching_divide = alloc->pages;
> >  
> > +	if (order < beneficial_order)
> > +		alloc->nr_suboptimal_pages += 0x1 << order;
> > +
> >  	return 0;
> >  }
> 
> [Severity: Medium]
> Does counting every chunk with order < beneficial_order here (and in
> __ttm_pool_alloc() and ttm_pool_restore_and_alloc()) include the trailing
> unaligned tail of a BO whose size is not a multiple of
> 1 << beneficial_order?
> 
> Chunks in the final partial region beyond
> round_down(tt->num_pages, 1UL << beneficial_order) can never be upgraded to
> beneficial_order because ttm_pool_alloc_find_order() caps the order to
> __fls(alloc->remaining_pages).  Including those tail pages in
> tt->nr_suboptimal_pages causes callers that round
> ttm_tt_suboptimal_pages() up to beneficial-order chunks to preallocate,
> remap caching on, and then tear down one extra beneficial-order chunk on
> every defrag pass that __ttm_pool_alloc() can never consume.
> 

I think will cause an 1 page over-alloc on the Xe side of things, so we
should probably not count unaligned tail pages. It also makes debugfs
entries look a bit odd too.

> [ ... ]
> 
> > @@ -961,6 +971,173 @@ static int ttm_pool_harvest_remaining(struct ttm_pool *pool,
> >  	return 0;
> >  }
> >  
> 
> [ ... ]
> 
> > +	while (pp->count < count) {
> > +		struct page *p = ttm_pool_alloc_page(pool, gfp, order, false);
> > +
> > +		if (!p)
> > +			break;
> > +
> > +		pp->pages[pp->count++] = p;
> > +		if (cpages)
> > +			ttm_pool_prealloc_stage_caching(cpages, &ncpages, p,
> > +							order);
> > +	}
> > +
> > +	/*
> > +	 * Apply the requested caching to every collected page in one shot. On
> > +	 * failure the pages' caching is indeterminate, so drop the whole bag
> > +	 * (freeing restores write-back) and let the consumer allocate in-line.
> > +	 */
> > +	r = ttm_pool_prealloc_apply_caching(tt_caching, cpages, ncpages);
> > +	kvfree(cpages);
> > +	if (r) {
> > +		unsigned int i;
> > +
> > +		for (i = 0; i < pp->count; i++)
> > +			ttm_pool_free_page(pool, tt_caching, order,
> > +					   pp->pages[i], false);
> > +		pp->count = 0;
> > +	}
> > +
> > +	return 0;
> > +}
> > +EXPORT_SYMBOL(ttm_pool_prealloc_fill);
> > +
> > +/**
> > + * ttm_pool_prealloc_fini() - Release unconsumed preallocated pages
> > + * @pool: The pool the pages came from.
> > + * @pp: Prealloc bag to drain. Consumed pages (< @used) are now owned by the tt.
> > + */
> > +void ttm_pool_prealloc_fini(struct ttm_pool *pool, struct ttm_pool_prealloc *pp)
> > +{
> > +	unsigned int i;
> > +
> > +	for (i = pp->used; i < pp->count; ++i)
> > +		ttm_pool_free_page(pool, pp->caching, pp->order, pp->pages[i],
> > +				   false);
> > +	kvfree(pp->pages);
> > +	pp->pages = NULL;
> > +	pp->count = 0;
> > +	pp->used = 0;
> > +}
> > +EXPORT_SYMBOL(ttm_pool_prealloc_fini);
> 
> [Severity: Medium]
> Do ttm_pool_prealloc_fill() and ttm_pool_prealloc_fini() intentionally
> bypass the TTM page pools for write-combined and uncached allocations?
> 
> Unlike ttm_pool_iter_acquire_page(), ttm_pool_prealloc_fill() allocates
> fresh write-back pages from the buddy allocator via ttm_pool_alloc_page()
> and runs set_pages_array_wc() or set_pages_array_uc() instead of first
> taking already-cached beneficial-order pages from ttm_pool_select_type() /
> ttm_pool_type_take().  In addition, when the prealloc bag is short or
> exhausted, ttm_pool_iter_defrag_exhausted() stops the loop before
> __ttm_pool_alloc() can take available beneficial-order pages from the pool.
> On teardown, ttm_pool_prealloc_fini() frees unconsumed chunks through
> ttm_pool_free_page(), which calls set_pages_wb() individually per chunk on
> x86 rather than returning them to the pool via ttm_pool_type_give().
> 

This is intentional, once we miss on higher order page I think we really
want to trigger aggresive reclaim to attempt to restore core MM health,
thus I believe bypassing the pool is the right move. Since this runs in
the background if this takes long than going to the pool, it really
isn't a huge deal.

> [ ... ]
> 
> > @@ -1006,16 +1184,20 @@ struct ttm_pool_alloc_iter {
> >  };
> >  
> >  /*
> > - * Defrag move budget exhausted: the upgrade can make no further progress this
> > - * pass. Snapshot @defrag_capped is set only when a byte budget was in force at
> > - * entry.
> > + * Defrag move budget exhausted, or the out-of-lock prealloc bag ran dry: the
> > + * upgrade can make no further progress this pass. Snapshot @defrag_capped is
> > + * set only when a byte budget was in force at entry.
> >   */
> >  static bool ttm_pool_iter_defrag_exhausted(const struct ttm_pool_alloc_iter *it)
> >  {
> > +	const struct ttm_pool_prealloc *pp = it->prealloc;
> > +
> >  	if (!it->defrag_old_tt)
> >  		return false;
> > +	if (it->defrag_capped && it->alloc->defrag_bytes_remaining <= 0)
> > +		return true;
> >  
> > -	return it->defrag_capped && it->alloc->defrag_bytes_remaining <= 0;
> > +	return pp && pp->used >= pp->count;
> >  }
> 
> [Severity: Medium]
> If ctx->prealloc is passed with pp->count == 0 (or is exhausted before any
> new chunk is allocated, so it.alloc_count == 0), does
> ttm_pool_iter_defrag_exhausted() cause __ttm_pool_alloc() to succeed after
> borrowing 100% of defrag_old_tt?
>
> When ttm_pool_iter_defrag_exhausted() returns true on the first iteration,
> __ttm_pool_alloc() calls ttm_pool_iter_harvest_rest() and returns 0 with
> it.alloc_count == 0, unlike ttm_pool_iter_lower_order() which returns
> -ENOMEM when it->alloc_count == 0.  Committing a zero-progress defrag move
> still unmaps userspace mappings, runs driver move/rebind callbacks, and
> re-flags TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED.  This also contradicts the
> ttm_pool_prealloc_fill() and ctx->prealloc comments stating that the pool
> falls back to in-line allocation when a fill falls short.
> 

This one should be fixed.

> [ ... ]
> 
> > @@ -1262,6 +1459,8 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> >  			alloc->defrag_bytes_remaining -=
> >  				(s64)(1UL << it.order) << PAGE_SHIFT;
> >  
> > +		if (it.order < it.beneficial_order)
> > +			alloc->nr_suboptimal_pages += 0x1 << it.order;
> >  		it.alloc_count++;
> >  	}
> >  
> > @@ -1326,6 +1525,9 @@ int ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> >  	/* Report the unused defrag budget back to the caller. */
> >  	ctx->defrag_bytes_remaining = alloc.defrag_bytes_remaining;
> >  
> > +	if (!ret)
> > +		tt->nr_suboptimal_pages = alloc.nr_suboptimal_pages;
> > +
> >  	return ret;
> >  }
> >  EXPORT_SYMBOL(ttm_pool_alloc);
> > @@ -1378,6 +1580,15 @@ int ttm_pool_restore_and_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> >  
> >  			if (ret)
> >  				return ret;
> > +
> > +			/*
> > +			 * __ttm_pool_alloc() counts each freshly (re)allocated
> > +			 * chunk against nr_suboptimal_pages, but a chunk whose
> > +			 * backup copy was interrupted and is finished here
> > +			 * resumes past that loop, so account for it directly.
> > +			 */
> > +			if (restore->order < ttm_pool_beneficial_order(pool))
> > +				alloc.nr_suboptimal_pages += 1U << restore->order;
> >  		}
> >  		if (!alloc.remaining_pages) {
> >  			ret = ttm_pool_apply_caching(&alloc);
> 
> [Severity: Medium]
> Does updating alloc.nr_suboptimal_pages after ttm_pool_restore_commit() in
> __ttm_pool_alloc() and ttm_pool_restore_and_alloc() lose that count from
> restore->snapshot_alloc if a later step in the restore fails?
> 

This is real and fairly simple fix.

Matt

> ttm_pool_restore_commit() saves the post-commit state before returning:
> 
> drivers/gpu/drm/ttm/ttm_pool.c:ttm_pool_restore_commit() {
> 	...
> 	ttm_pool_allocated_page_commit(restore->alloced_page, restore->first_dma,
> 				       alloc, nr);
> 	if (restore->page_caching == alloc->tt_caching || PageHighMem(restore->alloced_page))
> 		alloc->caching_divide = alloc->pages;
> 	restore->snapshot_alloc = *alloc;
> 	restore->alloced_pages += nr;
> 	...
> }
> 
> Because both callers increment alloc.nr_suboptimal_pages only after
> ttm_pool_restore_commit() returns, restore->snapshot_alloc retains the old
> nr_suboptimal_pages value.  If a subsequent chunk fails allocation (or is
> interrupted on its first page in ttm_pool_restore_commit()), retrying
> ttm_pool_restore_and_alloc() reloads alloc = restore->snapshot_alloc and
> drops the committed chunk's suboptimal page count, which can leave
> tt->nr_suboptimal_pages undercounted or 0 even when
> TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED is set.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201234915.3305331-1-matthew.brost@intel.com?part=9
