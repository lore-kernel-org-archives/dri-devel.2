Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4906F606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 20:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EvTxiFs4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94D2510E77F;
	Mon, 28 Dec 2026 20:36:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3BF710E0A6;
 Mon, 28 Dec 2026 20:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798490169; x=1830026169;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=LMhi0e5Mp2NFjABZPXZsytUPoIEKRhZVOml+oqb765E=;
 b=EvTxiFs4YpkUic/nm+ETjyzB4xhRUWmcqZECCt1e5cprrDA65mOuEnzH
 R1coRzu2vRCep4cYZfkxWAO75Ml9u9NaGtEO2YVJ/ql2uW8ub7UjAAatI
 X0S311HTUge4zvjOf0xfsfsRdTyS8EAA/gIWjEANhIOZHGFmfDVF5N7MK
 xDksOgUQyUOgxtuQdGF+uScisMMi466eGN//y6XN2ZWYBh+ehrPUZ96o6
 74Egv+0ITNU+0idmtH59Nu3aU6T1gVg+9vil21Xe1GbuysW7W2RFHWG4x
 vlc6c1mGXUA+JObT80ZH4RnjpApSYLEf+Q9hPyqmsIrd1k9Nm6qWdFDWx A==;
X-CSE-ConnectionGUID: t3NTKG62QG+K+TJO8fF0ZA==
X-CSE-MsgGUID: 0PRsNJXETNWgj1NEAWI7Yg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7450203"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7450203"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 12:06:50 -0800
X-CSE-ConnectionGUID: sQh0MekMQUGy80brcbXwog==
X-CSE-MsgGUID: Kn9lt74DRdant4s+7pD4UA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; d="scan'208";a="20300848"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 12:06:50 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 12:06:48 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 12:06:48 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.25) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 12:06:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eNCJnnK0DpisZ5prF4X1f+JAbHzuKYSZtZlYNlzS84qFAvG+SBJBO0Y4+U8FFZBbH750bcXogwtRNAyURsA+nvkNMJIkaoiNtHKU6fhSIC6UbzTa0jmBoRr0sexzCY6xqvIn39mRF4HlgUcUqau9NYN/XUq/DAKzAMBt1WnOZimHVPak9dccsNTX+1eo8HVJKe3cNvG/hBkc3ezwhbcTPo72ZwxYVZ0KFvDIB/GJcKOKWJzpPvrpApEBW5vSftttfckwz1C/+iJgs1mPRSBKcVi/qC3ZdCnTEnz0UXW7V6Ui2GaJN6rX+yPXuNLHWjQ6XGGgMUT9qVQmuVObdDp8aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LMhi0e5Mp2NFjABZPXZsytUPoIEKRhZVOml+oqb765E=;
 b=fvmNunPq43i6Urg9MgmAfxVvgdcMU0WRwkvw2kxX3mma0kEDCaESCxKo2JrVy8+Gynw/PDVLqVG04o0K2JCFktFMi+IIYHl9+Xuy/d3kyEiPWlo88ivfxJ4WSuw14dMf1aQbpBHdeCus4vuf/iKYcrlPRo0bL9NWVZU6iq0zAjziI+cFqDzbp7PSFjSQN+470ZSl0qvgDxtHDpQdkWADx623ZxPr4pK0xUQPuSWMzKksR4g3Nil7q1jsq6bVlcZvdmDI1GHFGWygFehhDFlGQua0pofYSAfw+WvgDY1Nvd3jDQzJOGKfQoimwVC2GqrQokAQgZhWyE2F+5vUfVVCRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CYYPR11MB8406.namprd11.prod.outlook.com (2603:10b6:930:ba::13)
 by PH7PR11MB6030.namprd11.prod.outlook.com (2603:10b6:510:1d1::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 20:06:46 +0000
Received: from CYYPR11MB8406.namprd11.prod.outlook.com
 ([fe80::f294:e510:f043:a245]) by CYYPR11MB8406.namprd11.prod.outlook.com
 ([fe80::f294:e510:f043:a245%5]) with mapi id 15.21.0755.012; Mon, 28 Dec 2026
 20:06:46 +0000
Date: Mon, 28 Dec 2026 12:06:44 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
CC: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] drm/xe/userptr: Wait for the deferred TLB invalidation
 before unmapping
