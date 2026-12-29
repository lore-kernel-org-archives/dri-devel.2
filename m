Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F8F606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 06:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BmNJ/mB4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E03610E4F1;
	Tue, 29 Dec 2026 06:49:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB67710E4F1;
 Tue, 29 Dec 2026 06:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798526942; x=1830062942;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=B9j9Zud8JfeiRAtqvFvb/Hfu8CVgU7l4GcQDeUgDK4Y=;
 b=BmNJ/mB4JFfSGYVqgf2nCMtgyq/Or7c9Kcx4r0GtPdpysMZJb4qCNpdJ
 FLjOaOrHT+6vprXnnPdU06+aTZc/V1F2d73I44pRE7/ZYwNWXaYRlNMfz
 uPQEBxS1ED9xj6VdRR/pOPDeWLDMlPOWcwrL2BoooLrgrIHGxxh6C02Sq
 4bRLPTXojDDcggnR+LrHyATxDIDJrgw33Zl0MCFeHmMpn4+XKxcyLdHrv
 Eoy4dZSeD1vio7zU9o+sWy6+b++G7M4mHdQ8qRLcaqO8C8VUFDMj2emto
 J1px+IUDbIBPMTzz5xVQVxDUekxvZ9jMcsf0YxDYD5Ge4r3WQUQ5plS3n w==;
X-CSE-ConnectionGUID: SuAnXqAESkyQrb21DMdntA==
X-CSE-MsgGUID: tDDo6/HYQhOh2QU6nz4OVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7344097"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7344097"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:49:01 -0800
X-CSE-ConnectionGUID: fI2kz3nfQca9jJabUWw8Eg==
X-CSE-MsgGUID: XofLFK13Qj+I3oPSdGnnqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="21084935"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:49:00 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:49:00 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 22:49:00 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.18)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:48:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X7uI/3g8uWFP30v8JQgJb3n7FimmRLT7KanpOy+/qH7CNho1MjRbA3/5x+frA2fTH/bchMA16OGVrKpRYb1f0pPcjrle7vrCv9N6rglU/3enfda1KPwD/nwMha+txA4GjlgnzHWcIRTjVKv/GfF9zvRvLrnw9IVLscseY69XM4wl+IoI79c3F97IL42vTGQCn4WvynOnhg/YstSBztHP4O7VkUGW5ttSHDE0wd/SQiiQ4eWs768CbI90m+5MY//stRoGoARJ7uCE2mkJocXN+wPjZfaPjGet4BKClWiHclJCA3szbq1IpIfPZFs5BY2lX9zNIuq8wGkt1U0GAJ+tGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B9j9Zud8JfeiRAtqvFvb/Hfu8CVgU7l4GcQDeUgDK4Y=;
 b=ky8E1YKbf21atJ9N8FKJFCNnQtMTgCjojSNuPb/FuT2EaV+Ffmh1RD4ki3CIYJEnRR6WvQDBZLu9LsmRtV4XbzrZKlvztZFcNk2j46Lq+K9UNJtl4qtETv4Rqxxo/EEjylfoGnCW0REx213yfrq73jet4hAlIP/o7EPc1fZwjXMOBqpoDLQvCUvDV3ey9ByQULZguwC1Kb63njDGIK9fSYP7IGOmIanGAINT6XwZAnPL9Nj4rzVPz8GM7Z3N4O3UCUy1+erBgl94mUQJTLH7Y1VUjj8pFhy/W6w4vUZ5esopEZwHdq0MBq2tX+2qBhCLIYiZXk168687UpsnJgOFkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by CH3PR11MB8707.namprd11.prod.outlook.com (2603:10b6:610:1bf::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 06:48:57 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 06:48:57 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v8 03/19] drm/i915/display: Add the DP symbol timing
 generator crtc state
Thread-Topic: [PATCH v8 03/19] drm/i915/display: Add the DP symbol timing
 generator crtc state
