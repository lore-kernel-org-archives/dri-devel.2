Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135E9606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 20:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L5ZmgfCz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 76C7F10E72E;
	Fri,  4 Dec 2026 20:00:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D8A910E72E;
 Fri,  4 Dec 2026 20:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796414410; x=1827950410;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=/jq+sO7eInMw36pVWOgdfyd5WGq2kqvhf5c5YhPM2DY=;
 b=L5ZmgfCzEl4vW51XgB61mjYt92oPHvsf1iBTllAaYlNS3Q3LxM+clnlJ
 V0LH9v4v+H54R4jO7Pd8+8I5ve5r3yenSVYX8r4+Hol8smkqIM5feuzQD
 labwhtRQX/8mCNONT/GY8OiJFmBlCO40/Jre1ANpMN5PvrQf6JXb5Lvyd
 pBV0vYHWpQ4/imny961FljqNxzsHzWoGiaNIasLMruplu6Q69PlbyVgqK
 4bNGymNBcfQag1cqgxuu8p2JPoTFhswlLjJeKIMt8g6lQAdDfzS4zS7+W
 SvtB+NK36NqUJjoJHjmCPgXkMdrVodNYDfRNfK0D4FY+8HDqHHSTd+c8C A==;
X-CSE-ConnectionGUID: ket2ht+kTXmVGSMh7XZb+w==
X-CSE-MsgGUID: nhG7Ri6TT9W/aW4b+evppw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5416224"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5416224"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 12:00:09 -0800
X-CSE-ConnectionGUID: /NF07HbSSC6H6OqXybCj/Q==
X-CSE-MsgGUID: fUt08tCwTcS3+6xWl7GPeg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14209898"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 12:00:09 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 12:00:08 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 12:00:08 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.0) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 12:00:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ok4v+p3itUfuIsRPF0cJY1JtRvXOsTCEl7/WugYGVT/5/jzs/irsPSwBkVU+DtN9ORmbivr5WErszCH9tP7esE3r6usg5hFf09Bs0QYoZ5rQF+JyDqLAOAAbWAsbjWuh4/RtZ2LFP1FCzqIho1e4Ha2ktL+cicolWTXbHt+6Vm+hFOHcpyebFRA8ErIZvUG787GlssQ2vjBjcJh4neGVty+pIjsGTE8RyY795mEDp2vi3vHJIDqRoAiZBgegpiDpBRQ/BmhelAV8HJu5i5QtruuhuRm0cwaTQXbPInnOQqBnOVILkXFxFk6bBOqPnGp5LemLnu6AD2tsDRVww+cFDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g7CXjt4g6MZQvJcHM7hIhBZ9F1bVGHaI3/POFI9UQJ4=;
 b=tL0hxr3baJ/Cauz420gDP7zyM9PbhJK4lJucg+fFZfLbrAtZxvML+PEC0DzNeEDUcZXHXcCeD7tXAXtxbV8VbRLL1Kq9sQPtfrdEHFdYb5VxXbeNjoJRV922wAf5k56Z9/OwQ1GqD8tu+cKjX/K1wmlugLrmQxYi8VCe+tEsVNYOMRoVndvHZXmIpNGv5sCmhfskGLnhNiyu0dsFbyyVEgqBvNuKjWBayczlEalCrtgKe+mEpS5OKbyeNzHh2ALfU4lf10dGyqt8WL+tJsREcTwaalPBSfEQCfnuilytslgGQMVp8XntZiTll0VaDccPr/qD7zzPQOacllVn2rA1gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MW3PR11MB4684.namprd11.prod.outlook.com (2603:10b6:303:5d::14)
 by SA1PR11MB8573.namprd11.prod.outlook.com (2603:10b6:806:3ab::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 20:00:04 +0000
Received: from MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315]) by MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315%7]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 20:00:04 +0000
Date: Fri, 4 Dec 2026 12:00:02 -0800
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
Subject: Re: [PATCH v6 14/35] drm/xe: Track BOs backed at a sub-optimal page
 order
