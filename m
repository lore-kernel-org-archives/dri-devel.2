Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AB7606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hiIcXKeR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3796910E03B;
	Mon, 30 Nov 2026 18:02:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 94BF710E03B;
 Mon, 30 Nov 2026 18:02:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796061762; x=1827597762;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=z0IKeidkzot3BL9nryODvqcdks80xOhITp4sUkv9e+w=;
 b=hiIcXKeRSkV6mSsCVv2QrXY4xtdNuOpTRZDOjv6T9v5oIn7xTHQWrtNo
 cJDcJmIgqu9m5ENAWTW8r8TpQbZxdzIHrZcRT0pEI3+yFxzSYL2sjpFqJ
 OBzwrX8Ceg7zHKeLTeTh1GeX5NsyDaTTwXu18fBvJmaFlVfTVe35uKt1/
 ZurwDwNP6AI70D47XNF9YL6+X0nIIWNsNUKv4m9vz3bgHEfx926wmPadz
 LaNqM5BMfq1u/f4wFtt3j8Oje7JKAcQC/GY8s71Py7NUBtwQq6rlAs18T
 +omtZMlrU7CdWZC/7UmT77NPwsxLWbml4a82+Ue7zP3kGRQjqd2Dj9QYP w==;
X-CSE-ConnectionGUID: z+oqVBxZQYKyO+3uUQ5SjQ==
X-CSE-MsgGUID: I4NI/rnHTvCWH+ZyVcaPIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4911997"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4911997"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 10:02:41 -0800
X-CSE-ConnectionGUID: jW+YWvYZRiGQr9Y0iTJqLQ==
X-CSE-MsgGUID: BfrDWNycRpGqzvF3WHZqjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="12986193"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 10:02:41 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 10:02:40 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 10:02:40 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.28) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 10:02:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xN3GYZn8B7Z0fjpyR3y4YkmibqflAKDqb/Bc1pV+PlkTUnwLoJC1yvpOvWt1r4nHuRsZ9VokCn9kNF8Sz1FAvnyfA7D9Gjaun6lqAI8ueJO78wN78b61IBvLvOBWAh1NvINp3HPOw3Iwl/ZQdhgpzMHzYNIUsARkUu71rireXgskZ6Pw5rBhhlVzHHMeM5vCvDyeJ1OMPtV7JaXBrYnwoN6+S85ox1TwwXuwejPLHAmBOmwQHcATYvFLbhT3T2zt13ViFHxWBkbg8izhc9w70WZ2vWfIDP5ZNrr+WWBb6o9TkoemUPbm95rC34pVcK8bupNw05whANmvZUcOQETCjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z0IKeidkzot3BL9nryODvqcdks80xOhITp4sUkv9e+w=;
 b=w69fZ6Wz+2fKFW5zGr/t4HRolqG6I6vN/LDWUqYYnVYkyG0ow0YMDA/+f89M1lO/CXW5ZPjqrUi1Vz5iNoRQHqbalT3OwpO21ybkwxOgFZcHqpvT0LvCC4HiuYLGwN6WBOqvIsNPXuiiEw2dadovoGIdI098YE9JGB+pHVBa2Rzpkzf8dc04NGS9G+ZTU4E0AYqK7A8rWlb/2TyZ4A2LPMB30iKvWNGE8Mpn2qIxPDHOk4pfGs80Mtzp4ENAXz6YFICkoBQiWI4g0lDV6k6Np3C4XICkwWeOB7SrHy7hJpFaLXnnzhYeAdkjZ5bK9UlqPdCx6dvZJC3SqBeRnXHFLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 LY0PR11MB977861.namprd11.prod.outlook.com (2603:10b6:404:234::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 18:02:36 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 18:02:36 +0000
Date: Mon, 30 Nov 2026 13:02:32 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: "Tauro, Riana" <riana.tauro@intel.com>
CC: <dri-devel@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>, Jakub Kicinski
 <kuba@kernel.org>, Raag Jadav <raag.jadav@intel.com>, Zack McKevitt
 <zachary.mckevitt@oss.qualcomm.com>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Subject: Re: [PATCH v6 2/3] drm/ras: Add retired-pages node type
Message-ID: <aw26ODrmhvnQCFvh@intel.com>
References: <20261127181750.806528-5-rodrigo.vivi@intel.com>
 <20261127181750.806528-7-rodrigo.vivi@intel.com>
 <1e8c579a-f07a-49e5-b8b0-9c5106d8f5c6@intel.com>
 <aw17jA57B1rGrGPX@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw17jA57B1rGrGPX@intel.com>
X-ClientProxiedBy: SJ0PR13CA0147.namprd13.prod.outlook.com
 (2603:10b6:a03:2c6::32) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|LY0PR11MB977861:EE_
X-MS-Office365-Filtering-Correlation-Id: e6a56efb-d713-4a60-b5da-08df4f0c1d2b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261026140227099003|261026121527099003|261022075727099003|261102123227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261102130727099003|261009220027099003|261009223027099003|261009221227099003|261009221727099003|261009223327099003|22082099003|18002099003|5023799004|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: d1l9Uu/yNg5k0rhqT73tcObJXf/2HaFpiGYUySCmNFtorxnP3sGO2JOg4yZpJSLyqqeZq4ZvAGTGAU7w3MwbfrMQPsSB7adNslAmeaMevzsb0ehPiws4X2jOjSwOJSQDFJH2wpixsE3bNXenayfiKR02L6oMPRUgZ3VimQAosJfAIUNAHPAm3X07wW6j55FGzDOmsGYSzjePkiFJyac3xYhJpK04B/57recJL0SYUFmifhnxlfWSxAPybgiSbxNp1Intd935Bkqfk3Pmi7i/eslZrkLlziLf9tsaMjGndQJ7HReszU/NPzTo/CYlmu1/0SuOuO1zwrY0xD+Kn2Rlp4muDqY65s30aMzfdFFZx9cWtfvEWrr+nmQ8Yfo8UK9+hZE5t9wYLzI/4yqSHvEM8Vf0D2lp1PuCGVR8T293bKcexnl/p1uzg2PdYP+iTMcaOoCzWpZRd/hX0L7CXwTnChJtSJ/UuGOuFwx6czaHqi5Ft8Euw9iwLCY87Sj6BgZANtbbcCYGdKRdP4A/nMm94EiR8HLPAWhYgHBlhAk9kUf6BmqS+twE97A8VBUCk/xVwd40N9jMeU+AzkXwNFg7UEReyhfVFSo+QUhJP1+d3ABNtaaA2kzcODfbdfZftKLx
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261026140227099003)(261026121527099003)(261022075727099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102130727099003)(261009220027099003)(261009223027099003)(261009221227099003)(261009221727099003)(261009223327099003)(22082099003)(18002099003)(5023799004)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?O0HOpEkvcIP+ceF4cZZEkWcaYVMHTp8CizkFC8Y3dq8i7ic/5PrpX5JPy1Jl?=
 =?us-ascii?Q?TwJnogv+5hqsTVALJXn53w1HoK2AVXGDQGoAZyw2qApA7p4nDLrbe/ZGoaBz?=
 =?us-ascii?Q?hEz534dmbqyGSAVkxZiquTXGknRbSL4lvcYUvBTjqu0eNQKFYSlFZ5zM91CN?=
 =?us-ascii?Q?PNL+IMkyBzRsNCepmw8z6NKnhzkG20XZ5U8Ntsn6YrOYBpRJtzWcz6/VmO8m?=
 =?us-ascii?Q?QX5mDUJZzp+5SdqrAl4xFlxdTUb5BLy+c4eYHXu0YbQH8UOEFtqDsDC6ZHwE?=
 =?us-ascii?Q?1c+MUttDplcebR2DTNYxA3Dv6FzZEWyubIWsflmAIEW20hA/fK71GVkTpOnX?=
 =?us-ascii?Q?JaozDHNWa3Mme1gUsCsf6Pazl9Y2DlUZyeByA7Q+4ha0PSw6+fv0c20/UOiG?=
 =?us-ascii?Q?i2a9Yyw9R+s7iSrmbbuJwfMKiv6WFq5WOv83JvmOcxxM4Qy+h7jh35qGSNPq?=
 =?us-ascii?Q?AgL8Zw7Q6bkRAsMhjLzXHyhiWyp3kMvHHfPfzfq1GdsV5yQwsl0/IvgcgRKM?=
 =?us-ascii?Q?7EPro96LvLDXBqNVMC3v7Uzfz8u6RfzHbEIM5/ouBTc9cvGF6AP8PLSJicue?=
 =?us-ascii?Q?8P3Z/KXnetpSEtGevGZ6An7pdVUKV20zcI7BET4BhT3VfimquNlLeqELP+r0?=
 =?us-ascii?Q?pnDDH42hNunst+vJjrSvrBZB2JENdnZk51PJdjungdt+Pvh83XKQ+/W8DEO4?=
 =?us-ascii?Q?QGqKNSgFZJZpX2nx/KcnXfxJlGI4Gh1OWvaJhNBwtScL9VlP+hsppgcccQfs?=
 =?us-ascii?Q?Kk6Ai4QFvgdJjApke9+by/87XbpMVTS+EvvGiBH+Jcj6tcDH6VAGi4i1nqiy?=
 =?us-ascii?Q?UlK2PsRe09EuX2q5t9tOdv+jrrBqIECFxGvP482uIOA0zGtcoT9PBKUi9YAN?=
 =?us-ascii?Q?B09YLHIQneXLBEvTP5TzBBkiWbzDHURfDBCEmLjIGhQ3K7mh1q2HSa1ddAKz?=
 =?us-ascii?Q?JwLnvRGjXFQk8WkmOe45dNxNpldzzWMrVhozwz8MVAPNZSE2W8oyfrB+cYWi?=
 =?us-ascii?Q?kPdva7xSe28kWJx3a3iUA3Y05RbmwNpBuV6kl0oe14n+BBchPQNqIAcrDxLc?=
 =?us-ascii?Q?FsXQGMDwvVz0KIAfWwUK/O3Bjg7cjwhSAEr+Ng8Rx23XhDS80JqLds9r2Q1/?=
 =?us-ascii?Q?4UFYHEGbrtJfxM/NgcftnnfTaf91VfhJI57eBYuDivzoqST09je2pIbt6mSI?=
 =?us-ascii?Q?tdI4jKJ+4CcFbrhIGosc52F7O3Fg0a2peMToH6J6kPJ2pZ3I3JbB1XLrebqd?=
 =?us-ascii?Q?U0Cee9WXFrT1MZ1fifx6V1O1wOU5rk/wI/vye6ZIWzlwQT4N3yapWvdFnCp/?=
 =?us-ascii?Q?tg2CSXhaBm3KNd14ufV+guLGm+O6hh99xj0dvlOGrmYW9xbeWCD1uEpI/8ns?=
 =?us-ascii?Q?xhz7xrBQhCG0DW4OAWIVpEsCivOKucSnPnrDOeOdpdqje2nrxIvWDuNM1W7P?=
 =?us-ascii?Q?H28hEOmr02g3aE7r8l9LhXBC4WPdrff6Eh0arZK4oF5UQ+UnA1KP0Euy/RtI?=
 =?us-ascii?Q?sonWBOjFxsBt15JNjoVkcc2E5p4S3MgWwXzeAS7YKAh6W9ENlkD3DvvFN6dh?=
 =?us-ascii?Q?6F1LxGwFqYwi3HNpf4OhJ1G6Xp0Z7499N1c+ZW1QVG616Cy8KYyBqfZKvHiJ?=
 =?us-ascii?Q?ccekPfj80JKmodAHgLhrTm+3qc1b0tMYLqY/lXsU8nmFSYfIjwtFEI8jfRmq?=
 =?us-ascii?Q?OGgCriJti92Y5RV7YG4vQEVnfVcQRLuC6bCTFmYraEY1Cp5NvtlN4HZGzkz9?=
 =?us-ascii?Q?IVVAKVmEng=3D=3D?=
