Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE591606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 19:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MYDUuQkq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 306C3112493;
	Wed,  2 Dec 2026 19:45:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9639311248E;
 Wed,  2 Dec 2026 19:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796240733; x=1827776733;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=A2K/OwaBVYDzQU/1PuJvWJzj4pQB6a5q3+GfvGGDukg=;
 b=MYDUuQkqyi1HDnW58WS2oUOmDPzEO6pD8kQY1UvN4sNpvloQVSCYYA+A
 6IpfGWmR7LiCf4KG1TGKsu50Xg3euWxlu+WVqVlhjSH4cmI8FdMzin7dA
 inNm3XjaYvth0kjI1Rn7pXwSKrYPZnJmIF8Lv8hmaz0osH7h5eEVAzQRa
 MNn4dFjQ1qUi9bktUF3vIGJ4C3D/lo4PYLNzqEDmpcBNNtwWQBXPeg3tY
 4yD7I0KPk6liShPGgSpnqyYFI6xF4A9BLnFKuuKT+xWJ6+2EsB5cPlpBG
 H0t2FPnfFO6RHRm5bdeMzFc/ADGLRFG+2f5BMDhA65QurArX3XgHZxSck A==;
X-CSE-ConnectionGUID: Qn99lHiZS5WZiPJ4sIfVFA==
X-CSE-MsgGUID: DfttypFZQneG4bH/FaelSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5190484"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5190484"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 10:56:22 -0800
X-CSE-ConnectionGUID: hRfK80BBTgS8aZp1PJRodA==
X-CSE-MsgGUID: soRi917aTDyQOptl7Jll2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13467413"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 10:56:23 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 10:56:21 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 10:56:21 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.27)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 10:56:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xz370kATQILP0H1NCfV/Yuh5kwqq6q9HXfhuvVjuKmdl9x19CC+qDu2pr3Sul6aCyaxPoqiHW8HMEcPI+M1FSZxoUpSEfFvhxVXWiWEwnp3fBwGXL24nEjfmRjy96s3Q06ytoIhPOv3zMTF337FndrrHWydZMvTUF1v5NbtcjR5l0UIIYj8AcH+AvEXCRLG8PAPiokpK8q1dnGUei30t0wGli1V7fKmeOnoMCpOClC1UCmpQbt4sLXjZboyqz3vbBef5mUHhFcHTwLnLqDWULk3P4RiRULlfj4dz+3twc2Z548VDZ/MetB9eFzyP869MUcybiMtpHawt47z9fqbb1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A2K/OwaBVYDzQU/1PuJvWJzj4pQB6a5q3+GfvGGDukg=;
 b=B7k5PUmIG1fWh/nfcBk1KSxBzbZ/hCS8O0dmGTu/JftJbW4LP7dctcxctjQQ8Sa0voZ/v3Fm1wgirjeToP7gW4rZRy53L+uU/8kLrkmh/rxsLpqInAUs2+Pyt2wzuOfkCc5RDUug/p16mYs7THtdzPleNWKGdCZfqteEghkooYQcWV7RJH3K4mjy73xhG2zwg7SuzrsT7Ec2m6STDoVCLnyU4piTx1h8qNvrBl5KFCNnkx9IWOlM4TKqs0I6pEBW2DPZaZRZm629aZBbikoXa5VQgRMNgmhT3s/CO/+lAMgoa4gDMMPIktkLIygrEEYIXQdmZ83chdG2//8tP0lbwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB7992.namprd11.prod.outlook.com (2603:10b6:510:25b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 18:56:19 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 18:56:18 +0000
Date: Wed, 2 Dec 2026 13:56:14 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <riana.tauro@intel.com>,
 <tejas.upadhyay@intel.com>, <zachary.mckevitt@oss.qualcomm.com>,
 <aravind.iddamsetty@linux.intel.com>
