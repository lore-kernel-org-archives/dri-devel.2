Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44673606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 18:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GMYQCaXL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 99CC410F03F;
	Mon, 28 Dec 2026 18:40:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F234810E70F;
 Mon, 28 Dec 2026 18:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798483247; x=1830019247;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Ua6vOB05y61Su+hvOSq4obGJAhaJ18tZcVMwFiPM5U0=;
 b=GMYQCaXLGcffPY0JF3RQkuP0Xpe3TWIUVFTYO5x4KZrbO41KTCMx1y9x
 /7UvGni2sL8GruhyKQYFHoA2JR4+W1bwozzUw6cmEUAocFUqNm4L5VEht
 DirFpynSZZQG7JkP81VacWltskV3OsiH4XX0m5R7X4EGteIy86MX3KTKK
 82DRH9tRV8vsB2UBPu/J26ADlbHZ1yN4A/VGzDct3SOz+CVb8EOf5a/aG
 pXA1pdyMcya21vhG4vVxiQJlXxCzO+xA6DNPA75M0svPaif0lQ/X7dHh4
 XLCzW4F9acGGuu3t0QRXLKsTgG1is/nxrUVNw9mdsqZGili25QO7ZR+bg Q==;
X-CSE-ConnectionGUID: NCPw/TGxROG3B8hohAWq7A==
X-CSE-MsgGUID: Ej2NX7clSE2fwE4veyMGVw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7308177"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7308177"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 10:40:46 -0800
X-CSE-ConnectionGUID: pbIpo7fNSYmsgBqan/+1Cg==
X-CSE-MsgGUID: aFN039dWSFC5ArFmARqRqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; d="scan'208";a="20287005"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 10:40:46 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 10:40:45 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 10:40:45 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.29) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 10:40:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MXT/1f+2UADCvy60ibD2pU2U7Rmzi5oMCBDQ+Eyy2KYNr8psfyIdhX0Aeom+qtKbxBIL0a/MAYf4OjHHWFF8OAbDFcMO2YyyMiWM/GGlwx0Vd05N3uWo4u6OUM83Ln5xtZ9BuBGbHdoVbSQaWN/V6jwPO3AVkgxGgvgA4F6ay+cvse3asGDEWmSiyHgRLXQf8dFXD7/zYu1ml3R705MgRUEOG0YlO5gT70yhq2aDgLKM+s3o2bI0Qg82XMSygdbSgjtBTXR9Ua9WK1ofMGDZWKsZ/ndSVrWyNVuIfi7Z/Gk0XmXQVNwhEde0BN8QvHLvJoe7YPfdmd3noKZtvu5pmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ua6vOB05y61Su+hvOSq4obGJAhaJ18tZcVMwFiPM5U0=;
 b=epbnFceHxzsA75exizEfebFSBpGf+9c/lgbohrHDczx3N63+1zuWSWzsbxeue3MZUSR2Wlj63xC4Fh7TAO1ldAHIAYeY5nMloRRnwMJ5Imhbr3zC2CYbwkOyrY1J89Q4R8jWAjPMtttX11w590uMHbld5POxe+F2ve+z8VVgRI+yhbUKD6D38PAENoaj8pPe/78nvIOjZENkfof2HKA6M3qiHXvagnfTEdXpRe9kwluiUOy+RxM97nE0C9Li9jROeXRB87wk9O7l924l1dyO1VTpcY71TX2EJ8WRt5F4nUnjJTXaPw96TKn9RuTm+LWWrfHGJEkOmbwfcQou4OIvgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by CH2PR11MB8833.namprd11.prod.outlook.com (2603:10b6:610:282::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 18:40:42 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 18:40:42 +0000
Message-ID: <f01a26a8-d3fc-4eb8-971c-529845341edf@intel.com>
Date: Mon, 28 Dec 2026 10:40:42 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] drm/xe/gsc: reload GSC FW after S3 when proxy init
 failed
To: <sashiko-reviews@lists.linux.dev>, Ward Vandewege <ward@jhvc.com>,
 <intel-xe@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>
References: <20261227163217.7624-1-ward@jhvc.com>
 <sashiko-outbox-289674@kernel.org>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <sashiko-outbox-289674@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0272.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::7) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|CH2PR11MB8833:EE_
