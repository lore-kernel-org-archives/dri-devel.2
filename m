Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50585606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hY2dp6Ah
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D3FE10ECD2;
	Mon, 21 Dec 2026 16:29:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F2A910E9E0;
 Mon, 21 Dec 2026 16:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797870550; x=1829406550;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ijWpaxQa7MgdQpMkycqT5cDM8diLybpZCc++7GhKIGM=;
 b=hY2dp6Ah2kB214kmIFNDC1W2gn7ZRAEW87Rt/4bp/ylY33uthtYdlrQ7
 bLo2aNjm0tygWcnaSCHMtoq1UbD8figQ7znd4lumrLL3Td5x0h98T0kDP
 wuWZ37b8X6szfptIEeDWQ/7LWpVtMJRY5BiSJ9F1f9XzxVWz1yBLHmT2G
 2w77FBa3RyRV+XMcrkwuD5CJMZpjhcEhTHXO7ErmJwWCybQQg+b0c5Va6
 pE5BZlKaG9q5QRHXzlo1gj8FuOKnCo3FM1FieAnd15khZVj/CYyW9GdB9
 5isF+xG4QWgO2Tuxk5MaYhIugYN57ycMrMRSlYGDzdfxfjjpMtsa2fIa3 w==;
X-CSE-ConnectionGUID: znMrlGxwSK2epuzeBvq15Q==
X-CSE-MsgGUID: u7SWCpkER/WhoJrPnGefSA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6823388"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6823388"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 08:29:09 -0800
X-CSE-ConnectionGUID: /tSVutk7QiaXPK4daPhQgw==
X-CSE-MsgGUID: WPvQ+7zaSU2NcM7PWFHmyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18940922"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 08:29:05 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 08:29:03 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 08:29:03 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.53) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 08:29:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ddUWwsG7BlpvWlhQa/JUIzd9prBUyNpkCAL+YP7L9NJ3b1+WmJ3XWyaSTsuG/SPPU68UFjEeZ5F25A8JSzfNORuyUIvA2Xuo78+sgWvcxu4jBpFlEFn9OKJkJWBW+FlCvjRngRIy1Hz9aP+gubuUxGsziEqSCJsG18QeF5eslrtNoS/yOPBBBfyC+D8ntv74woxJvo55IkjpnN9BADe+1wNR+9lbEsUqB+7bKDiZYTfSvySiSmys3zgTaRCuwe0bsRo414vF4RoPFp4XaXNPP9iIyRfbbzASJrd7HfdUHT6tkCJPMsmKG8hOtGl+5PEO+4/QERzE5AJN1d4QYG/CoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ijWpaxQa7MgdQpMkycqT5cDM8diLybpZCc++7GhKIGM=;
 b=gHQf/7T+0N60RR1TIF4m9a6jHZXuZJdrwm53cycyN/k6pdW8uiKGlxVDxMv6KYysMPdTk9SFSgj6sYjXMRalqEYC04IaxMNFQgB98oETHXbtwqWSBOgalbnXk51wxyw1Itz9dwkgeN4BhwnywIfFgC7dqc9+uv+skqVh3BMcjUWsB9ZuA38lraiyl0Zjr2qHskuSfrvosJlgdOk/RqxPu0oimBDMGhdhosgte9rVe6rORDaiztem5CbBzZDzV6ctkBHm1ZHfdie8VpXSN6w2H81ernmdHJlBi1ORZm4+Nib+/T+t5WjQzehF/Gc6FzCrBsz68uJrBnF8nhL5C+0cSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11) by SJ0PR11MB4910.namprd11.prod.outlook.com
 (2603:10b6:a03:2d7::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 21 Dec
 2026 16:28:40 +0000
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c]) by LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 16:28:40 +0000
Message-ID: <bcedcdab-85a5-48db-ac6a-0df0115b66e3@intel.com>
Date: Mon, 21 Dec 2026 21:58:32 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 00/13] drm/i915/dp: Add support for the DP symbol based
 timing generator
