Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A8B606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 07:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YJBC1qPv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 348A510EF26;
	Tue, 29 Dec 2026 07:06:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4AFDC10EED9;
 Tue, 29 Dec 2026 07:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798527959; x=1830063959;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=OxMyjRnUJu5mTb3pqRMP+IJMdwvrsjC0iamxuFYa6PE=;
 b=YJBC1qPvxKSVyd0yiEQQ4w7Q/iXbyR5xxGWRIJzlfBkhsF3QIZoyln+n
 g/XnOC/EroBJWgAzLHCHw/NO7lXPm41y/yz5d3hoTppXKxVy2usQzGFbX
 MUZmgwMWv1FbPP2PYL027VoNdboofAQrG0Hjm3qDuirJEhZp2a5QceDfj
 edyV7C8CkgJtaH4nB3oKtURFS+KS8nNPXPzOxsWeCsVv1L6l4jgcqDRKi
 7f/ObgoKE/ee+6r1/Wr/GmNv10bNyoiiunBxH34qtglQcwXQQmsIxwuRr
 9VQzuxBCxnbHwP9SFzT8VkYM7SKhYDMdEdNgh2fONmXL9TApXqkQY3pzW w==;
X-CSE-ConnectionGUID: /gztEmEzSUy1oH6XO/XCsQ==
X-CSE-MsgGUID: NGlVyokVRiOu35QN6sqy7A==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7314506"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7314506"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 23:05:59 -0800
X-CSE-ConnectionGUID: QIvy6tYUQhe3RyiGTRqhLA==
X-CSE-MsgGUID: +baKt1WGSwe7pKpi6Z9DwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20453874"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 23:05:59 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 23:05:58 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 23:05:58 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.65)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 23:05:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fsViv+vidWYZJV2jxaTUKUX4C10Z8wmjjlKI7RFO9BfGaxdIxDiG8rMlngYQxE8WwFGYk3fWmHbJbEPwyRbqCVfe6802LocWAp+12hSTP4xyyRyTcYjvqIVFCJwNNNdGGeKK1XOpfp5pcpOhxqzhvv32nPjp+ZvgboXMmsP6jSF+28+FYiKGrIdGFqM7VW6cN+9ChwVm1TlJTXs8/wJKnv4gRmw4F8u4hnoDvWzuN99XE03Kk6DFXuOHccSAZaLAEykhYzp9NZTzJ5547TYGlmSugij3VdRuoKtoSaejdOPUJuG6ajsthT7X2fYnaBSasQIZI23QF1Zn7C20MgVnLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OxMyjRnUJu5mTb3pqRMP+IJMdwvrsjC0iamxuFYa6PE=;
 b=SarwF87v8rbdrmSZrl40f8EASpjw0mTzWDKPnrIHz07eiUEwlDWsEvoIYbzcyh837tbSPmABcxpkpCnlcV/6dN6C5rlQFuTtpibfpInbl1oyvSlL6ff4ynRyMu4kRTpzvgrHQDV2O8VnPfWg07zKeYW65qBlydMOU+aStyoKZ/YsobXp6vwDms+bJUQxJuqMcmeawu38T0LlTrfC5frAZ7EIbjA5MhjYPJaoEr5SP5RAGmM0EHoiTEOUBo0vKmMcTFEZuEntlvcw4QuOfmBB2usd9MtvHtA7B9wTfF4BX71ExWgwZeIl6CmZ2zl+oindD9dZcyZtxBLeXuY6ePXDAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by CC6PR11MB515005.namprd11.prod.outlook.com (2603:10b6:170:209::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 07:05:54 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 07:05:54 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v8 06/19] drm/i915/dp: Pass the stream timings to the BW
 calculations
Thread-Topic: [PATCH v8 06/19] drm/i915/dp: Pass the stream timings to the BW
 calculations
Thread-Index: AQHdk4WFYeHSoahiXk62ubSZ5XD147dr55WAgAe00WA=
Date: Tue, 29 Dec 2026 07:05:54 +0000
Message-ID: <SJ0PR11MB5039BFECF125DD423760142CBA21A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-6-c193173c6215@intel.com>
 <sashiko-outbox-287113@kernel.org>
