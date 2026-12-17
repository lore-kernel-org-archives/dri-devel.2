Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A8E606A323
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZcGZyBOU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51DF110F0E2;
	Thu, 17 Dec 2026 22:25:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D4E7F10E9AC;
 Thu, 17 Dec 2026 22:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797546335; x=1829082335;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=w1zePReCwK30iLRJLCWTuuj/PCdRQADDphngZyLWD1Y=;
 b=ZcGZyBOU25vapKy196cTfhxybpm3WLOHgvV6Ap8i1F5SZaKoteGETbMp
 iap5/7CsZ7Nk17/MqIpDS8neW3lStJ5Y7bgfnvoa2AaJCukW4N513/r3N
 JhAcUanCdd4s1LLICczpkb+aM79y/YpVJK3EYSZDcjtvFAcQDgLpucFHe
 2qj/Zy74dYnlqlJiMzgqtHuDovwvmMxTmuCGd9t/JumBQGw3n3y8+/3++
 G0nMdUb5xWklZW3TY6xXOLcFFNymp6m4WLcBN7/XEm68tKjIYVgT7W+5t
 vX2AcO13Yy8BbUlj9carIGLNV/P/kuAZfn+iclPXIfJ67mBughmLE4V1K g==;
X-CSE-ConnectionGUID: epuTbeUuQvuLB9e5mb0JDA==
X-CSE-MsgGUID: oWC10fq7ROq6muvGleQJ1g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6562278"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6562278"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:25:34 -0800
X-CSE-ConnectionGUID: uli8T6YbQUWRQ3RRUonZhg==
X-CSE-MsgGUID: SnkHki3KRf+d4jT8OuxmQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19518093"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:25:35 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:25:34 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 14:25:34 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.42) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:25:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xXplEhHqt4ztJJCW3EJ+K0/b155gNB/M0leTLGXX6DhvIXD+kANvFkkf3Z78A3PLk56HepDs2AfRz3JvhIlpNERiISsTMgryboLYj6ANIf0XkzWqGsk9Q71mI+7IF1Ob7ycVXT+9b9TmtKthgTSdceur0f7WpM0B3D5X9aZF1Chf1+e67OUH+JV9s60cSu8pETmoEd2YlNLeiVXWpJprrwrvyyZK8gtzaha5tBej7VDPSLI9LyiyyMeKeQ3LcVXX7AiW94JS+kAZZ7o61UiQ2xNMMRAxVYqWoDfX1NxWGzUkbheF/AOHf+lHm/TbK4pvfl4MQU0+ZH+2ExXhoCg6zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=svsqAhWIdjgDpgnJjFmHQTRXSMO0h4Bj79iUUn7XkQM=;
 b=Bf1DJ6e7EgVxrKj14WLnQN4xzUAz0h7P9rOAKXIoik0kdwK+SYMKoQQUkvZ2bbRo+T7t1qg/H8toCqEX62yiOi1ilOjkOaVcgceGDlmjc10IunnHHtkIKHKyt77uR7gWwhhzLui9j5I8Y8s0EIytH9X2XUjqHLvFtBdmzzs1BDwsIVihPMPItoarpSgnsbWeySt+VPVmrK0yeS2DIlcSfhOBLoKW2pWpgtOtH9pOmTl9pJqtJn+HI+u5KMnqse1JZHjZuJhaVcKtgJNs7f4uoFxNeu8Q/lM54CJ7vnlgGgwkpqJnjuv+Evu5TCWkkX1tUZscsBBJi+4nl2rO3Ws0mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by LV3PR11MB8554.namprd11.prod.outlook.com (2603:10b6:408:1bb::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 22:25:30 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 22:25:30 +0000
Date: Thu, 17 Dec 2026 14:25:27 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
CC: <intel-xe@lists.freedesktop.org>, Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>, Matthew Auld
 <matthew.auld@intel.com>, Niranjana Vishwanathapura
 <niranjana.vishwanathapura@intel.com>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v2 2/6] drm/xe/bo: Pass page and tt counts to the
 shrinker account helpers
