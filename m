Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1E2606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 05:04:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L3BpPdmD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DD0D10E7AC;
	Mon, 30 Nov 2026 05:04:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1BA310E2CF;
 Mon, 30 Nov 2026 05:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796015058; x=1827551058;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=2hnzptgJUtIvMB9/On8qi3ik3opSuWqBsf/diJr4dDA=;
 b=L3BpPdmDYOsRFhsUCngGODWd+ZYHX2GY5mmPZ4GPA9KdV1ViXHP+4FDR
 f8ktjXx3PrrJPU0pzQG1sWBaIKyaKhaXOJsUumshCHJv/VyHDt+NF36Wh
 toAL6y5zILXX3WhzVOD/huoX2v3pLRvprx+4beiPVyIkHHqLJW4wa8ARb
 q0Kwp5jRAVUXV9FLJe+yz7DMDnPMv3iCvoLfV790isSGyuHhArm8J8fvq
 kSAfYOEfnaJez7WQkfpMveia13gP0QzoJnrFRoqH0otmS10VvjdmDejjH
 qg/G/hHbd6Q7BIj0R+D6q8AOJCxPQkeHcHXtKGAaZAsMjF6WOgEafKIVO w==;
X-CSE-ConnectionGUID: bnOrwoCqTLmWpZ+sOptRjQ==
X-CSE-MsgGUID: aA70P4jgTKyM809p9U8zDA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4732151"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4732151"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 21:04:17 -0800
X-CSE-ConnectionGUID: QXUJUk/5ToizcXJbnOpUCA==
X-CSE-MsgGUID: nERqhNdrSKatINbUZ60PgA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13005883"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 21:04:17 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 21:04:16 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 29 Nov 2026 21:04:16 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.44) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 21:04:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xKe+aoCMSgDNETwI6sq3cfPWRNXzqaRBF9EhhqFM88gF1YKj+6bMyNrZtLZadSag8BjHdP26dD8CNtVcpTcHp3XjmwUB4K2cLoQZ+FojnvpK8Y2mHU83V6GhTDhXs6j6zOFkvDmPBkd1toDtGp8dDfE6DG/wVp1oP7tuy/+HcGaWXw9yO1KiTQHH9TrKXhuibIhJg/FCIpRCzLerPzl3jvJACHq4F81A185mnoXpCbAYrLmp3Ern9ydPYTLF9azH9xl8RCnJd18EeCi7BOS9Z2B1l4XJlgm8jUj5YnpIPG2W3j2L4jBJHfRnkXddAryd2G1P2PF9go7AC1taU5ZFTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ClfadjAxLcBPCkwjL3RnMNTowKyLyzO4X/E7qh+4/jA=;
 b=XXatWfbPWVeOG0XFUH6usVaWGO3G6E83tbnJ4sltUD0T7qUR304sl8ZL+v1K9ggb5D8pymfz5mGUKF/zo548feSpfvlijBdLxzwNCr8/Y8yYcNGyUbtxiLiGv01ZwK4W5dL0vZ6Qn5ciSPgqRwWnYUKctOKPF9TCOkypjDlMfxfKovh0zh1SdE3kk14XJNrPSmceVQuaWS4A1cgnMIDBftw/NYb9Da3NN8kmWtZmH09ojjQdQp8qVmuiDY/EBX5BDg0WosjsOqo8w8DCHctbCRHdFSnIE84gTrDTtkBB2Ky4yUrzV8V/y4BAsKBc8Zi+OeO0UtwS9/775xboMfZVNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 DS0PR11MB7877.namprd11.prod.outlook.com (2603:10b6:8:f4::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.639.13; Mon, 30 Nov 2026 05:04:12 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 05:04:12 +0000
Message-ID: <935ae877-8c44-4d8a-9ff1-ab1814d7c1d0@intel.com>
Date: Mon, 30 Nov 2026 10:34:04 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 3/3] drm/xe: Expose retired VRAM pages via drm-ras
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Aravind Iddamsetty
 <aravind.iddamsetty@linux.intel.com>, Tejas Upadhyay
 <tejas.upadhyay@intel.com>, Himal Prasad Ghimiray
 <himal.prasad.ghimiray@intel.com>
References: <20261127181750.806528-5-rodrigo.vivi@intel.com>
 <20261127181750.806528-8-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261127181750.806528-8-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0145.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b9::7) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|DS0PR11MB7877:EE_
