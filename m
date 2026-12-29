Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6859606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 07:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BeKdLES3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B44710E5E6;
	Tue, 29 Dec 2026 07:29:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B59D10E5E6;
 Tue, 29 Dec 2026 07:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798529379; x=1830065379;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=NGGJfSeeo143RQVaPnaBwEAh4GcBbNfVp3NtZyLN5fE=;
 b=BeKdLES3MPLt4xaE8F1CXogZ5UX6endbZFbrK64ub3F9M3XOVviI/Jrp
 53wBf2VMY2u1u0etwbToxVc9NXoacAWVM0U+psuPvpjppUtGm1Wy10jQv
 UXAsnQUWAFl1D9EMJ7RCnkCQaEqmS9NIe1bfDTjIW0WyoTgBqim/CqXCO
 gFsxCe5jRcfXnR85UNU3+JEQ8WaoKq7886XE/s4TllvQBCfTDFu/IXZQk
 gBDA/myqEkynIfUh49PuVaWFRqIlRHGDEYf0T7MQuJ+YBN8/xgzwtRVfp
 bH2nY4cptJ0HkQciU5ju2MrVe6+gN29Evqhxswk1BupBiuAzh+Ekubsz1 Q==;
X-CSE-ConnectionGUID: vgZfyPKJRsmHgEV+RpwPLA==
X-CSE-MsgGUID: Sua3coHZTECg8t+JjvLalQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7345630"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7345630"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 23:29:39 -0800
X-CSE-ConnectionGUID: TpuuCCOxTBGbO3levVqCGQ==
X-CSE-MsgGUID: raG1GWVVTaGSlMq2OP7R5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="21094169"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 23:29:39 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 23:29:38 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 23:29:38 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.46) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 23:29:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nKyt500FXP6JI0kzb6YRLuOt8TrExeQ2mEBRZ7DZHtShsliviMqxtKy3QHn5mPel5mNwTS9BpuTRTGgdeLwSR/bUWm6/o7rvHBKi9Xwc/fLNDQ3JbBZ/KPpZCFvwQgZvKDOBlu0rhGKtasNjLOrVr6lRx2/y9DUXMbR9JQkVhAJ798To1iRkFrUV0ZtZY3sNJgLKMyAW1PiDz+ZzG6fhub6CQLzczFrteR6WOpU0oChppGyJ0nXlZu2Yu8fU2e+qIPm82vcpzWRLX8E1htv200rEJnAcP1jYoGP6JRu9zJFs/f9piDdl7xLruJ3QWufWoy4AlnEK2P0qq5ueWpWneQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NGGJfSeeo143RQVaPnaBwEAh4GcBbNfVp3NtZyLN5fE=;
 b=IGqQnT55VbgryRqfqKB3IRW42rGsZb7bWR0mimUg8DGLj4CqIWNEzC69Lbrwjg0hq8WfXELoSvbaAQrYzPf8AGALv15jn9dJZtpjd36Wc8QOYp1rSVTJWenTvujaOPlZ0I7mVeUMq7go/cz5GrDn5L6wwdl9S9NJVIIrpM/IanSXfPulFQAvpubhS6KluIKR9gUw0nOrKRNIysIbKtPduNC+773+u2yot2SWrxElcPxx0FUuu9y+Q2s/RA2iX56K8oqTh82CI3JGbyWTM0ZGr740JgAstJtLsUwMK16DM0HhWwkrYvA54XbOw/GVS20ckWZzvnjxWm3vYBKUcN5reA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by DSWPR11MB9870.namprd11.prod.outlook.com (2603:10b6:8:4e2::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 07:29:35 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 07:29:35 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v8 08/19] drm/i915/dp: Check the symbol TG fit in the
 remaining SST BW paths
Thread-Topic: [PATCH v8 08/19] drm/i915/dp: Check the symbol TG fit in the
 remaining SST BW paths
Thread-Index: AQHdk4V+jO0QthDPs0eX43MrHtfRGbdr6JKAgAe8VTA=
Date: Tue, 29 Dec 2026 07:29:35 +0000
Message-ID: <SJ0PR11MB5039867D28DF9D20CBBDD480BA21A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-8-c193173c6215@intel.com>
 <sashiko-outbox-287122@kernel.org>
