Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEAC7606A683
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kKi0cDkI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CF3510E03F;
	Wed, 30 Dec 2026 16:38:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFDA110E03F;
 Wed, 30 Dec 2026 16:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798648715; x=1830184715;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=3cNBA90wSX8Wt5RmmsIvUxa0WXNsRvZr1s0j5Zua62g=;
 b=kKi0cDkI8/WK7kMfMH3YQzD+30jjzgIpzVXsc0Trvocf7kvLdIOsx14S
 MSRUZpMPacDCYKShjSARQQq1ymw8HjchwqU8bnSchCtF6LLLgn5hnOHyy
 kdy2YMKB2Z4JOZOMQuL/b87A+IwjHXzMmK0hIpFNUe+QUYLN251e0Dw15
 NjmCFJOguGlamflDEjuYpKJIS91tQudw+sGJpdnP07C3VHoFKGoXiXivD
 SyBZ+TrBBVlDBcZgE9fQR0u9KKbcdTycrnjJtDF9aNpkFiBB6I3sODXIH
 lqG3eepiEjDJ5wyFvtjIE+kJgX3oI5/c83BZfHIkYB7kIHhKHW8cdhIEF g==;
X-CSE-ConnectionGUID: /UlvI2a5T9OCpA/04Rbang==
X-CSE-MsgGUID: ee7YYhQkTbCxwFtei317ug==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7511148"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7511148"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 08:38:35 -0800
X-CSE-ConnectionGUID: 4pZM1O22SnWFF6f9ADD1cQ==
X-CSE-MsgGUID: s50VEC8/Qwen2bRdRimkOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20773015"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 08:38:34 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 08:38:33 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 08:38:33 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.39) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 08:38:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AkdBxrphOLxmEJuPWKk7mvs1n9pg9dUPvb9+sC2z0CHgibakm/8CIwn1bJCsJv0ZsG64qLzxZ90yFYia1fOSOoVe4iWeJXNckmAyIa1Uommz4eQNDEWUvxCMWAmOMTGrRRmz1hz8EO0qUA9F5Dwqtxfr8nGxJqSzwx5bFe2pHDLg4p5DvJvTR2wCV+YQ2pBxkLcMW3HWAhCu2P9Sq6mYttMaUpSnO9J+y6wNLBu4JMvA+LdFVYOS/MUr9deCCNJLjenOiZdPIDA1b6lIaGv9TGP49y5AW4Ua+baceneZQL8HJDcaFeDIUMGhbngoqR398YMj7e+By8dqpcBI3ZWFQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3cNBA90wSX8Wt5RmmsIvUxa0WXNsRvZr1s0j5Zua62g=;
 b=WkOlxa+s8E3P/sCETeDgd1I/lMX80a8R50vPCGiwkz/fkBZcldlfJIAdcOKt7fzATlvPCrz22CzqTwkPkzwk8IpQ0T3FDgreFilFAqb2UYqDj6pod6QFia/cgk2Ub2HCVZ29oyYZBOvSlfJ0sCrPE7joPXpaIRZ31zm1CyCTiMaYVIpt5C49h9xLpE+weUTLTuOqPILoDWFglgqdgFvkrL7XzPbxYBLAHN5TZaPcAq/mxJ6yRUbIQpKEfvq0Wkfl2Cgsw2tyBeznyewqDHOypDFh3jO8IPIf9sn/7Ewm6StT+5y2i9w8XN8SIW4dyXZh4HTHtgUZ4OY5KoVTOLJW9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6440.namprd11.prod.outlook.com (2603:10b6:930:33::9)
 by SJ0PR11MB6623.namprd11.prod.outlook.com (2603:10b6:a03:479::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 16:38:28 +0000
Received: from CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757]) by CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757%6]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 16:38:28 +0000
Message-ID: <7e61b711-c95d-41b6-bb18-ce4f8ac16907@intel.com>
Date: Wed, 30 Dec 2026 22:08:17 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 06/19] drm/i915/dp: Pass the stream timings to the BW
 calculations
To: Arun R Murthy <arun.r.murthy@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@linux.intel.com>,
 <chaitanya.kumar.borah@intel.com>, <uma.shankar@intel.com>,
 <suraj.kandpal@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v11-6-e306d093b529@intel.com>