In-Reply-To: <sashiko-outbox-287113@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|CC6PR11MB515005:EE_
x-ms-office365-filtering-correlation-id: 343cd638-3e6b-4e23-d123-08df657a2e4e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|4143699003|11063799006|56012099006|261009223027099003|3023799007|38070700021|18002099003|22082099003|261102123227099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: G1QSSoCV/i2+U80Bm4H0yLxq1cycyNcHX61Fgco1xejPtU4AaD4HGTyiJbesSB/nzDCBjoyPlI9/oF3Ydnd2Txk7jHbk5OLlV6fvVZhi0dPm9g+d6pKvRYLeGeAxN+2+0e6GkKg01DZozG5FHrmU2E5+hEprIqcSxjLMosbRah0XIiBxi165JLRKNARCR1jcWB0NOdrdvRvBeGb5bCvd6XWfCztJIj6XBcJP8o56byW2Ks8zSeJiWFV9w2fF36PDUvD3jIHeZZin1o7dLpVbvXcKoPZU51UFh7qQDkgxt6aDKJQ/iRKjSsuqYj423wik2D/zmUtvZTOKfECGZr2e9/DdRYmC9kY74GVBEZDURT+LnJ9QVoH5TetgyXy88uWnFGSlOfvREEtdiL2eoy2yWEZIPHfyF/e7lSoEG63lgBiMtBixlwYwad1dKCIhb0v/B4HPLthYJQczD9B22UXt2dvHyvI9WtfSMZf0hXH+t0d5tchC3i8JQK+8PhS1yupqEWaD6ar9h8Yh15+eQ3YWOce27uEuwvZE1D3S7W8qIhwW5V5ca6+WoBFPZGXKYdCmledDuykfhJuEYpMF3gQ1T4sl41SPPI9Y442CkTJCfHMVZ+gD0lSLsk+yd/74kqxbn2yFosVHFRLB2rn34+LFNPB1aw4ZDw6iKnhNXRSZ/Vhpf3eXHF0B+7/H4KKkZi/vn3KAYEbp8sB+WMIdf5kKSOUrq0E3shZl0QGjcSiapcA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(56012099006)(261009223027099003)(3023799007)(38070700021)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZXZnUXlQejNiMUMySHhVSkpjaHRBb0tXM1RoVlVnREZaSWlwbVAwYUtHeGFk?=
 =?utf-8?B?SGhyQ0R2RWY1WkZiVVdyYVRWcTczM1hBTUhmaGRjYXg0UEZ2OFZhbVU2dDhB?=
 =?utf-8?B?NzFaektUTnNaWWp6ZGNGZlpDV3lzd2JhcGlTU1JnMmFZYVhram5uM09haEpK?=
 =?utf-8?B?a29wQzB0SXJVZCsvWi8rb0dXMkx2Wjl0OTZ1bUM4elBOT1p3M2o5LytUbGVl?=
 =?utf-8?B?bjdyaXJhVllHMGZXa01BSGM2SVlxYWY5b05VdzZBajY1M3JDcFR5L3p3bHEz?=
 =?utf-8?B?a2xJUU4rT0RXS3V6RDFpaDViWUVmb1BVdkdRZFlpZkhlVmJGaUhxdGhLR0F6?=
 =?utf-8?B?Z1ZiUmdFN3pVdmQ2VTArOVdidHJ1emRmTE0wbjhNckZOWko1alljdGp1dEFZ?=
 =?utf-8?B?MlpqVUQ5NTNFTmh5UDFBeDlJWmh3d0ZMbnRRTG5sWTVJSDEzUFRvNER0eTZW?=
 =?utf-8?B?MDliVFBKZWV6MUMrcU5NUCtDUE85bjVQM0VIVVpKMncrTm9VY2MxcVhCNnRB?=
 =?utf-8?B?aG9iUlNDb2F1aEdjYk9jWlRWRzZiOEViUktpbGN4K0JrZis5ck8yTG1DaWho?=
 =?utf-8?B?cWQ3Y3NEeTE0dTBMUVZqQ241K0Y2eHU1bnp2Mkw5Skt4aXZncVBpTVRFQWtB?=
 =?utf-8?B?b2pJVThZM0tmRTQ5RFRleW5hVlhhMG5qMWJldE5IM2Y4clpXZ3A2T1VGdk1L?=
 =?utf-8?B?cWtRb1B6YXFkd2k4UGU3YS9EMkl4N2NORTRXNHJIUDJlcU9aRk55b3ZIditx?=
 =?utf-8?B?ZzVkTU9QVFVWOTNYVDJaVnc5UTRtamhTd1JwczBlOVlmRTBPbmdFNmFZZlU2?=
 =?utf-8?B?b3BHdUhBM2cxd1NqNmRyK1UrNm1WOHM1WEJmeUVidmt4bXNJd1VKRkJOZlll?=
 =?utf-8?B?djBjU3J4VXlNYzhPd0tnVytmeVUwMmNHSXBSUFdybWtrVHFkaWZHQ3Z6blRD?=
 =?utf-8?B?ZGJWb3FjRHlzdE9iQUpXVWtGL29mTk5SQWRnU3B6azZjcmZHRzlMMTdGcUR1?=
 =?utf-8?B?MlBWQ0JVQnZoZ2VFTlpYeDRxaGcrTUhSeCtvSE12LzJISGZqbVJLR3VvUGVL?=
 =?utf-8?B?ZEVDNm1JM1ZGNEIzYUUzdUQwZDBCSy9TVmk4ZjliL2ZpQmN0bWxqMlBQdita?=
 =?utf-8?B?cVhUMitqaDhIWjkvZ09zaVJBNmZYbGVpVXJzK2ZTVE9ONFZVeWpNVlFLaVRw?=
 =?utf-8?B?VmVZNGduMDRWZktnaDZXcnJLMHd5ZFlldEdhdWNzNUxYUmRsSzB4NHN0OUUx?=
 =?utf-8?B?L2V5ZVNLa0RiWXF6dElPNFlGZG5WOTNWMFBueW5sRk1TVnJ6RnFTOTJUa3kv?=
 =?utf-8?B?dVB0VE40Mm8wc1p6K0Qyckt5djQxYWhXVmpxbEFKSXhTWmkwMXNWUE5JMUU0?=
 =?utf-8?B?a1NnZ0Nha2duM1NzR2szQXd5ODNoNTc4eDRDeDRoQk8zaTBrSllkMHJxU3ox?=
 =?utf-8?B?SGZIMDFycjZmNkhZQmxZUldaWDJ4dGczeDRuMjYyb3R2SnZLaHhhQlp1YWM1?=
 =?utf-8?B?OTkzbmxIck95THdpTFBQYXNZeHVUV1VaRjVQUEV2UXo2Y09KOUx1SHhiWi9M?=
 =?utf-8?B?aUJtWTY4RDVLcVIyRjVkK3NKdHFCS2hzZ3c5cXNRbGRZMXhYUVprbHQ2QWo0?=
 =?utf-8?B?QTNIZUFPQndMOFB2V3IrZEYxWkh1VXN6d2NsV2JkQU9Feml5NjVLb0d5Mi92?=
 =?utf-8?B?UjFRakUxcll0eGVrQ1JmOEpFMDdZMUU5SmY1NE1mTFY1YXNMOHBwN2VEUFF3?=
 =?utf-8?B?NnRMOGF2MktMLzdJMDdpR3BpbTNYeHV2ZFNzUWhkaXovdnR6RkxKNDdmT2NK?=
 =?utf-8?B?MGxzUWVmQlR4U1lhV1Q4Mk5Mb2FSSGZjZzdMbW96alNnYnc1MzhGRjg2VnpR?=
 =?utf-8?B?ZEQxdUpJQ3Z2c0M4VGJvSHZvUTR1ZVJSS0hQaHllb2lCRG0wVndVc2RVYTUx?=
 =?utf-8?B?S0FzNVltU3N3MnQ0WlUxNGdaOVhHaFJpSjdNZDByWlZxYzV5LzhDYVcyRDFq?=
 =?utf-8?B?ZXBOQlZVV0N0MEJvRVVya2RlUmJ1SmlyS29LQWhEbXhRaWRnZGFtVlJobGNH?=
 =?utf-8?B?Rm5ROHBpMTlKL241c3VLMEFFZDE3bXNxMWk3UFdBWWxTSnZjSTlYNE9DVkY1?=
 =?utf-8?B?djJzbU9QbDNmd2lKbWIrR2FsUjdlYnJFb25hZFNHSTBSSkpWQ1lydTh4K3RE?=
 =?utf-8?B?WFJZYkVrZGl5Z2VRVWNTUm1oUm04bEFXV2JJQXJyVzREZy9XTjRKWWVmbmMz?=
 =?utf-8?B?UWU3WFI0WnMvVnpKT3ZqaHQxSnMrTVlqMkNFLy8zRlQ4Wm5XdEI4WUZRcmxC?=
 =?utf-8?B?NjlKaS8xSVg0NmZUTlJObTZuUU5VdmUvUE5tVEd3cFgra2UxeVJiUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: YYNe3uszY41FOu+IjbkIQ3yOw2+PJ5lmXG27+PuC+HVFiIpUdNIb6sOLtzeibZ3Rj75N7qbZWejqp1HEvKftokvFsfuBuJ88YZ+SH+94Tf8OsX4Wfvu0qu0oDL8epkDTVcZJYkgsjkp3Sr9niC3za78ksp6JcHKAzUPT770FrBxgmFQVNyec131Wis9HM9p929mOCi4m+xeE+xf6dAGvVVwSYkF3ugsnqVx62myFrwqCeRE22+g3PBKQgoP4H/z2SJ7V5xM/l32XLzAE/jsu+3NabYAE9A1LScysh72NCNDBtOyuaqFeZDAK4F97KiGu3YVJe8+nJFtMZohbG6TrYw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 343cd638-3e6b-4e23-d123-08df657a2e4e
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 07:05:54.7028 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9g2uwXsrNjHV6CgwMjiI1B22HMkkpllH83SYth7iQsf5MxNxnXmQcy29U0SgRA2JnqxIMF2/uBSK49Ot9uNbkg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR11MB515005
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
MjQsIDIwMjYgMjo0NSBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjggMDYvMTldIGRybS9pOTE1L2RwOiBQYXNzIHRoZSBzdHJlYW0g
dGltaW5ncyB0byB0aGUgQlcNCj4gY2FsY3VsYXRpb25zDQo+IA0KPiBUaGFuayB5b3UgZm9yIHlv
dXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAyIHBvdGVudGlhbCBpc3N1
ZXMgdG8NCj4gY29uc2lkZXI6DQo+IC0gW0hpZ2hdIGRybS9pOTE1L2RwOiBTU1QgYXR0YWNoZWRf
Y29ubmVjdG9yIHVzZWQgZm9yIE1TVCBwaXBlcyBpbg0KPiAgIHR1bm5lbCBCVyBhbGxvYw0KPiAt
IFtNZWRpdW1dIGRybS9pOTE1L2RwOiB6ZXJvIERTQyBzbGljZSBlc3RpbWF0ZSBmb3IgTVNUIGpv
aW5lciBtb2Rlcw0KPiAtLQ0KPiANCj4gY29tbWl0IDBhM2E5NDRkY2YzNGZjZWIwMzMzYzZiMmUz
MWZkN2I3YjdmZjk1N2QNCj4gQXV0aG9yOiBBcnVuIFIgTXVydGh5IDxhcnVuLnIubXVydGh5QGlu
dGVsLmNvbT4NCj4gDQo+IGRybS9pOTE1L2RwOiBQYXNzIHRoZSBzdHJlYW0gdGltaW5ncyB0byB0
aGUgQlcgY2FsY3VsYXRpb25zDQo+IA0KPiBUaGlzIGNvbW1pdCBpbnRyb2R1Y2VzIGludGVsX2Rw
X3N0cmVhbV9saW5rX3JlcXVpcmVkKCkgdGFraW5nIHRoZSBjb25uZWN0b3IsDQo+IGlzX21zdCwg
SHRvdGFsLCBEU0Mgc2xpY2UgY291bnQgYW5kIG91dHB1dCBmb3JtYXQsIGFuZCBzd2l0Y2hlcyBt
b2RlDQo+IHZhbGlkYXRpb24sIGxpbmsgY29uZmlnIHNlYXJjaCwgRFNDIEJXIGNoZWNrcywgZURQ
IGxpbmsgdHJhaW5pbmcgZmFsbGJhY2sgYW5kIERQDQo+IHR1bm5lbCBCVyBjb21wdXRhdGlvbiB0
byB1c2UgaXQuDQo+IA0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNw
bGF5L2ludGVsX2RwX21zdC5jDQo+ID4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2lu
dGVsX2RwX21zdC5jDQo+ID4gaW5kZXggMGQ5ZjBiNjUzZmJhNy4uYzg1YjA2MGExZGFkNyAxMDA2
NDQNCj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwX21zdC5j
DQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcF9tc3QuYw0K
PiANCj4gWyAuLi4gXQ0KPiANCj4gPiBAQCAtMTU3MCwxMCArMTU3MSwyMyBAQCBtc3RfY29ubmVj
dG9yX21vZGVfdmFsaWRfY3R4KHN0cnVjdA0KPiA+IGRybV9jb25uZWN0b3IgKl9jb25uZWN0b3Is
DQo+ID4NCj4gPiAgCW1heF9yYXRlID0gaW50ZWxfZHBfbWF4X2xpbmtfZGF0YV9yYXRlKGludGVs
X2RwLA0KPiA+ICAJCQkJCSAgICAgICBtYXhfbGlua19jbG9jaywgbWF4X2xhbmVzKTsNCj4gPiAt
CW1vZGVfcmF0ZSA9IGludGVsX2RwX2xpbmtfcmVxdWlyZWQobWF4X2xpbmtfY2xvY2ssIG1heF9s
YW5lcywNCj4gPiAtCQkJCQkgICBtb2RlLT5jbG9jaywgbW9kZS0+aGRpc3BsYXksDQo+ID4gLQkJ
CQkJICAgbWluX2xpbmtfYnBwX3gxNiwNCj4gPiAtCQkJCQkgICBid19vdmVyaGVhZF9mbGFncyk7
DQo+ID4gKwkvKg0KPiA+ICsJICogVGhlIGNvbXByZXNzZWQgc3RyZWFtJ3Mgc2xpY2UgY291bnQg
ZGVwZW5kcyBvbiB0aGUgam9pbmVyDQo+IGNhbmRpZGF0ZSwNCj4gPiArCSAqIHVzZSB0aGUgb25l
IGZvciBhIHNpbmdsZSBwaXBlIGFzIGFuIGVzdGltYXRlIGluIHRoZSBjb21wcmVzc2VkIGNhc2Uu
DQo+ID4gKwkgKi8NCj4gPiArCWlmIChzdXBwb3J0c19kc2MgJiYgY29ubmVjdG9yLT5tc3QucG9y
dC0+cGFzc3Rocm91Z2hfYXV4KQ0KPiA+ICsJCWVzdF9zbGljZV9jb3VudCA9IGludGVsX2RwX2Rz
Y19nZXRfc2xpY2VfY291bnQoY29ubmVjdG9yLA0KPiA+ICsJCQkJCQkJICAgICAgIG1vZGUtPmNs
b2NrLA0KPiA+ICsJCQkJCQkJICAgICAgIG1vZGUtPmhkaXNwbGF5LA0KPiAxKTsNCj4gPiArDQo+
ID4gKwltb2RlX3JhdGUgPSBpbnRlbF9kcF9zdHJlYW1fbGlua19yZXF1aXJlZChjb25uZWN0b3Is
IHRydWUsDQo+ID4gKwkJCQkJCSAgbWF4X2xpbmtfY2xvY2ssIG1heF9sYW5lcywNCj4gPiArCQkJ
CQkJICBtb2RlLT5jbG9jaywgbW9kZS0NCj4gPmhkaXNwbGF5LA0KPiA+ICsJCQkJCQkgIG1vZGUt
Pmh0b3RhbCwNCj4gPiArCQkJCQkJICBlc3Rfc2xpY2VfY291bnQsDQo+ID4gKw0KPiBJTlRFTF9P
VVRQVVRfRk9STUFUX1JHQiwNCj4gPiArCQkJCQkJICBtaW5fbGlua19icHBfeDE2LA0KPiA+ICsJ
CQkJCQkgIGJ3X292ZXJoZWFkX2ZsYWdzKTsNCj4gDQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBD
YW4gZXN0X3NsaWNlX2NvdW50IGVuZCB1cCBhcyAwIGhlcmUgZm9yIE1TVCBqb2luZXIgbW9kZXMg
dGhhdCBuZWVkIG1vcmUNCj4gdGhhbiA0IERTQyBzbGljZXM/DQo+IA0KcmVtb3ZlZCB0aGUgc2lu
Z2xlLXBpcGUgZXN0aW1hdGUgZnJvbSBtc3RfY29ubmVjdG9yX21vZGVfdmFsaWRfY3R4KCkgYW5k
IGNvbXB1dGUgbW9kZV9yYXRlIGluc2lkZSB0aGUgZm9yX2VhY2hfam9pbmVyX2NhbmRpZGF0ZSgp
IGxvb3AuDQoNCj4gV2l0aCBudW1fam9pbmVkX3BpcGVzIGhhcmRjb2RlZCB0byAxLCBpbnRlbF9k
cF9kc2NfZ2V0X3NsaWNlX2NvbmZpZygpIGNhcHMNCj4gc2xpY2VzX3Blcl9saW5lIGF0IDQgYW5k
IHJldHVybnMgZmFsc2Ugd2hlbiBtaW5fc2xpY2VfY291bnQgZXhjZWVkcyA0LCBtYWtpbmcNCj4g
aW50ZWxfZHBfZHNjX2dldF9zbGljZV9jb3VudCgpIHJldHVybiAwLiAgQ2FsbGluZw0KPiBpbnRl
bF9kcF9zdHJlYW1fbGlua19yZXF1aXJlZCgpIHdpdGggZHNjX3NsaWNlX2NvdW50ID09IDAgYW5k
IGEgY29tcHJlc3NlZA0KPiBtaW5fbGlua19icHBfeDE2IHdpbGwgdGFrZSB0aGUgdW5jb21wcmVz
c2VkIHBhdGggb25jZSBzeW1ib2wgVEcgQlcNCj4gYWNjb3VudGluZyBpcyBhZGRlZCwgb21pdHRp
bmcgcGVyLXNsaWNlIGNodW5rIHJvdW5kaW5nIGFuZCBFT0Mgb3ZlcmhlYWQuDQo+IA0KPiBPbiBw
bGF0Zm9ybXMgd2l0aCB1bmNvbXByZXNzZWQgam9pbmVyIHdoZXJlIGludGVsX2RwX2pvaW5lcl9u
ZWVkc19kc2MoKSBpcw0KPiBmYWxzZSBmb3IgMiBwaXBlcywgYSBjYW5kaWRhdGUgd2hvc2UgcmVh
bCBEU0MgcmF0ZSBleGNlZWRzIG1heF9yYXRlIGNhbiB0aGVuDQo+IHNsaXAgcGFzdCB0aGUgbW9k
ZV9yYXRlID4gbWF4X3JhdGUgJiYgIWRzYyBjaGVjayBhbmQgYmUgcmVwb3J0ZWQgYXMNCj4gTU9E
RV9PSy4NCj4gDQo+IFsgLi4uIF0NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2Ry
bS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHBfdHVubmVsLmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS9p
OTE1L2Rpc3BsYXkvaW50ZWxfZHBfdHVubmVsLmMNCj4gPiBpbmRleCAyMTk5Mzk2MzQ1NjQ2Li4x
OTI0Y2MzZjE1MGNiIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3Bs
YXkvaW50ZWxfZHBfdHVubmVsLmMNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNw
bGF5L2ludGVsX2RwX3R1bm5lbC5jDQo+ID4gQEAgLTE1Myw3ICsxNTMsOCBAQCBzdGF0aWMgaW50
IGFsbG9jYXRlX2luaXRpYWxfdHVubmVsX2J3X2Zvcl9waXBlcyhzdHJ1Y3QNCj4gaW50ZWxfZHAg
KmludGVsX2RwLCB1OCBwaQ0KPiA+ICAJZm9yX2VhY2hfaW50ZWxfY3J0Y19pbl9waXBlX21hc2so
ZGlzcGxheSwgY3J0YywgcGlwZV9tYXNrKSB7DQo+ID4gIAkJY29uc3Qgc3RydWN0IGludGVsX2Ny
dGNfc3RhdGUgKmNydGNfc3RhdGUgPQ0KPiA+ICAJCQl0b19pbnRlbF9jcnRjX3N0YXRlKGNydGMt
PmJhc2Uuc3RhdGUpOw0KPiA+IC0JCWludCBzdHJlYW1fYncgPSBpbnRlbF9kcF9jb25maWdfcmVx
dWlyZWRfcmF0ZShjcnRjX3N0YXRlKTsNCj4gPiArCQlpbnQgc3RyZWFtX2J3ID0gaW50ZWxfZHBf
Y29uZmlnX3JlcXVpcmVkX3JhdGUoaW50ZWxfZHAtDQo+ID5hdHRhY2hlZF9jb25uZWN0b3IsDQo+
ID4gKwkJCQkJCQkgICAgICBjcnRjX3N0YXRlKTsNCj4gDQo+IFtTZXZlcml0eTogSGlnaF0NCj4g
Q2FuIGFsbG9jYXRlX2luaXRpYWxfdHVubmVsX2J3X2Zvcl9waXBlcygpIHBhc3MgdGhlIHJvb3Qg
U1NUIGludGVsX2RwLQ0KPiA+YXR0YWNoZWRfY29ubmVjdG9yIGhlcmUgZm9yIGFuIGFjdGl2ZSBN
U1QgcGlwZT8NCj4gDQo+IGFsbG9jYXRlX2luaXRpYWxfdHVubmVsX2J3KCkgcG9wdWxhdGVzIHBp
cGVfbWFzayB2aWENCj4gaW50ZWxfZHBfZ2V0X2FjdGl2ZV9waXBlcygpIC0+IGludGVsX2RwX2hh
c19jb25uZWN0b3IoKSwgd2hpY2ggaW5jbHVkZXMgYWN0aXZlDQo+IE1TVCBzdHJlYW0gZW5jb2Rl
cnMuICBGb3IgdGhvc2UgcGlwZXMsIGNydGNfc3RhdGUgaGFzIElOVEVMX09VVFBVVF9EUF9NU1QN
Cj4gc2V0LCB3aGlsZSBpbnRlbF9kcC0+YXR0YWNoZWRfY29ubmVjdG9yIGhhcyBhIE5VTEwgbXN0
LmRwLg0KPiANCj4gV2hlbiBpbnRlbF9kcF9jb25maWdfcmVxdWlyZWRfcmF0ZSgpIGZvcndhcmRz
IGNvbm5lY3RvciBhbmQgaXNfbXN0IHRvDQo+IGludGVsX2RwX3N0cmVhbV9saW5rX3JlcXVpcmVk
KCkgdXNpbmcgdGhlIHNhbWUgaXNfbXN0ID8gY29ubmVjdG9yLT5tc3QuZHAgOg0KPiBpbnRlbF9h
dHRhY2hlZF9kcChjb25uZWN0b3IpIGxvb2t1cCBpbnRyb2R1Y2VkIGluDQo+IGlzX2J3X3N1ZmZp
Y2llbnRfZm9yX2RzY19jb25maWcoKSwgdGhpcyBldmFsdWF0ZXMgdG8gTlVMTCBhbmQgY2F1c2Vz
IGEgTlVMTA0KPiBwb2ludGVyIGRlcmVmZXJlbmNlIG9uIHN5bWJvbCBURyBwbGF0Zm9ybXMsIGFz
IHdlbGwgYXMgY2hlY2tpbmcgcGVyLWNvbm5lY3Rvcg0KPiBzdGF0ZSBvbiB0aGUgU1NUIGNvbm5l
Y3RvciBpbnN0ZWFkIG9mIHRoZSBNU1QgY29ubmVjdG9yLg0KPiANCj4gUGFzc2luZyB0aGUgcGVy
LXBpcGUgaW50ZWxfY29ubmVjdG9yIGhlcmUgYW5kIHVzaW5nDQo+IGludGVsX2F0dGFjaGVkX2Rw
KGNvbm5lY3RvcikgKHdoaWNoIGFscmVhZHkgY2hlY2tzIGNvbm5lY3Rvci0+bXN0LmRwKSB3b3Vs
ZA0KPiBhdm9pZCBib3RoIGlzc3Vlcy4NCk9rIHdpbGwgdGFrZSBjYXJlIG9mIHRoaXMhDQoNClRo
YW5rcyBhbmQgUmVnYXJkcywNCkFydW4gUiBNdXJ0aHkNCi0tLS0tLS0tLS0tLS0tLS0tLS0tLQ0K
DQo=
