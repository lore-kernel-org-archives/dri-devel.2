Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524B2606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 00:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=COlHE5uR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCE6D10E78F;
	Thu, 24 Dec 2026 00:48:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5AED10E78F
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 00:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798073319; x=1829609319;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=KWvSjj0y//Ix0ZqpvC0t6bwduPbbpQFv2pKmEwisqXg=;
 b=COlHE5uRE7bfPpZgr4bhK7VdQKpo/swGwZTUobe+YMenDUs8ThaTp4VH
 IW5TusIOWWwivLEoy8483lkiVVJxBUce9/qbtMFK6Zsd8ijaDB0k2+Bks
 jiQGLZG07JlGd9GFtWf+jBuwJPBdQAY3JHgIx8Bq9En4ikuS+onLptBGd
 NpduSoqn4Sdol/mc5h+w8MUZ28G/KHB6IyemtURSFKl2DkIdycZDMaFUA
 w5I4hH2f/xIaFPQp/Q+2JW3QU0ufAKJEwQSw/lduT8ADJOOZ5C0YcLVgL
 C4Spcb0dAjUEHUQ95yVkKVnT7K12FMyr2F09SCzZk66uCLDORx38MsZHY g==;
X-CSE-ConnectionGUID: 2mY8mCicQNKydpiIkKW4Ig==
X-CSE-MsgGUID: otNsRSdWTJy+nqRynBN6ww==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7118262"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7118262"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 16:48:39 -0800
X-CSE-ConnectionGUID: wkDdsKIuRKK6CBlqqvIkkQ==
X-CSE-MsgGUID: TM4Ls10MQUqz5kvuabfbvw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="19181096"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 16:48:38 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 16:48:37 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 16:48:37 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.56) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 16:48:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F/3sQH3oXQSGFITnanmUJZsXq19+xwthEAjUkY4mjMY0pBnIxX9gsLBGyyAhtwa+d5VrWEsAs30zq6WnARvymVj/YBfBPc/lwe/+vY8MQFXjPSQ0Pz7IU7+6pD9apwWFSHyOVlNCyjV35KW0kYmLnifmnlT73ZnE2oSlFlxjIfUsmePPEUfrTsBj28BSmXDANemLwMQEDdi3CQkD2RHo1aNX7Qf0k0cFtco3y0LEmstUJZiygdASedWL4AiTpgk+7dJlRIPhIN9OPku5rupxkkpIIBogG8Xv4b7Z7DKMoGx6v6NDlaeTGs6g67SkRdXG8tFrwpiiWW5uyuQqtqqtTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KWvSjj0y//Ix0ZqpvC0t6bwduPbbpQFv2pKmEwisqXg=;
 b=R8yy2TH+QC/u2XX9cnBfbR/OlH/RnxWfRZtlE4oleVVHR/0DLdZhKi8LKzM7pHNPlohofC3zKsaPwZgXmP/SXS1Si0O+rXnthZbtacMrrEHJTouiO5Fl7qZDgTWFV3+DiV5Og0BrGADBbGW/28/EsoRb4QqaA6gVhs1DCSsm2RcvybWzWDv8zPHqkWsIK6kM0Pv0TTP+3muqSo/4bqD5bz+qEs/utyJjuBkONZ8kg5pLpw3f0ZpxURohkxoMSV3TI3DZSSt4Hx8GKdxe45r60Pvy/M9Qb/9Dw/5diaHMf0OIt3K8bRZjlbqtBLgiS9gXjciKypOk7ZE0TUe7tVgBtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB7177.namprd11.prod.outlook.com (2603:10b6:610:153::8)
 by BL1PR11MB5221.namprd11.prod.outlook.com (2603:10b6:208:310::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 00:48:35 +0000
Received: from CH3PR11MB7177.namprd11.prod.outlook.com
 ([fe80::b997:e226:4979:c035]) by CH3PR11MB7177.namprd11.prod.outlook.com
 ([fe80::b997:e226:4979:c035%5]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 00:48:34 +0000
From: "Kasireddy, Vivek" <vivek.kasireddy@intel.com>
To: "luob87709@gmail.com" <luob87709@gmail.com>, Gerd Hoffmann
 <kraxel@redhat.com>
CC: Sumit Semwal <sumit.semwal@linaro.org>,
 =?utf-8?B?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Philipp
 Stanner" <phasta@kernel.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "linux-media@vger.kernel.org"
 <linux-media@vger.kernel.org>, "linaro-mm-sig@lists.linaro.org"
 <linaro-mm-sig@lists.linaro.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "stable@vger.kernel.org"
 <stable@vger.kernel.org>
Subject: RE: [PATCH v3] dma-buf/udmabuf: serialize sg_table init and map
 bidirectionally
Thread-Topic: [PATCH v3] dma-buf/udmabuf: serialize sg_table init and map
 bidirectionally
Thread-Index: AQHdjrigtIabZYH6WkuMbCuHpvEmcrdrQBwQ
Date: Thu, 24 Dec 2026 00:48:34 +0000
Message-ID: <CH3PR11MB71771EDDD15A6F98C3992875F826A@CH3PR11MB7177.namprd11.prod.outlook.com>
References: <20261218062521.515-1-luob87709@gmail.com>
In-Reply-To: <20261218062521.515-1-luob87709@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB7177:EE_|BL1PR11MB5221:EE_
x-ms-office365-filtering-correlation-id: 07799223-1d0e-4d9e-f571-08df6157a399
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|7416014|22082099003|38070700021|18002099003|261028144727099003|10067099003|261026121527099003|261009223027099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|261102130727099003|261102123227099003|6133799003|5023799004|11063799006|56012099006;
x-microsoft-antispam-message-info: ZCnqICIQUKdhSiEp4901y49js/IZDa74cco95VUedPEQ8Bao+gyGMZxy2DTBbnY5qeQ1RrU5GztDgMvjibMjF+foA3AW23chRuBs39q8aFzCXW9F/33wcPjuRs8twXmhD2x3saCnbrpnN291ix8IrcBxRIKSX5been1oytJDyEyUcU8face0dkvWO/lPxcG8aAnXiwAAdJAwRr6LAdDHVL5Bg5TPvA/03cfipWjTTEWJzCWtHwNXAu65Y1vN4oZJOEfL1xwnC89WzBEUDGXUfoaBsOXIKQTAZLJK177c7WGUt+SF/M+Zyi4sc4JSPlvaOuwMfMRNhllsfzOa8b81gEfyK4l4ZNI4JlbYfAxNFksGUCufglR+d03NhcUw3Iuqzpp4/hABKdY8QglLucwnv7b/V5mEEbspHiAkqAM0Oz2SCE+5fsSKIcHE7DtygqUfxI53/tbpE3G9dgHXXp+U4SBRzFGEzeoI1/Z8luW8m9XMM3wthi8sz1YAIJXBi6HfrQx33m1Q6Hn3rfEV2ISIiH7llcYJb+kqyeUXRoYDIfSn6obuFEk8dMny0cFKxmHoG8ePDpp1MTEoEw1UikfAydgNC5Z/KjfNzmbPRPk/ftAa6C14aTC/xs/U+NTGIxdh3ej8e/u9OOO/+5SBQi1bhV6aTyFQMLOT0IOo3GWQuW8en8W8JGsOYFWGK1wy4pnrEvh2vVnTjLp81RZ7piN0q72YkENMveo0EKdOjb2VaYg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB7177.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(7416014)(22082099003)(38070700021)(18002099003)(261028144727099003)(10067099003)(261026121527099003)(261009223027099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102130727099003)(261102123227099003)(6133799003)(5023799004)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RklXYlBEOFJiRHNucGRxR1pHYVc0c3NvaXozRFlFb2lLaGs1MEVJSVk2eFND?=
 =?utf-8?B?dkJMcTBPRXF6djRzUm5KNXlPbnZIRzdqeTNkdkFvZEpDcWZSUjRLZTBLSk5x?=
 =?utf-8?B?Mk92YURCaXdUdkFGOFlnSUcwU2hxWVhwM3FwcHZpek53dHl0Ni9Cd2JWZWRU?=
 =?utf-8?B?NFFiWHFMS0RqNjI1bjNlSE9HSlg1U3RIb3doRFo0M2VOK2hTNzUrSWRLTGl4?=
 =?utf-8?B?dFJDYUJXNVI4Mk5Gd1Y0anlaaWp0YWdnSFFmS2RheEN4WVZFYU1xNnFpNXJ2?=
 =?utf-8?B?Mk4wNm1jbGV0TWRyUHNyWk1uUUJlMTRZUzRPM1k2SnJaN2FjWDJzNCtJNDhV?=
 =?utf-8?B?OStLb3E1WFJ2a0JNbmRvYWxrSWpmY3pVeXorYjRqa1VlSFNHSTVXRDRQdk4x?=
 =?utf-8?B?TUVHN2MxZ25BVytxQVlUSWs3R1p6cXdjUUd2eFNTSGNNNkxRRzFlcGxZeW9L?=
 =?utf-8?B?NDByN2tBQXZKVDFPRFZUM1IzVHF3NUowOXNrbmx5eHVLODE0M3h2MWNsT1Uv?=
 =?utf-8?B?cjFKbGdqbkVDdUJ5c1B3c0RUYk9tVmZlU2FiUk5xbjQrOXJXRkl0MkJFRVJJ?=
 =?utf-8?B?cDJJRGRhcHlxSUxhT3RPeGNEQi9HYlprVUl1KzdlK3FoZkRoRkNwQkxyUEd2?=
 =?utf-8?B?WmpLTEQzNmhhVWpERVRnQVJPT0RTVTVRT1czRzJVcEZpSHEzRCtBd3pTTnUv?=
 =?utf-8?B?MG5HcHdSTlNQQkZySjZFQnBUYmhWNExTbnY1d3RURnp4Q2NjZ20yc25rU2R0?=
 =?utf-8?B?THpoYzNCYURZelltTlRzRWpDSnFYRjVjc3JNTCt2Vk5Nd0xsTnNjMzhUNWQ5?=
 =?utf-8?B?WGpMdmpqajA0MXZ3TEtua1hhd3ZlVjhtVmFkMk82RTJRZmpGMzdFMG1ZU05I?=
 =?utf-8?B?UTFmZTV6OFdrSmtNVWYrVVRFbmhVcGJXOTh0T3JzRUw2L05aVXg4S0d4YUNS?=
 =?utf-8?B?S0pocllLbS94cTVRWGlzMWFwN3JPOE9mZmhYWENHKzZuUEFmRURocW43RTUv?=
 =?utf-8?B?U212NWd3bnlRZTAzSmlWVnFPaFVxdUp5aGJGTzNuUXBZSVlBbkRQL1Aya3Vr?=
 =?utf-8?B?RDEzWm96VXJ1MUNya3IwZDFqcHlzU2xDQVdwemVJM1BSTzhTNGFyYUcxNmo3?=
 =?utf-8?B?UFBMWjdtSXMybEwvN0V6OEdXR081djlMVmVReXJ5RFBYSlZtZHNiaWdUVjBn?=
 =?utf-8?B?RWdHbG9EcWF3bUswOWYvWnR6aVJZOUJhZ1JyR0IvOFRSWjZBNlhReHNuNXNY?=
 =?utf-8?B?Tkh0KzNOZ3Z4eUh3ZHQ3MWJvdkM0VEU1Ykx4VStYNngvZGFlZjBjNzFxRGNl?=
 =?utf-8?B?YUwyS1NWb05ZL01jSTc3UkRNdS9ZYU5QWnkzY1B2Ykx1R0tRbFR3M0NUdDll?=
 =?utf-8?B?L2FCMzZNV2hRclN0aXVXRU94MjV6b0JYb1FST09jNGxkQWd4MDIxOUZjQy9j?=
 =?utf-8?B?YTZoNDI3MWo1WDAxMFlPN3BLNUZNZUNGc3lYVDJoRDczeStYU1lkMG5PbkZZ?=
 =?utf-8?B?ejZnN2JMeGNIazlDNlkxN3NTbENwZWNTRmk3bUN6YWErMGZOcXN0eEtsb3Vr?=
 =?utf-8?B?cnoyMXpYcld3aU94VkNOQXRXNGZSMjc5ZzYrM3lUMXo1bzZQZFpiR3VtS2RB?=
 =?utf-8?B?UDh1Wk5scUVmMFF5czNnYXY0Ly9oQkRVbzQ5K3liZmZXZndiTVV2Wm1lMkRr?=
 =?utf-8?B?VTdMTHNPZUhwRlM2S2hRYlpJUmp5YlQzNDhtaG9MOFNCNUo3YTNMNElYd0RF?=
 =?utf-8?B?Yk4xSzRwZ3R2a2dJVElBRjNjYzk2bmVUWWhweGdRd0lsR2Yzc1BIK2dBR2U0?=
 =?utf-8?B?anVkU20zb3FHamtiKy9Pc2lTMU5EbkxScS9GUktmWldsQWMwWjJIdStLUE9l?=
 =?utf-8?B?NUJkVWRaR3dqM0NGR1pSeThXaGFwMGY5bWQ5MlFEK2I0VjM1bE12dU9YRnhC?=
 =?utf-8?B?SG51MTR1U056NmZLUlJmVnF5VUY1cDRoWWZqNHF6OXJEb1FhZ21SRzFCL1RW?=
 =?utf-8?B?eFZKMUEwM1NVd3lyckNpUnVUN0VTU3RkUzZGRitrNXp5ZytXenVDR1FTSGdS?=
 =?utf-8?B?eXU4WnBEYkMvNzNjV1VmUlA1U0hoUWduZWQwbGs4MklqK2N6QUVFdmFUNnUw?=
 =?utf-8?B?bWU0S29kTEZNdENpbkdBMmdJNlF4TFBUOWoxT3BsZHRScXI3MS9PN1BLR0o5?=
 =?utf-8?B?cG1xQUNDcDU2dGZYSytZazVrN0xSUVBMZStrT0E5dEdHZ3QvQlAzZ1c3VXFV?=
 =?utf-8?B?WUdBcUZwaFdJZTZzbUdGZnk0cFZudkM2N05XUTFQbU0rREd4OTFMY2RUcDha?=
 =?utf-8?B?a0tlaEpJekh4d0I2R3o3REZWa3dVeS9oUlI4aGtYSjI4bzNuNHIxdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: UhO9uvhi+ADCjBW7Z/R7CLSkIyK97i5C0YIhgeca+3t/k/zvfZmWp2bnKuYO5K5C4gKI9dOWnfDm1n3PfQEV3uExLMlK2E0YLSPLWHlvEaiOT/ZkFGhwicsLf+nF24PSPA4GYyq5RQsMOR3lniokobejt48n+VPrJj+w6iVuzEk8F69Nn7GGGBdWctkV3E3axzDvgHIfnSME1kHp4KwvEYi3+A+9ka1lr+t3oynvrwPsiiPC3mMb3FgmeQuG//45uZQ1Angqa6LbF8SXqbSldWlRqAnb68+UcBknYw6FxVS2G5tceNYD52ggrYe/56FSMRTaJRQjiqRjzibrP1WBDA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB7177.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07799223-1d0e-4d9e-f571-08df6157a399
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 00:48:34.4097 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wSQ8cb8Af0FH5reOEjruHH/DYhQO9EGvS0dhiOnMbbN/bAb0xykn6Gx0wE2WPx2KKvdvUsKHOXNPJBGGOWatxQxleXtw2VY15zXYx3h4bF4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR11MB5221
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQmluIEx1bywNCkkgaGF2ZSBhIGNvbmNlcm4gbWVudGlvbmVkIGJlbG93Lg0KDQo+IFN1Ympl
Y3Q6IFtQQVRDSCB2M10gZG1hLWJ1Zi91ZG1hYnVmOiBzZXJpYWxpemUgc2dfdGFibGUgaW5pdCBh
bmQgbWFwDQo+IGJpZGlyZWN0aW9uYWxseQ0KPiANCj4gRnJvbTogQmluIEx1byA8bHVvYjg3NzA5
QGdtYWlsLmNvbT4NCj4gDQo+IGRtYV9idWZfYmVnaW5fY3B1X2FjY2VzcygpIGFuZCBkbWFfYnVm
X2VuZF9jcHVfYWNjZXNzKCkgaW52b2tlIHRoZQ0KPiBleHBvcnRlcidzIC5iZWdpbl9jcHVfYWNj
ZXNzKCkgYW5kIC5lbmRfY3B1X2FjY2VzcygpIGNhbGxiYWNrcyB3aXRob3V0DQo+IGhvbGRpbmcg
YW55IGxvY2suICBJbiB1ZG1hYnVmLCBiZWdpbl9jcHVfdWRtYWJ1ZigpIGxhemlseSBhbGxvY2F0
ZXMgYW5kDQo+IERNQS1tYXBzIHVidWYtPnNnIHdpdGhvdXQgc3luY2hyb25pemF0aW9uLCBjYXVz
aW5nIHRocmVlIGlzc3VlczoNCj4gDQo+IDEuIENvbmN1cnJlbnQgRE1BX0JVRl9JT0NUTF9TWU5D
IChETUFfQlVGX1NZTkNfU1RBUlQpIGNhbGxzIG9uIGENCj4gZnJlc2gNCj4gICAgdWRtYWJ1ZiBy
YWNlIG9uIGBpZiAoIXVidWYtPnNnKWAgYW5kIGNvbmN1cnJlbnRseSBjYWxsIGdldF9zZ190YWJs
ZSgpLg0KPiAgICBUaGUgb3ZlcmxhcHBpbmcgd3JpdGVzIHRvIHVidWYtPnNnIGxlYWsgYm90aCB0
aGUgZGlzcGxhY2VkIHNnX3RhYmxlDQo+ICAgIGFsbG9jYXRpb25zIGFuZCB0aGVpciBhY3RpdmUg
RE1BIG1hcHBpbmdzLCBhbmQgdHJpZ2dlciBvdmVybGFwcGluZw0KPiAgICBjYWNoZWxpbmUgd2Fy
bmluZ3MgdW5kZXIgQ09ORklHX0RNQV9BUElfREVCVUc9eToNCj4gDQo+ICAgIERNQS1BUEk6IGV4
Y2VlZGVkIDcgb3ZlcmxhcHBpbmcgbWFwcGluZ3Mgb2YgY2FjaGVsaW5lDQo+IDB4MDAwMDAwMDAw
MDI4YTBjMA0KPiAgICBXQVJOSU5HOiBrZXJuZWwvZG1hL2RlYnVnLmM6NDY1IGF0IGFkZF9kbWFf
ZW50cnkrMHgzMTIvMHgzZDANCj4gICAgIGRlYnVnX2RtYV9tYXBfc2crMHg1MWIvMHhjYjANCj4g
ICAgIGRtYV9tYXBfc2d0YWJsZSsweDZhLzB4ZTANCj4gICAgIGdldF9zZ190YWJsZS5pc3JhLjAr
MHhjYy8weDE1MA0KPiAgICAgYmVnaW5fY3B1X3VkbWFidWYrMHgxNjEvMHgyMzANCj4gDQo+IDIu
IEFzc2lnbmluZyBgdWJ1Zi0+c2cgPSBnZXRfc2dfdGFibGUoLi4uKWAgYmVmb3JlIGNoZWNraW5n
IElTX0VSUigpDQo+ICAgIHRyYW5zaWVudGx5IGV4cG9zZXMgYW4gRVJSX1BUUigpIGluIHVidWYt
PnNnIHRvIGNvbmN1cnJlbnQNCj4gICAgYmVnaW5fY3B1X3VkbWFidWYoKSBhbmQgZW5kX2NwdV91
ZG1hYnVmKCkgY2FsbGVycy4NCj4gDQo+IDMuIE1hcHBpbmcgdGhlIGNhY2hlZCBidWZmZXItd2lk
ZSB1YnVmLT5zZyB3aXRoIHRoZSBmaXJzdCBjYWxsZXIncw0KPiAgICB1bmlkaXJlY3Rpb25hbCBk
aXJlY3Rpb24gKGUuZy4sIERNQV9GUk9NX0RFVklDRSkgdHJpZ2dlcnMgYSBETUEtQVBJDQo+ICAg
IGRpcmVjdGlvbi1taXNtYXRjaCB3YXJuaW5nIGFzIHNvb24gYXMgYSBzdWJzZXF1ZW50IHN5bmMg
dXNlcyBhDQo+ICAgIGRpZmZlcmVudCBkaXJlY3Rpb24gKGUuZy4sIERNQV9UT19ERVZJQ0Ugb3Ig
RE1BX0JJRElSRUNUSU9OQUwpOg0KPiANCj4gICAgRE1BLUFQSTogbWlzYyB1ZG1hYnVmOiBkZXZp
Y2UgZHJpdmVyIHN5bmNzIERNQSBtZW1vcnkgd2l0aCBkaWZmZXJlbnQNCj4gICAgZGlyZWN0aW9u
IFttYXBwZWQgd2l0aCBETUFfRlJPTV9ERVZJQ0VdIFtzeW5jZWQgd2l0aA0KPiBETUFfQklESVJF
Q1RJT05BTF0NCj4gICAgV0FSTklORzoga2VybmVsL2RtYS9kZWJ1Zy5jOjExODMgYXQgY2hlY2tf
c3luYysweGQ3Yi8weDFiZDANCj4gICAgIGVuZF9jcHVfdWRtYWJ1ZisweDEzZS8weDFhMA0KPiAN
Cj4gU2VyaWFsaXplIGJlZ2luX2NwdV91ZG1hYnVmKCkgYW5kIGVuZF9jcHVfdWRtYWJ1ZigpIHdp
dGggdGhlIGV4aXN0aW5nDQo+IGRtYV9yZXN2IGxvY2sgKGJ1Zi0+cmVzdiksIHN0b3JpbmcgdWJ1
Zi0+c2cgb25seSBhZnRlciBnZXRfc2dfdGFibGUoKQ0KPiBzdWNjZWVkcy4gIE1hcCBhbmQgdW5t
YXAgdGhlIGNhY2hlZCB1YnVmLT5zZyB3aXRoIERNQV9CSURJUkVDVElPTkFMDQo+IChrZWVwaW5n
IERNQV9BVFRSX1NLSVBfQ1BVX1NZTkMgaW4gZ2V0X3NnX3RhYmxlKCkgc28gZWFjaCBzeW5jIHN0
aWxsDQo+IHBlcmZvcm1zIG9ubHkgdGhlIGNhbGxlci1yZXF1ZXN0ZWQgZGlyZWN0aW9uKS4NCj4g
DQo+IEZpeGVzOiAyODQ1NjJlMWYzNDggKCJ1ZG1hYnVmOiBpbXBsZW1lbnQNCj4gYmVnaW5fY3B1
X2FjY2Vzcy9lbmRfY3B1X2FjY2VzcyBob29rcyIpDQo+IEZpeGVzOiBmYjdiMWEwYWIyNWEgKCJ1
ZG1hYnVmOiBmaXggRE1BIGRpcmVjdGlvbiBtaXNtYXRjaCBpbg0KPiByZWxlYXNlX3VkbWFidWYo
KSIpDQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnDQo+IFNpZ25lZC1vZmYtYnk6IEJpbiBM
dW8gPGx1b2I4NzcwOUBnbWFpbC5jb20+DQo+IC0tLQ0KPiBDaGFuZ2VzIGluIHYzOg0KPiAtIERy
b3AgdGhlIGN1c3RvbSB1YnVmLT5sb2NrIG11dGV4IGFuZA0KPiBzbXBfbG9hZF9hY3F1aXJlKCkv
c21wX3N0b3JlX3JlbGVhc2UoKQ0KPiAgIGZhc3QgcGF0aDsgdXNlIHRoZSBleGlzdGluZyBkbWFf
cmVzdiBsb2NrIChidWYtPnJlc3YpIGRpcmVjdGx5IGluDQo+ICAgYmVnaW5fY3B1X3VkbWFidWYo
KSBhbmQgZW5kX2NwdV91ZG1hYnVmKCkgKHN1Z2dlc3RlZCBieSBDaHJpc3RpYW4NCj4gS++/ve+/
vW5pZykuDQo+IC0gUmUtdGVzdGVkIHdpdGggVz0xLCBjaGVja3BhdGNoIC0tc3RyaWN0LCBhbmQg
NTAwLWl0ZXJhdGlvbiBjb25jdXJyZW50IEtWTQ0KPiAgIHJlZ3Jlc3Npb24gd2l0aCBDT05GSUdf
UFJPVkVfTE9DS0lORz15IGFuZA0KPiBDT05GSUdfRE1BX0FQSV9ERUJVRz15DQo+ICAgKGRlbHRh
PTAsIHplcm8gbG9ja2RlcC9LQVNBTi9ETUEtQVBJIHdhcm5pbmdzKS4NCj4gDQo+IENoYW5nZXMg
aW4gdjI6DQo+IC0gVXNlIGxvY2stZnJlZSBzbXBfbG9hZF9hY3F1aXJlKCkvc21wX3N0b3JlX3Jl
bGVhc2UoKSBvbiB0aGUgc3RlYWR5LXN0YXRlDQo+ICAgZmFzdCBwYXRoIChkcm9wcGVkIGluIHYz
KS4NCj4gIGRyaXZlcnMvZG1hLWJ1Zi91ZG1hYnVmLmMgfCAzNiArKysrKysrKysrKysrKysrKysr
KystLS0tLS0tLS0tLS0tLS0NCj4gIDEgZmlsZSBjaGFuZ2VkLCAyMSBpbnNlcnRpb25zKCspLCAx
NSBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2RtYS1idWYvdWRtYWJ1
Zi5jIGIvZHJpdmVycy9kbWEtYnVmL3VkbWFidWYuYw0KPiBpbmRleCBkZjZkZDAwLi43MWIyMDJl
IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL2RtYS1idWYvdWRtYWJ1Zi5jDQo+ICsrKyBiL2RyaXZl
cnMvZG1hLWJ1Zi91ZG1hYnVmLmMNCj4gQEAgLTQwLDcgKzQwLDYgQEAgc3RydWN0IHVkbWFidWYg
ew0KPiAgCXN0cnVjdCBmb2xpbyAqKnBpbm5lZF9mb2xpb3M7DQo+IA0KPiAgCXN0cnVjdCBzZ190
YWJsZSAqc2c7DQo+IC0JZW51bSBkbWFfZGF0YV9kaXJlY3Rpb24gc2dfZGlyOw0KPiAgCXN0cnVj
dCBtaXNjZGV2aWNlICpkZXZpY2U7DQo+ICB9Ow0KPiANCj4gQEAgLTIxMyw3ICsyMTIsNyBAQCBz
dGF0aWMgdm9pZCByZWxlYXNlX3VkbWFidWYoc3RydWN0IGRtYV9idWYgKmJ1ZikNCj4gIAlzdHJ1
Y3QgZGV2aWNlICpkZXYgPSB1YnVmLT5kZXZpY2UtPnRoaXNfZGV2aWNlOw0KPiANCj4gIAlpZiAo
dWJ1Zi0+c2cpDQo+IC0JCXB1dF9zZ190YWJsZShkZXYsIHVidWYtPnNnLCB1YnVmLT5zZ19kaXIp
Ow0KPiArCQlwdXRfc2dfdGFibGUoZGV2LCB1YnVmLT5zZywgRE1BX0JJRElSRUNUSU9OQUwpOw0K
PiANCj4gIAlkZWluaXRfdWRtYWJ1Zih1YnVmKTsNCj4gIAlrZnJlZSh1YnVmKTsNCj4gQEAgLTIy
NCwyMiArMjIzLDI0IEBAIHN0YXRpYyBpbnQgYmVnaW5fY3B1X3VkbWFidWYoc3RydWN0IGRtYV9i
dWYgKmJ1ZiwNCj4gIHsNCj4gIAlzdHJ1Y3QgdWRtYWJ1ZiAqdWJ1ZiA9IGJ1Zi0+cHJpdjsNCj4g
IAlzdHJ1Y3QgZGV2aWNlICpkZXYgPSB1YnVmLT5kZXZpY2UtPnRoaXNfZGV2aWNlOw0KPiArCWlu
dCByZXQgPSAwOw0KPiArDQo+ICsJZG1hX3Jlc3ZfbG9jayhidWYtPnJlc3YsIE5VTEwpOw0KPiAN
Cj4gIAlpZiAoIXVidWYtPnNnKSB7DQo+IC0JCXVidWYtPnNnID0gZ2V0X3NnX3RhYmxlKGRldiwg
YnVmLCBkaXJlY3Rpb24pOw0KPiAtCQlpZiAoSVNfRVJSKHVidWYtPnNnKSkgew0KPiAtCQkJaW50
IHJldDsNCj4gLQ0KPiAtCQkJcmV0ID0gUFRSX0VSUih1YnVmLT5zZyk7DQo+IC0JCQl1YnVmLT5z
ZyA9IE5VTEw7DQo+IC0JCQlyZXR1cm4gcmV0Ow0KPiAtCQl9IGVsc2Ugew0KPiAtCQkJdWJ1Zi0+
c2dfZGlyID0gZGlyZWN0aW9uOw0KPiArCQlzdHJ1Y3Qgc2dfdGFibGUgKnNnID0gZ2V0X3NnX3Rh
YmxlKGRldiwgYnVmLCBETUFfQklESVJFQ1RJT05BTCk7DQpZb3UgYXJlIGlnbm9yaW5nIHRoZSBk
aXJlY3Rpb24gYW5kIHVuY29uZGl0aW9uYWxseSBtYXBwaW5nIGl0IERNQV9CSURJUkVDVElPTkFM
IGhlcmUuDQpJdCBpcyBub3QgY2xlYXIgdG8gbWUgaWYgdGhpcyBpcyBwcm9ibGVtYXRpYyBnaXZl
biB0aGUgbWlzbWF0Y2ggYmV0d2VlbiB0aGUgZGlyZWN0aW9uIGluDQpkbWFfbWFwX3NndGFibGUo
KSBhbmQgZG1hX3N5bmNfc2d0YWJsZV9mb3JfY3B1KCkgYmVsb3cuIENhbiB5b3UgY2hlY2sgaG93
DQpvdGhlciBkbWFidWYgZXhwb3J0ZXJzIGhhbmRsZSB0aGlzIHNpdHVhdGlvbj8NCg0KVGhlIHJl
c3Qgb2YgdGhlIGNoYW5nZXMgbG9vayBvayB0byBtZSB0aG91Z2guDQoNClRoYW5rcywNClZpdmVr
DQoNCj4gKw0KPiArCQlpZiAoSVNfRVJSKHNnKSkgew0KPiArCQkJcmV0ID0gUFRSX0VSUihzZyk7
DQo+ICsJCQlnb3RvIG91dDsNCj4gIAkJfQ0KPiArCQl1YnVmLT5zZyA9IHNnOw0KPiAgCX0NCj4g
DQo+ICAJZG1hX3N5bmNfc2d0YWJsZV9mb3JfY3B1KGRldiwgdWJ1Zi0+c2csIGRpcmVjdGlvbik7
DQo+IC0JcmV0dXJuIDA7DQo+ICtvdXQ6DQo+ICsJZG1hX3Jlc3ZfdW5sb2NrKGJ1Zi0+cmVzdik7
DQo+ICsJcmV0dXJuIHJldDsNCj4gIH0NCj4gDQo+ICBzdGF0aWMgaW50IGVuZF9jcHVfdWRtYWJ1
ZihzdHJ1Y3QgZG1hX2J1ZiAqYnVmLA0KPiBAQCAtMjQ3LDEyICsyNDgsMTcgQEAgc3RhdGljIGlu
dCBlbmRfY3B1X3VkbWFidWYoc3RydWN0IGRtYV9idWYgKmJ1ZiwNCj4gIHsNCj4gIAlzdHJ1Y3Qg
dWRtYWJ1ZiAqdWJ1ZiA9IGJ1Zi0+cHJpdjsNCj4gIAlzdHJ1Y3QgZGV2aWNlICpkZXYgPSB1YnVm
LT5kZXZpY2UtPnRoaXNfZGV2aWNlOw0KPiArCWludCByZXQgPSAwOw0KPiArDQo+ICsJZG1hX3Jl
c3ZfbG9jayhidWYtPnJlc3YsIE5VTEwpOw0KPiANCj4gIAlpZiAoIXVidWYtPnNnKQ0KPiAtCQly
ZXR1cm4gLUVJTlZBTDsNCj4gKwkJcmV0ID0gLUVJTlZBTDsNCj4gKwllbHNlDQo+ICsJCWRtYV9z
eW5jX3NndGFibGVfZm9yX2RldmljZShkZXYsIHVidWYtPnNnLCBkaXJlY3Rpb24pOw0KPiANCj4g
LQlkbWFfc3luY19zZ3RhYmxlX2Zvcl9kZXZpY2UoZGV2LCB1YnVmLT5zZywgZGlyZWN0aW9uKTsN
Cj4gLQlyZXR1cm4gMDsNCj4gKwlkbWFfcmVzdl91bmxvY2soYnVmLT5yZXN2KTsNCj4gKwlyZXR1
cm4gcmV0Ow0KPiAgfQ0KPiANCj4gIHN0YXRpYyBjb25zdCBzdHJ1Y3QgZG1hX2J1Zl9vcHMgdWRt
YWJ1Zl9vcHMgPSB7DQo+IC0tDQo+IDIuNDMuMA0KPiANCj4gDQoNCg==
