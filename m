Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D51606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 05:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BF4ekabO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C10DA10E5F9;
	Wed, 23 Dec 2026 05:17:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CEA010E04B;
 Wed, 23 Dec 2026 05:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798003072; x=1829539072;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=cqn61dunRZPa7E2G5yM1XP082CjlhBAEEGb4/GYVdeE=;
 b=BF4ekabOTLRtcFw28Ns7LVdOM/bX1VCxOnvJXB7ltXD2uVnadwIG7bg3
 1mJwfSir0JnYnjCDBP11UsrXNLVKKEK1YFiTgpp5ZE7r4rC2btNZ2TJYu
 VBFvB6m1Wg0ISufpkeYJYDkf+1JKQOowXpvo7/9sFgx/QNIrvd9nFUYSR
 y5BvCQq28nS8y4I2jFbKOIFvSIGXh3tRFp9hMPCJTIDr8oW5A9mFD06qu
 pBCoEfH4FujZzXTBXkT6W75oc/9DT44/DCQ5X7atG95GlK0bSae0VKTmY
 bA6o3dYl6ObhZjR+B7gmE4IVzXUG6g9iXtI7XSGhMhUNwSSBgtQUgJMcD A==;
X-CSE-ConnectionGUID: 6FqyO+clQ8exIMkfripkOA==
X-CSE-MsgGUID: vx9yrYSoRlm9062kWe3pCA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7108813"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7108813"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 21:17:51 -0800
X-CSE-ConnectionGUID: ciJf4/FBSiuoQ2GyMosLXQ==
X-CSE-MsgGUID: WI+BFIV/RjyymNS8X+QKVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19091062"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 21:17:49 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 21:17:47 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 21:17:47 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.67) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 21:17:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k/YvbsGw3uMTBc2MqqyMpipiYOy+hUO8+303WOYmkOyFzpwclgTyhGG1TY8rtjQ9EfErSZCnjd5o03jfOE2XCIjcYS3tOiYxpslME4xryo9DZnZyjwDQZx55MFt5LcJ8C6pgja1dqj7qONeRfRJ2JqfWKOjudSkwUiVdvb5/nzpOOPOcYep5hE69WtYpYCUjHIgsoBCli777/2rneMfhyMWOVUvmlUa7Hktkxvy9AUaVxrAdvleofD+ONFV4CLhOk3MWCP915qF9XTp/PPWheYn+VO+Z98cRs9C70mX2bS24x2BAJHFXF0Eg++JL/2sIRzkVenPD3cTwbSGLp9wrkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cqn61dunRZPa7E2G5yM1XP082CjlhBAEEGb4/GYVdeE=;
 b=NIt8UUFDuP2n/segboWr0r/XehC8lHjIQ8nY+/XvszWgv63FnOYKyXES/thNwKP4fDZPbguWErLUMwjocTcqnOqt+RTYLpB7ESF7Wy6pcNeYgCLlYzv90gWXtPJzL0nWyK0yh8cGelE5wA5u5R8DFhP0Wnb4sjFywZHh4yPrB14JMbUG7+rQku2eKFNCGQGGqo044yZ3SKaAdWm+YmdvbqScpbbCiFJtl+ZFiQZe8n9YOIt9XpubwvepPBlPIeXBPNes/KzrVpQIpkEAcZ+HSKrFwze9G8V2wsDeroKXD9JTY51RkxeQ59pGlV2GXhpyQIcy4GYdTquWWs8QC52Hkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by CO1PR11MB5140.namprd11.prod.outlook.com (2603:10b6:303:9e::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 05:17:43 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 05:17:43 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v2 1/3] drm/i915/dp: Apply the VBT data rate override to
 all DP ports
Thread-Topic: [PATCH v2 1/3] drm/i915/dp: Apply the VBT data rate override to
 all DP ports
Thread-Index: AQHdkpSHbmVzwa7VgkqjUZc/9UR20rdqBscAgAAKQkA=
Date: Wed, 23 Dec 2026 05:17:43 +0000
Message-ID: <SJ0PR11MB50396EAB4CB6D07E86494E7DBA27A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261223-uhbr13-v2-0-b75b5c02e0bf@intel.com>
 <20261223-uhbr13-v2-1-b75b5c02e0bf@intel.com>
 <sashiko-outbox-285487@kernel.org>
