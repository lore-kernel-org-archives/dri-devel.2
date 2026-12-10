Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA732606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZORxIDmM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 262AB10ECFE;
	Thu, 10 Dec 2026 00:00:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 13D6B10ECD1;
 Thu, 10 Dec 2026 00:00:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796860838; x=1828396838;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=rw0P2XNLcfgv2EW0+Mgovr0MLCE/2z/wXmk1T+c8IfY=;
 b=ZORxIDmM00elzdRLF70d3oJwa6ax7G90+dQdlYVUMLzDi1f0SI4h1nR7
 TjAmzd64AJUd5lABL5VtZGUaFDVbalJYDNkNMuh8dsUtIKjJpZaBgN60R
 yt70pYgEEAFu2vzRoDxOPLX0KKDsOJU58IlFuJyoOWpt0l8qN2Fp4vWt/
 ZPPBLf767cQoMiMjD1SPUWS1JqgsYiyK+5wMqkVb6oEIy+t4MqofcWa9a
 8IagmQ/XIdowPQmgl9j/vF3q66mb9iYj4xH+klg07NYbkOrCGC8O+NrZ4
 obH+fRM3Ebm45tCOKslh8TpDtWyxgsZ28L0ccyZZ2fh6SVYjqZIkJiqYl w==;
X-CSE-ConnectionGUID: NwU7Z1r6RpqWUZU+tmbhYA==
X-CSE-MsgGUID: gtMTtAJ2RqqC+atKall3JQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5724736"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5724736"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 16:00:37 -0800
X-CSE-ConnectionGUID: WYIzKOMaSBeOyruwwZ6HHA==
X-CSE-MsgGUID: uthgzhixSkmNApXCpTWVWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17384310"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 16:00:37 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 16:00:36 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 16:00:36 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.46) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 16:00:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mRQ//R1nF1y6u8MaWHxo2+rwQpeU+4jvoIq+Lhf7R3/CCrPHAIGBM2NZsUmLmVCAOOcajXrG+s+81vm0nc/TJ5oCZdtabO3tnPdrZcubLJAEU9mFBTGQ6dWCezU/Fz2XY79Z7wJYftPvYBqxZA2DxosXeSJfmlpDC9KcQeZ0gyGz9oCvJWQKbp17DHA+blwmicldp3EuQYImln/zPcs223MdiIgaHXag8q14xOP0gTVUGM1vEsF8eAWXqJ4fr+FNAmqtXeziy6lxEIvgyrIEs9YGCdY1xA1E9rLQDJbsWI7MtGM9rwx+pSi+Vtwqh2CvI6v731auKqXfU0/EJEwfWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/zo0EKjrk17nndDRx+LlgEpiAu7O9Pz+vjVUPj0F1tU=;
 b=luzgRWKMRJhtKCRl4z62pg71wBL+VF8c0pmeHVp4GH4ZW/Mtfo7V7mCuy8V0EiVtT2n3nLDyOPClVA4pOkis1svamIlKsB1wMdzzEaul9Rf96S9h2XQNn3CwUpiRHK6ZU6gb+BfO8YvhsjlDPmVh0OuFw9HGKC0TtBFxsEitP04Z+dXNbx0rR3E25xQcPebv7oq1pzJ5++1sQE20h6CkCvZoEQhYDB3aCsFk2vT2tH3EswLXrT7ClrcZtRLE/5Mqi9q97kLyGGY8GxM6n4RlNLgIlOg53CuJ3x7/a0s7f5Mdin5SdSdnp18Qkc0jKdIferF7mvdtkjMrAAkA7HrYLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by MN0PR11MB6135.namprd11.prod.outlook.com (2603:10b6:208:3c9::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 00:00:31 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 00:00:30 +0000
Date: Wed, 9 Dec 2026 16:00:27 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Arvind Yadav <arvind.yadav@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <himal.prasad.ghimiray@intel.com>, <thomas.hellstrom@linux.intel.com>,
 <rodrigo.vivi@intel.com>, <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v2 2/3] drm/xe/svm: Fix VMA use-after-free during AUTORESET
Message-ID: <axnrm5kKVppGgcBT@gsse-cloud1.jf.intel.com>
References: <20261209083755.3298600-1-arvind.yadav@intel.com>
 <20261209083755.3298600-3-arvind.yadav@intel.com>
 <axnnW/MHLurXqqvf@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axnnW/MHLurXqqvf@gsse-cloud1.jf.intel.com>
X-ClientProxiedBy: MW4PR04CA0337.namprd04.prod.outlook.com
 (2603:10b6:303:8a::12) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|MN0PR11MB6135:EE_
