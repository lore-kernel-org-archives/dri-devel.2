Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215E3606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 15:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QhMKTVVI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3ACA610E049;
	Thu, 31 Dec 2026 15:10:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F12F10E049;
 Thu, 31 Dec 2026 15:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798729814; x=1830265814;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=bxmeUP62znQ3fjp6pXc+/8U8828O0ib71656qN5y7bs=;
 b=QhMKTVVILlKn5aM6N9k+sM2LrcGrfTeX9U464t/sGVwbBUcPaaD/XB5p
 TPea/3mp5yNcTKR/1LNcZOCbly0OFs5U+JUdSg/W+P8j2QD47gzUXujJH
 q1qRcNG383xkRBXswwiRBute4XUsF0DMZ4dnblzTZd6Y8+ewuLICV5TYz
 BGiNPxOwWin1vUlrZUwTXmkQQ9R3UrVQJ0fNQPR5CyEjG7WuDA+uSe2ut
 gAbwqVV8FZMGlyBEgezc+9anmn0tts5QyeuyYD/8iW2TTzRXqX+UO0gYk
 M6Gh8T9vvBS6jgTx/gwDncjQGPjlUL+fwkv8a1M8Fw8WzdLhVc0ztYNDY A==;
X-CSE-ConnectionGUID: /QzgW1sMTBSjdysKx23hOw==
X-CSE-MsgGUID: 3Z+VyvOOTXiO65KTUa5fgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7602110"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7602110"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 07:10:13 -0800
X-CSE-ConnectionGUID: EsQ9wAwuQS2Y4LGRhEm41w==
X-CSE-MsgGUID: Vi/I7eO4Qoe8EeaxSlRL4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; d="scan'208";a="20962227"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 07:10:12 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 07:10:12 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 07:10:12 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.52) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 07:10:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=icrMD2ENTNxCpw8/UszrRBpxaNMYxmFUZPbTgy8syEtNVcI7xQs78hGdmRU43BjyruT0JTgQpN0kUkJruTrghTWUl7rukcLs1yqQGu22JlmcYddNCQL7eOJGG8Vy9fvqavNbEDn5oj5nFt8A3ChcjAPo/ss5XNy1h2JKgznxlKhgbQHumEMbHwF+MjenuFzJpYH9g1NvE4BghYaTsPsd9h6ezDK/kGH/TjeSXxDCHyO4Gmri9pgPs7UhOEqOxzRU/HzVMDKmMyiZbA8U7xG+KtmZkKbEfQKWTDurpdTUAo6yx5XNuon5RAkfLyjrTxAG0shbtlD0u76hA6UHBqgSiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bxmeUP62znQ3fjp6pXc+/8U8828O0ib71656qN5y7bs=;
 b=GmyLOG4Shf/Pk0+xgXHwIosj6gG3lCiJ7r1csJSilI/wM4WEU1jmNzwYKQhI5hlSa4gXEFgM7Vn2yEn3E69XCDvHeESunnVBAzlBHWbxSD/iVA8T1+nxp1bDKehX/g3pr8/WxmBSQLmBd5JcuPuTHWolClIPXbdXt13Krg3WcPCV+qQAkdRHXOUYBsdMNyayeqt9tXlxvgHkT0dpV3o/nhukWxA4hruvezhJngJiAEANMdfSg6QnCEe4GfVkm8PqE3WJZweuwLEiwdN9IN2NpU8BdF0j7rvyJOeTzzgABxIHpwrkNOokh2wCvFj+akBqDWooSKPtAwdU71E7NWVZ7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6440.namprd11.prod.outlook.com (2603:10b6:930:33::9)
 by DS4PPFE99BD3AEE.namprd11.prod.outlook.com (2603:10b6:f:fc02::5d) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Thu, 31 Dec
 2026 15:10:03 +0000
Received: from CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757]) by CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757%6]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 15:10:03 +0000
Message-ID: <b39d581d-bb2e-4e0b-a49c-e0fe568dd3cb@intel.com>
Date: Thu, 31 Dec 2026 20:39:51 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 12/19] drm/i915/dpll: Add a hook to query if a DPLL
 state has SSC enabled
