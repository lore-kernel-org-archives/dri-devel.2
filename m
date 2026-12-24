Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A51606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 04:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=epJ4Hnwt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 575BF10E165;
	Thu, 24 Dec 2026 04:44:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 524E810E165;
 Thu, 24 Dec 2026 04:44:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798087486; x=1829623486;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=ctW1IM7vYwTWYKjGgTcWRrGy/WPxJnotcv5eW8HBZ6Q=;
 b=epJ4HnwtqJeZDQWKP3eSUop4MuY36V0K2rj0PfF7uwhOsNrfRrRuOL36
 IYl+FvQ5Wp/ZXySpmCjDQWiOrpBNGUGtjAjDh7CDW1cvAZlZKdfrbFKO7
 sdMv695JNgKX5+/SsIpZPXfgpF3EOGxGNXvd4cYgRHBUleolXCkF0a17/
 kLkc/DbA6x2mUm/+38b0gpNRlPrgJBWPuJxu46nLKq5M0Ds5P519bIygw
 sif/5zjK2FErTKmQETh9jhgnigEFwE9CeJ84x5EY85JBTFboP6bmTEhgG
 L/UWSS4wxr7wUE1B3CJ0LjI1XjE2W/Qm1UzCdFSpnf7in+pPczKt6HRj7 Q==;
X-CSE-ConnectionGUID: 43cf/cTdSOypTE8YRuY0Cg==
X-CSE-MsgGUID: 876RFnwCT++AX42srRogsw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7202251"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7202251"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 20:44:45 -0800
X-CSE-ConnectionGUID: k1nYVyL1Q2eTaxD3aoN1Rg==
X-CSE-MsgGUID: 14LDdCxTSHO510GhbKU4/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="19976354"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 20:44:45 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 20:44:44 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 20:44:44 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.6) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 20:44:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E75nrN1R7ctANjWqaANXMQQmSIAt41grl0Z6VnSdXMWIJ4EujYzkYhmJu4Wx2q0tQreKRe7bn37ShWfKQnp6zHrYgvAofuA5US5PJIyxtxB08uzkxxUDqJBSxOML5d/gw3H3NPpf1PUhD+5rGsMBRxg9YGQYDtlV+Bw0iHwSCbCcFmfAOXoABW74Bz3yyQFROwL/M6zI+uLAeCVFrzmXH99JPAVMIdXAuoyt6rMyH1AxRGdzO9sfRizh5XJ++Ty304rWbpp4x/AO5ADhOeuZyebPWwdCXIZsVXcBYu+fF5XRa3bUgNvV+oobdAzDzE5ZlJI597dItv8cWfQOtCPjyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ctW1IM7vYwTWYKjGgTcWRrGy/WPxJnotcv5eW8HBZ6Q=;
 b=blT+3Au4DtZiCSsl43s+YRxvvlGnTZkFtZcKcvjpJ9zEAXX0Tsx7iOt0ILZaRVEBuK9LMQlnbtJ0mVFRiDi9TV/e5O3sdT8WHFZGafKcaVGIuUjrtU2d4xcgnveNABCi3Kj6VT0c1Kgo5vUfdurPnWh/p1dyLIbOZPPijlHw7vQRCTzXaA2JxWdY38lNhVVhUr5eY6r0dyJDPO6RO6756xGgOICwnPpos+BIXTHnahCSWkiMIDtOhembJpQoEIec56qzLbro+v7CY1qdYAALKOGUb3sPR6cLdbbQSWbgcXFDyLHNi5k257MiOVMnsBg5X3RrcF8d4La8Co/ZdmpEvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by PH0PR11MB5062.namprd11.prod.outlook.com (2603:10b6:510:3e::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 04:44:42 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 04:44:42 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v7 11/13] drm/dp: Add a helper for the DP BW margin
 overhead
Thread-Topic: [PATCH v7 11/13] drm/dp: Add a helper for the DP BW margin
 overhead
Thread-Index: AQHdiH6MU7iiYLUT4k+neWUptolKDbdV9DOAgBW9elA=
Date: Thu, 24 Dec 2026 04:44:42 +0000
Message-ID: <SJ0PR11MB50395801935D77A222B1BD91BA26A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
 <20261210-vlk-64036-dp-symbol-tg-v7-11-3565f5ad9bf3@intel.com>
 <sashiko-outbox-260557@kernel.org>
