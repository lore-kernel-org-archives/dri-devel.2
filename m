Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88EE606A684
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 16:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KsdXp4kf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BFE110E126;
	Thu, 31 Dec 2026 16:32:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B35810E126;
 Thu, 31 Dec 2026 16:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798734725; x=1830270725;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=sR3ewvaE8FCqkIXnELvXW2nrG5X/WmvNp5H76gbBFu0=;
 b=KsdXp4kfjtDwBpgcN9vekBsMoMVt4VuvzqlTfae2uqJ5l0tD/sMNuTlH
 m+Y8eTh006ORSmg6WG04RQCjKrXoLuiTcBeOoplWl1Iex3fZEFzyVHqog
 6ewqizswB3a5DBLsKV7NwvNlh/V+rYjDgrC0BvQuvaQ7cSVX95qVKboGu
 1KVAuMivsXbWH7q8SqVPwH/+Rc6QfoHBLkP/NiBJEg3zHXjj96qHHrmwy
 B2tJp11VpJVKPjsbKxMv6BnbRu4zP0JWmScgMAfda9IFaN2BcSI5rma0R
 FzOUhL0vdDgA+zJ85BgXOZHRW/EnSH6nQYngaZxNLdsXaZzGRTG6/r442 Q==;
X-CSE-ConnectionGUID: STc5b+7eRtu9eV2r4qXksg==
X-CSE-MsgGUID: sJzejW1fT4ifJ4hIWkwHFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7681029"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7681029"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 08:32:04 -0800
X-CSE-ConnectionGUID: /c1XmJr4TAWFoCwBh/NsPg==
X-CSE-MsgGUID: a0r/G90sRqWQV2NjDNcArw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; d="scan'208";a="21243221"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 08:32:04 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 08:32:03 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 08:32:03 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.9) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 08:32:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pG27NBo/WyXR9nPX7xfkcsk1w/wrSZ2L12D3eDr1sOfUB9iyR+Vv8sja6qBMn5965XNjAJWuIgkRx0yNSf2hW4p5q9tFYzmSjaY25aVP8kayTWe727ksO7rhZnX+tewaIQWwNAZ6DPbhILlszOpFOJILtXwU8D4KgsioU590MdXFe3kmoy/HNKcNYv0+OGeyznjSRPqneYLcYWylSwg9tugoJm+ksXMgQLLqTv9d6uNbqYKyQ4B7rEjYCr5QB9m7JzXsA7Jwskj+yJFl2wnxwl6bHhut1lxEwOoLAajyP+fvvaLscEMl/wkNROGw1/ec0sGL8WihEQd6ZktVPbFIkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sR3ewvaE8FCqkIXnELvXW2nrG5X/WmvNp5H76gbBFu0=;
 b=XK3dLK36w64nmEIcjlARrOc5Xrke6JWrGcfB/Ttfxp04G4MpWWRrV7hhGmob9LZ20nXUV9wr+skFi0YWEwDmnVsKIgX/dlwEbnyyPvtFGGzSryDooljlnS1GTO2L96MxHv5oYkgnlgFWKkYR531S0JNRBDUjxqCrYfyk+kPiIFzbpHs+2p0tLlsnWrW0OrLj7QaMF+Y3e8CQWkuxyh0OZoDAtwxJPZcdj8mG8yl07CAF8p8zolziAtIC4Zxh5sm1WBfYRcGF77yLVMAkgFLbQJ3eJER+3ABdnHbZ+deeIjzHS/iHqcdMR1KVm/IvmEtjuIcFQokesEc86GHlY7y1Dw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6440.namprd11.prod.outlook.com (2603:10b6:930:33::9)
 by DM3PPFF3DEC9799.namprd11.prod.outlook.com (2603:10b6:f:fc00::f61) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 16:31:58 +0000
Received: from CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757]) by CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757%6]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 16:31:58 +0000
Message-ID: <183df854-1d21-455b-b1c7-bd8a6a00fc19@intel.com>
Date: Thu, 31 Dec 2026 22:01:47 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 13/19] drm/i915/dp: Select the symbol TG Data M/N
 matching the active PLL
