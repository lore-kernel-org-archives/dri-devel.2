Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A70FC606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 04:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RBuSy9AS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1FF310E408;
	Thu, 24 Dec 2026 04:42:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3B5110E109;
 Thu, 24 Dec 2026 04:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798087333; x=1829623333;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=ZM5eKCVRtculWg+KznobCDPnPCdsRGS4QtAV5pN4UM4=;
 b=RBuSy9ASBJznp6WS2Spsd7pb4x019BYosZJyxZKTqQVrhV5c3c39WFb+
 SU3Wr0E87ejHtOwlv5bUHt9W3CaUEShjdI6OSyisY8Bei38D5oXj2vpHn
 gpWXd8b8gjObBdfQCd43CFhoKjhyFnGXEANPQhiMHEZ+LFxRu4zwO0YlG
 rJcOYsDdf6NPVZIuOt0Qh2pw25RDupUnzZttpsSPVYcYO1a8IXUwFC/Jb
 CKSPoXaWA+7FeJRYZ27EYxmGntDHkc0Od9n0+zExDfv8uOxG1fqfizheh
 SxWIoi7E9a/RYiEBdAcXCBDuxmRwTXszjhzcrtB/xXB/sgAD4x5i7jopr w==;
X-CSE-ConnectionGUID: g/OuvZdPSyO2g0TTmAz7uA==
X-CSE-MsgGUID: ComkIJj6T5u0GOsDm/vznQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7217942"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7217942"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 20:42:12 -0800
X-CSE-ConnectionGUID: 0Pbqgx9YSMGyTDqo9OsN8Q==
X-CSE-MsgGUID: w8iRIqYrSSeESvg2NreEsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="16087087"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 20:42:12 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 20:42:10 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 20:42:10 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.50) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 20:42:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ibJ+CzzAQhgU6D6QoG5yKReZjn2MDy/yj+yEbhDbn7O9qri98Kr681j2+jgVNoMJ8I37IErqHSLstVxVkMsJTegRFj/BZG6EAj0Xg6vTgu6zMMH1maJzAZuafaebkYrGdvxE+JbeQvs1VtFKJ46ZgWi5N7+anGy8cdw2cosV0zT1++tzXJwW1UXzuJXIHcZ0mXX+RAC5KCn2dVsK9TV8tCS4v/O4ZfqW3LY2qL04STQ1AoDSx1tG4jxc2AbSwdF6fdV1ZaR9TQ51rNXPElPHXA3zn8sx0423IIEpBZChXrsEwnG8n9ydxcc/oeC71WzQQu1kPGjU9n4rovsv26LScQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZM5eKCVRtculWg+KznobCDPnPCdsRGS4QtAV5pN4UM4=;
 b=b500ESSL55YXLtgy1yIiYvgPWsAcohdy6hq34MPNDsCInY0GGjoN6gf5mEDc+FwJ3TXLeK2wXdAXJHCSOHo4jAIupZALsp5qZtXGiSYc0cH6abnwNnxP73vIAOfdRgYyWmsnQtz8iD698eevsTNslH2XuVX2syzQdH602BzBrS4gYL7ZO+igP5u3hQwyfpFTvh1ZPjZw6QToKZT+tbgFD3K8EjfNRIKGIfy0INoSqqR/+mDGF+3P1424Ahi0JWa6vJxtGJBSefdgUNRjMc2twc3dj4ihn7dGqm1aqWRrf5iu57QrCaulkFPdtWtfvUSw8UpLRjJPdR9yXNLCyL6Wtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by PH0PR11MB5062.namprd11.prod.outlook.com (2603:10b6:510:3e::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 04:42:00 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 04:42:00 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v7 09/13] drm/i915/dp: Select the symbol TG Data M/N
 matching the active PLL
Thread-Topic: [PATCH v7 09/13] drm/i915/dp: Select the symbol TG Data M/N
 matching the active PLL
