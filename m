Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF755606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 06:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XPv9lrxw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24B6710E4E6;
	Wed, 23 Dec 2026 06:39:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC18510E496;
 Wed, 23 Dec 2026 06:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798007942; x=1829543942;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=efgmLJNSpTfPRtJW/xTCKqfMYWpFOYU5HmVmqODt0Qk=;
 b=XPv9lrxwUQ+gqRSgPcDaMWTo5nopWqIWy9/dI6PP/W+ll0QgPUE6bJus
 84fQHavSXD+er/84vr2BDak1FVcj3EP4ZErK8nY+3J+BUO52zXMAq72At
 QhqhzbCeXEjPA7F2i1WbbuVeF687ijdQpX5yky/t0+iaHimR6lkfYORjK
 r/cK4CqHgDl3FmS1yVtGwZTkNNpUbnazfPYUtrHKUZVdYBsV5qkucweDp
 jifZtRbWv2vrwhJeLPUljfAu1IGok5nUbgfcu5yFFEwOeKE8PQX7AZCF5
 3eUuCAZo2GdAQwF1n40T+u6nGZQGJ4ETplt4YW5mZDNP9GuAiSyPpAaD9 g==;
X-CSE-ConnectionGUID: khEYdyO0SBCnDYO8xmJPwA==
X-CSE-MsgGUID: eQs5YYCzSSWZodDROjTBlA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7023179"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7023179"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 22:39:02 -0800
X-CSE-ConnectionGUID: 3RyGUWZ/TSipjpNIF583Zg==
X-CSE-MsgGUID: LjZurCFrRim9IgHiK903gA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="10798167"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 22:38:56 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 22:38:55 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 22:38:55 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.61) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 22:38:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tcKlgkniYtu4dN5g6sX9iYyYBOWRHLnfyvhWP/zSweCGavdNYCwEDUpd2wnzMn1++0yuRtM+zchAD+2p7S6dTrwyIptAIdQKpj7TrkwbKeFMZrTbLF42JRqCZsrpGJP6+N48uVn9SCBqsbuu1MeeNx53XMlQLlFkq6f/SxoFkHmoQZLeBK5K5PIuD93q7sshMw37gEsoayY4Hxg7LCe3Icb9PRY+sstQ5hZJdYqIob4Sa4r/3867YhsHc9WUvXJz6QlDddZ9nSy9AoMuT/DpO21EMaBf1Oyiq5yTEGR3sqpCsL1IS7e0D3z5RPhxsMUqmxmJZcFtudUIY6P96jFzyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=efgmLJNSpTfPRtJW/xTCKqfMYWpFOYU5HmVmqODt0Qk=;
 b=XDWLnexORe2B8scXuTX/lYzyS7qQxW6N/i6tvgmZHrwmYXSpOPAURQBvZV/y9XNUntH87vCh+kRmnBrwsGP12+pQ5B8TqbUTr7TA8cYZZmVfU0xDWmxumvc76anhVPEF5RYOvfCv6WUttkz5MWGTDBX8dTsLQmLLuE4eE8dFa0beWtYMT3ZSnvt6Tl7LvkpKqZQmZF8h+hUQvoeVdxuCONyWWo+XLE2LbdwrYusZzjCx/lrExct6e4Abq7Em2Cb9WDl25DX5NRLFRX0DdsPErr6Iv2i2gJbHnZclgxmVyE+D9Gdwzo9TQPh/Z01zFACnVj1FjIQgRIoPRdoIDUrheQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by PH0PR11MB5141.namprd11.prod.outlook.com (2603:10b6:510:3c::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 06:38:46 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 06:38:46 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v2 2/3] drm/i915/dp: Filter UHBR13.5 on Type-C ports
Thread-Topic: [PATCH v2 2/3] drm/i915/dp: Filter UHBR13.5 on Type-C ports
Thread-Index: AQHdkpSFx8rxA2sBDkGNTu2OVIIT5rdqCGKAgAAVqIA=
Date: Wed, 23 Dec 2026 06:38:46 +0000
Message-ID: <SJ0PR11MB5039BB8BBEE187981984A9B9BA27A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261223-uhbr13-v2-0-b75b5c02e0bf@intel.com>
 <20261223-uhbr13-v2-2-b75b5c02e0bf@intel.com>
 <sashiko-outbox-285500@kernel.org>
