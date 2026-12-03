Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FD3606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mwkow2A/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DBF81126C2;
	Thu,  3 Dec 2026 00:16:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACFCB1126B9;
 Thu,  3 Dec 2026 00:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796257011; x=1827793011;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=vRypitKC4HQZc5x9gFNEwQREw4uvrwh8N8hk/8jo7dw=;
 b=mwkow2A/Wjfpm7SVDvkwTqqGMXaAIW0DryR9Z0oPuUOK369rIa44jzCc
 PF4+zu2IHazIqF/hUGfRgHVw92FXBEiCxauuTn1iderGiMOOdc435I4NP
 Bh0MlQB+DWGT8V+g2h8tFzU8+7VVUhi6O8IkPKy+6d2q3JdNmQWxu0c37
 FTr9f5EKws50ADcN7XrEdMl6MdqbU50EfQwQ+61FjfkFE55ciBdfp/H0+
 u/pVmQR1a0jW2GHYlciYvK2GKMzxw+bQiAVPA87S9qntlIMUDCHAXXKMu
 iWOdFN88aNZIyKd5EZxgl1x4zMBtxH7KY5bNAg5F/LswBccp88JwXtIyZ w==;
X-CSE-ConnectionGUID: WAwt0lwASxqtBvrm2uckYA==
X-CSE-MsgGUID: ELlQJaiCSm6KRGWZcB6ZPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5108545"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5108545"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 16:16:50 -0800
X-CSE-ConnectionGUID: xiQ0xY5WRc2EmO93/0qhlA==
X-CSE-MsgGUID: hzdri33JTr2W/8cyMqE9rw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13971050"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 16:16:50 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 16:16:49 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 16:16:49 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.66)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 16:16:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TbSibju9hslq0lpoEwwTaKe0y2BH9K7LdwOxz/+uQNvlj8xbfc1nC6uJswIUWlpAsSiZNf+IRNAGyYHSPDWwZ6l8pF67RPml7HZgPBjo15nNfX9zXd+I9uNyfzXhjAfM3uiNoFr4PxXn39GwtoiNQ8LGUZdB/SC9dd86zvL9eXFlCQZHyvbOQFdUZcv6FaG3QRCjPtzOx6aMDl1XXEwNghlLQC1Xdo5LIqSOKpHsQjLEvYxUzO54Bcj49JaeWCQP8v1QX9JXmO0HSUQXE4aLf/+blkQC7+o6gGMI32qbDTi13Mulvs03vl2TTbqRb1ZXb94bTYRn/3TssO3BdCSkbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fl4sm/ZAU7SX6j94JfCENEqLA3gsPA4nnlD79BpQzEU=;
 b=HfZRcwsj3cX6oYQozEkLR4NcHPCaIZBg+EvpJl4kpRaI8AvFzgHugCAf9xy1J6eNzBUy0xvvXJ1TpjfLRJRay05024nCEH4+7bnOfCdTMZhjyI/U7SEUNwsqydavDhmCCtPbxaS/psiirv0YLp9ZUOWjNwfm2miHM1g1vX/lX4gWhHglrSRZhEneYlTTz6uJdgmKA0zZQ5BkYbUGtq6y74+hFC0+BZknNR+D7I+9OM7UoWsT8H+/Aps0woKZP5nkKnfutIZk63ylJMDmQ41EtPJ4Jf3eee+g4KDepZZulnArna6v4GdNvvfZ7vqGn2q3NSl8WE78E5+6i41+lviM8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by PH9PR11MB509077.namprd11.prod.outlook.com (2603:10b6:510:3e4::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 00:16:46 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 00:16:46 +0000
Date: Wed, 2 Dec 2026 16:16:44 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v5 11/36] drm/ttm: Add full out-of-lock preallocation for
 ttm_pool_alloc()
Message-ID: <axC07EXXPOS7qlb8@gsse-cloud1.jf.intel.com>
References: <20261202233323.3743190-1-matthew.brost@intel.com>
 <20261202233323.3743190-12-matthew.brost@intel.com>
 <sashiko-outbox-246793@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-246793@kernel.org>
