Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C096606A6AC
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ea9G3M/Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6DF1112E1B;
	Thu, 17 Dec 2026 08:40:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1AAAB112E0E;
 Thu, 17 Dec 2026 08:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797496816; x=1829032816;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=JlzhEOsTUAW4eTKQBO9sI7p6veA2OVgTHADVIsHCmpE=;
 b=ea9G3M/Zc/DJrNF08yqC+cKOBsfXkWl1GCE2P4fQVh9bio8pkBhHViKv
 fZSj7dUG7QCYJ2/Q3Psj4WqPA9tzLiq0db34lOFyw30ec92TjqN+9HQEd
 E5eNWhikDLnkts5GoCjaF9WE2YRy8UUh8Uc1V9QzLn4dmCPIo6eRMrdsU
 uJQwWi7TSvGnM739KTHS+/pprRBmNgDkuNLJfWERP2H+FrfH2CufRwmqY
 Tfiv3JTaaSPAwBxGTBXu4k/ExxyAvKtrEMYgiOoraWWy5lzzM7Qcyg+Jj
 fgG16A2okLKbzwMZa4txQJAwyF9F78AjlfsmIVMyYXc4DRxcpYVoawT+u g==;
X-CSE-ConnectionGUID: tW4CpwQeRQGrQ76XvCF8OA==
X-CSE-MsgGUID: ABcg49gBTQiYJ9KhyqzL0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6568043"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6568043"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 00:40:16 -0800
X-CSE-ConnectionGUID: BnStSGK7S+uy97ilc1jXVA==
X-CSE-MsgGUID: MrBLisbDSc+FM9YrVMyI2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17470534"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 00:40:16 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 00:40:15 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 00:40:15 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.11) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 00:40:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AoBSmI5VPlMelFjnDWkXDGgw1OJDnezLiFqvOr217MMu1/LTbs4zjVpkXWV33LL1c4mBO44n2gPjsyMh2XIp/A4aPgJ/puVQ+Vub6LSFII6+adbHTrwpz4tnfcN5zsAOYDfXXMJafG6W18Ko4GRfznsnRId6kdfzmIzXKuapXDZV81RNq/dQDZIGnFRGL6g/v0nVLYata3F3uteLCEIrmHakFuNO07f2k09YZAs/2zVHXkk9gqKl4pYt6hiMDDQdC69/Ou7JcjYLLJ5vUZgmst5unhGWHSh0DuKKmuvtwyLJc9BqF9Ncxy1zuiuY9L5OzkfFspfnL9k49uJp4Itu+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JlzhEOsTUAW4eTKQBO9sI7p6veA2OVgTHADVIsHCmpE=;
 b=g0pKTvHO2BcC0t/hF8Z2vB2foXP/CIhJ/2GbVovk5let83jjWYKnyNBUUs1hR59T3xRM/NSlNFDX4JAAeIc6U1PBaAghQ2rfmZsq94jQlIUhnioxD0s8F9pD0SS21p4To2ILSWmR9Q8WYwdGv0E8Pu7hSzscHnV1ZryT7M2KjsOVaQ7BoMiMQFDclO+f/0Lz7j+RW88dvzZxliwgamYE90yQ2oCJyVDq0maf/zAI2U6O54HG2dKAkunSl6f+PyNjpHBIuZ0WnPe+vRfH4lESVX1vkbTF1+o7j4jyn20tvZi8ZCNqVi/v+zGHrh0u0p1cuj2mxl+f28E5HmCijryBCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by SA3PR11MB066336.namprd11.prod.outlook.com
 (2603:10b6:806:588::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 08:40:08 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4%5]) with mapi id 15.21.0688.011; Thu, 17 Dec 2026
 08:40:07 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "Murthy, Arun R" <arun.r.murthy@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
CC: "Shankar, Uma" <uma.shankar@intel.com>
Subject: RE: [PATCH 2/2] drm/i915/dp: Add UHBR13.5 to the source rates on
 display version 30+
Thread-Topic: [PATCH 2/2] drm/i915/dp: Add UHBR13.5 to the source rates on
 display version 30+
