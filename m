Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A36606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=djoHTUOX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C9E21125FB;
	Wed,  2 Dec 2026 23:06:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1CF61125F4;
 Wed,  2 Dec 2026 23:06:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796252788; x=1827788788;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=opoPJij9xyPFuNGpmW/La5BEI69TqNfApdPnDv1uhP4=;
 b=djoHTUOX+ru/c4fnbcsmClhaC8go25oqCjMbhmzyTfGV/mwPAuZMmvsd
 bKtOfHGc9mFzGdStacyBYNeEBikMuejMmkFyU+8ozNjDl9zHY5gdrXC1c
 WEPcoky7NuG/n5Z6xWycgB/XrHaQYMQry7hVZJ7Rhb4nRVu2UTSbKOxb/
 jv79s4JmOcZ3GUK0b0BWkU2CJV+DuEPFIIyR1kEhfdECGuIkm68Xu9tya
 1nGv7DEFy3n25ThpwegMZfSOdNtAG7JLFuiA4gm0cqI+qMBxo3DE3KBKc
 r16aZIDZkC2cW9LVkouHdvDX/UCLXdfX6D4nqDeCMGQerWO1D45EhzHBA w==;
X-CSE-ConnectionGUID: aBKnTGrUSBOePuFxhZrCaw==
X-CSE-MsgGUID: 9SY1Wu4YThOJwyNrDwFWhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5055103"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5055103"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 15:06:28 -0800
X-CSE-ConnectionGUID: FhB9Y1hBTEyQhOWWYdFzWQ==
X-CSE-MsgGUID: 8TGJdSWlTb+1Y/ujXv0oFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13851245"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 15:06:27 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 15:06:27 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 15:06:27 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.65) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 15:06:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VEh3yKI4ahhuQk4ijDSF98PfxYpngd7xcOVP4xwYVQZLYbtWyM/f0u7cxwUkARSehjzcA4LyC+lbneleFKjK1wDU8Dlxt2l67o/7/TP34TkAYUUUlEHWlJZ4CZhiTWBZiLNKlzo18/c4Z3sm+OuxRC88W0KAzvSl8PWmFo95NwCP0QAF1AIDM5teX1I/GJjN3h8TpPkH12kkVQESe3/lG9pdFo8DeuFTmpp2U26oGNzPj7Alquxvgm44qdCdtMGB61y7fncmVm0/Sjhf3NeicDqfhfC+rTnqrf8ggvXfNOz79JW0LpYpyQ3Kr5uZmwv+0+9lbn/MypUZ52NJqh9TBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=47i09+oINAsz7jwyuhUQ0RcximyHk7HNPOBy+wZvB5I=;
 b=Yr9JHYoBpj3TTmkSfqSQAX1J/Wr3b+mx8O+e+yj1jicRFCvBOUBxrC+znZyjapb/SYweGWb8LaSHoI8G8S2NsfUajBOZAwLnyUK0Hn+RvUZIRlqazB6P0m5JqQTCvyIULZkOJ0SLfY9Ln30jPija9DSKOM8iTVYjGEa3EZ6tq6bqzi+btzQxAyCKnYO8Zv+zLa9sfw8lWjkl82k/2V0W3pEMdRBSvHKHyscqiuTE61KJDK2hnl/cDnWP4QMIydmdjW3A+J5kysWw556pHARsdqxX3YgDUx+mMxQ+IxaJ9d3Ynop2c850lD9Fndhcy0S1JIqpLAlrEsSQRps0Bn/YwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by MW3PR11MB4665.namprd11.prod.outlook.com (2603:10b6:303:5d::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 23:06:24 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 23:06:24 +0000
Date: Wed, 2 Dec 2026 15:06:22 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v4 33/33] drm/xe: Make BO defrag tunables configurable
 via sysfs
Message-ID: <axCkbrHXmTox/l36@gsse-cloud1.jf.intel.com>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-34-matthew.brost@intel.com>
 <sashiko-outbox-244489@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-244489@kernel.org>
