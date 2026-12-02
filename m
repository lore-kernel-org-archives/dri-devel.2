Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DA0606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YEMxlytN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3AF5B112546;
	Wed,  2 Dec 2026 21:59:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 363CC11253D;
 Wed,  2 Dec 2026 21:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796248762; x=1827784762;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=8XXWravqoNPjDYhLBGLE3QvvoUXf0cuiTfrsoERHfdY=;
 b=YEMxlytNN1M+ZKWXk7xH3BMZpaSsnkHV/kZzosCTYcEmfFVUaxQEM4Ro
 PW+vUVuHSZ6hm4Z/kv+jZXFlys8QNZjcp3tUKwybFV5s3c09gyy3hOAuG
 s0k1rl6SiCT/yB3m0BfMJjMv5WynO0TsW+oEqlj0NG99m2dx/AMsTNgpS
 A9yn315oWxWDxAa2v1PDXqG4KwmSb3roW+IOc51jbnfKa4ImE4i72LV+n
 NtvpoycQpXvMbr9HtX5dDwW2QSIyg+PcTCp7wyTCHMK3gKyQdyhf+Pjxy
 PDtxwlQ1RKidTGwPpuqyUg32g+obk/7mvdZaGyMd109v1Q48ZwZCRAjcw Q==;
X-CSE-ConnectionGUID: WfSt+0ctSfautoiPzpOS7Q==
X-CSE-MsgGUID: eb7zWozbRQu5Lw/6FGxUaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5092572"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5092572"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 13:59:16 -0800
X-CSE-ConnectionGUID: XTEuqSxpTKKRpzIRbdzOnQ==
X-CSE-MsgGUID: Xi6JZkobR9SW9MWe4jx5tg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13936928"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 13:59:17 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:59:15 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 13:59:15 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.10) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:59:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GfDkZJdP+qFk0rJYs4aJ8R93l1Kf5VLF+5DDr2fnvQEVYv1ymh63HcMGwyuv+cAlDDxMZRlCODHqxEPHiRkzlZDFUxznI+DJqYFTCth69tGO8wOcBMW3k1kEYj7jc7yULVduEktR0gpxhnsHkUW+vJICgqJcA3yKjodlQm2N9OJu4pFWQ6LRyDhPpfMfbGoPEyXmQVWDBsHGSdP/2eQu0fqWp/q1vP80TTCnss7535v+tk3lrLJhISuGCQKvd/Gc798vgXL6IJVaXaAXk5PZ0+/z7Xt7IsJlBkOmDTwT9E9YcMTig7uOGcugO2iIFvVIquJHbuoDehJ27BhshDr8VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X0Mo3Qh1JbPaHWg7u1eJZezKReLvEbs0tQyWqo7mn1U=;
 b=dD+6Wq7pgYwW0eTHfy1oWki/Z2u72GZRjVQN9ZbcXx0riFmYZY6FHBJhaA/yqW62GE5e5l1W8/+LeWruNPHhBalqhiD3xCYpNgwQlRs1FVaD1nArxgkcynOAnnzmXOSvn/mXCHjc+8vQFn6ibCyGfma4dCPUf4wbgvaS67gwpb9sh3wALyFPjrDHFA+pYdaOwDkLkP45ahXvMhBAxLnAN6AiqvrOtj5BITk0pd+Wb5XfnkjK2M1umuvqmM7683VZg0RYZrjO/8okmPHT0lgWThBeQHmFQqg2TU+B6FNOGRLCuCbvbUIJPOQd/mMeGuQRSboBTtuDqZPf1qGv/ng9SA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by LV2PR11MB5997.namprd11.prod.outlook.com (2603:10b6:408:17f::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 21:59:13 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 21:59:13 +0000
Date: Wed, 2 Dec 2026 13:59:10 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v4 22/33] drm/xe: Add defrag profiling tracepoints
Message-ID: <axCUrhfV9Xarbwj7@gsse-cloud1.jf.intel.com>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-23-matthew.brost@intel.com>
 <sashiko-outbox-244450@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-244450@kernel.org>
