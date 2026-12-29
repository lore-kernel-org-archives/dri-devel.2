Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC762606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TYTEPWwH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0CBE10F5EA;
	Tue, 29 Dec 2026 13:47:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 584F110F5AB;
 Tue, 29 Dec 2026 13:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798552072; x=1830088072;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=DB5oxfy2WYsg95C7JI2R/fLlo4u5iGt6k9XhHNWInLY=;
 b=TYTEPWwHRaEkBebz083Mwh1NqBNcRIH0j931tcDn0l9rQ5d0o2fblavY
 8ewe7Jkst+CqoIcqZgW4i57+K5OG15fOw3WhOJlXZJN5lhEpbmDn3+JVo
 r3tgA+0dHnHhrda9xR+G1sR7gxK7Rwp6bZ/+wpOlgXMzdP8hOTJktlesJ
 jGzmIuq20MeJUNHIXYfaJCoi7IHV1OVAD62+HduM1KhuhTTD2ovzEnT9O
 QC5j3MtNWfWlktuhZIj1ZLZbwmPi+FsgtZKI59/ekxp3kPcSYrpra7xXt
 czwcqnKFZgPayNO4vGNn114EYt7XnbruAIrMkD9QzjQMt25KVl74U/JAQ A==;
X-CSE-ConnectionGUID: ES8m8tNFT421jyqPt9pfDg==
X-CSE-MsgGUID: DJaD8q5TTJOSovNIA65JHw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7482800"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7482800"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 05:42:50 -0800
X-CSE-ConnectionGUID: 2W6bseO8RpeBMYqTFZtQ9g==
X-CSE-MsgGUID: LTzntJm+S1epClAqtcbGKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="12041030"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 05:42:51 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:42:49 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 05:42:49 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.70) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 05:42:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dabo1rdrpODi3UPxGnvw143PwqdW3njdt3FWReIqIrjAB+vE7czKkXZjoh5U5yVOVpmc1k17Cvl2aD4TWdycbdit5IPYl0j8+H5gR4h/LpV4Ly/2riYLF221uj/nnmemNlEb5Qag+vMD4VXFRD4XNk7QrMTu+X+41tSW488vg/4NmD7qxj3tkySFdHA12OwfMe5p3QYHzgBU+bgL7PCVJ2u3MdKjLjmuqkTlr4PDDTm7TmopQqINSY11b216DyV9lUTdSu9Tq3O/fKL6lYHV4BoEzKIFTL7KeyOEX8+NqqHsJni53T0VWRbL43PSVum4vc5mseYI1dIQRwH4Y/2YiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DB5oxfy2WYsg95C7JI2R/fLlo4u5iGt6k9XhHNWInLY=;
 b=iA9qXdqUG5oXWZ8ADzniyvgVGmCDuN8PsSkmoZ93axrf0YlR6DAr1l0s82xHoSJpvcKTUPwL2679pf2eZY3yEAmdm1dVw0DXzFWEwY5U2iR6d7WvGF9Q+uQyUTyMy/DtLTj3buyUtowTPM8u898crOK7ZXnjWd4gtlAM+V33m7iHtEeuFm8k7fNfT9elEVNecfraF/bFG7ZQqX9DIKl4BSJ+6RF6oVSN3//7QaHeJr8z/VKnitHTmGe8BRyJ3CicT5j7iY1Q/NG+AHgrgUeoEvSsXqcvxOceq/ObWWhMSZ3MrEFHGbS/F2lMLQ4uvPvvUuixBXhsjPG7Y7yuShEV0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by DS0PR11MB7803.namprd11.prod.outlook.com (2603:10b6:8:f5::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 13:42:45 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0779.007; Tue, 29 Dec 2026
 13:42:45 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v9 19/19] drm/i915/dp: Add a connector debugfs knob to
 disable the DP symbol TG
Thread-Topic: [PATCH v9 19/19] drm/i915/dp: Add a connector debugfs knob to
 disable the DP symbol TG
Thread-Index: AQHdl37pV+L4/04KgkSMelJpwnwbKbdz050AgAAwV4A=
Date: Tue, 29 Dec 2026 13:42:45 +0000
Message-ID: <SJ0PR11MB5039E047DDD97AFDB239C7E5BA21A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v9-19-b7226080d648@intel.com>
 <sashiko-outbox-291376@kernel.org>
