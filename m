Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDEE6606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZJpBoJ25
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2913E10E570;
	Fri, 18 Dec 2026 17:27:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BBF510E0B1;
 Fri, 18 Dec 2026 17:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797614819; x=1829150819;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=mmunpxJMz6Cc4FeOsSbJVdbDgYlG0Kk8z8E+zxejWjM=;
 b=ZJpBoJ25tWqQurouVdKhUJNw1i8rbMUftyeapOUHiq0f9jsxauOXD7AC
 b6o2wDV31uAT195aNXrctmO3aggsbqpq1t7V/9asAAkrWdIHnyoSkhecG
 DhmhgT0FpDuGvLNmfwn9fLUaTmZz6NDL6hywNF13PLp3yLyOSa/HG0IRS
 BrcUY3LpTZ4LsNldUzeO0SKyme9IcAQvQ5hYlrRQjbyQWFgbPzvvk/mND
 DgeCx2s+oAeablghF3Wm1uPlmQByfq2mkl4eTwZFLAYXH8tHrBoZeRV7l
 H4yi1VKEBFsP9fTy/3lxYUXJag5t/TGkKN5vvtI804xPPCmoI6O3tDxzr w==;
X-CSE-ConnectionGUID: Imt8lMcfQEWeeH/+qjbzZw==
X-CSE-MsgGUID: g50y67kmS2+ydn1JTh7P5g==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="1541537"
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="1541537"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 09:26:58 -0800
X-CSE-ConnectionGUID: QcmAxwjXTV6JPB3foFtgkA==
X-CSE-MsgGUID: 4Bz1r1FLSmSpm93vQNLaRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; d="scan'208";a="18080163"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 09:26:58 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 09:26:57 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 09:26:57 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.31) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 09:26:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lt1aCe/ViqivmTEAIpoe6YuIcoRsXrv52R/YxeRHak2hySpSLzoJ6lhevpQcxZB9i/m2qkszHbkAM9aBtubx0uo/oRfnP0rrFB7ToU4lydjLynU3GK7wWH2TXEc0gti1KWj0GNLDiWFX1LA/flSsu6GOlbl+QYdx1cCK7nvZKW0Iws1XYmpeOtYY5NvmFNZcLdD02aDOuso/ynfCun9hxlzc5Tiptg+K5d9SBV4kt3vfAV0f7YWKXOktE0SWacB0yRAYSjTnVh3XrrLabreT6pJsKJeH2rYZiLS9imelunE3PbyIG8K5Gy9oZy3cTZyYAS2xBW2g6wtUiP1dppP8cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SOIr+WuerNqVwrPyTeZyV/fqTObM+mAdjTnPnVXUzEU=;
 b=k1tw2egYVhIqO00rA7iqM4XQtyCvHP8rDT2jMEIXvTufqeaFWcedyPBQ+B3+ujdkeCH0hz4Zi7ic6x0Q+vsl428GejIw63+kLl9g2dZyYAWAeUbgdB/1e0K/be2LPG9yFp+u1p0CaFod3nuzILf6VMosZSg2n/CZkmTyLJI1xI+Y4jaceVQW/qFvLUi0L4qj0FwLoTlrIRssOMye4aRZ9TN+O83LJ+Aj+4neKDoB6jHkPKLCixN0jxpqZu50qM6EBnAP/Tl3jzQqwiQfBXXmSu3T8UP0VP1Tz3yAGVvMlGTXDmlepld7UYfYVscvNN0WCtcc8bzpAf9TAa4b1Gl2xQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8) by LV2PR11MB078058.namprd11.prod.outlook.com
 (2603:10b6:408:423::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 17:26:48 +0000
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f]) by LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f%4]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 17:26:48 +0000
Message-ID: <1522be42-dce9-4e36-8b7b-bdde1826e277@intel.com>
Date: Fri, 18 Dec 2026 09:26:45 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/i915/gsc: re-enable GSCCS idle messaging on reset and
 S3 resume