Message-ID: <azLBVLRrt9vsInEe@gsse-cloud1.jf.intel.com>
References: <20261223-userptr-tlb-wait-v1-1-57cd101144d6@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223-userptr-tlb-wait-v1-1-57cd101144d6@gmail.com>
X-ClientProxiedBy: MW3PR06CA0003.namprd06.prod.outlook.com
 (2603:10b6:303:2a::8) To CYYPR11MB8406.namprd11.prod.outlook.com
 (2603:10b6:930:ba::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CYYPR11MB8406:EE_|PH7PR11MB6030:EE_
X-MS-Office365-Filtering-Correlation-Id: 8317682c-2efa-4ac9-f662-08df651e1980
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261028144727099003|261021123027099003|261102123227099003|261021121427099003|261022075727099003|261026121527099003|261022105027099003|261026140227099003|261009223027099003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: VFVk4aWOFjYkgo2WkYpZ74icOIo8TBU1lbDyjACLQ41ljnYvH7HknViS14Au25SVLlNnzBFZzhyTY/e3VZgSWuur8X/bKoFe8kP0gebXWIa3mIsSxmWgjGSBKVfHdSgv3GKC2SbUU8P8lnzcNn3CZob7zTvbQ4OUyfy2fmnhpmknTQORK7u/Gu6VL3cStdPNoQ/ydifoZNFWcEPmwX+mxg6/DmS0QelRofJtm4k4tACivbLVTY6WBt2Age6M+ehdfLJ81M6Jwo+cXbjut5wWmrfTitvkM945GBs+cBJ8rm/Kr16mOwQ+I00we/z8ZyewQfT97L+vGB5SAqyfBL8fraw4eZNsHWLntYyA22CQeVlMrCSfNXYGnuL8o/8V6RhUecJmTbb7D0A5hhG2DLmYMTMDdDPJ+uGyodN2u3oEeYbZtF0BgcASiReFk6JsXwWOEo1pYWiyxY7HfViOn4AtXadrHzbG7cIv0XlAQZkJIusbSi6hvkGzJn50NJJEle8S5beiODAC32+jC4vax1ScWg9cPa/O0C/V/eITPaUbPAOyqOKfQlcdvTX0tT9TXt1fmuKroYGnd9ooBBNL3whvPFndS+yrn3QVpDGbHICSHLmbyX3Q6AfDL09OJIal2mdGhGuEFScygwusKmWgjbgCrsdPj9tTTvCQzJiAKMPQPTQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CYYPR11MB8406.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261028144727099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261009223027099003)(5023799004)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?G30KI6lC21gRy+/8vly4LBdZ0F7uSAjiGJUjygikfeYjjqBufbXQ3tq0rVA5?=
 =?us-ascii?Q?J/kgC7U+M++9HOsVyTMGZxOTcsxbxZZ91B632QVu0/wX1NIZS0n9pw9Wz9Zm?=
 =?us-ascii?Q?oYWztDzTwRtKnvJAEriJ5pQtCDsenAbmrvrMh/jREhoTywaKAWhVymqqjRMY?=
 =?us-ascii?Q?MO+387BW5k6Ms/+UZLVUBz9oHQnuKqdSryKBio2mUXDhzvLldCXuW3ujL6N0?=
 =?us-ascii?Q?8H6Rdwh2UJaK9y7tET+bZw39YHUo8ErLt5V6Q/qpOfE3OjaPcTe7XrnU0bQD?=
 =?us-ascii?Q?teRKuzib2jXWH7LtedQs7UDUuG63r3q+UNLHZl6ENoTC3tkBIahcdgiG/mbD?=
 =?us-ascii?Q?STDvHikm/x8cR2FTnSMdH0ePxgLli6F6omahq1nxEVnk8G4tYCeJg37gVsl1?=
 =?us-ascii?Q?ovyVfRL8+ltEMKoo3b1aN9q9FA9iAuF5Dz+srg2txQJMGwtLpanXWynkVphz?=
 =?us-ascii?Q?KMv1lLWkZonennmZghQBbeOoV+2jvt4NMn5gOvoXx2BfWsbJTMyBfsYd90Iz?=
 =?us-ascii?Q?d3UYJmhLvmMgPfef4DLiMftM9bm7E1vGlAZTcxN8Vd4vb8bvdZkgfWSHcs74?=
 =?us-ascii?Q?2c3etMCQ9cAEf+5uhlxFVl5BFlgQxEQh9XFNX1GsLQRIX0AKqxQUJdqaJmLK?=
 =?us-ascii?Q?1t4Z6lHSVcxEuhmXetsTnprWY24OmXZedR5tIbsVG4fiMflr/78SUhySdOte?=
 =?us-ascii?Q?ZNAD5MpHz69lo8qhMRlq1P0D2mskKqPdSywKI/KaNP1/LlTHOYcu6R58iCtO?=
 =?us-ascii?Q?ldRQTkOlwTmCaSoP2eI+ckIKzyMO1NPtijBmsqEnGZ6S/Haq/U3iGtOgi+r1?=
 =?us-ascii?Q?VtidBhCLPQztNU9fHkj3iGsZImNwimrv2341xaOA8ao2tqIfEmL9Fl3vic7q?=
 =?us-ascii?Q?hVzZ24bPcEk3YmF4keLlfh21fWe4cz7FcXRIUrPFbaEtDbuBwxMIE0tBsN2A?=
 =?us-ascii?Q?eDVutpg0+xdmS0XbeNiLXaT5yFmudJEGo+vOAz/MReyElK63IaXVVK4wcI58?=
 =?us-ascii?Q?tNC+m8wjWrkpdSHSx2933XbHmsrGTWaOXIrB0vUMd+qEeh/VnyJF40i4q2Md?=
 =?us-ascii?Q?2af3Duc/AbqimEjtBu3j770sQP9eOKaki04szSjN3F7DVyXdYg4g5DNLgJ4w?=
 =?us-ascii?Q?1Zd3Sqo0m41GNd9dnww4JfVevunxxMphjf33BlRAzPeYZZvkFV7xKtsZ+tlm?=
 =?us-ascii?Q?GoYoPWMUNV7W4pJKg1dp6aWFy672mQmw3ouwfgKe4qSsHFZ+JIfxj/d7JEnz?=
 =?us-ascii?Q?wNQMqj82I00ErGypCV5enaKdGzY0RHLL8AHWPqXASwRlYePNRExBCZfDzKUy?=
 =?us-ascii?Q?gn4xMBMMphSoXOcQ50VF7a2+Vix+Opt+91/8PCx5U4eW87sWRaH2Cah2rcrM?=
 =?us-ascii?Q?crjQcc/AOVGwHtckIBH1+kTr7XNuO6YLks9Pe4+nhDqLRw7HGYTMXhVUyyt+?=
 =?us-ascii?Q?2x9FWG/nlZ0uX1R7K+nBX/tIbVpF55lCR47m8YE+xgxZ0eneM2o8WNbRX47h?=
 =?us-ascii?Q?BHTR9BPZtLIQ0qUFvzW349DpUuTYSSFXBHUbZ60u8e7Jzbi4Njcp16PqIlmA?=
 =?us-ascii?Q?HiBpMZbMmBGQe9/exOpdXDfe8BKz394b3mptlYTVnJTcqQCxNs/Tw5CnGsoW?=
 =?us-ascii?Q?XnEr0x4DW1F6mlm06r50coeL2SjuEwtpTM69KeaDYJRG2RH6FSjmhvZC6M1/?=
 =?us-ascii?Q?kJXyuKn5UrCE8VJ+txIpYLazt4G4aXnzIRXda/o2M0Rlyg1r9B/TroR6xmAl?=
 =?us-ascii?Q?tuVclZJoAA=3D=3D?=
