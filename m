Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDFE606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 14:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RFC1HJWK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5AF1C10E393;
	Thu, 31 Dec 2026 14:39:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11D6A10E38E;
 Thu, 31 Dec 2026 14:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798727938; x=1830263938;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=8bjd1TiIitWniERlZaOxHZ5n4NdHVSWy/B/9BV78nTU=;
 b=RFC1HJWKiczAuh5Zrr49JQbxHGtd8WmwHCRH+lcwB/x8Fl+J3WEx+wdT
 fXOcwzz/NR1MHaaZB0rMpjkvBgQOJMxOHB2W8CRlulcKzFnYRWVxpyS4U
 7yP2eOZIBlSU00jEXVaBhqidJ3qAmuuMGrUKQrmcwGxdA07iy7e+e3MDZ
 d1cyfYsuZ0WuDMtAJq6G5feReX4hIzhjPIxl0lqOs6MaJgKKp7K5ZjZzf
 kym7LZgpun3MNIO8x3YeI7gDZ9WadjRPV3B80UJaJZIUtSVLhZaGZAL2Z
 LgOaW9bh9MQsnVPRV6Ikmy9lemhRthXUQTo+dBpyRR4lbFwj26SZ2WVZu g==;
X-CSE-ConnectionGUID: j6D7qRReSgy/9M76NfLv1g==
X-CSE-MsgGUID: B7OJ8DbjQv2t6B2elEB/fg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7645810"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7645810"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 06:38:57 -0800
X-CSE-ConnectionGUID: hDNdAUM1RKGLjJ8bvtdO2A==
X-CSE-MsgGUID: Z1FWreitQIy1/6DuGeLCdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; d="scan'208";a="12470930"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 06:38:57 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 06:38:56 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 06:38:56 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.33) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 06:38:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K61kBNcLIHhtqeVjrL6wv0UjmSTJCo7E1rRWPqBid5v+N0Yx/kcKy03HPwnwaDnAero1DGNRq0R+J4L4dDkRw81BgRieCSi34wSb9cBaboI/mOljX6OWdUJmuGv03lHZ2Fg2Svro5QRoTzLco/jE8/FndlVEWM7brbRqD4tmQj5uPwK/QimPP/lP+YI8HwrWz9ZJML7aH18hZX3YkdtRWeZdxIC+XRXliQt+zF8Y1rsKaKoJyIHkQATx0H0fMjuGygXS8n/g6/r6206GnijUC3gA22QSOwysYGLWLd4wHQdyZZww4p/LZV4Hq1kOvi/kBd08f0A3e9p7f8r8boM0UQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8bjd1TiIitWniERlZaOxHZ5n4NdHVSWy/B/9BV78nTU=;
 b=tNb+pqpvAcUiDmwK6+z+Q9Tov8nThsn2O7mwqRGZeTqO3wp6B+ijitNuUd/rrdcB98W4jFI7Pb3IvhFEdT0zKmAMxBwLSr5en7P+LS0ipOmvBUHDRW+Wzs7HWtvzS5Egxwp/AdInuALGa8weCCk4HOjNtEtwnXDibiuVJXSkhU9VgCUpSJbPlr82Pb7fuk782syV8/Ru5ysZqxga+Gw7GeSFxu0NliB28aCVxIT0cxmxSMvo0O+XBRnt+LAvvcoynLcqs0PrL0TptXgKQrzyoA0xphd/0P4YH4aBilNV+gisHb5WAw721tEJcOtkRA6vNmwkHDy9+JmbpS50t20H1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6440.namprd11.prod.outlook.com (2603:10b6:930:33::9)
 by DS7PR11MB7738.namprd11.prod.outlook.com (2603:10b6:8:e0::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.9; Thu, 31 Dec 2026 14:38:53 +0000
Received: from CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757]) by CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757%6]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 14:38:53 +0000
Message-ID: <19d2dcf6-36fc-4627-8e1c-edbdb204f63a@intel.com>
Date: Thu, 31 Dec 2026 20:08:42 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 11/19] drm/i915/dp: Don't compute the Min Hblank with
 the symbol TG
