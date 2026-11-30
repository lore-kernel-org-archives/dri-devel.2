Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B76E606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gnAfDh+M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BC3310E139;
	Mon, 30 Nov 2026 05:02:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5247010E056;
 Mon, 30 Nov 2026 05:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796014922; x=1827550922;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=DV0M8Xtg6LovXZwRlUgvNYsekVYKDq/j0bNUfXeJLNw=;
 b=gnAfDh+MOI+Oz/KvqT6c8J1+pMT1ZYWl5JltZPQCfuC6j27MmEoGUdul
 VjCSGceu04Qd/mjEjjBzEzJrze964qbeZKTh7Fhcfeaxn+hQF1BNH6Frj
 E4dCkA2t+nRUyLa7PMJhJILgx9pCC6YZn+NzwXHc6+84FR64HbT91gEj4
 P7QyMTE1okfs4cVoBjvqKFJmYtowV8yk0iF67b61KzQ6EgSjOi8cfjBGt
 +rZJPJ7pxu5NMGiIpINEDyZKsmZXxedFtQwmBPH0/WKHQmGqJHDcz5bqv
 wrmRvJ2DA7VLPdNCF61GnwG4/sAd3i1TDT6ct1f4iTnKNwdB64/ysltPu g==;
X-CSE-ConnectionGUID: snRNL9kRRXS5wNPpxucEQA==
X-CSE-MsgGUID: vFjv0rnPTZip0XT7zSjiOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4742067"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4742067"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 21:02:02 -0800
X-CSE-ConnectionGUID: Kn34OlVlRsuwpXZPh2kmLw==
X-CSE-MsgGUID: IyHLB3qXQMuGyUrH2ffLAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12962939"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 21:02:02 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 21:02:01 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 29 Nov 2026 21:02:01 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.34) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 21:02:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hs7A3DlCIE8unRjriaQZFDkyoW7H9W0LTPdU5ockiwjB5wMvHKDAQucMt7qJ5r5UU+ONXg0qUFW6o4RXn25Pbu3AugBpnk97JUiuchkkxoQ+MKFIqsCpi25Oa0Y14fJCQwaZjHLgVtB3Zi9UVBCVNT8hMn5C7b/LAnj7cv+qWcnooMXkI8jCpinNiCasNOvcnUFPoTDt+uG5E3itkiWvxgHfjPlrxM/4vak1NJeFl0s/fpNqiVrOab2hMhiXrH/Bbxk8HCylaNdAk2LNyMAef2L+kKwZ2yyBSPlvKD5gH9zVAPw+j1W7LkXCInOW2VBwSBXMv6znX0uYWey1yR3zIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=155mQxl8zLIxm47QXmnLw0tpmocJlpABIKAEzl7JxRw=;
 b=j/MADVx6tAuaTwKAIhfYu7SVCvshQPaM+JDTQ7uxzsNlLpQX3itvvdlMGLw0YvOQtZRcUv0xezgJDP5x7bCdpzij7v3Or2VMBHTLPgK3k6g8rgib89FGhXDQaq/2yu38lP6vhKZWSSoux9JLDduUW20XKCPgJGSGgvvspgb24iaKQKjpTkqhZNUYO6QlT0h6ZaqQRBvxtWnk2dzsspbL/Gxr9U59G5mT3ZSH6G/VFoQvi/BzTPHQwH/qPo0U5cBxpNH8N6esGNqcbfeBcbw/E5X+Vak1HMlW6EofO5phEcO5LeNRkixRFXvVn6ausnYifZngcAaoHLdNdFTasRmjZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 DS0PR11MB7877.namprd11.prod.outlook.com (2603:10b6:8:f4::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.639.13; Mon, 30 Nov 2026 05:01:59 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 05:01:59 +0000
Message-ID: <15908e27-e48a-44b3-8dd6-ef2b1d84bca4@intel.com>
Date: Mon, 30 Nov 2026 10:31:50 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 2/3] drm/ras: Add retired-pages node type
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Aravind Iddamsetty
 <aravind.iddamsetty@linux.intel.com>, Jakub Kicinski <kuba@kernel.org>, "Raag
 Jadav" <raag.jadav@intel.com>, Zack McKevitt
 <zachary.mckevitt@oss.qualcomm.com>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>
References: <20261127181750.806528-5-rodrigo.vivi@intel.com>
 <20261127181750.806528-7-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261127181750.806528-7-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0148.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b9::13) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|DS0PR11MB7877:EE_