X-ClientProxiedBy: MW4PR03CA0054.namprd03.prod.outlook.com
 (2603:10b6:303:8e::29) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|LV2PR11MB5997:EE_
X-MS-Office365-Filtering-Correlation-Id: d57213d1-41cd-477b-6b75-08df50bf8006
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|22082099003|18002099003|56012099006|10067099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261022075727099003|261026140227099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: uzYt6ryPbjPo+fv2UX10LPeNN5CpPbAtsp8GeCr5PcfOFW6k86uPLXYKyXWCbdKEf+CsVq3aC0HFB5Tx34f7LhP7XmukdjsoAjCeDer2fI4i9TZYcDXDfBGX+kb0YjOmH2bBQkKbSzQq5IcaLv1/bK+gYua21HzW6UX1NzGy33yq+3DskyvTyBH+nTj3HG0XwYTwYwysYGKRfC6HM6Yc6adQ55xIVBK/i5bK1qZilThAdAYe0M0C/01QHYZz6hZCMGidGE0Vm+dkIJ9aN37i06sMRzh8a9T63PVAOmD6vvrc35xFGrrsqzgcdlZ6OBQxvpLOW0BDSTPtsD3mOVHIBniEKnyP/I2RfcpKvI262yB0hbo9shzoT3AlUn50a/9RdFsXfb3Ap2NVJESs+y8fQXZBfpnB0YiNHEJxqVq+JDYQ/Zp9ZdzfUhNgh+y1MlwDwAKaBYLKDZbObgvNZtMbEY7VPUeEbco1OrNnPStL5vW+XXxElYq0pxKL3+kmnVZTCNq6XomcyvgfHCU+RSs7RvT4qAqNLaG2cPgXcFbh35JUWsK7QULUUkfz2HqiPBCmQJIdLAnCAaietRT4dYcM3lx9F/XFrdVCdxBG5rSjg/w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?Cjmn+9hUQuczo9CVZWOYM7hi/txRcRhSbY94d1aRwKNCu32fvOriVJbswO?=
 =?iso-8859-1?Q?fErI4ySf9/Ymzg3e5M7iHZy4Btn4ed6GhbWuafQKLKNKKaJAmtJ/LxGI68?=
 =?iso-8859-1?Q?K9eifPtgYBcuq1F4lEK4e0TXJuAGzCOut+lAbjnWxvCvf2Obd8oxwwKRN5?=
 =?iso-8859-1?Q?TLa+c/3DKfXI0VznMC1ggSjFFRrsZoRijjNzimQbZ6JelnBu2yzivexBz4?=
 =?iso-8859-1?Q?yZ0zdDSkdyETBRJuOghJC/II7wusnXCsp0NxKetAJISCx+Uxrpi8bVdYqZ?=
 =?iso-8859-1?Q?/DgyrUGxw1sdXKl/qTDA1ZneovqRO7UcSk8ktH/s7Fbk6TZ7e8P4AFKllR?=
 =?iso-8859-1?Q?7GNuV69C7MIWp4GGALgjx1HEZspA1LOCJL75lPO3j7Z8Jxl/Eagn2HNfHQ?=
 =?iso-8859-1?Q?V5es3+x37HBFF06H7sXeO5S8LWlZL65V8PmjZ//7Q46gwjb8xIEWNBJkWX?=
 =?iso-8859-1?Q?nWCzV4j72p8lSOVeOdyF2oI+G3FyxrULHRf+nB60lA0U9Ze4kyL3Vv1MEo?=
 =?iso-8859-1?Q?X+TmEY3MIkzkSD6MU6Xxj0Tkdw0JvkDCwpMEI6cNSGbgp4zy/Ltm679n6q?=
 =?iso-8859-1?Q?ZbO8meSYzEfjP1RIJTOkqPo+WeL6uKXmYnBw65clg1DVHbbLGMy3Ify7zK?=
 =?iso-8859-1?Q?K2+7LQ17Q+BQKtiA8VZMqniQVUgr3VRUW3UNmiUBSKhXxXKovNpuZAsUqZ?=
 =?iso-8859-1?Q?k1h4Xp1XOJ5aWMohRXnIkGbK+e/Ob/YSS/aClu53RaYz/Su9QNoROmYTY7?=
 =?iso-8859-1?Q?asNtFHsE8T/4VWvAb+Ej0Sp+rgOxmx2yuMJrvsNGk/HkBKCxCZOQ4vy8wF?=
 =?iso-8859-1?Q?OYa4u5Sa7n7BfzoCKMA6KwxEmLEGjwIs3uzWCxLo3sc6yqMFndGglBQ38d?=
 =?iso-8859-1?Q?ftZJ4V9kAVTuYxKoTm9mCmeMns7arX8pymTxiqG7KiWFXb/iW+AlBqU+hB?=
 =?iso-8859-1?Q?WcM8QnRRLHnvtadLzYlY3fcfHiJblHFDby3cfz4mn9gRzQy0flN8VC7lqS?=
 =?iso-8859-1?Q?QsvrEXcJbjvezC9MEiS8ZI17W7w++QdWvHbkwxGXV37OUHyszailPdRq4P?=
 =?iso-8859-1?Q?VPc9tVGnXgJEle/XUB7Dv5/kWIASAxH5aQ2tGU+3c9pxst/zRiVmrESz2b?=
 =?iso-8859-1?Q?P7ffw+InxAieJ7TSUJTbtonxtnRpp6LWb0JXdA41WuxaWzPPZwriZQNAPE?=
 =?iso-8859-1?Q?ijMcl4S68RWKLuXlzvJk5ffjzqCqBE/A03yMX7vmxWfd3/Bs7LpsP06KUw?=
 =?iso-8859-1?Q?BhwUeyGoLu/gTm2wAWihVwtyiZY/WvvDssaWvJk/Q+Ent7VZ0QKQ8BJ66b?=
 =?iso-8859-1?Q?pLiF9PKimHZTxYhlRuzATILKIUc07vnaypBQiyutKoBxKOnDM6DJEQLQUA?=
 =?iso-8859-1?Q?i3IBkd61Af1Hf8LP5EWAqrlyNfevocCP8L0fbPNEXmG1B3Z2S/h+ActPo3?=
 =?iso-8859-1?Q?MebXKivTlkAZZo/3AgNSCWG1YFyKXZoaH5LOEwta4p9iezfocpjGETEqW3?=
 =?iso-8859-1?Q?zEYyWDxqLpdkvh7vi5fdMH4DFaIptJfTfnOiKTCTxuqP8QBMX4eCHmFFDQ?=
 =?iso-8859-1?Q?bgzWG2q3HN6G0ZY8qnilJ35hR5pVT0F188dICoI04HueXQZ7DqMAGAPrqO?=
 =?iso-8859-1?Q?/9uxiEJ8eTmucsuZJh7SUQPAfog1T+xLjk/3KAmz04EPTFL9AT2Ci4W9H+?=
 =?iso-8859-1?Q?olVDa0GLNaHmFkZ8B9BcQiCZVmiAfxB60QlOc4TLrftucexf5lXTCajCVK?=
 =?iso-8859-1?Q?Q6bOdBYrV2Ks2afW3YmYAoTkQjEsnoiXgKPHymENSPETGw4oWHrasUQnXO?=
 =?iso-8859-1?Q?9h4sEn58QtAC74noSZ84fZYJ0uZz+ns=3D?=