To: Arun R Murthy <arun.r.murthy@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@linux.intel.com>,
 <chaitanya.kumar.borah@intel.com>, <uma.shankar@intel.com>,
 <suraj.kandpal@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v11-11-e306d093b529@intel.com>
Content-Language: en-US
From: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-11-e306d093b529@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA1PR01CA0175.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:d::10) To CY5PR11MB6440.namprd11.prod.outlook.com
 (2603:10b6:930:33::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6440:EE_|DS7PR11MB7738:EE_
X-MS-Office365-Filtering-Correlation-Id: ffdff45b-d89c-4959-3834-08df674bca9d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|261223233116899003|18002099003|22082099003|10067099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009220027099003|261009221227099003|261009221727099003|261009223327099003|261009223027099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: JurO/Ne9ULV/y6uPdSUt2Lg7jvglIQchThZjK2q2lvoohi++7lyRrw/eAG8yadBEGoXNDqjg63kSS/tJnwSRJlRTBW8JBKLGz+ucQOz20uuo9E9xIlWqIyBjoEY0O3KPRz46GDoxBZG6pELj3v/koeRpi65iUdxOTxYFtwPld7Gy1RC/6rXVpW4xyXnwng7kP1Z5LB+xWTQ1V2m1HvbvPugMHmtkRn2z9psxgYKuUUzXEODyVAMJkkicPjsw03RGjSoWy1yfgweHd4QW5nJMkC7UqHy4b0DFCPnbFDCQ7HckaBpsRS3tfG4GUMuUAVhA9GBELxgjYFJpnEm5ikpmVySEa2m1lAsRWg7K/mgXmUa/A4rujhzkV/xx+K/+gRLnFxWO93aHAJFn7qTmn4qlUvhfN0fN40mDnbyLJ6vag7g00rG6cDmeV5qMBj3vOu6bPK0zRmWX+hTUk6909xOSVqUbxbkhNjhbJMIp9hC2TtrCFnd9TvJkCaMOKcEX8pGMYklybckGImHXbUTIfalt39aokohw/cZcphrvKg65inm9snanMgYRX7lgSjL5UTydDaZ0tBG2EuqcL3Kn/WSXL/PJcxr0f2k17QRFEaKAWde4luW9Orl+nzHNi8OCXVHulk7adHa+oA9OIT2spvF1nbc4zPB6/pFc/KWpc5SeRqY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6440.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009220027099003)(261009221227099003)(261009221727099003)(261009223327099003)(261009223027099003)(4143699003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?LzBlYXFmWkJRa0lySEFFbUdCcUxodHJDelhCM3RsTDNacW1kZHV4ZnNqSklk?=
 =?utf-8?B?SzlDNGIvSnhIbzQyN2NkWkN3NTMxKzh2T2svdkJUdFJSZkpoQ0dwdzZJY3Yx?=
 =?utf-8?B?cFIrQ3Z0SXVnWWl3ZmdQZW9ndXpvdlZGZERIUEp1Nk1QSGd5LzZjcjdYck1J?=
 =?utf-8?B?ZkdQMitnRTRzMmhsVXFvUGFGb1J1aUNXS25vSWNsc0ZvaHpZajZoQzJDUWNL?=
 =?utf-8?B?UDJhUUZGL1NTRUh5T0lIQ3VWQ1h4S2dxcUdUOGV3OG4vQUZWRE13S2RPRnRP?=
 =?utf-8?B?eWdPTXA3cG1TdmhPQkU2NE81ZnI3OS9VNnp0Ym94TnkxalF0Wm85TFNRMUVC?=
 =?utf-8?B?Ky9XenJxTXpoeEJWaVJ2Ris1Z2FTbE04ZytDRGRIU0kxL25wZ3JBQUgzNFFD?=
 =?utf-8?B?WkdmV2l1cCtGMmhKc1ZycjJhUGtEZ2RxWVFsc3lVQ1RYbGxRKzYzcUQxUjNv?=
 =?utf-8?B?Z2tLamoybnJidnc0c0QxQzdsa1lZU054RVZxd2tUMnZFZmN0Ynk4ZVdCZEF1?=
 =?utf-8?B?bW1TQnFpdEtCdjF6R0dqb3dYQjV3aE9lSDBjUm90MkhJV29HSUFSVG1ObXFK?=
 =?utf-8?B?N2ZtRUJWRGpYTWRYTGNuZUZ0WjE0M0tuTVFyYXVMSE1SN09nWC8yRVNKMTlG?=
 =?utf-8?B?MzBjNnhkOXErcjd2WUkwVEIxdmVudk94cGZheHNSc3NBNDhzVW5EcUtYVWxX?=
 =?utf-8?B?OFVvQjhxeFpIRkR0dmR3V3ZWM095SjA1d29uaTBIdGhDL1U1VitvOFJZUUxq?=
 =?utf-8?B?UDM1S0dLbUl3L0Q2b3FsdC9xQnp1YTNFKzVTdVBiS0l6V0ZaZHhnSDN2VXpS?=
 =?utf-8?B?a2FpU08xTTYveEtWOVpQbFUvYVRWRHd4NkhXVXpLeXIxRUNBdXpVeUtpeHd5?=
 =?utf-8?B?Ujh4RStXU1cxQlFnL2g1bVRxd0NjTnl3L1Vlamt5M3g3ZnVUMzFZUXZuWkZn?=
 =?utf-8?B?MGptSGV2ZzdrdUpMTEJOR0VRMTQ1ZFVSQUo2bkRnYTRrTmZVMzNGZ0grZmxl?=
 =?utf-8?B?MmNOdTloRWgyMG5xTTdoN1VVWGU0bjRudXNJNGpyMzJRUU5OUGIxMU9yOHN1?=
 =?utf-8?B?VlVydFBpRnEwWjlBMWVZbldBL2I1d1NyaTRoQzlRcXhFQ2hYbk9qdXhSejdt?=
 =?utf-8?B?ZEszUFh0ZmhsajBuZ291TjNlZGxZRmFZS3JHVFhSUlU2TkJSUlBrbmRqRisw?=
 =?utf-8?B?dU9XTEYxQ01XMWNxc0JWbDJWM1U3dWRFVVRsVlhhbXBRWmd1VEREeG1tNUhy?=
 =?utf-8?B?Y1JOV0RYbDIvc0NWMWpxQldwS1BOenFUR1NXMVg4VWRMclgzR0lpUzltYlZ0?=
 =?utf-8?B?djNlNzlFSGFieGxKVU42WksxRk1iZHlCVFJXdXdpRlRsMlErMTUxbHlxZ25n?=
 =?utf-8?B?Q1M4a0hLdTltNGgycmhDR0I4aVdMOTFidkVtSDh2VEJ1OWJuTFZxczlaS2cz?=
 =?utf-8?B?T2IwQ3lwdm1ERW1FekJ6TU1CS0xPZ2U2ekdpWDZ5YkV3cWtLeFlvd3hGYjJ0?=
 =?utf-8?B?Qno3OXM0UFNRQ1BIUm9ZSlNXb3FHMUE2LzIzNEVwNyt4Q1dUc3psVW1VWVl2?=
 =?utf-8?B?c2RmUG1nSW80bU5TRDF3TUlxRkMwdXJJYkpqT2o4VjFyRy9LUk5uNEg4REFi?=
 =?utf-8?B?WW1oS0lRSFlnNGtYVEZIVWZDaEQ4TTJzekdNTDQrWjIyNktEUnlSamdYR1NQ?=
 =?utf-8?B?cEQ1VzhPZkFNQjR3bmVBL0xlK21sS2ZzZ2xhNUx2V3FCM0ppSU4xN2JnbWUy?=
 =?utf-8?B?K2tYcGpONHVaelFRY2JFczhMY3dwazB4ZzFwNFByLzJhdG82SGx2ZCt2SDFZ?=
 =?utf-8?B?bG5naTFvM1VIRFNOblAzbm5lM1hZREpaSmxmRlJteUp6eHlyeklPVHJqWkU4?=
 =?utf-8?B?T2JWNXlrTHZZYkNqM2E0SmJnV2QxUWJHelNMUzZYbHd0TERaRmx0ZFFCeE1U?=
 =?utf-8?B?c2M2WUdwZ2JZT1l6d3paOFNoOWtiVTM3cHpnQzFkT0F1a1dHeG1nSm9HUlRz?=
 =?utf-8?B?emVxdmxYWjIySnJsVGtqNTR3dVJoN0lFa0RYUmo4ZThSLzB6cGI0UXhqZzhX?=
 =?utf-8?B?V1RtVnl2VnJoZDNCWFZIZ3FwaGtXaktmRkkwYUhLU05LdlgrajAxTEY4UCs3?=
 =?utf-8?B?bGRVTUlGOFNhQXB5Zk9GQnRuTlJnVzJXdm9PWGRjVzdjMGxsOEE2MnRPV3Fo?=
 =?utf-8?B?NEtlMitaVVliUkF4aWtTNExKVjFOWWw2Z2MxRGRiZUhKengrNlVMOThYUEs1?=
 =?utf-8?B?Y2VlRUFnTFFJQWx2MmZOc0ttTWlzQ095aXpONGNnRlBuTG56bUxybHA3MjJD?=
 =?utf-8?B?eXFEakM0S0dRK3YySVFhVVNMNXRUZDloK01OalMxd1dPOUJxaWp1WkVFM2RP?=
 =?utf-8?Q?jLiKwtUV96WgLZuA8y1r740mZlx74yRdySlws?=
X-Exchange-RoutingPolicyChecked: oNu4xrIgGsRXwAfUHkhTjGLBPzwfoVqbf9xUXrtrHZdf3uaYax/t6pcMs6czTNK4IXmY5BDsIQaUMLCYUGnAQD4JYAw336mSE+1fAitZFsW08MNg71WhRAwDgTsIww0MOUA1pEHGUcDP2HBe+PYrkdPu2L3dp0D3HM1KK8sVLxZRX62FUXDEdNE76cshsUdWMmul1/l7L+orbanGYnZbD48WKZoPLZiFriKA7BE/6slAgcgTCM138gq6/loOhAa2i52NXS5UsP0M2IYxTNTykTTWLOynPxYyS0VfZ5pQGgf1f55pw2YNz6hBCOQoAmC01neJFhiPlHyv8gV+cD3qHw==
X-MS-Exchange-CrossTenant-Network-Message-Id: ffdff45b-d89c-4959-3834-08df674bca9d
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6440.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 14:38:53.2780 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /FBevOgPq3DXG/drOFHBuEsZXr3SL1NxE2L5GOAnEzBKcOTdjPD+wyYgd49aMmbQEn5npdL4SmSkG1OZLWKt14G3ZjhSMPOH+xYr4z4ashMdsypHdVQ8T06kpf4KARjJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB7738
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
> The Min Hblank mechanism must not be used together with the symbol based
> timing generator, which has its own Hblank handling. Skip computing the
> Min Hblank for a stream using the symbol timing generator, leaving it 0.
>
> v5: Skip computing min_hblank if the symbol TG is used, instead of
>      clearing it (Chaitanya)
> v8: Split from the symbol TG parameter computation patch (Chaitanya)
>
> Bspec: 68922
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_dp.c | 4 ++++
>   1 file changed, 4 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index 395b59b4b56964fd45eaa0c6804d37b87e8d15e4..46af43514b1b31576ae35806a713fa28e425ccfe 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -3865,6 +3865,10 @@ void intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state)
>   	if (DISPLAY_VER(display) < 30)
>   		return;
>   
> +	/* The Min Hblank mechanism must not be used with the symbol based timing generator */
> +	if (crtc_state->dp_symbol_tg.enable)
> +		return;
> +
>   	/* MIN_HBLANK should be set only for 8b/10b MST or for 128b/132b SST/MST */
>   	if (!is_mst && !intel_dp_is_uhbr(crtc_state))
>   		return;
>
Changes look good to me:
Reviewed-by: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>