X-Exchange-RoutingPolicyChecked: SLw8VQqMy1KVpfMQjN0UelABwY423ty/g/wCg/8+lIHnKMUIo7+v3/WGF7/RAOit0HlnGA8CJ1GbqcL+W67yAIOQYkRU6CoWxXMyC32vtLbx307EjToZ8sV0gbFy0n/wfZ3GNncvpsJ8O6SHnGoqn6uOEvLajfjygaz9WaoWcc2nDQ99MYYLVJGQWB6qmXXnQ1XndBWTvVEpbBE3HpWd76TBG9cIhglouxB3w/CAa6w4NUGtXTlpHwwhoMHz7HgiUx0x8oScJI/IEkNKike0913ksRV7ymyZJ077D2FJH6MuA3wTbEuWjPz8L723EMyiJJlLXpgBrh7YRc1n+E8Amg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8317682c-2efa-4ac9-f662-08df651e1980
X-MS-Exchange-CrossTenant-AuthSource: CYYPR11MB8406.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 20:06:46.3426 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9qhiGlyw09NvxUNNxL0eRvszhBGEobgOA4DRNTWO4sCjuZYccl2QoBrOHd55yju11Borwgj13x+Dc9DmTE61hA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6030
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 11:56:42AM +0530, Rahul Kumar Rai wrote:
> In fault mode, xe_vma_userptr_do_inval() lets an invalidation that finds
> userptr->finish free defer its TLB wait: it zaps the PTEs, submits the
> TLB invalidation into userptr->inval_batch, marks the finish in use and
> returns it, and xe_vma_userptr_invalidate_finish() waits for the batch
> before unmapping the pages. A concurrent invalidation of the same
> userptr that finds the finish in use falls back to
> xe_vm_invalidate_vma(), which is meant to be the synchronous path.
> 
> That fallback waits for nothing when the finish owner deferred its TLB
> wait. xe_vm_invalidate_vma_submit() already set vma->tile_invalidated
> for the owner, so xe_pt_zap_ptes() returns false for every tile,
> tile_mask stays 0, no TLB invalidation is submitted and the batch wait
> returns at once. The fallback then unmaps the pages and invalidate_start
> returns without a finish pass, so the notifier core lets its caller free
> or migrate the pages while the owner's TLB invalidation may still be in
> flight and the GPU may still reach the pages through stale TLB entries:
> 
>   invalidation A                    invalidation B, same userptr
>   invalidate_start
>     finish free: zap PTEs,
>     submit TLB inval into
>     inval_batch, return &finish
>                                     invalidate_start
>                                       finish in use: fallback,
>                                       xe_vm_invalidate_vma():
>                                       nothing to zap, no wait
>                                       unmap pages, return NULL
>                                     caller frees the pages
>   (TLB invalidation in flight)
>   invalidate_finish
>     wait inval_batch, unmap pages
> 
> The interval notifier covers the whole userptr VMA, so two threads
> unmapping or discarding different pages of one userptr at the same time
> are enough for both invalidations to reach it.
> 
> In the fallback, wait for userptr->inval_batch when tlb_inval_submitted
> is set, before invalidating and unmapping. The fallback,
> xe_vma_userptr_invalidate_finish() and
> xe_vma_userptr_complete_tlb_inval() all run with the notifier lock held
> for write, so the batch cannot change under the waiter.
> xe_tlb_inval_batch_wait() leaves the batch empty, so the owner's later
> wait returns at once, and the owner still clears tlb_inval_submitted and
> finish_inuse in its finish pass.
> 
> The problem was found by reading the code. It has not been reproduced:
> no hardware running fault mode VMs was available. A TLA+ model of the
> notifier passes for one userptr hit by concurrent invalidations, checked
> with the TLC model checker, reaches a state where an invalidation has
> returned while the TLB invalidation covering the pages is still in
> flight. With this change no such state is reachable for two or three
> concurrent invalidations, every invalidation returns, and the
> xe_assert()s on finish_inuse and tlb_inval_submitted hold. The change
> was built with W=1 and DRM_XE_DEBUG=y on x86_64 and passes
> checkpatch.pl --strict. It has not been run.
> 
> The issue was found, and the model, this change and this message were
> drafted, with the help of AI coding assistants (including Claude Code,
> Anthropic).
> 
> Fixes: f7093ebf612f ("drm/xe/userptr: Defer Waiting for TLB invalidation to the second pass if possible")
> Signed-off-by: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
> ---
>  drivers/gpu/drm/xe/xe_userptr.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_userptr.c b/drivers/gpu/drm/xe/xe_userptr.c
> index 39806ca9f54a..f99e90a98578 100644
> --- a/drivers/gpu/drm/xe/xe_userptr.c
> +++ b/drivers/gpu/drm/xe/xe_userptr.c
> @@ -166,6 +166,16 @@ xe_vma_userptr_do_inval(struct xe_vm *vm, struct xe_userptr_vma *uvma, bool is_d
>  			XE_WARN_ON(err);
>  			return &userptr->finish;
>  		}
> +		/*
> +		 * A concurrent invalidation owns userptr->finish. If it
> +		 * deferred its TLB wait, its PTE zap already marked the
> +		 * tiles invalidated, so xe_vm_invalidate_vma() below zaps
> +		 * nothing and submits no TLB invalidation. Wait for the
> +		 * deferred one here, or the pages would be unmapped while
> +		 * the GPU may still reach them through stale TLB entries.
> +		 */
> +		if (userptr->tlb_inval_submitted)
> +			xe_tlb_inval_batch_wait(&userptr->inval_batch);

I think 'err = xe_vm_invalidate_vma(vma);' is actually dead code, right?

e.g., We could write this like:

xe_assert(xe, userptr->tlb_inval_submitted);
xe_tlb_inval_batch_wait(&userptr->inval_batch);

Matt

>  		err = xe_vm_invalidate_vma(vma);
>  		XE_WARN_ON(err);
>  	}
> 
> ---
> base-commit: 98209c0af1b6728dbf0f9092b0c970016ad9faaf
> change-id: 20261223-userptr-tlb-wait-06b50064a16f
> 
> Best regards,
> --  
> Rahul Kumar Rai <learn.rahul.rai@gmail.com>
> 
