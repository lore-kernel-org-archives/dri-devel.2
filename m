Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BE9606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 08:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gq1SPLhR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0634D10E832;
	Tue, 29 Dec 2026 08:05:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AB8C10E189;
 Tue, 29 Dec 2026 08:05:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798531522; x=1830067522;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=+0rOjubaTSYV6u3HmpDhdvT5fv7hLebIu1PzmxW7S+s=;
 b=gq1SPLhRQ3BegFk8FBY6923DK10BKuG7KKEIR67ogU22zz5AN6F3uNIH
 ExcfqPx8lvXWB3yolVWvYQWJCEfw9XJfSGJA2BiZYy/MztqWFudShEPE/
 4v09IcBJ9Ra+cRyEGpyoU4msGiNObWNXyqAFXFTY7bbSLTm1MEuEwgB+j
 EdiUuyZPBhiUBvB+vzi5MriyCvF6OsyAYXSWY+vEnJ8vRJ7i7FT2NxPf/
 DxNNnT30l9IwLg75ycDlMaOB3uOBnoWIccZzPJAQtMLQZhx+L04vOOOC7
 34hBEmIaIyFhLR0V5m7vY2o8axaLYff9jtnQA+4hZYrsfA/pnyRd+uvM0 A==;
X-CSE-ConnectionGUID: sqeozoyDTKmdET2NWCPTcA==
X-CSE-MsgGUID: bmnvXdjbS+umzyH6lsAppw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7599816"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7599816"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 00:05:22 -0800
X-CSE-ConnectionGUID: y2fR/hbmSJOdaRF6F/alSQ==
X-CSE-MsgGUID: I/oIu4s1ToCCSBuAydGMXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20093777"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 00:05:22 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 00:05:21 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 00:05:21 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.29) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 00:05:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f/gx5n+nQ92dcCMSOhUuWMbq0XA0eeDE6kVJkqjIX0vG4H41o7HVxAH4DcvHom5N9N1FkxtFnnsAd3uRXXvW+Gbq3sRTTMfCAc4A5WOqaZPEBLcKKp370wJk/wCGN4d55cWZ6sdWQZqEIz13iQl7N2qezKT5VwX4dS4sTx5rlfKshp50EOAEInzve/F138UKkLHI2nrQCQYHSIPjLrB/V++tAHdEk5QV2zoo9WMyvrqW/RqOatwt5gg4MS5r+2IGO43Lf92x5HGqtZLJG5NjdXbK353g9fxQ1t40fXaz/QaeTWBNigILsMQThUFzgVBGCYEig2fyxWCoyZtpivhURg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+0rOjubaTSYV6u3HmpDhdvT5fv7hLebIu1PzmxW7S+s=;
 b=V9CqtpZ1Fjrb7r2DQ7ASwe8Ejt5oTZQSd2M3S8YskEGmQfdqFyDDo0FTSRFAL+cZm/KrxsHtTvfZ/Ml4IVM3i+febYX1L80lyQh+xN68qgKGBqv7By/NOVIUA21kW73gg3nxD24tWecJmT5xuinvQo0Ik6b343wlzth9Z30b7Vzrt42C5kbspSZg5J6shC5YDgpIoiBGvujCPW/tMKHECwWUe/rnVoyu9wWZhGrfrr1DEQCRPbdrjUlKk0ZWCmUGGUMuruAvnrfnOeJAqjzo6tS5E3cbFsqfuM9NwWT4NMGWcizuYF4vw3I7T4rXw7vLwhFFUHpo46I6Cw1HqF5sgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by SN7PR11MB6852.namprd11.prod.outlook.com (2603:10b6:806:2a4::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 08:05:13 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 08:05:13 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v8 13/19] drm/i915/dp: Select the symbol TG Data M/N
 matching the active PLL
Thread-Topic: [PATCH v8 13/19] drm/i915/dp: Select the symbol TG Data M/N
 matching the active PLL
Thread-Index: AQHdk4WGby233gOeik2miv0n06UUVbdr6PUAgAfGZDA=
Date: Tue, 29 Dec 2026 08:05:13 +0000
Message-ID: <SJ0PR11MB50397A696DBD201CE2A1260CBA21A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-13-c193173c6215@intel.com>
 <sashiko-outbox-287127@kernel.org>
