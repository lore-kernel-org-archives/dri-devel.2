Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E0F606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 13:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gD9hIWC3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2385310E093;
	Thu, 31 Dec 2026 13:49:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C24310E093;
 Thu, 31 Dec 2026 13:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798724940; x=1830260940;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=sEJ02OgnC28ZPnuSr0uwYHv4RPtvdKcq6DKb3H+lmQw=;
 b=gD9hIWC3QcT9iK3Crzs09Z8iAa4me1OZ2/X10fNGRacpkot80571CJT2
 8bmxz8d3R9qW+6M95RTG2Q7P0ToPPp/ubQxdTYoCshJxAsCSyJC6Jdqep
 eJV+aAVTrG8R3anET9SsX+nXdH0ybJfxzjp9DW4LXevlXXDzn75SiZBTY
 Ja7Xsh6ZxBaN1igHtmv5bJyUEM5RP/XTk7uMUqRBatNpAQmHlvVgv7lb8
 +UfUml4C3gktfZ5j/dyOrxUGrFoJe5D/OZnkFopwI3uhdgTZqQHz+fZcF
 IfFragrRdYyvmldKNmGMRH2R3IRmVUFbSNVaCG1ZcjE9jPlPK8BvvhQRy g==;
X-CSE-ConnectionGUID: iQ7pcJBfQSaw/XZ0UNYDNw==
X-CSE-MsgGUID: BV0hQjUxQem3hMV6DBqOtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="2379265"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="2379265"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 05:49:00 -0800
X-CSE-ConnectionGUID: Qg1gUN7uQBGNeCxRpyPB/A==
X-CSE-MsgGUID: 2cc67bEPQ9ixGJ1pAfKvBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; d="scan'208";a="20948943"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 05:49:00 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 05:48:59 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 05:48:59 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.15) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 05:48:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cVj98wUk317+zA9LF8U1tjuqdfYWJy5uv2FO8HFsIxj3sO4YAi5bJF+H4MZIBUCLq+/ascgs3cfsF7wiSphO83GrYqQmKl+tFi9hFjt0ozUF9hFxy+FOSFG01t/G4DOFuDPGlMD+nJb6HDF9FI2LIosmggzoFCE/5hqUnh3QhPWfAJibhAvCeq/ukaGLx6CyzJkKo3G0cKa2P9nICN52oPjEWO+G6pOwgMZ15rn/rLHIShtdSj/uk/9+lhG9pKKURoWJ+jvb050UhRVAkeHBTAyqHSkpPXeZXQNl0yeVFDX1INPfxHGUKIuydjpjpP7HTiLZEEYQ0kYDors6IpbhRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gh5kSl4nETsQWewGiytT8BQJCdkbLJoZ+fYMltC5UzU=;
 b=i3Wy3aRrZwaUNK66Ej6v/Hcc0tVr2yZDLEu3tud/NWAw2X2fGBF+n6RUOeyZz0BOkT1/KA5le6uNTCikjdPxRW1f9mMvGQBEbP9wQdfF7vU1HWIJNCeSVed2WlpgiTDsoiGokdXK3NMIdIBg91T66OB0idcOYc/lHFxjL+dtrEnvFS/SZnWDEzZ6FzDfcCe08hujoqMQLd9HtAKr/bNHpSYbStXJHolFwbBGOCJWKCBm1/AQLmh+CtTL38zlfS4czu72x6FwWBj1JzgLxi5KVy9I+zjMnXf1OD90NU1GCkU4dzotyTRM8n8j5uq6wqV51luUEIGf4FabJ91UEA0b/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6440.namprd11.prod.outlook.com (2603:10b6:930:33::9)
 by DM6PR11MB042933.namprd11.prod.outlook.com (2603:10b6:5:87::29) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 13:48:49 +0000
Received: from CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757]) by CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757%6]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 13:48:48 +0000
Message-ID: <8941e506-c4dd-4e20-bb88-8c762ca22597@intel.com>
Date: Thu, 31 Dec 2026 19:18:35 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 09/19] drm/i915/dp: Account for the symbol TG in the
 MST BW calculations
To: Arun R Murthy <arun.r.murthy@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@linux.intel.com>,
 <chaitanya.kumar.borah@intel.com>, <uma.shankar@intel.com>,
 <suraj.kandpal@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v11-9-e306d093b529@intel.com>
