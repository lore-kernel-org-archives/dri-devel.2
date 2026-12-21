Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF8B606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:01:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZvVnPb6E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4366310F565;
	Mon, 21 Dec 2026 17:01:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62A3510ECF8;
 Mon, 21 Dec 2026 17:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797872466; x=1829408466;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=XpZ+1ppLH3AE9AkTo4Ys4DJKqbsuV3zakjFMa2XvbUU=;
 b=ZvVnPb6E+kZSq4KM2UiM4kFBZOnIjTNYlxORkQXlWHD1dP6c0Ls5FoxT
 rC1Msj1fwBEPFnA1pHZ8JRWoVgcY0qcXjje00lv1C/37EDFhb8JjBKy6M
 3IVfeVQX2RmoO2Cygyn8Tr57i8acFY79TNsnKP4RbBTba3op6Nr09Nh7I
 Bpf+0uE/9yK/apCbK6LKkpyVSV6cqEMRkEcwPbML5LZGbXO4XeJROiBvs
 BKZKWqymUO2+00cbcLl15qBjLjm2g8YQUroGuhWBTW0EJIcvSHiUouTGz
 q29dFVIQ5q7uyJirawj0U73mmUcHzCyWYzpxpGjIJZbwuvK7XNpds+9ut A==;
X-CSE-ConnectionGUID: GPkifvlmTd6yxp5yLuHbMg==
X-CSE-MsgGUID: UjDP577lSZ2PBx5yUEkFxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6890482"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6890482"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 08:59:48 -0800
X-CSE-ConnectionGUID: EVd5z2ARRbS9Ud46QDVS5A==
X-CSE-MsgGUID: pSY0NepvQPi/QQycL41uPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19332505"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 08:59:47 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 08:59:46 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 08:59:46 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.55) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 08:59:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Djvz8Qfow2tNQNyIrAVzm9RqbdHga/sCfmJsxz71fRYd8BjWjKjLHAAI706mnxEiTETaESL5m+sQk3PWaagmmdvUNt/EPilEKqHT7Rytjbb8nb9NnIdiblsI9aISaWPntZy9iuHbe+qE4voiIV0gB9GLNUpv+rFmWvV4gA6ywOUoFDqpyMV1bi7fQtAnHL/UfocX3uNw1S0buHIDyavNWsjIY2gzhTwndLmASk2zzof/S6WopgsGZd2Y7jnzDjF2liydrZ6ycK5Ih3ZTEIxJBLVR2KEcXDqwDoRyl3M4rTEw3ckNy9jHJOw+GvYuJfM8F8cVC+bfJCKv++P1xzygJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XpZ+1ppLH3AE9AkTo4Ys4DJKqbsuV3zakjFMa2XvbUU=;
 b=YUsoVjkY/8FOp1Eh01qSj0gxi7KyHRTTqXpBHra12N84s9aBnMsZcoKvSPMPCrWyuM+BdSMAuhgcL0K9JQrSXoN/q/9Ujuy1ovLzFbB0UXJnMSbj35S28xUX84Ovdz8jl38wFu5dFCoBUbrzV9QBhl3EP0YJz7xeZV3B/42RxmMgYPBE7AO8Q6B5bEOiDngAV47MZA+8Ahqwx0Oe5A2RuXEfpLd9a3RJw35fFo5K2yJjMuPE2rgb+aNsBB6tMHpQJ62I/gpq7i5QIo9ZdIx7sJ2etMNwOE8emlBvbtBCjzlEW5teKVlL8cblVny1sbc24DA0wMShnqPpWrlm/49TcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8) by CH9PR11MB9926.namprd11.prod.outlook.com
 (2603:10b6:610:341::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 16:59:43 +0000
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f]) by LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 16:59:43 +0000
Message-ID: <551dfd64-fd35-4e0f-b899-e6256449e5a7@intel.com>
Date: Mon, 21 Dec 2026 08:59:41 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/i915/gsc: re-enable GSCCS idle messaging on reset
 and S3 resume