Subject: Re: [PATCH v8 0/3] drm/xe: Expose retired VRAM pages via drm-ras
Message-ID: <axBpzsm7tKwbLq92@intel.com>
References: <20261202150056.337399-5-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202150056.337399-5-rodrigo.vivi@intel.com>
X-ClientProxiedBy: PH7P220CA0025.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:326::27) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB7992:EE_
X-MS-Office365-Filtering-Correlation-Id: 463291d0-a6c3-475c-4f99-08df50a5f2ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|10067099003|56012099006|260925021311599003|260925021911599003|260925022911599003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261026140227099003|261026121527099003|261021121427099003|261102123227099003|261009221227099003|261009223027099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: aMtu2BYmvhB7xR41v4KUSwrTeM48xCbfnYX2CIAP++eSV5l/+uEJTm3IvigSm1/eBISETApAczzGk4fl/5VT5MpcAd2B1fhXX4/9oQMpxAImMSMNBODNmdxSfLfNQooSQV+P1C9531jMUCiNyxBWXAp7QWhx04YKVpx2HquMi2FUxF2tKQ7yAVvL7nilnPl+jpwRRpJZ1oJ3BZHL6Dpsy28djSjuZKaMRoYhVPz74ggGVyEIGWXI1Ln1p+wm4sFDLEEiyloHIlCsewCSTZY3kvcpyCRCWDPL2NWRp5q4Lp733PuZQI4k9VoD0v9LsSav1cZDVFEN1pODoWXB57lsyoT+g/CboVpOo2kTMsp25dEQTQopY06P/vLK6JUrngPgPXkBEUs/bWVopbKZjsWPWkORYGJXB70XlH3fq8xYsGjL+55vrc1tdEP02uTTSlY+FdXqzjLBI/4czNwkQ0zyeB6EILVxI1vLzXDBtfKZp91ZSMsjFM6YCB1eTIDpjW1q4Cc155eOodcVVEA5yXt1RtbyFG7w78MWYghp7MT0BOA75dKh/2uEVMQ8VJGc0BRR9qxrTxhSTlYNB4zyhsHpLAJFj4fHVtSXA8UZQVgHnKfSct6uA53aMzpCnLS0eDgO
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(260925021311599003)(260925021911599003)(260925022911599003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009221227099003)(261009223027099003)(5023799004)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UYeSB/OgfFG0v2d/lwVYAH35L/AiuD/gbWBszdK2FiH0UGwYKqfqMV03ifHa?=
 =?us-ascii?Q?bnVVxW1gnwX+Q3RxdED7wTHMQcQSChXioguyffy+Ytf458T9AC5bahvPLcz5?=
 =?us-ascii?Q?pd6Mf4ree6dCKj8Pf5HuliUgKwiIb0oYKwjiF6bPsZ5qv/8ukQX/rEc9VKe1?=
 =?us-ascii?Q?tj9UevqReLM4wUBPCK2EiHRjcouu9BwOspW6SMOl00Wa52zz3jbkvWbyzid9?=
 =?us-ascii?Q?zJHWIWk+GXtsyZeJd1npR5+tsTtTuXbDrko3gIHnYloblDCZDQfm7qYPxf9t?=
 =?us-ascii?Q?6oFkUWx40LyYYH8FHvn5OAb12V+ZyaXswaNrvETkWBIluBcCWmQ3BNRi/Qyl?=
 =?us-ascii?Q?QDzSBAs7jURvMvZ1SWdWaeHGAXZFcf0lMJoPfNLszXkLfehkcx2kwj9tBZwo?=
 =?us-ascii?Q?Ir3YaiCXYfEAcrfoNrbJ90TAJiOZUEGEaDehy1jUXgiTRUg6JE8FIN6HaVaQ?=
 =?us-ascii?Q?sJ2wq7qBvLfn7jtmJ/Xdg0G9txTsyXrrgGaNnTc8WupdV9a02EW9Azf326Np?=
 =?us-ascii?Q?klKZAImYM/dEkWlRVTp39GmA9bTVrzLHQ4GjqzoQZyqAAxGtbnQTv0rndlhN?=
 =?us-ascii?Q?pkoapGKgpWUAL/Bbrai1jpuVKRiv976mgpgfB6oqAj05qgPBagH9Ebz5Sfk4?=
 =?us-ascii?Q?b1VVz5FVsaWu6Lc6InBXXgb7BvMAUEnK5uQrJ+3QOVkiXkz47u77aogoNF2S?=
 =?us-ascii?Q?T4cJHSaREHMopF3T6GTsh0QJrQvqZPdQxH/4IyG71PbNZCLARg/bOfabp0w/?=
 =?us-ascii?Q?q9h9bpZxX4PtDWrtHL2ikL4vEGC7i5PoLtjzpktSIA9wvsE022PkknREQxeK?=
 =?us-ascii?Q?eC5Ea6UNtBNuBO7GxnCk/kzleOwBjgROAy7Aencrixape6UkmlsmP+fWSfTs?=
 =?us-ascii?Q?wMGNmGYnm76vBu+WTt09bqhNFOmM3NBAlSf+gdlXYFUTUd9WjMploHU8SLnB?=
 =?us-ascii?Q?kw4IonjOKg4Wxm7mAX+OvcWzQIQRHNPz/NaK6f5e9EvFcDFBp9tFU+XGPSvs?=
 =?us-ascii?Q?k4gnBVVacX9O/Hfjr5S/IP+yDYN+gfzKvGFgqAvMD4/ybwNBC7q81kNw13O1?=
 =?us-ascii?Q?O2AddfPNnzbjltUBgQrh1z1XF/+yaEd402SRIcHlZWtSwqx0fVSBSCRCumeW?=
 =?us-ascii?Q?X8vgm5Nr5lb/giMzGbctxaLYmM7EM4u06LM/6F8Uq7JH1bpsJ4oD3Hm/vroE?=
 =?us-ascii?Q?+60MOrLIToBia6zud7/hAfSYqZdqkG6WPd8pjvGQuf+XeIblFwJce8DgI28h?=
 =?us-ascii?Q?LJCN3fvZZOQbeDVHr4zphNa3o0+bov38NeqO72otHbpgat5NE4zMg2Tm1hiQ?=
 =?us-ascii?Q?DXSbD63hWD0wMz9z87Jz+KZUO7SwS+b9a69wSIhZduWHfnWwfVGEHKBOTBmq?=
 =?us-ascii?Q?hA/tIeh4IjB4AZVVWurkxqItclkvbcbq4IxuH3zHlQh4sZ80rMv3xKR88JZG?=
 =?us-ascii?Q?bmeU4bzxLkjEz+tgNisRjl8s+upxbPuXWjLPEU6Wfa8Pf89c242oT0hNvPbz?=
 =?us-ascii?Q?LgJ5QX842jsrTCv0nYnfNTQ+nXDkcIR+aCwqrZDXT5M0+QuRHOiQ0G0KC+zK?=
 =?us-ascii?Q?3hprSggKe2f65rPwAcjhT5YRmKkbo+za04quXY8zs6anX4UQyRl72KfJ+uDG?=
 =?us-ascii?Q?M/dwcXWC53A4QEIeAAxJ3fH5Bc+dkNUG0YhmrNqAXxR/sviNbT3chnn0CabE?=
 =?us-ascii?Q?b7zV4vgQYgNDPsmTmsgl3kv94By5iCS+0jd8x5joJ+uf3bz2wOYKVf1ekbYc?=
 =?us-ascii?Q?XbxndnofhA=3D=3D?=
