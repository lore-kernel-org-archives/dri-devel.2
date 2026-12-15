Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F06606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FbZDgQcC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67F2E10E674;
	Tue, 15 Dec 2026 23:50:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A2FF10E674;
 Tue, 15 Dec 2026 23:50:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797378634; x=1828914634;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=mLRSFydErUCuwNJDvVp/MywLIFvOutdNUfTvIepvCAI=;
 b=FbZDgQcCu/MLjkBJtqy31bIhsbTp94AA/Igld628UBGmW1FEV1qCuMHX
 UbMoK5aVIPZzFjLDRHVtqymezpKICMkYLP3uENz05tnzNSH+GChY0L7Dk
 2Rswoaa+bAlGF8Rtod0w5sXdHQ+GGOzV+kUnzvRAHQiVHJluPZFWamXld
 kB+AKUgbxxIjOG6fyWlG9vuJzXhwPRXCjbV9j/QggZxlf5Woh0TcQ86X5
 Y3CyMHMxY6j4/4hlP8XH1JBen+LwruluNbJ2xYR4pG/+eMYNcLlRk3o3g
 Yu60dUwQeIYfpCcBpqB+Lm0SAuB3ELlxJS4dsWzIj+C+JbjJJ1JoFWxx5 Q==;
X-CSE-ConnectionGUID: UU/CyujOSbySxI03jX8Fbw==
X-CSE-MsgGUID: ecvfhYiySOej3bFdGkqMtg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="685529"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="685529"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 15:50:34 -0800
X-CSE-ConnectionGUID: CY5Oj6yZRsOpyenC56cZPA==
X-CSE-MsgGUID: P/j/9CmcRRKcCI24XbAR3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17651311"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 15:50:34 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:50:33 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 15:50:33 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.4) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:50:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vIyItChfE8ZEuK20cxxQY8cv2YClVCnwE/jwFDQmD6dmYKTZZtuMm8hkBNhn132+5KpuvbrA6kcF6G7uUCJ1+YKFoPNj4DWnLHsk59ufy+dy5anvLQzCeCkKg91AhVXBc+UMv6h88Y2ZIOIIEMGF9Zj7ODkpusj9NGnWWgJwNO0wJeSUKfYGrpGTLiHs+R7/PwFnjPGvbX9g6ACquZNhG+jVMzbiTT+8WegwpzAQzNiFQY8EFeiZbFggjFkh7g0YGFo7CTiW+R41eFwEIfxULyqy1G+YxDKn/VgR6gJVYhWzeygaXYm2C9ATUAMDBHnnvd2izf1Kvw4PE/EGoj2vww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dm1hcxiFzZy/HbAe94pRl5fMj7baoyp+l8sINu1mDYU=;
 b=n5rBe0ACaWXHwSPIjGlmccjqKLSUUqG6mka/U+ZajNbkLbeQUSkWbTpi/+ZAec0VC+LL+28QeZm9U+pcwuWJKf8PQpd//1/wjKYKLp3c6n3+ImeIE1zsnN880ggOlfDSZhi6nDWke0ecxzOktrFCnPei8ZIXwtg2p+FPI1jgLylReZzc50leRV/E5PR7ZlPYaKSKB0ceC05GfZzUdhka8eE3zmzNpeI/XEkLQXiDkw7wjWf4GWqRmw6d3wDSKVIJgw0zvbaGE16MYmA7jzHDc84QhwPlbR2pQ1kAhMxCeY+pyMfyOzX7kpn+o+2kBqrfJNrFITp1m0WovZLk9lOXIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by BY1PR11MB8007.namprd11.prod.outlook.com (2603:10b6:a03:525::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 23:50:30 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 23:50:30 +0000