To: Arun R Murthy <arun.r.murthy@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@linux.intel.com>,
 <chaitanya.kumar.borah@intel.com>, <uma.shankar@intel.com>,
 <suraj.kandpal@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v11-12-e306d093b529@intel.com>
Content-Language: en-US
From: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-12-e306d093b529@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0079.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1ad::6) To CY5PR11MB6440.namprd11.prod.outlook.com
 (2603:10b6:930:33::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6440:EE_|DS4PPFE99BD3AEE:EE_
X-MS-Office365-Filtering-Correlation-Id: e97e45f5-489c-4926-9a41-08df67502539
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|261223233116899003|23010399003|1800799024|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|261022105027099003|6133799003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: CCDn77iZIWnD8s4T8YjI4mZ+ndctfjVBLu+iKvVFdQROlW5wYZN1GcsMKQzoa3YK4Tmk9AJ0vygksB3VkNduwh+e1PUABGKm/yHARGk9iPkbevPIhcoBViSCvmRAqXm2eX+dAcaMo+reeMh+FgaADx8DvcB6g4drx+rRXT1CrWT7GVaBiTqwv2MNzfB2dF0e0YkCuzpRRnIQxJ/oNXVu0Z0g1SziyFZtYKAF3DjgOAAcOQrj4odg69/9W7HuwS/CCZZnL0dlCRe6OENgKlubiP5aidKldcjJTtay2C1sU12XMmPsOH5UJuH6LSZAaRG5+CvI8NP2b3Gx4CLYvFKiWnQBRuh5H2oHLX0zCm1yOvjxHKYA6CRc1TPYm/EHAnjU9Hmvj+iE6UNAzKl05pgFuzvuSw6I1A3nJ6B9Cs3QWTvodj8NsrFMBaX2GyKeQSo2TX7IEHHbTMjI4KaN6M1id3sFK37TedhQkhbjE74PmxYKA1oQzoFdt3bXj+bgJgu/s/LLdPps1MV6Xuah0SV+LUqBPgy5/T76l5yglUw6l4A8P4xKGS2MRANz8nerGEg1U4FLU/AQaL+9E4BGOtyd32DBOZx0J8DAofzceUoaj9F1+dBhw5PH61atJQQJ0/OqyDDqHiMpuLrQN8I+f0eJAUfN+ouNs0kz8ArXAFgs0DQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6440.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(261223233116899003)(23010399003)(1800799024)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(261022105027099003)(6133799003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R1VSMjZpQ1ErZ2NYNW5ZUGMrRW1FNjg0MCtPRmpOYVZVQnIzcXVSK0RIdllU?=
 =?utf-8?B?N3A2Tk52MUw0YVI3QWttckcvci9rcXFJNjZud3hmL0NMbllja0FYajFTWDFj?=
 =?utf-8?B?aGN2WStsbzBPbHlGbDNWR2ZYenJZT09MOFBYL1FIem9aQTAvTS9nWlpGQVFY?=
 =?utf-8?B?d0dQT2syNGhxMUVUTmdNM2YvRnZFN2J5WHQrRkdZSStHMzFtYzVBeTlPalFD?=
 =?utf-8?B?QWVPOXBRVm5GalJjMW1keGpBMzZFL0tQdThzK3RPYnlES2psL3pNMGt4ZGxR?=
 =?utf-8?B?MEEyT2dzQm5HRm5kRHpoRmJMaEdHVDhkOUVRUDNjNEozSGY1REVyWURNR0xw?=
 =?utf-8?B?eElReFU1UGp5M3RKdlJPRlNJTFRXNmJwQkxYV05wckNHZ1dRK2NwTHFTY29O?=
 =?utf-8?B?cHJSZnRGOWpwY0RLQlVtem5DK1pYZktINkFSQkt0OEFCRU9lNVdZeDZwZFpM?=
 =?utf-8?B?aUdXVzVZaGw2V1pDdm5ZNmZkZFB3MW5iNFhtamYzM2pMcng2ZWlFRy9QVndo?=
 =?utf-8?B?UzZxK2JiOWdzengwYnNVQWhPQUg3NHczcEQrbTc0dm5ENnhrUituNWZYU1JS?=
 =?utf-8?B?dk5oZVZMZVBvMnNZcFROS09uUW0yWDRuZlVYQmpqRVpXd1VMeDlZc3dCWVBS?=
 =?utf-8?B?TmVreGZSdWoyNWxyc0pRazdMRXlZT091Q1grbjM4Wm1xNENmbXprNmtRTk5T?=
 =?utf-8?B?UHVSZEVadFZ1dUY3eUFKMnJKVThaTGlIMVVUNnp6TW5WVWw1RWlOcm8ySXZF?=
 =?utf-8?B?Y3gzbWlJSjZNeGo5dzBaTERiM3F6K1MzVmdkMm5YQWtUbW12NEpaQUt4Z2JE?=
 =?utf-8?B?QXlpMDBpcFl3Vkp5UHIxVDUyNWloL0prYVlzQzE1SS9MeGl6Q1NVRUZ6VTVj?=
 =?utf-8?B?MmZxQnhGNWs4UjhjSEhWbnJOZTBFeHplZlI5MERjRzBubWF2UHFSSGc2bUMv?=
 =?utf-8?B?Y1FuL2JMY29JN3NCdXdLLzB1YS9nc1ZFMWVEUnhtRzVISS9iaHB6elNMTEdp?=
 =?utf-8?B?MUJpQXp4WDdYcTR1VnBNdDVSajZ0bTBUVWJwSVkweHNRbnhCSmN2cFhaQmFO?=
 =?utf-8?B?a1FqSEpLdFJLQm9hMXd5amlzOFgvUmZWb0NqaGdhS1V6OFZ1YjdYRUNnOHFY?=
 =?utf-8?B?S2x6VTVjS1ZtWjR0ZVBIQmh0c1JVdjBmNXA5V0FhS1IvQkwxN0gzenU5OFRJ?=
 =?utf-8?B?N0M0aUpOeEVwV2Q4KzlpMGFvbTc5emdqNThyOW91Tm9GdWlIRGowcnp0bXFB?=
 =?utf-8?B?ejlDQTI3d0I1UWJQQnNzSE1ydzJ3N0t1MWZHOU5EdGNiM0ZMR3B3L3NZMkND?=
 =?utf-8?B?UFVUcGpxRkw2KzJxZG5Vb3hRTmZtZVhUc2RVOUwwWGRkcEozQ0JwZnRIandD?=
 =?utf-8?B?YWg4TDVOT0M2T1lpR1cwM1RSQTU0aUdhNnlqTjc4cyt0NCtTRE1DZEcwSDZy?=
 =?utf-8?B?dWFyVGJ4YmRVL244TlIyMGR6RHRLNkI5QWZQNkJvT2luSUQ0cFQ2RDJPREZx?=
 =?utf-8?B?eDlTY3R6Rjg1ZDhML091QjdIQU9LeUZBbllKRWFhNStMYXJkWmdyWU9ta3Iz?=
 =?utf-8?B?WUVMNEszQXlsZDZBN28yMmFwTTBsL01UdGppRXN5N2dKZFhoWTRGMENmWlFj?=
 =?utf-8?B?NG9PT1NsajJiYnZmeGRlejFBakttMHJiY3BCWERHS2Y0VXJ1cU9CZm5IYnBk?=
 =?utf-8?B?NEZlODEybU9Zc00rWmRkMXFZTWhRVVROaWJ2WWM3KzdCc2xGZTZuaTRnTlZm?=
 =?utf-8?B?ZTUzaEZIQk5CNHQ2bVZCOXhSZDZHaGVUQVkzUHRzQzdxOGNhWmFDKzdSVTNM?=
 =?utf-8?B?RytCQnc0OG9WdWpjOTRmV3h1WmM1NndrcW1SSlk2OS9WK2haTU8vdG5sRDNR?=
 =?utf-8?B?dnFFWkp5TkNYbkdXZ2ZwaFNQS21sd3gzM2dvSkxjNkFnUjY1aENPTTE5dTRU?=
 =?utf-8?B?WncwVmNwdXJZV2swcWJKZkI3bklOdDRGcXcyOWNxZDU0bThZWjU2cm5YQmRq?=
 =?utf-8?B?RzY5TFFSNDkrMFpTS1BCWk50c09VZ3kxQWF0OWtMY2wwbEgvOHBvUlhwSHp6?=
 =?utf-8?B?ejZybGlZdWNzRDdpd1FIR1BnMzE1aVNGVmRVL0ZXTmY2MExRK1lQTEM3citu?=
 =?utf-8?B?cnQvNk9vU1FvQ21NalRVbDViUWEwR05mdzJBaGNTaVRJdGhIeDlIeHdLSVQ5?=
 =?utf-8?B?WjZRWkZmQkE5UU5MUThxK3NsWUZTOEo1RnlITFJxUXZjSk1leFQrVkhvRHho?=
 =?utf-8?B?TzdGZCtlcm9iaFRHdkUrRmpRZWxKR1ViSE5Cc2p6ak1ONFNBaUhmQk4wb1Zu?=
 =?utf-8?B?dVpBS2hWVDB3L3dsWloxakQ2MWV4RkhDaWZFUyt3RjRkcE9lQ2VWVkFWQ3lv?=
 =?utf-8?Q?TddewOVhYHWxRrkh80ToChhv0eisaRXM4zLmY5PiVAXg2?=
X-MS-Exchange-AntiSpam-MessageData-1: +jyAeu9Y+Csvng==
X-Exchange-RoutingPolicyChecked: W7dOilc1jmWtUxRP2VLkeRn0C0YrQ7QxyTCv3Wt4q8d3tZSsDyMG3VJ1moxB83TJlvEqqtR6UxKO+Z9bTfW1rq50Kh9tiWS3aZGvmN2Hhrv/1ccrynGNAN/soyOH/vr5VY9IVU2YiSTVa0dfnp4CiqvaDbUB3OqEmgRTXkVuiHcvT4LEI+k9lCo187Z1SUVVgOYlW2YG0OV+f7eGM4TQQ7N6pTTL2RYYVXcGI2rhXf3RzJUax/Q7h40bJJYBohcs0uOqTjyhH+FfXz5PN3wLmBjzId3dtNObyzW+vnVSUip3LnMgTLzwpm1V+pdCrXKF+dELIMqnKAhmnNC2rQjNpw==
X-MS-Exchange-CrossTenant-Network-Message-Id: e97e45f5-489c-4926-9a41-08df67502539
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6440.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 15:10:03.0969 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OaKD86kwvrjad8h8ZGyJy8SeAMAm0y8h//9Jl2zdTQm94XUo8Qek8Kff5MryzdgdJ//lxN4QDTcx6IufYB0/ssKdnTxLmJpUoAuqDiqFWB1R0m8In4JqIhDeyIFbss5u
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFE99BD3AEE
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
> Add an is_ssc_enabled() DPLL manager hook and
> intel_dpll_hw_state_ssc_enabled() to query if a DPLL state has SSC
> enabled, implemented for the xe3plpd DPLLs. This is needed to select the
> Data M/N of the DP symbol based timing generator matching the PLL used.
>
> v8: Split from the Data M/N selection patch (Chaitanya)
> v9: Document that the SSC state query is valid only on platforms whose
>      DPLL manager tracks it, and warns otherwise (Sashiko)
>
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_dpll_mgr.c | 31 +++++++++++++++++++++++++++
>   drivers/gpu/drm/i915/display/intel_dpll_mgr.h |  2 ++
>   2 files changed, 33 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dpll_mgr.c b/drivers/gpu/drm/i915/display/intel_dpll_mgr.c
> index b28fa4785c60a7b0edc38a2fce54653ee92080bd..2601c3b903984995d28ba37d84457ced49eba938 100644
> --- a/drivers/gpu/drm/i915/display/intel_dpll_mgr.c
> +++ b/drivers/gpu/drm/i915/display/intel_dpll_mgr.c
> @@ -120,6 +120,7 @@ struct intel_dpll_mgr {
>   			      const struct intel_dpll_hw_state *dpll_hw_state);
>   	bool (*compare_hw_state)(const struct intel_dpll_hw_state *a,
>   				 const struct intel_dpll_hw_state *b);
> +	bool (*is_ssc_enabled)(const struct intel_dpll_hw_state *dpll_hw_state);
>   };
>   
>   static void
> @@ -4726,6 +4727,11 @@ static bool xe3plpd_compare_hw_state(const struct intel_dpll_hw_state *_a,
>   	return intel_lt_phy_pll_compare_hw_state(a, b);
>   }
>   
> +static bool xe3plpd_is_ssc_enabled(const struct intel_dpll_hw_state *dpll_hw_state)
> +{
> +	return dpll_hw_state->ltpll.ssc_enabled;
> +}
> +
>   static const struct intel_dpll_mgr xe3plpd_pll_mgr = {
>   	.dpll_info = xe3plpd_plls,
>   	.compute_dplls = xe3plpd_compute_dplls,
> @@ -4735,6 +4741,7 @@ static const struct intel_dpll_mgr xe3plpd_pll_mgr = {
>   	.update_ref_clks = icl_update_dpll_ref_clks,
>   	.dump_hw_state = xe3plpd_dump_hw_state,
>   	.compare_hw_state = xe3plpd_compare_hw_state,
> +	.is_ssc_enabled = xe3plpd_is_ssc_enabled,
>   };
>   
>   enum intel_dpll_id dg2_port_to_pll_id(enum port port)
> @@ -5107,6 +5114,30 @@ void intel_dpll_release(struct intel_atomic_state *state,
>   	dpll_mgr->put_dplls(state, crtc);
>   }
>   
> +/**
> + * intel_dpll_hw_state_ssc_enabled - check if a DPLL state has SSC enabled
> + * @display: intel_display device
> + * @dpll_hw_state: the DPLL state to check
> + *
> + * This must be called only on platforms whose DPLL manager tracks the SSC
> + * state, calling it on other platforms is a bug and triggers a warning.
> + *
> + * Returns:
> + * True if the DPLL state is for a DPLL with spread spectrum clocking enabled,
> + * false otherwise (also if the platform's DPLL manager doesn't track the SSC
> + * state, after warning about that).
> + */
> +bool intel_dpll_hw_state_ssc_enabled(struct intel_display *display,
> +				     const struct intel_dpll_hw_state *dpll_hw_state)
> +{
> +	const struct intel_dpll_mgr *dpll_mgr = display->dpll.mgr;
> +
> +	if (drm_WARN_ON_ONCE(display->drm, !dpll_mgr || !dpll_mgr->is_ssc_enabled))
> +		return false;
> +
> +	return dpll_mgr->is_ssc_enabled(dpll_hw_state);
> +}
> +
>   /**
>    * intel_dpll_update_active - update the active DPLL for a CRTC/encoder
>    * @state: atomic state
> diff --git a/drivers/gpu/drm/i915/display/intel_dpll_mgr.h b/drivers/gpu/drm/i915/display/intel_dpll_mgr.h
> index f4b84733a58c420491e29313cc1265a9ceaea2f8..6a1d7786f07ef41bdd9bd70f554632e6ceafb7ec 100644
> --- a/drivers/gpu/drm/i915/display/intel_dpll_mgr.h
> +++ b/drivers/gpu/drm/i915/display/intel_dpll_mgr.h
> @@ -463,6 +463,8 @@ void intel_dpll_update_ref_clks(struct intel_display *display);
>   void intel_dpll_readout_hw_state(struct intel_display *display);
>   void intel_dpll_sanitize_state(struct intel_display *display);
>   
> +bool intel_dpll_hw_state_ssc_enabled(struct intel_display *display,
> +				     const struct intel_dpll_hw_state *dpll_hw_state);
>   void intel_dpll_dump_hw_state(struct intel_display *display,
>   			      struct drm_printer *p,
>   			      const struct intel_dpll_hw_state *dpll_hw_state);
>
Changes look good to me:
Reviewed-by: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>