X-Exchange-RoutingPolicyChecked: YEB775x893MkNH67gyj52l3gBKyXnlo9iHrQVYdNhoQXgqKqnFaYVuoeHH1jreB/Hvwc+nyjfVKAgwYYq6ofh7ITCsgBXMRcs8b49XIviKNQctsQncm3ZOmkQwrHZgUcQIQCcoAkjPdv+2vZ7VGTW1mrxdsT+dOHxqTMwOBPmzx63K7c6Sj5Sa6jQJRFNDQPod8br4gYO4LfnIgZgacWa+z2ZHYbqOLpYxWEW/492Wf5qDUM9lC0BEkh1TkMQhvZ+gFatksRneoyNr/lioDmfpeRW4tSbomv3c04/aNw7GZuwYssI+jTgkTCtB1SmvOlOKPlVVYgvQ81fr+C1qmYRw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 463291d0-a6c3-475c-4f99-08df50a5f2ac
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:56:18.3779 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Weyga0wBaXyeEqDlHJ0FrFXdnuuWyC3LDCVA3cJpNEd/CfzT5/OM9icxY5kAXZHAZGCRPhuqasNOJa+MALLdjg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB7992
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 10:00:57AM -0500, Rodrigo Vivi wrote:
> This is v8 of:
> 
> https://lore.kernel.org/dri-devel/cover.1796060999.git.rodrigo.vivi@intel.com/
> 
> Changes:
> - Document the retired-pages node type in drm-ras.rst (Riana).
> - Rebase on the enable_vram_page_offline configfs attribute, which
>   fixes the build on today's drm-tip (Riana).

Patches 1 and 2 pushed to drm-misc-next. Patch 3 depends on commit
a6276b686dd3 ("drm/xe: Invert vram_page_offline configfs attribute")
that is only on drm-xe-next. So, it will go through
drm-xe-next after the next backmerge of drm-next later.

Thank you all.

> 
> Userspace consumers:
> - IGT test and tool:
>   https://lore.kernel.org/igt-dev/20261127181133.801215-10-rodrigo.vivi@intel.com/T/#t
> - Level Zero sysman:
>   https://github.com/intel/compute-runtime/pull/1071
> - XPU Manager:
>   https://github.com/intel/xpumanager/pull/200
> 
> The node can also be read with the in-tree ynl tool, without any changes:
> 
>   ./tools/net/ynl/pyynl/cli.py --spec Documentation/netlink/specs/drm_ras.yaml \
>       --dump get-retired-pages --json '{"node-id": 2}'
> 
> Thanks,
> Rodrigo.
> 
> Aravind Iddamsetty (2):
>   drm/ras: Add retired-pages node type
>   drm/xe: Expose retired VRAM pages via drm-ras
> 
> Rodrigo Vivi (1):
>   drm/ras: Check the node type in node lookups
> 
>  Documentation/gpu/drm-ras.rst            |  23 +-
>  Documentation/netlink/specs/drm_ras.yaml |  78 ++++++-
>  drivers/gpu/drm/drm_ras.c                | 282 +++++++++++++++++++++--
>  drivers/gpu/drm/drm_ras_nl.c             |  26 +++
>  drivers/gpu/drm/drm_ras_nl.h             |   6 +
>  drivers/gpu/drm/xe/xe_drm_ras.c          |  78 +++++++
>  drivers/gpu/drm/xe/xe_drm_ras.h          |   1 +
>  drivers/gpu/drm/xe/xe_ras.c              |   2 +
>  drivers/gpu/drm/xe/xe_ttm_vram_mgr.c     |  58 +++++
>  drivers/gpu/drm/xe/xe_ttm_vram_mgr.h     |   2 +
>  include/drm/drm_ras.h                    |  68 ++++++
>  include/uapi/drm/drm_ras.h               |  34 ++-
>  12 files changed, 633 insertions(+), 25 deletions(-)
> 
> -- 
> 2.56.0
> 