Message-ID: <131fa2bd-d502-4b16-a0a5-1d1279afa03c@intel.com>
Date: Tue, 15 Dec 2026 15:50:28 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe/gsc: reload GSC FW after S3 when proxy init failed
To: Ward Vandewege <ward@jhvc.com>, <intel-xe@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, <julia.filipchuk@intel.com>,
 <matthew.brost@intel.com>, <thomas.hellstrom@linux.intel.com>,
 <rodrigo.vivi@intel.com>
References: <20261214001645.9875-1-ward@jhvc.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261214001645.9875-1-ward@jhvc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0189.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::14) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|BY1PR11MB8007:EE_
X-MS-Office365-Filtering-Correlation-Id: fddf3738-b4b6-4907-3655-08df5b06333d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|10067099003|261022105027099003|261028144727099003|261102123227099003|261021123027099003|261026140227099003|261021121427099003|261022075727099003|261026121527099003|261009223027099003|6133799003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: caL/vklkqLUwQym/0jCMj43la/s4mgkP63PO+bcJZAT+JnPdWJ5Wz3iEqlpKtPljumOo1u84aS0KBwVxGF3Vg5btSrTdSKLkQ1T2woPin9ZiDsRXGBwx59Njcdsw+YYJ8z/YXd2MbJQbkmKIbS1cWVPg3jwecFjiCkjqKL9qDv9pAiKO/0IIf5JRjk9EuOPdtdNb5A5cV63sJL1tJDkpUZMWXXSNIJB9ozQ78Qsdz/kp29uUJJnLYG5iUDJr/0/VYFtPwwci6CcYvOlnbWaoR3emQOX0jKW/WDwyHOO3QX3U3JJM/HzZlxnd+4+MyaWJlYVlmR66ryFUl77V05OAoSrGGW5cHsbaC6lKWL2yHrQ/t2LZDJI4VsEwhq2H4y9Mx2jEyjKnFFLi+u3Xe94OUlztZ+9UHttKFD6FA+hHZ/rXyEHxtf9gloGLKhAcHZzK6BqbnCJDVV22eh8vjUFGbq/6cnndGF6gLZrAP01NYUF8W4TpVaV0rp44F9XjtihqqpXddReHHrzOyhFfKDFjjhht/vMrG0kdbc6aTb4erhe7W/q6ZQHaDOgv5Fgh5kVOZ0h4qJFwWL8HqUlLk66DDtkboY7p/bptZ7cd36nb/liI/37q+5WNcqRssqM3Zty3
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261009223027099003)(6133799003)(5023799004)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dlIvSkdwaDB0MFErRmJVSzFlRVdBRERycE8rcklGSVZ2MC94bFlRSDNRejF2?=
 =?utf-8?B?ZFNJTlFabkhaSFhQQ2dWaWdjZ0k0VWxmVzVrMzFCcUxyQ1NGa1YrT0xWOEc3?=
 =?utf-8?B?WDM3ODZ3dFYxbmwrM2hTczFVR1EyNyt0RzBmcSs0UFhLend2UE4rc1dpaVdz?=
 =?utf-8?B?eWRqREhRblFFYUJ5MnpwWmpFKyswNnFhV3ozaG41c1hVNnFFcXExZ1lmYzRz?=
 =?utf-8?B?LzJ0R2c2OUh4NitTWEpvMTRjbjlUaFNtMitPVzZraDFIaTltSjlYM21RSVJM?=
 =?utf-8?B?b2dkdjk0eUFxbGJnbWpUaS9LNUEwR3kzVnA4MVE3bkpoZU92VHlleGtjQ1o2?=
 =?utf-8?B?ZzRWRVZVQlBzT0o2VDV1RFlydnFhNnBIcHRTNHhHZUVmMHFMUE52T0w1a3FY?=
 =?utf-8?B?Y3lmOUdPQTRzOTByNHdkQkcra3FpenpObEVOdWlraURrV3VEYWJTQXhNMVJD?=
 =?utf-8?B?LzVmeXlFQjJ1YzhsdEsrN3R2ZEZQUWhmSzRJcU1yOC9OaElmZU85Y0Z2VjNy?=
 =?utf-8?B?ZzVzV2xhY3E0T0NWQVpNaWxjK1ExR2NOdStpcXpyR0lYQ21McVFGSmQxbHZq?=
 =?utf-8?B?MjFNelpkd1kzREVjM2JYampNRUQxS21PTFFjS3ltV3JYcTU3c0NCd1ZPODFZ?=
 =?utf-8?B?UEtrNzlDMnhHV013SnNuQUtwV2svN1VkUWtYbGVwS1JrdlMyUXJKZ1JOZ0hK?=
 =?utf-8?B?VVFydURmNjE0U25qQU1FZndhSGNmKytaemtidFFWSGJmZitIaGRrREFjK1dX?=
 =?utf-8?B?ajhoMTRFU045L28ycjlQcWRIN1Y0NXNSUHJ2dmRHMFhnWUFicnU4VnlFSkwx?=
 =?utf-8?B?U3Q4alcvUFRJRGdlZDFRay95ZnBQb3phZWc2Z3JrczBZY0VXZHpxYnRuRXYr?=
 =?utf-8?B?bWcydkttbUNOZUlJTFJoWnYvWGp3VzcxbExqMVQ5QlMwem51cXpuWmRHN2JJ?=
 =?utf-8?B?bkY2L0FySTV4VVZCODRmanFyYWdZLzRRVUttcmdVQWs5Z0ZEdHRkWHNtQzQr?=
 =?utf-8?B?TFZPeWMweDZrWFJBU1ZnbTZRWVBKbTJqNEpVZVpIeVFuaDN1bVFDOXdxUW1n?=
 =?utf-8?B?MnRPNUNGdGs0ZGxHdlVGWXNGU0s3dzRCRUQ4eUlmV0xtdExTSko0ZTZCRjBC?=
 =?utf-8?B?S1VXV2J6L24yazJYK1FYV0E0R05sQ1QxL2pmdHBsRkdxUWI3Mi9EazZXU0RT?=
 =?utf-8?B?QUNLZzczMzlYbjIycGNTZEhTdlY2Y0NrSytDMXMxc2M4UjVOZ0R5Z1c1bDl2?=
 =?utf-8?B?VXVFU1krOG4zb2ZCNE8rWUYrd3JJemN3YjZMMWJONTZOTkw1WGVWeUg5N0Mr?=
 =?utf-8?B?RWZYbTN4ZzE4d3UwWGhvVStYTkxRd3RKeE5HVFdQenRmWlhpNWJaU0Q0ZUg4?=
 =?utf-8?B?ZkxVd1dZODhzMTdCVTBKZDc0QWpLS2E0K1NtL0ZYNnRHamY0VTlyQURVd0R4?=
 =?utf-8?B?VzlFMStxSDFIbFJ6TXdCbDFHZGJvTmFRbFVBMW45dWQrME50TGxuNHU5YWJP?=
 =?utf-8?B?azZHU25xc3R3M0VvNzdsUWlzVllzM09TTEpnb2hGSkxtYzlYdStyRjBvVjV0?=
 =?utf-8?B?ZXhvOFpXL1ZCalJMK2piM2RJZWp3NHFkejRLSjQ2R2JSaDJ4ZHJxZHd5Vk1G?=
 =?utf-8?B?aHJCOHF1YlBiR05md2tic0Vydzgzdy9URkhzNzJ6SkVLWXdxd1ZOa1FtLzlx?=
 =?utf-8?B?elBFK01FNWxIdHMxakY3VkZCN29kQy83L0syTnlYQTZxVWd4ckVSbjA3d1U4?=
 =?utf-8?B?RWFnc25uMnBSNHl5b0FCeng0bG81bFE4aXRiTlpXN0c0QS9XcDM1d3d0S3ZP?=
 =?utf-8?B?U1k5ckRYeVowejVaUVN1R3ZEWnJwaUhubVdXWmVLeFo4MFJWWjNRQXR6WFJS?=
 =?utf-8?B?TndCcVN6QXhqanNHZEdMbHV6M3J2UmxwVlZhUG5UcDhkQUtLejM2aThXTXVk?=
 =?utf-8?B?L01wY01ZVjMyUjZvMXRvMUQ2WnEzS0dJVDV5b3hmd0pQTDdkRXZZTVN0NjFR?=
 =?utf-8?B?NFZsN1ZyeVNGOHl6MWdXdDYrVUMyK1RYK0QwY2Ixd2VqVVdoUWxNYTNRWlMz?=
 =?utf-8?B?TzM4VkU4QStqNW82Z3Z3dUsyaDZORnZkQ3QxT0NndVBNejRpa3JCSlJ3VWIv?=
 =?utf-8?B?cm5PMC8rWlhHQ2tlT2g1SDkxbDhveE1hTlRBM0NoQjE4UFZ1V3pOUEFJVWZH?=
 =?utf-8?B?Y29MVGthWXZHRGJpU0pzaVJEOUlIRkhGQUl1NXNQa1VtblpFTVhYQVlnMnIy?=
 =?utf-8?B?RTdpTVVMYVY5VFpSN0laQ3FVNlVHV3Zzb3JtZDU2S0NWdElNTkhiVThqMGNy?=
 =?utf-8?B?SkIxWDFiWGU0dTNMbU9Sb1BKc1FxUmRWYkZEVTZnUWlvY0JJcUZhOEFtRGdl?=
 =?utf-8?Q?XnbGRtV5kM+7lWNw=3D?=