X-ClientProxiedBy: MW4P223CA0002.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:303:80::7) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|MW3PR11MB4665:EE_
X-MS-Office365-Filtering-Correlation-Id: cac11332-5dee-48f3-9c9d-08df50c8e2ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261021123027099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: JtR0PgdIumdAq9HTHh6pj1JMtIXg7cq01s8OvCO2QB7XD617OT+K8XG6xR/AWh+lyGX1c4NdCMzEoCGJQKiHB/8ousSDC1JQMMv9/KWJNLaBMnhAaawwpIRUN4c7OjKzPUNDeDRudWQAV9eOKqRfunI26Wjgu+EzvSjheAt3bECXpJJQIfRGo5KuJnh+1nzSz2ApatmxxV0BPP9+/pj33dBOBgIaCIoztd266c6YxKVCvYAzfCAnwO4HHPajIXPLW08Z+PofrmWzrDPVMQOLi+MKQd80mo7dxFb6TZSWcGwHJV76dPbnxMcDzXzQt8FD9pFa1OPXk8UcIG7kIYnYaj9c0iF2j7XIKY1ogRsrXoFGuxEO/WALucH6I3yyTZ6rZ5mbibZsZ7Wz7l0AsH6OT2Dsj8jHNqD0LFEcnv7UFkyDKHeoNJG0naY7tk408PhnFLUnTtM+ePydkk0CekKKauUWQPNfKHY4IFRrY7vXIoGAqNXFoDOQq7MOGZgfscu4aDveG2gEb88Ai4Kh4Vh4XCJ4Xh6b+xI7CJVoawYhsOPcCyCSg6VJDRtGBBv/mBP6TuQcg+gGEdlYHF6bFFGpn88lEAC3VW56X63tandBp0U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?Jv0RoWqLfkGq1HTkzY4Ocyj09Ly68+gpq63hHeL+3LGrN8OgR5e0gHlHrO?=
 =?iso-8859-1?Q?/fWazKwTUsdW6R7mSxEfbMq4FGH6wp3uZvZKybR7O5T76uRVsL6iUduBXw?=
 =?iso-8859-1?Q?LqZe7KOPEyZrPU02IiK3c66qq7P2MKVnFYMgHyefhfjMHwHZZkab+zFiDq?=
 =?iso-8859-1?Q?vWrgiCRkx94aL2xw9ls9kCa/HuuDNSy9u+tDYwpbPKPtjebL1NUIeVeF+J?=
 =?iso-8859-1?Q?aCX86uFagNJlff0eBEaQNlShMAM8Kgl/E4QL3F3vz0IawEsDMWS6CnRXzK?=
 =?iso-8859-1?Q?PyfQWjD75f4WKOHCqv4DvLALStHk2XUFC7Og8AWq+TKErsPQVKLOThtnuH?=
 =?iso-8859-1?Q?ec6EOAofMVq90AP8oYD5KUECM9EKazRX563UF1/IyPd1lpFXrU8tMhq/G4?=
 =?iso-8859-1?Q?eMbZzTIY3W83COlz/b0hBGgoF7LR76QeU1SrnHl+is3sYwM3lm0bZkTsUA?=
 =?iso-8859-1?Q?NOa5zaptOV5uM9eR9ZgA2jmsb+UpTha2SdZqihMToLt/yS1Z+SiCLcRPC2?=
 =?iso-8859-1?Q?BLhbTmmoLFziodOwiQGelhY5IHmdICmgFQcENWFLW9ffCMMgawR4RgASyT?=
 =?iso-8859-1?Q?iar0erku/q+T6bpWtBXGMbjrUagftKzKiLDqChs1HgaJNvSd08ePq7/lEA?=
 =?iso-8859-1?Q?jwEcxuFmUkbnBjkpt1kaVFdaShMQz7Ppt4DS/edoIzNj46rQTstRjDL4+5?=
 =?iso-8859-1?Q?vYVbwD9m7o6ILw1eBX591FVZX1CS1IVO6Mnq31eyFgAGDLyeHWOkeebMX+?=
 =?iso-8859-1?Q?/wzW9Fbw7gaBUJohgO9KE68r0A62xhmRk8cE8KEHB2Y7F3tjBmZ12hKngZ?=
 =?iso-8859-1?Q?JzVhUIbe1kGQFjUrR20PeB0T0XLkRXaiLNqCe+lX61A6l+zYrtw/DMrAZx?=
 =?iso-8859-1?Q?ha7vwzWpxla9gYpIUOaJcOyJZEryYhH76biBjim+m/QJbI5zdYTn9gwYCG?=
 =?iso-8859-1?Q?okaY8iqUE25KrkbuhcoNmQb6+YYpTFzL4EHekRtD71z25pZdH2cA6f8RPj?=
 =?iso-8859-1?Q?UWqtXLuR6JlJ4PFbEa831KNNzH4N1vR3ltXaMVenud/V28YWZFydN8ESSS?=
 =?iso-8859-1?Q?0iL0DdOcGnVlJBFxiJheruewz2rFHi8M6uGAZVR73x1ZmNsS5vMVhiVHPc?=
 =?iso-8859-1?Q?Jh1r6ItkHZBZ4hdeux/yLxsPAYm3cz6wXlnsN5ZY7DBmS53zinl++SOOuA?=
 =?iso-8859-1?Q?uz5JpQJ4EqjA5rgbBztVhTaSkyU/Cp2TrPAUZ9+FqWuQX7cYD4mU/3Jadr?=
 =?iso-8859-1?Q?sneL33Mvbt9qQriBlkP0LbM/h/9N54GDlbQqyG0CQDKX4o1R8YcPHr19QM?=
 =?iso-8859-1?Q?u8F7Oahq5s1mcWu6/YUsnqWduKs5wj4RJJyESka5Y5iqjx4OpCCZG5vZpo?=
 =?iso-8859-1?Q?ard+JsyA6BsaF7WFRUmLVthBjw8us1AcSiSkcVRi3Nwml8mY+cucaBpiAY?=
 =?iso-8859-1?Q?xTQo7v5NoZtixIEFQg7wfPUnezX4zzY6SGuzpmE5IEeuJyKcoemyuciuta?=
 =?iso-8859-1?Q?bq+V54FY1AO/enoky3D+c1YDM/tTrjtHIsFYv10/IfigdctPRpn7VQ1i1L?=
 =?iso-8859-1?Q?vIJIY8idQXvxgWlHG9BTdrY5Sa79ynQzoj5bCovn2M4KBIjYu0OnZp5nms?=
 =?iso-8859-1?Q?kffPrcGXrRemToM7iIIlUjZWwTUOpRWfU8nKnnsV87Z2O5h2xuozhMYuGI?=
 =?iso-8859-1?Q?6uL2w85d4ILM6ZMIsnC2CJkQFmcunMYbqulsAgabcNvE31WBYD8OuX4Yb5?=
 =?iso-8859-1?Q?N0+6ATOwosVbvsk2pmGOwMmyVTvEj099f4G8KnsDK/VFxPdzMJ31HRaySH?=
 =?iso-8859-1?Q?z3nAlUAhs+yQidObNjrrx7EfSRSY37w=3D?=
