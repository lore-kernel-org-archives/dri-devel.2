Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124F1606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 08:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SdOMdNyX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4069410E150;
	Thu, 24 Dec 2026 08:11:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4CE0510E621;
 Thu, 24 Dec 2026 08:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798099863; x=1829635863;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=9jg+gt3zRCwyRf1yQiVKfKdfU/IqTsFXAihV/0cuSnY=;
 b=SdOMdNyXMcRVyqD0Ndc7gv6yk+Ntsq+IhvUnsB5+U+rFLleKbxtc7C3n
 Yvm67LIjmhPhXkFvfjBRG/M5b/YhMaYi7ay14PDzGtZhvVC1rud0IfqaY
 VDbe6LUOL9GAvnw5/cIj6FTQd1au27SaNBIB807541bYNQaRbZN34GvOM
 Jq65QGQh1QRhdYi5/ASwzak7RSa572WLsysQqYqAd1M0TIZFkJk12ikPI
 /18jMw0kjz76kg6NYs2jIX9rHN5G0RL0ifsjzzYgWOjUr9Rl3ggLf7CHD
 mexd2FORethUIDdMIdE8+9Ap+vuizWxF4A9DeYxwGRCiN4+4WxSJ1g7T4 Q==;
X-CSE-ConnectionGUID: jS2/j3aASi2uRcdTLlj3Eg==
X-CSE-MsgGUID: J/43y+QcQXy1IpoI/Awxzg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7278959"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7278959"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 00:11:02 -0800
X-CSE-ConnectionGUID: 05qQuUNWTHKFb2xA9gMULg==
X-CSE-MsgGUID: 11GfMKEZQpaBOsbkgTti/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="16648105"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 00:11:01 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 00:11:01 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 24 Dec 2026 00:11:01 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.27)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 00:11:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J5HB50TxElgJRPgglNt1aeqVQQWukQu3vF7T8IFFAsPRQZqoILeD8x4KZs2ja6nvCeHYqJP/q3GIVu/LYleDfntVLRBV9ZCwJ1zJgRVIHO1QdZNql123jy79rbuPGa4RZO5HgTdzzsvLMvWWOZj3RsghVRcOlnEHKLL3sCmosvVQkt9762gpyDB3CA2TwTHXpQDVth6wgmrVx33IHjOF76aJql/+J8S9Vkt3akxKZ1C45HPcIauSgo/o1AYrxE6JFasktMO1qQb1wGTSKzthegwm1lykHr8aQ4nmr9pA/qM2kNeOCtxXVTlzs1JT7gnDUDed/UQWDKOT3XSPBWEQ6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9jg+gt3zRCwyRf1yQiVKfKdfU/IqTsFXAihV/0cuSnY=;
 b=k1C5qbjKaghzT2jVs1eup3qrhH6fgyent7oCXQbARUO1rnECZPqJBAHDynyeX41U881hzFGTrLmhU4AMqOUnSQ1Kc11ycnYzarIkERxfV1XIiKNglUoo5gTtCXorSi34c3UgkQa2Nsu12OmP18PaJHGhwoEiV3b4iyQ3VLesvF4hchCQCxpcLkGFxi2HrNoCfd5l7lb1gQz/+PmKDqHJVphXnK47bOZb9TeUSGid5zhx3kylLqwuG3Bs/PvHvByy0GNcsBKAJp8UB2L92vSqa6h2pHwHLtsL0xao7JpjgGA1waPyqZvdVtRGLcPMhww3fl+mf1HMLX80KhmsUFhlUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by BN9PR11MB5260.namprd11.prod.outlook.com
 (2603:10b6:408:135::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 08:10:58 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436%6]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 08:10:58 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: RE: [PATCH 2/3] drm/client: Pick lower refresh rates of each output
 when probing
Thread-Topic: [PATCH 2/3] drm/client: Pick lower refresh rates of each output
 when probing
