Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D7E606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 19:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T9mCxv8W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A792C10EA14;
	Wed,  2 Dec 2026 19:50:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE39D10E011;
 Wed,  2 Dec 2026 19:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796241025; x=1827777025;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=3sEC5mZoSm9xmtMfd62IiwRKc54oBbfGJPNxdznPXlE=;
 b=T9mCxv8WEkON/DaXZvltGdIU42jTNhfRpcod2/9DTs8UdnGyMr5MFdrH
 lnJBQEQ3gzaKD3eas1YJQ3fLUZ89dM3KjQa2RcWtGkfr2VUiPrhAas+IM
 XCkZjSKw/NlvjRXeNYdi+EYydocmxMhyPX9wD03x7PlbIEz8h5opKWp/J
 L513L+MGD9M7paqFJoLnW/NCpf9qgkvnuMU1mxW2fRAV+VAWXVRj9OlcF
 Co5T8b/M5byxfkjM2hgdG2TQpjR6I13dAPwhPOVEiwYozflCU6qwSXvzc
 aTYctvyhejhw3taD42N1SWU9brpBUuQUP74jjkHJLadaSv+P156ms5wja g==;
X-CSE-ConnectionGUID: ICf1zZZ0Sk6OCcTk+i1EUg==
X-CSE-MsgGUID: 6VKAmsGjQM2CNuW+5jgEbw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5063278"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5063278"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 11:29:54 -0800
X-CSE-ConnectionGUID: 5YzWDsBfQvCoDqL0ekZhKw==
X-CSE-MsgGUID: pv5ZiNcAQP+u+D9/UDRkWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13539369"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 11:29:54 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 11:29:53 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 11:29:53 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.26) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 11:29:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VShxKLpR4yxQiDemP+F4PAQNfxpNGtDQmBLnr7znnNMlrVmawrE31cNaydwrh7EdpbEkwwNvCPzmLhicn6+BRHf2fdZKhskyTOCXgitT/hrahzAZp5NS9tktzbUEK7g8UR0VxXQQB7gNBcQkxvii2FLffT/ZRrgSRQ2vXt3bFH8Fcp/smWZyKnYypB+EnNvACWhmX9OiuPjCDMLrrzJ1cFlfkWv006ZgVLUP5UXPf+K3hHqYxTAQJfc3ZSAjV6VVrye1OE0ADAemSPzPS1VyRqc5Aw28hQOrsg/nNWRA2UXvwvQeLt38Kl3Be1bN9BFifnHg/ATZhoX+ypNP1ll1WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pQNN53DCXgwQ87znJxmTowDjsU5R4smJ3kLPVHegxEY=;
 b=wirYTRveX2yrDB43Ul5oHC75Y15BKPAAHjdhzWzQ3C9OH28tgKjhaqv+FZ6fjSPTCRfHETgzOeHsONAFO1EcPPuQLxQgPpxKlSDBwWs4cbkRfZAX35rSpSsPw1thwtHvIVwL1QuiFMDYGPU4yebHDdvROni0xdkzUlr93ZI62qWAd5SgSODYBSv5SCPQ02ks3qWvb/ztZIdAtL65hk2cJKhvuZOyCTCZtlfv+7TEp3ldEh/716q6fnUYAeaexp236V2vNiHSm0+GifCX7e7uazdOpaAAgP0KuHkeEJ5m2bOMiskG8jgcD456OFMeveqMJN0tmt4QdiudBoyaiQ4N1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MW3PR11MB4684.namprd11.prod.outlook.com (2603:10b6:303:5d::14)
 by IA6PR11MB284697.namprd11.prod.outlook.com (2603:10b6:208:5eb::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 19:29:50 +0000
Received: from MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315]) by MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 19:29:50 +0000
Date: Wed, 2 Dec 2026 11:29:47 -0800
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
Subject: Re: [PATCH v4 27/33] drm/xe: Add per-device dependency scheduler for
 IOVA defrag finalize
