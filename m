Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87890606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C3UxNr0V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE74310E2C3;
	Fri, 11 Dec 2026 13:46:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D893D10E308;
 Fri, 11 Dec 2026 13:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796996805; x=1828532805;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=2QZe8WyVS0+ceahM0iI319bHGftl8Va7cL7302vaOrQ=;
 b=C3UxNr0VLDW2WsWq5sLYM2RMC5sEOMiK8bjaFKHXDuErH9lp2AQHepU8
 k/NEgb5RUeDA3lCuJBzEr9WrinoeOJuM05kx0Y1sp5XFwh1TtAUTZbWgf
 K+jePldh14aJK/ou8QhnTCgDhIiMB8oUqa9yCKAsW0CDVDDKRyAMgZBfQ
 SdDnt6Kj5Qg9E0ZwuEGSSfiPtwVmHDc6t9WCc+04T1LArTDt+G3ZfiSxY
 MgogMW1MJqmszbNPqAyd6gUyKE4vl3NZsFSMpqgP8v4AibIM2tohngbrW
 TnvE4QZYTI4XQDePheRjV6ntQBhEmv17BD1TNm1lLYyu4GDQ4+muQJTeK Q==;
X-CSE-ConnectionGUID: N2OE1qs8T/2hwB2Vy4MhKg==
X-CSE-MsgGUID: qheTBSiVSd6GWYvI56Coew==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5942992"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5942992"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 05:46:44 -0800
X-CSE-ConnectionGUID: /WBW9D7EQ0ajAOOsKlii8A==
X-CSE-MsgGUID: pxw7d5EsQj6S25G3xrmQng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16070963"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 05:46:45 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 05:46:43 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 05:46:43 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.12) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 05:46:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tc+zXOQlEk39bZgS97gC/yxY4FT+swMWbLtLlqcqnZmTbutSS04gKVrDR0iCpS1XMReWofuUiRiL7wbjwnyluvUrhwVa+P6Lyjy2nEfKrFe+cv6PKm0OvTx+PRIQq9ifAHHI37lowPOolQ0xvaTpZ56XZinNYOnUnKh8FpNlSuqPnZHHCkZAkXXGLAcxcbzHq+d5T6HZZ6CtTnwGskulNZSymE7p4HaTBTKFTgsH3BET5H1vimYnRj+Yzbv3cdo4FQvfpAAW3ZETr4h3XS0ZrT0MGSIMbzdMIe8P7uRiTzg8IakM2z2w32csrhjyeZoNpp6DGFR6S/TX1ljTc9aF3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2QZe8WyVS0+ceahM0iI319bHGftl8Va7cL7302vaOrQ=;
 b=mm7JtQaUdQzv0iE+Mn461Yd9o0P6DQ7jzh2n94AhsKFt8+z3Re7sBeol5R3YxzWNVOzSDItFNiAcJoCDTJuzTDFcbY2zEiI0vy6aAYeICkR/0mEncWqAL9N1egZR9EevCaPgh5ny2TOMLqiZP7ubAiiMQN/luPQ1DO9wsz933r1zKVWK1rGq30Pc6QcRxPhCorUAr6eD6QfYUaGWDmgK668zSftVrYoduH3VNmrA7RUA4euKIb4FzwF3z8Q6wV4eA1QjAg2TwX7m1s/hiy0u0SMSkqMblLgfKxkacevofilXMHjKz4eZI4LBh7P8CZVveai/HRK2KGWENH+IRMpj9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA0PR11MB7790.namprd11.prod.outlook.com (2603:10b6:208:403::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 13:46:40 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 13:46:39 +0000
From: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>
To: "joonas.lahtinen@linux.intel.com" <joonas.lahtinen@linux.intel.com>,
 "tursulin@ursulin.net" <tursulin@ursulin.net>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "simona@ffwll.ch" <simona@ffwll.ch>, "christian.koenig@amd.com"
 <christian.koenig@amd.com>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "Brost, Matthew" <matthew.brost@intel.com>, "Romanick, Ian D"
 <ian.d.romanick@intel.com>, "Ceraolo Spurio, Daniele"
 <daniele.ceraolospurio@intel.com>, "andi.shyti@kernel.org"
 <andi.shyti@kernel.org>, "thomas.hellstrom@linux.intel.com"
 <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH 0/3] drm/i915: Fix silent request watchdog cancellation