Message-ID: <ayRhV220cdHMEayd@gsse-cloud1.jf.intel.com>
References: <20261217133735.39501-1-thomas.hellstrom@linux.intel.com>
 <20261217133735.39501-3-thomas.hellstrom@linux.intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217133735.39501-3-thomas.hellstrom@linux.intel.com>
X-ClientProxiedBy: SJ0PR13CA0158.namprd13.prod.outlook.com
 (2603:10b6:a03:2c7::13) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|LV3PR11MB8554:EE_
X-MS-Office365-Filtering-Correlation-Id: 441e57d8-84f6-452d-6008-08df5c8ca850
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: bsK+E4pwzAI7rLayiwewVRKD4GcxKxg9xzJCYl5M4m9jQsRBQ3cD3Ra6ogSj45WeMkxziIZNUloe7LJRrMENkrn8tlRMnS8iXDNyv06biEfiNY1SEf+ABXoXIHe/aG8BpKELIYvgash1Kvbyl+UcRC6ZZar7VlnRu90wYOvoEUco9kdzyd27rXCT7bo8m5VqhEhRwDkhAcR/UuzoRIpa2V/+jmCcM4082KJF01aNUJDMUotOZvu1Hkmba5qvI2ifjn5kVYY5hBoApvumVwKNzUENzkjrZBP1yQYRRFfL0sIgsYAEP6nXMavUfvBj+XWEZN1oTd3GDDGlcHerNRkOihoLdCxZEEv0EwU8oNb0UoFlZVpN9s00sxuxDYyz4TKJrDagIWP15SwsvAgRLJPu0gtyz4tk2VclJsYtZ1unbcqBBgfXv3N1rcDCHkkWXNyKErcuXADB6At7d6umb/kWaJ6Mv3Mf9AQ3RM6eI7KbSDCeQygnOYDcdEi6DLLwmOXbP25Bilh+cKDSuUn/JZDE/uGuDOqIn6tuXO1zIr1EsFVorYJ0QiVzVTH+eLo1mVfybR0e+kE2n3NfoSlLI7ywfJsDGZwup8YMwIwKSED1roDbTMaDiNN4GSsXt8LvI/aR
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(11063799006)(4143699003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?8fOj3FKbyyzfZ0ZVuDymiG3aitYsi7Fyc3Od9JNHj3fkBr2Dk4sZdvhOVv?=
 =?iso-8859-1?Q?DJQEjyas1aTy2dJst8vVeIdgAZ3hovRmkgFbtp/m3uuAkwqGUnUjzcmFPz?=
 =?iso-8859-1?Q?ATaxZj9akl4aN5p7OyKnbIXUiWVH3MoIvFSwYSqaDmdlUysfJ+gXzZNUfz?=
 =?iso-8859-1?Q?XLXGQ+NCY25RCaAuZJKQQ1jLTnWtr257vEeesO9HkVvdx3l0+BJ8JtBmo+?=
 =?iso-8859-1?Q?PZ2Tr0iySQGkEo6QaLRT+FGHMvkunMn6Ze6beQIlG/AuZbKOTNDkxVzAsI?=
 =?iso-8859-1?Q?eXVdx3n58t5Kza+3PY9MRqoBMVgrYVKX0vs+u7bStdoK0DC5D/FlqovI9I?=
 =?iso-8859-1?Q?yLCcHoY1r4lGpBxUquQ3JecfYrs8hkHOLJpdFUUnTwz8HLSwR+mlIs1JQo?=
 =?iso-8859-1?Q?/PbGSPtu8XMQ/WDOJ0c/UWGKCwgo/l8lO+YHq/Yi5P2yDAntAX4Lm+LQbo?=
 =?iso-8859-1?Q?M4U1wIQEmswX5Ng3zi8l9NAYAV3snSvSb2WhBbA8ypAz0qtsoqkkC7PP7+?=
 =?iso-8859-1?Q?LXkdxkwVEwH3H0tbZDgAqcr3sBm50D6DfPIhiwgQ/mj1/6GCZY9IYnbwce?=
 =?iso-8859-1?Q?HhKU3tCpzG1zkQdwDb4t53eFty32h4GDkO/R6xqpKhJY4wXmVOMV8bT8wl?=
 =?iso-8859-1?Q?wqXWY+BiDl3vv3/hzLhAEuRBS2Ksgv3dYo6HxqC5ZLkIK4PU+HtbZTkSjX?=
 =?iso-8859-1?Q?kbaPg5h2niuR9+aSRb11buEEe/ADiZ6x/YVWaVYSre67Xv0yJlkjH20klE?=
 =?iso-8859-1?Q?YRCURVB4c1x3zeEZEU0z2FZe5nTMX9m2mvpJDob+NNjOLmmhMsMwr8pnIU?=
 =?iso-8859-1?Q?jn3CT6vlaYzeyHY4D5CAsJSVKoOn4ZLPl6fMsWwzIzWeBCadze5BCne9Ww?=
 =?iso-8859-1?Q?3ZrjET1PU99FauMYuIuC/I7yb1PEsJNPFN46YrMYx5I51g+cNZ5ArFPvYA?=
 =?iso-8859-1?Q?vEn9l5xPz/NPd2YygduiRB6k7/5uiOmcauVEk7CqXNbgZtin7HIwqSVB0c?=
 =?iso-8859-1?Q?tCRMmyrtZp1K+ReGayjGmaQdc+COhiWEnHJaSwW/9shZabcwdMTvqgvmol?=
 =?iso-8859-1?Q?Zxetu9Tg3pNFIvQ+kXbLxktH5kG7CYNuBwuv8VPQ3z0iA0FjzFRX2mO49J?=
 =?iso-8859-1?Q?3rzCJupeW7HdaNkLYQ599UFOHUpIdP7l4VgyS/R/D4RR4qPfuszQqw5H2y?=
 =?iso-8859-1?Q?OifQPr/314vKIjmMHUAdT4GHfEgpBsHjwSWzqjy1DWr+2gIQG4JG8KlzLy?=
 =?iso-8859-1?Q?VItq2sdg1QkFIY4TPbWO+gUuDfLnHNn7pAIC4yzBpXiJFncA1XQJdtpXEv?=
 =?iso-8859-1?Q?vvIg084I8yenQZziHpVKxYsgRGVI2O7GKobpn84cHC/c/RjT1G20xliYZB?=
 =?iso-8859-1?Q?rD+0JvZHFhXVPtQ4JaAU0rVb413RNMnf1PYS11VngrgUQP8ZOZBFtyonkd?=
 =?iso-8859-1?Q?h4DTewuVkqNrs5EhlPvZAcoAoIB4Tyd53x7qQfsqZq6jxLKUbkQUxGOKHU?=
 =?iso-8859-1?Q?E4PkG0Dn58EzKi/+tBqYQuaWRw9tHrf+9fXjMtxuNXjyzBbtkj6oouJcIC?=
 =?iso-8859-1?Q?3cZ9E/4EV8R06+GglGtVe9E00m0ern1leNyMO3STCt7/TZWA95ZotKR2aU?=
 =?iso-8859-1?Q?pAC1pYiUOvwuqadtZOtauaFdtu5TTlHx2CuRuokBcfIaYhKHdHN4OgE1/0?=
 =?iso-8859-1?Q?Vhh7E5o/l2BNVOAtV8YOww/xTwlsd5oZi8PMcJU+1EwwR/yUytGztve83x?=
 =?iso-8859-1?Q?PBZVUitj2umJfrBNfNmQy8wosmW+yABQAhkUZpVdA6CGFA+msoLi/hTJII?=
 =?iso-8859-1?Q?rGo4V4GTZA=3D=3D?=
X-Exchange-RoutingPolicyChecked: lCbJeddKAogldYVzx79CQO+aHPCCHbERVOOIeNWFvukOV8LWCP7lLtdUAWxxjwMRkYfJlkvvI9A0MgUD7Ja+lPezoRA3br5fRsTilXZCn6FlYtQUB05BYZwZVtEDDIxGeeRRCmvzp4efuGHcAaeXkWq28q2I3IZ4fJliLjyhULoBLBJbs+mrWgblDiPc+nU6Sg5hMF/CGa0jxvIoFAoWq2qIFDaOyq44+tWx+EafiaXJA+P1fEUctFDtZARCCiZG1Mgij5aMlA9BDFdngvUbv3g58hSA8MmZSK3nwkSHlswoVZSPVMl3f3lOFalPL2hn1ckInW/I5pojyA6HM0QlIQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 441e57d8-84f6-452d-6008-08df5c8ca850
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:25:30.0531 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QZNk3IOvXnKO2WJbkPBNBJPgoq8ucsZ94/UCW0i9me0qvYHd4Kn52iAqrXMkD+OIzRPvW7oa/XyYzEzCbmSvOw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8554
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 02:37:31PM +0100, Thomas Hellström wrote:
> xe_ttm_tt_account_add() and xe_ttm_tt_account_subtract() always
> account tt->num_pages and a single populated tt. Partial backup
> support will need to account a subset of a tt's pages, and to keep
> a partially backed-up tt counted as populated.
> 
> Add explicit page and tt count parameters. All callers pass
> tt->num_pages and 1, so there is no functional change.
> 

This will conflict with my patch here [1] but should be easy to resolve
the conflict whoever gets in first. Somewhat similar idea here we can
partial accounting when defrag + borrow of pages from old TT results in
math that isn't 'ttm.num_pages'.

[1] https://patchwork.freedesktop.org/patch/780660/?series=180217&rev=6

> Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/tests/xe_bo.c |  6 ++++--
>  drivers/gpu/drm/xe/xe_bo.c       | 28 ++++++++++++++++------------
>  2 files changed, 20 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/tests/xe_bo.c b/drivers/gpu/drm/xe/tests/xe_bo.c
> index 22a2e8f8143a..f001ded6c607 100644
> --- a/drivers/gpu/drm/xe/tests/xe_bo.c
> +++ b/drivers/gpu/drm/xe/tests/xe_bo.c
> @@ -736,9 +736,11 @@ static int shrink_test_run_device(struct xe_device *xe)
>  		 * other way around, they may not be subject to swapping...
>  		 */
>  		if (alloced < purgeable) {
> -			xe_ttm_tt_account_subtract(xe, &xe_tt->ttm);
> +			xe_ttm_tt_account_subtract(xe, &xe_tt->ttm,
> +						   xe_tt->ttm.num_pages, 1);
>  			xe_tt->purgeable = true;
> -			xe_ttm_tt_account_add(xe, &xe_tt->ttm);
> +			xe_ttm_tt_account_add(xe, &xe_tt->ttm,
> +					      xe_tt->ttm.num_pages, 1);
>  			bo->ttm.priority = 0;
>  			spin_lock(&bo->ttm.bdev->lru_lock);
>  			ttm_bo_move_to_lru_tail(&bo->ttm);
> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index c89b39b503fe..e1cb3a775484 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -454,24 +454,26 @@ struct sg_table *xe_bo_sg(struct xe_bo *bo)
>   * Account ttm pages against the device shrinker's shrinkable and
>   * purgeable counts.
>   */
> -static void xe_ttm_tt_account_add(struct xe_device *xe, struct ttm_tt *tt)
> +static void xe_ttm_tt_account_add(struct xe_device *xe, struct ttm_tt *tt,
> +				  long num_pages, long tts)
>  {
>  	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
>  
>  	if (xe_tt->purgeable)
> -		xe_shrinker_mod_pages(xe->mem.shrinker, 0, tt->num_pages, 1);
> +		xe_shrinker_mod_pages(xe->mem.shrinker, 0, num_pages, tts);
>  	else
> -		xe_shrinker_mod_pages(xe->mem.shrinker, tt->num_pages, 0, 1);
> +		xe_shrinker_mod_pages(xe->mem.shrinker, num_pages, 0, tts);
>  }
>  
> -static void xe_ttm_tt_account_subtract(struct xe_device *xe, struct ttm_tt *tt)
> +static void xe_ttm_tt_account_subtract(struct xe_device *xe, struct ttm_tt *tt,
> +				       long num_pages, long tts)
>  {
>  	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
>  
>  	if (xe_tt->purgeable)
> -		xe_shrinker_mod_pages(xe->mem.shrinker, 0, -(long)tt->num_pages, -1);
> +		xe_shrinker_mod_pages(xe->mem.shrinker, 0, -num_pages, -tts);
>  	else
> -		xe_shrinker_mod_pages(xe->mem.shrinker, -(long)tt->num_pages, 0, -1);
> +		xe_shrinker_mod_pages(xe->mem.shrinker, -num_pages, 0, -tts);
>  }
>  
>  static bool xe_ttm_bo_is_imported(struct ttm_buffer_object *tbo)
> @@ -505,7 +507,8 @@ static void xe_bo_account_pin(struct xe_bo *bo)
>  
>  	if (bo->ttm.pin_count == 1 && bo->ttm.ttm && ttm_tt_is_populated(bo->ttm.ttm) &&
>  	    !xe_ttm_bo_is_imported(&bo->ttm))
> -		xe_ttm_tt_account_subtract(xe, bo->ttm.ttm);
> +		xe_ttm_tt_account_subtract(xe, bo->ttm.ttm,
> +					   bo->ttm.ttm->num_pages, 1);
>  }
>  
>  /*
> @@ -536,7 +539,8 @@ static void xe_bo_account_unpin(struct xe_bo *bo)
>  
>  	if (last_unpin && bo->ttm.ttm && ttm_tt_is_populated(bo->ttm.ttm) &&
>  	    !xe_ttm_bo_is_imported(&bo->ttm))
> -		xe_ttm_tt_account_add(xe, bo->ttm.ttm);
> +		xe_ttm_tt_account_add(xe, bo->ttm.ttm, bo->ttm.ttm->num_pages,
> +				      1);
>  }
>  
>  /**
> @@ -684,7 +688,7 @@ static int xe_ttm_tt_populate(struct ttm_device *ttm_dev, struct ttm_tt *tt,
>  		return err;
>  
>  	xe_tt->purgeable = false;
> -	xe_ttm_tt_account_add(ttm_to_xe_device(ttm_dev), tt);
> +	xe_ttm_tt_account_add(ttm_to_xe_device(ttm_dev), tt, tt->num_pages, 1);
>  	update_global_total_pages(ttm_dev, tt->num_pages);
>  
>  	return 0;
> @@ -701,7 +705,7 @@ static void xe_ttm_tt_unpopulate(struct ttm_device *ttm_dev, struct ttm_tt *tt)
>  	xe_tt_unmap_sg(xe, tt);
>  
>  	ttm_pool_free(&ttm_dev->pool, tt);
> -	xe_ttm_tt_account_subtract(xe, tt);
> +	xe_ttm_tt_account_subtract(xe, tt, tt->num_pages, 1);
>  	update_global_total_pages(ttm_dev, -(long)tt->num_pages);
>  }
>  
> @@ -1481,7 +1485,7 @@ static long xe_bo_shrink_purge(struct ttm_operation_ctx *ctx,
>  			      .allow_move = false});
>  
>  	if (lret > 0) {
> -		xe_ttm_tt_account_subtract(xe, bo->ttm);
> +		xe_ttm_tt_account_subtract(xe, bo->ttm, bo->ttm->num_pages, 1);
>  		update_global_total_pages(bo->bdev, -(long)tt->num_pages);
>  	}
>  
> @@ -1573,7 +1577,7 @@ long xe_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
>  		xe_pm_runtime_put(xe);
>  
>  	if (lret > 0) {
> -		xe_ttm_tt_account_subtract(xe, tt);
> +		xe_ttm_tt_account_subtract(xe, tt, tt->num_pages, 1);
>  		update_global_total_pages(bo->bdev, -(long)tt->num_pages);
>  	}
>  
> -- 
> 2.56.1
> 
