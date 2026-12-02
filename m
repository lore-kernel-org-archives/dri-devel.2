Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0A0606A323
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 01:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DJHm9Q3R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7CA910E7C7;
	Wed,  2 Dec 2026 01:38:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3546E10E48A;
 Wed,  2 Dec 2026 01:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796175487; x=1827711487;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=WXgUuiUK6lAumeYX+0p4JZ85AiH5SY2Gsg8Zgt/sHzI=;
 b=DJHm9Q3RDiDoytjzR3Vso/7teP08fgRN84e4/n6ar6Z2DRVpizeSkb/N
 esh0Lu+/H+W1NGnNYrwYm+eChmSV8C3lKVivu4NNz3PCp8AIP63sBHKaB
 eWl2yhR8osiIRkdF/poO9YkWhgLut0lgvlIlwsd1FjO5yoLdRK5yYvlny
 YByjLGUIOK0C07AM2bGF7aK59GwvBgMdeyDvD0ntBjJJ5SMFicWtA/LY9
 53hsHXgStkmMLDQq92Jfl5d/Y5DJq4+sLcvrmP+ituZqa6feh5SY0deC3
 6N61M6tT4/Hc60iGo2BrXZUQVAxYWYX1vsQQx01hM7GZV2wTKszfL0N1c A==;
X-CSE-ConnectionGUID: bIBkmorIRgiLViHwRFioJQ==
X-CSE-MsgGUID: IQvU8VLlRvyfJgj3KwUCbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4986893"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4986893"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 17:38:06 -0800
X-CSE-ConnectionGUID: Lu4y3xU8TECl6hdGL1i6EQ==
X-CSE-MsgGUID: AFg5gJdDR1u8eIenezFoJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13493509"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 17:38:06 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 17:38:05 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 17:38:05 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.48) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 17:38:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vjy2yAnqMhZc980bdK2V4IMJmJDPK7Ig5/lfeFUxkefSczQHmmab/oXwUaW93xfoHG0/QckaXt+8C3tlzexcY48ErOesmTvT5YzI5Cz1Gw71bSGNx0RNB1Zj0ckCZz8J0dbRELqXwA0otOv+snlFnPQoWPPDK1l/nQ7s7AYMZZCJLxq3OWCsJSeJbcnQOZmnprhgg1jzT72iT5+JoMSmvo9kHFjL8GJO1sMA2uE4Xz0qwFahE+HiMhO5VDBWZ3xAuNqDcGU/9WEKS38p61ddZsAq8GV6u6h1msvRO5X28/23/F1iZyhLJ7x1h+h6+VxEDIln7xkJv15nVG0WpSmqRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WXgUuiUK6lAumeYX+0p4JZ85AiH5SY2Gsg8Zgt/sHzI=;
 b=ySLUzwuxegBuRd/4GHRGwqKRGPkrabn5KQ7Sr6A7stJ2tFCDwnc//O0FppUXBBrwbFWgLkAISjwbJl/aKBHpZQpdC5mPCo/N2uUQJfO7m02/eBWnZ45fU5sCIr+1XpAtli0gTOmMIVYm7orjz5hHdN1JvzoKKD8J0+mFUGwjuGaSn0bDn1EqEZF191xAO3oSXwc0N2yZ47KfCgBBLX/e63E9l3GQlcX5GsfzwnscnhU/hL1RVuwBE7SpsWReji2mqN4GD9et/QVvyDlcIuw3vmrki8nPQ/iPPOWbhX5nCUbCwXgIpGgcBPvCUu2SrdiX/PFeCiBQyUy9ORLMdX8S+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by LV2PR11MB880597.namprd11.prod.outlook.com (2603:10b6:408:3a9::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 01:38:02 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%7]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 01:38:01 +0000
Message-ID: <379fd74d-ab07-43a7-9465-0349dd6bfc38@intel.com>
Date: Tue, 1 Dec 2026 17:38:00 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] drm/xe/huc: load the DG2 HuC through the GSC via
 mei_pxp
To: Arisa Snowbell <arisa.snowbell@gmail.com>, <intel-xe@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, Matthew Brost
 <matthew.brost@intel.com>, =?UTF-8?Q?Thomas_Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, "Sumit
 Semwal" <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, "Nareshkumar
 Gollakoti" <naresh.kumar.g@intel.com>, Badal Nilawar
 <badal.nilawar@intel.com>, Himal Prasad Ghimiray
 <himal.prasad.ghimiray@intel.com>, <linux-kernel@vger.kernel.org>,
 <linux-media@vger.kernel.org>, <linaro-mm-sig@lists.linaro.org>, "Vinay
 Belgaumkar" <vinay.belgaumkar@intel.com>
References: <20261126205758.49845-1-arisa.snowbell@gmail.com>
 <20261126205758.49845-4-arisa.snowbell@gmail.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261126205758.49845-4-arisa.snowbell@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR05CA0003.namprd05.prod.outlook.com
 (2603:10b6:a03:33b::8) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|LV2PR11MB880597:EE_