X-MS-Office365-Filtering-Correlation-Id: 87300ac9-bd99-4ae1-3dbe-08df651213b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|261223233116899003|23010399003|1800799024|22082099003|18002099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261022113327099003|261022075727099003|261026130827099003|261021121427099003|261021130227099003|261021133027099003|261022105027099003|261026135527099003|261021135927099003|261026140227099003|261021123027099003|261026121527099003|261028144727099003|261022115727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: OXPv8RlrEN5Hg/T7d89lFSZ08GECz7ZUK6wv7HPebVsJfs7rzHzEBOywlg+jQKUSIvsWPs47vJzFNRM31N4UD+STmuyln9634xd+W/WBEmqhSqUNYPkZw6H6HyewTzV8H5puXEyCJ+xuZlA6Ti74Z9FyUcIrbbXa4dOmERB8Nnn6KimPNB08e88UnOhPRj9DYl6JyvxuT3QbnvjgZWuUW97zJpWClKh7y7iGrEiuEUk4NdaWoLJYxIzl16pTp6A2DbP9GPRN/Errg6YmrHA2p2JJzEQnEb5kavhnZRft3abKDVOcHAGKhlWe2w/G/SrOFrSkiVyxrot0xlLPItTb2DjWC7nX8ircb/XAj1zqGLCWIDRH3cXve+I35N2jW1mL+H/tRuQHm28XYHiZkVum3yghTupCIZdPCe1hu9FjC0TBeig5evSr0zYyaM7XZQlcFFHosF0x1Okb6GC/yBRJJPDPJAtnlW8bXEMWG9sQefYmjodBzriK4pQESd+Rrog8HSVrh8f/KeIcUPJj/SMxJ3CNcJ5jEDxqoSU1KdYpQU4WPFcXOk3sVduop+lDhO1Qqbhbc4cQtDRNZtLbIGvAc4dMesR5IvVel+RTdUuXEio5iA4RT+mDESmkfgBvwGrqAJCANLEeWfgDFuX1l3cNLFArydH70FKFo2rcPK1Bd8Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(261223233116899003)(23010399003)(1800799024)(22082099003)(18002099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261022113327099003)(261022075727099003)(261026130827099003)(261021121427099003)(261021130227099003)(261021133027099003)(261022105027099003)(261026135527099003)(261021135927099003)(261026140227099003)(261021123027099003)(261026121527099003)(261028144727099003)(261022115727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NzVWLzh1Q3g0Y0ZwazBGQ0RacFZQOE1pWW5tQTczQ2tMOWhpeU9tS3ByaTZV?=
 =?utf-8?B?VVFkaW1tcndsRFVUWndrSFFxWW1vbWErZGlJS2NxaFVwcXh4UmhoOEtBckl4?=
 =?utf-8?B?NE5mUlZqbkJxQzlBdDU4QU1XV3NyckRTY2NXdXcvaUQrM2ZQaVNiUENHUmpI?=
 =?utf-8?B?NHJZTEdOYU9xTzJBWElLdll3aUpUOWdNOEkya2Rndm5rSjNXeFBmRG5nYmpx?=
 =?utf-8?B?bWxRWDIxODZnMGVQYkxXVEhvdnhiNHdJQ05ieWk3N294ZzhQTSswZTlMMmRW?=
 =?utf-8?B?YjNiQW9RKzRwNnczRUVtZ21xNEdWMmgyeHBHOTA4RE1mYUhPamdQeHU2UWFD?=
 =?utf-8?B?cFdoMEpwaWgyYjBIUFJYeUpHVEM3WWpVUDUzeVZQY0E3MjhHYWtVNzVYNVVn?=
 =?utf-8?B?QXgxT3Y4bnhLYml6ejhvRHE3cWwzUSt6UGhRV3lPT1JlS3JRU0xnRkZWYjFk?=
 =?utf-8?B?WEpuQlgrTDh4RnpoNlZPN0FDM0FYR3k3MnpiaWkxeHVYWVhmTTRSVjFBWTZz?=
 =?utf-8?B?em0rQ0tpUnlETFNST1lKc3BjQW9LaFR2RlN2SER0RE5KS2M5azR3aldCL3BJ?=
 =?utf-8?B?Y2JYbmUvd3p1SlB5VFYxeG16NjFCdHBxeXBrNUJxa0xmbUxBWnM4c2RqdW5G?=
 =?utf-8?B?MW1ZdTJZSTg5S1JISi90UzhPS0d0a1dvL21vRndUTjAxWWQzUFBQaTJRMXFI?=
 =?utf-8?B?Q0Vaa1UxVE9YNmk4UnZmNGtpcUJpTitlSXBDS2h6eDB3ejhhMm4vSUpIaFBs?=
 =?utf-8?B?RlU0VlFDT0xFSzNqSUU0aWdIZTRvTlpib01jQlpQR1NWQTFKWTRxM3RNZkFL?=
 =?utf-8?B?ZE10M3UrcnlHZ0V1TzZYM3NyUWp5UTMwbnB6Vk9vK3BrSzBXQ3NKM1VCcXNJ?=
 =?utf-8?B?QmFiOWQ5U3lDM2hIWmg2MTlOSDl2WlEvMG5TbkpISEVEWDNnNEhqTmw2L1JF?=
 =?utf-8?B?UHJ6QTN0enowL3M3MEVkWTBPdW1qVk5lT2xRMERhenlhci9kRFVoYWdxU1RE?=
 =?utf-8?B?VjRiRGxJdlVEeUV2eTZBR2FpMFptWTFqemIweTl0TGxRQ0tyL1N4SS9TRjZP?=
 =?utf-8?B?NzNjZXdvejJOZUdhcENJSitqZDJrNEhOamp5bnh5RlFCbFpvemtBOTFJMDZI?=
 =?utf-8?B?TzRkUzcxdjVVcE4zU2tCVU1uWURiejFhMnBFRjZhSWpQMnlDNVNsOVVhMXAr?=
 =?utf-8?B?eTMxQWNIK0szYlhGM3JoNlFwcVF5cGExaHVycTZkUi90M3FMQlIzSlNKMk1Z?=
 =?utf-8?B?Z0xOMmp5N0UzbW9yenIwaXhqU1ZQdDZsRmtSd3AxUG5CeVhEZXZjL1piRGkw?=
 =?utf-8?B?WjhCQmxsSWcrQ3JzaHZHQjRMRXJ0WHNUL3JUREJvSU9CcjNGVk13dHJIRkVK?=
 =?utf-8?B?R3dEUFpXbTdPRlNXTFhxdFFJNjNoNVdtUllQdnJwQ0h0N0FKQkF4YUp2MkYy?=
 =?utf-8?B?Z0NBUDFSSTU4MGppbFZudmZybE1sR3VONSt3NzJpeHJzdzRIVWZ2Y0RRTTJj?=
 =?utf-8?B?NzZvRHU3VGIzQURYa0ZueFFwV3ZoMzVYUnBweFpETWUxUXYxS0ZCUFNwZmRr?=
 =?utf-8?B?TERIcjJIVFM1VFBYVUt2YlJQeWRybUN2RHNoMDdXYmI5N3FwSTJGVnhMSWx1?=
 =?utf-8?B?MWJsZGU1RUo4bDZYNTNtMlVuWkdZck5kMndYODgzUFBySnlZaE85dEloOEI1?=
 =?utf-8?B?dHM4ZzNxaHhtMWdmRjUrd3pEQ3FjOENsenZyVFNLOWdjeEIwZnZkdWNqQy9o?=
 =?utf-8?B?d0Q2R3p4dUJNdkxCSXRSQ2VsSVNEZzJ3Q2EwZXZUWmF6Vnh3eEdieVRZS1JS?=
 =?utf-8?B?K2owVElNeWNpczF6ZFAyajNsS2FnbTdtSmxldWJkV0loSm5kQzRWckJzaDlY?=
 =?utf-8?B?WkZxdGw4enRVa0FtQXFyL2tXUzBkcjA0aStEVU0yV1VqMmwyU0REQUVNcHV0?=
 =?utf-8?B?L3lqVW04VWo0allzSnFzRmF0SWlSYjl6RlNVc3BKREhyQzJxbG53bVFsM2g4?=
 =?utf-8?B?UFhWMCt0VUNmMFUyekw5VjFEVWh1RjdMc1lRenF3aGkxcENrNUROWFFjaDhv?=
 =?utf-8?B?NzRJR3IyVnFPWEVMalBWNHNWM1ptVkJZaDE1QlZ3TEVTendFcEFnMy9tNWJl?=
 =?utf-8?B?aitFTDZ1WjgxaFI1V0VFa0hVOXYzZldxaHZOUjNMd1FaSWV3cGNXcGFCS2w2?=
 =?utf-8?B?WXdhNmVRWThWeng2SzVuU04zVWhIRDJzRDd5aTNZdDV5T0dUOGhHalRrTGtC?=
 =?utf-8?B?ZWs1cUVlYW9FOW84MnhpKzdULzUvUXFOYWgyQTE4N05VVU9SbVVFRklSZ2JQ?=
 =?utf-8?B?MDQzQUN2c1pURGs5OU1YOGplQXNpOTQ4bXJFUk5jWFd6aEVqWEd5bFdUYkNK?=
 =?utf-8?Q?uj1TmsMYzeqSorvU=3D?=
X-Exchange-RoutingPolicyChecked: eniL7DismEOVvQAO7DnLuCE+Y2xroeljjl9xzeckFOoNoq7lg7w8tzFyha5tJ3LDUavB/0XRjm9aOJTZEFiaVlSK330LHHSqOOz4nvoMN1Jrlg/m742DhuiFqKY4yj+jXZ4P+sn3e5lQxDzBP483PJ0P40dD54QrqSULKdSnQwxsYoLmVYckVpNCgbbRt3/+c/kJosVTES0QqXpq2VR5HuAOfuaHaOl5m59ZSkubP+U7YXdWwjFADlpteWYIBYtWj2P0eg+/WYfFv8hqHFYdECJ2TaQeWJQKDyEktkGsxy92XSWlYko4Bh+37OgfKXm0TQpIzAoVgzQ39pYR4WHLxA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 87300ac9-bd99-4ae1-3dbe-08df651213b2
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 18:40:42.5458 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Rm7A+Z0owa674kUM1Jdhl3eYEMoA+oppfj340XJmTQzJCBUSaTF+V3ZsNShmEHWKJVTUsZAP8NMVEAQ3Tmu0XlKZDT+Z/HsFO89wumSXUNE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR11MB8833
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/27/2026 8:47 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] drm/xe/gsc: xe_gsc_stop_prepare() flushes !WQ_MEM_RECLAIM
>    gsc->wq on reset
> - [Low] drm/xe/gsc: unsynchronized proxy.init_failed clear races
>    xe_gsc_is_in_error()
> --
>
> commit a3893e305395d8889876e930e4e901802d51a5ea
> Author: Ward Vandewege <ward@jhvc.com>
>
> drm/xe/gsc: reload GSC FW after S3 when proxy init failed
>
> This commit tracks GSC proxy initialization failure separately so that GSC
> firmware can be reloaded without re-attempting proxy init after S3 resume,
> updates PXP readiness checks to reflect proxy failure during reload, and
> replaces the MMIO poll in xe_gsc_stop_prepare() with a GSC worker flush.
>
>> diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
>> index 8edb8cee3cbd8..00cbda60e0ae3 100644
>> --- a/drivers/gpu/drm/xe/xe_gsc.c
>> +++ b/drivers/gpu/drm/xe/xe_gsc.c
> [ ... ]
>
>> @@ -285,8 +293,17 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
>>   	if (tile->primary_gt && XE_GT_WA(tile->primary_gt, 14018094691))
>>   		xe_force_wake_put(gt_to_fw(tile->primary_gt), fw_ref);
>>   
>> -	if (ret)
>> +	if (ret) {
>> +		if (ret == -EEXIST)
>> +			return gsc->proxy.init_failed ? -ENODEV : -EEXIST;
>> +
>> +		/*
>> +		 * Clear proxy.init_failed on an upload failure so the error is not
>> +		 * misclassified as proxy-only and retried on subsequent resumes.
>> +		 */
>> +		gsc->proxy.init_failed = false;
>>   		return ret;
>> +	}
> [Severity: Low]
> Can clearing gsc->proxy.init_failed here race with xe_gsc_is_in_error()?
>
> After S3 resume, xe_gsc_load_start() sanitizes gsc->fw to
> XE_UC_FIRMWARE_LOADABLE while relying on gsc->proxy.init_failed to keep
> xe_gsc_is_in_error() true. If gsc_upload() fails with a non-EEXIST error,
> gsc->proxy.init_failed is cleared before gsc_work() restores
> XE_UC_FIRMWARE_LOAD_FAIL:
>
> CPU0 (gsc_work)                       CPU1 (ioctl)
> gsc_upload_and_init()
>    gsc->proxy.init_failed = false
>                                        xe_pxp_get_readiness_status()
>                                          xe_gsc_is_in_error()
>                                            fw.status == LOADABLE
>                                            proxy.init_failed == false
>                                            <-- returns false
> xe_uc_fw_change_status(LOAD_FAIL)
>
> In that window, xe_pxp_get_readiness_status() returns 0 instead of -EIO,
> so userspace PXP queries see initialization in progress instead of a
> permanent error. Even if XE_UC_FIRMWARE_LOAD_FAIL were set first,
> xe_gsc_is_in_error() reads gsc->fw.status before gsc->proxy.init_failed
> with plain unlocked loads and no barriers, which is also a data race.
>
> Setting XE_UC_FIRMWARE_LOAD_FAIL before clearing gsc->proxy.init_failed
> and synchronizing both fields (or using paired WRITE_ONCE/READ_ONCE with
> memory barriers and checking proxy.init_failed first) would close this
> window.
>
> [ ... ]

