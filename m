Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43EE0606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dTF9Fo1f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF46F10F430;
	Mon, 30 Nov 2026 20:07:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB6F010F418;
 Mon, 30 Nov 2026 20:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796069255; x=1827605255;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=/ij3e0Khma5S4xZCeJ1Bqg0SQrcRTinntBbadTZ7ukE=;
 b=dTF9Fo1fgPNvPt8uYGHMd7VWdUlv9fvHTCmthLGwoQ3OZdLtWoYXzzh9
 FNId0bLu/qLS9g8+8V4a/oF/YRcbEDJt0XNj6MlslCNhEeSxAI7A4jeO4
 5QxV/I9dvWxI8MY+7/X6dSEcVnSnnHWR5JBGWuuMp8FirnZqncBkqnj5c
 n5hafEDWTtKf4j0U3Xu7WeXu/xTCWHUPLcc/abC7GhVM7YV4BL63S506U
 Ohe/jsaXWUWclGCScwxRqb1KvfgLOWrNTeLzHDpEgcr8BeovFYJDXq89z
 ajREsqf3Y9msmro9/dGLgvJzth7iHt9Lf+pzeOyppCjYwUs/JCoi+lnBC Q==;
X-CSE-ConnectionGUID: CcrJKQIITdWYD8lthd0LaA==
X-CSE-MsgGUID: Uwiy5MAiTW2Sx2+tlR/TJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4771291"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4771291"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 12:07:34 -0800
X-CSE-ConnectionGUID: 3bIUyEwHQniR+lp6q4wNIg==
X-CSE-MsgGUID: /pEIYj1ER7K1B56AiafSrw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13444159"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 12:07:35 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 12:07:33 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 12:07:33 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.11)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 12:07:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lMfJmGtxwJH/LuTJ/SDUqt0eTpVX7fTAFZ6BxRq+C/sJd1kWB9yuR7LwYBWGgVTmmSrCzCGJ3iKqqZjnlGVj0Ig7iw8qm/4//GoUrZss7m8l4Ryhbf+sWxYOVyRJkXKQY1xPXqg/GcQuT6zuIFkrVz6twoKRXlwbDFi1Zv7B03zE+9V4dr4pD+Su+atugJ/ZGvXhc4gEG32OHwsypshg1aXSTGRElSpG8uRUz3mEf4WjllPZ8a8nVvfmmZfvaWQEos2sKqSrL83C8+jajayHrbUiXxcqsoyrkGMz0eUig4U5v6P0I617/c9RZnr21oAyYdJGyLtXOdSU07+Y1TfZBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ihc2EcqQfUUlqJILKRhcWa+JsGXYz4DH8DVvhaDuUVY=;
 b=eoWVnvddDxwallz74Nyi7/6yoQhC58AbmuUtDwus7yaUGnO+DsWoxhTvV/P3xYZZCF5b3O4F6petC4rA6cXPywfXFMJq2cmX+k84WmZCjcbRJag9VdHiF42gySCZm+aDF2pQuN6WL8xbw2cTy8Jsp00Y5MNDMi0WljQ6hhZb4V6NiOEPRFG43qgoA7tS7jk/QfYECOwlaCJt/+SPhKECzg1qnYuq4ae+QuKUc0+8C78vos5fXgbh5/rdAejWmWKOeaSZsxiujzmtAoxfi8LFZRueCLPRDnEFGv7h2ofrHANc58iGWsl2PKfKGN9yZFck5oVMMcJI3KXebCAS0ZfCXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by DM3PPF818092190.namprd11.prod.outlook.com (2603:10b6:f:fc00::f34)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 20:07:29 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 20:07:29 +0000
Date: Mon, 30 Nov 2026 12:07:26 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
 Christian Koenig <christian.koenig@amd.com>, Huang Rui <ray.huang@amd.com>,
 Matthew Auld <matthew.auld@intel.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, <linux-kernel@vger.kernel.org>, Thomas
 =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v3 30/33] drm/xe: Add packed copy-step IOVA mapping for
 defrag
Message-ID: <aw3Xfg7ZHiXGvLKy@gsse-cloud1.jf.intel.com>
References: <20260711025619.2540575-1-matthew.brost@intel.com>
 <20260711025619.2540575-31-matthew.brost@intel.com>
 <ave-9FuepY6oCWzW@nvishwa1-desk>
 <awX60/7VXfIXRgUV@gsse-cloud1.jf.intel.com>
 <aw3VGlK1zlTMk00y@nvishwa1-desk>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aw3VGlK1zlTMk00y@nvishwa1-desk>