Content-Language: en-US
From: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-6-e306d093b529@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0207.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ab::15) To CY5PR11MB6440.namprd11.prod.outlook.com
 (2603:10b6:930:33::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6440:EE_|SJ0PR11MB6623:EE_
X-MS-Office365-Filtering-Correlation-Id: 7340f12f-f06c-4ca8-dce1-08df66935501
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|1800799024|366016|23010399003|11063799006|56012099006|4143699003|3023799007|22082099003|18002099003|261028144727099003|261026121527099003|261022075727099003|261022113327099003|261022105027099003|261026140227099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: ieqGa4bZsA6YLKOtL1kR12CHEW83sEL5wo1dLx6AxFVC1l/wq5myK5ezdiVPU0I3/EsW4vl824WKcfWmyvNocoKOM7xfxoqbY9K6tsvj3nPUHt1N+zvwuA7fmAZ52btsmqhMqpiRKQTy1FanXZeHXALlqC4Vauekm3bFVSFYqweI/H/8iA6lEZOHXUb4Y1uUQGR0r8WGt7u71KqF8m7Vp69UsujrYv+daODXrLhul0U5aAh9d7mRSFG7EYow466UYRP02YxWq870LajywNfKIeRAKzexW/ApQmBlwatxwujHnpL7WkNkBYkbGsyCQPOmCDCtrA8jBVXcYxH0wgp0SEsIQMmwm3/FIG1kwkwRBQu1kYFGgBmkLS5TGSnDykI7altSkhHG6sAdKq+m6Ede0Lmv2wERJTElNDvJjy/4C6R1wUaeBz/jZbNxqvzoi1DnhYDDanoRCscuXa0Pl7MChWDZkKTSXZ3g46lJktow/A4AByJ/7c8yLv0pb2gdQzixitA7haxzR5JMAJPZdLyDMlx3L06TMIlgLeQf/0gN1UlF9R83kmz6KDKKJkWhtPsJPFAOlhMdhn4BbyDkumWY8eRBDKleMyfyem3Q9teY14fDMCH6RQbODiWYlxEn/QSXqRhAb5md52y14l4AnQMHJOjnH9xQtfedsMHxH5HXfL0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6440.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(1800799024)(366016)(23010399003)(11063799006)(56012099006)(4143699003)(3023799007)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261022075727099003)(261022113327099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N0FhWWNJTWsxSkoxeHhXNm9WVGtVWTFMWWZaN0hVVFhoRkdyYkYzRU1oTFJP?=
 =?utf-8?B?bzREMlpaT0lsQ1djWFl1RFdwU1M0ckdTWUJvS1JaUmI2bDQ2WkZLWEIzUTBm?=
 =?utf-8?B?TS8rWWVhYXZhd25Xem5yTllGckl4c1NGd2hYNEdqYmFoYmVMMElRMjFEZzMz?=
 =?utf-8?B?ZGZBN1Y0blVGWWJ0WW9JdkRIVE9JYS9NUjNVcVpXcHFVUENkZmo5V0kxeW9j?=
 =?utf-8?B?NmpkNU5acVhIZE9vWGxTUTZFWUZPTDNFQ2l1d3lMb0FIajVRWitHSk56ZXJw?=
 =?utf-8?B?NjA1eVg4VDdwKzlQenJQN21HakticS9EVjJrM1hmRlp5YSt5eWM2ZTZxVXlu?=
 =?utf-8?B?Q0Z1YmF3THZ4alhjNnprcVNwYkJjbWZUSzJMVGlDUlc4TkplcElNVTBISXUz?=
 =?utf-8?B?SFUwc2JmRG8vQXhmTFVCSDlEdmg1SUdKTWpWVjRON2RyTmI1QkFQc1lRbjNT?=
 =?utf-8?B?Q3EyTVNkYndmMVhsbTdCZzQ3eVkwRFh3ZWRKZExncHlkSE9qVFNYWXkrczRE?=
 =?utf-8?B?OUJvK0hOSnkzeUoyMmZLMGtaQ0t4VHRGeVVxU1drQU1WVDZQd3p6WWJzQ3py?=
 =?utf-8?B?REZuWkZKQ3JpMUpoSDZ2am1leWFtblVOK0xWV0xVTGZaeWdTVnBzNTNuRjNG?=
 =?utf-8?B?QlNzb1lFeHpUK1NrVTQ0WUFqc3RzUEpYRWdlTm9YUzVPRXJCWWw4SHcrZXV0?=
 =?utf-8?B?bWEwUjZ3L0NkaWFHZFBnQmxxR2gzc3Q3U0x6RytYVS9ZaHhVeVhya1M1WU1r?=
 =?utf-8?B?Tk5zNjdhRktXL3BreG5aREZDWHczSU5KRlV0WmY0d3k0UitXd0dqbnNodnVP?=
 =?utf-8?B?ZXVpSllEVFI4UzZyZVhsaTV4VThKMHNCSUtpeHdTeit2cTZ6QmtiTjBnOTlL?=
 =?utf-8?B?dWtBRDkzWENSM3BPS3ZpY3d1anc1MExpcGlZSi9kUVArMnM2cTFMR3VWVlZs?=
 =?utf-8?B?MUdrT2J2MWNYa2c5SVBDeXhKNk9wT3ZxMGgzdGdyR0dNaUxLblVTVmlCVjVh?=
 =?utf-8?B?Ry95d0ZnTGdxRmdEY1hjUzZyWWVSYStWdk9RV1hSdlRzYlpuamJpQ29pTHRD?=
 =?utf-8?B?UXdGVS91QTJPTW1FajduMy9TZzBBM3RGSWh6Sm81Q2pHS2tCTzNvaUZIY2p2?=
 =?utf-8?B?cVpYSXdjbXE0VjgrcTh5dG5UL2ZrbC9qMytwdTRsV1BobTJOVDRxdWhHbGY4?=
 =?utf-8?B?UWlwT1Mvdys2NFRPZkNRaXJXMG9VTEQ3dmMxSER6QUhUWTl1U0hiN1AwTXpI?=
 =?utf-8?B?M0VZeS9TV0dUK2FqL0pRTGVaTEJBWkJxM2pZT1JoSC9xUXd1Rk11WVBtMml3?=
 =?utf-8?B?TVp3RWRqZDNJVWpPd3dYejgzRFVHYTEzdHNjeTdYdU85cUFiQjBIMjkxYjh2?=
 =?utf-8?B?N2c5c2MxaU9XQTVtL1VDYjAzcXpJOFhFajM1RGdkYngxYW9zZ3lTdS9hWVpW?=
 =?utf-8?B?U2hVOVZXeGszYlBVWDI0ZW41SFAxR2ltNzlzUG95cGxEYUZNVktYbm1UTng4?=
 =?utf-8?B?V0x3alBURVFNMWtFcFJRd25oN3M1a3BlZkhnWEJUcktyTE1CNXVzTDA4MGhL?=
 =?utf-8?B?ZU9Hcy9taC90cW9YMEt2cXNCVCs2TDN2aDRhcG9UVElDYVRtL1ZBcVNvcWFn?=
 =?utf-8?B?MnJGdStoMTdFdm01Vlp3WlZoaFVFMXlXYmM1UVJjaW1FbTVyT2QwR016MkZR?=
 =?utf-8?B?VVk2eXR1Z2lsUERGUDcycDJhcnpPMWxnSEowQUlKT1g4T1BUWHo0RGl3alI0?=
 =?utf-8?B?TzVvbmlYcjVtTTZ2cUlVMXkzbUNzMXVvUGY2YjU1L0VTaExiN0JucnpmZ1p3?=
 =?utf-8?B?UlJLdUk0Zlo4cVBwK3QyS2xaSG4wMUM0dmg3amliM3NMa2xlOEljSjBCSE1U?=
 =?utf-8?B?elVxZXBTSXpRVFd5QVpPRjJ6VUwvRjBpSEltTkxtWUdZK2FydVo5Vy9uc3dL?=
 =?utf-8?B?NjQ3YTNHcUdETm42Z0dIdkV4YUFlVjBNeEFMUGRmVEphVWhZdDBKdUViR1Q5?=
 =?utf-8?B?aS9scmxTZStCSXNnNTlDTit1blRjd3B5Q1FkU0dTbndNME5xNjdlcnJ0YVNm?=
 =?utf-8?B?eElKQWw4UnNIY0oyZ0V3YlcxQXFPWnFZdGhYM2VrNjhmWm5NRG50OWdTZG8w?=
 =?utf-8?B?dkZWaXowQ01LbHJUaTVrUDcxR2dCbkczM3dYSTlnVlNJZU1uRG1UOWxNcjkx?=
 =?utf-8?B?SktKckFaNHBNWnZoOUh6cWJ2d0pSYzNWc3cxbHE1QzhWbG1yc0lGSXNpakli?=
 =?utf-8?B?RjByUHhwOSsrSEJVdkZRTDFuT2crRVVXbXRlWWdrWkMrd0ZTeEN2ZUQ0YVZq?=
 =?utf-8?B?TEVSOStUTEZURlg3OUd2cEgwVUJIdmNQSmx2ZmxPcTFHaExsM0xvZjkwNXlh?=
 =?utf-8?Q?cKzHAQ2XHSXcjjCltCj+5CHPDcZKd5IT9Fx09fR45MsCj?=
X-MS-Exchange-AntiSpam-MessageData-1: u+s2laHnY7pL5A==
X-Exchange-RoutingPolicyChecked: ogeZsj6irQu08NSqibLKdtskqaDcBJk+Ef2wOs8ov2WRLtWptLIIHJKspa3x4zTKc1UQcWPSbr/Jfcwvv34Cc/ejQ7Jf9vgb+7OUzu8LGMB7SFlc+4sUB13SbTm507lR6Wtp1o2LUSVRCyvlx6MsFHbalBs2nd/Bfz9NnixiWczerOrunFSw9aZMBsUxRR7CzcWolxZ/JQmR+VafpNgkcRLeH2WvNpmyb9YVxwAdnakQXIns1nYndhvel7V1uviPC206FY1nLumsjgDshcr1kHKhiqSwKsibyfLT/NsdL/rf5KHHoG8glYFP29DTl9N9jfalx8T9VpL85Hv0/2f3JQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7340f12f-f06c-4ca8-dce1-08df66935501
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6440.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 16:38:28.3606 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +vJDBj6Fez8BalDKEGWSs1VGFPxUmAztxUHLyYc9CCNLmo2hzxuIHI3bU+775berH/Ad34uqrPOz9kW6/vWhMIZLeJ34e378l6qWirMxqsEQ7sdnCAoRq4rWqgevGT3P
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB6623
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/2026 9:07 PM, Arun R Murthy wrote:
> The BW required by a stream can depend on more than the pixel clock and
> the bpp: with the DP symbol based timing generator it depends also on
> the Htotal, the output format, the DSC slice count and on whether the
> stream is MST.
>
> Add intel_dp_stream_link_required() taking these along with the
> connector, and use it instead of intel_dp_link_required() in the mode
> validation, the link config search, the DSC BW check, the eDP link
> training fallback check and the DP tunnel BW computation. Pass the
> Htotal and is_mst also to intel_dp_mode_valid_with_dsc().
>
> The new function still returns the same BW as intel_dp_link_required(),
> taking into account the symbol based timing generator is added by the
> following patches. The only functional change is in the MST mode
> validation, which now calculates the BW of the stream as it will be
> computed: compressed only if the DSC check passed, uncompressed (18 bpp)
> otherwise, instead of the compressed BW for any sink with passthrough.
>
> v8: Split from the symbol TG BW calculation patch (Chaitanya)
> v9: Calculate the MST mode validation BW for each joiner candidate with
>      its own DSC slice count instead of a single pipe estimate (Sashiko)
>      Use the connector driving the stream, not the root one, for the
>      initial DP tunnel BW of active MST streams, and get the intel_dp via
>      intel_attached_dp() (Sashiko)
> v10: Use the compressed BW in the MST mode validation only if the DSC check
>       passed, and keep the FEC overhead out of the uncompressed BW (Sashiko)
>
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_dp.c            | 75 ++++++++++++++++------
>   drivers/gpu/drm/i915/display/intel_dp.h            | 13 +++-
>   .../gpu/drm/i915/display/intel_dp_link_training.c  |  9 ++-
>   drivers/gpu/drm/i915/display/intel_dp_mst.c        | 46 +++++++++----
>   drivers/gpu/drm/i915/display/intel_dp_tunnel.c     | 39 ++++++++++-
>   drivers/gpu/drm/i915/display/intel_dp_tunnel.h     |  4 +-
>   6 files changed, 143 insertions(+), 43 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index 92e3c3c12b91b9bbd2d6f58b4f72296ea9761828..9b3e35777f9b93a8759deaa5ef018c7d26da509b 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -1482,9 +1482,11 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
>   
>   	link_bpp_x16 = intel_dp_mode_min_link_bpp_x16(connector, mode,
>   						      output_format);
> -	mode_rate = intel_dp_link_required(max_link_clock, max_lanes,
> -					   target_clock, mode->hdisplay,
> -					   link_bpp_x16, 0);
> +	mode_rate = intel_dp_stream_link_required(connector, false,
> +						  max_link_clock, max_lanes,
> +						  target_clock, mode->hdisplay,
> +						  mode->htotal, 0, output_format,
> +						  link_bpp_x16, 0);
>   
>   	/*
>   	 * We cannot determine the required pipe‑join count before knowing whether
> @@ -1530,9 +1532,10 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
>   				if (!drm_dp_is_uhbr_rate(max_link_clock))
>   					bw_overhead_flags |= DRM_DP_BW_OVERHEAD_FEC;
>   
> -				dsc = intel_dp_mode_valid_with_dsc(connector,
> +				dsc = intel_dp_mode_valid_with_dsc(connector, false,
>   								   max_link_clock, max_lanes,
>   								   target_clock, mode->hdisplay,
> +								   mode->htotal,
>   								   num_joined_pipes,
>   								   output_format, pipe_bpp,
>   								   bw_overhead_flags);
> @@ -1878,10 +1881,14 @@ intel_dp_compute_link_config_wide(struct intel_dp *intel_dp,
>   					&pipe_config->hw.adjusted_mode;
>   			int mode_rate;
>   
> -			mode_rate = intel_dp_link_required(link_config.rate,
> -							   link_config.lane_count,
> -							   clock, adjusted_mode->hdisplay,
> -							   link_bpp_x16, 0);
> +			mode_rate = intel_dp_stream_link_required(connector, false,
> +								  link_config.rate,
> +								  link_config.lane_count,
> +								  clock,
> +								  adjusted_mode->hdisplay,
> +								  adjusted_mode->htotal, 0,
> +								  pipe_config->output_format,
> +								  link_bpp_x16, 0);
>   
>   			link_avail = intel_dp_max_link_data_rate(intel_dp,
>   								 link_config.rate,
> @@ -2074,19 +2081,25 @@ static bool intel_dp_dsc_supports_format(const struct intel_connector *connector
>   	return drm_dp_dsc_sink_supports_format(connector->dp.dsc_dpcd, sink_dsc_format);
>   }
>   
> -static bool is_bw_sufficient_for_dsc_config(struct intel_dp *intel_dp,
> +static bool is_bw_sufficient_for_dsc_config(struct intel_connector *connector, bool is_mst,
>   					    int link_clock, int lane_count,
>   					    int mode_clock, int mode_hdisplay,
> -					    int dsc_slice_count, int link_bpp_x16,
> +					    int mode_htotal, int dsc_slice_count,
> +					    enum intel_output_format output_format,
> +					    int link_bpp_x16,
>   					    unsigned long bw_overhead_flags)
>   {
> +	struct intel_dp *intel_dp = intel_attached_dp(connector);
>   	int available_bw;
>   	int required_bw;
>   
>   	available_bw = intel_dp_max_link_data_rate(intel_dp, link_clock, lane_count);
> -	required_bw = intel_dp_link_required(link_clock, lane_count,
> -					     mode_clock, mode_hdisplay,
> -					     link_bpp_x16, bw_overhead_flags);
> +	required_bw = intel_dp_stream_link_required(connector, is_mst,
> +						    link_clock, lane_count,
> +						    mode_clock, mode_hdisplay,
> +						    mode_htotal, dsc_slice_count,
> +						    output_format, link_bpp_x16,
> +						    bw_overhead_flags);
>   
>   	return available_bw >= required_bw;
>   }
> @@ -2138,12 +2151,14 @@ static int dsc_compute_link_config(struct intel_atomic_state *state,
>   			int line_slice_count =
>   				intel_dsc_line_slice_count(&pipe_config->dsc.slice_config);
>   
> -			if (!is_bw_sufficient_for_dsc_config(intel_dp,
> +			if (!is_bw_sufficient_for_dsc_config(connector, false,
>   							     link_config.rate,
>   							     link_config.lane_count,
>   							     adjusted_mode->crtc_clock,
>   							     adjusted_mode->hdisplay,
> +							     adjusted_mode->htotal,
>   							     line_slice_count,
> +							     pipe_config->output_format,
>   							     dsc_bpp_x16,
>   							     bw_overhead_flags))
>   				continue;
> @@ -2670,14 +2685,13 @@ static int compute_max_compressed_bpp_x16(struct intel_connector *connector,
>   	return max_link_bpp_x16;
>   }
>   
> -bool intel_dp_mode_valid_with_dsc(struct intel_connector *connector,
> +bool intel_dp_mode_valid_with_dsc(struct intel_connector *connector, bool is_mst,
>   				  int link_clock, int lane_count,
> -				  int mode_clock, int mode_hdisplay,
> +				  int mode_clock, int mode_hdisplay, int mode_htotal,
>   				  int num_joined_pipes,
>   				  enum intel_output_format output_format,
>   				  int pipe_bpp, unsigned long bw_overhead_flags)
>   {
> -	struct intel_dp *intel_dp = intel_attached_dp(connector);
>   	int min_bpp_x16 = intel_dp_compute_min_compressed_bpp_x16(connector,
>   								  output_format);
>   	int max_bpp_x16 = compute_max_compressed_bpp_x16(connector,
> @@ -2696,10 +2710,11 @@ bool intel_dp_mode_valid_with_dsc(struct intel_connector *connector,
>   	if (dsc_slice_count == 0)
>   		return false;
>   
> -	return is_bw_sufficient_for_dsc_config(intel_dp,
> +	return is_bw_sufficient_for_dsc_config(connector, is_mst,
>   					       link_clock, lane_count,
>   					       mode_clock, mode_hdisplay,
> -					       dsc_slice_count, min_bpp_x16,
> +					       mode_htotal, dsc_slice_count,
> +					       output_format, min_bpp_x16,
>   					       bw_overhead_flags);
>   }
>   
> @@ -2988,7 +3003,8 @@ intel_dp_compute_config_limits(struct intel_atomic_state *state,
>   						       limits);
>   }
>   
> -int intel_dp_config_required_rate(const struct intel_crtc_state *crtc_state)
> +int intel_dp_config_required_rate(struct intel_connector *connector,
> +				  const struct intel_crtc_state *crtc_state)
>   {
>   	const struct drm_display_mode *adjusted_mode =
>   		&crtc_state->hw.adjusted_mode;
> @@ -3106,7 +3122,7 @@ intel_dp_compute_link_for_joined_pipes(struct intel_atomic_state *state,
>   		    pipe_config->pipe_bpp,
>   		    FXP_Q4_ARGS(pipe_config->dsc.compressed_bpp_x16),
>   		    str_yes_no(intel_dp_in_hdr_mode(conn_state)),
> -		    intel_dp_config_required_rate(pipe_config),
> +		    intel_dp_config_required_rate(connector, pipe_config),
>   		    intel_dp_max_link_data_rate(intel_dp,
>   						pipe_config->port_clock,
>   						pipe_config->lane_count));
> @@ -3770,6 +3786,23 @@ void intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state)
>   	crtc_state->min_hblank = min_hblank;
>   }
>   
> +/*
> + * The required data bandwidth of a stream. The timings, the output format and
> + * the DSC slice count are needed for taking the symbol based timing generator
> + * into account.
> + */
> +int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst,
> +				  int link_clock, int lane_count,
> +				  int mode_clock, int mode_hdisplay, int mode_htotal,
> +				  int dsc_slice_count,
> +				  enum intel_output_format output_format,
> +				  int link_bpp_x16, unsigned long bw_overhead_flags)
> +{
> +	return intel_dp_link_required(link_clock, lane_count,
> +				      mode_clock, mode_hdisplay,
> +				      link_bpp_x16, bw_overhead_flags);
> +}
> +
>   int
>   intel_dp_compute_config(struct intel_atomic_state *state,
>   			struct intel_encoder *encoder,
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
> index 20b4217460a18cc42894aba580154643cc3f7f3b..b244134ec4e401faf533ee3b07fafff495a44ed5 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.h
> +++ b/drivers/gpu/drm/i915/display/intel_dp.h
> @@ -108,7 +108,8 @@ void intel_dp_mst_suspend(struct intel_display *display);
>   void intel_dp_mst_resume(struct intel_display *display);
>   int intel_dp_rate_limit_len(const int *rates, int len, int max_rate);
>   int intel_dp_max_source_lane_count(struct intel_digital_port *dig_port);
> -int intel_dp_config_required_rate(const struct intel_crtc_state *crtc_state);
> +int intel_dp_config_required_rate(struct intel_connector *connector,
> +				  const struct intel_crtc_state *crtc_state);
>   int intel_dp_rate_select(struct intel_dp *intel_dp, int rate);
>   int intel_dp_rate_index(const int *rates, int len, int rate);
>   void intel_dp_update_sink_caps(struct intel_dp *intel_dp);
> @@ -150,9 +151,9 @@ int intel_dp_compute_min_compressed_bpp_x16(struct intel_connector *connector,
>   bool intel_dp_get_connector_max_link_config(struct intel_connector *connector,
>   					    const struct link_config_limits *limits,
>   					    struct intel_dp_link_config *max_link_config);
> -bool intel_dp_mode_valid_with_dsc(struct intel_connector *connector,
> +bool intel_dp_mode_valid_with_dsc(struct intel_connector *connector, bool is_mst,
>   				  int link_clock, int lane_count,
> -				  int mode_clock, int mode_hdisplay,
> +				  int mode_clock, int mode_hdisplay, int mode_htotal,
>   				  int num_joined_pipes,
>   				  enum intel_output_format output_format,
>   				  int pipe_bpp, unsigned long bw_overhead_flags);
> @@ -217,6 +218,12 @@ int intel_dp_dsc_max_src_input_bpc(struct intel_display *display);
>   int intel_dp_dsc_min_src_input_bpc(void);
>   int intel_dp_dsc_min_src_compressed_bpp(void);
>   void intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state);
> +int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst,
> +				  int link_clock, int lane_count,
> +				  int mode_clock, int mode_hdisplay, int mode_htotal,
> +				  int dsc_slice_count,
> +				  enum intel_output_format output_format,
> +				  int link_bpp_x16, unsigned long bw_overhead_flags);
>   
>   int intel_dp_dsc_bpp_step_x16(const struct intel_connector *connector);
>   void intel_dp_dpcd_set_probe(struct intel_dp *intel_dp, bool force_on_external);
> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> index 094aeec4328f0eb118793935b598cda7df18840c..e4a4a9d4b958bacd3fbc6003c72b4460ae555ca4 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> @@ -1849,9 +1849,12 @@ static bool intel_dp_can_link_train_fallback_for_edp(struct intel_dp *intel_dp,
>   		intel_panel_preferred_fixed_mode(intel_dp->attached_connector);
>   	int mode_rate, max_rate;
>   
> -	mode_rate = intel_dp_link_required(link_rate, lane_count,
> -					   fixed_mode->clock, fixed_mode->hdisplay,
> -					   fxp_q4_from_int(18), 0);
> +	mode_rate = intel_dp_stream_link_required(intel_dp->attached_connector, false,
> +						  link_rate, lane_count,
> +						  fixed_mode->clock, fixed_mode->hdisplay,
> +						  fixed_mode->htotal, 0,
> +						  INTEL_OUTPUT_FORMAT_RGB,
> +						  fxp_q4_from_int(18), 0);
>   	max_rate = intel_dp_max_link_data_rate(intel_dp, link_rate, lane_count);
>   	if (mode_rate > max_rate)
>   		return false;
> diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/drm/i915/display/intel_dp_mst.c
> index d9e2de24907e3f5aa208716466f90139f075a315..3ad105799684a9a6bd647bf305c9839c5d034933 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c
> @@ -1531,6 +1531,7 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
>   	int min_link_bpp_x16 = fxp_q4_from_int(18);
>   	struct intel_dp_link_config max_bw_config;
>   	static bool supports_dsc;
> +	bool min_link_bpp_is_compressed;
>   	int ret;
>   	bool dsc = false;
>   	int target_clock = mode->clock;
> @@ -1558,7 +1559,8 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
>   	supports_dsc = intel_dp_has_dsc(connector) &&
>   		       drm_dp_sink_supports_fec(connector->dp.fec_capability);
>   
> -	if (supports_dsc && connector->mst.port->passthrough_aux)
> +	min_link_bpp_is_compressed = supports_dsc && connector->mst.port->passthrough_aux;
> +	if (min_link_bpp_is_compressed)
>   		min_link_bpp_x16 = intel_dp_compute_min_compressed_bpp_x16(connector,
>   									   INTEL_OUTPUT_FORMAT_RGB);
>   
> @@ -1568,10 +1570,6 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
>   
>   	max_rate = intel_dp_max_link_data_rate(intel_dp,
>   					       max_link_clock, max_lanes);
> -	mode_rate = intel_dp_link_required(max_link_clock, max_lanes,
> -					   mode->clock, mode->hdisplay,
> -					   min_link_bpp_x16,
> -					   bw_overhead_flags);
>   
>   	if (!intel_dp_can_support_m_n(display, NULL, mode->clock, max_link_clock)) {
>   		*status = MODE_CLOCK_HIGH;
> @@ -1601,8 +1599,7 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
>   	if (ret)
>   		return ret;
>   
> -	if (mode_rate > max_rate ||
> -	    drm_dp_calc_pbn_mode(mode->clock, min_link_bpp_x16) > port->full_pbn) {
> +	if (drm_dp_calc_pbn_mode(mode->clock, min_link_bpp_x16) > port->full_pbn) {
>   		*status = MODE_CLOCK_HIGH;
>   		return 0;
>   	}
> @@ -1610,6 +1607,8 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
>   	*status = MODE_CLOCK_HIGH;
>   	for_each_joiner_candidate(connector, mode, num_joined_pipes) {
>   		int dsc_slice_count = 0;
> +		int rate_slice_count, rate_bpp_x16;
> +		unsigned long dsc_bw_overhead_flags;
>   
>   		if (supports_dsc) {
>   			/*
> @@ -1623,15 +1622,18 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
>   								       mode->hdisplay,
>   								       num_joined_pipes);
>   
> +			/* FEC is used only for the compressed streams */
> +			dsc_bw_overhead_flags = bw_overhead_flags;
>   			if (!drm_dp_is_uhbr_rate(max_link_clock))
> -				bw_overhead_flags |= DRM_DP_BW_OVERHEAD_FEC;
> +				dsc_bw_overhead_flags |= DRM_DP_BW_OVERHEAD_FEC;
>   
> -			dsc = intel_dp_mode_valid_with_dsc(connector,
> +			dsc = intel_dp_mode_valid_with_dsc(connector, true,
>   							   max_link_clock, max_lanes,
>   							   target_clock, mode->hdisplay,
> +							   mode->htotal,
>   							   num_joined_pipes,
>   							   INTEL_OUTPUT_FORMAT_RGB, pipe_bpp,
> -							   bw_overhead_flags);
> +							   dsc_bw_overhead_flags);
>   		}
>   
>   		if (intel_dp_joiner_needs_dsc(display, num_joined_pipes) && !dsc) {
> @@ -1639,7 +1641,29 @@ mst_connector_mode_valid_ctx(struct drm_connector *_connector,
>   			continue;
>   		}
>   
> -		if (mode_rate > max_rate && !dsc) {
> +		/*
> +		 * The compressed stream's slice count depends on the joiner
> +		 * candidate, so calculate the required BW for each of them.
> +		 * If the stream can't be compressed (no usable slice count or
> +		 * it doesn't fit with DSC) it is uncompressed, check that then.
> +		 */
> +		if (min_link_bpp_is_compressed && dsc) {
> +			rate_slice_count = dsc_slice_count;
> +			rate_bpp_x16 = min_link_bpp_x16;
> +		} else {
> +			rate_slice_count = 0;
> +			rate_bpp_x16 = fxp_q4_from_int(18);
> +		}

This change doesn't seem to depend on the new function, so I think it
would be better as a separate fix before this patch, using
intel_dp_link_required(). That keeps this patch limited to passing the
stream timings, and the fix can be backported on its own.

> +
> +		mode_rate = intel_dp_stream_link_required(connector, true,
> +							  max_link_clock, max_lanes,
> +							  mode->clock, mode->hdisplay,
> +							  mode->htotal,
> +							  rate_slice_count,
> +							  INTEL_OUTPUT_FORMAT_RGB,
> +							  rate_bpp_x16,
> +							  bw_overhead_flags);
> +		if (mode_rate < 0 || mode_rate > max_rate) {
>   			*status = MODE_CLOCK_HIGH;
>   			continue;
>   		}
> diff --git a/drivers/gpu/drm/i915/display/intel_dp_tunnel.c b/drivers/gpu/drm/i915/display/intel_dp_tunnel.c
> index 2199396345646a0c2cd7c8ec7ed07a38688ec94e..48a79766580d4200fc07e6a47831b319d80560ad 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_tunnel.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_tunnel.c
> @@ -135,6 +135,39 @@ static int update_tunnel_state(struct intel_dp *intel_dp)
>   	return has_tunnel_bw_changed(intel_dp, old_bw) ? 1 : 0;
>   }
>   
> +/*
> + * Get the BW required by an already active stream. The stream may be an MST
> + * one, in which case the BW depends on the MST connector driving the stream,
> + * not the root connector of @intel_dp.
> + */
> +static int get_initial_stream_bw(struct intel_dp *intel_dp,
> +				 const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display = to_intel_display(intel_dp);
> +	struct drm_connector_list_iter connector_list_iter;
> +	struct intel_connector *connector;
> +	int stream_bw = -ENOENT;
> +
> +	drm_connector_list_iter_begin(display->drm, &connector_list_iter);
> +	for_each_intel_connector_iter(connector, &connector_list_iter) {
> +		if (!(crtc_state->uapi.connector_mask & drm_connector_mask(&connector->base)))
> +			continue;
> +
> +		if (intel_attached_dp(connector) != intel_dp)
> +			continue;
> +
> +		stream_bw = intel_dp_config_required_rate(connector, crtc_state);
> +		break;
> +	}
> +	drm_connector_list_iter_end(&connector_list_iter);
> +
> +	if (stream_bw < 0)
> +		stream_bw = intel_dp_config_required_rate(intel_dp->attached_connector,
> +							  crtc_state);
> +
> +	return stream_bw;
> +}
> +
>   /*
>    * Allocate the BW for a tunnel on a DP connector/port if the connector/port
>    * was already active when detecting the tunnel. The allocated BW must be
> @@ -153,7 +186,7 @@ static int allocate_initial_tunnel_bw_for_pipes(struct intel_dp *intel_dp, u8 pi
>   	for_each_intel_crtc_in_pipe_mask(display, crtc, pipe_mask) {
>   		const struct intel_crtc_state *crtc_state =
>   			to_intel_crtc_state(crtc->base.state);
> -		int stream_bw = intel_dp_config_required_rate(crtc_state);
> +		int stream_bw = get_initial_stream_bw(intel_dp, crtc_state);
>   
>   		tunnel_bw += stream_bw;
>   
> @@ -642,13 +675,13 @@ int intel_dp_tunnel_atomic_check_state(struct intel_atomic_state *state,
>    */
>   int intel_dp_tunnel_atomic_compute_stream_bw(struct intel_atomic_state *state,
>   					     struct intel_dp *intel_dp,
> -					     const struct intel_connector *connector,
> +					     struct intel_connector *connector,
>   					     struct intel_crtc_state *crtc_state)
>   {
>   	struct intel_display *display = to_intel_display(state);
>   	struct intel_encoder *encoder = &dp_to_dig_port(intel_dp)->base;
>   	struct intel_crtc *crtc = to_intel_crtc(crtc_state->uapi.crtc);
> -	int required_rate = intel_dp_config_required_rate(crtc_state);
> +	int required_rate = intel_dp_config_required_rate(connector, crtc_state);
>   	int ret;
>   
>   	if (!intel_dp_tunnel_bw_alloc_is_enabled(intel_dp))
> diff --git a/drivers/gpu/drm/i915/display/intel_dp_tunnel.h b/drivers/gpu/drm/i915/display/intel_dp_tunnel.h
> index 13fc8fbb6e30646c6fdc54c5a714a4799ac2683b..f687457e17e68d52518820b726bb2842da54a162 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_tunnel.h
> +++ b/drivers/gpu/drm/i915/display/intel_dp_tunnel.h
> @@ -39,7 +39,7 @@ intel_dp_tunnel_atomic_cleanup_inherited_state(struct intel_atomic_state *state)
>   
>   int intel_dp_tunnel_atomic_compute_stream_bw(struct intel_atomic_state *state,
>   					     struct intel_dp *intel_dp,
> -					     const struct intel_connector *connector,
> +					     struct intel_connector *connector,
>   					     struct intel_crtc_state *crtc_state);
>   int intel_dp_tunnel_atomic_clear_stream_bw(struct intel_atomic_state *state,
>   					   struct intel_crtc_state *crtc_state);
> @@ -92,7 +92,7 @@ intel_dp_tunnel_atomic_cleanup_inherited_state(struct intel_atomic_state *state)
>   static inline int
>   intel_dp_tunnel_atomic_compute_stream_bw(struct intel_atomic_state *state,
>   					 struct intel_dp *intel_dp,
> -					 const struct intel_connector *connector,
> +					 struct intel_connector *connector,
>   					 struct intel_crtc_state *crtc_state)
>   {
>   	return 0;
>