To: Arun R Murthy <arun.r.murthy@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@linux.intel.com>,
 <chaitanya.kumar.borah@intel.com>, <uma.shankar@intel.com>,
 <suraj.kandpal@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v11-13-e306d093b529@intel.com>
Content-Language: en-US
From: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-13-e306d093b529@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0326.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:222::7) To CY5PR11MB6440.namprd11.prod.outlook.com
 (2603:10b6:930:33::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6440:EE_|DM3PPFF3DEC9799:EE_
X-MS-Office365-Filtering-Correlation-Id: f8db4825-a0c6-45cd-769d-08df675b9721
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|18002099003|22082099003|261102123227099003|10067099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261009221227099003|261009220027099003|261009223027099003|261009221727099003|261009223327099003|4143699003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: QXN41na0jkho+aUvavAILxaclH/Y3siqEkFYjnUGjQwPCt7eODDSH98FOdM4cX/OG+MEKcyUFnpbzK17LKoTduUECnDcj6Fc1xX2RQZVEtYrCFs5/dOv9KAStXxR45sIKW44CbpXchdqEp6N3GDJZyka7C8ZkdshMnKXzYqN0pDs5Yl8anDbyFCOnus+KfS9YmUS+lEj1PJeLcMBUPWyW/xCeYVkgwamJN74ebmovb8RH3NvBuGhSyLHcjC3WjbOZ2ML4wbuJRMCSX6XFqnoZiqkV2pTf2d4Ad/Scgk5w2GoEOd+ha6yRFPc7W/7ZS/mJKF+b25I03rcLWd7eoI0BAO2qm0Y3RD8RNBWvbKGl4Xe2Ci9lMHeBu4eWnFZceulM/PhZMg9so9IeqasSmVL5PnEy/BeS/Act+HPhOJAR88M8QVQM/p1fonXvB0ccfxSxfSMT/LiHRSnxf1JibfI0fLIelpneg6XsPCMYZZBE5wT7aM9v35b+/c/cugmhH2kxL2zT0PkHC05FtT2cyLE15DfXBwU4cc2D0Z+cyzoWc3k2bqH/ZLsHJb5kSMChwhLLHpyHeOJb45l3E3pr0vNCU6kBvwP2W5TJMcXdl5qfkRxRVRfikNzv7tY5/Qx2KoKGf2O1fDS0yx+kd6CYAjJREfttcWphOzLlvkNHYh5enM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6440.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(261102123227099003)(10067099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009221227099003)(261009220027099003)(261009223027099003)(261009221727099003)(261009223327099003)(4143699003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NnUwNEE4bGF3Z0sybHlNUzJsM0kwcUtiZjZGQmk3NXVHWkVnek81SzhzV0Vy?=
 =?utf-8?B?SGg2L1UvTWFsWVY1VFhDanIvWEZPQWZKWkFnYXljZzVVTUxMY2RYR2hYTFVs?=
 =?utf-8?B?bWRnVlFER0JOaEsxT0ZsTDdnK0hjN3NMZFJ2aWJBWWRVM2dLV2c5a1lTdGEz?=
 =?utf-8?B?YThJUHBXL1VyVjcvcDk3bk5JZ1lEbXpzNEtPcmZsMU0vZWIyUmxXZVZNOXdn?=
 =?utf-8?B?LzU3T3RUOElseDhwRHMzRHRlR1N2Sk8zSnZMSTFPV2FzMmp5QkVrTXZGNjMv?=
 =?utf-8?B?N0NaVnVxMlVucU9GMlNGSkFZeVBLMGFRQkJ3UXZLWWlXQ1RyVFRNNTBIMDlj?=
 =?utf-8?B?VGxXaGRtR0tMVDFuRkJSNE43SVRCR3g0RzFIVTR1N3lIY0RKYzNCUFRNTW84?=
 =?utf-8?B?d1MvM3dDeWJGZmFERkVYKzVZc0M4ZzNBOWI5Y0l4M01GbldaQ0ZEbHc2WVJn?=
 =?utf-8?B?RFdqVmpqTmRrUFFKYkNkSHBsUEcyUGFsZnJRcVZ2bk51RGFMSlBVK2xMNjJt?=
 =?utf-8?B?K1c5R0VXc1B3WGdYdEo2THlOSlBpaWlEM0N4SGVFdENPYWFyYTJ4aUl2dVNq?=
 =?utf-8?B?cTdVeFdqQ2N2dWU2dEorWkkwWWpmWHBWS1gybDk3ckVNVm1RN3BPN1dnSWlH?=
 =?utf-8?B?Y3NIZmhmMkNuZWNnY3hPVURFbjBEb0lWWXdVNGYzek0rZFdJUWsreCtsekJZ?=
 =?utf-8?B?TW5SeGxYWVNWUGVTK01qNGx4UWhVUGFqWkQ3eVQ4UVlHTDFkc2tQUitCMyto?=
 =?utf-8?B?cnlFK0taVVpwUmlwbkJWU2ZHb2EzRC9oZUFhVDBBaTlUbHp3bzNMYkNLNmJX?=
 =?utf-8?B?MW9hMjZlc0VmREtxZmhscmxOTWZwYXhWZWp6cERtZUlrYVVvdnh1TnNnQlVi?=
 =?utf-8?B?MGtzNkEwaTBYdEZXYmI5VERnN1RlTjhHUmNhczdpdzRLbG01WDJIWnlhRGtY?=
 =?utf-8?B?dmw0VC9oMG5OYjRlMGNEK0J5MThXTEdCeGd6ajR2OW05UVNjZU55a2l0SFZ3?=
 =?utf-8?B?c09IUkxxMXNJTjBENWUxS0xDY1FYdTZJK2dmMFpDZXdrTFA5QzJJQnoxUHVa?=
 =?utf-8?B?YzdvZjY2YjBoR1dUd2luemV3YkFzbHE5Qmc3VVdWSXUwY053OElrQ3JieGtj?=
 =?utf-8?B?YWV1N25BeDNJNFVFZHBDYWl1RUFEWExtdG4zK0J5Ymg5SS9XelAyRFNaa1pr?=
 =?utf-8?B?TzR6T21UbHVqektBRUdReDBSeWhESHZlVzJGTnhmL0pIOFdmZnNQWWlxQk9a?=
 =?utf-8?B?SldzUkdvSFBrSyt1Sy9XelpzUjRwVjFhYlBwU2JQdXAxS0ZiQXpGMXJpdnBj?=
 =?utf-8?B?RE12b1hIVVR2bVlLd0VnRTI0V1RaK1RkS29Ea0wrSXNvcUl1eUtpeDJmUU1S?=
 =?utf-8?B?SWwrdDZTQnNudkJQZlZYeWtGM2xNemFuQTJZMHZTYVpweHhWZ0ZLSEdWaSsw?=
 =?utf-8?B?U3M4NmllcjZLUlhvM1J0ZDdKQi9Lc3VzTUJDakFFVnVtMTJ0c01ZcEFKTFJL?=
 =?utf-8?B?WGFOQ3ZicmJSYlgxeXo4cmFwaXVrbThsL2pkSHBUYXFXTk9IaXRGcEVkYTVh?=
 =?utf-8?B?UDdaM0dMZ3FBUnA0eUJ6QWRJaXAyeVZpQnlKZUFoSkZqODZNUXpvU002V042?=
 =?utf-8?B?ZTRkcGlaK1ZaTml4UWIrYkJ3WVE2alhPcjJlZVF4ZC9ZVmtuV0NDMFRJN0p5?=
 =?utf-8?B?ZEZmYnA0YUQ5TEpyUVZYT3JpNUNVbnpPdzUvZGdFZXBwb28rNWpZK0lLMlBs?=
 =?utf-8?B?Yy8wUGpEN3lXZ3VsR2FTWGVQZzVLcENjVVkwc2lWbXJqNmp5T0k4b3ZXcHFD?=
 =?utf-8?B?VWo3WlRMZmdlMzhuWVVnejRTaGdjRWxCRm5tQStYK1ZhMnZacmVXaW9pZGRj?=
 =?utf-8?B?bmNUc25GQWdLbjFiYStEZHJWdjh5Y3NjNG1zazlTWVVpMHhVZXZUTkZvVmpL?=
 =?utf-8?B?dll1bU0rNnBrbXlTU3FlNVJ1bFg0VjRMdktHaDZRYmlQV21maHRvc3dCcVJ3?=
 =?utf-8?B?VHFuRzRramgyOWp3SW4zZ2NlMlBsM2J6Y0VNa00valRNVk9ueHlMaDgyQlZR?=
 =?utf-8?B?R2hkWnZ2YUxtVXFoRnhmK0c0MFo1bGpZbWxpUTN2UU41cnptUE5UM2RWZXlQ?=
 =?utf-8?B?QkZUUXVxa0tUYlY5QTVpbk9hOFZFZS91V3FSM0lnQjlvQkZHU3RGZVMwRXFJ?=
 =?utf-8?B?ekx4YW5WM0hvU0VVQjRkemNRRlgyTFllNWcxS1Zhd0lTaTJLbDNmN2d5RjJP?=
 =?utf-8?B?WnA1UHJiT2ZHa0FSNTNCRzdxNDRYeHJGMGd1ZitvNWwwd3BhZkdOM21yZldK?=
 =?utf-8?B?SEw2U0NGQ0prVStseFYwdUxWS3U3OXFSWHZmaGNDYTRQRTRaVnZpRTJ2ZHhk?=
 =?utf-8?Q?0tKiCNZGdBVhr/DboyHcDOJR1f/vIvluVW0RMPBjr0ee6?=
X-MS-Exchange-AntiSpam-MessageData-1: RzhMalQn0Gb8uw==
X-Exchange-RoutingPolicyChecked: b763xDjo0hFRKwtwXymTs+uoYwzeWJ7MMdrt+SjK3oBT/lVI6fnV0jrKU0aFjAt50hvT6A04ZbXtN3vesZslUS2PLlhQrSKzkqLWV5rcSFXafmgNDxvtEz1JcfRlzj+x/nFOOAvY0KXpoRf9toPavgQSoTBiZG5COnWOO/TZL3vDmpes0QshZsIEzXGY3qsu5VTq+f8dwUeDN2MlC8miM6DCk8e/hdytXSdA8VLY6NUrgAMmfLVzp5umGE4V5ICGpGFcbMjiZSmrY2crFL95EAGPxzLRRxuacakYS6VxiEPvrKhGvYn9DUFOLQO3w6v086Ng3nrq3BZzOgN5eBInmg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f8db4825-a0c6-45cd-769d-08df675b9721
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6440.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 16:31:58.6493 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o0OekGULoVf5RG9+d0a2h3qA45eEJmPaMINaTloMUnsJzlWA4bgmBL60xtRNhN1JSG6kceHSXPuI4MIRskY3vH0wy2T0TRqzwZHvsGAensDPeRFisnqE9Ti8hLS3RiZT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFF3DEC9799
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/2026 9:07 PM, Arun R Murthy wrote:
> The Data M/N of the DP symbol based timing generator accounts for the
> spread of the PLL, so it must match if the PLL actually used has SSC
> enabled. That isn't the case for the TBT PLL, which is used without SSC
> when a Type-C port is in the TBT alt mode, and it is known only once the
> active PLL is selected, which for a Type-C port happens when enabling it.
> With a mismatch the symbol timing generator drifts relative to the pixel
> clock.
>
> Select the Data M/N computed for the SSC disabled or enabled case
> whenever the active port DPLL is selected.
>
> v8: Split the DPLL hook and the fastset handling to separate patches
>      (Chaitanya)
>
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_dp.c       | 27 +++++++++++++++++++++++++++
>   drivers/gpu/drm/i915/display/intel_dp.h       |  1 +
>   drivers/gpu/drm/i915/display/intel_dpll_mgr.c |  4 ++++
>   3 files changed, 32 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index 46af43514b1b31576ae35806a713fa28e425ccfe..fa80bb147e5a1457ad5b2ae80e177bab3ec76e02 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -4074,6 +4074,33 @@ static int intel_dp_cmp_u128(const u64 a[2], const u64 b[2])
>   	return 0;
>   }
>   
> +/* Set the active Data M/N from the SSC disabled (0) / enabled (1) variant */
> +static void intel_dp_symbol_tg_set_mn(struct intel_dp_symbol_tg *tg, bool ssc_enabled)
> +{
> +	const struct intel_dp_symbol_tg_mn *mn = &tg->mn[ssc_enabled];
> +
> +	tg->data_m[0] = mn->data_m[0];
> +	tg->data_m[1] = mn->data_m[1];
> +	tg->data_n[0] = mn->data_n[0];
> +	tg->data_n[1] = mn->data_n[1];
> +}
> +
> +/*
> + * Select the Data M/N matching the SSC state of the active PLL, from the
> + * variants computed by intel_dp_compute_symbol_tg().
> + */
> +void intel_dp_symbol_tg_select_mn(struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state);
> +	struct intel_dp_symbol_tg *tg = &crtc_state->dp_symbol_tg;
> +
> +	if (!tg->enable)
> +		return;
> +
> +	intel_dp_symbol_tg_set_mn(tg, intel_dpll_hw_state_ssc_enabled(display,
> +								      &crtc_state->dpll_hw_state));
> +}
> +
>   /* Compute the DP link layer (LL) symbol based timing generator parameters */
>   int intel_dp_compute_symbol_tg(struct intel_dp *intel_dp,
>   			       struct intel_crtc_state *crtc_state,
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
> index 27e9bd7c40da12b811ec7a1902efb13f34969e25..0f92cf6ad0acd3307b9af662ac43043c63ec6fee 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.h
> +++ b/drivers/gpu/drm/i915/display/intel_dp.h
> @@ -232,6 +232,7 @@ int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst
>   				  int dsc_slice_count,
>   				  enum intel_output_format output_format,
>   				  int link_bpp_x16, unsigned long bw_overhead_flags);
> +void intel_dp_symbol_tg_select_mn(struct intel_crtc_state *crtc_state);
>   int intel_dp_compute_symbol_tg(struct intel_dp *intel_dp,
>   			       struct intel_crtc_state *crtc_state,
>   			       const struct drm_connector_state *conn_state);
> diff --git a/drivers/gpu/drm/i915/display/intel_dpll_mgr.c b/drivers/gpu/drm/i915/display/intel_dpll_mgr.c
> index 2601c3b903984995d28ba37d84457ced49eba938..eca0189843e1449141f242afefaa38cf9b0940ac 100644
> --- a/drivers/gpu/drm/i915/display/intel_dpll_mgr.c
> +++ b/drivers/gpu/drm/i915/display/intel_dpll_mgr.c
> @@ -35,6 +35,7 @@
>   #include "intel_display_utils.h"
>   #include "intel_dkl_phy.h"
>   #include "intel_dkl_phy_regs.h"
> +#include "intel_dp.h"
>   #include "intel_dpio_phy.h"
>   #include "intel_dpll.h"
>   #include "intel_dpll_mgr.h"
> @@ -3314,6 +3315,9 @@ void icl_set_active_port_dpll(struct intel_crtc_state *crtc_state,
>   
>   	crtc_state->intel_dpll = port_dpll->pll;
>   	crtc_state->dpll_hw_state = port_dpll->hw_state;
> +
> +	/* The DP symbol TG Data M/N depends on if the active PLL uses SSC */
> +	intel_dp_symbol_tg_select_mn(crtc_state);
>   }
>   
>   static void icl_update_active_dpll(struct intel_atomic_state *state,
>
Changes look good to me:
Reviewed-by: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>

