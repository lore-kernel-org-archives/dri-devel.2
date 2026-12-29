Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA6F606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 07:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GUsl2HKd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 839EB10E61D;
	Tue, 29 Dec 2026 07:37:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E47FB10F164;
 Tue, 29 Dec 2026 07:37:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798529823; x=1830065823;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=7iSrUaSYIt0khHXwfzCiy6q2WUjrYqtl8ocf8xFUFyE=;
 b=GUsl2HKdp2pMxE+QL0Pc/8ywVdodyomYUcNVY+f1iyo91WKI6pt5Js1Z
 fkixCa1bfc6RK9Zga1vPLrqB1Xmfr8azU2zFF/EcuoYNCXo6OgnmJ1+tn
 flV2hM3mSudQTl3plMfZ6kb2e+xITD7dhYm0TU/WCf+Q0V0siNNY3lgnu
 ofs/SnFxuP8zZtgD7SMyWctoeDrga6+uECrITTnOsr5V6syXoLC+ncS6w
 DtPGNwY8AhvHR/M3aVMRHeHNISrC+OjRaAmx6Bk3kWBes/hlm/MSWv8CC
 cr1RFlG4tQZT32XciasPpKGw2aze7e6ogzV70r02KrapqFiJKvJAvijuU Q==;
X-CSE-ConnectionGUID: OqpIVWSVQ8+mf5qXnkoIAw==
X-CSE-MsgGUID: 4hRY1FGHSvSRAAevRv3lig==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7479650"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7479650"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 23:37:02 -0800
X-CSE-ConnectionGUID: gCTKqSlCSJu/Nr1lvTFGGg==
X-CSE-MsgGUID: X7DUNHWvTAGeWbqS6xJNLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20706519"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 23:37:02 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 23:37:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 23:37:01 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.3) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 23:37:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fUmU5o+E4kguKpkQcwmZKJTeYpu75SVIeA++plXRa9EDUavAQptB0FyA35AqAU2eG69rJh9E8qGXDPzFy6iAmHHklGDvlK9ZPoTOGekjPHRoXSyWfWvCfdXFB+GnNG4UnlXAyrwO+OEHljbFu/XclnpuIb5cCja4oliaxYmLzcDVsEzdOwx0Cp5B8o8GR82M+aK0g4ljIoyoWzR7RT85QNkhMIGsnmAAHkzQJcx7ikGV4Oqz7gn0FZMw8ExWM1PhSaw71Jn5FJft7fN+M6TlDiPCaN6aZih8jNZb68PYlysxo6ccsF+tWlrPSmha8OCP3CtfADYm5GHmseCZ1ABQTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7iSrUaSYIt0khHXwfzCiy6q2WUjrYqtl8ocf8xFUFyE=;
 b=J2+BPe81q78PjXhe5+hJhnbnzOl8NXP23ZAmVodG3UfQbmvfG4zQElqeGyyir5aO5EG+LEkZsHaynBKc0c/fhJEN0C6JPaubder7QV/s/pQeJuhW2EsRdFqWu5xCm//iwTcSPqpieLDVSGpKNrxTvrdvdlur3EKdZXZr4tIoA8WzJa6J64vCiaMlzu9EhVzMSdDF/Uy3UxCBP3Qibv3WRv9O6D67dR1fioZJZD3A5AqVONgtKnlcJyVrKdtHXrtQhN8udubhjm07JqFSTuew964rgJou+G2Kxe9iE8+ENJSCbznqkwjlQWQ00z/8U3HNB0rbbMLUL8ot5dC45mabZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by CH3PR11MB616647.namprd11.prod.outlook.com (2603:10b6:610:365::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 07:36:58 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 07:36:58 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v8 09/19] drm/i915/dp: Account for the symbol TG in the
 MST BW calculations
Thread-Topic: [PATCH v8 09/19] drm/i915/dp: Account for the symbol TG in the
 MST BW calculations
Thread-Index: AQHdk4V/M98VGBr/VkKQNkL2hXMjyLdr6jwAgAe8JFA=
Date: Tue, 29 Dec 2026 07:36:58 +0000
Message-ID: <SJ0PR11MB5039EAB41BB7B87C421481DFBA21A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-9-c193173c6215@intel.com>
 <sashiko-outbox-287134@kernel.org>