Thread-Index: AQHdjeEkhdij7FzhIkeSLX2EfaNSEbdg5z+Q
Date: Thu, 17 Dec 2026 08:40:07 +0000
Message-ID: <DS4PPFE901A304FA3BA7439BF2C2091C3E1E35D2@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261217-uhbr13-v1-0-d8998fc6717d@intel.com>
 <20261217-uhbr13-v1-2-d8998fc6717d@intel.com>
In-Reply-To: <20261217-uhbr13-v1-2-d8998fc6717d@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|SA3PR11MB066336:EE_
x-ms-office365-filtering-correlation-id: 9a8aff6a-6c88-4fea-db94-08df5c195aba
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|4143699003|11063799006|56012099006|38070700021|18002099003|22082099003|261022115727099003|261026121527099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: ZwR2e3VanmwvwpbbTsfVuCuID3pE9ubnZCXdqCy1ZIhDb9RZI6vAinY3gF1Vface6H6iNo6Vz6uRv9K/JeO6UzW2hVk5BOe+p2xnIXK/wqzh+PBZVDDybVD4wDuSYJLBV/UHsUQMjft2Cye0fMi0NN2rBXcBbqJgF9kjM6VdTngignJd7el10YgXZeozkNPk20OeQpb3eDh75zf7nTfhVoSb0PC79jRgPQnpdI7cfT3nb1aGOxr8bJQ23ucTOpPFnETLyHYjAYdAsreXfJAmLiC/VczkS8+vLC6S1avGgC8kQ+cMhHw6y60sbWFh5mRbz5/lmlDdseSEju2TQJdhoB2ygROptXIoHFsQPb/7Jq8IRXnA7KAv0aQqUxDRQt3qQvgSVdLEyeQlX4nwON280FFQQ5hgbsKzts/PsWNqXHwmCABa7NiTbJNVaEiWwZsPWrK9gwXFtmvlZaqJx8uNtuElBpkhwRTJLgYYXF3C5k0hKzdG87cSF/tUHUC8NdP4VrJ12KNZPA1Dlswh+6J9x5iBwpTeT3qjThD4dTrGu0cmSdpBjAHofSOQKRX8bKVtLCNMkVYaMKgQInvtg0gPWeObAw5QAfWciiqojahzZfa5nQkVlbMWX71iGysQDqfptFu3GfACQhBgGSDtzwR9T9a/sA1rHZic8tq+MCcEll9d5nrOZzpYHoJ+DcJ6vrn8QRxrQ7qysXebGOybxWMkqpJcMNddWsfflS86DQ7PtHg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPFE901A304F.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(4143699003)(11063799006)(56012099006)(38070700021)(18002099003)(22082099003)(261022115727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WWRZaE1GSklZNStFY1J6TjkwVFNBaXEwNytTRzl3ak92amJMc1Z5SUdzZFdQ?=
 =?utf-8?B?NW43eU5rZ25WWmwxU0pYOWE5cm5ZQlp4VWtGWXJtTUwrK1o3cHloN2tPRXpl?=
 =?utf-8?B?Z1V0ekE2M3lMRmZEZ2ZCZmR3MEQ1Z0thb3lCQnYyVVM3UHU1U1VySHFYajRR?=
 =?utf-8?B?eU5wVFRHUnZudytRRVdoMnFCTjQ0Rk83N05haW5BQTBhSVgvUytQZDAxSmNq?=
 =?utf-8?B?OUh2OGF0YTQ2eHl1aWwzZ0pNTkVvclJZRVFpSE0zaG1tMzFWbVljY1E2Zy9D?=
 =?utf-8?B?QkZsUmw2aDRtVTQxRmJJdU54ZHN1U28wdllmVStybVJLQ2lBZHUzNGJ2MGl1?=
 =?utf-8?B?dzBTdzgvdkpaa1BNSno3elBHd3hvWHVvU0tDR01temhlbjZCOTZiQWRycSsz?=
 =?utf-8?B?UWRDeGIwczRkY0FqdzloSUxEWHN5MzdscnhjYXZ4QjR0ZDJINDB2L2ZLN0ho?=
 =?utf-8?B?SE5qZms5UFVYMy9SMFZQTW1ubjJKUlNGVDZ3N0hiMjJ2VlBWWW40aFg5RGxa?=
 =?utf-8?B?OG0wdkhlV2hDNG05TlN5QmM2MHRVZExDQ2lVc3JVc1duMWpsZ2t0ZmhxYjln?=
 =?utf-8?B?Y0ZrVnRxR3JSSDE2REhiK0F5MW5adnFOQnlmWEZlZ2VERFJZUXI2NG8yMlNN?=
 =?utf-8?B?ak5DZkZMbUNMY09IcHZIUVJQOUJvM3VXdUhvTUMydDhIb2F1VHQwN2ZhaW5T?=
 =?utf-8?B?TFhXOFdseU54Nm1PeEszaXJ3NVBTdW1hWnR1UTBVNkNuY1FtQ3QrVVJKK3Nl?=
 =?utf-8?B?S2pUaDZ1R2xJV1RQVFJNalVMa1FReUxNNmFCcHlkcFpJQytqcmdCM21kbi9J?=
 =?utf-8?B?enlNVkZQUk9hV3ZpcHFzWmp1b1c0S3ZTb1pUM3FCTXQ4TEVUYzlOSWlBSFo1?=
 =?utf-8?B?RTdaV3dONjh5bnNEVEhMR1RhNFJaRmM4VUltT1laaUxaVklBSnYxK3F3YVAr?=
 =?utf-8?B?dHpzZ3c0THN6ZXp2VExleE1za1N3cG9rSXovQ3B4c2NhQmg5WWR5UG1PcUdi?=
 =?utf-8?B?ckZSRTFKM0k1VVpzbEFLRzY3M0tWcUdJdlBZVXB4YjdFWmdpUGFUTzF0eElX?=
 =?utf-8?B?TWRJWSttVTZSV0p3OW9YSU0rVUx6WDgxTXlHSVRCN1dqbXoyOHJCOGszTndy?=
 =?utf-8?B?cmluNTFrSU1wc2dNL3hQbHNVakZxOXVYbVFKTENZY054dkloRms2NzB0REw5?=
 =?utf-8?B?MlZOQ3preTMraTRIQlZRSEtEUm5BN2JOMC96RTRzRnlhTXlzK0JWNXgxdVJa?=
 =?utf-8?B?WFJaVkdIVWtGTnpJT3h3cExyVlRXSDZ6Y21JbDRXeGpKQkZKVnBtcG9jWHJB?=
 =?utf-8?B?T3BiRXIzUWQ3NkxONDZUenFmZVlteWV2Q0dUQzMxN1hWVFRxeVJoakMrMkdL?=
 =?utf-8?B?b2txZEoxL09Cc0ZnTml4ODJ2dUtydEhSOFloMlYwSVdkRXBvVmRVczM1eDZi?=
 =?utf-8?B?UnhtS1Eva3IyTHhFUjA2TEhFaHhoWlJCalZMK0l5ZUlnQzgyRWJoM2N2YWRQ?=
 =?utf-8?B?SEFGUjhvVzJJMk9CamtvUzBGMWJIOFdNSWV5bGlFMTYwaU5IaHdzeEJ1d245?=
 =?utf-8?B?dDZPMXlUNzk5WWkvZmh0d1hrYjBucC9jNENxbEw5TE11ZVBuY29mWUo2Q2x2?=
 =?utf-8?B?RG1FT1RGQlJZbjZLeVpKcWRaWDlTRnhoV2pTT1ZOUVAyS293WTRQMG0yVVZy?=
 =?utf-8?B?WlJPVFRjdmZ5QkxsM1RlVUJZRU9MUXhDbWJlY1BuLzdJZkNUZHJjV2RYMFNL?=
 =?utf-8?B?Rk15OVh3UHVJWXc4N1o0cEF2bDRCYzZ6YmVBMlo3ekVrdHJOTEtYNElKNk9F?=
 =?utf-8?B?YzE4L3lNNlIvMjRCN1N2Vi9SYTVTYVIxditPa3VRRnQ1MG9kYWRjWEt3aG5x?=
 =?utf-8?B?WHFYTlFoRmQ4YUpmTVR0YU14ZHNjNEN2YUpFQjRSbHdYSGc3Y0NZc0pMRmtL?=
 =?utf-8?B?eHIxaWtWY2w0NzRULzA5eVBRdzhEcHorUjB3NmFZQ2JjbkwwdDZEeGsyVWZI?=
 =?utf-8?B?TjYvUnY1dk5rSStlN0NWVloxcENsaWJSZ25aeWNVVGVjQ0ZlRzVuUHhHYTlP?=
 =?utf-8?B?SjIzY0RLUHV5VjVhN0JjckxxZDd6RDhWbGVQYXNPZFVpN214a1p6ckcrOTBH?=
 =?utf-8?B?cG9oV2p3Tmp0ZHFPU25panJXQWhDNC9VOTI4WjBLaldSVFFZMWhMVEFBRUhl?=
 =?utf-8?B?dkFLQ2V2eTFZNkdNdG40Q0hTVzNuN29qanlwRzl6RnZhNWZ6SDl0cjVmclAr?=
 =?utf-8?B?eVNoeVpOTWN4VXlFUElINWt3d0V2MC9BM25BYzAzT1ZUZXNmSTBMejdJNWYx?=
 =?utf-8?B?ajRpaTZYZVdiTlVJZERES2N2TkNDRytHb1NaQTRpTThvbFpZM0s0Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: YAC0IVikZByO9z/cPgQjFWdF3d53Fh9D3LCVqMbwVRYQUVmCGVJbYeShNpKewD5Bz0+ji99C30JRu4EuxYzrXQB6A+Aurf43BL62MfNwbHMEEUAiJLkdyG160Efc8Eaqt8i7/rtex3iuQCZMqAanT52bmsVbVLnmZjAORA7KfplKNAJ86yHbWl3106VjMg391ov6wCRlGQH6yKGaJJGq7iWzXLtWvIf1nUBocMGkNy2dKxzbkHfirTpa6IWTemKIjTx7RPhkgfq80JDHfey7yRa+hoP2UeHQjfl9QhIE5A6qmH4IoO4Qv8dKc7ahGab5k66Z4rYAoz8BIrFjP+pDEA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a8aff6a-6c88-4fea-db94-08df5c195aba
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 08:40:07.5456 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: AEG467wsRFHIITvvtKhDpZ+BK923IKTzC0o+ukHltZmkhr4L5zLKKEsKCvs9aBI8/I1KmF+Ip3dyg3qdLQt06Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB066336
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTXVydGh5LCBBcnVuIFIg
PGFydW4uci5tdXJ0aHlAaW50ZWwuY29tPg0KPiBTZW50OiAxNyBEZWNlbWJlciAyMDI2IDEwOjA4
DQo+IFRvOiBpbnRlbC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBpbnRlbC14ZUBsaXN0cy5m
cmVlZGVza3RvcC5vcmc7IGRyaS0NCj4gZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IENj
OiBTaGFua2FyLCBVbWEgPHVtYS5zaGFua2FyQGludGVsLmNvbT47IEthbmRwYWwsIFN1cmFqDQo+
IDxzdXJhai5rYW5kcGFsQGludGVsLmNvbT47IE11cnRoeSwgQXJ1biBSIDxhcnVuLnIubXVydGh5
QGludGVsLmNvbT4NCj4gU3ViamVjdDogW1BBVENIIDIvMl0gZHJtL2k5MTUvZHA6IEFkZCBVSEJS
MTMuNSB0byB0aGUgc291cmNlIHJhdGVzIG9uDQo+IGRpc3BsYXkgdmVyc2lvbiAzMCsNCj4gDQo+
IFRoZSBDMjAgUExMIHRhYmxlcyB1c2VkIGZyb20gZGlzcGxheSB2ZXJzaW9uIDMwIG9ud2FyZHMs
IGFuZCB0aGUgTFQgUEhZDQo+IHRhYmxlcyBvbiB0b3Agb2YgdGhlbSwgYWxyZWFkeSBoYXZlIFVI
QlIxMy41IGVudHJpZXMsIGJ1dCB0aGUgc291cmNlIHJhdGUNCj4gYXJyYXkgc2hhcmVkIHdpdGgg
TVRMIG5ldmVyIGxpc3RzIDEzNTAwMDAsIHNvIHRoZSByYXRlIGNhbid0IGJlIHVzZWQuDQo+IA0K
PiBBZGQgYSBzb3VyY2UgcmF0ZSBhcnJheSBpbmNsdWRpbmcgVUhCUjEzLjUgZm9yIGRpc3BsYXkg
dmVyc2lvbiAzMCsuIFRoZQ0KPiBleGlzdGluZyBwZXIgUEhZIGFuZCBWQlQgbWF4IHJhdGUgbGlt
aXRzIHN0aWxsIGFwcGx5Lg0KPiANCj4gU2lnbmVkLW9mZi1ieTogQXJ1biBSIE11cnRoeSA8YXJ1
bi5yLm11cnRoeUBpbnRlbC5jb20+DQo+IC0tLQ0KPiAgZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlz
cGxheS9pbnRlbF9kcC5jIHwgMTAgKysrKysrKysrLQ0KPiAgMSBmaWxlIGNoYW5nZWQsIDkgaW5z
ZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1
L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rp
c3BsYXkvaW50ZWxfZHAuYw0KPiBpbmRleA0KPiBkN2E3NDM1ODY2YTgyYmZiNmM2NTU5MDdjNTIz
YWNhZmYzYmY4YmMzLi42MDc4NGFlNWI4NDY4ZTY3NmYyYTgxMWZmNg0KPiA1OWU2OWRhMmU2OWJl
YyAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcC5j
DQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiBAQCAt
NTc4LDYgKzU3OCwxMCBAQCBpbnRlbF9kcF9zZXRfc291cmNlX3JhdGVzKHN0cnVjdCBpbnRlbF9k
cCAqaW50ZWxfZHApDQo+ICAJCTE2MjAwMCwgMjE2MDAwLCAyNDMwMDAsIDI3MDAwMCwgMzI0MDAw
LCA0MzIwMDAsIDU0MDAwMCwNCj4gNjc1MDAwLA0KPiAgCQk4MTAwMDAsCTEwMDAwMDAsIDIwMDAw
MDAsDQo+ICAJfTsNCj4gKwlzdGF0aWMgY29uc3QgaW50IHB0bF9yYXRlc1tdID0gew0KPiArCQkx
NjIwMDAsIDIxNjAwMCwgMjQzMDAwLCAyNzAwMDAsIDMyNDAwMCwgNDMyMDAwLCA1NDAwMDAsDQo+
IDY3NTAwMCwNCj4gKwkJODEwMDAwLAkxMDAwMDAwLCAxMzUwMDAwLCAyMDAwMDAwLA0KPiArCX07
DQoNCk1heWJlIHhlM3BfcmF0ZXMNCg0KDQo+ICAJc3RhdGljIGNvbnN0IGludCBpY2xfcmF0ZXNb
XSA9IHsNCj4gIAkJMTYyMDAwLCAyMTYwMDAsIDI3MDAwMCwgMzI0MDAwLCA0MzIwMDAsIDU0MDAw
MCwgNjQ4MDAwLA0KPiA4MTAwMDAsDQo+ICAJCTEwMDAwMDAsIDEzNTAwMDAsDQo+IEBAIC02MDIs
NyArNjA2LDExIEBAIGludGVsX2RwX3NldF9zb3VyY2VfcmF0ZXMoc3RydWN0IGludGVsX2RwICpp
bnRlbF9kcCkNCj4gIAlkcm1fV0FSTl9PTihkaXNwbGF5LT5kcm0sDQo+ICAJCSAgICBpbnRlbF9k
cC0+c291cmNlX3JhdGVzIHx8IGludGVsX2RwLT5udW1fc291cmNlX3JhdGVzKTsNCj4gDQo+IC0J
aWYgKERJU1BMQVlfVkVSKGRpc3BsYXkpID49IDE0KSB7DQo+ICsJaWYgKERJU1BMQVlfVkVSKGRp
c3BsYXkpID49IDMwKSB7DQoNCj49IDM1IA0KDQpBbHNvIFRoaXMgbWFrZXMgMTM1MDAwMCBzZWxl
Y3RhYmxlIHdoaWxlIGEgVHlwZS1DIHBvcnQgaXMgaW4gVEJULWFsdCBtb2RlLA0KYnV0IE5WTCBo
YXMgbm8gVEJUIGNsb2NrIGZvciBpdC4gVGhlIFBPUlRfQ0xPQ0tfQ1RMIERESSBDbG9jayBTZWxl
Y3QNCmZpZWxkIGhhcyBUQlQgMzEyLjUgTUh6IChVSEJSMTApIGFuZCBUQlQgNjI1IE1IeiAoVUhC
UjIwKS4NCg0KVGhpcyB3aWxsIGVuZCB1cCB0aHJvd2luZyBXQVJOUyB0aGVyZSBwbGVhc2UgaGFu
ZGxlIHRoYXQgdGhlcmUuDQpNYXliZSBsaWtlIHRoaXMgSW4gZnVuY3Rpb24gaW50ZXJzZWN0X3Jh
dGVzKCkNCg0KaWYgKHJhdGUgPT0gMTM1MDAwMCAmJg0KICAgICBpbnRlbF90Y19wb3J0X2luX3Ri
dF9hbHRfbW9kZShkaWdfcG9ydCkgJiYNCiAgICAgRElTUExBWV9WRVIgKGRpc3BsYXkpIDwgMzUp
DQoNCkFsc28sDQogVENTU19ERElfU1RBVFVTIGJpdCAyOSB3YXMgYWRkZWQgaW4gcmVnYXJkcyB0
byB0aGlzIHdvcmsgLCAiQ2FibGUgVUhCUjEzNSIsIHdoaWNoIHRlbGxzDQp3aGV0aGVyIHRoZSBU
eXBlLUMgY2FibGUgc3VwcG9ydHMgVUhCUjEzLjUuIEl0IGlzIHRoZSBvbmx5IHJlZ2lzdGVyDQpj
aGFuZ2UgaW4gdGhhdCBEQ04sIGFuZCB0aGUgZHJpdmVyIGRvZXNuJ3QgcmVhZCBpdCB5ZXQuIElu
IERQLWFsdCBtb2RlLA0KMTMuNSBzaG91bGQgb25seSBiZSBhbGxvd2VkIHdoZW4gdGhlIGNhYmxl
IHJlcG9ydHMgc3VwcG9ydC4gUGxlYXNlIGFkZA0KdGhlIGRlZmluZSBhbmQgZmlsdGVyIG9uIGl0
IGFsb25nc2lkZSB0aGUgVEJUIGNoZWNrIGFib3ZlLg0KDQoNClJlZ2FyZHMsDQpTdXJhaiBLYW5k
cGFsDQoNCg0KIA0KPiArCQlzb3VyY2VfcmF0ZXMgPSBwdGxfcmF0ZXM7DQo+ICsJCXNpemUgPSBB
UlJBWV9TSVpFKHB0bF9yYXRlcyk7DQo+ICsJCW1heF9yYXRlID0gbXRsX21heF9zb3VyY2VfcmF0
ZShpbnRlbF9kcCk7DQo+ICsJfSBlbHNlIGlmIChESVNQTEFZX1ZFUihkaXNwbGF5KSA+PSAxNCkg
ew0KPiAgCQlpZiAoZGlzcGxheS0+cGxhdGZvcm0uYmF0dGxlbWFnZSkgew0KPiAgCQkJc291cmNl
X3JhdGVzID0gYm1nX3JhdGVzOw0KPiAgCQkJc2l6ZSA9IEFSUkFZX1NJWkUoYm1nX3JhdGVzKTsN
Cj4gDQo+IC0tDQo+IDIuMjUuMQ0KDQo=