X-Exchange-RoutingPolicyChecked: WHiRj1QNcmpUBFejP0Xi23D4jtx5w5A16DGFbAvt5Flcgsgygd3AvI0tRetIEuWz22bBa1FfZZ/RImUfLTQ99EW6kilTcbKMeGkMjNGvHh8V4zLYh1s4hVqA/D3mnc+AjxNMhxh1L6hK5lNHUnBvyGtdAT2eAzXNYScOmX/W9ap6ZSA7kzOcNtP9/S29D0Wc3+yHhzLTJ2AO38p5Boww9bqMLg7O2it0bxZadnb14aojcygC6njM91MgiTYFXp1OcjKzyWwpI3K/XKQ6XferI1YUSRg69G3WQzV0uLcHb6zhumTYWlChgVN2AVViClw9S8xw8+0uazeEh2KETcw5rw==
X-MS-Exchange-CrossTenant-Network-Message-Id: cac11332-5dee-48f3-9c9d-08df50c8e2ed
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 23:06:24.2169 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fKk9Ne2FMm5LEqTocSOhRHm/YG7bHacHedQfafD9NF0swny3kmVRV/A0p0oQWcUhau+ySoV1f/ebhlGuVqvDnw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4665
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

On Wed, Dec 02, 2026 at 12:20:08AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/xe: xe_device_sysfs_init() checks defrag support before
>   VF CCS init
> - [Low] drm/xe: unlocked read of interval_ms in xe_bo_defrag_schedule()

Both valid enough - but like many other Sashiko comments on the later
patches should be fixed in other patches based other suggestions, so no
code changes will be required on this patch.

Matt