Thread-Index: AQHdk3uoRMw1u475eUW2mE6VXg2jSLdr03aAgAABwuA=
Date: Thu, 24 Dec 2026 08:10:58 +0000
Message-ID: <DS4PPFE901A304FE62B0A5FEA21F4DFA207E326A@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261224075133.3183419-1-suraj.kandpal@intel.com>
 <20261224075133.3183419-3-suraj.kandpal@intel.com>
 <sashiko-outbox-287047@kernel.org>
In-Reply-To: <sashiko-outbox-287047@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|BN9PR11MB5260:EE_
x-ms-office365-filtering-correlation-id: 1aa5dcae-a917-47c6-b7fe-08df619570f3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|376014|366016|1800799024|4143699003|11063799006|56012099006|3023799007|22082099003|18002099003|261021121427099003|261022075727099003|261022105027099003|38070700021|261028144727099003|261009221227099003|261026121527099003|261102123227099003|261026140227099003|261009223327099003|261009223027099003|261009221727099003|261009220027099003|10067099003;
x-microsoft-antispam-message-info: dOJQ8TvuWgZ4F7gv2vVa6ooV9+ZKaHnmozk+1yBgpeUggjEF2xhJ8UFuRSas5sZGNml0kFjA6SuuCEkLxGw6IBsnIt96nMOa0i23HL0qgbu8Lz4LZhQsgach7QA8BtAMVl1MxS1w6hWM+snCRXTBszc5ClxywJP2BXTQKbJNOjjXiX7TADD0XmAPj8JkRPf8pjZBcdsMdcjyvSl4aEpmUzu56tYcauwANdOHD6ZVA2Hr+qLp4PRW60ePMD4uVmDoAAbQdUw3F4nv1AoCubJeg2OYkNBpibHKdCdUz8bShe8dtdI2vamzUcxE6uY5qrkXctOk3sMu3KvMgx1UGocTkG+FlnjwWM9UoQEvycxaKjRuNWLd4R5xe7+t8CrYNbS1uyJsLAmI+NSi9sH9bl3KWp6ZDp5mP7NiAH5s3fwfzBodwssbG0s2BgX3mlceD3AlmIYXUKqx2Yr5+joFJDRNBGKpK72HjBImlbF0vy0KvCtV8p9Nw1J4Tp0tgsBwaiTfKXeR9PjjZu4tunDDtL6JwJgTx5D9pcww0lKTuj9YSpuSwp1C7md2Kkgz7bHMbT4cr8YpsoAFS7BmziKSGbpeFmH56FrZpggv0erW+LhX7sV/AwHP5q1fxdQCpTiXZ982g2vBxSy1ju9lIUUcIQbEwsMMZTr6I8E4Sux4IjyDvkQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPFE901A304F.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(376014)(366016)(1800799024)(4143699003)(11063799006)(56012099006)(3023799007)(22082099003)(18002099003)(261021121427099003)(261022075727099003)(261022105027099003)(38070700021)(261028144727099003)(261009221227099003)(261026121527099003)(261102123227099003)(261026140227099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009220027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cmMrOXQwdkYrbmNON1hzbzNSclhCSFJjU0ZuRSs3OWFUMHVLL2thZ0RuZjJq?=
 =?utf-8?B?YmdOeUsrY1VnZFE5UFBSMWpRcWZ3cjJyVmJkTzlBQ2hzUlhhOWN5VGQwNFow?=
 =?utf-8?B?VENMVW1paUpjL1V4VUwzNjNxVHh4WDdnUVU4TytPWk5iQ1pNK2ZvTE9QakpD?=
 =?utf-8?B?OUFOOFNqR3gzRnZiUDBOVDJqS2w4MXRHYlhuM29PeFI3cDhZNlZDeHZlZE1w?=
 =?utf-8?B?YU01K0pOV3g1Ukw2WGFZMXpLTGhGbHQyMnpvL2JTd0R2aXZid0VKUm1lajN5?=
 =?utf-8?B?OGl2ejkxbXVVdnI0UVdsejB3bUorTThZUGdUcFdadEtVMmlYWVhVMDRkU0dT?=
 =?utf-8?B?R0VyTlp5bFlZTUhQK0dpZlVETldTL3RuZkVwdkNiTHhTR1BUVVlDcnVUT2Fr?=
 =?utf-8?B?Z1VHeDdKTGloZVhYZjBEZVBRbk9Tb3JuWkVKVkxIcVFGYzRvYmx4TTFXZ3pW?=
 =?utf-8?B?OFBzRjdXQ3hiWFV2RjMveWlxUFp3MXY4ZGZVT3NWZjVpZzFWY0VPT0czWmdl?=
 =?utf-8?B?MzRQWitSTzFuOTI2Y28vMzYrMUVFcks0UHZscWh1SFZJOThVQkFjTFAwL3J1?=
 =?utf-8?B?Nk1seUw0elhFMmlxUlZzcmhzTGtzSmMzeWVhY3NxMDEyYXBIRVQ2aGM0dWlE?=
 =?utf-8?B?Rmg1aEhKNmRrRm55ZXphYWtBaDFzR2NOK0hUeW5ubUpScUtRcjZxMnRzWVFF?=
 =?utf-8?B?VGo2TzRyMzhvT3Jjcjl2OU41RnRCeHZUbU4xYzZMY2lOZ2hONWdUWEFYOEo1?=
 =?utf-8?B?SHZ2cXVCNWV6RVlZc3IrUXBPUGdpVnlGbmxCNU14a1lGUGhXWmdwTUE2VGxz?=
 =?utf-8?B?T0NWTjNlUHA3ZmxnUitoMWRMVEVRUnpXR0RVeUQ2anBpb1NyN3cvbXFhK3RJ?=
 =?utf-8?B?cmdDMUdtS3lyOW4vTi9ybzRGaVNIZWdwaEx3ckV5OWxYeUoxcXh2dGVtbmhU?=
 =?utf-8?B?MGFYUjZuQXl5VndhbmN2TktiZUdqVmtCaHY3OTBKbi82eEszQjduZEtvbWZT?=
 =?utf-8?B?dEpJdXlHU0pJclE5bjVmK0swTGdqVXBsMzRWbDhmeDRDcCs2Z2FhZ09VUmFU?=
 =?utf-8?B?Z3NscC9WVW00c01HV1RFcEFodlFxdVh0WDJ2OHF5dm9vUGpSaUJqZitzNVl1?=
 =?utf-8?B?ODFGcTZoQnEzb0c4cjkyblRRdHJKTWtkUTFQaWlrRGpyaEZLblpxc1crUHZ0?=
 =?utf-8?B?d3p5UVczVURFMEZIR2tUZ3RnaFl4cHlZeE9YOU4wOURtNWZQeUwzeTkrd2JZ?=
 =?utf-8?B?TWRYb0RDalY0bkpwVG9wK0IreUt0YmhNdlR1QkcxUVFueDR3SUtyRjFiSmhh?=
 =?utf-8?B?SzZuQmhXWkgrQkp5UTlrMDhyMitwd1dsQURCS3ovTlFqajRibC9hUDFMeXBj?=
 =?utf-8?B?WjdKZFk4T2dnTW1yMWFtT2didzFubE9IelBGYW1JbWthWFphbXB2Z1l0cUsv?=
 =?utf-8?B?N3dvQ01EbStqRW92SmdnRHk2V2kyVzBLZU9rZm4vZDh0K3l0NUIreWtaN25i?=
 =?utf-8?B?OFVwNisxMTlyb3lPQWtweUZaQ2QzUmR0aklMNk9xNzdKeHl0S0hlQVIyZlRV?=
 =?utf-8?B?S3VzZGZMMUlHR0h5bUN4WHV3SzNUWjZ2eExaSFMwT2pwQ3JiN3VvYXg0U0tT?=
 =?utf-8?B?OXlMdjE0TDBMSjV6MC9TUTMrUVZwNWMwemRacE5oN1I0QUdnRVBnR2xuNHVH?=
 =?utf-8?B?QlNUZDNwVVVielRPRVgzZHZacm5HdGhTRFVIMHVGN0Nlc1RpbGlhQlM1ZndG?=
 =?utf-8?B?OUVhK2dEMVRSL1JPSW9OL1dSSzdOaDNOTEtVa1JxZzFtUE1oM3haZW8xcmV4?=
 =?utf-8?B?eDNYUStZdTZ6Q2RVRjlhWUxDdlQzdXBhRHJQUDA1ajFFUVV4SnRjYXVkOHh6?=
 =?utf-8?B?NVdMNVk2M0FIREFPdk1wT0h5Sjd5L1JyUG9hSHJwQkwxNXlTTHJpMEFXWjhB?=
 =?utf-8?B?SU1ZMGR0U1NwbkNSMWNmUnJyUDd4MWFENWEwaGM2YXF2aWgrOHI0dGNMSmVo?=
 =?utf-8?B?ZG00eGo4NjZFRGZOMVVQNnI1WUlJSjV5TjlWendiNWdNeFVzcHhiRG0yNHkw?=
 =?utf-8?B?NGdVN3NTaWo3ZGpTYmNDdXpDdlN6UVIxeVJ3dXA1QzNQSEVmZG1lMlE3REVl?=
 =?utf-8?B?VlIwT21WUUM3MStoRzdWak5EZk9sSkxZUUFrMnJvU2lZWDNVaWxEVVI4MjRn?=
 =?utf-8?B?YldaRmp1SXJYZGVkYkdqZDVFcWNTSzl3R3ZJTHFxYkk1VnBPTHFHUUQ3cnh4?=
 =?utf-8?B?bWlGRGNvRk1LOTJCUktobThLSld4S0lObjNxUmpEWjVXRFdMeEcyZUQzOHNK?=
 =?utf-8?B?QlI4QmUwR0lpM0kwOGs3S1kyVEg5b3RxQkpWalR0TVpWMlU4TzhwQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: m8kO6iRiOZhV70+C49s1jh6d6u4tLBjHJRHOLqfoA3ghppAud8bGwU57BOFfMzHGCSDbozSehpUDneTrIAEhE5msltAWkE1wYLIX8etip59tMLW3wvomyCb3MpoH+2VNbMy+8dOIcqgJH+IHRjpAzuZURdqfvFgWJieJuJ+Ky9ldBzFUEiBRrLx6+rJz7Oe1O544cOSmgvNOxMs3G0MDhSzzjHPEzsRzlbooASSRjYY1A07daY4Bwx7yvFuBtC4v3ZW04kpAFi/crGQMQnDR6xWlpx4WSToMfc+lI1ZBVG2Zs7RiG01sBqdF5VfjIX/UHVbRFdCJH1R44s/9I3p16w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1aa5dcae-a917-47c6-b7fe-08df619570f3
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 08:10:58.2445 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MoMFNXs8dDx6hrAoYX9sRSR4f8/ZkPkJxr7yOd5F7dEMbd6pa7IeSaDXG3BNacfx91hX6egGTpc/xiqfb1X2Ig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN9PR11MB5260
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

PiBTdWJqZWN0OiBSZTogW1BBVENIIDIvM10gZHJtL2NsaWVudDogUGljayBsb3dlciByZWZyZXNo
IHJhdGVzIG9mIGVhY2ggb3V0cHV0DQo+IHdoZW4gcHJvYmluZw0KPiANCj4gVGhhbmsgeW91IGZv
ciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMSBwb3RlbnRpYWwg
aXNzdWUgdG8NCj4gY29uc2lkZXI6DQo+IC0gW0xvd10gZHJtL2NsaWVudDogc2lnbmVkIG92ZXJm
bG93IGFuZCB3cmFwYXJvdW5kIGluIGxvd2VyIHJlZnJlc2ggcmF0ZQ0KPiAgIHNvcnRpbmcNCj4g
LS0NCj4gDQo+IGNvbW1pdCA0MjFiYzIxODkyYzc1NGQ5ZDVmN2MxMDQxZWFhN2VmNmI3Yjc2MWRl
DQo+IEF1dGhvcjogU3VyYWogS2FuZHBhbCA8c3VyYWoua2FuZHBhbEBpbnRlbC5jb20+DQo+IA0K
PiBkcm0vY2xpZW50OiBQaWNrIGxvd2VyIHJlZnJlc2ggcmF0ZXMgb2YgZWFjaCBvdXRwdXQgd2hl
biBwcm9iaW5nDQo+IA0KPiBUaGlzIGNvbW1pdCBjb2xsZWN0cyBsb3dlci1yZWZyZXNoLXJhdGUg
bW9kZXMgb2YgdGhlIHNhbWUgcmVzb2x1dGlvbiBmb3IgZWFjaA0KPiBjb25uZWN0b3IgZHVyaW5n
IGRybV9jbGllbnRfbW9kZXNldF9wcm9iZSgpIGFuZCBzdG9yZXMgdGhlbSBvbiBzdHJ1Y3QNCj4g
ZHJtX2NsaWVudF9kZXYgZm9yIGF0b21pYyBkcml2ZXJzLg0KPiANCj4gPiBkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9ncHUvZHJtL2RybV9jbGllbnRfbW9kZXNldC5jDQo+ID4gYi9kcml2ZXJzL2dwdS9k
cm0vZHJtX2NsaWVudF9tb2Rlc2V0LmMNCj4gPiBpbmRleCBiYTMzNDQwZjE1NmJhLi5hYzcyODVh
Nzc0ZjgxIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9kcm1fY2xpZW50X21vZGVz
ZXQuYw0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9kcm1fY2xpZW50X21vZGVzZXQuYw0KPiAN
Cj4gWyAuLi4gXQ0KPiANCj4gPiBAQCAtODAyLDYgKzgyNSw3MCBAQCBzdGF0aWMgYm9vbCBkcm1f
Y2xpZW50X2Zpcm13YXJlX2NvbmZpZyhzdHJ1Y3QNCj4gZHJtX2NsaWVudF9kZXYgKmNsaWVudCwN
Cj4gPiAgCXJldHVybiByZXQ7DQo+ID4gIH0NCj4gPg0KPiA+ICtzdGF0aWMgaW50IGRybV9jbGll
bnRfbG93ZXJfbW9kZV9jbXAodm9pZCAqcHJpdiwgY29uc3Qgc3RydWN0IGxpc3RfaGVhZA0KPiAq
bGhfYSwNCj4gPiArCQkJCSAgICAgY29uc3Qgc3RydWN0IGxpc3RfaGVhZCAqbGhfYikgew0KPiA+
ICsJY29uc3Qgc3RydWN0IGRybV9kaXNwbGF5X21vZGUgKmEgPSBsaXN0X2VudHJ5KGxoX2EsIHN0
cnVjdA0KPiBkcm1fZGlzcGxheV9tb2RlLCBoZWFkKTsNCj4gPiArCWNvbnN0IHN0cnVjdCBkcm1f
ZGlzcGxheV9tb2RlICpiID0gbGlzdF9lbnRyeShsaF9iLCBzdHJ1Y3QNCj4gPiArZHJtX2Rpc3Bs
YXlfbW9kZSwgaGVhZCk7DQo+ID4gKw0KPiA+ICsJaWYgKGRybV9tb2RlX3ZyZWZyZXNoKGEpICE9
IGRybV9tb2RlX3ZyZWZyZXNoKGIpKQ0KPiA+ICsJCXJldHVybiBkcm1fbW9kZV92cmVmcmVzaChi
KSAtIGRybV9tb2RlX3ZyZWZyZXNoKGEpOw0KPiA+ICsNCj4gPiArCXJldHVybiBhLT5jbG9jayAt
IGItPmNsb2NrOw0KPiA+ICt9DQo+ID4gKw0KPiA+ICtzdGF0aWMgdm9pZCBkcm1fY2xpZW50X3Bp
Y2tfbG93ZXJfbW9kZXMoc3RydWN0IGRybV9kZXZpY2UgKmRldiwNCj4gPiArCQkJCQlzdHJ1Y3Qg
ZHJtX2Nvbm5lY3RvciAqY29ubmVjdG9yc1tdLA0KPiA+ICsJCQkJCXVuc2lnbmVkIGludCBjb25u
ZWN0b3JfY291bnQsDQo+ID4gKwkJCQkJY29uc3Qgc3RydWN0IGRybV9kaXNwbGF5X21vZGUNCj4g
Km1vZGVzW10sDQo+ID4gKwkJCQkJc3RydWN0IGxpc3RfaGVhZCBsb3dlcl9tb2Rlc1tdKQ0KPiA+
ICt7DQo+IA0KPiBbIC4uLiBdDQo+IA0KPiA+ICsJCWxpc3RfZm9yX2VhY2hfZW50cnkocHJvYmVk
LCAmY29ubmVjdG9yLT5tb2RlcywgaGVhZCkgew0KPiA+ICsJCQlpZiAocHJvYmVkLT5oZGlzcGxh
eSAhPSBtb2RlLT5oZGlzcGxheSB8fA0KPiA+ICsJCQkgICAgcHJvYmVkLT52ZGlzcGxheSAhPSBt
b2RlLT52ZGlzcGxheSB8fA0KPiA+ICsJCQkgICAgKHByb2JlZC0+ZmxhZ3MgXiBtb2RlLT5mbGFn
cykgJg0KPiA+ICsJCQkgICAgKERSTV9NT0RFX0ZMQUdfSU5URVJMQUNFIHwNCj4gRFJNX01PREVf
RkxBR18zRF9NQVNLKSB8fA0KPiA+ICsJCQkgICAgKHByb2JlZC0+cGljdHVyZV9hc3BlY3RfcmF0
aW8gIT0gbW9kZS0NCj4gPnBpY3R1cmVfYXNwZWN0X3JhdGlvICYmDQo+ID4gKwkJCSAgICAgcHJv
YmVkLT5waWN0dXJlX2FzcGVjdF9yYXRpbyAhPQ0KPiBIRE1JX1BJQ1RVUkVfQVNQRUNUX05PTkUg
JiYNCj4gPiArCQkJICAgICBtb2RlLT5waWN0dXJlX2FzcGVjdF9yYXRpbyAhPQ0KPiBIRE1JX1BJ
Q1RVUkVfQVNQRUNUX05PTkUpIHx8DQo+ID4gKwkJCSAgICBkcm1fbW9kZV92cmVmcmVzaChwcm9i
ZWQpICsgMSA+PQ0KPiBkcm1fbW9kZV92cmVmcmVzaChtb2RlKSB8fA0KPiA+ICsJCQkgICAgcHJv
YmVkLT5jbG9jayA+PSBtb2RlLT5jbG9jaykNCj4gPiArCQkJCWNvbnRpbnVlOw0KPiANCj4gW1Nl
dmVyaXR5OiBMb3ddDQo+IENhbiBkcm1fY2xpZW50X2xvd2VyX21vZGVfY21wKCkgb3ZlcmZsb3cg
YSBzaWduZWQgaW50IHdoZW4gY29tcGFyaW5nDQo+IHJlZnJlc2ggcmF0ZXMgZnJvbSBkcm1fbW9k
ZV92cmVmcmVzaCgpPw0KPiANCj4gZHJtX21vZGVfdnJlZnJlc2goKSB0cnVuY2F0ZXMgaXRzIERJ
Vl9ST1VORF9DTE9TRVNUX1VMTCgpIHJlc3VsdCB0byBhDQo+IHNpZ25lZCBpbnQuICBBIERpc3Bs
YXlJRCBUeXBlIEkgbW9kZSB3aXRoIGEgbXVsdGktR0h6IHBpeGVsIGNsb2NrIGFuZCBtaW5pbWFs
DQo+IHRvdGFsIHRpbWluZ3Mgb24gYSBkcml2ZXIgd2l0aG91dCBhIHBpeGVsLWNsb2NrIGNhcCAo
c3VjaCBhcw0KPiBib2NocykgY2FuIHRoZXJlZm9yZSByZXR1cm4gYSBuZWdhdGl2ZSB2YWx1ZS4N
Cj4gDQo+IEJlY2F1c2UgZHJtX2NsaWVudF9waWNrX2xvd2VyX21vZGVzKCkgZG9lcyBub3QgcmVq
ZWN0IG5vbi1wb3NpdGl2ZSByZWZyZXNoDQo+IHJhdGVzLCBzdWNoIGEgbW9kZSBwYXNzZXMgdGhl
IHZyZWZyZXNoIGNoZWNrIGFuZCBlbnRlcnMgbG93ZXJfbW9kZXMgZXZlbg0KPiB0aG91Z2ggaXRz
IGFjdHVhbCByZWZyZXNoIHJhdGUgaXMgaGlnaGVyLg0KPiANCj4gV2hlbiBsaXN0X3NvcnQoKSBj
b21wYXJlcyB0aGF0IG5lZ2F0aXZlIHZhbHVlIGFnYWluc3QgYSBwb3NpdGl2ZSByZWZyZXNoIHJh
dGUsDQo+IGRybV9tb2RlX3ZyZWZyZXNoKGIpIC0gZHJtX21vZGVfdnJlZnJlc2goYSkgb3ZlcmZs
b3dzIHNpZ25lZCBpbnQgYW5kIGJyZWFrcw0KPiBjb21wYXJhdG9yIHRyYW5zaXRpdml0eS4gIFJl
amVjdGluZyBub24tcG9zaXRpdmUgdnJlZnJlc2ggdmFsdWVzIGFuZCB1c2luZw0KPiBjbXBfaW50
KCkgaW5zdGVhZCBvZiBzdWJ0cmFjdGlvbiBhdm9pZHMgYm90aCBpc3N1ZXMuDQo+IA0KDQoNCkht
bSwgZHJtX21vZGVfdnJlZnJlc2goKSByZXR1cm5zIHRoZSByb3VuZGVkIHJlc3VsdCBhcyBhbiBp
bnQsIHNvIGEgbW9kZSB3aXRoIGFuIGFic3VyZCBwaXhlbCBjbG9jayBhbmQgdGlueSB0b3RhbHMg
Y2FuIHdyYXAgbmVnYXRpdmUsIGFuZCB0aGUgc3VidHJhY3Rpb24gY2FuIHRoZW4gb3ZlcmZsb3co
SGlnaGx5IHVubGlrZWx5IHNjZW5hcmlvKQ0KVGhhdCBuZWVkcyBhIGJvZ3VzIG1vZGUgb24gYSBk
cml2ZXIgdGhhdCBkb2Vzbid0IGNhcCB0aGUgcGl4ZWwgY2xvY2ssIGFuZCBpdCB3b3VsZCBvbmx5
IGxlYXZlIHRoZSBsaXN0DQp1bnNvcnRlZCwgYnV0IHNpbmNlICBpdCdzIGNoZWFwIHRvIGF2b2lk
OiBpbiB2MiBJJ2xsIHNraXBzIG1vZGVzIHdob3NlIHJlZnJlc2ggcmF0ZSBpc24ndCBwb3NpdGl2
ZSBhbmQgY29tcGFyZXMgd2l0aCBjbXBfaW50KCkuDQoNCg0KUmVnYXJkcywNClN1cmFqIEthbmRw
YWwNCg0KPiAtLQ0KPiBTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMv
cGF0Y2hzZXQvMjAyNjEyMjQwNzUxMzMuMzE4MzQxOS0NCj4gMS1zdXJhai5rYW5kcGFsQGludGVs
LmNvbT9wYXJ0PTINCg==