X-MS-Office365-Filtering-Correlation-Id: 68ecdf37-358f-4577-f1b1-08df4e9f5fbe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|261026140227099003|261026121527099003|261028144727099003|261022075727099003|56012099006|261021121427099003|261022105027099003|11063799006|4143699003|10067099003|261102123227099003|260925021311599003|260925021911599003|22082099003|18002099003|6133799003|261009220027099003|261009223027099003|261009223327099003|261009221227099003|261009221727099003|260925022911599003;
X-Microsoft-Antispam-Message-Info: XE/ZWJ7s3MzS3nPozCsx/hfCja7RN2rnwVF8HZ0exTNdoGSOZuSDxSihMyHYbe7F18toKXD1+N5dKDngomV6Z4FG9O+Kj+1ZrMh6YpSbzYRC507Y6OhiBFewpqP0svQSFVKv0WQghF7ymYzbIarQ253mV2QZs4JtBTq3GxoLxe43o8tU/axMCjZd2ry0w1vh2sBQ1PjzYxzZYMO+cmZvnHJqfgh7FvyRrFapVxD8XOpDZUbcWmYD0z8j5gN9P+DP3V0UDSmtgb+EzJF0WNB9N9qWv6xMQTE/ANywJtQc2IBGtR3/7E93nF2PAHk5qwA8PNs3CBubyrvBHdeVUXXCSAtRjA4srb2X4uA5/uFXu4YAyiQqm5T5p2j2KhaRl86VK0PoXKeRr1HpPRe6Pqatwl1tlPJrxbeuX3jT1eqbHXH2jJo4wts6XOpsS3n2YtbCpr1ZkjGHrUdkFaU+YJaQpI+QsYBcOO8prQ369M7g0+Ll5RGcGRhxAtRWex1f7Wcm9lFTmKJZQNjH7Em20v1aJABxp+cOFSeX4HoSJ4Oipzd1fabFLgspQiWY0fllEWGJpamqiXSJAgnbQgFf/p4dqF2xh7iKoMaqRj+8hLiZ12jcN4rqCRQujhmMwJmN3F0k4ZySWF+YfpMTzZILMp6fMM+k15tHdo3TSo8NUgw1e+g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(56012099006)(261021121427099003)(261022105027099003)(11063799006)(4143699003)(10067099003)(261102123227099003)(260925021311599003)(260925021911599003)(22082099003)(18002099003)(6133799003)(261009220027099003)(261009223027099003)(261009223327099003)(261009221227099003)(261009221727099003)(260925022911599003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VDhzaHdKdUhPb2Jiem1SaFE1YzV2bjU4eUgvYlFmdG9QWlBHUHU5UEJqTUI4?=
 =?utf-8?B?MWpnaGp4NTlwbVRVSTVsWXc1cUFLYXdtZ0htTnhXbS9LeUI3aWs3cEx3eUNy?=
 =?utf-8?B?cXpaMW9rbllBTEtDVkx5UmNMNWFCRm1MeGF1WktCVW5Jb0tQa2pUUWhZQnU1?=
 =?utf-8?B?Wlg5VFMzK2E5K0g1ZTMvei9XempqamdxcTdIbC9VN3NuKzEybCtjODdPMHly?=
 =?utf-8?B?eTJhZHdWZ0lubG1iLzVpeksyRG42NHFVRVRubENrZ0hhM1kvb1VWUTBMa1VX?=
 =?utf-8?B?azUramptMEJLWEJpSWFQSmlIdGRFRlcvRU5HWnVSZndZTjN6TzRnK3c4VmlY?=
 =?utf-8?B?U2hxM0NUdXZ4OUlVdVhpVnViNXZ5MGJmdGRTVXgxZzRpWFVzaWRDZnI3M2VZ?=
 =?utf-8?B?NVJjeDdaS2xGdk1DWkM2eUdSTCt0MnQ4WHhtUTl3ZmJNY0NiM242YnpJaVR6?=
 =?utf-8?B?bVk4eDl0WkpDblk2NFNPdTIxa1BTMnFLbEJVUEdrcGVlVnoyYzR2WklCOVMv?=
 =?utf-8?B?ZkowaFdpZ3BmMGxzVkJEWXJrdVdIcjZYMGZMbkZYNlI0cktYVU5xeDAzaGh6?=
 =?utf-8?B?ekxYNm14SkkvUzlLQkhVdWxZOHhrU2Z3WnRpWGc4bDJEYnp1dW1JWXh0aXUx?=
 =?utf-8?B?Sk9EQWJJRjhjU0JEeTExTDIrcGxTUzc1N3dkUnZkYW1LREliYXdtdzYwbEtI?=
 =?utf-8?B?dHBlM1JDK0UxWmlQWVhJa2x5TXh5SVNUNEZjYWx2OU9VRDh0SHdXZTJWcnBB?=
 =?utf-8?B?dGQ3UGRiK240Z2gremJxWk5LOUdFVjZHanMySDFuTE9EYlp6UVhDSDd2aWtF?=
 =?utf-8?B?cE9GTVd2c0RJUW53NWRqK3BsL25kdFgvcE9BazhiUkhCaTdWY2FWdUpSRGFN?=
 =?utf-8?B?YVNhTldyTGdEc3pUdEVXTGVNVm9KU2l0VWs5OWt5Q3A3RmdLTlpxRENORDYx?=
 =?utf-8?B?blhWcWoyZk9tTXZ5Ym52WEdNUzA5QktKa1czTmIxamd3a085L0o0aXlHSzBM?=
 =?utf-8?B?RTUxTlJyNXhmODBHdE9keGdTZkVrYXczUHEvbUdEczNVSzFlQXF3U295ZExl?=
 =?utf-8?B?Wi9xWFVOczBFREppQVdqMFpnU1A2THRLSFZVUTI1NjFRRnpHdFMwbFovQXRI?=
 =?utf-8?B?a2JUQTlON1hDMmIrbUwxcVNOdlFhcTNzMzlpRkZwbHNDTGMvdUxKWWRPc1JG?=
 =?utf-8?B?R1ZFcDNheFd3a3Q5NU5sLzhjS1JpUU9JS29DMXpmZmNGYjExaUVNVVFnUCtN?=
 =?utf-8?B?SVozbkREVnV3cU5RMkpxODhYYVJ0dEV2WHZtQlgwemFqMnhMM2NCTWExRmRu?=
 =?utf-8?B?TytlTWYxV1c0ek1FRlFKMHc4N2pkdjh3T3g2Q2Z0R04zTUxLNFhyZ2s5dXFP?=
 =?utf-8?B?aG01REdBMDBmbEJGdDlQU2ZMY1hlRlE4VmsrSGFaSnBCa2JUZGZ5QTRGa0tY?=
 =?utf-8?B?eDFVd2JOYzJtM0tSMjAzNDFOcnFvaktLbVJZRko1SUJxT0Q0VE0rcWttcjdB?=
 =?utf-8?B?YWpKREMyRjBXckJ5ZjlHbk9RdTgzd0ZDbkJXV0tCWUlJb3RRdDJnOGc0Ry9T?=
 =?utf-8?B?M01jVHExU3ltMy81aUVSUDJxSVFFRHFIblFrdytUcFpPWFFYcXI2T045YXB1?=
 =?utf-8?B?OUdBeGJNeC91ZVhOOHk0ZzFjZkNIZG10TUlHT1JDa3hjYVgreGFBT3U3S0FI?=
 =?utf-8?B?YStsWlByS2RXSEE2eUExeUMxUTQ4aGpITXlzK2gvMkhGTHpEakNvaUtLZjNK?=
 =?utf-8?B?MXdpb1NiSXRmRWc4UDgwQk1ZMFRRdDBBbGN0cjE5aHF1RjZzeW1HNjdTOWpx?=
 =?utf-8?B?U2c4d1k1cFNiTWxZcTBmY0VKQ0lpZmc1R1RQcm9ORmltMDRRRUlERFA4VnZS?=
 =?utf-8?B?ZHBWSXE1dnN2WnRkMk81ZWUwYS9GTnFUbEhUNlhlWGtJQnh6N253aDZ5Q2hZ?=
 =?utf-8?B?R0FCcVRzTEdINWJ6c1ZIdHlXVHRCTnI4NkN5anlORmxmNlZQbjVJQWk1azAy?=
 =?utf-8?B?dUUyR2xCclpnS3VKdDZrVGJhVkdNbVB2a3dPRFhuaERvd2VvYytFWjhVMCtv?=
 =?utf-8?B?QmhhUk1zTG9wbzY3T1Z1RldsZXF5MFZoaWg4aG5nQXNrZTVBdkJGclBoSS9m?=
 =?utf-8?B?YnlMS3ZoZVdvd3ZtWVZQUFIxMkYxbW9vYXkyK2hGUFROdnpUQnlUNjE1ODlU?=
 =?utf-8?B?bkl5L2hvcEdsY1pQVnZpc3FGRlMyYSswWDhHSUpna2hIYWR0UGV1U3dYd3hv?=
 =?utf-8?B?SG53WnQ4SE9ST3RFQnVaU0ZmcjVjcU51K3ZRcVJaN3BEZTFMMWkyM1VyUG1O?=
 =?utf-8?B?cHU2blBYZ3hDV0duTlFpTVdDanV0UUZHZ1FBN0NsRHE4MUxmVXFxZz09?=
X-Exchange-RoutingPolicyChecked: hd3RreitlEtZd8MW8NxJ1LXYWHCd901P85eZwuGUsvwLsZT1GWLGtjxgA53oRbfsn5jiqx+BUd83e2YmEvkg8smUWqKGV0E6PRq89hliQUGVsrKALiLypkniS9bXFf7WXaYmC6DXinYZLQ7FouqtrHaLzBch6MW2fPi0ddffrWy0h/YEYQv6JyP3pYMrkDBIxC6Ac3OSPHSBjRL7nPjiiGE6RHbtLYw47Dt5QL0Yd8Z/yBYSGBetc2u4z8aPwY0fuNQ9iS+Oa5evd00x+xK02TurIvZpn5CO86ZidxWkwqu9TdX3o5dPtEtK9pVaZqsA8Ivub39lr4kHcKa9C6+kdQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 68ecdf37-358f-4577-f1b1-08df4e9f5fbe
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 05:04:12.6548 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c7JE0+BAhVV0PgEGZcmOBvq7LkbYiW1SlnmHPY60ZnQ/nYA9bOqJlRxdn4B39bUv01BMjuDJnGTxbEl87Y4BAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7877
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 27-11-2026 23:47, Rodrigo Vivi wrote:
> From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>
> Retired VRAM pages are only visible through the vram_bad_pages debugfs
> file today. Register a drm-ras retired-pages node so userspace gets
> them, and the maximum number of pages that can be retired, through a
> stable interface.
>
> The snapshot of the dump is taken in one pass over the page lists of
> each VRAM manager, under its lock.
>
> v3 (Rodrigo+LLM):
>   - Use the drm-ras retired-pages node type, which replaces the nested
>     retired-resources layout (Jakub).
>   - Walk the lists under mgr->lock instead of RCU, which they are not
>     protected by, and stop reading the buddy blocks (Sashiko).
>   - Add a generation counter for interrupted dumps.
>   - Keep the vram_bad_pages debugfs file for now.
>   - Remove deprecated Assisted-by tag.
>
> v4 (Rodrigo+LLM):
>   - Register the node at the end of xe_ras_init(), once the retired page
>     lists are fetched. That point is only reached with a system
>     controller, which replaces the XE_CRESCENTISLAND check and keeps the
>     node off VFs (local Sashiko).
>   - Report the list generation also when no page is left (local Sashiko).
>
> v6 (Rodrigo+LLM):
>   - Add the pages to the drm-ras snapshot in one pass over the page
>     lists, instead of a walk per page, and drop the generation counter
>     (Riana).
>   - Do not read the pages of an unplugged device (Riana).
>   - Return -EINVAL when firmware reports no max pages (Riana).
>   - Do not register the node when page offlining is disabled, and do not
>     fail probe if the registration fails (Riana).
>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Signed-off-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

Since there is a open query on adding pages in patch 2.
For now,
Reviewed-by: Riana Tauro <riana.tauro@intel.com> (#xe_drm_ras)

> ---
>   drivers/gpu/drm/xe/xe_drm_ras.c      | 78 ++++++++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_drm_ras.h      |  1 +
>   drivers/gpu/drm/xe/xe_ras.c          |  2 +
>   drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 58 +++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |  2 +
>   5 files changed, 141 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_drm_ras.c b/drivers/gpu/drm/xe/xe_drm_ras.c
> index 86c589437a9f..7490281095ae 100644
> --- a/drivers/gpu/drm/xe/xe_drm_ras.c
> +++ b/drivers/gpu/drm/xe/xe_drm_ras.c
> @@ -13,6 +13,7 @@
>   #include "xe_device_types.h"
>   #include "xe_drm_ras.h"
>   #include "xe_ras.h"
> +#include "xe_ttm_vram_mgr.h"
>   #include "xe_wedge.h"
>   
>   static const char * const error_components[] = DRM_XE_RAS_ERROR_COMPONENT_NAMES;
> @@ -272,6 +273,83 @@ static int register_nodes(struct xe_device *xe)
>   	return ret;
>   }
>   
> +static int query_retired_pages(struct drm_ras_node *node, struct drm_ras_retired_pages *list)
> +{
> +	struct xe_device *xe = node->priv;
> +	int idx, ret;
> +
> +	if (!drm_dev_enter(&xe->drm, &idx))
> +		return -ENODEV;
> +
> +	ret = xe_ttm_vram_get_retired_pages(xe, list);
> +
> +	drm_dev_exit(idx);
> +
> +	return ret;
> +}
> +
> +static int query_retired_pages_info(struct drm_ras_node *node,
> +				    struct drm_ras_retired_pages_info *info)
> +{
> +	struct xe_device *xe = node->priv;
> +	int idx, ret = 0;
> +
> +	if (!drm_dev_enter(&xe->drm, &idx))
> +		return -ENODEV;
> +
> +	info->max_pages = xe_ras_get_max_pages(xe);
> +	if (!info->max_pages)
> +		ret = -EINVAL;
> +
> +	drm_dev_exit(idx);
> +
> +	return ret;
> +}
> +
> +/**
> + * xe_drm_ras_register_retired_pages() - Register the retired VRAM pages node
> + * @xe: xe device instance
> + *
> + * Called once the retired page lists are populated.
> + *
> + * Return: 0 on success, negative error code otherwise.
> + */
> +int xe_drm_ras_register_retired_pages(struct xe_device *xe)
> +{
> +	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
> +	struct drm_ras_node *node;
> +	int ret;
> +
> +	if (!xe->info.has_drm_ras || xe_ras_get_disable_vram_page_offline(xe))
> +		return 0;
> +
> +	node = drmm_kzalloc(&xe->drm, sizeof(*node), GFP_KERNEL);
> +	if (!node)
> +		return -ENOMEM;
> +
> +	node->device_name = kasprintf(GFP_KERNEL, "%04x:%02x:%02x.%d",
> +				      pci_domain_nr(pdev->bus), pdev->bus->number,
> +				      PCI_SLOT(pdev->devfn), PCI_FUNC(pdev->devfn));
> +	if (!node->device_name)
> +		return -ENOMEM;
> +
> +	node->node_name = "vram-retired-pages";
> +	node->type = DRM_RAS_NODE_TYPE_RETIRED_PAGES;
> +	node->query_retired_pages = query_retired_pages;
> +	node->query_retired_pages_info = query_retired_pages_info;
> +	node->priv = xe;
> +
> +	ret = drm_ras_node_register(node);
> +	if (ret) {
> +		drm_err(&xe->drm, "Failed to register DRM RAS retired pages node (%pe)\n",
> +			ERR_PTR(ret));
> +		cleanup_node_param(node);
> +		return ret;
> +	}
> +
> +	return drmm_add_action_or_reset(&xe->drm, cleanup_node, node);
> +}
> +
>   /**
>    * xe_drm_ras_event() - Report drm-ras error event to userspace
>    * @xe: xe device structure
> diff --git a/drivers/gpu/drm/xe/xe_drm_ras.h b/drivers/gpu/drm/xe/xe_drm_ras.h
> index 723229b2cffb..a6fc2255986d 100644
> --- a/drivers/gpu/drm/xe/xe_drm_ras.h
> +++ b/drivers/gpu/drm/xe/xe_drm_ras.h
> @@ -13,6 +13,7 @@ struct xe_device;
>   	for (i = 0; i < DRM_XE_RAS_ERR_SEV_MAX; i++)
>   
>   int xe_drm_ras_init(struct xe_device *xe);
> +int xe_drm_ras_register_retired_pages(struct xe_device *xe);
>   void xe_drm_ras_event(struct xe_device *xe, u32 component, u32 severity, u32 value);
>   
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index d14ee40d0440..39895f6a040c 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -1519,6 +1519,8 @@ int xe_ras_init(struct xe_device *xe)
>   	get_offline_list(xe);
>   	get_offline_queue(xe);
>   
> +	xe_drm_ras_register_retired_pages(xe);
> +
>   	/*
>   	 * During probe, process and log any errors detected by firmware while the driver was not
>   	 * loaded. Critical errors such as Punit and CSC are reported through Pcode init failure,
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> index 36d47de8b11b..7658ce9f1bd9 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> @@ -10,6 +10,7 @@
>   #include <drm/drm_managed.h>
>   #include <drm/drm_drv.h>
>   #include <drm/drm_buddy.h>
> +#include <drm/drm_ras.h>
>   #include <uapi/drm/xe_drm.h>
>   
>   #include <drm/ttm/ttm_placement.h>
> @@ -625,6 +626,63 @@ u64 xe_ttm_vram_get_avail(struct ttm_resource_manager *man)
>   	return avail;
>   }
>   
> +/**
> + * xe_ttm_vram_get_retired_pages - Get a snapshot of the retired VRAM pages
> + * @xe: xe device instance
> + * @list: drm-ras snapshot to add the retired pages to
> + *
> + * Return: 0 on success, negative error code otherwise.
> + */
> +int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_pages *list)
> +{
> +	struct xe_ttm_vram_offline_resource *pos;
> +	struct drm_ras_retired_page page;
> +	struct xe_tile *tile;
> +	u8 id;
> +	int ret;
> +
> +	for_each_tile(tile, xe, id) {
> +		struct xe_vram_region *vr = tile->mem.vram;
> +		struct ttm_resource_manager *man;
> +		struct xe_ttm_vram_mgr *mgr;
> +
> +		man = ttm_manager_type(&xe->ttm, XE_PL_VRAM0 + id);
> +		if (!man || !vr)
> +			continue;
> +		mgr = to_xe_ttm_vram_mgr(man);
> +
> +		guard(mutex)(&mgr->lock);
> +
> +		list_for_each_entry(pos, &mgr->offlined_pages, offlined_link) {
> +			page = (struct drm_ras_retired_page) {
> +				.address = pos->addr + vr->dpa_base,
> +				.size = PAGE_SIZE,
> +				.status = DRM_RAS_RETIRED_PAGE_STATUS_RETIRED,
> +			};
> +
> +			ret = drm_ras_retired_pages_add(list, &page);
> +			if (ret)
> +				return ret;
> +		}
> +
> +		list_for_each_entry(pos, &mgr->queued_pages, queued_link) {
> +			page = (struct drm_ras_retired_page) {
> +				.address = pos->addr + vr->dpa_base,
> +				.size = PAGE_SIZE,
> +				.status = pos->status == XE_PAGE_RESERVE_FAIL ?
> +					  DRM_RAS_RETIRED_PAGE_STATUS_FAILED :
> +					  DRM_RAS_RETIRED_PAGE_STATUS_PENDING,
> +			};
> +
> +			ret = drm_ras_retired_pages_add(list, &page);
> +			if (ret)
> +				return ret;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
>   static int xe_ttm_vram_purge_page(struct xe_device *xe, struct xe_bo *bo)
>   {
>   	u32 q_flag = DRM_XE_EXEC_QUEUE_BAN_REASON_PAGE_OFFLINE;
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> index d77f067d197b..7fdcd9836148 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> @@ -9,6 +9,7 @@
>   #include "xe_ttm_vram_mgr_types.h"
>   
>   enum dma_data_direction;
> +struct drm_ras_retired_pages;
>   struct xe_device;
>   struct xe_tile;
>   struct xe_vram_region;
> @@ -33,6 +34,7 @@ void xe_ttm_vram_get_used(struct ttm_resource_manager *man,
>   			  u64 *used, u64 *used_visible);
>   int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr);
>   int xe_ttm_vram_inject_fault(struct xe_device *xe);
> +int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_pages *list);
>   
>   static inline struct xe_ttm_vram_mgr_resource *
>   to_xe_ttm_vram_mgr_resource(struct ttm_resource *res)
