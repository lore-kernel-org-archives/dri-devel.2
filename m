Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BB5606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 04:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ks2UGHtZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 448F310E14F;
	Thu, 24 Dec 2026 04:36:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43B0910E2C8;
 Thu, 24 Dec 2026 04:35:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798086957; x=1829622957;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=7/rN07su1CuhNaQbI/Bqv/1Cvg437xRg/iEzWGlV46c=;
 b=ks2UGHtZxUARAvDNnfv8wKAVP95kfP35OrsGhouaNnozYq6/gKiaVnKf
 vFsSjGMsVqcmRYj5mN1oW/7V56uRugGX9kefxzlGi3+Y4AXZQUVIcmU3y
 omAg2GVbxMwPjSUJcd57thqKq47lsIbhrhbQh/BH9T8GfZpcG7EKHhOHb
 Wx4XNGuJ655Cu0wAEs6I/f88qyB+xXRoSz5fhuFpENJ+F2kGcRr8lZS4U
 anEEJpUKJx6axQIuu2Gg6VvUPgQFIQyGWYy6SuAnutCzu6aaajwh7LOjI
 qhatg80BLdd+1BNe+nXt438Qc7JfTGQT4vn6S/fSKh2cxLBuyqAYNyFxi g==;
X-CSE-ConnectionGUID: boKVpIRoRlW/buujmM7rxA==
X-CSE-MsgGUID: o/FaP4dqRJy8Fc/r8PtjOA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7098013"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7098013"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 20:35:56 -0800
X-CSE-ConnectionGUID: s8P9VC/2SUe9fpmvRJKwgQ==
X-CSE-MsgGUID: 0ZhA4Xr7SoSqSDwfPg79pA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="16276263"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 20:35:47 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 20:35:44 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 20:35:44 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.45) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 20:35:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sinynNRJm152YxTlGt4MjKlsWfsJ2bvxer3IVS0PbLo5IT7ddV7xW1UECGQmOaGGaIFWSxnK9NIry8ednWAJDMxoljEus2XDm/cA6aDVK2F5zZgTzQw4zAfIom36rH0YXmyJilm60oAMou8BIe/Ytn8sClLg/10KflhlDkpcEAJ4jOsgoo9rfaw+VfnaP4FCKIkxvxKibqdt8utHE7P3daEs+ui4tNoWjvIK0aHqg6pz8n1WERm9wfBQlbv+3oDb9HJdnUhHYGl/MdJxXdarjlncJ0kGbDm+0A9ktPL8kmzRzVmiZiDwBzbo/g9zZy3nGEaKVv9W2lBhK3E04cUuHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7/rN07su1CuhNaQbI/Bqv/1Cvg437xRg/iEzWGlV46c=;
 b=ny3G7yonTc2b66gPaVg/bvxpFcc6EsOl89yb9dCGGY5SfTK91dJnPZngiOxxLzmaui+DHbDlfmJ0FF4bH5k1RkL/2GxKbq1QRY7NbHnWd9NoduF4K+lbRJpayyB6bfYKweaZAG95HLCoIlplimCOJq3S1b7MMJdBhUWjXEZxHeGHhtOmU+Tt4ffBkbUXHnRETilSwrx1qCMGC05GcZb4cjT43l3pdGMcZlXSmX5jMtReSQJcRBaoDdC7k351vGd2WNa3WsycVV1k7OnvTn5rwJYFMfh+M2Xn7eshJvsI5FCtVSK225bd3AZkDfy04A/fj7OKv9DTaAGYRky5HPVBQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by DM4PR11MB6066.namprd11.prod.outlook.com (2603:10b6:8:62::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 04:35:40 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 04:35:39 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v7 07/13] drm/i915/display: Program the DP symbol based
 timing generator
Thread-Topic: [PATCH v7 07/13] drm/i915/display: Program the DP symbol based
 timing generator
