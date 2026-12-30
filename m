Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9533A606A335
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 13:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HPia+Z57
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C01E10E2DA;
	Wed, 30 Dec 2026 13:55:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 437E010E0D7;
 Wed, 30 Dec 2026 13:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798638901; x=1830174901;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=lAGxDJm7JyLnpDxmAa8skcbHNdYIQgxczcLIdaCtjoQ=;
 b=HPia+Z57/wh8ht/47ecKRcLcFd6oDtr7UMFkITeBgLb5+XNsF7f8hofu
 Yp2j0gEGhpxOCZ6pElCGZhd/LCL68xUhZVkutv5VRMcy8QnWMBZHTKmyH
 1HRZnJr4ze9/axW9UrSa8P8pXcoTbbV+QLq+wPT7p8zBDKx6aobL+AW4O
 xEipmnMBL70YQXLSlaU+25D6vLn2nOkE8APOHBwySA/wHVLeROpPAXCch
 Aba3Vs+2MQWvtrZYpc+WDinspk3GzXjpz6GiNiFuwKrGJ0d0U64uAHJt2
 CcmLl18kHTIQM8KXcPephB5umHhRStKzFwDgDmLWm+9MwjnDxsh/mU56X g==;
X-CSE-ConnectionGUID: 4wv0DsMAS+OPHXGhpMT+wQ==
X-CSE-MsgGUID: Ly6VKln2RditRtIJuoKVTA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7501830"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7501830"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 05:55:01 -0800
X-CSE-ConnectionGUID: +cNzBaXdSMOX6uE/dKV1sw==
X-CSE-MsgGUID: lGJlBk68Qae+NdTLVtwuQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="12272176"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 05:55:01 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 05:55:00 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 05:55:00 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.30) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 05:55:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pgf/J36KOABWFsbRtNRtsDnd0WIAeyC/b+gHND/yQOF2W/Uf0ag2kF42ytYw8etSMeYLuSzIzr9CtKhLhI2g7Krx13wFf5wcRk7YkG/zMcuTUMbUnuGxpfUz1boQerr8fmG8yc1PPcVY7+CGkEDcL3WaByTeOsOstZlzyKyrXQetstGqv8cJUxHAEvYp/F3tXE8js6EaVx1KqGvuozZFhm+p04hC/rna5xGS1xpK6L/COREevtmEJmc+x69YqhSMuMaUW322fKP9LMh+Xr3YPLhwn0+NTH3khu2vLOveLSShnbv2lZ1ci3j6du4/ABQNdsuy17VBew1eJ987IulCaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lAGxDJm7JyLnpDxmAa8skcbHNdYIQgxczcLIdaCtjoQ=;
 b=CYML9Ezn6GhRfN1x4p9h9swHtCRIHE6EXngG3jsx42pCc1e8q5BljMS9tzZ5CeZI7VfAvlH7gvv201D4psOwSRfXMt39swKmLalGLpcqmEBCQwfS7AMl0mqVXVp5KY2ES3hvDS1hJq/KgGGUejAdzH2YKw803fAdqOEJTxsBtMb6lWU39rFP0ceypIHYdrPEbTfp9zA4vXHOxAB2Sa+n++o0Fp/uDUi58gmZrGWz+GK3hcK/YRm6lR/+lifvS9kOlopyXwpUR5l6zq7pHtqB32hNTKYs8DYp0zM+jevehZMRxCfuV8CMuYblqIQwrQm6sDCMN90G9ohXmhXo19g58w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6440.namprd11.prod.outlook.com (2603:10b6:930:33::9)
 by DM6PR11MB4674.namprd11.prod.outlook.com (2603:10b6:5:2a0::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 13:54:56 +0000
Received: from CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757]) by CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757%6]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 13:54:56 +0000
Message-ID: <ed136b0a-954e-485a-9959-bdc6f477b220@intel.com>
Date: Wed, 30 Dec 2026 19:24:45 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 05/19] drm/dp: Add a helper for the DP BW margin
 overhead