Thread-Topic: [PATCH 0/3] drm/i915: Fix silent request watchdog cancellation
Thread-Index: AQHdiOD+2tzUlx/jLkqOxTScgWezVLdXjbMAgAAbJACAADF9AA==
Date: Fri, 11 Dec 2026 13:46:39 +0000
Message-ID: <d08e822c1f8400f8ee31a55821894b398e7413d2.camel@intel.com>
References: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
 <8a9fca7c-1f20-4ede-b1f6-f12a0177f022@ursulin.net>
 <179698617024.91948.11345040314442737388@jlahtine-mobl>
In-Reply-To: <179698617024.91948.11345040314442737388@jlahtine-mobl>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.60.2 (3.60.2-3.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR11MB5990:EE_|IA0PR11MB7790:EE_
x-ms-office365-filtering-correlation-id: a3bd01b3-391c-4101-abfd-08df578d2ee0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022105027099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: ysfNLP7IELdmnAsicEpc4A3PzGru71rg0W+9h/LieEgqIa8bZ3VzbTtT0pdng1utuMjuom8Vs1x8Z9MyQiVmJ76FrILS2ufCm3WGpCSEJ6zsP7QSe31uyWrPVue6HCk+6ButYScos+L0IES/1csWAptGX4RX9D3E0ijgctnTube2BYKC7DZda1+vHWIEi4/p3dlmHSBEu8IKxdEnkjIgnLOvxLqFa7DErwA4XxiXAtyExZif3JNWSLzTYNgcitia6vQkAKm4ROJeOgtXiUNiBT5Wfr6r+LG9rIfompRox1pnwPFYM6YCuNtzkApq8834PHH4FfKH7luQkxyZBBiBp5gdn33RhXAal3VqeDh29D760rlWqhKoRnk1lvjrroQKEaWN2LbVymZXhANCJ//5gNNHPxidEaCJhyqiVidxU7E/IMGrf5YpB63ZPqyeu6sLX8MVO9JJXWhWeUoz4VwiCVBBhLoIYhmi2O4F2QktunhPiTX8kZxOcvE7juzUP86v+9QGHsLK9PgYdvfFKyU/OW3b7BaqQnc5p+tuRM89SNjEIwQxOZLrlzjlzN5lVu122AUjc5QVXZ0/nt35Or8Bj+wB3mZCVglVwrGIfDCzFv8G2xTeHGz7Woa2ObFeUoQk2irt5CZkEqnq6X+NvkEMaNZ7nSOpfsYpZwKmQ3khByNT039VqwT9JfQiphk1MzwO0LmAB6VDw6Z/ztBxwmKTtWBpimnv0utJZ2op9pfbh1w=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?STlpUlh4aW9tS080dnpPK1F3M2phUUZocllGZHNJSitQd1E5ZnIrYWF6MkNu?=
 =?utf-8?B?cHF0blZuVTU2MzVpc3Z6endXNEhQMHNMaGhvZ214cFMyWWtvU1NNWENobWFW?=
 =?utf-8?B?RjVtcFZscUVzNHM5TkZpeWF0RzkySjk0UjMxcE4wR3phSVU5R3drUFZGdFBm?=
 =?utf-8?B?L0c5VHRjeUVZeWFYWVFzSUtOQ2ROaGV1ZHVXdGQ5NFFrMnhNOUtCalcwSHd5?=
 =?utf-8?B?ZytkRUpWLzBIb1hOb3J6dTJLSy9lb3JtUFpyTzZPUllWZEF5ZC94VkRsNy9h?=
 =?utf-8?B?UkJpZEZJQ29obU4yR2FFZE5xQWs0NGpZVGFoZnRzQ0ptQ3QweGdrQ2NKMW1h?=
 =?utf-8?B?Rkt1NUpBVmtKSnJEMkt1S3B0Z004aUV0MTJsdFlxYnVHaVp4WTJVRU1KU25v?=
 =?utf-8?B?Y3FKa0hna3JpQUJ4bWZRM1ZoakpxcXdFNU5IWG1KN2pHcVJObHJDdEI1YUla?=
 =?utf-8?B?dUk2MU8rUXhvZnY4UjRuTFRYSlg1Mit6RzdIWWRYd1NrNFI0alBvdzBGN0M1?=
 =?utf-8?B?K3NpWjJyN2lXNVRiOUUrTVFkT2g2cWo4M0U1dHpUUXhFblh3Nm5PQVNRQlJu?=
 =?utf-8?B?djRhU3BIYlhocTNhR2xMN1kxYXhaalQ4MGc1R096Z055OVpnaExuSlZIcmUr?=
 =?utf-8?B?TFllRFF2L0ZpNk1jVzlUK2dNNVhnSlZSTllIUUh5SWR3dGMyZG1XQ3cyZ2tz?=
 =?utf-8?B?WkIxODh2Tzc5Y0NiUjd0MG1hV3JmUHVSeFM5NHR4NTJEV3BsTko3TlRrQ3hk?=
 =?utf-8?B?bUV1REEySGllZVFLakwrODRtalE0QzhTN0prMmMraG1MdmI4aTRnQTIrdy94?=
 =?utf-8?B?RUlEbEJMRzdSVmtzWFV4MWpjeG9IcE5tVGFhWTExZnM4WlBDQWxQNVUzMVNs?=
 =?utf-8?B?Z0hnTUEvMUR3UWdLM3k5cGFPaWpTZDV1KzdEa2tjZU12MFVGZ0FTRkYyUVI3?=
 =?utf-8?B?MStHVWlQNEJYOTUwRmpaL0NMR0szaVpUelI0VFQzbnI1VHUrWW8wcGtLNWZv?=
 =?utf-8?B?dngzc3R5QmZMLzdBTWk2YlgzRWNMN3ZRckFVcExZUHRPTmMyVmoza0JGa2hD?=
 =?utf-8?B?SDQ5M2JwQXdZR0ZqeWUvR1grRjVuUE82VDBDQmhrNExFMzlYREJtdzlsR3Nt?=
 =?utf-8?B?d2VnL2hPVm56eGo3Q2RsbytOOXNXYzZ6WkozTTVPNWtwVzRzNzZpeUpNQ1JD?=
 =?utf-8?B?YVErSVlvYjJXZmttT1RCWGZnaXBNM1o2K3lORVpjWmdibjBnZjN3L1NwdTVI?=
 =?utf-8?B?L3RXbVQrZlRuamd3ZTZUeWplRmhTK1hpZ09ueHdZYnJyOFJBck81WXNuS2U4?=
 =?utf-8?B?Vys3YUo3MHlaVy9LRUUveXRPUzBnSUZvN1R2VmxLeEpib01vMGloNWpuRGpR?=
 =?utf-8?B?UjNHUUl6MXN0Q055T3Bud3ZPdDFkYkExMllkZGJoMnJPZmFDQVJub2JmOWJv?=
 =?utf-8?B?d1FFKzdHRnNaQnkvTFRUcFpKVHNGZ0lOeEE0N3NqTjc0b2ZNSDJzVU40Rnox?=
 =?utf-8?B?SkR6NXhvOVo0cHRaZHJXZk1oUS8rcjJaWmlKNno1bGN4dnIzRDlxNjdGVkcx?=
 =?utf-8?B?T2lzb2o0T2Z3TXB6K1k2bEgvcXNvWUtwU21ZMVF0ZFZ2NzZGbmIxVzdiN20x?=
 =?utf-8?B?SXk4TDlSNlZyWmRCUVYxUEJ2VFp3emdJWWQ2dWxZNmlBZEdUMUcva1NIMDN4?=
 =?utf-8?B?ZFRBbzFLQVZpQmVjRW5CaEpkNWY2YmFRZUprS2NiMUhmc1BUK2ZlRk41UDYz?=
 =?utf-8?B?Z1QyU1dYNTJTSkU5WWNTR0ZlYUltaHUyaTlYb1JWWFRGb3hEOXJXRkwwWUhV?=
 =?utf-8?B?Q0x4QlNRVkxORXRLK2IrWGl5RDl1ZWpRTnRJalhwbXZYWDh5MmlHejVtbHV4?=
 =?utf-8?B?dUVBV1ViWTFhajNZL00xeFROMWk1T055V2c2WEpUeU5QUkpnaUoxSUlhbmdZ?=
 =?utf-8?B?M3JDNjdTUWZVOW5TYnhPK09DQ1NRSE9RcGNlSi9sV3VDTVhiUTFwTGU5N1VX?=
 =?utf-8?B?bWRRb0xQUFZVNE9Bc1NnWmVDSUo5N2hTdjcrRk5md3pTR0NiSWw4NlZMSmIr?=
 =?utf-8?B?SzNyUkpQRVJIV0c3cTRvRWVreUFCSy9uYUdpSStSRU9RLy9LL29UdjBEbldC?=
 =?utf-8?B?MG83aUVSdERrM2NJLzRVdXhVamk1dTBOVnVsZm4yYXQvakNsMjVEU0N2SkJS?=
 =?utf-8?B?ZWtCZDNFTENPYWlNRTlLV2E2U0V4cXdhdHE0WGs3RjFOR09Fd0hQaGJTZTVP?=
 =?utf-8?B?enZSRFZmRTBZS1EzTzRyQXNTUzkzcmY3RTIvTzRrQVEyOXY4OHQzNm1BRTVS?=
 =?utf-8?B?UWN2b3VwWUZCZUFnSW1oREROMTE5LytBemtka25XRVJHSGhLTiszUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <BD6F205DA64AD542968408965B95F610@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: mZwwi+JQtpjA/wjTzxGjK70BXnMR4aDzA8BxI1XdXWi8rObbhNKN9+8cv6Jhz4k6cEdZJGjsToLuawsez3eD7BhQIXLBPMj5Ud+8mTgZ5xSMfKvQ1NC3HiYG3tFzXjmfwiCvHevJ2lavTPJOzcd/fwwqJAWJkMS40Edh+MrTDCGaGuD260fC3cqiyxgid7r1+AEHKYun8M8l+BlD/TKWwCgxGr/p0pkP30LFuUFUpumP92mdDXC3DVQ7o+bKa+5a92sQXYt7FpB/tjV74PGBk/eIsXi9UjGWJ6G2ZUmgC46SEiI2HQubPXTJJahS2btayJv2w/DaHY0r865to6JTdw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a3bd01b3-391c-4101-abfd-08df578d2ee0
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 13:46:39.8187 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yn1mc0dnNVNoAbtD4UYBq6q6gXS/vHA8pmTQo01a+pHZP4FFkfn59ogqbbq8hnBpIoU36IuepWFbxHvEEco4Qw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7790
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAyMDI2LTEyLTExIGF0IDEyOjQ5ICswMjAwLCBKb29uYXMgTGFodGluZW4gd3JvdGU6
DQo+IFF1b3RpbmcgVHZydGtvIFVyc3VsaW4gKDIwMjYtMTItMTEgMTE6MTI6MjIpDQo+ID4gT24g
MTAvMTIvMjAyNiAxOTo1OSwgUm9kcmlnbyBWaXZpIHdyb3RlOg0KPiA+ID4gVGhlIGk5MTUgcmVx
dWVzdCB3YXRjaGRvZyAoMjAgcyBkZWZhdWx0KSBoYXMgdHdvIHByb2JsZW1zIHRoYXQNCj4gPiA+
IGJyZWFrDQo+ID4gPiBsb25nIFZ1bGthbiBjb21wdXRlLCBlLmcuIGxsYW1hLmNwcCBvbiBERzIs
IEFETCBhbmQgTVRMOg0KPiA+ID4gDQo+ID4gPiAxLiBBIGNhbmNlbGxlZCByZXF1ZXN0IHJlY29y
ZHMgbm8gcmVzZXQuIEFOViByZXR1cm5zIFZLX1NVQ0NFU1MNCj4gPiA+IGFuZA0KPiA+ID4gwqDC
oMKgIGFwcHMgc2lsZW50bHkgZ2V0IHdyb25nIHJlc3VsdHMuDQo+ID4gPiAyLiBUaW1lIHNwZW50
IHF1ZXVlZCBjb3VudHMuIFNob3J0IHJlcXVlc3RzIHF1ZXVlZCBiZWhpbmQgb3RoZXJzDQo+ID4g
PiBnZXQNCj4gPiA+IMKgwqDCoCBjYW5jZWxsZWQsIHdoaWxlIHhlIG9ubHkgY291bnRzIHRpbWUg
c3BlbnQgcnVubmluZy4NCj4gPiANCj4gPiBZZXMsIGFuZCBlOGRiYjU2NmIzMzggdGhhdCBpcyBy
ZWZlcmVuY2VkIGluIHBhdGNoIDEgcmVjb3JkZWQgdGhhdCBJDQo+ID4gd2FzIA0KPiA+IHJhaXNp
bmcgdGhpcyBpc3N1ZSBmcm9tIHRoZSBzdGFydCwgYnV0IHdlIHN0aWxsIGhhZCB0byBkbyBpdCBs
aWtlDQo+ID4gaXQgd2FzIA0KPiA+IGRvbmUuIDooIEllLiB0aWUgaXQgdG8gZG1hLWZlbmNlIGxp
ZmV0aW1lIGFuZCBub3QgdGhlIGFjdHVhbA0KPiA+IGV4ZWN1dGlvbi4NCj4gDQo+IEluZGVlZCwg
dGhlIGNvbmNsdXNpb24gd2FzIHRoYXQgaXQgbmVlZHMgdG8gYmUgdGllZCB0byB3YWxsIGNsb2Nr
DQo+IHRpbWUNCj4gYW5kIG5vIGFtb3VudCBvZiBjb3VudGVyIGFyZ3VtZW50cyBjaGFuZ2VkIHRo
YXQuDQo+IA0KPiBJZiB5b3Ugb25seSBjb3VudCB0aGUgcnVubmluZyB0aW1lLCB5b3UnbGwgZWZm
ZWN0aXZlbHkgaW50cm9kdWNlDQo+IHVuYm91bmRlZCBkZXBlbmRlbmN5IGZvciBjb21wbGV0aW9u
IHRpbWUgdGltZSBmb3IgdGhlIGRtYS1mZW5jZXMNCj4gYW5kIHRoZW4gaW5kaXJlY3RseSB0byBj
b3JlIE1NLg0KDQpXZWxsLCBJIGFncmVlIHRoYXQgZmVuY2VzIG11c3Qgc3RheSBib3VuZGVkLiBC
dXQgdGhlIGNvbnRyYWN0IGl0c2VsZg0KZG9lc24ndCByZXF1aXJlIHRoYXQgYm91bmQgdG8gYmUg
d2FsbCBjbG9jayBmcm9tIHN1Ym1pc3Npb24uDQpUaGlzIHdhcyBhbiBpOTE1IGRlY2lzaW9uLg0K
DQoiDQpEcml2ZXJzIG1heSBoYXZlIGRpZmZlcmVudCBpZGVhcyBvZiB3aGF0IGNvbXBsZXRpb24g
d2l0aGluIGENCnJlYXNvbmFibGUgdGltZSBtZWFucy4gU29tZSBoYW5nIHJlY292ZXJ5IGNvZGUg
dXNlcyBhIGZpeGVkIHRpbWVvdXQsDQpvdGhlcnMgYSBtaXggYmV0d2VlbiBvYnNlcnZpbmcgZm9y
d2FyZCBwcm9ncmVzcyBhbmQgaW5jcmVhc2luZ2x5DQpzdHJpY3QgdGltZW91dHMuDQoiDQoNCllv
dSdyZSByaWdodCB0aGF0IHBhdGNoIDMgYXMgcG9zdGVkIHJlLWFybXMgYSBxdWV1ZWQgcmVxdWVz
dCB3aXRob3V0DQpsaW1pdC4gSSd2ZSBmaXhlZCB0aGF0IGZvciB2MiwgYWZ0ZXIgdGhlIFNhc2hp
a28gcmV2aWV3LCBhbmQgaXQgbm93IGlzDQp0aGF0IHNlY29uZCBraW5kOg0KDQotIEEgcnVubmlu
ZyByZXF1ZXN0IGlzIHN0aWxsIGNhbmNlbGxlZCAyMCBzIGFmdGVyIGl0IHN0YXJ0ZWQuDQotIEEg
cXVldWVkIHJlcXVlc3QgaXMgb25seSByZS1hcm1lZCB3aGlsZSB0aGUgcmVxdWVzdCBhaGVhZCBv
ZiBpdCBvbg0KdGhlDQogIHNhbWUgdGltZWxpbmUgaXMgc3RpbGwgcnVubmluZy4gT25jZSB0aGF0
IG9uZSBpcyBkb25lLCBhIHJlcXVlc3QgdGhhdA0KICBzdGlsbCBoYXNuJ3Qgc3RhcnRlZCBpcyBj
YW5jZWxsZWQsIGFzIHRvZGF5Lg0KDQp2MiBpcyBoZXJlLCBiZWZvcmUgSSBwb3N0IGl0Og0KaHR0
cHM6Ly9naXRodWIuY29tL3JvZHJpZ292aXZpL2xpbnV4L2NvbW1pdHMvaTkxNS13YXRjaGRvZy12
Mg0KDQpTbyBldmVyeSBmZW5jZSBrZWVwcyBtYWtpbmcgcHJvZ3Jlc3Mgb3IgZ2V0cyBjYW5jZWxs
ZWQsIHdpdGggbm8NCmRlcGVuZGVuY3kgb24gdXNlcnNwYWNlIG9yIG9uIGFueXRoaW5nIG91dHNp
ZGUgdGhlIHF1ZXVlLg0KDQpUaGlzIGlzIGFsc28gd2hhdCBldmVyeSBkcm1fc2NoZWQgZHJpdmVy
IGRvZXMgdG9kYXkgKGFtZGdwdSwgbm91dmVhdSwNCnBhbmZyb3N0LCBhbmQgeGUgZm9yIGRtYS1m
ZW5jZSBxdWV1ZXMpOiB0aGUgdGltZW91dCBzdGFydHMgd2hlbiB0aGUgam9iDQpyZWFjaGVzIHRo
ZSBIVyBhbmQgcmVzdGFydHMgYXMgZWFjaCBqb2IgY29tcGxldGVzLiB4ZSBhZGRpdGlvbmFsbHkN
CmNoZWNrcyB0aGUgam9iJ3MgcnVubmluZyB0aW1lIGFuZCByZS1hcm1zIChjaGVja190aW1lb3V0
KCkgaW4NCnhlX2d1Y19zdWJtaXQuYykuDQoNCklmIHdhbGwgY2xvY2sgZnJvbSBzdWJtaXNzaW9u
IHJlYWxseSBpcyBhIGhhcmQgcnVsZSBiZXlvbmQgaTkxNSwgSSdkDQpsaWtlIHRvIGhlYXIgU2lt
YSBhbmQgQ2hyaXN0aWFuIG9uIGl0LCBzaW5jZSB0aGVuIHRoZSBkcm1fc2NoZWQgZHJpdmVycw0K
YW5kIHhlIGhhdmUgdGhlIHNhbWUgcHJvYmxlbS4NCg0KPiAgVGhpcyBpcyBiZWNhdXNlIGhvbGRp
bmcgY29yZSBNTSBsb2Nrcw0KPiBhbmQgd2FpdGluZyBmb3IgZG1hLWZlbmNlcyB3YXMgZGVlbWVk
IGFuIE9LIHVzZS1jYXNlIHRvIHNpbXBsaWZ5DQo+IGNvZGUuDQo+IA0KPiBTbyB3ZSdyZSBub3Qg
Z29pbmcgdG8gcmV2aXNpdCB0aGF0IGRpc2N1c3Npb24uIFRoZSBLY29uZmlnIG9wdGlvbnMNCj4g
YW5kDQo+IG1vZHBhcmFtcyBhcmUgdGhlcmUgdG8gYWxsb3cgb25lIHRvIGJ1aWxkIGFuZCBydW4g
YSBrZXJuZWwgdGhhdCdsbCBiZQ0KPiBkaXNhYmxpbmcgdGhlIGxpbWl0YXRpb25zIGJ1dCBtb3Zp
bmcgdGhlIG93bmVyc2hpcCBvZiBlbnN1cmluZw0KPiBmb3J3YXJkDQo+IHByb2dyZXNzIHRvIHRo
ZSB1c2VyLg0KDQpOb25lIG9mIHRoZSBvcHRpb25zIHdlIGhhdmUgbm93IGFjdHVhbGx5IG1ha2Vz
IHRoaXMgd29yayBmb3IgdXNlcnM6IHRoZQ0KbW9kcGFyYW0gbmVlZHMgcm9vdCBhbmQgYSByZWJv
b3QsIGFuZCBhc2tpbmcgZXZlcnkgYXBwIHRvIHRocm90dGxlDQppdHNlbGYgaGFzbid0IHdvcmtl
ZCBlaXRoZXIuIERHMiB1c2VycyBzdGF5IG9uIGk5MTUsIHNvIGxsYW1hLmNwcCBhbmQNCmZyaWVu
ZHMgZWl0aGVyIGdldCBnYXJiYWdlIHRvZGF5IG9yLCB3aXRoIHBhdGNoIDEgb25seSwgYSBkZXZp
Y2UgbG9zdC4NCg0KQnR3LCBwYXRjaCAxIGRvZXNuJ3QgdG91Y2ggYW55IG9mIGRtYS1mZW5jZSBy
dWxlcywgaXQgb25seSBzdG9wcyB0aGUNCnNpbGVudCBjb3JydXB0aW9uLCBzbyBJJ2QgbGlrZSB0
byBnZXQgaXQgaW4gcmVnYXJkbGVzcy4NCg0KVGhhbmtzLA0KUm9kcmlnby4NCg0KPiANCj4gPiBJ
dCBjb3VsZCBiZSB0aGF0IGNoYW5naW5nIHRoaXMgcmVxdWlyZXMgcmV2aXNpdGluZyB0aGUgdG9w
IGxldmVsIA0KPiA+IERSTS9kbWEtZmVuY2UgZGlzY3Vzc2lvbi4gU291bmRzIGxpa2UgeGUgaXMg
YWxyZWFkeSBub3QgY29tcGxpYW50DQo+ID4gd2l0aCANCj4gPiB0aGUgcnVsZXMgbWFuZGF0ZWQg
YmFjayBpbiBsYXRlIDIwMjAvZWFybHkgMjAyMT8NCj4gDQo+IEkgaG9wZSB0aGlzIGlzIGFkZHJl
c3NlZCBieSBmNzg0NzUwYzY3MGYgKCJkcm0veGUvaHdfZW5naW5lX2dyb3VwOg0KPiBJbnRyb2R1
Y2UgeGVfaHdfZW5naW5lX2dyb3VwIikgYW5kIHRoZSBjb3VudGluZyBvZiBydW5uaW5nIHRpbWUg
b25seQ0KPiBhcHBsaWVzIHRvIGZhdWx0IG1vZGUgY29udGV4dHMuIEFkZGVkIFRob21hcyB0byBj
aGltZSBpbi4NCj4gDQo+IEZvciBkbWEtZmVuY2Ugc3VibWlzc2lvbnMgaXQgZGVmaW5pdGVseSBu
ZWVkcyB0byBiZSB0aGUgc2FtZSB3YWxsDQo+IGNsb2NrIHRpbWUgdGltZW91dCBhcyBmb3Igb3Ro
ZXIgZHJpdmVycy4NCj4gDQo+IFJlZ2FyZHMsIEpvb25hcw0K
