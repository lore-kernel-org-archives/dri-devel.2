Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297BB606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 18:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QrqP3+D6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C25810E533;
	Thu, 31 Dec 2026 18:17:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2ACF210E533;
 Thu, 31 Dec 2026 18:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798741062; x=1830277062;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=tg+NStBPFHKUvpm23cCJGAgt9M/De6mZJV3WIXX3b+o=;
 b=QrqP3+D6tmSTqNUIDuM7aDcaTu+6OwSkakjYft5DNuZQEo7h4YXfT5Lt
 u+JFHsqPP1WyxbbrkKXvlmBXNEQUeWf0w/xxEHPGv38cgndodF56LeDXp
 hV441d/7Gzie6iN5WoVaFnDNeDKPL7KpM6FbiJnPqUqzd0l1JU3+4AiyN
 RQCvWxYjztuIzv2qkkc8tqouPLlCv5iAcGq4e+F1GOCKmia4M6hWbmrIZ
 HyzKhJRrMV0H66gva67yQU/mlFZalBADm9jIyA8Z1RLA5U4OdE13kyIf9
 immegSv//ol+tRHcO3q/RtP4Eoi8nS7m5JGt2DTFD79nIVcr1Djxxlgyx A==;
X-CSE-ConnectionGUID: h6Y+T3/xQHCInXePeQTQLg==
X-CSE-MsgGUID: Ji6gekjwRtylsXw+ZoTNZg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="417865"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="417865"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 10:17:41 -0800
X-CSE-ConnectionGUID: z8xQLpB+TlyMI6aOKGEEZA==
X-CSE-MsgGUID: uiJnEl2BQ06zsLnvcvQe/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; d="scan'208";a="22692741"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 10:17:41 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 10:17:40 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 10:17:40 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.28) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 10:17:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XYU3WTi1UvK47oY7fnl6YF/iDGTH9qfRiFBZJscy8UdpJwVZVoaN0yEUMFUed8Rhk0S4jdSB4YK2ZZqARN4oGeqHxVmpsZj/yDyDI2X4wmM7OL8VL0BsvH4cltUvcHh4OmDYcfoA6yaUSnMBqgxKK163HBAQ8upDRi0PQmlzXngcNoUQBgBDFTJ69L1/h6gehFgLh491ZWaOGP6iQALA+eye7Yp8FClcaVBarsNGAztnPKCIXlOkL7kavtTbMQJ0czludrFdoil6zPYc1nbzfv2bLHpM0c/3qadnoCGmKCTLXNVTqWR4xWTI/oy2Ea4/8KdmsY8kG3fJa2n+zqwxug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=beUNy/FQKlNRYNX64UTHAMXdxHBr3NQCZmf6BqApyZs=;
 b=ME4v9K9S/nvi3HAbkWjbSgli7eISE8vTDpVp2CYe+17YJ4EiVwR5S/SJwHAYWBYG4IhPI4i/guqrOEEu2F4m2UHE749mMaz5xJ4GgnIS66dFlyJZPuf3asEdI4XC8uouYxhSctMgx2xwf0PTLJfLvpnUCNQi7cCkX6ZBuQci4NbCRnh9yviD5qGU0SP+pHWtYmXhBd2c7u2nSBkTgw8qmoJaDivK/EgUya7V6skNPE9TSV9rNJWpMu3uIh/Wvzf8vU174NgWcXPY0kTG/fc+xWm1WzgiYeYWGaFnZ4HxeyX2pXR+UuI0BLgra099B4bdsWpyDCA3Kw/XK1/GEGqZdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6440.namprd11.prod.outlook.com (2603:10b6:930:33::9)
 by PH7PR11MB7988.namprd11.prod.outlook.com (2603:10b6:510:243::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.10; Thu, 31 Dec
 2026 18:17:36 +0000
Received: from CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757]) by CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757%6]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 18:17:35 +0000
Message-ID: <0acc8413-f094-490a-87e4-e7a45cac4100@intel.com>
Date: Thu, 31 Dec 2026 23:47:21 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 17/19] drm/i915/dp: Don't limit the Link M/N ratio
 with the symbol TG
