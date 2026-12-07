Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20BF606A32F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SWXhRUhb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1810E10E048;
	Mon,  7 Dec 2026 19:32:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FDF910E048;
 Mon,  7 Dec 2026 19:32:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796671957; x=1828207957;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=uoYbFWmf6v7hean0Qv+os6ppcbhxcUxcKQQ1Sm9yGac=;
 b=SWXhRUhbw9Af2+xR3og5lRO351QK8R30xiNDEXKv1GoTsLX0jQm9uRW+
 jg0lLlZhfBE9oEF7TnFPA9Q5nxqUhtyvIhdv0T7Ld+eqcBbaHvegBHOOS
 mQId8BmbqQasEfm4xnkyBHh0xZba6BKQW1Wxnpm34QOIBe3hmhNcAK7kL
 8jXwl8Qxi3PZh0UvNNYpR/8ryyIMyXhhN0Jp0OrbH5Wyp+bNLZdoNLSp7
 BcFRYKHxpJJvWo5qa/xuV4WpyjFMUumFAUSxeTN1MyoJx4KAeH6V/dJux
 dK4KToEj8/0DAx3BCYztw9P9hZMjGgvh1W+Jr+I42Zf/NTesyuZPTCKJx A==;
X-CSE-ConnectionGUID: NRShzBkdQP6/VJ8H6xcs7Q==
X-CSE-MsgGUID: OxMETxsfRrmxD0bPBMX5pA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="54015"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="54015"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:32:37 -0800
X-CSE-ConnectionGUID: wel5La+dR/C1NxxodxQReA==
X-CSE-MsgGUID: zdE+2KJNTueTrosRLDm9UA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14795009"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:32:37 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:32:36 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:32:36 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.16) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:32:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DqJfXdHTU7C3StDRX98RXa3ccTxer20OgdvPKVvJkG1P9WtXxE956CTOKXp1wTDC7r6t7P66cgVo6oDyC7AZMgUQI9HaEbKVW4acJ6bFjuy8azlgZ0xW9pLFTSejjfAmqbUXTy6044ajZQCTGXhYiZAfsY+4sAuwAJGpHwB6D4gWHCiAIvTi6n+AkzySayKrJcl1x9utYqP2vV2RtXjd9GOV8+hfVl0balJR9s7Mingh2HEnUlYApqJzENnsKRyBQ4J6uNU3HbRqsxAFECfrG5EXQ6BOMOYiV/oKCNU6iRa2YjlHrt3K/KGMmtPXr1UmF86TszYefSFlUtdn4YOiDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GcKtBWDXf/Ty4J1DLfdTJNlnujTMeN0u4jsH/nxjf6I=;
 b=FpOCQMo7ecs9J+kMAeVby9f6yRQMiwvm16E60EeYZ9L1E/3bpMnpBB7tjsAmaAqbD7JTV5iwe8XqnZHmto/MeXuPImny3kIGJAoGuF70giflvlpldUoCFm0Cf4s28qeFVwtBA9dcoaRNlakZQQ0XJqtpwAbXvsKKnbuca6ZtRTJN8qYAHZIzx4atQgXddoxA9kxhxhW9PU73aHdy0Yl46v/5OBI4I0PuijVdU/YFi/DEsdfxGqf0u+Ad0tiNFNQzvcQdirrsa1//9V4STN5MDj8tY1pd8eGN5zx6xqfAWQfXtbJdiCE1VVBgT78XMvJDjAGov3v3bhzAVSlJ7y27TA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4792.namprd11.prod.outlook.com (2603:10b6:510:32::11)
 by SN7PR11MB8282.namprd11.prod.outlook.com (2603:10b6:806:269::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:32:33 +0000
Received: from PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289]) by PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 19:32:33 +0000
Date: Mon, 7 Dec 2026 11:32:30 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Arvind Yadav <arvind.yadav@intel.com>
CC: <dri-devel@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <thomas.hellstrom@linux.intel.com>,
 <maarten.lankhorst@linux.intel.com>, <mripard@kernel.org>,
 <tzimmermann@suse.de>, <airlied@gmail.com>, <simona@ffwll.ch>,
 <himal.prasad.ghimiray@intel.com>, <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v3 0/2] Fix invalidated inline DMA mappings in GPUSVM