X-Exchange-RoutingPolicyChecked: RSPtOTFzCoUOfsMvft/ts/KvTfK2+SuZQFlkpK6I/hzJOAoDSEiSgiVgbtdsXG8cQu2XBzntdm7ePCqHr6PORBP9Jmc5csf93AoECULi9Uge6RGamDYS7/Vite1NXcofkHhjCwMjyMPxZSqRgAZ2NlTm960lAkDFYEk0mK784a3+A83K2b0UO9Ds4uAChT1v+rSy8QzjCFn+YslDlF3VnKOcA1Uj5AHmmsyFXdjVUyh+ZhYvcK34kC5W5AivhXd1Zw/JoZWC5KYbiCKh78ZF9a7+J1P1vSGVPS+n2iWmBYrYmh3Efe/QFD7tPnO3gkSQvE5cDzRrEbYUAZyVJvK77w==
X-MS-Exchange-CrossTenant-Network-Message-Id: d57213d1-41cd-477b-6b75-08df50bf8006
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:59:12.9608 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 214a41sIHjcv+7nScndDkD5xEiQLrAGHzFG3bW9/BW53qfD0Rrk1eKUyPBxiQIPyB6v57DBgvTarJRBMIsMJdQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB5997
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

On Wed, Dec 02, 2026 at 12:09:20AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] drm/xe: unrecorded prealloc_ns on prealloc failure in
>   xe_bo_defrag_one()
> - [Low] drm/xe: pp.used reported as prealloc_got in xe_bo_defrag_one()
> - [Low] drm/xe: stale defrag list count in commit message for
>   xe_bo_defrag_worker