To: Arun R Murthy <arun.r.murthy@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@linux.intel.com>,
 <chaitanya.kumar.borah@intel.com>, <uma.shankar@intel.com>,
 <suraj.kandpal@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v11-17-e306d093b529@intel.com>
Content-Language: en-US
From: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-17-e306d093b529@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0001.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:176::10) To CY5PR11MB6440.namprd11.prod.outlook.com
 (2603:10b6:930:33::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6440:EE_|PH7PR11MB7988:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e76e736-8ea8-49e7-11b8-08df676a5845
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|261026121527099003|261102123227099003|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: l9of8aWpFGJZDnqqKjw1PshXF8wc9gN4r3ovKDloRTH3UivHZ8M8aKqkgl/gpR8gveMA22qpQNKITdhQY6YG9aypgDYZ8187jcNOyYtl//aIHuO/prEdG8k11WDQXCySzpKgespLN4mQgSTxAqq+6S5oXzMdnBw67F0sGODEpPTjR5yM6ftOc6I68c4IxSzAFbjIBr1ibubT8uyjWSR58kh5tbQCZuM/3Jl2JG6nyCqEDKH/6pAnCIRgiaRagJBo/6CEHFtwRwhkzkgHi0k/cwKiega9fPp+aMzVxoMb2Loc14Dmhf6JRQi+0j4gTSxNTKDr6x8wPUIyaObWcc6V8kBmZoT+qA3MLhkZ/KEX6A/HC0vps33Y/vuly43j1lqt24vbFUUvGT9+LhFvmdLeXVB9FG/JMvwwqIckIx+r1ww/A9jUtKnXFNjMTIJSOFpkatFfx0U6ZhfkzO3Dp28Dx06rbtzGuW8w2uJoJjq+PdZxH7OU2dKTmkynSGJIbcBVyqhrISCvaUgvg1ckftlYmqgFC3xb9z+IBHtdGjOAv4GTsv8Z1i7Haj/rdiidwrL+yqa9S6Zx4ppYkInTrVMYhrAjUcVMpLVi8X4AJKupTmf6WunpUoNJUktXHzC98ZjwsidQKaeMt5Wd8wusa7aWsIM9UTR0PZObYxPPg+nO5ms=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6440.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261026121527099003)(261102123227099003)(4143699003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RWt3ZGR3SmlhQVU2eDBxRDVQcVhxL3hwTTBYOXZvczdac1RFU21manNlYjBo?=
 =?utf-8?B?ekNNZlJOd3BxMWtORGMrNWltcC82NnJkUFZYRGR1WjhnZzhtamhqTTJSR0Z3?=
 =?utf-8?B?aExJMjExd2Z2REh0MG45MDl0MVA2Y1YxbHRNb1hDOWlwa2VESlpBVUR0Tkw2?=
 =?utf-8?B?SUVhUmlzaHQrSHpwQkNiaG5xbUJPRHJIQXZMUFVqS2JYdWVjV1Jia21zUXF0?=
 =?utf-8?B?R0VVMDh0cTlVVStLUDJHR3VFMHBiTnlWbXlBR1FCdTFpUlVFN2wrV1gxLzNK?=
 =?utf-8?B?eThRNmNqNHA4OHdEdExtM3BmbDlDak9od1dtK015NUphNllxTVEzT3FkaVdK?=
 =?utf-8?B?cWdBUzFuUHZkZVJFcVR0VmRGSDUwWTlWc0dkMkx4T0xjRTdhdnAydkdYREtj?=
 =?utf-8?B?Kzh1Nk55MUJncW9uSTFuelgrYzh1eE9HUUh1NkFXZWgxVlIrbVZ0R3dJUy9j?=
 =?utf-8?B?ODZ4WDIydnRQZWZRVFV1Lzh6dHpzT1c3T1BESmRjUHNhUGwyRkNwc01lYzhI?=
 =?utf-8?B?aVBqU2JaT3lqU2tYdmhUa1lzbkJhMnh1ZlBqRjVTQkNWUDI4UkI0MXNzNjlR?=
 =?utf-8?B?RTJCRyt6MjgwcXRvTUZhT2VpZlRlYi9FK3VJMkUwekpnaGxyVko4dnRNb1Fv?=
 =?utf-8?B?eFE3MndRWG5JcTRSek0rQXBzUkhHSzNRbzM2YzhUZUdiY2Voc01sTStNZkYz?=
 =?utf-8?B?OUthVXhlckhXMFQ1cXNQWGJqWXFweVJpRWJTMWt4Um9zbTYxb2FYRkYrWmRB?=
 =?utf-8?B?aHF5cHNxQ1grVE5vTmxrVjNHRTdHaE9tRzBZMFhnZDM0T1B4ZlJQc0R5RlF5?=
 =?utf-8?B?LzVCSlhlNFQ1d3Bxc1dIVFM2TE1uck5zU0NjYTNjNitZdlJ4dk5Hc0V0SXhu?=
 =?utf-8?B?SC9rSTJIOGtObUVxelZWVW9uQlMxVmZEUnMybE5kZ1JnNVJOcksvQnppQ1g3?=
 =?utf-8?B?S3RaYVVISkdnakRXZUZPcUpYVFU2cUZxREhYOTc2dXNXNTV1a0diRVZsMUNW?=
 =?utf-8?B?TmJQbEwwb0paeXBkOWIwK2xLV2RLQnF3YmUyT2ZuN0gvSUk2elVJMUQ0WW4x?=
 =?utf-8?B?YTY5QjRiczNKOVVGdytrWG1EUm0vOEhaSzFIajgwYkptQzBzOTBnREZqZHo4?=
 =?utf-8?B?RkRzYnpqR0tQR3d1VEFxcDZmWTdxQXkzUG1EUTd6ZzFGRE9RM1IyQi8yTEcx?=
 =?utf-8?B?akxrQjRWODhMUWZ5NXJGSHQyQVVIaWhtVk93eDdxTm05NllIZzE4bjU0dG0w?=
 =?utf-8?B?c3FEdVRBemtsZUltSlV5ZnRNN1NGYkRaT2EwUmx3VE04Wmdpa29hcFlnRjdq?=
 =?utf-8?B?RjJxanJjMHJVM1NMa1FyWFJKWDE3N0phWXlpWTIxSGhvRERrdmd0eVcrNXZV?=
 =?utf-8?B?NEI5RzRuZ2ZBZjBsNFUyZlZwWjB3b29zQXp4MXh6VXhUSU5LajdMdEVtM0NZ?=
 =?utf-8?B?VzFjcW5kUzFCZ0tXUms4dms4ZUR3Y0FFUzVBUzZkVmhhblVLcjFnTDd2cEk3?=
 =?utf-8?B?NktkNWQydTRqYzhHM2lJT3Jwb05sdm8vNGtTS0IzdGxyb25uNHJkclNjMWRs?=
 =?utf-8?B?VUVKWUpxTjZiVVhHY3JqVUJLNzBjVTBCWDI3Y1liTFU0d3h0ck9FZ0ZYNStC?=
 =?utf-8?B?aTFST2FCMWVhajBVUXQzaEVjMHlLV2dNNVVPYnVQVmVZNHVvbk10ajhGNDE3?=
 =?utf-8?B?dXdzTktCRHYrVkpZcit3dU9CNXBnK3l0TG90aWcvemJtT3BJMjg4ekpqVW1o?=
 =?utf-8?B?cEdONUs4RFpxY0F4V3J6d01PRjg4VXJza3R4MENQSjAwK0E3cExkUGVab1Br?=
 =?utf-8?B?T2xHdWZWSHVSajBTNkNhZ1l1cFRRT2xvbWdRNlYxZGQvVXQ1UmFtMGN3R2lV?=
 =?utf-8?B?UFJ5LzI2VW54ZG01YnB2aWorazY4VXpoU2pYRjV5VDdhWldPeThxWjJPVjBW?=
 =?utf-8?B?RWtWQUh3ZGpndE55VDJvUTVQZmpjNWRWTVYvMTQxM2IyeEVrR3k4YWExY2Vm?=
 =?utf-8?B?RzV2SkxVSzRyTXhjWUgweVFieVBPcjduOHEzT2pJQ3o0SVFycUdBYWN2VGY1?=
 =?utf-8?B?Ym9EU1dUcFBLRDBza1RVSENUZ3VpZTU1aVRudktycDhJdi91VG1uSm8zY0Ev?=
 =?utf-8?B?SVQrU0JwUXZZbUZvazdyMWVBT2ZaYSsrWGFSYVowZDFsTDlOb0VxTUFjeTMz?=
 =?utf-8?B?QzQ0ZXpka1ZLaDdqOGF2ZEJFRXB2bkU1VjZLaFR1bFZDYkpGamJjQ0FBZTZn?=
 =?utf-8?B?OHFKejE3VGkyOUpMRi9xTE9OLzc3KzNNSWJHd2dQVXhjcDJWbmhoN3hib0RV?=
 =?utf-8?B?Uzl2cy94OTRiZ2JHc29kMWp5NzZrblc4WW9ocGRncFZQdytwNW01SUhhQ3hB?=
 =?utf-8?Q?kV5w0NLx/wjZH+rO7VYV+YxdKb5RVaO9Jpp6HTEDl3EmW?=
X-MS-Exchange-AntiSpam-MessageData-1: zrP6dJtkhFlDlw==
X-Exchange-RoutingPolicyChecked: KrE/HMCaS68meAGIDFrNnluvHoQoeVHUZVF6FC+Cl2/8a3ULpLvYEIIWEzI+q9P7/yC3Ld/saWdFvEznxEcgPyyEZOJyciwHZeRH5GeGiRRXdh3Udzyxm7YMyIRWMfrlOQSWBr6Y5UgJGG5PT0Zvf5YbrtUFUtswLVNR9s1PJQPoGtNgqpq5hcAN4FCcYXvJ/Oi+5nonleiN6Wy4IZchlrcpD3Y0rUJ+Sm94XnIo88BFZODWYNGwaT6DMAADrcF5G3FnZ0JlKDwrhasY+FTUSd39TYNjxTNSesiKbtOwcjAJUX6Z+h+lYUupAuYcaW9vwkaX71GLAf++YTc+srvArA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e76e736-8ea8-49e7-11b8-08df676a5845
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6440.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 18:17:35.8474 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WifncbfITftLsy6m+fvdnj9HDib3Rej9p2rz2V2dMPDZYoHOSTN6RP6rVUymg474GQSsQ8+ctZwc9Mguut6Fxfi64e3xHPe0HOveCPuZtE4GopQkZa6KjuDy8Ea6k4zo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7988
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/2026 9:07 PM, Arun R Murthy wrote:
> The limit on the Link M/N ratio only applies to the pixel based timing
> generator, there is no such restriction when the symbol based timing
> generator is used. Pass the connector and the link rate to the Link M/N
> ratio limit helpers, to be able to tell if the symbol timing generator
> is used.
>
> v8: Pass the connector to the helpers instead of the display
> v9: Derive is_mst from the MST connector if there is no crtc state, and
>      drop the duplicate symbol TG check from the MST mode validation
>      Log the pixel TG max Link M/N ratio when no link config fits, instead
>      of depending on the not yet computed port clock (Sashiko)
>
> Bspec: 68922
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_dp.c     | 45 ++++++++++++++++++++---------
>   drivers/gpu/drm/i915/display/intel_dp.h     |  5 ++--
>   drivers/gpu/drm/i915/display/intel_dp_mst.c |  4 +--
>   3 files changed, 37 insertions(+), 17 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index c14ad04f07bd94cc866fc667a198181eb1cbf8f9..cb91337d0bcecb7ebaf9f1af8b81fdbaa9e5e847 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -1314,8 +1314,8 @@ bool intel_dp_use_symbol_tg(const struct intel_connector *connector,
>   	return false;
>   }
>   
> -static int
> -intel_dp_get_max_m_n_ratio(struct intel_display *display)
> +/* The max Link M/N ratio with the pixel based timing generator */
> +static int intel_dp_pixel_tg_max_m_n_ratio(struct intel_display *display)
>   {
>   	if (DISPLAY_VER(display) >= 35)
>   		return 22;
> @@ -1326,6 +1326,18 @@ intel_dp_get_max_m_n_ratio(struct intel_display *display)
>   	return 10;
>   }
>   
> +static int
> +intel_dp_get_max_m_n_ratio(const struct intel_connector *connector, bool is_mst, int link_rate)
> +{
> +	struct intel_display *display = to_intel_display(connector);
> +
> +	/* No Link M/N ratio limit with the symbol based timing generator */
> +	if (intel_dp_use_symbol_tg(connector, is_mst, drm_dp_is_uhbr_rate(link_rate)))
> +		return INT_MAX;
> +
> +	return intel_dp_pixel_tg_max_m_n_ratio(display);
> +}
> +
>   static int intel_dp_link_m_n_ratio(u32 link_m, u32 link_n)
>   {
>   	if (!link_n)
> @@ -1342,11 +1354,14 @@ intel_dp_can_bypass_m_n_limit(struct intel_display *display, int link_rate,
>   		intel_display_can_bypass_m_n_limit(display, m_n_ratio, cpu_transcoder);
>   }
>   
> -bool intel_dp_can_support_m_n(struct intel_display *display,
> +bool intel_dp_can_support_m_n(const struct intel_connector *connector,
>   			      const struct intel_crtc_state *crtc_state,
>   			      int pixel_clock, int link_rate)
>   {
> -	int max_m_n_ratio = intel_dp_get_max_m_n_ratio(display);
> +	struct intel_display *display = to_intel_display(connector);
> +	bool is_mst = crtc_state ? intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST) :
> +				   !!connector->mst.dp;
> +	int max_m_n_ratio = intel_dp_get_max_m_n_ratio(connector, is_mst, link_rate);
>   	enum transcoder cpu_transcoder = TRANSCODER_A;
>   	u32 link_m, link_n;
>   	int m_n_ratio;
> @@ -1365,11 +1380,15 @@ bool intel_dp_can_support_m_n(struct intel_display *display,
>   	return intel_dp_can_bypass_m_n_limit(display, link_rate, m_n_ratio, cpu_transcoder);
>   }
>   
> -void intel_dp_check_m_n_ratio(const struct intel_crtc_state *crtc_state,
> +void intel_dp_check_m_n_ratio(const struct intel_connector *connector,
> +			      const struct intel_crtc_state *crtc_state,
>   			      struct intel_link_m_n *m_n)
>   {
>   	struct intel_display *display = to_intel_display(crtc_state);
> -	int max_m_n_ratio = intel_dp_get_max_m_n_ratio(display);
> +	int max_m_n_ratio =
> +		intel_dp_get_max_m_n_ratio(connector,
> +					   intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST),
> +					   crtc_state->port_clock);
>   	int m_n_ratio;
>   
>   	m_n->bypass_m_n_ratio_limit = false;
> @@ -1436,9 +1455,9 @@ bool intel_dp_dotclk_valid(struct intel_display *display,
>   	return target_clock <= effective_dotclk_limit;
>   }
>   
> -static bool intel_dp_mode_valid_m_n(struct intel_dp *intel_dp, int pixel_clock)
> +static bool intel_dp_mode_valid_m_n(struct intel_connector *connector, int pixel_clock)
>   {
> -	struct intel_display *display = to_intel_display(intel_dp);
> +	struct intel_dp *intel_dp = intel_attached_dp(connector);
>   	int m_n_pixel_clock = intel_dp_mso_pixel_clock(intel_dp, pixel_clock);
>   	struct intel_dp_link_caps_order order = {
>   		.key = INTEL_DP_LINK_CAPS_ORDER_KEY_RATE_LANE,
> @@ -1451,7 +1470,7 @@ static bool intel_dp_mode_valid_m_n(struct intel_dp *intel_dp, int pixel_clock)
>   	intel_dp_link_caps_iter_start(&iter, intel_dp->link.caps, order,
>   				      INTEL_DP_LINK_CAPS_FILTER_ALL);
>   	for_each_dp_link_config(&iter, &link_config) {
> -		if (intel_dp_can_support_m_n(display, NULL, m_n_pixel_clock,
> +		if (intel_dp_can_support_m_n(connector, NULL, m_n_pixel_clock,
>   					     link_config.rate)) {
>   			found = true;
>   
> @@ -1658,7 +1677,7 @@ intel_dp_mode_valid(struct drm_connector *_connector,
>   			return status;
>   	}
>   
> -	if (!intel_dp_mode_valid_m_n(intel_dp, target_clock))
> +	if (!intel_dp_mode_valid_m_n(connector, target_clock))
>   		return MODE_CLOCK_HIGH;
>   
>   	/*
> @@ -2939,7 +2958,7 @@ intel_dp_compute_m_n_ratio_limits(struct intel_dp *intel_dp,
>   
>   	intel_dp_link_caps_iter_start(&iter, link_caps, order, limits->link_config_filter);
>   	for_each_dp_link_config(&iter, &link_config) {
> -		if (!intel_dp_can_support_m_n(display, crtc_state, pixel_clock,
> +		if (!intel_dp_can_support_m_n(connector, crtc_state, pixel_clock,
>   					      link_config.rate))
>   			continue;
>   
> @@ -2952,7 +2971,7 @@ intel_dp_compute_m_n_ratio_limits(struct intel_dp *intel_dp,
>   		drm_dbg_kms(display->drm,
>   			    "[CONNECTOR:%d:%s] No link config with a Link M/N ratio <= %d\n",
>   			    connector->base.base.id, connector->base.name,
> -			    intel_dp_get_max_m_n_ratio(display));
> +			    intel_dp_pixel_tg_max_m_n_ratio(display));
>   
>   		return false;
>   	}
> @@ -4316,7 +4335,7 @@ intel_dp_compute_config(struct intel_atomic_state *state,
>   				       intel_dp_bw_fec_overhead(pipe_config->fec_enable),
>   				       &pipe_config->dp_m_n);
>   
> -		intel_dp_check_m_n_ratio(pipe_config, &pipe_config->dp_m_n);
> +		intel_dp_check_m_n_ratio(connector, pipe_config, &pipe_config->dp_m_n);
>   	}
>   
>   	ret = intel_dp_compute_symbol_tg(intel_dp, pipe_config, conn_state);
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
> index 396a498e76f2efa3e930b13a3c9454fa43e77372..f62068823accfb942c344d5de9532bcc3b9eab41 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.h
> +++ b/drivers/gpu/drm/i915/display/intel_dp.h
> @@ -262,14 +262,15 @@ bool intel_dp_joiner_candidate_valid(struct intel_connector *connector,
>   
>   u8 intel_dp_as_sdp_transmission_time(void);
>   
> -bool intel_dp_can_support_m_n(struct intel_display *display,
> +bool intel_dp_can_support_m_n(const struct intel_connector *connector,
>   			      const struct intel_crtc_state *crtc_state,
>   			      int pixel_clock, int link_rate);
>   
>   int intel_dp_link_init(struct intel_dp *intel_dp);
>   void intel_dp_link_cleanup(struct intel_dp *intel_dp);
>   
> -void intel_dp_check_m_n_ratio(const struct intel_crtc_state *crtc_state,
> +void intel_dp_check_m_n_ratio(const struct intel_connector *connector,
> +			      const struct intel_crtc_state *crtc_state,
>   			      struct intel_link_m_n *m_n);
>   
>   #endif /* __INTEL_DP_H__ */
> diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/drm/i915/display/intel_dp_mst.c
> index 6ee1e37e4529a9883b9915dbf1317427d9a950d1..8dd60ff36869a1beb235df6d99f384514404295c 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c
> @@ -503,7 +503,7 @@ int intel_dp_mtp_tu_compute_config(struct intel_atomic_state *state,
>   		return slots;
>   	}
>   
> -	intel_dp_check_m_n_ratio(crtc_state, &crtc_state->dp_m_n);
> +	intel_dp_check_m_n_ratio(connector, crtc_state, &crtc_state->dp_m_n);
>   
>   	if (!dsc)
>   		crtc_state->pipe_bpp = fxp_q4_to_int(bpp_x16);
> @@ -1648,7 +1648,7 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
>   	max_rate = intel_dp_max_link_data_rate(intel_dp,
>   					       max_link_clock, max_lanes);
>   
> -	if (!intel_dp_can_support_m_n(display, NULL, mode->clock, max_link_clock)) {
> +	if (!intel_dp_can_support_m_n(connector, NULL, mode->clock, max_link_clock)) {
>   		*status = MODE_CLOCK_HIGH;
>   		return 0;
>   	}
>
Changes look good to me:
Reviewed-by: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>