X-MS-Office365-Filtering-Correlation-Id: adff6c9e-0ae2-4ac3-34a0-08df5014e6da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|7416014|10067099003|5023799004|11063799006|56012099006|261022105027099003|261021130227099003|261102123227099003|261021121427099003|261009220027099003|261009223027099003|261021123027099003|261021133027099003|261009221727099003|261009221227099003|261009223327099003|261026135527099003|261028144727099003|261021135927099003|261022075727099003|261022113327099003|261022115727099003|261026121527099003|261026140227099003|261026130827099003|4143699003|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: qOQPcTpOYIE6WMIpHn8oQKo9VResF+mDKFO1Gg8rycnofbSOH0CO4ilsiumEUQYR9M04FqpkxMq7OdMCvVRtQmmZPDdlY+5OSs5TdQTCnUR8Yjbk9wluvW06vKg1807Lc2F67bTfy1PtJDpJziwBuly3uSeD0/4CsxKmnNRRDBNiYvUyIUuOTwTjiKIdpJbgaFZbTpAxROdcszBli1xXR77vRttkpw2nNe6ObJrW8ni9Hx3wq7IH02F4Vtp6GgQHzljnJJwLpS4cDtdfrrQTwH7K/u4DucK9nj0kNbHZRO4FuruBEU5tK0maJWyn02CBHeFGrxHxHTUme1/uPh2GU7k0IWIqHEJk6bY+hlwgCH/4ASLXaUXaZYXen80xsFdgzyTeVxgZT3MegPjhMvJcSsgQ2xaR8KND9jqJsYFGiT9AniyxDeeNiL+o4ymzF0UmkJ6T9YRT2mpZGyLUtAchemI2JPY6FPHNXk24T8Ik7UH9UXRMw+BVbY02XW9+U5ZilmqviUVLDmURFOO6vMNNeTvzeyHG2dRl2U6Bg+NXOwQnEg1CWOjM7BoIRZw03dWNOLy9qnhaqYX2vcsl1IplE9vTrhyFoQrC65gTb0znVRasAdPHwg4UVxVTeMaBDyfolqWkNkeFisiHZa7/UqiKku8BktOtvPV36M6bGBPi+iw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(10067099003)(5023799004)(11063799006)(56012099006)(261022105027099003)(261021130227099003)(261102123227099003)(261021121427099003)(261009220027099003)(261009223027099003)(261021123027099003)(261021133027099003)(261009221727099003)(261009221227099003)(261009223327099003)(261026135527099003)(261028144727099003)(261021135927099003)(261022075727099003)(261022113327099003)(261022115727099003)(261026121527099003)(261026140227099003)(261026130827099003)(4143699003)(22082099003)(18002099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?allsVGFMYksvVnRIVmpVdXVuQmhYZ2E4M3gyckZ3VXFYNEl1ZUd4RmcwSkVN?=
 =?utf-8?B?OSs1Vy95dWlnaWZyNWpXZFVuSXRnbVhrN2I3ZGZjMkRhMmxxWnd5Z1RmTENU?=
 =?utf-8?B?Q2RnTEpwcHpNeTJ5YlVvVlhOY3VuY3F2cTVWL1Fscm9TWFZGcWpaUlIra0xx?=
 =?utf-8?B?YTFIeGNXYmgzN1dyOUJDSXlMOWkzK05DanByZmptMGdwK0k2R0FEZEdrSGRL?=
 =?utf-8?B?czUyTTVaSUJxYWZsY1U5eC9SY3RFeHVKTzRpTlJLYmNDRUVoQWFDWXhuUWpu?=
 =?utf-8?B?OHhiNWFGZ3hlRjgxMTI0VldXdTBkejZ0ZVM5TnI3a0h5VGxndEpGVnNIUDBt?=
 =?utf-8?B?V01mOGs0dTNxZlVXeEpMQUd1TlJ3NWlGTmRrbThQQXF2cEh1R3ZrdmxTandQ?=
 =?utf-8?B?Sjdndy9HTlR1MDNnNXdNZGErR1grQk9ibG9mWkNrNUdnd2lkWm9sVURyMEhS?=
 =?utf-8?B?UmN2bUZxd0kwenpGVVRyajRkdUxNek5iNzdtdzZxYnk4K3ArYUxRVzVYVGJL?=
 =?utf-8?B?eEdncW1EczBWUEpsaGwzN1JPdkFNLzJpZXRqbXRTQWd4aCt2NFJqbjJlU3Vv?=
 =?utf-8?B?QVc4TnhsVDhjUUxvTG15NVJva1d4T05nK3U2TXZXeVZ4Nkl4dzQxb2orUWFi?=
 =?utf-8?B?b25ZcmNxZGFWSkVOeC9Sd3ZJaGZRSXc4cTA3VEMvTUlETGtzTitBUVpTbmJB?=
 =?utf-8?B?aHJOTFRBVzVtOTJGSnBwUFFuZ3MzWnFMaWsySVMwSHlzU2QrMm5PbmFSSzV5?=
 =?utf-8?B?QjhjbGdEamp6cTA3KzhkQVpIT1ZVZExmWElySkFFRUlMUjh4Qm1KbjdJTWRR?=
 =?utf-8?B?dEhYbzM2NUpRM1lVR3VxUUpqeWFTaERGalFBc3FZRCtHUXJEMjduTUc5clhM?=
 =?utf-8?B?ekdxUEovR255dlVJQ2EvWmE4QXFHUDZTVXFtbHJXY1hCS3NuaVVhTHcxTi9K?=
 =?utf-8?B?K0pOK0h0dVRyL2U1OVgvRDVUOU9QaFpTVDgvYzhwTXlHdG1MYWRVbkxjQWhD?=
 =?utf-8?B?dHhBWXVYME5HY1JxT3o5cW0vUjA4MSt3VDFkbUliOXp1SEl2VkZQSnZKNHBN?=
 =?utf-8?B?NkZzcXJqY1cvdGllUlpoV0xmbnJGazI2VGYyYjdlZjdud3ZDWitSbkRkbHJG?=
 =?utf-8?B?MXFPTFg4aWRiV0pNRlIzU1k3Q2ozOFYxazFsbG9NYWlQdVU2ZHE5OWh6Rm1X?=
 =?utf-8?B?Si80eW5oU052VXlqWGVXTWxONzVFM2JSWXErRENEVE5yMnJCcFY5WVMzejFK?=
 =?utf-8?B?cnF1a0hEMVdFaE5KaUdWVDlUL04wc0J1ME9xc2crM0NKSzA5enlDMi95R3U2?=
 =?utf-8?B?SE9WWTdtTTV4NTFwSG5MeXZYWlNIdGVjVWc2aVYwbUoxS0lBL09TbXQweVNs?=
 =?utf-8?B?ZWdlMW1YUVdqUGxaNHRTWVBGTmdWL2hSSjc2MUcvZS9ZbndZVGo3R0kwWFgx?=
 =?utf-8?B?YzNjNlcxVGs3R3N3bkMxZ2t1OEYzRk9JRmlWTTBCNHYxQThReGgxWE1Jbk9Q?=
 =?utf-8?B?Ujg5N1B4YmpPOS9Cck5wR2VTV3ZmU0lwTUl4OE1rZmdrUHhrSXY5QTRCVUZ5?=
 =?utf-8?B?dDlMWitwN2MyZWd4Zk5GcEJnUmd0U2h5b0hUcmdNZEFMWGYwY2dmdy9sYzRR?=
 =?utf-8?B?RlI5NVo4V3pnc0Q4Sk1lWlhaUS9IcVpRM2lIVFJjbmZaVDZXdmNFcE5hMEJL?=
 =?utf-8?B?Q0c1bXBpcENJbXpnTHZoNU1PSUZNZ0VaVnlTVmNnOWw4QnR5TVVqWjV4VzB5?=
 =?utf-8?B?aXpzUUg3a0pPTlpmS0NGZkRhamJkdEtEV1N1bjhoL1Q5ZkVGVXd1YkROTjk4?=
 =?utf-8?B?VW1ZTUx1dTdRd0R6ZWlqL3lZck9Hd0pGOTNzRFZaR0ZXb1dYU3ZQUDZlVWQ2?=
 =?utf-8?B?OG5XNU5XZVRhTHdjaThCdXRkNTRGOE1nQXprbTJEMXJvVU9QWDlvcGhUaGg0?=
 =?utf-8?B?aXI3ZmxIRGtqNGM5V2c2UllKUHpHWGxiZUNKaFRUU0RXbXdET3hBYzFtVmlM?=
 =?utf-8?B?bVpkMEZnUE5FdzBFbWw5MnJUeGhBTlpoRDBRTzErUzJGL01lTjFuYVNlb3hj?=
 =?utf-8?B?ZzFWUlV5NXd3Skl5MG5JVnJpVk4vdzlCaTRCS2xuV0tGQkdDVmFubHdZdy96?=
 =?utf-8?B?VGkzTjdYTzhYVitsLzNIdnhQZnlVSzJKUW4zYkk1akxDclpkY2ZoeGk4QTgy?=
 =?utf-8?B?UWZ6TVQyRjZXWTE5Rzd4WFRSYjZZOS9DTTVWeUZ3Yyt4NjNzblh4YlZ1VHdl?=
 =?utf-8?B?R3JaTVBjb2FLR1lEZUhwajNXUTlsNEV0TExDdEI4UzJOT1M3bFFLaVlWNnUw?=
 =?utf-8?B?aDZjZTYwUlhYWFZYZkJRcDlpVURWUnpkSHZxdW9qcWhhZTlNZlZtV3ZjZk1N?=
 =?utf-8?Q?mL9XDv2i22nAPTR8=3D?=
X-Exchange-RoutingPolicyChecked: VMm6WnScCLv9kDi/t5s945/H/CSNT32qrc96YdUPVSoNy/v6RKCWQK9wBmNt8xJKbE2P+AjwyRHSd6UdESR3C6OMbmi8alIWVV2DYnB5AIfp24Z70kjtyxyMJHKTf08ka07810e1nDqnwfClNLz1iDkBa/7QtTOSO/xgZtsOWW4AQeJ135k4prWDp/MvmgBy+mcdE7DgyvSVdnqodOCA44qjCwRE3kklD9hetbHfKnWdhXOFUoMz6dz1DHiXK9m10mlHK0MaLpPUmDpI84pQjJwtlAQI8dZ8eK+KV6oNSj6UDv4O71Yh7h8k4024zBrF/fpftqHtyCCYvC9SU3pJIA==
X-MS-Exchange-CrossTenant-Network-Message-Id: adff6c9e-0ae2-4ac3-34a0-08df5014e6da
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 01:38:01.5884 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FyjYqLp7Xvo2sScBkxoalx+LwP5Sr0QGorow5YhQVnWkTf41CCEB8awlzTk/zgjDGk/KqBvx2ax/bpIrloDyMAfrjhjx8g1GlYfn2MQt2Ic=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB880597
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



On 11/26/2026 12:57 PM, Arisa Snowbell wrote:
> On DG2 the GSC both loads and authenticates the HuC. Register as the
> I915_COMPONENT_PXP component, as i915 does, so mei_pxp hands us its ops,
> and send PXP43 START_HUC_AUTH with the DPA of the firmware in VRAM through
> gsc_command(), whose request and reply live in a VRAM page. Leaving the
> GSC to mei keeps two drivers from driving the same hardware.
>
> The load is asynchronous. It runs from a worker after every uC load
> (probe, GT reset, resume) and when mei binds; a stop before a reset, a
> suspend or an FLR waits for a running load and drops a pending one. Each
> load gets a fence that signals when it succeeded, failed or stopped
> waiting for mei. If mei_pxp does not bind within 10 s the HuC stays
> unloaded and later loads stop waiting for it until it binds, as i915's
> INTEL_HUC_DELAYED_LOAD_ERROR does.
>
> As on i915, the GSC must be the one loading the HuC (GSC_LOADS_HUC), and
> a missing mei module or a failed setup only leaves the HuC unloaded.
>
> A GSC command that never returns still holds up a stop, as on i915; a
> mei reset ends it. Video decode does not wait on it past the 10 s.
>
> Nothing selects a DG2 HuC blob yet, so this changes nothing on its own.
>
> Signed-off-by: Arisa Snowbell <arisa.snowbell@gmail.com>

High level approach comment: the state tracking for mei seems overly 
complicated. What we need to do here for HuC load and auth is basically 
the same thing we do for the late binding firmwares (which are loaded 
via the mei_late_bind component), so IMO we should copy and/or piggyback 
on that. In short, something like:

- during init, take a runtime pm ref, to be released once the huc is 
loaded or we timeout. This makes it so the load flow can't race with 
runtime suspend, making things easier. You can see this done in 
xe_late_bind_fw_load(), with the release in xe_late_bind_work().
- queue a worker to handle the load. This can wait for the component to 
bind and then do the load, or handle the timeout if the component 
doesn't bind in time. Again you can take inspiration from 
xe_late_bind_work().
- if we're entering full suspend (S3/S0ix), wait for the worker to 
complete. From the resume flow, re-queue the worker if the HuC is not 
loaded and we haven't previously timed out. You can check 
xe_late_bind_pm_suspend and xe_late_bind_pm_resume as a reference.
- For the fence, you can create it before queuing the worker and signal 
from inside it (either for huc successfully loaded or for the timeout).

Have I missed something that would cause this approach to not work?

Some minor comments below, but I've not looked into details at the mei 
handling since I'm recommending a different approach

> ---
>   drivers/gpu/drm/xe/Makefile           |   1 +
>   drivers/gpu/drm/xe/regs/xe_guc_regs.h |   3 +
>   drivers/gpu/drm/xe/xe_huc.c           |  16 +-
>   drivers/gpu/drm/xe/xe_huc_mei.c       | 569 ++++++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_huc_mei.h       |  21 +
>   drivers/gpu/drm/xe/xe_huc_types.h     |  57 +++
>   drivers/gpu/drm/xe/xe_uc.c            |   7 +
>   7 files changed, 673 insertions(+), 1 deletion(-)
>   create mode 100644 drivers/gpu/drm/xe/xe_huc_mei.c
>   create mode 100644 drivers/gpu/drm/xe/xe_huc_mei.h
>
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index ad3ab8097..a974055fe 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -81,6 +81,7 @@ xe-y += xe_bb.o \
>   	xe_guc_tlb_inval.o \
>   	xe_heci_gsc.o \
>   	xe_huc.o \
> +	xe_huc_mei.o \
>   	xe_hw_engine.o \
>   	xe_hw_engine_class_sysfs.o \
>   	xe_hw_engine_group.o \
> diff --git a/drivers/gpu/drm/xe/regs/xe_guc_regs.h b/drivers/gpu/drm/xe/regs/xe_guc_regs.h
> index 5a8a67eb3..520e2a15b 100644
> --- a/drivers/gpu/drm/xe/regs/xe_guc_regs.h
> +++ b/drivers/gpu/drm/xe/regs/xe_guc_regs.h
> @@ -60,6 +60,9 @@
>   #define   GUC_ENABLE_READ_CACHE_LOGIC		REG_BIT(1)
>   #define   GUC_DISABLE_SRAM_INIT_TO_ZEROES	REG_BIT(0)
>   
> +#define GUC_SHIM_CONTROL2			XE_REG(0xc068)
> +#define   GSC_LOADS_HUC				REG_BIT(30)
> +
>   #define SOFT_SCRATCH(n)				XE_REG(0xc180 + (n) * 4)
>   #define SOFT_SCRATCH_COUNT			16
>   
> diff --git a/drivers/gpu/drm/xe/xe_huc.c b/drivers/gpu/drm/xe/xe_huc.c
> index c73e1acbd..0a2f0688e 100644
> --- a/drivers/gpu/drm/xe/xe_huc.c
> +++ b/drivers/gpu/drm/xe/xe_huc.c
> @@ -19,6 +19,7 @@
>   #include "xe_gt.h"
>   #include "xe_gt_printk.h"
>   #include "xe_guc.h"
> +#include "xe_huc_mei.h"
>   #include "xe_map.h"
>   #include "xe_mmio.h"
>   #include "xe_sriov.h"
> @@ -91,7 +92,8 @@ int xe_huc_init(struct xe_huc *huc)
>   	if (IS_SRIOV_VF(xe))
>   		return 0;
>   
> -	if (huc->fw.has_gsc_headers) {
> +	/* on DG2 the GSC loads the HuC through mei, not via GSCCS packets */
> +	if (huc->fw.has_gsc_headers && xe->info.platform != XE_DG2) {
>   		ret = huc_alloc_gsc_pkt(huc);
>   		if (ret)
>   			goto out;
> @@ -122,6 +124,8 @@ int xe_huc_init_post_hwconfig(struct xe_huc *huc)
>   	if (ret)
>   		return ret;
>   
> +	xe_huc_mei_init(huc);

I think this would be cleaner nested in huc->fw.has_gsc_headers. 
Something like:

if (huc->fw.has_gsc_headers) {
         if (xe->info.platform == XE_DG2) {
                 xe_huc_mei_init(huc);
         } else {
                 ret = huc_alloc_gsc_pkt(huc);
                 if (ret)
                         goto out;
         }
}

> +
>   	return 0;
>   }
>   
> @@ -129,6 +133,11 @@ int xe_huc_upload(struct xe_huc *huc)
>   {
>   	if (!xe_uc_fw_is_loadable(&huc->fw))
>   		return 0;
> +
> +	/* the GSC loads it from VRAM itself */
> +	if (xe_huc_mei_is_used(huc))
> +		return 0;
> +
>   	return xe_uc_fw_upload(&huc->fw, 0, HUC_UKERNEL);
>   }
>   
> @@ -244,6 +253,11 @@ int xe_huc_auth(struct xe_huc *huc, enum xe_huc_auth_types type)
>   	if (!xe_uc_fw_is_loadable(&huc->fw))
>   		return 0;
>   
> +	if (xe_huc_mei_is_used(huc)) {
> +		xe_huc_mei_start(huc);
> +		return 0;
> +	}

This function takes an input regarding the type of authentication it 
should be doing. By diverting to the mei side and returning early in 
this scenario you're ignoring that input, which breaks the abstraction.

> +
>   	/* On newer platforms the HuC survives reset, so no need to re-auth */
>   	if (xe_huc_is_authenticated(huc, type)) {
>   		xe_uc_fw_change_status(&huc->fw, XE_UC_FIRMWARE_RUNNING);
> diff --git a/drivers/gpu/drm/xe/xe_huc_mei.c b/drivers/gpu/drm/xe/xe_huc_mei.c
> new file mode 100644
> index 000000000..595405c4a
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_huc_mei.c
> @@ -0,0 +1,569 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2016-2022 Intel Corporation
> + * Copyright © 2026 Arisa Snowbell
> + */
> +
> +/*
> + * HuC load and authentication by the GSC, through mei (DG2).
> + *
> + * On DG2 the GSC both loads and authenticates the HuC. It is reached through
> + * the PXP client on HECI1, owned by mei; mei_pxp hands us its ops as an
> + * I915_COMPONENT_PXP component, as for i915 (intel_pxp_tee.c). Messages go
> + * through gsc_command(), which takes the request and the reply as a
> + * scatterlist in device memory.
> + *
> + * The load is asynchronous: mei binds some time after probe and again after
> + * every system resume, and the HuC is lost on every reset and suspend. While a
> + * load is pending, user submissions to the video decode engines wait for it on
> + * a fence, as on i915.
> + */
> +
> +#include <linux/component.h>
> +#include <linux/dma-fence.h>
> +#include <linux/scatterlist.h>
> +#include <linux/slab.h>
> +#include <linux/workqueue.h>
> +
> +#include <drm/drm_managed.h>
> +#include <drm/intel/i915_component.h>
> +#include <drm/intel/i915_pxp_tee_interface.h>
> +
> +#include "abi/gsc_pxp_commands_abi.h"
> +#include "regs/xe_guc_regs.h"
> +#include "xe_bo.h"
> +#include "xe_device.h"
> +#include "xe_force_wake.h"
> +#include "xe_gt_printk.h"
> +#include "xe_huc.h"
> +#include "xe_huc_mei.h"
> +#include "xe_map.h"
> +#include "xe_mmio.h"
> +#include "xe_pm.h"
> +#include "xe_uc_fw.h"
> +
> +#define PXP43_CMDID_START_HUC_AUTH 0x0000003A /* DG2 */
> +
> +/* PXP-Input-Packet: HuC load and authentication */
> +struct pxp43_start_huc_auth_in {
> +	struct pxp_cmd_header header;
> +	__le64 huc_base_address;
> +} __packed;

This belongs in abi/gsc_pxp_commands_abi.h

> +
> +/*
> + * mei binds a few seconds after probe and re-binds after a system resume; past
> + * this, media runs without HuC and later loads stop waiting for mei.
> + */
> +#define HUC_MEI_COMPONENT_TIMEOUT_MS 10000
> +
> +/* The GSC loads the whole binary before it flags the authentication */
> +#define HUC_MEI_AUTH_TIMEOUT_US 1000000
> +
> +/* A safety net: the deadline above always settles a pending load first */
> +#define HUC_MEI_SETTLE_TIMEOUT_MS 15000
> +
> +static struct xe_huc *mei_to_huc(struct xe_huc_mei *mei)
> +{
> +	return container_of(mei, struct xe_huc, mei);
> +}
> +
> +static struct xe_gt *huc_to_gt(struct xe_huc *huc)
> +{
> +	return container_of(huc, struct xe_gt, uc.huc);
> +}
> +
> +static struct xe_gt *mei_to_gt(struct xe_huc_mei *mei)
> +{
> +	return huc_to_gt(mei_to_huc(mei));
> +}
> +
> +static const char *huc_mei_fence_driver_name(struct dma_fence *fence)
> +{
> +	return "xe";
> +}
> +
> +static const char *huc_mei_fence_timeline_name(struct dma_fence *fence)
> +{
> +	return "huc_load";
> +}
> +
> +static const struct dma_fence_ops huc_mei_fence_ops = {
> +	.get_driver_name = huc_mei_fence_driver_name,
> +	.get_timeline_name = huc_mei_fence_timeline_name,
> +};
> +
> +/* Its own lock: users of the fence may outlive the device */
> +struct huc_mei_fence {
> +	struct dma_fence base;
> +	spinlock_t lock; /* the lock of @base */
> +};
> +
> +/* start() runs in the reset and resume paths, which must not wait on reclaim */
> +static struct dma_fence *huc_mei_fence_create(struct xe_huc_mei *mei)
> +{
> +	struct huc_mei_fence *fence = kzalloc_obj(*fence, GFP_NOWAIT | __GFP_NOWARN);
> +
> +	if (!fence)
> +		return NULL;
> +
> +	spin_lock_init(&fence->lock);
> +	dma_fence_init(&fence->base, &huc_mei_fence_ops, &fence->lock,
> +		       mei->fence_context, atomic64_inc_return(&mei->seqno));
> +
> +	return &fence->base;
> +}
> +
> +/**
> + * xe_huc_mei_is_used() - whether the GSC loads this HuC through mei
> + * @huc: the HuC
> + *
> + * Return: true on DG2 once its HuC is set up to load through the GSC.
> + */
> +bool xe_huc_mei_is_used(struct xe_huc *huc)
> +{
> +	return huc->mei.state != XE_HUC_MEI_UNUSED;
> +}
> +
> +static u32 huc_mei_load_info(struct xe_gt *gt)
> +{
> +	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FW_GT);
> +	if (!fw_ref.domains)
> +		return 0;
> +
> +	return xe_mmio_read32(&gt->mmio, HUC_KERNEL_LOAD_INFO);
> +}
> +
> +/* Ends the wait of the current load */
> +static void huc_mei_settle_locked(struct xe_huc_mei *mei)
> +{
> +	lockdep_assert_held(&mei->state_lock);
> +
> +	if (mei->state != XE_HUC_MEI_LOADING)
> +		return;
> +
> +	mei->state = XE_HUC_MEI_SETTLED;
> +	if (mei->load)
> +		dma_fence_signal(mei->load);
> +	cancel_delayed_work(&mei->deadline);
> +}
> +
> +static int huc_mei_send_auth(struct xe_huc *huc, struct i915_pxp_component *pxp)
> +{
> +	struct xe_gt *gt = huc_to_gt(huc);
> +	struct xe_device *xe = gt_to_xe(gt);
> +	struct xe_bo *msg = huc->mei.msg;
> +	struct pxp43_start_huc_auth_in in = {};
> +	struct pxp43_huc_auth_out out = {};
> +	struct scatterlist sg;
> +	dma_addr_t huc_addr = xe_bo_main_addr(huc->fw.bo, PAGE_SIZE);
> +	ssize_t ret;
> +
> +	in.header.api_version = PXP_APIVER(4, 3);
> +	in.header.command_id = PXP43_CMDID_START_HUC_AUTH;
> +	in.header.buffer_len = sizeof(in.huc_base_address);
> +	in.huc_base_address = cpu_to_le64(huc_addr);
> +
> +	xe_map_memset(xe, &msg->vmap, 0, 0, PAGE_SIZE);
> +	xe_map_memcpy_to(xe, &msg->vmap, 0, &in, sizeof(in));
> +
> +	/* the same page carries the request and the reply, as on i915 */
> +	sg_init_table(&sg, 1);
> +	sg.length = PAGE_SIZE;
> +	sg_dma_address(&sg) = xe_bo_main_addr(msg, PAGE_SIZE);
> +	sg_dma_len(&sg) = PAGE_SIZE;
> +
> +	xe_gt_dbg(gt, "HuC: asking the GSC to load %zu bytes at DPA %pad\n",
> +		  xe_bo_size(huc->fw.bo), &huc_addr);
> +
> +	ret = pxp->ops->gsc_command(pxp->tee_dev, 0, 0, &sg, sizeof(in), &sg);
> +	if (ret < 0) {
> +		xe_gt_err(gt, "HuC: GSC command failed: %pe\n", ERR_PTR(ret));
> +		return ret;
> +	}
> +	if (ret < (ssize_t)sizeof(out.header)) {
> +		xe_gt_err(gt, "HuC: GSC reply too short: %zd bytes\n", ret);
> +		return -EPROTO;
> +	}
> +
> +	xe_map_memcpy_from(xe, &out, &msg->vmap, 0, sizeof(out));
> +
> +	/*
> +	 * HuC can survive a shallow suspend, the GSC then refuses the load with
> +	 * OP_NOT_PERMITTED; the status register check that follows still
> +	 * catches a HuC that is not there.
> +	 */
> +	if (out.header.status != PXP_STATUS_SUCCESS &&
> +	    out.header.status != PXP_STATUS_OP_NOT_PERMITTED) {
> +		xe_gt_err(gt, "HuC: GSC refused the load: %#x\n", out.header.status);
> +		return -EPROTO;
> +	}
> +
> +	return 0;
> +}
> +
> +static int huc_mei_load_and_auth(struct xe_huc *huc)
> +{
> +	struct xe_gt *gt = huc_to_gt(huc);
> +	struct xe_huc_mei *mei = &huc->mei;
> +	int ret;
> +
> +	if (huc_mei_load_info(gt) & HUC_LOAD_SUCCESSFUL)
> +		return 0;
> +
> +	scoped_guard(mutex, &mei->lock) {
> +		/* mei binds later; the bind queues this again */
> +		if (!mei->pxp)
> +			return -EAGAIN;
> +
> +		ret = huc_mei_send_auth(huc, mei->pxp);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	xe_uc_fw_change_status(&huc->fw, XE_UC_FIRMWARE_TRANSFERRED);
> +
> +	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FW_GT);
> +	if (!fw_ref.domains)
> +		return -ETIMEDOUT;
> +
> +	ret = xe_mmio_wait32(&gt->mmio, HUC_KERNEL_LOAD_INFO, HUC_LOAD_SUCCESSFUL,
> +			     HUC_LOAD_SUCCESSFUL, HUC_MEI_AUTH_TIMEOUT_US, NULL, false);
> +	if (ret)
> +		xe_gt_err(gt, "HuC: not authenticated after the GSC load, status %#x\n",
> +			  xe_mmio_read32(&gt->mmio, HUC_KERNEL_LOAD_INFO));
> +
> +	return ret;
> +}
> +
> +/*
> + * The work runs on a runtime PM reference its queuer took: suspend flushes it,
> + * so it must never resume the device itself.
> + */
> +static void huc_mei_queue(struct xe_huc_mei *mei)
> +{
> +	struct xe_device *xe = gt_to_xe(mei_to_gt(mei));
> +
> +	xe_pm_runtime_get_noresume(xe);
> +	if (!queue_work(system_dfl_wq, &mei->auth))
> +		xe_pm_runtime_put(xe);
> +}
> +
> +/* Drops a queued but not yet started load along with its reference */
> +static void huc_mei_cancel(struct xe_huc_mei *mei)
> +{
> +	if (cancel_work_sync(&mei->auth))
> +		xe_pm_runtime_put(gt_to_xe(mei_to_gt(mei)));
> +	cancel_delayed_work_sync(&mei->deadline);
> +}
> +
> +static bool huc_mei_gt_up(struct xe_huc_mei *mei)
> +{
> +	guard(spinlock_irqsave)(&mei->state_lock);
> +
> +	return mei->state == XE_HUC_MEI_LOADING || mei->state == XE_HUC_MEI_SETTLED;
> +}
> +
> +static void huc_mei_auth_work(struct work_struct *work)
> +{
> +	struct xe_huc_mei *mei = container_of(work, struct xe_huc_mei, auth);
> +	struct xe_huc *huc = mei_to_huc(mei);
> +	struct xe_gt *gt = huc_to_gt(huc);
> +	int ret;
> +
> +	guard(xe_pm_runtime_release_only)(gt_to_xe(gt));
> +
> +	/* stop() cancels this work before the GT goes down */
> +	if (!huc_mei_gt_up(mei))
> +		return;
> +
> +	ret = huc_mei_load_and_auth(huc);
> +	if (ret == -EAGAIN)
> +		return;
> +
> +	if (ret) {
> +		xe_gt_err(gt, "HuC: load and authentication via GSC failed: %pe\n", ERR_PTR(ret));
> +		xe_uc_fw_change_status(&huc->fw, XE_UC_FIRMWARE_LOAD_FAIL);
> +	} else {
> +		if (!mei->announced)
> +			xe_gt_info(gt, "HuC: authenticated via GSC (version %u.%u.%u)\n",
> +				   huc->fw.versions.found[XE_UC_FW_VER_RELEASE].major,
> +				   huc->fw.versions.found[XE_UC_FW_VER_RELEASE].minor,
> +				   huc->fw.versions.found[XE_UC_FW_VER_RELEASE].patch);
> +		mei->announced = true;
> +		xe_uc_fw_change_status(&huc->fw, XE_UC_FIRMWARE_RUNNING);
> +	}
> +
> +	scoped_guard(spinlock_irqsave, &mei->state_lock)
> +		huc_mei_settle_locked(mei);
> +}
> +
> +static void huc_mei_deadline_work(struct work_struct *work)
> +{
> +	struct xe_huc_mei *mei = container_of(work, struct xe_huc_mei, deadline.work);
> +	struct xe_gt *gt = mei_to_gt(mei);
> +
> +	/* not @mei->lock: a GSC command that never returns holds it */
> +	guard(spinlock_irqsave)(&mei->state_lock);
> +	if (mei->state != XE_HUC_MEI_LOADING)
> +		return;
> +
> +	if (mei->bound) {
> +		xe_gt_warn(gt, "HuC: the GSC load takes over %u ms, media no longer waits for it\n",
> +			   HUC_MEI_COMPONENT_TIMEOUT_MS);
> +	} else {
> +		xe_gt_notice(gt, "HuC: no mei PXP component after %u ms (is mei_pxp loaded?), media runs without HuC until it binds\n",
> +			     HUC_MEI_COMPONENT_TIMEOUT_MS);
> +		mei->absent = true;
> +	}
> +	huc_mei_settle_locked(mei);
> +}
> +
> +static int huc_mei_component_bind(struct device *xe_kdev, struct device *tee_kdev, void *data)
> +{
> +	struct xe_device *xe = kdev_to_xe_device(xe_kdev);
> +	struct xe_huc_mei *mei = &xe_root_mmio_gt(xe)->uc.huc.mei;
> +	struct i915_pxp_component *pxp = data;
> +
> +	scoped_guard(mutex, &mei->lock) {
> +		mei->pxp = pxp;
> +		mei->pxp->tee_dev = tee_kdev;
> +	}
> +
> +	scoped_guard(spinlock_irqsave, &mei->state_lock) {
> +		mei->bound = true;
> +		mei->absent = false;
> +	}
> +
> +	xe_gt_dbg(mei_to_gt(mei), "HuC: mei PXP component bound (%s)\n", dev_name(tee_kdev));
> +
> +	/* a suspended device loads the HuC when start() runs at resume */
> +	if (!xe_pm_runtime_get_if_active(xe))
> +		return 0;
> +
> +	if (huc_mei_gt_up(mei))
> +		huc_mei_queue(mei);
> +	xe_pm_runtime_put(xe);
> +
> +	return 0;
> +}
> +
> +static void huc_mei_component_unbind(struct device *xe_kdev, struct device *tee_kdev, void *data)
> +{
> +	struct xe_device *xe = kdev_to_xe_device(xe_kdev);
> +	struct xe_huc_mei *mei = &xe_root_mmio_gt(xe)->uc.huc.mei;
> +
> +	scoped_guard(spinlock_irqsave, &mei->state_lock)
> +		mei->bound = false;
> +
> +	scoped_guard(mutex, &mei->lock)
> +		mei->pxp = NULL;
> +}
> +
> +static const struct component_ops huc_mei_component_ops = {
> +	.bind = huc_mei_component_bind,
> +	.unbind = huc_mei_component_unbind,
> +};
> +
> +static void huc_mei_go_down(struct xe_huc_mei *mei)
> +{
> +	struct dma_fence *load;
> +
> +	scoped_guard(spinlock_irqsave, &mei->state_lock) {
> +		huc_mei_settle_locked(mei);
> +		mei->state = XE_HUC_MEI_DOWN;
> +		load = mei->load;
> +		mei->load = NULL;
> +	}
> +	dma_fence_put(load);
> +}
> +
> +static void huc_mei_fini(void *arg)
> +{
> +	struct xe_huc_mei *mei = arg;
> +
> +	huc_mei_go_down(mei);
> +	component_del(gt_to_xe(mei_to_gt(mei))->drm.dev, &huc_mei_component_ops);
> +	huc_mei_cancel(mei);
> +}
> +
> +/* The DG2 blob is parsed for the GSC, it has no image to DMA */
> +static int huc_mei_check_mode(struct xe_huc *huc)
> +{
> +	struct xe_gt *gt = huc_to_gt(huc);
> +
> +	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FW_GT);
> +	if (!fw_ref.domains)
> +		return -ETIMEDOUT;
> +
> +	if (!(xe_mmio_read32(&gt->mmio, GUC_SHIM_CONTROL2) & GSC_LOADS_HUC)) {
> +		xe_gt_err(gt, "HuC: HW in DMA mode, but the DG2 blob is GSC-only\n");
> +		return -ENOEXEC;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * xe_huc_mei_init() - set up HuC loading through the GSC on DG2
> + * @huc: the HuC, its firmware already in VRAM
> + *
> + * A failure leaves the HuC unloaded and does not fail the probe.
> + */
> +void xe_huc_mei_init(struct xe_huc *huc)
> +{
> +	struct xe_gt *gt = huc_to_gt(huc);
> +	struct xe_device *xe = gt_to_xe(gt);
> +	struct xe_tile *tile = gt_to_tile(gt);
> +	struct xe_huc_mei *mei = &huc->mei;
> +	struct xe_bo *bo;
> +	int ret;
> +
> +	if (xe->info.platform != XE_DG2)
> +		return;
> +
> +	if (!IS_ENABLED(CONFIG_INTEL_MEI_PXP) || !IS_ENABLED(CONFIG_INTEL_MEI_GSC)) {
> +		xe_gt_notice(gt, "HuC: can't load without CONFIG_INTEL_MEI_PXP and CONFIG_INTEL_MEI_GSC\n");
> +		xe_uc_fw_change_status(&huc->fw, XE_UC_FIRMWARE_INIT_FAIL);
> +		return;
> +	}
> +
> +	ret = huc_mei_check_mode(huc);
> +	if (ret)
> +		goto fail;
> +
> +	ret = drmm_mutex_init(&xe->drm, &mei->lock);
> +	if (ret)
> +		goto fail;
> +
> +	spin_lock_init(&mei->state_lock);
> +	mei->fence_context = dma_fence_context_alloc(1);
> +	INIT_WORK(&mei->auth, huc_mei_auth_work);
> +	INIT_DELAYED_WORK(&mei->deadline, huc_mei_deadline_work);
> +
> +	/* pinned VRAM BOs are contiguous; the GSC reads the page by its DPA */
> +	bo = xe_managed_bo_create_pin_map(xe, tile, PAGE_SIZE, XE_BO_FLAG_VRAM_IF_DGFX(tile));
> +	if (IS_ERR(bo)) {
> +		ret = PTR_ERR(bo);
> +		goto fail;
> +	}
> +	mei->msg = bo;
> +	mei->state = XE_HUC_MEI_DOWN;
> +
> +	ret = component_add_typed(xe->drm.dev, &huc_mei_component_ops, I915_COMPONENT_PXP);
> +	if (ret) {
> +		mei->state = XE_HUC_MEI_UNUSED;
> +		goto fail;
> +	}
> +
> +	ret = devm_add_action_or_reset(xe->drm.dev, huc_mei_fini, mei);
> +	if (ret) {
> +		mei->state = XE_HUC_MEI_UNUSED;
> +		goto fail;
> +	}
> +
> +	return;
> +
> +fail:
> +	xe_gt_err(gt, "HuC: can't load through the GSC: %pe\n", ERR_PTR(ret));
> +	/* not loadable: no DMA upload or GuC auth of a GSC-only blob either */
> +	xe_uc_fw_change_status(&huc->fw, XE_UC_FIRMWARE_INIT_FAIL);
> +}
> +
> +/**
> + * xe_huc_mei_start() - ask the GSC for the HuC once the GT runs
> + * @huc: the HuC
> + *
> + * Called at the end of every uC load (probe, GT reset, resume) with the device
> + * awake. The HuC does not survive those, the GSC must load it again; video
> + * decode submissions wait for it until it settles.
> + */
> +void xe_huc_mei_start(struct xe_huc *huc)
> +{
> +	struct xe_huc_mei *mei = &huc->mei;
> +	struct dma_fence *load, *old;
> +	bool wait;
> +
> +	if (!xe_huc_mei_is_used(huc) || !xe_uc_fw_is_loadable(&huc->fw))
> +		return;
> +
> +	scoped_guard(spinlock_irqsave, &mei->state_lock)
> +		wait = !mei->absent;
> +
> +	/* without a fence submissions just don't wait */
> +	load = wait ? huc_mei_fence_create(mei) : NULL;
> +
> +	scoped_guard(spinlock_irqsave, &mei->state_lock) {
> +		huc_mei_settle_locked(mei);
> +		old = mei->load;
> +		mei->state = wait ? XE_HUC_MEI_LOADING : XE_HUC_MEI_SETTLED;
> +		mei->load = load;
> +	}
> +	dma_fence_put(old);
> +
> +	if (wait)
> +		mod_delayed_work(system_dfl_wq, &mei->deadline,
> +				 msecs_to_jiffies(HUC_MEI_COMPONENT_TIMEOUT_MS));
> +	huc_mei_queue(mei);
> +}
> +
> +/**
> + * xe_huc_mei_stop() - forget the HuC before a reset, a suspend or an FLR
> + * @huc: the HuC
> + *
> + * Waits for a running load and drops a pending one; submissions stop waiting
> + * until the next start().
> + */
> +void xe_huc_mei_stop(struct xe_huc *huc)
> +{
> +	struct xe_huc_mei *mei = &huc->mei;
> +
> +	if (!xe_huc_mei_is_used(huc))
> +		return;
> +
> +	huc_mei_go_down(mei);
> +	huc_mei_cancel(mei);
> +}
> +
> +/**
> + * xe_huc_mei_load_fence() - the fence of a pending HuC load
> + * @huc: the HuC
> + *
> + * Return: a reference to the fence that signals when the pending load settles,
> + * or NULL when no load is pending.
> + */
> +struct dma_fence *xe_huc_mei_load_fence(struct xe_huc *huc)
> +{
> +	struct xe_huc_mei *mei = &huc->mei;
> +
> +	if (!xe_huc_mei_is_used(huc))
> +		return NULL;
> +
> +	guard(spinlock_irqsave)(&mei->state_lock);
> +	if (mei->state != XE_HUC_MEI_LOADING || !mei->load)
> +		return NULL;
> +
> +	return dma_fence_get(mei->load);
> +}
> +
> +/**
> + * xe_huc_mei_wait() - wait until a pending HuC load settled
> + * @huc: the HuC
> + *
> + * A HuC query must not race the load that follows a probe or a resume, or
> + * userspace would see a HuC-less device.
> + *
> + * Return: 0 once settled or timed out, -ERESTARTSYS when interrupted.
> + */
> +int xe_huc_mei_wait(struct xe_huc *huc)
> +{
> +	struct dma_fence *load = xe_huc_mei_load_fence(huc);
> +	long ret;
> +
> +	if (!load)
> +		return 0;
> +
> +	ret = dma_fence_wait_timeout(load, true, msecs_to_jiffies(HUC_MEI_SETTLE_TIMEOUT_MS));
> +	dma_fence_put(load);
> +
> +	return ret < 0 ? ret : 0;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_huc_mei.h b/drivers/gpu/drm/xe/xe_huc_mei.h
> new file mode 100644
> index 000000000..bdc68dcca
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_huc_mei.h
> @@ -0,0 +1,21 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Arisa Snowbell
> + */
> +
> +#ifndef _XE_HUC_MEI_H_
> +#define _XE_HUC_MEI_H_
> +
> +#include <linux/types.h>
> +
> +struct dma_fence;
> +struct xe_huc;
> +
> +bool xe_huc_mei_is_used(struct xe_huc *huc);
> +void xe_huc_mei_init(struct xe_huc *huc);
> +void xe_huc_mei_start(struct xe_huc *huc);
> +void xe_huc_mei_stop(struct xe_huc *huc);
> +struct dma_fence *xe_huc_mei_load_fence(struct xe_huc *huc);
> +int xe_huc_mei_wait(struct xe_huc *huc);
> +
> +#endif
> diff --git a/drivers/gpu/drm/xe/xe_huc_types.h b/drivers/gpu/drm/xe/xe_huc_types.h
> index cfbaa5e0d..d3dd36f72 100644
> --- a/drivers/gpu/drm/xe/xe_huc_types.h
> +++ b/drivers/gpu/drm/xe/xe_huc_types.h
> @@ -6,10 +6,64 @@
>   #ifndef _XE_HUC_TYPES_H_
>   #define _XE_HUC_TYPES_H_
>   
> +#include <linux/atomic.h>
> +#include <linux/mutex.h>
> +#include <linux/spinlock.h>
> +#include <linux/workqueue.h>
> +
>   #include "xe_uc_fw_types.h"
>   
> +struct dma_fence;
> +struct i915_pxp_component;
>   struct xe_bo;
>   
> +/**
> + * enum xe_huc_mei_state - where a HuC that the GSC loads through mei is
> + * @XE_HUC_MEI_UNUSED: not loaded through mei (not DG2, or its setup failed)
> + * @XE_HUC_MEI_DOWN: the GT is not running (before the first load, in a reset or
> + *	a suspend), there is nothing to load into
> + * @XE_HUC_MEI_LOADING: the GT runs and the GSC load is pending
> + * @XE_HUC_MEI_SETTLED: the load succeeded, failed or stopped waiting for mei
> + */
> +enum xe_huc_mei_state {
> +	XE_HUC_MEI_UNUSED,
> +	XE_HUC_MEI_DOWN,
> +	XE_HUC_MEI_LOADING,
> +	XE_HUC_MEI_SETTLED,
> +};
> +
> +/**
> + * struct xe_huc_mei - HuC loaded by the GSC through mei_pxp (DG2)
> + */
> +struct xe_huc_mei {
> +	/** @lock: protects @pxp, held across a GSC command */
> +	struct mutex lock;
> +	/** @pxp: the bound mei PXP component, NULL while unbound */
> +	struct i915_pxp_component *pxp;
> +	/** @msg: VRAM page for the GSC request and reply */
> +	struct xe_bo *msg;
> +	/** @auth: asks the GSC to load and authenticate the HuC */
> +	struct work_struct auth;
> +	/** @deadline: stops waiting for a mei that does not bind */
> +	struct delayed_work deadline;
> +	/** @state_lock: protects @state, @bound, @absent and @load */
> +	spinlock_t state_lock;
> +	/** @state: where the load is */
> +	enum xe_huc_mei_state state;
> +	/** @bound: the mei PXP component is bound */
> +	bool bound;
> +	/** @absent: mei did not bind in time, later loads don't wait for it */
> +	bool absent;
> +	/** @announced: the first successful load was logged */
> +	bool announced;
> +	/** @load: signalled when the pending load settles, NULL when none */
> +	struct dma_fence *load;
> +	/** @fence_context: dma-fence context of @load */
> +	u64 fence_context;
> +	/** @seqno: sequence number of the last @load */
> +	atomic64_t seqno;
> +};
> +
>   /**
>    * struct xe_huc - HuC
>    */
> @@ -19,6 +73,9 @@ struct xe_huc {
>   
>   	/** @gsc_pkt: bo to store the packet for auth via GSC */
>   	struct xe_bo *gsc_pkt;
> +
> +	/** @mei: loading by the GSC through mei (DG2) */
> +	struct xe_huc_mei mei;
>   };
>   
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_uc.c b/drivers/gpu/drm/xe/xe_uc.c
> index ff13f6e6c..69b632926 100644
> --- a/drivers/gpu/drm/xe/xe_uc.c
> +++ b/drivers/gpu/drm/xe/xe_uc.c
> @@ -20,6 +20,7 @@
>   #include "xe_guc_engine_activity.h"
>   #include "xe_guc_submit.h"
>   #include "xe_huc.h"
> +#include "xe_huc_mei.h"
>   #include "xe_mmio.h"
>   #include "xe_sriov.h"
>   #include "xe_tile.h"
> @@ -374,6 +375,7 @@ int xe_uc_reset_prepare(struct xe_uc *uc)
>   
>   void xe_uc_stop_prepare(struct xe_uc *uc)
>   {
> +	xe_huc_mei_stop(&uc->huc);

This should be abstracted as xe_huc_stop_prepare, which internally can 
call xe_huc_mei_stop. Note that the GSC is not part of GT on DG2 and 
that the HuC is not impacted by GT reset, so I'm not sure we actually 
care about the HuC here for DG2. It might still be worth waiting for the 
process to complete before triggering the reset.

>   	xe_gsc_stop_prepare(&uc->gsc);
>   	xe_guc_stop_prepare(&uc->guc);
>   }
> @@ -444,6 +446,7 @@ void xe_uc_flr_prepare(struct xe_uc *uc)
>   	struct xe_uc_flr flr = { .uc = uc };
>   	struct xe_gt *gt = uc_to_gt(uc);
>   
> +	xe_huc_mei_stop(&uc->huc);

I'd move this inside xe_uc_reset_prepare, which would also cover the 
reset case and make the call in xe_uc_stop_prepare redundant. Might end 
up waiting a bit for the worker if we go with my suggestion, but if 
we're already resetting it shouldn't be a big negative.

>   	xe_uc_reset_prepare(uc);
>   
>   	/*
> @@ -485,6 +488,7 @@ int xe_uc_reinit(struct xe_uc *uc)
>   
>   void xe_uc_suspend_prepare(struct xe_uc *uc)
>   {
> +	xe_huc_mei_stop(&uc->huc);

We can use xe_huc_stop_prepare here as well since we already need it for 
the above use-case

>   	xe_gsc_wait_for_worker_completion(&uc->gsc);
>   	xe_guc_stop_prepare(&uc->guc);
>   }
> @@ -495,6 +499,9 @@ int xe_uc_suspend(struct xe_uc *uc)
>   	if (!xe_device_uc_enabled(uc_to_xe(uc)))
>   		return 0;
>   
> +	/* runtime D3cold gets here without xe_uc_suspend_prepare() */
> +	xe_huc_mei_stop(&uc->huc);
> +

This shouldn't be needed if we block runtime suspend while huc load is 
pending.

Daniele

>   	uc_reset_wait(uc);
>   
>   	xe_uc_stop(uc);