X-Exchange-RoutingPolicyChecked: l/5OXHEqTZ5j6nmTEiAIBiw+A/xbTQGOyQMCutJQvrrtESnTAQvXlYYA630pkqjdtJycAEXb2JM5Qh3k+SBHpp8Mt4cIaARPgeWbAeWbud6DzJhh8wWCkLpL0Qi4Gs0QbYKJL2QnJ7/PE9DC6qESKXBD8I6ZpmbCc8IECBOcyBalRcGb5cOah70V8kEWwUtYA1DZM8mryQv6IxDdGFux99lyKdmWN4XgKr6yMZCKXvK4/hWU2zcSFaD54MNt0q5NNiMaJAfpefwnVlkIyykFR1r5dz+t5U6oBdvgqjHZVux7a/zHYHqF2EeesNbfS8pozXLBjgi91aBfz2tfx39TCQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: e6a56efb-d713-4a60-b5da-08df4f0c1d2b
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:02:36.0467 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5EWX8CwES+v8eYNaDV/Kau8lPX9qyuT67P/QKOT2G5PYYVjvzIIKZOFp3T2vyWL2VQMIFOZVD7o+LBwiDo/l1w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR11MB977861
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 08:35:08AM -0500, Rodrigo Vivi wrote:
> On Mon, Nov 30, 2026 at 10:39:33AM +0530, Tauro, Riana wrote:
> > 
> > On 27-11-2026 23:47, Rodrigo Vivi wrote:
> > > From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
> > > 
> > > Add a retired-pages node type to drm-ras so drivers can report the
> > > memory pages they have taken out of service, with two operations:
> > > 
> > >   - get-retired-pages: dump one entry per page with its address, size
> > >     and status (retired, pending or failed). The list is read once, when
> > >     the dump starts.
> > >   - get-retired-pages-info: return the maximum number of pages that can
> > >     be retired.
> > > 
> > > v3 (Rodrigo+LLM):
> > >   - Split the drm-ras core from the xe user.
> > >   - Flatten the page attributes and name the node type retired-pages
> > >     instead of retired-resources, avoiding the over-wrapping
> > >     anti-pattern pointed out by Jakub: the type-specific nest and the
> > >     resource-type enum are gone.
> > >   - Use uint for address, size and max-pages, no pad (Jakub).
> > >   - Start the status enum at 1.
> > >   - Move max-pages to its own do operation instead of a leading dump
> > >     entry.
> > >   - Set NLM_F_DUMP_INTR from a driver generation counter.
> > >   - Report unknown node IDs with NL_SET_BAD_ATTR.
> > >   - Removed deprecated Assisted-by tag.
> > > 
> > > v4 (Rodrigo+LLM):
> > >   - Check the dump consistency once a page message is filled (Sashiko),
> > >     and on the final NLMSG_DONE (local Sashiko), so NLM_F_DUMP_INTR is
> > >     not lost.
> > >   - Make the error-counter operations reject other node types (Sashiko).
> > >   - Hold a node reference in the new handlers (local Sashiko).
> > >   - Rebase on the telemetry node type, moving the type check of its
> > >     handlers into drm_ras_node_get().
> > > 
> > > v5 (Rodrigo+LLM):
> > >   - Split the node and callback checks in the clear-error-counter doit,
> > >     and write the new handlers like the error-counter ones, with
> > >     put_node labels and an inline dump loop, for consistency (Riana).
> > >   - Drop node-id from the dump entries (Riana).
> > > 
> > > v6 (Rodrigo+LLM):
> > >   - Take a snapshot of the retired pages when the dump starts, instead of
> > >     asking the driver for each page, so large lists are dumped in linear
> > >     time. The snapshot is consistent, so NLM_F_DUMP_INTR and the
> > >     generation counter are gone (Riana).
> > >   - Move the type check of drm_ras_node_get() to its own patch (Riana).
> > >   - Let drm-ras own the snapshot array, which drivers fill with
> > >     drm_ras_retired_pages_add(), and do not sort it (Riana).
> > >   - Pass the info to the driver in a struct, so it can grow, and drop
> > >     node-id from the get-retired-pages-info reply (Riana).
> > >   - Document each retired-page-status value, which also documents them
> > >     in the uAPI header, and reword the max-pages and info docs (Riana).
> > >   - Name the dump hooks pre/post like the other drm-ras ones, and use
> > >     struct nlattr for the message headers (Riana).
> > 
> > Can you please also add the userspace consumer link in the cover letter?
> 
> The IGT test and tools are already in the cover letter. But also, as we had
> agreed when we put the drm-ras in, ynl tool is already there without any
> modification needed.