In-Reply-To: <sashiko-outbox-287122@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|DSWPR11MB9870:EE_
x-ms-office365-filtering-correlation-id: 435447d9-812e-4f25-53d3-08df657d7d49
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|11063799006|4143699003|56012099006|3023799007|38070700021|18002099003|22082099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|261009221227099003|261022105027099003|261026121527099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: MbGkvI1VG2i5qU07+DN5so7iZQ5yXSFYMrebDQLg8ZpaucYxTg6kRH3prgcofYYIm3TY5nn2UgzYwF+5HdiOEsEULz8HAHHFnZV7+iUSt1ME5tZF+ez9M7qNro/xEe79hQkGicjaa/zIULsf3xFu+KmVuabQptp3fOyRTba7zVKF1uV3GvTl703vsirKhW2LyE3OmIDqFXJdgaFNBzzm8OkLSIySVMNUv++wBwIS7zZhRhuMlxh7/it7sIGhvBXHFWPTlmDN+uy1sO0V1PEuOteJRak4Hsqa0+OZ8G0dui0ESvTP4x9ANEzJZ7VjTRFe/I/qUoG0pPdXh+6PinZGq3L7flrik0WEH0POcxtSEXgkx81pIEX7m8fkVRYMHoF/WN/h1w+0fE8u4B5eS5yx5ciTZ7uF3NywqVnv4Oll+WgCzNK/5p4uahhJ1jILBqLTI9qtIcUQl06/X/XszAtVewOtTq8HHMr5cx3NRTP/YZBHfA7f3tABTP5eNsTVSyHRzIdExX6QcG/ok4RIinVTn2zqKLxlqA2gIwXx3ws9fiOgipU6GhhcfZ6UsP8JUe3Nqm4uXjDq+s6HadNCrIjmzlF9rTY7ZpfwZhfEeo7bPaLAgLmq3BFRKny9KHorUL/JujG4ew1NHVKC1li0aeVmD42ZbVS+7s0+MtSFlvmDtsyHsnnK/GHDeV0h1LBGj846oequstwAAEGBP6Q9NsKtD8lyopCiQE37A1HnczFyt1k=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(56012099006)(3023799007)(38070700021)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(261009221227099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UzdJMmtwb3Y5amF6NXNmbDVaRUYxZlZNZ0N2QkJ2TTN1MnhXdTYyYUxoaTlw?=
 =?utf-8?B?U0UwYTVnUmgzcEJEMTNtWnRYeHYyVzVLcjRGYjJkb05jVTZicFlPU1Z3UTJv?=
 =?utf-8?B?aXc4WkIzOEt5dndXU25PSGsvQzdQcGdiTkc5TGdYVE5qVHY0OVczcm4xSmJp?=
 =?utf-8?B?aisxN2tMZmdGallsMXlkUkNJK3hxVVZGQjhqTVowTjdocTY3eXFPeS84WDFS?=
 =?utf-8?B?Yi9aNWxTak1LbTdaUThlbHp2b2hZd0hER3c5MzVBZ0UyNmY4b3dvTE5Ec2RN?=
 =?utf-8?B?TWVXbzFFUWVKUXEzcHdINWdReThKL0J3WWxiUFdhUG8xSFF6cGJaTzRVV25n?=
 =?utf-8?B?RGRjdjNvVGVRZCtXL3pMN2krcmVldnJSeTZKRHV1RWhrU0xkSS83djF3Y3Fa?=
 =?utf-8?B?cjY0elpGTUhMUGM1SGlQR2o1aUREQWg3K3N1MGpaVnZvbm1uVzJqUVhYZTVP?=
 =?utf-8?B?UzZJUUhWRzF0NHE4WDhXdmVTNzdGbHg4QWVPak1HbVNOczJPTTZuRnJrUGwz?=
 =?utf-8?B?Nmx4a1QwK0JuYUkvSk1mV2M0SWRINDF3M0pOS0Nrd0lpT3lJay9TYlgxV3dp?=
 =?utf-8?B?cjN3TUFTcEI5WTV1eG5lUnhFZ0h4a2cvb1YwU3Ywa2JXUGpDN1JLa2RzU0k0?=
 =?utf-8?B?OVFIY01NZmhJTzhrdWlFRHhPRm9CelorVU5oc2VybzczZEhhcEQ1bjF5K2x3?=
 =?utf-8?B?T1lBVWtPSXdPQm1SbWZRTER0VGh1NXBjdXpvY1ZaVHU0ZFJwYldUZlNpWUdB?=
 =?utf-8?B?QnY1WDdaTjlzREJNdUNGQ2ozWTNPTU1YTnpNSzZJNlQwMFZFb1Z5UXkzK0FQ?=
 =?utf-8?B?L1cwK2xHay9Sem1nOUM2RUt2RktndXIzSmVJeVBub2xZLzN5dklaNDRHbHBM?=
 =?utf-8?B?L3FJdFNwdzN0K1lCK0FYcjgvazJ5cGV4aEJYR29uUFV1dmtjQnVuc3RwczN3?=
 =?utf-8?B?dXdmVHpvWm9KeU56MmJBOSt3MXpDRGdWUXhWelpoSFZWMHpCTEJQUkgzcnBk?=
 =?utf-8?B?VGhiVlFsWCszMGpUM0dlQmgrYk1aalJ0ditFbGJ1ZFg1YVBYUkpFaEJMdU8z?=
 =?utf-8?B?Mm16d244VmNZb0VKdm5pN3psN0pKc2E2UzN0QjRzTVM0OU03dlJlZlhoR0x2?=
 =?utf-8?B?QlBXd1lLNmZVWXRDb3RNWE4rcmxwNzdOVXZQWnFBaGtQRmwwMDVQTG5JcEFy?=
 =?utf-8?B?ZFpFWmZlUTZMRWkvQ29SemtHYVg0QVd4c0pqZGFYWmMwZU50NzJoWEFFWXBC?=
 =?utf-8?B?SlJFTTBPU21SMjJXU3BmTXdKWjVlWFQ1VnUzOFp5SE5IV1k0N2hPV0Q5YlZC?=
 =?utf-8?B?dmhGb2l2QXNCMXVsL29UNmVDUjBJeWZiN3VCZnQyaWQwTE5ETnprekZubTN6?=
 =?utf-8?B?dlV6U0E1MWZ6ZHZXWTJFdG5BOGpPUjhIdjZHWVhrODhJTVdGMVNSZFVVcCtt?=
 =?utf-8?B?TDVsVWdPZU9BTHJ5VHFvdFpTMlVRa1ZsVzhkNmJHUUdwMkNVUnRBbStaZU12?=
 =?utf-8?B?ZHliSGxUaEdncnlvT0ZDL2g2bTBHa2lzRlJCNnd5ODl4NnpRWm1zVGlYWmR5?=
 =?utf-8?B?Q0tGOXVTZjlxSWdOeS92bjIvMUpFR04rK0NYOWhQQWJKbHpkM2lKbW9zNlZh?=
 =?utf-8?B?dmpqeStOcEczd3B2bWE0Nk9YRWNLQ00wM3pZVVJ2WkZVSk96SjYvNkhubVhu?=
 =?utf-8?B?Sy94SXM1OG1wU0pSVGVqajI3YmdIbWxuVGlpSStxa2YxR2ZUWmxlSElBTEtI?=
 =?utf-8?B?UEJYUThyRkIzVFJiTHNHcHdDNkRhc01rdnZMTE9IVUxsdzRnOUpSbTJUSVBr?=
 =?utf-8?B?VThFSTVrdTNkYThyczgzRkNRaXl4TWJpN1R3OXVPckJEangwc3ZhaW1yVXg1?=
 =?utf-8?B?YVNzWGpMT2R2WnVwTjN6N1JHalZhenFSaUFkSGJrLzhqSXMvS2h2Qmt2NDdy?=
 =?utf-8?B?aDVPamdCZ3R2dk5JaExWSE9valR3Z0M4bGpmT2R6aGZGcU5ueG1WVERRUEU4?=
 =?utf-8?B?OTNPQy9sMkdYVkJseUFrNU81N1FibS9zRjFJNUtzMGJyMnlFeDB5c2diOVM2?=
 =?utf-8?B?c0lYOFhmSDg1TWJtb3NEaFYyS3N5WTFKSGFPanUySzJKMG0yQTYyMS9HTGFh?=
 =?utf-8?B?eVlpTzVpc0QyT2JSRmRrWUlVMVl0bzVWMUdhWitUUlJXdnlUZzJmN1lOQ0pp?=
 =?utf-8?B?QkNMMEFOclBvbjhFV1MrZkRqUzAwSllOMk1TRlZycCsrbkRxalFiVG9JaHpz?=
 =?utf-8?B?eTlRUmhiRnNmRzQrNkxaZUkzNXpPSkc2NVduK01MbFovS2d0dlNsU0RHeFQ1?=
 =?utf-8?B?aDlqaG02Rk9xWmJ1L3pSNk1QQUsxNU41YzNxTGJ3SC9nd2FwVUNqZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Yuy+4s0Pv+jcBloAla078kVWBbwfactqNDTRv/M+gvQfO4ogmZ2WY3lBQzxk7HmX4qeS16zP5EMEZDTdpr50cX85I1gMJ4nC+6Py8/bcpl9/c0ET/0gLV5SDoI1Sv29Yt7cEjCjUWiLzG0zFXKcupWE1MUtts5GDi7ANTAWt80cGrg8+Iw2L6/eDfRD6v+n10DuSAKJP5i4z81l4nVMQc3iFmMG5PcmD534Ng+YhwRg5tOEpMIg+Hp+QgtaqUxPiCWrKOJm0FeI0IyvS6JJX/qTEk/nEOjjpbGOfae5PE7+HpULyOr+/VNCavNODu4RT+EfvKoYdxBEPvst+PfmK8A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 435447d9-812e-4f25-53d3-08df657d7d49
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 07:29:35.7022 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: efZj/AO/ksSNiby/KBM4FXX8JeTXHP2HTXaMMo8sh3O4ajtUoDAf5Z5hIik5Cd6Q/UBdxmQ0p2Ci2Xjp7MLZew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR11MB9870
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
MjQsIDIwMjYgMjo0OSBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjggMDgvMTldIGRybS9pOTE1L2RwOiBDaGVjayB0aGUgc3ltYm9s
IFRHIGZpdCBpbiB0aGUNCj4gcmVtYWluaW5nIFNTVCBCVyBwYXRocw0KPiANCj4gVGhhbmsgeW91
IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMyBwb3RlbnRp
YWwgaXNzdWVzIHRvDQo+IGNvbnNpZGVyOg0KPiAtIFtIaWdoXSBkcm0vaTkxNS9kcDogTlVMTCBp
bnRlbF9kcCBkZXJlZmVyZW5jZSBmb3IgTVNUIHBpcGVzIGluIGluaXRpYWwNCj4gICB0dW5uZWwg
QlcNCj4gLSBbTWVkaXVtXSBkcm0vaTkxNS9kcDogdW5hZGp1c3RlZCBZQ2JDciA0OjI6MCBicHAg
aW4NCj4gICBpbnRlbF9kcF9jb25maWdfcmVxdWlyZWRfcmF0ZSgpDQo+IC0gW01lZGl1bV0gZHJt
L2k5MTUvZHA6IG1pc3Npbmcgc3ltYm9sIFRHIGNoZWNrIGluIGVEUCBEU0MgbW9kZQ0KPiAgIHZh
bGlkYXRpb24gc2hvcnRjdXQNCj4gLS0NCj4gDQo+IGNvbW1pdCBiNGIwOWI0NmU4YmU2NGMyNWNi
OTkzYjlmMGY0YzY0NDEzZmNmYTMyDQo+IEF1dGhvcjogQXJ1biBSIE11cnRoeSA8YXJ1bi5yLm11
cnRoeUBpbnRlbC5jb20+DQo+IA0KPiBkcm0vaTkxNS9kcDogQ2hlY2sgdGhlIHN5bWJvbCBURyBm
aXQgaW4gdGhlIHJlbWFpbmluZyBTU1QgQlcgcGF0aHMNCj4gDQo+IFRoaXMgY29tbWl0IGFkZHMg
c3ltYm9sIHRpbWluZyBnZW5lcmF0b3IgZml0IGFuZCBiYW5kd2lkdGggY2hlY2tzIHRvIHRoZSBl
RFANCj4gRFNDIHNob3J0Y3V0LCB0aGUgZURQIGxpbmsgdHJhaW5pbmcgZmFsbGJhY2sgY2hlY2ss
IGFuZA0KPiBpbnRlbF9kcF9jb25maWdfcmVxdWlyZWRfcmF0ZSgpLg0KPiANCj4gPiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcC5jDQo+ID4gYi9kcml2
ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMNCj4gPiBpbmRleCA2NDMyNjExNzBh
ZTZkLi5hMDZiOThjOTE3Nzk2IDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1
L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3Bs
YXkvaW50ZWxfZHAuYw0KPiA+IEBAIC0yNDE4LDYgKzI0MTgsMzUgQEAgc3RhdGljIGludCBkc2Nf
Y29tcHV0ZV9jb21wcmVzc2VkX2JwcChzdHJ1Y3QNCj4gaW50ZWxfYXRvbWljX3N0YXRlICpzdGF0
ZSwNCj4gPiAgCQlpZiAoIWludGVsX2RwX2dldF9jb25uZWN0b3JfbWF4X2xpbmtfY29uZmlnKGNv
bm5lY3RvciwgbGltaXRzLA0KPiAmbWF4X2xpbmtfY29uZmlnKSkNCj4gPiAgCQkJcmV0dXJuIC1F
SU5WQUw7DQo+ID4NCj4gPiArCQkvKg0KPiA+ICsJCSAqIFRoZSBsaW5rIGNvbmZpZyBzZWFyY2gg
aXMgYnlwYXNzZWQsIHNvIGNoZWNrIGhlcmUgdGhhdCB0aGUNCj4gPiArCQkgKiBzdHJlYW0gZml0
cyB0aGUgc3ltYm9sIFRHLCBpZiBpdCBpcyB1c2VkIHdpdGggdGhlIG1heCBsaW5rDQo+ID4gKwkJ
ICogY29uZmlnLg0KPiA+ICsJCSAqLw0KPiA+ICsJCWlmIChpbnRlbF9kcF91c2Vfc3ltYm9sX3Rn
KGNvbm5lY3RvciwgZmFsc2UsDQo+ID4gKw0KPiBkcm1fZHBfaXNfdWhicl9yYXRlKG1heF9saW5r
X2NvbmZpZy5yYXRlKSkpIHsNCj4gPiArCQkJY29uc3Qgc3RydWN0IGRybV9kaXNwbGF5X21vZGUg
KmFkanVzdGVkX21vZGUgPQ0KPiA+ICsJCQkJJnBpcGVfY29uZmlnLT5ody5hZGp1c3RlZF9tb2Rl
Ow0KPiA+ICsJCQlpbnQgbnVtX2pvaW5lZF9waXBlcyA9DQo+IGludGVsX2NydGNfbnVtX2pvaW5l
ZF9waXBlcyhwaXBlX2NvbmZpZyk7DQo+ID4gKwkJCWludCBkc2Nfc2xpY2VfY291bnQgPQ0KPiA+
ICsJCQkJaW50ZWxfZHBfZHNjX2dldF9zbGljZV9jb3VudChjb25uZWN0b3IsDQo+ID4gKwkJCQkJ
CQkgICAgIGFkanVzdGVkX21vZGUtDQo+ID5jcnRjX2Nsb2NrLA0KPiA+ICsJCQkJCQkJICAgICBh
ZGp1c3RlZF9tb2RlLQ0KPiA+Y3J0Y19oZGlzcGxheSwNCj4gPiArCQkJCQkJCSAgICAgbnVtX2pv
aW5lZF9waXBlcyk7DQo+ID4gKw0KPiA+ICsJCQlpZiAoIWRzY19zbGljZV9jb3VudCB8fA0KPiA+
ICsJCQkgICAgIWlzX2J3X3N1ZmZpY2llbnRfZm9yX2RzY19jb25maWcoY29ubmVjdG9yLCBmYWxz
ZSwNCj4gPiArDQo+IG1heF9saW5rX2NvbmZpZy5yYXRlLA0KPiA+ICsNCj4gbWF4X2xpbmtfY29u
ZmlnLmxhbmVfY291bnQsDQo+ID4gKwkJCQkJCQkgICAgIGFkanVzdGVkX21vZGUtDQo+ID5jcnRj
X2Nsb2NrLA0KPiA+ICsJCQkJCQkJICAgICBhZGp1c3RlZF9tb2RlLQ0KPiA+aGRpc3BsYXksDQo+
ID4gKwkJCQkJCQkgICAgIGFkanVzdGVkX21vZGUtDQo+ID5odG90YWwsDQo+ID4gKwkJCQkJCQkg
ICAgIGRzY19zbGljZV9jb3VudCwNCj4gPiArCQkJCQkJCSAgICAgcGlwZV9jb25maWctDQo+ID5v
dXRwdXRfZm9ybWF0LA0KPiA+ICsJCQkJCQkJICAgICBtYXhfYnBwX3gxNiwgMCkpDQo+ID4gKwkJ
CQlyZXR1cm4gLUVJTlZBTDsNCj4gPiArCQl9DQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4g
RG9lcyBpbnRlbF9kcF9tb2RlX3ZhbGlkX2Zvcm1hdCgpIG5lZWQgdGhlIHNhbWUgc3ltYm9sIFRH
IGNoZWNrIGluIGl0cyBlRFANCj4gRFNDIHNob3J0Y3V0Pw0KPiANCj4gVGhhdCBwYXRoIGJ5cGFz
c2VzIGludGVsX2RwX21vZGVfdmFsaWRfd2l0aF9kc2MoKSBhbmQgc2V0cyBkc2MgYmFzZWQgb25s
eSBvbg0KPiBkc2NfbWF4X2NvbXByZXNzZWRfYnBwIGFuZCBkc2Nfc2xpY2VfY291bnQuICBGb3Ig
YSBVSEJSIGVEUCBtb2RlIHRoYXQNCj4gZG9lcyBub3QgZml0IHVuY29tcHJlc3NlZCBhbmQgYWxz
byBmYWlscyB0aGUgc3ltYm9sIFRHIG9yIGJhbmR3aWR0aCBjaGVjaw0KPiB3aXRoIERTQywgbW9k
ZSB2YWxpZGF0aW9uIHN0aWxsIHJldHVybnMgTU9ERV9PSywgYWR2ZXJ0aXNpbmcgYSBtb2RlIHRo
YXQNCj4gZHNjX2NvbXB1dGVfY29tcHJlc3NlZF9icHAoKSBsYXRlciByZWplY3RzIHdpdGggLUVJ
TlZBTC4NCj4gDQpBZGRlZCBzeW1ib2wgVEcgY2hlY2sgZm9yIGVEUCBEU0MgYWxzby4NCg0KPiBb
IC4uLiBdDQo+IA0KPiA+IEBAIC0zMDI3LDYgKzMwNTYsMzQgQEAgaW50IGludGVsX2RwX2NvbmZp
Z19yZXF1aXJlZF9yYXRlKHN0cnVjdA0KPiBpbnRlbF9jb25uZWN0b3IgKmNvbm5lY3RvciwNCj4g
PiAgCWludCBsaW5rX2JwcF94MTYgPSBjcnRjX3N0YXRlLT5kc2MuY29tcHJlc3Npb25fZW5hYmxl
ID8NCj4gPiAgCQljcnRjX3N0YXRlLT5kc2MuY29tcHJlc3NlZF9icHBfeDE2IDoNCj4gPiAgCQlm
eHBfcTRfZnJvbV9pbnQoY3J0Y19zdGF0ZS0+cGlwZV9icHApOw0KPiA+ICsJaW50IGRzY19zbGlj
ZV9jb3VudCA9IDA7DQo+ID4gKwlib29sIGlzX21zdCA9IGludGVsX2NydGNfaGFzX3R5cGUoY3J0
Y19zdGF0ZSwgSU5URUxfT1VUUFVUX0RQX01TVCk7DQo+ID4gKwlpbnQgcmVxdWlyZWRfcmF0ZTsN
Cj4gDQo+IFsgLi4uIF0NCj4gDQo+ID4gKwlyZXF1aXJlZF9yYXRlID0gaW50ZWxfZHBfc3RyZWFt
X2xpbmtfcmVxdWlyZWQoY29ubmVjdG9yLCBpc19tc3QsDQo+ID4gKwkJCQkJCSAgICAgIGNydGNf
c3RhdGUtPnBvcnRfY2xvY2ssDQo+ID4gKwkJCQkJCSAgICAgIGNydGNfc3RhdGUtPmxhbmVfY291
bnQsDQo+ID4gKwkJCQkJCSAgICAgIGFkanVzdGVkX21vZGUtDQo+ID5jcnRjX2Nsb2NrLA0KPiA+
ICsJCQkJCQkgICAgICBhZGp1c3RlZF9tb2RlLT5oZGlzcGxheSwNCj4gPiArCQkJCQkJICAgICAg
YWRqdXN0ZWRfbW9kZS0+aHRvdGFsLA0KPiA+ICsJCQkJCQkgICAgICBkc2Nfc2xpY2VfY291bnQs
DQo+ID4gKwkJCQkJCSAgICAgIGNydGNfc3RhdGUtPm91dHB1dF9mb3JtYXQsDQo+ID4gKwkJCQkJ
CSAgICAgIGxpbmtfYnBwX3gxNiwgMCk7DQo+IA0KPiBbU2V2ZXJpdHk6IEhpZ2hdDQo+IENhbiB0
aGlzIGNhdXNlIGEgTlVMTCBwb2ludGVyIGRlcmVmZXJlbmNlIGluIGludGVsX2RwX3N0cmVhbV9s
aW5rX3JlcXVpcmVkKCkNCj4gd2hlbiBhbGxvY2F0aW5nIGluaXRpYWwgdHVubmVsIGJhbmR3aWR0
aCBmb3IgYW4gYWN0aXZlIE1TVCBwaXBlPw0KPiANCj4gYWxsb2NhdGVfaW5pdGlhbF90dW5uZWxf
YndfZm9yX3BpcGVzKCkgaXRlcmF0ZXMgb3ZlciBhY3RpdmUgcGlwZXMgaW5jbHVkaW5nIE1TVA0K
PiBwaXBlcyBhbmQgYWx3YXlzIHBhc3NlcyBpbnRlbF9kcC0+YXR0YWNoZWRfY29ubmVjdG9yLCB3
aGVyZQ0KPiBjb25uZWN0b3ItPm1zdC5kcCBpcyBOVUxMLiAgV2l0aCBpc19tc3QgdHJ1ZSwNCj4g
Y29ubmVjdG9yLT5pbnRlbF9kcF9zdHJlYW1fbGlua19yZXF1aXJlZCgpDQo+IHBpY2tzIGNvbm5l
Y3Rvci0+bXN0LmRwIGluc3RlYWQgb2YgaW50ZWxfYXR0YWNoZWRfZHAoY29ubmVjdG9yKS4NCj4g
DQo+IE9uY2UgaW50ZWxfZHBfdXNlX3N5bWJvbF90ZygpIHJldHVybnMgdHJ1ZSBmb3IgTVNULA0K
PiBpbnRlbF9kcF9zeW1ib2xfdGdfYndfcGFyYW1zKCkgLT4gaW50ZWxfZHBfc3ltYm9sX3RnX3Nz
Y19hbGxvd2VkKCkNCj4gZGVyZWZlcmVuY2VzIHRoYXQgTlVMTCBpbnRlbF9kcC4gIFVzaW5nIGlu
dGVsX2F0dGFjaGVkX2RwKGNvbm5lY3RvcikNCj4gdW5jb25kaXRpb25hbGx5IGluIGludGVsX2Rw
X3N0cmVhbV9saW5rX3JlcXVpcmVkKCkgYXZvaWRzIHRoaXMuDQo+IA0KPiBbU2V2ZXJpdHk6IE1l
ZGl1bV0NCj4gU2hvdWxkIHVuY29tcHJlc3NlZCBsaW5rX2JwcF94MTYgYmUgY29tcHV0ZWQgd2l0
aA0KPiBpbnRlbF9kcF9vdXRwdXRfZm9ybWF0X2xpbmtfYnBwX3gxNigpIGJlZm9yZSBwYXNzaW5n
IGNydGNfc3RhdGUtDQo+ID5vdXRwdXRfZm9ybWF0IHRvIGludGVsX2RwX3N0cmVhbV9saW5rX3Jl
cXVpcmVkKCk/DQo+IA0KRG9uZSENCg0KVGhhbmtzIGFuZCBSZWdhcmRzLA0KQXJ1biBSIE11cnRo
eQ0KLS0tLS0tLS0tLS0tLS0tLS0tLS0tDQo=
