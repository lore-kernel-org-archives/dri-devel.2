Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF74D606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 01:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c/QZ6GC9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11E9E10E6BE;
	Wed, 23 Dec 2026 01:49:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1580110E158;
 Wed, 23 Dec 2026 01:49:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797990547; x=1829526547;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=x2AGfiitxeKHBzf9dusjZjz8SXjuEFAPja/1hxVZceY=;
 b=c/QZ6GC9SMQoFtepMECGJGDMGc++lzMTNcd03pzP5T3efRHeMkXhYMfF
 XS7970evh71nSzE5x4bld1QzDoEadhmPK8cCiBLu7n3YIaAq1XkGHtB1r
 MeexVu4+UO3PzI49uzUTsdGfC3HPkgbDjfNYlHQzLQ7edcmSP8418Tnmq
 WS7hG49aSEywwv3rf0IrIM8mS5OzWkZWIM3t6/kf3wqxw0Ov3hMTi7OVW
 4iUJgX1RqHFl1gkG6AW+4ek6XShGOaQ9tS6SXkpTLZ62Fz4BRxxwVsKTa
 7w2NFVmAKZRcBpiomEwq3L8LLQacUXKO9NFFb3/AWRTi17MmTwZPpKp8M A==;
X-CSE-ConnectionGUID: Y/Zu7+cYReqZsl6RFQjARw==
X-CSE-MsgGUID: ynudOhKsQ5G1VrZv7x9Jdw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="236885"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="236885"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 17:49:07 -0800
X-CSE-ConnectionGUID: mYUk/4G7RQKl05oLdUejqA==
X-CSE-MsgGUID: XN25t+hXQAmCKo/OrRV9ZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19431965"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 17:49:07 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 17:49:06 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 17:49:05 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.16) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 17:49:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hx8KhvHri6s653ugWjbhPgaJy6pjpqnfmfQRITVgf5e55rfGQQJF+yTAt4vYzVADCkdz+GEbj78d1GI2EU4SaAqz0im1WsPMcrV5dbCRPb70+WpbJe16nbjeh3D5bdDLnEkc10xdEuk0LvC06iJifive8Gky/NGh6Strz71kApyB/j4Y0t6xayOgLmuRitbJbVhFpiOlQfaKHx6JVeV5vtxemsFIZYuzHd5nbDJWvUC0MkGQeokA1FGAZyN9HNRmszMpwwgM+tSIjlHEMj2giaqoXJ9GiuOQqM+NdN/qcbC+oU8KiG5WBvRt3wEbRzLZ8xUVog0/ScxPRPzXbtXlzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QTd/cvhhS5Kar0keWd5Xw1Mc2+QwATOKJGvukCI+9sk=;
 b=h7Dc75eGZF/gun8a27IGhUQl2Sq9YmFwwy0AjNhO7yrZjUkvhCax3SdaMxUCXr0R5PEbAJU9pyT9aaVyOeAhhgOO4D5QozqrNK8TC71NDXSja7Lu5KwL1Nvkdwm1IzQ+Xs2LJE6sPyj+8kFn1D41oSb7dRRreo+Slptsj3ul6hgOrCFUsb/J3BqiptWrKX/vc4MyHCzkMPOaZln1EbIYZP20CbYMfSdnJZXar2PqPe7vDLWQCuy3f5+as23IegqPIDF3Mh6GJ4GKWKKc4Yunb4dImZoRl8nAJoRfwkN2zrCy0G9wdFBRQMDmzAeVDMcGGSfnxUvpbyCgZWuy94hfog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SA3PR11MB9486.namprd11.prod.outlook.com (2603:10b6:806:47f::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 01:49:04 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 01:49:04 +0000
Date: Tue, 22 Dec 2026 17:49:02 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
CC: <intel-xe@lists.freedesktop.org>, Natalie Vock <nat@pixelcluster.dev>,
 Arun Pravin <arunpravin.paneerselvam@amd.com>, Matthew Auld
 <matthew.auld@intel.com>, Niranjana Vishwanathapura
 <niranjana.vishwanathapura@intel.com>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v3 4/7] drm/ttm, drm/xe: Gate reserve-dipping backup on
 may_writeback