In-Reply-To: <sashiko-outbox-287134@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|CH3PR11MB616647:EE_
x-ms-office365-filtering-correlation-id: 7a2f90bc-9f45-406c-30b3-08df657e851d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|1800799024|23010399003|366016|11063799006|56012099006|4143699003|6133799003|3023799007|38070700021|22082099003|18002099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: RY/wOJO3yRDJj+y55M+82TDBFh2ZISiM3WOar7tjvz/sJhB0ehmSE/Y0FnQfOEQiN5Dh7eyBPXXpc8xnhxr5c81vz9Uc4bNFI8kP4GTTWbY23ARjgx5eS92F4CCy5Q9845t9rFQfQ4DE03X73lnA7UK6kSjgYx+06C5z8pqyc9WkJ3okA6TiZybe7fdW5BNJKACGnHIqdIxVyb782jyUS72EV0mVoUAy0qhQo8SmMLPuASg44UdAzv4rBTclmfUNiyLHmrqkGVJviEoPv9x1YB5JnMQp8AKwbiFGjZU7ZCIyy6ZeLwSRnmgBeDwVWqP6RDMv2JufypwDxPiAkFk30TV+BoecBLixnwOlSaYUQxciOp8fQarE5gLyhiqXfUwzxkgahplzs3+PtlGqnIzyBxHsVtbBh1Ew+98YV1eSehGmk9xUPSKHZp/YXCmesG7fPjlu0FkzWOa7kYnJVfqis4H+bxienpHKMEps3cChIp1RLdxwJKpcX36uZPbpnsNjbKncwUwY13HBKopPzngLSf2Sy5I/l+00FVJwIa1Fd5/dgmcpzpCS65mKYQaKaYWxz+20cd7OKiqfB/ORo5jKj/VgXqCBG7f6X5c0ah+wWO4HnzfhHCsR0ipbK+iM2523dcR/J1/M5sew+2Z6wYVKRoA2hCnYeN2d74rJyxXMVo9y4saH2GIMeQknDQisVM7mmDZaD+1xv/rxjo8NllCOGi7GXgjUEUP6ZarfAqEsbTM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(38070700021)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dHpyYk9DUDFPRmZ5aVM2MW42QmpnS2ticEc1N1VFeWxlU0R4d0NrK2xNZHhE?=
 =?utf-8?B?SkM4WThaQlI4N0ZDRWZWR0VPNUljRmYyaFRhS3NzQ3hEM0R4dWExRm9aeWlV?=
 =?utf-8?B?V0t4STJRQkNlcnVVRERKTWRRc2R5N09UNWRwbEs0MTkrenB3Q0ZueUxrTzlQ?=
 =?utf-8?B?VWhsdTVGNkU3TDdncDBIbWNYNGNxNlI4QTl1UGFidUZ6S3dpNW5MaTMxampr?=
 =?utf-8?B?T0dtZEhRNnNFWkxFaXJ5WHd5dVRZS2trcjB1b01iWVdSNlpOTG5zdTFaVmN1?=
 =?utf-8?B?a1ZueER6QUErc2ROUk4vNHlscGZGUitLOVFnYnFiV2RiVU5FOGNBZGFubkxu?=
 =?utf-8?B?OEplSlhlNENleDdDZExSeWxyM0tFZ0gxVi8zbGJFNVZ1ZHNwenQ1R2ErZ0g4?=
 =?utf-8?B?SGRyRWs1WnBLbjQzNzA4TEFqQjJ2WkNORmc5SFBlWTR0MHRSUXlaOXkzSVNj?=
 =?utf-8?B?OWlPZ3doeldUVEJHOGJMVm93NXoxRk5JQ1RSckFqYXNVb2o3dDk3MHMybklh?=
 =?utf-8?B?VWdqc3dKV0t0TlppV1VhWktXVlJ0eHRCZWRiVmE3aS9IM0c0OHpqKzR4RzNv?=
 =?utf-8?B?TTFPZ2hmdCtRODdrSXc4SHI3V01aRm5KNzBWSnpFRmRaUVdmN2ZZMDBoS212?=
 =?utf-8?B?ZldRcktnK3JUQjZtZElHV1ZqU2tCUlVPQklPSlZwMjdxcS9xTkZ2ODI4Tmdj?=
 =?utf-8?B?Ulp6RHVPamx1S1FYbklNQ1hUNS9JYkRnbWozWmt2bFE1cllDTG05cStOU051?=
 =?utf-8?B?YTZmenZBS0srSVdsb0lXblRyR204UlhwQmhVRmZzdEN6VWFGRGNDSFlmSnN4?=
 =?utf-8?B?c0FkYXZTR2NIOWpxUk5mQitXUE9EQ0pIemVMUmhmZW5tNW1CRWtKUmhOOXM1?=
 =?utf-8?B?NUNSRkR5eGpLcVE2ZjJvd2xvSURHZzlrUG16WnpzUnB4Y0Noem1ZU29mczM3?=
 =?utf-8?B?UWt3YU9rRjlURWFXK0RrVmoyQWFSMTZrZTZyQUxGL251VjRaZWtLWXdyN3dG?=
 =?utf-8?B?Q3BQTjVMMldkSkVwUzE5REgzK01rUktxOEcrdUY3SzBoTGhheGtHb2o4NEtU?=
 =?utf-8?B?OHdxYk5zSGtpZlBFbmY3clJ6anVzaldLRml2b1F1aE95STExNnBDazNKcjN1?=
 =?utf-8?B?RTRIY3RqcXhJOTliTW1WcjRZMHFpdjFnR2ZPckM0Wng1MFJ2Ymo0RFFObzEr?=
 =?utf-8?B?Mkg5Tnc4MGp3VncwUWNZSTdoSHVTQzVGM1lNbW9Pc2FZU08yQkpzeVYrYWhW?=
 =?utf-8?B?RTg1alVFcGpNN2IrS3d5ZmFJenVLSzhPeXBqcjlSZE5VVDhwaWlpOENqQTFi?=
 =?utf-8?B?RzZCZzRZTk1YcmFhdHU0bTY1Y21YQjFhUGtxOGFhMTFjaVUyRlF1TC9vWUFN?=
 =?utf-8?B?ZFp6VXJKWEg5UnhWaDVXYXU3NmZCS1hFYkVsKzZFVEpuYjZpaXlJNVcrcjRl?=
 =?utf-8?B?QmJ4OVArRXZRK3BkR05hRGlOa3dla2tTZGQxTmJ2NDkwL0FNRU4ycmx4ZzdE?=
 =?utf-8?B?REY3aGVTRkxvQlJScnFSRmJXRGhHWm43MUpGZmhXTGtzRmlETjZJdmN4WEh3?=
 =?utf-8?B?eGFwVUVxTEZSL3RKMnZ4Z1d1REJ6TkhESW5adnByOHdxaUFUODRFMWRJeUxK?=
 =?utf-8?B?SGpWMmdaMHg0aDVWRkVCL0QwVVhqVUQwcGV1c2ZSNGdNWTRUWDF5ZUpjMGQ2?=
 =?utf-8?B?aTlRNCtLNHNVVUtFTW5TMWZ1MTVSR0hqVkxTMzVReDFFaWtOZ3RLM0xxZTdm?=
 =?utf-8?B?SzI1YTVsUXphd2JoTVVnL2t1VFhoeXhORjNhenZ5VmVlZFIwWjdKMDIvNjJm?=
 =?utf-8?B?Q2pYMzZjWEV5STM1amVDWTAva1NQQk93T3RuTjNtdm1yRmJweXE5bTZnQ0Rt?=
 =?utf-8?B?OEJtdGpFaUZsRVViNjBIWXQzdkpDc1VLMUF1R25LeE5JY2VMN0ZQRFZnTVRF?=
 =?utf-8?B?Vi96SnVzYmtlZ0RQcGlvMDZ0WkRqR0ZnQ2o3d1BiUzNuM3BBUGFvRVZUNnlo?=
 =?utf-8?B?RWUycDJuYTBjeTNaSmtGVDR5U24vRWwzcTZLWlJLWHhkOUpHdW9McllXK2lh?=
 =?utf-8?B?YWRHV1hMOTY2L09LaThseXBEcFlsRUpPdGJNdWJxdE5kMG9VOGhMVy9VQUxB?=
 =?utf-8?B?ekQrdnpjRUJPQWVBWnRRNEhkTS96QTVuZVZKL3htLzdLMFRPZlNSbkxNMnV3?=
 =?utf-8?B?cks2NnV5UnV3dXNyYXcvajZSbUdZc01mdExEeU9NNW5mTEdEandJR2FBZWpa?=
 =?utf-8?B?b2RLNzhPZzYxN1hxUkpKSHdybnVCTGloSEkwc3lkQnNhWEhZQXhGZ2dqeDhQ?=
 =?utf-8?B?aUZPMGl2aHcxbmluNi8wbzVlcmtyTnNud25nVTRVRzcrNkpodlJWZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: KIavy8FPoH2wMl++TgSwwg8UGY7J94uOtNw8Agitp83M6qbno2C0ODXJWcVB9X6PRETvewEwYhBfSDVsrMHOuCo40naPK0dSLoSaF4Pq8Z17wwkPwy58sqH8exZRF5IUzSRo5ED+A1Z9TlwVprF6Z+GKex9IaUWkbI8LextZ5fdUZNtCGSJilqGX2KVs6qORdQjDzCqBtgKquGos3pLxindpj/bLElAiZKZpF3KRYeUmE4GZ19JODO7LIGZqI4umQPAi/NyGiBx9pVrJ/wQyEH18p4dDb8QiUFv+8VECtpA6wMupONc1EF3rvLmdbIH9TPBpP//jVbA1ZUOk8rmtEQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a2f90bc-9f45-406c-30b3-08df657e851d
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 07:36:58.3226 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: u0NSoIGy9NDDkdgQOe1k76YVDQbmL4Dr3YtrbrqTsuuBKgmFSSwUxd38nC9et1bMliUxbMpPcWV9M/u6vPIEPw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB616647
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
MjQsIDIwMjYgMjo1NSBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjggMDkvMTldIGRybS9pOTE1L2RwOiBBY2NvdW50IGZvciB0aGUg
c3ltYm9sIFRHIGluIHRoZQ0KPiBNU1QgQlcgY2FsY3VsYXRpb25zDQo+IA0KPiBUaGFuayB5b3Ug
Zm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAzIHBvdGVudGlh
bCBpc3N1ZXMgdG8NCj4gY29uc2lkZXI6DQo+IC0gW01lZGl1bV0gZHJtL2k5MTUvZHA6IGRhdGFf
bSB0cnVuY2F0aW9uIHdyYXBzIFRVIGluDQo+ICAgaW50ZWxfZHBfbXRwX3R1X2NvbXB1dGVfY29u
ZmlnKCkNCj4gLSBbTG93XSBkcm0vaTkxNS9kcDogY29tbWl0IG1lc3NhZ2UgbWlzc3RhdGVzIGxv
Y2FsIGxpbmsgU1NDIG1hcmdpbg0KPiAgIGJlaGF2aW9yDQo+IC0gW0xvd10gZHJtL2k5MTUvZHA6
IHNpZ25lZCBsZWZ0LXNoaWZ0IG92ZXJmbG93IGluIGRmaXhlZF9jb25zdCgpIGZvcg0KPiAgIGxh
cmdlIE1TVCBQQk4NCj4gLS0NCj4gDQo+IGNvbW1pdCAwNzk4NjA1ODViZTNhNDVjZmNiZTQxNGJi
ZjA4NDI2MDRiYmJiMmI0DQo+IEF1dGhvcjogQXJ1biBSIE11cnRoeSA8YXJ1bi5yLm11cnRoeUBp
bnRlbC5jb20+DQo+IA0KPiBkcm0vaTkxNS9kcDogQWNjb3VudCBmb3IgdGhlIHN5bWJvbCBURyBp
biB0aGUgTVNUIEJXIGNhbGN1bGF0aW9ucw0KPiANCj4gVGhpcyBjb21taXQgdXBkYXRlcyBNU1Qg
YmFuZHdpZHRoIGFuZCBUVSBjYWxjdWxhdGlvbnMgdG8gdXNlIHRoZSBzeW1ib2wNCj4gYmFzZWQg
dGltaW5nIGdlbmVyYXRvciBlZmZlY3RpdmUgYnBwIGFuZCBvdmVyaGVhZCwgdXNlcyBjcnRjX2Ns
b2NrIGFuZA0KPiBjcnRjX2hkaXNwbGF5IGZvciBEU0Mgc2xpY2UgY291bnQgbG9va3VwLCBhbmQg
d2lkZW5zIHRoZSBQQk4gY2FsY3VsYXRpb24gdG8gNjQNCj4gYml0cy4NCj4gDQo+ID4gVXNlIHRo
ZSBzYW1lIFNTQyBtYXJnaW4gZm9yIHRoZSBsb2NhbCBsaW5rIGFzIGZvciB0aGUgcGF5bG9hZCwg
YXMgdGhlDQo+ID4gRGF0YSBNL04gaGFzIHRvIGZpdCB3aXRoIHRoZSBTU0Mgc3ByZWFkIHRvby4N
Cj4gDQo+IFtTZXZlcml0eTogTG93XQ0KPiBJcyB0aGlzIGRlc2NyaXB0aW9uIGFjY3VyYXRlIGZv
ciB0aGUgbG9jYWwgbGluaz8NCj4gDQpSZXBocmFzZWQNCg0KPiBJbiBpbnRlbF9kcF9tdHBfdHVf
Y29tcHV0ZV9jb25maWcoKSwgdGhlIGxvY2FsIGxpbmsgY2FsbHMNCj4gaW50ZWxfZHBfbXN0X2J3
X3BhcmFtcygpIHdpdGggc3NjID0gZmFsc2UsIHdoaWxlIHRoZSByZW1vdGUgcGF5bG9hZCBwYXNz
ZXMNCj4gc3NjID0gdHJ1ZS4NCj4gDQo+IE9uIHRoZSBzeW1ib2wgVEcgcGF0aCwgaW50ZWxfZHBf
c3ltYm9sX3RnX2J3X3BhcmFtcygpIG9ubHkgYWRkcw0KPiBEUk1fRFBfQldfT1ZFUkhFQURfU1ND
X1JFRl9DTEsgd2hlbg0KPiBpbnRlbF9kcF9zeW1ib2xfdGdfc3NjX2FsbG93ZWQoaW50ZWxfZHAp
IGlzIHRydWUuICBXaGVuIGxvY2FsIFNTQyBpcyBkaXNhbGxvd2VkDQo+IChvciB3aXRob3V0IHN5
bWJvbCBURyksIHRoZSBsb2NhbCBsaW5rIG9taXRzIHRoZSBTU0MgbWFyZ2luLg0KPiANCj4gPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcF9tc3QuYw0K
PiA+IGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcF9tc3QuYw0KPiA+IGlu
ZGV4IGM4NWIwNjBhMWRhZDcuLmY0MGUyZjNkMWY2ZGQgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVy
cy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcF9tc3QuYw0KPiA+ICsrKyBiL2RyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHBfbXN0LmMNCj4gDQo+IFsgLi4uIF0NCj4gDQo+
ID4gQEAgLTM0MCwyMSArMzgwLDM2IEBAIGludCBpbnRlbF9kcF9tdHBfdHVfY29tcHV0ZV9jb25m
aWcoc3RydWN0DQo+IGludGVsX2F0b21pY19zdGF0ZSAqc3RhdGUsDQo+ID4gIAkJCWludGVsX2Rw
X291dHB1dF9mb3JtYXRfbGlua19icHBfeDE2KGNydGNfc3RhdGUtDQo+ID5vdXRwdXRfZm9ybWF0
LA0KPiA+DQo+IGZ4cF9xNF90b19pbnQoYnBwX3gxNikpOw0KPiA+DQo+ID4gLQkJbG9jYWxfYndf
b3ZlcmhlYWQgPSBpbnRlbF9kcF9tc3RfYndfb3ZlcmhlYWQoY3J0Y19zdGF0ZSwNCj4gPiAtCQkJ
CQkJCSAgICAgZmFsc2UsDQo+IGRzY19zbGljZV9jb3VudCwgbGlua19icHBfeDE2KTsNCj4gPiAr
CQkvKg0KPiA+ICsJCSAqIFdpdGggdGhlIHN5bWJvbCBiYXNlZCB0aW1pbmcgZ2VuZXJhdG9yIHRo
ZSBCVyBpcyBjYWxjdWxhdGVkDQo+ID4gKwkJICogZnJvbSB0aGUgZWZmZWN0aXZlIGJwcCBvZiB0
aGUgTEwgc3ltYm9sIHRpbWluZ3MsIGFuZCB0aGUNCj4gPiArCQkgKiBjYW5kaWRhdGUgaXMgcmVq
ZWN0ZWQgaWYgdGhlc2UgZG9uJ3QgZml0IHRoZSB0aW1pbmcgZ2VuZXJhdG9yLg0KPiA+ICsJCSAq
Lw0KPiA+ICsJCXJldCA9IGludGVsX2RwX21zdF9id19wYXJhbXMoaW50ZWxfZHAsIGNvbm5lY3Rv
ciwgY3J0Y19zdGF0ZSwNCj4gZmFsc2UsDQo+ID4gKwkJCQkJICAgICBkc2Nfc2xpY2VfY291bnQs
IGxpbmtfYnBwX3gxNiwNCj4gPiArCQkJCQkgICAgICZsb2NhbF9id19icHBfeDE2LA0KPiAmbG9j
YWxfYndfb3ZlcmhlYWQpOw0KPiA+ICsJCWlmIChyZXQpIHsNCj4gPiArCQkJZHJtX2RiZ19rbXMo
ZGlzcGxheS0+ZHJtLA0KPiA+ICsJCQkJICAgICJMTCBzeW1ib2wgdGltaW5ncyBkb24ndCBmaXQg
d2l0aCBicHAgIg0KPiBGWFBfUTRfRk1UICJcbiIsDQo+ID4gKwkJCQkgICAgRlhQX1E0X0FSR1Mo
YnBwX3gxNikpOw0KPiA+ICsJCQljb250aW51ZTsNCj4gPiArCQl9DQo+ID4NCj4gPiAgCQlpbnRl
bF9kcF9tc3RfY29tcHV0ZV9tX24oY3J0Y19zdGF0ZSwNCj4gPiAgCQkJCQkgbG9jYWxfYndfb3Zl
cmhlYWQsDQo+ID4gLQkJCQkJIGxpbmtfYnBwX3gxNiwNCj4gPiArCQkJCQkgbG9jYWxfYndfYnBw
X3gxNiwNCj4gPiAgCQkJCQkgJmNydGNfc3RhdGUtPmRwX21fbik7DQo+IA0KPiBbU2V2ZXJpdHk6
IE1lZGl1bV0NCj4gQ2FuIHBhc3NpbmcgYSBsYXJnZSBsb2NhbF9id19icHBfeDE2IHRvIGludGVs
X2RwX21zdF9jb21wdXRlX21fbigpDQo+IHRydW5jYXRlIGRhdGFfbSBhbmQgd3JhcCBkcF9tX24u
dHUgYmVsb3cgNjQ/DQo+IA0KPiBpbnRlbF9kcF9zeW1ib2xfdGdfYndfcGFyYW1zKCkgYWxsb3dz
IGVmZmVjdGl2ZSBicHAgdmFsdWVzIHVwIHRvIFUxNl9NQVgsDQo+IGFuZCBpbnRlbF9kcF9tdHBf
dHVfY29tcHV0ZV9jb25maWcoKSBwYXNzZXMgaXQgdG8gY29tcHV0ZV9tX24oKSB3aXRob3V0DQo+
IGNoZWNraW5nIHRoYXQgdGhlIGVmZmVjdGl2ZSBkYXRhIHJhdGUgZml0cyB0aGUgbGluay4gIFdp
dGggY29uc3RhbnRfbiA9DQo+IDB4ODAwMDAwMCwgY29tcHV0ZV9tX24oKSB0cnVuY2F0ZXMgdTMy
ICpyZXRfbSB3aGVuIGRhdGFfbSA+PSAzMiAqDQo+IGRhdGFfbi4NCj4NCg0KIFJlamVjdCBpZiBl
ZmYgZGF0YSByYXRlIGV4Y2VlZHMvb3ZlcmZsb3dzLg0KDQo+IFdpdGggYSB0aW55LWh0b3RhbCBt
b2RlIChlLmcuIGhkaXNwbGF5ID0gNCwgaHRvdGFsID0gNCkgYW5kIGhpZ2ggZG90Y2xvY2sgb24g
YSAxLQ0KPiBsYW5lIFVIQlIxMCBTU1QgRFNDIGxpbmssIGRzY19jb21wdXRlX2xpbmtfY29uZmln
KCkgcmVsaWVzIHNvbGVseSBvbiB0aGlzDQo+IGZ1bmN0aW9uIHRvIHJlamVjdCBpbnN1ZmZpY2ll
bnQgY29uZmlncy4gIFRoZSB3cmFwcGVkIGRwX21fbi50dSBwYXNzZXMgdHUgPD0gNjQsDQo+IGxh
dGVyIGhpdHRpbmcgZHJtX1dBUk4gaW4gaW50ZWxfZHBfY29tcHV0ZV9zeW1ib2xfdGcoKS4NCj4g
DQo+IENoZWNraW5nIHRoYXQgdGhlIGVmZmVjdGl2ZSBkYXRhIHJhdGUgZml0cyB0aGUgbGluayBk
YXRhIHJhdGUgYmVmb3JlIGNhbGxpbmcNCj4gaW50ZWxfZHBfbXN0X2NvbXB1dGVfbV9uKCkgd291
bGQgcHJldmVudCB0aGUgdHJ1bmNhdGlvbi4NCj4gDQo+IFsgLi4uIF0NCj4gDQo+ID4gQEAgLTM3
MSw3ICs0MjYsNyBAQCBpbnQgaW50ZWxfZHBfbXRwX3R1X2NvbXB1dGVfY29uZmlnKHN0cnVjdA0K
PiBpbnRlbF9hdG9taWNfc3RhdGUgKnN0YXRlLA0KPiA+ICAJCQkgKiBlbmFibGUgU1NDIG9uIHRo
ZSBjb3JyZXNwb25kaW5nIGxpbmsuDQo+ID4gIAkJCSAqLw0KPiA+ICAJCQlwYm4uZnVsbCA9DQo+
IGRmaXhlZF9jb25zdChpbnRlbF9kcF9tc3RfY2FsY19wYm4oYWRqdXN0ZWRfbW9kZS0+Y3J0Y19j
bG9jaywNCj4gPiAtDQo+IGxpbmtfYnBwX3gxNiwNCj4gPiArDQo+IHJlbW90ZV9id19icHBfeDE2
LA0KPiA+DQo+IHJlbW90ZV9id19vdmVyaGVhZCkpOw0KPiA+ICAJCQlyZW1vdGVfdHUgPSBESVZf
Uk9VTkRfVVAocGJuLmZ1bGwsIG1zdF9zdGF0ZS0NCj4gPnBibl9kaXYuZnVsbCk7DQo+IA0KPiBb
U2V2ZXJpdHk6IExvd10NCj4gQ2FuIGludGVsX2RwX21zdF9jYWxjX3BibigpIHJldHVybiBhIFBC
TiBsYXJnZSBlbm91Z2ggdG8gb3ZlcmZsb3cgdGhlIHNpZ25lZA0KPiBsZWZ0IHNoaWZ0IGluIGRm
aXhlZF9jb25zdCgpPw0KPiANCj4gQWx0aG91Z2ggaW50ZWxfZHBfbXN0X2NhbGNfcGJuKCkgbm93
IHdpZGVucyB0aGUgaW50ZXJtZWRpYXRlIG11bHRpcGxpY2F0aW9uDQo+IHRvIDY0IGJpdHMgZm9y
IGxhcmdlIHJlbW90ZV9id19icHBfeDE2LCBpdHMgc2lnbmVkIGludCByZXN1bHQgaXMgc3RpbGwg
cGFzc2VkIHRvDQo+IGRmaXhlZF9jb25zdCgpLCB3aGljaCBzaGlmdHMgc2lnbmVkIGludCBsZWZ0
IGJ5DQo+IDEyIGJlZm9yZSBjYXN0aW5nIHRvIHUzMi4NCj4gDQo+IE9uIERJU1BMQVlfVkVSID49
IDM1IHdpdGggYSAyLXBpcGUgM0QgZnJhbWUtcGFja2luZyBtb2RlLCB0aW55IGh0b3RhbCwgYW5k
IGENCj4gRFAgY29tcGxpYW5jZSAxMiBicGMgb3ZlcnJpZGUsIFBCTiBjYW4gcmVhY2ggNjAwLDY4
OSAoPj0gMl4xOSksIHRyaWdnZXJpbmcNCj4gVUJTQU4gc2lnbmVkLXNoaWZ0IG92ZXJmbG93OyBv
biBmdXR1cmUgcGxhdGZvcm1zIHdpdGggUEJOID49IDJeMjAsDQo+IGRmaXhlZF9jb25zdCgpIHdv
dWxkIHNpbGVudGx5IHRydW5jYXRlIHVwcGVyIGJpdHMgYW5kIHdyYXAgcGJuLmZ1bGwuDQo+IA0K
T2sNCg0KVGhhbmtzIGFuZCBSZWdhcmRzLA0KQXJ1biBSIE11cnRoeQ0KLS0tLS0tLS0tLS0tLS0t
LS0tLQ0K
