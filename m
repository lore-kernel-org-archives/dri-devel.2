Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADF5606A682
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b4pmMY4S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D181A10E457;
	Thu, 24 Dec 2026 06:52:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E245610E457;
 Thu, 24 Dec 2026 06:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798095116; x=1829631116;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=cilxEuOoKbuKmjrp0JOF7yjdCLuF4RCTjJjce/SRM9g=;
 b=b4pmMY4S6jISNDA1OOvoRhFTLaQHvRPHuPAyvW4NELquJL8ij69s8rFU
 4lwTG2zYa6S9E0rQrCbrppCtqS26sjBD32hFjQoEM2APlzlz73okjgq5K
 ZNbHuzumwEmy0ODlcNGO+xJ3IGe3ZA2vxJSftC0KkLTxwCFB19IdwYvEC
 UCOMv41WQPlXb2yEKWS5vus6yvwmdZt7U3lkTcvcH8jOK9x8aJbXlH+2k
 r59oooY33xcHQlFMUhlLg+A92183zrDamJg0hgN6e9rKzl/chyqQEIUO7
 gX4EKZ3ZIjQcFev4WxKlnXjR/IbrJvRK3u7aBKmy5W2EDsRXBMSFEDGv8 A==;
X-CSE-ConnectionGUID: +9+tDtxhRXmPauJ+gG74MA==
X-CSE-MsgGUID: rQqKQNauQaqLaMx7E3yv7g==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7180663"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7180663"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 22:51:56 -0800
X-CSE-ConnectionGUID: CW+9PoiDSwuLGmtlURlCeA==
X-CSE-MsgGUID: FZK7wsFUTeqY6D/gbz5NVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19419178"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 22:51:55 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 22:51:55 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 22:51:55 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.24)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 22:51:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FEvyMB341rSrKiZa0XFiRjVVwn6mm6PgEqsjFpzrh5LYkVHrjI1vYaPk1ue3ouZ2+cTb9uTnl7b3BHKYU75zatsvrLC/f5MOg2mBqwFMNU9evYC7qAyAjq4WQD2Anc5SDd9cidg3fvOL7QDRc9y1q6CzadCcd2lAD14MS9YTPy0fgUb+NZfc36TTrPTgyLTu4avqUgVcDF0KhWtZgjyg5YRHboEIQEAG82xuFqCT6YV2LFE2ugc3XZMunsoh1+RB/8rwrSCVJ+r7WBwZpWGY43O+elSr5Djwr8aUuwdfgD9QMzvJ5NqpfLR8npVIEurhDbEOtPe7yXAN0d/Dc/Cy4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cilxEuOoKbuKmjrp0JOF7yjdCLuF4RCTjJjce/SRM9g=;
 b=f9YJB8X7lXd4xE3GoZEJPXVjJiM47eXHkdxALA3n+PH3TGn425ZMJtEe8iNY+F4N+FPcCblnC9HNMGVRb0n9dqBNnpNtpqaG6DlzsfNU11RcnLfj9qfL1p5BioNyyGUv/fwvXLU+rLGvFHA854jgMlkRCs3o9RFb/AuWQ4U6sqEZM/Q6BVDKCJaOeS14kyTwens0wrkb9aIjTTRu9kgFhi7QMY5fmKHrxoW2LKoR6b2+wxOCnZNGlEsRfjsMCqgkzh7VGVVTWtofOFvjhd7yAQes7zWUiW9DxICz/WdTAnXuv/A230bAXuM6zWYa5Ht2SExjQC0ETIl5MTXeqlLKBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 06:51:46 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 06:51:46 +0000
Date: Wed, 23 Dec 2026 22:51:43 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <learn.rahul.rai@gmail.com>
CC: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Maciej Patelczyk
 <maciej.patelczyk@intel.com>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <matthew.auld@intel.com>
Subject: Re: [PATCH] drm/xe/pagefault: Wake a worker which is asleep for a
 new page fault
