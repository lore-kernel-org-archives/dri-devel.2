Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FD3606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 07:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XggnSaIq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5EA210E7A0;
	Tue, 29 Dec 2026 07:13:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2762E10E7A0;
 Tue, 29 Dec 2026 07:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798528402; x=1830064402;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=YTtitJouqH4AGDAn0VqqzMMVyrVUILwcU/HIxemi7hk=;
 b=XggnSaIqdzTdW/FihnUOzXv/viuTITCoH3ZJoT2qWVO/SuTgdZW2hM60
 nDIkSMPs+Ng11jIDswgBL6LJpupeuKoZwRJ7/bKAVsZ9kPxcb+YEDZRZ5
 y13gh/Grg/1F17pN6d2jiTN7bPOTaqGHe7YYaS0ioc94q7qQvN5hvmc0+
 qYlTUp3raeW000Dt1+ABbeubzJhx0KFOea3Ytj1fFlFoO+dRsuRSZUZtv
 aWcctW38weYonZaB6i+7+m/IlFj3xwUVxQWbpp/EuxNAwfkQek3dek7jB
 7veGS9tptfHxtQSg7DSZhxqN850ZHgdzgursC+S0EPAQKwyWIRolyAFKY Q==;
X-CSE-ConnectionGUID: /yMmniSBQJma/YcC+URbuA==
X-CSE-MsgGUID: d/mO8ZZGREuIubarKBrCXA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="1153184"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="1153184"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 23:13:22 -0800
X-CSE-ConnectionGUID: 6tSW4fF3StSb64ZoHP9Vww==
X-CSE-MsgGUID: CB2YHQi/RPa6qrW8QWPK6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20288908"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 23:13:22 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 23:13:21 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 23:13:20 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.1) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 23:13:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ac2570ekLKtfn58GWxBtxN2k3vqux8gVhZWPV8EtNc+SfZT0cXEZ7s8k3YaM4tmYJwsqWYj7TzJcWtGV0rVPaIk3C4k29JP9IrR5KpvvIp/N0mgsbhAXxsAXBaZ6hgEz/XhwDFmJB5L/4GCim/OEGy3G8j7JqHEANn+AGKXprTehjUSSW8Lki7MxALO7lw9ZDHF85iI6mzJ+oeagOQAqjNOlVRsfJP4PE+KyI/vB0DnHJ49miShmh+hwfPAeAsmbg3kBRwPN5iTVvKSMTnw4k3T5Gr+EmoS8EZ9X2I8VZqY5UBRQF7g/rDo9DA1kQqyWmNZl7hYJLCIpYv67ZET3uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YTtitJouqH4AGDAn0VqqzMMVyrVUILwcU/HIxemi7hk=;
 b=j4wpQMTxEetX2yC/wjMFlDKN9YwnamOvbVx4hGB/5XrPJDQKPBdfufvgokkv7fKcJDMSXcseFtNWvlXRLj34P+5mBQcNuOTPw/LooXz7opPJfLzWg3kqHmTRAyVsIzsXdOjf9gaR0FHeihJlds50Cigs8JEcrymQVyWker8+grRkf7t6m/IX073OR6zMt4pmv0VipoF0hSbPjkFSHLF6v73xOfmFsKIoKrjAo3dZdomHbEePY8CxEAR1rGe20gn0dGkKKwUPs11YB6tUoL/1PjhA29D+F0cD2bElff3sDi8DQm3goWyUO42hjyZRDsv6K/bkhg7gW4H6oRyJtD1IXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by CY8PR11MB7922.namprd11.prod.outlook.com (2603:10b6:930:7b::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 07:13:16 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 07:13:16 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v8 07/19] drm/i915/dp: Account for the symbol TG in the
 SST BW calculations
Thread-Topic: [PATCH v8 07/19] drm/i915/dp: Account for the symbol TG in the
 SST BW calculations
Thread-Index: AQHdk4WEU5QRUmsnMUKxMfE9LuuSDbdr5/YAgAe46pA=
Date: Tue, 29 Dec 2026 07:13:16 +0000
Message-ID: <SJ0PR11MB5039C01E33BFCA8D1054FDFBBA21A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-7-c193173c6215@intel.com>
 <sashiko-outbox-287116@kernel.org>