X-ClientProxiedBy: MW4P222CA0012.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:303:114::17) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|PH9PR11MB509077:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ff13f31-f67d-4ba2-a0e0-08df50d2b79f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261009223027099003|261009221227099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: KhTqZZLzGN8aqt4Ymms1qqH0O00GjCVnny6a/KHmBpliTUT79IqEXUGNOCxb2UEz49lQwS7/ci3JeHtYosgYPww+2s10GPImNOonVM1HsphtdkGK/vRKzaUzS0CQiEzVwNPIavMFCHtZbmC5aVA5mIpohXImq+LdXPfLBxVJck2N0NrSuGGuHSkAgwe4EFY8+NFe++gtnchHxHd0Z8+yf29iGMA/002YP7yEw6rXPviPBeG0GIcGHqVC9zkw/Jv9JMJUPW9suNE36TN8PHMh7skHQKzUDdgs2i5LL06M3iFc7GUPDqKq43eWp/bUD3EBLUN7uk5nReLpiiCWeKIKQKfSx8EeLhGUX+741CoaBuH6mt3YYw7L29V4ULkW1DSpEdQDahYrLSCZ6sUI2pax12+12bD7Qd4HrvK0WaBOkZGKJ9stEiSkAzaeK5xHMlb5pyrR0Z9RGDl8eNOfoiZ6l6tzd74SZ+ZBBhrG0ME6zV1eHPUhn6JypXbO3pVBdK+UrHDdmCKzchbdprxtFEr1xiSst80QesJvgw8+Wibpg2F/k1jrGmi4gNNzYcre2c4kTlOyrDuNj1w4Bi1ewmO+pPsBw8C9NaVCU5dMDttWXYg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261009223027099003)(261009221227099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?c4nTbXTakCr8OfZPTKfkhxLIfw76YJM1vKG1Rm0H7u41qB+btXh8/drIZx?=
 =?iso-8859-1?Q?qUBDUx4QkoI7BsXNsWAV+Edptac4ePLCMaJsG2sMHV5mhmxbjACvk5nRnY?=
 =?iso-8859-1?Q?EFBT8Juq4zjAhCMe61eUxGCAjUDh0+wU+yZTUk5FUwRSwaHY9HDYl51OCt?=
 =?iso-8859-1?Q?dCXeMg9RXcP+ra6hrBZQM2VFJk7xhNS9DtcB8sxoy1FLwyRrRRO7cTHwIh?=
 =?iso-8859-1?Q?++QbQP8uTWFE6dJx05Qt4W6O69K1HRgjAHfPLo7zLZ6iyTVSptav0hxId3?=
 =?iso-8859-1?Q?l6G+iJx+URucb3fXYZpl6EjSZt/txWQv/AqpEjepcf5CYAHeeUlnzfFbbQ?=
 =?iso-8859-1?Q?VogX22l3kMH1uOIcAh2DiNQbKXE44xot/0Oy4FbkAkqLT28EUkYxmxLo2j?=
 =?iso-8859-1?Q?qdwCWMFGOzXOcMA2D9KI4216t+qiTDFunL6crWpVxbqBtRbtieIZv9Wqcn?=
 =?iso-8859-1?Q?IuoCqpo9z0M2u+2iuyE0V7r+8FmAWPzSaX/nW0Z3RftDoYNW1pkUlH/n1C?=
 =?iso-8859-1?Q?KCn/c6jIMU8hI5kKffIJ9+8NcWpHcyeqzsDyK+px98/SIQWVlH3n3HUWtL?=
 =?iso-8859-1?Q?L4txw5AN/FOEx8j24zkyvwh/8bXutbP6YwTFDtVUgEsC/a4PR9c1iiMBjf?=
 =?iso-8859-1?Q?nI9Q8fpJiQQ6PxMteT5cM2NjBbzr/EUjzAdayc51/XT1CnyPqZ8ndhH5p3?=
 =?iso-8859-1?Q?F0AmlEEDTLSVRFLwvKF+dCE6Cuqq/IApFed8VVumI/W/8a9cNH+I7Ys5Og?=
 =?iso-8859-1?Q?Qga3CrIeJbbCq8yYr5Y0PNtgfoPB6Or+u/CeCbGovSMPuJqit2ZGIol9ql?=
 =?iso-8859-1?Q?q2J4vahSjqtwlSgy0/i2Ks2YFDHo/1y6wK+q9blCjJEaW+F+6ZvnWTLUBW?=
 =?iso-8859-1?Q?wnZS0P2qP4nmUjkybKMUzgRuM5lZZXwyNoHMw5kooRGtcfMbJ/XgJlYBwE?=
 =?iso-8859-1?Q?f4xjbY6T4LeNHs7hppU0O/LCoBDm/oqjYz+dV69YLYuIz7ViIYUpDvbvT9?=
 =?iso-8859-1?Q?iTjkvs9iCh0SJhrCWcT7K0B+pLrnUw1oB4h4cqKtu1JAWUKO4dGKVn/cDV?=
 =?iso-8859-1?Q?0S96x5lmKaHaX+BPXPs5B6mMJZbulQxnWUu/mrSYfwRh5Z6eislRt00749?=
 =?iso-8859-1?Q?QvxYuHk6ChM1Lf1TajAb/rPNtrvpD0eD8logkvgOTT1gja4+wVBn9Z+LDT?=
 =?iso-8859-1?Q?pHY0sgK2TfnK2hFuLp7bxiuuX+Wl39O+XGJ+0Zmgd6ouhqIpAuIhpjGEqJ?=
 =?iso-8859-1?Q?TJ149T8d2uCujkDMZIZy68EkQEFKoMFvtKXVIRCMD3NfR36v1UKNiTcMLr?=
 =?iso-8859-1?Q?SsnLETd8Rul/oGMYrX1fxZWwU+9TyeuPwK9ELX2AE9IToGlRWiAN71R4Fe?=
 =?iso-8859-1?Q?oP+fVUGBe85fl9Sw6GDE1CXD6xeYIRZVWUBBtb6Nk8U4YsLZTHbAQ7/TMx?=
 =?iso-8859-1?Q?XQ+QjAu5t4DMWs5JN4poENKG+GlFZ8fqncMVEugCzV8AUU6A7Vbm34HidE?=
 =?iso-8859-1?Q?w92QMmFGyEo8jOLtKkSSfrkTQJxxhFm0J2aoozN472nvYZ9Ih3VEngHb3v?=
 =?iso-8859-1?Q?4zNFGBrF5TcH4e1CLMe8t4Z1HbsKv7kZezT4jB5sXhZzcOUZF/jRaDr1ey?=
 =?iso-8859-1?Q?JxBD3Cod/g7eex7RcezvZ9S8Qox/GUlPaj+mNN26+SUOvY55Je0tsj1CFr?=
 =?iso-8859-1?Q?0CEUFobRsQByLNpUyZ4V4kepA6FYzp5QSHShH5RKoaSee9qgpIrTrdAhAU?=
 =?iso-8859-1?Q?QZ2SfAcVnQgQgXgH7KXi6uIpANvGRNCgzpDKZH1mPtRkxZeI4eeruswLd2?=
 =?iso-8859-1?Q?k18o3NaFeGGWJnSw7a82ucts1t4fSY8=3D?=
X-Exchange-RoutingPolicyChecked: h40IwODSUiGYD2TBKz6cq9waWof5c9k7nvH3QcBMAFqd8YouKLZDUq0MU9+QlzjR24ZsCzP3NfiItVa77b8l2Xe55hqVKoGmEIdVLypVotyYZ+4CGByfHCv0Tkmkeio5LwL6IufbyZLrRR1UpZSpHkXygfw237Zw/932PwIYOenGmJ6MZ1bRcfiiNo/4iGdnmmjXoVGmXczl3c6gkyJWKLFYd5Do2sDDYzNUKtEG0nlQZ4Dst1+S/bz0m60M2V4N97wchFwh0+iXUYDGixSWzKxyso5LC+Fc2Uit1Ei9iW97ox4dEZxsvwNrlQpNfbW9uGnL/sc6QSAe30uuTdREKw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ff13f31-f67d-4ba2-a0e0-08df50d2b79f
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 00:16:46.5212 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TJ9CppXP+JYeYaXkiTlnB4fKioeJj7A0Vkuj+C3/0Q3e/xc/M4UxPOyGHW6/O1M2K9xLKdKrkqo2CCaaX27jcQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR11MB509077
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

On Wed, Dec 02, 2026 at 11:59:42PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/ttm: repeated empty-pool list_lru locking in
>   ttm_pool_prealloc_fill_full()

IMO micro-optimization but it exists in the main alloc path so might as
well add it here as it simple enough to code up.

Matt 

> --
> 
> commit a9c3c46ffa013c41ec426391623e966b58881b75
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/ttm: Add full out-of-lock preallocation for ttm_pool_alloc()
> 
> This commit adds ttm_pool_prealloc_fill_full() to preallocate the entire
> backing of a system-memory ttm_tt at mixed orders outside the dma-resv
> lock.
> 
> > diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
> > index fa76f880d5632..7b1736324f7e5 100644
> > --- a/drivers/gpu/drm/ttm/ttm_pool.c
> > +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> 
> [ ... ]
> 
> > +static struct page *ttm_pool_take_page(struct ttm_pool *pool,
> > +				       enum ttm_caching caching,
> > +				       unsigned int *order, gfp_t gfp,
> > +				       bool *need_caching,
> > +				       bool beneficial_reclaim_backoff)
> > +{
> > +	unsigned int beneficial = ttm_pool_beneficial_order(pool);
> > +	struct ttm_pool_type *pt;
> > +	struct page *p;
> > +
> > +	*need_caching = false;
> > +
> > +	if (IS_ENABLED(CONFIG_FAULT_INJECTION) && beneficial &&
> > +	    *order >= beneficial &&
> > +	    should_fail(&beneficial_order_fault_inject, 1)) {
> > +		*order = beneficial;
> > +		return NULL;
> > +	}
> > +
> > +	pt = ttm_pool_select_type(pool, caching, *order);
> > +	if (pt) {
> > +		p = ttm_pool_type_take(pt, ttm_pool_nid(pool));
> > +		if (p)
> > +			return p;	/* pool page already carries @caching */
> > +	}
> > +
> > +	p = ttm_pool_alloc_page(pool, gfp, *order, beneficial_reclaim_backoff);
> > +	if (!p)
> > +		return NULL;
> > +
> > +	/* Fresh system page is write-back; caller applies @caching in bulk. */
> > +	*need_caching = true;
> > +	return p;
> > +}
> 
> [ ... ]
> 
> > +int ttm_pool_prealloc_fill_full(struct ttm_pool *pool,
> > +				enum ttm_caching tt_caching,
> > +				struct ttm_pool_prealloc *pp,
> > +				unsigned int num_pages,
> > +				bool beneficial_reclaim_backoff)
> > +{
> 
> [ ... ]
> 
> > +	while (remaining) {
> > +		unsigned int order = min_t(unsigned int, highest,
> > +					   __fls(remaining));
> > +		bool need_caching;
> > +		struct page *p;
> > +
> > +		for (;;) {
> > +			p = ttm_pool_take_page(pool, tt_caching, &order, gfp,
> > +					       &need_caching,
> > +					       beneficial_reclaim_backoff);
> > +			if (p)
> > +				break;
> > +			if (!order)
> > +				goto apply_caching;	/* short fill */
> > +			/*
> > +			 * Genuine failure: retry one order down. A fault
> > +			 * injection lowered @order to the beneficial order
> > +			 * above, so this drops it below - landing on a
> > +			 * sub-optimal (defrag-worthy) chunk.
> > +			 */
> > +			order--;
> > +		}
> 
> [Severity: Medium]
> Should ttm_pool_prealloc_fill_full() stop probing the pool at the current
> order once ttm_pool_type_take() returns NULL, the way
> ttm_pool_iter_acquire_page() does with it->allow_pools?
> 
> In the in-line allocator, once ttm_pool_type_take() misses at a given
> order, it->allow_pools is cleared until the allocator drops to a lower
> order.  Here, ttm_pool_take_page() calls ttm_pool_type_take() on every
> iteration of the while (remaining) loop.
> 
> On x86, ttm_write_combined and ttm_uncached use the global pool types, and
> ttm_pool_type_take() -> list_lru_walk_node() unconditionally acquires and
> releases the list_lru spinlock even when the list is empty.  When the
> global WC or UC pool is empty and allocation falls back to order 0 (for
> instance when beneficial_reclaim_backoff skips reclaim at higher orders),
> preallocating a buffer object acquires and releases the global order-0
> list_lru spinlock once per 4K page instead of once per order, contending
> across concurrent unlocked preallocations.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261202233323.3743190-1-matthew.brost@intel.com?part=11