Thread-Index: AQHdiH6AJPFq6U4rtkeMjt8+YdSLgbdV8lOAgBW1/RA=
Date: Thu, 24 Dec 2026 04:35:39 +0000
Message-ID: <SJ0PR11MB5039244B789AC3DACE0C68A4BA26A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
 <20261210-vlk-64036-dp-symbol-tg-v7-7-3565f5ad9bf3@intel.com>
 <sashiko-outbox-260545@kernel.org>
In-Reply-To: <sashiko-outbox-260545@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|DM4PR11MB6066:EE_
x-ms-office365-filtering-correlation-id: fcec4198-ac7b-42c5-2639-08df61775ce0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|10067099003|18002099003|22082099003|3023799007|261009223027099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|11063799006|4143699003|56012099006|261028144727099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info: rc7W2MukZ9e8tcPKy1LruW0dM44UcN+unggTh4htCXaQvUhSUSedO9WHWlDPTNLZ4pCuh8g+rzGZD4cCj7qWIxeQGLvYvLBhZ86+wepyjoFYIL6O+wGXTNuEEzFhNK8zU72QH9q6PrAkwALMg2fs/QtDXLNWA/+6NYZsUZaAjvVqVqNph2jdSCSXaoZAhtSp6N0XdXbuFGCw9u6VlJUbqEX68GLDvytqa24elk+Tg+s/xre7DBDLHPEwq+zT40cALtjzEC+o6e2ggMMdXdYf794Qa8nP5mc5O3LYNCvcNRywoNJAE3N/m6tEq+3wYyHU2yZtwYCbabdmyRVkoELybU/dOHjozlrBQZDEpEMTSq1MTchSPtUHZ1eJKbIz9zbAL++VMlDAUVC+4zclgzzuBS3+ZCkbfGVD/MBmOzIM8RZcG4l5pcAMPnIWk2DwzbH5DVkJkqnNiukxYSmnxdkVQpbRxqTren36u/Fn6a92tW1GrBEty+i5CJsbGaNGBATuZ8WoG4D6PmPu4HndffWeTIZUdtp6A6KVlB6je9ipds+ej+W7R7Y6wZR9dHTnj3enzq2fO+YdVE1+8sVcQRds82e2IcFrDWHrP5EE+tekxhUWa0wNRwiIB1Lp2M+Fu4kdC4UE7wimf8OI37LQaEw/iuHUAe9wm6/0erayGOXe5m4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(10067099003)(18002099003)(22082099003)(3023799007)(261009223027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(11063799006)(4143699003)(56012099006)(261028144727099003)(261102123227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?N3ptbG8xWWlNNkZDcGxXMFdCSXdNamNjQ25Cdk13WWh5dk95dTUxWkJFTWhN?=
 =?utf-8?B?OVR6R2FNSmZ1ak9tZXkxVEtscDNxR2k1eVg4cW5WSG14WkhRUzdPd29RMERZ?=
 =?utf-8?B?NWJjdWZGblpEQitxWDRZUHEyWUdHZTNwSnRyMGNNWDRkd0J0ZVZySnNwZEFB?=
 =?utf-8?B?ZzFRUGk2ZzMrU21XTmtsUEJzS083cktKRnd5cENOa1hSUE5hd2dlWXJlYzlh?=
 =?utf-8?B?YkdSazJ3SkJoaTk3ekJEd00xbmdZUm9lSVJWQUJTMTVoZGh0VEtVSzYwVEh2?=
 =?utf-8?B?TFhWYlFJSGlYYkg1U2ozcFNOUnpUVUcxaE1iZlhIdWllSVZsa0UweDVYMkZV?=
 =?utf-8?B?c1c4L3ZVQUFabXY1M0RlZ2tqY3NPVVphNmF3R2FZaHVJWGFscllyVnJmQ1VP?=
 =?utf-8?B?SWIycnJKVkVJOUNwQ1VHREx4M0ZDMmpPOE11TUZIZ3p4OUZyVEN1MW9zTGNK?=
 =?utf-8?B?SDlTMGt6SlYzazc3Q0F6RkZIN0pXejlCalgrZlNEZTJSYTMxY0lMdTRldVox?=
 =?utf-8?B?aTV0cmszNUVrRXRnWU5acWEvZUp2Q1RVY0xFUGVUeFVvZHVKY3RUYzluVUNS?=
 =?utf-8?B?d2kvcmh2eEh4S1BiNlc0eC9yUXcwTXluRFJsSVhnNHhpUXFWY2hHU0FIM2ZK?=
 =?utf-8?B?OHBQcXNKemxvRmp6dDgvVnpaMm02SDMrZndnQWRqclBMeE55MDVOU3l5Q3ZE?=
 =?utf-8?B?RGhqaGVVMVV1WDZWU0hYdGc5a0FKM3FIWWd2VVFROWwrbnNOQ3p6YWhuZE1t?=
 =?utf-8?B?bkpKM1Z6eStWSDNKdVVBUXIxNTVRTG5rV09RWEx4MFFSQ1NyVCtEM3VUWDI3?=
 =?utf-8?B?K1lwL000d29PZmtXTTJoelRFNnR1MlpYbktwZHJneDFTRXluQzFzTHhBRDQv?=
 =?utf-8?B?YzdnV0JFMkU1WERPZU1sYVZvd3U5MDYzaThHZ0lUY0xGaGZHV3JvYm9VcW5l?=
 =?utf-8?B?ZEpreTNCcE9lOHJPUk5EcG1XclY3U1pGR3ZoWmlqY3dVU1Y3YytmM2crZ0xk?=
 =?utf-8?B?aDNJQU1JRVNNdVF5cWNTQ3ZUaXpqejMra3YrenpGc2hWQ3JnWDFFMzlvRmlD?=
 =?utf-8?B?VWVteXplWitmYlNqS1IxWCtDN3Q3K2JqNlFWZXJUUVU3V1hSenFITUNHNW9X?=
 =?utf-8?B?REszbmF5TGZvNXljSUdWY0FPYTdKY3labGxjSlBTVS93ODFPVm9MQlhSVXk3?=
 =?utf-8?B?eVljc1VZdThpSmh4bmdNVmo4SEh2SEdHK3NIQWpqTFphWUhQNnF3dkMvUUJ4?=
 =?utf-8?B?bjNodWszTzdueExod2haeVRreEdLeHVXSDJqQm03eGRCNWQxd3RQK0JtZnMx?=
 =?utf-8?B?TEFKb1plUkVGOEd2WUdmaGRnM3hiT1BTVjA1c0MybFpVVS9SVlZLVHZ1aGlI?=
 =?utf-8?B?NjJDc3BuVW1RYW5EV05XakdURTFSZFlHSURobTVIbWJJS2ZDMHp0cHpib0gy?=
 =?utf-8?B?a0duRXRzZkFVVVVsWndTSGFhTDhmbXRwazZOeWU2UWF4K1c2cWg4ZDBEeU1D?=
 =?utf-8?B?N1lJaFBaS2VBQk4ybkF5Wk5GeFRuYmRUc1RXQlIrUnZKeCtFY2JYTSsrV0Ew?=
 =?utf-8?B?MjNjdnVNU2sxbWhZdWJhby9EWlZyTEhvYnpRZHhIbngxajQrWUMrWDJwUGsv?=
 =?utf-8?B?K2lWbThzeEVHamVUZUNxTWFuWnVnVmRnODBVQUVJejYxY0x3Q2Y5clpCTWx4?=
 =?utf-8?B?c2FvWGo5UDQzU2luZk1LQXVzYnNKa1IvUzRHWnVlcm1nb0hUcHlsdjFrR1dP?=
 =?utf-8?B?b3h3clEvcjd5WEdQaWNSemU0M0pZQ1ZNRTJRMWIyandua3BWTnZ0d3dKNjZE?=
 =?utf-8?B?UkZEU29ycGRmRTRudmk2ak9XUVRRaFFQaUNQN05VOGY2WVh2eENaMlpIOVRQ?=
 =?utf-8?B?T21HVVdYOUpTSHl0cGxmT3JDdkwxSDhNa25pdEtRdWRzOGZwVnY5aUc0ZlJq?=
 =?utf-8?B?MjF2SDFhQ1lwb21PSkl5YlpUS1AxaitlRldQNGMxbGRyM1lIVzBPUEhIRGc1?=
 =?utf-8?B?cjkrVGNubWRSY1YxQmlvRk5DQzFSTVMzK2NmR0tObXQvR1J0MXpleXBXazVu?=
 =?utf-8?B?aTRkMk42dnpWSFNFUDdRd0pveDRzckozSE14U3JkcitVVy9aTFEzWFlQRGRR?=
 =?utf-8?B?OHVIWkNEWExlMmlpdTFJeWJ4TFc3L2dJQjNQT2dYeWVNc3Nsbm1qT0VyekUy?=
 =?utf-8?B?d2NqWFFkWnV6c0FZVjl4L0M4R0htRWV3VDVHTnZGYWJFM3JGNTZ5OFFVeTZT?=
 =?utf-8?B?aW00QzJwLzNGc0x0Q0tWRXNRNG1nNStrQzd5WDU2YVZhOTZ0aElqb0xhcXZo?=
 =?utf-8?B?VVVUWXNtRWVHcHZkelo5YWd2TjByenBzWFluTzRRbStoWVE2SEtaZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: du2JY0SVs/J7/Of4FbcE59JDlbTZxz/feTFpLqDaNLrQx1jntal0kWxZGslQo+cHa4WYCcbowGfx7iMmwvyngZy9g3PyCO1/UA6qmbuxdzlccvrJDrM1g+4iewYkinBUgkHJAmFlYk3ibp08AEquuNuZNJQxwvnqZZQ6ynJPG8vat5BfTAVJGSMPxvCY+kCZTbeSn6z1I+7if4W5+JtQixXQwWxY5z2mKzQ9OzGkKqDCd8TRIVaoV6Ct8YWcTWLP7m/hywVMrHZ9Uw9Yhz39y1CsMMX3kGYmr/aIs6AUb/aE73M3yBrV/LolwQNXy1aI5/LyW/567DTLD5UmkxOS5A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fcec4198-ac7b-42c5-2639-08df61775ce0
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 04:35:39.6568 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zbn29xIOR7L+phWGWkq66YdN0he6abib6djoYdQAVS+YrJwKVxd1fYT8fztC/y1+VwuVzMJpN84KZbn3TIa8rw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6066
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
MTAsIDIwMjYgMjowNyBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjcgMDcvMTNdIGRybS9pOTE1L2Rpc3BsYXk6IFByb2dyYW0gdGhl
IERQIHN5bWJvbCBiYXNlZA0KPiB0aW1pbmcgZ2VuZXJhdG9yDQo+IA0KPiBUaGFuayB5b3UgZm9y
IHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAyIHBvdGVudGlhbCBp
c3N1ZXMgdG8NCj4gY29uc2lkZXI6DQo+IC0gW0hpZ2hdIGRybS9pOTE1L2Rpc3BsYXk6IGhzd19h
dWRpb19jb2RlY19lbmFibGUoKSBza2lwcyBEUCBNU1QvZURQDQo+ICAgc3ltYm9sIFRHIGF1ZGlv
DQo+IC0gW01lZGl1bV0gZHJtL2k5MTUvZGlzcGxheTogc3RhbGUgQVVEX0NPTkZJR19CRSBmaWVs
ZHMgYWNyb3NzIHN5bWJvbCBURw0KPiAgIHRyYW5zaXRpb25zDQo+IC0tDQo+IA0KPiBjb21taXQg
N2U4ZjVlZjkwYzQwZTJmNTBlOWY5MmU3OTNhMGM5MzdhYTQ3OTdmNg0KPiBBdXRob3I6IEFydW4g
UiBNdXJ0aHkgPGFydW4uci5tdXJ0aHlAaW50ZWwuY29tPg0KPiANCj4gZHJtL2k5MTUvZGlzcGxh
eTogUHJvZ3JhbSB0aGUgRFAgc3ltYm9sIGJhc2VkIHRpbWluZyBnZW5lcmF0b3INCj4gDQo+IFRo
aXMgY29tbWl0IHByb2dyYW1zIGFuZCByZWFkcyBvdXQgdGhlIERQIGxpbmsgbGF5ZXIgc3ltYm9s
IGJhc2VkIHRpbWluZw0KPiBnZW5lcmF0b3IgcmVnaXN0ZXJzIChEYXRhIE0vTiwgSEFDVC9IVE9U
QUwvQ0hVTktfU0laRSwgYW5kIFRSQU5TQ09ORg0KPiBlbmFibGUpLiAgSXQgYWxzbyBwYWlycyB0
aGUgVFJBTlNDT05GIHgxIGVhcmx5IGNvdW50IHNjYWxpbmcgd2l0aCB0aGUgSGJsYW5rDQo+IEVh
cmx5IGNvdW50IGluIGVuYWJsZV9hdWRpb19kc2Nfd2EoKS4NCj4gDQo+ID4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfYXVkaW8uYw0KPiA+IGIvZHJpdmVy
cy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9hdWRpby5jDQo+ID4gaW5kZXggMzJmOGM1ZTU1
MzE5Zi4uZTFiNGU3ZmRjMjJhOSAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkx
NS9kaXNwbGF5L2ludGVsX2F1ZGlvLmMNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9k
aXNwbGF5L2ludGVsX2F1ZGlvLmMNCj4gDQo+IFsgLi4uIF0NCj4gDQo+ID4gQEAgLTUyNCw5ICs1
MzgsMTcgQEAgc3RhdGljIHZvaWQgZW5hYmxlX2F1ZGlvX2RzY193YShzdHJ1Y3QNCj4gaW50ZWxf
ZW5jb2RlciAqZW5jb2RlciwNCj4gPiAgCWVsc2UgaWYgKERJU1BMQVlfVkVSKGRpc3BsYXkpID49
IDEyKQ0KPiA+ICAJCXZhbCB8PSBIQkxBTktfRUFSTFlfRU5BQkxFX1RHTChjcHVfdHJhbnNjb2Rl
cik7DQo+ID4NCj4gPiAtCWlmIChjcnRjX3N0YXRlLT5kc2MuY29tcHJlc3Npb25fZW5hYmxlICYm
DQo+ID4gLQkgICAgY3J0Y19zdGF0ZS0+aHcuYWRqdXN0ZWRfbW9kZS5oZGlzcGxheSA+PSAzODQw
ICYmDQo+ID4gLQkgICAgY3J0Y19zdGF0ZS0+aHcuYWRqdXN0ZWRfbW9kZS52ZGlzcGxheSA+PSAy
MTYwKSB7DQo+ID4gKwlpZiAoY3J0Y19zdGF0ZS0+ZHBfc3ltYm9sX3RnLmVuYWJsZSkgew0KPiA+
ICsJCS8qDQo+ID4gKwkJICogVGhlIEhibGFuayBFYXJseSBjb3VudCBhbmQgdGhlIEVhcmx5IENv
dW50IFNjYWxpbmcgKHgxLA0KPiA+ICsJCSAqIHByb2dyYW1tZWQgaW4gaW50ZWxfZW5hYmxlX3Ry
YW5zY29kZXIoKSkgYXJlIGEgcGFpci4NCj4gPiArCQkgKi8NCj4gPiArCQl2YWwgJj0gfkhCTEFO
S19TVEFSVF9DT1VOVF9NQVNLKGNwdV90cmFuc2NvZGVyKTsNCj4gPiArCQl2YWwgfD0gSEJMQU5L
X1NUQVJUX0NPVU5UKGNwdV90cmFuc2NvZGVyLA0KPiA+ICsNCj4gc3ltYm9sX3RnX2hibGFua19z
dGFydF9jb3VudCgmY3J0Y19zdGF0ZS0+ZHBfc3ltYm9sX3RnKSk7DQo+ID4gKwl9IGVsc2UgaWYg
KGNydGNfc3RhdGUtPmRzYy5jb21wcmVzc2lvbl9lbmFibGUgJiYNCj4gPiArCQkgICBjcnRjX3N0
YXRlLT5ody5hZGp1c3RlZF9tb2RlLmhkaXNwbGF5ID49IDM4NDAgJiYNCj4gPiArCQkgICBjcnRj
X3N0YXRlLT5ody5hZGp1c3RlZF9tb2RlLnZkaXNwbGF5ID49IDIxNjApIHsNCj4gPiAgCQkvKiBH
ZXQgaGJsYW5rIGVhcmx5IGVuYWJsZSB2YWx1ZSByZXF1aXJlZCAqLw0KPiA+ICAJCXZhbCAmPSB+
SEJMQU5LX1NUQVJUX0NPVU5UX01BU0soY3B1X3RyYW5zY29kZXIpOw0KPiA+ICAJCWhibGFua19l
YXJseV9wcm9nID0gY2FsY19oYmxhbmtfZWFybHlfcHJvZyhlbmNvZGVyLA0KPiBjcnRjX3N0YXRl
KTsNCj4gDQo+IFtTZXZlcml0eTogSGlnaF0NCj4gQXMgcmVwb3J0ZWQgYnkgS2FuZHBhbCwgU3Vy
YWogb24gdjMgWzFdLCBkb2VzIGhzd19hdWRpb19jb2RlY19lbmFibGUoKSBza2lwDQo+IGVuYWJs
ZV9hdWRpb19kc2Nfd2EoKSBmb3IgRFAgTVNUIGFuZCBlRFAgc3RyZWFtcyB1c2luZyB0aGUgc3lt
Ym9sIHRpbWluZw0KPiBnZW5lcmF0b3I/DQo+IA0KVGhpcyBpcyBhIHNlcGFyYXRlIGNoYW5nZSwg
Y2FuIGJlIG1vdmVkIG91dCBvZiB0aGlzIHNlcmllcywgdGhpcyBXQSBpcyBhcHBsaWNhYmxlIGZv
ciA0SyArIGFuZCBhbHNvIE1TVC4gV2lsbCB0cnkgdG8gYWRkcmVzcyBhcyBtdWNoIGFzIHBvc3Np
YmxlIGluIHRoaXMgcGF0Y2guDQoNCj4gZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRl
bF9hdWRpby5jOmhzd19hdWRpb19jb2RlY19lbmFibGUoKSB7DQo+IAkuLi4NCj4gCS8qIEVuYWJs
ZSBBdWRpbyBXQSBmb3IgNGsgRFNDIHVzZWNhc2VzICovDQo+IAlpZiAoaW50ZWxfY3J0Y19oYXNf
dHlwZShjcnRjX3N0YXRlLCBJTlRFTF9PVVRQVVRfRFApKQ0KPiAJCWVuYWJsZV9hdWRpb19kc2Nf
d2EoZW5jb2RlciwgY3J0Y19zdGF0ZSk7DQo+IAkuLi4NCj4gfQ0KPiANCj4gaW50ZWxfZW5hYmxl
X3RyYW5zY29kZXIoKSBzZXRzIFRSQU5TQ09ORl9QSVhFTF9DT1VOVF9TQ0FMSU5HX1gxIGZvciBh
bGwNCj4gZHBfc3ltYm9sX3RnLmVuYWJsZSBzdHJlYW1zLCBpbmNsdWRpbmcgRFAgTVNULiAgQ2hl
Y2tpbmcgb25seQ0KPiBJTlRFTF9PVVRQVVRfRFAgbGVhdmVzIEhCTEFOS19FQVJMWV9FTkFCTEVf
VEdMIGFuZA0KPiBIQkxBTktfU1RBUlRfQ09VTlQgdW5wcm9ncmFtbWVkIGluIEFVRF9DT05GSUdf
QkUsIHdoaWNoIGNhbiBjb3JydXB0DQo+IG9yIGhhbmcgYXVkaW8uDQo+IA0KQ2xlYXJlZCB0aGUg
cHJlLXRyYW5zY29kZXIgQVVESU9fQ09ORklHX0JFDQoNCj4gVXNpbmcgaW50ZWxfY3J0Y19oYXNf
ZHBfZW5jb2RlcihjcnRjX3N0YXRlKSBoZXJlIHdvdWxkIGNvdmVyIERQIE1TVCBhbmQgZURQDQo+
IGFzIHdlbGwuDQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gQ2FuIHN0YWxlIHBlci10cmFu
c2NvZGVyIGZpZWxkcyBpbiBBVURfQ09ORklHX0JFIGxlYWsgYWNyb3NzIG1vZGUgdHJhbnNpdGlv
bnMNCj4gb24gdGhlIHNhbWUgdHJhbnNjb2Rlcj8NCj4gDQpDbGVhcmVkIQ0KDQpUaGFua3MgYW5k
IFJlZ2FyZHMsDQpBcnVuIFIgTXVydGh5DQotLS0tLS0tLS0tLS0tLS0tLS0tLQ0KDQo+IGludGVs
X2Rpc2FibGVfdHJhbnNjb2RlcigpIGNsZWFycyBUUkFOU0NPTkZfUElYRUxfQ09VTlRfU0NBTElO
R19NQVNLDQo+IG9uIGRpc2FibGUsIGJ1dCBoc3dfYXVkaW9fY29kZWNfZGlzYWJsZSgpIG5ldmVy
IGNsZWFycyBBVURfQ09ORklHX0JFLg0KPiBTd2l0Y2hpbmcgdG8gYSBub24tc3ltYm9sLVRHLCBu
b24tNEstRFNDIERQIG1vZGUgd2l0aG91dCBhIHBvd2VyLXdlbGwNCj4gcmVzZXQgbGVhdmVzIHRo
ZSBzdGFsZSBIQkxBTktfU1RBUlRfQ09VTlQgYWN0aXZlLCByaXNraW5nIGF1ZGlvIGdsaXRjaGVz
IG9yDQo+IGhhbmdzLg0KPiANCj4gU2ltaWxhcmx5LCB0aGUgbmV3IGRwX3N5bWJvbF90Zy5lbmFi
bGUgYnJhbmNoIG5ldmVyIGNsZWFycw0KPiBOVU1CRVJfU0FNUExFU19QRVJfTElORV9NQVNLKGNw
dV90cmFuc2NvZGVyKSwgc28gYSBub24temVybyBsaW1pdCBmcm9tDQo+IGEgcHJpb3IgNEsrRFND
IHBpeGVsLVRHIG1vZGUgcGVyc2lzdHMgYWZ0ZXIgc3dpdGNoaW5nIHRvIHN5bWJvbC1URyBtb2Rl
Lg0KPiBDbGVhcmluZyB0aGVzZSBwZXItdHJhbnNjb2RlciBBVURfQ09ORklHX0JFIGZpZWxkcyBv
biBkaXNhYmxlIHdvdWxkIGZpeCBib3RoLg0KPiANCj4gWzFdDQo+IGh0dHBzOi8vbG9yZS5rZXJu
ZWwub3JnL3IvRFM0UFBGRTkwMUEzMDRGMERCNjQwMjI2QTc4RTIyRUMwQUZFMzZBMkBEDQo+IFM0
UFBGRTkwMUEzMDRGLm5hbXByZDExLnByb2Qub3V0bG9vay5jb20NCj4gDQo+IC0tDQo+IFNhc2hp
a28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxMC12
bGstNjQwMzYtZHAtDQo+IHN5bWJvbC10Zy12Ny0wLTM1NjVmNWFkOWJmM0BpbnRlbC5jb20/cGFy
dD03DQo=