X-MS-Office365-Filtering-Correlation-Id: 00063648-594f-40f1-9ffe-08df56509a98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|4143699003|6133799003|261009221727099003|261009223027099003|261009223327099003|261021121427099003|261009221227099003|261009220027099003|261021123027099003|18002099003|22082099003|56012099006|261022105027099003|261022075727099003|261026140227099003|261102123227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Xd6FmR+5T6j2B7Ga1/44PnQ3D+ndJNfKWJni9RVoIB2DcCKThpqAvlkooK6obJuSkmgUmKnmXt0KhltDnd3uwgTM8pFdaPDCxNhoYZXkP9uQSpGa2BS7B6uDs7gY10SmmLW+TwHjk3FbcvTCy+d4H8e5kCZHyC+uO7iGLK+fA0GjSQosWYOoWgsA0mwlNNL/c4uME7NXPB57lePuYLb6mJrRB0yXkLJ/fwEgnrYzmFpEjeMqalVRVrrB53ImRx7lieFIyC/T1YerH2RWpqRMW+bF1UkSc3aHWJK3WwdesA2j8ivU+0ZzIOQ6Cun3iYvWehLguMb02OZ5Jt0c64YWuFKfdmjwMzO14wAadUlRLXaMwDlgaOa+i6n2wIrkPLyK05c4qGht1CZ109NXHcmznvsksLkcuxQuPT2uwkpTZiWOAFsHkSdS7WZ2yi/EjAtqgMx4S1L9FyMgDLjv38sWrTHaJamGb7aIYMaMWTtCRkI3YZTsa1k36oVM+/2ObWkWlSHwHTiln+IoKAYUnPCgEYzm9j6YeVOTvveKKxP6sqNR4MqtdDQBjp5/HM4duJsoY6x62XchekBbwiyVWvMnYm2557p1qGUHYFGNOuJdzU4qLBxzv3K3Ws01PrjSw7tAaHm23nKPb/sKys6TpPtaDD5Nb0Mh6LBxpgbDfQc1ndM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261009221727099003)(261009223027099003)(261009223327099003)(261021121427099003)(261009221227099003)(261009220027099003)(261021123027099003)(18002099003)(22082099003)(56012099006)(261022105027099003)(261022075727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?nYfDPv9r9leXyk/YVc6TxunPvkgCvDW8EsmFbneu3p1c892jFvxszjuvic?=
 =?iso-8859-1?Q?RHe9Kuga6BpBdIr0TMrSW6oYv2n4ZMB12JLpEewUlpgmqCNRK7d9+0T4t/?=
 =?iso-8859-1?Q?wXu71bKWjSRroJTotLtfp6npDDGw4eCa6ECKA/XeZUEq4x/5a4/4WNBVKl?=
 =?iso-8859-1?Q?JPdR4pCEOjC4EplOdX0EA8fKbgq41o9EbVz6WGqMWVbHieGhoXGStZgph2?=
 =?iso-8859-1?Q?Nid0fcr8YGwx8Y80dkhGIzIwISsDXo3AlIq4REjXy7JRQ967cr5cpp5JtB?=
 =?iso-8859-1?Q?s69gU3NuqP/2rsL63kZTagjAzjD7qkpjGC+unvP5MkHZsgdekVJwXhy1Jh?=
 =?iso-8859-1?Q?4eRpz6nG9F3Z3S6Lcj5xoIw2oUKjcKsnOpzTMReZU5luOIAb+MMj8x82Yi?=
 =?iso-8859-1?Q?hHI3PUvrx/oIIB5ebwx5XkEvIy1pfdIX/7+wv36XP275OTV5o1TUbTgZtn?=
 =?iso-8859-1?Q?fJ6DJ1KGCZYUhFnoX4yLPIiuo0WdZz+ecnatyyOT7VC+hMu1cSHnCh6yRp?=
 =?iso-8859-1?Q?nGDmp/aEZja+TsP2XZoeQLbMOA3F8UWGAFiDNZe+2q1Kno8332LAn/J86P?=
 =?iso-8859-1?Q?gvvGB8kO2MoZz+/XIsPbkiOoE7X//FOb4vd767kbsH0gPzsCdeIhYyZoEY?=
 =?iso-8859-1?Q?5haDRB/Ct5oEE/LHmGCrVHIbs7oxLwTM0doYfvqBfMGwdot/1EPVG7S5Zd?=
 =?iso-8859-1?Q?ZA+n3H4Gu0Zoj/miWf1rjCkQnm9gfXyqSr/H9OUBkN3ZHbFQEULPjzTn4I?=
 =?iso-8859-1?Q?fBZ+kDf/79qc6an2FdnkpNOx7K1GBwsCQkNNxal3MzSV284anln3cpPRUJ?=
 =?iso-8859-1?Q?IJPpOr9ydHWEke8qLPNut/373snb5Y3aly/F/D9lqDTzDKfdoC23gTQsYb?=
 =?iso-8859-1?Q?1B+nx/HPwSBOyEcutblxln35Z/y+2VsCM+wa8+PLw92JEEii/uoTUsA7CY?=
 =?iso-8859-1?Q?QLeW6Q09jB3Kc1tjp1RtJgMKVefHB0e6mME5FsiDIb6ZO90qDO1kS+itor?=
 =?iso-8859-1?Q?jGY1XjbXsvQWauXaP7a+r5gqlLYxvNUJry0ZgtkLJgRBG0l4pNe32vAr2f?=
 =?iso-8859-1?Q?ySnWfEqsfNAyhYpfrHsJ7vyF+vVoCW9jKSjQ1rGOfdKDST/xdts7xKJ/1g?=
 =?iso-8859-1?Q?6LHM3OlJJ45qTodkFVSOZ8xAYcDEcYEt5C3Q3M+N7+I+lQSMV6OGwjSUMw?=
 =?iso-8859-1?Q?/vNToJFN5GXgqOggDAGPWMcYdv6EXP0JA8K2Jruabnvv99mtifBVIL4qle?=
 =?iso-8859-1?Q?jr8GSpLgbhaN+n6svcKGxVrk2qpjzjwaGogLFN5OpJhGk0q8lTSpAOczgl?=
 =?iso-8859-1?Q?we4L7Pvqe8uPBgUot/8fgKF7p9DVXCu6dtgg+QQrY7UgaYxGNnD4gEtouD?=
 =?iso-8859-1?Q?ZLpgUFal9L9fJx+QQ3wziVuYLohF3vkQ0U+lWAWX67CdNoJjbjtJpmB7Xp?=
 =?iso-8859-1?Q?9bE2kcyJ3065YjvoD+u3FqsgRT+fQYgSXRo7iZ9+n3iWPfGs/W7uGO1H1V?=
 =?iso-8859-1?Q?KyvAorTL1AN3OFAI4BYi7hHveyDzf381dMN/kNfHSVdgXYM37Sx8LFify1?=
 =?iso-8859-1?Q?IIfqUa8A5t11DTLAWf5IgzdS/DIr776S7j0BKItL/Wcekkj+WiZSOuiaZR?=
 =?iso-8859-1?Q?0MhxNyp9tkqcaucfYbM7asWwtNBlXbMp5TzBD84WJEQz/wLBoYv7b679+W?=
 =?iso-8859-1?Q?DmJHCYXFTB79Xebj+6Z0xUu+G9y+Cft0CWHPu0YBIqoyGxl9b/1nVqfhsW?=
 =?iso-8859-1?Q?CdMwuTDrXtygEsm9cR4eJ9MxcWE5nRgKw5pzI9a6IB24V1uyrj2petwYZL?=
 =?iso-8859-1?Q?0ojgzXrLlBlPmKQR6emwSGB5mp/P8y8=3D?=
X-Exchange-RoutingPolicyChecked: cPtfjzELNCXjH7kEpCKImIQL2kE1JI04DElTscm5rQvkM8tivLTAdo8x6fDUhWVemApeFq5QuX1YLAqymJj5zYLpwr6sKeC9/Eja7niarO+SxL//XxBxZ5rjzWzql94/v6tL4w0y/f5K3Zj9Z/Dhyz2LXBx4PbIawNjD/NXVjSPHAk/4WaIb2P3yAMax9/TswhJppty+35L71ev/KEHyN/DzQu7F1tlEh2DTtSgmyXRCGH0OiEh3PVaN05LFfreKmis0ecEKkiM5RKTVLDrusAUqzF7yXvnf4eUbbKq9BaJKqHPRt4nu9HkQ2GGUtWnKhcUeaKXGLDIU5Wnqrr0jZg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 00063648-594f-40f1-9ffe-08df56509a98
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 00:00:30.2786 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 53P08eMmBJvuN0NpNOdcy5XjG7pQWkhGeDHzmIl/XiyaC5j8mvLes0yapRrkGa1Bg/8uLTffhNNObuFRNqufUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR11MB6135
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:42:19PM -0800, Matthew Brost wrote:
> On Wed, Dec 09, 2026 at 02:07:54PM +0530, Arvind Yadav wrote:
> > Fault service and SVM garbage collection both hold vm->lock for read.
> > AUTORESET can replace and free a VMA while a fault worker still uses
> > it, causing a use-after-free in __xe_svm_handle_pagefault().
> > 
> > SVM prefetch can also retain VMA pointers after xe_vm_bind_ioctl()
> > downgrades vm->lock, allowing GC to replace those VMAs.
> > 
> > Hold VMA references during fault handling and SVM prefetch. Keep the
> > fault reference until error tracing is complete.
> > 
> > Replace AUTORESET VMAs instead of changing their attributes in place.
> > Under the GC mutex, check that the fault VMA is still current before
> > acquiring an SVM range. If it was replaced, look it up again and
> > repeat the permission and memory placement checks.
> > 
> > The VMA lifetime race was reported as:
> > 
> >   BUG: KASAN: slab-use-after-free in __xe_svm_handle_pagefault+0x297/0x1460 [xe]
> >   Read of size 8 at addr ffff88813f879b70 by task kworker/u65:3/3115
> >   Workqueue: xe_page_fault_work_queue xe_pagefault_queue_work [xe]
> > 
> > Fixes: 941bcc1a4bbf ("drm/xe: Fine grained page fault locking")
> > Cc: Matthew Brost <matthew.brost@intel.com>
> > Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> > Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> > Suggested-by: Matthew Brost <matthew.brost@intel.com>
> > Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>
> > ---
> >  drivers/gpu/drm/xe/xe_pagefault.c |  5 +-
> >  drivers/gpu/drm/xe/xe_svm.c       | 94 +++++++++++++++++--------------
> >  drivers/gpu/drm/xe/xe_svm.h       |  4 +-
> >  drivers/gpu/drm/xe/xe_vm.c        | 76 +++++++++++++++++++++++--
> >  drivers/gpu/drm/xe/xe_vm.h        |  2 +
> >  drivers/gpu/drm/xe/xe_vm_types.h  | 11 +++-
> >  6 files changed, 139 insertions(+), 53 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
> > index fdc20ddfac27..5597f1ca47b9 100644
> > --- a/drivers/gpu/drm/xe/xe_pagefault.c
> > +++ b/drivers/gpu/drm/xe/xe_pagefault.c
> > @@ -308,7 +308,7 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
> >  		goto unlock_vm;
> >  	}
> >  
> > -	vma = xe_vm_find_vma_by_addr(vm, xe_pagefault_addr(pf));
> > +	vma = xe_vm_get_vma_by_addr(vm, xe_pagefault_addr(pf));
> >  	if (!vma) {
> >  		err = -EINVAL;
> >  		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_VMA_NOT_FOUND);
> > @@ -325,7 +325,7 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
> >  	atomic = xe_pagefault_access_is_atomic(pf->consumer.access_type);
> >  
> >  	if (xe_vma_is_cpu_addr_mirror(vma))
> > -		err = xe_svm_handle_pagefault(vm, vma, pf, gt,
> > +		err = xe_svm_handle_pagefault(vm, &vma, pf, gt,
> >  					      xe_pagefault_addr(pf), atomic);
> >  	else
> >  		err = xe_pagefault_handle_vma(gt, vma, pf, atomic);
> > @@ -336,6 +336,7 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
> >  					xe_pagefault_addr(pf),
> >  					xe_pagefault_get_error(pf), err);
> >  
> > +	xe_vma_put(vma);
> >  	up_read(&vm->lock);
> >  	xe_vm_put(vm);
> >  
> > diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> > index bc6902b5bf57..ca06c692b922 100644
> > --- a/drivers/gpu/drm/xe/xe_svm.c
> > +++ b/drivers/gpu/drm/xe/xe_svm.c
> 
> I think all the extra garbage collector locks are unnecessary. If a VMA
> is looked up and the resulting range attributes are changed by another
> thread, the MMU notifier on the range will have fired, which means some
> step in __xe_svm_handle_pagefault will trigger a retry. So I think we
> roughly want to restructure __xe_svm_handle_pagefault to always return
> -EAGAIN on any goto retry, as the caller function already has the VMA
> re-lookup logic (albeit without the logic to take a reference on the new
> VMA and drop the reference on the old VMA).
> 
> Something roughly like this is what I was thinking:
> 
> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index bc6902b5bf57..e6213b4295a5 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c
> @@ -1267,8 +1267,14 @@ DECL_SVM_RANGE_US_STATS(get_pages, GET_PAGES)
>  DECL_SVM_RANGE_US_STATS(bind, BIND)
>  DECL_SVM_RANGE_US_STATS(fault, PAGEFAULT)
> 
> +struct fault_retry_state {
> +       int migrate_try_count;
> +       unsigned long timeslice_ms;
> +};
> +
>  static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>                                      struct xe_pagefault *pf, struct xe_gt *gt,
> +                                    struct fault_retry_state *rs,
>                                      u64 fault_addr, bool need_vram)
>  {
>         int devmem_possible = IS_DGFX(vm->xe) &&
> @@ -1278,8 +1284,7 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>                 .devmem_possible = devmem_possible,
>                 .check_pages_threshold = devmem_possible ? SZ_64K : 0,
>                 .devmem_only = need_vram && devmem_possible,
> -               .timeslice_ms = need_vram && devmem_possible ?
> -                       vm->xe->atomic_svm_timeslice_ms : 0,
> +               .timeslice_ms = rs->timeslice_ms,
>         };
>         struct xe_validation_ctx vctx;
>         struct drm_exec exec;
> @@ -1288,7 +1293,7 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>         struct dma_fence *fence;
>         struct drm_pagemap *dpagemap;
>         struct xe_tile *tile = gt_to_tile(gt);
> -       int migrate_try_count = ctx.devmem_only ? 3 : 1;
> +       int migrate_try_count = rs->migrate_try_count;
>         ktime_t start = xe_gt_stats_ktime_get(), bind_start, get_pages_start;
>         int err = 0;
> 
> @@ -1297,13 +1302,6 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
> 
>         xe_gt_stats_incr(gt, XE_GT_STATS_ID_SVM_PAGEFAULT_COUNT, 1);
> 
> -retry:
> -       /* Release old range */
> -       if (range) {
> -               mutex_unlock(&range->lock);
> -               drm_gpusvm_range_put(&range->base);
> -       }
> -
>         /* Always process UNMAPs first so view SVM ranges is current */
>         err = xe_svm_garbage_collector(vm);
>         if (err) {
> @@ -1442,9 +1440,16 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>         drm_gpusvm_range_put(&range->base);
>         return 0;
> 
> +retry:
> +       rs->timeslice_ms = ctx.timeslice_ms;
> +       rs->migrate_try_count = migrate_try_count;
> +       mutex_unlock(&range->lock);
> +       drm_gpusvm_range_put(&range->base);
> +
> +       return -EAGAIN;
> +
>  err_out:
>         if (err == -EAGAIN) {
> -               xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_NONE);
>                 ctx.timeslice_ms <<= 1; /* Double timeslice if we have to retry */
>                 range_debug(range, "PAGE FAULT - RETRY BIND");
>                 goto retry;
> @@ -1474,7 +1479,11 @@ int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>                             struct xe_pagefault *pf, struct xe_gt *gt,
>                             u64 fault_addr, bool atomic)
>  {
> +       int devmem_possible = IS_DGFX(vm->xe) &&
> +               IS_ENABLED(CONFIG_DRM_XE_PAGEMAP);
>         int need_vram, ret;
> +       struct fault_retry_state rs = {};
> +
>  retry:
>         need_vram = xe_vma_need_vram_for_atomic(vm->xe, vma, atomic);
>         if (need_vram < 0) {
> @@ -1482,7 +1491,13 @@ int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>                 return need_vram;
>         }
> 
> -       ret =  __xe_svm_handle_pagefault(vm, vma, pf, gt, fault_addr,
> +       if (rs.migrate_try_count == 0) {
> +               rs.migrate_try_count = need_vram && devmem_possible;
> +               rs.timeslice_ms = need_vram && devmem_possible ?
> +                       vm->xe->atomic_svm_timeslice_ms : 0;
> +       }
> +
> +       ret =  __xe_svm_handle_pagefault(vm, vma, pf, gt, &rs, fault_addr,
>                                          need_vram ? true : false);
>         if (ret == -EAGAIN) {
>                 /*
> 
> 
> > @@ -342,20 +342,6 @@ static int __xe_svm_garbage_collector(struct xe_vm *vm,
> >  	return 0;
> >  }
> >  
> > -static void xe_vma_set_default_attributes(struct xe_vma *vma)
> > -{
> > -	struct xe_vma_mem_attr default_attr = {
> > -		.preferred_loc.devmem_fd = DRM_XE_PREFERRED_LOC_DEFAULT_DEVICE,
> > -		.preferred_loc.migration_policy = DRM_XE_MIGRATE_ALL_PAGES,
> > -		.default_pat_index = vma->attr.default_pat_index,
> > -		.pat_index = vma->attr.default_pat_index,
> > -		.atomic_access = DRM_XE_ATOMIC_UNDEFINED,
> > -		.purgeable_state = XE_MADV_PURGEABLE_WILLNEED,
> > -	};
> > -
> > -	xe_vma_mem_attr_copy(&vma->attr, &default_attr);
> > -}
> > -
> >  static int xe_svm_range_set_default_attr(struct xe_vm *vm, u64 start, u64 end)
> >  {
> >  	struct xe_vma *vma;
> > @@ -379,8 +365,6 @@ static int xe_svm_range_set_default_attr(struct xe_vm *vm, u64 start, u64 end)
> >  	if (has_default_attr) {
> >  		start = xe_vma_start(vma);
> >  		end = xe_vma_end(vma);
> > -	} else if (xe_vma_start(vma) == start && xe_vma_end(vma) == end) {
> > -		xe_vma_set_default_attributes(vma);
> >  	}
> >  
> >  	xe_vm_find_cpu_addr_mirror_vma_range(vm, &start, &end);
> > @@ -390,6 +374,7 @@ static int xe_svm_range_set_default_attr(struct xe_vm *vm, u64 start, u64 end)
> >  
> >  	vm_dbg(&vm->xe->drm, "New VMA start=0x%016llx, vma_end=0x%016llx",  start, end);
> >  
> > +	/* Replace the VMA so existing readers keep their original attributes. */
> >  	err = xe_vm_alloc_cpu_addr_mirror_vma(vm, start, end - start);
> >  	if (err) {
> >  		drm_warn(&vm->xe->drm, "New VMA MAP failed: %pe\n", ERR_PTR(err));
> > @@ -1302,19 +1287,27 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
> >  	if (range) {
> >  		mutex_unlock(&range->lock);
> >  		drm_gpusvm_range_put(&range->base);
> > -	}
> > +		range = NULL;
> >  
> > -	/* Always process UNMAPs first so view SVM ranges is current */
> > -	err = xe_svm_garbage_collector(vm);
> > -	if (err) {
> > -		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GARBAGE_COLLECTOR);
> > -		return err;
> > +		/* Retry: process UNMAPs queued since the previous attempt. */
> > +		err = xe_svm_garbage_collector(vm);
> > +		if (err && err != -EAGAIN) {
> > +			xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GARBAGE_COLLECTOR);
> > +			return err;
> > +		}
> > +		err = 0;
> >  	}
> >  
> > -	dpagemap = ctx.devmem_only ? xe_tile_local_pagemap(tile) :
> > -		xe_vma_resolve_pagemap(vma, tile);
> > -	ctx.device_private_page_owner = xe_svm_private_page_owner(vm, !dpagemap);
> > -	range = xe_svm_range_find_or_insert(vm, fault_addr, vma, &ctx);
> > +	/* Check that GC has not replaced this VMA before acquiring a range. */
> > +	scoped_guard(mutex, &vm->svm.garbage_collector.lock) {
> > +		if (xe_vm_find_vma_by_addr(vm, fault_addr) != vma)
> > +			return -EAGAIN;
> > +
> > +		dpagemap = ctx.devmem_only ? xe_tile_local_pagemap(tile) :
> > +			xe_vma_resolve_pagemap(vma, tile);
> > +		ctx.device_private_page_owner = xe_svm_private_page_owner(vm, !dpagemap);
> > +		range = xe_svm_range_find_or_insert(vm, fault_addr, vma, &ctx);
> > +	}
> >  
> >  	if (IS_ERR(range)) {
> >  		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND);
> > @@ -1459,42 +1452,61 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
> >  /**
> >   * xe_svm_handle_pagefault() - SVM handle page fault
> >   * @vm: The VM.
> > - * @vma: The CPU address mirror VMA.
> > + * @vmap: Referenced CPU address mirror VMA, replaced on retry.
> >   * @pf: Pagefault structure
> >   * @gt: The gt upon the fault occurred.
> >   * @fault_addr: The GPU fault address.
> >   * @atomic: The fault atomic access bit.
> >   *
> >   * Create GPU bindings for a SVM page fault. Optionally migrate to device
> > - * memory.
> > + * memory. Caller holds vm->lock for read and owns the reference in *@vmap,
> > + * which it must drop with xe_vma_put() on return, including on error.
> >   *
> >   * Return: 0 on success, negative error code on error.
> >   */
> > -int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
> > +int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma **vmap,
> >  			    struct xe_pagefault *pf, struct xe_gt *gt,
> >  			    u64 fault_addr, bool atomic)
> >  {
> > +	struct xe_vma *vma;
> > +	bool lookup_vma = false;
> >  	int need_vram, ret;
> > +
> >  retry:
> > +	ret = xe_svm_garbage_collector(vm);
> > +	if (ret && ret != -EAGAIN) {
> > +		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GARBAGE_COLLECTOR);
> > +		return ret;
> > +	}
> > +
> > +	/* The inner handler revalidates the VMA before acquiring backing. */
> > +	if (lookup_vma || ret == -EAGAIN) {
> > +		vma = xe_vm_get_vma_by_addr(vm, fault_addr);
> > +		xe_vma_put(*vmap);
> > +		*vmap = vma;
> > +	}
> > +	vma = *vmap;
> > +	if (!vma) {
> > +		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_VMA_NOT_FOUND);
> > +		return -EINVAL;
> > +	}
> > +
> > +	if (xe_vma_read_only(vma) &&
> > +	    pf->consumer.access_type != XE_PAGEFAULT_ACCESS_TYPE_READ) {

Also in my suggestion the reason why xe_vma_read_only doesn't have to be
checked again is xe_vma_read_only is immutable while vm->lock is held in
read mode (e.g., only a VM bind or madvise call could change this which
takes vm->lock in write), compare this munmap, memremp which can happen
at anytime, without vm->lock, which is what we guarding against here.

Matt

> > +		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_READ_ONLY_VIOLATION);
> > +		return -EPERM;
> > +	}
> > +
> >  	need_vram = xe_vma_need_vram_for_atomic(vm->xe, vma, atomic);
> >  	if (need_vram < 0) {
> >  		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_NEEDS_VRAM_CHECK);
> >  		return need_vram;
> >  	}
> >  
> > -	ret =  __xe_svm_handle_pagefault(vm, vma, pf, gt, fault_addr,
> > -					 need_vram ? true : false);
> > +	ret = __xe_svm_handle_pagefault(vm, vma, pf, gt, fault_addr, !!need_vram);
> >  	if (ret == -EAGAIN) {
> > -		/*
> > -		 * Retry once on -EAGAIN to re-lookup the VMA, as the original VMA
> > -		 * may have been split by xe_svm_range_set_default_attr.
> > -		 */
> > -		vma = xe_vm_find_vma_by_addr(vm, fault_addr);
> > -		if (!vma) {
> > -			xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_VMA_NOT_FOUND);
> > -			return -EINVAL;
> > -		}
> > -
> > +		/* Look up the replacement VMA and retry with its attributes. */
> > +		lookup_vma = true;
> >  		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_NONE);
> >  		goto retry;
> >  	}
> > diff --git a/drivers/gpu/drm/xe/xe_svm.h b/drivers/gpu/drm/xe/xe_svm.h
> > index ffc1cc808102..07b9e44309b9 100644
> > --- a/drivers/gpu/drm/xe/xe_svm.h
> > +++ b/drivers/gpu/drm/xe/xe_svm.h
> > @@ -109,7 +109,7 @@ void xe_svm_fini(struct xe_vm *vm);
> >  
> >  void xe_svm_close(struct xe_vm *vm);
> >  
> > -int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
> > +int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma **vmap,
> >  			    struct xe_pagefault *pf, struct xe_gt *gt,
> >  			    u64 fault_addr, bool atomic);
> >  
> > @@ -317,7 +317,7 @@ void xe_svm_close(struct xe_vm *vm)
> >  }
> >  
> >  static inline
> > -int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
> > +int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma **vmap,
> >  			    struct xe_pagefault *pf, struct xe_gt *gt,
> >  			    u64 fault_addr, bool atomic)
> >  {
> > diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> > index 132c46142f58..9b4f05e4f162 100644
> > --- a/drivers/gpu/drm/xe/xe_vm.c
> > +++ b/drivers/gpu/drm/xe/xe_vm.c
> > @@ -794,10 +794,18 @@ static void xe_vma_svm_prefetch_op_fini(struct xe_vma_op *op)
> >  {
> >  	struct xe_vma *vma;
> >  
> > +	if (op->base.op != DRM_GPUVA_OP_PREFETCH)
> > +		return;
> > +
> >  	vma = gpuva_to_vma(op->base.prefetch.va);
> >  
> > -	if (op->base.op == DRM_GPUVA_OP_PREFETCH && xe_vma_is_cpu_addr_mirror(vma))
> > +	if (xe_vma_is_cpu_addr_mirror(vma))
> >  		xe_vma_svm_prefetch_ranges_fini(op);
> > +
> > +	if (op->flags & XE_VMA_OP_PREFETCH_VMA_REF) {
> > +		op->flags &= ~XE_VMA_OP_PREFETCH_VMA_REF;
> > +		xe_vma_put(vma);
> > +	}
> >  }
> >  
> >  static void xe_vma_svm_prefetch_ops_fini(struct xe_vma_ops *vops)
> > @@ -2424,6 +2432,53 @@ struct xe_vma *xe_vm_find_vma_by_addr(struct xe_vm *vm, u64 page_addr)
> >  	return xe_vm_find_overlapping_vma(vm, page_addr, SZ_4K);
> >  }
> >  
> > +/**
> > + * xe_vm_get_vma_by_addr() - Find and reference a VMA by its address
> > + * @vm: the xe_vm, vm->lock held
> > + * @page_addr: address to look up
> > + *
> > + * Reference non-mirror VMAs under snap_mutex without waiting for GC.
> > + * For mirror VMAs or a lookup miss, repeat lookup under the GC mutex so an
> > + * intermediate split/merge state cannot be returned to fault service.
> > + *
> > + * Return: Referenced VMA or NULL. Release with xe_vma_put().
> > + */
> > +struct xe_vma *xe_vm_get_vma_by_addr(struct xe_vm *vm, u64 page_addr)
> > +{
> > +	struct drm_gpuva *gpuva;
> > +	struct xe_vma *vma;
> > +
> > +	lockdep_assert_held(&vm->lock);
> > +
> > +	if (xe_vm_is_closed_or_banned(vm))
> > +		return NULL;
> > +
> > +	xe_assert(vm->xe, page_addr + SZ_4K <= vm->size);
> > +
> > +	mutex_lock(&vm->snap_mutex);
> > +	gpuva = drm_gpuva_find_first(&vm->gpuvm, page_addr, SZ_4K);
> > +	vma = gpuva ? gpuva_to_vma(gpuva) : NULL;
> > +	if (vma && !xe_vma_is_cpu_addr_mirror(vma)) {
> > +		xe_vma_get(vma);
> > +		mutex_unlock(&vm->snap_mutex);
> > +		return vma;
> > +	}
> > +	mutex_unlock(&vm->snap_mutex);
> > +
> > +	/* GC takes snap_mutex: drop it before taking the GC mutex. */
> > +	if (IS_ENABLED(CONFIG_DRM_XE_GPUSVM))
> > +		mutex_lock(&vm->svm.garbage_collector.lock);
> > +
> > +	vma = xe_vm_find_vma_by_addr(vm, page_addr);
> > +	if (vma)
> > +		xe_vma_get(vma);
> > +
> > +	if (IS_ENABLED(CONFIG_DRM_XE_GPUSVM))
> > +		mutex_unlock(&vm->svm.garbage_collector.lock);
> > +
> > +	return vma;
> > +}
> > +
> >  static const u32 region_to_mem_type[] = {
> >  	XE_PL_TT,
> >  	XE_PL_VRAM0,
> > @@ -3104,11 +3159,17 @@ static int vm_bind_ioctl_ops_parse(struct xe_vm *vm, struct drm_gpuva_ops *ops,
> >  					return err;
> >  			}
> >  
> > -			if (xe_vma_is_cpu_addr_mirror(vma))
> > +			if (xe_vma_is_cpu_addr_mirror(vma)) {
> > +				/* GC may replace the VMA once vm->lock is downgraded. */
> > +				xe_vma_get(vma);
> > +				op->flags |= XE_VMA_OP_PREFETCH_VMA_REF;
> > +				/* Run SVM cleanup even when no ranges were queued. */
> > +				vops->flags |= XE_VMA_OPS_FLAG_HAS_SVM_PREFETCH;
> >  				xe_vma_ops_incr_pt_update_ops(vops, op->tile_mask,
> >  							      op->prefetch_range.ranges_count);
> > -			else
> > +			} else {
> >  				xe_vma_ops_incr_pt_update_ops(vops, op->tile_mask, 1);
> > +			}
> >  
> >  			break;
> >  		default:
> > @@ -3361,7 +3422,7 @@ static int prefetch_ranges(struct xe_vm *vm, struct xe_vma_ops *vops,
> >  	int err = 0, idx = 0;
> >  	bool skip_threads;
> >  
> > -	if (!xe_vma_is_cpu_addr_mirror(vma))
> > +	if (!xe_vma_is_cpu_addr_mirror(vma) || !op->prefetch_range.ranges_count)
> >  		return 0;
> >  
> >  	ctx.read_only = xe_vma_read_only(vma);
> > @@ -5011,7 +5072,12 @@ static int xe_vm_alloc_vma(struct xe_vm *vm,
> >  		if (!is_madvise) {
> >  			if (__op->op == DRM_GPUVA_OP_UNMAP) {
> >  				vma = gpuva_to_vma(op->base.unmap.va);
> > -				XE_WARN_ON(!xe_vma_has_default_mem_attrs(vma));
> > +				/*
> > +				 * AUTORESET GC replaces the VMA without clearing
> > +				 * attributes still used by referenced fault readers.
> > +				 */
> > +				XE_WARN_ON(!xe_vma_has_default_mem_attrs(vma) &&
> > +					   !(vma->gpuva.flags & XE_VMA_MADV_AUTORESET));
> >  				default_pat = vma->attr.default_pat_index;
> >  				vma_flags = vma->gpuva.flags;
> >  			}
> > diff --git a/drivers/gpu/drm/xe/xe_vm.h b/drivers/gpu/drm/xe/xe_vm.h
> > index 74140ef6cf21..1700c4a72fb8 100644
> > --- a/drivers/gpu/drm/xe/xe_vm.h
> > +++ b/drivers/gpu/drm/xe/xe_vm.h
> > @@ -186,6 +186,8 @@ static inline bool xe_vma_is_userptr(struct xe_vma *vma)
> >  
> >  struct xe_vma *xe_vm_find_vma_by_addr(struct xe_vm *vm, u64 page_addr);
> >  
> > +struct xe_vma *xe_vm_get_vma_by_addr(struct xe_vm *vm, u64 page_addr);
> > +
> >  /**
> >   * xe_vma_get() - Acquire a VMA reference
> >   * @vma: VMA whose lifetime is already protected
> > diff --git a/drivers/gpu/drm/xe/xe_vm_types.h b/drivers/gpu/drm/xe/xe_vm_types.h
> > index 4df49b803d9e..cd7eddca3838 100644
> > --- a/drivers/gpu/drm/xe/xe_vm_types.h
> > +++ b/drivers/gpu/drm/xe/xe_vm_types.h
> > @@ -183,7 +183,8 @@ struct xe_vma {
> >  
> >  	/**
> >  	 * @attr: The attributes of vma which determines the migration policy
> > -	 * and encoding of the PTEs for this vma.
> > +	 * and encoding of the PTEs for this vma. GC replaces CPU address
> > +	 * mirror VMAs rather than modifying attributes in place.
> >  	 */
> >  	struct xe_vma_mem_attr attr;
> >  };
> > @@ -240,8 +241,10 @@ struct xe_vm {
> >  		struct {
> >  			/**
> >  			 * @svm.garbage_collector.lock: Ensures only one thread
> > -			 * runs the garbage collector at a time. Locking order:
> > -			 * inside vm->lock, outside range->lock and dma-resv.
> > +			 * runs the garbage collector at a time. Also serializes
> > +			 * fault VMA lookup and range insertion against GC.
> > +			 * Locking order: inside vm->lock, outside range->lock,
> > +			 * range_lock, mmap_lock and dma-resv.
> >  			 */
> >  			struct mutex lock;
> >  			/**
> > @@ -526,6 +529,8 @@ enum xe_vma_op_flags {
> >  	XE_VMA_OP_PREV_COMMITTED	= BIT(1),
> >  	/** @XE_VMA_OP_NEXT_COMMITTED: Next VMA operation committed */
> >  	XE_VMA_OP_NEXT_COMMITTED	= BIT(2),
> > +	/** @XE_VMA_OP_PREFETCH_VMA_REF: SVM prefetch holds a VMA reference */
> > +	XE_VMA_OP_PREFETCH_VMA_REF	= BIT(3),
> >  };
> >  
> >  /** enum xe_vma_subop - VMA sub-operation */
> > -- 
> > 2.43.0
> > 