Thread-Index: AQHdiH6LA93X6PlHHEClLQhlHJm9jbdV9IaAgBW7rTA=
Date: Thu, 24 Dec 2026 04:42:00 +0000
Message-ID: <SJ0PR11MB503983FEFAF93B49BB303C6EBA26A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
 <20261210-vlk-64036-dp-symbol-tg-v7-9-3565f5ad9bf3@intel.com>
 <sashiko-outbox-260562@kernel.org>
In-Reply-To: <sashiko-outbox-260562@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|PH0PR11MB5062:EE_
x-ms-office365-filtering-correlation-id: 458c04de-1ed9-40d9-e771-08df61783fa1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899002|1800799024|23010399003|366016|376014|18002099003|38070700021|22082099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261026140227099003|261022105027099003|261021121427099003|261026121527099003|261022075727099003|261102123227099003|261028144727099003|261009221227099003|6133799003|4143699003|56012099006|11063799006|261009223027099003;
x-microsoft-antispam-message-info: q+K4+z0fjv328tDOR2X4R7r0LBMDGCf5hTi68qDylc+onl0U1Kj0I+oruwyzmZshxN0tr1GkUNWysykdfDxH50I62je44squT/bVoT2nfmWRARczGU+JtGumn9HeGyzJX8aeUFNVcKhzWBOGj/KC4Tko8uS+251vae5rWb7pe0+ixJOg5Xh7KS0SsfgMfiZtbDFnS1bYXAExwON6ipbMXKvEqgpDgniLOhRpfcJDcBHXQFvPi6b0sbTdSCfuIJAp2bUkB3n3dJPpwwAcI1qy9naA2TIcSnmJ20JskxQnnYeScauzHtDo7VCnostqAYQELxyEcHgCb4tHcLucMTHXD97PMJZat0bg6KvWBMFOKh1KQSPCdq7SBLTbG93HY5D07AGIRq59xnAijX9R8GrlkL8+QTgHLZlmEf68wueBisCAL1fTUomfScEchGyN+/cvqmWmWTqHbPGbLPNWtAr6KHPEs1pwx8m5PtFVXaUGX0jpdSKiBfgVKy5Uc/8uGXLW99UCDqwenNtEPmFu8LQV7Nmol31pvT0OO4IWketnbRR5Dc2mE8L3bJrmHB18sryXpnBIE7ClB2BrtJO31z5sYr4PN3xd4W8yIhG0Zwuatqjh6ZC4fOnex1E2eWxNbqt+jXQNwUyv/1nxCfXC5uvgaDKXU0pdGkJL/YPjn/fNTOo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899002)(1800799024)(23010399003)(366016)(376014)(18002099003)(38070700021)(22082099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261022075727099003)(261102123227099003)(261028144727099003)(261009221227099003)(6133799003)(4143699003)(56012099006)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OWNaSnhKT2J6TkxMc2dKKzBMN1RQd0FIRHFKd3BNWENMeERrdnM2bDhvS3dj?=
 =?utf-8?B?RHdwQWRkc1VGV0RsMks1WW1FYW1hVEdzcXNXSWhtM0wyWXpWV1VCVUgzUjdr?=
 =?utf-8?B?T0RvZ0ZxYk9qanpHSkQ4T01NRWw1NERRQk95ejdrV0l1Zk9vNHc0VGVOSWVr?=
 =?utf-8?B?TUhnVEw2RXl2YXJaYkxXajRFQzZpbUhpcDd5SHRJTmhmUFN6Z21sN21nZGND?=
 =?utf-8?B?NlZCekt1MHV5aUFWSUpiSS9Va2NXMVdwQThOUmVveTk3S3NXRmEyaUp4SmF4?=
 =?utf-8?B?Yi83QThTR3ZocnpTRXg2ODFDekZUNGJzZzJFbis3RnBRZVpBOFRYRFpLOGcx?=
 =?utf-8?B?WHFiT29ReGpmQ1d0SDd2Z3p2eEVtY3I2OGh2T2ZMYjFUQ1RCdE5MSHQ0ZDhP?=
 =?utf-8?B?OC83K3gwZi9RVVVPRDA4ODBPaXNERER6RVE1dzU0TUVyZWp5elNXbzBXVldz?=
 =?utf-8?B?QmtCNjFKVWtER0pQb1JtOWhRWURLcTJhM2lUVmFGYk45U0xFUmFmOERRSjFS?=
 =?utf-8?B?Z0cvSUl0ZENxcFljMGJMMkFlbmFUS0ZibnEwN2QrbkRCTWdUdFhTVk5Ga2FQ?=
 =?utf-8?B?bWRaajh4WWJiaVUzdHp3cStjQ1hJWjBKZGdXMHFsb2VqR2p6djZiNngvZk9U?=
 =?utf-8?B?eGEwR0I0d1cyUUFWaDRLYUR6c0RjVlMwM3BLeU4rWk9MWmF5QjI0SVlDaDlv?=
 =?utf-8?B?MUp0STlTamM1VEU5TnZLaDlvQUIzT3Q0Tkx1SWZJd1doemJyb2RTRDlmd0s4?=
 =?utf-8?B?VzU0WGRrSGFoOUJia3NUMXJhM29kVThuL2trelhnYXhYemdEYU9NQnFWL2M1?=
 =?utf-8?B?cVlWd3R4czRlY0RPTUl3RGx3cUEza2l6b1ZIZHdLbXZ2RlFoMXQxTjFZUkd2?=
 =?utf-8?B?Q0dFUFF2Rkp0SmxXaS9sOG9mWUYrdWk2VXB4S2pEeFVjOWFGWEZMaEpFZkZJ?=
 =?utf-8?B?Qml1dTVJblhKdGRFYndMYTlBYTlQUC9wZWV6bGRPMzcyaVVlSzdzdHYrTFg2?=
 =?utf-8?B?VUd4TjF5anVHWW9RekRDVUtwNW91Y3hlTDVBUWVXSi81WURqWkdFaDlYRlht?=
 =?utf-8?B?M1gvVGZCNU4yWEFhS1pmNVAxL0hGWnhQYTBqMWg5RXVmY0hQRXZvRU1FK25E?=
 =?utf-8?B?Z3FLTWtBYkRlbEQ0MmFlbzBrVHJFUTgvUmF6S2tTeUphNHM2aU1KQ0N4VEti?=
 =?utf-8?B?TkZtZzhpN1ZOd1M2ZXZuUEQwUThoSTRWMTlPcXJFZzk2Yy9ua1Y1LzNkYzNw?=
 =?utf-8?B?TGtPeng3SnFwVytDdmsrQUtVKy8yajgxWVJ3c1BxWXNieHRxTnlvV1pkTlF3?=
 =?utf-8?B?OFNPbktEeFkwOUlMcWNEbGtjZSs1RGdvaTJ6NHQwWGlpY1RDRlFBcHFhVzVl?=
 =?utf-8?B?K0lWeGY3UU82d0kwbFNpVXlPZy8xcTlGTVIvdHp4Y1p1bGVhaGdRVGtGYjNQ?=
 =?utf-8?B?bzFaUkdtb3VGRDBaYmZEK3EzeEh1TjVLSFY2bVZtZVJmVWFVdjY2WXNURGxi?=
 =?utf-8?B?bkJGeDArZ0JST0RPRWZsaE9NeFBOcWlTYURJRWhOZ0JMNTlsYmhadmdiMm5k?=
 =?utf-8?B?eEY3QWdzRjRWaTk2ZWZ5ckI1WXJhdGMwUUdvSzBsQUJ6T3lxWFBodEhMWkRx?=
 =?utf-8?B?ODZJUFFrUUJSaFowTjk4empyanhWMzdkMDN3WHFBRWIybWNMTldmaGFPUUJt?=
 =?utf-8?B?dEJaRHFZcHhvZ1hrQ3ZtRjg2bEJxQXpUNmJFNUc1dmQwRlFyOHJxcUhZbWRY?=
 =?utf-8?B?bEFtQlJHZGF5SjJxdm90dXVKYWNBelpNb1ZScXNzZUw0cDk4YlBOczJ4SnNv?=
 =?utf-8?B?ZjRLaTNHdlI5dFRHNEZEMURnclBaUmhMUzZyUWduSStDbU9xYnY5WkhUNFFG?=
 =?utf-8?B?NHhodGV3MmRDR2RwSnFVajBJK3JkU0VaUlY2Z1g3cDdkUTcrQ29LT0doL2VX?=
 =?utf-8?B?RFBrY051RWlmTmkrb0dGTklnREE5MmcrM1Z5ZTkrSVpSQk5XV0VxMUZNa1lq?=
 =?utf-8?B?R2FIbmNUdm9FZWZYV2R5UHU3T0Y1SXVlZFRNMnBMNS8zL25GUUY4N01POThx?=
 =?utf-8?B?djhManpWZENFdE5tZ2Y5WnJvUkx2RTl5dm9lTGVyYytLZ3IybXBzT1VUUUp6?=
 =?utf-8?B?QkZUK2FLR3BaWWZEVHZBNkprcnNhaG40ZlVuZ0czanNlaXdHS2JvME1ZVmc2?=
 =?utf-8?B?dzZudUNuQXVjZTFPeVQwVkxRcE5DckZWQVppNWhUTXBvbUdwNmtZWjNYQ2Fl?=
 =?utf-8?B?aXpHYitSNlRlN0xTc0FzRGRPelVybk8yVUdacnhCa3E3ZWtrVXlkMGErSnR4?=
 =?utf-8?B?MjJ4STZqWWtORHNGZC9IL0VwVG42RU9xT1lKcmJWQU5xY3dkdTAvZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: NFoppuOflQCWd//86OzogmRr5g8FvPqaQTEXBnzR3Nfl8dXzAFDaqCU67yjvDRDbN3vjvIcfTIY46247l/RLKhu7Ae8cElXzwdHu0jIa6xc3H7O2lzAuqlr9bWL21v6MDo/FLX9KFHGwzXlua9kppV/4HzCwTBb5bhE/ykz5yVo2vpUXBnIFfa1rmZqrKdO+ahLutm8hXPeT5yNUJUcmuOGG/wpdFVWKi5ZC1ott6pL4gejouO2IF8R5x5Tr7u/D0hOvxk+vNWamI2uOs/VFYxlzVgtNOKDlafxEOVxGgJ4XkLd3r8HF1CqjlGCWss/JMKkurdszE5iAFIE7rTryTQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 458c04de-1ed9-40d9-e771-08df61783fa1
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 04:42:00.0886 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: t2Oah1SdiSoVgWOA/EArQvLnRyi5XpPpn1m7aL0zSRz4oiPUyRvji9J2b41u7DsDYQp8GLOw75gK4VEwhy3CEQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5062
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

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBzYXNoaWtvLWJvdEBrZXJuZWwu
b3JnIDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPg0KPiBTZW50OiBUaHVyc2RheSwgRGVjZW1iZXIg
MTAsIDIwMjYgMjoxNSBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjcgMDkvMTNdIGRybS9pOTE1L2RwOiBTZWxlY3QgdGhlIHN5bWJv
bCBURyBEYXRhIE0vTg0KPiBtYXRjaGluZyB0aGUgYWN0aXZlIFBMTA0KPiANCj4gVGhhbmsgeW91
IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMiBwb3RlbnRp
YWwgaXNzdWVzIHRvDQo+IGNvbnNpZGVyOg0KPiAtIFtNZWRpdW1dIGRybS9pOTE1L2RwOiBzdGFs
ZSBkcF9zeW1ib2xfdGcgRGF0YSBNL04gaW4NCj4gICBpbnRlbF9lbmNvZGVyc191cGRhdGVfcHJl
cGFyZSgpDQo+IC0gW01lZGl1bV0gZHJtL2k5MTUvZHA6IHVubG9ja2VkIGRwX3N5bWJvbF90ZyBN
L04gbXV0YXRpb24gaW4NCj4gICBpY2xfc2V0X2FjdGl2ZV9wb3J0X2RwbGwoKQ0KPiAtLQ0KPiAN
Cj4gY29tbWl0IDgwOWQwYmQ1NjRlYTc0NDQyNjIzNjFlMGMxMzBhZDkwMTNiM2JkMzkNCj4gQXV0
aG9yOiBBcnVuIFIgTXVydGh5IDxhcnVuLnIubXVydGh5QGludGVsLmNvbT4NCj4gDQo+IGRybS9p
OTE1L2RwOiBTZWxlY3QgdGhlIHN5bWJvbCBURyBEYXRhIE0vTiBtYXRjaGluZyB0aGUgYWN0aXZl
IFBMTA0KPiANCj4gVGhpcyBjb21taXQgYWRkcyBhbiAuaXNfc3NjX2VuYWJsZWQgRFBMTCBtYW5h
Z2VyIGhvb2sgKGltcGxlbWVudGVkIGZvcg0KPiB4ZTNwbHBkKSBhbmQgY2FsbHMgaW50ZWxfZHBf
c3ltYm9sX3RnX3NlbGVjdF9tbigpIGZyb20NCj4gaWNsX3NldF9hY3RpdmVfcG9ydF9kcGxsKCkg
dG8gc2VsZWN0IHRoZSBEUCBzeW1ib2wgdGltaW5nIGdlbmVyYXRvciBEYXRhIE0vTg0KPiB2YWx1
ZXMgbWF0Y2hpbmcgdGhlIGFjdGl2ZSBQTEwncyBTU0Mgc3RhdGUuDQo+IA0KPiA+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwbGxfbWdyLmMNCj4gPiBi
L2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHBsbF9tZ3IuYw0KPiA+IGluZGV4
IGIyOGZhNDc4NWM2MGEuLmI5OWNmNDFjMjY0NmIgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9n
cHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcGxsX21nci5jDQo+ID4gKysrIGIvZHJpdmVycy9n
cHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcGxsX21nci5jDQo+IA0KPiBbIC4uLiBdDQo+IA0K
PiA+IEBAIC0zMzEzLDYgKzMzMTUsOSBAQCB2b2lkIGljbF9zZXRfYWN0aXZlX3BvcnRfZHBsbChz
dHJ1Y3QNCj4gPiBpbnRlbF9jcnRjX3N0YXRlICpjcnRjX3N0YXRlLA0KPiA+DQo+ID4gIAljcnRj
X3N0YXRlLT5pbnRlbF9kcGxsID0gcG9ydF9kcGxsLT5wbGw7DQo+ID4gIAljcnRjX3N0YXRlLT5k
cGxsX2h3X3N0YXRlID0gcG9ydF9kcGxsLT5od19zdGF0ZTsNCj4gPiArDQo+ID4gKwkvKiBUaGUg
RFAgc3ltYm9sIFRHIERhdGEgTS9OIGRlcGVuZHMgb24gaWYgdGhlIGFjdGl2ZSBQTEwgdXNlcyBT
U0MgKi8NCj4gPiArCWludGVsX2RwX3N5bWJvbF90Z19zZWxlY3RfbW4oY3J0Y19zdGF0ZSk7DQo+
ID4gIH0NCj4gDQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBEb2VzIGludGVsX2VuY29kZXJzX3Vw
ZGF0ZV9wcmVwYXJlKCkgYWxzbyBuZWVkIHRvIGNvcHkgZHBfc3ltYm9sX3RnLmRhdGFfbQ0KPiBh
bmQgZHBfc3ltYm9sX3RnLmRhdGFfbiBmcm9tIG9sZF9jcnRjX3N0YXRlPw0KPiANCmludGVsX2Vu
Y29kZXJzX3VwZGF0ZV9wcmVwYXJlKCkgYWxyZWFkeSBjb3BpZXMgaW50ZWxfZHBsbCBhbmQgZHBs
bF9od19zdGF0ZSwgYWRkZWQgZHBfc3ltYm9sX3RnLmRhdGFfbS9uIHRvIHRoaXMuDQoNCj4gaWNs
X3NldF9hY3RpdmVfcG9ydF9kcGxsKCkgbm93IHVwZGF0ZXMgRGF0YSBNL04gYXQgY29tbWl0IHRp
bWUgYWxvbmdzaWRlDQo+IGludGVsX2RwbGwgYW5kIGRwbGxfaHdfc3RhdGUsIHdoaWNoIGludGVs
X2VuY29kZXJzX3VwZGF0ZV9wcmVwYXJlKCkgY29waWVzDQo+IGZyb20gb2xkX2NydGNfc3RhdGUg
Zm9yIG5vbi1tb2Rlc2V0IGNvbW1pdHMgYXMgZml4ZWQgaW4gYTU5MzA4YTVmYjIzDQo+ICgiZHJt
L2k5MTU6IEZpeCBmYXN0c2V0cyBvbiBUeXBlQyBwb3J0cyBmb2xsb3dpbmcgYSBub24tYmxvY2tp
bmcgbW9kZXNldCIpLg0KPiANCj4gV2hlbiBhIG5vbi1ibG9ja2luZyBUeXBlLUMgbW9kZXNldCBz
d2l0Y2hlcyBiZXR3ZWVuIGFuIFNTQy1lbmFibGVkIExUIFBIWQ0KPiBQTEwgYW5kIGEgVEJUIFBM
TCBhZnRlciBhIGxhdGVyIGNvbW1pdCBkdXBsaWNhdGVzIHRoZSBwcmVsaW1pbmFyeSBzdGF0ZSwg
YSBmYXN0c2V0DQo+IHRyaWdnZXJzIGEgcGlwZSBzdGF0ZSBtaXNtYXRjaCB3YXJuaW5nIGluIHZl
cmlmeV9jcnRjX3N0YXRlKCksIGFuZCBhIHBsYW5lIGZsaXANCj4gbGVhdmVzIHN0YWxlIERhdGEg
TS9OIGluIGNydGMtPmJhc2Uuc3RhdGUuDQo+IA0KPiBDb3B5aW5nIGRhdGFfbSBhbmQgZGF0YV9u
IGZyb20gb2xkX2NydGNfc3RhdGUtPmRwX3N5bWJvbF90ZyBpbg0KPiBpbnRlbF9lbmNvZGVyc191
cGRhdGVfcHJlcGFyZSgpIGF2b2lkcyB0aGlzIHdpdGhvdXQgYnJlYWtpbmcgQklPUy1pbmhlcml0
ZWQNCj4gcmVhZG91dCBzdGF0ZXMgd2hvc2UgZHBfc3ltYm9sX3RnLm1uW10gYXJyYXkgaXMgemVy
b2VkLg0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+IENhbiBpbnRlbF9kcF9zeW1ib2xfdGdf
c2VsZWN0X21uKCkgcmFjZSB3aXRoIGEgY29uY3VycmVudCBhdG9taWMgY2hlY2sNCj4gZHVwbGlj
YXRpbmcgY3J0Yy0+YmFzZS5zdGF0ZT8NCj4gDQpUaGlzIGlzIGFuIGV4aXN0aW5nIGlzc3VlIGFu
ZCBub3QgaW50cm9kdWNlZCBpbiB0aGlzIHBhdGNoIHNlcmllcy4gQ2FuIHRoaXMgYmUgdGFrZW4g
b3V0c2lkZSB0aGUgcGF0Y2ggc2VyaWVzID8NCg0KVGhhbmtzIGFuZCBSZWdhcmRzLA0KQXJ1biBS
IE11cnRoeQ0KLS0tLS0tLS0tLS0tLS0tLS0tLS0NCg0KPiBEdXJpbmcgYSBub24tYmxvY2tpbmcg
bW9kZXNldCwgaW50ZWxfYXRvbWljX2NvbW1pdCgpIHN3YXBzIG5ld19jcnRjX3N0YXRlDQo+IGlu
dG8gY3J0Yy0+YmFzZS5zdGF0ZSwgcXVldWVzIHRoZSBjb21taXQgd29yaywgYW5kIGRyb3BzIGNy
dGMtPmJhc2UubXV0ZXguDQo+IFRoZSB3b3JrZXIgbGF0ZXIgY2FsbHMgaWNsX3NldF9hY3RpdmVf
cG9ydF9kcGxsKCkgd2l0aG91dCBjcnRjLT5iYXNlLm11dGV4IGFuZA0KPiB3cml0ZXMgYWxsIGZv
dXIgNjQtYml0IGRwX3N5bWJvbF90Zy5kYXRhX20vZGF0YV9uIGZpZWxkcyBpbi1wbGFjZToNCj4g
DQo+IGt3b3JrZXIgKENvbW1pdCBBKSAgICAgICAgICAgICAgICAgICBDUFUxIChDb21taXQgQikN
Cj4gaW50ZWxfYXRvbWljX2NvbW1pdF90YWlsKCkNCj4gICAuLi4NCj4gICBpY2xfc2V0X2FjdGl2
ZV9wb3J0X2RwbGwoKQ0KPiAgICAgaW50ZWxfZHBfc3ltYm9sX3RnX3NlbGVjdF9tbigpDQo+ICAg
ICAgIHRnLT5kYXRhX21bMF0gPSAuLi47DQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBkcm1fYXRvbWljX2dldF9jcnRjX3N0YXRlKCkNCj4gICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgaW50ZWxfY3J0Y19kdXBsaWNhdGVfc3RhdGUoKQ0KPiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGttZW1kdXAoY3J0Yy0+c3RhdGUs
IC4uLikgIDwtLSByYWNlDQo+ICAgICAgIHRnLT5kYXRhX25bMV0gPSAuLi47DQo+IA0KPiBCZWNh
dXNlIGRybV9hdG9taWNfZ2V0X2NydGNfc3RhdGUoKSBhbmQgaW50ZWxfYXRvbWljX2NoZWNrKCkg
ZG8gbm90IHdhaXQgZm9yDQo+IENvbW1pdCBBJ3MgaHdfZG9uZSwgYSBjb25jdXJyZW50IGlvY3Rs
IHN1Y2ggYXMNCj4gRFJNX01PREVfQVRPTUlDX1RFU1RfT05MWSBvciBhIGZhc3RzZXQgY2FuIHJl
YWQgYSB0b3JuIG1peCBvZiBTU0MtDQo+IGVuYWJsZWQgYW5kIFNTQy1kaXNhYmxlZCBEYXRhIE0v
TiB2YWx1ZXMsIGNhdXNpbmcgYSBLQ1NBTiBkYXRhIHJhY2Ugb3INCj4gc3B1cmlvdXMgZmFzdHNl
dCBmYWlsdXJlcy4NCj4gDQo+IC0tDQo+IFNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2Fz
aGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxMC12bGstNjQwMzYtZHAtDQo+IHN5bWJvbC10Zy12
Ny0wLTM1NjVmNWFkOWJmM0BpbnRlbC5jb20/cGFydD05DQo=