In-Reply-To: <sashiko-outbox-285487@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|CO1PR11MB5140:EE_
x-ms-office365-filtering-correlation-id: a652d84a-d800-4f86-e00e-08df60b412c5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|38070700021|18002099003|22082099003|10067099003|3023799007|261009223027099003|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: atTDuv2GoEB0RiH4oxOHVKJ5aJT4QoT2uOqRRi99EMwqjJsRM/eO/O54i7HHvHn5ay2TeMpg+pGD27QF4gsakQ9/a+t4rKEjDLliHtOHRfY0iw9z+xZR++sufkfujPFSsNx3gBffhBmKgaP8/vZWNYMJfXi3q91TmWxAr8LizFZ7fUHoaK7FgPwwI2zAZDp4AOESUmKaj/EqfT8zue+T3bRMY+qOurgx2uU5J6WeDGDBXFIlO0Hy3ws4cqxsIetAL1ln7Ksle43QtXhd8gBWj5E9A94szrl1/wynQp2AjTgv6lWKD+ZTq6d//tNMgyx8Fw71h2OpGw29OgzxREb/YuijUEWst+ztDJv2tK4madomuhJO2yzhNAc3XDq2vhznZ6wlgs0ihtuMEsVWpXAeOjcOrtELrUn6Eo216j9aQXEQkho8Z/p8Kci6MQf65cBDfnGk1t4BgmR7jgPwOV+FBhyPxFrJ2j6fxDx96G9rZwG+XITrmWweKQPBTP9AndpteMf3Tc3CWgY5mlqHKOpbp3XomdoJ+/cYTpm11ug7Z7TbJVGDADQ1VTQv21R/5siBorrXu5h3FJj1c0qjAY0hMqHh5rcG1BgyuHo+t3ddYBzeV4CgQQ1WfQ5fLTK5uR930XllyydqsrLxnuIwxJToRrQAw3ZoFi4EOC2mryRfVZU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(38070700021)(18002099003)(22082099003)(10067099003)(3023799007)(261009223027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WmIxTWlTQ3loWnpXZ2k5L1BLMXVXU0JzdW1oUnMrRFVKWi9ndlo1enlBVlBy?=
 =?utf-8?B?OUw1bTJvYnVyTEpPcStGRXFNa1F1TWt3RWhvcndzSWhQT05ybno5NEJjN2h6?=
 =?utf-8?B?U21QZVFCNDBoMUJtbFA4ZWxSbXZmR1BGOU5UcU4vLzkrVDJGS0dMYXhyNDlC?=
 =?utf-8?B?RE43U21aQUdWK09Ca2VraTVaMkFxK3R3Q1lLS3RhbTdVY0ZVTkpsZVdUV3M2?=
 =?utf-8?B?em1Za0Z5eENNUnpHaHVmWjFya2V6Y3NER1RYcWR2TU9SY3Q3VnBNZjBWWVZw?=
 =?utf-8?B?L2UwSHNJUzE5d1U3YlhUS2x2cmxIbU90dlRmWmRIenRhdTZ3NmIvS0dZaU9l?=
 =?utf-8?B?ZjhMbTVTZGZJZnZrVDdRYjczdnRnc1haR1NjbFhHdzJjSTlkNGdNZGtsRTlH?=
 =?utf-8?B?d0pnakpXU2RwZzYwK01xYWJKSVoxWkNkdUlvOHkvMnBpWGtGZktlcXdpQzBv?=
 =?utf-8?B?MGdLRkVqZkFvMGF2L1F4cGhpZTBTK2lva2RMOGNHTlVnbHBpbTljdFFyMHdG?=
 =?utf-8?B?TTRRMHBxZ0I1Y2U5U2xCdXAyVDR4Q0dmZ21TSVAwOGVmd2lGaVN4L3pvUDB3?=
 =?utf-8?B?aTZ6ekZxcUhqbnI2eWtoU2ZHM0hJVzdOYlV0ZDJJS1ZWWFBuZUZVMkxxU2hq?=
 =?utf-8?B?dFBaUEVLdU9tSk9BczZlNXBLeUlEMldoNHlUMVhKdk1QVml3K09TazVBNDht?=
 =?utf-8?B?T2MwcmRpU1dlMXlNSkdmUFpOU0g4aDJCM1IycmtSY3NEa0Z0M3FEcVdqYUgr?=
 =?utf-8?B?dXZ2c3B2NjFIa2k5VThXeHF6ekJjR3l1eGtZbTROTVI4d1dYSmc5RGpTc29K?=
 =?utf-8?B?OUlQeUlWWkhRV0w0am5EdmFiMVF5b1Fzdy9mZWhieFUyS2lLUkw1UkFvb09V?=
 =?utf-8?B?RWdkMmFrZ25QQmxPdFJyMFBaM0JJSGJ6Y3RxUGZTYXNuVXVmcmhPOG8xTXF2?=
 =?utf-8?B?NkFscmR0by9LYUdaa0lDRm9TZTB2KzdiNWRwSUpIQVl6NzU2NHFiT1dDd0tS?=
 =?utf-8?B?c0UrVnFRNis1bnRXeU9qRDJ0OXB6RUlkNjRIeWo4NzNZVkxrSGlmZkl2dHVv?=
 =?utf-8?B?Y3h6ZjFoZ2MzSWFTbmd4dExwV2xaVUVaY0crSGgwLzB4d3ZtcHMxeW1IaHBq?=
 =?utf-8?B?Q2djREZlV0YrTmhNTUdTellNd0FJYjZieWNpaTNpYkw2RnBKZENEOG95M1hU?=
 =?utf-8?B?VURrRVlZVE1PZ2ZobzkzdS9kZ293QTBheDJzanpWZG5oTmFWMmZUNkNlSmEz?=
 =?utf-8?B?ekFUbGdFUTJoeFVNKzZZdTNWc0pCNnBPWW51YmtOcSt1bHBxZ25pcit5OHEv?=
 =?utf-8?B?NE40M0hhYTk0eVphd2ZKMTE0NndvOGNZMFNLcVJzcjhqazZ5eVA1UkM1dm5C?=
 =?utf-8?B?QzdJOGxQbVU0Kzl6QmJ4MEFIMDUvSWlsT2JFRm9RUEJuZDJ6a1lIaDVRR2ht?=
 =?utf-8?B?UkpjT1RobmprTTk2RWhEVVJpdGxMNHJJRVFOcVR0Wm9mVU9IekZkZkh2cXpq?=
 =?utf-8?B?R1VNOWpRaEFwTE1yenp6R2MrQUlWVUxLYlc5VXliQzJPbnFSQ0c3UWg3RHJO?=
 =?utf-8?B?SXBZcDNlb0FkM3ZSd3c3QnhncHhwQnFxWlNmUy95UTYyZkFGZlNpeXg2REdO?=
 =?utf-8?B?bWxMQnJBZXJhR0RGd0JsYmQvaEZtaEFjYU9qWHJzMDE5VnBiUmVSMFBUUW5v?=
 =?utf-8?B?eWZYamVrOTdvckNGRmRZeG5sci9wZjdRbVFnbWRjTDdIVC9HYThVY01ZQTFv?=
 =?utf-8?B?T0FpQ1dMRVJHUGVPTFJkK1E3WisvZTJDZGV2d0tOR2JJOVNWOVc4OHBSMjU3?=
 =?utf-8?B?RFJZVEVsdjlYcjNjckJHY0FMbDd3SE5hZlFmZlZ6a1NwK0lsTXAwaXZHeldh?=
 =?utf-8?B?Zmw1N3RxQUlEaHFPT0dNR0Myd2RIbWlWR1JzTWZpMWFDZGhsUk9VQmlaQm1S?=
 =?utf-8?B?SkQxaUNrT0Z6YWY4NlF0RWI2R3NWSHkvdENtVnpvQUFEQlhZbk0yVk1VYXN0?=
 =?utf-8?B?T1dpYjZmWEUzRTYyTDZUalBpNFBla0s2Z3owbFAwYVR4VklPTGhXYmY3Wmli?=
 =?utf-8?B?ZzZsOHNKT3hKY0xUSDNMck1wVmI0S1FzRGZuRDV5a3ovVEZvN1l3SHc5V1o2?=
 =?utf-8?B?bmI4WVFNeGNkZnVaRUk1UWpBbTVFQjRJc3krQ0dFNFVyRUFCYzZTOHpjMU81?=
 =?utf-8?B?cUtsM0JBYXlXNHpnTWpud241NWVrb2V0SjJwQjhRRzZ2Nm9RS1g1YkpsVmY0?=
 =?utf-8?B?YU1Ma0tZdG14cjVRUVFDK3FseGJwVFFBSXA0ZzY3Nk1Bbk9YQ09BQlIvZS9j?=
 =?utf-8?B?eGM3UU4wT092VHU0REVvMGxOcW5TaHRwWDdZek5NUkk0QXIxcVdYZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: IG0ZBwMeji2vocGJzlWdT5LY9uVXx4XETPQ+sNnNmUWeAe3XlWYk2ekFqdezfkwmhGFbvkXbOzeZ9ZbrQDdy0oYTGVMgu9pnn4hozcQzZOuiLEoz+9CJA/ydF1mWTJl3ziCLLEguZNvhHPY2fPujxwmY15XX21uMNGBNG5ksCAWZumI3EGfbVvuOwQ2gY7S4qnv/qgDdsGUGcm56Ed7x1AArG8soFBY8gIjlOnf5drfMgU5I6kfQN9N5Iju/8feYgNxGrLnCwUV0l2vEbbGgkmLeAXCpsZWoA5aMaYRxCm+6ABAs1FcbHp9fQ9NGw/rQm2/2Ta2oermJ2sTVvw+OuQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a652d84a-d800-4f86-e00e-08df60b412c5
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 05:17:43.4951 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /8ooP4zhaP062O4WDxuHdV6on6hX6Z+X/vA4RoqdvIEr/TDymp6dTdRCsMea1bUpnYHDDi+M090tQ0r6fSItbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5140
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gU2VudDogV2VkbmVzZGF5LCBEZWNl
bWJlciAyMywgMjAyNiA5OjU4IEFNDQo+IFRvOiBNdXJ0aHksIEFydW4gUiA8YXJ1bi5yLm11cnRo
eUBpbnRlbC5jb20+OyBpbnRlbC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOw0KPiBpbnRlbC14
ZUBsaXN0cy5mcmVlZGVza3RvcC5vcmc7IGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmcN
Cj4gU3ViamVjdDogUmU6IFtQQVRDSCB2MiAxLzNdIGRybS9pOTE1L2RwOiBBcHBseSB0aGUgVkJU
IGRhdGEgcmF0ZSBvdmVycmlkZSB0bw0KPiBhbGwgRFAgcG9ydHMNCj4gDQo+IFRoYW5rIHlvdSBm
b3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3IGZvdW5kIDIgcG90ZW50aWFs
IGlzc3VlcyB0bw0KPiBjb25zaWRlcjoNCj4gLSBbTWVkaXVtXSBkcm0vaTkxNS9kcDogZmlsdGVy
aW5nIHNpbmtfcmF0ZXMgaW5zdGVhZCBvZiBzb3VyY2VfcmF0ZXMNCj4gICBieXBhc3NlcyBmYXN0
c2V0DQo+IC0gW01lZGl1bV0gZHJtL2k5MTUvZHA6IGludGVsX2RwX3NldF9kYXRhX292ZXJyaWRl
X3JhdGVzKCkgY2FuIGVtcHR5DQo+ICAgc2lua19yYXRlcw0KPiAtLQ0KPiANCj4gY29tbWl0IDQx
NzM4YjZhN2Y0MjYyMTY1MGQ4MTgwZDRkMTZlYjAzOWFkNjk5NzANCj4gQXV0aG9yOiBBcnVuIFIg
TXVydGh5IDxhcnVuLnIubXVydGh5QGludGVsLmNvbT4NCj4gDQo+IGRybS9pOTE1L2RwOiBBcHBs
eSB0aGUgVkJUIGRhdGEgcmF0ZSBvdmVycmlkZSB0byBhbGwgRFAgcG9ydHMNCj4gDQo+IFRoaXMg
Y29tbWl0IHJlbmFtZXMgdGhlIFZCVCBlRFAgcmF0ZSBvdmVycmlkZSBoZWxwZXJzIGZvciBnZW5l
cmFsIERQIHVzZSBhbmQNCj4gYXBwbGllcyB0aGUgcGVyLXBvcnQgVkJUIGRhdGEgcmF0ZSBvdmVy
cmlkZSBtYXNrIHRvIHNpbmsgcmF0ZXMgb24gbm9uLWVEUCBEUA0KPiBwb3J0cyBpbiBpbnRlbF9k
cF91cGRhdGVfc2lua19jYXBzKCkuDQo+IA0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rp
c3BsYXkvaW50ZWxfZHAuYw0KPiA+IGluZGV4IGJjN2Q4NmQ4M2NjOTEuLmQ3YTc0MzU4NjZhODIg
MTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcC5j
DQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcC5jDQo+ID4g
QEAgLTI5NCw2ICsyOTQsMjMgQEAgc3RhdGljIHZvaWQgaW50ZWxfZHBfc2V0X2RwY2Rfc2lua19y
YXRlcyhzdHJ1Y3QNCj4gaW50ZWxfZHAgKmludGVsX2RwKQ0KPiA+ICAJaW50ZWxfZHAtPm51bV9z
aW5rX3JhdGVzID0gaTsNCj4gPiAgfQ0KPiA+DQo+ID4gK3N0YXRpYyB2b2lkDQo+ID4gK2ludGVs
X2RwX3NldF9kYXRhX292ZXJyaWRlX3JhdGVzKHN0cnVjdCBpbnRlbF9kcCAqaW50ZWxfZHApIHsN
Cj4gPiArCXN0cnVjdCBpbnRlbF9lbmNvZGVyICplbmNvZGVyID0gJmRwX3RvX2RpZ19wb3J0KGlu
dGVsX2RwKS0+YmFzZTsNCj4gPiArCWludCAqc2lua19yYXRlcyA9IGludGVsX2RwLT5zaW5rX3Jh
dGVzOw0KPiA+ICsJaW50IGksIGNvdW50ID0gMDsNCj4gPiArDQo+ID4gKwlmb3IgKGkgPSAwOyBp
IDwgaW50ZWxfZHAtPm51bV9zaW5rX3JhdGVzOyBpKyspIHsNCj4gPiArCQlpZiAoaW50ZWxfYmlv
c19lbmNvZGVyX3JlamVjdF9kcF9yYXRlKGVuY29kZXItPmRldmRhdGEsDQo+ID4gKwkJCQkJCSAg
ICAgIGludGVsX2RwLT5zaW5rX3JhdGVzW2ldKSkNCj4gPiArCQkJY29udGludWU7DQo+ID4gKw0K
PiA+ICsJCXNpbmtfcmF0ZXNbY291bnQrK10gPSBpbnRlbF9kcC0+c2lua19yYXRlc1tpXTsNCj4g
PiArCX0NCj4gPiArCWludGVsX2RwLT5udW1fc2lua19yYXRlcyA9IGNvdW50Ow0KPiA+ICt9DQo+
ID4gKw0KPiA+ICBzdGF0aWMgdm9pZCBpbnRlbF9kcF9zZXRfc2lua19yYXRlcyhzdHJ1Y3QgaW50
ZWxfZHAgKmludGVsX2RwKSAgew0KPiA+ICAJc3RydWN0IGludGVsX2Rpc3BsYXkgKmRpc3BsYXkg
PSB0b19pbnRlbF9kaXNwbGF5KGludGVsX2RwKTsNCj4gDQo+IFtTZXZlcml0eTogTWVkaXVtXQ0K
PiBDYW4gaW50ZWxfZHBfc2V0X2RhdGFfb3ZlcnJpZGVfcmF0ZXMoKSBsZWF2ZSBpbnRlbF9kcC0+
bnVtX3NpbmtfcmF0ZXMgYXQNCj4gemVybz8NCj4gDQo+IGludGVsX2Jpb3NfZW5jb2Rlcl9yZWpl
Y3RfZHBfcmF0ZSgpIG9ubHkgaWdub3JlcyB0aGUgb3ZlcnJpZGUgbWFzayB3aGVuIGFsbA0KPiAx
MiBiaXRzIG9mIEJEQl8yNjNfVkJUX0VEUF9SQVRFU19NQVNLIGFyZSBzZXQsIGluY2x1ZGluZyBl
RFAtb25seQ0KPiBpbnRlcm1lZGlhdGUgcmF0ZXMuICBJZiBhbiBleHRlcm5hbCBEUCBwb3J0IHdp
dGggYSBwYXJ0aWFsIFZCVCBtYXNrIGlzIGNvbm5lY3RlZA0KPiB0byBhIHNpbmsgd2hvc2Ugc3Vw
cG9ydGVkIHJhdGVzIGFyZSBhbGwgbWFza2VkLCBjb3VudCBiZWNvbWVzIDAuDQo+IA0KPiBpbnRl
bF9kcF91cGRhdGVfc2lua19jYXBzKCkgdGhlbiBjYWxscyBpbnRlbF9kcF9zZXRfY29tbW9uX2xp
bmtfcGFyYW1zKCkgLT4NCj4gaW50ZWxfZHBfZ2V0X2NvbW1vbl9yYXRlcygpLCBoaXR0aW5nIGJv
dGggZHJtX1dBUk5fT04oKSBjaGVja3MgYW5kIGZhbGxpbmcNCj4gYmFjayB0byAxNjIwMDAga0h6
IGV2ZW4gd2hlbiBWQlQgbWFza2VkIGl0Lg0KPiANCldpbGwgZGlzY2FyZCBpZiBWQlQgZGlzYWJs
ZWQgYWxsIHRoZSBsaW5rIHJhdGVzIHdpdGggYSBkYmcgL3dhcm4gbWVzc2FnZS4NCg0KPiBbIC4u
LiBdDQo+IA0KPiA+IEBAIC01MTUzLDYgKzUxNTMsNyBAQCB2b2lkIGludGVsX2RwX3VwZGF0ZV9z
aW5rX2NhcHMoc3RydWN0IGludGVsX2RwDQo+ICppbnRlbF9kcCkNCj4gPiAgCXN0cnVjdCBpbnRl
bF9kaXNwbGF5ICpkaXNwbGF5ID0gdG9faW50ZWxfZGlzcGxheShpbnRlbF9kcCk7DQo+ID4NCj4g
PiAgCWludGVsX2RwX3NldF9zaW5rX3JhdGVzKGludGVsX2RwKTsNCj4gPiArCWludGVsX2RwX3Nl
dF9kYXRhX292ZXJyaWRlX3JhdGVzKGludGVsX2RwKTsNCj4gPiAgCWludGVsX2RwX3NldF9tYXhf
c2lua19sYW5lX2NvdW50KGludGVsX2RwKTsNCj4gPiAgCS8qDQo+ID4gIAkgKiBIYW5kbGUgdW5l
eHBlY3RlZCBzaW5rIGNhcCBjaGFuZ2VzLCBvciBhIHJhY2UgYmV0d2VlbiBzZXR0aW5nDQo+IA0K
PiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gU2hvdWxkIHRoZSBWQlQgZGF0YSByYXRlIG92ZXJyaWRl
IGZpbHRlciBpbnRlbF9kcC0+c291cmNlX3JhdGVzIGluDQo+IGludGVsX2RwX3NldF9zb3VyY2Vf
cmF0ZXMoKSBpbnN0ZWFkIG9mIGludGVsX2RwLT5zaW5rX3JhdGVzIGhlcmU/DQo+IA0KQWNjZXB0
ZWQhDQoNClRoYW5rcyBhbmQgUmVnYXJkcywNCkFydW4gUiBNdXJ0aHkNCi0tLS0tLS0tLS0tLS0t
LS0tLS0tDQo+IFRoZSBvdmVycmlkZSBkZXNjcmliZXMgYSBwZXItcG9ydCBib2FyZCBvciByZXRp
bWVyIGxpbWl0LiAgTGVhdmluZyBtYXNrZWQgcmF0ZXMNCj4gaW4gc291cmNlX3JhdGVzIGxldHMg
YSBCSU9TLWNvbmZpZ3VyZWQgbWFza2VkIHJhdGUgcGFzcw0KPiBpbnRlbF9kcF9pbml0aWFsX2Zh
c3RzZXRfY2hlY2soKSwgd2hpY2ggY2hlY2tzIGNydGNfc3RhdGUtPnBvcnRfY2xvY2sgb25seQ0K
PiBhZ2FpbnN0IHNvdXJjZV9yYXRlcywga2VlcGluZyB0aGUgZGlzYWxsb3dlZCByYXRlIGFjdGl2
ZSBhY3Jvc3MgZmFzdGJvb3QuDQo+IA0KPiBGb3IgdGhlIHNhbWUgcmVhc29uLCBkZWJ1Z2ZzIGk5
MTVfZHBfZm9yY2VfbGlua19yYXRlIGFkdmVydGlzZXMgYW5kIGFjY2VwdHMNCj4gbWFza2VkIHJh
dGVzLCBhbmQgaW50ZWxfZHBfaW5pdF9jb25uZWN0b3IoKSBjb21wdXRlcyBpbml0aWFsIGNvbW1v
biBsaW5rDQo+IHBhcmFtcyB3aXRob3V0IHRoZSBvdmVycmlkZS4gIEZpbHRlcmluZyBpbiBpbnRl
bF9kcF9zZXRfc291cmNlX3JhdGVzKCkgYWxvbmdzaWRlDQo+IHZidF9tYXhfbGlua19yYXRlKCkg
d291bGQgaGFuZGxlIGFsbCBvZiB0aGVzZSBjb25zaXN0ZW50bHkuDQo+IA0KPiAtLQ0KPiBTYXNo
aWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMjMt
dWhicjEzLXYyLTAtDQo+IGI3NWI1YzAyZTBiZkBpbnRlbC5jb20/cGFydD0xDQo=