To: Arun R Murthy <arun.r.murthy@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@linux.intel.com>,
 <chaitanya.kumar.borah@intel.com>, <uma.shankar@intel.com>,
 <suraj.kandpal@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v11-5-e306d093b529@intel.com>
Content-Language: en-US
From: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-5-e306d093b529@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0221.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f3::11) To CY5PR11MB6440.namprd11.prod.outlook.com
 (2603:10b6:930:33::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6440:EE_|DM6PR11MB4674:EE_
X-MS-Office365-Filtering-Correlation-Id: afa21283-e68a-4eba-55e8-08df667c7cb7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261102130727099003|261009223027099003|261009221227099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: jGoeVz4F3XWj0uaP8afeINVk5FdO1TxcW36MRY58n2CnVyW0bRUa/NwsFRkRmk2wbN9obIrhb6BX8Ln8ogN3CcE8CR5Uk1G2iP3eN8WYJxFVG/fCJG3JajuwKQ4MSzJq0sEVxVPiBvge70tzoAHreWKb5VxVqYGplHD6NzvVEyFxMY+qeK1hDHslesbnq7k0zmaiAz+gJyrXt5q58CFJ5Wz1onTbXJU6C+cV/IFvpbkqFLdsVGstr0+q+RdwFeKvT1B80rHePVZZiNoUntBvOo+5cj99nkup+mHQSkxaXqYdrAjgiG54FHohSpBnj2/kjCDgsicbBaNbMXN2SoT09tnOk//Yt8GfxABxkO7WI6lQzSFLVuvGv9vH3HwX6M5GHTDbEkeyvEj4ZgFKMrFskQixwNGfDKeOGCAyuGC+2XUKH63yI/ry6rejjqA491KrM/c91grh2bP3bKhhXu/Kk2iRj7oWHs+q3fg7goRxf/mkdfu3p4uKQF9ypGr0WqqAHjfaUTSfnyzK4nFtB2GW2eRtuFEMiKAk+IwbcK4Qu03+JXE8O2KRQyBG97lADEyvFEmL9D0zeWSPeijcVUga9enBqMTEjexgm2nDV7mKNbE+EL/wZHrlLq5HcR4/ztQiJJ5PBXOPYwG/kDAYhTpCK4Eopu9M0b+ezpedPe1zCg8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6440.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102130727099003)(261009223027099003)(261009221227099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OEtXTytqMXpsbnVwLzdyeXNtajRzVWtqZGJNRFYwMFgwcENObFZhRjh1QjQ5?=
 =?utf-8?B?eFNXaU9qZHErSTVrV0QzRy9YQkhRZFgyYzU2cnZaK1VhNTY2Q2hJNU1OOU1O?=
 =?utf-8?B?eXR1dEFudlRsV0Z5N3R1eUVVMyt3OVU0bkRzT09sanJubG5TVXF3clAycWR0?=
 =?utf-8?B?RGhBcDlXWVpSRVpYTEFVbUFTYkorRzh2UGR5VjZQTnJEenNJY3NMWEI0MzZV?=
 =?utf-8?B?bkZiN1VBNDNycWxoRnRZamplYi95TzhkRlc4VUs4UnZUZXFJMDZHSGlQSk9D?=
 =?utf-8?B?c0FSeCtuaUNrSlViSFdzcGowVy9aNndkdDE1MlVrVmVqVzNwanlCeUJIL2dL?=
 =?utf-8?B?eFNkRkJpVzU5N1BGYTlVNFJ4VmpiRmtKb2dNWFJMb0k3TTFXR3dMMFZReVRo?=
 =?utf-8?B?VFB4ZXd2ekFlUGlaTVFUelhibFpWaHBiZHhPTXpFcG02c00zQ0hFR2pwQUhE?=
 =?utf-8?B?VFBZSWZEc00ydjBjOFVnWU5lTlFxM2kvaENFc3lGR21HdkhOUGRkNC9OMlZR?=
 =?utf-8?B?LzJjMXQ0Ny9oeEpBR1FSODFWQnB0Vko4WFBUd2xvdWozVHpxRkpKdVlNbERY?=
 =?utf-8?B?c2YzdVJXT2hqQ2xRbjkxOWg0dXVzbnJPa0JVbGpPeTVQbGloUTRFdGV3ay83?=
 =?utf-8?B?YlV2bXVBbVcwdnBzWC9MaFBCRnJLRkZZL3V4WnJGRXVTQk0zdmdUbGpLWnl4?=
 =?utf-8?B?a2QxQUZ3Qy9iYWRZNTh5UVRxd0tneC9lWksvZDdyVmRBR1RVbmxRc2ZTTHVR?=
 =?utf-8?B?TUdzb1hWZlhGRTBQUHJwR0g5NHc2V3BoMnV5VW9tV0RpZmNQM3o3ZFRKaWlY?=
 =?utf-8?B?bzJYNzdFRTQzTnp2MTIrZWlTeFc5cUFnQXZuSzl3Q3VYMVUveGQ0cUdPQnRJ?=
 =?utf-8?B?RFl1QjkzYzVwR1RnTTVwS0wydVcrbEFQVjFpcE5CaGp4MHlmMGpvREpCNm9q?=
 =?utf-8?B?dWh6ejd1YXhsaDNEZUxicFhId2RQU0dzc29uMERlbGQzNS9IVEFGamgvNTdv?=
 =?utf-8?B?a0hsVjdiWjdBSUpFRUx0QWJha0JDd0hqaGVBQVNpaHdwTi9zM05rRDZPRVlM?=
 =?utf-8?B?bldlK0JZQzlTMmhLRlZTUWJ5YUhDQWZ2T2Q4Q1JVWEYraHVLR1IrR1phVzgx?=
 =?utf-8?B?QnZrREt5UUxvYlo3VkpSakdzc01VWEVwbVhPQmJwaEJqWm13aTQvWHVUSXp6?=
 =?utf-8?B?UHJiQzNQWlVVY1R6cU5BUVFjSmlYTm52ZFRKeUFseE1OeWFTekNCTEs2ZXJW?=
 =?utf-8?B?SjR0YndEWUFGeUZRR0oxQWJxbkcyTEJGVGhmWUNwTE1RSWZNSzNkY2tGaEZ1?=
 =?utf-8?B?R05vak5raVdJZmNsT295Ui9Pc25CMk8yWHpkSmV6Ryt6cnlFOUtPNTJybi8v?=
 =?utf-8?B?cjlabURSbkM1c0hLb3NjZmwzQmFaUE1INGQ2L2trekpuMHNzREVZZFk2dm00?=
 =?utf-8?B?WmEzYTZDb0E1R1dnWi9DSklSMnY3YXlDeWpoWkVGT1JFbThTbnpxTko2Z3lC?=
 =?utf-8?B?RlkxYU9DQURSM0N4ZnpLb01qOUVhSkRtWW1PR2NGa1Z0SUdibTJ1R3N6THpP?=
 =?utf-8?B?dlREcW5icDZZaG5JZzM4eGVTWkI2STdoU1NiOTZBcW1EOHBza0dEUlB5M2lV?=
 =?utf-8?B?SldHMEJMUXhDWCtNMGNTSlhmVndYMHRWSVZUdlVqSVZ2dFlSK1J5UnVPeUw5?=
 =?utf-8?B?dE5EVDc4ZzREV3VWRWQwS21oSm9xald4S3JnMjdCN2tBZjNJWkR6QkRGNXRy?=
 =?utf-8?B?eEVYWitUZUl3SkIvdlVTQ3hHREdKRG9JYXp6cXFHU1pqSTdwOUdGZFhCUnp1?=
 =?utf-8?B?NE0xbVZtcDVoRGtraXU1YUs2NUVJR0ZRdERnZlhqeDg4RStkTUx4TXcvd1VC?=
 =?utf-8?B?UDlMWVIzbUdJVUIwRyt5c1ArckV4RXExSHVqRWs3dUFvQmRtSEpsMkxnWGNY?=
 =?utf-8?B?SE9oY2tkQmZKTTFEVlhsLzZaeHFLNGx4aXJ6OTE0TmREL29zNlBHcTJ2MDc0?=
 =?utf-8?B?c1hxOG1SdWVvZTh6ZDFvdVYrRk80c2lvbzhrN3FCcmFYN2ZrNWxKWC8yQWV2?=
 =?utf-8?B?T2dEVXVkWVhXUmE4TWJWVmZMWU9GNVVyZE9aNlpoQ0NLek40Q1NpU205RXVW?=
 =?utf-8?B?bGJybTBpZGQyb1k2R25iTmc3WWoxQVFVM2xkc3U0K0RBSmgwSVdnM2d5OTNB?=
 =?utf-8?B?akNhMi9kR25jd3RXUWplajlTbTlJMzh1RjhaOGVWMTlpcXIvcFE1R2w3a1Vw?=
 =?utf-8?B?NzhoSmRLMHo4TXh3aDR5eHgyU0lWdGl2RmI0d1FSMGxTOFRvaDExNXJqUXN0?=
 =?utf-8?B?RnkvSFFnY1RWblUyVG9zbDlEeDVDZUh3NGtVSjBZVGhnZ3Qva3ViQllUVG13?=
 =?utf-8?Q?96Osdi2bTsgloCDbNjZBww3IW5+JE8e9jQl5FLtiOWgKL?=
X-MS-Exchange-AntiSpam-MessageData-1: yDbNAh5ooFfC5A==
X-Exchange-RoutingPolicyChecked: llkVZ6qFhaVc4HqLRejZDqVw2UKfhZZ2EGH2YrplFvVe7jcg/ZvkKMTdalydhQ1kyLUTZT6TYxQuHVfcpsP9syS5OofowIW/6ZObnNy5iDD8u0YKG4llknxjaZp6AfTpBHr7E9sHeQcR927rc8VAVCA4m4BvSgwgWXQOl2tdPJLGAzazV61H/QIwPDul2xl6hMEKWDUC2i3mXQ7rbcbr3De1gxo6KWcCrlIZpZU2WKETzi6ZMxx6eeLaPyNdQEvVJqnJMLvkyjEn9RKaoTnxGa/rfrF1qRj+paTxitDt38aGg8MPOHxYRpW3QBp7d7Pg5yDkErOCvxKoFYgSU9jLSw==
X-MS-Exchange-CrossTenant-Network-Message-Id: afa21283-e68a-4eba-55e8-08df667c7cb7
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6440.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 13:54:56.5474 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6FF0iShXCC9oNEtFIupbmPf31ElqoG5n/ogoWFcNFeNCqHm1/dRUeCA2R6qZyXwKhduepSGWBaH0tPlHLN1aLugjKe0onEgDvxWq/46Xnq9szyhHSTfHP0zuZOVNXoRa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4674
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
> Split out the SSC/REF_CLK and FEC margin part of the BW overhead from
> drm_dp_bw_overhead(), as it doesn't depend on the timings of the stream.
> This allows calculating the BW of a stream whose symbol alignment padding
> is accounted for by other means, for instance by an effective bpp.
>
> v8: Fix the flag names in the kernel-doc, DRM_DP_OVERHEAD_x ->
>      DRM_DP_BW_OVERHEAD_x (Sashiko)
>
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> ---
>   drivers/gpu/drm/display/drm_dp_helper.c | 94 +++++++++++++++++++++------------
>   include/drm/display/drm_dp_helper.h     |  1 +
>   2 files changed, 61 insertions(+), 34 deletions(-)
>
> diff --git a/drivers/gpu/drm/display/drm_dp_helper.c b/drivers/gpu/drm/display/drm_dp_helper.c
> index 2b6ce05556b0dcc07bb1fd91436b56097ab339b6..102af93402d3292ee70a13d34191c66d977600b3 100644
> --- a/drivers/gpu/drm/display/drm_dp_helper.c
> +++ b/drivers/gpu/drm/display/drm_dp_helper.c
> @@ -4773,45 +4773,23 @@ int drm_dp_link_symbol_cycles(int lane_count, int pixels, int dsc_slice_count,
>   EXPORT_SYMBOL(drm_dp_link_symbol_cycles);
>   
>   /**
> - * drm_dp_bw_overhead - Calculate the BW overhead of a DP link stream
> - * @lane_count: DP link lane count
> - * @hactive: pixel count of the active period in one scanline of the stream
> - * @dsc_slice_count: number of slices for DSC or '0' for non-DSC
> - * @bpp_x16: bits per pixel in .4 binary fixed point
> - * @flags: DRM_DP_OVERHEAD_x flags
> - *
> - * Calculate the BW allocation overhead of a DP link stream, depending
> - * on the link's
> - * - @lane_count
> - * - SST/MST mode (@flags / %DRM_DP_OVERHEAD_MST)
> - * - symbol size (@flags / %DRM_DP_OVERHEAD_UHBR)
> - * - FEC mode (@flags / %DRM_DP_OVERHEAD_FEC)
> - * - SSC/REF_CLK mode (@flags / %DRM_DP_OVERHEAD_SSC_REF_CLK)
> - * as well as the stream's
> - * - @hactive timing
> - * - @bpp_x16 color depth
> - * - compression mode (@dsc_slice_count != 0)
> - * Note that this overhead doesn't account for the 8b/10b, 128b/132b
> - * channel coding efficiency, for that see
> - * @drm_dp_link_bw_channel_coding_efficiency().
> + * drm_dp_bw_margin_overhead - Calculate the margin BW overhead of a DP link stream
> + * @flags: DRM_DP_BW_OVERHEAD_x flags
> + *
> + * Calculate the part of the BW allocation overhead of a DP link stream which
> + * only depends on the link's
> + * - FEC mode (@flags / %DRM_DP_BW_OVERHEAD_FEC)
> + * - SSC/REF_CLK mode (@flags / %DRM_DP_BW_OVERHEAD_SSC_REF_CLK)
> + * and not on the stream's timings, that is the overhead excluding the one
> + * from the symbol alignment padding calculated by drm_dp_bw_overhead(). This
> + * is useful if the symbol alignment is accounted for in another way, for
> + * instance by the stream's effective bpp.
>    *
>    * Returns the overhead as 100% + overhead% in 1ppm units.
>    */
> -int drm_dp_bw_overhead(int lane_count, int hactive,
> -		       int dsc_slice_count,
> -		       int bpp_x16, unsigned long flags)
> +int drm_dp_bw_margin_overhead(unsigned long flags)
>   {
> -	int symbol_size = flags & DRM_DP_BW_OVERHEAD_UHBR ? 32 : 8;
> -	bool is_mst = flags & DRM_DP_BW_OVERHEAD_MST;
>   	u32 overhead = 1000000;
> -	int symbol_cycles;
> -
> -	if (lane_count == 0 || hactive == 0 || bpp_x16 == 0) {
> -		DRM_DEBUG_KMS("Invalid BW overhead params: lane_count %d, hactive %d, bpp_x16 " FXP_Q4_FMT "\n",
> -			      lane_count, hactive,
> -			      FXP_Q4_ARGS(bpp_x16));
> -		return 0;
> -	}
>   
>   	/*
>   	 * DP Standard v2.1 2.6.4.1
> @@ -4845,6 +4823,54 @@ int drm_dp_bw_overhead(int lane_count, int hactive,
>   	WARN_ON((flags & DRM_DP_BW_OVERHEAD_UHBR) &&
>   		(flags & DRM_DP_BW_OVERHEAD_FEC));
>   
> +	return overhead;
> +}
> +EXPORT_SYMBOL(drm_dp_bw_margin_overhead);
> +
> +/**
> + * drm_dp_bw_overhead - Calculate the BW overhead of a DP link stream
> + * @lane_count: DP link lane count
> + * @hactive: pixel count of the active period in one scanline of the stream
> + * @dsc_slice_count: number of slices for DSC or '0' for non-DSC
> + * @bpp_x16: bits per pixel in .4 binary fixed point
> + * @flags: DRM_DP_BW_OVERHEAD_x flags
> + *
> + * Calculate the BW allocation overhead of a DP link stream, depending
> + * on the link's
> + * - @lane_count
> + * - SST/MST mode (@flags / %DRM_DP_BW_OVERHEAD_MST)
> + * - symbol size (@flags / %DRM_DP_BW_OVERHEAD_UHBR)
> + * - FEC mode (@flags / %DRM_DP_BW_OVERHEAD_FEC)
> + * - SSC/REF_CLK mode (@flags / %DRM_DP_BW_OVERHEAD_SSC_REF_CLK)
> + * as well as the stream's
> + * - @hactive timing
> + * - @bpp_x16 color depth
> + * - compression mode (@dsc_slice_count != 0)
> + * Note that this overhead doesn't account for the 8b/10b, 128b/132b
> + * channel coding efficiency, for that see
> + * @drm_dp_link_bw_channel_coding_efficiency().
> + *
> + * Returns the overhead as 100% + overhead% in 1ppm units.
> + */
> +int drm_dp_bw_overhead(int lane_count, int hactive,
> +		       int dsc_slice_count,
> +		       int bpp_x16, unsigned long flags)
> +{
> +	int symbol_size = flags & DRM_DP_BW_OVERHEAD_UHBR ? 32 : 8;
> +	bool is_mst = flags & DRM_DP_BW_OVERHEAD_MST;
> +	u32 overhead;
> +	int symbol_cycles;
> +
> +	if (lane_count == 0 || hactive == 0 || bpp_x16 == 0) {
> +		DRM_DEBUG_KMS("Invalid BW overhead params: lane_count %d, hactive %d, bpp_x16 "
> +			      FXP_Q4_FMT "\n",
> +			      lane_count, hactive,
> +			      FXP_Q4_ARGS(bpp_x16));
> +		return 0;
> +	}
> +
> +	overhead = drm_dp_bw_margin_overhead(flags);
> +
>   	symbol_cycles = drm_dp_link_symbol_cycles(lane_count, hactive,
>   						  dsc_slice_count,
>   						  bpp_x16, symbol_size,
> diff --git a/include/drm/display/drm_dp_helper.h b/include/drm/display/drm_dp_helper.h
> index f497c9f3a55040aa86eaaa48a1c9e28edf496ef2..d1d34f01b7ede0c71fea7fd8e404d7c7ad7055ca 100644
> --- a/include/drm/display/drm_dp_helper.h
> +++ b/include/drm/display/drm_dp_helper.h
> @@ -1029,6 +1029,7 @@ int drm_dp_pcon_convert_rgb_to_ycbcr(struct drm_dp_aux *aux, u8 color_spc);
>   #define DRM_DP_BW_OVERHEAD_FEC		BIT(3)
>   #define DRM_DP_BW_OVERHEAD_DSC		BIT(4)
>   
> +int drm_dp_bw_margin_overhead(unsigned long flags);
>   int drm_dp_bw_overhead(int lane_count, int hactive,
>   		       int dsc_slice_count,
>   		       int bpp_x16, unsigned long flags);
>
Changes look good to me:
Reviewed-by: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>