To: Ward Vandewege <ward@jhvc.com>, <intel-gfx@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, <badal.nilawar@intel.com>,
 <daniele.ceraolospurio@intel.com>, <rodrigo.vivi@intel.com>,
 <joonas.lahtinen@linux.intel.com>, <tursulin@ursulin.net>,
 <uma.shankar@intel.com>
References: <20261219151606.6528-1-ward@jhvc.com>
Content-Language: en-US
From: "Belgaumkar, Vinay" <vinay.belgaumkar@intel.com>
In-Reply-To: <20261219151606.6528-1-ward@jhvc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY3PR05CA0015.namprd05.prod.outlook.com
 (2603:10b6:a03:254::20) To LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB183078:EE_|CH9PR11MB9926:EE_
X-MS-Office365-Filtering-Correlation-Id: e63c46d7-8384-4feb-b5da-08df5f83cf5c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|10067099003|6133799003|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261009223027099003|261022105027099003|261022075727099003|261021121427099003|261102123227099003|261102130727099003|56012099006|5023799004|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: 3EW/ch0GAMJ2btCKJIlhidY6K9r5xeiOjmReNmBDYoV5fByxOYHPISPOea2+JlBPhhtUfExYnsPTA0HqY5SuBhQ+8o53lEzhfjx98p6svAPZ3meMvyADn51VAcv1JBIMKyCg3M1/NaGdXLrcWmB0Wy3qTuFGUyq1b9K3K11GChvyaieLYel9sso1C0fOQFk7Edjac6sUQfAqBIy10oIYKxbwIby35IoV602x8hzz+WP13wO86xIbpDZ1HxqWOB21btrMWp8R67g13a+jE5dTPj72KZBYbopsmEG4NCDRCWGbkR5HWbABgQb7iA0ug+PcsZlCSZ1eRRDrhoHglERIO7M6X7If7Bw7WhiiKeqeiQddAdBgw73sbdtilUsmXNuoYsp7JVMEO3HNrrt8Oj0LUY+Sr4f5+0v7uwaSaIkRrUfwjFZjNZS0f1fLdnLlpIwmzyrLwdLw2l64XtOTcgjPbCh337YnnpkBbexygBhm6IlCdYn5UUrygG3Fw03IDwjXOwDI39qhJ0NBQZh1XA01W0QUE619asrhN4+PAhujI0hOX6MnZTd7nUaoAOWMIzGwCZP7nxwhS4ambTOBzgs+H5Fk1eZ1u0+yvKExCtmYXyf+3FgRST723//Gwo2qsMBL
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB183078.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(10067099003)(6133799003)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261009223027099003)(261022105027099003)(261022075727099003)(261021121427099003)(261102123227099003)(261102130727099003)(56012099006)(5023799004)(11063799006)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cVc3aXJCVEFKbG8vcFhQSFB2N1puRVZqSzFKelRpa1YzaTg4K29MRDlDemtU?=
 =?utf-8?B?bHVRaERFMm1BTlZsdGRDTFRuQmFVNXB2T3UvUGtKQjRIYkdRSjd0cFVoNXFi?=
 =?utf-8?B?Sm9JQ3hDbUQvekVMd1BRTnZ6UVNwc2F4a1c5N1EwNkl5OUxSRWh5ajJRd3F6?=
 =?utf-8?B?VWxjTHFXQTU4YVpWMlo5bTZSYXlVeWJHakRFcks0UUJjT1dETWk3LzR6OXRM?=
 =?utf-8?B?V3BBdHZ6T0U2VHM4ZWcxYytmVUM0SWYxQmpMSEZ1aUhwRlJGRyt6WExVcmlv?=
 =?utf-8?B?UGo1cmxBTEpKUTN2NWx6WlpLcTljTFp6TXp2MmlYbm1ERUxHdWhhRUdib2Vl?=
 =?utf-8?B?M3IvNGEyZVR5dVZYZnhKOG42RTZ3Vkdaa2ZVVVp3U0JCYUxEV0lhSnNCdm5F?=
 =?utf-8?B?eWR1MFlUSVQ4QVZzUm5yTEZ4Rko5elBQMjl2WlpzWDd5ZG5LS1Znb2JmcW50?=
 =?utf-8?B?S0xzYUMwRjZlR3kzYnRuZ2tnT0FySHZ4ejBzY1YzOUhUdGVNUVdydG5NV1ZG?=
 =?utf-8?B?NmhQZTR5SzJZNnpYR3l4eDhkS3lWQllKTEJXb2htWTR3TEppVmxXdUVkRDJa?=
 =?utf-8?B?b0hzdkM4UHRsZmRKSEZOZXF2K2JKT29OVCtkOEo0c3VCanVLa0RxSFNPUUJa?=
 =?utf-8?B?ZE1acXI2ZHc1WitqMUI5VnRibGNWMlRHdEpucHdhd0cyTVJRVkFxWG5LQW00?=
 =?utf-8?B?OUUveWNiN2dweHIrTzN1RVBJMGM3V3JwZ0hTOFFxdko0cnJnRWkrckdneklJ?=
 =?utf-8?B?dTRKUE5TaEx4Q014M1RKL1FaSGY3ajJHLytKanJleGVRcisyZm9LcmovcUNQ?=
 =?utf-8?B?d1RZZkdWZXNiek9rbWU0TkJPbjE4Z3IrZUlvMjdOb0xqdGdraTA0bXM4VFpU?=
 =?utf-8?B?aDRUTkU2SlhvL2NJVG9SS1E0bGtLN2R3UWh0Q1p0RnFTd284ZlhHWnRSWWRj?=
 =?utf-8?B?UXU3NTl3aUhSM24rM3BJbWFUaG5BRFdpbURhSktwRllPNE1OVFNiZ0pWNXpn?=
 =?utf-8?B?MCsrZSswQ2ZzeVl1ancxTUJycTl2Znh2c2gxU3hiNmN3Q1dTcjc0ZjRSQ21m?=
 =?utf-8?B?a09id2R1M0lpTk40RUNJczY3RDVKSm5SU3VxZm9DUk9aMlY3NVFEb24rdlNi?=
 =?utf-8?B?YjNoOFdKMnA4MGs5dmh6cHlIRFBrbzYzVFBudDgyV0pCdjljREU0bjNmblpF?=
 =?utf-8?B?YWJaVGxIdCs4bTNlQXhCYnhlQ1VJdStVL3R5ZDRuN1RteHhRdlVoWjViN0oz?=
 =?utf-8?B?RUV2UGpLdldJRE53L1VyS1VhaDdHMCtqTjQ2T0tRakt1T1RqMVlqb0hxaWxo?=
 =?utf-8?B?YklTSUwwK0o2R3lBWDRhSEc2OHhvU0pNV1Uxb0k3NHJQMVZSMXJIZXVEYWZQ?=
 =?utf-8?B?ZXBoYnN5VlFYd3IybEdvUkxCTXBpQ0lJcXYvSVlpQUhEK0w0TG9iNjNSTlNu?=
 =?utf-8?B?TmIveS9WUGREc2hLWmlySmVVMW9nRUJ0NmY1SzJObXRKZ0dOcWNuQyt3VFh4?=
 =?utf-8?B?MDhVZTJFR3F4N28xc2FXMmlHanYyNlJ4emNsOGtCTWhLaWpKL1c1djRHbE9r?=
 =?utf-8?B?U1BrMDRUSXYzRHFKQ3lMUE9nTlJWNHNYM3A0Nm96ZlhoSStlVG9SREF1VmlZ?=
 =?utf-8?B?SWs3U3RFUllXV1ZCK2M5U3M1TWFGVWlhZ0RNdVZUbjdYeEk1Qk5LRllCa3k4?=
 =?utf-8?B?QzJuQk5NQjJlRmx5bHdEZW42VzVNbE5sM1hLTEV3Rm9ESFlpd3BiZFh3b2Nz?=
 =?utf-8?B?UmZvMzJaNFZlTU8wUEhmMDlFeUJqZjIrZW5KaXg4R2k4Yldma3dSdVhZcnpB?=
 =?utf-8?B?SkNqbHc0SDVKY2dTcnhJcGc5WHRuaklpSTIyNU9TTkVGaWdiM2VCM052d3c5?=
 =?utf-8?B?aEVXSXVjWmM3RDMvNXh2UExCNVROUktlZFZ6YlJnUHNWbjlRVDAvWWRDQ2d0?=
 =?utf-8?B?SHVoWGNNNjZNOFJadW5aTzRudUcxMjlJYVFnMDllSElwM1VDUjNVYUk0K29w?=
 =?utf-8?B?MTdIY0ZHZWNRZGo5VkdVdWJ0Y1pwakxIdlBOVXhFclZjRUkrT04yUVQ5NVV1?=
 =?utf-8?B?VGJWeFh3cVJXQ1p6aldpUHZLZXJJdmc2ckVlakppeGcxZGd3bWE4aU9jQVVx?=
 =?utf-8?B?RHVPV0l6cjhoRXljeDBqdjl5RTBGZXFPZ0hhNzQvOUl6Y3JkYjhINjdXNFdr?=
 =?utf-8?B?VldZeFByREZRczdpK2pwcXJlZW5GRmc2U1ZSV0U5SmJ5VVRISGFld3lLMlJv?=
 =?utf-8?B?RDZpOFRvTVQxbG5NMTcyNktuTzRKUHpQT3ZQNnUwMGdBSG5EenYrOW5YMDNQ?=
 =?utf-8?B?VVRQdndFdk9WUFhGSGlCWXhTNHd4b1pTa0dSWFV1QnN2S0lVRHBNS0FobTda?=
 =?utf-8?Q?q9PLhQdjA8w40Vys=3D?=