Message-ID: <aysojsf50+1P2oVe@gsse-cloud1.jf.intel.com>
References: <20261222131633.187645-1-thomas.hellstrom@linux.intel.com>
 <20261222131633.187645-5-thomas.hellstrom@linux.intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222131633.187645-5-thomas.hellstrom@linux.intel.com>
X-ClientProxiedBy: MW4PR04CA0373.namprd04.prod.outlook.com
 (2603:10b6:303:81::18) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SA3PR11MB9486:EE_
X-MS-Office365-Filtering-Correlation-Id: 146fb5b5-2631-48a6-fcec-08df6096ec70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|18002099003|22082099003|261102123227099003|261028144727099003|10067099003|261009223027099003|261021123027099003|261021121427099003|261026121527099003|261022105027099003|261009223327099003|261009220027099003|261009221227099003|261009221727099003|261026140227099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: JBHY6SeERCdVSlPWM3ZErvsODyZXqj49ch8KCdcBbGApV223krlnyCBCc4RAeFp4hVTaVmc+B8LLouYCH113zndxasRPCN3c0xUpVuZ9MFXZg+NB4+znyWZ6ICi6oohL8529aNtXByby+mabKJrjiJvzvam6QzPZT1DO5EXIn8d1xNYMo+51IBiMNIb0mXrf+uU/+fb/zMBT90aXhF9F4ruB89QV/EUS+OwN/f6vRu+D1rubj5VPQs4+8uMR5Tw0Ok848yn0TkeebbwQPyo76G5U2gkwGNT9kOFKsvhE9T2XQnBYqky7d3I5pSuXJvUz04kNP5xSuaHvQ/2p/tNgpFwQ8gAZxO+oR7AAdMVB++iasnLUWmg4RX0jiVHmQxQuNuOfItWs7zHNqxEt1vatIpFPEYTTYp7RZp3RgqSFXanhQC9KnX712xLU40O5LjqRFXuyYIPaoClkJXHTYqoyYt5TH/kPAPo7aMji6e0WwsC6sYk+HV6Qhw4GQFMi/HPQnEoDyMv4XwD60eEL8kdiNrb7OoBGcoK3RGTJAHHB34g/GTjzVArjHXmd4/jpUQKykVpfFgBVRwQ12YNuRDlAqXNEN3YFHfIKKBzAHbbqAoyVbYoUGz8tgsbukLWtGR1ZeCuxhgzHIUKTI20cGK1E3+htfOvzmKWeuS2uswb9Hv0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(10067099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022105027099003)(261009223327099003)(261009220027099003)(261009221227099003)(261009221727099003)(261026140227099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?VIbYHOQ3AgwZdupYDJyczD9VIhrtdyuXZaTisurM9GdhbfspwC9RJroTCy?=
 =?iso-8859-1?Q?Nh1kiUrEx0gvTUvmnhlBu1MCZ9jGTM/YjaNCdr+oc5gHOCP/DV7p8QdmcS?=
 =?iso-8859-1?Q?GPFxZuOdar0Oeg9hD8VehhEHNhhBhtiHEdZgAauZfTtJbDk8T0+MpP3asu?=
 =?iso-8859-1?Q?AJT8nXE1aJuHQu6KdfgtacmMbTpda6T8tk1+9a3nSGVaHBSJM7EzZfs4bp?=
 =?iso-8859-1?Q?ogT+V02QC5bW4g/s4D8ZzcG5MVgDGIP2znA+LDIPNRIkcpOp4c1fzRY+Tr?=
 =?iso-8859-1?Q?MOSwG2bnhYP1A3vP0aIBwclpIq6KxSQjUGipeTB5aWDeUygRolMWgOol8I?=
 =?iso-8859-1?Q?e8bbsg67456rE9xjZBAmv3J+ajQtp2vjNF2WuYziwfvYUe/z2bNiUQeVCY?=
 =?iso-8859-1?Q?cjeF3s0JVIH/2ylGqEKtpIIxNxdew+ri9TNTpeIPbPG0monCcAIlv2A5Qs?=
 =?iso-8859-1?Q?rbAQYPJUy+2i1SkwWE6iO50wrsWCQgejPyHyzXdeKnHbnee6uQD3gyduCV?=
 =?iso-8859-1?Q?Ud5ZBnWBjIQMfLRy9WoB6bUt7QpHKaseFXjZIdRfh3FeOUqja9czBJALwr?=
 =?iso-8859-1?Q?rUOtKSkdGs8yIunaffBVzqwExbkZwEu3Q7elo1N4Or/LrrE/V6gdHbSfOV?=
 =?iso-8859-1?Q?Ny8Ryc+GKPpIBBw83GmVN9tJP3HCg0k1g1G28pgam0azU6+n/xHI3o71tg?=
 =?iso-8859-1?Q?30BM1X7l7wbegi2zfQz3ZX72K2ibJAQcZyApanNo07bb4PbEGg7zVYiDom?=
 =?iso-8859-1?Q?CVpWl12UiImcMfxz7fz0xn/FMsQbqTJXbdG4lkN5/aUqWu1XQ2lk6nRRGZ?=
 =?iso-8859-1?Q?jJvHJ2+6M+37PJLOerGjPhL0okt2/idFudnnNwXvz4EdZ58vGSNwkJtMft?=
 =?iso-8859-1?Q?bGc5FkJ9//8SXDAIA+zU3Dt3ThzBJxCCj0Smud3Rx//cko1eDpQw8D8hRp?=
 =?iso-8859-1?Q?9sk9KDVUIYW96EEk597Cwcxnfgj7a/RMM9sOeEj6q0FDNc9aP43K97E1PX?=
 =?iso-8859-1?Q?yZp7/Vm1JxAe1qv4Va/6ALm0sCiFS4F1VjlICuFx1edYjABvTVoOyiPn3r?=
 =?iso-8859-1?Q?89tp+yBjELzaLms6Q/V1hivlMnruWtEYQewKB9VzMbd6sx3ApmRnUit+2B?=
 =?iso-8859-1?Q?m6wop/vVgWOZn6x7lCVh5/FuB3theW60GFKPN1zTq5ugTnXP6vlF8jgn62?=
 =?iso-8859-1?Q?r7pb+UNZul7G6/5Fhe/DzkfzBd67IZuwyhgjzjPAHVHYw0tPqN5DFoWU/X?=
 =?iso-8859-1?Q?Mt/jtBuaHj0QaXETfQ2q8oq/SJY3I2S7zbW1BQTplWp16hg16OZpVTmeuQ?=
 =?iso-8859-1?Q?kbTfD5P9/U9TrTFHsRT8uhtXdFJ2tXJmgVzuijikFyTUox76RdSusolI+r?=
 =?iso-8859-1?Q?0+3oeA5ISM2YEEQu7guXqOJCA6VkD+oAmecJ2WM58bhSlM27kxVYkCVpxI?=
 =?iso-8859-1?Q?6ReM/sOESToY5dEIzFM+68ROqWxQT5vzgu9Cssuq54GUOUIgOuTlAJAv2m?=
 =?iso-8859-1?Q?XjhCMoZstEhvUDJRMhi9GhFan9+YddKjbRh9hVv/m0E6z7kXG6xAnvu6YE?=
 =?iso-8859-1?Q?d4Za5dqdPxKpk6DRWPuJFQzAUjFwQqgh+HCYE4FdolDQJLF/NWmns42x3h?=
 =?iso-8859-1?Q?CKuOz8s/pzywCpKafCL3T2BVNw8ncLBYbOhCnU6uBMPWAilcGLL5pDtj3J?=
 =?iso-8859-1?Q?DuSZp9T6Zkg6PQjCUOxkrgNFo/epZYtxcVyV/0FLAk6QufRW9/qhmmeZfd?=
 =?iso-8859-1?Q?T11F/SJaOeeZGr1uVVs2/yrG2tVK01OU1DmN5YsuK+IcvMcn0GmiCm2Glc?=
 =?iso-8859-1?Q?6/pFd32bdDTsg9N36xQxHHYDHCAFrug=3D?=
X-Exchange-RoutingPolicyChecked: NBEUrUinIrDp1g75w6ag7dY8F16ZNWvAvmEBEfast5jBsfXgZScvL9wgLGzbxDNCOCNfzEnP6KKOn4K/317RjX0HSWG+vAHKpG1PIqgImVTyE35x3aSoOgwvtRs55Z1CmjRiKS1ILCVx6urzQZPznu5cey5Q5XkVRh89QMLkO0WfJU2I3t4p8T1sJEkqgfAuO6qcz+F8Sc+B1NpyzM+ObPyEBKvjfudcL6Mv1bN+ENCYnEhIb9pdvUbTqZ5YnEryIRPTbl1pHXD5JHVq1hUsiW0KBL6mkvbG5pXmVbSJ4PXdapKsTNP8/3llHFlN0pPo2tk7rs/3s3rhQDg/UwaPDw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 146fb5b5-2631-48a6-fcec-08df6096ec70
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 01:49:03.9862 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r2wNcxrY3h7spz4wu2jfJ60jyPtmzEzv1vzAxEmVqF6oCupIGhIrAjMKCplV1unUQqAHuYOGTjqg/AYmG7GzYQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB9486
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 02:16:30PM +0100, Thomas Hellström wrote:
> Backup of order-0 pages may dip into the kernel memory reserves,
> regardless of whether writeback is requested. Without writeback, that
> only exchanges TTM pages for dirty shmem pages, while shmem metadata
> memory usage may grow, rather than relieving the memory pressure that
> the shrinker is trying to relieve.
> 
> Ensure that we only dip into the kernel reserves while requesting
> writeback of the dirty shmem pages. If the shrinker context is such
> that writeback is not allowed, don't dip into the kernel reserves.
> 
> To that end, split the writeback flag into two:
> - may_writeback: Writeback is allowed, and backup may then dip into the
>   kernel reserves, but only with writeback.
> - force_writeback: The old writeback flag, renamed.
> 
> The xe shrinker sets may_writeback whenever writeback is allowed, also
> in the early passes where force_writeback is cleared.
> 
> v3:
> - Also gate __GFP_HIGH, which gives access to part of the kernel
>   reserves regardless of __GFP_NOMEMALLOC. (Sashiko)
> - With force_writeback, back up order-0 pages directly with reserve
>   access rather than first trying without. (Sashiko)
> - Document that writeout failures aren't detected, so backup keeps
>   using the reserves. (Sashiko)
> 
> v2:
> - Only dip into the kernel reserves with writeback. (Sashiko, Natalie
>   Vock)
> - Only allow order-0 pages to use the kernel reserves. (Sashiko)
> - Set may_writeback also in the early xe shrinker passes, and drop the
>   allow_writeback parameter. (Sashiko)
> - Keep backing up the remaining sub-pages after a partial high-order
>   backup failure.
> - Use alloc_gfp rather than a separate bool. (Natalie Vock)
> - Rewrite the commit message.
> 
> Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/ttm/ttm_bo_util.c |  3 +-
>  drivers/gpu/drm/ttm/ttm_pool.c    | 51 ++++++++++++++++++++++++-------
>  drivers/gpu/drm/xe/xe_bo.c        |  6 ++--
>  drivers/gpu/drm/xe/xe_bo.h        |  7 +++--
>  drivers/gpu/drm/xe/xe_shrinker.c  | 10 +++---
>  include/drm/ttm/ttm_bo.h          |  7 +++--
>  include/drm/ttm/ttm_tt.h          |  8 +++--
>  7 files changed, 67 insertions(+), 25 deletions(-)
> 
> diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_bo_util.c
> index d2fba06c9b4b..544ced7cbb14 100644
> --- a/drivers/gpu/drm/ttm/ttm_bo_util.c
> +++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
> @@ -1161,7 +1161,8 @@ long ttm_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
>  
>  	lret = ttm_tt_backup(bdev, bo->ttm, (struct ttm_backup_flags)
>  			     {.purge = flags.purge,
> -			      .writeback = flags.writeback});
> +			      .may_writeback = flags.may_writeback,
> +			      .force_writeback = flags.force_writeback});
>  
>  	if (lret > 0 && !ttm_tt_is_partial(bo->ttm)) {
>  		spin_lock(&bdev->lru_lock);
> diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
> index 7d228b78cc7a..dde98c33b2f6 100644
> --- a/drivers/gpu/drm/ttm/ttm_pool.c
> +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> @@ -1182,7 +1182,8 @@ static void ttm_pool_restore_abort(struct ttm_tt *tt)
>   * If backup of a page fails for whatever reason, @ttm will still be
>   * partially backed up, retaining those pages for which backup fails.
>   * In that case, this function can be retried, possibly after freeing up
> - * memory resources.
> + * memory resources. Backup only dips into the kernel reserves while
> + * requesting writeback, and only if @flags->may_writeback is set.
>   *
>   * Return: Number of pages actually backed up or freed, or negative
>   * error code on error.
> @@ -1192,7 +1193,7 @@ long ttm_pool_backup(struct ttm_pool *pool, struct ttm_tt *tt,
>  {
>  	struct file *backup = tt->backup;
>  	struct page *page;
> -	gfp_t alloc_gfp;
> +	gfp_t alloc_gfp, reserve_gfp;
>  	gfp_t gfp;
>  	int ret = 0;
>  	pgoff_t shrunken = 0;
> @@ -1291,7 +1292,22 @@ long ttm_pool_backup(struct ttm_pool *pool, struct ttm_tt *tt,
>  	else
>  		gfp = GFP_HIGHUSER;
>  
> -	alloc_gfp = GFP_KERNEL | __GFP_HIGH | __GFP_NOWARN | __GFP_RETRY_MAYFAIL;
> +	/*
> +	 * Don't dip into kernel reserves, including the part __GFP_HIGH
> +	 * gives access to, unless @flags->may_writeback is set.
> +	 *
> +	 * Note that writeout failures aren't detected, so backup keeps
> +	 * dipping into the reserves also if the backed-up pages stay
> +	 * resident. This happens if shmem_write_folio() returns
> +	 * AOP_WRITEPAGE_ACTIVATE, for example if swap is full or zswap
> +	 * can't store the page and its writeback is disabled, and with
> +	 * asynchronously reported write errors, for example from zram
> +	 * running out of memory. Since swap space availability is checked
> +	 * before backing up, this is considered rare enough to not
> +	 * warrant handling.
> +	 */
> +	reserve_gfp = GFP_KERNEL | __GFP_HIGH | __GFP_NOWARN |
> +		      __GFP_RETRY_MAYFAIL;
>  
>  	num_pages = tt->num_pages;
>  
> @@ -1316,12 +1332,14 @@ long ttm_pool_backup(struct ttm_pool *pool, struct ttm_tt *tt,
>  		npages = 1UL << order;
>  
>  		/*
> -		 * We don't allow dipping kernel reserves for high order backup
> +		 * Only order-0 pages are allowed to dip into reserves. With
> +		 * writeback forced, the allocator tries above the watermarks
> +		 * before dipping, so go directly for the reserves.
>  		 */
> -		if (order)
> -			alloc_gfp |= __GFP_NOMEMALLOC;
> +		if (!order && flags->may_writeback && flags->force_writeback)
> +			alloc_gfp = reserve_gfp;
>  		else
> -			alloc_gfp &= ~__GFP_NOMEMALLOC;
> +			alloc_gfp = (reserve_gfp & ~__GFP_HIGH) | __GFP_NOMEMALLOC;
>  
>  		/*
>  		 * Back up the compound atomically at its native order. If
> @@ -1331,10 +1349,21 @@ long ttm_pool_backup(struct ttm_pool *pool, struct ttm_tt *tt,
>  		if (unlikely(i + npages > num_pages))
>  			break;
>  
> -		handle = ttm_backup_backup_folio(backup, page_folio(page),
> -						 order, flags->writeback, i,
> -						 gfp, alloc_gfp,
> -						 &nr_backed);
> +retry:
> +		/*
> +		 * Dipping into the kernel reserves implies writeback, so the
> +		 * folio doesn't just add to the memory pressure.
> +		 */
> +		handle = ttm_backup_backup_folio(backup, page_folio(page), order,
> +						 flags->force_writeback ||
> +						 alloc_gfp == reserve_gfp,
> +						 i, gfp, alloc_gfp, &nr_backed);
> +		if (unlikely(handle == -ENOMEM && !order &&
> +			     alloc_gfp != reserve_gfp && flags->may_writeback)) {
> +			alloc_gfp = reserve_gfp;
> +			goto retry;
> +		}
> +
>  		/*
>  		 * Zero progress on this compound (whether order 0 or a
>  		 * high-order compound that failed before backing up even
> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 5d5162b02dc2..48b70038b5d5 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -1530,7 +1530,6 @@ static long xe_bo_shrink_purge(struct ttm_operation_ctx *ctx,
>  	*scanned += old_remaining;
>  	lret = ttm_bo_shrink(ctx, bo, (struct ttm_bo_shrink_flags)
>  			     {.purge = true,
> -			      .writeback = false,
>  			      .allow_move = false});
>  
>  	xe_ttm_tt_account_shrunk(bo->bdev, bo->ttm, old_remaining);
> @@ -1619,8 +1618,9 @@ long xe_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
>  	*scanned += old_remaining;
>  	lret = ttm_bo_shrink(ctx, bo, (struct ttm_bo_shrink_flags)
>  			     {.purge = false,
> -			      .writeback = flags.writeback,
> -			      .allow_move = true});
> +			      .allow_move = true,
> +			      .may_writeback = flags.may_writeback,
> +			      .force_writeback = flags.force_writeback});
>  	if (needs_rpm)
>  		xe_pm_runtime_put(xe);
>  
> diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
> index 8b984e2911c1..8394ee5277a8 100644
> --- a/drivers/gpu/drm/xe/xe_bo.h
> +++ b/drivers/gpu/drm/xe/xe_bo.h
> @@ -624,11 +624,14 @@ static inline unsigned int xe_sg_segment_size(struct device *dev)
>  /**
>   * struct xe_bo_shrink_flags - flags governing the shrink behaviour.
>   * @purge: Only purging allowed. Don't shrink if bo not purgeable.
> - * @writeback: Attempt to immediately move content to swap.
> + * @may_writeback: Writeback is allowed. Backup may then dip into the
> + * kernel reserves, but only with writeback. See struct ttm_backup_flags.
> + * @force_writeback: Attempt to immediately move content to swap.
>   */
>  struct xe_bo_shrink_flags {
>  	u32 purge : 1;
> -	u32 writeback : 1;
> +	u32 may_writeback : 1;
> +	u32 force_writeback : 1;
>  };
>  
>  void xe_bo_bump_lru_locked(struct xe_bo *bo);
> diff --git a/drivers/gpu/drm/xe/xe_shrinker.c b/drivers/gpu/drm/xe/xe_shrinker.c
> index 64e5e684f591..28dbc0291a7a 100644
> --- a/drivers/gpu/drm/xe/xe_shrinker.c
> +++ b/drivers/gpu/drm/xe/xe_shrinker.c
> @@ -180,7 +180,8 @@ static int __xe_shrinker_walk(struct xe_shrinker *shrinker,
>   * Try shrinking idle objects without writeback first, then if not sufficient,
>   * try also non-idle objects and finally if that's not sufficient either,
>   * add writeback. This avoids stalls and explicit writebacks with light or
> - * moderate memory pressure.
> + * moderate memory pressure. If allowed by @flags, backups dipping into the
> + * kernel reserves are written back also in the earlier passes.
>   */
>  static int xe_shrinker_walk(struct xe_shrinker *shrinker,
>  			    struct ttm_operation_ctx *ctx,
> @@ -194,7 +195,7 @@ static int xe_shrinker_walk(struct xe_shrinker *shrinker,
>  	int ret;
>  
>  	swap(no_wait_gpu, ctx->no_wait_gpu);
> -	save_flags.writeback = false;
> +	save_flags.force_writeback = false;
>  	ret = __xe_shrinker_walk(shrinker, ctx, save_flags, min_age,
>  				 to_scan, scanned, freed);
>  	swap(no_wait_gpu, ctx->no_wait_gpu);
> @@ -208,7 +209,7 @@ static int xe_shrinker_walk(struct xe_shrinker *shrinker,
>  			return ret;
>  	}
>  
> -	if (flags.writeback)
> +	if (flags.force_writeback)
>  		ret = __xe_shrinker_walk(shrinker, ctx, flags, min_age,
>  					 to_scan, scanned, freed);
>  
> @@ -435,7 +436,8 @@ static unsigned long xe_shrinker_scan(struct shrinker *shrink, struct shrink_con
>  	struct xe_bo_shrink_flags shrink_flags = {
>  		.purge = false,
>  		/* Don't request writeback without __GFP_IO. */
> -		.writeback = !ctx.no_wait_gpu && (sc->gfp_mask & __GFP_IO),
> +		.may_writeback = !ctx.no_wait_gpu && (sc->gfp_mask & __GFP_IO),
> +		.force_writeback = !ctx.no_wait_gpu && (sc->gfp_mask & __GFP_IO),
>  	};
>  	bool runtime_pm;
>  
> diff --git a/include/drm/ttm/ttm_bo.h b/include/drm/ttm/ttm_bo.h
> index 53d130a02111..cd2c0158eeaf 100644
> --- a/include/drm/ttm/ttm_bo.h
> +++ b/include/drm/ttm/ttm_bo.h
> @@ -249,15 +249,18 @@ s64 ttm_lru_walk_for_evict(struct ttm_lru_walk *walk, struct ttm_device *bdev,
>  /**
>   * struct ttm_bo_shrink_flags - flags to govern the bo shrinking behaviour
>   * @purge: Purge the content rather than backing it up.
> - * @writeback: Attempt to immediately write content to swap space.
>   * @allow_move: Allow moving to system before shrinking. This is typically
>   * not desired for zombie- or ghost objects (with zombie object meaning
>   * objects with a zero gem object refcount)
> + * @may_writeback: Writeback is allowed. Backup may then dip into the
> + * kernel reserves, but only with writeback. See struct ttm_backup_flags.
> + * @force_writeback: Attempt to immediately write content to swap space.
>   */
>  struct ttm_bo_shrink_flags {
>  	u32 purge : 1;
> -	u32 writeback : 1;
>  	u32 allow_move : 1;
> +	u32 may_writeback : 1;
> +	u32 force_writeback : 1;
>  };
>  
>  long ttm_bo_shrink(struct ttm_operation_ctx *ctx, struct ttm_buffer_object *bo,
> diff --git a/include/drm/ttm/ttm_tt.h b/include/drm/ttm/ttm_tt.h
> index ddc9e25c10dd..2bb14b2ed0de 100644
> --- a/include/drm/ttm/ttm_tt.h
> +++ b/include/drm/ttm/ttm_tt.h
> @@ -319,12 +319,16 @@ unsigned long ttm_tt_pages_limit(void);
>  /**
>   * struct ttm_backup_flags - Flags to govern backup behaviour.
>   * @purge: Free pages without backing up. Bypass pools.
> - * @writeback: Attempt to copy contents directly to swap space, even
> + * @may_writeback: Writeback is allowed. Backup may then dip into the
> + * kernel reserves, but only while requesting writeback of the resulting
> + * dirty shmem pages. If not set, kernel reserves are never used.
> + * @force_writeback: Attempt to copy contents directly to swap space, even
>   * if that means blocking on writes to external memory.
>   */
>  struct ttm_backup_flags {
>  	u32 purge : 1;
> -	u32 writeback : 1;
> +	u32 may_writeback : 1;
> +	u32 force_writeback : 1;
>  };
>  
>  long ttm_tt_backup(struct ttm_device *bdev, struct ttm_tt *tt,
> -- 
> 2.56.1
> 