Message-ID: <axBxq5EvPZ-DQNZk@nvishwa1-desk>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-28-matthew.brost@intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201234915.3305331-28-matthew.brost@intel.com>
X-ClientProxiedBy: PH8PR02CA0011.namprd02.prod.outlook.com
 (2603:10b6:510:2d0::10) To MW3PR11MB4684.namprd11.prod.outlook.com
 (2603:10b6:303:5d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PR11MB4684:EE_|IA6PR11MB284697:EE_
X-MS-Office365-Filtering-Correlation-Id: 57108684-6c57-4a24-7f82-08df50aaa206
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102123227099003|261022105027099003|261021123027099003|261022075727099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: V+covq12rFDfqiLK210tbsup7i0+IaMjy/XoXCMR8CGnGZU13/hY2TbA6IDqH4HdQZmhe/XJXTm97hBLd1csS/ulXIA81MXm9oGrTRG+ClknpvPfvzDgV/yw7TOZAtnXHAm8M/FiXsfvLNTZwCX/Szr/qC+3ZiPZHihnD4CfiiND1GuuLlwl/4v9P1crsS+tDkmsSc1PqwYUf8QxT5yuozqUcXhK2kIjepfwOBIQ8+Zv0K+0Vtk0OfAJWjJ7q+9BqR2OE5WpZF4QyrCkHFOWRPIht/P/gGTilAdlMrA210P1pezXJEhxc1SGyGvYQJC5lJIaHNTB6AAsgGyZ5r1/bJ2Pwf6bUxtv+T0QcEBM/mX+EjcpunN37/ZzRM8Szoq7/HD6MpMLydS1lKhkz+5OUlSwdHKpBL/Q8QjLfd0cJgLgrouPZsiQR/nvEYVQDrsBT0DilP4ywdz9aQFVHx9VGBgIFPy92xIsPbCGVprGZM6qqcKKqX4mGlCBDuBQGaApEnLTI3QdZ6I1hJI7g9GuBuxWREjsXoaOazid1RkTSNkoMB5+w2Hr0clddkG/73Xgjj41pOwJAZIBQBzjp5tuS/UEkIa2UgNzObQ2+omPfS2LZlPUXe6HT+6Pkoh9Xqgz3ciDp6g27gYLwPfo73d52KyHnxqEyPmlgImwfDpQ7Wc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW3PR11MB4684.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261021123027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?OQ91DRZ8ThEP1zilbOzkjw1EcNqfPfXliQEq90RCpTRpR8PYEirKD09JjA?=
 =?iso-8859-1?Q?L1vqRlU8k6g2rzrGeo7MBL+b1iDyhB3ngDylpcNGUFLqqri90pKKAKZBGj?=
 =?iso-8859-1?Q?X8ELofncX0BAjYixJKf7QH27gYJZ1Qn1T8r6+x0w7lf6fScxm/1QxDGcH0?=
 =?iso-8859-1?Q?0+1ridtk7IcpBFq/KyNQN6sUMWf0WKlnm71vQZj1DdLvivx9v/Ffxe4ZFP?=
 =?iso-8859-1?Q?S1XdP8B22c4ZYd3xI6YEbA3TVmNp1eCwFlANOHizZwLDl8KvF7ZHvYFnJt?=
 =?iso-8859-1?Q?KI7CtnwqEZ0I30f8cOUbeTjb0hQRLKN3U/DKwTWtguhyR84nEkZIePLQST?=
 =?iso-8859-1?Q?8nELP2DNCYJ9lIHP+lmMHLRKdR8ZiAv1BibiYwgmy0IipsonO+F1RIb4k3?=
 =?iso-8859-1?Q?84u+na99gVKmLy8iupwxlfWhxbk7DFrgLVz55vcD0RdqenGG5DVGK0BF9s?=
 =?iso-8859-1?Q?6UQbk5AYxF1ONJ/XNes9VW+EHXH4CarSOTdKGVJAJAFvzQ/SeeLr/zB5rm?=
 =?iso-8859-1?Q?ylzfvXbxX8KcH3osxYvK5oh3+PBl55AUINfxI8YWEhaTy9c3kmLBedjPfZ?=
 =?iso-8859-1?Q?wTgLrttkrZOv5/xAnIdujEe0ira4Ms1UfvAeS78+E/wSYOK4zj1L0ot5VM?=
 =?iso-8859-1?Q?MUOv+YUKdFvygK3JmEUYfu2ZBt5etMWyUZevCWk5R2Wj72wQhMr0JiNYG2?=
 =?iso-8859-1?Q?gd1liHWnHjHpLt8dpb4AvxZcbLMmmGLWIxKW5PkD4SUiD6tsHyrGLfbPQJ?=
 =?iso-8859-1?Q?vtkxetmTd+zurq2HmzqBdYzw978OBdQZRDHL4TXDvYpxkZr4kxptpvVmKL?=
 =?iso-8859-1?Q?RkWSUdcZITz/gNtSMn6pCiPz+HzZlquKBr4IRerdB9D4a28UkIyn5+Ws2o?=
 =?iso-8859-1?Q?diEUtqNbWuyxJudTBU7DcrUc8jEPrBT7q4TthXNsGb9Q8INNjNd6H4n5CZ?=
 =?iso-8859-1?Q?Tak/smGYknfBTyDdN3DlL+HCJfDgJXLoiMAGE3anN0ENxhkHf6tqgit+CN?=
 =?iso-8859-1?Q?3eYZNg4gMjV+YcvhKmW8HzbdGA+OlK+u8zRic02gph9DEeD4Gp8T9LQlxf?=
 =?iso-8859-1?Q?UQ0RDs6uD7bIyd8UqHq4N+39yItX+mftgwjipvpAUlPITWszAfBGyaL4NQ?=
 =?iso-8859-1?Q?aMXuNbtDy/BwCzsd7sN0zYHuf3aId9yLjRqbohrXp5DpCSfVPqJebLw0Tm?=
 =?iso-8859-1?Q?lKlm1MpWxcMgnv2wSEpvOFyV5hA+10J0V0pYBWfa87hmwnJMWahZ/DXVRX?=
 =?iso-8859-1?Q?bB8N/1/S0DWxuXgpYlUJOijzerIZB97THFY3luM9iLEjrNusouStIk/PLh?=
 =?iso-8859-1?Q?QHYwN72qkTpeWWjiyjvg9rH+2O1X2ofa+V1NwM3WFffWzk7eJcWRX8L2kW?=
 =?iso-8859-1?Q?iSmkbk90wBfNSTefVROO2gcJdgsiVsXAUHgQU20jHZwTDoUIw3iUhdoYJc?=
 =?iso-8859-1?Q?oh1ZNiBznJfAsi902cE49VrQREyTa6L/TjNFx/NWcerhEYKnhbp1AMqCcI?=
 =?iso-8859-1?Q?YPTx56jPmTuqR5p3ZhEoMhCcKK3+nhL9JzxWWdhUNo5YcyHpKUJVL2Nbl0?=
 =?iso-8859-1?Q?lyy46P1UP6BwnBbTI+xfI2hhmGBNfJM8ke22SphttUBlYrUcVF7NZu+6ff?=
 =?iso-8859-1?Q?EDi1xHugEdyOyAGwIAdVsCE3h4KRkIB80L21t5E35r1edUZS5W394Y53yJ?=
 =?iso-8859-1?Q?KkhovW5g9wegp+hPNc09l3bRPl2dUtrK3QZ3alZ9JwsGTuPHrjaXvHtqsM?=
 =?iso-8859-1?Q?v6ZvM1JY3RwKzKqRwgJce3D55kpvAeCfUYrkJxMPK8cn3E0NZGgLQ4w+H5?=
 =?iso-8859-1?Q?sFHl6iG/e58+thZw685vHhLSwmn/rSg3zEKxEEfNG71+JXF0O803?=
X-Exchange-RoutingPolicyChecked: kLxOo+b6ELcdE68g6S13WysruUqcsyxXQd0o4IWc+dkMl8bqsvtoKa6N8T6MXXi8Qh73Ju9qtwcNf6wS6W77GNeuuDI8Z6iNkJvUMvs8l4MVReK8vrf6VI+Iq/OYv1b4GHF/q45NHq4ATOwj5R/LVDIR7WdFHjgzwTUfBtSFEnKgfMJ5pyuvrnxJEarWQzSTp8jxCLjPBQgRDAJXaWxoNL+TT4CYlBnhp9ERjsDYUtp+7SyGVDqU+gtmWZfDv1agSJn/syAtj0aCNqRYeB1wsurs9yr2JqWjyFbG+Ak5KwpJiK1Ygu6P3JjtlgqcjCAwhav83HVRfiHw5zf+jT5bsQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 57108684-6c57-4a24-7f82-08df50aaa206
X-MS-Exchange-CrossTenant-AuthSource: MW3PR11MB4684.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 19:29:50.5394 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vC5gV2jrTMFZQyV858sgvZ/ERGV+TumUB+H8Z+upD10z3DdIKGNjALYGdk3F9r33Xd1iy37EEocCIcPKk6dPouN1OccWvY+sZ3dkrW4ZrkvWzmS/QX6JfMNZa5JOKohc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR11MB284697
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

On Tue, Dec 01, 2026 at 03:49:09PM -0800, Matthew Brost wrote:
>A future patch performs the destination DMA mapping of a defrag move in
>two stages when the BO is IOVA mapped: a temporary contiguous mapping of
>just that changed pages used for the GPU copy, followed by a post-copy
>finalize step that tears that mapping down and links the new backing
>into the (transferred) IOVA reservation. The finalize step must run only
>after the GPU copy it depends on has completed, so it is dispatched as
>an xe_dep_job.
>
>Add a per-device xe_dep_scheduler dedicated to these finalize jobs,
>created in xe_bo_defrag_init() (after the migrate contexts are up) and
>torn down in xe_bo_defrag_fini(). No users yet; the job itself is added
>in a later patch.
>
>v4:
> -Gate dep scheduler creation on use_dma_iommu (Niranjana)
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
> drivers/gpu/drm/xe/xe_bo.c           | 19 +++++++++++++++++++
> drivers/gpu/drm/xe/xe_device_types.h | 10 ++++++++++
> 2 files changed, 29 insertions(+)
>
>diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
>index f1cacef7064d..993c26b6e809 100644
>--- a/drivers/gpu/drm/xe/xe_bo.c
>+++ b/drivers/gpu/drm/xe/xe_bo.c
>@@ -28,6 +28,7 @@
> #include <trace/events/gpu_mem.h>
>
> #include "xe_device.h"
>+#include "xe_dep_scheduler.h"
> #include "xe_dma_buf.h"
> #include "xe_drm_client.h"
> #include "xe_ggtt.h"
>@@ -1554,6 +1555,10 @@ static void xe_bo_defrag_fini(void *arg)
> 	struct xe_device *xe = arg;
>
> 	disable_delayed_work_sync(&xe->mem.defrag.worker);
>+	if (xe->mem.defrag.iova_sched) {
>+		xe_dep_scheduler_fini(xe->mem.defrag.iova_sched);
>+		xe->mem.defrag.iova_sched = NULL;
>+	}
> }
>
> /**
>@@ -1593,6 +1598,20 @@ int xe_bo_defrag_init_early(struct xe_device *xe)
>  */
> int xe_bo_defrag_init(struct xe_device *xe)
> {
>+
>+	if (use_dma_iommu(xe->drm.dev)) {
>+		struct xe_dep_scheduler *iova_sched;
>+
>+#define XE_BO_MAX_IOVA_DEFRAG_JOBS	16	/* Picking a reasonable value */
>+		iova_sched = xe_dep_scheduler_create(xe, NULL, "xe_iova_defrag",
>+						     XE_BO_MAX_IOVA_DEFRAG_JOBS);
>+#undef XE_BO_MAX_IOVA_DEFRAG_JOBS
>+		if (IS_ERR(iova_sched))
>+			return PTR_ERR(iova_sched);
>+
>+		xe->mem.defrag.iova_sched = iova_sched;
>+	}
>+
> 	return devm_add_action_or_reset(xe->drm.dev, xe_bo_defrag_fini, xe);
> }
>
>diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
>index f9fd40197a96..07aa84888d4a 100644
>--- a/drivers/gpu/drm/xe/xe_device_types.h
>+++ b/drivers/gpu/drm/xe/xe_device_types.h
>@@ -42,6 +42,7 @@
>
> struct drm_pagemap_shrinker;
> struct intel_display;
>+struct xe_dep_scheduler;
> struct intel_dg_nvm_dev;
> struct xe_cpu_bind;
> struct xe_ggtt;
>@@ -348,6 +349,15 @@ struct xe_device {
> 			 * @mem.defrag.worker, in milliseconds.
> 			 */
> 			unsigned int interval_ms;
>+			/**
>+			 * @mem.defrag.iova_sched: Dependency scheduler used to
>+			 * run the post-copy IOVA finalize job for defrag moves
>+			 * of IOVA-mapped BOs. The job tears down the temporary
>+			 * copy-step IOVA mapping and links the new backing into
>+			 * the (transferred) reservation once the GPU copy that
>+			 * its dependencies gate has completed.
>+			 */
>+			struct xe_dep_scheduler *iova_sched;
> 		} defrag;
> 	} mem;
>
>-- 
>2.34.1
>