Message-ID: <axMbwsLNkWr70XF5@nvishwa1-desk>
References: <20261203202352.4153159-1-matthew.brost@intel.com>
 <20261203202352.4153159-15-matthew.brost@intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203202352.4153159-15-matthew.brost@intel.com>
X-ClientProxiedBy: BY3PR04CA0016.namprd04.prod.outlook.com
 (2603:10b6:a03:217::21) To MW3PR11MB4684.namprd11.prod.outlook.com
 (2603:10b6:303:5d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PR11MB4684:EE_|SA1PR11MB8573:EE_
X-MS-Office365-Filtering-Correlation-Id: 450a5daa-c159-49c9-f621-08df52413045
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|7416014|4143699003|18002099003|22082099003|56012099006|261022105027099003|10067099003|11063799006|261021123027099003|261026121527099003|261026140227099003|261102123227099003|261009223027099003|261022075727099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: j/7EqUyfraeaQ0JnCEazDVG/AZQIQXX92sXwyqdg6+nTbtbsOjuS1WhsedsMSyuax6c7CtwFX/Q6lD+CzrBpLT3rFeaQG1ka7lDJExkrLMPphzet0q9BF/bJgjnww+gZS9Q7KVBy4PqdXAzIBTl0+vwk6on+cO+gPpTx+fYBwZWu6GV4J7qUDOL7Dbo6LVUR4AaNiUZOzleXNG7wo5r9pv0LSvfDK00bzgWMRuZXVI/y/vMkag6/ezlgq5eFEQ+JaI2ejaZ3x1vVtxO4FsaHHz8Rd7kWUkXEkvqkV7AVhK/CqFt4BDxM205Wto4Nx7k56L6xCdTrFo29fb4nFXCvI6dKIj6JyrOoifIYyNch5/5PxC4qXN3kagPPkVffTRROcpiKHLpFET/cHqe7QkY9rWJdXYd03glkRlKTXL43bOpEX5vv+xwPZSenn66s6tUhj0zT+6P6XwHpAqi+wtCiYGsz6DB8uZ+ws5t45jKyO+c0nuGlqHSMqduklBdUOfNODBLT2ZTl1kRG7vxm42ASDs3zNBvp4NjMWCpV7+pjB4mKa+JeFnVVXqiVIECMWm02uPueCtd8yu0MjDltR7YYPudgZQKrQBRuUhQdV/kYNUclDiL8xrA4LEr4DRGIVLIittm9UIQzyltxauP0YWiTFOSgEObrgSdDApQk4KO5eko=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW3PR11MB4684.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(4143699003)(18002099003)(22082099003)(56012099006)(261022105027099003)(10067099003)(11063799006)(261021123027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261009223027099003)(261022075727099003)(261021121427099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?ZkSOqE5/GqCg5uDCvyLoaeeHy0KxD56qNmcmlwgOjPi4vXGYX+tprQkc22?=
 =?iso-8859-1?Q?wb4ZgOFLdmjs/NUJo6dsJ5c+qgpKOJsac4wl2r1x2RadUOKJv/ogtq9t4+?=
 =?iso-8859-1?Q?5kIuTuXrX2yc6SGqVAB5zeBFsnusP/3tgPHxyIZKvyGaArCVO0yd/E2J+8?=
 =?iso-8859-1?Q?CBeGPRWfLIySPtuHPUmST/IicHDgkvoqJBBS6EU7aq5JEeAo5C+H8omTkR?=
 =?iso-8859-1?Q?slhRu8CDsWK/YPQax0bpQGJuFPMzylco7+PPzMVTWdXBYftziPAEBM4cA+?=
 =?iso-8859-1?Q?TEr8M160D0YSiLsFR43jGqhXonQRDhOyLwdXblFfEAS+JhuSectr/gV5Fu?=
 =?iso-8859-1?Q?wAIEK3hhkIkD8yl7ew7z9wZ/PGtxS880MMorpMrB8jOKGjn+M1qjLmkHVF?=
 =?iso-8859-1?Q?1no8Y35ykgCMNQsuNP0kE8H2lnEK356Vjz3T4QFJj31ZQEZuB5O1sZdRGS?=
 =?iso-8859-1?Q?2dIlLkLeQckJhEinyMaJ/dgSlgLhTrUx6AAedi1f6Ma5eaAtNlGI7AbD/E?=
 =?iso-8859-1?Q?+Z6wN/XP/TcA8lIpWh/jERg8QvlSqGVwaLn7vosfInsGJrZ8GrDTaVjhMV?=
 =?iso-8859-1?Q?ZOzpZcuLe/IR8se+qEgb9GIbgaanl68Rom8b2b1pWwoL2zts4zrO8lv/50?=
 =?iso-8859-1?Q?MUMtbYbqSbJcF/mbWwfvY7PV1pTPL+GP06lt9QCACnMbEvkAZOUZv4gAE8?=
 =?iso-8859-1?Q?P0PkFEu+EuWFZSP3aTTPd0YtCHHBXCruoJohKsJIOe+AqCYvRVZ+pUOwgZ?=
 =?iso-8859-1?Q?Ua8cnTXvKl6kATDmvAocW8Ya8DG65EMtWrkqrv5qd3AItPI65uQ2Xf7k2i?=
 =?iso-8859-1?Q?6c9hZut6x99Sft0X04Phlc8VswFp25vmCpmPH8x3O/EdYpNNqrr9ilz62e?=
 =?iso-8859-1?Q?VU1Cg4hGbVJe4oZUC2uEzPXag6LIKPT601BFYjPU37UymxMDT9XexP+0Yc?=
 =?iso-8859-1?Q?rCFDZJWhIuAaMjowc3b8Wn0IMsyLZxTD+goxn+vkSiMWJvG2GBfibcbo8A?=
 =?iso-8859-1?Q?Qr34ZJ5dlQXc/W32H+7iyUuLFt7RvPhSedr+wIvH5XD3+F6Cn7UcTcm/W5?=
 =?iso-8859-1?Q?yw6FJlXsmzw3wpf+GGpI4yFGEGaH/chGcNrjNCzskY8Kt0DomBV9VgbglO?=
 =?iso-8859-1?Q?+U8sghQfHYzOlBqqG9chwwaj+2vYB6e+ONpa5w/yTna4fmZfjBp3TCOaHi?=
 =?iso-8859-1?Q?ZW+LP7ffitYQpffEagylM9ZbbE3F32bI6pGz2hORFt4gaWyB0FhyC8aT5I?=
 =?iso-8859-1?Q?1qTyXmUrxmYXLwvBw9IH2rYDEUwBuNXxahTCN8l8rnDSWxYQs9RmIPSaCa?=
 =?iso-8859-1?Q?6Mx5S1vHjXS8yZn/ruG3kHzMSr5GX4tVnReikWG0ae7zng0exODoaG9qFv?=
 =?iso-8859-1?Q?ic1HuYVgSs97OWCjpXbgIbNbMSmIDxPQI6XQZUIhW5A6xOpY4f5OjLeKz9?=
 =?iso-8859-1?Q?EYOmYUa9kcm16IlrqkyVxhvzOOgOgPH0rChueU0kOPc4E+RPcxDPH/d/IL?=
 =?iso-8859-1?Q?9PIACxSp2+AesCWraLnyvhHZpcivS8ed+1KPz1OlzXNEWrsEwKEUtnv8nc?=
 =?iso-8859-1?Q?5+9yeaHg/uAYsIjHGJ2C8Fq/GEKwnS0mpdR9YYn0dJ+gEiTq+vtYQQPslv?=
 =?iso-8859-1?Q?bkaX/5LnoWEVZ+HNL/rzUiWCmjyUExfbONorDDcS21IH9HATLh/+0b68Uw?=
 =?iso-8859-1?Q?+t9q+94NtpLWShgwrWfiMIHVcDQUFw7r4AVnQ8x3JENbJNoqOy928sHxRG?=
 =?iso-8859-1?Q?zuuAxYbTYmErcpaTbGTSAbLJEneBSdW0RyK05vBaYa2MzvrwxAjV9lm2EH?=
 =?iso-8859-1?Q?hTre/G6vKFlYrBv4dmpA6wS8xSTvL1TA8Jlx8hW7dLRw9ZJua/s1?=
X-Exchange-RoutingPolicyChecked: eCG8zWeMGxAwvKsQy+kUROfn9MANOON2J9s2suxz6VU2ZtM8ijJmZLCZtEW7boMaVMGi0+o5M1rKjs/NDNLZfGAtMnX4R1Leei2mrX42T/hcjTG9/s4mco8tLKI7Y0GwYSeuoPDCpMeh05FY/zTnxs3H+QNBJheQL8E7KMOf1Gug3MVlRpmiEZ2xl3JaIFU4GKDsY4kgNKYMpZl5PAyDaobXC3VJISbSlOy0fD/0+bkYha0XQwHX/s17SWRpStB85EUb0FtdhuwsZL4x25+uNtOYFXLAXc9k4HJdHj4CkULGP9ZaRmXNOn8x8+92Lpfo6YwH92UJZqmW3jHdI7+0NQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 450a5daa-c159-49c9-f621-08df52413045
X-MS-Exchange-CrossTenant-AuthSource: MW3PR11MB4684.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 20:00:04.7309 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8o+usXsjSRH/fcR4Mm5fVGr5YnWMmr6czDzA2IvIbC4K1CiDhaYScONUlbjLKvp6hWZvZFXoOVo/h22tYG2py7he2uI3wf+ekFDEnghis/uBi0LBPJq9QDWTBWgaE6VO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8573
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 12:23:31PM -0800, Matthew Brost wrote:
>Add per-device tracking of BOs whose backing TT pages were allocated
>below the pool's beneficial order, as reported by the
>TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED tt page flag (read via
>ttm_tt_is_beneficial_order_failed()). These BOs are future candidates for
>a defragmentation pass that reallocates their pages at the beneficial
>order.
>
>Add a mem.defrag sub-struct (lock, list) to struct
>xe_device and a defrag_link to struct xe_bo, initialised at BO create
>and device init. Membership is updated from xe_bo_move() via
>xe_bo_defrag_update(): a BO is added when it is a populated, needed,
>non-pinned ttm_bo_type_device object flagged
>TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED, and removed otherwise. BOs are also
>removed on pin, on purge, moved to dontneed, and at destroy.
>
>Only ttm_bo_type_device BOs are tracked.
>
>Defragmentation is disabled on VF platforms requiring CCS save/restore
>(IS_VF_CCS_NEEDED, a static platform check that, unlike IS_VF_CCS_READY,
>does not change during probe), where reallocating BO backing would
>interfere with CCS metadata migration (currently broken for VF
>migration);
>xe_bo_defrag_supported() gates such BOs out of the tracking list.
>
>v4:
> - Drop defrag count in favor of only defrag sets reclaim bits
> - Call xe_bo_defrag_update on CPU fault (Niranjana)
> - Add comment about dma-resv to __xe_bo_defrag_remove (Niranjana)
> - Hook pin/unpin tracking into xe_bo_(un)pin_account() so display fb
>   pins are covered (Sashiko)
> - Leave list membership untouched on a failed move (Sashiko)
> - Only update on CPU fault when the fault populated the tt, and skip the
>   lock for already-linked BOs (Sashiko)
> - Gate on static IS_VF_CCS_NEEDED rather than IS_VF_CCS_READY
>v5:
> - Drop mention of count in commit message (Sashiko)
> - Try not to contend on defrag list lock on CPU faults (Sashiko)
> - Make sure FB pin works with defrag (Sashiko)
> - Only update defrag list on successful move (Sashiko)
>v6:
> - Drop no-op xe_bo_defrag_update() on CPU fault, a populated BO is in
>   SYSTEM and gets tracked on its SYSTEM->TT move (Sashiko)
> - Only track BOs with system placement, excludes DG2 FlatCCS TT pages
>   (Sashiko)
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
>Signed-off-by: Matthew Brost <matthew.brost@intel.com>

LGTM.
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>

>---
> drivers/gpu/drm/xe/xe_bo.c           | 143 +++++++++++++++++++++++++++
> drivers/gpu/drm/xe/xe_bo.h           |   1 +
> drivers/gpu/drm/xe/xe_bo_types.h     |   6 ++
> drivers/gpu/drm/xe/xe_device.c       |   2 +
> drivers/gpu/drm/xe/xe_device_types.h |  14 +++
> drivers/gpu/drm/xe/xe_sriov_vf_ccs.c |  17 +---
> drivers/gpu/drm/xe/xe_sriov_vf_ccs.h |  23 +++++
> 7 files changed, 190 insertions(+), 16 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
>index ff5610ba4b74..382f4664287c 100644
>--- a/drivers/gpu/drm/xe/xe_bo.c
>+++ b/drivers/gpu/drm/xe/xe_bo.c
>@@ -585,6 +585,9 @@ static void xe_bo_account_unpin(struct xe_bo *bo)
> 		xe_ttm_tt_account_add(xe, bo->ttm.ttm);
> }
>
>+static void xe_bo_defrag_update(struct xe_bo *bo);
>+static void xe_bo_defrag_remove(struct xe_bo *bo);
>+
> /**
>  * xe_bo_pin_account() - Pin a bo and account its pages for the shrinker
>  * @bo: The buffer object to pin.
>@@ -598,6 +601,7 @@ void xe_bo_pin_account(struct xe_bo *bo)
> {
> 	ttm_bo_pin(&bo->ttm);
> 	xe_bo_account_pin(bo);
>+	xe_bo_defrag_remove(bo);
> }
>
> /**
>@@ -612,6 +616,7 @@ void xe_bo_unpin_account(struct xe_bo *bo)
> {
> 	xe_bo_account_unpin(bo);
> 	ttm_bo_unpin(&bo->ttm);
>+	xe_bo_defrag_update(bo);
> }
>
> static void update_global_total_pages(struct ttm_device *ttm_dev,
>@@ -1112,6 +1117,7 @@ void xe_bo_set_purgeable_state(struct xe_bo *bo,
>
> 	bo->purgeable.state = new_state;
> 	xe_bo_set_purgeable_shrinker(bo, new_state);
>+	xe_bo_defrag_update(bo);
> }
>
> /**
>@@ -1161,6 +1167,123 @@ int xe_ttm_bo_purge(struct ttm_buffer_object *ttm_bo, struct ttm_operation_ctx *
> 	return 0;
> }
>
>+/**
>+ * xe_bo_defrag_init_early() - Initialize the device defrag BO tracking
>+ * @xe: The xe device
>+ *
>+ * Initialize the list and lock used to track BOs whose backing TT
>+ * pages were allocated at a sub-optimal order.
>+ */
>+void xe_bo_defrag_init_early(struct xe_device *xe)
>+{
>+	spin_lock_init(&xe->mem.defrag.lock);
>+	INIT_LIST_HEAD(&xe->mem.defrag.list);
>+}
>+
>+/*
>+ * xe_bo_defrag_supported() - Whether background defragmentation is usable
>+ * @xe: xe device instance
>+ *
>+ * Defragmentation forces TTM moves that reallocate a BO's backing. On a VF
>+ * platform that requires CCS save/restore this interacts badly with CCS
>+ * metadata migration (which is currently broken for VF migration), so disable
>+ * it there: gate BOs out of the defrag list and skip the up-front reclaim
>+ * backoff that assumes a later in-place upgrade. This is a static platform
>+ * check so the answer can't change during probe, after BOs have been
>+ * allocated or tracked.
>+ */
>+static bool xe_bo_defrag_supported(struct xe_device *xe)
>+{
>+	return !IS_VF_CCS_NEEDED(xe);
>+}
>+
>+static bool xe_bo_needs_defrag(struct xe_bo *bo)
>+{
>+	struct ttm_buffer_object *ttm_bo = &bo->ttm;
>+	struct ttm_tt *tt = ttm_bo->ttm;
>+
>+	xe_bo_assert_held(bo);
>+
>+	/*
>+	 * Only BOs that may live in system memory: a BO without system
>+	 * placement in TT is merely evicted and will return to VRAM, so
>+	 * defragging its backing is wasted work. On pre-Xe2 DGFX this also
>+	 * excludes the BOs whose tt carries trailing FlatCCS backup pages,
>+	 * which the defrag copy does not preserve.
>+	 */
>+	return xe_bo_defrag_supported(xe_bo_device(bo)) &&
>+		ttm_bo->type == ttm_bo_type_device && tt &&
>+		(bo->flags & XE_BO_FLAG_SYSTEM) &&
>+		!xe_bo_madv_is_dontneed(bo) &&
>+		ttm_tt_is_populated(tt) &&
>+		ttm_tt_is_beneficial_order_failed(tt) &&
>+		ttm_bo->resource && ttm_bo->resource->mem_type == XE_PL_TT &&
>+		!xe_bo_is_pinned(bo);
>+}
>+
>+static void xe_bo_defrag_add(struct xe_bo *bo)
>+{
>+	struct xe_device *xe = xe_bo_device(bo);
>+
>+	xe_bo_assert_held(bo);
>+	xe_assert(xe, xe_bo_needs_defrag(bo));
>+
>+	/*
>+	 * Under the dma-resv lock only the dying-BO path in the worker can
>+	 * unlink @bo without it, so an already-linked BO needs no locking.
>+	 */
>+	if (!list_empty(&bo->defrag_link))
>+		return;
>+
>+	scoped_guard(spinlock, &xe->mem.defrag.lock) {
>+		if (list_empty(&bo->defrag_link))
>+			list_add_tail(&bo->defrag_link, &xe->mem.defrag.list);
>+	}
>+}
>+
>+static void __xe_bo_defrag_remove(struct xe_bo *bo)
>+{
>+	struct xe_device *xe = xe_bo_device(bo);
>+
>+	/*
>+	 * dma-resv optional version, should only be directly when BO being
>+	 * destroyed
>+	 */
>+
>+	guard(spinlock)(&xe->mem.defrag.lock);
>+	if (!list_empty(&bo->defrag_link))
>+		list_del_init(&bo->defrag_link);
>+}
>+
>+static void xe_bo_defrag_remove(struct xe_bo *bo)
>+{
>+	xe_bo_assert_held(bo);
>+
>+	if (list_empty(&bo->defrag_link))
>+		return;
>+
>+	__xe_bo_defrag_remove(bo);
>+}
>+
>+/**
>+ * xe_bo_defrag_update() - Update defrag list membership for a BO
>+ * @bo: The buffer object
>+ *
>+ * Add @bo to the device defrag list when it is a ttm_bo_type_device BO resident
>+ * in XE_PL_TT with a populated TT whose pages were allocated at a sub-optimal
>+ * order (ttm_tt_is_beneficial_order_failed()) and it isn't pinned. Otherwise
>+ * ensure it is removed from the list.
>+ */
>+static void xe_bo_defrag_update(struct xe_bo *bo)
>+{
>+	xe_bo_assert_held(bo);
>+
>+	if (xe_bo_needs_defrag(bo))
>+		xe_bo_defrag_add(bo);
>+	else
>+		xe_bo_defrag_remove(bo);
>+}
>+
> static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
> 		      struct ttm_operation_ctx *ctx,
> 		      struct ttm_resource *new_mem,
>@@ -1413,6 +1536,14 @@ static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
> 	if (!ret && ttm_bo->resource && ttm_bo->resource->mem_type == XE_PL_TT)
> 		bo->lru_stamp = jiffies;
>
>+	/*
>+	 * On failure TTM restores the BO's previous backing (for a defrag move
>+	 * only after we return, while bo->ttm is still the new tt), so leave
>+	 * the defrag list membership untouched.
>+	 */
>+	if (!ret)
>+		xe_bo_defrag_update(bo);
>+
> 	return ret;
> }
>
>@@ -1529,6 +1660,15 @@ static long xe_bo_shrink_purge(struct ttm_operation_ctx *ctx,
> 	if (lret > 0) {
> 		xe_ttm_tt_account_subtract(xe, bo->ttm);
> 		update_global_total_pages(bo->bdev, -(long)tt->num_pages);
>+
>+		/*
>+		 * The pages are gone, so a tracked BO no longer needs defrag.
>+		 * This shrinker purge path frees pages without going through
>+		 * xe_bo_move(), so drop any stale defrag list entry here. Ghost
>+		 * bos are never tracked, so guard for real xe bos.
>+		 */
>+		if (xe_bo_is_xe_bo(bo))
>+			xe_bo_defrag_remove(ttm_to_xe_bo(bo));
> 	}
>
> 	return lret;
>@@ -2171,6 +2311,8 @@ static void xe_ttm_bo_destroy(struct ttm_buffer_object *ttm_bo)
> 		list_del(&bo->vram_userfault_link);
> 	mutex_unlock(&xe->mem_access.vram_userfault.lock);
>
>+	__xe_bo_defrag_remove(bo);
>+
> 	kfree(bo);
> }
>
>@@ -2689,6 +2831,7 @@ struct xe_bo *xe_bo_init_locked(struct xe_device *xe, struct xe_bo *bo,
> 	bo->ttm.base.funcs = &xe_gem_object_funcs;
> 	bo->ttm.priority = XE_BO_PRIORITY_NORMAL;
> 	INIT_LIST_HEAD(&bo->pinned_link);
>+	INIT_LIST_HEAD(&bo->defrag_link);
> #ifdef CONFIG_PROC_FS
> 	INIT_LIST_HEAD(&bo->client_link);
> #endif
>diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
>index 6a1ae07d2904..4ec3a2dbaf68 100644
>--- a/drivers/gpu/drm/xe/xe_bo.h
>+++ b/drivers/gpu/drm/xe/xe_bo.h
>@@ -231,6 +231,7 @@ void xe_bo_unpin_external(struct xe_bo *bo);
> void xe_bo_unpin(struct xe_bo *bo);
> void xe_bo_pin_account(struct xe_bo *bo);
> void xe_bo_unpin_account(struct xe_bo *bo);
>+void xe_bo_defrag_init_early(struct xe_device *xe);
> int xe_bo_validate(struct xe_bo *bo, struct xe_vm *vm, bool allow_res_evict,
> 		   struct drm_exec *exec);
>
>diff --git a/drivers/gpu/drm/xe/xe_bo_types.h b/drivers/gpu/drm/xe/xe_bo_types.h
>index beae25d3ad4b..dc5b12316bf0 100644
>--- a/drivers/gpu/drm/xe/xe_bo_types.h
>+++ b/drivers/gpu/drm/xe/xe_bo_types.h
>@@ -78,6 +78,12 @@ struct xe_bo {
> 	struct ttm_bo_kmap_obj kmap;
> 	/** @pinned_link: link to present / evicted list of pinned BO */
> 	struct list_head pinned_link;
>+	/**
>+	 * @defrag_link: link into @xe_device.mem.defrag.list for BOs whose
>+	 * backing TT pages were allocated at a sub-optimal order. Protected by
>+	 * @xe_device.mem.defrag.lock.
>+	 */
>+	struct list_head defrag_link;
> #ifdef CONFIG_PROC_FS
> 	/**
> 	 * @client: @xe_drm_client which created the bo
>diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
>index ebdeb47a9584..081a34425181 100644
>--- a/drivers/gpu/drm/xe/xe_device.c
>+++ b/drivers/gpu/drm/xe/xe_device.c
>@@ -549,6 +549,8 @@ int xe_device_init_early(struct xe_device *xe)
> 	if (err)
> 		return err;
>
>+	xe_bo_defrag_init_early(xe);
>+
> 	xe->preempt_fence_wq = alloc_ordered_workqueue("xe-preempt-fence-wq",
> 						       WQ_MEM_RECLAIM);
> 	xe->rebind_wq = alloc_workqueue("xe-rebind-wq", WQ_UNBOUND, 0);
>diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
>index 654cfea9abd6..5273d5663570 100644
>--- a/drivers/gpu/drm/xe/xe_device_types.h
>+++ b/drivers/gpu/drm/xe/xe_device_types.h
>@@ -326,6 +326,20 @@ struct xe_device {
> 		 */
> 		atomic_long_t dma_mapped_pages_svm[NR_PAGE_ORDERS];
> #endif
>+		/**
>+		 * @mem.defrag: Tracking of BOs whose backing TT pages were
>+		 * allocated at a sub-optimal (smaller than beneficial) order.
>+		 *
>+		 * Such BOs are candidates for a future defragmentation pass that
>+		 * tries to reallocate their pages at the device's beneficial
>+		 * order. Only ttm_bo_type_device BOs are tracked.
>+		 */
>+		struct {
>+			/** @mem.defrag.lock: Protects @mem.defrag.list. */
>+			spinlock_t lock;
>+			/** @mem.defrag.list: List of struct xe_bo defrag_link. */
>+			struct list_head list;
>+		} defrag;
> 	} mem;
>
> 	/** @sriov: device level virtualization data */
>diff --git a/drivers/gpu/drm/xe/xe_sriov_vf_ccs.c b/drivers/gpu/drm/xe/xe_sriov_vf_ccs.c
>index a54138461f44..40ede31107dc 100644
>--- a/drivers/gpu/drm/xe/xe_sriov_vf_ccs.c
>+++ b/drivers/gpu/drm/xe/xe_sriov_vf_ccs.c
>@@ -272,21 +272,6 @@ int xe_sriov_vf_ccs_register_context(struct xe_device *xe)
> 	return err;
> }
>
>-/*
>- * Whether GuC requires CCS copy BBs for VF migration.
>- * @xe: the &xe_device instance.
>- *
>- * Only selected platforms require VF KMD to maintain CCS copy BBs and linked LRCAs.
>- *
>- * Return: true if VF driver must participate in the CCS migration, false otherwise.
>- */
>-static bool vf_migration_ccs_bb_needed(struct xe_device *xe)
>-{
>-	xe_assert(xe, IS_SRIOV_VF(xe));
>-
>-	return !IS_DGFX(xe) && xe_device_has_flat_ccs(xe);
>-}
>-
> /*
>  * Check for disable migration due to no CCS BBs support in GuC FW.
>  * @xe: the &xe_device instance.
>@@ -345,7 +330,7 @@ int xe_sriov_vf_ccs_init(struct xe_device *xe)
> 	xe_assert(xe, IS_SRIOV_VF(xe));
>
> 	if (!xe_sriov_vf_migration_supported(xe) ||
>-	    !vf_migration_ccs_bb_needed(xe) ||
>+	    !xe_sriov_vf_ccs_needed(xe) ||
> 	    !vf_migration_ccs_bb_support_check(xe))
> 		return 0;
>
>diff --git a/drivers/gpu/drm/xe/xe_sriov_vf_ccs.h b/drivers/gpu/drm/xe/xe_sriov_vf_ccs.h
>index e1034d852104..572cd2c42702 100644
>--- a/drivers/gpu/drm/xe/xe_sriov_vf_ccs.h
>+++ b/drivers/gpu/drm/xe/xe_sriov_vf_ccs.h
>@@ -34,4 +34,27 @@ static inline bool xe_sriov_vf_ccs_ready(struct xe_device *xe)
> 	IS_SRIOV_VF(xe__) && xe_sriov_vf_ccs_ready(xe__); \
> 	})
>
>+/**
>+ * xe_sriov_vf_ccs_needed() - Whether GuC requires CCS copy BBs for VF migration
>+ * @xe: the &xe_device instance.
>+ *
>+ * Only selected platforms require VF KMD to maintain CCS copy BBs and linked
>+ * LRCAs. Unlike xe_sriov_vf_ccs_ready(), this is a static platform property,
>+ * valid from probe onwards and independent of whether CCS save/restore was
>+ * actually set up.
>+ *
>+ * Return: true if VF driver must participate in the CCS migration, false
>+ * otherwise.
>+ */
>+static inline bool xe_sriov_vf_ccs_needed(struct xe_device *xe)
>+{
>+	xe_assert(xe, IS_SRIOV_VF(xe));
>+	return !IS_DGFX(xe) && xe->info.has_flat_ccs;
>+}
>+
>+#define IS_VF_CCS_NEEDED(xe) ({ \
>+	struct xe_device *xe__ = (xe); \
>+	IS_SRIOV_VF(xe__) && xe_sriov_vf_ccs_needed(xe__); \
>+	})
>+
> #endif
>-- 
>2.34.1
>
