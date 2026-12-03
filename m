Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DD2606A32F
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 19:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bBQZTWDT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79225112B30;
	Thu,  3 Dec 2026 19:31:02 +0000 (UTC)
X-Greylist: delayed 430 seconds by postgrey-1.36 at gabe;
 Thu, 03 Dec 2026 19:30:55 UTC
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F000C112B30;
 Thu,  3 Dec 2026 19:30:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796326257; x=1827862257;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=GRZ820yksIZjFJQixzse6SoAwiL4nZOR1iwAIEg2aRo=;
 b=bBQZTWDTCAzbejC5Lpig+UDMx8qpNQ3pkG3K82PZetjsSgGoFPL66qRD
 XrRpP2No88fuMZlX1Y7hEKwr5NTqY/qVhSKkURLQUWK1Dh2fxwXsBgkEP
 HqW+F4Frmt/31uTiSk5z5VX2NHyfm+r5HlmvOBZsWgxMZ+56fAIxIc4ut
 fihFGYKPe50pGmuIACwuWfp1enzAr4BMgtju+yEdtc9ocnWTX7k8+R1pz
 OC9HeajVoy4WCSki6iqCvmrBFI9hE02JrTQ/vIfWq+m8PzDia17brP6uW
 iysYnENpml6yU5UCjECRsWJTboO1Kg+ME+3wLt3UhDk/TsTEKabxcDArb A==;
X-CSE-ConnectionGUID: 8sHplv+4Sv2ZsZlk2MOUVg==
X-CSE-MsgGUID: eB4DjHJmQJi2dShJlO0dIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="32034"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="32034"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 11:23:45 -0800
X-CSE-ConnectionGUID: QAOz2YsKRWqMCoY+Svu2Qw==
X-CSE-MsgGUID: 9/4jola7QdKMTasY4Sa0uA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14203699"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 11:23:45 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 11:23:44 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 11:23:44 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.7) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 11:23:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ljE2VuX6Mi4oxAGxLTzbNvqXY25baSPmb+1w5DgYUOFh49XU1BKddfffwTlfPyAlJLZ8xGJ6lh7GhtsXIGyuIx5S6JynzUozthX8d0Y9Kx5B6secutf60SOGR/E7jXJFIsGwfPS2VPBthcbXRRF+P9F5ZrbgkJvHaswAnmm/ntEYUQG3nBTYyXsM96KiXHaVswK5+iFOPrQcFOd2BBK7YcSCez23pbmuao5yN+tkNVlHYVqveo0X/5WT2y2S+D5iNv9q04lo4TBJa9MeAkEk+NrXlyzgrgPcAWLrevmy9StRHps9ziUZZs2/vQgiqQMWYHAal5ffyfgjiC0URG4lUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PjQGs2y1OEMztmUqV8LR+YRuJAgi/hY/DWkBAXxCA34=;
 b=qRoRyRxuRLqfX1BZFPF4qjG818k8qeor7gfJVlPK+ntarDINle6SxRMeJhW9X8Nazfh5xx9XHDGvv3JlMiesdlJq73MBO72DNvIqbv5LqvFdkux5iIpdODaPHghyOH2idLvQU5s4Qf4hcV3lQVsHBvP6wiKiVq2NfN/cFoO0qJNQw4IoC7hRAxFv6IVvtgbZta1zO0orEvfvz8ncVbkVn/l30VdxRRrDnE9vXgV6enTM0NA78unabpMCmD3HQKe44B6XLRj0fEIsDbGARFyXxCuMPXMT3qPop0p6vW78yiSdcH7V8GWoCIlM7RFvtxtDnFN1bc7ZTf9E+maUZ3PlAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MW3PR11MB4684.namprd11.prod.outlook.com (2603:10b6:303:5d::14)
 by MW5PR11MB5860.namprd11.prod.outlook.com (2603:10b6:303:19f::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 19:23:41 +0000
Received: from MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315]) by MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315%7]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 19:23:39 +0000
Date: Thu, 3 Dec 2026 11:23:37 -0800
From: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 Natalie Vock <nat@pixelcluster.dev>, Arun Pravin
 <arunpravin.paneerselvam@amd.com>