Thread-Index: AQHdk4V+QH2ySdT4dkqaDTKUlxo3Lbdr5muAgAezVlA=
Date: Tue, 29 Dec 2026 06:48:57 +0000
Message-ID: <SJ0PR11MB50394D0DA2D4DD13FF3B4D60BA21A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-3-c193173c6215@intel.com>
 <sashiko-outbox-287107@kernel.org>
In-Reply-To: <sashiko-outbox-287107@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|CH3PR11MB8707:EE_
x-ms-office365-filtering-correlation-id: 0427dbb9-573d-48ae-6aaf-08df6577cfdb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|4143699003|11063799006|56012099006|261009223027099003|6133799003|3023799007|38070700021|18002099003|22082099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: UCipRnf81t2cw1e6UfqlKiMM6vIyRcU0WL7ezqgqbUkWShZ1XQ8Dk0QApo1LeyVsIrzZbL4zDevs+YdQAEGsFGbDvmZWonj7w1P6L1i40F5H4D9Uzgru/dqALjMmzDwtZwlsGJfX/YqUqS6g8HxGhrp+5sbHMFFB2d4ERzujaLw0zGMMod0sm0dqJeIQyuVOJGEavWmOTVo2bZfS7GTZ+hKymL3HhHr9Y78nejphzceCZwILLRFno7qFmAZ6RB9qD4rOEyeUHQ26h6ZzeC3laV3u/QDJUJVmOL/pwXNeELime0Xv6xt2FyO28CPC5EYMBWkvTcGLAQMWdYsQIn1OfK6OBmjfprYpYM1JMI0yY0HSna5tT6y+JBXxMAudyXXP6BWfwCHiAlbSLpTsFD0PEdfeVm/OgwPb3RcsamgmdlCkUXWs9YRseq3oIbk2trdZ9fNMJPnuSeRJ/6U2D2APoH7H/tH5Ka9Cint5p/6OrDmsedrzg7qv5+sQ6PKJoDf7my0jxQ3HCFXy7OCMFEbyXEh8ZmEMECNPbmMajqjuqinmqBx+uxbk/MCX71g9gowge2/4g+x2FiXRuNvrgmlliH9Mf5JrgwBEQzDL66XqtjT9nkolml++hPwkRf6MIt3Jg0iSdmLMUxCvP+kTj0AcQ6v7AyzA4RMap9+tcDF3IJl2V+rNQBc7QCEoPe1BarC5+G39WlBrVbEau+annfv2tkAkoz8CW77ieROlGxt4tPU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(38070700021)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZGlEYVVoc0VTR2RuM0VJbmgrTlhwT1p1OE52a2FidDZDd0EvYm4wR2tVcXVx?=
 =?utf-8?B?MFdTa0RjVmtmTlk1QU5Gdk9vZzZmUHVUZXB2RlZJUTltM1dSa0lLbEYyVWVT?=
 =?utf-8?B?d2tHZ0JxbnFaNDVVWHlWRGN0M1IrWTBCQmtkYzRyT2JpZjNyUG5UUnozajdZ?=
 =?utf-8?B?bHd5ZDIxY28zUW81bjd2V3I5ZWYwMUtjd0R4N1RqL3kwZGF3NEpLVktTTDZY?=
 =?utf-8?B?MFpkOGEreHVTZlFWMWxnWU9xRWNqenBJSzRQZ2hDbUppV0prQWN1MHphc0Rs?=
 =?utf-8?B?U3h2U2ZuQ3hwNWFrVG12ZSswb1p0dTRBRTkyNE1kNWgrSy9CY2xrbldOZ2N5?=
 =?utf-8?B?MEFlWVZuNXBzNmtYV0NjbWJjUE1oaHpKdFl6V1BWalFMU0ZzdWJZSy8yVURs?=
 =?utf-8?B?ajlkcjlPMUhmYkVrNWR2MVNSeVdINDdzNzVNQkhGSGdFY0Z2TkVIcE1SeDFJ?=
 =?utf-8?B?czV5S1ZmM3ZpbTNhU2cwWTlqTU1NZlFDZkdrZzZrL2ZaVTFVN0kwNlV6cXdm?=
 =?utf-8?B?N3dCOGk3bUMyVDVOaU9wcmFXL2tIQkRXUXRwaWtHQ0k5c0dDTDcvUWh3UzNC?=
 =?utf-8?B?UTI3dDhnMzE0Q1Q1MFh0ZGFHemc4K2dKa0I5S1FYcVNDL3B0TnJSNnkySmR1?=
 =?utf-8?B?Vm1rWWt5Y0d4VU9WV3R5NXUxYW1Zdzd6aXM5WWxQenUzSEszamFZOFhQekRE?=
 =?utf-8?B?NTdZRHR5SzhWNmlXZlFpWURpSTFWWm1ZUUxwUWQ5SkJJRnBFRTNwOXJPNGFQ?=
 =?utf-8?B?NU1QcUFPdlZZcjU4N1c0MXlkMjkxVzR6dDRZa1prWDh2bHZmdkhEeDBWeisx?=
 =?utf-8?B?bUcrUGJRTzRtYXp2cStyQmZ4Q1d5U09sZEZMM3Y3bE9EU0N6dGFlZmU0blRw?=
 =?utf-8?B?U0Rrd0RKZlNnOTlzUGdjVnZ0K1F0bEVXaGRxZFRobGpvNXVFNE9wbXc5Yi9K?=
 =?utf-8?B?Wk1iRWNoNkMvN3RMakFwREtwMDJncTh4dGpxWlJVMk1CZmJtUnFLdDZXK1Vn?=
 =?utf-8?B?SW9XSmUyT0N1NVJvVUlnWUhqc04yNzkrZ2JRU3J5bGVVWVhvSG0rUUxUbnJx?=
 =?utf-8?B?R0gyNDZIdGdSTjlycGg0dnBnR1U5SW1BcjJvT2liRFM0aUkyUHM3OTR6M3hH?=
 =?utf-8?B?cVN0WGhqL0NmeFlRVng4UVZ0R2VsWWFmRmJjV0FDTkhhNmVsNnNjNDFRNGFq?=
 =?utf-8?B?WUVic2Z1NzlKOFJqejJ0bjRvTnhxV0w2MmFhS2ZLblZNTnAyaWMwN2dNTEZC?=
 =?utf-8?B?QlZlOWpHcmFxWkt0eXpwU1dmZTJQWTlhdFhHOUt4RGdEN2t4cGJCR0toWXFZ?=
 =?utf-8?B?SkV2V01ocnZIOVhpRGlZK2VpZkt6aDVDMnhqNGRYOHYyaElPR3YzdHZZWGVH?=
 =?utf-8?B?STloWFdQdXFiL0haWVFKYU5FRmpuTzJqejVHNldmMVRxcytVcVI2djRXNTJL?=
 =?utf-8?B?OTM5R2tPMTlkdk04aXl4czNMcXdGbXdnamMrRFBvZ1RrUE42Sy9KdVR3SlZx?=
 =?utf-8?B?TC9HQWU4ZXRObDNLbmIrYk9BamJOS2pFUmx6c2xlTVRpM0R1b1l5Ri9kaGhI?=
 =?utf-8?B?NmJlZG1kejdjL0l2NDdaNHB6SllURnVWWmUzNXF2bXVNS3dWcWYrMnkvRWp4?=
 =?utf-8?B?VXRFbnZpMUt5Tm1lWTQ4NDZtdTFPY0VZaDdmOFNKcjZqYU9sQ2dGcG5sdWlw?=
 =?utf-8?B?ckVJaVZqU2daN21kbE5Gb29WeGZxbFhXZW5yOE9nQ3BNeGlUSmUyY3o3Yzd1?=
 =?utf-8?B?dWhVY09tZUdudmN3bFd2djNmYnZ1R0Q0TGdMaGNwQlJ5bkpycVlTVXVRcE5K?=
 =?utf-8?B?S1pOMWRkTFcvK21vaVYxR3F1MHZHaDJSMXpQY042Wkh4MEVpTDdrellqMGNx?=
 =?utf-8?B?OVNGUmNVNHdMNTZkNlIxLzl3QUFMbXVYcjMxSEh6OXh0L3NFSzVaWVJEQzBL?=
 =?utf-8?B?UFM3OS9yK1pVQ3BGYVJnMTB3aVFJdHJGc05Ic1ZGYjV3TUc4cThWblVYYk9G?=
 =?utf-8?B?UXJPdFgxQUhOOHF5aFlrZmc2MkpqZWV6YXJaazRoZVZsNis2R2NQcFcvclJn?=
 =?utf-8?B?bmJIRmIvTHBTL1hDcFk0MnplTTNBcVRyUmpSSEhNdVFGSnhCK3FBcnV5WTN1?=
 =?utf-8?B?Q2dpcWJrQ3lJV3RFK3E3TFhBcThsa0ZxTEVIZGRYVURHWjU3azNGNnNUekNh?=
 =?utf-8?B?NWJzbml1K0FPZ2ZnZmVHYTB0ZXdSekdYaU5mNVNhN0I0Q1ZqMUFMaGJSWHJa?=
 =?utf-8?B?QkhnbWl4TERzbC9QNDh5WTdwYzc0Tk1JeE1uQ1lPNCt2cGVpMHIzSDRsL2pC?=
 =?utf-8?B?REtSdkFoemQ5WDFUdjVMekRtcXJ3MUF1V0R6RWtrL1ptSG1COFpHZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: nm80p6ABNT69BKs2jFxXQT/q8lStzWzEJlAzgfpWBqTT0TMfF4otOwmgVpwqsrXtTz1LZ6NvGxUu8XmjVY82H6yMkn4zGdClEanNIoyGGq1jJr89YE8Hr6oQpRnZCofcXyYYNugr/Ne0iIP0QQOTG2QgQlvEbxgfCaM5fu+zWHbSTs/SF+d02KB3TE9qH8pBRRck12+YrY/Sz4RXeuTLiPpkjeO4i4ZwzYzG3BmhctNoOp4G0+7vpigXqGEGoIr3ui4L2efNLVD18dV8drUphFSEvk+QQ5MD3PGhAjwBzZvwhveS4M/7qIxiNsNWR5frqVlKuAZRdseWadT+ok7UaQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0427dbb9-573d-48ae-6aaf-08df6577cfdb
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 06:48:57.2500 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DyM+5CvjI2f5BFkYszKX/D0FePkqx+tCBX9FrNk0WO7Y1EPTEy0VSUDb/7fsgs0J9UehmZ4OgmSs6MVPknptSA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8707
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
MjQsIDIwMjYgMjo0MSBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjggMDMvMTldIGRybS9pOTE1L2Rpc3BsYXk6IEFkZCB0aGUgRFAg
c3ltYm9sIHRpbWluZw0KPiBnZW5lcmF0b3IgY3J0YyBzdGF0ZQ0KPiANCj4gVGhhbmsgeW91IGZv
ciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMiBwb3RlbnRpYWwg
aXNzdWVzIHRvDQo+IGNvbnNpZGVyOg0KPiAtIFtMb3ddIGRybS9pOTE1L2Rpc3BsYXk6IGFzeW1t
ZXRyaWMgZHBfc3ltYm9sX3RnIGdhdGUgaW4NCj4gICBpbnRlbF9waXBlX2NvbmZpZ19jb21wYXJl
KCkNCj4gLSBbTG93XSBkcm0vaTkxNS9kaXNwbGF5OiBsZWFrZWQgUElQRV9DT05GX0NIRUNLX0xM
WCBtYWNybyBpbg0KPiAgIGludGVsX2Rpc3BsYXkuYw0KPiAtLQ0KPiANCj4gY29tbWl0IDNjZWU5
ODVmNDFjNDMxN2FiNThmNmRjYjEzMjEzOThjZjVhODVlZmYNCj4gQXV0aG9yOiBBcnVuIFIgTXVy
dGh5IDxhcnVuLnIubXVydGh5QGludGVsLmNvbT4NCj4gDQo+IGRybS9pOTE1L2Rpc3BsYXk6IEFk
ZCB0aGUgRFAgc3ltYm9sIHRpbWluZyBnZW5lcmF0b3IgY3J0YyBzdGF0ZQ0KPiANCj4gVGhpcyBj
b21taXQgYWRkcyB0aGUgRFAgbGluayBsYXllciBzeW1ib2wgdGltaW5nIGdlbmVyYXRvciBwYXJh
bWV0ZXJzIHRvDQo+IHN0cnVjdCBpbnRlbF9jcnRjX3N0YXRlLCBkdW1wcyB0aGVtIGluIGludGVs
X2NydGNfc3RhdGVfZHVtcCgpLCBhbmQgY29tcGFyZXMNCj4gdGhlbSBpbiBpbnRlbF9waXBlX2Nv
bmZpZ19jb21wYXJlKCkuDQo+IA0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkx
NS9kaXNwbGF5L2ludGVsX2Rpc3BsYXkuYw0KPiA+IGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlz
cGxheS9pbnRlbF9kaXNwbGF5LmMNCj4gPiBpbmRleCA5MWRkOWQzYzlmMzUxLi40MDJiNDJhZDM1
MTYyIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxf
ZGlzcGxheS5jDQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9k
aXNwbGF5LmMNCj4gPiBAQCAtNTMwNiw2ICs1MzA2LDE2IEBAIGludGVsX3BpcGVfY29uZmlnX2Nv
bXBhcmUoY29uc3Qgc3RydWN0DQo+IGludGVsX2NydGNfc3RhdGUgKmN1cnJlbnRfY29uZmlnLA0K
PiA+ICAJfSBcDQo+ID4gIH0gd2hpbGUgKDApDQo+ID4NCj4gPiArI2RlZmluZSBQSVBFX0NPTkZf
Q0hFQ0tfTExYKG5hbWUpIGRvIHsgXA0KPiA+ICsJaWYgKGN1cnJlbnRfY29uZmlnLT5uYW1lICE9
IHBpcGVfY29uZmlnLT5uYW1lKSB7IFwNCj4gPiArCQlwaXBlX2NvbmZpZ19taXNtYXRjaCgmcCwg
ZmFzdHNldCwgY3J0YywgX19zdHJpbmdpZnkobmFtZSksIFwNCj4gPiArCQkJCSAgICAgIihleHBl
Y3RlZCAweCUwMTZsbHgsIGZvdW5kIDB4JTAxNmxseCkiLCBcDQo+ID4gKwkJCQkgICAgIGN1cnJl
bnRfY29uZmlnLT5uYW1lLCBcDQo+ID4gKwkJCQkgICAgIHBpcGVfY29uZmlnLT5uYW1lKTsgXA0K
PiA+ICsJCXJldCA9IGZhbHNlOyBcDQo+ID4gKwl9IFwNCj4gPiArfSB3aGlsZSAoMCkNCj4gPiAr
DQo+IA0KPiBbU2V2ZXJpdHk6IExvd10NCj4gU2hvdWxkIFBJUEVfQ09ORl9DSEVDS19MTFggYWxz
byBiZSB1bmRlZmluZWQgaW4gdGhlICN1bmRlZiBibG9jayBhdCB0aGUgZW5kDQo+IG9mIGludGVs
X3BpcGVfY29uZmlnX2NvbXBhcmUoKT8gIFRoZSBzaWJsaW5nIFBJUEVfQ09ORl9DSEVDS19MTEkg
bWFjcm8gaXMNCj4gdW5kZWZpbmVkIHRoZXJlLCBzbyBsZWF2aW5nIFBJUEVfQ09ORl9DSEVDS19M
TFggZGVmaW5lZCBsZWFrcyB0aGUgZnVuY3Rpb24tDQo+IGxvY2FsIG1hY3JvIGludG8gdGhlIHJl
c3Qgb2YgaW50ZWxfZGlzcGxheS5jLg0KPiANCldpbGwgYWRkcmVzcyBpbiB0aGUgbmV4dCBzZXJp
ZXMuDQoNCj4gWyAuLi4gXQ0KPiANCj4gPiBAQCAtNTQ4Myw2ICs1NDkzLDE3IEBAIGludGVsX3Bp
cGVfY29uZmlnX2NvbXBhcmUoY29uc3Qgc3RydWN0DQo+ID4gaW50ZWxfY3J0Y19zdGF0ZSAqY3Vy
cmVudF9jb25maWcsDQo+ID4NCj4gPiAgCVBJUEVfQ09ORl9DSEVDS19JKG1pbl9oYmxhbmspOw0K
PiA+DQo+ID4gKwlQSVBFX0NPTkZfQ0hFQ0tfQk9PTChkcF9zeW1ib2xfdGcuZW5hYmxlKTsNCj4g
PiArCWlmIChwaXBlX2NvbmZpZy0+ZHBfc3ltYm9sX3RnLmVuYWJsZSkgew0KPiA+ICsJCVBJUEVf
Q09ORl9DSEVDS19JKGRwX3N5bWJvbF90Zy5oYWN0aXZlKTsNCj4gPiArCQlQSVBFX0NPTkZfQ0hF
Q0tfSShkcF9zeW1ib2xfdGcuaHRvdGFsKTsNCj4gPiArCQlQSVBFX0NPTkZfQ0hFQ0tfSShkcF9z
eW1ib2xfdGcuY2h1bmtfc2l6ZSk7DQo+ID4gKwkJUElQRV9DT05GX0NIRUNLX0xMWChkcF9zeW1i
b2xfdGcuZGF0YV9tWzBdKTsNCj4gPiArCQlQSVBFX0NPTkZfQ0hFQ0tfTExYKGRwX3N5bWJvbF90
Zy5kYXRhX21bMV0pOw0KPiA+ICsJCVBJUEVfQ09ORl9DSEVDS19MTFgoZHBfc3ltYm9sX3RnLmRh
dGFfblswXSk7DQo+ID4gKwkJUElQRV9DT05GX0NIRUNLX0xMWChkcF9zeW1ib2xfdGcuZGF0YV9u
WzFdKTsNCj4gPiArCX0NCj4gDQo+IFtTZXZlcml0eTogTG93XQ0KPiBTaG91bGQgdGhpcyBjb25k
aXRpb24gY2hlY2sgYm90aCBjdXJyZW50X2NvbmZpZy0+ZHBfc3ltYm9sX3RnLmVuYWJsZSBhbmQN
Cj4gcGlwZV9jb25maWctPmRwX3N5bWJvbF90Zy5lbmFibGU/DQo+IA0KPiBXaGVuIGludGVsX2Ny
dGNfY2hlY2tfZmFzdHNldCgpIHRyYW5zaXRpb25zIGZyb20gYSBub24tc3ltYm9sLVRHIG1vZGUg
dG8gYQ0KPiBzeW1ib2wtVEcgbW9kZSwgZ2F0aW5nIG9ubHkgb24gcGlwZV9jb25maWcgcnVucyBh
bGwgc2V2ZW4gc3ViZmllbGQgY2hlY2tzDQo+IGFnYWluc3QgemVyb2VkIGN1cnJlbnRfY29uZmln
IGZpZWxkcyBhbmQgbG9ncyByZWR1bmRhbnQgbWlzbWF0Y2ggbWVzc2FnZXMsDQo+IHdoZXJlYXMg
dGhlIHJldmVyc2UgdHJhbnNpdGlvbiBvbmx5IGxvZ3MgdGhlIGVuYWJsZSBtaXNtYXRjaC4NCg0K
QWRkcmVzc2VkIHRvIG1hdGNoIHRoZSBzdGF0ZSBkdW1wIGZvcm1hdC4NCg0KVGhhbmtzIGFuZCBS
ZWdhcmRzLA0KQXJ1biBSIE11cnRoeQ0KLS0tLS0tLS0tLS0tLS0tLS0tLQ0K