In-Reply-To: <sashiko-outbox-260557@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|PH0PR11MB5062:EE_
x-ms-office365-filtering-correlation-id: f97674c9-387e-43d5-3a32-08df6178a02e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899002|1800799024|23010399003|366016|376014|18002099003|38070700021|22082099003|10067099003|261026140227099003|261022105027099003|261026121527099003|261102130727099003|261028144727099003|261009221227099003|4143699003|56012099006|11063799006|261009223027099003;
x-microsoft-antispam-message-info: I09nFvEKwovLSIMOi8YLXrq1HyQzbKFxpdcffxXa8xCzP7I+7ckiXuhhATc3pFeHDQLm2uNP0+tI4Za5e7YSEmP9q35HuBVrcj1JXpjk4wnOrnVqBwd5MNHMi6+L0hfT5ctb7q8g+JvyedzBVNCJ6/FEJNPdoBbY3GHwcc27G6mvgfdXMTPBXrimiSJlIR1/linkIzOPS/HKePu7ytpKsQLu0z8urQK39nbzHCAXGviRHpcceYpQ+ngZh2WnMKiXZ8//5dJPDPE6jl7tZzRs0N91tRWS1ezkgF3mKQsDLnHad6kAplv7j0Kp0OfWEU3dbVmF0NIjzdGx+PQ5IDAC756Bti9XFev+GGwxNTWCRSdLEnge/xC9CiORWbn3DjCNFUcrFWNpDQ7pLYCWWvgbD6UWzN1J50Gui/IKlmYMm6l4+sPHIzFqBuCnEyXyQBSKAgTJ45PtvvaH0KYvauj1QtjGOY8cXBty1F2+XIufxQPDIXkz+Asus4ldi4nzK6+lKeFTu7+dox1jePGSoHq7FE+IGY36686Pk6+VPLPJ+YkuxiDJQaXuweEoOzCIWKmxPxe3xg4q1YjtW1YRudSfgghu1YIMT7VDO6VTZNoFYXBaQpWHcsbfaOp5xUx5bZ5u+GHNY//bm6NED6ECacd/aLu4QdeXfFNPONS/zfNyxlM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899002)(1800799024)(23010399003)(366016)(376014)(18002099003)(38070700021)(22082099003)(10067099003)(261026140227099003)(261022105027099003)(261026121527099003)(261102130727099003)(261028144727099003)(261009221227099003)(4143699003)(56012099006)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VTc2Wm9IQ1I5WWtzcFJJelFPZDhGYU9HWDZya21la28vc1FaaXNIQW15TWdu?=
 =?utf-8?B?Yi9iNWE3Q3JGTnpoNWxtZzBlak42MHRwTXltZHFTc3NZL0cwUllPbGZjWUNK?=
 =?utf-8?B?eDZLc1Q1cXBZa3JxZjVWdEVjRDd3MkhMVjlQUW8zM081WTE2NVhwdUQreS9w?=
 =?utf-8?B?OGhGc3kxUkV5L2hPOXZaYnBWajNkT25pSkc1c3Vtc1I2NS8vOEVGMVRzR2dC?=
 =?utf-8?B?VWNrenlHbW5qVlYyZE9yVHJ5NHdjVHV2eHNsZ21Za3h1WkQ5UnpPaU9Kblpw?=
 =?utf-8?B?b2x2WTNLd0JmWUJqWW1HUGk4eHlhSE9iRGI2dTc4d2lVaFc4akZ2MHh6K010?=
 =?utf-8?B?VEtlZk5aaHJpeVpRcllFRlNGbVg5ZTdleG5JeGZ0NGJwZ2RubndxTG1BVEtK?=
 =?utf-8?B?bDRUV1phdmQyVEg4WG5VSHMrNGk4MkEzMnFlT2ErNW5EQm5DckdnSTFsTk1n?=
 =?utf-8?B?QUJ5ZzdGeUhkcmJmbUQyQnVIcGcrMFgreGlmUmdJSnQzV0FrODFGbnFnR0x0?=
 =?utf-8?B?N0xDdG9MREE2b0Z3T3RBRzhta3JvQmpDMGRvVkk4OHIwR3ZRRWYzNDFzWk9j?=
 =?utf-8?B?NXhwcnNkV1JOc0ZoeGdsbGVZaXFPQ0c4eHBvL3o0djgvWFBpeEcraVNPaVhh?=
 =?utf-8?B?TEg5TDF2NkcvTUdxWE9lbmo0dk9ncllNZHBsRGZESnR4dU1QMHVhaXRqZmlW?=
 =?utf-8?B?Vk8rUmc5VmU4VDhSdCsydDRjb1BPVXd6SUF0NGFyalVSRndhZi92OGNZMnRm?=
 =?utf-8?B?dUZJTkVweCtuTHpwSUhVQkZGRzVzWWxsbmhCSXNPOTYyMGlEZmlJQWtpMVVB?=
 =?utf-8?B?NEYwQWR1Szg2dlhmWklQZms5dXd5SkFvMXNHQmJrczJrVnNoeVlzZlRaQ2Rj?=
 =?utf-8?B?Wk5ldFZybXF5UExKYTAxTTBIVXdEZ0QxS1plVithYnJNcFFFOUc0d0FCTHNo?=
 =?utf-8?B?bXk5bVBpSFRVb1dHaEo5T1k0Yzl2dzAyTGx6MUcwMW52QUtwNVNvc0w3U2Jr?=
 =?utf-8?B?UXlEZE1hcm9ubUxXOTFKSkVGMjBpcHlJUUtObjJWbHRxSHhNbSt6VHVwSG96?=
 =?utf-8?B?NGtabit6NUFKWGZnUm5LM3FqUklVSWtuOG5OYWo4MTFGNk83MTVPSlJUTWkx?=
 =?utf-8?B?OWN4Z3lleDdRdUplU2RZbGxHQ0plYU5Uemx0MHdDSERyVzFzbDNuMFFrTUw2?=
 =?utf-8?B?bHNicGkrcEx5T2JjUnQ2V20rRUpqVGEzVUxraHJ1Nk5iRllpckcwWkttUW9j?=
 =?utf-8?B?YmhLNUVWeDBCY3NPbHNXMVgyREU5eG9CSjVCdW02ZXgrOU5LQ0xyME9aTi9W?=
 =?utf-8?B?UGZrMW1xQ2tUZk8reTFtLzhCOGQ0amVubDU0RzFCeHhwYVd6TjFLUWxycG5i?=
 =?utf-8?B?OC9EcWo3NTRVd1VuaUdzbXFhS2ZxVCtWeUdCWTEveVdDd3N6OWx2cXdBQm1L?=
 =?utf-8?B?THZaZStoK1Vqd1kxTXR4eStHTVVXTGF6YzYxa3I5amc2Z1huNkMrUzdaRjNF?=
 =?utf-8?B?bk1tQkdVNkI4R1pkRE1OZXRsRlFwa2NXYXVHeVRyRTlRbUdLZTBMOGRmNnNK?=
 =?utf-8?B?UWRrbHVjdXU4S0FNektOZTNnUkhWV1Y3K3BNcHhRUDRCQU9IM3IzUkg1dzA1?=
 =?utf-8?B?UEF3eXN2UUNVQVNNUDA3MVRHWlFQL2tUUE9DTXFHSEwrUllPNWRWcjU4Sjlq?=
 =?utf-8?B?Y3BLZk1oUzBITUowR2xuNnFBOUpDNzArYjFIbXZEOEFTRXptY2JkWERzQ0cy?=
 =?utf-8?B?VUcxSG9ON0I1NndRTXc5dlJsSHhQYWxiOXMveHF2emZnOE51YU9KTEp6d1ZZ?=
 =?utf-8?B?R09FNjF1TVZTUFNPTU9jenNpQ3hIZUpXU3NSc0FWU3ZvSTNYSFkwYW9MNTNi?=
 =?utf-8?B?bnlQTi9lKzJXaXFuSS9IUnd5WWlZL0RCcGREVXhhTElYVHJWMEl0STBLNEQ1?=
 =?utf-8?B?S3hmR0dnYVc5UXVIMnJ4MzlhQW5VUWJFdXJYdTcxU0UzbWx3WGhndThMcytt?=
 =?utf-8?B?T01RV084ZTRjc1NZeTlYcmlGazJ1dWFOTERSUUc0eWNYdkF5bVFIeVAvL0lI?=
 =?utf-8?B?U3ZGK3JkZnJsNHNTRHlOK2toZGZ2TFYwQlNic1FTZFpuaGNKVlhIdkR1Y3dM?=
 =?utf-8?B?UXNPd3g5NzhHajFranhFbWVVS01XWWpMVWoxekh4bDYremRpTmxSbEFFVWRs?=
 =?utf-8?B?OVRGaldQbDNHQXNkQzU4SDVIem5qcHZBY1F6d04ybGtlN085UjIrWmk3Z0tW?=
 =?utf-8?B?OWFvZTJyTURTcmU4T1kyMG9YYUZBbmg0V1AyUmJtWktIQm1yb2o5VU1raHFG?=
 =?utf-8?B?ZkZlYzJTbWZZdkNCL2JkSjNudU1jcFpzeEpVZ0VVTUl3VkhaQ2xuQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: XTCfmX9BVl7REzwz4I+OzTvYjNy5pkuh/fZYaG+C42WtJnxcTaqGE3Ak4fO11E0OU/ibf9xyhYcflFEAbMoWn0ZyMkDYgq6or/pYcW6dMTKgwfT5JBKZRMl4eEJlSCuJr0G1wfkL5f1p9dJ540sw3X1Mj4xIBUolB4FCz34rXMqUtrIn+r8c4rPA7InRm2ejf4x1posNoqu2+0uqCJsnZr8+4Jf+lrTSA97a5dywIBKjRJh7/an9spDT9NT07iSge01nUELtMHYj+2zamdgDV2zNU5txxVgJ9Sry+I3dCDyN7rye9c6I1lo6RG+4hZboqKcUkvTOgU6TDXLD1NCY9w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f97674c9-387e-43d5-3a32-08df6178a02e
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 04:44:42.0846 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: aRHcM60kHsyUfFBXruODrDkQIK0oTXeFiGUS1l0j/nmDPEkQvPdPVKNb7tvwHqcOzPy+46MG/VMYileQcTlCJw==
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
MTAsIDIwMjYgMjoxNCBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjcgMTEvMTNdIGRybS9kcDogQWRkIGEgaGVscGVyIGZvciB0aGUg
RFAgQlcgbWFyZ2luDQo+IG92ZXJoZWFkDQo+IA0KPiBUaGFuayB5b3UgZm9yIHlvdXIgY29udHJp
YnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlhbCBpc3N1ZSB0bw0KPiBj
b25zaWRlcjoNCj4gLSBbTG93XSBkcm0vZHA6IHdyb25nIERSTV9EUF9PVkVSSEVBRF8qIGZsYWcg
bmFtZXMgaW4NCj4gICBkcm1fZHBfYndfbWFyZ2luX292ZXJoZWFkKCkgZG9jDQo+IC0tDQo+IA0K
PiBjb21taXQgNDhiYTkyY2VhNmYwNDc3OGZhNjk5YTNlOTVmODlhNjZhYjFiNGRiNQ0KPiBBdXRo
b3I6IEFydW4gUiBNdXJ0aHkgPGFydW4uci5tdXJ0aHlAaW50ZWwuY29tPg0KPiANCj4gZHJtL2Rw
OiBBZGQgYSBoZWxwZXIgZm9yIHRoZSBEUCBCVyBtYXJnaW4gb3ZlcmhlYWQNCj4gDQo+IFRoaXMg
Y29tbWl0IHNwbGl0cyB0aGUgU1NDL1JFRl9DTEsgYW5kIEZFQyBtYXJnaW4gb3ZlcmhlYWQgY2Fs
Y3VsYXRpb24gb3V0IG9mDQo+IGRybV9kcF9id19vdmVyaGVhZCgpIGludG8gYSBuZXcgZXhwb3J0
ZWQgaGVscGVyLA0KPiBkcm1fZHBfYndfbWFyZ2luX292ZXJoZWFkKCkuDQo+IA0KPiA+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vZGlzcGxheS9kcm1fZHBfaGVscGVyLmMNCj4gPiBiL2Ry
aXZlcnMvZ3B1L2RybS9kaXNwbGF5L2RybV9kcF9oZWxwZXIuYw0KPiA+IGluZGV4IDJiNmNlMDU1
NTZiMGQuLjhkYzg3M2ZhNjQzZTggMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2Rp
c3BsYXkvZHJtX2RwX2hlbHBlci5jDQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2Rpc3BsYXkv
ZHJtX2RwX2hlbHBlci5jDQo+ID4gQEAgLTQ3NzMsNDUgKzQ3NzMsMjMgQEAgaW50IGRybV9kcF9s
aW5rX3N5bWJvbF9jeWNsZXMoaW50IGxhbmVfY291bnQsDQo+ID4gaW50IHBpeGVscywgaW50IGRz
Y19zbGljZV9jb3VudCwNCj4gPiBFWFBPUlRfU1lNQk9MKGRybV9kcF9saW5rX3N5bWJvbF9jeWNs
ZXMpOw0KPiA+DQo+ID4gIC8qKg0KPiA+IC0gKiBkcm1fZHBfYndfb3ZlcmhlYWQgLSBDYWxjdWxh
dGUgdGhlIEJXIG92ZXJoZWFkIG9mIGEgRFAgbGluayBzdHJlYW0NCj4gPiAtICogQGxhbmVfY291
bnQ6IERQIGxpbmsgbGFuZSBjb3VudA0KPiA+IC0gKiBAaGFjdGl2ZTogcGl4ZWwgY291bnQgb2Yg
dGhlIGFjdGl2ZSBwZXJpb2QgaW4gb25lIHNjYW5saW5lIG9mIHRoZQ0KPiA+IHN0cmVhbQ0KPiA+
IC0gKiBAZHNjX3NsaWNlX2NvdW50OiBudW1iZXIgb2Ygc2xpY2VzIGZvciBEU0Mgb3IgJzAnIGZv
ciBub24tRFNDDQo+ID4gLSAqIEBicHBfeDE2OiBiaXRzIHBlciBwaXhlbCBpbiAuNCBiaW5hcnkg
Zml4ZWQgcG9pbnQNCj4gPiArICogZHJtX2RwX2J3X21hcmdpbl9vdmVyaGVhZCAtIENhbGN1bGF0
ZSB0aGUgbWFyZ2luIEJXIG92ZXJoZWFkIG9mIGENCj4gPiArIERQIGxpbmsgc3RyZWFtDQo+ID4g
ICAqIEBmbGFnczogRFJNX0RQX09WRVJIRUFEX3ggZmxhZ3MNCj4gPiAgICoNCj4gPiAtICogQ2Fs
Y3VsYXRlIHRoZSBCVyBhbGxvY2F0aW9uIG92ZXJoZWFkIG9mIGEgRFAgbGluayBzdHJlYW0sDQo+
ID4gZGVwZW5kaW5nDQo+ID4gLSAqIG9uIHRoZSBsaW5rJ3MNCj4gPiAtICogLSBAbGFuZV9jb3Vu
dA0KPiA+IC0gKiAtIFNTVC9NU1QgbW9kZSAoQGZsYWdzIC8gJURSTV9EUF9PVkVSSEVBRF9NU1Qp
DQo+ID4gLSAqIC0gc3ltYm9sIHNpemUgKEBmbGFncyAvICVEUk1fRFBfT1ZFUkhFQURfVUhCUikN
Cj4gPiArICogQ2FsY3VsYXRlIHRoZSBwYXJ0IG9mIHRoZSBCVyBhbGxvY2F0aW9uIG92ZXJoZWFk
IG9mIGEgRFAgbGluaw0KPiA+ICsgc3RyZWFtIHdoaWNoDQo+ID4gKyAqIG9ubHkgZGVwZW5kcyBv
biB0aGUgbGluaydzDQo+ID4gICAqIC0gRkVDIG1vZGUgKEBmbGFncyAvICVEUk1fRFBfT1ZFUkhF
QURfRkVDKQ0KPiA+ICAgKiAtIFNTQy9SRUZfQ0xLIG1vZGUgKEBmbGFncyAvICVEUk1fRFBfT1ZF
UkhFQURfU1NDX1JFRl9DTEspDQo+IA0KPiBbU2V2ZXJpdHk6IExvd10NCj4gU2hvdWxkIHRoZXNl
IGZsYWcgbmFtZXMgdXNlIHRoZSBEUk1fRFBfQldfT1ZFUkhFQURfIHByZWZpeCBpbnN0ZWFkIG9m
DQo+IERSTV9EUF9PVkVSSEVBRF8/ICBUaGUgbWFjcm9zIGRlZmluZWQgaW4NCj4gaW5jbHVkZS9k
cm0vZGlzcGxheS9kcm1fZHBfaGVscGVyLmgNCj4gYW5kIGNoZWNrZWQgaW4gZHJtX2RwX2J3X21h
cmdpbl9vdmVyaGVhZCgpIGFyZQ0KPiBEUk1fRFBfQldfT1ZFUkhFQURfRkVDIGFuZCBEUk1fRFBf
QldfT1ZFUkhFQURfU1NDX1JFRl9DTEssIHNvDQo+IHRoZSBkb2MgbmFtZXMgbm9uZXhpc3RlbnQg
ZmxhZ3MuDQo+IA0KT2sgcmVuYW1lZCBEUk1fRFBfT1ZFUkhFQURfIHRvIERSTV9EUF9CV19PVkVS
SEVBUl8NCg0KVGhhbmtzIGFuZCBSZWdhcmRzLA0KQXJ1biBSIE11cnRoeQ0KLS0tLS0tLS0tLS0t
LS0tLS0tLS0NCg0KPiAtLQ0KPiBTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28u
ZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTAtdmxrLTY0MDM2LWRwLQ0KPiBzeW1ib2wtdGctdjctMC0z
NTY1ZjVhZDliZjNAaW50ZWwuY29tP3BhcnQ9MTENCg==