X-Exchange-RoutingPolicyChecked: kSU/sjt/RBRYm3EP6Hu7aT9O84AZ1kxAt0gegsXK5c8Q1Ji2sxBnU0ibQzIMO8yO61C5f+XZzKGShDzODz1bt8+6O2x7KnCIajkbwsXo6PxG0sKXsCuhw1b/zgTiKeQq3iQw019Ttyu5aQIjDlRElJhlAWr5wnk5aJ382jRNbzOa+dR0srZeIRkg3/o4a/41H8RB05nHE06O3G5tiw07yC/lGCbRIFwBG/xmwUpTRE8+Zo8PTqm1MtX047qN1XfPOIziEJ0voYVwYCMYAP3NK3kDbRH9sTPDS3xOG7CIrR2KuT3sAPV9VOKFOAvI7P3V9sfpHUg6hmE4yQ/ymWqqIQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: e63c46d7-8384-4feb-b5da-08df5f83cf5c
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB183078.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 16:59:43.5870 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H9JHIrSTWg4FA/NRb0bt+CwpwT1k1dIPdc1W8DM8SZctt/QmpVCaCCXu45DFWl2iqvVIDQuZ65bglMC0U8DaKy8k8CEPcL82AsSSWCO3QRE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR11MB9926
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


On 12/19/2026 7:16 AM, Ward Vandewege wrote:
> On platforms with MEDIA_VER >= 13 (e.g., Meteor Lake), GSCCS idle
> messaging must be enabled (clearing IDLE_MSG_DISABLE in
> RC_PSMI_CTRL_GSCCS) and the hysteresis programmed (PWRCTX_MAXCNT_GSCCS =
> 0xA, 5 us per spec) so the GSC command streamer can signal idle and allow
> the media GT to enter RC6/MC6.
>
> Currently intel_gsc_idle_msg_enable() writes these two registers only
> once from intel_engine_init__pm() during driver probe. Across a GT reset
> or ACPI S3 resume, the registers revert to their hardware reset defaults
> (IDLE_MSG_DISABLE=1), leaving the media GT stuck at 0% RC6 and blocking
> deep CPU package C-states (regardless of whether Intel ME is enabled or
> disabled).
>
> Export intel_gsc_idle_msg_enable() and call it from intel_engine_resume()
> as well so both registers are re-programmed on GT reset and S3 resume.
>
> Fixes: 67b5655b2e71 ("drm/i915/mtl: Enable Idle Messaging for GSC CS")
> Cc: stable@vger.kernel.org
> Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18084
> Signed-off-by: Ward Vandewege <ward@jhvc.com>
> ---
> v2:
> - Keep intel_gsc_idle_msg_enable() in intel_engine_pm.c instead of moving
>    it to engine_fake_wa_init(), make it non-static, and call it from
>    intel_engine_resume() as well (Vinay).
>
> Tested v2 on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
> NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles: GT1
> RC6 ~100% and CPU PC8 ~70-77% after both resumes.
>
> Note: My address is not yet on the CI allowlist, so Patchwork will not
> auto-trigger CI; a manual retest from a Patchwork project owner would be
> appreciated once v2 looks good.
>
> Note: An AI coding assistant was used to assist with source analysis and
> drafting; all drm-tip builds, S3 cycles, and hardware measurements were
> run and verified on physical hardware by the author.
>
>   drivers/gpu/drm/i915/gt/intel_engine_cs.c | 1 +
>   drivers/gpu/drm/i915/gt/intel_engine_pm.c | 2 +-
>   drivers/gpu/drm/i915/gt/intel_engine_pm.h | 1 +
>   3 files changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/gt/intel_engine_cs.c b/drivers/gpu/drm/i915/gt/intel_engine_cs.c
> index 7d0bcf64165b..be9bb63879db 100644
> --- a/drivers/gpu/drm/i915/gt/intel_engine_cs.c
> +++ b/drivers/gpu/drm/i915/gt/intel_engine_cs.c
> @@ -1574,6 +1574,7 @@ int intel_engine_resume(struct intel_engine_cs *engine)
>   {
>   	intel_engine_apply_workarounds(engine);
>   	intel_engine_apply_whitelist(engine);
> +	intel_gsc_idle_msg_enable(engine);
>   
>   	return engine->resume(engine);
>   }
> diff --git a/drivers/gpu/drm/i915/gt/intel_engine_pm.c b/drivers/gpu/drm/i915/gt/intel_engine_pm.c
> index 26196a57041e..74b810f07837 100644
> --- a/drivers/gpu/drm/i915/gt/intel_engine_pm.c
> +++ b/drivers/gpu/drm/i915/gt/intel_engine_pm.c
> @@ -17,7 +17,7 @@
>   #include "shmem_utils.h"
>   #include "intel_gt_regs.h"
>   
> -static void intel_gsc_idle_msg_enable(struct intel_engine_cs *engine)
> +void intel_gsc_idle_msg_enable(struct intel_engine_cs *engine)
>   {
>   	struct drm_i915_private *i915 = engine->i915;
>   
> diff --git a/drivers/gpu/drm/i915/gt/intel_engine_pm.h b/drivers/gpu/drm/i915/gt/intel_engine_pm.h
> index 1d97c435a015..492b639ea195 100644
> --- a/drivers/gpu/drm/i915/gt/intel_engine_pm.h
> +++ b/drivers/gpu/drm/i915/gt/intel_engine_pm.h
> @@ -106,6 +106,7 @@ intel_engine_create_kernel_request(struct intel_engine_cs *engine)
>   }
>   
>   void intel_engine_init__pm(struct intel_engine_cs *engine);
> +void intel_gsc_idle_msg_enable(struct intel_engine_cs *engine);

LGTM,

Pending CI results,

Reviewed-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>

>   
>   void intel_engine_reset_pinned_contexts(struct intel_engine_cs *engine);
>   
