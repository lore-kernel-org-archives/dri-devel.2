Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058EE606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lIWsdvF5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 644981126AE;
	Thu,  3 Dec 2026 00:08:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D209B1126B1;
 Thu,  3 Dec 2026 00:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796256505; x=1827792505;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=V1GDMaE+Uur+8L8bZDOGqkZSq+jBWGIT7geS+ehdXrw=;
 b=lIWsdvF570ehVOYCidPTkPrVn2bdP/Vrql3BLF0r7IjjHMGBgI8Piqur
 x1qIFoPyfjTT7jGxznRXRqQtfwf+n61GjPgKAZOoFV/+02z9MT85dzOaB
 NrEggrhRd3u2lpOPu2ojYDJL/UmZmbS7ZCVzj4STMdyC6bzxFisV4oQ/v
 WlMcSKw6UuUy61jhSb/hb/5PcTqnnd0FlUKPoDD0a+Iq9f5e3SqSpf7Uz
 8fAnFCYu5h/F7q4ZxGWF+YKkcFMonPVl3qRKzHbJW8sRNP2iA59YP/sKa
 /GJOyShmKwV+hKUpOnUjMD2XYMzQJubyr06RFtS5GSfSyVeULB6/5F5j7 A==;
X-CSE-ConnectionGUID: Ve6F0UfXTiOiUPs+zaJScg==
X-CSE-MsgGUID: Q1X/Jg+lSlitMGQf69JBfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5096598"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5096598"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 16:08:24 -0800
X-CSE-ConnectionGUID: o4j6SFPhTCeiZwveNB2bEg==
X-CSE-MsgGUID: xVH1c7tVRqG1bzRNZS3Hjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13867191"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 16:08:24 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 16:08:23 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 16:08:23 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.54) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 16:08:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xYr83wVVilg/1OwYVZcWAi8v24ibNMJCBP7mObBEB7k4wgpaWvNzgnMPIemmWDPgPdCI8RDxjHjxj/8G3OVWHcL3caaxGV8HPp7AYJ+4/WDkler0y0EnxHpsTaVD8ViQEeuLEfHHVlYG917uBpBimYpK2a9JTmkbZuBhh0p+yEgWc7Osq/DoBhaFnnmG4Yey3Moi36EYy0TJkIxxlH43A9mnlQCTj3MECo/w3CJdm0SBoIMH1OP0Tktxe/q0f5lRumwBqh2mhxVevbWlJjxMK+HHZetd7LhSPoz9mNFSvqTAu28sbhF4CIIfCA/dNOWsLHywmVtPVEbL+LmEI2vZZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aYSJ6zIGkNkioBnCK+mjl9DUscIefqKnUv16AbpFQnM=;
 b=urV7i6H4WmVOf8JG9wVEXXzkbQES0MMC3mXFkbubOHu09vWreG0HwmgmzwV7nYRep+oKeSJOMLmqRLhsBvuEtQrVD9u/27kVZH7Ow3iSmOqY8HNfCbatC1y4CmxpmcgXBmiYzORi5bKNraDyhndLFq4ASpUcCM1j5EPJs19shQemm9brB4Pwt8FwDlPOYLGNeA1vlhHcN6tnOFd6HL+Pnacb7RfE+lb78GOBRlWdK7P5av+6sS/ySlnLYbtz7nq09EISHQX8qa5AmKwoUmAl7lprYeN9+mTq2obqfDTP0duoaHIWs8NwkwXIDHLlb0qap708300fIWGUnYvbUmbfJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by IA3PR11MB8938.namprd11.prod.outlook.com (2603:10b6:208:581::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 00:08:20 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 00:08:18 +0000
Date: Wed, 2 Dec 2026 16:08:16 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v5 10/36] drm/ttm: Preallocate beneficial-order defrag
 pages outside the lock
Message-ID: <axCy8BWvT6kXKSdd@gsse-cloud1.jf.intel.com>
References: <20261202233323.3743190-1-matthew.brost@intel.com>
 <20261202233323.3743190-11-matthew.brost@intel.com>
 <sashiko-outbox-246788@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-246788@kernel.org>
