Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC3F606A337
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 03:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ebnz8oCh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21F4510E970;
	Thu,  3 Dec 2026 03:35:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55F6810E6E9;
 Thu,  3 Dec 2026 03:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796268944; x=1827804944;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=sB1Oozx7ERyE8W9bqKBWc1SBBSFqEBO2O3F4IrtOqx8=;
 b=Ebnz8oChycFX4wnJ4Hm8ukCG8HupDxibmECyih6qrYdcXowxSm4JUkWQ
 MlcSoXUk2KfZNHp8b00MP3jcULNKMLEQg181d3F41aGyBbOET5ksoZ4cg
 hnuOp6Ovcl0lYlqYdre7h+mNmi/qNhK6joJpVA4g4Ps3BK3ug86SMEXRJ
 C0cUUAQdHagbORekfYwTCDHZfRTrG17MfVfdOOONh1MEobHO9rsF2i15s
 FCPX5WJTZD5UxCYE4I0v+GpPMWhxkV6ZIhDxrv++r6vnrOprMF/msjFUo
 Ugd9FOIKJ2QT+r5GIqWMorhPJ12dqmlzeVBvmAQY3SPjUCpKnNdDklVtn g==;
X-CSE-ConnectionGUID: lSnKKR3gS/GeVnAJ8fMojA==
X-CSE-MsgGUID: 09q4GFOVQAePLZTEKGqAMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5110162"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5110162"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:35:42 -0800
X-CSE-ConnectionGUID: je5KzUXYRI6vZPH8+hCUqQ==
X-CSE-MsgGUID: WwSciEPBSW+JVTg4UAIAfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15347097"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:35:40 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:35:40 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 19:35:40 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.32) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:35:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wTre93P5J/dQqCg46YTRsTQ0aUMBPD5AyPNFV0zb+a5khY19AiOjlnOHUZ+dQIGD99J/i9k7aWT4Ln47kFhcsaKD58orsyXnKpeWpg/k+U9J3SwUtlK0h7VVKeSwPHD1Z1KVJ0ZG5Jq1RaXVfti987QLtecJKk1/QYIyFWiV4FNu7DJWlDh9s4g5zoCW/xLuvvZ5zLNYWqo7l6k0NJt1X5ZRpGSSqoDbGuwxIu/WCdTaFUMyHC9BJV6STA9tfk3IIlz+oCybPRG1pbxNSFOxCpUzbVb5JegI7z0eL5WrEjcOXa+Q9PMMFNRgmLTBmF3KG3ALtWmt6OBXOYcPTVZ2xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+NR0nW/VeVZh+UNruixlsZ9la6ZKyjQy8TY559ngFtY=;
 b=dii+Y7rTi/T+W12YByFEM3QbTWaqJVNAT3dl5fXrvuiL4sPjD+F/Ffm/9WgbaWqxqqUGxYITi8IiTs9GfDCCQifqOAshw4Wy1HSCs8a8yqkwks7pj1AgTPxRahSLgyji9t3lYQRdii4PaYjh68BK2lMye37GSrEhlPA+wQro7u6lydloedfXbEEDR01429Jz3tBXUV9+M+qCbcIJhhdW7ViM3p2RU5oQ8WyNRVIgo8UpFjStnSS43bDQ+APmmr3pU2WOkmMFbEtLu2IYux0G4syLCj7KFZLqd2oxj8gKPxmWX1y0xG+KwBZWRr91Nt87HguTjudEYNlaF0cw0hQlrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MW3PR11MB4684.namprd11.prod.outlook.com (2603:10b6:303:5d::14)
 by LV3PR11MB8556.namprd11.prod.outlook.com (2603:10b6:408:1b4::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Thu, 3 Dec
 2026 03:35:33 +0000
Received: from MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315]) by MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315%7]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 03:35:33 +0000
Date: Wed, 2 Dec 2026 19:35:30 -0800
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
Subject: Re: [PATCH v5 20/36] drm/xe: Add Kconfig.profile options for BO
 defrag configuration
Message-ID: <axDjgqXS0JAyvmOB@nvishwa1-desk>
References: <20261202233323.3743190-1-matthew.brost@intel.com>
 <20261202233323.3743190-21-matthew.brost@intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202233323.3743190-21-matthew.brost@intel.com>
