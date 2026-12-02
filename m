Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC303606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S/DQf4lT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28E2C1125EE;
	Wed,  2 Dec 2026 23:02:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 552D21125E7;
 Wed,  2 Dec 2026 23:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796252535; x=1827788535;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=V8M6IdOxN8Gj8oTjxnH6QzxkQpesxV9qhFlxYM4rsjE=;
 b=S/DQf4lTNQKc+sMoEOpdaQJBUqZ778SzpRdThoM+kK9NRJTLvX/WxmH8
 p0814HvmKssuUcRiyppkRRt/fI8LDGs5YixY0mTw+bXNe3O2q1CXTr5Ag
 cjqarCui3ZnNsMTQz+UNecyydstpZqfDtjpyL/e75dkq6IiuKh0SmAEQD
 zOUvni9KR+mmzCqg+1SZ5PBKe58rtd6kgdcc022ULcgkU0BdGsCrheSY6
 cIOldZ7tpbkfYJt6YdbYhIgnfdyQMpTCBabaW4FbvyqQEQrqSRZK/7icB
 lMleIFULJLHxRhfuR6NSoFshDIFoOSQyCiOFvJkH+nkoGEmWjCrKaXapj A==;
X-CSE-ConnectionGUID: G+FoDOpNTTeGwntuaE5uyw==
X-CSE-MsgGUID: x7UPHLUGTd2NQURZNWVuew==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5076027"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5076027"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 15:01:44 -0800
X-CSE-ConnectionGUID: bRotW4rjRVK4V0eb2mNnAA==
X-CSE-MsgGUID: jYfbffajRD+TJbHDcEXEBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13440317"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 15:01:44 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 15:01:42 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 15:01:42 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.36)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 15:01:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vfQTfHBpM/kaR7/bs9kEvUKlJe4H+bGY4O4xTqqq6L+PDPr1I5wcznrdsrz2oeR/3lank/zrQ1cJRNrHLNRVD1QCntvs2zE1jOqiullShVBS0rattt6q/jW2mE9u+xT08Tq8XGKBvf+j3MQGYQ7Nomh0HTn2p8eJfuFIamdtzCpRx3e0nLnDyHJ4QPNsWo2ccTklOMsQg5HZa6x1Lx54hlmbUmR0okWq4sGcPq5D+WkxzynZAp10ORkGt6nxtZ4GjbkK6jvn4Bc3f2BxXZAIvINoQ6yr8BjOy7IZhKjnBVdXnFHncceL3Cpvqzz/7P3Q1+30LiqL3dDJVH8/2dvGpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V8M6IdOxN8Gj8oTjxnH6QzxkQpesxV9qhFlxYM4rsjE=;
 b=NYLhoJg0oG8X359N4ixlgNvhSO7NkQuRZxTKaDpVJnt03ALaaVc+DpitLHhsEho1rguJP6b9K3J6i9XVKnSPmPAWkAtug5mbk5AWtOelvKLAc6Yk1P70k2kTJZEBytpT9AaXqGBFQt2+3PpQ9hwXBLEbZhGDs9Dj2xhevy1OsAF07beuyWvHMee/MZmT0nxH0c15H2erB9VUKWHr2wOe6HhOTzl36mu2IkS6OLHrLTGESmkQUMhKdELyWeYG43fKBPm7GjMQqHsYxLwFcCQ7lrjv3Qcwef+xkR7PlsSiHZErjDOnwdfVqhIa3tx2eLRAaFOHrn/JhNu14RYA7w5eZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by MW3PR11MB4665.namprd11.prod.outlook.com (2603:10b6:303:5d::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 23:01:37 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 23:01:36 +0000
Date: Wed, 2 Dec 2026 15:01:34 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Matthew Auld <matthew.auld@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 Natalie Vock <nat@pixelcluster.dev>, Arun Pravin
 <arunpravin.paneerselvam@amd.com>
Subject: Re: [PATCH v4 31/33] drm/xe: Grow the USM batch pool to 2M and map
 it via a single PDE
Message-ID: <axCjTkqjTEWg5K4e@gsse-cloud1.jf.intel.com>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-32-matthew.brost@intel.com>
 <75828f26-bde4-47a9-aef3-712902214ddc@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <75828f26-bde4-47a9-aef3-712902214ddc@intel.com>
X-ClientProxiedBy: MW4PR03CA0159.namprd03.prod.outlook.com
 (2603:10b6:303:8d::14) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|MW3PR11MB4665:EE_
X-MS-Office365-Filtering-Correlation-Id: a4dec8af-c5e7-4f60-adbb-08df50c8375e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261021123027099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: m2CkPfg9P8HLtuqm/mfPwS739i91sCoQFt9e/bYRIpjygwn2X30o0CnaKxtR//GQaDZDQqaIdXF9e08PFeoHVS/IksZsfJ1n78ZrDCNr+canODUqqq6egcjK3D7q2FYjjHNecM9TT4nMQEqFgUN2IjlIpZKSLzlDf57hPBMOfEUxAlKtYPFzjbzovVce4FxUDXhQwwMcCalxYBhlog3c4jUjs0TrVvi85UKOqJ7CdWLW+TeYjVX1vIQ0LANFTAhejganOX3/jg8nTUvVekEweBT0oSSwCPkO24956j3FqeVcuYXqFSbB6BASHI05zeR5eijk0d8w/+O/thxcACk75bptMIGWNd+4WFQE0+M2paPUnxXcIxAvvKKaLgfkCGB16rkMlLlrUeuhqr3lNnIgDh1TXSUENOn1iNn71gpucMydGsHgh4CBosZbEb5DeYAJtVje7JRDqxjt1zzEuwTlUwKTzBfvkq5wa2k8TrF6Q1ZyQ9Rc6hBa2HQKqSJTqVVpXXvW+1LZvv1UrjqyyZQvdAzXlyC4K7YnZ8fiRVr6VIvHteGLR6Yx/49fRm6EGWWMPWRlksVZZDlr06p5HYie3K2Gd+8luMKhrWazBCdT7AtcNyHHNRwxCuPxKuGpkfwgI3GaxLXg91yTewuQlz8Lw461aMSzA+i9g3mMpOj5r0I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KcU+YWAvxkjPL2oofFa+9DuxCBtY5MHrw2OzVn7QcerV240HS3IvxM08dDah?=
 =?us-ascii?Q?ZXaLMmL5V/NmQGdTaazFPBf4G93JoAuUQCJd/P9mYkqq3U0rm6TnezFJTdl7?=
 =?us-ascii?Q?VrJtHnC/7Q/NghBl5fEuU8HvjJ5AVAuEsVA/ywnnMqw4zC3QTynC9ChEqA27?=
 =?us-ascii?Q?c/8QYwr+0kh41tMOJyN6HCX+oDbdYVbZk/HA8vbKZjchQANevKaGZ5gP7IbV?=
 =?us-ascii?Q?y29uxzMThWZQQSNrWfKB/uvaoHNi6SQkrn4jSRCso8U7bsjoYgEXzJBWAFzf?=
 =?us-ascii?Q?HPrIKnSw9qGXvBr08978IcjWKBI5o2R5ZbpKru1wU9B4toF/0hHazQGgT763?=
 =?us-ascii?Q?TbanOJBfDKDHXSqzMzPtGgkS8rUg2II+jgSmfUCyvyi1ZimPVsVrRGQs0M8l?=
 =?us-ascii?Q?ottz744sfy/8d/QthM245eGHY1qQmf8WBA1oEAGG/HrZA58bLLjpVJENokjp?=
 =?us-ascii?Q?xiGR9VpHRP3+W2CLxqtObK2VafX/6s3A/VB7YgcuGuQwk4qp/8vvNIfYEL8t?=
 =?us-ascii?Q?RN88MOEduoi/q0scmlk3ikjovPOYW7EGL0iWKYPMWxL7P1DfQ7gLhkZ+qqIo?=
 =?us-ascii?Q?IGW5+a7v/GaPRaqAKC1xPJeXu3tcwvdBzVThJCTHOpZ90tqjacVGAym952bM?=
 =?us-ascii?Q?VJ0zT/Ho79iLS/R+FqbOgKlk0FbElli+ghSYTNfKJHC/q0sktv9IhCLdc6y4?=
 =?us-ascii?Q?ruh/xf8yRIaif9Gu7k8wQYqPwuk5yuPDwF0nxs3mfwwmB0GS/oWi/EVRbm0g?=
 =?us-ascii?Q?dE7sco/oM4i1U7NtL2zbXJnoSMlxEynFYrhX+V4xv5corkoeyYWleZ34JXgO?=
 =?us-ascii?Q?y9pCidhW6n2jB8oP5ry4VaWPhOmt+R8cBBZjp+6FAvuw16u28jonfnxGyXa9?=
 =?us-ascii?Q?c6mNPoy0LAm3TH74oaoG8h1l2OZmKqo77WrTKK9KCX5O3le2ZgJPmoAOrQ4c?=
 =?us-ascii?Q?54I4wxT0B12DdA9XkRvYs1zCPU63u2qPJqdbbxd9y5GbpDNtllPBDP5e2f/1?=
 =?us-ascii?Q?9m3f6xtT3mWWr/QsP//QKWllbQDwWagTiK9AAZM42TSqj89RziXmX6tfX+F+?=
 =?us-ascii?Q?DudQY19/K5zoco2ZO734fxogf1HY+xXkH5rFq0cRUPzR6G+Cbw9Lwga53M4L?=
 =?us-ascii?Q?8FxNZewWEXUWGCAR+SjA0QetPwIlLJf+TdDS2ko/aVR7cteGgoGa7xoGL7Sf?=
 =?us-ascii?Q?Yjwpn+Y/L144loSI7HXjfAYdRMTqdn/8t/wvgcIjX2kwpt+sEUXq3sGh0SbK?=
 =?us-ascii?Q?OBKPwfNkFgAbvOSOBU3xVVfSIbOrQGTralu9Z36IakOc0BfCoFjhYzBFArDJ?=
 =?us-ascii?Q?+/2AXjtW4dNUfiQpYE4NaonLaYK+PpzxEeT/dT8c4qXeZX8XzfWNlAgQiB8a?=
 =?us-ascii?Q?zHLg+HB9FecBb/w0ZJa7MILVRneA6wmZFZHWMA3pOs4UTYH0L2/TBqG095Zl?=
 =?us-ascii?Q?lveS/Ol3LQRKgCeOxZdoABtUQ1J+PotpR0z6ApFxJUfNa10kiAbh3/g1fC+U?=
 =?us-ascii?Q?HrPWY6p5HzV4uc/JnTdl0ELSSO32QtpyHeTMOJE7MGLgGBHqWDRvkm7auecw?=
 =?us-ascii?Q?mXkHllR49rPfa6BMRFUVmheAmQcHLE87LaxDuYSkV8c24JtQPM+/W1sFIHnV?=
 =?us-ascii?Q?YlbxQ4m8zwtNYAGpJehvtzuGWPxutZMeedBWXT5fzu7IZqw6a6yKEQwQduAW?=
 =?us-ascii?Q?R5TurgFKr5kX7Cng1D1hvXX4MioSP5Cd+8LaJZQ7YvRuDBZ8w/8z6WPvReOU?=
 =?us-ascii?Q?ChG7p+Vp8Hm0qW2QbpnvtiAxQbxbJrY=3D?=
X-Exchange-RoutingPolicyChecked: Ax+EuqV3tkDFTVFS3I9/i+PsOZRo1qu/ZM79cnODk404ZckkPEisHBmuTRPPMGkUbb9DqR0GNI42n703qIy5I015PkBrnargVo+xS3XwHUGig+AXp+A+MoKv2RiJECJxfIu71LC07JbAYIRHIGIC1Gn0fmLTq1WMlDmRlbhg7OI44f9prdWNwSXyyJVHBKqN8kuGq6R1gmLyCxsu5+YIlmtPUMYTVCdLlKZqlef9kxejl2LOZ+ewyHaKW8ZiQ/702FcX27tiL9DA977lDMDG+Cnj55wfTxGYkm64KkkoPqDXQaThtzpTDMbP1kxjGXVSUgiKYJm/VvV3R7fSTfS21Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: a4dec8af-c5e7-4f60-adbb-08df50c8375e
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 23:01:36.3546 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uRwmXWsqwuyAnrzj9lC/PhZhM6mMSfji1zARwFGl1VEPS2OT0Xpyp8N2ZB6wRDo6qf1AxJnWpzjeA8Xn5mtHXg==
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 10:22:40AM +0000, Matthew Auld wrote:
> On 01/12/2026 23:49, Matthew Brost wrote:
> > The defrag copy path submits its migration batches from the USM batch
> > pool. When the pool is small, xe_bb_new() backs up in the suballocator
> > waiting for prior migrate batches to retire, and that stall happens while
> > the BO reservation lock is held during the move. Traces of a 32MB defrag
> > move showed the entire ~37ms lock hold sitting inside xe_migrate_copy_*()
> > at xe_bb_new(), i.e. pool backpressure rather than actual copy time.
> 
> Was this still hit on top of the change that recently removed the 1K padding
> for each bb?
> 

It would take a while to check. I figured this out running various 3D
benchmarks on a fragmented system and seeing random spikes in how long
dma-resv was held - e.g., something that could cause a page flip to be
missed.

It may very well be gone - but I don't see a downside growing the pool
size do you?

Also downstream kernels will likely need to one as 1k padding removal
isn't likely going to be those kernels anytime soon.

Matt

> > 
> > Grow the USM batch pool from 512K (integrated) / 1M (DGFX) to a uniform
> > 2M to give the migrate engine enough in-flight batch space to avoid this
> > backpressure.
> > 
> > On integrated (non-DGFX) the pool is mapped into the migrate VM through
> > the shared level-0 pagetable alongside the 1M kernel batch pool. A full
> > 2M needs 512 PTEs and no longer fits in that shared table's 2M window.
> > Instead, map the USM pool through a dedicated level-0 pagetable (reusing
> > an otherwise unused pt_bo page, as the vram identity map pages are only
> > consumed on DGFX) and point a single reserved 2M PDE at it, mirroring the
> > large_page_copy reservation. DGFX is unaffected as it reaches the pool
> > through the vram identity map.
> > 
> > Cc: Natalie Vock <nat@pixelcluster.dev>
> > Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
> > Assisted-by: LLM
> > Signed-off-by: Matthew Brost <matthew.brost@intel.com>
> > ---
> >   drivers/gpu/drm/xe/xe_gt.c      |  4 +---
> >   drivers/gpu/drm/xe/xe_migrate.c | 34 ++++++++++++++++++++++++++-------
> >   2 files changed, 28 insertions(+), 10 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/xe/xe_gt.c b/drivers/gpu/drm/xe/xe_gt.c
> > index 7eacbe950ccd..7fb89bb5df75 100644
> > --- a/drivers/gpu/drm/xe/xe_gt.c
> > +++ b/drivers/gpu/drm/xe/xe_gt.c
> > @@ -660,10 +660,8 @@ static int gt_init_with_all_forcewake(struct xe_gt *gt)
> >   		 * USM has its only SA pool to non-block behind user operations
> >   		 */
> >   		if (gt_to_xe(gt)->info.has_usm) {
> > -			struct xe_device *xe = gt_to_xe(gt);
> > -
> >   			gt->usm.bb_pool = xe_sa_bo_manager_init(gt_to_tile(gt),
> > -								IS_DGFX(xe) ? SZ_1M : SZ_512K, 16);
> > +								SZ_2M, 16);
> >   			if (IS_ERR(gt->usm.bb_pool))
> >   				return PTR_ERR(gt->usm.bb_pool);
> >   		}
> > diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migrate.c
> > index 8cb4a8c182ec..e349fbc63189 100644
> > --- a/drivers/gpu/drm/xe/xe_migrate.c
> > +++ b/drivers/gpu/drm/xe/xe_migrate.c
> > @@ -505,22 +505,42 @@ static void xe_migrate_prepare_vm(struct xe_tile *tile, struct xe_migrate *m,
> >   			level++;
> >   		}
> >   		if (xe->info.has_usm) {
> > +			u64 usm_pt_ofs;
> > +			u32 usm_pde_slot, usm_pte;
> > +
> >   			xe_tile_assert(tile, xe_bo_size(batch) == SZ_1M);
> >   			batch = tile->primary_gt->usm.bb_pool->bo;
> > -			m->usm_batch_base_ofs = m->batch_base_ofs + SZ_1M;
> > -			xe_tile_assert(tile, xe_bo_size(batch) == SZ_512K);
> > +			xe_tile_assert(tile, xe_bo_size(batch) == SZ_2M);
> > -			for (i = 0; i < xe_bo_size(batch);
> > +			/*
> > +			 * The usm batch pool is a full 2M and no longer fits in
> > +			 * the shared level-0 pagetable alongside the kernel
> > +			 * batch pool. Map it through a dedicated level-0
> > +			 * pagetable (reusing an otherwise unused pt_bo page, as
> > +			 * the vram identity map pages are only consumed on
> > +			 * DGFX) and point a single reserved 2M PDE at it,
> > +			 * mirroring the large_page_copy reservation below.
> > +			 */
> > +			usm_pt_ofs = xe_bo_size(bo) - 2 * XE_PAGE_SIZE;
> > +			for (i = 0, usm_pte = 0; i < xe_bo_size(batch);
> >   			     i += vm->flags & XE_VM_FLAG_64K ? XE_64K_PAGE_SIZE :
> > -			     XE_PAGE_SIZE) {
> > +			     XE_PAGE_SIZE, usm_pte++) {
> >   				entry = vm->pt_ops->pte_encode_bo(batch, i,
> >   								  pat_index, 0);
> > -				xe_map_wr(xe, &bo->vmap, map_ofs + level * 8, u64,
> > -					  entry);
> > -				level++;
> > +				xe_map_wr(xe, &bo->vmap,
> > +					  usm_pt_ofs + usm_pte * 8, u64, entry);
> >   			}
> > +
> > +			usm_pde_slot = NUM_PT_SLOTS - 1;
> > +			xe_tile_assert(tile,
> > +				       usm_pde_slot > map_ofs / XE_PAGE_SIZE);
> > +			entry = vm->pt_ops->pde_encode_bo(bo, usm_pt_ofs);
> > +			xe_map_wr(xe, &bo->vmap, map_ofs + XE_PAGE_SIZE +
> > +				  usm_pde_slot * 8, u64, entry);
> > +			m->usm_batch_base_ofs = (u64)usm_pde_slot <<
> > +				xe_pt_shift(1);
> >   		}
> >   	} else {
> >   		u64 batch_addr = xe_bo_addr(batch, 0, XE_PAGE_SIZE);
> 