To: Ward Vandewege <ward@jhvc.com>, <intel-gfx@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, <badal.nilawar@intel.com>,
 <daniele.ceraolospurio@intel.com>, <rodrigo.vivi@intel.com>,
 <joonas.lahtinen@linux.intel.com>, <tursulin@ursulin.net>,
 <uma.shankar@intel.com>
References: <20261213230650.8363-1-ward@jhvc.com>
Content-Language: en-US
From: "Belgaumkar, Vinay" <vinay.belgaumkar@intel.com>
In-Reply-To: <20261213230650.8363-1-ward@jhvc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0278.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::13) To LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB183078:EE_|LV2PR11MB078058:EE_
X-MS-Office365-Filtering-Correlation-Id: bab33887-a47c-4956-c6ce-08df5d2c187e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|56012099006|11063799006|5023799004|261009223027099003|3023799007|22082099003|18002099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: Dc+JDlvjIBs/LRP4Ecvq18KHVhChmfVRuAg8IsCDGUTAuRwyeSkn5Ut3GSPLyXwL1ff+Mbc7Yn9zHlncDi+fDnZMVmICxecpKj2JakJJTzIWetNcUB0ICY4NnCRJkL8RmrD0csBbBcFCuMuV/e2k2dQ5g1rSciL9/XuNHUuTDiwH72VGrpSB7WTAOyBUCveb6NrwKwMuUcw7MlPe3fE72Kj2R6I1qn/L0u6aHc7HBXcAGo+a2MuGEw6MgjIU8ENhfgc0AHNQLTKlmHGendibED4zx625iqieAIkZ813H43P0eHFnEcuYHr3dcQLZZIUNOH45o7NDEjm6hyxDpnTuno9t2cYqdFqjglZEbr2WDaCebHT9+YQCmEWsip/D+Dg1xduTKdEiOhQmcVlTLw3fED09U3Zd8r1yUeqTSX2GcW8KnK7KNBEmJ595siAi38FcGowLEiAEgUOeez/voVDZBq8Sk/+tuUCcUE97kqJFpiO7Nd88rWJVpKmct3GOKhwhr4CZH8iwEUqQ//lKaaxBKLHYIb4wgpJxs7Dcw2Ra/UE0+vGA7u8G8skqlDKVgZt6VkluJeUVh5obcX52fvz9C5bpBHLgtd2WtaApJgTlSDGItq9c/lrL8kAjIXCuGBAD
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB183078.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(56012099006)(11063799006)(5023799004)(261009223027099003)(3023799007)(22082099003)(18002099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SE1ZQmR6WU5KdVdHR2ljUjF4ZkxvOG1LdmlQRjBIQm4zaVlFRnJ6ZXZGeDZy?=
 =?utf-8?B?WEJBTElWR3NaYmVNd3lqZmtLK2R3dVBuaUJqaWJmRGlhaWNBcWthWHdZQzMw?=
 =?utf-8?B?STNmQUNGOGZEbXAxcmFSaUxpTlltTy9UcHZTMkp0c0xRemdPYWlPNzh6VFor?=
 =?utf-8?B?NWdocGtILytxbFJJdm9WQnBqUnlRWmtQRDZkNjNDUzA5OExBaFgzREVTVzBj?=
 =?utf-8?B?dU50MXI5UGV6VGxQVXc5RHZCTVZnR0pJenVzbmxMTnZ3ZWlOVlpOQUNzeWt2?=
 =?utf-8?B?U1lSRGtQcVM3NFFuZmNpL0dWT1ZPd0l1dEI0K2FvTW5SWFFSNlZxR1FWY0Zy?=
 =?utf-8?B?ZHNuUE1sWmhjRGhEUGFFWlQ4TDJyTzYwS2VkTVpnclZQN2pROVRDQk1JNWZv?=
 =?utf-8?B?NHZNMWxtVWhqenNndml2RWF2RFl1bGF1MzBFbUtwZmYvODl4cUdBU2x1N3Av?=
 =?utf-8?B?KytreUNMME5vNndBQ3NUZHUrMTlyNVMvbjZnbnR6bm1XTlpOY2puRFJRWThQ?=
 =?utf-8?B?Z1ZhM0FIYjQ2cHRWZ3RUVExzcjdVTk9GVi8vT3hzS29BNVZtbXlVRlQrRFk0?=
 =?utf-8?B?YWM3T0w5Q1FWL2VqazU2dXlvSmk3d1RFanpQei96L1lkMmhWeTQwbXlTaysv?=
 =?utf-8?B?MVhheEYzalRWSVJSZlFqVHNsbXdOQ2Q5WUxlVVlUdVBTYkxRRU5uNXFQaEFE?=
 =?utf-8?B?cTV4S1lmTWNiVlZTTit5QUduV1pHRlVTNDVzSmxBUDU2a04yZXRUTXB0SVQ3?=
 =?utf-8?B?YVo3NWM4cFVrb2FuamRYdzhUMys3SEQ1WWUraytjMitFQVp1b3NCU3VPaGlq?=
 =?utf-8?B?YWNzb1BHdFRnbXF6WmZxQTl4U1VNTVlrVGl6MUdiQk1qSjRMLzRWQ3hwc2lG?=
 =?utf-8?B?M1dwRUMxc2RNZW1zSk1jK210OVhtL014TmNnTWFmdjNKZ1ZIUUtPNlRwWFIy?=
 =?utf-8?B?cHJOeEkzSjN2Sm9GSlpKVmwwL2diSWRmWDVZWHdLUWhRSU9aQUlwT1ZIdXJV?=
 =?utf-8?B?b1pDWHU5NUVuSUZFdlJhbWs4Qm95bmZpOWE2cGpaNnV2ZkJMczYzaFAyWit5?=
 =?utf-8?B?L3pwUU44bjNHcGVMMnEyTUdmbEE1OXlyOUI4dWI2Vm5MYWpyR1JSSmRQbWc0?=
 =?utf-8?B?WVREZGNIMnZaOFVpZUxKTk14TUM4VWxYK1FjSlFiV1FDQVh3MlpOK1R4NlBP?=
 =?utf-8?B?Y1Jxem4xcnJiOUhnOTRqSW52YlVoMjJyTTNwVklUSzQva3lVTHlEcFQ4U2Ro?=
 =?utf-8?B?eWd3ZE5rcFQ5bmt4UERQQm1FbzhPcGlDdXd5UzBaWnZ1M1g5SlVlaEhuLzRS?=
 =?utf-8?B?UTZWaGFza0dmMHU2dE1Ta2U4a0U1bU1tR0dCbVhiSEpyMVhlUGRTSllxNVln?=
 =?utf-8?B?VFo5NWpEbmdZY293eTR2KzMvZ3Z3ZkNraXJJckhBcXg0K1pJYXVOUnVkRVJp?=
 =?utf-8?B?TnN1K0crU0dWNjB3aHZkU3haNGV6Y2xSQ2lwZ3VZMmhEVXdWZXNMK0VCaVRj?=
 =?utf-8?B?S1NBZHZwMUlzc0JyMFRyT0ltRVdWRGhtMFpUSEsrQlhZVGxWckE3OTN4aEhK?=
 =?utf-8?B?U05PNVdGUnZxcmVvbkY3Sm1Qa3J5WCtHZW1qU285bjNSSldrNzVEb2UxQnJL?=
 =?utf-8?B?cUtROXM5dDkxM0xBUWo4ZVg2R04zZWxxNzVKb1JaRVlibXFWcG94NmJ2ZzI3?=
 =?utf-8?B?bWRtZ2xZU3BtZllsaXRINkdEVXlUVDAvOXFYc3dTMEJOZlFJRzNMbzBWUU92?=
 =?utf-8?B?QU1DK0pSM3RqY0F1cTRheU84ZThvUXhYTDhtV083YXQxVmdFQnlKMWdTYnRy?=
 =?utf-8?B?aDdmcGRXKzlLU1dwS2kyTlp2ZURZMTJlQmtER2NnckZYOVVDaElteHZ2RVc4?=
 =?utf-8?B?UWJtTU1YSTZuckVQOXk1bTY3TkRXd2RiQmExa3F1NUxWRTRYZFhYaVNtQ3gw?=
 =?utf-8?B?ckhxNWkvTWZkUlE0Qlo3QXhYT3dvKzZZcEd4cWkzL1JJYlBVN21oRndxWkQr?=
 =?utf-8?B?K2F2Qy9GWGhNcG9aeDlIUE42OEhjUERVM1F1OExMUkZ5YlVZUVhhRnZkenBi?=
 =?utf-8?B?RjhtLzRBenhIWW90STRCUnd1QVRiNFZTUzNVeVgzU0ZKRU1xRmorVFlFVFNu?=
 =?utf-8?B?elRCdTZtcjJnMjNtK2F0VGJIR2h5NUkxUno1bVNPVitsek5lM1k4VkFZZFFN?=
 =?utf-8?B?QlJJSzhQYUpWTVhNVXduc3ZMZmhCd040aTRRb0JhcjIzUG80TTdQWFMyWEht?=
 =?utf-8?B?YnBsTk5mMENlRzM3aTRVK2N6b1BIcTRQNWtYWmI3Q3FuVVlYaGZLb0dzdkdV?=
 =?utf-8?B?NTA1Nm16elJrcWt4ZmswSUhrVlcrL2VVOW5uUFdKMzVValpzRUU1K1kzYkQ1?=
 =?utf-8?Q?U3t2aXJaIDD+Fi0c=3D?=
X-Exchange-RoutingPolicyChecked: gAqX2s3h518VjqEk0woCBz/+r8QXAh59dHw0Mjbk8wzekCg+MdHP23uFxLjcaHPV5EP0KDySIpIFP9z9Wl7n2w5UN+u6Pi6hUkwUW10dV5O8l9k02gskvOG/4E4AR37XLlseJt2Pm+/d2Tp+1BhoFx9ltZp5MgdbdeyJvVeRXolw8v9Vjfj9jDpezmjDk9YfW0+apfjStNiQ4IFYqOKQQBt+/5/a4RtxE0ZzP7ssHk8chn5OQRRqbgkQw5IEdJcIOkW+qixX9dfIQJBnu6Yf0cQ+TOo3+1m2YucXkvi+zzmusro9slsN6sD2nxVsCc2C+3XV64JNLpLAbT+YDO7yZQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: bab33887-a47c-4956-c6ce-08df5d2c187e
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB183078.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:26:48.1635 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bRKT4Xz2bLiixOAG1POcf4l5qyifcMphMu08DSrr0n6lpKXAXKA/IPrwKVQsFSSbt0SGp9CCByG+AP8wp77x8HdUDV6lKFHjc5pjf/jze/Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB078058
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/13/2026 3:06 PM, Ward Vandewege wrote:
> On platforms with MEDIA_VER >= 13 (e.g., Meteor Lake), GSCCS idle
> messaging must be enabled (clearing IDLE_MSG_DISABLE in
> RC_PSMI_CTRL_GSCCS) and the hysteresis programmed (PWRCTX_MAXCNT_GSCCS =
> 0xA, 5 us per spec) so the GSC command streamer can signal idle and allow
> the media GT to enter RC6/MC6.
>
> Previously intel_gsc_idle_msg_enable() wrote these two registers only
> once from intel_engine_init__pm() during driver probe. Across any GSCCS
> engine reset or ACPI S3 resume, the registers revert to their hardware
> reset defaults (IDLE_MSG_DISABLE=1), leaving the media GT stuck at 0%
> RC6 and blocking deep CPU package C-states (regardless of whether Intel
> ME is enabled or disabled).
>
> Move this programming into engine_fake_wa_init() using wa_masked_dis()
> and wa_write_clr_set(..., IDLE_TIME_MASK, 0xA) so
> intel_engine_apply_workarounds() restores both registers on probe,
> engine reset, and S3 resume, matching xe's "MTL GSCCS IDLE MSG enable"
> RTP entry in engine_sr (which preserves reserved upper bits via
> IDLE_TIME_MASK).
>
> Fixes: 67b5655b2e71 ("drm/i915/mtl: Enable Idle Messaging for GSC CS")
> Cc: stable@vger.kernel.org
> Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18084
> Signed-off-by: Ward Vandewege <ward@jhvc.com>
> ---
> Tested on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
> NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles, restoring
> GT1 RC6 (~100%) and PC8 (~75-79%).
>
> Note: An AI coding assistant was used to assist with source analysis and
> drafting; all drm-tip builds, S3 cycles, and hardware measurements were
> run and verified on physical hardware by the author.
>
>   drivers/gpu/drm/i915/gt/intel_engine_pm.c   | 18 ------------------
>   drivers/gpu/drm/i915/gt/intel_workarounds.c | 11 +++++++++++
>   2 files changed, 11 insertions(+), 18 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/gt/intel_engine_pm.c b/drivers/gpu/drm/i915/gt/intel_engine_pm.c
> index 26196a57041e..6fc66224241b 100644
> --- a/drivers/gpu/drm/i915/gt/intel_engine_pm.c
> +++ b/drivers/gpu/drm/i915/gt/intel_engine_pm.c
> @@ -15,22 +15,6 @@
>   #include "intel_rc6.h"
>   #include "intel_ring.h"
>   #include "shmem_utils.h"
> -#include "intel_gt_regs.h"
> -
> -static void intel_gsc_idle_msg_enable(struct intel_engine_cs *engine)
> -{
> -	struct drm_i915_private *i915 = engine->i915;
> -
> -	if (MEDIA_VER(i915) >= 13 && engine->id == GSC0) {
> -		intel_uncore_write(engine->gt->uncore,
> -				   RC_PSMI_CTRL_GSCCS,
> -				   REG_MASKED_FIELD_DISABLE(IDLE_MSG_DISABLE));
> -		/* hysteresis 0xA=5us as recommended in spec*/
> -		intel_uncore_write(engine->gt->uncore,
> -				   PWRCTX_MAXCNT_GSCCS,
> -				   0xA);
> -	}
> -}
>   
>   static void dbg_poison_ce(struct intel_context *ce)
>   {
> @@ -296,8 +280,6 @@ void intel_engine_init__pm(struct intel_engine_cs *engine)
>   {
>   	intel_wakeref_init(&engine->wakeref, engine->i915, &wf_ops, engine->name);
>   	intel_engine_init_heartbeat(engine);
> -
> -	intel_gsc_idle_msg_enable(engine);
>   }
>   
>   /**
> diff --git a/drivers/gpu/drm/i915/gt/intel_workarounds.c b/drivers/gpu/drm/i915/gt/intel_workarounds.c
> index a2f00fc8589d..86b4df3ec725 100644
> --- a/drivers/gpu/drm/i915/gt/intel_workarounds.c
> +++ b/drivers/gpu/drm/i915/gt/intel_workarounds.c
> @@ -2227,6 +2227,17 @@ engine_fake_wa_init(struct intel_engine_cs *engine, struct i915_wa_list *wal)
>   				    CMD_CCTL_MOCS_MASK,
>   				    CMD_CCTL_MOCS_OVERRIDE(mocs_w, mocs_r));
>   	}
> +
> +	/*
> +	 * To allow the GSC engine to go idle on MTL we need to enable
> +	 * idle messaging and set the hysteresis value (0xA = 5us as
> +	 * recommended in spec). Program these via the engine WA list so
> +	 * they are re-applied across engine resets and S3 resume.
> +	 */
> +	if (MEDIA_VER(engine->i915) >= 13 && engine->id == GSC0) {
> +		wa_masked_dis(wal, RC_PSMI_CTRL_GSCCS, IDLE_MSG_DISABLE);
> +		wa_write_clr_set(wal, PWRCTX_MAXCNT_GSCCS, IDLE_TIME_MASK, 0xA);
> +	}

Thanks for the patch. This is not a WA, so does not feel appropriate to 
move the programming here. We can keep the call in engine_init__pm() as 
is and just call additionally from intel_engine_resume() as well. That 
should fix the S3 path (we will need to make intel_gsc_idle_msg_enable() 
non static). We don't need to worry about the runtime D3Cold path, I 
believe.

Thanks,

Vinay.

>   }
>   
>   static void