Message-ID: <ayzA/y6orgYB7DRS@gsse-cloud1.jf.intel.com>
References: <20261223-pagefault-wake-v1-1-c4412fc147e5@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223-pagefault-wake-v1-1-c4412fc147e5@gmail.com>
X-ClientProxiedBy: BY1P220CA0013.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59d::17) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|PH0PR11MB7710:EE_
X-MS-Office365-Filtering-Correlation-Id: 16e558cf-f446-4215-17fa-08df618a6026
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|23010399003|1800799024|376014|18002099003|22082099003|261022105027099003|261026140227099003|10067099003|261009223027099003|260925022911599003|260925021311599003|260925021911599003|261021123027099003|261102123227099003|261028144727099003|261021121427099003|261026121527099003|261022075727099003|6133799003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info: LBEoX234iGWWnrKd/X69RPXG8iV8qewNZfR8FzAKIvgmF/Oo3BMbCdO6s3WzBKsRnFzCOeZg6sQPOgzWbxatycio6XWuVv0kuKBgB8D3hWK6ZlXL82gXG5hBQeiJSYXgUKyjvg4cgixrAZqzLl5px3PFH+d8yAceaz49ES1O0VOm/F/R4ljjIxSbJjLkQc1HHoVQSdCQWkbFC90QOoCIwocpcqnFXCAQ66sHMF2FyCekHhQPiqfvHK03kG3hC58gHycDXHjEE2TuBEBCUJ8kvkL6sEuelcg0LfQcWYin/aJPciGR4DUId8cRgVNv6kNM2DtI18vAAiayDrCKZn4N8XSnzkZFuLWRKJjk7mtxJr4aZ598haNIbZ4GHlNiDNv4dzqzYYGfk/vhSsLNzdMcg2wbLIFdr1T6nTMyQHC8tdHFdGZ8KJhooY/GJ3HMmdEq1vBvGbZWuMGHsGqeAHf8qu2dwbXrC2l7fdzb7jYqaYuYSxEDQoCFlvxW4bF2rekFEXLuUXV+S4dv7n9I1V2d8zYeuMeqLmmQu3Ymr3QIyJD9HwCewVb2/yDJnvw6apOYfplRrhMKHKWQDoJ1Rvyiix96WjIExPmyaHIJhMHBRlPm6sHMukSCrKpuRylSpnP9kGzC1CZVBDQFnduPPGJa2kdDBDWUX05X8melb+rCaXI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261022105027099003)(261026140227099003)(10067099003)(261009223027099003)(260925022911599003)(260925021311599003)(260925021911599003)(261021123027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022075727099003)(6133799003)(11063799006)(56012099006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+7M0nswuNXrowS0oJW7jMGR6JcS+ORjlxloFaqotiLY0QNif4+N4XrI2jjFR?=
 =?us-ascii?Q?jfT8dhIXbbka0apzes6eU7lFl0EVM/zxMdsUfbrbKHFrUmnGPmnqDOu+vs9m?=
 =?us-ascii?Q?r/UilBr0NtxnMX83Ovz2nL2j3b8JOTEYAHjEF1UD32pGa7aUButFS1S8IbGU?=
 =?us-ascii?Q?6h2AZ0F3S+4QKIvy0nEFaali2C+MizaOCRGYibprx+aWLcdcSBqYUAxhTpyK?=
 =?us-ascii?Q?LKtLNN0s1uqLnZaWiB8XERI7bQXFeHdu4/vqQvOeLL55kfMyvcneXuv3M3RR?=
 =?us-ascii?Q?Z92h+XIs7rL08mwvkXGgSHKfkA35BgJ6haGwEB7o9QMJk05pZBmpAmsW4bdm?=
 =?us-ascii?Q?BxRZytjerRlNqKDEhgm2b+2tUwRh8MnjVVZeigRR667pEYfd4mGFsRUO3Wxq?=
 =?us-ascii?Q?e0zLAMQZWOcvl+71jLCGSq1VRHZlgAVC4YJSW5xni8S6C+ny/E8Wi6VrKXBh?=
 =?us-ascii?Q?43p5X4eEgaw/yQPZDBDYHmBlM+z9YZzEo8XMWPbBvFkceYWRP8VlKeovSHuw?=
 =?us-ascii?Q?7FvrjXTq0pm8vmNsdqmdWKbtBfq3uQ9EDmerAXb75OujOsMWkIaWuZ2cTUBJ?=
 =?us-ascii?Q?a1Nh057DQDxFYJk6akEJI9cMZcqjFwcU3nHc3UyWWnPPfc+gYD8ZPrcadvs7?=
 =?us-ascii?Q?Sl0wFBgnasn1dKWTtaGBIkN0Rue5RlMUUj+hEk+JhSDVzyGTA+cmCcHlP/VR?=
 =?us-ascii?Q?PrWwbXINIC5PpXyW/oIs+LuWCr7xd8twu2VkO1erYdPFivgXa2qTvh05hDK5?=
 =?us-ascii?Q?417w9cbtIA5TWFZB9y0b/YgtfJDzFG+EtNtRa6CaivOqtH2jIh2ib16mK8Hg?=
 =?us-ascii?Q?D3J9giZxZCKJ+XoKeH/GSeZQqOwGhcYfRm8wQ1cxjFBf5gGQm8hTV2XlWNAC?=
 =?us-ascii?Q?sAnVNmmaDvTmzn1AR/razmCIyzzy3OapSlNSHdJ4Zc9A8E7YM66CepsOaMd8?=
 =?us-ascii?Q?syRKFmLrhOLHZDfqfdzQmFHcvc11Tni2QJumdt0lijUQbfn/afn6J/Rou5hK?=
 =?us-ascii?Q?/4UNtS7DZ0z27CjTZgazimZZ2522503/Qs9YipdC7gURoqT7awTbuUSMcZ5y?=
 =?us-ascii?Q?hKOdN7sfWI38zHddi+XH+JVPHfcW6Rqwy32tse1c9d2TrHIwm24CjNPwpFWD?=
 =?us-ascii?Q?pinaWaVYi8qkzhlh3kknrsyhbPrBB8MwwawhpGh+NvO+gskktUzP85NDhusQ?=
 =?us-ascii?Q?d98HY3/8r4k+MY+BIfrYUGYIQpp5gcVaOQuo/Jv0QjvaZreimR9C6Q81gGET?=
 =?us-ascii?Q?IvAgGT/+pJj0SQE9fg0Ufx7HB6zrngs9C9A+QJmrgNEPQgloTRg0eLh5+X0G?=
 =?us-ascii?Q?BNqBL2hHR5OUa9oYClrP+h3ft6TDTLI0jG0TXJkBIBRlJTm88BqaANJmbOIn?=
 =?us-ascii?Q?3kPuny/fOJWqX7hb92AobVAaIG65pz+v1aTIOGx87mmrP3V5+KCcHdvP0bmI?=
 =?us-ascii?Q?xBRVDW878i+qlZJHB9tDmmaBNFqNQr+9+ijz9FXqaqDfk2tuKssVIpWsTRwy?=
 =?us-ascii?Q?fbZGkIutJIBp1pLS16GoGqi142+AHVen0AzcKcBAKGj7ohHgzLPIY0z4ThmG?=
 =?us-ascii?Q?DNdtFRFHXRnpudnm0gRERObgFtK1MI26mz5eo/2wNWA9wAk8KamDLFhwL083?=
 =?us-ascii?Q?Q71DTVTL0ZKLimP9QoWdTl3oIphuYKve6STIHkg08+MTGl1BR7kVLOSRSSi4?=
 =?us-ascii?Q?9wyu1OZaW5NGKPog+7DH8fMc+5P0Vav28Gx0SsPw86uJIVC1DCl+ddLln7vi?=
 =?us-ascii?Q?pYjU5XU/fQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: Qv9zZ/338+Valb7xfIRYQyCpmZ4QxLBFSSklF3meCDRxOHmJ6bihoZTL1mqHfPo5nGuFZOI7w3HY8XHEFpHnj/NwIlICVwJR1pypi6vgmHQaZvmYTsSbGCjCxuOba03cRdvGBs+5dbuQjRnA4jeIbjyjv2S4Hp8lwUfVqTGUe/Ad59NX+rEGkWfU6xSzJeoSrXfEbcBXo39/0Y386vxFM14qN7RE9P2EV+HNPfnlmtAc+oe4NXXSW0EERjdvMo8a17FiQYEsEBTYUMhbl5CFfeKNENyX0zxSejmkJiM5rutt2isLfMqqJOe2u6jlp2iGZjxb4UrJYhcRlxtoNs+Gbg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 16e558cf-f446-4215-17fa-08df618a6026
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 06:51:46.1080 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2pJfCONQWUK2dCe8dnSx1WcNgTwuDoGNCMF8Uuyoo2kbojbLN/akYWLKxCfEXINnF+Tzd34OXO17cL/tE/tsLg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7710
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 04:22:56PM +0530, Rahul Kumar Rai via B4 Relay wrote:
> From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
> 
> All page fault workers pull from a single queue, so that a fault does
> not have to wait for an unrelated one. The wakeup, however, is addressed
> to a single worker: xe_pagefault_handler() queues the work item of worker
> current_pf_work++ % num_pf_work, whatever that worker is doing.
> 
> A work item never runs on two threads at once. If the chosen worker is
> servicing a fault, queue_work() only marks its work item as pending, and
> it runs again once that fault is done. If the other workers have found
> the queue empty and returned, nobody else looks at the queue, and the new
> fault waits for the unrelated one although there is a worker which could
> service it:
> 
>   IRQ                    worker 0           worker 1
>   fault A, wake 0
>                          service A
>   fault B, wake 1
>                          .                  service B
>                          .                  queue empty, return
>   fault C, wake 0
>                          .                  (asleep)
>                          A done
>                          service C
> 
> With the default of two workers this happens to every other fault which
> arrives while one worker is busy and the other one is asleep. Servicing a
> fault can take long, when a large BO is migrated or a userptr is repinned
> for example, and the queue is shared by all VMs of the device, so C may
> well belong to another process than A.
> 
> Faults which were chained but do not match the range which has been
> serviced are affected as well. They are put back into the queue without
> waking anybody, so the worker which puts them back services all of them,
> one after the other.
> 
> Keep track of which workers are going to look at the queue again. Wake
> one which is not for a new fault, and let a worker which takes a fault
> and leaves others behind wake another one. If every worker is awake, no
> wakeup is needed, since each of them looks at the queue before it
> returns.
> 
> The state can be seen in debugfs: for as long as A takes, pagefault_info
> shows a queued fault and a worker whose cache is invalid. In the second
> case parallel_pagefault_count does not go up, no matter how many workers
> there are.
> 
> The problem was found by checking a TLA+ model of the wakeup logic with
> the TLC model checker. It was reproduced without a GPU by running
> xe_pagefault.c on the workqueues of a User Mode Linux kernel, with the
> functions which service a fault replaced by a sleep. With fault A held
> for three seconds, C is not serviced during that time while worker 1 is
> asleep. With this change C is serviced right away. It has not been tested
> on hardware.
> 
> The model, the test, this change and this message were written with the
> help of an AI coding assistant (Claude Code, Anthropic).
> 
> Fixes: 6c1004142270 ("drm/xe: Use a single page-fault queue with multiple workers")
> Signed-off-by: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
> ---
>  drivers/gpu/drm/xe/xe_device_types.h    |  2 --
>  drivers/gpu/drm/xe/xe_pagefault.c       | 53 +++++++++++++++++++++------------
>  drivers/gpu/drm/xe/xe_pagefault_types.h |  7 +++++
>  3 files changed, 41 insertions(+), 21 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
> index 8c82dfc893a3..79a03f968a1f 100644
> --- a/drivers/gpu/drm/xe/xe_device_types.h
> +++ b/drivers/gpu/drm/xe/xe_device_types.h
> @@ -336,8 +336,6 @@ struct xe_device {
>  		struct xarray asid_to_vm;
>  		/** @usm.next_asid: next ASID, used to cyclical alloc asids */
>  		u32 next_asid;
> -		/** @usm.current_pf_work: current page fault work item */
> -		u32 current_pf_work;
>  		/** @usm.lock: protects UM state */
>  		struct rw_semaphore lock;
>  		/** @usm.pagefault_wq: page fault work queue, unbound, high priority */
> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
> index 162903db99cd..cb82fbc1633d 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault.c
> +++ b/drivers/gpu/drm/xe/xe_pagefault.c
> @@ -505,6 +505,29 @@ static bool xe_pagefault_queue_empty(struct xe_pagefault_queue *pf_queue)
>  	return pf_queue->head == pf_queue->tail;
>  }
>  
> +/*
> + * Workers share the queue, but a wakeup is addressed to a single worker, and
> + * queueing the work of a worker which is servicing a fault does not run it
> + * until that fault is done. So wake a worker which is asleep. If there is none,
> + * every worker is going to look at the queue again and no wakeup is needed.
> + */
> +static void xe_pagefault_wake_worker(struct xe_device *xe)

I've actually thought about something similar, even coded something
locally.

I don't think you need pf_work->awake though...

Keep xe->usm.current_pf_work to pick next index, and move onto the next
index if 'pf_work->cache.start' != XE_PAGEFAULT_CACHE_START_INVALID. The
latter comparison is the signal if a worker in active.

Matt

> +{
> +	struct xe_pagefault_work *pf_work = xe->usm.pf_workers;
> +	int i;
> +
> +	lockdep_assert_held(&xe->usm.pf_queue.lock);
> +
> +	for (i = 0; i < xe->info.num_pf_work; ++i, ++pf_work) {
> +		if (pf_work->awake)
> +			continue;
> +
> +		pf_work->awake = true;
> +		queue_work(xe->usm.pagefault_wq, &pf_work->work);
> +		break;
> +	}
> +}
> +
>  static bool xe_pagefault_queue_pop(struct xe_pagefault_queue *pf_queue,
>  				   struct xe_pagefault **pf, int id)
>  {
> @@ -517,9 +540,13 @@ static bool xe_pagefault_queue_pop(struct xe_pagefault_queue *pf_queue,
>  
>  	guard(spinlock_irq)(&pf_queue->lock);
>  
> +	pf_work = xe->usm.pf_workers + id;
> +
>  	for (*pf = NULL; !*pf;) {
> -		if (xe_pagefault_queue_empty(pf_queue))
> +		if (xe_pagefault_queue_empty(pf_queue)) {
> +			pf_work->awake = false;
>  			return false;
> +		}
>  
>  		lpf = xe_pagefault_queue_tail_fault(pf_queue);
>  		xe_pagefault_queue_advance(pf_queue);
> @@ -540,7 +567,6 @@ static bool xe_pagefault_queue_pop(struct xe_pagefault_queue *pf_queue,
>  	 * false, the mismatched fault is requeued after the initial fault is
>  	 * acknowledged.
>  	 */
> -	pf_work = xe->usm.pf_workers + id;
>  	if (FIELD_GET(XE_PAGEFAULT_REQUEUE_MASK,
>  		      lpf->consumer.fault_type_level))
>  		align = SZ_4K;
> @@ -578,8 +604,11 @@ static bool xe_pagefault_queue_pop(struct xe_pagefault_queue *pf_queue,
>  			continue;
>  		}
>  
> -		if (!xe_pagefault_try_chain(pf_queue, lpf))
> +		if (!xe_pagefault_try_chain(pf_queue, lpf)) {
> +			/* More to do than this worker can service at once */
> +			xe_pagefault_wake_worker(xe);
>  			break;
> +		}
>  
>  		xe_pagefault_queue_advance(pf_queue);
>  	}
> @@ -926,23 +955,12 @@ void xe_pagefault_reset(struct xe_device *xe, struct xe_gt *gt)
>  	xe_pagefault_queue_reset(xe, gt, &xe->usm.pf_queue);
>  }
>  
> -/*
> - * This function can race with multiple page fault producers, but worst case we
> - * stick a page fault on the same queue for consumption.
> - */
> -static int xe_pagefault_work_index(struct xe_device *xe)
> -{
> -	lockdep_assert_held(&xe->usm.pf_queue.lock);
> -
> -	return xe->usm.current_pf_work++ % xe->info.num_pf_work;
> -}
> -
>  /**
>   * xe_pagefault_handler() - Page fault handler
>   * @xe: xe device instance
>   * @pf: Page fault
>   *
> - * Sink the page fault to a queue (i.e., a memory buffer) and queue a worker to
> + * Sink the page fault to a queue (i.e., a memory buffer) and wake a worker to
>   * service it. Safe to be called from IRQ or process context. Reclaim safe.
>   *
>   * Return: 0 on success, errno on failure
> @@ -969,10 +987,7 @@ int xe_pagefault_handler(struct xe_device *xe, struct xe_pagefault *pf)
>  			xe_pagefault_queue_advance(pf_queue);
>  		}
>  	} else {
> -		int work_index = xe_pagefault_work_index(xe);
> -
> -		queue_work(xe->usm.pagefault_wq,
> -			   &xe->usm.pf_workers[work_index].work);
> +		xe_pagefault_wake_worker(xe);
>  	}
>  
>  	return 0;
> diff --git a/drivers/gpu/drm/xe/xe_pagefault_types.h b/drivers/gpu/drm/xe/xe_pagefault_types.h
> index cebc9d8f6c13..c34df7f09c7e 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault_types.h
> +++ b/drivers/gpu/drm/xe/xe_pagefault_types.h
> @@ -289,6 +289,13 @@ struct xe_pagefault_work {
>  	struct xe_device *xe;
>  	/** @id: Identifier for this work item */
>  	int id;
> +	/**
> +	 * @awake: Worker has been woken and has not found the queue empty since,
> +	 * so it is going to look at the queue again.
> +	 *
> +	 * Protected by the page fault queue lock.
> +	 */
> +	bool awake;
>  	/**
>  	 * @cache: Page fault cache for the currently processed fault
>  	 *
> 
> ---
> base-commit: 98209c0af1b6728dbf0f9092b0c970016ad9faaf
> change-id: 20261223-pagefault-wake-ca5215505e2b
> 
> Best regards,
> --  
> Rahul Kumar Rai <learn.rahul.rai@gmail.com>
> 
> 