In-Reply-To: <sashiko-outbox-287127@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|SN7PR11MB6852:EE_
x-ms-office365-filtering-correlation-id: e90840bf-4b4b-4fda-418c-08df65827742
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|18002099003|22082099003|38070700021|10067099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|261009221227099003|6133799003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: G7mPAHq2swChbDWYFKdPr9uv/yApZ31R055v4yKQg/2fW5mzNWGJLV5vKyQOkSgS88iVG9GA/oAFtIprKD8YmhRiuUWtR6WuZdwl1Hi4r47M6QZ4PkE28+wtmyXY/jYPLUbQyWDgbK+y8UE0hZ6IvxLJKgvdBZir/PEeZoLcp3o8z5KK7X2wJAvKUmQH6dSzhrd2HUZo9BRhkmo2O/YuncWWlnznm7bVeXWvMwAKK2QKZFczF9sVhwTFYiQFqzJQdl9sSZIClWNcKX7dQ+y/0U5qkI2joZQy6Wq/q95XGOphCQFDAo93n8sCuWRPDzzIKCSBdWEqExKrEhTeXbkge52SG9ozEtrVO0ql2nkkhxoD7obL9dvR7CGOz4if47Qm3xTxeQuOEii0VjU2Jx8W3jpj5LYEvREZyHDkE9+DtR4MpNrHKGZLfE2YGQRyMYjwRugi6Hcg4ktHT8eplaT+dZ+DRllM6m1Xe9ZgiCr9wLPwzi+zR0jtTyOlnWPSuMQQQBHxmJT586oJj41ygzcawV0DbskZo8cfVJKCwIHQVNMXLr8Lagh8naQmgTY5IqQvlMmdvxqINz7j4P1hD9+UkoJ+DWqfZYqcGYPK9an2h7mNwhfhyUVBGMl9bHxbN7LYOfr35OkoORDvT55zF2Ra3mlB6P2+LnpFKmWN1rtCI3GyRxch0ReoARHE5fXk1R7XLvtbV4mD5735bK4IN5oWtAMHqhFPn8JV1KMFihRZjzE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(261009221227099003)(6133799003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?YjZFUTlXSVBLUDgxcjhiVXA5VWdJcFFzR09mbU5WNjBRNHIwNU1WMUFLdDYx?=
 =?utf-8?B?emhsMURtbW5xQm9qUDlrTDZBbjVyTDJTRmxjd0l2dzFLS0JnMmUxZGhvbnZn?=
 =?utf-8?B?RlNMVXB1OWVaQ2YzWk1BVzVKSnY1R3NicDhYbmkydVFXS3p6UUhXbmpUbjNO?=
 =?utf-8?B?ZEEzVjJtQkQ2N3BoREwwWmpEUUQ0UUgvZWI3M3MxSEdnWTVRRFhoeW1JN2Rr?=
 =?utf-8?B?eWhWUU1Dc0FiOE4wYjQxYm5GclI2OS9mM1hjZFk2eDEydy9CQmhIdHR5TmRa?=
 =?utf-8?B?aEtmWTAvdWM0aG1rdFo4T0ZicEFJREQ4RlFDd1U4TVNmcWtJRG1nWXNPZzN1?=
 =?utf-8?B?L3FqdERZakcrNUNreVdHSWpHR1dlTm5rMU1vdFlmRlpwVUlxWEhTQ3NMblZB?=
 =?utf-8?B?bDZJcFJkM3BiV0xIUUN6MU1NNGNhYys2U29uZkJYb21QOHd2N1M5UlBxVVJy?=
 =?utf-8?B?NjQ3ODIvMkZXK04yMGlzL21SUURmdVowb1NoOEZMNHdWSHJGSlpqOWhTZGVN?=
 =?utf-8?B?c2syNGV0eFVEakNUUCs5U3l5a3VyZE8xRHd0cmsvV3NTNkxUbHQwUFlFS2dz?=
 =?utf-8?B?cm93a1NhVU4xQnZtRjc1QmhmcVJFc0lhUmtsTDl5dzF5MjkrclZtSXFwTXZJ?=
 =?utf-8?B?amZVaU5DWllFTXRmSXdGMVFxRXdlK1JESTg1WnZCZEtRUTZLOVlaTTVsWVFL?=
 =?utf-8?B?cU50bHdGakZabENIdzVwOU80bFJORmUvUEczam9GKzhSWUJSZElEeFRNWFFJ?=
 =?utf-8?B?ajRqZGZBaFJ4RWt3TDBwOWVTYlQzM1AwNHh5a3krUTJjcTJoSGV5eXRWTXBk?=
 =?utf-8?B?U2ZjL2RIYmV2SUd4OWpKUWdwNVdoTnhFNUtVcWpZN0hDZUxWeHQxRTB4NUQz?=
 =?utf-8?B?UU5qOE1URXZ3ZXRkYmJNVjFKNkFwOGJuZE9mS28xM1VxTzFJOGpadzNhL2xR?=
 =?utf-8?B?OUxUUzZ4WGhHK1Vka0ZBRDdFdVVHa2NuUElYdlZRTUdXTU1jTGFDZ3laTHU2?=
 =?utf-8?B?U05QcUFWWTFqamlIaEJoNWFZTWJpOForekFoYjI0TjJlWVp6SmZoK0Y5LzVE?=
 =?utf-8?B?b1Jua1UzTzRIdnFxRExzZ0dseFNCaGhxMTRkbzRYOWg0RkhpcStSQWZwMXZp?=
 =?utf-8?B?UFkxaFpaRTFxUWp5WDBqbjdmMmo0U1FzUVJ3Q0h6YjNJVkVyanRBdVp0Yk9h?=
 =?utf-8?B?Yk81V0l0emlrSDhEVkQyOEhDblByeTRhY1djVSsvdGVwTFVwbGZTVlBCYzlj?=
 =?utf-8?B?a0pBTmdzKzBmQTk5MS9HTEs1YXJXZVdUSEFWSWJueWtnNW1ibEtndjc4SEtV?=
 =?utf-8?B?aE10WVBRbk1YZVZKZTQ0aFI0Zld6cWQvV281Y1ExSGQxMS83c0RIV1dLcWYx?=
 =?utf-8?B?WXBvNlZKWkI0VU9yRVJDMHRadk9hbzhMM0V6c3NhU214bkNaSDRDUGNMUlR3?=
 =?utf-8?B?cWJvNnFEV1N4ZE51VUZnajNIVDluY2wxL01NRHBVY08rWHVDV3U5VVVTK2pG?=
 =?utf-8?B?QjMwMEtPNjliTUZUdXRoakRSWVY2UTFZakJPb2sxcmluOFgwVWFrRGo5cnJO?=
 =?utf-8?B?dkdBY2RsUnBqV2QwZVI1eTUzeXRFdk1FWFQxbGtMeEJUbDVTbjhzUWdWdDBH?=
 =?utf-8?B?V1BrT0ViNFNFUGZ2d3pQeXBpNERlMXFHemVmRjdlaEVzQVRONHVsK1d1VUtK?=
 =?utf-8?B?TmIwVWYyK2ZqTmMzNERySXM2cXFUclZxUHB4MSttb1QzTncya05WRnJSQWhC?=
 =?utf-8?B?NXA5YWR0UjhzcHZOYjI3QVE5Tmt5Umk3RWsvbkphVVNnNEZLOFNSMEg2MjAr?=
 =?utf-8?B?Z2tpWWZNMEJqVGNHVzJldkNuVHc1OGRBVkFLSEY1YTU5NU5JUDVxTmd2dUlZ?=
 =?utf-8?B?MjZzWjNLMGZwdFJIVzQxdS9JUFg4S0pMTmZXdXY0aWZMckdOS2RqZTM1UFlo?=
 =?utf-8?B?ZjdNR3RxVXdhYkRmT0hmbEtSblc0RHI0SG01SFZUcnVEYjdYZ1dYWERxRzJF?=
 =?utf-8?B?SXUwU3dCZEFSYlZLcFgrSTVqOS9QS1JJYTZ4UDlscDhITE1HMDhJR0RMRDd2?=
 =?utf-8?B?RVpMb1VPK1YzNzFJVDVNTlpPSmV1ak9ka3hrTUVOL0krdjZ0R3JlL210eXhG?=
 =?utf-8?B?VXNQalN0U3BMRllLOWRRNXltUkdVVldZOC9wazlHeDdTSEVFOXpJdjlWM2Nr?=
 =?utf-8?B?TFlXTk1MSVl4Zy9Zek9sdHBsRGJ1UllKNDdQeUx1dkhqQUs1eHBZTXFnR3lF?=
 =?utf-8?B?S3BEUU9RQk5IY1RmczBvM3RpMWtJNFJNVnBsZUtuZk9VYmlCbVVNRmx6UGxD?=
 =?utf-8?B?cVVGVWcwV3dSOXMrdWxtQzlkZ3JZNnZENmx6SnlabjB3N1JIM1FGdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: eBw33xnkhPLXRCpM9ASYrQf/et5bBpdElSotmLmuFNPILO+iFM4dPWKQX/VlbuMEtfC17ZSN+IwWw6dE7WON9euqmkWu8vZEpKWuiMyEiF6Fha88gFWyKUNO3nVPF9XVcuhtVd8znt4fsoQtKgql2xAVGVKFokNv+nnfCjU8DZYb1gqJ6KQ9lD6W8KIhJqFiS/B+ZsOneSt4Y85eXPYJ3g2D1Pd3mhz8UVnCg+8yWAl64XUyhPhXT7w6NjReH0uKseNMIrF0de/N/UfApjpjjKu9KuxXSmRdpFE2JO80N1GNO7fWmcY3a+ESdL/s+6HnaMZvhTjjhq2CbhJ7PJiCdQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e90840bf-4b4b-4fda-418c-08df65827742
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 08:05:13.0431 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QiIqV7ApWgpnbcTw18EDQkJ2fPRbEDFQWq8du+JfuGsU1tMvMIEALMjMIgKERSncvtZQ1eI48Wmx9hq9xnQyKg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6852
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBzYXNoaWtvLWJvdEBrZXJuZWwu
b3JnIDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPg0KPiBTZW50OiBUaHVyc2RheSwgRGVjZW1iZXIg
MjQsIDIwMjYgMjo1MCBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjggMTMvMTldIGRybS9pOTE1L2RwOiBTZWxlY3QgdGhlIHN5bWJv
bCBURyBEYXRhIE0vTg0KPiBtYXRjaGluZyB0aGUgYWN0aXZlIFBMTA0KPiANCj4gVGhhbmsgeW91
IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMSBwb3RlbnRp
YWwgaXNzdWUgdG8NCj4gY29uc2lkZXI6DQo+IC0gW01lZGl1bV0gZHJtL2k5MTUvZHA6IHVubG9j
a2VkIGRwX3N5bWJvbF90ZyBNL04gbXV0YXRpb24gaW4NCj4gICBpY2xfc2V0X2FjdGl2ZV9wb3J0
X2RwbGwoKQ0KPiAtLQ0KPiANCj4gY29tbWl0IDI1MTAzYjQyYmRmMjFkNjE2YTBmZDg5Y2NlYmQw
OTE0YzQxZDMzMjQNCj4gQXV0aG9yOiBBcnVuIFIgTXVydGh5IDxhcnVuLnIubXVydGh5QGludGVs
LmNvbT4NCj4gDQo+IGRybS9pOTE1L2RwOiBTZWxlY3QgdGhlIHN5bWJvbCBURyBEYXRhIE0vTiBt
YXRjaGluZyB0aGUgYWN0aXZlIFBMTA0KPiANCj4gVGhpcyBjb21taXQgYWRkcyBpbnRlbF9kcF9z
eW1ib2xfdGdfc2VsZWN0X21uKCkgYW5kIGNhbGxzIGl0IGZyb20NCj4gaWNsX3NldF9hY3RpdmVf
cG9ydF9kcGxsKCkgdG8gY29weSB0aGUgU1NDLWRpc2FibGVkIG9yIFNTQy1lbmFibGVkDQo+IGRw
X3N5bWJvbF90ZyBEYXRhIE0vTiB2YXJpYW50IG1hdGNoaW5nIHRoZSBhY3RpdmUgUExMIGludG8g
Y3J0Y19zdGF0ZS0NCj4gPmRwX3N5bWJvbF90Zy4NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHBsbF9tZ3IuYw0KPiA+IGIvZHJpdmVycy9n
cHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcGxsX21nci5jDQo+ID4gaW5kZXggOTFkZjg5YTMy
MTMyNy4uYjk5Y2Y0MWMyNjQ2YiAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkx
NS9kaXNwbGF5L2ludGVsX2RwbGxfbWdyLmMNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkx
NS9kaXNwbGF5L2ludGVsX2RwbGxfbWdyLmMNCj4gDQo+IFsgLi4uIF0NCj4gDQo+ID4gQEAgLTMz
MTQsNiArMzMxNSw5IEBAIHZvaWQgaWNsX3NldF9hY3RpdmVfcG9ydF9kcGxsKHN0cnVjdA0KPiA+
IGludGVsX2NydGNfc3RhdGUgKmNydGNfc3RhdGUsDQo+ID4NCj4gPiAgCWNydGNfc3RhdGUtPmlu
dGVsX2RwbGwgPSBwb3J0X2RwbGwtPnBsbDsNCj4gPiAgCWNydGNfc3RhdGUtPmRwbGxfaHdfc3Rh
dGUgPSBwb3J0X2RwbGwtPmh3X3N0YXRlOw0KPiA+ICsNCj4gPiArCS8qIFRoZSBEUCBzeW1ib2wg
VEcgRGF0YSBNL04gZGVwZW5kcyBvbiBpZiB0aGUgYWN0aXZlIFBMTCB1c2VzIFNTQyAqLw0KPiA+
ICsJaW50ZWxfZHBfc3ltYm9sX3RnX3NlbGVjdF9tbihjcnRjX3N0YXRlKTsNCj4gPiAgfQ0KPiAN
Cj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IENhbiBpbnRlbF9kcF9zeW1ib2xfdGdfc2VsZWN0X21u
KCkgcmFjZSB3aXRoIGNvbmN1cnJlbnQgYXRvbWljIGNoZWNrcw0KPiByZWFkaW5nIGNydGNfc3Rh
dGUtPmRwX3N5bWJvbF90Zy5kYXRhX20gYW5kIGRhdGFfbj8NCj4gDQo+IEZvciBhIG5vbi1ibG9j
a2luZyBUeXBlLUMgbW9kZXNldCwgaW50ZWxfYXRvbWljX2NvbW1pdCgpIHB1Ymxpc2hlcw0KPiBu
ZXdfY3J0Y19zdGF0ZSBhcyBjcnRjLT5iYXNlLnN0YXRlIGluIGludGVsX2F0b21pY19zd2FwX3N0
YXRlKCkgYW5kIHJlbGVhc2VzDQo+IGNydGMtPmJhc2UubXV0ZXggYmVmb3JlIGludGVsX2F0b21p
Y19jb21taXRfdGFpbCgpIHJ1bnMgb24gZGlzcGxheS0NCj4gPndxLm1vZGVzZXQuDQo+IFdoZW4g
aWNsX3NldF9hY3RpdmVfcG9ydF9kcGxsKCkgdGhlbiBjYWxscyBpbnRlbF9kcF9zeW1ib2xfdGdf
c2VsZWN0X21uKCksDQo+IGludGVsX2RwX3N5bWJvbF90Z19zZXRfbW4oKSBwZXJmb3JtcyBmb3Vy
IHBsYWluIDY0LWJpdCBzdG9yZXMgdG8NCj4gZHBfc3ltYm9sX3RnLmRhdGFfbVswLi4xXSBhbmQg
ZGF0YV9uWzAuLjFdIG9uIHRoZSBwdWJsaXNoZWQgc3RhdGUgd2l0aCBubw0KPiBsb2NrcyBoZWxk
Og0KPiANCj4ga3dvcmtlciAoY29tbWl0IEEpICAgICAgICAgICAgICAgICAgQ1BVMSAoY29tbWl0
IEIpDQo+IC8qIGNydGMtPmJhc2Uuc3RhdGUgYWxyZWFkeSBzd2FwcGVkOw0KPiAgKiBjcnRjLT5i
YXNlLm11dGV4IHJlbGVhc2VkICovDQo+IGludGVsX2F0b21pY19jb21taXRfdGFpbCgpDQo+ICAg
Li4uDQo+ICAgaWNsX3NldF9hY3RpdmVfcG9ydF9kcGxsKCkgICAgICAgIGRybV9hdG9taWNfZ2V0
X2NydGNfc3RhdGUoKQ0KPiAgICAgaW50ZWxfZHBfc3ltYm9sX3RnX3NldF9tbigpICAgICAgIC8q
IGFjcXVpcmVzIGNydGMtPmJhc2UubXV0ZXggKi8NCj4gICAgICAgdGctPmRhdGFfbVswLi4xXSA9
IC4uLiAgICAgICAgICBpbnRlbF9jcnRjX2R1cGxpY2F0ZV9zdGF0ZSgpDQo+ICAgICAgIHRnLT5k
YXRhX25bMC4uMV0gPSAuLi4gICAgICAgICAgICBrbWVtZHVwKG9sZF9jcnRjX3N0YXRlLCAuLi4p
DQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIDwtLSB0b3JuIDEy
OC1iaXQgTS9OIHJlYWQNCj4gDQo+IEEgY29uY3VycmVudCBhdG9taWMgaW9jdGwgc3VjaCBhcyBE
Uk1fTU9ERV9BVE9NSUNfVEVTVF9PTkxZIG9yIGEgZmFzdHNldA0KPiBydW5zDQo+IGludGVsX2Ny
dGNfZHVwbGljYXRlX3N0YXRlKCkgYW5kIGludGVsX3BpcGVfY29uZmlnX2NvbXBhcmUoKSB3aXRo
b3V0IHdhaXRpbmcNCj4gZm9yIGNvbW1pdCBBJ3MgaHdfZG9uZSwgc28gaXQgY2FuIG9ic2VydmUg
YSB0b3JuIG1peHR1cmUgb2YgU1NDLWVuYWJsZWQgYW5kDQo+IFNTQy1kaXNhYmxlZCBEYXRhIE0v
TiBoYWx2ZXMgYW5kIHRyaWdnZXIgc3B1cmlvdXMgZmFzdHNldCBjb21wYXJpc29uIGZhaWx1cmVz
DQo+IG9yIGZhaWxlZCBEUk1fTU9ERV9BVE9NSUNfVEVTVF9PTkxZIGNoZWNrcy4NCj4gDQo+IENv
bW1pdCAiZHJtL2k5MTUvZGlzcGxheTogS2VlcCB0aGUgc3ltYm9sIFRHIERhdGEgTS9OIGFjcm9z
cyBmYXN0c2V0cyIgbGF0ZXINCj4gaW4gdGhpcyBzZXJpZXMgY29waWVzIGRhdGFfbSBhbmQgZGF0
YV9uIGluIGludGVsX2VuY29kZXJzX3VwZGF0ZV9wcmVwYXJlKCkNCj4gYWZ0ZXIgaHdfZG9uZSwg
YnV0IGRvZXMgbm90IHByZXZlbnQgdGhlIHVubG9ja2VkIHJhY2UgZHVyaW5nIGNvbmN1cnJlbnQN
Cj4gYXRvbWljIGNoZWNrcy4NCj4gDQpUaGlzIHJhY2UgaXMgZXhpc3RpbmcgZXZlbiB3aXRoIHBp
eGVsIFRHIGFuZCB0aGUgZml4IGZvciB0aGlzIHNob3VsZCBiZSB0YWtlbiBvdXQgb2YgdGhlIHNl
cmllcy4NCg0KVGhhbmtzIGFuZCBSZWdhcmRzLA0KQXJ1biBSIE11cnRoeQ0KLS0tLS0tLS0tLS0t
LS0tLS0tLS0NCg==
