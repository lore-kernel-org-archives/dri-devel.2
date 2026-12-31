Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194CF606A684
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 14:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fYodXmZ2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7825710E3DE;
	Thu, 31 Dec 2026 14:08:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 078F210E031;
 Thu, 31 Dec 2026 14:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798726098; x=1830262098;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=dAemUm48rfy8rURXaT5gt5egdc3jUZafOD0zuzMwX+s=;
 b=fYodXmZ2EKXVKGZRyNwcZVtXxleO9e75fdLFL4XianoMBr2HkcrDheXI
 zg3dEoDIvwRE4Vhp9hP/mFlbiV4fC3kLCOra96cZkCRaj5toZyoe9BFWo
 T+1BoIEXCmjGUDyYuDz5yEAUvmZ8w9/LvlJaMSGkD5nb5MgirxwWIlzq0
 Lrif2FJzAnuE0aKWE9SZBdKr+Dces7a5VjvDyUY7r7iQdvulYOke5ZVQC
 U6nH01f+GWFD9fxk4j/c9b3LrUHUd2kc59FMJr/ChFF+LN3llDCoIgFxa
 5tH25vl+HP6msvcAnAG+ipJpsKjY5ga9dDU+ar4s4bpCbOTP0ce7v8AT1 A==;
X-CSE-ConnectionGUID: JPXfReINT4GQD2s+mBmtWQ==
X-CSE-MsgGUID: iBQn+h4KTgSs4tNWHGheYw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7652011"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7652011"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 06:08:18 -0800
X-CSE-ConnectionGUID: nJl1pDSXS+aFxVcJVT9U1g==
X-CSE-MsgGUID: 4w3kRHqwT8a6RmbGOd5QOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; d="scan'208";a="20863245"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 06:08:18 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 06:08:16 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 06:08:16 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.52) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 06:08:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c6d/SYZ1gnd68ntYd6sOcMcN1DTPbGTM8ztzC+/F/huokHZiaBpPi52mRIjPoWbMJE92FHH8OkT7fRm9E7TXtTuwq4HqgVupQy/66R8F3Q/r4dUtNYciJ3/l2/MtgvmR4f29Iw8jBNVHnkPpR6jt906bGMFdb2IhBQhnxpCzFjJR8slaU2Sj80eN+TLbKoFkPdJ3gUWbgS4wxVB8TY0oEu9bX4NEsERaNsxdV/j0HscQcgZJc0l7CbQu4OEM4XvcWGLSAHHvre99V24HfmV0bFDTQEYZpe508Y17ONGiPDcXPgdIgrV0e1IhlHQCjGVm2yaQV/gWO3fEMk01Fl2VhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dAemUm48rfy8rURXaT5gt5egdc3jUZafOD0zuzMwX+s=;
 b=UZ8uwh03yxeDVAUCwOrJdyv1cTHKGiLxB/dykVZ7GwTN1Qf5o4MCjijqx111DAmx4Xw/mvWiLVrB33tT4YbdIaSwIhueUjPTmwZVrLj+pM/PPuQp304fXy+W3hbGYNX/vBl6JdL4WsAoxVzAKxzesZo40/wS6yRzSG7lj8FW9Qej5K1XG3DuSWsSn94CSrAfuaZr3bjDBbdN7fQopCh0/pCeGUO3eJY94Su0vpt2AWYCyxj/mwkQjDFraTNk2gCM69mYCdY3bKUR/Oj5mRVYhll6t+VlhkDwZVLaz6KjZGcMEBz5V1CyNniK6OuAAB1cxTiEx2ggqVUhqvUw/R4rSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6440.namprd11.prod.outlook.com (2603:10b6:930:33::9)
 by DSVPR11MB9914.namprd11.prod.outlook.com (2603:10b6:8:45a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 14:08:14 +0000
Received: from CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757]) by CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757%6]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 14:08:13 +0000
Message-ID: <5654cf33-8522-4602-a982-861554593f50@intel.com>
Date: Thu, 31 Dec 2026 19:38:03 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 10/19] drm/i915/dp: Compute the DP symbol based timing
 generator parameters