Content-Language: en-US
From: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-9-e306d093b529@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0180.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a9::6) To CY5PR11MB6440.namprd11.prod.outlook.com
 (2603:10b6:930:33::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6440:EE_|DM6PR11MB042933:EE_
X-MS-Office365-Filtering-Correlation-Id: 8742b8ae-4511-4c59-10b8-08df6744cbf1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|261223233116899003|376014|1800799024|23010399003|11063799006|56012099006|4143699003|3023799007|22082099003|18002099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Bpr/sqhSU0ymunqK52MZU6MGFSQqF+wZ24PPvLU65lI8hEemUFlWjrxryyDsgzSY7V9m1iUN7R9+PCuAjK4RAYX5Xh/UgJ/9QfzegUhHX/W4tXjMJeMRMbFg+lSLsPaFFMzb4/vf9tfvpt19kkAa25ehGXQnt7Frn/C6oaPdZv4X2IiIYxnJtd83zLDG2RJgp4QWgYRdaCnRrRWWow+Gqn/tnoy++Kd9tRX67272ofAikCDBDhY/morISVlSRB3NNpegg7RyDh7H1qxdxPm3ifyaFj7bcQNM2ymYlDcUBJ9s4ClV7RzcUXbO7yWncqpT68kAtUsOK+OmXGoyVlGEVCH0NSI33CmQcTM2lqtpttWZaACs5ZoU4kn7EmxOfQpUQb9kz+eVejjVc4y6UHOtDRBVumCGTV2WkNZM7cu2F/JgZEeFCVU7pg+c9EPV5JRowbEPjNfUW4j5oSSlKS7NRxxGj1euurngGdX3gv1midcUS6dr5yms1QOXoFTTJRkEZywF2c+IcekYeB+c1NSEGoRDinNm+hKuDhyqw4/hB5DLrsJHTSmrm7KQYgGEs5M/rXr19egtWbtyitPP2Q88YYmdYvKURZbslfkplpwesBXswfwUGUI/3uJJT4G1urso3FVev+agiH2ajAZIMr4lwjeceQn9HNjLxm19AaX7/oE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6440.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(261223233116899003)(376014)(1800799024)(23010399003)(11063799006)(56012099006)(4143699003)(3023799007)(22082099003)(18002099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WDZpQU9CaWN6bWc5YnV4Qk01QWorVjNrMjZLYkM2d2VRZkFqSHk5Y0dnYVhK?=
 =?utf-8?B?ck1rUDRTeVlDZXM0b3VvVjFHUHF1cmhJdGppaGxUUFNLODNlUkdRa2R2V2U5?=
 =?utf-8?B?aGZ2NDJ1N3l6SUNKZUtBTG44Vk5vYzVCRlZWQlY3K09LY0YvWkpaSWx2YmFv?=
 =?utf-8?B?eFlBeU1VQXFsWWR3U3dFSWpUSFh4aDZVYTMxKzdLVGRqUU0ranNlcktKQWF5?=
 =?utf-8?B?OU5YVmVSMXR6a0p6cXZZRmxibnRPaE9heVVzQTRvaG1mTVRVRTBSc2Y4dGVC?=
 =?utf-8?B?SytPRE1CMUhKdmFabDlWVmd1dzVOdExndXNJOUtpbCs5bUZlYm9LcEZhdVRk?=
 =?utf-8?B?WldDeXhObkNOTUxjVkE1N3BYTzk3Uy9lSnFZeGVIMEp4SjV4eEF6WWgvdU5x?=
 =?utf-8?B?Z24yakZKRDBHTjBnTjRkaEFvMzNiVEk4RE5RNXI4eFhJdUdIRjBMK044QkZO?=
 =?utf-8?B?YkRuOGdrR2NLMWQ5bzFlcHVLMHBUSG1LQlRtUkV4ZGRiTGdhLzBvNUYvekM0?=
 =?utf-8?B?amlSL0xHVHFaSnljdmorZGJVMEVEelV0UklUMlhsbTNrS0svZCtGaUxWQnp5?=
 =?utf-8?B?UDNtUCt2UndsWUVveTZKTzUwMytNQm4vWEQveVhwM2l1UFNoYVM0eGt3Tlly?=
 =?utf-8?B?MkNYZXdVMG9KZ1pnL2VnYTh4M3QwME95anA4R1hhVlNFaFN6MGptY3FsYnY4?=
 =?utf-8?B?MGZBVVFiS1R5NUxqZ3VieTY2dDFvMGxleWlGM3hYMmY2YmZ1Y1hNTjJoSjBo?=
 =?utf-8?B?anpRYm10Vys5OUpBdHV1SEFBVXVhM0tHVFd3MDBUMEZha3hQQ0h4SmtPSHRi?=
 =?utf-8?B?ZGNVZlN2K0k1TUtwOWZqbWRBZFBFckxVTm1IQ0xNYmZiQVhVWkVSeURjWVFQ?=
 =?utf-8?B?RmpnUHVHcmhIbkpjbEduYzkxWTJ0WnQxL0NEZlUxa293TDVCZk5abHVmT3p0?=
 =?utf-8?B?b1IrRDlWNnlNZ2JKRTEwV2FHTkZzUkdLN1hWRVhJTTFzUU9Kc29TK05Qd3dY?=
 =?utf-8?B?RGdQUUllbWZHNld4eUhsd1VZdDUrelpka2ptZDc4OVhIdlovRFNKN1p4dkcz?=
 =?utf-8?B?NURzYklPS2ErTDh1T0w4QytlcEcvRUFmNkhiWXVXVkZqcXo4QVRBd0lRblpw?=
 =?utf-8?B?QitNTm55UnNNRW9pWUx6c1VlWEtzclV1a1p5SzI1dkplM0NqRytjNWpTMUJL?=
 =?utf-8?B?aHd2Q1VIRyt3UUJXdU5ScjJFZmFyYThuQUVxMEhmT3Y3eHdwQ2ZtK25UVXlJ?=
 =?utf-8?B?V2pVZ0JwWEtCZnRhSU1FVXdsU1hsLzFFNDBVYklKUy8wNWswV3R0UXhqbkpy?=
 =?utf-8?B?c3dvc3BTMlp2Z25XTXhvbGx5RWpwUG9GMmJrM3MxSTQyeDF2YjJXM0g4ZVkz?=
 =?utf-8?B?eVNrNWZSMGdickNwbFoyc3QzSHpqanFiR2RQaC90clpCQmdaeHdHMW1RMk9V?=
 =?utf-8?B?Um9UWHkrNmVLSEJrbjlJNGsrWmVtcVlqd0ZWY29RQnhDYlR5NGZFSUltdFZt?=
 =?utf-8?B?ditKWi9mejkyRFlvTlVEQUgvSzQ1NFBwakg4SVNOamtEb0N3MGpMYUJOOVRJ?=
 =?utf-8?B?NzBSSjdBTDVEVEVSUW96ZmxCUWNwd1N6MHNSakRGR0xrcThxMEh6ZTVvRXFh?=
 =?utf-8?B?VmtSVW1uVUVBT2VqWVhjVEpBV1hTeS9helY5MDBHVVdOeWREU3drbC9sRE1B?=
 =?utf-8?B?ZWR1QmlFNCtMVjBuZlFrQnFSOFpLdVBLSVJHYlRVVXhodC9aRk9DL2lOb0hL?=
 =?utf-8?B?VFhRbUI1dzgwZVBkWlZORDEyMnh6SWhDMml3RUJLUnNvY1lObW94am5SdFVr?=
 =?utf-8?B?djYxYVFGQkk3NmRDSmFRT0grbVhvVXFLV292a0VhdS96R0J4Z1EzbytvZUNF?=
 =?utf-8?B?TFFrMmtXaEtPOXg2Q25NMEpzZ2NvUE1PMTg5QThVYTJ6U2l4S3RHSGdXWUJ6?=
 =?utf-8?B?WjJYQ2U5R3k0cE1ESTJVNTZVSFBlRlFQTzZrS0hKYkN3ZjZCbjZyM2huL2tq?=
 =?utf-8?B?cEpJQzdPWTZhUHk2WTlVUkdVMFNmU0M4Vnl3OWs2aHlaU01BQVFjRjhJSHcr?=
 =?utf-8?B?bElJV3JodzQxSjlkdjNpMHJ4TnJWL3hyWEt4aE9wbml0bm83NUhwcEtLeWly?=
 =?utf-8?B?Z0pBT3dJWjY4c2JrK1cxbHN3Rkc3T3paU0pkc0FSZVpKRU5FaGJWNkRDOXVk?=
 =?utf-8?B?ZGZPMUVDNnNZV2JVeVU3b09DS3dzdmpsV2QzQU93Y2xCMlZrWko2SXVyai9z?=
 =?utf-8?B?c1lmK0lCWnljMytJdUgxN3VCNFB3VDcvMGNFSjZBcGRxUWRQaG9ScmZuTWVP?=
 =?utf-8?B?SFppYW5rR0M0VXlsZXZwdDRQYlZKeHBSME5zNWs2cXMrd1F4Smt6eUdwK3hP?=
 =?utf-8?Q?LxTTGV8zgHPav1XotSnHT+mUvKxaOAx6r/jFeu680fs35?=
X-MS-Exchange-AntiSpam-MessageData-1: hvwrMuiCMQXnGQ==
X-Exchange-RoutingPolicyChecked: I2NkpG0k2M+nnCxmG5pghOGINsSxp+SpZ37VdlrW3+WM8PRMxZmBxAIAF0lqa/z5khPsl/Vjow44JNES4q4khwwJ7jDIyu/kKurT/JFBrmQLhWLl3dr+k8Uc0Zi/u1j1Ydgc9i7MYau0cljGgC1ZFj2mmVgXiaxCKi/cFnU3TB+ikkRUg5Wkb6xU4ARdxZfyQHi+J4/RvfLC4JMLzYbntb0PLvtS9DEsq+Uq0IUW6eEesTxbRNdyydj5JGT1acZAjuMrHDR1QahtQZ134o8/xA4bKNmUceQg1mUhssJA2Dx8g94z4Pwg+iBTckVhFG5LV29/TPyNZ0H7LcqimfXsYA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8742b8ae-4511-4c59-10b8-08df6744cbf1
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6440.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 13:48:48.8305 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RNqpLM0VC4u+PPGQC9/KYBGLRKsXolk30tIYZ/NPDyOVgBbxQvJd7W2q9r2pCI6rMM435MqhjrvwijKSFGEHGi8buhgbCnw3FxNjgmlBMOzdRC3KEavY1qPF+rCfTpv5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB042933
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
> With the symbol based timing generator the BW of an MST stream is also
> calculated from the effective bpp of the LL symbol timings, for the TU
> of the local link and for the PBN of the payload. Do this in the MST TU
> computation, rejecting the bpp candidates whose LL symbol timings don't
> fit the timing generator.
>
> Reserve the SSC margin also for the local link when SSC may be used, as
> the Data M/N has to fit with the SSC spread too.
>
> Use the crtc_clock and crtc_hdisplay for the DSC slice count of the link
> config search, to match the slice config the stream is finally computed
> with. Calculate the PBN in 64 bit, as the effective bpp can be large.
>
> v8: Use the crtc_clock/crtc_hdisplay for the DSC slice count of the
>      MST/UHBR link config search, matching the final slice config
>      (Sashiko)
>      Do the PBN multiplication in 64 bit (Sashiko)
>      Split from the SST BW calculation patch (Chaitanya)
> v9: Reword the SSC margin description, the local link gets the margin
>      only if the symbol TG allows SSC (Sashiko)
>      Reject the bpp candidates whose effective data rate doesn't fit the
>      local link before computing the Data M/N, to avoid truncating it
>      (Sashiko)
>      Calculate the remote TU from the PBN in 64 bit, to avoid overflowing
>      the 20.12 fixed point PBN (Sashiko)
> v10: Drop the MST mode validation from the commit message, it is not changed
>      by the patch (Sashiko)
>
> Bspec: 68922
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_dp_mst.c | 112 +++++++++++++++++++++++-----
>   1 file changed, 92 insertions(+), 20 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/drm/i915/display/intel_dp_mst.c
> index 3ad105799684a9a6bd647bf305c9839c5d034933..a6f6186d0cd085e000400ea37cc4ec25b1e59b0a 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c
> @@ -176,22 +176,61 @@ static int intel_dp_mst_max_dpt_bpp(const struct intel_crtc_state *crtc_state,
>   			 mul_u32_u32(adjusted_mode->crtc_clock, 1030000));
>   }
>   
> -static int intel_dp_mst_bw_overhead(const struct intel_crtc_state *crtc_state,
> -				    bool ssc, int dsc_slice_count, int bpp_x16)
> +static unsigned long intel_dp_mst_bw_overhead_flags(const struct intel_crtc_state *crtc_state,
> +						    bool ssc)
>   {
> -	const struct drm_display_mode *adjusted_mode =
> -		&crtc_state->hw.adjusted_mode;
>   	unsigned long flags = DRM_DP_BW_OVERHEAD_MST;
>   
>   	flags |= ssc ? DRM_DP_BW_OVERHEAD_SSC_REF_CLK : 0;
>   	flags |= crtc_state->fec_enable ? DRM_DP_BW_OVERHEAD_FEC : 0;
>   
> +	return flags;
> +}
> +
> +static int intel_dp_mst_bw_overhead(const struct intel_crtc_state *crtc_state,
> +				    bool ssc, int dsc_slice_count, int bpp_x16)
> +{
> +	const struct drm_display_mode *adjusted_mode =
> +		&crtc_state->hw.adjusted_mode;
> +
>   	return intel_dp_link_bw_overhead(crtc_state->port_clock,
>   					 crtc_state->lane_count,
>   					 adjusted_mode->hdisplay,
>   					 dsc_slice_count,
>   					 bpp_x16,
> -					 flags);
> +					 intel_dp_mst_bw_overhead_flags(crtc_state, ssc));
> +}
> +
> +/*
> + * Get the bpp and the BW overhead to use for the BW calculations of a stream,
> + * accounting for the symbol based timing generator, if that is used. Returns
> + * -EINVAL if the stream doesn't fit the symbol based timing generator.
> + */
> +static int intel_dp_mst_bw_params(struct intel_dp *intel_dp,
> +				  const struct intel_connector *connector,
> +				  const struct intel_crtc_state *crtc_state,
> +				  bool ssc, int dsc_slice_count, int link_bpp_x16,
> +				  int *bw_bpp_x16, int *bw_overhead)
> +{
> +	const struct drm_display_mode *adjusted_mode =
> +		&crtc_state->hw.adjusted_mode;
> +	bool is_mst = intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST);
> +
> +	if (intel_dp_use_symbol_tg(connector, is_mst, intel_dp_is_uhbr(crtc_state)))
> +		return intel_dp_symbol_tg_bw_params(intel_dp,
> +						    adjusted_mode->crtc_hdisplay,
> +						    adjusted_mode->crtc_htotal,
> +						    link_bpp_x16, dsc_slice_count,
> +						    crtc_state->output_format,
> +						    intel_dp_is_uhbr(crtc_state),
> +						    intel_dp_mst_bw_overhead_flags(crtc_state, ssc),
> +						    bw_bpp_x16, bw_overhead);
> +
> +	*bw_bpp_x16 = link_bpp_x16;
> +	*bw_overhead = intel_dp_mst_bw_overhead(crtc_state, ssc, dsc_slice_count,
> +						link_bpp_x16);
> +
> +	return 0;
>   }
>   
>   static void intel_dp_mst_compute_m_n(const struct intel_crtc_state *crtc_state,
> @@ -221,7 +260,7 @@ static int intel_dp_mst_calc_pbn(int pixel_clock, int bpp_x16, int bw_overhead)
>   	 * TODO: Use drm_dp_calc_pbn_mode() instead, once it's converted
>   	 * to calculate PBN with the BW overhead passed to it.
>   	 */
> -	return DIV_ROUND_UP(effective_data_rate * 64, 54 * 1000);
> +	return DIV_ROUND_UP_ULL(mul_u32_u32(effective_data_rate, 64), 54 * 1000);
>   }
>   
>   static int intel_dp_mst_dsc_get_slice_count(const struct intel_connector *connector,
> @@ -232,8 +271,8 @@ static int intel_dp_mst_dsc_get_slice_count(const struct intel_connector *connec
>   	int num_joined_pipes = intel_crtc_num_joined_pipes(crtc_state);
>   
>   	return intel_dp_dsc_get_slice_count(connector,
> -					    adjusted_mode->clock,
> -					    adjusted_mode->hdisplay,
> +					    adjusted_mode->crtc_clock,
> +					    adjusted_mode->crtc_hdisplay,
>   					    num_joined_pipes);
>   }
>   
> @@ -325,8 +364,9 @@ int intel_dp_mtp_tu_compute_config(struct intel_atomic_state *state,
>   	drm_WARN_ON(display->drm, min_bpp_x16 % bpp_step_x16 || max_bpp_x16 % bpp_step_x16);
>   
>   	for (bpp_x16 = max_bpp_x16; bpp_x16 >= min_bpp_x16; bpp_x16 -= bpp_step_x16) {
> -		int local_bw_overhead;
> +		int local_bw_overhead, local_bw_bpp_x16;
>   		int link_bpp_x16;
> +		int ret;
>   
>   		drm_dbg_kms(display->drm, "Trying bpp " FXP_Q4_FMT "\n", FXP_Q4_ARGS(bpp_x16));
>   
> @@ -340,21 +380,47 @@ int intel_dp_mtp_tu_compute_config(struct intel_atomic_state *state,
>   			intel_dp_output_format_link_bpp_x16(crtc_state->output_format,
>   							    fxp_q4_to_int(bpp_x16));
>   
> -		local_bw_overhead = intel_dp_mst_bw_overhead(crtc_state,
> -							     false, dsc_slice_count, link_bpp_x16);
> +		/*
> +		 * With the symbol based timing generator the BW is calculated
> +		 * from the effective bpp of the LL symbol timings, and the
> +		 * candidate is rejected if these don't fit the timing generator.
> +		 */
> +		ret = intel_dp_mst_bw_params(intel_dp, connector, crtc_state, false,
> +					     dsc_slice_count, link_bpp_x16,
> +					     &local_bw_bpp_x16, &local_bw_overhead);
> +		if (ret) {
> +			drm_dbg_kms(display->drm,
> +				    "LL symbol timings don't fit with bpp " FXP_Q4_FMT "\n",
> +				    FXP_Q4_ARGS(bpp_x16));
> +			continue;
> +		}
> +
> +		/*
> +		 * Reject the candidate if the stream doesn't fit the local link,
> +		 * which also keeps the Data M/N computation from truncating.
> +		 */
> +		if (intel_dp_effective_data_rate(adjusted_mode->crtc_clock,
> +						 local_bw_bpp_x16,
> +						 local_bw_overhead) >
> +		    intel_dp_max_link_data_rate(intel_dp, crtc_state->port_clock,
> +						crtc_state->lane_count))
> +			continue;
>   
>   		intel_dp_mst_compute_m_n(crtc_state,
>   					 local_bw_overhead,
> -					 link_bpp_x16,
> +					 local_bw_bpp_x16,
>   					 &crtc_state->dp_m_n);
>   
>   		if (is_mst) {
> -			int remote_bw_overhead;
> -			int remote_tu;
> +			int remote_bw_overhead, remote_bw_bpp_x16;
> +			int remote_tu, remote_pbn;
>   			fixed20_12 pbn;
>   
> -			remote_bw_overhead = intel_dp_mst_bw_overhead(crtc_state,
> -								      true, dsc_slice_count, link_bpp_x16);
> +			ret = intel_dp_mst_bw_params(intel_dp, connector, crtc_state, true,
> +						     dsc_slice_count, link_bpp_x16,
> +						     &remote_bw_bpp_x16, &remote_bw_overhead);
> +			if (drm_WARN_ON(display->drm, ret))
> +				continue;
>   
>   			/*
>   			 * The TU size programmed to the HW determines which slots in
> @@ -370,10 +436,12 @@ int intel_dp_mtp_tu_compute_config(struct intel_atomic_state *state,
>   			 * crtc_state->dp_m_n.tu), provided that the driver doesn't
>   			 * enable SSC on the corresponding link.
>   			 */
> -			pbn.full = dfixed_const(intel_dp_mst_calc_pbn(adjusted_mode->crtc_clock,
> -								      link_bpp_x16,
> -								      remote_bw_overhead));
> -			remote_tu = DIV_ROUND_UP(pbn.full, mst_state->pbn_div.full);
> +			remote_pbn = intel_dp_mst_calc_pbn(adjusted_mode->crtc_clock,
> +							   remote_bw_bpp_x16,
> +							   remote_bw_overhead);
> +			/* The 20.12 fixed point PBN could overflow, so do the division in 64 bit */
> +			remote_tu = DIV_ROUND_UP_ULL((u64)remote_pbn << 12,
> +						     mst_state->pbn_div.full);
>   
>   			/*
>   			 * Aligning the TUs ensures that symbols consisting of multiple
> @@ -384,6 +452,10 @@ int intel_dp_mtp_tu_compute_config(struct intel_atomic_state *state,
>   			 */
>   			remote_tu = ALIGN(remote_tu, 4 / crtc_state->lane_count);
>   
> +			/* Doesn't fit the link, avoid overflowing the PBN below */
> +			if (remote_tu > mst_state->total_avail_slots)
> +				continue;
> +
>   			/*
>   			 * Also align PBNs accordingly, since MST core will derive its
>   			 * own copy of TU from the PBN in drm_dp_atomic_find_time_slots().
>
Changes look good to me:
Reviewed-by: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>