X-MS-Office365-Filtering-Correlation-Id: 910203e0-4303-4358-8e93-08df4e9f1027
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261021123027099003|261102130727099003|56012099006|261021121427099003|261022105027099003|11063799006|4143699003|10067099003|261102123227099003|22082099003|18002099003|6133799003|261009220027099003|261009223027099003|261009223327099003|261009221227099003|261009221727099003;
X-Microsoft-Antispam-Message-Info: XJOBftKzvBGxe0/t63nRj609zs4HdBYzbvBXHefLif/O2t8gU8J2woiDmMJaQlTl1Wg1Sgi995+XLZ5d4pUgZyO8P0bf3eaTD11sMiC8fBMPmh+qjD0NgQJlYLmTgXEiDEXASLQh5lcDI6qxHAtDqEWaZcUxkThc43fSuGs4gq1Vh108Y0zOjm/gmIzS29wP85EiGQr63Heza9mdUJdPZuci0kI7w7TccGQcmntI/Srp07uZombDWs+RD8rQhpu8/HIMRyJ6APh6+CtNGx/7Os8ju4q+ShlhEpZDGUAHEqGha0Mv9/c9aqdXXrqqdXgYyE/eOkO6kCWueqquUgTQrVW9aYVgdQLzrtUJeKYmXbH19nsjlArxw3J8l0XOJr6R0b7eHmKjF9A51gud4gbM1Iovcl+BaZzYWWqNGg5jeFR3CdRr6ngOyaYK1CDGqNywRNZdphs7pnNYODpIzxaU3lPgqWs68pf2mTGQcB0dz4pLOOFMRrd1I1mVdQw9bGVQmBT6OrBlTbow1yJJj+5fQCGkNmEP6U+4BBOf/ESng6xPdKy7sqR1ZBYmJ7GTnzhl3m9AmRrzvc2xYedl/jntgcQN4WbzPk3wxVBhwLG1gIlholksGB5b7FVslBBl8lXxALy0BHZHBqbV6ViRqy/Z19P5xaEY4I53eF8k8c/CaPU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021123027099003)(261102130727099003)(56012099006)(261021121427099003)(261022105027099003)(11063799006)(4143699003)(10067099003)(261102123227099003)(22082099003)(18002099003)(6133799003)(261009220027099003)(261009223027099003)(261009223327099003)(261009221227099003)(261009221727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cGl6NDAvNlo4Nmd1Wm04VlJOVmkzUlRnYXhZRUhiZTBTdlJlVHJqYXJIL0tk?=
 =?utf-8?B?VFByM0VLRW55cWdQVkcwMGYzN0NFUTFGMU5uc1czZjBBUHJvanFvK29jMGhr?=
 =?utf-8?B?NUluczVqNEZjallkeVYxcGtoemx2Vjg0L21mRjI1M3VLbElFRVBuRTJoaFYw?=
 =?utf-8?B?ZXZyNCs4MHVKcWp3RTk3M05IV1l6dUM3dk4zU2djQkdJSDVvb1dUa1p0aktJ?=
 =?utf-8?B?WitWK1hiVWNiNVl0bnZrRXNnelJpY0dqcys5R001Q1pJWjg0dDJXeW9MdHY4?=
 =?utf-8?B?VHNHNFpNZUsxOW9hVFlQVXV5NnZNdld4M3JmYyszTEtkZUFpbWZhRUpTUFR0?=
 =?utf-8?B?dXBYdFgrbHE1ZllQYmpWb0pIcGZLcm0wc0FVblhJMUdlbWpyWDdwbDVTeDBW?=
 =?utf-8?B?ZVdlYm96dE51WjBTK0FISE9JcVAxd1B0YWlHUXpGMEtCbVRkRVhmQ3BES05m?=
 =?utf-8?B?TWZ3bHd3RFZDRVl2RzYzWGxLOWFza0gzOFJya2h3MmEyemw5a3o0VVNkZVZv?=
 =?utf-8?B?WnVvbXV0QkMvaTdCTUVTU1EvZUxoclljRHMwMFAwV09CZWVnMGJwNGt4YjZD?=
 =?utf-8?B?MkhkM1ZGczB6L0lUVnIrSDVjNEFJZGcvR1JFREpLQnQ4Z2pxVHBQNzYzejZl?=
 =?utf-8?B?N1ZNc0FxdWFFOTkrTFpqQk1kN2cwSlU1cU1mWGN2M1hiZlVIR0cvaVN5NlpF?=
 =?utf-8?B?STZoTlF4V0VjY3crY1VuazB5MnlwcXZBVmtUN0lpUWJQSUVjZU0wOFE5cDB3?=
 =?utf-8?B?MXFIWC9CRDZGWEwybTJGbnY5aTZkZkhCakgwakQ5dHhVeFFQZkJVRFdiN2Zx?=
 =?utf-8?B?L0FPcFI1K2RLZGlJL0dhMVZ5OENNakVaSUg2MGlVeHJsNXA4VkR1amhKU3RO?=
 =?utf-8?B?WXZyNjFlTjBWd3BISVpXM0ZCb09rMFlZKzRIM2hDTHlPZklOdGM4SmNiSGlh?=
 =?utf-8?B?bHpucGQ3MFE5NVBlWFZNWUR2V0x2VjMvRnhlQmhOdlZ0SmNjaWtBME56TU05?=
 =?utf-8?B?ck90cGNDaW5jRDBvbGcyK1owT1RHM3VhalBKUU56TWMrUWkvR3FFWDhCblRh?=
 =?utf-8?B?RXJsTFdGRzhSa1V0MitqeWRuZG9icFR2eTdzY1dFTWpRWUJ3VTVaM1hSN2N6?=
 =?utf-8?B?ZXZwaTdYbzFWTXVBSytLUUgrU3VmSHdnOTU0UjlGa0FRaTQ2WVJjUEorSk1V?=
 =?utf-8?B?cnoySzBBMlRsbldTN2pQaE0reVJwUlFMaER6emxSeXIrQ3lackptdXdyblYx?=
 =?utf-8?B?K0NPekd6d2k5STJZOUZqZVhCL2granBKT1NSa0QwZHRXajE4K3dvYUdGWFRL?=
 =?utf-8?B?YXhKaDVlZVJlYWlBQ2x3Sm1PUjZ0QXp4N09mamE0TlI0eDkvdjR0OWtoMzZq?=
 =?utf-8?B?Qkp2SG1uTFNrVTc4cUg1cmJBL3U1S1lSMjk3R2EwalhGNWxVUkM2RkVEZ1Bs?=
 =?utf-8?B?SGsraHNhSGpxdVo3c1hWQW52QlJveGk0WjE1MU9XU1hVQmNEM0huZ2dCRmlH?=
 =?utf-8?B?MUlTcVRTTmsvdGtIdDJJVFJhNlRZNDc2cmpVRjl5bDZDN0VMbVViZnBrUkln?=
 =?utf-8?B?VjhWbU9XZzlBU2RpQWlXc3YxaG1BSm9YeklOM3dYcmlYZ3ZSN040aE53WXdv?=
 =?utf-8?B?c24vV094MllHZEw1cDRwQUZkOWZtMTVhcmlHTHhFMEFDTGZjaHlWWXZRY05k?=
 =?utf-8?B?bksxa0VjaldnbmNYWEVGZVFySS9WMG5TOGJJYmNuazcrYTZzdjhKTGpkMHh4?=
 =?utf-8?B?dmpPQTBJTWQrUmpqZU5STllaeTJVbUFOV0dJYzJiM1VTYmp0YjBpT2ZVTFJY?=
 =?utf-8?B?cWRWMElkS3pCZVhRaHZTMmlrZnpLSGtYZTl6a1N6UjE5S0JkNnNUaHZhdGlD?=
 =?utf-8?B?dUFMU1czRGJHZjM2QUYybExWNHV5NDk5MDhrWFZBNFZMVW5yMU5kMTY2UWZW?=
 =?utf-8?B?dDQzMVhnUXhZRGtvTmNYZ2VDdG9rWVFwaUdra1dJK2dzWWh5QnNIY1dQWW5N?=
 =?utf-8?B?UGlIWFFLZVlDQ05FV2J5RXdhSnlqUUV5N3lCQyt0Q1pwd2duSzZSWVVyaFBz?=
 =?utf-8?B?UVlOMjZZQTJlYUlpbGNycjBsQ1FRRkZtZ0M1aU13SXpWdHRSNEUzYWFGMDIy?=
 =?utf-8?B?UkwyMmZSeGRGYUExVkh5cGhkbW9XaWNDeElZanZiUGg1RU1SZk05RDlCYVl1?=
 =?utf-8?B?ZmtVWi9KOEZvZUNLOG8zV1NDQitaTGx2OUlYTER4ZlphNzZMRmxOYlpmWE1P?=
 =?utf-8?B?Y1YxM3FOdmNreFZzMGhuYTZKSkhidThSTXJydmFaVUp2d3QxaE9yNjNkNHE4?=
 =?utf-8?B?V1B6Umo0a2U4aXo0UUY3WndJZG1SRElnSi9CdVJTbmlONVplWm5xZz09?=
X-Exchange-RoutingPolicyChecked: IMK8iRCuwftlbwlGSdNqoNDa+dSJ7cTYR8pLg6fXJM2HaKxnTD//H8RGajJYtKR7j0pnjIVz1yl866ojKerC+GQMUqSnrnbtL4IE0Xb7sNRc9xLcfagJ7hgmEoyHILtKPbIMIEhg6HMLIAqbkyWk8M8fj1NEgOt9B9+bK5EGqbNVPt0+JnE4TrwWO7NBR4AAu7vV1+9hFye4L8gC0LCwS63n/qXUsfA2qdzTTmp28NFWoJWjGRL3zGBQ42IQUaljML7SJ7Va7Vv+y8H9KQ4V+kfQOU+e1Y81P7E6uIIIYGt5KUlz6fIV6/FabzeOgZRi2SyKzMNghjIoZkMwE6cYWg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 910203e0-4303-4358-8e93-08df4e9f1027
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 05:01:59.1793 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zAqmHtEaPBYAeC81rzYZ7f4a2LnYHLaCByA2XRuXURWQ3QuxwGFkrLcsn5D72A1q1tsbUt4YxGdfz2Zi5dImUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7877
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 27-11-2026 23:47, Rodrigo Vivi wrote:
> From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>
> Add a retired-pages node type to drm-ras so drivers can report the
> memory pages they have taken out of service, with two operations:
>
>   - get-retired-pages: dump one entry per page with its address, size
>     and status (retired, pending or failed). The list is read once, when
>     the dump starts.
>   - get-retired-pages-info: return the maximum number of pages that can
>     be retired.
>
> v3 (Rodrigo+LLM):
>   - Split the drm-ras core from the xe user.
>   - Flatten the page attributes and name the node type retired-pages
>     instead of retired-resources, avoiding the over-wrapping
>     anti-pattern pointed out by Jakub: the type-specific nest and the
>     resource-type enum are gone.
>   - Use uint for address, size and max-pages, no pad (Jakub).
>   - Start the status enum at 1.
>   - Move max-pages to its own do operation instead of a leading dump
>     entry.
>   - Set NLM_F_DUMP_INTR from a driver generation counter.
>   - Report unknown node IDs with NL_SET_BAD_ATTR.
>   - Removed deprecated Assisted-by tag.
>
> v4 (Rodrigo+LLM):
>   - Check the dump consistency once a page message is filled (Sashiko),
>     and on the final NLMSG_DONE (local Sashiko), so NLM_F_DUMP_INTR is
>     not lost.
>   - Make the error-counter operations reject other node types (Sashiko).
>   - Hold a node reference in the new handlers (local Sashiko).
>   - Rebase on the telemetry node type, moving the type check of its
>     handlers into drm_ras_node_get().
>
> v5 (Rodrigo+LLM):
>   - Split the node and callback checks in the clear-error-counter doit,
>     and write the new handlers like the error-counter ones, with
>     put_node labels and an inline dump loop, for consistency (Riana).
>   - Drop node-id from the dump entries (Riana).
>
> v6 (Rodrigo+LLM):
>   - Take a snapshot of the retired pages when the dump starts, instead of
>     asking the driver for each page, so large lists are dumped in linear
>     time. The snapshot is consistent, so NLM_F_DUMP_INTR and the
>     generation counter are gone (Riana).
>   - Move the type check of drm_ras_node_get() to its own patch (Riana).
>   - Let drm-ras own the snapshot array, which drivers fill with
>     drm_ras_retired_pages_add(), and do not sort it (Riana).
>   - Pass the info to the driver in a struct, so it can grow, and drop
>     node-id from the get-retired-pages-info reply (Riana).
>   - Document each retired-page-status value, which also documents them
>     in the uAPI header, and reword the max-pages and info docs (Riana).
>   - Name the dump hooks pre/post like the other drm-ras ones, and use
>     struct nlattr for the message headers (Riana).
>
> Cc: Jakub Kicinski <kuba@kernel.org>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Raag Jadav <raag.jadav@intel.com>
> Cc: Zack McKevitt <zachary.mckevitt@oss.qualcomm.com>
> Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
> Signed-off-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   Documentation/netlink/specs/drm_ras.yaml |  78 ++++++-
>   drivers/gpu/drm/drm_ras.c                | 252 ++++++++++++++++++++++-
>   drivers/gpu/drm/drm_ras_nl.c             |  26 +++
>   drivers/gpu/drm/drm_ras_nl.h             |   6 +
>   include/drm/drm_ras.h                    |  68 ++++++
>   include/uapi/drm/drm_ras.h               |  34 ++-
>   6 files changed, 454 insertions(+), 10 deletions(-)
>
> diff --git a/Documentation/netlink/specs/drm_ras.yaml b/Documentation/netlink/specs/drm_ras.yaml
> index 0f1ceb705d3d..7cab42685568 100644
> --- a/Documentation/netlink/specs/drm_ras.yaml
> +++ b/Documentation/netlink/specs/drm_ras.yaml
> @@ -16,16 +16,33 @@ definitions:
>       type: enum
>       name: node-type
>       value-start: 1
> -    entries: [error-counter, telemetry]
> +    entries: [error-counter, telemetry, retired-pages]
>       doc: >-
>            Type of the node. The error-counter nodes expose reliability counters
> -         for a hardware/software component, and telemetry nodes expose an
> -         interface for reading and writing telemetry values to a device.
> +         for a hardware/software component, telemetry nodes expose an
> +         interface for reading and writing telemetry values to a device, and
> +         retired-pages nodes list the memory pages that have been taken out
> +         of service.
>     -
>       type: flags
>       name: telemetry-field-mode
>       entries: [read, write]
>       doc: Bitmask of access modes supported by a telemetry field.
> +  -
> +    type: enum
> +    name: retired-page-status
> +    value-start: 1
> +    doc: Status of a retired page.
> +    entries:
> +      -
> +        name: retired
> +        doc: The page is reserved and out of service.
> +      -
> +        name: pending
> +        doc: The retirement is queued, but the reservation is not complete yet.
> +      -
> +        name: failed
> +        doc: The reservation failed, and the page may still be in use.
>   
>   attribute-sets:
>     -
> @@ -140,6 +157,30 @@ attribute-sets:
>           doc: >-
>                Bitmask of access modes (read/write) supported by the
>                telemetry field.
> +  -
> +    name: retired-page-attrs
> +    attributes:
> +      -
> +        name: node-id
> +        type: u32
> +        doc: Node ID targeted by this retired pages operation.
> +      -
> +        name: address
> +        type: uint
> +        doc: Device address of the retired page.
> +      -
> +        name: size
> +        type: uint
> +        doc: Size of the retired page in bytes.
> +      -
> +        name: status
> +        type: u32
> +        doc: Retirement status of the page.
> +        enum: retired-page-status
> +      -
> +        name: max-pages
> +        type: uint
> +        doc: Maximum number of pages that can be retired.
>   
>   operations:
>     list:
> @@ -287,6 +328,37 @@ operations:
>               - field
>               - field-name
>               - mode
> +    -
> +      name: get-retired-pages
> +      doc: >-
> +           Retrieve the pages retired on a retired-pages node, one entry per
> +           page. The list is read once, when the dump starts.
> +      attribute-set: retired-page-attrs
> +      flags: [admin-perm]
> +      dump:
> +        pre: drm-ras-nl-pre-retired-pages
> +        post: drm-ras-nl-post-retired-pages
> +        request:
> +          attributes:
> +            - node-id
> +        reply:
> +          attributes:
> +            - address
> +            - size
> +            - status
> +    -
> +      name: get-retired-pages-info
> +      doc: >-
> +           Retrieve the retired pages info of a retired-pages node.
> +      attribute-set: retired-page-attrs
> +      flags: [admin-perm]
> +      do:
> +        request:
> +          attributes:
> +            - node-id
> +        reply:
> +          attributes:
> +            - max-pages
>   
>   mcast-groups:
>     list:
> diff --git a/drivers/gpu/drm/drm_ras.c b/drivers/gpu/drm/drm_ras.c
> index 5ae6d0a3b751..618b6a44c95b 100644
> --- a/drivers/gpu/drm/drm_ras.c
> +++ b/drivers/gpu/drm/drm_ras.c
> @@ -69,6 +69,14 @@
>    *     Each field contains the uAPI defined enum string, its numerical value,
>    *     and its mode bitmask, which encodes read/write capabilities.
>    *
> + * 11. GET_RETIRED_PAGES: Dump the retired pages of a given node.
> + *     Userspace must provide Node ID.
> + *     Returns one entry per page with its address, size and status.
> + *
> + * 12. GET_RETIRED_PAGES_INFO: Get the retired pages info of a given node.
> + *     Userspace must provide Node ID.
> + *     Returns the maximum number of pages that can be retired.
> + *
>    * Node registration:
>    *
>    * - drm_ras_node_register(): Registers a new node and assigns
> @@ -121,6 +129,13 @@
>    *     + The driver can optionally provide a pre_doit callback, telemetry_pre(),
>    *       to enforce permissions checks on telemetry operations.
>    *
> + * - RETIRED_PAGES:
> + *     + The driver must implement the query_retired_pages() callback, adding
> + *       each retired page of the node to the snapshot of the dump with
> + *       drm_ras_retired_pages_add().
> + *     + The driver can implement query_retired_pages_info() to report the
> + *       maximum number of pages that can be retired.
> + *
>    * Netlink handlers:
>    *
>    * - drm_ras_nl_list_nodes_dumpit(): Implements the LIST_NODES
> @@ -147,10 +162,26 @@
>    * - drm_ras_nl_telemetry_list_fields_dumpit(): Implements the TELEMETRY_LIST_FIELDS
>    *   dumpit operation, enumerating all telemetry fields and their supported
>    *   access modes for a telemetry node.
> + * - drm_ras_nl_pre_retired_pages(): GET_RETIRED_PAGES dump start operation,
> + *   taking a snapshot of the retired pages of a specific node.
> + * - drm_ras_nl_get_retired_pages_dumpit(): Implements the GET_RETIRED_PAGES dumpit
> + *   operation, listing the retired pages of the snapshot.
> + * - drm_ras_nl_post_retired_pages(): GET_RETIRED_PAGES dump done operation,
> + *   freeing the snapshot.
> + * - drm_ras_nl_get_retired_pages_info_doit(): Implements the GET_RETIRED_PAGES_INFO
> + *   doit operation, fetching the retired pages info of a specific node.
>    */
>   
>   static DEFINE_XARRAY_ALLOC(drm_ras_xa);
>   
> +/* State of a GET_RETIRED_PAGES dump */
> +struct drm_ras_retired_pages_ctx {
> +	/* Snapshot of the retired pages, taken when the dump starts */
> +	struct drm_ras_retired_pages snapshot;
> +	/* Index of the next page of @snapshot to dump */
> +	u32 next;
> +};
> +
>   /*
>    * Per-command netlink context. Overlaid on the callback storage (cb->ctx) for
>    * dumps and on genl_info (info->ctx) for doits. @node pins the node targeted by
> @@ -162,6 +193,8 @@ struct drm_ras_ctx {
>   	unsigned long restart;
>   	/* Node targeted by a telemetry get/set doit */
>   	struct drm_ras_node *node;
> +	/* State of a retired pages dump */
> +	struct drm_ras_retired_pages_ctx retired;
>   };
>   
>   static_assert(sizeof(struct drm_ras_ctx) <= NETLINK_CTX_SIZE);
> @@ -704,19 +737,23 @@ int drm_ras_nl_clear_error_counter_doit(struct sk_buff *skb,
>   	error_id = nla_get_u32(info->attrs[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_ID]);
>   
>   	node = drm_ras_node_get(node_id, DRM_RAS_NODE_TYPE_ERROR_COUNTER);
> -	if (!node || !node->clear_error_counter) {
> -		drm_ras_node_put(node);
> +	if (!node)
>   		return -ENOENT;
> +
> +	if (!node->clear_error_counter) {
> +		ret = -ENOENT;
> +		goto put_node;
>   	}
>   
>   	if (error_id < node->error_counter_range.first ||
>   	    error_id > node->error_counter_range.last) {
> -		drm_ras_node_put(node);
> -		return -EINVAL;
> +		ret = -EINVAL;
> +		goto put_node;
>   	}
>   
>   	ret = node->clear_error_counter(node, error_id);
>   
> +put_node:
>   	drm_ras_node_put(node);

This can be part of the first patch. unrelated to this patch

>   
>   	return ret;
> @@ -785,6 +822,208 @@ int drm_ras_nl_set_error_threshold_doit(struct sk_buff *skb, struct genl_info *i
>   	return ret;
>   }
>   
> +static struct drm_ras_node *get_retired_pages_node(const struct genl_info *info)
> +{
> +	struct nlattr *attr = info->attrs[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID];
> +	struct drm_ras_node *node;
> +
> +	node = drm_ras_node_get(nla_get_u32(attr), DRM_RAS_NODE_TYPE_RETIRED_PAGES);
> +	if (!node)
> +		NL_SET_BAD_ATTR(info->extack, attr);
> +
> +	return node;
> +}
> +
> +static int msg_put_retired_page(struct sk_buff *msg,
> +				const struct drm_ras_retired_page *page)
> +{
> +	int ret;
> +
> +	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_ADDRESS, page->address);
> +	if (ret)
> +		return ret;
> +
> +	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_SIZE, page->size);
> +	if (ret)
> +		return ret;
> +
> +	return nla_put_u32(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_STATUS, page->status);
> +}
> +
> +/**
> + * drm_ras_retired_pages_add() - Add a page to a retired pages snapshot
> + * @list: Snapshot passed to the query_retired_pages() callback
> + * @page: Retired page to add
> + *
> + * Return: 0 on success, or -ENOMEM if @list cannot grow.
> + */
> +int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
> +			      const struct drm_ras_retired_page *page)
> +{
> +	struct drm_ras_retired_page *pages;
> +	u32 capacity;
> +
> +	if (list->count == list->capacity) {
> +		capacity = max(16U, 2 * list->capacity);
> +		pages = kvrealloc(list->pages, array_size(capacity, sizeof(*pages)), GFP_KERNEL);

Can't we allocate the list at one shot with the count and add the pages 
at once too?

Rest of the review comments have been addressed and it looks good to me.

Thanks
Riana

> +		if (!pages)
> +			return -ENOMEM;
> +
> +		list->pages = pages;
> +		list->capacity = capacity;
> +	}
> +
> +	list->pages[list->count++] = *page;
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL(drm_ras_retired_pages_add);
> +
> +/**
> + * drm_ras_nl_pre_retired_pages() - Take a snapshot of the retired pages
> + * @cb: Callback context for multi-part dumps
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int drm_ras_nl_pre_retired_pages(struct netlink_callback *cb)
> +{
> +	const struct genl_info *info = genl_info_dump(cb);
> +	struct drm_ras_ctx *ctx = (void *)cb->ctx;
> +	struct drm_ras_node *node;
> +	int ret;
> +
> +	if (!info->attrs || GENL_REQ_ATTR_CHECK(info, DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID))
> +		return -EINVAL;
> +
> +	node = get_retired_pages_node(info);
> +	if (!node)
> +		return -ENOENT;
> +
> +	ret = node->query_retired_pages(node, &ctx->retired.snapshot);
> +	drm_ras_node_put(node);
> +	if (ret)
> +		kvfree(ctx->retired.snapshot.pages);
> +
> +	return ret;
> +}
> +
> +/**
> + * drm_ras_nl_get_retired_pages_dumpit() - Dump the retired pages of a node
> + * @skb: Netlink message buffer
> + * @cb: Callback context for multi-part dumps
> + *
> + * Appends one message per retired page of the snapshot. The dump resumes from
> + * the next page after a buffer overflow.
> + *
> + * Return: 0 if all pages fit in @skb, -EMSGSIZE if the buffer filled up
> + *         (requires multi-part continuation), or a negative error code on
> + *         failure.
> + */
> +int drm_ras_nl_get_retired_pages_dumpit(struct sk_buff *skb,
> +					struct netlink_callback *cb)
> +{
> +	const struct genl_info *info = genl_info_dump(cb);
> +	struct drm_ras_ctx *ctx = (void *)cb->ctx;
> +	struct nlattr *hdr;
> +	int ret = 0;
> +
> +	for (; ctx->retired.next < ctx->retired.snapshot.count; ctx->retired.next++) {
> +		hdr = genlmsg_iput(skb, info);
> +		if (!hdr) {
> +			ret = -EMSGSIZE;
> +			break;
> +		}
> +
> +		ret = msg_put_retired_page(skb, &ctx->retired.snapshot.pages[ctx->retired.next]);
> +		if (ret) {
> +			genlmsg_cancel(skb, hdr);
> +			break;
> +		}
> +
> +		genlmsg_end(skb, hdr);
> +	}
> +
> +	return ret;
> +}
> +
> +/**
> + * drm_ras_nl_post_retired_pages() - Free the retired pages snapshot
> + * @cb: Callback context for multi-part dumps
> + *
> + * Return: 0.
> + */
> +int drm_ras_nl_post_retired_pages(struct netlink_callback *cb)
> +{
> +	struct drm_ras_ctx *ctx = (void *)cb->ctx;
> +
> +	kvfree(ctx->retired.snapshot.pages);
> +
> +	return 0;
> +}
> +
> +/**
> + * drm_ras_nl_get_retired_pages_info_doit() - Query the retired pages info of a node
> + * @skb: Netlink message buffer
> + * @info: Generic Netlink info containing attributes of the request
> + *
> + * Return: 0 on success, or negative errno on failure.
> + */
> +int drm_ras_nl_get_retired_pages_info_doit(struct sk_buff *skb,
> +					   struct genl_info *info)
> +{
> +	struct drm_ras_retired_pages_info pages_info = {};
> +	struct drm_ras_node *node;
> +	struct sk_buff *msg;
> +	struct nlattr *hdr;
> +	int ret;
> +
> +	if (!info->attrs || GENL_REQ_ATTR_CHECK(info, DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID))
> +		return -EINVAL;
> +
> +	node = get_retired_pages_node(info);
> +	if (!node)
> +		return -ENOENT;
> +
> +	if (!node->query_retired_pages_info) {
> +		ret = -EOPNOTSUPP;
> +		goto put_node;
> +	}
> +
> +	ret = node->query_retired_pages_info(node, &pages_info);
> +	if (ret)
> +		goto put_node;
> +
> +	msg = genlmsg_new(NLMSG_GOODSIZE, GFP_KERNEL);
> +	if (!msg) {
> +		ret = -ENOMEM;
> +		goto put_node;
> +	}
> +
> +	hdr = genlmsg_iput(msg, info);
> +	if (!hdr) {
> +		ret = -EMSGSIZE;
> +		goto free_msg;
> +	}
> +
> +	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX_PAGES, pages_info.max_pages);
> +	if (ret)
> +		goto cancel_msg;
> +
> +	genlmsg_end(msg, hdr);
> +
> +	drm_ras_node_put(node);
> +
> +	return genlmsg_reply(msg, info);
> +
> +cancel_msg:
> +	genlmsg_cancel(msg, hdr);
> +free_msg:
> +	nlmsg_free(msg);
> +put_node:
> +	drm_ras_node_put(node);
> +	return ret;
> +}
> +
>   /**
>    * drm_ras_nl_pre_telemetry - Look up the telemetry node and enforce permissions
>    * @ops: Generic netlink operations
> @@ -1102,7 +1341,6 @@ int drm_ras_node_register(struct drm_ras_node *node)
>   	if (!node->device_name || !node->node_name)
>   		return -EINVAL;
>   
> -	/* Currently, only Error Counter and Telemetry endpoints are supported */
>   	switch (node->type) {
>   	case DRM_RAS_NODE_TYPE_ERROR_COUNTER:
>   		/* Mandatory entries for Error Counter Node */
> @@ -1114,6 +1352,10 @@ int drm_ras_node_register(struct drm_ras_node *node)
>   		if (!node->telemetry_get || !node->telemetry_fields)
>   			return -EINVAL;
>   		break;
> +	case DRM_RAS_NODE_TYPE_RETIRED_PAGES:
> +		if (!node->query_retired_pages)
> +			return -EINVAL;
> +		break;
>   	default:
>   		return -EINVAL;
>   	}
> diff --git a/drivers/gpu/drm/drm_ras_nl.c b/drivers/gpu/drm/drm_ras_nl.c
> index 589c6445eff7..3fadd8742760 100644
> --- a/drivers/gpu/drm/drm_ras_nl.c
> +++ b/drivers/gpu/drm/drm_ras_nl.c
> @@ -59,6 +59,16 @@ static const struct nla_policy drm_ras_telemetry_list_fields_nl_policy[DRM_RAS_A
>   	[DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID] = { .type = NLA_U32, },
>   };
>   
> +/* DRM_RAS_CMD_GET_RETIRED_PAGES - dump */
> +static const struct nla_policy drm_ras_get_retired_pages_nl_policy[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID + 1] = {
> +	[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID] = { .type = NLA_U32, },
> +};
> +
> +/* DRM_RAS_CMD_GET_RETIRED_PAGES_INFO - do */
> +static const struct nla_policy drm_ras_get_retired_pages_info_nl_policy[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID + 1] = {
> +	[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID] = { .type = NLA_U32, },
> +};
> +
>   /* Ops table for drm_ras */
>   static const struct genl_split_ops drm_ras_nl_ops[] = {
>   	{
> @@ -126,6 +136,22 @@ static const struct genl_split_ops drm_ras_nl_ops[] = {
>   		.maxattr	= DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID,
>   		.flags		= GENL_CMD_CAP_DUMP,
>   	},
> +	{
> +		.cmd		= DRM_RAS_CMD_GET_RETIRED_PAGES,
> +		.start		= drm_ras_nl_pre_retired_pages,
> +		.dumpit		= drm_ras_nl_get_retired_pages_dumpit,
> +		.done		= drm_ras_nl_post_retired_pages,
> +		.policy		= drm_ras_get_retired_pages_nl_policy,
> +		.maxattr	= DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID,
> +		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DUMP,
> +	},
> +	{
> +		.cmd		= DRM_RAS_CMD_GET_RETIRED_PAGES_INFO,
> +		.doit		= drm_ras_nl_get_retired_pages_info_doit,
> +		.policy		= drm_ras_get_retired_pages_info_nl_policy,
> +		.maxattr	= DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID,
> +		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
> +	},
>   };
>   
>   static const struct genl_multicast_group drm_ras_nl_mcgrps[] = {
> diff --git a/drivers/gpu/drm/drm_ras_nl.h b/drivers/gpu/drm/drm_ras_nl.h
> index 7a1cba70fd50..9d6c43279eb1 100644
> --- a/drivers/gpu/drm/drm_ras_nl.h
> +++ b/drivers/gpu/drm/drm_ras_nl.h
> @@ -17,6 +17,8 @@ int drm_ras_nl_pre_telemetry(const struct genl_split_ops *ops,
>   void
>   drm_ras_nl_post_telemetry(const struct genl_split_ops *ops,
>   			  struct sk_buff *skb, struct genl_info *info);
> +int drm_ras_nl_pre_retired_pages(struct netlink_callback *cb);
> +int drm_ras_nl_post_retired_pages(struct netlink_callback *cb);
>   
>   int drm_ras_nl_list_nodes_dumpit(struct sk_buff *skb,
>   				 struct netlink_callback *cb);
> @@ -34,6 +36,10 @@ int drm_ras_nl_telemetry_get_doit(struct sk_buff *skb, struct genl_info *info);
>   int drm_ras_nl_telemetry_set_doit(struct sk_buff *skb, struct genl_info *info);
>   int drm_ras_nl_telemetry_list_fields_dumpit(struct sk_buff *skb,
>   					    struct netlink_callback *cb);
> +int drm_ras_nl_get_retired_pages_dumpit(struct sk_buff *skb,
> +					struct netlink_callback *cb);
> +int drm_ras_nl_get_retired_pages_info_doit(struct sk_buff *skb,
> +					   struct genl_info *info);
>   
>   enum {
>   	DRM_RAS_NLGRP_ERROR_REPORT,
> diff --git a/include/drm/drm_ras.h b/include/drm/drm_ras.h
> index 76bdcc6f96a5..26bc9006f0d7 100644
> --- a/include/drm/drm_ras.h
> +++ b/include/drm/drm_ras.h
> @@ -28,6 +28,41 @@ struct drm_ras_telemetry_field {
>   	u32 mode;
>   };
>   
> +/**
> + * struct drm_ras_retired_page - A retired page reported by a driver
> + */
> +struct drm_ras_retired_page {
> +	/** @address: Device address of the page. */
> +	u64 address;
> +	/** @size: Size of the page in bytes. */
> +	u64 size;
> +	/** @status: Retirement status (enum drm_ras_retired_page_status). */
> +	enum drm_ras_retired_page_status status;
> +};
> +
> +/**
> + * struct drm_ras_retired_pages - A snapshot of the retired pages of a node
> + *
> + * Owned by drm-ras. Drivers only add pages to it with
> + * drm_ras_retired_pages_add().
> + */
> +struct drm_ras_retired_pages {
> +	/** @pages: Array of the retired pages. */
> +	struct drm_ras_retired_page *pages;
> +	/** @count: Number of pages in @pages. */
> +	u32 count;
> +	/** @capacity: Number of pages @pages can hold. */
> +	u32 capacity;
> +};
> +
> +/**
> + * struct drm_ras_retired_pages_info - Retired pages info of a node
> + */
> +struct drm_ras_retired_pages_info {
> +	/** @max_pages: Maximum number of pages that can be retired. */
> +	u64 max_pages;
> +};
> +
>   /**
>    * struct drm_ras_node - A DRM RAS Node
>    */
> @@ -184,6 +219,34 @@ struct drm_ras_node {
>   	int (*telemetry_set)(struct drm_ras_node *ep, u64 *field, s64 *value,
>   			     s64 *status);
>   
> +	/* Retired-Pages Related Callbacks */
> +
> +	/**
> +	 * @query_retired_pages:
> +	 *
> +	 * This callback is used by drm-ras to take a snapshot of the retired
> +	 * pages of a node. It must add each retired page of the node to @list
> +	 * with drm_ras_retired_pages_add().
> +	 *
> +	 * The @query_retired_pages is a mandatory callback for
> +	 * retired_pages_node.
> +	 *
> +	 * Returns: 0 on success, negative error code on failure.
> +	 */
> +	int (*query_retired_pages)(struct drm_ras_node *node,
> +				   struct drm_ras_retired_pages *list);
> +
> +	/**
> +	 * @query_retired_pages_info:
> +	 *
> +	 * This callback is used by drm-ras to query the retired pages info of a
> +	 * node.
> +	 *
> +	 * Returns: 0 on success, negative error code on failure.
> +	 */
> +	int (*query_retired_pages_info)(struct drm_ras_node *node,
> +					struct drm_ras_retired_pages_info *info);
> +
>   	/** @priv: Driver private data */
>   	void *priv;
>   
> @@ -209,12 +272,17 @@ int drm_ras_node_register(struct drm_ras_node *node);
>   void drm_ras_node_unregister(struct drm_ras_node *node);
>   int drm_ras_nl_error_event(struct drm_ras_node *node, u32 error_id, const char *error_name,
>   			   u32 value);
> +int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
> +			      const struct drm_ras_retired_page *page);
>   #else
>   static inline int drm_ras_node_register(struct drm_ras_node *node) { return 0; }
>   static inline void drm_ras_node_unregister(struct drm_ras_node *node) { }
>   static inline int drm_ras_nl_error_event(struct drm_ras_node *node, u32 error_id,
>   					 const char *error_name, u32 value)
>   { return 0; }
> +static inline int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
> +					    const struct drm_ras_retired_page *page)
> +{ return 0; }
>   #endif
>   
>   #endif
> diff --git a/include/uapi/drm/drm_ras.h b/include/uapi/drm/drm_ras.h
> index 56e0588af5d5..834741da2459 100644
> --- a/include/uapi/drm/drm_ras.h
> +++ b/include/uapi/drm/drm_ras.h
> @@ -12,12 +12,14 @@
>   
>   /*
>    * Type of the node. The error-counter nodes expose reliability counters for a
> - * hardware/software component, and telemetry nodes expose an interface for
> - * reading and writing telemetry values to a device.
> + * hardware/software component, telemetry nodes expose an interface for reading
> + * and writing telemetry values to a device, and retired-pages nodes list the
> + * memory pages that have been taken out of service.
>    */
>   enum drm_ras_node_type {
>   	DRM_RAS_NODE_TYPE_ERROR_COUNTER = 1,
>   	DRM_RAS_NODE_TYPE_TELEMETRY,
> +	DRM_RAS_NODE_TYPE_RETIRED_PAGES,
>   };
>   
>   /*
> @@ -28,6 +30,21 @@ enum drm_ras_telemetry_field_mode {
>   	DRM_RAS_TELEMETRY_FIELD_MODE_WRITE = 2,
>   };
>   
> +/**
> + * enum drm_ras_retired_page_status - Status of a retired page.
> + * @DRM_RAS_RETIRED_PAGE_STATUS_RETIRED: The page is reserved and out of
> + *   service.
> + * @DRM_RAS_RETIRED_PAGE_STATUS_PENDING: The retirement is queued, but the
> + *   reservation is not complete yet.
> + * @DRM_RAS_RETIRED_PAGE_STATUS_FAILED: The reservation failed, and the page
> + *   may still be in use.
> + */
> +enum drm_ras_retired_page_status {
> +	DRM_RAS_RETIRED_PAGE_STATUS_RETIRED = 1,
> +	DRM_RAS_RETIRED_PAGE_STATUS_PENDING,
> +	DRM_RAS_RETIRED_PAGE_STATUS_FAILED,
> +};
> +
>   enum {
>   	DRM_RAS_A_NODE_ATTRS_NODE_ID = 1,
>   	DRM_RAS_A_NODE_ATTRS_DEVICE_NAME,
> @@ -73,6 +90,17 @@ enum {
>   	DRM_RAS_A_TELEMETRY_ATTRS_MAX = (__DRM_RAS_A_TELEMETRY_ATTRS_MAX - 1)
>   };
>   
> +enum {
> +	DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID = 1,
> +	DRM_RAS_A_RETIRED_PAGE_ATTRS_ADDRESS,
> +	DRM_RAS_A_RETIRED_PAGE_ATTRS_SIZE,
> +	DRM_RAS_A_RETIRED_PAGE_ATTRS_STATUS,
> +	DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX_PAGES,
> +
> +	__DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX,
> +	DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX = (__DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX - 1)
> +};
> +
>   enum {
>   	DRM_RAS_CMD_LIST_NODES = 1,
>   	DRM_RAS_CMD_GET_ERROR_COUNTER,
> @@ -83,6 +111,8 @@ enum {
>   	DRM_RAS_CMD_TELEMETRY_GET,
>   	DRM_RAS_CMD_TELEMETRY_SET,
>   	DRM_RAS_CMD_TELEMETRY_LIST_FIELDS,
> +	DRM_RAS_CMD_GET_RETIRED_PAGES,
> +	DRM_RAS_CMD_GET_RETIRED_PAGES_INFO,
>   
>   	__DRM_RAS_CMD_MAX,
>   	DRM_RAS_CMD_MAX = (__DRM_RAS_CMD_MAX - 1)