To: Arun R Murthy <arun.r.murthy@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@linux.intel.com>,
 <chaitanya.kumar.borah@intel.com>, <uma.shankar@intel.com>,
 <suraj.kandpal@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v11-10-e306d093b529@intel.com>
Content-Language: en-US
From: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-10-e306d093b529@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0053.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b8::15) To CY5PR11MB6440.namprd11.prod.outlook.com
 (2603:10b6:930:33::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6440:EE_|DSVPR11MB9914:EE_
X-MS-Office365-Filtering-Correlation-Id: 81767548-fdbc-4a8e-3409-08df6747825c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|261102130727099003|261026140227099003|261026121527099003|261028144727099003|6133799003|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: 1Dpb1DpejbqUrPrVLPASFb/7zHa+ODVccZ3rTJJgQslqKiN7E3oE60825do/JqYDwnesLTdM32hufSvmesrGzCqed/wSQtziZ5pmnbGBUTV+hXvQjBVosZHu8hwzuLhSfOw1TD88j9OksXp+iskezjha88G9J0lP4NnyfTn+KJLc4SUmXS/STzIrB2EQv3ZgOFE73bg4UK01w2JWHWFXstf+Y28lRiF4h7EPzNTU81HdvPIb80tCOeR1/uKU5f1zT1+wEYOZfiZ/8BT1tASuWgg5uTG71GlSz079kFFAHQ94sw9ebvVQwoIF38SO6u+gHkE+PwDqxcVIDHBggBtqgf7uFYF68Pf15RmEpAAi92zzjOiBk8Fca9m54XuJNq7zOt+HRhLrlWpdNTaDmt9X9K17j1/Xazt4i+58dXtuwrknGh1Q2diNV3sZvcL3xlwf4DNDDksEFqg3Jp/hVItiv9Mro7S5oYZgYGqvSKbaPooQk4CgMbt/KgRrCu7DuhL3pzktuflBEq+sOdDi5kTmWnoOdL2uH9EHb9o8+XcVZhLTE/b6uprUz6uasJqxyvyQJ6iniYSsgvcSa0+hFXlQLDu5yPUu+Spd+HtzcT9USYtTP6sjMvewj2CaJUezt40azo4aSvLte/bpL/dW39Be5uNCpaF4eq02y+GrB8HmpPg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6440.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(261102130727099003)(261026140227099003)(261026121527099003)(261028144727099003)(6133799003)(4143699003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QUFTZFllakdzbHAwZGFMdlBPSy91QjNxWUE3UzgrY2h4MktVWVVoRmVGUmpI?=
 =?utf-8?B?V21mRTN3bWo3SzhuL1VLbi8wTjJKWUd4c0pqRzF6cXBzVkxsMkMwdU9HQ1VB?=
 =?utf-8?B?aVJ0cjkrbm54MU9ZSnVQYmptTWk4bjQ5Y0lkdjJ5clV4WHVQZDZ1OTJHczc1?=
 =?utf-8?B?RksyZzRzT0dJNmhobGtRSU1Oc05nWDZwak10clJYcFNQZDdaQnRRYmRmR0Jt?=
 =?utf-8?B?Yzh5Q2JUYThvTXJPWXdoMWxqc3NMWUczR2s5emxrMW9KTHBRU2hZVnU2MzEr?=
 =?utf-8?B?N0c2ZnUvSVF6dWZPem9menlLVzk3SVd5UE5pWVJ6Q2lxVGl6andFYWl1eFZV?=
 =?utf-8?B?ZDVnUmQ4WlY2K2VUTU1aemovSlFUMXlFVmJIUGpCWVRhZTh5TWl3b1p5bHFo?=
 =?utf-8?B?ZEtqaGhGWGVUUWFNVnJXU2ZuL3l3RzBrOUZWNjNSeW4vQXF0aS92NGgweEQy?=
 =?utf-8?B?Qjh1YzVwbDhFZEpqMys1RFNFK1F5VnIxQUswRGNRaTM1RmVleUFCbDBPNEgv?=
 =?utf-8?B?M29HU3RONEFyNXRFdlI3a2cyUmZMR0YzSkZCN1R1c2NwV0U2Rkpna3Vib2dF?=
 =?utf-8?B?V2JCTDMrQ0gvV3NPYkh2V01CRGpxaFlqbHpuNzhZbStobnNRS1ZXVndOYVZr?=
 =?utf-8?B?Q25vSHJJd3AzWXV2aTVZdGx4NzV1di9NM250QkxXTjA0OE5HNmNnLzROdGhz?=
 =?utf-8?B?VjJTZEU3MHVlbHdvNHJhWlYvTklRQzVld2tidEZDeHdaa0dSVVMrQXViNnNj?=
 =?utf-8?B?REdJd0xlZjRsMnhJN2lwNDNGZ1BWSFV3RGwvak9SR3E0aENCTHhyNDkwdHkr?=
 =?utf-8?B?RS9Ec2lESHoxUFdOWmFFZytsQzZZZVJPWkx5cGJXdmgySWp4MlljaFMrTHVn?=
 =?utf-8?B?bE5HU0JQVGtHTmZUOGFCSlNXdUNSaG5NMU5SbkUzd01vTjlpNXdJMStVYks2?=
 =?utf-8?B?TGxnVmo1MWdOTHFBKzJ3UmZPNTR3ZXBadXhmMXlIaEJDY1ZTcnVUaVc1VmZO?=
 =?utf-8?B?SW9LN3BkRTlPM09ZYlpRK2JCeHFOY0dnMy8wV2syQnZ4YUw5dWNZcVJ0Y2VK?=
 =?utf-8?B?ak42Q3JhTVFMV3g3RHdxU0kzc2VxaEloQXkrRjQ1bUhDTHBONnJwc0daTjg5?=
 =?utf-8?B?eU8xMGR5Yzl5T2xCY1JweEM3VmVOYUFITXAwYXgrZWxFeXhIWkoybUR1a1NL?=
 =?utf-8?B?ODFHOVZlb2IzQXMvTElPZHVoMHI3RGZrR1pYdWZqdDROKzh6ayt1bkcwMGNn?=
 =?utf-8?B?RloyZVpGVEVNbXpzOW5xQVhmRHgzS0FTK2IzWGhvZUNvczZZUWdSSlZ6L3Ar?=
 =?utf-8?B?UE1VTWJHU1ZIRDcwNFRVZ0ZaVzdLWmNYck96QzJid2p1Um9ydkNzQmJMNzRS?=
 =?utf-8?B?R254d0dwenJIMEhaK1NlV2ozRUdXd1A3KzRzR1hham9BeGV2YXEzamZQd2Fw?=
 =?utf-8?B?ZXlTT3IwODJJRjRibmVNUW5aYjNZak1scWZMbms0RGNFVVNLcWZiRTh3YmtF?=
 =?utf-8?B?dGNjQlg5ZDNieDFmTGhTU3FpUWE1OWVuemF0cmUyeklrNDJMMjNhdmdxOGRm?=
 =?utf-8?B?UHo0VHdCQ3RtZlNQSHIxSk4rNVZ0RHczQXcwazhCQW1GQ0V2ayt1M21Zb3BR?=
 =?utf-8?B?dVVVZkJzUkJILzV0L3VBMWN2RVBJUzJPYi9Ub3pCZkMxNVJoeTNYZXNUN0Fq?=
 =?utf-8?B?THc3bC9jR0NFWkdWUE5RSU16SlNDYm9HZWRabDlpT0V5V2NRd3F6SGwxcWl1?=
 =?utf-8?B?enprMWIzQ0kzaUFteDhIYSt6TWVrcnVoL3I2dHAxbFJjTXUrMEZvaTlCa3E1?=
 =?utf-8?B?bXVuTUI3RkdMUkVFa3pNVjZ4RVprcEVMQ0NLWGVLVFdaRXJwcFU4dDZocUsr?=
 =?utf-8?B?TEoybCtQdGlsczBFY1A1aUM1dFpEeDh6N3pscTZKanU2ZGxVSGdLNEQ1YUtx?=
 =?utf-8?B?UUFSTDFnZlVmc2FCNEJNSVA2NkhBRWlKQWE4TFZLTTZUdkN1UG9DSlNjN2da?=
 =?utf-8?B?a09TWGhZZlQzYlFPeVdyZk9xSVhidGhiNEpWZFptOFJqaU85RkxxcTcwVWJH?=
 =?utf-8?B?S01ETkdKWEZjUE5BK0hrd0h0V2R2MU8vRXVDVitkT0FpSWorbUZ4MGcxVjcx?=
 =?utf-8?B?SmtlcWc5aXdNL1l3V2RxTlhRYzNOcTQ0WXpBMFJkTGR0STNlZVlhUXMraHJa?=
 =?utf-8?B?MUdMN2ErZkdRQkp6YVIzMzdOQ3dHeTVSMGxyZGJ0T1lpajd6c0pQSGl1bit1?=
 =?utf-8?B?eUxNSzRiekxuOVg0eDcrOUpvMXFCV2tPL2ZFUFB3WnFJRkV5Ni9yazcvNFJj?=
 =?utf-8?B?ejlENHVJVkpmNkVMbXJ6c1BQRWVIQVNVREpDcVZvN3RRUGl3WU02c2hZMThL?=
 =?utf-8?Q?h1+XFJxafQCqoIWSQSjyOJIqAhYN53OvpnoXv?=
X-Exchange-RoutingPolicyChecked: Q/tUpmnqTOqxrcnNduDhVsW32gMDKElt1EHH3AtjILVXkS5QQV2oLb/WbLNeids3kLtKCAgAzEKWkgvSJuB9Y5GaI/EnGzu6/SkDm8Nsqciq00kjXzr1BhAa+kBjlXvLHivvVhPhT26oiCxuzofavAsxKYXnpEEFZ5P3KYSUCkE0nq8Rzh8KnrDJxhKrBNDuAEdSKu0kpx4AvsWklPmKBlEnO6m46kH9jr3SXQFlOQDqeQc07ufMsocQ/8An7XQ9/Sd/kAgH95oGJadQbIeIoRO2ccdDzJZl886zPfLWNdc5CE7boQuPs4+x1MpGuZNa5ibixeo0UrA6fW2xYXdMYQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 81767548-fdbc-4a8e-3409-08df6747825c
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6440.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 14:08:13.8286 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gNoyJIUFtAaz0pB8WKGSO/xLeJqZSYPicchdrkDZ2XvNzOwgo93tqtN5hYRMlOVQ27nxNxv5SvMwLi9QAd0VcGv/Vvow4sPdN7DKDMUMtRLlzDsOMaFbfpeI7coHDpFE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB9914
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
> Xe3p has a DP link layer (LL) symbol based timing generator, which
> makes the per-line symbol insertion for 8b/10b MST and 128b/132b
> SST/MST compliant with the DP 2.1 hblank symbol cycle count, reducing
> the line-to-line hblank jitter that some sinks can't handle.
>
> Compute the LL symbol HACT/HTOTAL/CHUNK_SIZE of a stream and its Data
> M/N for the SST, eDP and MST streams using the timing generator. The
> Data M/N registers are 128 bits wide, so the Data M/N is computed as 128
> bit values, without reducing them apart from the GCDs of the pixel
> clock/link rate and of the SSC efficiency, to keep the full precision.
>
> The PLL used, and with that if SSC is enabled, is only known later, so
> compute the Data M/N for both the SSC disabled and enabled case.
>
> The link config search already made sure the stream fits the timing
> generator, so a stream not fitting here is a bug, which is warned about.
>
> The timing generator is not used yet, intel_dp_use_symbol_tg() still
> returns false.
>
> v3: Move crtc parameters, checker and dump to new patch (Suraj)
> v4: dpcd caps bases ssc capability => intel_panel_use_ssc (Suraj)
>      Use gcd() from linux/gcd.h
> v5: Replace the MSO/eDP splitter check with a drm_WARN_ON(), MSO is
>      only used with 8b/10b SST.
>      Use crtc_hdisplay/crtc_htotal to match crtc_clock
>      Compute the Data M/N for both the SSC disabled and enabled case, as
>      the PLL used (TBT PLL: no SSC) is only known later
> v8: Don't fill in a default Data M/N, the PLL selection does it
>      (Chaitanya)
>      Split the BW model, the Min Hblank skip and the PLL handling to
>      separate patches (Chaitanya)
>
> Bspec: 68922
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_dp.c     | 144 ++++++++++++++++++++++++++++
>   drivers/gpu/drm/i915/display/intel_dp.h     |   3 +
>   drivers/gpu/drm/i915/display/intel_dp_mst.c |   5 +
>   3 files changed, 152 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index 0a01dc693a4ae66be80843ce0d4e3bcb3e2ed7e5..395b59b4b56964fd45eaa0c6804d37b87e8d15e4 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -26,6 +26,7 @@
>    */
>   
>   #include <linux/export.h>
> +#include <linux/gcd.h>
>   #include <linux/i2c.h>
>   #include <linux/iopoll.h>
>   #include <linux/log2.h>
> @@ -4050,6 +4051,145 @@ int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst
>   	return intel_dp_effective_data_rate(mode_clock, bw_bpp_x16, bw_overhead);
>   }
>   
> +/* 64 x 64 -> 128 bit multiplication, result as {lo, hi} */
> +static void intel_dp_mul_u64_u64(u64 a, u64 b, u64 res[2])
> +{
> +	res[0] = a * b;
> +	res[1] = mul_u64_u64_shr(a, b, 64);
> +}
> +
> +/* Compare two {lo, hi} 128 bit values */
> +static int intel_dp_cmp_u128(const u64 a[2], const u64 b[2])
> +{
> +	if (a[1] != b[1])
> +		return a[1] > b[1] ? 1 : -1;
> +
> +	if (a[0] != b[0])
> +		return a[0] > b[0] ? 1 : -1;
> +
> +	return 0;
> +}
> +
> +/* Compute the DP link layer (LL) symbol based timing generator parameters */
> +int intel_dp_compute_symbol_tg(struct intel_dp *intel_dp,
> +			       struct intel_crtc_state *crtc_state,
> +			       const struct drm_connector_state *conn_state)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state);
> +	const struct drm_display_mode *adjusted_mode =
> +					&crtc_state->hw.adjusted_mode;
> +	struct intel_connector *connector = to_intel_connector(conn_state->connector);
> +	struct intel_dp_symbol_tg *tg = &crtc_state->dp_symbol_tg;
> +	bool is_uhbr = intel_dp_is_uhbr(crtc_state);
> +	int symbol_size = is_uhbr ? 32 : 8;
> +	struct intel_dp_symbol_tg_cycles cycles;
> +	int hactive_cycles, hblank_cycles, chunk_cycles;
> +	int dsc_slices, link_bpp_x16;
> +	u32 ch_num, ch_den, ssc_num, ssc_den, spread_x1000, link_rate_mbps;
> +	u32 rate_gcd, ssc_gcd;
> +	u64 data_m[2][2], data_n[2][2];
> +	bool ssc_allowed;
> +	int ssc;
> +
> +	memset(tg, 0, sizeof(*tg));
> +
> +	/* The symbol based timing generator is used for 8b/10b MST and 128b/132b SST/MST */
> +	if (!intel_dp_use_symbol_tg(connector,
> +				    intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST),
> +				    is_uhbr))
> +		return 0;
> +
> +	/* MSO is only used with 8b/10b SST, where the symbol TG isn't used */
> +	if (drm_WARN_ON(display->drm, crtc_state->splitter.enable))
> +		return -EINVAL;
> +
> +	intel_dp_compute_dsc_slices_and_link_bpp(crtc_state, &dsc_slices, &link_bpp_x16);
> +
> +	intel_dp_symbol_tg_calc_cycles(adjusted_mode->crtc_hdisplay,
> +				       adjusted_mode->crtc_htotal, link_bpp_x16,
> +				       dsc_slices, crtc_state->output_format,
> +				       is_uhbr, &cycles);
> +	hactive_cycles = cycles.hactive;
> +	hblank_cycles = cycles.hblank;
> +	chunk_cycles = cycles.chunk;
> +
> +	/* The link config search already checked that the timings fit. */
> +	if (drm_WARN(display->drm, !intel_dp_symbol_tg_cycles_in_range(&cycles),
> +		     "LL symbol timings out of range (hactive %d, hblank %d, chunk %d)\n",
> +		     hactive_cycles, hblank_cycles, chunk_cycles))
> +		return -EINVAL;
> +
> +	if (is_uhbr) {
> +		ch_num = 1568768;
> +		ch_den = 1622115;
> +	} else if (crtc_state->fec_enable) {
> +		ch_num = 51200;
> +		ch_den = 65537;
> +	} else {
> +		ch_num = 8;
> +		ch_den = 10;
> +	}
> +
> +	/*
> +	 * spread_x1000 is the spread in % multiplied by 1000, so 500 means 0.5%.
> +	 * ssc_den * spread_x1000 / (200 * 1000) is ssc_den * (Spread_Amount / 200).
> +	 *
> +	 * With 0.5% spread: 100000 * 500 / 200000 = 250, so ssc_num = 99750.
> +	 * The efficiency is 99750 / 100000 = 0.9975, which equals 1 - 0.5 / 200.
> +	 * With no SSC the spread is 0, so ssc_num = ssc_den and the efficiency
> +	 * is 1.
> +	 *
> +	 * SSC is used only if both the panel/VBT policy and the sink allow it,
> +	 * same as for the PHY PLL programming. The PLL that will be used, and
> +	 * with that if SSC is enabled, is only known when the PLLs are computed,
> +	 * and for Type-C ports at the time of enabling the port, as the TBT PLL
> +	 * is used without SSC. So compute the Data M/N for both the SSC enabled
> +	 * and the SSC disabled case, intel_dp_symbol_tg_select_mn() selects the
> +	 * one matching the PLL.
> +	 */
> +	ssc_den = 100000;
> +	ssc_allowed = intel_dp_symbol_tg_ssc_allowed(intel_dp);
> +
> +	/* The link rate in Mbps, port_clock is in 10 kbps units */
> +	link_rate_mbps = crtc_state->port_clock / 100;
> +
> +	rate_gcd = gcd(adjusted_mode->crtc_clock, link_rate_mbps);
> +
> +	for (ssc = 0; ssc < 2; ssc++) {
> +		spread_x1000 = ssc && ssc_allowed ? 500 : 0;
> +		ssc_num = ssc_den - DIV_ROUND_CLOSEST(ssc_den * spread_x1000, 200 * 1000);
> +		ssc_gcd = gcd(ssc_num, ssc_den);
> +
> +		intel_dp_mul_u64_u64((u64)(adjusted_mode->crtc_clock / rate_gcd) *
> +				     LL_SYMBOLS_PER_CYCLE * symbol_size * ch_den,
> +				     (u64)(hactive_cycles + hblank_cycles) * (ssc_den / ssc_gcd),
> +				     data_m[ssc]);
> +		intel_dp_mul_u64_u64((u64)(link_rate_mbps / rate_gcd) * crtc_state->lane_count *
> +				     adjusted_mode->crtc_htotal * 1000,
> +				     (u64)ch_num * (ssc_num / ssc_gcd),
> +				     data_n[ssc]);
> +
> +		/* The link config search already checked that the stream fits. */
> +		if (drm_WARN(display->drm, intel_dp_cmp_u128(data_m[ssc], data_n[ssc]) > 0,
> +			     "LL symbol data M/N ratio exceeds 1.0 (SSC %s)\n",
> +			     str_enabled_disabled(ssc)))
> +			return -EINVAL;
> +	}
> +
> +	tg->enable = true;
> +	tg->hactive = hactive_cycles;
> +	tg->htotal = hactive_cycles + hblank_cycles;
> +	tg->chunk_size = chunk_cycles;
> +	for (ssc = 0; ssc < 2; ssc++) {
> +		tg->mn[ssc].data_m[0] = data_m[ssc][0];
> +		tg->mn[ssc].data_m[1] = data_m[ssc][1];
> +		tg->mn[ssc].data_n[0] = data_n[ssc][0];
> +		tg->mn[ssc].data_n[1] = data_n[ssc][1];
> +	}
> +
> +	return 0;
> +}
> +
>   int
>   intel_dp_compute_config(struct intel_atomic_state *state,
>   			struct intel_encoder *encoder,
> @@ -4148,6 +4288,10 @@ intel_dp_compute_config(struct intel_atomic_state *state,
>   		intel_dp_check_m_n_ratio(pipe_config, &pipe_config->dp_m_n);
>   	}
>   
> +	ret = intel_dp_compute_symbol_tg(intel_dp, pipe_config, conn_state);
> +	if (ret)
> +		return ret;
> +
>   	intel_dp_compute_min_hblank(pipe_config);
>   
>   	/* FIXME: abstract this better */
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
> index bd508393886906567e9605e87007aff0941635cf..27e9bd7c40da12b811ec7a1902efb13f34969e25 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.h
> +++ b/drivers/gpu/drm/i915/display/intel_dp.h
> @@ -232,6 +232,9 @@ int intel_dp_stream_link_required(struct intel_connector *connector, bool is_mst
>   				  int dsc_slice_count,
>   				  enum intel_output_format output_format,
>   				  int link_bpp_x16, unsigned long bw_overhead_flags);
> +int intel_dp_compute_symbol_tg(struct intel_dp *intel_dp,
> +			       struct intel_crtc_state *crtc_state,
> +			       const struct drm_connector_state *conn_state);
>   
>   int intel_dp_dsc_bpp_step_x16(const struct intel_connector *connector);
>   void intel_dp_dpcd_set_probe(struct intel_dp *intel_dp, bool force_on_external);
> diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/drm/i915/display/intel_dp_mst.c
> index a6f6186d0cd085e000400ea37cc4ec25b1e59b0a..6ee1e37e4529a9883b9915dbf1317427d9a950d1 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c
> @@ -811,6 +811,11 @@ static int mst_stream_compute_link_for_joined_pipes(struct intel_atomic_state *s
>   			return -EINVAL;
>   	}
>   
> +	ret = intel_dp_compute_symbol_tg(connector->mst.dp,
> +					 pipe_config, conn_state);
> +	if (ret)
> +		return ret;
> +
>   	intel_dp_compute_min_hblank(pipe_config);
>   
>   	return 0;
>
The LL cycles here come from intel_dp_symbol_tg_calc_cycles(),
so this depends on the Rx minimum Hblank question on patch 7/19.

With that addressed:
Reviewed-by: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>

