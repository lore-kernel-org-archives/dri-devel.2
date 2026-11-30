Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF09606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fEk486af
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17DD510F480;
	Mon, 30 Nov 2026 21:05:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3E4B310E2BA;
 Mon, 30 Nov 2026 21:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796072750; x=1827608750;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=ss50TUd7OtgAXNjLYm8//baOXCivazJ2Yvr+LxSb/Ro=;
 b=fEk486afyNQKc/qp4n2fwkfmhyTfjtqosNpF88wo0sj4bNfOq8TXQE9e
 shXQ7DoqzFX1KE0mDlcm+PAH/3vM3FAzb4WMBunxfMbsftUxBU8htfXnM
 38xa5P35P/wu06dtlofGJG18aQToRbuM2zotHwZrU3imqOQQ7QzbvaweF
 6zpum2epeqRc1A9IZ/IxM28QtAJTgSq4l27Ge/z+NiXr3h1uV3T/HxsmH
 qmIYoWYE8HtZ8vh6agBcx/HfAw+tCPFRkw2Zc4t2DeVUXwKL4L0ULecug
 L7wsSbLkz0N/bON88nJX0uO+zEQL9XLPoAimvfa8s0j0ykyXEzP6PSZAA A==;
X-CSE-ConnectionGUID: ntOREiQQQxuOksG8dWUlbg==
X-CSE-MsgGUID: I7esH0WoTuGOCBpajXKC3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4987992"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4987992"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 13:05:50 -0800
X-CSE-ConnectionGUID: XnsleOOnQrWcTQyTQIgpOQ==
X-CSE-MsgGUID: PSxYaTznS/CVrpsI/fkkUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13215292"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 13:05:50 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 13:05:48 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 13:05:48 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.9) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 13:05:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aATtGKlUqOMCWP5Qb0pMLLrunMbzVAuajEsp5QPfD2K7vk8ifd6gYQ+Uke1YuJwouE2A1iwgfoBU89V+/C/364NaOzNU79Zsh7sXZYQ/Qfo3h/iaDD7CtcEcVCQklcx+rAeivl89YFNHBQhTMONtfisktAvAd16HuNO9p4K1PzqEo0LWu0tt0XUN+J0+U1BeKctuHiLLqONwumIV4i/P/YJ9u0z+5+RsPQQrziLEVIT75qXalJBGbCkEdHjm4YAgR26TzVVTRNwtldafrcPdA5M7+Rrxc8rhHarVdxz3ncx2s2q1Ci34p1pmFE5lpOSYMZefHkqh1A/3Ilt+hDae4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ss/yWeK8jnt3cYB+A9V81VqGZItc0dZS8D8Lxb1lTYI=;
 b=GybHqwp4Tv/XeBXOPpN4/HSElKriKb3fw6c7Gxvgls5UHCs18DLucF0M4yOg9BH4v3fEOvwd9nAMzi/YCUCMAVTrqSwq9eMO4YUrkh2AM8f7cI7unahUMfVq2b+Aq9FrtxzUmcTbDyMUkZ7/bMYCo/dMsCYqjBL0rrNqJR6yqs0lrPzCV/O6tf1fXX2wwGWsKKetrudoAlEk4FCZqzGUwxu7QaSX3pT2sgCIY3nJtNg6+GPzZj0fUgomwg4TGD7SVVgZghTn+wFgd8MttJy9MwO2MSsEuYrPDVH6ojE5L9MLcpyNeSqUJPrOzITgiVt2/o+LoubV708FwiX9rCuWww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MW3PR11MB4684.namprd11.prod.outlook.com (2603:10b6:303:5d::14)
 by SA0PR11MB4558.namprd11.prod.outlook.com (2603:10b6:806:9e::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 21:05:44 +0000
Received: from MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315]) by MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315%7]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 21:05:43 +0000
Date: Mon, 30 Nov 2026 13:05:40 -0800
From: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
 Christian Koenig <christian.koenig@amd.com>, Huang Rui <ray.huang@amd.com>,
 Matthew Auld <matthew.auld@intel.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, <linux-kernel@vger.kernel.org>, Thomas
 =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v3 26/33] drm/xe: Add tracepoint for xe_gem_create_ioctl
