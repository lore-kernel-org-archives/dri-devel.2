Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868FE606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LmhQJcvg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E972510F6CD;
	Wed,  2 Dec 2026 06:07:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3041410F798;
 Wed,  2 Dec 2026 06:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796191624; x=1827727624;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=3gBxKb9VT41EEg0EralRXPufgFcEP5R3B8Fg/TrhdCQ=;
 b=LmhQJcvg2ZfOtTHz9xvKKiyA9Uvw/jPz15vM1QU3MxL3S1RJmKMYHXmV
 KSh1XuUyL5Kv38xshB/AgWECqGkjZSW8LjzHmYBt24j8Ig31+ymi3Wsgx
 FBcWPoBhyYIoZJtquNzBjqFb2aXT+pYok0ucrF38g4+ZkURLwBMbLRCLm
 xYQlkdR+DFkDkwjb46YaQiGUqiMybqTqC5Al8y90bG9nnMoohewRSdkLt
 0T/t+2+ja6/CxOKPgPefoCdqWjuBTXEKFlI5UTxXRzlBpJ+07fh9nez31
 NtXxvy4EshU3ueOPvmHHcb2UuXP+wyG2jcUISMaL40BXs7SkJxvGJY7x3 g==;
X-CSE-ConnectionGUID: zZ4jwo/MQACuSMyGX0Iq4Q==
X-CSE-MsgGUID: EC72fN/tRPmnB7IE31vEkA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5114730"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5114730"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:07:01 -0800
X-CSE-ConnectionGUID: tccTtOxpTbmZy63cSmSOeQ==
X-CSE-MsgGUID: NKoDQXBAQGulRmI9CS8SwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4889508"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:07:00 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 22:03:26 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 22:03:26 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.21) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 22:03:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NbSzVz4tA8N1UIhxy50LObSbM5jMsPh90nScXUnqP45T+xsuA48rQ0E+pHWMUjU39emcG4Z8W15jorn63cNGgorqM5+VWxAqVwH4phbCdll8HbFQl3mhtbsvAfDjcfp8FKapVcBAPJfFyO+H9uEiE4y5kKgkRVppkwAp70uci4wshwIxhQ9ADl8xYCFL6i1j5ZPK0WZzM6ALxi4tk1ymzbTogGm5hYpt9Y1z2xVRdql/mpicR7m/rOYH55F/sHl/5Ir5VTCvVQxScz9RtJuq5hxbv0OJz2LklNvm7zFWuO1ildabxP5onFdijtx4Jl9Frhv5iaHO53Kv9EoR9KCXog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tWFlrbXAe2+6vyQZwP4aP7D+Oz0Noi2HdPfWk2eFsps=;
 b=tPUjuXCxr3VAgVfFwJFS18EDp59mzRu9WTdEI3nAawd71XFoV8BQEXMWDNqLc2RVEn6K3phLFiXJNLrvXhahaxUONwjKUDffUGd2iqhy/YvOSH8CkETCU+T0fyy1XaqBbpk50aQ1NiI2iwgBRZfp0Di0iArVlMudvUniOyTxVQ6VXPdy1DbcNVdW9bD7HjIaMd9DIIAZVHRn0kz15NoJDMBVIUywLwBKiWd7yB+Y45m7WNSoh9JU0eL44Q5EH6A9C2hdIxrcKJ5UM2XA+/oUhbHovhTfPcv6kVT8AmWWPPRYETNiQyW0OhpfC2zsp3H6GO7zqV1li8+AEXL0CdbTOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4677.namprd11.prod.outlook.com (2603:10b6:208:24e::23)
 by CH0PR11MB5236.namprd11.prod.outlook.com (2603:10b6:610:e3::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 06:03:23 +0000
Received: from MN2PR11MB4677.namprd11.prod.outlook.com
 ([fe80::5b69:f9a9:3a17:ceb9]) by MN2PR11MB4677.namprd11.prod.outlook.com
 ([fe80::5b69:f9a9:3a17:ceb9%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:03:22 +0000
Date: Tue, 1 Dec 2026 22:03:19 -0800
From: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
 Natalie Vock <nat@pixelcluster.dev>, Arun Pravin
 <arunpravin.paneerselvam@amd.com>, Matthew Auld <matthew.auld@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 <linux-kernel@vger.kernel.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v4 05/33] drm/ttm: Support defragmentation moves
Message-ID: <aw-0p_i1ygM38gyY@nvishwa1-desk>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-6-matthew.brost@intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201234915.3305331-6-matthew.brost@intel.com>
X-ClientProxiedBy: SJ0PR03CA0182.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::7) To MN2PR11MB4677.namprd11.prod.outlook.com
 (2603:10b6:208:24e::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR11MB4677:EE_|CH0PR11MB5236:EE_
X-MS-Office365-Filtering-Correlation-Id: 53fa9bdf-5ab5-405c-9a80-08df5039f8b7
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|10067099003|56012099006|261022075727099003|261026140227099003|261026135527099003|261026121527099003|261026130827099003|261022105027099003|261021130227099003|261021133027099003|261022113327099003|261021135927099003|261021121427099003|261021123027099003|261022115727099003|261102123227099003|261028144727099003|261009223327099003|261009221227099003|261009220027099003|261009223027099003|261009221727099003|11063799006|4143699003|5023799004|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: U6eF0WK+nCdbgrsETQ0A7vorGEcvKwP3qUPhqn+5X2qGXFt2bmKRlGAh3XJ6WCnvNj0tzW4Vn1agzP1F/x7HOpwvwOTE2PNpZgy5MawzpoLNGcCrn5keRj6SKh8H2JGf4KqugMPfqtmm42LmO+lsI2B3Pf8Uje6bMeDbbG6hGA19D25sAPNiQymKtBiprIc/4+L6s/GwR1V4RbgUKLvVXhIxqrJczgsZBuwuP8PoV0gaeYTZo/xjTGFPOj9U/MBbfBqMMTwkQ+OVNg4Fp1aWl05fA83yC7G1N8ScTORP/rWG1P0ykZsnW0PuVc037ykLOrjna4HZDBhcP2FN56wdFi5vbBnAIqyu5+S0Eb9Ld0aD0BOyrkRETabJlTt00NYvanOpAKEjZR6K/jWNKkGfJBfe6OT8RdZQRni8TNJlh6nx5wBOfdIhWhawcoGVlE49DCYQj7vK+3lsUm0U7DwGSLwPFUEcvUdmTG1DCudT6MHlD2fviQdAABUho+McPRYqAYqpo8c46jdlG8zumdKp9cYvYH+lOR4a2y3vqVa+bPpAt/0cyEvdDovWGkLOspNza1Y37wd+2n3yrr0hHTDSGC5Vc+uuo5yzv8gwe445TB8K/urBtGD6rO9cI4X0lPfqJXuVefBYqQaWQK7F8PgbrK78wFqBUFZ/NiTN20pVOYY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR11MB4677.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261026135527099003)(261026121527099003)(261026130827099003)(261022105027099003)(261021130227099003)(261021133027099003)(261022113327099003)(261021135927099003)(261021121427099003)(261021123027099003)(261022115727099003)(261102123227099003)(261028144727099003)(261009223327099003)(261009221227099003)(261009220027099003)(261009223027099003)(261009221727099003)(11063799006)(4143699003)(5023799004)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?3E2Cin6dMj8A/7XZMZG//QF+XLVT7aq2bTLwj6AkGnqXzxq7U+k8aWdjFa?=
 =?iso-8859-1?Q?vpZrjJSLDXg5F1e+9gQeDKu9pgCYObD7lOmnxeipmXmoA9WXdaHaZrLo2u?=
 =?iso-8859-1?Q?7JBSPgJLi9SYCW1PAALRp3bKTNmSQoxjqzePq2vLpX51VZ3XMh2kAUTHg1?=
 =?iso-8859-1?Q?2ATwGIbupFzb2mn9xp28saFlEcsQQFXkXB00BPoi1wZ8cHWD4pR5fqUjyU?=
 =?iso-8859-1?Q?Ml3CS6XCU+Rb8hwnqiLCcIY0n2g7mbdPn1A9cOQNS/Olt8ltotTRkCGwk1?=
 =?iso-8859-1?Q?IgkMtc42MczQjV9ibMLf5F8ZdhLAEnruihzlBot3144wgLQoszonX2vn+N?=
 =?iso-8859-1?Q?U824uIuoRgn8jbmTsL6nAXEPCTQQ4KzkITZh5GtJVaGR1z4c/8KhFahHM2?=
 =?iso-8859-1?Q?G4KqflwiE0OQKWzKuFLjs2H/YNYI5d8YJEDs1WYt9NnaHBXgA+5usekW+O?=
 =?iso-8859-1?Q?mkQL+MJT0vJwDEVh3je4JXdYtPiIQ0fh0Xmz6CG5iQBKLfjCxkL7kBWkNQ?=
 =?iso-8859-1?Q?I8dQ8atWmXeQ/NPWc7bvau7QaFstEobkSIkd0DgGN5xgMkWXtg4GXhEqYF?=
 =?iso-8859-1?Q?KdocpXK1eNsVeRddcsbgVm4eRN7J2sVKZhL/vAzUywXL0TJT2Vn0BQspBW?=
 =?iso-8859-1?Q?NjZziU8UOaNDQ6ZgKE8DsJxU23O9dCvIVwYM9bhtsYi8Iq8j/C4RnHmxTV?=
 =?iso-8859-1?Q?vK0ypgfM8XY76Z17K5czyql7BwrdFnf/Z84k//VMebbHb3W0XAs1JUcAXM?=
 =?iso-8859-1?Q?5fxn6Qdf7s6DIuy8+3DjZP6gOnPzxT2jrg7n7wZs2UaqgHYliIU430VP3d?=
 =?iso-8859-1?Q?mwT0p/W1sKEMwZfOCR7ynTDyQAfCBt4pNjNJlGbMjKi95pdBhW6ln9/J7O?=
 =?iso-8859-1?Q?0QD4mB3YiO/coICvAZlaqMwZPifRPmk91HnCOUXg3KhcnRrdUyZ/Fn9SO8?=
 =?iso-8859-1?Q?eD+yZC3MuCfvxcuNl7w2QFUkS8b2oyrhvM+0nkoA1hQeKHGLM8LMidZTkO?=
 =?iso-8859-1?Q?l8yu/60ieZ84OMGaELd0B5DGfJ4N0bMTWCREUGb52h2VWSvpdoe9xRX5or?=
 =?iso-8859-1?Q?9cdeEV7uDgNF1bC7IIo1m5rW0eKIZr1vm23Jf3X3M7MnxrmKhy6mL+AWh/?=
 =?iso-8859-1?Q?LIo1MhU/mKUux3PEIftYXVqmoS9PU2KYxbKC0K8tC5f4InPwv3oPovn06o?=
 =?iso-8859-1?Q?Uu6MxyDh10xfQN1Zat71qk4NhdctcIHFVtsRAgh7/YsCosxUGgNHMbGJVM?=
 =?iso-8859-1?Q?Dv2b/Oa7QmAWEN7BOpsafWneiT4oXJI/MSyqFZHdTfeA8jq4R/HxC6JSsm?=
 =?iso-8859-1?Q?pqndGs8ymwKIT1gYgTg7eCZrlM9cVepk7pnRRo4Z/5LivNho4e3c6V5NR4?=
 =?iso-8859-1?Q?5/3/Ru88LnaitmHWMeh9Jc5Rn9PftiKGGEg0g57yOKYey3Wdyr+NW3sUtc?=
 =?iso-8859-1?Q?ODb4mRnZIUiLPvnnTpWYhn7jTHef+wDtHDKaKUuiK1tG+DlQYzJGpBTsgp?=
 =?iso-8859-1?Q?j5TWSNnz959yeSIwwCl3EA4o5eBgAWmNhGfgW6wytDCG9XMHEwtVdXGIGH?=
 =?iso-8859-1?Q?b/JbnZWwKL6QDDxku//eAcWwktrd/vEQ9de2wudL0JCPzUTpHUctqsjOjj?=
 =?iso-8859-1?Q?r5/GiqQA9Pjh9FpND8GU7X76ic3Vz2fhaIgY90ZPQmCCZPACueAj/M0tVR?=
 =?iso-8859-1?Q?iKIp95Ub7Nbi+IaNr3DRQLJcQ9zKOjziRbz7bERwmmKsCLFgPPP2TigAvD?=
 =?iso-8859-1?Q?kNxiTCdc3XmJ3w2sueDMZNwbwG5P4PA2B8iC8GvaW2B7glaW5QkBOeMu9n?=
 =?iso-8859-1?Q?IcnrrL/3/W4J8Pl2686b2pjtyEjhVPSUpaoQHQfO4DYkG1n82Sag?=
X-Exchange-RoutingPolicyChecked: CyeMfeo+wcMPTiUFpd7BiBCFWbpi5hKJG8bUkUmzAV0sR+CblIwUjgnV4/lqLEObvMSMpPyi+kPa1O74AToLYoncv2wcfxsa2VSzr/zcL0uEnAWoqkgim/Vv8+fkvSXz7rUKdt3d92/lUt5+hQLse57L8Nc4rtHxuLAKepCvOMYtjHkJ/wr8F+T3wLdLBM4cclMhCt1aYbPGm3OyUPGyC5yHi5XnuwY9ATgp7Bo1XT8mdfRaqIsNTww+PFaA4oBRZ1KK5oPgoRbyfEA8QpyIdZo+MRw/QnWFK3rGaI2JM6Y89ONNC03MESNm0ScbQKOMK7Svq7sylwkQinC13LIHfg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 53fa9bdf-5ab5-405c-9a80-08df5039f8b7
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4677.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:03:22.8683 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O4NHFq65ZGXmW6Z/6M5vFRzZ6aTaZ2W/2DsxQxccU+Sz+qbtv9LQ65EzffG0FQFo8UHgVpKxlQNwYrjmBmJcdCI7pxovebDQn1IVZ8/vGh08act8U6OYF50y1jZF2I6C
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR11MB5236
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

On Tue, Dec 01, 2026 at 03:48:47PM -0800, Matthew Brost wrote:
>Add infrastructure to let a driver re-back an already-resident BO with
>fresh pages (e.g. at a more beneficial order) by reusing the normal move
>machinery.
>
>Add ctx->defrag, which makes ttm_bo_validate() skip the "current
>resource already compatible" short-circuit so a move is forced even when
>placement is unchanged. In ttm_bo_handle_move_mem(), when defragging a
>populated BO, stash the old tt, create and populate a fresh one
>(allocating new backing), and hand the old tt to the driver move
>callback via bo->defrag_old_tt for copying. On success the old tt is
>unpopulated and freed; if populate or the move fails, the freshly
>allocated backing is discharged and the BO is restored to its original
>tt and placement.
>
>The old tt is handed off through bo->defrag_old_tt (reservation-lock
>protected) rather than the operation context. The pointer describes BO
>state for the duration of the move, so keeping it on the buffer object
>is better layering and lets ttm_bo_move_accel_cleanup() pick it up.
>
>Because a defrag move commonly fails (beneficial-order pages are often
>unavailable) and then leaves the BO untouched on its original backing,
>defer ttm_bo_unmap_virtual() for the defrag case until the new backing
>has been populated and the move is about to commit. Ordinary moves still
>unmap up front. This avoids needlessly zapping and refaulting every
>userspace mapping on the common failure path where nothing moved.
>
>Teach ttm_bo_move_accel_cleanup()'s ghost path about defrag: instead of
>tearing the move's source tt down synchronously, hand bo->defrag_old_tt
>to the ghost object so it is kept populated until the copy fence signals
>and then unbound and destroyed asynchronously, while the BO keeps its
>new tt. This lets a driver pipeline defrag teardown behind the GPU copy
>rather than blocking on it.
>
>This is driver-opt-in and a no-op unless ctx->defrag is set.
>
>v4:
> - Single unmap (Niranjana)
> - Warn on defrag_old_tt in TTM memcpy (Niranjana)
> - comment around -ENOMEM in ttm_pool_iter_lower_order (Niranjana)
> - warn on defrag in ttm_bo_bounce_temp_buffer (Niranjana)
>
>Cc: Carlos Santa <carlos.santa@intel.com>
>Cc: Ryan Neph <ryanneph@google.com>
>Cc: Natalie Vock <nat@pixelcluster.dev>
>Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
>Cc: Matthew Auld <matthew.auld@intel.com>
>Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
>Cc: Maxime Ripard <mripard@kernel.org>
>Cc: Thomas Zimmermann <tzimmermann@suse.de>
>Cc: David Airlie <airlied@gmail.com>
>Cc: Simona Vetter <simona@ffwll.ch>
>Cc: dri-devel@lists.freedesktop.org
>Cc: linux-kernel@vger.kernel.org
>Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>Assisted-by: LLM
>Signed-off-by: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>

>---
> drivers/gpu/drm/ttm/ttm_bo.c      | 90 ++++++++++++++++++++++++++++---
> drivers/gpu/drm/ttm/ttm_bo_util.c | 18 +++++--
> drivers/gpu/drm/ttm/ttm_pool.c    | 10 +++-
> include/drm/ttm/ttm_bo.h          | 17 ++++++
> 4 files changed, 123 insertions(+), 12 deletions(-)
>
>diff --git a/drivers/gpu/drm/ttm/ttm_bo.c b/drivers/gpu/drm/ttm/ttm_bo.c
>index 53c68e29ebc2..a32b78c80989 100644
>--- a/drivers/gpu/drm/ttm/ttm_bo.c
>+++ b/drivers/gpu/drm/ttm/ttm_bo.c
>@@ -125,49 +125,119 @@ static int ttm_bo_handle_move_mem(struct ttm_buffer_object *bo,
> {
> 	struct ttm_device *bdev = bo->bdev;
> 	bool old_use_tt, new_use_tt;
>+	bool defrag;
> 	int ret;
>
> 	old_use_tt = !bo->resource || ttm_manager_type(bdev, bo->resource->mem_type)->use_tt;
> 	new_use_tt = ttm_manager_type(bdev, mem->mem_type)->use_tt;
>
>-	ttm_bo_unmap_virtual(bo);
>+	/*
>+	 * Only the BO that is the actual defrag target (moved in place via
>+	 * ttm_bo_validate(), evict == false) is being defragmented. The same
>+	 * ctx->defrag is threaded into evictions triggered while allocating
>+	 * that target's new backing (ttm_bo_evict_alloc()), so guard against
>+	 * an unrelated victim BO (evict == true) being misclassified as a
>+	 * defrag move and needlessly reallocating its backing.
>+	 */
>+	defrag = ctx->defrag && !evict && new_use_tt && bo->ttm &&
>+		 ttm_tt_is_populated(bo->ttm);
>
> 	/*
> 	 * Create and bind a ttm if required.
> 	 */
>
> 	if (new_use_tt) {
>+		struct ttm_tt *defrag_old_tt = NULL;
>+
>+		/*
>+		 * For a defrag move, stash the current populated tt and force a
>+		 * fresh one to be created and populated (at beneficial order).
>+		 * The old tt is handed to the driver move callback to copy the
>+		 * contents from, and freed once the move completes.
>+		 */
>+		if (defrag) {
>+			defrag_old_tt = bo->ttm;
>+			bo->ttm = NULL;
>+		}
>+
> 		/* Zero init the new TTM structure if the old location should
> 		 * have used one as well.
> 		 */
>-		ret = ttm_tt_create(bo, old_use_tt);
>-		if (ret)
>+		ret = ttm_tt_create(bo, old_use_tt && !defrag_old_tt);
>+		if (ret) {
>+			if (defrag_old_tt)
>+				bo->ttm = defrag_old_tt;
> 			goto out_err;
>+		}
>
>-		if (mem->mem_type != TTM_PL_SYSTEM) {
>+		if (defrag_old_tt || mem->mem_type != TTM_PL_SYSTEM) {
> 			ret = ttm_bo_populate(bo, ctx);
>-			if (ret)
>+			if (ret) {
>+				/*
>+				 * Discharge the freshly allocated backing and
>+				 * leave the BO on its original tt/placement.
>+				 */
>+				if (defrag_old_tt) {
>+					ttm_tt_destroy(bo->bdev, bo->ttm);
>+					bo->ttm = defrag_old_tt;
>+				}
> 				goto out_err;
>+			}
> 		}
>+
>+		bo->defrag_old_tt = defrag_old_tt;
> 	}
>
> 	ret = dma_resv_reserve_fences(bo->base.resv, 1);
> 	if (ret)
> 		goto out_err;
>
>+	/*
>+	 * Only tear down mappings after populate succeeds, as population can
>+	 * commonly fail during defragmentation moves.
>+	 */
>+	ttm_bo_unmap_virtual(bo);
>+
> 	ret = bdev->funcs->move(bo, evict, ctx, mem, hop);
> 	if (ret) {
>-		if (ret == -EMULTIHOP)
>+		if (ret == -EMULTIHOP) {
>+			/*
>+			 * A defrag move targets the BO's current placement and
>+			 * must complete in a single hop. A driver requesting a
>+			 * bounce here is unsupported: restore the original
>+			 * backing and fail the defrag rather than retrying the
>+			 * multihop with ctx->defrag still set, which would
>+			 * misclassify the bounce as another defrag move and
>+			 * overwrite/leak bo->defrag_old_tt.
>+			 */
>+			if (unlikely(defrag)) {
>+				WARN_ON_ONCE(1);
>+				ret = -EINVAL;
>+				goto out_err;
>+			}
> 			return ret;
>+		}
> 		goto out_err;
> 	}
>
>+	if (bo->defrag_old_tt) {
>+		ttm_tt_unpopulate(bo->bdev, bo->defrag_old_tt);
>+		ttm_tt_destroy(bo->bdev, bo->defrag_old_tt);
>+		bo->defrag_old_tt = NULL;
>+	}
>+
> 	ctx->bytes_moved += bo->base.size;
> 	return 0;
>
> out_err:
>-	if (!old_use_tt)
>+	if (bo->defrag_old_tt) {
>+		/* Failed defrag move: restore the original backing. */
> 		ttm_bo_tt_destroy(bo);
>+		bo->ttm = bo->defrag_old_tt;
>+		bo->defrag_old_tt = NULL;
>+	} else if (!old_use_tt) {
>+		ttm_bo_tt_destroy(bo);
>+	}
>
> 	return ret;
> }
>@@ -339,6 +409,10 @@ static int ttm_bo_bounce_temp_buffer(struct ttm_buffer_object *bo,
> 	struct ttm_resource *hop_mem;
> 	int ret;
>
>+	/* We shouldn't be bouncing temp buffers during a defrag */
>+	if (WARN_ON(ctx->defrag))
>+		return -EINVAL;
>+
> 	hop_placement.num_placement = 1;
> 	hop_placement.placement = hop;
>
>@@ -1090,7 +1164,7 @@ int ttm_bo_validate(struct ttm_buffer_object *bo,
> 	force_space = false;
> 	do {
> 		/* Check whether we need to move buffer. */
>-		if (bo->resource &&
>+		if (bo->resource && !ctx->defrag &&
> 		    ttm_resource_compatible(bo->resource, placement,
> 					    force_space))
> 			return 0;
>diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_bo_util.c
>index 8c5de3a0506f..21a25048d64d 100644
>--- a/drivers/gpu/drm/ttm/ttm_bo_util.c
>+++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
>@@ -161,7 +161,7 @@ int ttm_bo_move_memcpy(struct ttm_buffer_object *bo,
> 	bool clear;
> 	int ret = 0;
>
>-	if (WARN_ON(!src_mem))
>+	if (WARN_ON(!src_mem) || WARN_ON(bo->defrag_old_tt))
> 		return -EINVAL;
>
> 	src_man = ttm_manager_type(bdev, src_mem->mem_type);
>@@ -653,10 +653,22 @@ static int ttm_bo_move_to_ghost(struct ttm_buffer_object *bo,
> 	 * bo to be unbound and destroyed.
> 	 */
>
>-	if (dst_use_tt)
>+	if (bo->defrag_old_tt) {
>+		/*
>+		 * Defrag move: @bo already points at the freshly allocated,
>+		 * beneficial-order tt that the move copied into. Hand the old
>+		 * tt (the move's source) to the ghost so it is kept populated
>+		 * until @fence signals and then unbound and destroyed, instead
>+		 * of being torn down synchronously. @bo keeps its new tt.
>+		 */
>+		ghost_obj->ttm = bo->defrag_old_tt;
>+		ghost_obj->defrag_old_tt = NULL;
>+		bo->defrag_old_tt = NULL;
>+	} else if (dst_use_tt) {
> 		ghost_obj->ttm = NULL;
>-	else
>+	} else {
> 		bo->ttm = NULL;
>+	}
>
> 	dma_resv_unlock(&ghost_obj->base._resv);
> 	ttm_bo_put(ghost_obj);
>diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
>index 5b0a21a1f0c2..0480d5f58069 100644
>--- a/drivers/gpu/drm/ttm/ttm_pool.c
>+++ b/drivers/gpu/drm/ttm/ttm_pool.c
>@@ -875,9 +875,17 @@ static int ttm_pool_iter_lower_order(struct ttm_pool_alloc_iter *it)
> 	 * pages. Record it so the driver can later try to defragment the object
> 	 * back to beneficial order.
> 	 */
>-	if (it->beneficial_order && it->order == it->beneficial_order)
>+	if (it->beneficial_order && it->order == it->beneficial_order) {
> 		it->tt->page_flags |= TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
>
>+		/*
>+		 * If we are defragmenting, we only want beneficial_order, so
>+		 * any failure is treated as -ENOMEM.
>+		 */
>+		if (it->ctx->defrag)
>+			return -ENOMEM;
>+	}
>+
> 	it->order--;
> 	it->page_caching = it->tt->caching;
> 	it->allow_pools = true;
>diff --git a/include/drm/ttm/ttm_bo.h b/include/drm/ttm/ttm_bo.h
>index cd3d3980dbce..c5205b8e8f10 100644
>--- a/include/drm/ttm/ttm_bo.h
>+++ b/include/drm/ttm/ttm_bo.h
>@@ -135,6 +135,16 @@ struct ttm_buffer_object {
> 	 * reservation lock.
> 	 */
> 	struct sg_table *sg;
>+
>+	/**
>+	 * @defrag_old_tt: Used internally during a defrag move to hand the BO's
>+	 * previous, populated struct ttm_tt to the driver's move callback so
>+	 * that it can copy the contents into the freshly allocated
>+	 * beneficial-order backing. Set by TTM, consumed by the driver; the old
>+	 * tt is freed (or restored on failure) by TTM once the move completes.
>+	 * Protected by the reservation lock.
>+	 */
>+	struct ttm_tt *defrag_old_tt;
> };
>
> #define TTM_BO_MAP_IOMEM_MASK 0x80
>@@ -194,6 +204,13 @@ struct ttm_operation_ctx {
> 	 * reclaim/compaction before falling back to a smaller order anyway.
> 	 */
> 	bool beneficial_reclaim_backoff;
>+	/**
>+	 * @defrag: Defragmentation pass. Attempt a move even when the bo's
>+	 * current resource is already compatible with the requested placement,
>+	 * so that the backing store can be reallocated at the pool's beneficial
>+	 * order.
>+	 */
>+	bool defrag;
> 	/**
> 	 * @resv: Reservation object to be used together with
> 	 * @allow_res_evict.
>-- 
>2.34.1
>