X-ClientProxiedBy: SJ0PR03CA0140.namprd03.prod.outlook.com
 (2603:10b6:a03:33c::25) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|DM3PPF818092190:EE_
X-MS-Office365-Filtering-Correlation-Id: 1bc1d326-0142-49e4-ffc3-08df4f1d8f6c
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|366016|23010399003|5023799004|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|3023799007|261026140227099003|10067099003|56012099006|261028144727099003|261026121527099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: PP1XoLxMj63CFpHNAU8xgR0isFo8WRZv/WroO3Gl31aJX2RiweYjZvZbVoO9gFSp/DKnsZTTwCxtvmK/5r+xdDtryQQFCmVU5NAA4nYirE13rqHo+70BUCIz/QdWmqYaODKUHmPElIRUDS7s60IxLU0pcYr4rQ8BOZ2mMvpk/SkN7kGdnJKJgP6OTfboUp2wPO9vfKczcQknG37U2iZK1VdBExC8JD9NwTYvPKpVxL2vOyr9tkR9rxoesffuAGdJRHdn6smMoy03DclmVkgs3MqKRpS4TlvLBXI4Tlhv3BTctDiF+HOkvmtVpuZ5sgLbEkJ5FWnk+eFxk4wduAdNly68vxEPKow+d1E9UTO/605EEab9IxqULIQRtIDBrm5jYW/5U57Vb74CUsAOGbPxiOXCnzylVZgajJ79FU40TRD3BULZ1+BtgwLrSmRtM9WgyfaaVeS71qTHXZvhxK4mnVFUd6eB8hbJ21wIxDlmyHcjfac4S6W1/jd0xEn6Aidhbs3O+4n+NiZr+nB/qwmRcNo6DguUGOMvz9cChmSKJNx2tZMaxhkOHVfSGdUcd89FzrtWMMosY/3AKOIF16OLNj08UGyKQ9rMA4l0wIt3u7i9Kzv0CJMgyfFOUyHJXrxnUopW4/EwumCyowvm26oL+URJ3rhJaI96cxjUnWA8np4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(261026140227099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?bu7kxfy9Mzq5LJvh1rOw4AM48kELPMbrTiY+OP9pQnAjFSPUboh+s2JDPl?=
 =?iso-8859-1?Q?OeYl7MbRlD0WXUDGBu5vstO+BmP+vuHrM3JwPLXr5o8P+Ax/svSzYb9Ji7?=
 =?iso-8859-1?Q?g7ITMMm17n87haKZo6n4SNCMWge6TrK7brwT5kUP4Yhbb11YxVmJH8bodm?=
 =?iso-8859-1?Q?EcDpKU7YDwSPrJhlxTOkQcuHMwWPnO3I7/uFOjW2h07NC53Fw+OlRdnnfH?=
 =?iso-8859-1?Q?LJ6rKy6qR94k9ycxMG1EeuJg8L74xvEZfkQEzvBQprYRiX/L1kAiOy1Q2a?=
 =?iso-8859-1?Q?HiwpH0KRGqUWzS/8ISJD8H3m14A6SkxRRs1KyHHSpz76DQe+rQ/gmfs9O4?=
 =?iso-8859-1?Q?WpGgGkePIjbKlHnqtAuHsx0+cF9Wvu88+TrBiHXk95TZ0VvdMqaL2nZaeJ?=
 =?iso-8859-1?Q?8X03/ncEGjCJPR1Pf+v+FsRRl1VbY2Wd+5bcpYHyWVsX59SIMMiLq5Kr9N?=
 =?iso-8859-1?Q?qQ+1NX1QTfwcFtGOdWvnPkQ1W3Voq28415kobYF8/L7AW/PVaHkG1U7AYw?=
 =?iso-8859-1?Q?/aTRRCZbGthFBF2AN+oGWNBp1xW0SxlNcMqTaNXypZwwYMH8O8gLZj9cG7?=
 =?iso-8859-1?Q?mV15WhsaXSwRACnr3MBBMq2GcM29G/NjP+MDulhcV6Ttfl9WtiitBNOu1G?=
 =?iso-8859-1?Q?IFXKG+76gfOJ/lA7GsxXZ2W/wFwM2xIBwZdaBfbm8fGFV5LeeghTn1TqhP?=
 =?iso-8859-1?Q?y4wmcVj1s7z31+DKx6g4KmvJqkcxaesd2CPYJT2ElCh1Lesbv1ddk4jIRn?=
 =?iso-8859-1?Q?XpE4KIMNq0v46Q8gX81AfPxtnuEvNGil9/WHpK8CRR1NGjTIoA/dU0SLfq?=
 =?iso-8859-1?Q?dLMekXQPBfBCxX4H0RKRnovvLd11Tmp5uE0rzsVQYJj5YZzLl+3TZLT6Sx?=
 =?iso-8859-1?Q?2OuI/xNGTzN8BCIVSEBqfx2qQ+3EHek9r+Rb2kitbLoGhkchkbiLgMTeDq?=
 =?iso-8859-1?Q?4idO2KwcNuQOWd0hNrYHx/XgNf7jg3yQ9UVAiOZBi1nu7wSyepWHBaJs9x?=
 =?iso-8859-1?Q?HKogThqGyMAyKRx0uKR/TzqQnLXx2O/Gk4j8ok7wGfIRvA6B7UguxMQtJt?=
 =?iso-8859-1?Q?gJqKi8L+1GJAlJu3zRs8HiJ2rCovmm0ZEDpGWHZ2lblp9bG8Pjlev411YZ?=
 =?iso-8859-1?Q?+89qUXQvhosBn76hDvU06MJ3/Y+XJt8YbREJglN0gLEoYcyd+/HbWz7J3u?=
 =?iso-8859-1?Q?J74DRYdX6S3exQmLCpscIkEge3JJa0YXrLdE9fgxLIBiKKoD7BY9N2ZEPe?=
 =?iso-8859-1?Q?WrETjO9D1i+t4LDFFw/I01x8WiaqDMkf2soDlJduJqXLFDMpRrFlppmdTA?=
 =?iso-8859-1?Q?mR0W2GCSvfpotiJLiZELpB/ms4O6bAivLziBgmToROAEc8QVcvIA3jHQCL?=
 =?iso-8859-1?Q?gBYqvgBQlsOvsOydKCYZGlmk0ZlHI9CbdCQXy6CopLCwnVb5l4YFUoYmxp?=
 =?iso-8859-1?Q?vc4z4H5LB4GhxMbQHrl7FJBIG8XYZpLPWJKIhn5j1b0ulOXYLeVOkCSuJJ?=
 =?iso-8859-1?Q?h6CjWLzeTP2z4vVzqHZfey5AUHIoggaNEUYWUoqST6Sah1JifxbLH+N9uE?=
 =?iso-8859-1?Q?ISV7dKY6JHVQ9ZvsWYX0Wcnwff6t2yH45D/vHfr36a7WOUS4K2jromGpjU?=
 =?iso-8859-1?Q?15Crcw2QVnLkiNnpMDoUiHw0LrHsql6Sa9+V9nmIQeN373p9iFkEdxVLms?=
 =?iso-8859-1?Q?lc+zYQbY9ioQXNJfIyi13R8npZgV0OK0tIFfBP+pG3I9Ohj+WS7HMPNs7c?=
 =?iso-8859-1?Q?E0qdn2CPf4QxA4Fmjc+ZyQadcmG4wmvmfObdut+UAUQpR2ntPd9Glv5Dxj?=
 =?iso-8859-1?Q?tFaCxvjI6mhmeiLWLglGnAquw+9Y1ac=3D?=
X-Exchange-RoutingPolicyChecked: SQdKsRR+288Zo0EYDHWgWn5f5cEj2nGuFCgWiaNw4FFtvnGgclF384UdDIZHhR0EZdEwGpGbymllwFEvU6QxS9aFQFyFfT+YAP4n7wM9VP4DQ6elLvlVgt3AuNbsl/HAcTaRh8usdytdTzxBTT+G2dvcLaZPFdmyA/Wv3nWU8iOYpOU3NkogjaoFkAkVVoz4XORie8qEkrpIiUyZYrThZS9MN5pOoVfHq0+0S8X/uVbSrRH7+T89/SC/pzEJrbtFZu0DvGJq/VEZH+PrO75VG458tgTN2ry2Xz6KW7OLiOF4lXoYXvkWFdSIc3BnqISXSLW8nqkrJBlAPSLLGI3NoQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1bc1d326-0142-49e4-ffc3-08df4f1d8f6c
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:07:29.1012 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KpjzkFsml529yahPdabJFtq3/RU7dfgthQpFyH4yKFk7NeyfomyJdjqYj1iheNtX92K1ip4IKfdSk8OX2mrHSQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF818092190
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

On Mon, Nov 30, 2026 at 11:57:14AM -0800, Niranjana Vishwanathapura wrote:
> On Tue, Nov 24, 2026 at 01:00:03PM -0800, Matthew Brost wrote:
> > On Fri, Nov 13, 2026 at 05:52:52PM -0800, Niranjana Vishwanathapura wrote:
> > > On Fri, Jul 10, 2026 at 07:56:16PM -0700, Matthew Brost wrote:
> > > > Add machinery to map only changed pages during defrag when the
> > > > destination TT is IOVA-mapped. Only the non-borrowed (freshly
> > > > allocated) pages need copying; borrowed pages are aliases from
> > > > the old TT.
> > > >
> > > > Add xe_tt_iova_copy_init() to diff new vs old TT folios and
> > > > record changed-page runs. Add xe_tt_map_iova_copy() to link
> > > > those changed pages packed contiguously at the front of the
> > > > new TT's IOVA reservation, synced and ready for GPU blits.
> > > >
> > > > No users yet; wired up in later patches.
> > > >
> > > > Cc: Carlos Santa <carlos.santa@intel.com>
> > > > Cc: Ryan Neph <ryanneph@google.com>
> > > > Cc: Christian Koenig <christian.koenig@amd.com>
> > > > Cc: Huang Rui <ray.huang@amd.com>
> > > > Cc: Matthew Auld <matthew.auld@intel.com>
> > > > Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
> > > > Cc: Maxime Ripard <mripard@kernel.org>
> > > > Cc: Thomas Zimmermann <tzimmermann@suse.de>
> > > > Cc: David Airlie <airlied@gmail.com>
> > > > Cc: Simona Vetter <simona@ffwll.ch>
> > > > Cc: dri-devel@lists.freedesktop.org
> > > > Cc: linux-kernel@vger.kernel.org
> > > > Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> > > > Assisted-by: GitHub_Copilot:claude-opus-4.8
> > > > Signed-off-by: Matthew Brost <matthew.brost@intel.com>
> > > > ---
> > > > drivers/gpu/drm/xe/xe_bo.c | 364 +++++++++++++++++++++++++++++++++++++
> > > > 1 file changed, 364 insertions(+)
> > > >
> > > > diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> > > > index c5022c16411f..c087f17ad6db 100644
> > > > --- a/drivers/gpu/drm/xe/xe_bo.c
> > > > +++ b/drivers/gpu/drm/xe/xe_bo.c
> > > > @@ -531,6 +531,31 @@ static void xe_tt_unaccount_iova(struct xe_device *xe,
> > > > 		}
> > > > 	}
> > > > }
> > > > +
> > > > +/*
> > > > + * xe_tt_account_iova_pages - account a tt's pages from a full folio walk
> > > > + * @xe: the xe device
> > > > + * @xe_tt: the xe_ttm_tt to account (its @iova_dma_pages must start zeroed)
> > > > + *
> > > > + * Walk @xe_tt's pages one folio at a time (the same head-page order walk used
> > > > + * by xe_tt_map_iova()) and account each into xe->mem.dma_mapped_pages[] and
> > > > + * @xe_tt->iova_dma_pages[]. Used to (re)derive accounting that exactly matches
> > > > + * the pages a tt is actually mapped with.
> > > > + */
> > > > +__maybe_unused
> > > 
> > > Assisted-by: LLM
> > > 
> > > NIT..I see may __maybe_unused added here and removed in patch 32.
> > > Maybe we can avoid adding them here to minimize the changes.
> > > 
> > 
> > It won't compile without __maybe_unused without patch 32.
> > 
> > Generally you want every single patch in a series to compile, thus
> > __maybe_unused is used here.
> > 
> 
> ok
> 
> > > > +static void xe_tt_account_iova_pages(struct xe_device *xe,
> > > > +				     struct xe_ttm_tt *xe_tt)
> > > > +{
> > > > +	struct ttm_tt *tt = &xe_tt->ttm;
> > > > +	unsigned long i = 0;
> > > > +
> > > > +	while (i < tt->num_pages) {
> > > > +		unsigned int order = ttm_pool_page_order_nodma(tt->pages[i]);
> > > > +
> > > > +		xe_tt_account_iova_add(xe, xe_tt, order);
> > > > +		i += 1UL << order;
> > > > +	}
> > > > +}
> > > > #else
> > > > static void xe_tt_account_iova_add(struct xe_device *xe,
> > > > 				   struct xe_ttm_tt *xe_tt, unsigned int order)
> > > > @@ -541,6 +566,12 @@ static void xe_tt_unaccount_iova(struct xe_device *xe,
> > > > 				 struct xe_ttm_tt *xe_tt)
> > > > {
> > > > }
> > > > +
> > > > +__maybe_unused
> > > > +static void xe_tt_account_iova_pages(struct xe_device *xe,
> > > > +				     struct xe_ttm_tt *xe_tt)
> > > > +{
> > > > +}
> > > > #endif
> > > >
> > > > static int xe_tt_map_sg(struct xe_device *xe, struct ttm_tt *tt)
> > > > @@ -714,6 +745,339 @@ void xe_res_first_tt(struct ttm_tt *tt, u64 start, u64 size,
> > > > 		xe_res_first_sg(xe_tt->sg, start, size, cur);
> > > > }
> > > >
> > > > +/**
> > > > + * struct xe_tt_iova_run - A contiguous run of changed pages in a defrag move
> > > > + * @start: First page offset (natural ttm_tt index) of the run.
> > > > + * @count: Number of pages in the run.
> > > > + *
> > > > + * Runs are folio aligned: defrag borrows whole beneficial-order chunks, so a
> > > > + * folio is either entirely borrowed (unchanged) or entirely freshly allocated
> > > > + * (changed), never split across the boundary.
> > > > + */
> > > > +struct xe_tt_iova_run {
> > > > +	pgoff_t start;
> > > > +	pgoff_t count;
> > > > +};
> > > > +
> > > > +/**
> > > > + * struct xe_tt_iova_link - A snapshot folio link descriptor for defrag relink
> > > > + * @phys: Physical address of the folio's head page.
> > > > + * @offset: Natural byte offset into the reservation to link the folio at.
> > > > + * @len: Byte length of the folio (PAGE_SIZE << order).
> > > > + *
> > > > + * Captured at copy-init time while the destination tt's page array is valid and
> > > > + * stable under the BO lock. The post-copy finalize job runs asynchronously,
> > > > + * after TTM may have mutated (or torn down) the destination tt page array, so
> > > > + * it relinks purely from these snapshots and never dereferences that array.
> > > > + */
> > > > +struct xe_tt_iova_link {
> > > > +	phys_addr_t phys;
> > > > +	size_t offset;
> > > > +	size_t len;
> > > > +};
> > > > +
> > > > +/**
> > > > + * struct xe_tt_iova_copy - Changed-page subset of an IOVA defrag move
> > > > + * @runs: Array of changed-page runs, in ascending natural tt offset.
> > > > + * @nr_runs: Number of entries in @runs.
> > > > + * @links: Per-folio link snapshots covering the changed runs, in ascending
> > > > + *         natural offset. Drives the asynchronous finalize relink so it never
> > > > + *         touches the destination tt's (possibly mutated) page array.
> > > > + * @nr_links: Number of entries in @links.
> > > > + * @nr_changed: Total number of changed pages (sum of the run counts). This is
> > > > + *              also the size, in pages, of the packed copy-step IOVA mapping
> > > > + *              produced by xe_tt_map_iova_copy().
> > > > + */
> > > > +struct xe_tt_iova_copy {
> > > > +	struct xe_tt_iova_run *runs;
> > > > +	unsigned int nr_runs;
> > > > +	struct xe_tt_iova_link *links;
> > > > +	unsigned int nr_links;
> > > > +	pgoff_t nr_changed;
> > > > +};
> > > > +
> > > > +/*
> > > > + * xe_tt_iova_walk_changed - Walk a defrag move's changed-page runs.
> > > > + *
> > > > + * Iterate @new_tt one folio at a time (folio order read from TTM via
> > > > + * ttm_pool_page_order_nodma()) and compare each folio's head page against
> > > > + * @old_tt at the same natural offset. Pages the new backing borrowed from the
> > > > + * old tt alias the same struct page and are unchanged; freshly allocated pages
> > > > + * differ. Coalesce contiguous changed folios into runs and, for each run,
> > > > + * invoke @fn. Returns the total number of changed pages.
> > > > + */
> > > > +__maybe_unused
> > > > +static pgoff_t xe_tt_iova_walk_changed(struct ttm_tt *new_tt,
> > > > +				       struct ttm_tt *old_tt,
> > > > +				       void (*fn)(pgoff_t start, pgoff_t count,
> > > > +						  void *arg),
> > > > +				       void *arg)
> > > > +{
> > > > +	pgoff_t i = 0, n = new_tt->num_pages;
> > > > +	pgoff_t run_start = 0, nr_changed = 0;
> > > > +	bool in_run = false;
> > > > +
> > > > +	while (i < n) {
> > > > +		unsigned int order = ttm_pool_page_order_nodma(new_tt->pages[i]);
> > > > +		pgoff_t nr = 1UL << order;
> > > > +		bool changed = new_tt->pages[i] != old_tt->pages[i];
> > > > +
> > > 
> > > NIT..I am seeing here and in other places, code implies
> > > "new chunk = union of whole old chunks"
> > > (new chunk never replaces part of old chunk).
> > > But this seems implied and I am not not sure if there is any
> > > single place where we ensure that and document it.
> > > 
> > 
> > I'm not really sure what you are suggesting here.
> > 
> 
> Sorry, to be concrete: xe_tt_iova_walk_changed() checks "changed" only
> at a chunk's head page, then skips the whole chunk based on that one

It is bug in TTM the any pages after a head page within the order are
not sequential pages - both TTM and Xe immediately explode, in many
places, if this were not true.

> result. That's only correct if a chunk is never partially borrowed and
> partially fresh - which holds today, but only because the harvest-only-
> whole-chunks logic in ttm_pool.c and this diff-walk in xe_bo.c happen to
> agree, with nothing tying them together (no comment, no assert).
> 
> Not a live bug as far as I can tell, but wondeirng a comment or assert
> that binds all these together would be helpful.
>

Definitely not a bug. I'm not really sure how to assert this aside from
walking from head page to tail page - but that add time complexity in a
code path that is insanely tuned for perf in order to not miss page
flips during a defrag.

Also I don't we really need to state in a comment in Xe code that from a
head page within the order all subsequent pages are sequentail. This
just true in TTM or say if the head page was folio (I forget why we
can't use folios in TTM) this just general property of folios.

Matt 

> Niranjana
> 
> > Matt
> > 
> > > Niranjana
> > > 
> > > > +		if (changed) {
> > > > +			if (!in_run) {
> > > > +				run_start = i;
> > > > +				in_run = true;
> > > > +			}
> > > > +			nr_changed += nr;
> > > > +		} else if (in_run) {
> > > > +			if (fn)
> > > > +				fn(run_start, i - run_start, arg);
> > > > +			in_run = false;
> > > > +		}
> > > > +
> > > > +		i += nr;
> > > > +	}
> > > > +
> > > > +	if (in_run && fn)
> > > > +		fn(run_start, n - run_start, arg);
> > > > +
> > > > +	return nr_changed;
> > > > +}
> > > > +
> > > > +struct xe_tt_iova_run_collect {
> > > > +	struct ttm_tt *new_tt;
> > > > +	struct xe_tt_iova_run *runs;
> > > > +	unsigned int nr_runs;
> > > > +	unsigned int runs_cap;
> > > > +	struct xe_tt_iova_link *links;
> > > > +	unsigned int nr_links;
> > > > +	unsigned int links_cap;
> > > > +	int err;
> > > > +};
> > > > +
> > > > +/* Geometrically grow @arr (element size @elem) to hold at least @need slots. */
> > > > +__maybe_unused
> > > > +static int xe_tt_iova_grow(void **arr, unsigned int *cap, unsigned int need,
> > > > +			   size_t elem)
> > > > +{
> > > > +	unsigned int new_cap;
> > > > +	void *p;
> > > > +
> > > > +	if (need <= *cap)
> > > > +		return 0;
> > > > +
> > > > +	new_cap = *cap ? *cap * 2 : 64;
> > > > +	if (new_cap < need)
> > > > +		new_cap = need;
> > > > +
> > > > +	p = krealloc_array(*arr, new_cap, elem, GFP_KERNEL);
> > > > +	if (!p)
> > > > +		return -ENOMEM;
> > > > +
> > > > +	*arr = p;
> > > > +	*cap = new_cap;
> > > > +	return 0;
> > > > +}
> > > > +
> > > > +__maybe_unused
> > > > +static void xe_tt_iova_store_run(pgoff_t start, pgoff_t count, void *arg)
> > > > +{
> > > > +	struct xe_tt_iova_run_collect *c = arg;
> > > > +	pgoff_t i = start, end = start + count;
> > > > +
> > > > +	if (c->err)
> > > > +		return;
> > > > +
> > > > +	if (xe_tt_iova_grow((void **)&c->runs, &c->runs_cap, c->nr_runs + 1,
> > > > +			    sizeof(*c->runs))) {
> > > > +		c->err = -ENOMEM;
> > > > +		return;
> > > > +	}
> > > > +	c->runs[c->nr_runs].start = start;
> > > > +	c->runs[c->nr_runs].count = count;
> > > > +	c->nr_runs++;
> > > > +
> > > > +	while (i < end) {
> > > > +		struct page *page = c->new_tt->pages[i];
> > > > +		unsigned int order = ttm_pool_page_order_nodma(page);
> > > > +
> > > > +		if (xe_tt_iova_grow((void **)&c->links, &c->links_cap,
> > > > +				    c->nr_links + 1, sizeof(*c->links))) {
> > > > +			c->err = -ENOMEM;
> > > > +			return;
> > > > +		}
> > > > +		c->links[c->nr_links].phys = page_to_phys(page);
> > > > +		c->links[c->nr_links].offset = (size_t)i << PAGE_SHIFT;
> > > > +		c->links[c->nr_links].len = PAGE_SIZE << order;
> > > > +		c->nr_links++;
> > > > +
> > > > +		i += 1UL << order;
> > > > +	}
> > > > +}
> > > > +
> > > > +/**
> > > > + * xe_tt_iova_copy_init() - Compute the changed-page subset of a defrag move
> > > > + * @new_tt: The freshly (re)allocated destination tt.
> > > > + * @old_tt: The stashed source tt (bo->defrag_old_tt).
> > > > + * @copy: Output description of the changed pages.
> > > > + *
> > > > + * Diff @new_tt against @old_tt and record the runs of changed (non-borrowed)
> > > > + * pages into @copy, along with a per-folio snapshot of their physical
> > > > + * addresses, natural offsets and lengths. The result drives both the packed
> > > > + * copy-step IOVA mapping (xe_tt_map_iova_copy()) and the post-copy finalize
> > > > + * that relinks the new backing into the IOVA reservation. The finalize runs
> > > > + * asynchronously, after TTM may have mutated @new_tt->pages, so it consumes the
> > > > + * snapshot rather than re-reading the page array. @new_tt and @old_tt must
> > > > + * describe the same BO (equal num_pages) and both be populated.
> > > > + *
> > > > + * The caller owns @copy and must release it with xe_tt_iova_copy_fini().
> > > > + *
> > > > + * Return: 0 on success, -ENOMEM on allocation failure.
> > > > + */
> > > > +__maybe_unused
> > > > +static int xe_tt_iova_copy_init(struct ttm_tt *new_tt, struct ttm_tt *old_tt,
> > > > +				struct xe_tt_iova_copy *copy)
> > > > +{
> > > > +	struct xe_tt_iova_run_collect c = { .new_tt = new_tt };
> > > > +
> > > > +	memset(copy, 0, sizeof(*copy));
> > > > +
> > > > +	/*
> > > > +	 * Single pass: collect the changed runs and per-folio link snapshots
> > > > +	 * directly, growing the arrays on demand. Changed runs are few (the
> > > > +	 * borrowed majority is skipped), so the geometric reallocs are rare and
> > > > +	 * this avoids a second full O(num_pages) walk just to size the arrays.
> > > > +	 */
> > > > +	copy->nr_changed = xe_tt_iova_walk_changed(new_tt, old_tt,
> > > > +						   xe_tt_iova_store_run, &c);
> > > > +	if (c.err) {
> > > > +		kfree(c.runs);
> > > > +		kfree(c.links);
> > > > +		return c.err;
> > > > +	}
> > > > +	if (!c.nr_runs)
> > > > +		return 0;
> > > > +
> > > > +	copy->runs = c.runs;
> > > > +	copy->nr_runs = c.nr_runs;
> > > > +	copy->links = c.links;
> > > > +	copy->nr_links = c.nr_links;
> > > > +
> > > > +	return 0;
> > > > +}
> > > > +
> > > > +/**
> > > > + * xe_tt_iova_copy_fini() - Release a struct xe_tt_iova_copy
> > > > + * @copy: The copy description to release.
> > > > + */
> > > > +__maybe_unused
> > > > +static void xe_tt_iova_copy_fini(struct xe_tt_iova_copy *copy)
> > > > +{
> > > > +	kfree(copy->runs);
> > > > +	kfree(copy->links);
> > > > +	copy->runs = NULL;
> > > > +	copy->links = NULL;
> > > > +	copy->nr_runs = 0;
> > > > +	copy->nr_links = 0;
> > > > +	copy->nr_changed = 0;
> > > > +}
> > > > +
> > > > +/**
> > > > + * xe_tt_map_iova_copy() - DMA map the changed-page subset for a defrag copy
> > > > + * @xe: The xe device.
> > > > + * @new_tt: The destination tt (must be IOVA eligible, use_iova == true).
> > > > + * @copy: The changed-page description from xe_tt_iova_copy_init().
> > > > + *
> > > > + * Link only the changed pages of @new_tt into its IOVA reservation, packed
> > > > + * contiguously at the front of the range ([0, @copy->nr_changed) pages). This
> > > > + * provides a compact, contiguous destination for the GPU defrag copy without
> > > > + * mapping the (majority) borrowed pages, and lets the whole temporary mapping
> > > > + * later be torn down with a single dma_iova_destroy().
> > > > + *
> > > > + * The reservation's remaining tail is left unlinked. This does not establish
> > > > + * the tt's final mapping (@iova_linked stays false); the post-copy finalize is
> > > > + * responsible for that.
> > > > + *
> > > > + * Return: 0 on success, negative error code on failure (any partial linkage is
> > > > + * unwound).
> > > > + */
> > > > +__maybe_unused
> > > > +static int xe_tt_map_iova_copy(struct xe_device *xe, struct ttm_tt *new_tt,
> > > > +			       const struct xe_tt_iova_copy *copy)
> > > > +{
> > > > +	struct xe_ttm_tt *xe_tt = container_of(new_tt, struct xe_ttm_tt, ttm);
> > > > +	struct device *dev = xe->drm.dev;
> > > > +	size_t mapped = 0;
> > > > +	unsigned int r;
> > > > +	int ret;
> > > > +
> > > > +	xe_assert(xe, xe_tt->use_iova);
> > > > +	xe_assert(xe, !xe_tt->iova_linked);
> > > > +
> > > > +	for (r = 0; r < copy->nr_runs; r++) {
> > > > +		pgoff_t i = copy->runs[r].start;
> > > > +		pgoff_t end = i + copy->runs[r].count;
> > > > +
> > > > +		while (i < end) {
> > > > +			struct page *page = new_tt->pages[i];
> > > > +			unsigned int order = ttm_pool_page_order_nodma(page);
> > > > +			size_t len = PAGE_SIZE << order;
> > > > +
> > > > +			ret = dma_iova_link(dev, &xe_tt->iova,
> > > > +					    page_to_phys(page), mapped, len,
> > > > +					    DMA_BIDIRECTIONAL,
> > > > +					    DMA_ATTR_SKIP_CPU_SYNC);
> > > > +			if (ret)
> > > > +				goto err_unlink;
> > > > +
> > > > +			mapped += len;
> > > > +			i += 1UL << order;
> > > > +		}
> > > > +	}
> > > > +
> > > > +	ret = dma_iova_sync(dev, &xe_tt->iova, 0, mapped);
> > > > +	if (ret)
> > > > +		goto err_unlink;
> > > > +
> > > > +	return 0;
> > > > +
> > > > +err_unlink:
> > > > +	if (mapped)
> > > > +		dma_iova_unlink(dev, &xe_tt->iova, 0, mapped,
> > > > +				DMA_BIDIRECTIONAL, DMA_ATTR_SKIP_CPU_SYNC);
> > > > +	return ret;
> > > > +}
> > > > +
> > > > +/*
> > > > + * xe_tt_iova_transfer - Transfer a full IOVA reservation old_tt -> new_tt.
> > > > + *
> > > > + * Move the (fully linked) IOVA reservation from the old tt to the new tt,
> > > > + * leaving the old tt without a reservation so its destroy path does not double
> > > > + * free. The new tt keeps its existing reservation snapshotted in the finalize
> > > > + * job for teardown. Called at the defrag finalize job's point of no failure.
> > > > + *
> > > > + * Also rebalance the per-order DMA-page accounting: drop the old tt's
> > > > + * accounting and account the pages the new tt actually ends up mapped with.
> > > > + * The finalize relink leaves the new tt's mapping equal to new_tt->pages
> > > > + * (borrowed pages alias the old tt; changed runs use the new pages, which may
> > > > + * have a different order distribution), so deriving the accounting from a full
> > > > + * folio walk of the new tt keeps xe->mem.dma_mapped_pages[] exact while the new
> > > > + * mapping lives, rather than carrying the old tt's stale distribution.
> > > > + */
> > > > +__maybe_unused
> > > > +static void xe_tt_iova_transfer(struct xe_device *xe,
> > > > +				struct xe_ttm_tt *new_tt,
> > > > +				struct xe_ttm_tt *old_tt)
> > > > +{
> > > > +	new_tt->iova = old_tt->iova;
> > > > +	new_tt->iova_linked = true;
> > > > +
> > > > +	xe_tt_unaccount_iova(xe, old_tt);
> > > > +	xe_tt_account_iova_pages(xe, new_tt);
> > > > +
> > > > +	old_tt->iova_linked = false;
> > > > +	old_tt->use_iova = false;
> > > > +}
> > > > +
> > > > /*
> > > >  * Account ttm pages against the device shrinker's shrinkable and
> > > >  * purgeable counts.
> > > > --
> > > > 2.34.1
> > > >