In-Reply-To: <sashiko-outbox-285500@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|PH0PR11MB5141:EE_
x-ms-office365-filtering-correlation-id: 956d11b5-7eb9-4db4-1f15-08df60bf652b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|38070700021|10067099003|261009223027099003|261022105027099003|261026121527099003|261022075727099003|261021121427099003|261102123227099003|261028144727099003|261026140227099003|6133799003|5023799004|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: fvRHcJPVKnYHtLNaqZyrpeMIo/ghxbWVYLQT8bp1VQlYpZXYH6Q6FGjK0gdFULGiU+Wr2U+lL1OwxcHjrWnYosnGq9kQ4XYo7Aigek6MlX4xPAG8jKr1AooyMXc+7fAPomKw1EI4BNvD/Z4hMH2oQGjPDE5fpBXa8kPJcX2dFSzVqwSFFiD/XX60rAm30d4roCMo52Y9nhx0bFLKB0TSp7n5z9aSjB0MT69yKxRCIHOcsYHw2KSCQuvKQrWhNxRODjF6HjWgUJLtWvbsuOh3f9kWrLNw8NtdHyQ7j9Y77+z94EO7evHwUrsrf72RFyJG5xgc6NAjrnYs+C6+VGJsvCoGSl0MXKN3OPU6xX3bHb8Pr5Po6nsN+GUnVHcE8yukiUA7laMbQPeebk/cOVSQwDVqqQqP9jo/wVFwPk5q923ZjGcTX9W2f9L8rQf/kqP+uSAE4rFEaGyQrSM8Np7aaBOECZi6Lpzo+kz4c5i1QF3Pozhl05G4hDlebE0RjAgMHiiiPpEOTo23a+LsORHw/D0E3ZYgPp4MbhvzGAdPj85vFkXZqL4KZg8gNRC2H+yPVbbiKtoslSrKnSMKMy9LdwJbnw9svd3R1dH2GGwQ4OXE8ahPlLvjS74t2/Ps9IqzFYcDP5iEtEtx7vyAU44Pay5Bh6LTbT9l3pk7iU2hWZc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261009223027099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026140227099003)(6133799003)(5023799004)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Z01xMGxZZGkxMlpqdHR0NHlQNDJlU2J5QURwSG9jNGV1SXdRS0ZBQys3aFRw?=
 =?utf-8?B?bE9uWDVFZXNhOFFXM2s1azdPd2VENGxTMGJCcVRiZGROcnZ2aW52ZllTZko5?=
 =?utf-8?B?aWNBVU5xMGdrYy8vY1d3bnVPd0JoNGxlWDZjYThGbWR0NW1qRno1UHp4V0JS?=
 =?utf-8?B?dFhkZUxUSWNaTE51Z1lnL0twRXlURTFmejN3V2huaHFkemcvc2tOOTladmN5?=
 =?utf-8?B?bGN5cjc1V0lqM1ZlM1hRYVFsdU15L0RraHBYaWp6MlpTQXlPbVZ6cVY2QTkz?=
 =?utf-8?B?L0F1WkltSnhCUWhkYUxJZzBIZDF4R1Jhd3gzWnpGQXBnVERLcUtscCtkNDJM?=
 =?utf-8?B?Wmxtak5YKzEvNU5VaVdCWGtacnZ1M2tMK0ZtTm5MRlhuaElpNXhqUnpXM0pi?=
 =?utf-8?B?ZEk1T0p2SmJSRlNVb2VsOHU3UEtudFZNVHNDTGs5QVZJZ0Y1elovWjNsZDZo?=
 =?utf-8?B?eWZwSlZCMFUwV3hOL0RqZmVPbURXbnZLdHZLcUlzbHY0ZTUzTDhpaWUrZWh3?=
 =?utf-8?B?M3BBcHZrVVY4dHFCdHZXV3NlUXBRNGVQeks1c3BOdFlBaDZXMmFZbW9tZUk1?=
 =?utf-8?B?MjNHUDJFajNNR1o3SXdpK1JOa2Q4MnBvSGdxbnZhTnJnOVZjQ1haQlphTURG?=
 =?utf-8?B?amVkK3dYZEY4eExoeXNWdU0yTFMwN3VCcnBKVlMxRG5BRHU5WjM5TjNxdE1X?=
 =?utf-8?B?RmxiODNXc2lpU2lobkx3UHVoQVA0czBJV1l4d1RxL2NGajI2QWh1MWJyQnhk?=
 =?utf-8?B?OE5wL2ZKNnFab1FSakc1MWNyS1hSeVUwSUVBOHZNWW5IUXdXMFNGZE0zNk5D?=
 =?utf-8?B?c3U0Q0F6eW1mZERQZmFyajAySmhJUDZPZ2xCYnJSeDV4ejhTOTY0eXdsMFM5?=
 =?utf-8?B?eDQyUDJHUXkycTBCQlFmTjF1R3ROVUdiS2ZVNlF5MEZjVnd2UXpONHNEeTVM?=
 =?utf-8?B?SnVsZHFNaXpOalhEeVU1NE91b0NJVlZGakg3OUtWbWNoSkQzdnc3ejNCbXJW?=
 =?utf-8?B?Q0s1REFvSSthbVVTbnUrbXJlN0RKT1h6MmtaREdobjZkUkx4eUNDT2p0SGtD?=
 =?utf-8?B?d1QxK1JBQUpSSjN1WmFjdE5hQVBXa0ZZb2RnT1lIZThDSUx3VW44ZHJLZ213?=
 =?utf-8?B?Qng3ZW4xbm1TVVhZVTZLM0hyVHNvZ09pU1pzWFRCbGNUWldwTzhhcitHU1ZJ?=
 =?utf-8?B?RGFQWWJSZVVmTGF5WDJTS1B1RitMMEFVK3FqZ1BORm5XRTg0R1l2eisxV05i?=
 =?utf-8?B?eW15WTVHdHF5clpEVDFDc1ZiY0k4eTEzRGN5ZkVQNkZGSEtGTFZCUlNFUmxP?=
 =?utf-8?B?RGlQend1NVJxdEtlVkRTTDRndGQ2Z0toS3dEWlczMitzNWlzWVJBQUZXd0VJ?=
 =?utf-8?B?Q2x1UEtDQ1V3K2E4L3FadFJwTXdFZmZGOW51eWxUdDdYanNkNTFyd2NBUGpP?=
 =?utf-8?B?TkpPQVJ4b3ptK0FHYW9TaUpHR1daUmFTLzJpenMvbEhlSG1UVkFUQWw5cjda?=
 =?utf-8?B?RllITm1PMHdjUUZ2V0R5WXB4U0NpUEllZzlUM1lSRjZWa3N3U01PNTd0Nm45?=
 =?utf-8?B?eld5Z3hKcUVURmxkeVJZV2djbFJocm9XSDJ0dWVRVk9ZMkZOK1hFRFJuK1hn?=
 =?utf-8?B?MWZPQkQ4Q1JvYU12SGNYM3NxZ2dvMkxMcXJRWEU3b1BzMXlDc21mcXEwUXZk?=
 =?utf-8?B?d1c2WXJIRmJmSGRGRGVhQnFYT2F1V2c4a1MrcnI0L2pCaE5UQ1kwZEFwV3NI?=
 =?utf-8?B?a0FhMEtsRkE4VzZaaUkzY201QlNGU3I5dTl1aFJpVG1vdmhYZjkzaHBEaWpC?=
 =?utf-8?B?V2pOSlNGcEkxNDM0cCtYODJZWkNtd1VSNVA0ZEs0M1dZWFZoQ3d3QmtlSHlB?=
 =?utf-8?B?M1Bmc3ZZb3pXa3JXeU5Cd3JWSWlHUUs3emRjTnRwNW5DMUxvV010Vm9rNzAr?=
 =?utf-8?B?bjlyNUljZ05YZHJqanUyWDgyd3I0bkVhcytqSkJ6K2FRWjFnck1JOFAxRzdk?=
 =?utf-8?B?aGV1NGhpZW9ZUE1STzBtd2gzbWcwT0lmRCsyMjFqN0VBU0xKU1JuUy9kZ2pI?=
 =?utf-8?B?aXdWemh6Njl1MGRWWDBYOWZVUUx1cUNjdkhCTFRxRFF2WUhVb2pENXRKa1lR?=
 =?utf-8?B?UHZ5Ry9EdG93Ri9yenRkTzhINFl4bFlZNldpZVVnTEhoaTU2ZUluOTczTUt0?=
 =?utf-8?B?VWI3aWpHVHBVejZwNXJ4Z01NZGtBQmNrQ2puaTJxcVpFM0lpWnVOdGM0OTJq?=
 =?utf-8?B?TGdvYUJYTXFycjFzblhLVEZXUUZoZHNkMmpEWDUyQ0xBRUlkSGJ1ZGV4aVJ6?=
 =?utf-8?B?YllmK2VuaWpNZ2ZlRGJNTXdKYnUrRDlMc3p0UTdUSUdXWG9lY0k4QT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: FpXzDJAOQF+DsJShRxSe8K0JYsMxTBmIPMSeTCuHBLuGhK1XAMNLb2wku+XJENdKsiN7X0WQTtbtenPR8ioWltNnqhTyFVfileUSOaHEHYNuba7RTr2FIbPpK+fcpdpE0fkqRXb2cBvt3hzf98QpJZP52Vrd2RZCFOjrwnejh5D1BCBMWlKQx/eIVdV3wODEbyy/0JSIcaMHSyfkck6ZWZn+VfxRvu+cova+lidIpFXvJpVTMwBGYHbkKnnOPuasCwtHkw0UzEc+jvIi9AEvaSpxRAd8e5a1QLMl9o+8W07e7Tln+VZznDxyOjDVHQzc/C5mypBnTm4fJ3cRiBl/8A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 956d11b5-7eb9-4db4-1f15-08df60bf652b
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 06:38:46.1748 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: AVid0+h3hNuU/dXSfKDzH0Pvi0Cnirpgzo1X74OnMz2Hy/bvM0KBLsZkKyfw3oP5PpQfCDsqnf132zEJQatqmg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5141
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

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IHNhc2hpa28tYm90QGtlcm5l
bC5vcmcgPHNhc2hpa28tYm90QGtlcm5lbC5vcmc+DQo+IFNlbnQ6IFdlZG5lc2RheSwgRGVjZW1i
ZXIgMjMsIDIwMjYgMTA6MDQgQU0NCj4gVG86IE11cnRoeSwgQXJ1biBSIDxhcnVuLnIubXVydGh5
QGludGVsLmNvbT47IGludGVsLWdmeEBsaXN0cy5mcmVlZGVza3RvcC5vcmc7DQo+IGludGVsLXhl
QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsgZHJpLWRldmVsQGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0K
PiBTdWJqZWN0OiBSZTogW1BBVENIIHYyIDIvM10gZHJtL2k5MTUvZHA6IEZpbHRlciBVSEJSMTMu
NSBvbiBUeXBlLUMgcG9ydHMNCj4gDQo+IFRoYW5rIHlvdSBmb3IgeW91ciBjb250cmlidXRpb24h
IFNhc2hpa28gQUkgcmV2aWV3IGZvdW5kIDMgcG90ZW50aWFsIGlzc3VlcyB0bw0KPiBjb25zaWRl
cjoNCj4gLSBbTWVkaXVtXSBkcm0vaTkxNS9kcDogc3RhbGUgVUhCUjEzLjUgcmF0ZSByZWFjaGVz
IFRCVCBjbG9jayBzZWxlY3Qgb24NCj4gICBsaW5rIHJlc2V0DQo+IC0gW01lZGl1bV0gZHJtL2k5
MTUvZHA6IHVubG9ja2VkIHRjLT5tb2RlIGFuZCBjYWJsZV91aGJyMTNfNSByZWFkcyBpbg0KPiAg
IHJhdGUgZmlsdGVyDQo+IC0gW01lZGl1bV0gZHJtL2k5MTUvdGM6IHN0YWxlIGNhYmxlX3VoYnIx
M181IGNhY2hlZCBhY3Jvc3MgRFAtYWx0IHN3YXBzDQo+IC0tDQo+IA0KPiBjb21taXQgOWViODdj
MjljZTA5MjJhNDc5ZjY3MDRlMzU2NDE4NTM1ZDk0NWRlOQ0KPiBBdXRob3I6IEFydW4gUiBNdXJ0
aHkgPGFydW4uci5tdXJ0aHlAaW50ZWwuY29tPg0KPiANCj4gZHJtL2k5MTUvZHA6IEZpbHRlciBV
SEJSMTMuNSBvbiBUeXBlLUMgcG9ydHMNCj4gDQo+IFRoaXMgcGF0Y2ggcmVhZHMgdGhlIFRDU1Nf
RERJX1NUQVRVUyBjYWJsZSBVSEJSMTMuNSBiaXQgd2hlbiBjb25uZWN0aW5nIGENCj4gVHlwZS1D
IHBvcnQgaW4gRFAtYWx0IG1vZGUgYW5kIGZpbHRlcnMgMTM1MDAwMCBvdXQgb2YgdGhlIGNvbW1v
biBEUCBsaW5rDQo+IHJhdGVzIHdoZW4gdGhlIHBvcnQgaXMgaW4gVEJULWFsdCBtb2RlIG9yIHRo
ZSBEUC1hbHQgY2FibGUgZG9lcyBub3QgcmVwb3J0DQo+IFVIQlIxMy41IHN1cHBvcnQuDQo+IA0K
PiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMN
Cj4gPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiA+IGluZGV4
IGQ3YTc0MzU4NjZhODIuLmUxNDRiNTY3ZTZhZjAgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9n
cHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcC5jDQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJt
L2k5MTUvZGlzcGxheS9pbnRlbF9kcC5jDQo+ID4gQEAgLTY1MSw3ICs2NTEsMjcgQEAgaW50ZWxf
ZHBfc2V0X3NvdXJjZV9yYXRlcyhzdHJ1Y3QgaW50ZWxfZHAgKmludGVsX2RwKQ0KPiA+ICAJaW50
ZWxfZHAtPm51bV9zb3VyY2VfcmF0ZXMgPSBzaXplOw0KPiA+ICB9DQo+ID4NCj4gPiAtc3RhdGlj
IGludCBpbnRlcnNlY3RfcmF0ZXMoY29uc3QgaW50ICpzb3VyY2VfcmF0ZXMsIGludCBzb3VyY2Vf
bGVuLA0KPiA+ICtzdGF0aWMgYm9vbCBpbnRlbF9kcF9zb3VyY2VfcmF0ZV9hbGxvd2VkKHN0cnVj
dCBpbnRlbF9kcCAqaW50ZWxfZHAsDQo+ID4gK2ludCByYXRlKSB7DQo+ID4gKwlzdHJ1Y3QgaW50
ZWxfZGlnaXRhbF9wb3J0ICpkaWdfcG9ydCA9IGRwX3RvX2RpZ19wb3J0KGludGVsX2RwKTsNCj4g
PiArDQo+ID4gKwlpZiAocmF0ZSAhPSAxMzUwMDAwKQ0KPiA+ICsJCXJldHVybiB0cnVlOw0KPiA+
ICsNCj4gPiArCS8qIFRoZXJlIGlzIG5vIFRCVCBQTEwgY2xvY2sgZm9yIFVIQlIxMy41LCBvbmx5
IGZvciBVSEJSMTAgYW5kDQo+IFVIQlIyMCAqLw0KPiA+ICsJaWYgKGludGVsX3RjX3BvcnRfaW5f
dGJ0X2FsdF9tb2RlKGRpZ19wb3J0KSkNCj4gPiArCQlyZXR1cm4gZmFsc2U7DQo+IA0KPiBbU2V2
ZXJpdHk6IE1lZGl1bV0NCj4gQXMgcmVwb3J0ZWQgYnkgS2FuZHBhbCwgU3VyYWogb24gdjEgWzFd
LCBjYW4gYSBzdGFsZSAxMzUwMDAwIHJhdGUgc3RpbGwgcmVhY2ggVEJUDQo+IGNsb2NrIHNlbGVj
dGlvbiBhY3Jvc3MgYSBEUC1hbHQgdG8gVEJULWFsdCB0cmFuc2l0aW9uPw0KPiANCldpbGwgY2xl
YXIgdGhlIGNhY2hlZCByYXRlcyB3aGVuIG1vdmluZyBmcm9tIGRwLWFsdCB0byB0YnQtYWx0IG1v
ZGUuDQpXaWxsIGFkZCB0aGlzIGluIGEgbmV3IHBhdGNoLg0KDQo+IFdoZW4gYSBDUlRDIGlzIGFj
dGl2ZSBhdCAxMzUwMDAwIGluIERQLWFsdCBtb2RlIGFuZCB0aGUgY2FibGUgaXMgdW5wbHVnZ2Vk
LA0KPiBpbnRlbF9kcF9kZXRlY3QoKSBsZWF2ZXMgMTM1MDAwMCBjYWNoZWQgaW4gaW50ZWxfZHAt
PmxpbmsuY2FwcyB3aGlsZQ0KPiBpbnRlbF90Y19wb3J0X2xpbmtfcmVzZXQoKSBxdWV1ZXMgbGlu
a19yZXNldF93b3JrLiAgRHVyaW5nIHJlc2V0X2xpbmtfY29tbWl0KCksDQo+IGF0b21pYyBjaGVj
ayBzdGlsbCBzZWVzIFRDX1BPUlRfRFBfQUxUIGFuZCBrZWVwcyAxMzUwMDAwLg0KPiANCj4gRHVy
aW5nIGNvbW1pdCB0YWlsLCBpbnRlbF9kZGlfcG9zdF9wbGxfZGlzYWJsZSgpIGRyb3BzIHRoZSBE
UC1hbHQgbGluayBhbmQNCj4gaW50ZWxfZGRpX3ByZV9wbGxfZW5hYmxlKCkgcmVjb25uZWN0cyBp
biBUQ19QT1JUX1RCVF9BTFQuICBUaGVuDQo+IGludGVsX210bF9wbGxfZW5hYmxlX2Nsb2NrKCkg
LT4gaW50ZWxfbXRsX3RidF9jbG9ja19zZWxlY3QoKSBnZXRzIDEzNTAwMDAsDQo+IGhpdHRpbmcg
TUlTU0lOR19DQVNFKGNsb2NrKSBhbmQgc2VsZWN0aW5nDQo+IFhFTFBEUF9ERElfQ0xPQ0tfU0VM
RUNUX1RCVF8xNjIuDQo+IA0KPiA+ICsNCj4gPiArCS8qIFRoZSBjYWJsZSBoYXMgdG8gcmVwb3J0
IFVIQlIxMy41IHN1cHBvcnQgZm9yIERQLWFsdCBtb2RlICovDQo+ID4gKwlpZiAoaW50ZWxfdGNf
cG9ydF9pbl9kcF9hbHRfbW9kZShkaWdfcG9ydCkgJiYNCj4gPiArCSAgICAhaW50ZWxfdGNfcG9y
dF9jYWJsZV9zdXBwb3J0c191aGJyMTNfNShkaWdfcG9ydCkpDQo+ID4gKwkJcmV0dXJuIGZhbHNl
Ow0KPiA+ICsNCj4gPiArCXJldHVybiB0cnVlOw0KPiA+ICt9DQo+IA0KPiBbU2V2ZXJpdHk6IE1l
ZGl1bV0NCj4gRG9lcyBpbnRlbF9kcF9zb3VyY2VfcmF0ZV9hbGxvd2VkKCkgcmFjZSB3aXRoIFR5
cGUtQyBtb2RlIHVwZGF0ZXMgYnkNCj4gcmVhZGluZyB0Yy0+bW9kZSBhbmQgdGMtPmNhYmxlX3Vo
YnIxM181IHdpdGhvdXQgaG9sZGluZyB0Yy0+bG9jaz8NCj4gDQpXaWxsIGhhdmUgdGhpcyBwYXJ0
IGluIHRjLT5sb2NrIG11dGV4Lg0KDQo+IGludGVsX2RwX2RldGVjdCgpIHJlbGVhc2VzIHRjLT5s
b2NrIChhbmQgcXVldWVzIGRpc2Nvbm5lY3RfcGh5X3dvcmsgd2hlbg0KPiB0Yy0+bGlua19yZWZj
b3VudCBpcyB6ZXJvKSBiZWZvcmUgaW50ZWxfZHBfZGV0ZWN0X2RwY2QoKSByZWFjaGVzDQo+IGlu
dGVsX2RwX3NvdXJjZV9yYXRlX2FsbG93ZWQoKS4gIElmIGRpc2Nvbm5lY3RfcGh5X3dvcmsgcnVu
cyBpbiBiZXR3ZWVuLCBib3RoDQo+IG1vZGUgY2hlY2tzIHJldHVybiBmYWxzZSBhbmQgMTM1MDAw
MCBpcyBhbGxvd2VkOg0KPiANCj4gQ1BVMCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGt3
b3JrZXINCj4gaW50ZWxfZHBfZGV0ZWN0KCkNCj4gICBpbnRlbF9kaWdpdGFsX3BvcnRfY29ubmVj
dGVkKCkNCj4gICAgIC8qIHVubG9ja3MgdGMtPmxvY2ssIHF1ZXVlcw0KPiAgICAgICAgZGlzY29u
bmVjdF9waHlfd29yayAqLw0KPiAgIGludGVsX2RwX2RldGVjdF9kcGNkKCkNCj4gICAgIC4uLg0K
PiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgaW50ZWxfdGNfcG9ydF9kaXNjb25u
ZWN0X3BoeV93b3JrKCkNCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgbXV0
ZXhfbG9jaygmdGMtPmxvY2spDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IHRjLT5tb2RlID0gVENfUE9SVF9ESVNDT05ORUNURUQNCj4gICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgbXV0ZXhfdW5sb2NrKCZ0Yy0+bG9jaykNCj4gICAgIGludGVsX2RwX3Nv
dXJjZV9yYXRlX2FsbG93ZWQoKQ0KPiAgICAgICBpbl90YnRfYWx0X21vZGUoKSAtPiBmYWxzZQ0K
PiAgICAgICBpbl9kcF9hbHRfbW9kZSgpICAtPiBmYWxzZQ0KPiAgICAgICByZXR1cm4gdHJ1ZTsg
IDwtLSBkYXRhIHJhY2UsIGZhaWxzIG9wZW4NCj4gDQo+IHRjLT5tb2RlIGlzIGFsc28gcmVhZCB0
d2ljZSBhY3Jvc3MgdGhlIFRCVC1hbHQgYW5kIERQLWFsdCBjaGVja3MsIHNvIGENCj4gbW9kZSBj
aGFuZ2UgYmV0d2VlbiB0aGVtIGxldHMgYm90aCByZXR1cm4gZmFsc2UuICBJbiBhZGRpdGlvbiwN
Cj4gdGNfcGh5X2Nvbm5lY3QoKSBzZXRzIHRjLT5tb2RlIGJlZm9yZSByZWFkX3Bpbl9jb25maWd1
cmF0aW9uKCkgcmVmcmVzaGVzDQo+IHRjLT5jYWJsZV91aGJyMTNfNSwgd2hpbGUgdGNfcGh5X2Rp
c2Nvbm5lY3QoKSBuZXZlciBjbGVhcnMgaXQuDQo+IA0KPiBBZG1pdHRpbmcgMTM1MDAwMCB3cm9u
Z2x5IGNhbiBmYWlsIGxpbmsgdHJhaW5pbmcgb24gYSBub24tVUhCUjEzLjUgRFAtYWx0DQo+IGNh
YmxlIG9yIGhpdCBNSVNTSU5HX0NBU0UoY2xvY2spIGluIGludGVsX210bF90YnRfY2xvY2tfc2Vs
ZWN0KCkgb24gYSBUQlQgbGluay4NCj4gQ2hlY2tpbmcgbW9kZSBhbmQgY2FibGVfdWhicjEzXzUg
dG9nZXRoZXIgdW5kZXIgdGMtPmxvY2sgYW5kIGZhaWxpbmcgY2xvc2VkDQo+IHdoZW4gZGlzY29u
bmVjdGVkIHdvdWxkIGF2b2lkIHRoZXNlIHJhY2VzLg0KPiANCj4gWyAuLi4gXQ0KPiANCj4gPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF90Yy5jDQo+ID4g
Yi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3RjLmMNCj4gPiBpbmRleCBmODc4
NDk0YmNiMzg4Li45MjE4MDZlYmRlMjA3IDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2Ry
bS9pOTE1L2Rpc3BsYXkvaW50ZWxfdGMuYw0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1
L2Rpc3BsYXkvaW50ZWxfdGMuYw0KPiANCj4gWyAuLi4gXQ0KPiANCj4gPiAgc3RhdGljIHZvaWQg
cmVhZF9waW5fY29uZmlndXJhdGlvbihzdHJ1Y3QgaW50ZWxfdGNfcG9ydCAqdGMpICB7DQo+ID4g
IAl0Yy0+cGluX2Fzc2lnbm1lbnQgPSBnZXRfcGluX2Fzc2lnbm1lbnQodGMpOw0KPiA+ICAJdGMt
Pm1heF9sYW5lX2NvdW50ID0gZ2V0X21heF9sYW5lX2NvdW50KHRjKTsNCj4gPiArCXRjLT5jYWJs
ZV91aGJyMTNfNSA9IGdldF9jYWJsZV91aGJyMTNfNSh0Yyk7DQo+ID4gIH0NCj4gDQo+IFtTZXZl
cml0eTogTWVkaXVtXQ0KPiBDYW4gdGMtPmNhYmxlX3VoYnIxM181IHN0YXkgc3RhbGUgYWNyb3Nz
IGEgRFAtYWx0IHRvIERQLWFsdCBjYWJsZSBzd2FwPw0KPiANCj4gdGMtPmNhYmxlX3VoYnIxM181
IGlzIG9ubHkgcmVmcmVzaGVkIGluIHJlYWRfcGluX2NvbmZpZ3VyYXRpb24oKSBvbiBQSFkNCj4g
Y29ubmVjdCBvciByZWFkb3V0LiAgSWYgYSBEUC1hbHQgY2FibGUgaXMgc3dhcHBlZCB3aGlsZSB0
Yy0+bGlua19yZWZjb3VudCBpcyBub24tDQo+IHplcm8gYmVmb3JlIGxpbmtfcmVzZXRfd29yayBy
dW5zLCBpbnRlbF90Y19wb3J0X25lZWRzX3Jlc2V0KCkgc2Vlcw0KPiB0Y19waHlfZ2V0X3Rhcmdl
dF9tb2RlKHRjKSA9PSB0Yy0+bW9kZSBhbmQgc2tpcHMgcmVzZXR0aW5nIHRoZSBQSFkuDQo+IA0K
PiBpbnRlbF9kcF9kZXRlY3QoKSAtPiBpbnRlbF9kcF91cGRhdGVfc2lua19jYXBzKCkgdGhlbiBj
YWNoZXMgbGluayByYXRlcyBpbg0KPiBpbnRlbF9kcC0+bGluay5jYXBzIHVzaW5nIHRoZSBwcmV2
aW91cyBjYWJsZSdzIGZsYWcuICBUaGlzIGVpdGhlciBhbGxvd3MNCj4gVUhCUjEzLjUgb24gYW4g
dW5zdXBwb3J0ZWQgY2FibGUsIGZhaWxpbmcgbGluayB0cmFpbmluZywgb3IgYmxvY2tzDQo+IFVI
QlIxMy41IG9uIGEgY2FwYWJsZSBjYWJsZS4NCj4gDQpXaWxsIGRpcmVjdGx5IHJlZmVyZW5jZSBn
ZXRfY2FibGVfdWhicjEzXzUoKSBtb3Zpbmcgb3V0IG9mIHJlYWRfcGluX2NvbmZpZ3VyYXRpb24o
KQ0KDQpUaGFua3MgYW5kIFJlZ2FyZHMsDQpBcnVuIFIgTXVydGh5DQotLS0tLS0tLS0tLS0tLS0t
LS0tLQ0KPiBbMV0NCj4gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci9EUzRQUEZFOTAxQTMwNEZB
M0JBNzQzOUJGMkMyMDkxQzNFMUUzNUQyQEQNCj4gUzRQUEZFOTAxQTMwNEYubmFtcHJkMTEucHJv
ZC5vdXRsb29rLmNvbQ0KPiANCj4gLS0NCj4gU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9z
YXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjIzLXVoYnIxMy12Mi0wLQ0KPiBiNzViNWMwMmUw
YmZAaW50ZWwuY29tP3BhcnQ9Mg0K
