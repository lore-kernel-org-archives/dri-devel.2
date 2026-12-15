Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910CB606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RdLI9OHh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF35310E1CC;
	Tue, 15 Dec 2026 19:54:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4730C10E1CC;
 Tue, 15 Dec 2026 19:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797364444; x=1828900444;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=7nkkoAnlz1Q1hRQspPQGZJJWkSYN/O6RKvLbuOQ4Vw4=;
 b=RdLI9OHhS2IxP92e4NFGZOnBIIhmQtU0BJGSqzleeD4ENFERVjnVPr9r
 9UYZNj5BET+7idumDhbFp++SM5O3LAuZdi9da3/ncwlgq8Lh+Lw8dAJnL
 ObkLyX+6LtWydKspMlbvU3mNzN0hV250VzwmI5rBVCtI/zLyTDtx7jbfe
 ql6v0bNgA/vreDzwkvCeMVsqtvwZTgyisAbPScI+/Fhx5iESaIVHRbKly
 PYpvBepodNibCnVTbs36RQbLJvWi3MnB6qYgykpUP7bIMkWCygdAYCztS
 KRDJWZm9PC2GDWIyLANHDFPxiP2ji5IaYY8dCGUD//12UZb8Zdy5jO+wG w==;
X-CSE-ConnectionGUID: 0tKR9P/3RCyuMf2cLezJmA==
X-CSE-MsgGUID: jWgiWszgRiOxwVdl1qVhmg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6459641"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6459641"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:54:04 -0800
X-CSE-ConnectionGUID: 0MO36I8wRamJjyRtUp1pWg==
X-CSE-MsgGUID: w0h76SOfQNGZIBsqVUry2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17019006"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:54:01 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 11:54:00 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 11:54:00 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.33) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 11:53:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yYltKnCrdl4Wjmx11/ReDv+3tv++LvgovdbGmRRLO8bYJPptrzdPG0yTjflbVTTlXjDEjcbZDEDFWlElEQ9zBPF8Y/wiK2/YfkE28OMycr1nGMKPLNKr/oO+cCA8ntU7N5+Tw+PjmFN5RG0b9R65A/xsWEdw1tNMzDzbGrZzdj5+tZkwEaICuO99CFMujVwYPuFD+zcIOkJI3jr2ylCX8L9ZF9W1d2p+sMclDRzwu/UwaQh0e/dMYL+n+Iq66JlZ7mdhsieinaR9HC8ymBx6HqU17gFQupbocsPEUnotHopIPfhYVTfZ8j3gwmgXg/SjKV/MCJ/GarrDcevcsy8ylg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7nkkoAnlz1Q1hRQspPQGZJJWkSYN/O6RKvLbuOQ4Vw4=;
 b=ubcRMYTljAiwxMzQvs1seDhPCtg+vGMR8tpDhSCcN12G/xG8L+qI1ZiFpTcry1QtZxAghfnJxgG21IcEFeF91k+RXiC0BrMXg+cxTdBqSmKcfUsuRR47eY7sn0Va/3Fjvb6hE8dHO6jMjl7I7Iq1oaLqiErHkjO1zg+P50a55o0tnbr9jgVe/gsll3E9mC6cE56CDDmH0ud+jZvSOuwXq1KEMJ1M8Ed2YI/QMoNunbE/cBAPxCMIZzxYUFUq1ip28wu56Xymuv1sV2sBO4QNW8Oei4D5bPNu73oCETiD80OcezvcmzbFtqpPNiNqKeGvusjuOBJuPBITdQMhQNLONQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7010.namprd11.prod.outlook.com (2603:10b6:930:56::19)
 by SAWPR11MB9784.namprd11.prod.outlook.com (2603:10b6:806:4c9::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 19:53:52 +0000
Received: from CY8PR11MB7010.namprd11.prod.outlook.com
 ([fe80::e26:c52f:6245:a646]) by CY8PR11MB7010.namprd11.prod.outlook.com
 ([fe80::e26:c52f:6245:a646%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 19:53:52 +0000
Message-ID: <2a979ff7-c8b8-4961-a3c0-60a98f46b721@intel.com>
Date: Tue, 15 Dec 2026 11:53:49 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/i915/gt: Adjust usage of SFC_DONE registers on Gen
 12
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>, Krzysztof Karas
 <krzysztof.karas@intel.com>, <intel-gfx@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, Andi Shyti
 <andi.shyti@linux.intel.com>, Janusz Krzysztofik
 <janusz.krzysztofik@linux.intel.com>, Krzysztof Niemiec
 <krzysztof.niemiec@intel.com>, Daniele Ceraolo Spurio
 <daniele.ceraolospurio@intel.com>, Alan Previn
 <alan.previn.teres.alexis@intel.com>, Umesh Nerlige Ramappa
 <umesh.nerlige.ramappa@intel.com>
References: <20261202104311.796860-1-krzysztof.karas@intel.com>
 <DNG6O0FFJX08.4PTIARR7BYES@intel.com>
Content-Language: en-US
From: "Narvaez, Jesus" <jesus.narvaez@intel.com>
Organization: Intel
In-Reply-To: <DNG6O0FFJX08.4PTIARR7BYES@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0120.namprd04.prod.outlook.com
 (2603:10b6:303:83::35) To CY8PR11MB7010.namprd11.prod.outlook.com
 (2603:10b6:930:56::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR11MB7010:EE_|SAWPR11MB9784:EE_
X-MS-Office365-Filtering-Correlation-Id: ac707569-88d5-4c23-8d25-08df5ae52506
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261009223027099003|261022075727099003|261026121527099003|261026140227099003|4143699003|11063799006|261022105027099003;
X-Microsoft-Antispam-Message-Info: tJpKOTB3BT2apmBf6owhdsBtiGcHTNyH/4Ra+OtvGhmZ1fixG+2MbrUPeKbWz3x1WwPcPSNhB4LtVucb4Tf11XlkMy+JUlA8YdNzw7G8YhYKmPZ59QFsUZeb944U2UeXWvDzH/z55RUig1iYc4QBd/nYZMe/GR6wrPUd8tbbcwB/gIJjgfhFkwpwChYoMAmTT/v4yg8NKVCSbsODIqwtnP94z/8oDoOLXmW+T3EaTwfmBW3bJ6AuE05jS48xchHTBDycuCrU23o3Zwo4QmQClN10oZ6BkaRrjncLpf3ApTxxMzRuVYDX//5UeUr5p2DNjqeT7HU1+iDN5SatJSPE0hZJ74HBIyOygoEa2G4KdvFfVeZIRFu2YfhMoayIGLmZvfrdGCSTh+EZuny09SAgeefPaKV4/T7rDEeFwhCOFMDmg8iUpEGRZHpdB67uW01FVyxFK03gOf0hOwhKEvbnaMQFS/V4r2DUTWV/EV1jzH1i7lalXWXWgBAIm2nKKsL0XIDIqqSb2EKpiAPB2mYM/e2QKuZi+5yrP4jye+/tSi/mmKWNVV/hVeN1yNSbctNq9d1VUJ7sVjE4vLIt+e/LJyWkZ1HKhus5NwUqbeaY36w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR11MB7010.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261009223027099003)(261022075727099003)(261026121527099003)(261026140227099003)(4143699003)(11063799006)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V2RVVFpKMWJzVjBTVE9RMHpEbXFFUlhESFIvTW84R1hRZWtOSUJrVUF3bXpw?=
 =?utf-8?B?WVIvL21NNDlHcWRuV3VIL2ZvdEVOU1pUNnJ4TjByOEJMT1E2WFpHWEo2dzZu?=
 =?utf-8?B?QjJHSHRMQ1FnZE5UWEpCOE02eHF6SzcvaUVLT3JOWXA4M3l3VnhPSmYxUnJO?=
 =?utf-8?B?OFNwNGpsWHgxUnZvK2lrK1BPazloZEtvQjl1WDJHMWlmMGhnWWVEU2VvSnN3?=
 =?utf-8?B?STJZdk5nN25rNEI2bFFISXBycmV0VEZpbmY4Y05BdFByWEtFSWNHM3drbjZ1?=
 =?utf-8?B?V3d4WVJnSk15ejVOTUlRU29OeERIck95L0ZFQmttemVnV2x3Qmpxak04eTIx?=
 =?utf-8?B?MGVDdUlrUVh5SlkyZ3NkTlZudStsRE5ESmFEZTN1SlBpSFY4K0Y0dUNZSTNV?=
 =?utf-8?B?by9hRUg3dG9pcjVIVFFrU0RLVDJVQjhmQkxvSnhjNTQzSVY5cWVRRHBDU2Ux?=
 =?utf-8?B?bEMyWSt2K2hXQWpaZ1p4MVMwU1Y4b2xuMHZSaWM4ZDdMMkRzc25mcGRXUU1r?=
 =?utf-8?B?NGxtaUVGMmZJTXlrd210SXNzTWI3T0RueTBJbUlqTDA1cXBGSisycnc2b1F1?=
 =?utf-8?B?b2ljelVpalF6V3hqei9pUnFJZlQ0ZjVSaW81RFg3OXVqaXc5dVVwSXdGekIr?=
 =?utf-8?B?OHFsbzV4ZTYwQVZuVmM5d1AvRDNqbm4xZmhqQzZRRWt4UUdUMHV1RzBXMHFW?=
 =?utf-8?B?dnVBV1ZlT1dLcENRcVovR0FTVTZNZEUxU1J3amNzcURKM2RSclBWM2lONXJJ?=
 =?utf-8?B?Q25aVUJ4bDUrNHBoQ01wK1hWM0NlZ1dQenBzYkpGR05VWnA2dGhMcTJZZGUr?=
 =?utf-8?B?UFpUK3RTOUptWUVxSlhubzFUNnUvWXFzZ3UxOWFJTFFFczJjdkM0SExzb0Rt?=
 =?utf-8?B?ZTNLdm9Bbmt2WXB6ejl0RVdMdzdyZEtRdmxyanp0KzMvbWdVOWg5YnVrWWhR?=
 =?utf-8?B?Qjk4WEFURk5aN2xoekUxVk9QZENNaTlyQkhkTkRydDVTK1kvT1hMUWVqdVla?=
 =?utf-8?B?bjZJNUlGQTRxbUZud3RUZ09tUUt4ZkNrTFlCclg5aVJuRGI2WlNGM1AyY2tP?=
 =?utf-8?B?WFE2VjNvOGwreUY3Q3BjbHhRbUkxS3hGUEw4TFNXSkJ5T3Bqc3dualVZckJX?=
 =?utf-8?B?UHJxWVpIRGhJcnBBeTJuYUZleG8zUVNmVVluTGIydys5dk5BNDllaWFtbHox?=
 =?utf-8?B?OXZLZ1RmQk9RVGhjeTBvYmpiamlUUlptNkVKV1N5VDZOOVgxTldla0dRY1Rs?=
 =?utf-8?B?TXlRMjdrdEU3RkFIMjZWenFDN1NrdGVwRVNYUWVRWHBzVXZTY1MwdDJwR1pO?=
 =?utf-8?B?eFArMmlJcHFEMkNyWnJzaS8zNGNmOEFHZzlIZkdqSXRuU3M5ZFdKTFgyVksv?=
 =?utf-8?B?VUNCcjVCRnRUU0RSeEdBUWV2djg0M3IycHBMNjAvUE02MmpKaUpuaWRTMWNo?=
 =?utf-8?B?UjlnNFZYYURRK1NHRkhKb1ArRGxZSzdGeUJObkg1S1A3NXVWdXNnSHNack1G?=
 =?utf-8?B?d1YrRFNjRHVHL0kzQzRLNW5xSm9OMnFENTNVYW9aZERCVTFtN3FOSEhxNW1P?=
 =?utf-8?B?dXBCSWlSUzFBcXJhTWpseWszOXhCbUR2Q0p6VmdWUVZaOHRkejNtempVSzJn?=
 =?utf-8?B?eFg3SXNVam5ScElqMyt0a2I0ak42eE1RckZyU1NxSmpKMDFUQTFkRGJaS3pP?=
 =?utf-8?B?TnVCQmZHMitzZzlSeEUvZVp1ODErSnE5Z1NjNHpSSTdUcEZjS3J1TThOVWIx?=
 =?utf-8?B?YTJkUVJYc3FXcmFqTnRvUjZ6d21CQU95b25TcERYSTZCM3Z3THZjYTRTbEd4?=
 =?utf-8?B?MUVYRkhDT2FNbHMraVRZa2dsNmNHZllmRk9jckZFZmtUWDdVdVo2U3UzUnRM?=
 =?utf-8?B?RkFKT3VCaWtBMVQrVkhWQUE5Q3MwanhMcmVDS3dtc2M2WjJhR2lIN1h6UXpV?=
 =?utf-8?B?L2NRbjhlOXBXcHNUTWFJbzBvangwMlJERU5FNWdHT3JhNTFxUGpGRjF0TThH?=
 =?utf-8?B?dkRBb2VpemtoclI2ZlpaM1N0cGZsNGZINmNXdWtqaHBLa2RaOHMxRU5ZaTM5?=
 =?utf-8?B?MXVTaHVFNGVyRGR0N285WDJ5a055UEVwS0x5WVo0OTRud25SWTFLUWJMK09q?=
 =?utf-8?B?SVo2Q2Q4L3BmU09uUGVndC9LTXd4R1hmaVF0d2wrdWZ0cHY4TDN1dlR5dEZw?=
 =?utf-8?B?WHJjU2xGUHlQanVaTzRNTWVaMzdvanVVd2poS1MvSi9JRzVsNUNuV2MxTEdu?=
 =?utf-8?B?bWZmNXdDR0xkTjV0VmhQRzZOVmJ3YUlkNW9qR3JMbTNCZXdmNDEyUk1iaEsr?=
 =?utf-8?B?Rm9NUFZKVmh2RXdkSGlZTEdGQVhVSzFWeEZ6ZHlPR0RaY0FOTUlmbDdyL3VF?=
 =?utf-8?Q?BoY/3akqPuVfOdjk=3D?=
X-Exchange-RoutingPolicyChecked: HW1Q1iKVA29VXWe05a6Fp6NVQAE34eW7tWrnxVb51+RsLoWpHhOuSX9tnRHpq9ZLNwxbYbYoe4KJxyb+TP+GmlI8aBMvLCdHle1kR9ZDn8Sqnv+XQUCtwJM4z7x2jghzG4eATA+vYtGbqqpNp3xoE07eoc81EBHzhd85Ch+X2MFJlUdvan8xL/FYluPtOnfmyEuiB8fPdTx58FwgNdbW6eN5QoYZA1Pf6TePv3fbFzI/0dteJsH9zlqVrEiOC7H8L77WrRwIPH6GhmXATe7R9zZTWI+JSxZXIqURB/X1DkTxrjSs2/2BzmilskZjoEdpXKr3dO792kdrEQwP9nO0Lg==
X-MS-Exchange-CrossTenant-Network-Message-Id: ac707569-88d5-4c23-8d25-08df5ae52506
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7010.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:53:52.6930 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A2RpUkJ+bB7B6gJKdgKeWYQIwcs+SLvEKD8zdAIGm0vBK5KBWxvaSVt8DcvY/qFJJ23YT1dma1gmyqAj3zsdpw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR11MB9784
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/9/2026 3:59 AM, Sebastian Brzezinka wrote:
> Hi Krzysztof,
>
> On Wed Dec 2, 2026 at 11:43 AM CET, Krzysztof Karas wrote:
>> Initial, empty XE_LPD register list for Video-Enhance class was
>> introduced in [1] until [2] filled it out with debug SFC_DONE
>> entries, but it was never explained in any of those commits why
>> using those registers for VECS class specifically was chosen.
>> Furthermore, currently, it is tracked as a regression
>> (see Closes tag below).
>>
>> Currently, gem_exec_capture@capture@vecs0-smem runs report
>> partial captures on DG1, DG2 and MTL [3].
>> SFC_DONE resides in the VD forcewake domain and is available
>> only when the corresponding VCS engine is present (explanation
>> from [4]), but XE_LP capture table currently associates these
>> registers with VIDEOENHANCE.
>>
>> Furthermore, GuC firmware supports SFC_DONE registers in error
>> capture only for MTL platforms, DG1/DG2/TGL/RKL/ADL are not
>> included, which was confirmed with experimentation.
>>
>> Make a new list of register lists for MTL and use SFC_DONE
>> entries only when that platform is detected. MTL media GT has
>> only VCS0 and VCS2, so only SFC_DONE[0] and SFC_DONE[1] exist
>> there; 0x1ce000-0x1cffff is reserved. For other platforms from
>> Gen 12 (TGL/RKL/ADL/DG1/DG2) pass an empty list for VECS class.
>>
>> [1] commit 24492514ccbd
>>      ("drm/i915/guc: Update GuC ADS size for error capture lists")
>> [2] commit 8b72c21618de
>>      ("drm/i915/guc: Add XE_LP static registers for GuC error capture.")
>> [3] https://intel-gfx-ci.01.org/tree/drm-tip/index.html?testfilter=igt@gem_exec_capture@capture@vecs0-smem
>> [4] commit 24d032e2359e
>>      ("drm/i915: Only access SFC_DONE when media domain is not fused off")
>>
>> Fixes: 8b72c21618de ("drm/i915/guc: Add XE_LP static registers for GuC error capture.")
>> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/16904
>> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
>> Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
>> Cc: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
>> Signed-off-by: Krzysztof Karas <krzysztof.karas@intel.com>
>> ---
> To me it looks good. Let's wait for the GuC folks to confirm.
> Reviewed-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
>
> --
> BR
> Seba

Hi there, I'm on the GuC KMD team and this looks good to me as well.

Reviewed-by: Jesus Narvaez <jesus.narvaez@intel.com>

Thanks,
Jesus Narvaez