> --
> 
> commit 3ba32e8d8538d69064e633102b60c492b213486e
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/xe: Make BO defrag tunables configurable via sysfs
> 
> This commit exposes the BO defragmentation per-run size limit, default
> worker interval, and maximum worker interval as device sysfs attributes and
> reports the runtime values in the bo_defrag debugfs entry.
> 
> > diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> > index 9c218b03210ae..165453328931e 100644
> > --- a/drivers/gpu/drm/xe/xe_bo.c
> > +++ b/drivers/gpu/drm/xe/xe_bo.c
> 
> [ ... ]
> 
> > @@ -2308,23 +2316,105 @@ void xe_bo_defrag_resume(struct xe_device *xe)
> 
> [ ... ]
> 
> > +int xe_bo_defrag_set_interval_max_ms(struct xe_device *xe,
> > +				     unsigned int interval_max_ms)
> > +{
> > +	if (interval_max_ms < XE_BO_DEFRAG_INTERVAL_MAX_MS_MIN ||
> > +	    interval_max_ms > XE_BO_DEFRAG_INTERVAL_MAX_MS_MAX)
> > +		return -EINVAL;
> > +
> > +	guard(spinlock)(&xe->mem.defrag.lock);
> > +
> > +	if (interval_max_ms < xe->mem.defrag.interval_default_ms)
> > +		return -EINVAL;
> > +
> > +	WRITE_ONCE(xe->mem.defrag.interval_max_ms, interval_max_ms);
> > +	xe->mem.defrag.interval_ms = min(xe->mem.defrag.interval_ms,
> > +					 interval_max_ms);
> > +
> > +	return 0;
> > +}
> 
> [Severity: Low]
> Can clamping xe->mem.defrag.interval_ms here race with
> xe_bo_defrag_schedule()?
> 
> Although @mem.defrag.interval_ms is documented as protected by
> @mem.defrag.lock, all callers of xe_bo_defrag_schedule() drop
> xe->mem.defrag.lock before calling it, and xe_bo_defrag_schedule() reads
> xe->mem.defrag.interval_ms without holding the lock or using READ_ONCE():
> 
> drivers/gpu/drm/xe/xe_bo.c:xe_bo_defrag_schedule() {
> 	xe_assert(xe, XE_BO_DEFRAG_SIZE_LIMIT >= SZ_2M);
> 	schedule_delayed_work(&xe->mem.defrag.worker,
> 			      msecs_to_jiffies(xe->mem.defrag.interval_ms));
> }
> 
> A concurrent write to defrag_interval_max_ms (or a concurrent update in
> xe_bo_defrag_add()) causes a data race and can leave
> xe_bo_defrag_schedule() using a stale interval.
> 
> > diff --git a/drivers/gpu/drm/xe/xe_device_sysfs.c b/drivers/gpu/drm/xe/xe_device_sysfs.c
> > index 9b734aeefd332..c94592576408f 100644
> > --- a/drivers/gpu/drm/xe/xe_device_sysfs.c
> > +++ b/drivers/gpu/drm/xe/xe_device_sysfs.c
> 
> [ ... ]
> 
> > @@ -441,6 +557,12 @@ int xe_device_sysfs_init(struct xe_device *xe)
> >  	if (ret)
> >  		return ret;
> >  
> > +	if (xe_bo_defrag_supported(xe)) {
> > +		ret = devm_device_add_group(dev, &defrag_attr_group);
> > +		if (ret)
> > +			return ret;
> > +	}
> 
> [Severity: Medium]
> Does checking xe_bo_defrag_supported(xe) here expose defrag_attr_group on
> SR-IOV VFs where defragmentation is disabled due to CCS save/restore?
> 
> xe_bo_defrag_supported() checks !IS_VF_CCS_READY(xe), which reads
> xe->sriov.vf.ccs.initialized.  However, in xe_device_probe(),
> xe_device_sysfs_init() runs before xe_sriov_init_late():
> 
> drivers/gpu/drm/xe/xe_device.c:xe_device_probe() {
> 	...
> 	err = xe_device_sysfs_init(xe);
> 	if (err)
> 		goto err_unregister_display;
> 	...
> 	err = xe_sriov_init_late(xe);
> }
> 
> Because xe->sriov.vf.ccs.initialized is only set inside
> xe_sriov_init_late() -> xe_sriov_vf_init_late() -> vf_migration_init_late()
> -> xe_sriov_vf_ccs_init(), IS_VF_CCS_READY(xe) is always false when
> xe_device_sysfs_init() runs.  As a result, the defrag sysfs attributes are
> always registered on VF devices with CCS save/restore enabled even though
> xe_bo_defrag_supported() becomes false once probe finishes.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201234915.3305331-1-matthew.brost@intel.com?part=33