In-Reply-To: <sashiko-outbox-291376@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|DS0PR11MB7803:EE_
x-ms-office365-filtering-correlation-id: 28fa3ad9-5277-42bb-63b6-08df65b19e88
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|18002099003|22082099003|38070700021|10067099003|261022105027099003|260925021911599003|260925021311599003|260925022911599003|261026121527099003|261022075727099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|4143699003|11063799006|56012099006|3023799007;
x-microsoft-antispam-message-info: yR58TD267grcmLYDmoufpMjZB9WkFIrzRRRcbNh/g0GZP4QgFYL8ztWOFOPFc9i5dfm2KnMzdztIeDo3EFKVqw4YqlXUJ9qPESbwJXG8j7G4CyxvyeaRQUwIM5YwYErE5odYh8v8BdVHQjY7J0oWNxEpCER9Mmes4gDjNjSDoBN4Q9Dr11I8dN5r99zS3/lW7mSSGwIW5jbuulEfo0CAqmOBXHi72zkROXyzZS46/UUnQUD6EsI0F/AKstDeVkDxp6kK1zeLZUwBGc4LSq7mxcuagMLhkmW+c2EzcPNQ78jjgkeS5s3psMCV9h+o7THD/HLTmLtvPxlvungrj8K9NSJY6uBhetUnveTVhLULTd87qeIo0S1fJ0TJnw2AlDdcforOXu2/LHcLeAIWfaKVcsLj+jW4f7I9eaQqRTpvLC3YJm3boTvFLkLAnNY0TGdq4Z/Bko0Ld65PVp1IJcwbVEpErER1dO83FNs7gnCrXFgElbvCa1GeoUw5OLPwGkf71CMqtkkKA7XkXX9B4A3uDQJkaH2asALAsUDh2fzKCl+agViDpKN4/Hbx5XuZWbB4dBOYd4VvSLE0Do/53wrF+eKffvPJeUW1wbA0oVOaYYjWInzyY6FyU0f3ZGEjHdtJfjQxrepeBG7sb7xf2G1+NHD6TTMErPuZ/ykPkHT+69w=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(260925021911599003)(260925021311599003)(260925022911599003)(261026121527099003)(261022075727099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?amdlK09Edk5CMTdGZDhrNVlveFdMV3NoT3g1T2ptdUR3a2ZSQWg3SmZtbzFi?=
 =?utf-8?B?eEI5eUlqVlpwb3QvTW42V2x3VEF0R3FnWXhKUjlic2ZTcmF0OHdlUUtXZFpP?=
 =?utf-8?B?My83bDJQTVZ1U2xkRVIzUXMxZ0RVMjhrU1BUckZoMmUrMndnZGs5MVRSMU4z?=
 =?utf-8?B?RmdYVFoyV05Ya0JZY3RWRnBzSngxNGFYTHphRE9aTjFVT3V2bHlWZHV4c0Ur?=
 =?utf-8?B?dm5WU00wVmZNb2tWQXBHdDNISy9GUXJ6T3pUNUhwME5HTlFwaDdmQ1ZwUlVJ?=
 =?utf-8?B?LzFlL20zQzJmTjZ1T0JPd2gzRDFQUEhOSys5bzFDS01SQkdKbmZ4cjZ1c01U?=
 =?utf-8?B?dVJxQzl1YkpsTmtkaXU4QzNNSUxjSk5kS1FNSnlpbjZUUEg1QjUrYnk3U2V2?=
 =?utf-8?B?Z012azVFQU0rWG9oQm5EQmt4dnY2MUlnYVpEdDZqTjhkZW54eW8xUmpmKzBw?=
 =?utf-8?B?SlAxM0xWVnVKTTJGdnpPRlp2OHFEcjh0dVNNN3dkS005RzBURXJ0Y2hiTExa?=
 =?utf-8?B?QytmUHoyZHJsaVhPWkpiM3pLSVRudFBGQmhuVS83aERmRDJIMVM5czJHbHVZ?=
 =?utf-8?B?VDM2K2h0YjRseFQ4YnpkakNGWHNPeFlZQXBHZnFIaEpkc2orZW5LbmVGNENH?=
 =?utf-8?B?N2VDYXBEYzFjRzRiWnovc2c1Qk5mMXlrUjdwOEk5U0FxQ0diUndic0JkbnJC?=
 =?utf-8?B?QmVoTWVsNTUrN3dSemF6WU1RZGwzT2pYcUF2YjVnZWFPK1Zpd3k1NWE4c3Vh?=
 =?utf-8?B?c3MremdWaEdFTUcvamZqYXRBT3BOdnhpeWVTdVV4SFRhZVI2ODBzTnd4TmFC?=
 =?utf-8?B?dkp1RGJ3SkY0bmxQZCt1ZXd1K0pZblFuQ21tTzdKaXdabmx2Y2R1ZVo4cHJt?=
 =?utf-8?B?L2o1L1VWNTFFcHZ1K1BsbllFYnpJRThHdDE0MDM5WVE0M3QxTDc5QzVyUjEy?=
 =?utf-8?B?UWYvOEUvUlphY0F0ZDRKU2ZPOGZGVnJZbzlnR2tYSnF2OVNhUG1Oakd4TTZN?=
 =?utf-8?B?QVdiZlpTdGdFK1RxN3BnM2Q1YXg3aVgySWZvOUVQTFNNNWdhbUppdkY4a29Q?=
 =?utf-8?B?bVEvNUprUnNrUmpHb2hQalljNFd2aU9BaS9UOTRpeVlqRmw3ZHpwMEM2Nmhm?=
 =?utf-8?B?QktUQ1pzb3FRbjFrc21MbUxSS2lnR0ttYmptRDZHZFRqdyswT0Q2cFNKdWZT?=
 =?utf-8?B?SFRiUC9MaGt6U2dNeEp4aTdIN21JSTBjRUdtQWkzVjRUNHpXL3JrS3E2ZkQ2?=
 =?utf-8?B?RXFkS0Z3ZGlldmlEZCt5ck1PWlVUWktnSkhQUXFsNE1zQ2Z5Qm14cEJ3SlZl?=
 =?utf-8?B?dmpCVEtnNzBxMjdLQTU1TElQNGNYUDg2MHpram0rOGdZY0Nna1ovcU9wRm5H?=
 =?utf-8?B?YVk5dDl1U2xOejdVNHhBeEhJbC9yVFFZcW0wTmlGY0Q5ZkxCUERha1gvUWRF?=
 =?utf-8?B?Wll1cmZMU2VWbi9TRERzQzBOaHVmTnVVNXcwbEVISTBvZkdLOUdML1hpdTlz?=
 =?utf-8?B?WlBTOU1Fb0RBNTlPbm9BSitydGpCK2UzVHZLdVdLdDhMcFdicTJ2NHFKckN5?=
 =?utf-8?B?cU8yMEUxeU5jUDFnSFdpRVROcUhrd2FJdEs1aGdWYXdRNnNwYlBpa29aQmg5?=
 =?utf-8?B?ZkFQdjY0YldXcDZOcjRub3E5TzNLQ1NEQnJlYThlODlSaGhBNUtFWitZeEx0?=
 =?utf-8?B?eGhKczBSVytySWVDb2xVRWF1TnJMNzBFRm5uZUdSNFFBMUtkQkNjMTJaQ0tU?=
 =?utf-8?B?ZEdGSWFLWGZyZGNqbENYQW1ocU04VG8yQ3c4NlBlT1J0M3hXSERyRGhBcDM1?=
 =?utf-8?B?dnBpR2tKUnVFWjk5YXBITGFQTEE0Y2hBdkVLSXdvYWtMdGZOOE9RNGdmeWtZ?=
 =?utf-8?B?dk40c1dsK2srRDY0aFNWbjliYnZQS0c4aXAxcXdoM0ZyR0gvS0s1SWE3dEw1?=
 =?utf-8?B?SjUvNk5jREFxU00yN3ZONkFmckRaL09tR3h6Z256WWUxTGo5RkI5QVNlQWFS?=
 =?utf-8?B?M3VtTDQxcG1QUG5McDY2YjA3bm1qdkYwSnp1Qm55LzBEZkk0QkQ3UHhrcEJP?=
 =?utf-8?B?RlZXLzM1a2JPS1RPNkJMS3ZsS0g4RC9reGkwNk55YjI1eHNNaXNSK1VIYXQ4?=
 =?utf-8?B?YzBHZGJxQUsrekh2UVNKRHB1RStXeEpUR1UrVGR5SGxaQWpmaFRUc0JJRFZX?=
 =?utf-8?B?eXRGempBME1lbGl4d3ZGUHRoZXVkS1VXYWJQUk5Ld0prcGowUnAydzFoUjFa?=
 =?utf-8?B?cXJCT2V5ZXVtVlh4VlN3amFMWk83NjBJRkFXSEdJQUVka1VONDBIMXBSZXBT?=
 =?utf-8?B?Uk5xVU9SaHpveDMwZkNwelY3cTBza3d6cCszQzZ1QXJQVXdnUkJZZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: OImd9rpUJW2Ezo+566JXbGa2Xz14+icKh9HCVc7u94s7KUlBLqbApBFdFc5+r7xZ/HEooOGSF4yrb6VrX1+wPegwZ2YIzZGXqWneZdn7NSQy+iYdp3cE94Cs7SEQp79w6qdmQUPMvKUVukStZbRY3o3EpPFjxovuB1//rycrc76v1CmHHHTY8TIlyzo4oepIEIfdeD9y9JjRKaFrQ0KiPJf611z29o8U92wb0f/E+dV8oLpeLQ/FmzDQ3OVzg4PNWAPKHLffUWoSEDnyCvH/SITIpzJcm5p1O/lhcjjd7yJua8OAoFPs7ZyLinyKRf1QtPgjyPCwgbQue8jO8EIINA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 28fa3ad9-5277-42bb-63b6-08df65b19e88
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 13:42:45.3232 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JK01QmXTnDgH4EALPLfgqeSeyYS4YnMDtc7+h9hAXC5ZRee+SF3pbfuW2/XI8MXknkHTD26efqNctcQFu3L9WQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7803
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
b3JnIDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPg0KPiBTZW50OiBUdWVzZGF5LCBEZWNlbWJlciAy
OSwgMjAyNiA0OjEzIFBNDQo+IFRvOiBNdXJ0aHksIEFydW4gUiA8YXJ1bi5yLm11cnRoeUBpbnRl
bC5jb20+OyBpbnRlbC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOw0KPiBpbnRlbC14ZUBsaXN0
cy5mcmVlZGVza3RvcC5vcmc7IGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCj4gU3Vi
amVjdDogUmU6IFtQQVRDSCB2OSAxOS8xOV0gZHJtL2k5MTUvZHA6IEFkZCBhIGNvbm5lY3RvciBk
ZWJ1Z2ZzIGtub2IgdG8NCj4gZGlzYWJsZSB0aGUgRFAgc3ltYm9sIFRHDQo+IA0KPiBUaGFuayB5
b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAyIHBvdGVu
dGlhbCBpc3N1ZXMgdG8NCj4gY29uc2lkZXI6DQo+IC0gW0xvd10gZHJtL2k5MTUvZHA6IGludGVs
X2RwX2NvbmZpZ19yZXF1aXJlZF9yYXRlKCkgcnVucyBiZWZvcmUNCj4gICBkcF9zeW1ib2xfdGcu
ZW5hYmxlDQo+IC0gW0xvd10gZHJtL2k5MTUvZHA6IGRhdGEgcmFjZSBvbiBjb25uZWN0b3ItPmRw
LmRpc2FibGVfc3ltYm9sX3RnIGluDQo+ICAgZGVidWdmcyBoYW5kbGVycw0KPiAtLQ0KPiANCj4g
Y29tbWl0IGE0YjdjMGNlNDhjZjFhYjgxOWI2YjZhYTg1MmYzMGIxOTRhNjE3OWUNCj4gQXV0aG9y
OiBBcnVuIFIgTXVydGh5IDxhcnVuLnIubXVydGh5QGludGVsLmNvbT4NCj4gDQo+IGRybS9pOTE1
L2RwOiBBZGQgYSBjb25uZWN0b3IgZGVidWdmcyBrbm9iIHRvIGRpc2FibGUgdGhlIERQIHN5bWJv
bCBURw0KPiANCj4gVGhpcyBjb21taXQgYWRkcyB0aGUgaTkxNV9kcF9kaXNhYmxlX3N5bWJvbF90
ZyBjb25uZWN0b3IgZGVidWdmcyBmaWxlIHRvDQo+IGZvcmNlIHRoZSBwaXhlbC1iYXNlZCBEUCB0
aW1pbmcgZ2VuZXJhdG9yIGluc3RlYWQgb2YgdGhlIHN5bWJvbC1iYXNlZCBvbmUsIGFuZA0KPiB1
cGRhdGVzIGludGVsX2RwX2NvbmZpZ19yZXF1aXJlZF9yYXRlKCkgdG8gZm9sbG93IGNydGNfc3Rh
dGUtDQo+ID5kcF9zeW1ib2xfdGcuZW5hYmxlLg0KPiANCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVy
cy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5X2RlYnVnZnMuYw0KPiA+IGIvZHJp
dmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5X2RlYnVnZnMuYw0KPiA+IGlu
ZGV4IDMyODk1MzU2NTBhYTIuLjQ3MDkwNmNjNjkzMTIgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVy
cy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5X2RlYnVnZnMuYw0KPiA+ICsrKyBi
L2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGlzcGxheV9kZWJ1Z2ZzLmMNCj4g
PiBAQCAtMTMwNyw2ICsxMzA3LDQ0IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgZmlsZV9vcGVyYXRp
b25zDQo+IGk5MTVfam9pbmVyX2ZvcHMgPSB7DQo+ID4gIAkud3JpdGUgPSBpOTE1X2pvaW5lcl93
cml0ZQ0KPiA+ICB9Ow0KPiA+DQo+ID4gK3N0YXRpYyBpbnQgaTkxNV9kcF9kaXNhYmxlX3N5bWJv
bF90Z19zaG93KHN0cnVjdCBzZXFfZmlsZSAqbSwgdm9pZA0KPiA+ICsqZGF0YSkgew0KPiA+ICsJ
c3RydWN0IGludGVsX2Nvbm5lY3RvciAqY29ubmVjdG9yID0gbS0+cHJpdmF0ZTsNCj4gPiArDQo+
ID4gKwlzZXFfcHJpbnRmKG0sICIlZFxuIiwgY29ubmVjdG9yLT5kcC5kaXNhYmxlX3N5bWJvbF90
Zyk7DQo+ID4gKw0KPiA+ICsJcmV0dXJuIDA7DQo+ID4gK30NCj4gPiArDQo+ID4gK3N0YXRpYyBz
c2l6ZV90IGk5MTVfZHBfZGlzYWJsZV9zeW1ib2xfdGdfd3JpdGUoc3RydWN0IGZpbGUgKmZpbGUs
DQo+ID4gKwkJCQkJICAgICAgIGNvbnN0IGNoYXIgX191c2VyICp1YnVmLA0KPiA+ICsJCQkJCSAg
ICAgICBzaXplX3QgbGVuLCBsb2ZmX3QgKm9mZnApIHsNCj4gPiArCXN0cnVjdCBzZXFfZmlsZSAq
bSA9IGZpbGUtPnByaXZhdGVfZGF0YTsNCj4gPiArCXN0cnVjdCBpbnRlbF9jb25uZWN0b3IgKmNv
bm5lY3RvciA9IG0tPnByaXZhdGU7DQo+ID4gKwlzdHJ1Y3QgaW50ZWxfZGlzcGxheSAqZGlzcGxh
eSA9IHRvX2ludGVsX2Rpc3BsYXkoY29ubmVjdG9yKTsNCj4gPiArCWJvb2wgZGlzYWJsZTsNCj4g
PiArCWludCByZXQ7DQo+ID4gKw0KPiA+ICsJcmV0ID0ga3N0cnRvYm9vbF9mcm9tX3VzZXIodWJ1
ZiwgbGVuLCAmZGlzYWJsZSk7DQo+ID4gKwlpZiAocmV0IDwgMCkNCj4gPiArCQlyZXR1cm4gcmV0
Ow0KPiA+ICsNCj4gPiArCS8qIFNlcmlhbGl6ZSBhZ2FpbnN0IHRoZSBhdG9taWMgY2hlY2tzLCB3
aGljaCByZWFkIHRoZSBmbGFnIGluIHNldmVyYWwNCj4gc3RlcHMuICovDQo+ID4gKwlyZXQgPSBk
cm1fbW9kZXNldF9sb2NrX3NpbmdsZV9pbnRlcnJ1cHRpYmxlKCZkaXNwbGF5LT5kcm0tDQo+ID5t
b2RlX2NvbmZpZy5jb25uZWN0aW9uX211dGV4KTsNCj4gPiArCWlmIChyZXQpDQo+ID4gKwkJcmV0
dXJuIHJldDsNCj4gPiArDQo+ID4gKwljb25uZWN0b3ItPmRwLmRpc2FibGVfc3ltYm9sX3RnID0g
ZGlzYWJsZTsNCj4gPiArDQo+ID4gKwlkcm1fbW9kZXNldF91bmxvY2soJmRpc3BsYXktPmRybS0N
Cj4gPm1vZGVfY29uZmlnLmNvbm5lY3Rpb25fbXV0ZXgpOw0KPiA+ICsNCj4gPiArCSpvZmZwICs9
IGxlbjsNCj4gPiArDQo+ID4gKwlyZXR1cm4gbGVuOw0KPiA+ICt9DQo+ID4gK0RFRklORV9TSE9X
X1NUT1JFX0FUVFJJQlVURShpOTE1X2RwX2Rpc2FibGVfc3ltYm9sX3RnKTsNCj4gDQo+IFtTZXZl
cml0eTogTG93XQ0KPiBDYW4gdXBkYXRpbmcgY29ubmVjdG9yLT5kcC5kaXNhYmxlX3N5bWJvbF90
ZyBoZXJlIHJhY2Ugd2l0aCBhbiBpbi1mbGlnaHQNCj4gbm9uYmxvY2tpbmcgYXRvbWljIGNvbW1p
dD8NCj4gDQpUaGlzIGV4aXN0cyB3aXRoIGFsbCBvdGhlciBkZWJ1Z2ZzIGFuZCBpcyBub3QgcmVs
YXRlZCB0byB0aGlzIHNlcmllcyBhbG9uZS4NCg0KPiBOb25ibG9ja2luZyBjb21taXRzIHJlbGVh
c2UgY29ubmVjdGlvbl9tdXRleCBiZWZvcmUNCj4gaW50ZWxfYXRvbWljX2NvbW1pdF90YWlsKCkg
cnVucywgd2hlcmUgZURQIGxpbmsgdHJhaW5pbmcgZmFsbGJhY2sgcmVhZHMNCj4gY29ubmVjdG9y
LT5kcC5kaXNhYmxlX3N5bWJvbF90ZyB3aXRob3V0IGhvbGRpbmcgY29ubmVjdGlvbl9tdXRleDoN
Cj4gDQo+IENQVTAgICAgICAgICAgICAgICAgICAgICAgICAgIGt3b3JrZXINCj4gaTkxNV9kcF9k
aXNhYmxlX3N5bWJvbF90Z193cml0ZSgpDQo+ICAgbG9jayhjb25uZWN0aW9uX211dGV4KSAgICAg
IGludGVsX2F0b21pY19jb21taXRfdGFpbCgpDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgaW50ZWxfZHBfc3RhcnRfbGlua190cmFpbigpDQo+ICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAuLi4NCj4gICBkaXNhYmxlX3N5bWJvbF90ZyA9IGRpc2FibGUgICAgIGlu
dGVsX2RwX2Nhbl9saW5rX3RyYWluX2ZhbGxiYWNrX2Zvcl9lZHAoKQ0KPiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBpbnRlbF9kcF91c2Vfc3ltYm9sX3RnKCkgPC0tIGRhdGEg
cmFjZQ0KPiANCj4gQ2FsbGluZyBpbnRlbF9kcF9mbHVzaF9jb25uZWN0b3JfY29tbWl0cyhjb25u
ZWN0b3IpIHVuZGVyIGNvbm5lY3Rpb25fbXV0ZXgsDQo+IGFzIGk5MTVfZHBfZm9yY2VfbGlua19y
YXRlX3dyaXRlKCkgZG9lcywgd291bGQgZHJhaW4gcGVuZGluZyBjb21taXQgdGFpbHMNCj4gYmVm
b3JlIG11dGF0aW5nIHRoZSBmbGFnLg0KPiANCj4gU2VwYXJhdGVseSwgaTkxNV9kcF9kaXNhYmxl
X3N5bWJvbF90Z19zaG93KCkgcmVhZHMNCj4gY29ubmVjdG9yLT5kcC5kaXNhYmxlX3N5bWJvbF90
ZyB3aXRob3V0IGNvbm5lY3Rpb25fbXV0ZXggb3IgUkVBRF9PTkNFKCksDQo+IHdoaWNoIGFsc28g
cmFjZXMgd2l0aCBjb25jdXJyZW50IHdyaXRlcyBoZXJlLg0KPiANCj4gWyAuLi4gXQ0KPiANCj4g
PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcC5jDQo+
ID4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMNCj4gPiBpbmRleCA5
ZmQ1NGYwNjE4Y2UyLi5lMzM4OWY1NjhlZjJjIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1
L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9p
OTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiANCj4gWyAuLi4gXQ0KPiANCj4gPiBAQCAtMzE5MSwx
NyArMzE5MSwyMiBAQCBpbnQgaW50ZWxfZHBfY29uZmlnX3JlcXVpcmVkX3JhdGUoc3RydWN0DQo+
IGludGVsX2Nvbm5lY3RvciAqY29ubmVjdG9yLA0KPiA+ICAJCQkJCQkgICAgICAgdmRzY19jZmct
PnNsaWNlX3dpZHRoKTsNCj4gPiAgCX0NCj4gPg0KPiA+IC0JcmVxdWlyZWRfcmF0ZSA9IGludGVs
X2RwX3N0cmVhbV9saW5rX3JlcXVpcmVkKGNvbm5lY3RvciwgaXNfbXN0LA0KPiA+IC0JCQkJCQkg
ICAgICBjcnRjX3N0YXRlLT5wb3J0X2Nsb2NrLA0KPiA+IC0JCQkJCQkgICAgICBjcnRjX3N0YXRl
LT5sYW5lX2NvdW50LA0KPiA+IC0JCQkJCQkgICAgICBhZGp1c3RlZF9tb2RlLQ0KPiA+Y3J0Y19j
bG9jaywNCj4gPiAtCQkJCQkJICAgICAgYWRqdXN0ZWRfbW9kZS0+aGRpc3BsYXksDQo+ID4gLQkJ
CQkJCSAgICAgIGFkanVzdGVkX21vZGUtPmh0b3RhbCwNCj4gPiAtCQkJCQkJICAgICAgZHNjX3Ns
aWNlX2NvdW50LA0KPiA+IC0JCQkJCQkgICAgICBjcnRjX3N0YXRlLT5vdXRwdXRfZm9ybWF0LA0K
PiA+IC0JCQkJCQkgICAgICBsaW5rX2JwcF94MTYsIDApOw0KPiA+IC0JaWYgKHJlcXVpcmVkX3Jh
dGUgPj0gMCkNCj4gPiAtCQlyZXR1cm4gcmVxdWlyZWRfcmF0ZTsNCj4gPiArCS8qDQo+ID4gKwkg
KiBVc2UgdGhlIHRpbWluZyBnZW5lcmF0b3IgdGhlIHN0cmVhbSBpcyBjb21wdXRlZC9yZWFkIG91
dCB3aXRoLCBub3QNCj4gPiArCSAqIHRoZSBjdXJyZW50IHN0YXRlIG9mIHRoZSBkZWJ1Z2ZzIGtu
b2IuDQo+ID4gKwkgKi8NCj4gPiArCWlmIChjcnRjX3N0YXRlLT5kcF9zeW1ib2xfdGcuZW5hYmxl
KSB7DQo+ID4gKwkJcmVxdWlyZWRfcmF0ZSA9DQo+IGludGVsX2RwX3N5bWJvbF90Z19saW5rX3Jl
cXVpcmVkKGludGVsX2F0dGFjaGVkX2RwKGNvbm5lY3RvciksDQo+ID4gKwkJCQkJCQkJIGNydGNf
c3RhdGUtDQo+ID5wb3J0X2Nsb2NrLA0KPiA+ICsNCj4gYWRqdXN0ZWRfbW9kZS0+Y3J0Y19jbG9j
aywNCj4gPiArDQo+IGFkanVzdGVkX21vZGUtPmhkaXNwbGF5LA0KPiA+ICsNCj4gYWRqdXN0ZWRf
bW9kZS0+aHRvdGFsLA0KPiA+ICsNCj4gZHNjX3NsaWNlX2NvdW50LA0KPiA+ICsJCQkJCQkJCSBj
cnRjX3N0YXRlLQ0KPiA+b3V0cHV0X2Zvcm1hdCwNCj4gPiArCQkJCQkJCQkgbGlua19icHBfeDE2
LA0KPiAwKTsNCj4gPiArCQlpZiAocmVxdWlyZWRfcmF0ZSA+PSAwKQ0KPiA+ICsJCQlyZXR1cm4g
cmVxdWlyZWRfcmF0ZTsNCj4gPiArCX0NCj4gPg0KPiA+ICAJcmV0dXJuIGludGVsX2RwX2xpbmtf
cmVxdWlyZWQoY3J0Y19zdGF0ZS0+cG9ydF9jbG9jaywgY3J0Y19zdGF0ZS0NCj4gPmxhbmVfY291
bnQsDQo+ID4gIAkJCQkgICAgICBhZGp1c3RlZF9tb2RlLT5jcnRjX2Nsb2NrLA0KPiBhZGp1c3Rl
ZF9tb2RlLT5oZGlzcGxheSwNCj4gDQo+IFtTZXZlcml0eTogTG93XQ0KPiBJcyBjcnRjX3N0YXRl
LT5kcF9zeW1ib2xfdGcuZW5hYmxlIGFsd2F5cyBpbml0aWFsaXplZCBiZWZvcmUNCj4gaW50ZWxf
ZHBfY29uZmlnX3JlcXVpcmVkX3JhdGUoKSBpcyBjYWxsZWQ/DQo+IA0KPiBEdXJpbmcgaW50ZWxf
ZHBfY29tcHV0ZV9jb25maWcoKSwgaW50ZWxfZHBfY29tcHV0ZV9mb3JtYXRzKCkgLT4NCj4gaW50
ZWxfZHBfY29tcHV0ZV9saW5rX2NvbmZpZygpIC0+IGludGVsX2RwX2NvbXB1dGVfbGlua19mb3Jf
am9pbmVkX3BpcGVzKCkNCj4gY2FsbHMgaW50ZWxfZHBfY29uZmlnX3JlcXVpcmVkX3JhdGUoKSBm
b3IgaXRzIGRybV9kYmdfa21zKCkgbWVzc2FnZSBiZWZvcmUNCj4gaW50ZWxfZHBfY29tcHV0ZV9z
eW1ib2xfdGcoKSBydW5zLiAgQmVjYXVzZSBwaXBlX2NvbmZpZy0NCj4gPmRwX3N5bWJvbF90Zy5l
bmFibGUgaXMgc3RpbGwgZmFsc2UgYXQgdGhhdCBwb2ludCwgdGhlIGRlYnVnIGxvZyBwcmludHMg
dGhlIHBpeGVsLQ0KPiBURyByYXRlIGluc3RlYWQgb2YgdGhlIHN5bWJvbC1URyByYXRlIGZvciBV
SEJSIFNTVCBzdHJlYW1zLg0KPiANCk9LDQoNCj4gLS0NCj4gU2FzaGlrbyBBSSByZXZpZXcgwrcg
aHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjI5LXZsay02NDAzNi1kcC0NCj4g
c3ltYm9sLXRnLXY5LTAtYjcyMjYwODBkNjQ4QGludGVsLmNvbT9wYXJ0PTE5DQo=