To: Arun R Murthy <arun.r.murthy@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@linux.intel.com>, <uma.shankar@intel.com>,
 <suraj.kandpal@intel.com>
References: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
Content-Language: en-GB
From: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
In-Reply-To: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0278.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21d::9) To LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LY0PR11MB357627:EE_|SJ0PR11MB4910:EE_
X-MS-Office365-Filtering-Correlation-Id: fc625387-fdd8-41b2-d3c4-08df5f7f787b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|261028144727099003|261021121427099003|261021135927099003|261026121527099003|261021123027099003|261026140227099003|261102123227099003|261022105027099003|261022075727099003|261009221227099003|261009223027099003|6133799003|56012099006|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: y/IbSTHZCThHuc0qu6IwtHxXT0/3DgNFUsfUI+Xmd/s1x8h8TLPYrDuDLnAhLsCYTND0L3pPau9sEjo/0yKxadfpnZnd9Bu7jQW45R4MaWVV8ZH300pdy7Bq54TkmJS0dUwBU5znnH8vNqKrLg/eWOMJXqN2IGU8Wltdd10OwmS2T2dCEmIhUuMGtWJlvssE6BIg3/oGTc9EZkoBP6oFvZO4Ls7caqy4RqkbqFW90YYTRvChxB5Qr3JSIQxS+OG1MHOnWsNuIRXAPJ5G48SW+tXqIZtpjZIMgyJ3+cRjqea+keEHHz+S+NcGStVeVnyp5FZpTu9cLqmveqvScKhrRPEgwX/uepWRUXh47dhV+czFjKUS2+2RRg8WuXa3hYIx/g49Z5SrrzIxKI6iy5Pf+3qUOKyf0Yaq2XvUrVm2qYfumDoISr861q+nTRpgA4nrCpxKYj2FQoJl8LnCDXngxGkNPV0n+pORbbnbt1EIuKQmM43v5wBorQXV7jgNtNvIOjW5kGBRJD1nIHdpzSYFr8c8s3rKv+0j6nvv0zB1vCT5xaHJtSZ0m3FIyWXaVUtFDgV8sQ3+8EuH0Ci/PUemf5mBfUM5x/f01ikqyIG6jfGsIaDoM4AOfEspE5EMBaBx
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LY0PR11MB357627.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261028144727099003)(261021121427099003)(261021135927099003)(261026121527099003)(261021123027099003)(261026140227099003)(261102123227099003)(261022105027099003)(261022075727099003)(261009221227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(5023799004)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UUVKVExNdzVYdWtaenhVR0ttdkZvTXJaaWJkVUlIdUU3WnA3QU5IbElkTk9j?=
 =?utf-8?B?MG5BWkwrS3pITzZSNWxDd1doRXlzVnd1QTlweXdxYnhObFJmQ2wvUHZOTmQz?=
 =?utf-8?B?U084SG1ZcEVwcUIwRFB6a2s3MDZwbkt5WTRaei9XMlN2VHl4OTlRQTgrVUw2?=
 =?utf-8?B?c0ZyTmVuRW1VMWs4M3JYN1FCb2ZtYUV6LytrbXlpc1lhWlY4RTVLSVJhaDhr?=
 =?utf-8?B?a21Tc3JQVnViV2txbGY3dVJUeGVtcENFNWRCS1hSVkgwRWpZblpOWFF4azlh?=
 =?utf-8?B?NzFwQzRXZ1lDVnRmUnFlWW9MNFhxa2xOZmNuTksvMlplRkZwOVhnRVU5Nmpo?=
 =?utf-8?B?RDRwTmc5b3RXbXR5MXh5UlY2QnZjMXRNK250R0h3ZDZ1eHFIM2RlZ244eDhE?=
 =?utf-8?B?WC81L3lpU0JvZzFlczNacCtLemZSWkdhcjAzajVEVlQ4UW9iSzdUOHpZZitO?=
 =?utf-8?B?cnU3N0svWVg4QjRBQWFsendMc2pCVFFhVHl6cVo5RTByNGhvaGh4QWVxb3F1?=
 =?utf-8?B?c2xKTVVvOU1qR1BldzR3TFN3Vm1uMVBLR0VmV1NJU2tINDB6ZjZ4OHFNNUtF?=
 =?utf-8?B?a3VWb2VmYlllajBHRlpKN0F2Q01KYm1zSWZTZk9Tcko5UEhKL3VNMmNKdE5W?=
 =?utf-8?B?aXIxMkVlNjdlV1JVcGNkVkM4MzQxcDlQMFErVXBQTXk2NGRxRDF3R3ZQSHJn?=
 =?utf-8?B?VjAzMFBwSVRjMWRKY2RFWllDR0I5SWlqTXc4YXlpclV5L082Qk1QaEREbGtq?=
 =?utf-8?B?U2JkblN2L3FYdmpWaEFEOERDZjh6U0hLN2QzQkp0RHZVVHlzU0prNmRNR0Jo?=
 =?utf-8?B?L0Y2aGs0U3hVbFpjWHk4WTNna1pOMHE3ays1K2RiRkJWeHJScGdnT0N4VGVJ?=
 =?utf-8?B?RjRCSjJGTXpBMXlvOTQxWG1UVlhaeS9NR2QzM2doMVNPd2tHWlVXVy91THVB?=
 =?utf-8?B?d2Uybmh3cVdpTGRVcEFXYTZYTkpkNk13N1cxMTE5OW42WjYrREZtZWJIc0Nr?=
 =?utf-8?B?Zmoxc1hNVHBwZTNQUGlnQmw5SExSV25MQ0U0cGl1VnF3VTVhRWtDOTFYZG1J?=
 =?utf-8?B?eDl3bGFBUlhxcG90T2tSakdjM1l5NjdvbUZUS0dEbHB5cUorTzd0K1BRZ3pV?=
 =?utf-8?B?b0NqWk9UZWtOQnBHVnZDM3NiOVMwYmt2RkM2YXA2SUVtVXhrYlhjZHhiOFpE?=
 =?utf-8?B?NE1xY1I4RHNRdlM0cHoyMWszay8rVUhtSUI2ZFhmNmFWRXUzTEk0RU1LMURn?=
 =?utf-8?B?VThCcXRLWVR4Y3UyemFXS3huRTdyYmlVVk5VbVpzN0R1eTNGenBSNDloS2Ni?=
 =?utf-8?B?WmNIdUk2UXIrV0VmeGVzRHdlRTZpMkV2dWNscElWcm9TMXFHY2ZTMG1LbnpG?=
 =?utf-8?B?MTRpYjFxMml0MldldzN0QnhLeEJRWUY5VE5DN0FJek5EYmcwN3M3WEM0dEJU?=
 =?utf-8?B?a1ArWXQ3TCtXVkQveGsvSDBoZGY1M04xWm5vOEtzcXhQdko3RHF0ZEluRlJ0?=
 =?utf-8?B?VWh0cVMxM29xeklaazlJcHV3NmRCVUVxUkJwRUo3ZHF4RHpQZldvTXE2ckU0?=
 =?utf-8?B?Yy9nSWozQzFJblluRXdpSlQxVGVUM1hKS1d5Zk9GdkUzOWlvYTJlN3VYa3kz?=
 =?utf-8?B?RmdkYlhDOTJ1SUliY2J2RWI4bSs5K0R2UGszNTl6M2VoY1RjQktTVUdsY0M1?=
 =?utf-8?B?eWxkNVpoSDJVUEU1QmhkUjlIQi9NK0pCL28xaTQwRUNSL2pUN2sxdXBWWjky?=
 =?utf-8?B?UTcyTWd3dHFCTHA4Qm1tNTZpa0pUTmlLWEVQcTdvc3h3dUxQeS9MdkRuTGcx?=
 =?utf-8?B?NnVsbFlGSmM3RCs3MzY2T1YybEpLSFFVQ0VaR0JzTFhEaThXSVFvT1hDQ01G?=
 =?utf-8?B?S2kwMUN5UFB5Q2N5czh3OWRQS3RyYStYWHh1NjN6b3VXQ3pjcm1IWmI5Q3V4?=
 =?utf-8?B?N2I4OFlPWEg3aG1ib01RdlM5U1pGVDlKRzdNNkFCNlU0bFJKbWhQNnNWT2dr?=
 =?utf-8?B?T2FTMHFTaWhkOFNNVy95bTZjT1hsWWM2c2ljc3JtYXJXUWoxdE1rTmRYT1hN?=
 =?utf-8?B?T05OWmxMZDBpU0ZCMXFCVjF5bXgzaS9MZURBdDhIUGZrUHRPcEY3VkRzbkEr?=
 =?utf-8?B?UzQ3VkYyNVhzQkltekhudFQreS9lcWU0Z3p3L1UvOTN6bS8yMDJhQm4vME9o?=
 =?utf-8?B?THpaWm9rWmhGZEpDTzl3VTlYVkFvaUh6U0RNdHUybFpidjZ0SzYwVXRkUS92?=
 =?utf-8?B?eVMxMXFqNzdTSm1zeEVHcjdIdk82RUxFekZETWdsVWtzZEFJL0huMGtnalpa?=
 =?utf-8?B?VG54Y2lIK0tXOHF3MFdZR0NLc2c3QnBIajNBU3B5TXhZV3NxU2VUeWF4Vysx?=
 =?utf-8?Q?2XBtnCKAhwqTNKbs=3D?=
X-Exchange-RoutingPolicyChecked: PoCSQBnCNW4Vx/16hMo7XZ+l8St19m6HFpU0p1uyPZ7Ru+Fhe3mWjwOORNy8lnT6fFsswOPtBryLezrDYMjPoEi5UTUeKPhqp4Pp37qtNOaKWNgAa3/H/E5vFsuLeKxWJIsfP+dWLmCqDhKfEt5wop5zftcXF9q2eSQRRipxx8NqJ9UjYnAMCAtdd9svv2QXRx9CpbGK/sTcdZ1IqjsuuPJ+WS4G3DuueM9/RDQlvq2TrsAniweEEmt4BNb7K2hkqiqr3k0ZZuNH0/VckJ2qyPP7jww+HoIxTpR2y4CkpwR/MbgcHsuzh74yx14Q9CjyAEFav/8l8o02QNM7S+varg==
X-MS-Exchange-CrossTenant-Network-Message-Id: fc625387-fdd8-41b2-d3c4-08df5f7f787b
X-MS-Exchange-CrossTenant-AuthSource: LY0PR11MB357627.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 16:28:39.9928 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cWfLXy5b8u/9YjPLqJ1+0sp8UwS2zbotdP3Y/a+Tjwo8GVI6DVEDt9LPkv5NGYvgVsHgrC2SO3HgT57DjIv0KSceCWEV8+XqBmK87cv0JPA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4910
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Arun,

Thanks for the series. I have been through all 13 patches. The design 
looks reasonable, but the series is hard to review in its current form 
and it would be nice if you could re-structure it. These are the
problems I ran into.

1. Code is added and then reworked or removed within the series.
    - Patch 10 pulls the LL cycle computation out of the code added in 
patch 6.
    - Patch 10 adds mode_valid pruning hooks (SST and MST) that patch 12 
deletes again.

2. Some patches do more than one job.
    - Patch 6 adds the Rx min Hblank cache and DPCD reads next to the 
compute and the intel_dp_compute_config() hook.

    - Patch 9 does four things:
         - reads SSC state from the PLL
         - chooses the Data M/N pair
         - calls that choice from the generic icl_set_active_port_dpll() 

         - keeps the pair across fastset.

    - Patch 12 mixes the new BW model with plumbing of is_mst/htotal 
through the mode_valid and link-search callers.

    - Patch 13
         - turns the feature on
         - adds the i915_dp_disable_symbol_tg debugfs knob
         - converts the pixel-TG fallbacks in 
intel_dp_compute_symbol_tg() into WARN + -EINVAL.

3. Commit messages and diffs disagree in places.
    - Patch 6 says modes that don't fit are pruned in mode validation, 
     but that arrives in patch 10.
    - Patch 13 does three things as described above but only first is 
described in the commit message.
    - Change log in patch 13 can also use some nuance.

4. The cover letter does not describe the series.
    - It still describes the pixel-TG fallback and a 7-patch layout.
    - The changelog entries still say "EDITME".

I will provide per-patch comment once it is re-structured but here are 
few things that caught my eye.

1. I think it is better to have per connector debugfs node. That 
provides more granularity to both fallback and testing.

2. Do we really need to fill up "default" values with 
intel_dp_symbol_tg_set_mn() in intel_dp_compute_symbol_tg in patch 6?

3. The Rx minimum Hblank for MST is read from the DPCD of the first-hop 
device. My intuition says we need the values from the sink that will 
actually consume the stream.

Please also go through the Sashiko comments too, some of them sound 
reasonable.

Regards

Chaitanya


On 12/10/2026 1:38 PM, Arun R Murthy wrote:
> Xe3p adds a DP link layer (LL) symbol based timing generator, as an
> alternative to the pixel clock based one. It generates the transcoder
> timings in LL symbol cycles instead of pixels, which makes the per-line
> symbol insertion for 8b/10b MST and 128b/132b SST/MST compliant with
> the DP 2.1 hblank symbol cycle count. This reduces the line-to-line
> hblank jitter that some sinks can't handle, and the Min Hblank
> mechanism can't be used together with it.
> 
> This series computes the LL symbol HACT/HTOTAL/CHUNK_SIZE and the 128
> bit Data M/N for the symbol based timing generator, programs and enables
> it, and drops the Link M/N ratio limit, which only applies to the pixel
> based timing generator. If the symbol based timing generator can't be
> used (MSO/eDP splitter, timings out of range, Data M/N above 1.0), the
> pixel based one is kept.
> 
> Patch overview:
>   - Patch 1 factors out the DSC slice count and link bpp lookup, to be
>     shared with the Min Hblank computation.
>   - Patch 2 adds the symbol based timing generator registers.
>   - Patch 3 adds the symbol based timing generator state to the crtc
>     state, with its state dump and state checker comparison.
>   - Patch 4 adds HAS_DP_SYMBOL_TG().
>   - Patch 5 computes the timing generator parameters.
>   - Patch 6 programs and enables the timing generator, including the
>     state readout.
>   - Patch 7 lifts the Link M/N ratio limit when the symbol based timing
>     generator is used.
> 
> Cc: Jani Nikula <jani.nikula@linux.intel.com>
> Cc: chaitanya.kumar.borah@intel.com
> Cc: uma.shankar@intel.com
> Cc: suraj.kandpal@intel.com
> To: intel-gfx@lists.freedesktop.org
> To: intel-xe@lists.freedesktop.org
> To: dri-devel@lists.freedesktop.org
> 
> Bspec: 68922
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> ---
> Changes in v7:
> - EDITME: describe what is new in this series revision.
> - EDITME: use bulletpoints and terse descriptions.
> - Link to v6: https://lore.kernel.org/r/20261126-vlk-64036-dp-symbol-tg-v6-0-835a4f5c0a12@intel.com
> 
> Changes in v6:
> - EDITME: describe what is new in this series revision.
> - EDITME: use bulletpoints and terse descriptions.
> - Link to v5: https://lore.kernel.org/r/20261120-vlk-64036-dp-symbol-tg-v5-0-bf8f78b32709@intel.com
> 
> Changes in v5:
> - EDITME: describe what is new in this series revision.
> - EDITME: use bulletpoints and terse descriptions.
> - Link to v4: https://lore.kernel.org/r/20261104-vlk-64036-dp-symbol-tg-v4-0-d06fe6c466a9@intel.com
> 
> Changes in v4:
> - EDITME: describe what is new in this series revision.
> - EDITME: use bulletpoints and terse descriptions.
> - Link to v3: https://lore.kernel.org/r/20261029-vlk-64036-dp-symbol-tg-v3-0-69022424ef17@intel.com
> 
> Changes in v3:
> - EDITME: describe what is new in this series revision.
> - EDITME: use bulletpoints and terse descriptions.
> - Link to v2: https://lore.kernel.org/r/20261028-vlk-64036-dp-symbol-tg-v2-0-43849c325d32@intel.com
> 
> Changes in v2:
> - EDITME: describe what is new in this series revision.
> - EDITME: use bulletpoints and terse descriptions.
> - Link to v1: https://lore.kernel.org/r/20261027-vlk-64036-dp-symbol-tg-v1-0-c46f4ebf67ed@intel.com
> 
> ---
> Arun R Murthy (13):
>        drm/i915/dp: Factor out the DSC slice count and link bpp lookup
>        drm/i915/display: Add the DP link layer symbol timing generator registers
>        drm/i915/display: Add the DP symbol timing generator crtc state
>        drm/i915/display: Add HAS_DP_SYMBOL_TG()
>        drm/dp: Add the DPCD definitions of the Rx minimum Hblank
>        drm/i915/dp: Compute the DP symbol based timing generator parameters
>        drm/i915/display: Program the DP symbol based timing generator
>        drm/i915/dp: Don't limit the Link M/N ratio with the symbol timing generator
>        drm/i915/dp: Select the symbol TG Data M/N matching the active PLL
>        drm/i915/dp: Prune the modes not fitting the DP symbol timing generator
>        drm/dp: Add a helper for the DP BW margin overhead
>        drm/i915/dp: Account for the symbol TG in the DP BW calculations
>        drm/i915/dp: Enable the DP symbol TG
> 
>   drivers/gpu/drm/display/drm_dp_helper.c            |  86 ++--
>   drivers/gpu/drm/i915/display/intel_audio.c         |  28 +-
>   .../gpu/drm/i915/display/intel_crtc_state_dump.c   |  11 +
>   drivers/gpu/drm/i915/display/intel_ddi.c           |   2 +
>   drivers/gpu/drm/i915/display/intel_display.c       | 125 +++++-
>   drivers/gpu/drm/i915/display/intel_display.h       |   1 +
>   drivers/gpu/drm/i915/display/intel_display_core.h  |   5 +
>   .../gpu/drm/i915/display/intel_display_debugfs.c   |   3 +
>   .../gpu/drm/i915/display/intel_display_device.h    |   1 +
>   drivers/gpu/drm/i915/display/intel_display_regs.h  |  38 ++
>   drivers/gpu/drm/i915/display/intel_display_types.h |  24 +
>   drivers/gpu/drm/i915/display/intel_dp.c            | 493 +++++++++++++++++++--
>   drivers/gpu/drm/i915/display/intel_dp.h            |  25 +-
>   drivers/gpu/drm/i915/display/intel_dp_mst.c        | 119 ++++-
>   drivers/gpu/drm/i915/display/intel_dp_tunnel.c     |   4 +-
>   drivers/gpu/drm/i915/display/intel_dpll_mgr.c      |  31 ++
>   drivers/gpu/drm/i915/display/intel_dpll_mgr.h      |   2 +
>   include/drm/display/drm_dp.h                       |   5 +
>   include/drm/display/drm_dp_helper.h                |   1 +
>   19 files changed, 894 insertions(+), 110 deletions(-)
> ---
> base-commit: 18466e1bd5d581ae83f365a8fe4b9b3f0b7b4d80
> change-id: 20261027-vlk-64036-dp-symbol-tg-d72c4222856e
> 
> Best regards,