All nits but worth addressing. Will fix.

Matt

> --
> 
> commit f97722e4a0d752cd989b7efdb616666e3ebcab5f
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/xe: Add defrag profiling tracepoints
> 
> This commit adds the xe_bo_defrag_worker and xe_bo_defrag_one tracepoints
> to profile the page defragmentation worker and per-BO defragmentation
> stages.
> 
> >  - xe_bo_defrag_worker: emitted on worker entry and exit with the
> >    current defrag list count and the bytes processed in the run.
> 
> [Severity: Low]
> This isn't a bug, but the commit description still mentions the defrag
> list count, which was dropped from xe_bo_defrag_worker in v4.
> 
> > diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> > index 3ea90cfb27e41..0697d395d2ba3 100644
> > --- a/drivers/gpu/drm/xe/xe_bo.c
> > +++ b/drivers/gpu/drm/xe/xe_bo.c
> [ ... ]
> > @@ -1504,6 +1508,7 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
> >  
> >  	/* Phase 2: preallocate outside the lock; */
> >  	if (want) {
> > +		t0 = ktime_get();
> >  		ret = ttm_pool_prealloc_fill(pool, tt_caching, &pp, want);
> >  		if (ret || !pp.count) {
> >  			ret = ret ?: -ENOMEM;
> > @@ -1511,12 +1516,16 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
> >  					 XE_GT_STATS_ID_DEFRAG_FAILED_COUNT, 1);
> >  			goto out_err;
> >  		}
> > +		prealloc_ns = ktime_to_ns(ktime_sub(ktime_get(), t0));
> >  	}
> 
> [Severity: Low]
> Should prealloc_ns be recorded before checking ret || !pp.count?  When
> ttm_pool_prealloc_fill() fails to allocate any beneficial-order pages,
> jumping to out_err skips the timestamp calculation and
> trace_xe_bo_defrag_one() reports prealloc_us=0, hiding the time spent in
> failed allocation attempts.
> 
> [ ... ]
> 
> > @@ -1572,9 +1581,13 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
> >  
> >  unlock:
> >  	xe_bo_unlock(bo);
> > +	lock_ns = ktime_to_ns(ktime_sub(ktime_get(), t0));
> > +	got = pp.used;
> >  out_err:
> >  	ttm_pool_prealloc_fini(pool, &pp);
> >  out:
> > +	trace_xe_bo_defrag_one(bo, budget, want, got, lock_ns, prealloc_ns,
> > +			       lockwait_ns, *consumed, ret);
> >  	return ret;
> >  }
> 
> [Severity: Low]
> Should got be assigned pp.count rather than pp.used?  pp.count holds the
> number of chunks preallocated by ttm_pool_prealloc_fill(), whereas pp.used
> is the number of chunks consumed during ttm_bo_validate().  If the Phase 3
> xe_bo_needs_defrag(bo) re-check jumps to unlock or ttm_bo_validate() fails
> before consuming all preallocated pages, trace_xe_bo_defrag_one() reports
> 0/want (or the partially consumed count) as the prealloc fill ratio even
> though preallocation succeeded.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201234915.3305331-1-matthew.brost@intel.com?part=22