Subject: Re: [PATCH v5 34/36] drm/xe: Grow the USM batch pool to 2M and map
 it via a single PDE
Message-ID: <axHBuacgnGa17T2L@nvishwa1-desk>
References: <20261202233323.3743190-1-matthew.brost@intel.com>
 <20261202233323.3743190-35-matthew.brost@intel.com>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261202233323.3743190-35-matthew.brost@intel.com>
X-ClientProxiedBy: PH7P223CA0002.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:510:338::28) To MW3PR11MB4684.namprd11.prod.outlook.com
 (2603:10b6:303:5d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PR11MB4684:EE_|MW5PR11MB5860:EE_
X-MS-Office365-Filtering-Correlation-Id: f314c2cf-ea02-4675-e27c-08df5172ef97
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|10067099003|261021123027099003|261021121427099003|261022105027099003|261026121527099003|261102123227099003|261026140227099003|261022075727099003|261028144727099003|261009223027099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: aF6yY/pBuayNXMdirG8TrTxhqP5gy6u/AUv00EEsiqP4DmVr6MtaflQUCifzJF6r2QvhRrqCOP09LNn9GiZEUZpWSrKnQRrp7E5kt7ws+PdemnDsmi7kiGzBqvCoVjL4JyZ1CvGQ2jknRCSiE7xsU7uFC/1MvHXm7oK7Ep1oNba565wXuubW9Z1pCbQa4aO9JMPaqWbHjKlCXMaNgrcXhIAKNt4UG/f3f999KMt18/J+d/y3IKdl2tnxyyJ3v08KwDVXkC/qzMzSQsK9+lc/HLYJsKKXOWPg+sVw9p0zDeCsDVMS9WY3ba+//hYI5td5pSpPW5PsbTV3Jnvq9Qy+meRaxqrskxQtHrPVZCySUCMXMOG8SUZkAvBOqUNIcma9iKZEZ05fCZVlhXQ+h5oV8XvnG7DiUIojxuSKj1p+gG0UxcPyeXoDKMkguHhy6XrBbc9mEbbpsmUJVjFiFVX9BAmWFwjAMPPd827johueXP8omjtFXmWr+X2CHiUx99nUPFxNr+d0kE0Chn1zXUXYSGAu0IC9Ng1FiQ6GIs2yhd2QkPYluy3CB+7/h2nB7QiEAxXAanwfAXgp19nnnE3KSpPfxxre/bWB15nOwvyCHW3yXUfFrlF9HaZzVb0MEQVzqsJQRFhhlvomUFplEND+g6fByQT9OzT3EmzoyO6XEic=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW3PR11MB4684.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026121527099003)(261102123227099003)(261026140227099003)(261022075727099003)(261028144727099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lsLXRQDSlNfS1eSwvGsQ4wixAVTHKhQJmYMbB94o5V6Y8Pocv23DPYlfVOEu?=
 =?us-ascii?Q?wrMwXfTqcP9LiBPUTsdRLGASi82oAlmtWXw8+r36qaTlfox0VsNbSz6vknZP?=
 =?us-ascii?Q?42Fq1RIUAvsj08dp88PYp+7g/bHnahfu8PCglEiYzuAGbk3D0rCxv8BM0kaf?=
 =?us-ascii?Q?3tVdTXEPkrZEE9hRIRPGamAKw+/OT5FZeEzdM+hsJu2bAy0J0AMlMabFslRP?=
 =?us-ascii?Q?LpYPCcPpEPZACL03VGhFj5ynpSakTmS861W1/6H5mmnzoL3RXVRZpBaOx49F?=
 =?us-ascii?Q?ir9eBZbBULFhYP3f7LvH9biZ9Mx0DnVucPlSpjksyJmNGhoDZI/xBOQGRjrm?=
 =?us-ascii?Q?Tm4SdH89nL6c95EMg6pCg1wyxv7+LYYNni4/T9NnVzPTzWcNuw3oNtqHC+8y?=
 =?us-ascii?Q?xMfJ5k2IYr6OBZ8Fpk17CvWAw9+wLJybV4WjCFp5lHsGUUjL1AOoKy9qWKyA?=
 =?us-ascii?Q?7VX3cKdpf8ujHnLcRy04un/WuvkxHwlFCucTC7GA5xCA3n58mBtXAJbMm31X?=
 =?us-ascii?Q?2Zj3Km0NlFk4x8+9Vmny9vKEvBIu5nkeOi55wSivkhOuvmNNXcaQKCVtNLPM?=
 =?us-ascii?Q?EWXY+yupq/v3P2D/4JutL4lDSP+PGaNyei7cUjIAyIAqx4XDt6JBaiF4KsPy?=
 =?us-ascii?Q?lb7XJQqc3GZ2n9XyZyIStnsm0Mhs04njf7WkSkRqUIKTpXkqWh1LwMDK3opb?=
 =?us-ascii?Q?8goZOOwvrQ1lFu6ego8eJjI8HFuzlcVCO8v6RAS7Q92NI9Hm3gOoFzrXYjlN?=
 =?us-ascii?Q?5YulvyqKZ4u/jt2axhLRegauVSX3Lhsr0byzt2SBVQ6+7mXZqLKrzYLuvjH3?=
 =?us-ascii?Q?XC4citnILcrq14G53EGZpUfclt1hDDMHRwcDAiq0cBjPb6D4WU3PBKmQPGLs?=
 =?us-ascii?Q?hJtz0u1jTRr5YPqFukvTIi4Omr9jCOMYqjruXXbXCYyKPUWFncmwD4v1OW4t?=
 =?us-ascii?Q?pDFSXUcn+/xT89eOsgQ+AyTMo05OvgPd+Squ0S0vyJQc1Zj0rnmZn1d3mkkN?=
 =?us-ascii?Q?+9hJlF6FsilXsbg3KLENJdJtodZHf5a6/W+y8Cq6dKIXzc1/lnIZ1LdCvqk8?=
 =?us-ascii?Q?upQpag8qEBWUSiB4BXZ2BMDzGnXcktEzUdPeqBskYZvgKHVdEVJ4e3uJ/kAM?=
 =?us-ascii?Q?DR0x/NUF1nWdtZ97ONnHRQ7VQ010IjqKqtGFjCs/hvNoy6yXGgXhYl8jAcmf?=
 =?us-ascii?Q?sAFizFrQ3Gp7y7mGqQMxJ/mo9idYBcBTDRJ/sXnAeUZwkEcpnZk5+TGpRoni?=
 =?us-ascii?Q?4ZOwgcGJs9lBevvOp9P3N+L1KjfMAlt5XCX+JBv+XQdmdiFCAhDQLt9PPX80?=
 =?us-ascii?Q?AMw0s/3xaxbbNs4zY77R+c+GIedbQ6743OVx2eOm7J/l+XU2ta3pTfUcT0Ik?=
 =?us-ascii?Q?ndd8LeIT6FlsevA1jZqFKLKiFyvzw/pAWTySnsxZWVajLr3TZcgyRF7nHxs4?=
 =?us-ascii?Q?urEJ+zhYcNkKv2JlCH4xF9lzZW74zbo8ypGb4UP84lx6McbPji3PGjEdr2ul?=
 =?us-ascii?Q?1wPFNhvB8I8d8GCJ94ZOlKXBknyShnmwd8KJ/oiAxqvs/hCPYIv2um496GNq?=
 =?us-ascii?Q?XumkvU8+mHJ0aE3KGQ0w6fku10PQv1XsWCVwTtT9UTqrrva362Xw370cA6EJ?=
 =?us-ascii?Q?F+wfp+se111j/sjLUUNm5cSp8+cxQIEAZEzbP2fHntEg767QKxS47UjHUnxJ?=
 =?us-ascii?Q?Oc7ZTVZrqbK/K2RvEF1Djs8uQLgyjSfmr9mPO5gwpnAagQcJkuh6E8NMvESb?=
 =?us-ascii?Q?BcC6VEk0O6NbmKDvdIVsx8CqXDYpY7ScYqzz+AjV1gI7Brn+iNhS?=
X-Exchange-RoutingPolicyChecked: IkHMNYbsXCE+PXiQOMIDYY9Zsb2dGuNJVKdVP3iXz8nCbQJFAZTt6LQ3TKSLaQ9BpDiNepuIZJzBTJ8zpuEJZWZSIk0p9QIoBbNJq//uF+DREtG6cIevHnEZSDvGolDct2eY5imNUPffYHWuGkAYEcL/1vVvtes6JNnBftfGs3LfFBJtrGK1z41tl6wzcEIyduzfEo8bnH4y9a67c3A+RBUEypEAMWbax+uGQ0nW2jl2KKYAimoR3SIxBGh08kWMriyNGyovL4Xmju1lqy2L5sOFMIkxHvyaC4a/49JZKmr1B9ISpxIc8LDI+ghRUhDgM7v5z7YjNd/xPkjC23ow0g==
X-MS-Exchange-CrossTenant-Network-Message-Id: f314c2cf-ea02-4675-e27c-08df5172ef97
X-MS-Exchange-CrossTenant-AuthSource: MW3PR11MB4684.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 19:23:39.9025 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D8SLbVc+JiW5GDS7RL9Yg1hqb4gM9NAMTp1muTAdnye3JAE2ppnXMLFqjsdv2z1AsfGCMo3SMn3AVf4oWCuuCYKUBl+PVeg+/Af2vqy2cd1UMxwXGiLz8DZiUd+iYINB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW5PR11MB5860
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 03:33:21PM -0800, Matthew Brost wrote:
>The defrag copy path submits its migration batches from the USM batch
>pool. When the pool is small, xe_bb_new() backs up in the suballocator
>waiting for prior migrate batches to retire, and that stall happens while
>the BO reservation lock is held during the move. Traces of a 32MB defrag
>move showed the entire ~37ms lock hold sitting inside xe_migrate_copy_*()
>at xe_bb_new(), i.e. pool backpressure rather than actual copy time.
>
>Grow the USM batch pool from 512K (integrated) / 1M (DGFX) to a uniform
>2M to give the migrate engine enough in-flight batch space to avoid this
>backpressure.
>
>On integrated (non-DGFX) the pool is mapped into the migrate VM through
>the shared level-0 pagetable alongside the 1M kernel batch pool. A full
>2M needs 512 PTEs and no longer fits in that shared table's 2M window.
>Instead, map the USM pool through a dedicated level-0 pagetable (reusing
>an otherwise unused pt_bo page, as the vram identity map pages are only
>consumed on DGFX) and point a single reserved 2M PDE at it, mirroring the
>large_page_copy reservation. DGFX is unaffected as it reaches the pool
>through the vram identity map.
>
>Cc: Natalie Vock <nat@pixelcluster.dev>
>Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
>Signed-off-by: Matthew Brost <matthew.brost@intel.com>

LGTM.
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>

>---
> drivers/gpu/drm/xe/xe_gt.c      |  4 +---
> drivers/gpu/drm/xe/xe_migrate.c | 34 ++++++++++++++++++++++++++-------
> 2 files changed, 28 insertions(+), 10 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_gt.c b/drivers/gpu/drm/xe/xe_gt.c
>index 7eacbe950ccd..7fb89bb5df75 100644
>--- a/drivers/gpu/drm/xe/xe_gt.c
>+++ b/drivers/gpu/drm/xe/xe_gt.c
>@@ -660,10 +660,8 @@ static int gt_init_with_all_forcewake(struct xe_gt *gt)
> 		 * USM has its only SA pool to non-block behind user operations
> 		 */
> 		if (gt_to_xe(gt)->info.has_usm) {
>-			struct xe_device *xe = gt_to_xe(gt);
>-
> 			gt->usm.bb_pool = xe_sa_bo_manager_init(gt_to_tile(gt),
>-								IS_DGFX(xe) ? SZ_1M : SZ_512K, 16);
>+								SZ_2M, 16);
> 			if (IS_ERR(gt->usm.bb_pool))
> 				return PTR_ERR(gt->usm.bb_pool);
> 		}
>diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migrate.c
>index c894cd1f1305..5844d085d418 100644
>--- a/drivers/gpu/drm/xe/xe_migrate.c
>+++ b/drivers/gpu/drm/xe/xe_migrate.c
>@@ -505,22 +505,42 @@ static void xe_migrate_prepare_vm(struct xe_tile *tile, struct xe_migrate *m,
> 			level++;
> 		}
> 		if (xe->info.has_usm) {
>+			u64 usm_pt_ofs;
>+			u32 usm_pde_slot, usm_pte;
>+
> 			xe_tile_assert(tile, xe_bo_size(batch) == SZ_1M);
>
> 			batch = tile->primary_gt->usm.bb_pool->bo;
>-			m->usm_batch_base_ofs = m->batch_base_ofs + SZ_1M;
>-			xe_tile_assert(tile, xe_bo_size(batch) == SZ_512K);
>+			xe_tile_assert(tile, xe_bo_size(batch) == SZ_2M);
>
>-			for (i = 0; i < xe_bo_size(batch);
>+			/*
>+			 * The usm batch pool is a full 2M and no longer fits in
>+			 * the shared level-0 pagetable alongside the kernel
>+			 * batch pool. Map it through a dedicated level-0
>+			 * pagetable (reusing an otherwise unused pt_bo page, as
>+			 * the vram identity map pages are only consumed on
>+			 * DGFX) and point a single reserved 2M PDE at it,
>+			 * mirroring the large_page_copy reservation below.
>+			 */
>+			usm_pt_ofs = xe_bo_size(bo) - 2 * XE_PAGE_SIZE;
>+			for (i = 0, usm_pte = 0; i < xe_bo_size(batch);
> 			     i += vm->flags & XE_VM_FLAG_64K ? XE_64K_PAGE_SIZE :
>-			     XE_PAGE_SIZE) {
>+			     XE_PAGE_SIZE, usm_pte++) {
> 				entry = vm->pt_ops->pte_encode_bo(batch, i,
> 								  pat_index, 0);
>
>-				xe_map_wr(xe, &bo->vmap, map_ofs + level * 8, u64,
>-					  entry);
>-				level++;
>+				xe_map_wr(xe, &bo->vmap,
>+					  usm_pt_ofs + usm_pte * 8, u64, entry);
> 			}
>+
>+			usm_pde_slot = NUM_PT_SLOTS - 1;
>+			xe_tile_assert(tile,
>+				       usm_pde_slot > map_ofs / XE_PAGE_SIZE);
>+			entry = vm->pt_ops->pde_encode_bo(bo, usm_pt_ofs);
>+			xe_map_wr(xe, &bo->vmap, map_ofs + XE_PAGE_SIZE +
>+				  usm_pde_slot * 8, u64, entry);
>+			m->usm_batch_base_ofs = (u64)usm_pde_slot <<
>+				xe_pt_shift(1);
> 		}
> 	} else {
> 		u64 batch_addr = xe_bo_addr(batch, 0, XE_PAGE_SIZE);
>-- 
>2.34.1
>
