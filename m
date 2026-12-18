Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB285606A329
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 00:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=igVi8Vug
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45F3710E6BA;
	Fri, 18 Dec 2026 00:34:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C9E8110F141;
 Fri, 18 Dec 2026 00:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797554088; x=1829090088;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=W9DSLjsD0JtIV+bgtjgpVoCWJM88SfBxOJgSD8HjvQI=;
 b=igVi8Vug02N+7TY2h88kpq3V9Hp7VDyZ7N5IvYugtN0tSku9CgeRAmTP
 7KYLFFQZeXnimDoSqxIWC6qX0TzDlD6cMGGa3ehJi1Hgo5DXJ1M5Cu33m
 90tDV8rSo3lNWyGdys2uab1hJ1WR3C9RkSDYUOZOVFdCW6ryIon75pWFh
 eVEfKR5dbDxj1ByQ2Nq+llHWA3gU3vwGWkF9dOfkx3wSfq7dIu3hG2Taj
 l45J333yqpuc5pxRzxpZmgkP7BGJ8i8da731w0X6vJmS4xfSIxvdod7Hf
 /o7BYGjzWgvmqAGWkILKLIquqeMDVRkwgX2PIYXw3NuDdfBxRWJoVkwMn w==;
X-CSE-ConnectionGUID: swLlbkhJSMCswEng3KQC9g==
X-CSE-MsgGUID: DKpXyNJoTGetvIok9SarPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6636344"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6636344"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 16:34:48 -0800
X-CSE-ConnectionGUID: KYb/gGEIQ8ajBcIlc79FlA==
X-CSE-MsgGUID: 1bqiJptOTme6tMQ4blovDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17737952"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 16:34:47 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 16:34:46 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 16:34:46 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.64) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 16:34:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yCt1Q+ToWb32KBJNBvaXwt8OsCD1VJx6Qd+MF+pG7QwFf+SZPuCDhAoT0jm42t+GEtIJGWo/xnymUBGx2SjKddkGy9PngIBfNdSdlfH7NriDRQVqmUCVHrIU5cqmV6yVCqDy+RpGQSmd31AQgySTwa17zWgmhBpxDfkv0cZztswv3QVR2TpKxrkRd/RYmMNCme6xcTDyJz9x743O8QNQuci9xpgA1jYe7phAJiki/oOtJ0fO0KI8jb6N5XX8P8TU/8fv7b32InKVeH8mHXA9oVeMthHs8Phnp42c80396P5O/jVTVpmYbuxc2zox76IbQbHDtjkcE3Hb/Qg+QB7HtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W9DSLjsD0JtIV+bgtjgpVoCWJM88SfBxOJgSD8HjvQI=;
 b=ynU6twkBEwljvGMPxHPhbnWrwNQ1m6EBcK/uGLjKmmEaX+srep+GnFLRHaOLSFaiTsAlf/N160J34xiho9TR6mylCLYdIBN92RxinIHpGqFaJSm/mDARGSz/fRbQL98WANYVxzdS0Kic5Knnw6ntKWsTAUgW0dbqfS14TEfC+r+VFsRAWnAkSGG/54UDz7h9XGZSrsFin4RR/FoYSGPZhOVueGYcvja0TQjjIhmi1MG5IWLxh2cwzPPQ0bvdSj7VMCvBNejOLH5AgaKdJ9+YtfsXVoJx+gazTqWplnNs6iHljTqlLnJDujwiUqfUarI30LgcfIVHr3Ok6xUpKMColQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by DS6PR11MB787091.namprd11.prod.outlook.com (2603:10b6:8:4c5::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Fri, 18 Dec
 2026 00:34:37 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 00:34:36 +0000
Date: Thu, 17 Dec 2026 16:34:34 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Baoli Zhang <baoli.zhang@linux.intel.com>
CC: <intel-xe@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <thomas.hellstrom@linux.intel.com>, <rodrigo.vivi@intel.com>,
 <himal.prasad.ghimiray@intel.com>, <arvind.yadav@intel.com>,
 <matthew.auld@intel.com>, <airlied@gmail.com>, <simona@ffwll.ch>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH] drm/xe: Fix NULL sg table dereference when binding a
 DONTNEED VMA