X-ClientProxiedBy: MW4PR04CA0068.namprd04.prod.outlook.com
 (2603:10b6:303:6b::13) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|IA3PR11MB8938:EE_
X-MS-Office365-Filtering-Correlation-Id: 9e35cc5e-cee5-4c62-69d2-08df50d188c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261009223027099003|261009223327099003|261009221227099003|261009220027099003|261009221727099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: AEA0TFAtn1iuN1qvizOpM0RdtJ+yUES4ckISt9KB126iJCX96E6nBV4Fjl3bw8vcc/e3sMtl88JhbTt068Qhrsuqm5Cpc8hpVd9BD3sDQxVR9jy0ReLr7vpJbb7zceZ4TkGBcda7iCVHZdpkdBvAP0E1kVXTj/uxwA/xbaUmGVy5cL1iVh7Eggn/R+/7gOj+ksbo6akoct1W2pX8CNZATx5rACvmrfDnBJu3bnUPnTsMBELtNIYNizBMxIYDaMOXbo0mRLiplTkhdxpBCzsAR+rMkb2e18vFQVn97y7nBtOXP25ZW88cwtSOb/q/agqn2ZzFGhWCaRmCZoQ6RqlhefCQRtTnOX5/Uf8CqT1zuwNDVcw8hEqO8bj4Jru5v6s8ar5qjp1wmfxt1FGMFwSydevQhXjEGc/b9F2Wfc7DTj1vBs1NJzOYJlkrfGgvFyJFtMcSJM569bljVRBug6vEmF+GjeWZjSgYhNQxOvZOgI1798iTS5C/OEHq8O52EeB9AQx7+hdh/oQf+EbwDLZ00+A2n6S4rSauDbTgj2ZREatbu9e4KKXZQcmbMTi6kYMbDDAsAoc3P53qrHG2p0I6HTW625/T4LXgts9smlUHnn4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261009223027099003)(261009223327099003)(261009221227099003)(261009220027099003)(261009221727099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?MumQfSxreih+PSdHGmpGfnlGt7bzGH+gD/Jp45Zkk6LdiyOLtCusD9QzLi?=
 =?iso-8859-1?Q?j+NaI2Px/cG6UnPjvhIQof/vBAxSgzoF/thZk79Yak+nWYQIfPW6SupWhU?=
 =?iso-8859-1?Q?DMdzjAeq28x/8nhwkBSgmkZA9rmggkp4+tZjgj1fSnJRx9jqP+zb74+H4/?=
 =?iso-8859-1?Q?WZjHx0ftON+kUmXr4j3/E5pR7M1aRqb4+IGjPRiM8wYWgnlfN3t1IVvdx1?=
 =?iso-8859-1?Q?7F90LGLbY8cB4vMJTuEHZgi6+gcGJoR6lAAzRu9gGGydYFl66/dmZCVBA8?=
 =?iso-8859-1?Q?4JJfbvWG6ijD9Gu+1+M9KOx5TRMVgytXtFWuSbfVoGNbnhl9NGjyXtEW/z?=
 =?iso-8859-1?Q?M8DjREOAb0NZKl633cyUOyS04vgixIYV6AHMAgFHD6S0q6Irqt/nbi5ioU?=
 =?iso-8859-1?Q?NLaCtQshegyCfF7sEzheSJyhM+rmJC1IhoIg2vOQB0cGtiLRwXbEaoLh17?=
 =?iso-8859-1?Q?GcJustYQLrnWKjwVsPt6Dktb0VJ8cv3f2NCunmyGcwO2hsUgUmw1BtEOW7?=
 =?iso-8859-1?Q?Ryr+pnZcarxTQdKqfeelth6ZZuROGuk5glA8WX6V7ce1KN1ZlTbHgj/es5?=
 =?iso-8859-1?Q?LSEPJXHAg1j69GsY4hbXLDDFC57Evo/w0HY5GZ19HHnCZZUwICpIIHhxWB?=
 =?iso-8859-1?Q?rH35EQUwmvS/FPM5dhM4OcD/1tgTTaHYCi7+gGZnMOvGN31XvpjTymRZKz?=
 =?iso-8859-1?Q?6VzSI7D+P7avPn0fxlzrIu2MilwxawrXKPqupJaP+T848rp1tLk/KPMxF/?=
 =?iso-8859-1?Q?ynjRhkrBvbjlWFL4O5m7mKBnz4Xcsjd7GXwvh/qUj+JN2PG3D4Jm4EWwva?=
 =?iso-8859-1?Q?gRIO+dJpcbxac7H4Q56KC0bE3jq37y/NeN36dymys7h6nyYuW7DOSmBlva?=
 =?iso-8859-1?Q?h+6G8xUXdUFW2ISoYNimaSYn1YVaDOL8U6RxWPivv2LKjrJDHXVK5+iEbk?=
 =?iso-8859-1?Q?ykJunRKYz1x66fjNarRdDDTNbl6wtrQBRKsjcZqEC1Xq97YriIBtxovgEO?=
 =?iso-8859-1?Q?RUT+ZecxjaRU0DNJ5nCeaVVbCYlbV4AdvnfVtxcZ37E1+3eKIEBvhOu6uq?=
 =?iso-8859-1?Q?nJ8APHnnI25W58adZDplRUe56cS290qfLoMl7XHYEiv7H7u0rtb52j/pVC?=
 =?iso-8859-1?Q?cMXS1UXQ2OhEX7So+BulZhDvxAHp5ud2CMU9ervWq2DwrhOpz0p3FZT1W5?=
 =?iso-8859-1?Q?lyzGwgFSjf4fC/xputH9q+5zVwjJcgC9e1M0Zw574H0iRFbenTV9qZe/N6?=
 =?iso-8859-1?Q?+S9fy2rLafP6RR9VYP73Phd+sUxQqxy2mD+qDNhyTNONneuN5VkXLQjqz2?=
 =?iso-8859-1?Q?kZn2Co9vLGUGVMklrYLlicmgDLP9Fq9ZCz0LPqte8/Pt3xGUMvnYLVHLL8?=
 =?iso-8859-1?Q?HzuGJM18KfTyhe0Y91xuxFWEzHJhqLHJUaPKJozudqTBbWLq1hrjWIyPYk?=
 =?iso-8859-1?Q?svXeyScrpd8/YfIS04A7d5kf5JF+J0ZERDTSPHRL++F6kJy3ket2pyc1rh?=
 =?iso-8859-1?Q?Jd3ODzf1MKxHd8HOWWV6GQeCKds4UoJLYWWXN6mI8lhFVhNOwPO0NlkGjX?=
 =?iso-8859-1?Q?BS1i/ydzChkb1B8vNSkoEZBEyp5MQgHfI/GzlmbjFxUX4OUqeTgYy6E4cY?=
 =?iso-8859-1?Q?6Wgfu9LXNvqXIr7fLndtECdh2A/pyBkJphUKwQqkkafVdwwm4Rk00tVXnM?=
 =?iso-8859-1?Q?Oo+6y5wmlJ0qsRMNRCrcjW0PYvvqmA4EbLvIyL1juJ8E/iuDY/4dpewP/m?=
 =?iso-8859-1?Q?O3G4HuvShBMsrJENPZil1Ep7zvrIhdyOLOTiIEd0TLexveHHgFSSVI8hLp?=
 =?iso-8859-1?Q?nro6kAqK0khTx8/eT0VhzHym+1S90xY=3D?=
X-Exchange-RoutingPolicyChecked: VvLzveptvxgnTYiEeMnFmMtNG+pULd3esP4Ow9LbLmXt64gtFXbRaClz2jkRe1mqIyy5qBuTh1uqvb8ClRkfPcGOyQ1/RgSsoBgAHQJrvyUvdq4nYu6ZBXuD7hFJMnlGUtkDFOe4Oav+Q5MvQXagTC09Vbp9TWCc7qgkvyZs+Zizwt7x4lhyqzp3N7IE3/qNh1oEcUkffGHZxYnrtCxGtss3av4QgcpikBr88FTUg9qqI2TFcEsadS/HHVd1FPk3in5eZCmW3rQWHH9lzf4j2UW2sTjifoGCi43GFU8vY+KFOA1fR5PQnwZpPW7NXqDsrB+h7fC+AlftyVNP2ECb0g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e35cc5e-cee5-4c62-69d2-08df50d188c9
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 00:08:18.4495 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7aRXc58wcv/D86UHKanrKEPV0R+XkJz7cbdDx09dVG6MPfx7e6gQt8WapdO/dzNc2hju7SbVyDai06UdT5wXIg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB8938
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

On Wed, Dec 02, 2026 at 11:57:53PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/ttm: stale beneficial-order failure flag on resumed restore
>   in ttm_pool_restore_and_alloc()

This one looks valid, easy fix. Will adjust in v6.

Matt

> --
> 
> commit 5e2ee65385b61ac88536ccf836b08b653cbf5979
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/ttm: Preallocate beneficial-order defrag pages outside the lock
> 
> This commit adds out-of-lock preallocation of beneficial-order pages for
> TTM defragmentation moves and records the number of sub-optimal pages on
> each ttm_tt at populate time.
> 
> > diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
> > index 79538d776dde3..fa76f880d5632 100644
> > --- a/drivers/gpu/drm/ttm/ttm_pool.c
> > +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> [ ... ]
> > @@ -1384,7 +1628,7 @@ int ttm_pool_restore_and_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> >  		gfp_t gfp = GFP_KERNEL | __GFP_NOWARN;
> >  
> >  		tt->page_flags &= ~TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
> > -		ttm_pool_alloc_state_init(tt, &alloc);
> > +		ttm_pool_alloc_state_init(pool, tt, &alloc);
> >  		if (ctx->gfp_retry_mayfail)
> >  			gfp |= __GFP_RETRY_MAYFAIL;
> >  
> > @@ -1414,11 +1658,16 @@ int ttm_pool_restore_and_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> >  			kfree(tt->restore);
> >  			tt->restore = NULL;
> >  
> > +			tt->nr_suboptimal_pages = alloc.nr_suboptimal_pages;
> >  			return 0;
> >  		}
> >  	}
> >  
> > -	return __ttm_pool_alloc(pool, tt, ctx, &alloc, restore);
> > +	ret = __ttm_pool_alloc(pool, tt, ctx, &alloc, restore);
> > +	if (!ret)
> > +		tt->nr_suboptimal_pages = alloc.nr_suboptimal_pages;
> > +
> > +	return ret;
> >  }
> 
> [Severity: Low]
> Can a resumed restore finish with TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED set
> on tt->page_flags while tt->nr_suboptimal_pages is 0?
> 
> During a restore, ttm_pool_iter_lower_order() sets
> TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED directly on tt->page_flags before the
> lower-order fallback chunk is allocated, restored, and committed to
> restore->snapshot_alloc.  If ttm_pool_restore_commit() is then interrupted
> at restore->restored_pages == 0, it frees the uncommitted fallback page
> without advancing restore->snapshot_alloc:
> 
> drivers/gpu/drm/ttm/ttm_pool.c:ttm_pool_restore_commit() {
>     ...
> 	if (ret) {
> 		if (!restore->restored_pages) {
> 			dma_addr_t *dma_addr = alloc->dma_addr ? &restore->first_dma : NULL;
> 
> 			ttm_pool_unmap_and_free(restore->pool, restore->alloced_page,
> 						dma_addr, restore->page_caching);
> 			restore->restored_pages = nr;
> 		}
> 		return ret;
> 	}
>     ...
> }
> 
> When ttm_pool_restore_and_alloc() is called again to resume, it reloads
> restore->snapshot_alloc without clearing
> TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED.  If the resumed pass then succeeds at
> the beneficial order, the restore completes with
> TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED still set and tt->nr_suboptimal_pages
> == 0, causing drivers to repeatedly queue an already optimal BO for
> defragmentation.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261202233323.3743190-1-matthew.brost@intel.com?part=10