Message-ID: <axcJzo71tHRJTJ4q@gsse-cloud1.jf.intel.com>
References: <20261207075141.2437394-1-arvind.yadav@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207075141.2437394-1-arvind.yadav@intel.com>
X-ClientProxiedBy: SJ0PR03CA0183.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::8) To PH0PR11MB4792.namprd11.prod.outlook.com
 (2603:10b6:510:32::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB4792:EE_|SN7PR11MB8282:EE_
X-MS-Office365-Filtering-Correlation-Id: 441da101-c29a-4f49-a1c5-08df5498d714
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261021123027099003|56012099006|261028144727099003|261022075727099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|261009221227099003|261102123227099003|11063799006;
X-Microsoft-Antispam-Message-Info: Z4g5ZGyPztzITO7Sgdk4CAso3Dpi+IV3w/MpFm800bjsFsg++1+zSJLL5M1yawbfE2Stk2DTHQs9AgehikjfaCqHwAXEqtZ60HWqE3FOKrWPo6oRo8Lrx3XqiZ3mW9UP4O3qkVdpmRvE+X8VWjrHEXQ/BzL7D2fBMkzj85rLSUMSvXX7dVUzIJv0zlAMbn3GYKvkuC5FMXHeJDEaildfwSFOZvqDKf96ojcaFyDFNxqyMNV54jaIwoxmFM99+oSmeGfm2QacgH04Dg3qURwc0U12D11yBMvgavtjzCld757JdEgXQu88a9FJDgOMMUbvCnNtxDuEm/nkYfrrKX14u4wEGkEC7ub0l1ull7CdiE/ikHIMJ4gOPBAtW65m6hDQCFA4pGtdhmnnQhKda5TYwS5mEOA+JJHGRZ4imtTbtjS9HjusDwebq53onCSD1ZfRxjD314dbL38w210ohGmkPZP+oRMBZyQ1F9unWGOKHlpmf55d4BpYnmWKw6CJI4LSeHsnSYeVJd8qsrhuzdTdOR5xOgNhDaz5AM25764noe8PT9IHvS0CtIwPFIHHFiHColEAZJ6lo6oX3grw81Q0r36JFc9ppbPpE2K5LGazAYytC92IkMiWzbeSwveC227D
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB4792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(56012099006)(261028144727099003)(261022075727099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(261009221227099003)(261102123227099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?QkIAWOi4z1OA3vzP0SEo/DcIZMYom7TjLh7nt8He1A1zZjvh45ax+SoA5XMa?=
 =?us-ascii?Q?+JIwDbSRLbtJcI0BHkE0sxAnAfTPA96czgoefzCSrg9PH85rBsgsAJTMbSW8?=
 =?us-ascii?Q?Pl6kCVRl8WBmxRt7J4YLSrY2RpwafGE0qHIazacviClRD/+8a2lIOQXdA+DD?=
 =?us-ascii?Q?uSl66FflpqLXsdy9Tc7xptkqsPrruIUhAoI2XQm6W9zqGE+8BkZ12jOMi/Qe?=
 =?us-ascii?Q?J5/xe6YMuGTmnvBeSVFCMYyvdWxKernm6kHqLVeqlBHIGW7ez05tdRlA8MSg?=
 =?us-ascii?Q?C0BI5Mg5RPaMKAjZauwi6/5iRLvjCzAEjYidpnE3/nloyxrt7oCEhYSK+o8p?=
 =?us-ascii?Q?46ZUkJikonrzWnkT2sWFRmofc87X5XjVnR0i8zYVezi8VHpllQ3yBjhqK/ud?=
 =?us-ascii?Q?xk89V7Txb5vRXj9CjZOR6F0d54rvBA9OkeHUqlXNjnRlo+fslCfA1fcj3VSV?=
 =?us-ascii?Q?TprNxFHNl1umsNoTFNuGssEbW1XFXl7JSC8iDnOpx6GgJXzreaU6XVR+zoE+?=
 =?us-ascii?Q?+M3fu+AL6boRod+CcNCxKfR10SQW5RTt9cDc0T5i1JBRGV9464yRwPM4pUQI?=
 =?us-ascii?Q?CFyJzVfO/iBNjj279Qhwx3oBbQA3vY0r6SrLNr4f6l3BJSmnC2yO8ztUoXTJ?=
 =?us-ascii?Q?XjkQL4f/w9KskzoUqVbnRx2x/bAbp9jN/8vVLRkOdU3S3ZmDtZxYpuQvGISQ?=
 =?us-ascii?Q?zujtInjfoKkoQs73lQzKTspUOXEzPWoc1hViDXHwKmrI/cblUDpUoVLH8T1q?=
 =?us-ascii?Q?YRPGBgO2f/tbAL7oEA+AzQ3gca262kmzVAdO4SghaNdeU3h+4vcbwEpygVOI?=
 =?us-ascii?Q?UTa2Pzhib8+kAtg2Mkn2zm0UIzfzZrYqV4gJWGaWsdFff1H9jdbQ7sASJZRR?=
 =?us-ascii?Q?DCl0YovN2KaEb37OwgwyiClwleKsMaGFx707oOMrzYMuRwZmyQO0e+ppiwWP?=
 =?us-ascii?Q?yk4QME/Z8HwM8A64PkULlxROFgux0PtQRUqN1tKnYLS4masyvlPvlPJ67C4J?=
 =?us-ascii?Q?T5DyWhAjQhKv9QF1NPgIdruUt+F6j+dGBmEb3zb6YtzYuxz7jQ5WXquq+lxh?=
 =?us-ascii?Q?MmFFRpg2MXIX8xbki57o51MAXDFFFqa2wVgu+iyuq4bKJz0usMlBkSS2NkF5?=
 =?us-ascii?Q?UI77OAV2F9QcLwZ+WvvNzh3Tiabbwvxl7Be+/aIMyN3JZMyiXp0eD8aJz6KA?=
 =?us-ascii?Q?jkmemdegy5vth6Frxr1XokEy5DD+iVJDGYy3qewO9sgQCTIAcL3M3ehHXFX7?=
 =?us-ascii?Q?DDJxvUoq6ui8W6aaJYvfCusYk1rgpOZc/Z1aF8TAc9EZx4348NNaoD06gBB8?=
 =?us-ascii?Q?hkG3OWa44JZkN5tl75KmTaVoODmypF7fG3yTBi2OlBzmWm40Md8OmtoWWSMe?=
 =?us-ascii?Q?MkM/QH+FzhFzYJBFFXwZNUhT1MsfRRZ6Ln2jMRqNogTIqIt0dmZdDLH+5Btu?=
 =?us-ascii?Q?iL3WDxPve15nDGU6uD9wU+NDvGmDpT/OR92Rqe7SkPDnozOA37cOWSqlOKaF?=
 =?us-ascii?Q?npXdDkUhJ/WQzAcV+An5Onxqkjwh9Xs/nN7JpFEfiIeDtG+geyACk5rlesBa?=
 =?us-ascii?Q?ZU9O6HhOYs16GWKQR7qvueam70C+mfBSOcKV3nayzUQUjCtYyczj5EdmWiPI?=
 =?us-ascii?Q?79juzInq94ZhUGDR+Ec0loTxdQrh6qEiGHp+aU61uxnHux0dxo9hgvU/aaXT?=
 =?us-ascii?Q?nTMSxOUnOlCHtkU+X8EZ4LqO1EB8OsRxOVyb8dujZe7Tx+5MmgeYc8jXGO26?=
 =?us-ascii?Q?HxH7TBuCrg=3D=3D?=
X-Exchange-RoutingPolicyChecked: P6MjWe9ASzfBfGIn9gVgJG296PP4WOn2A0SGfPk70YbyzZyZK0tU6ZnyYwj/EQlpCMS+1ptGP7LcLXN1LtPlt9LB3+2dE01GNsZ2XQsQVdcLGCApqcR3H42HH4BdGi7wuIdIbG+pYaypD66X6IGXny9Y0PaHOmujPcqjALBfyxieWlCzFQxJZZoQ6pWJSUeE0YTaLg4/Sc9MfnSA9XKlSUeJrpa1YgBgwQeF4EBj1zF5xzkhYMt91e6olcnf60SedYTmz8P69JJ8160oax75KqzgHQd8xU2PqhMJUw2Gw6QXszbVUsg0wG1MJiThum+l0oLkpc+9qHMRQOrfDr5Q9w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 441da101-c29a-4f49-a1c5-08df5498d714
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:32:33.2588 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dBzn8Qqm9oBdaEN5MJRkNgM6pingcfuFd55TAwLbrTg9/ukammlPdGERU3LaOt3o3LE8jKwuF+AsUnWu5AZp8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB8282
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 01:21:39PM +0530, Arvind Yadav wrote:
> Invalidation during HMM can leave stale inline DMA state. This skips
> DMA array allocation and makes the mapper use a DMA address as an
> array pointer, causing a KASAN report in the Xe prefetch worker.
> 
>   ===================================================================
>   BUG: KASAN: user-memory-access in drm_gpusvm_get_pages+0xe12/0x1380 [drm_gpusvm_helper]
>   Write of size 16 at addr 000000027abfd000 by task kworker/u64:71/693678
>   Workqueue: xe_prefetch_work_queue prefetch_work_func [xe]
> 
> 
> Following Matt's suggestion, clear inline DMA state during unmap
> instead of adding another retry after HMM.
> 
> Prepare Xe first by copying inline entries under notifier_lock for
> page-table staging. When an invalidated userptr stages cleared PTEs,
> preserve that state in tile_invalidated at commit.
> 
> The GPUSVM change depends on the preceding Xe patch to handle inline
> storage being cleared during invalidation. Both patches must be
> included when backporting this fix.
> 
> Changes in v2:
> - Clear inline DMA state during unmap instead of retrying after HMM
>   (Matthew Brost).
> - Add the Xe snapshot patch and track cleared PTEs through commit.
> - Update the inline DMA helper's lifetime documentation.
> 
> Changes in v3: (Sashiko)

I see this version is working, but I don't particularly like the added
complexity in Xe. As a result, every other driver would need something
similar to make this work. I'd much prefer a GPUSVM-only change.

I didn't realize this was a consequence of my recommendation to clear
the inline map on unmap.

New idea: can we make the pages array transient memory?

e.g., This loop we always have storage for 'dma_addr' on a stack
variable for each set of pages?

1870         if (map_dma) {
1871                 for (p = 0; p < num_pages; ++p) {
1872                         if (drm_gpusvm_pages_first_dma(&svm_pages[p], NULL))
1873                                 continue;
1874                         svm_pages[p].dma_addr =
1875                                 kvzalloc_objs(*svm_pages[p].dma_addr, npages);
1876                         if (!svm_pages[p].dma_addr) {
1877                                 err = -ENOMEM;
1878                                 goto err_free;
1879                         }
1880                 }
1881         }

Then here we either prune in the dma_addr to pages or set inline and
free it - we'd probaly want pass in prealloc dma_addr to
drm_gpusvm_dma_map_pages?

1909         if (map_dma) {
1910                 for (p = 0; p < num_pages; ++p) {
1911                         if (drm_gpusvm_pages_valid(gpusvm, &svm_pages[p]))
1912                                 continue;
1913
1914                         err = drm_gpusvm_dma_map_pages(gpusvm, &svm_pages[p], pfns,
1915                                                        npages, ctx, dma_dir);
1916                         if (err) {
1917                                 /*
1918                                  * The failing instance was unwound by the
1919                                  * helper. Keep the ones mapped earlier: the
1920                                  * -EAGAIN retry reuses them, and the driver
1921                                  * unmaps every instance with the range on the
1922                                  * other error paths.
1923                                  */
1924                                 drm_gpusvm_notifier_unlock(gpusvm);
1925                                 goto err_free;
1926                         }
1927                 }
1928         }

I think this would be fairly close to original version [1] fully contained
in gpusvm but without potentially a bunch of retries on
hmm_range_fault_unlocked_timeout.

What do you think?

Matt

[1] https://patchwork.freedesktop.org/patch/775269/?series=180239&rev=1

>  - Skip the second operation scan unless a userptr bind staged cleared
>    PTEs.
>  - Keep pt_op->vma clearing in the original commit loop for the common
>    case.
>  - Reset the per-tile tracking flag on each preparation attempt.
>  - Protect DMA storage checks and array installation with notifier_lock
>    to avoid racing with inline storage clearing during invalidation.
>  - Allocate outside notifier_lock and free unused allocations after
>    unlocking.
>  - Update the get_pages() comment to remove the stale-inline explanation.
> 
> Arvind Yadav (2):
>   drm/xe: Handle invalidated DMA storage during page-table staging
>   drm/gpusvm: Clear inline DMA mapping state on unmap
> 
>  drivers/gpu/drm/drm_gpusvm.c     | 35 +++++++++---
>  drivers/gpu/drm/xe/xe_pt.c       | 93 ++++++++++++++++++++++++++++----
>  drivers/gpu/drm/xe/xe_pt_types.h |  4 ++
>  include/drm/drm_gpusvm.h         | 14 ++---
>  4 files changed, 122 insertions(+), 24 deletions(-)
> 
> -- 
> 2.43.0
> 