Message-ID: <ayR/mkc7vzeVtx61@gsse-cloud1.jf.intel.com>
References: <20261217013224.2207406-1-baoli.zhang@linux.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217013224.2207406-1-baoli.zhang@linux.intel.com>
X-ClientProxiedBy: BY1P220CA0008.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59d::16) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|DS6PR11MB787091:EE_
X-MS-Office365-Filtering-Correlation-Id: 5834b334-92eb-4e00-d5f0-08df5c9eb1c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|56012099006|11063799006|5023799004|6133799003|18002099003|22082099003|260925022911599003|260925021911599003|260925021311599003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261022075727099003|261021135927099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: +75Fu+gfc1jkOp0Z5DgH604v7XgXCHWPDExxePgzCPKGPlqZVGq+aUcFhFQ1llZEC0FZHeidNEbQhNCQ4tiQfULc6Tt3yYsm/YIyJVcystZHOSENOK3ZXBDs0f78BXKtSayTEQ9ibr1XbrvnGp1GL1pc3zWwlLOuDJEEWC4pI+8QCmggB4z5rXl13UtNWzy26bxMH2AHXkjuQoE4VSheECRXlbsQ2SfR7hBjxU+zHy4UeH9R9OtRU16PzIZFeTTB0iZoxBth5jrBxf8K69dVjDobsj+AdGjWLoepN/gfsQZdFnfJuANUWMF0qcVvH0eDgayTZ7fSpbX6F8EKLyNRRdfq1cOh+7/b7pOC4fIpCuYx5O/bY7SjENXUJxJ1PmdzA4EN5FQViwCRqcH9Ctw0VcvnJbUbVcXI2xXIpjaIacT6XAWAC4vurB8e8zbCgU/J8Ai8/nU8iJQB3mdhDV1nPrfHS1bW9Xsbt5nXqgpqytvaq+Ms4v4Jtz6ccVQRztpbkHa6DGUEjzmF9EfvLesMr8XtTtle9ynUxDOJnOwxCu1jf18jFPw9Yi0PexiXOvQXHn52IU60q/ipD8GhTIefOxHeSGN1hna2O7xEi5rxaVa+b3gXVj+v47lkP76ygtOIGLKUuJ9BSOk/vygJIrAGF/BiFhMWhBw9V22cBueN0AM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(56012099006)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261022075727099003)(261021135927099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NjCuGJf8jdSS144HKXVw3F3+3rfrSCzrdSXOnswudqAB1epWWOm23Xekjb8c?=
 =?us-ascii?Q?wlBVUrxnQ1bmv+MACCDyvfO/+X6H6eKEIG6U4Lum5oJlpjqf/wZucbeP+PWa?=
 =?us-ascii?Q?myAmHlTHNGMsbHnK4j8EQPj1fpamNYaRZQWt/ivC7OO9WGKlvtEsarWQtXee?=
 =?us-ascii?Q?8geAwxAIhacsFkbJmkzTsgPSfRPtQVykIzMsYu8+jnVnXAJWg1/vPx0onQ61?=
 =?us-ascii?Q?krhbtga2Bp5IxpIjTloZe5+lOgHqRA8bWGYGBdoxnAEv1+EQui22QJ9N49wS?=
 =?us-ascii?Q?ZK52qptiboFO57YJyhVwzJ96MGjaNhuBxrK4f+FPnz//c1CkelxQmie7QEg/?=
 =?us-ascii?Q?fsRL9PVThwF2VkchhEeZxHzgR/zcnuTLdTE+S/3ghaVi7hoSQE8xTtX+fpJX?=
 =?us-ascii?Q?7DCfq6eccN8wKk98pv0VEPXe/z+/xkLZKtvMyLl+ZCLWF60NzQabGEemlx/j?=
 =?us-ascii?Q?9vdQpNzrs6j4pNXm4B3UtfqVPpYTajAunP48FSVZ9ZkLVKmSes3i2Rljv2a9?=
 =?us-ascii?Q?VkWbHDRBqKXym6hh8Z0IB5SUv9egjiw04EkFWsUQENBejLrn3BxSibk3DVwM?=
 =?us-ascii?Q?EmtsLh6dN38Bdh4a9A0STKf20vPgcey76NjJoY8m2J5UB13LOsTqZ5NwZWQI?=
 =?us-ascii?Q?m3bQnxZxdke45hS9TuTcDeEVyGVE/nKBj2MlEk+/FXqswcGed3mb36g6TiKq?=
 =?us-ascii?Q?t9bG7Oi4O7CD6OIecIP25rzqitZhGJqrtUDLO7gVLbm69yiaWHZKL36LNVVP?=
 =?us-ascii?Q?ZbFlX3uNAEwThbswsyPhc40pPDdZMTIzGMt7ljAPwgNuRxzitB3KVI8Rwi9S?=
 =?us-ascii?Q?LbPeRJKdKjCaUPngCXnpd97aOwgxQynScEYFHFKilgLOymfx93QA/nnfMY4W?=
 =?us-ascii?Q?t2NWA+Es0J3L7vW1NCGfF3gv9e5zfkK5lIKTX4frMjzmbH0iV1YcE55oQSvm?=
 =?us-ascii?Q?yGGDGGqLwKDXYNwpbL+y1KzVBhNebeu+O7TS/7TgI4GvFkMFtxzP83phXOe2?=
 =?us-ascii?Q?5kxNzyhVHWOK1XAHEg7gFFCH/MVElWESSxa3ucKaGftoILOL8iR2+aYw7Qli?=
 =?us-ascii?Q?bUYiQmu46e2PENtg7O1oXKf5Qxh0ZrIodlpTY5TPHFPNtnyw2IxXRLObt5jz?=
 =?us-ascii?Q?JrL6z7ea9Att7IADxR0ToLdjplTXo4FF1+tZE1IOJ1+0sqobTp2RsMu96+8H?=
 =?us-ascii?Q?H/TWFWfUPr5ZwCVl7UADdCb89v8FHk3noZhbCPRPLxcqraDD89PtTQltMr5q?=
 =?us-ascii?Q?12kkAutZ49bck9MHRKC8eDdbjFp99JnabDjwpOjzRxEhH0AonFQhRjV4E6Ue?=
 =?us-ascii?Q?wP69hQv84Yd6ypCwilgCudyPfddoEaeQBMlg8fL+WNvYDQK3mHVOWaEb+zGf?=
 =?us-ascii?Q?Q2XNzyRBssv0VFlkoxBknnlv+/W7uAAiTJ3GDSV00ZKYRIUKw0juxpIJX+Da?=
 =?us-ascii?Q?7gZ/lPMfVEJ7A+iBjEjCi09PqeUpZVJcr7VWJhqbrPQY7IaCEzkBWRONeI/2?=
 =?us-ascii?Q?XhkqiyUNNFYWt1FchvM/Ci0dAE1jvcjvPbXNCpsJ3sl2eOkif7U1aPJB4dyo?=
 =?us-ascii?Q?8cwTSwWNFMIzgxI/Sn0o7Z8l5w9j6UAdmY8277Mnj4ewAJZOYa7b4yJmBLoA?=
 =?us-ascii?Q?vVVtXmw+dtDJUif58C5Hsl1RNLrclQnorIQ9L3WgKFZeANd1ylYu7CLJSoJ6?=
 =?us-ascii?Q?4DKBXBTf1T/jjnZQgxTGmLq4reqGooDDJK65VLfjtVYwOU8XG9DZDPZXVzmO?=
 =?us-ascii?Q?aWQmkmZnaYLvGxfBqKNjjEIvw/Z7rJY=3D?=
X-Exchange-RoutingPolicyChecked: TDY+/7fQLTXp9ZpdJ6nvhYcvcJUDEolzNirJT5UVGIexwUwmLuyKE097O3KHCp9n2MfVklWdXZRI1aeet2ld7KglOSS2v9FbEtGRa0RZ0xhznhemDdpBhxjEGkqUgOsa5EXM+Dyb9xAwONlEhK/LOzC8wBP+LQBermT5vDGY0fmGo566PEM//ETbe2ZxFkVZm5ucUS8fNhcc4rsnmrYwslgcQP4SEPPLI2MrPInBMGewGp8Nb0NasEzRcwttJtzNp55Ro7LWzxLkgonFZ5ods3+j+z5GNi1tUUZiOM9XyUrYeP6uRilqoxkZDQj6q0zeu1dWjQOLmTK6Zfoel7KRrQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5834b334-92eb-4e00-d5f0-08df5c9eb1c1
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 00:34:36.8720 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: umPY/uu273vyCnoCjjNeY/WmMFVDsmvDTPEG0qjGuWloQtxs40fLKHU26mju8UdUU/RfBnC5F+DvxdQy0twO/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB787091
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

On Thu, Dec 17, 2026 at 09:32:24AM +0800, Baoli Zhang wrote:
> Syzkaller hit a WARNING followed by a NULL pointer dereference in
> xe_pt_stage_bind() on a Nova Lake integrated GPU. It can be reproduced
> by binding a system memory BO, running the shrinker with
> "echo 2 > /proc/sys/vm/drop_caches", marking the BO's range DONTNEED
> with DRM_IOCTL_XE_MADVISE, and then unbinding part of that range:
> 
>   WARNING: drivers/gpu/drm/xe/xe_res_cursor.h:219 at xe_pt_stage_bind+0x1d31/0x20e0 [xe], CPU#1: xe275-repro/3494
>   ...
>   Oops: general protection fault, probably for non-canonical address 0xdffffc0000000000: 0000 [#1] SMP KASAN NOPTI
>   KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
>   RIP: 0010:xe_pt_stage_bind+0x1b0d/0x20e0 [xe]
>   Call Trace:
>    bind_op_prepare+0x345/0xae0 [xe]
>    op_prepare+0x941/0xab0 [xe]
>    xe_pt_update_ops_prepare+0x3ab/0x650 [xe]
>    ops_execute.part.0+0x2cf/0x1cc0 [xe]
>    ops_execute+0x2f0/0x470 [xe]
>    vm_bind_ioctl_ops_execute+0x39a/0x770 [xe]
>    xe_vm_bind_ioctl+0x1ebc/0x2460 [xe]
>

Can we get an IGT for this?
 
> The shrinker moves the idle BO from XE_PL_TT to XE_PL_SYSTEM and unmaps
> its sg table. The partial unbind is a remap, and the new prev and next
> VMAs inherit the DONTNEED attribute. Since commit 23fb2ea56cb4f
> ("drm/xe/madvise: Track purgeability with BO-local counters"),
> vma_lock_and_validate() doesn't validate the BO of a VMA that is not
> WILLNEED, so the BO stays in XE_PL_SYSTEM without an sg table.
> xe_pt_stage_bind() only skips the sg walk for a purged BO, and passes
> the NULL sg table to xe_res_first_sg().
> 
> vma_lock_and_validate() looks at the VMA's attribute, not at the BO's
> state, so this also happens when another VMA keeps the BO itself
> WILLNEED.
> 
> Fix this by clearing the PTEs in xe_pt_stage_bind() when a VMA that is
> not WILLNEED is bound to a BO in XE_PL_SYSTEM, as is already done for a
> purged BO on a non-scratch VM. The move to XE_PL_SYSTEM marked the BO
> evicted, so these VMAs are rebound to its pages once it is validated
> again. Scratch PTEs can't be used instead: pte_encode_vma() sets
> XE_PTE_NULL only for a purged BO.
> 
> Fixes: 23fb2ea56cb4f ("drm/xe/madvise: Track purgeability with BO-local counters")
> Cc: stable@vger.kernel.org # v7.2+
> Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
> ---
> Tested on a Nova Lake (NVL-H, 8086:d742) RVP with a v7.3.7 based KASAN
> kernel: without this patch, the reproducer below hits the WARNING and
> the oops above every time. A variant that also maps the BO at a second
> address and leaves that VMA WILLNEED, so that the BO itself stays
> WILLNEED, hits them too. With this patch, both pass three runs each, and
> so does the reproducer on a fault-mode VM.
> 
> Also with this patch: a test that marks the remnants WILLNEED again
> after the unbind and writes to them with MI_STORE_DWORD_IMM finds every
> value at the right offset in the BO, so the cleared range is rebound to
> the BO's pages on the next exec. 960 runs of the reproducers and that
> test in 4 parallel loops passed with nothing in dmesg. The IGT
> xe_madvise, xe_vm, xe_exec_store, xe_exec_basic, xe_exec_fault_mode,
> xe_exec_compute_mode, xe_exec_threads and xe_waitfence subtests (436 in
> all; xe_evict skips on this GPU) give the same results with and without
> this patch. Build tested on v7.4-rc7 with allmodconfig and W=1.
> 
> Reproducer, run as root (error handling trimmed):
> 
> 	int fd = open("/dev/dri/renderD128", O_RDWR);
> 	struct drm_xe_vm_create vc = {};
> 	ioctl(fd, DRM_IOCTL_XE_VM_CREATE, &vc);
> 
> 	struct drm_xe_gem_create gc = {
> 		.size = 0x10000,
> 		.placement = 1 << 0,		/* system memory */
> 		.cpu_caching = DRM_XE_GEM_CPU_CACHING_WC,
> 	};
> 	ioctl(fd, DRM_IOCTL_XE_GEM_CREATE, &gc);
> 
> 	struct drm_xe_vm_bind b = {
> 		.vm_id = vc.vm_id, .num_binds = 1,
> 		.bind = { .obj = gc.handle, .range = 0x10000,
> 			  .addr = 0x1a0000, .op = DRM_XE_VM_BIND_OP_MAP },
> 	};
> 	ioctl(fd, DRM_IOCTL_XE_VM_BIND, &b);
> 
> 	/* Shrink the idle BO: XE_PL_TT -> XE_PL_SYSTEM, sg table unmapped */
> 	sleep(1);
> 	int dc = open("/proc/sys/vm/drop_caches", O_WRONLY);
> 	write(dc, "2", 1);
> 
> 	__u32 retained = 0;
> 	struct drm_xe_madvise ma = {
> 		.vm_id = vc.vm_id, .start = 0x1a0000, .range = 0x10000,
> 		.type = DRM_XE_VMA_ATTR_PURGEABLE_STATE,
> 		.purge_state_val.val = DRM_XE_VMA_PURGEABLE_STATE_DONTNEED,
> 		.purge_state_val.retained_ptr = (uintptr_t)&retained,
> 	};
> 	ioctl(fd, DRM_IOCTL_XE_MADVISE, &ma);
> 
> 	/* Unbind the middle: the prev/next remnants get bound */
> 	b.bind = (struct drm_xe_vm_bind_op){ .range = 0x4000,
> 		.addr = 0x1a4000, .op = DRM_XE_VM_BIND_OP_UNMAP };
> 	ioctl(fd, DRM_IOCTL_XE_VM_BIND, &b);

Please convert this into an IGT.

> 
>  drivers/gpu/drm/xe/xe_pt.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
> index aeeac0f1ab83e..fc1b36f49f55c 100644
> --- a/drivers/gpu/drm/xe/xe_pt.c
> +++ b/drivers/gpu/drm/xe/xe_pt.c
> @@ -857,8 +857,21 @@ xe_pt_stage_bind(struct xe_tile *tile, struct xe_vma *vma,
>  
>  	xe_walk.target_leaf_level = xe_pt_target_leaf_level_from_bo(xe, vma);
>  	xe_walk.needs_64K = (vm->flags & XE_VM_FLAG_64K);

Shouldn't we just treat this like if the BO is purged, either way the BO
isn't validated...

e.g., rough patch (I'd make is_purged_or_dontneed a proper helper in
xe_bo.h though).

diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
index 42b3fb544861..a2b14b581075 100644
--- a/drivers/gpu/drm/xe/xe_pt.c
+++ b/drivers/gpu/drm/xe/xe_pt.c
@@ -445,6 +445,11 @@ xe_pt_insert_entry(struct xe_pt_stage_bind_walk *xe_walk, struct xe_pt *parent,
        return 0;
 }

+static bool is_purged_or_dontneed(struct xe_bo *bo)
+{
+       return bo && (xe_bo_is_purged(bo) || xe_bo_madv_is_dontneed(bo));
+}
+
 static bool xe_pt_hugepte_possible(u64 addr, u64 next, unsigned int level,
                                   struct xe_pt_stage_bind_walk *xe_walk)
 {
@@ -459,7 +464,7 @@ static bool xe_pt_hugepte_possible(u64 addr, u64 next, unsigned int level,
                return false;

        /* null VMA's and purged BO's do not have dma addresses */
-       if (xe_vma_is_null(xe_walk->vma) || (bo && xe_bo_is_purged(bo)))
+       if (xe_vma_is_null(xe_walk->vma) || is_purged_or_dontneed(bo))
                return true;

        /* if we are clearing page table, no dma addresses*/
@@ -494,7 +499,7 @@ xe_pt_scan_64K(u64 addr, u64 next, struct xe_pt_stage_bind_walk *xe_walk)
                return false;

        /* null VMA's and purged BO's do not have dma addresses */
-       if (xe_vma_is_null(xe_walk->vma) || (bo && xe_bo_is_purged(bo)))
+       if (xe_vma_is_null(xe_walk->vma) || is_purged_or_dontneed(bo))
                return true;

        xe_res_next(&curs, addr - xe_walk->va_curs_start);
@@ -594,7 +599,7 @@ xe_pt_stage_bind_entry(struct xe_ptw *parent, pgoff_t offset,
                struct xe_res_cursor *curs = xe_walk->curs;
                struct xe_bo *bo = xe_vma_bo(xe_walk->vma);
                bool is_null_or_purged = xe_vma_is_null(xe_walk->vma) ||
-                                        (bo && xe_bo_is_purged(bo));
+                                        is_purged_or_dontneed(bo);
                bool is_vram = is_null_or_purged ? false : xe_res_is_vram(curs);

                XE_WARN_ON(xe_walk->va_curs_start != addr);
@@ -818,7 +823,7 @@ xe_pt_stage_bind(struct xe_tile *tile, struct xe_vma *vma,
         * For non-scratch VMs, we force clear_pt=true so leaf PTEs become completely
         * zero instead of creating a PRESENT mapping to physical address 0.
         */
-       if (bo && xe_bo_is_purged(bo)) {
+       if (is_purged_or_dontneed(bo)) {
                is_purged = true;

                /*

Matt

> +
> +	/*
> +	 * Binding a VMA that isn't WILLNEED, such as a remap remnant of a
> +	 * DONTNEED VMA, doesn't validate the BO. If the shrinker or an
> +	 * eviction moved the BO to system memory, it has no pages to map:
> +	 * clear the PTEs.
> +	 */
> +	if (bo && !is_purged &&
> +	    vma->attr.purgeable_state != XE_MADV_PURGEABLE_WILLNEED &&
> +	    xe_bo_is_mem_type(bo, XE_PL_SYSTEM))
> +		clear_pt = true;
> +
>  	if (clear_pt) {
>  		xe_assert(xe, !range);
> +		xe_walk.clear_pt = true;
>  		curs.size = xe_vma_size(vma);
>  		goto walk_pt;
>  	}
> 
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> -- 
> 2.43.0
> 