Message-ID: <aw3lJCwWLPyCF0A2@nvishwa1-desk>
References: <20260711025619.2540575-1-matthew.brost@intel.com>
 <20260711025619.2540575-27-matthew.brost@intel.com>
 <avQbUZVNm9jzIhbA@nvishwa1-desk>
 <awX3eprbWIJop/Mm@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <awX3eprbWIJop/Mm@gsse-cloud1.jf.intel.com>
X-ClientProxiedBy: BY3PR03CA0013.namprd03.prod.outlook.com
 (2603:10b6:a03:39a::18) To MW3PR11MB4684.namprd11.prod.outlook.com
 (2603:10b6:303:5d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PR11MB4684:EE_|SA0PR11MB4558:EE_
X-MS-Office365-Filtering-Correlation-Id: a8053a1e-5c12-4003-a728-08df4f25b282
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|10067099003|261009223027099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: CIg/L8Mxx+zQKCifLbEezrV2tVaCo2/znhVLs9gMShZ7hqANG4J0EK04kld5vHfku/UUPlbgoTeFHD1X/tH4C1lqrxKM8mmgv9JVQ0jJemoHlf27bO8ll/A6UHsYPejauWdpbzpJiG43QIzcsE4eu2fm9SCNrAm0ykQqYuwjuqasHLXz4KFTV/opVufXueFXnz1GHpWQXTBlNtg0Sw0bUIRjewwoUSaB9gR7AgHEFvKxvvZ+da05je/2ZvhX+eYJ9VfY7BM1rlzZctTtpvFQou0K6NWXektErudZGwEzfH3dH8c/kO81bXeEW39UXIRwxe13K2IkkJFd0qA995h7q/mGz+WOtasyApfohQBYd9e0DeDEKX0V/0t2JgvMpVB6oYaCWs49H6zWmX8eVDJj/UGPqutwL2ZHAt5uzG0PDIVb8cUNXsHr6FWcT9dnwvgOLXmRam7sUuvjxA235Wa+Umm+ewGc+ebtxBg0RDQhuQH92cDEjTjbEegqST2cnf7xLrGz4THOTFPwCB51Le0qeIgBRDRL1r3W4r1KbiGxmhiIsJMixESyWKOZl7eM/fKT0bH+9h/MtHLDtRulufc/h0HF3XX3AN1BtGmtqx0gI/4JW1oM6zOfC3VnbhROzY9ZTEBQ/9crZoI2NVTFtxJFc7Hb+OY9e9ZTRBEj8mdzCog=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW3PR11MB4684.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(10067099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?bO6e+tJv5dr71Nv/B6QXkzgl4pmmsSF7n8ZYtTVZwcwHy2q3EARR5vAEb4?=
 =?iso-8859-1?Q?pwW05h/ucCg59os8wbFeKGjOc2aGsNk/5f/3KAAGbSF3yB2Maaz6gsIPh/?=
 =?iso-8859-1?Q?yQ9wTrgT+aeArszktJXBqynLLCDejqQTDpGy1MS76LR+gZU+wqZwprwgO7?=
 =?iso-8859-1?Q?AGP4FaLIw3r0ZuusD6tXhT0ryKAx5lUMsw/OUX5ANsAaljgf235exl0pxV?=
 =?iso-8859-1?Q?zWRp8GyyXDi5rqojnaMDdbzQsDzF9sE7c2B3wnl3xnL/5npR/WtN/oBOEG?=
 =?iso-8859-1?Q?Q/YxT1r+tHcdmotVuGvrWN41mA1w3YMwXtuJz/M/IRLOXrU3eBZP1/2F+p?=
 =?iso-8859-1?Q?V7YasrwlVyUhoLyODDNjOQO7fOeMl7TVZWEdpWnlvCNLphT1JNkQlr61cQ?=
 =?iso-8859-1?Q?pRsVP9/kUj9/gjGfU13PVPUKFYW0km2YhWhBKNw1jLpA1pKT0enECwCvas?=
 =?iso-8859-1?Q?xMCB9jh8xCFy8ZUG05iVKGJr/v/3SxPBTsska2p97aM5UJeXsgrQU6cb1Z?=
 =?iso-8859-1?Q?6DUMnsIGlOLiqYDS5gGd2QGi9XFuQmDgeRDHyUvQQqbJnfjEn2owQrfEuA?=
 =?iso-8859-1?Q?/dt3haEpbGBlt8w6LNJK3HEPBTEF/UjO/nFxJaGlNSggWEFyhfofpKegVh?=
 =?iso-8859-1?Q?PZygjeMeZ0TKs8ac0UpbCEyqQQDLm/09fLSkx/VEbIkbBxb7LMabl1yx/v?=
 =?iso-8859-1?Q?JJvk3IK9CQwEWzI2gmYim0XiTK/OnT8mNA2Mxc24a/5YO7o8I3Jh4o5GJC?=
 =?iso-8859-1?Q?aC3m+ml6QOyu/xW3ehA/rN02BuMFu0HH2vBtNz/YMWrZwABkU8fZnL7CJX?=
 =?iso-8859-1?Q?s7AqbIArJWM91ScseIBbdk4cPdMuxq/c9l9kL1YdJ2TDcUfp4cgFp7DJ4v?=
 =?iso-8859-1?Q?H6JkmTxsGLokGTfXaPDZwDK6uD1Q0CavbrAybGiNHIV6NAcBxHj+CSpNJ2?=
 =?iso-8859-1?Q?T0CVDYc21qEZNGfIo1za6tZkmAed6yqB1QVwQCLyivrkQmBuNZ/cWYD6Tp?=
 =?iso-8859-1?Q?CfRLiOZ/s9FA2Z5FxpFJ8zEv7buQPV09JXG0JBTAvuvvCGf4ZtbMUZCy/6?=
 =?iso-8859-1?Q?NQbSAr4p5Y9uraXQlnbc4vvxyZgOHLwrIsmFRZKIhWj8bg/mLQs9DsfhPq?=
 =?iso-8859-1?Q?HGa5KrOaFnHw1CsIFnJVPt+/1xvck6CJlWRZ5xmixTY62Da5PBRpQLaxiB?=
 =?iso-8859-1?Q?R2pS97jbZzlZbr2sn1neCS9UfXpRKgFnTiRCREvpy650Nyk/ojW1lkzuhE?=
 =?iso-8859-1?Q?4IhGbzs5CrXu0zjST2ifVWL5qooZ10hU7LI3XNmMbFXD2lDfPgcPcmAi1m?=
 =?iso-8859-1?Q?I2/ExZP5qocKHdoqFrZS0WycidadVFSBJmLX7ZXUoBhcxvQ3UZVZUvop+3?=
 =?iso-8859-1?Q?T48yzPi3OM2pPXB0Jj4cMRtUAIqFLjHOiZLIcSwq882OxRKa/rD9FyqczV?=
 =?iso-8859-1?Q?/GpMO8sKW57O+7h5ueIcbFUFLH7xFSQ3QX+3etSv1cBXIxTQsuVl0PsFhs?=
 =?iso-8859-1?Q?mRjGW4+tyx4DZMtinWJ/1rMGqJT9LMgGe3IjknZ5jub8mUTivk64PFfXJT?=
 =?iso-8859-1?Q?KCP65Mu8j06GX3P8sPlmIbFj6GX3hIr1T3iH3cTVmZUKt+5cdBnEpDNt6+?=
 =?iso-8859-1?Q?qiwyEVpJw2QY3fuojbxsPEIH79wEEmIGZBJJGqOFfrFz2C6pAkjaVJRnkC?=
 =?iso-8859-1?Q?uSCGjPjNFQ2yV6W/TSm4WjuuORc7EQt16q1wA7v13MZsXYDJx7R+VN+iZA?=
 =?iso-8859-1?Q?yPaXNHKCek+WbU4s7z67b32fe1cl9aGEXFrZ5C3XBFUoPgcl0jwfrZQRk4?=
 =?iso-8859-1?Q?UermwAgv3/SUPpO1/gMfeoN/7c8fKcxSzZEAvsgyoTnwxD85poEF?=
X-Exchange-RoutingPolicyChecked: F/aU0K7EL6WaXK6CFMKWM8VKwCtg86JYufeNmb9UY71mhAUa/KLKGpXcBGH57ZZ+VmC5x9gqbvD+FtFVYG3qSKwbSU7NNPCzs1U8Bey95YY0uOKucPLPxGgcUgX05TfRbSVhUvbQGADSvVfpQvCoE1vLUvmmLvlpkQBa1U3vygrpToNFccDbtirPX4ECnkbxGhSevcBIcBZvNGZMdzZniLVL9fmJavjHiqA9/Qnzl4V18/aAtNRbV6vpf6dyGAozH5iwrfAzKe0Plx96cWOEnYh3snnJaVxneZ8ngHtCztr9o6pHiPEEqYssskkDyD64ZIdZjHnKgufKNHWgMnCuFw==
X-MS-Exchange-CrossTenant-Network-Message-Id: a8053a1e-5c12-4003-a728-08df4f25b282
X-MS-Exchange-CrossTenant-AuthSource: MW3PR11MB4684.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 21:05:43.8504 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yrp3PPF7xQ0ZBSoAu0POYuKDhSbXU86LEW5UEfsgD1m92ddLfm47GnPGR/BT5x3LSO9fv0DznLeu93dGI8ZerByei3Ehhbg/1JvP1kU+jXPZsaGD57gQ9O89Exmy5jFD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4558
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

On Tue, Nov 24, 2026 at 12:45:46PM -0800, Matthew Brost wrote:
>On Tue, Nov 10, 2026 at 11:37:53PM -0800, Niranjana Vishwanathapura wrote:
>> On Fri, Jul 10, 2026 at 07:56:12PM -0700, Matthew Brost wrote:
>> > Add a xe_gem_create_ioctl tracepoint to help profile GEM creation, in
>> > particular the cost of populating a BO while holding the dma-resv lock
>> > versus the total IOCTL cost. This is useful for evaluating the
>> > out-of-lock preallocation path, which aims to shrink the time spent
>> > under the lock.
>> >
>> > The tracepoint records the BO size, the requested placement mask, the
>> > CPU caching mode, the VM asid (0 when no VM is bound), the total time
>> > spent in the IOCTL, and the time spent under the dma-resv lock (the
>> > xe_validation_guard region where the lock is held).
>> >
>> > The asid is captured at VM lookup time rather than at trace emission,
>> > since the VM reference is dropped before the tracepoint fires.
>> >
>> > Cc: Carlos Santa <carlos.santa@intel.com>
>> > Cc: Ryan Neph <ryanneph@google.com>
>> > Cc: Christian Koenig <christian.koenig@amd.com>
>> > Cc: Huang Rui <ray.huang@amd.com>
>> > Cc: Matthew Auld <matthew.auld@intel.com>
>> > Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
>> > Cc: Maxime Ripard <mripard@kernel.org>
>> > Cc: Thomas Zimmermann <tzimmermann@suse.de>
>> > Cc: David Airlie <airlied@gmail.com>
>> > Cc: Simona Vetter <simona@ffwll.ch>
>> > Cc: dri-devel@lists.freedesktop.org
>> > Cc: linux-kernel@vger.kernel.org
>> > Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>> > Assisted-by: GitHub_Copilot:claude-opus-4.8
>> > Signed-off-by: Matthew Brost <matthew.brost@intel.com>
>> >
>> > ---
>> >
>> > v3:
>> > - Guard lock_ns against an unset lock_start and use div_u64() in the
>> >   tracepoint (Sashiko)
>> > ---
>> > drivers/gpu/drm/xe/xe_bo.c       | 17 +++++++++++++++++
>> > drivers/gpu/drm/xe/xe_trace_bo.h | 31 +++++++++++++++++++++++++++++++
>> > 2 files changed, 48 insertions(+)
>> >
>> > diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
>> > index a646a72122d4..caf5aa0bab53 100644
>> > --- a/drivers/gpu/drm/xe/xe_bo.c
>> > +++ b/drivers/gpu/drm/xe/xe_bo.c
>> > @@ -3953,6 +3953,10 @@ int xe_gem_create_ioctl(struct drm_device *dev, void *data,
>> > 	bool have_prealloc = false;
>> > 	unsigned int bo_flags;
>> > 	u32 handle;
>> > +	ktime_t ioctl_start = ktime_get();
>> > +	ktime_t lock_start = ktime_set(0, 0);
>> > +	u64 lock_ns = 0;
>> > +	u32 asid = 0;
>> > 	int err;
>> >
>> > 	if (XE_IOCTL_DBG(xe, args->pad[0] || args->pad[1] || args->pad[2]) ||
>> > @@ -4031,6 +4035,7 @@ int xe_gem_create_ioctl(struct drm_device *dev, void *data,
>> > 		vm = xe_vm_lookup(xef, args->vm_id);
>> > 		if (XE_IOCTL_DBG(xe, !vm))
>> > 			return -ENOENT;
>> > +		asid = vm->usm.asid;
>> > 	}
>> >
>> > 	/*
>> > @@ -4100,6 +4105,10 @@ int xe_gem_create_ioctl(struct drm_device *dev, void *data,
>> > 			if (err)
>> > 				break;
>> > 		}
>> > +
>> > +		if (lock_start == ktime_set(0, 0))
>> > +			lock_start = ktime_get();
>> > +
>> > 		bo = xe_bo_create_user(xe, vm, args->size, args->cpu_caching,
>> > 				       bo_flags, have_prealloc ? &prealloc : NULL,
>> > 				       &exec);
>> > @@ -4110,6 +4119,8 @@ int xe_gem_create_ioctl(struct drm_device *dev, void *data,
>> > 			break;
>> > 		}
>> > 	}
>> > +	if (lock_start != ktime_set(0, 0))
>> > +		lock_ns = ktime_to_ns(ktime_sub(ktime_get(), lock_start));
>> > 	if (have_prealloc)
>> > 		ttm_pool_prealloc_fini(&xe->ttm.pool, &prealloc);
>> > 	if (err)
>> > @@ -4140,6 +4151,12 @@ int xe_gem_create_ioctl(struct drm_device *dev, void *data,
>> > 	if (vm)
>> > 		xe_vm_put(vm);
>> >
>> > +	trace_xe_gem_create_ioctl(xe, args->size, args->placement,
>> > +				  args->cpu_caching, asid,
>> > +				  div_u64(ktime_to_ns(ktime_sub(ktime_get(),
>> > +							ioctl_start)), 1000),
>> > +				  div_u64(lock_ns, 1000));
>> > +
>>
>> Will prealloc time (prealloc_us) also useful to print in the trace message?
>>
>
>I think it roughly implied ioctl_us - lock_us == prealloc_us.
>

NIT...yah, but 'ioctl_us - lock_us' includes time spent in xe_vm_drm_exec_lock()
and ttm_pool_prealloc_fini() which is not purely preallocation time. I am not sure
how important it is though emperically, so I guess, it is fine as is.

Niranjana

>Matt
>
>> Niranjana
>> > 	return err;
>> > }
>> >
>> > diff --git a/drivers/gpu/drm/xe/xe_trace_bo.h b/drivers/gpu/drm/xe/xe_trace_bo.h
>> > index b159d37d39a1..63db37edadc2 100644
>> > --- a/drivers/gpu/drm/xe/xe_trace_bo.h
>> > +++ b/drivers/gpu/drm/xe/xe_trace_bo.h
>> > @@ -144,6 +144,37 @@ TRACE_EVENT(xe_bo_defrag_one,
>> > 		      __entry->ret)
>> > );
>> >
>> > +TRACE_EVENT(xe_gem_create_ioctl,
>> > +	    TP_PROTO(struct xe_device *xe, u64 size, u32 placement,
>> > +		     u16 caching, u32 asid, u64 ioctl_us, u64 lock_us),
>> > +	    TP_ARGS(xe, size, placement, caching, asid, ioctl_us, lock_us),
>> > +
>> > +	    TP_STRUCT__entry(
>> > +		     __string(dev, dev_name(xe->drm.dev))
>> > +		     __field(u64, size)
>> > +		     __field(u32, placement)
>> > +		     __field(u16, caching)
>> > +		     __field(u32, asid)
>> > +		     __field(u64, ioctl_us)
>> > +		     __field(u64, lock_us)
>> > +		     ),
>> > +
>> > +	    TP_fast_assign(
>> > +		   __assign_str(dev);
>> > +		   __entry->size = size;
>> > +		   __entry->placement = placement;
>> > +		   __entry->caching = caching;
>> > +		   __entry->asid = asid;
>> > +		   __entry->ioctl_us = ioctl_us;
>> > +		   __entry->lock_us = lock_us;
>> > +		   ),
>> > +
>> > +	    TP_printk("dev=%s, size=%llu, placement=0x%x, caching=%u, asid=%u, ioctl_us=%llu, lock_us=%llu",
>> > +		      __get_str(dev), __entry->size, __entry->placement,
>> > +		      __entry->caching, __entry->asid, __entry->ioctl_us,
>> > +		      __entry->lock_us)
>> > +);
>> > +
>> > DECLARE_EVENT_CLASS(xe_vma,
>> > 		    TP_PROTO(struct xe_vma *vma),
>> > 		    TP_ARGS(vma),
>> > --
>> > 2.34.1
>> >