X-ClientProxiedBy: BY5PR20CA0027.namprd20.prod.outlook.com
 (2603:10b6:a03:1f4::30) To MW3PR11MB4684.namprd11.prod.outlook.com
 (2603:10b6:303:5d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PR11MB4684:EE_|LV3PR11MB8556:EE_
X-MS-Office365-Filtering-Correlation-Id: 34d732f2-2537-4e8f-6aff-08df50ee7c84
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|7416014|23010399003|261026121527099003|10067099003|260925022911599003|11063799006|260925021311599003|56012099006|261022075727099003|261022105027099003|260925021911599003|261021121427099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|261009220027099003|261009221727099003|261009223327099003|261009221227099003|261009223027099003|18002099003|6133799003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: LdcS1E9uy+IALh266P8PNX2COyeCBRxkEd9eXtvefxk+Ao7WOAutN6zfT/pNsNAPRhIcVeDjvhLTUmlT9gOA6Qtwww+aJJ67dITMJ2Niw0OIm5sM8HU1WNa8rKIq1HDaEg1BEdZ8aSi9lGhXnvu3bBs9DQ+gdGbxizU23Y+t1pQ3T5Q6P9z/JqjAiwP5RNztE1rxaq8uiDxqJPel7b6riwM+uAqdjZrb4fmaZAUuyiO36AQreB8THZYGOOdXWmWPRjnQnVXaOO4DRbKXdNq4x9LVl1ntkUMAFwOYsrMnlbpH0Z6yxf+uOx4jXdQv4jQfxP18RjzzaMg4MP34N7Cxkifgho/knT32tQIA/cBnr+lfmGSyBvU9aoCqMxXfYfknjSIimbdRySE6Q1Co7ohSlk3ZnaSb1NNDyXXtld7cZM10eqWBQKXCO3NK4OHGFc3Df0Z7pMJH/UTDeaCp20Rkh6h2ijeoFAKoN8yv5otIBt6e49rwBgtjx+BfT/H3EIUqKm3hFFEUQxBKvfGzFGukhFoUnW+/9V2KLocEY9KiSYWE9jvrsYzEeHP3XMCYX11zs6CfT+e5r8wJcaNEz+9xmNWPe5+3pPoamI3ElOTFn2Ddt41mnmk73twHGsplUiO4Jwsglm/eCEExEEPaTu60IGpRu1Yz1IchJeG7rvIPmIs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW3PR11MB4684.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(261026121527099003)(10067099003)(260925022911599003)(11063799006)(260925021311599003)(56012099006)(261022075727099003)(261022105027099003)(260925021911599003)(261021121427099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009220027099003)(261009221727099003)(261009223327099003)(261009221227099003)(261009223027099003)(18002099003)(6133799003)(22082099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?CfGs71Bp/3fRHye+hMmzT+oy4rU5DA5DLlJloLatkPd3v/+S1gddHGTDHf?=
 =?iso-8859-1?Q?XxuofM1s0nG/oJPBQfTdNwyE8+7SHg0c0q4KTP+jYyxY7QVknRNlFSNmbh?=
 =?iso-8859-1?Q?qvH9LJQU3QzB18LwI9zF8KYqMR7iPZMF9Kxf8RqpyspFB65F5dh7jyMxAA?=
 =?iso-8859-1?Q?10X7QQYWSB1skKMI6OE1prS8RR1FAv3CMRE0HlW2JAPc6Hx9df1eobSD1Z?=
 =?iso-8859-1?Q?yJP+MZaXpyFwKEQEj2wfY0m4aOJEvqqIs6AW3zAyxG0ZJ+9nyk458as7/l?=
 =?iso-8859-1?Q?TlyP4qI07+ly5lTYoFoiNVD14rpYG/i1cd3xU+k7OC2T1szDZHRqxpsuMi?=
 =?iso-8859-1?Q?nLFgmbd88ECK3FHg/qtc4NHbTv7WwlqUhMiAnBGaGHUNv0pgC+kG2IxowI?=
 =?iso-8859-1?Q?BsqPEyVa8ai5Y0u5KNDnfJ/G/tW9mhM+/WfpJRkEHoSSnHMqy2JkizJ3XI?=
 =?iso-8859-1?Q?w/lKQNhP9jf+Z2vUYnnfcp7W8AC+JdR/wW0cSCQ2vz4vNqAKj/H/DAOgf3?=
 =?iso-8859-1?Q?4fLb9j41jL5IN4iNYfMihZ8bsgAlm/05JbFkcpB6VXKZ10PI2KTxK4Ab7O?=
 =?iso-8859-1?Q?GdE4B4Cmi04i83uO6azYiON6hq16AiFldXHi9xkQEQbDj9ldJHk/ztQtEb?=
 =?iso-8859-1?Q?5F70vgSduiqFbbCFO/Dkup9960WP7rV9q/qimcqL1CztgWKKVdUqZggioo?=
 =?iso-8859-1?Q?WBq546oG62YwBbC6ZREwGvhV/9pJNczlJ+LWUXV6sElfLYuhrBTPPMaQVv?=
 =?iso-8859-1?Q?4SBS/T9ONvIADJDZcpRqycob6U+sDUJHZ9Jry4ag97WW0yGk946wWAAaTA?=
 =?iso-8859-1?Q?XLNVQ+ciXRBtawCTbbzmp6ja6BcSrpgZW0oALFQbBeNhmL1mvDB1xC9VxJ?=
 =?iso-8859-1?Q?bfMjmOzbW+H4mh1bnIFvqqVENFIhXRndJ5/MnWsHgEPgYefbosmNecf8bU?=
 =?iso-8859-1?Q?Hqj6Sq0p4fivrKoAf/uGNgwBZF/wC14kY866sJVB8kkKgoMTqZOVx8F1A2?=
 =?iso-8859-1?Q?g3ZIik2rrPT0wT2oNf5NsNqDNGdZnyr5ZI+Y7LDLQEY/yiOQ/TPGeXSk4L?=
 =?iso-8859-1?Q?j58H3NxgffyOVFPydBx1L427WMoitw7lBxWuVJ6i/SoaT//CWT0KZI8Fv9?=
 =?iso-8859-1?Q?FFYTHyXABsc2rhHlkIjHqPzmsjatQmTDrZ2ZnWma0c1KfTdlmHGJCT73UN?=
 =?iso-8859-1?Q?FCCAqDJ9lf7CYXW0JsOZW/StrwlWBliQzfgpl9RZP3u2sttqPrIQM1zDEK?=
 =?iso-8859-1?Q?Co7aOMV1aSMvB6aXydZm8i/x+KQ7YzC1ZimCBmOwtQlDT1QO/Kjq6vkdFr?=
 =?iso-8859-1?Q?PPzzRl4Mb6Hi26O5D3AytDFZILaC1pRkLYhxvjPhzRvmmnoRU2F2xer4/1?=
 =?iso-8859-1?Q?f+hoVIvAPIX5TRniSJZhedNILnvRxSwK/ogdQxcJUovM34OqcYZlSKt5o5?=
 =?iso-8859-1?Q?2N8WMjteMaTO2M0Hx2CJolB3vtsLiX4HENQ/pocRFG+OxSgTTKdms6TJyR?=
 =?iso-8859-1?Q?hSuilWROr7aPo+pBJ3qRbxqJkbdAt1coMhQZxHYZVe8wy0mQDaWhk3LL0H?=
 =?iso-8859-1?Q?Y5Bs/nhdwLVjyhQjpcIHAkhf5u8WkYl0/bn7wDCym2dI30CIms/M+hh26I?=
 =?iso-8859-1?Q?YzS4a+3AAMjctQwP7xVQEre6PaGgHiKP+6A/jqlQIOp4sbPy3tDn71pPNZ?=
 =?iso-8859-1?Q?AHCQiOTQ0q1gwgMFW5ligFDRccPGIzrcZc6zNOvRhPQhyY1qQDoSCWzyhY?=
 =?iso-8859-1?Q?9H5TbnLH/1Ycxa2OrolxH4Vs2wCVh8sr8V5xLM3nDRbe79QVwqIMsZsUob?=
 =?iso-8859-1?Q?R7cTwI05wO0un/Mj7NIFvLzcjLdneodhtrn5dm8ZHhw0VlGxtK2P?=
X-Exchange-RoutingPolicyChecked: jeNpDMMuehP2ULy53MGdLNNynwj3ojzyrUpGSoGPCw9YSUNeDLvuhUb6Id6yIhqKZDwJZIBg1YMIkxwApT4PiOLwrtgvvwsiQeTD/JRz/8/bwZpKlHOwVq/g/DJANSz7xlD6SNPfUj018dzpuqRdpMb8f/ExA6hwuZzlj5I+pbdYtaORP4yV4b/OJr1YXVDIuBZrW+ynblRkJONoX80qbBVuF9WBKyXb0hl0wWFqjkrywudPisAYk7gWtLhy4tusr0IxgW/DjCUEz1EARW+xB3oXbRMME/CsNzXJO2gJNvDl9/+ttv2qf7iFMKnhT+z0n4c0cGxMZTmcI16pz0u0dg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 34d732f2-2537-4e8f-6aff-08df50ee7c84
X-MS-Exchange-CrossTenant-AuthSource: MW3PR11MB4684.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:35:33.3938 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PGz6Q9w0r8lg9F08rqrZgWzGLFiKGBqgS5WE7eFaRlo8JAqihW9BIs7sRmroawbRK4VmLOfZU3xgV9k5UcAOAMV8VcBfbp3eq8YSRquoToBQqEVIO6L+bTtFHDQF1bBZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8556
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

On Wed, Dec 02, 2026 at 03:33:07PM -0800, Matthew Brost wrote:
>Add Kconfig.profile options to make XE_BO_DEFRAG_* defines configurable:
>- DRM_XE_BO_DEFRAG_SIZE_LIMIT: Maximum number of bytes to defrag per
>  work run
>- DRM_XE_BO_DEFRAG_INTERVAL_MS: Default delay before defrag worker runs
>- DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS: Upper bound for defrag worker
>  interval
>
>Update xe_bo.c to use these Kconfig options as defaults via #ifdef
>guards, maintaining backward compatibility with hardcoded values when
>not configured.
>
>Additionally, disable defrag completely when XE_BO_DEFRAG_SIZE_LIMIT is
>set less than 2M by returning early from xe_bo_defrag_update() (and
>xe_bo_defrag_remove()) so BOs are never added to the defrag list or the
>worker kicked; xe_bo_defrag_add() and xe_bo_defrag_schedule() assert the
>limit is at least 2M. A limit of 2M or more must be 2M aligned, which
>is enforced with a BUILD_BUG_ON.
>
>v4:
> - Drop DRM_XE_BO_DEFRAG_RECLAIM_BACKOFF_THRESHOLD
> - Add BUILD_BUG_ON for a bad Kconfig (Niranjana)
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
>---
> drivers/gpu/drm/xe/Kconfig.profile | 31 ++++++++++++++++++++++++++++++
> drivers/gpu/drm/xe/xe_bo.c         | 30 ++++++++++++++++++++++++++++-
> 2 files changed, 60 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/gpu/drm/xe/Kconfig.profile b/drivers/gpu/drm/xe/Kconfig.profile
>index dd3985e502b8..32bc358e6968 100644
>--- a/drivers/gpu/drm/xe/Kconfig.profile
>+++ b/drivers/gpu/drm/xe/Kconfig.profile
>@@ -101,3 +101,34 @@ config DRM_XE_SHRINKER_MIN_AGE_MS
> 	  set kept younger than this is never backed up and can cause OOM.
> 	  Only set if that risk is preferred over thrashing a hot working
> 	  set. 0 disables.
>+
>+config DRM_XE_BO_DEFRAG_SIZE_LIMIT
>+	int "Maximum bytes to defrag per work run"
>+	default 33554432
>+	range 0 1073741824
>+	help
>+	  Maximum number of bytes the defrag worker will process in a single run
>+	  before yielding and rescheduling itself. Set to less than large page
>+	  size (2M) to disable defrag, otherwise it must be 2M aligned. A
>+	  defrag move synchronously reallocates and re-copies a BO's backing
>+	  store, which is not free. If a large
>+	  number of BOs become eligible at once, processing them all in one
>+	  worker run would hold things up for a long, unbounded stretch.
>+	  Instead, cap the work done per run and requeue, spreading the defrag
>+	  effort out over time.
>+
>+config DRM_XE_BO_DEFRAG_INTERVAL_MS
>+	int "Default delay before defrag worker run (ms)"
>+	default 25
>+	range 1 1000
>+	help
>+	  Default delay before (re)running the defrag worker, in milliseconds.
>+
>+config DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS
>+	int "Upper bound for defrag worker interval (ms)"
>+	default 15000
>+	range 100 1000000
>+	help
>+	  Upper bound for the (exponentially backed off) defrag worker interval,
>+	  in milliseconds, so repeated failures don't push the retry arbitrarily
>+	  far out. 15000 ms = 15 seconds.
>diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
>index b3f1a40c4425..af9bdb7f05ef 100644
>--- a/drivers/gpu/drm/xe/xe_bo.c
>+++ b/drivers/gpu/drm/xe/xe_bo.c
>@@ -61,17 +61,31 @@
>  * Only pages a move truly reallocates are charged; pages harvested from the old
>  * backing are free, so an object larger than the budget is upgraded in
>  * budget-sized slices across runs.
>+ *
>+ * Set to 0 to disable defrag completely, otherwise must be 2M aligned.
>  */
>+#ifdef CONFIG_DRM_XE_BO_DEFRAG_SIZE_LIMIT
>+#define XE_BO_DEFRAG_SIZE_LIMIT			CONFIG_DRM_XE_BO_DEFRAG_SIZE_LIMIT
>+#else
> #define XE_BO_DEFRAG_SIZE_LIMIT			SZ_32M
>+#endif
>
> /* Default delay before (re)running the defrag worker, in milliseconds. */
>+#ifdef CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MS
>+#define XE_BO_DEFRAG_INTERVAL_MS		CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MS
>+#else
> #define XE_BO_DEFRAG_INTERVAL_MS		25
>+#endif
>
> /*
>  * Upper bound for the (exponentially backed off) defrag worker interval, in
>  * milliseconds, so repeated failures don't push the retry arbitrarily far out.
>  */
>+#ifdef CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS
>+#define XE_BO_DEFRAG_INTERVAL_MAX_MS		CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS
>+#else
> #define XE_BO_DEFRAG_INTERVAL_MAX_MS		15000	/* 15 seconds */
>+#endif
>
> static void xe_bo_defrag_worker(struct work_struct *w);
> static void xe_place_from_ttm_type(u32 mem_type, struct ttm_place *place);
>@@ -1246,6 +1260,10 @@ static void xe_bo_defrag_fini(void *arg)
>  */
> int xe_bo_defrag_init_early(struct xe_device *xe)
> {
>+	BUILD_BUG_ON(XE_BO_DEFRAG_INTERVAL_MS > XE_BO_DEFRAG_INTERVAL_MAX_MS);
>+	BUILD_BUG_ON(XE_BO_DEFRAG_SIZE_LIMIT >= SZ_2M &&
>+		     !IS_ALIGNED(XE_BO_DEFRAG_SIZE_LIMIT, SZ_2M));
>+
> 	spin_lock_init(&xe->mem.defrag.lock);
> 	INIT_LIST_HEAD(&xe->mem.defrag.list);
> 	xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
>@@ -1283,6 +1301,7 @@ static void xe_bo_defrag_schedule_locked(struct xe_device *xe, bool kick)
> 	unsigned long delay;
>
> 	lockdep_assert_held(&xe->mem.defrag.lock);
>+	xe_assert(xe, XE_BO_DEFRAG_SIZE_LIMIT >= SZ_2M);

NIT..may be asserting for xe_bo_defrag_supported() is more readable?

>
> 	if (xe->mem.defrag.suspended)
> 		return;
>@@ -1361,6 +1380,8 @@ void xe_bo_defrag_kick(struct xe_device *xe)
>  * xe_bo_defrag_supported() - Whether background defragmentation is usable
>  * @xe: xe device instance
>  *
>+ * Defragmentation is not supported if XE_BO_DEFRAG_SIZE_LIMIT is less than 2M.
>+ *
>  * Defragmentation forces TTM moves that reallocate a BO's backing. On a VF
>  * platform that requires CCS save/restore this interacts badly with CCS
>  * metadata migration (which is currently broken for VF migration), so disable
>@@ -1371,7 +1392,7 @@ void xe_bo_defrag_kick(struct xe_device *xe)
>  */
> static bool xe_bo_defrag_supported(struct xe_device *xe)
> {
>-	return !IS_VF_CCS_NEEDED(xe);
>+	return XE_BO_DEFRAG_SIZE_LIMIT >= SZ_2M && !IS_VF_CCS_NEEDED(xe);
> }
>
> static bool xe_bo_needs_defrag(struct xe_bo *bo)
>@@ -1396,6 +1417,7 @@ static void xe_bo_defrag_add(struct xe_bo *bo)
>
> 	xe_bo_assert_held(bo);
> 	xe_assert(xe, xe_bo_needs_defrag(bo));
>+	xe_assert(xe, XE_BO_DEFRAG_SIZE_LIMIT >= SZ_2M);

NIT..This assert is not needed as xe_bo_needs_defrag(bo) above already
checks for xe_bo_defrag_supported().

In anycase,
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>

>
> 	/*
> 	 * Under the dma-resv lock only the dying-BO path in the worker can
>@@ -1435,6 +1457,9 @@ static void xe_bo_defrag_remove(struct xe_bo *bo)
> {
> 	xe_bo_assert_held(bo);
>
>+	if (!xe_bo_defrag_supported(xe_bo_device(bo)))
>+		return;
>+
> 	if (list_empty(&bo->defrag_link))
> 		return;
>
>@@ -1454,6 +1479,9 @@ static void xe_bo_defrag_update(struct xe_bo *bo)
> {
> 	xe_bo_assert_held(bo);
>
>+	if (!xe_bo_defrag_supported(xe_bo_device(bo)))
>+		return;
>+
> 	if (xe_bo_needs_defrag(bo))
> 		xe_bo_defrag_add(bo);
> 	else
>-- 
>2.34.1
>