I think this isn't actually a bug because the API allows us to return 
"pending" and then transition to an error, so given that this is an 
extremely tight race I believe that we can skip fixing it if the 
solution isn't simple. If you decide to go that way just add a comment 
to highlight that this is known and accepted.

>
>>   void xe_gsc_stop_prepare(struct xe_gsc *gsc)
>>   {
>> -	struct xe_gt *gt = gsc_to_gt(gsc);
>> -	int ret;
>> -
>> -	if (!xe_uc_fw_is_loadable(&gsc->fw) || xe_uc_fw_is_in_error_state(&gsc->fw))
>> +	if (!xe_uc_fw_is_loadable(&gsc->fw))
>>   		return;
>>   
>> -	xe_force_wake_assert_held(gt_to_fw(gt), XE_FW_GSC);
>> -
>>   	/*
>>   	 * If the GSC FW load or the proxy init are interrupted, the only way
>>   	 * to recover it is to do an FLR and reload the GSC from scratch.
>> -	 * Therefore, let's wait for the init to complete before stopping
>> -	 * operations. The proxy init is the last step, so we can just wait on
>> -	 * that
>> +	 * Flush the GSC worker so any in-flight load, proxy init, or post-S3
>> +	 * reload without proxy completes before stopping operations.
>>   	 */
>> -	ret = xe_gsc_wait_for_proxy_init_done(gsc);
>> -	if (ret)
>> -		xe_gt_err(gt, "failed to wait for GSC init completion before uc stop\n");
>> +	xe_gsc_wait_for_worker_completion(gsc);
>>   }
> [Severity: High]
> Does flushing gsc->work here reintroduce a WQ_MEM_RECLAIM violation on the
> GT reset path?
>
> gt_reset_worker() runs on gt->ordered_wq, which is allocated with
> WQ_MEM_RECLAIM, and calls xe_uc_stop_prepare() -> xe_gsc_stop_prepare().
> gsc->wq is allocated without WQ_MEM_RECLAIM because gsc_work() performs
> GFP_KERNEL allocations such as kmalloc() in memcpy_fw(). This reverts
> 12370bfcc4f0 ("drm/xe/gsc: do not flush the GSC worker from the reset
> path").
>
> Whenever a media GT reset overlaps with queued or running GSC work,
> flush_work(&gsc->work) triggers check_flush_dependency() WARN_ONCE and
> risks a memory-reclaim deadlock because gt->ordered_wq also runs scheduler
> TDRs and TLB invalidation timeouts needed to signal GPU fences.
>
> Flushing gsc->work here also stalls GT reset while holding
> XE_FORCEWAKE_ALL for up to 20 seconds (GSC_PROXY_INIT_TIMEOUT_MS) in
> xe_gsc_proxy_request_handler() on unbound-MEI systems. In addition, if a
> concurrent reset causes gsc_upload() to time out during a post-S3 reload,
> gsc_upload_and_init() clears gsc->proxy.init_failed, permanently disabling
> future post-S3 reloads.

This is my bad, I completely forgot about the reclaim dependency around 
GT reset and gave a bad suggestion. I'm ok if you want to go back to the 
completion approach, but since we're now resetting back to LOADABLE when 
we do a reload it might also be possible to just wait for the state to 
transition away from that (although I'm not sure if there are other 
tricky dependencies with that).

Daniele

>