In-Reply-To: <sashiko-outbox-287116@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|CY8PR11MB7922:EE_
x-ms-office365-filtering-correlation-id: dc6b8ab8-6c7a-4d6d-b6d9-08df657b3567
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|23010399003|1800799024|366016|5023799004|11063799006|56012099006|4143699003|38070700021|22082099003|18002099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: a4JoqpQPwLNLvSGwB37thezVTeFnGvO4AWSCb3Li19qTpg4PmKtITXevpP8HsoOWAjbwGy1T2IhJlN6Kjq3e2lFeIZ1DBRP2dfX6MKpx/VsDL0n2rPW7JI+1T3bnA+1ZVa+NMfTgTDa63mzboNhVYUvkoEQh/X7rTtzkNilrLWUPROsykwBA0RzG20fKzLiJpWnyokND3jO3waq6m7cqYVDtv7fHS0rU9ZsBf9590u8g/ZW3zG53ZsFjmqVh+PRjQgLwpICVpHY2QsAnTXFoEpql3nFojZizrq7Rv2Zq0QzIJO9Ozw8f9102i4seWw5b6J75Cc6a6Egfzik6hf2eolZlYzw8UD4Bm6CFGKlwHmJBVBayBt2K3mQCWBzIIpWZni8Vh8wocr1710+CDC4G2dwGywR0dlP3WADuiH7/qoEITKmx4tfDF7Jf4pcS/h/BBvpoXOlw615ZUQtaA9vPYiOwQKdwGJWps3drNBOyXWizS7jQAmaeBwmq68C/UDJdrn7+b+iOSJvaYwE1OBY6mK/aFCiGNaVCtZJen+jC+lHxw0A0f/2c09So3MOMxP0Rqx6Vo1TfjzIQqKmr+KYo0s+oefOI1EshKOhgVFohr2MPW3NtkMBC92Mru8e2hexbmdQ/f9Tzgamugd9XD8+I2Nvhk+ZvvkGM9CbPDVZjV4u0jAC2gsZpttXgTZl/EeAzA880H5BDHca7a/j3DtH0D+cDH+XtBYltmTj74HuvF2w=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(23010399003)(1800799024)(366016)(5023799004)(11063799006)(56012099006)(4143699003)(38070700021)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?aXpXcUw0ZXppdHdwcDZJT2hqWlM2TDF4cVU2ZzRYbnBrVDVlZ2ZQdGh1VU4v?=
 =?utf-8?B?MjQ5RXZsa1k3N1k1OTNud3UrdzZZeTVUZGxqbStKK0ZGL2dvVGd5RzkzR0Fx?=
 =?utf-8?B?U2hYbGJUT0pWek8vUCt3NXdZSSsveWwwVlhVS0h4ckQxWFNCc09VaHR4dnpT?=
 =?utf-8?B?WW5jQUc0Q0pBOWMzS0FXci90dVFubldFMFdvUW12djFBVTZjaER5Wis4eG1M?=
 =?utf-8?B?NWE4TkZKbjZOZ0puYW9Sb3Q5UGtjclhwem9MSHFjK3VjVHVKZHlZR2t2L3V1?=
 =?utf-8?B?ckd2aXlWN3VCZitSYU0zcDE3dnJxTGp1MzVKd1ZaSjlzeGExeno3Q0dhcDk1?=
 =?utf-8?B?c3RSTUgwN1FaQTUzTUhCcUlIbHlxS1JqZDVhN0sxUjFvU09EdEVVWG5GbVRn?=
 =?utf-8?B?L1cvaytWN3gzLzQ1emd6YWpsZWxrbzJZSlhCeEVmSWJnUHRXcnZaY0VYYy9K?=
 =?utf-8?B?bzBGYU1rYlJKSUR2anN2VGtyb2VyZmFPanE4KzJsN3JESEtneEJSZU9kREVY?=
 =?utf-8?B?ZGcxME9Qa2ZIenl4cmJkNlB5UER6UWozR2treVcvemE5MFozdGxsU0puUGxs?=
 =?utf-8?B?K2dpZkE3NDJoL0MzVkNrUFFRRXVNS054bVVxRlQySVhyS0Q3UTd4blBxNnBn?=
 =?utf-8?B?QUxIZmgyMWhPZ0NuTjdkNjhGcUo5Q2VyU3FLNGNrNTh0TEpoTEwyek5lYTdl?=
 =?utf-8?B?bEo5Sk01VzU2Y3lNMjJMSG5GSms0djg5ZnFoTzRDek5TNHppendyc1MxZzFZ?=
 =?utf-8?B?YUE2OGcyZlBEQ3BQaXJWV1EyOUNVL1FpVEtNK3pZYjV3c2ZoM3lnMUV3RVBy?=
 =?utf-8?B?S0M5dTUvSDJ2V3JEaG50VnppV09VbUpNNGp5QUEvNE13NmNEZGlvV1NCcHU3?=
 =?utf-8?B?Smx4TTg5Ukd0VUIrWlVhUzQ1MGlMUHhwejhzUW1Vd0hkWmppUlJGMmY2RGtn?=
 =?utf-8?B?TGd5T3puY25WTXBIZjhiTmp0RHhKdjN0a1Fob2l1U1NZRndXMFN0LzN2YUV2?=
 =?utf-8?B?NlYwUVNnRjN0TC9aY2Y5ZTFveG10elpmdituR21MWnlGV21wUFdIUkxKd2Fu?=
 =?utf-8?B?L1NEVFhyMDZFdGgxWmZCNDR2QjJEcWVoY0c5bHZZU2ZZZDlBS3V0Vjhrc2JX?=
 =?utf-8?B?WjBuUWZKcjdyT0E4WjAxajRLR3hPRVdodk8yUlU1ZlhtQk5NM1daM1hDWktI?=
 =?utf-8?B?Y0g4eHBvZGVtSDVCTGF2YmVDVDZTSmhXdWRqT2JKMzIzMXI3MG1yUFpqL3BT?=
 =?utf-8?B?WWdkSkx4N1BkNEFVcUNBNTVGNW9nbTdDT1F3NDNiTmErRjk3dXhxaDFDY0Y5?=
 =?utf-8?B?MEhlTXVWbURBMTdNNGgrRXJocTA1cGc3cHZ0dTVyMW9obGVmY2xkZUtlbFRK?=
 =?utf-8?B?NXVuMmt0d0VwZGdySHBCSHFPaU5EalJsOG51VXU0Wmc0SVRaUWx6SWhHTGlQ?=
 =?utf-8?B?Wk9EbkJPRFdQblFvV29lbVJoU0hSSWFaVEJadENyM0I3bEV6T0g0OEVDN0hO?=
 =?utf-8?B?WkZoV09zT1BNMFBBdllGWndvQ0d6VzVlWnlQam1Eb3RPMzZWUkN4dTYxZ21v?=
 =?utf-8?B?c2craVB1aXBkSnRaYXNGVUR0cEUvd05NOXJ3NEpvcXZUQkdzY3dmNEhlWVpj?=
 =?utf-8?B?ekpSV3FTOENYUUt5V0JPUUMvSlZtRjRFNDA2TytTVG0vb3habDcwQ1lneFpw?=
 =?utf-8?B?dnZ6bXlYa09zK0M5ZzN1WC92NU9kK05aZTAvZVYrUllFTlMxM3NNMDJyeG5T?=
 =?utf-8?B?bU5KYldMQW5ZRjEvWmJJRFNuUEg2dThwR1cxc0RreUQ0L1hzWm12ZU5EVXZW?=
 =?utf-8?B?SVZlRnVoLzZCcHFRN3dSL0RPL0hOaW1XbHB2L2V0dHprTFlzUXdIQmR3M01L?=
 =?utf-8?B?ZGlQRVZrUHhGS0FGeGpGTk1YNDJNQllVTTk2UmI3MnNydUNlMldLWU05QkdI?=
 =?utf-8?B?enVLMldiSktacUJmK1JpQm83bXUyaERRZVBKOWl0UmIyWTNSdUZQbzBpRWNh?=
 =?utf-8?B?UnA1ZG9aRDk5TWMxSkNCTU1LZW9oMUdqbmpOTkVxZEZ6ZHNaVWoyN2pEeHNh?=
 =?utf-8?B?NEpkcVNwek41ZWFBbEJSRHpvTUFvSmdsanJkNGNiSUwrQWZ3THFNV3NDSnVP?=
 =?utf-8?B?cFBiTzNhbU5PbW1meE40RFkyejdGNmlSL0ZGRmIrbW8zODJqRW9mZU1DWXhP?=
 =?utf-8?B?Qm45VUxvbWtJNWRyOVgweW5ReThKNkp1UmtYbE1uTXpMUzZwYlJIYjYrUXMz?=
 =?utf-8?B?MnI0RGkxUGdpRGozQ25lWUNrZlNnaUVXbTQ5eDVjSzVTYWN6d2hZcGFoS21q?=
 =?utf-8?B?bXpHZG1jcTVjc0huVzc1SkpzUmRRUTZyR2hVcHU3QUFnLzBGcm1Bdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: djKTHxJ9/CyBayAiTB9Av6zCUgyWi0SweROZ2+T3PRgkCHZDg+dtVIwmpr7a0Td+WBmFQWj7lwjuRC0ba4r7faXWpCfqA3CtaTrTwiLFalECtegpJG1ghy37GEggNpSh0SzBd42eE/bkZw7+qxVNr4xvhutThWoU/m/0ViCNqqT+YS9v7fC7XdygZjre+f45BsfhWciwT0m9mJHdeaato3OjLJUJCZYPXkx9PpMlhDG/G4T4heq9B/N3sfwK6MIyL7EIp2ShTSIeNio+wZzSE6PqXzwbfVoCiWI0GndY5KSfGmU0EzOxjoUafDai3UF+IDKkrqg1AtqBvPNHV1OKQg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dc6b8ab8-6c7a-4d6d-b6d9-08df657b3567
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 07:13:16.1135 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JWSechxXyLv97yVu26r+DmIWLnecbEugaSBRcv55hBqubT8CbCLfamly/+BpWZ7S1UksjsDQnS//zhTCZjss6w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7922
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
MjQsIDIwMjYgMjo0NyBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjggMDcvMTldIGRybS9pOTE1L2RwOiBBY2NvdW50IGZvciB0aGUg
c3ltYm9sIFRHIGluIHRoZQ0KPiBTU1QgQlcgY2FsY3VsYXRpb25zDQo+IA0KPiBUaGFuayB5b3Ug
Zm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlh
bCBpc3N1ZSB0bw0KPiBjb25zaWRlcjoNCj4gLSBbTG93XSBkcm0vaTkxNS9kcDogdW51c2VkIHN0
cnVjdCBkcm1fZGlzcGxheV9tb2RlIGRlY2xhcmF0aW9uIGluDQo+ICAgaW50ZWxfZHAuaA0KPiAt
LQ0KPiANCj4gY29tbWl0IDdhY2UwNzhjNWUwNWUzZTM1NDc5MzVkMTJmMTU3Mjk1NzFlMTFmZjMN
Cj4gQXV0aG9yOiBBcnVuIFIgTXVydGh5IDxhcnVuLnIubXVydGh5QGludGVsLmNvbT4NCj4gDQo+
IGRybS9pOTE1L2RwOiBBY2NvdW50IGZvciB0aGUgc3ltYm9sIFRHIGluIHRoZSBTU1QgQlcgY2Fs
Y3VsYXRpb25zDQo+IA0KPiBUaGlzIGNvbW1pdCBhZGRzIGxpbmstbGF5ZXIgc3ltYm9sIGN5Y2xl
IGFuZCBlZmZlY3RpdmUgYnBwIGNhbGN1bGF0aW9ucyBmb3IgdGhlDQo+IERQIHN5bWJvbCBiYXNl
ZCB0aW1pbmcgZ2VuZXJhdG9yIGFuZCB3aXJlcyB0aGVtIGludG8gdGhlIFNTVCBiYW5kd2lkdGgN
Cj4gY2hlY2tzLCB3aGlsZSBrZWVwaW5nIGludGVsX2RwX3VzZV9zeW1ib2xfdGcoKSByZXR1cm5p
bmcgZmFsc2UuDQo+IA0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNw
bGF5L2ludGVsX2RwLmgNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxf
ZHAuaA0KPiA+IGluZGV4IGMwZTUzMTBhOTkxNjAuLmQzYjM2ODliNTYxNDcgMTAwNjQ0DQo+ID4g
LS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcC5oDQo+ID4gKysrIGIv
ZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcC5oDQo+ID4gQEAgLTE2LDYgKzE2
LDcgQEAgZW51bSBwb3J0Ow0KPiA+ICBzdHJ1Y3QgZHJtX2Nvbm5lY3Rvcl9zdGF0ZTsNCj4gPiAg
c3RydWN0IGRybV9kcF9kZXNjOw0KPiA+ICBzdHJ1Y3QgZHJtX2RwX3ZzY19zZHA7DQo+ID4gK3N0
cnVjdCBkcm1fZGlzcGxheV9tb2RlOw0KPiA+ICBzdHJ1Y3QgZHJtX2VuY29kZXI7DQo+ID4gIHN0
cnVjdCBkcm1fbW9kZXNldF9hY3F1aXJlX2N0eDsNCj4gPiAgc3RydWN0IGludGVsX2F0b21pY19z
dGF0ZTsNCj4gDQo+IFtTZXZlcml0eTogTG93XQ0KPiBJcyB0aGlzIGZvcndhcmQgZGVjbGFyYXRp
b24gb2Ygc3RydWN0IGRybV9kaXNwbGF5X21vZGUgbmVlZGVkPyAgTm90aGluZyBpbg0KPiBpbnRl
bF9kcC5oIHJlZmVyZW5jZXMgc3RydWN0IGRybV9kaXNwbGF5X21vZGUgaW4gdGhpcyBwYXRjaCBv
ciBpbiB0aGUgcmVzdCBvZiB0aGUNCj4gc2VyaWVzLg0KPiANClJlbW92ZWQgZm9yd2FyZCBkZWNs
YXJhdGlvbiBvZiBzdHJ1Y3QgZHJtX2Rpc3BsYXlfbW9kZSENCg0KVGhhbmtzIGFuZCBSZWdhcmRz
LA0KQXJ1biBSIE11cnRoeQ0KLS0tLS0tLS0tLS0tLS0tLS0tLS0NCg==