X-Exchange-RoutingPolicyChecked: YOY7iylA1DQ9N4Hy29pat7clx8d3JuKVN9U0VRhxGzXU3Mpm1TNj//d1P+HvurM5ODy9xmOm2xKBgGmAYXjIQXoN8bApEBMcqzCpiXpx64S2dc1glih1WhSl3cm58yc4mxL7Tk1GSxc6noazr1v3i2FnpI8sreQ7NUXKui62K43yme3Fd349tiDjndGGyxcMCPy8Vh3m7p+nJIbST1Z4x2pHanfFeI9Fz+tDL1jxvxolBVQE9K72ejsaeLT4sNUoOEwUYrsBLryVVLlmluso4VuVE1BPqOZRIcP7YvcCuF+RvEdHS65Ofe5SU8/nIUgE2WGpOWmMx9YxH9grlMfpCQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: fddf3738-b4b6-4907-3655-08df5b06333d
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 23:50:30.0351 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SWY5nv20G0SywwScRCtmxlJsGd7d/vBmUGjiykXYm+KJOg41cVWe5oM5GSrukNOMf9iIHmNuRRgpcbSFj54QcBTIy7mF5AeS6Tvn9k+xpTk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR11MB8007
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/13/2026 4:16 PM, Ward Vandewege wrote:
> On Meteor Lake, media GT1 requires GSC firmware to be loaded in hardware
> for MC6 (gt-c6) entry. When GSC proxy initialization fails on boot (e.g.,
> missing mei_gsc_proxy, unbound MEI, passthrough, or firmware-disabled
> Intel ME), gsc_work() marks &gsc->fw as XE_UC_FIRMWARE_LOAD_FAIL.
>
> Unlike lighter GT resets or D3hot, ACPI S3 (deep) powers down the media
> tile on iGPUs and resets GSC hardware (HECI1 FWSTS1 returns to 0). On
> resume, xe_gsc_load_start() currently returns early on
> xe_uc_fw_is_in_error_state(&gsc->fw), leaving media GT1 pinned in gt-c0
> (0% gt-c6) and preventing CPU package C-states deeper than PC2.
>
> Track proxy initialization failure separately in gsc->proxy.init_failed
> (checking gsc->proxy.component under gsc->proxy.mutex via
> xe_gsc_proxy_component_bound()). When gsc->fw is in error solely due to
> a prior proxy failure and HECI1 FWSTS1 reports that the GSC hardware is
> back in reset, allow xe_gsc_load_start() to reload GSC firmware while
> skipping another 20s proxy bind wait unless the MEI proxy component has
> bound. Update the stale comment in xe_gsc_load_start() accordingly.
>
> Fixes: 2160f6f6e3cf ("drm/xe/gsc: Do not attempt to load the GSC multiple times")
> Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9965
> Signed-off-by: Ward Vandewege <ward@jhvc.com>
> ---
> Tested on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
> NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles, restoring
> GT1 gt-c6 (~100%) and PC8 (~75-76%).
>
> Note: An AI coding assistant was used to assist with source analysis and
> drafting; all drm-tip builds, S3 cycles, and hardware measurements were
> run and verified on physical hardware by the author.
>
>   drivers/gpu/drm/xe/xe_gsc.c       | 37 ++++++++++++++++++++++++-------
>   drivers/gpu/drm/xe/xe_gsc_proxy.c | 11 +++++++++
>   drivers/gpu/drm/xe/xe_gsc_proxy.h |  1 +
>   drivers/gpu/drm/xe/xe_gsc_types.h |  2 ++
>   4 files changed, 43 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
> index 8edb8cee3cbd..1b156a89524c 100644
> --- a/drivers/gpu/drm/xe/xe_gsc.c
> +++ b/drivers/gpu/drm/xe/xe_gsc.c
> @@ -187,6 +187,14 @@ static int gsc_fw_is_loaded(struct xe_gt *gt)
>   			      HECI1_FWSTS1_INIT_COMPLETE;
>   }
>   
> +static bool gsc_fw_is_in_reset(struct xe_gt *gt)
> +{
> +	u32 fwsts1 = xe_mmio_read32(&gt->mmio, HECI_FWSTS1(MTL_GSC_HECI1_BASE));
> +
> +	return REG_FIELD_GET(HECI1_FWSTS1_CURRENT_STATE, fwsts1) ==
> +	       HECI1_FWSTS1_CURRENT_STATE_RESET;
> +}
> +
>   static int gsc_fw_wait(struct xe_gt *gt)
>   {
>   	/*
> @@ -299,10 +307,19 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
>   	if (xe_huc_is_authenticated(&gt->uc.huc, XE_HUC_AUTH_VIA_GUC))
>   		xe_huc_auth(&gt->uc.huc, XE_HUC_AUTH_VIA_GSC);
>   
> +	if (gsc->proxy.init_failed && !xe_gsc_proxy_component_bound(gsc)) {

Anything that can cause a proxy init failure is very unlikely to be 
fixed by an S3 cycle, so IMO we should just not re-attempt the 
proxy_init after a failure and the xe_gsc_proxy_component_bound() check 
should be dropped from here. More on that check below.

> +		xe_gt_info(gt,
> +			   "GSC FW reloaded without proxy (previous proxy init failed)\n");
> +		return -ENODEV;
> +	}
> +
>   	ret = xe_gsc_proxy_start(gsc);
> -	if (ret)
> +	if (ret) {
> +		gsc->proxy.init_failed = true;
>   		return ret;
> +	}
>   
> +	gsc->proxy.init_failed = false;

This can be dropped if we never re-attempt the init

>   	xe_gt_dbg(gt, "GSC proxy init completed\n");
>   
>   	return 0;
> @@ -518,15 +535,19 @@ void xe_gsc_load_start(struct xe_gsc *gsc)
>   		return;
>   
>   	/*
> -	 * The GSC HW is only reset by driver FLR or D3cold entry. We don't
> -	 * support the former at runtime, while the latter is only supported on
> -	 * DGFX, for which we don't support GSC. Therefore, if GSC failed to
> -	 * load previously there is no need to try again because the HW is
> -	 * stuck in the error state.
> +	 * On iGPUs, the GSC HW survives GT resets and D3hot, and at runtime is
> +	 * only reset by driver FLR or ACPI S3 (D3cold is only supported on DGFX,
> +	 * for which we don't support GSC). If GSC failed to load previously,
> +	 * only retry when it failed solely at proxy init and the HW is back in
> +	 * reset (e.g., after S3 resume) so media GT can re-enter MC6.
>   	 */
>   	xe_assert(xe, !IS_DGFX(xe));
> -	if (xe_uc_fw_is_in_error_state(&gsc->fw))
> -		return;
> +	if (xe_uc_fw_is_in_error_state(&gsc->fw)) {
> +		if (!gsc->proxy.init_failed || !gsc_fw_is_in_reset(gt))
> +			return;
> +
> +		xe_uc_fw_sanitize(&gsc->fw);
> +	}
>   
>   	/* GSC FW survives GT reset and D3Hot */
>   	if (gsc_fw_is_loaded(gt)) {
> diff --git a/drivers/gpu/drm/xe/xe_gsc_proxy.c b/drivers/gpu/drm/xe/xe_gsc_proxy.c
> index 707db650a2ae..8559ba4e5ca0 100644
> --- a/drivers/gpu/drm/xe/xe_gsc_proxy.c
> +++ b/drivers/gpu/drm/xe/xe_gsc_proxy.c
> @@ -322,6 +322,17 @@ static int proxy_query(struct xe_gsc *gsc)
>   	return ret < 0 ? ret : 0;
>   }
>   
> +bool xe_gsc_proxy_component_bound(struct xe_gsc *gsc)
> +{
> +	bool bound;
> +
> +	mutex_lock(&gsc->proxy.mutex);
> +	bound = !!gsc->proxy.component;
> +	mutex_unlock(&gsc->proxy.mutex);

This is not 100% reliable, because the component can be unbound 
immediately after the mutex_unlock call (although that's unlikely). 
However as mentioned above we can just get rid of this function entirely.

Daniele

> +
> +	return bound;
> +}
> +
>   int xe_gsc_proxy_request_handler(struct xe_gsc *gsc)
>   {
>   	struct xe_gt *gt = gsc_to_gt(gsc);
> diff --git a/drivers/gpu/drm/xe/xe_gsc_proxy.h b/drivers/gpu/drm/xe/xe_gsc_proxy.h
> index 765602221dbc..0e8d86b159e1 100644
> --- a/drivers/gpu/drm/xe/xe_gsc_proxy.h
> +++ b/drivers/gpu/drm/xe/xe_gsc_proxy.h
> @@ -15,6 +15,7 @@ bool xe_gsc_proxy_init_done(struct xe_gsc *gsc);
>   int xe_gsc_wait_for_proxy_init_done(struct xe_gsc *gsc);
>   int xe_gsc_proxy_start(struct xe_gsc *gsc);
>   
> +bool xe_gsc_proxy_component_bound(struct xe_gsc *gsc);
>   int xe_gsc_proxy_request_handler(struct xe_gsc *gsc);
>   void xe_gsc_proxy_irq_handler(struct xe_gsc *gsc, u32 iir);
>   
> diff --git a/drivers/gpu/drm/xe/xe_gsc_types.h b/drivers/gpu/drm/xe/xe_gsc_types.h
> index 5aaa2a75861f..8cde8ad17712 100644
> --- a/drivers/gpu/drm/xe/xe_gsc_types.h
> +++ b/drivers/gpu/drm/xe/xe_gsc_types.h
> @@ -60,6 +60,8 @@ struct xe_gsc {
>   		bool component_added;
>   		/** @proxy.started: whether the proxy has been started */
>   		bool started;
> +		/** @proxy.init_failed: whether proxy init previously failed */
> +		bool init_failed;
>   		/** @proxy.bo: object to store message to and from the GSC */
>   		struct xe_bo *bo;
>   		/** @proxy.to_gsc: map of the memory used to send messages to the GSC */