Okay, you are right. Sysman and XPU Manager are not considered proper
userspace consumers by the community rules yet, but since we promised to
do better there and move them towards that, besides IGT I also put
together PRs for both and linked them in the v7 cover letter:

https://lore.kernel.org/dri-devel/cover.1796060999.git.rodrigo.vivi@intel.com/T/#t

- Level Zero sysman:
  https://github.com/intel/compute-runtime/pull/1071
- XPU Manager:
  https://github.com/intel/xpumanager/pull/200

Thanks,
Rodrigo.

> 
> > 
> > Thanks
> > Riana
> > 
> > > 
> > > Cc: Jakub Kicinski <kuba@kernel.org>
> > > Cc: Riana Tauro <riana.tauro@intel.com>
> > > Cc: Raag Jadav <raag.jadav@intel.com>
> > > Cc: Zack McKevitt <zachary.mckevitt@oss.qualcomm.com>
> > > Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
> > > Signed-off-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
> > > Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> > > ---
> > >   Documentation/netlink/specs/drm_ras.yaml |  78 ++++++-
> > >   drivers/gpu/drm/drm_ras.c                | 252 ++++++++++++++++++++++-
> > >   drivers/gpu/drm/drm_ras_nl.c             |  26 +++
> > >   drivers/gpu/drm/drm_ras_nl.h             |   6 +
> > >   include/drm/drm_ras.h                    |  68 ++++++
> > >   include/uapi/drm/drm_ras.h               |  34 ++-
> > >   6 files changed, 454 insertions(+), 10 deletions(-)
> > > 
> > > diff --git a/Documentation/netlink/specs/drm_ras.yaml b/Documentation/netlink/specs/drm_ras.yaml
> > > index 0f1ceb705d3d..7cab42685568 100644
> > > --- a/Documentation/netlink/specs/drm_ras.yaml
> > > +++ b/Documentation/netlink/specs/drm_ras.yaml
> > > @@ -16,16 +16,33 @@ definitions:
> > >       type: enum
> > >       name: node-type
> > >       value-start: 1
> > > -    entries: [error-counter, telemetry]
> > > +    entries: [error-counter, telemetry, retired-pages]
> > >       doc: >-
> > >            Type of the node. The error-counter nodes expose reliability counters
> > > -         for a hardware/software component, and telemetry nodes expose an
> > > -         interface for reading and writing telemetry values to a device.
> > > +         for a hardware/software component, telemetry nodes expose an
> > > +         interface for reading and writing telemetry values to a device, and
> > > +         retired-pages nodes list the memory pages that have been taken out
> > > +         of service.
> > >     -
> > >       type: flags
> > >       name: telemetry-field-mode
> > >       entries: [read, write]
> > >       doc: Bitmask of access modes supported by a telemetry field.
> > > +  -
> > > +    type: enum
> > > +    name: retired-page-status
> > > +    value-start: 1
> > > +    doc: Status of a retired page.
> > > +    entries:
> > > +      -
> > > +        name: retired
> > > +        doc: The page is reserved and out of service.
> > > +      -
> > > +        name: pending
> > > +        doc: The retirement is queued, but the reservation is not complete yet.
> > > +      -
> > > +        name: failed
> > > +        doc: The reservation failed, and the page may still be in use.
> > >   attribute-sets:
> > >     -
> > > @@ -140,6 +157,30 @@ attribute-sets:
> > >           doc: >-
> > >                Bitmask of access modes (read/write) supported by the
> > >                telemetry field.
> > > +  -
> > > +    name: retired-page-attrs
> > > +    attributes:
> > > +      -
> > > +        name: node-id
> > > +        type: u32
> > > +        doc: Node ID targeted by this retired pages operation.
> > > +      -
> > > +        name: address
> > > +        type: uint
> > > +        doc: Device address of the retired page.
> > > +      -
> > > +        name: size
> > > +        type: uint
> > > +        doc: Size of the retired page in bytes.
> > > +      -
> > > +        name: status
> > > +        type: u32
> > > +        doc: Retirement status of the page.
> > > +        enum: retired-page-status
> > > +      -
> > > +        name: max-pages
> > > +        type: uint
> > > +        doc: Maximum number of pages that can be retired.
> > >   operations:
> > >     list:
> > > @@ -287,6 +328,37 @@ operations:
> > >               - field
> > >               - field-name
> > >               - mode
> > > +    -
> > > +      name: get-retired-pages
> > > +      doc: >-
> > > +           Retrieve the pages retired on a retired-pages node, one entry per
> > > +           page. The list is read once, when the dump starts.
> > > +      attribute-set: retired-page-attrs
> > > +      flags: [admin-perm]
> > > +      dump:
> > > +        pre: drm-ras-nl-pre-retired-pages
> > > +        post: drm-ras-nl-post-retired-pages
> > > +        request:
> > > +          attributes:
> > > +            - node-id
> > > +        reply:
> > > +          attributes:
> > > +            - address
> > > +            - size
> > > +            - status
> > > +    -
> > > +      name: get-retired-pages-info
> > > +      doc: >-
> > > +           Retrieve the retired pages info of a retired-pages node.
> > > +      attribute-set: retired-page-attrs
> > > +      flags: [admin-perm]
> > > +      do:
> > > +        request:
> > > +          attributes:
> > > +            - node-id
> > > +        reply:
> > > +          attributes:
> > > +            - max-pages
> > >   mcast-groups:
> > >     list:
> > > diff --git a/drivers/gpu/drm/drm_ras.c b/drivers/gpu/drm/drm_ras.c
> > > index 5ae6d0a3b751..618b6a44c95b 100644
> > > --- a/drivers/gpu/drm/drm_ras.c
> > > +++ b/drivers/gpu/drm/drm_ras.c
> > > @@ -69,6 +69,14 @@
> > >    *     Each field contains the uAPI defined enum string, its numerical value,
> > >    *     and its mode bitmask, which encodes read/write capabilities.
> > >    *
> > > + * 11. GET_RETIRED_PAGES: Dump the retired pages of a given node.
> > > + *     Userspace must provide Node ID.
> > > + *     Returns one entry per page with its address, size and status.
> > > + *
> > > + * 12. GET_RETIRED_PAGES_INFO: Get the retired pages info of a given node.
> > > + *     Userspace must provide Node ID.
> > > + *     Returns the maximum number of pages that can be retired.
> > > + *
> > >    * Node registration:
> > >    *
> > >    * - drm_ras_node_register(): Registers a new node and assigns
> > > @@ -121,6 +129,13 @@
> > >    *     + The driver can optionally provide a pre_doit callback, telemetry_pre(),
> > >    *       to enforce permissions checks on telemetry operations.
> > >    *
> > > + * - RETIRED_PAGES:
> > > + *     + The driver must implement the query_retired_pages() callback, adding
> > > + *       each retired page of the node to the snapshot of the dump with
> > > + *       drm_ras_retired_pages_add().
> > > + *     + The driver can implement query_retired_pages_info() to report the
> > > + *       maximum number of pages that can be retired.
> > > + *
> > >    * Netlink handlers:
> > >    *
> > >    * - drm_ras_nl_list_nodes_dumpit(): Implements the LIST_NODES
> > > @@ -147,10 +162,26 @@
> > >    * - drm_ras_nl_telemetry_list_fields_dumpit(): Implements the TELEMETRY_LIST_FIELDS
> > >    *   dumpit operation, enumerating all telemetry fields and their supported
> > >    *   access modes for a telemetry node.
> > > + * - drm_ras_nl_pre_retired_pages(): GET_RETIRED_PAGES dump start operation,
> > > + *   taking a snapshot of the retired pages of a specific node.
> > > + * - drm_ras_nl_get_retired_pages_dumpit(): Implements the GET_RETIRED_PAGES dumpit
> > > + *   operation, listing the retired pages of the snapshot.
> > > + * - drm_ras_nl_post_retired_pages(): GET_RETIRED_PAGES dump done operation,
> > > + *   freeing the snapshot.
> > > + * - drm_ras_nl_get_retired_pages_info_doit(): Implements the GET_RETIRED_PAGES_INFO
> > > + *   doit operation, fetching the retired pages info of a specific node.
> > >    */
> > >   static DEFINE_XARRAY_ALLOC(drm_ras_xa);
> > > +/* State of a GET_RETIRED_PAGES dump */
> > > +struct drm_ras_retired_pages_ctx {
> > > +	/* Snapshot of the retired pages, taken when the dump starts */
> > > +	struct drm_ras_retired_pages snapshot;
> > > +	/* Index of the next page of @snapshot to dump */
> > > +	u32 next;
> > > +};
> > > +
> > >   /*
> > >    * Per-command netlink context. Overlaid on the callback storage (cb->ctx) for
> > >    * dumps and on genl_info (info->ctx) for doits. @node pins the node targeted by
> > > @@ -162,6 +193,8 @@ struct drm_ras_ctx {
> > >   	unsigned long restart;
> > >   	/* Node targeted by a telemetry get/set doit */
> > >   	struct drm_ras_node *node;
> > > +	/* State of a retired pages dump */
> > > +	struct drm_ras_retired_pages_ctx retired;
> > >   };
> > >   static_assert(sizeof(struct drm_ras_ctx) <= NETLINK_CTX_SIZE);
> > > @@ -704,19 +737,23 @@ int drm_ras_nl_clear_error_counter_doit(struct sk_buff *skb,
> > >   	error_id = nla_get_u32(info->attrs[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_ID]);
> > >   	node = drm_ras_node_get(node_id, DRM_RAS_NODE_TYPE_ERROR_COUNTER);
> > > -	if (!node || !node->clear_error_counter) {
> > > -		drm_ras_node_put(node);
> > > +	if (!node)
> > >   		return -ENOENT;
> > > +
> > > +	if (!node->clear_error_counter) {
> > > +		ret = -ENOENT;
> > > +		goto put_node;
> > >   	}
> > >   	if (error_id < node->error_counter_range.first ||
> > >   	    error_id > node->error_counter_range.last) {
> > > -		drm_ras_node_put(node);
> > > -		return -EINVAL;
> > > +		ret = -EINVAL;
> > > +		goto put_node;
> > >   	}
> > >   	ret = node->clear_error_counter(node, error_id);
> > > +put_node:
> > >   	drm_ras_node_put(node);
> > >   	return ret;
> > > @@ -785,6 +822,208 @@ int drm_ras_nl_set_error_threshold_doit(struct sk_buff *skb, struct genl_info *i
> > >   	return ret;
> > >   }
> > > +static struct drm_ras_node *get_retired_pages_node(const struct genl_info *info)
> > > +{
> > > +	struct nlattr *attr = info->attrs[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID];
> > > +	struct drm_ras_node *node;
> > > +
> > > +	node = drm_ras_node_get(nla_get_u32(attr), DRM_RAS_NODE_TYPE_RETIRED_PAGES);
> > > +	if (!node)
> > > +		NL_SET_BAD_ATTR(info->extack, attr);
> > > +
> > > +	return node;
> > > +}
> > > +
> > > +static int msg_put_retired_page(struct sk_buff *msg,
> > > +				const struct drm_ras_retired_page *page)
> > > +{
> > > +	int ret;
> > > +
> > > +	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_ADDRESS, page->address);
> > > +	if (ret)
> > > +		return ret;
> > > +
> > > +	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_SIZE, page->size);
> > > +	if (ret)
> > > +		return ret;
> > > +
> > > +	return nla_put_u32(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_STATUS, page->status);
> > > +}
> > > +
> > > +/**
> > > + * drm_ras_retired_pages_add() - Add a page to a retired pages snapshot
> > > + * @list: Snapshot passed to the query_retired_pages() callback
> > > + * @page: Retired page to add
> > > + *
> > > + * Return: 0 on success, or -ENOMEM if @list cannot grow.
> > > + */
> > > +int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
> > > +			      const struct drm_ras_retired_page *page)
> > > +{
> > > +	struct drm_ras_retired_page *pages;
> > > +	u32 capacity;
> > > +
> > > +	if (list->count == list->capacity) {
> > > +		capacity = max(16U, 2 * list->capacity);
> > > +		pages = kvrealloc(list->pages, array_size(capacity, sizeof(*pages)), GFP_KERNEL);
> > > +		if (!pages)
> > > +			return -ENOMEM;
> > > +
> > > +		list->pages = pages;
> > > +		list->capacity = capacity;
> > > +	}
> > > +
> > > +	list->pages[list->count++] = *page;
> > > +
> > > +	return 0;
> > > +}
> > > +EXPORT_SYMBOL(drm_ras_retired_pages_add);
> > > +
> > > +/**
> > > + * drm_ras_nl_pre_retired_pages() - Take a snapshot of the retired pages
> > > + * @cb: Callback context for multi-part dumps
> > > + *
> > > + * Return: 0 on success, or a negative error code on failure.
> > > + */
> > > +int drm_ras_nl_pre_retired_pages(struct netlink_callback *cb)
> > > +{
> > > +	const struct genl_info *info = genl_info_dump(cb);
> > > +	struct drm_ras_ctx *ctx = (void *)cb->ctx;
> > > +	struct drm_ras_node *node;
> > > +	int ret;
> > > +
> > > +	if (!info->attrs || GENL_REQ_ATTR_CHECK(info, DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID))
> > > +		return -EINVAL;
> > > +
> > > +	node = get_retired_pages_node(info);
> > > +	if (!node)
> > > +		return -ENOENT;
> > > +
> > > +	ret = node->query_retired_pages(node, &ctx->retired.snapshot);
> > > +	drm_ras_node_put(node);
> > > +	if (ret)
> > > +		kvfree(ctx->retired.snapshot.pages);
> > > +
> > > +	return ret;
> > > +}
> > > +
> > > +/**
> > > + * drm_ras_nl_get_retired_pages_dumpit() - Dump the retired pages of a node
> > > + * @skb: Netlink message buffer
> > > + * @cb: Callback context for multi-part dumps
> > > + *
> > > + * Appends one message per retired page of the snapshot. The dump resumes from
> > > + * the next page after a buffer overflow.
> > > + *
> > > + * Return: 0 if all pages fit in @skb, -EMSGSIZE if the buffer filled up
> > > + *         (requires multi-part continuation), or a negative error code on
> > > + *         failure.
> > > + */
> > > +int drm_ras_nl_get_retired_pages_dumpit(struct sk_buff *skb,
> > > +					struct netlink_callback *cb)
> > > +{
> > > +	const struct genl_info *info = genl_info_dump(cb);
> > > +	struct drm_ras_ctx *ctx = (void *)cb->ctx;
> > > +	struct nlattr *hdr;
> > > +	int ret = 0;
> > > +
> > > +	for (; ctx->retired.next < ctx->retired.snapshot.count; ctx->retired.next++) {
> > > +		hdr = genlmsg_iput(skb, info);
> > > +		if (!hdr) {
> > > +			ret = -EMSGSIZE;
> > > +			break;
> > > +		}
> > > +
> > > +		ret = msg_put_retired_page(skb, &ctx->retired.snapshot.pages[ctx->retired.next]);
> > > +		if (ret) {
> > > +			genlmsg_cancel(skb, hdr);
> > > +			break;
> > > +		}
> > > +
> > > +		genlmsg_end(skb, hdr);
> > > +	}
> > > +
> > > +	return ret;
> > > +}
> > > +
> > > +/**
> > > + * drm_ras_nl_post_retired_pages() - Free the retired pages snapshot
> > > + * @cb: Callback context for multi-part dumps
> > > + *
> > > + * Return: 0.
> > > + */
> > > +int drm_ras_nl_post_retired_pages(struct netlink_callback *cb)
> > > +{
> > > +	struct drm_ras_ctx *ctx = (void *)cb->ctx;
> > > +
> > > +	kvfree(ctx->retired.snapshot.pages);
> > > +
> > > +	return 0;
> > > +}
> > > +
> > > +/**
> > > + * drm_ras_nl_get_retired_pages_info_doit() - Query the retired pages info of a node
> > > + * @skb: Netlink message buffer
> > > + * @info: Generic Netlink info containing attributes of the request
> > > + *
> > > + * Return: 0 on success, or negative errno on failure.
> > > + */
> > > +int drm_ras_nl_get_retired_pages_info_doit(struct sk_buff *skb,
> > > +					   struct genl_info *info)
> > > +{
> > > +	struct drm_ras_retired_pages_info pages_info = {};
> > > +	struct drm_ras_node *node;
> > > +	struct sk_buff *msg;
> > > +	struct nlattr *hdr;
> > > +	int ret;
> > > +
> > > +	if (!info->attrs || GENL_REQ_ATTR_CHECK(info, DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID))
> > > +		return -EINVAL;
> > > +
> > > +	node = get_retired_pages_node(info);
> > > +	if (!node)
> > > +		return -ENOENT;
> > > +
> > > +	if (!node->query_retired_pages_info) {
> > > +		ret = -EOPNOTSUPP;
> > > +		goto put_node;
> > > +	}
> > > +
> > > +	ret = node->query_retired_pages_info(node, &pages_info);
> > > +	if (ret)
> > > +		goto put_node;
> > > +
> > > +	msg = genlmsg_new(NLMSG_GOODSIZE, GFP_KERNEL);
> > > +	if (!msg) {
> > > +		ret = -ENOMEM;
> > > +		goto put_node;
> > > +	}
> > > +
> > > +	hdr = genlmsg_iput(msg, info);
> > > +	if (!hdr) {
> > > +		ret = -EMSGSIZE;
> > > +		goto free_msg;
> > > +	}
> > > +
> > > +	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX_PAGES, pages_info.max_pages);
> > > +	if (ret)
> > > +		goto cancel_msg;
> > > +
> > > +	genlmsg_end(msg, hdr);
> > > +
> > > +	drm_ras_node_put(node);
> > > +
> > > +	return genlmsg_reply(msg, info);
> > > +
> > > +cancel_msg:
> > > +	genlmsg_cancel(msg, hdr);
> > > +free_msg:
> > > +	nlmsg_free(msg);
> > > +put_node:
> > > +	drm_ras_node_put(node);
> > > +	return ret;
> > > +}
> > > +
> > >   /**
> > >    * drm_ras_nl_pre_telemetry - Look up the telemetry node and enforce permissions
> > >    * @ops: Generic netlink operations
> > > @@ -1102,7 +1341,6 @@ int drm_ras_node_register(struct drm_ras_node *node)
> > >   	if (!node->device_name || !node->node_name)
> > >   		return -EINVAL;
> > > -	/* Currently, only Error Counter and Telemetry endpoints are supported */
> > >   	switch (node->type) {
> > >   	case DRM_RAS_NODE_TYPE_ERROR_COUNTER:
> > >   		/* Mandatory entries for Error Counter Node */
> > > @@ -1114,6 +1352,10 @@ int drm_ras_node_register(struct drm_ras_node *node)
> > >   		if (!node->telemetry_get || !node->telemetry_fields)
> > >   			return -EINVAL;
> > >   		break;
> > > +	case DRM_RAS_NODE_TYPE_RETIRED_PAGES:
> > > +		if (!node->query_retired_pages)
> > > +			return -EINVAL;
> > > +		break;
> > >   	default:
> > >   		return -EINVAL;
> > >   	}
> > > diff --git a/drivers/gpu/drm/drm_ras_nl.c b/drivers/gpu/drm/drm_ras_nl.c
> > > index 589c6445eff7..3fadd8742760 100644
> > > --- a/drivers/gpu/drm/drm_ras_nl.c
> > > +++ b/drivers/gpu/drm/drm_ras_nl.c
> > > @@ -59,6 +59,16 @@ static const struct nla_policy drm_ras_telemetry_list_fields_nl_policy[DRM_RAS_A
> > >   	[DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID] = { .type = NLA_U32, },
> > >   };
> > > +/* DRM_RAS_CMD_GET_RETIRED_PAGES - dump */
> > > +static const struct nla_policy drm_ras_get_retired_pages_nl_policy[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID + 1] = {
> > > +	[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID] = { .type = NLA_U32, },
> > > +};
> > > +
> > > +/* DRM_RAS_CMD_GET_RETIRED_PAGES_INFO - do */
> > > +static const struct nla_policy drm_ras_get_retired_pages_info_nl_policy[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID + 1] = {
> > > +	[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID] = { .type = NLA_U32, },
> > > +};
> > > +
> > >   /* Ops table for drm_ras */
> > >   static const struct genl_split_ops drm_ras_nl_ops[] = {
> > >   	{
> > > @@ -126,6 +136,22 @@ static const struct genl_split_ops drm_ras_nl_ops[] = {
> > >   		.maxattr	= DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID,
> > >   		.flags		= GENL_CMD_CAP_DUMP,
> > >   	},
> > > +	{
> > > +		.cmd		= DRM_RAS_CMD_GET_RETIRED_PAGES,
> > > +		.start		= drm_ras_nl_pre_retired_pages,
> > > +		.dumpit		= drm_ras_nl_get_retired_pages_dumpit,
> > > +		.done		= drm_ras_nl_post_retired_pages,
> > > +		.policy		= drm_ras_get_retired_pages_nl_policy,
> > > +		.maxattr	= DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID,
> > > +		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DUMP,
> > > +	},
> > > +	{
> > > +		.cmd		= DRM_RAS_CMD_GET_RETIRED_PAGES_INFO,
> > > +		.doit		= drm_ras_nl_get_retired_pages_info_doit,
> > > +		.policy		= drm_ras_get_retired_pages_info_nl_policy,
> > > +		.maxattr	= DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID,
> > > +		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
> > > +	},
> > >   };
> > >   static const struct genl_multicast_group drm_ras_nl_mcgrps[] = {
> > > diff --git a/drivers/gpu/drm/drm_ras_nl.h b/drivers/gpu/drm/drm_ras_nl.h
> > > index 7a1cba70fd50..9d6c43279eb1 100644
> > > --- a/drivers/gpu/drm/drm_ras_nl.h
> > > +++ b/drivers/gpu/drm/drm_ras_nl.h
> > > @@ -17,6 +17,8 @@ int drm_ras_nl_pre_telemetry(const struct genl_split_ops *ops,
> > >   void
> > >   drm_ras_nl_post_telemetry(const struct genl_split_ops *ops,
> > >   			  struct sk_buff *skb, struct genl_info *info);
> > > +int drm_ras_nl_pre_retired_pages(struct netlink_callback *cb);
> > > +int drm_ras_nl_post_retired_pages(struct netlink_callback *cb);
> > >   int drm_ras_nl_list_nodes_dumpit(struct sk_buff *skb,
> > >   				 struct netlink_callback *cb);
> > > @@ -34,6 +36,10 @@ int drm_ras_nl_telemetry_get_doit(struct sk_buff *skb, struct genl_info *info);
> > >   int drm_ras_nl_telemetry_set_doit(struct sk_buff *skb, struct genl_info *info);
> > >   int drm_ras_nl_telemetry_list_fields_dumpit(struct sk_buff *skb,
> > >   					    struct netlink_callback *cb);
> > > +int drm_ras_nl_get_retired_pages_dumpit(struct sk_buff *skb,
> > > +					struct netlink_callback *cb);
> > > +int drm_ras_nl_get_retired_pages_info_doit(struct sk_buff *skb,
> > > +					   struct genl_info *info);
> > >   enum {
> > >   	DRM_RAS_NLGRP_ERROR_REPORT,
> > > diff --git a/include/drm/drm_ras.h b/include/drm/drm_ras.h
> > > index 76bdcc6f96a5..26bc9006f0d7 100644
> > > --- a/include/drm/drm_ras.h
> > > +++ b/include/drm/drm_ras.h
> > > @@ -28,6 +28,41 @@ struct drm_ras_telemetry_field {
> > >   	u32 mode;
> > >   };
> > > +/**
> > > + * struct drm_ras_retired_page - A retired page reported by a driver
> > > + */
> > > +struct drm_ras_retired_page {
> > > +	/** @address: Device address of the page. */
> > > +	u64 address;
> > > +	/** @size: Size of the page in bytes. */
> > > +	u64 size;
> > > +	/** @status: Retirement status (enum drm_ras_retired_page_status). */
> > > +	enum drm_ras_retired_page_status status;
> > > +};
> > > +
> > > +/**
> > > + * struct drm_ras_retired_pages - A snapshot of the retired pages of a node
> > > + *
> > > + * Owned by drm-ras. Drivers only add pages to it with
> > > + * drm_ras_retired_pages_add().
> > > + */
> > > +struct drm_ras_retired_pages {
> > > +	/** @pages: Array of the retired pages. */
> > > +	struct drm_ras_retired_page *pages;
> > > +	/** @count: Number of pages in @pages. */
> > > +	u32 count;
> > > +	/** @capacity: Number of pages @pages can hold. */
> > > +	u32 capacity;
> > > +};
> > > +
> > > +/**
> > > + * struct drm_ras_retired_pages_info - Retired pages info of a node
> > > + */
> > > +struct drm_ras_retired_pages_info {
> > > +	/** @max_pages: Maximum number of pages that can be retired. */
> > > +	u64 max_pages;
> > > +};
> > > +
> > >   /**
> > >    * struct drm_ras_node - A DRM RAS Node
> > >    */
> > > @@ -184,6 +219,34 @@ struct drm_ras_node {
> > >   	int (*telemetry_set)(struct drm_ras_node *ep, u64 *field, s64 *value,
> > >   			     s64 *status);
> > > +	/* Retired-Pages Related Callbacks */
> > > +
> > > +	/**
> > > +	 * @query_retired_pages:
> > > +	 *
> > > +	 * This callback is used by drm-ras to take a snapshot of the retired
> > > +	 * pages of a node. It must add each retired page of the node to @list
> > > +	 * with drm_ras_retired_pages_add().
> > > +	 *
> > > +	 * The @query_retired_pages is a mandatory callback for
> > > +	 * retired_pages_node.
> > > +	 *
> > > +	 * Returns: 0 on success, negative error code on failure.
> > > +	 */
> > > +	int (*query_retired_pages)(struct drm_ras_node *node,
> > > +				   struct drm_ras_retired_pages *list);
> > > +
> > > +	/**
> > > +	 * @query_retired_pages_info:
> > > +	 *
> > > +	 * This callback is used by drm-ras to query the retired pages info of a
> > > +	 * node.
> > > +	 *
> > > +	 * Returns: 0 on success, negative error code on failure.
> > > +	 */
> > > +	int (*query_retired_pages_info)(struct drm_ras_node *node,
> > > +					struct drm_ras_retired_pages_info *info);
> > > +
> > >   	/** @priv: Driver private data */
> > >   	void *priv;
> > > @@ -209,12 +272,17 @@ int drm_ras_node_register(struct drm_ras_node *node);
> > >   void drm_ras_node_unregister(struct drm_ras_node *node);
> > >   int drm_ras_nl_error_event(struct drm_ras_node *node, u32 error_id, const char *error_name,
> > >   			   u32 value);
> > > +int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
> > > +			      const struct drm_ras_retired_page *page);
> > >   #else
> > >   static inline int drm_ras_node_register(struct drm_ras_node *node) { return 0; }
> > >   static inline void drm_ras_node_unregister(struct drm_ras_node *node) { }
> > >   static inline int drm_ras_nl_error_event(struct drm_ras_node *node, u32 error_id,
> > >   					 const char *error_name, u32 value)
> > >   { return 0; }
> > > +static inline int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
> > > +					    const struct drm_ras_retired_page *page)
> > > +{ return 0; }
> > >   #endif
> > >   #endif
> > > diff --git a/include/uapi/drm/drm_ras.h b/include/uapi/drm/drm_ras.h
> > > index 56e0588af5d5..834741da2459 100644
> > > --- a/include/uapi/drm/drm_ras.h
> > > +++ b/include/uapi/drm/drm_ras.h
> > > @@ -12,12 +12,14 @@
> > >   /*
> > >    * Type of the node. The error-counter nodes expose reliability counters for a
> > > - * hardware/software component, and telemetry nodes expose an interface for
> > > - * reading and writing telemetry values to a device.
> > > + * hardware/software component, telemetry nodes expose an interface for reading
> > > + * and writing telemetry values to a device, and retired-pages nodes list the
> > > + * memory pages that have been taken out of service.
> > >    */
> > >   enum drm_ras_node_type {
> > >   	DRM_RAS_NODE_TYPE_ERROR_COUNTER = 1,
> > >   	DRM_RAS_NODE_TYPE_TELEMETRY,
> > > +	DRM_RAS_NODE_TYPE_RETIRED_PAGES,
> > >   };
> > >   /*
> > > @@ -28,6 +30,21 @@ enum drm_ras_telemetry_field_mode {
> > >   	DRM_RAS_TELEMETRY_FIELD_MODE_WRITE = 2,
> > >   };
> > > +/**
> > > + * enum drm_ras_retired_page_status - Status of a retired page.
> > > + * @DRM_RAS_RETIRED_PAGE_STATUS_RETIRED: The page is reserved and out of
> > > + *   service.
> > > + * @DRM_RAS_RETIRED_PAGE_STATUS_PENDING: The retirement is queued, but the
> > > + *   reservation is not complete yet.
> > > + * @DRM_RAS_RETIRED_PAGE_STATUS_FAILED: The reservation failed, and the page
> > > + *   may still be in use.
> > > + */
> > > +enum drm_ras_retired_page_status {
> > > +	DRM_RAS_RETIRED_PAGE_STATUS_RETIRED = 1,
> > > +	DRM_RAS_RETIRED_PAGE_STATUS_PENDING,
> > > +	DRM_RAS_RETIRED_PAGE_STATUS_FAILED,
> > > +};
> > > +
> > >   enum {
> > >   	DRM_RAS_A_NODE_ATTRS_NODE_ID = 1,
> > >   	DRM_RAS_A_NODE_ATTRS_DEVICE_NAME,
> > > @@ -73,6 +90,17 @@ enum {
> > >   	DRM_RAS_A_TELEMETRY_ATTRS_MAX = (__DRM_RAS_A_TELEMETRY_ATTRS_MAX - 1)
> > >   };
> > > +enum {
> > > +	DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID = 1,
> > > +	DRM_RAS_A_RETIRED_PAGE_ATTRS_ADDRESS,
> > > +	DRM_RAS_A_RETIRED_PAGE_ATTRS_SIZE,
> > > +	DRM_RAS_A_RETIRED_PAGE_ATTRS_STATUS,
> > > +	DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX_PAGES,
> > > +
> > > +	__DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX,
> > > +	DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX = (__DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX - 1)
> > > +};
> > > +
> > >   enum {
> > >   	DRM_RAS_CMD_LIST_NODES = 1,
> > >   	DRM_RAS_CMD_GET_ERROR_COUNTER,
> > > @@ -83,6 +111,8 @@ enum {
> > >   	DRM_RAS_CMD_TELEMETRY_GET,
> > >   	DRM_RAS_CMD_TELEMETRY_SET,
> > >   	DRM_RAS_CMD_TELEMETRY_LIST_FIELDS,
> > > +	DRM_RAS_CMD_GET_RETIRED_PAGES,
> > > +	DRM_RAS_CMD_GET_RETIRED_PAGES_INFO,
> > >   	__DRM_RAS_CMD_MAX,
> > >   	DRM_RAS_CMD_MAX = (__DRM_RAS_CMD_MAX - 1)
