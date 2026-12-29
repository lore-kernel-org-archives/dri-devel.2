Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A8C606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 06:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mb4YOfay
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9046F10EB48;
	Tue, 29 Dec 2026 06:41:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D0E510EAB2;
 Tue, 29 Dec 2026 06:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798526489; x=1830062489;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=lt14fpxYKD08DkxJL2GPndeEhk4iQ4A4kvR2gFukzV0=;
 b=Mb4YOfayjpMkMBjsh8R2DiL4foBD0z0ucrHhE9Xp07qN4+Td2OezhRfX
 JYYljSUAnKMmAaiC+IZUoV6Ccl+q2Y6H2N5s7fqwH6gigMoeazDdXVzg8
 /cZbS4dwfcTiGm4J9xCaY+SMLr5v3DgaetuJHW0Ir6lZ/pznj9wHQsl+z
 mfhoXIXNrna8wOp3zBETrHa/k89bDFsJN8QotXrO1JLaAFWMI1qd+boIe
 fIITYkgFBvfXhtO3yupmMLBIooXHl+cM9YRCgGGJ8kosSXbyVtn6LSFlb
 GpON6ixW69x0dK153E/KoJyeFYD8KfvS3D7KmzW+Rvb6OrK/W89htT9DL Q==;
X-CSE-ConnectionGUID: jKYwMxnCRwW4mnMFCyfsPA==
X-CSE-MsgGUID: 3PZujcjjQSSPEDnGrkAYDA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7518009"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7518009"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:41:29 -0800
X-CSE-ConnectionGUID: J/oG2F52S1yg3njBLVQScw==
X-CSE-MsgGUID: OKz/b/vZTlSkyGkJpMqizw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="22042978"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:41:25 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:41:20 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 22:41:20 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.45) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:41:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iV6MAHs0EQYi7O7VUyEpGO7oOghPEWAJDK7xsK3Gw12G7IpjzUAxEbt7CeUU2BrcWHq6J4kZbVvwxZDCfNMdMWvPsXd1mxbB7Ag6rI/RSCPvRW21RCVsoJqWQ7muibTuv71vZZ+RpVILX+osn/sRwBdM0irIW3X3wV6QkqyFc+KsgZQfZjX39S92FIjwjZhs3GLru1UKOFuMS6rcblQ1fHBjlZLW9kN+ildIAS+p2NpuWgMj84aRKhA2iT/rHqV2Tqu1joLK7uHVmnTtGrylQwp/JFM0v+t697ZqYbYfh9wH7PNE+RHEwrwuqw2jsKFbeK0otEdDNW4cQ/+I4gFZTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lt14fpxYKD08DkxJL2GPndeEhk4iQ4A4kvR2gFukzV0=;
 b=E7WVJTJFOvMk+fFB5PZihUuyiAaPz+jt8/aAQGyrCoMuwmHjrO/KZiwTWjoCfYKjQAuuDm5uZLXYkO8jMVbqE8PhftdusVNK4szS0h033nUwiTEp56VPAzlNMSdElNDRX8jGHnAIXEjoPG2ykJivdAQEQVMDHDf5U19fu4EOUWx5wWXkuVE4Xmxz7/I4+hklz13aBhsuld3XuLKlO1zK0sXQVnD5TNk0Hy26yevHLxdxqJ3mgLdaZ8FI0M932Ve/WSmlji4QypbiKoXojoDxwVSJ5kjXX49xc+fgzsBcFz6up3kfC3/SQcfst7fy25ZhKdZ0f4/COi43UWgnLYywDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by CH3PR11MB8707.namprd11.prod.outlook.com (2603:10b6:610:1bf::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 06:41:11 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 06:41:10 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v8 01/19] drm/i915/dp: Factor out the DSC slice count and
 link bpp lookup
Thread-Topic: [PATCH v8 01/19] drm/i915/dp: Factor out the DSC slice count and
 link bpp lookup
Thread-Index: AQHdk4V71Is3C+gnRU2859AeIudZj7dr5u6AgAexAsA=
Date: Tue, 29 Dec 2026 06:41:10 +0000
Message-ID: <SJ0PR11MB503967769207D9D98AD9587CBA21A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-1-c193173c6215@intel.com>
 <sashiko-outbox-287109@kernel.org>
In-Reply-To: <sashiko-outbox-287109@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|CH3PR11MB8707:EE_
x-ms-office365-filtering-correlation-id: 82e188b5-07a4-452f-adbc-08df6576b978
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|18002099003|22082099003|38070700021|10067099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|11063799006|4143699003|56012099006|3023799007;
x-microsoft-antispam-message-info: fda0p1AIwFjF0Qx6cyRJD3+xGN9oSUnLOt2KPb0xuSZ4iWwTAjdYj6RSqERXA21e/SxHT617gnvgQObg0Ta4b0TnanhCIk25xLQOcDoOTyXFESdhmiGBQWslK+C5YjSNK11N7QLtRzApoxlFTWoBTR91S4jMFofDTQ/ZYeW3Bn0Dd4zGb3uLYrPOKWfE2Gwiw5X9EhFAEXzlOoRjQH86KcGJanOAK5T+sGairzsm9VXwr0zks+k0OwcjtXtuHsviY7bjU7pzW0BTvAdhG1f6Bm8GiLQaBpFNAykmx9zt/a9B5aE/jBMmosXKVOuPpjV8J5vCJvkzhdfrzJbLbWSqnG/0swPYDFrUSI/S39PUfLeO73rhCBJvtwpOj0B23pLmWmi6nXbuK7V0UknkUEagDkXPzW3GtwnIJM3FV8oR63zQNRDAMxl7moaxQl2D+2za8M8iQYXvw5+u9fcj9Zu3L6i1TWFnXiGDozvHlqvQgDpg/RctdSR1I/pHZ5LO6DczZwUuDHOHAB6WqMJ1x6l/XK31qVzi+Fu2/+R9vnwuNvQGzP7zHmUxl3r4Sc2ZmdRr64kPe0tc9SpnVMYk+G9BuA0ycZKjXRmd0xja9PnUaOxpzWiq6VHTgjaJRmV0SyEJDzDvhkTxfbUUTJ3tl6uWJYvRrbhVCR8ltnSoJapUYx4mSMb5IesMM1wwgW4kRXodSwDOLIcSS1fCbnpwlZdKxNvh00pKo4n8HzB3y48/1aE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SUxMTE5Rd0RLbkp2ODczS0JZdVZnLzh1OGtabVZtWnU3MWo5ZGh3a205cDdX?=
 =?utf-8?B?Vk5wSEJlRzF5WjhaY3dZb3JJTnVBd1JDdjhyMXBQbzV0K3gxZCt4Rm53eXdG?=
 =?utf-8?B?dWpLZ0VrOWVBQllSSDdoaG51Z05TTDh6aWZDTW92RXJNbWdpSHNLSU4zS2l6?=
 =?utf-8?B?TEI4Vm1rL3BpK1NlYW9JUDdsZ0U2Y1R6a2xKRGxCQ0QyZmY0dzFPTk9KZGg3?=
 =?utf-8?B?T2dkVkZHQWdnRDNiZVIxYkF0ZXpMRmxWdWFVeGhLNzFVZlNGdmhDZU5LZmlt?=
 =?utf-8?B?SmgxZVFsRXVBbm80RDdud2RidkFmd2xQVUE1Z2FDRHBXNWVJcVZUbjFzWUlI?=
 =?utf-8?B?NFJzb1RiS3ROOHIyaVY4UTZOb0JHNllIVnN4NUllbVFmYkxFUzRJaWFObUgz?=
 =?utf-8?B?b000TXJ1R3NxUWRJQk9CWFVyM0JrbGJPaHJsK294dHFrR2cyRS9sdEVMWEd3?=
 =?utf-8?B?am9tQ0xTcnBQckMxSzBtWmFweENta1RDd1dpQ0pmZTd1b2lNNXJUTFIxNzJH?=
 =?utf-8?B?VW81MWxIRzVpWmtOaWRBSkVnOURROEFmUEZFajdSOE1sUVl1eHIvYm9BU09B?=
 =?utf-8?B?OXpBaFQ4N2FhOStocHlJclRPb3NTV1ZlYk1HRXYvY3NYWkxuakJUMUhUNER5?=
 =?utf-8?B?SER6L1VrU0tYM2JKakorVTk4NGJWWXRSV2pkWTNpK1Zndk9teGV6WTdHKzRl?=
 =?utf-8?B?Nm43bkVVMHhZOER5bmloTGJrTjhzTUljSEhSYnJFWGdkbDFidjBCenEzSmc3?=
 =?utf-8?B?Q3ppQmRLM0k4SmVmTjFMSFR6TVY3SkZ1TGxwWkhjWXRNbms4NzRmdkF0RXlP?=
 =?utf-8?B?Q1RLbiswWksvWVRrYTVMQVJxTmxoYVdUakZmMGQ0RHNNQXIxd1YzY3NuMnIv?=
 =?utf-8?B?U0Z1dldUK1Y1dDVDUDA2RHlyREQrVkx2NkwzbGxidVMyajczdHQvMSsvMU9p?=
 =?utf-8?B?UmMxcWNjU1o5QzdGWDM0WHdZMTBkSGFteHB1T2hlOGp4eFJaYlhCYloyU3pU?=
 =?utf-8?B?K3hpVnUvMHR2bzVDR25zc0k4Z1JUekJsQ0hVRGVYVzhjNWRQRURDb3NqeU9J?=
 =?utf-8?B?VG0yN252V0dFTEE0b2F5QnlxUEowWlFIeVNHdFV0YXlHb2JqQkJQYlBjYW9F?=
 =?utf-8?B?MzdSQmtkK05ENDJhYkY2L3ZkWHJxNnBFVS9pdHJpOVRyQ2J4RHFCYjJ3NVJh?=
 =?utf-8?B?WDJXNngySENkN1l2Z2QxVUZCL3BkWUtyY3hDNDljZ2oxbUcrSnJqTzdyRVNT?=
 =?utf-8?B?Y1U3cFA0eHR4bXpRdno1MlV3ZkZHOFppdHlGMkY1U0FCRWc4NjlFZWdhVnVU?=
 =?utf-8?B?VjljZnVyOU81Y0pXb1ZkZkFrV1B5bzlpTzh6eW5pZ0VEMzFzeFM0RkllNFFL?=
 =?utf-8?B?VUhnVVNCVXhnUWpPbUh1aDZlTmJydUZwTGI1cTdPV3p1V2U2QndpbUlFZmcv?=
 =?utf-8?B?RklVb3VUelkrOTBqaVIvNXhXb2ZBY0hmNU5sL3RlWGZaQi82YkhZYXZOOFdU?=
 =?utf-8?B?ZXlDRTF6T1MrYWg0QnBEL3JwV1NxRmVhY3cyMTB1NkxHM210ckx1akVkM1NC?=
 =?utf-8?B?ZkhTVFJNOVZPUWlwaCtQTjFNSDAvR2lXVFhHMHB1cXIwSmxOUEFWQk5Jdjcr?=
 =?utf-8?B?RGhoVVJEekFwZEFKdVpNZm5Gb3REYkxCTTg3RnFBZG84NjZUZ0NVd0NtaFRD?=
 =?utf-8?B?NFQ5R2hKWiswdEdUNmJaVTROdVhmWTlTOGVQZDZxR01wRzN3WURXbGk0RU9u?=
 =?utf-8?B?b0QzUmx5UDRyMXowRUVJeEtvS2tiSDA3VENtUjIxM1ZkVnhlejBEVWFUTDdz?=
 =?utf-8?B?WkJQV3lKaGc5emlpdXk5SGVkUy9HVHRyREFZUjNGb1orMDNNOVNONmdrZ0xK?=
 =?utf-8?B?MkVadFY4UkIwRG5vcWZOV01Xb0hzLzVhM2JsTGJWeFhGWnY2aDd0Nlk5K0l1?=
 =?utf-8?B?OTQrbWh0aHdQMklJeG5KNUtoN2taTnZ5UFJxVjd5eWlGeW9KZXFSblNvQnhD?=
 =?utf-8?B?STZWRVdaandoTTcyUUhRbTN5RFM3Q3lma09YNk1KOGVoRG9BL0w1bTNXa1Rk?=
 =?utf-8?B?TXpBcGJZd1pFMEJJeVhMQm1sNktaZTUveUViWWFqRG9nSTBYemhvMCtLOTFz?=
 =?utf-8?B?SU1oNTZqTGR5ektVZ2VoYnZoWXRQNVlDYmtWWlh3NDJhWjhNNlFyT0w0dXdY?=
 =?utf-8?B?eXdlZWx0RXR0SHlDbE5GNXNwTmVkRmJGUUp5ejFZdmNjeTJQWlRNSlRTcGw3?=
 =?utf-8?B?WnEzV3pjUGQ1UjMxNCtxcm9HcTZSZWx0dlI4dWM1NjRGMXdTekhUZUNnRVZO?=
 =?utf-8?B?L3ltUityRFd6YXNjVTJmOUdnUUM1VXdXRitvYmZOc20xNnNIVTBlUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: HYwFjTSYeiHiLg+4FOOGZFUJRhzWYg4VQupnXq1E+RgEFj6T8Zcm5GGba7mu5CftjpKqlEHyC9/CBfUoT4GIohc9yWfafXbIOp65ZZHitwgHkWiexDINDH6ttjWWal0Kr1MfBQso/1SzRnPZddGWEJL1xAm+NaHt7jt3H8PUTMxlB3zfbbp5benB4qzPrNvrECio4Gc4fvzcfNe/QfGHdisrH8fL8aWKvifOjPzwb0p/CrJV1OzBac7TA0DdeiI8RqV7iRjN1Q3EO45v84xBWFMOCZs1fZlKHKvPV1mUqEE02u2RRBhlZTI4b+tK8yhLApM+mgxXOjdnY33k8Q4CUg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 82e188b5-07a4-452f-adbc-08df6576b978
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 06:41:10.0953 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: arAE4hNnBxxOwRDRFsR3OkiCCb96UleEx/2a7QezuSQ/A0zU+6NeSBibJBTzWrlixV9lKO/QTwkcVOcZhw0xSw==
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
MjQsIDIwMjYgMjo0MyBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjggMDEvMTldIGRybS9pOTE1L2RwOiBGYWN0b3Igb3V0IHRoZSBE
U0Mgc2xpY2UgY291bnQgYW5kDQo+IGxpbmsgYnBwIGxvb2t1cA0KPiANCj4gVGhhbmsgeW91IGZv
ciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMSBwb3RlbnRpYWwg
aXNzdWUgdG8NCj4gY29uc2lkZXI6DQo+IC0gW0xvd10gZHJtL2k5MTUvZHA6IGRlYWQgcGFyYW1l
dGVyIGFuZCByZXR1cm4gcGF0aCBpbg0KPiAgIGludGVsX2RwX2NvbXB1dGVfbWluX2hibGFuaygp
DQo+IC0tDQo+IA0KPiBjb21taXQgYmIzZjgyYmQ2NmUwOTcxNTRmYzJkY2MxNDgzNTViZTk1NGIx
YTk3Ng0KPiBBdXRob3I6IEFydW4gUiBNdXJ0aHkgPGFydW4uci5tdXJ0aHlAaW50ZWwuY29tPg0K
PiANCj4gZHJtL2k5MTUvZHA6IEZhY3RvciBvdXQgdGhlIERTQyBzbGljZSBjb3VudCBhbmQgbGlu
ayBicHAgbG9va3VwDQo+IA0KPiBUaGlzIGNvbW1pdCBmYWN0b3JzIHRoZSBEU0Mgc2xpY2UgY291
bnQgYW5kIGxpbmsgYnBwIGNhbGN1bGF0aW9uIG91dCBvZg0KPiBpbnRlbF9kcF9jb21wdXRlX21p
bl9oYmxhbmsoKSBpbnRvDQo+IGludGVsX2RwX2NvbXB1dGVfZHNjX3NsaWNlc19hbmRfbGlua19i
cHAoKSwNCj4gcmVhZGluZyB0aGUgc2xpY2UgY291bnQgZnJvbSBjcnRjX3N0YXRlLT5kc2Muc2xp
Y2VfY29uZmlnIGluc3RlYWQgb2YgcmVjb21wdXRpbmcNCj4gaXQuDQo+IA0KPiA+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMNCj4gPiBiL2RyaXZl
cnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiA+IGluZGV4IGJjN2Q4NmQ4M2Nj
OTEuLjM4NTczMjY1M2FlMDMgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUv
ZGlzcGxheS9pbnRlbF9kcC5jDQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxh
eS9pbnRlbF9kcC5jDQo+ID4gQEAgLTM2ODQsMTMgKzM2ODQsMjUgQEAgaW50ZWxfZHBfcXVldWVf
bW9kZXNldF9yZXRyeV9mb3JfbGluayhzdHJ1Y3QNCj4gaW50ZWxfYXRvbWljX3N0YXRlICpzdGF0
ZSwNCj4gPiAgCX0NCj4gPiAgfQ0KPiA+DQo+ID4gK3N0YXRpYyB2b2lkIGludGVsX2RwX2NvbXB1
dGVfZHNjX3NsaWNlc19hbmRfbGlua19icHAoY29uc3Qgc3RydWN0DQo+IGludGVsX2NydGNfc3Rh
dGUgKmNydGNfc3RhdGUsDQo+ID4gKwkJCQkJCSAgICAgaW50ICpkc2Nfc2xpY2VzLCBpbnQNCj4g
KmxpbmtfYnBwX3gxNikgew0KPiA+ICsJaWYgKGNydGNfc3RhdGUtPmRzYy5jb21wcmVzc2lvbl9l
bmFibGUpIHsNCj4gPiArCQkqZHNjX3NsaWNlcyA9IGludGVsX2RzY19saW5lX3NsaWNlX2NvdW50
KCZjcnRjX3N0YXRlLQ0KPiA+ZHNjLnNsaWNlX2NvbmZpZyk7DQo+ID4gKwkJKmxpbmtfYnBwX3gx
NiA9IGNydGNfc3RhdGUtPmRzYy5jb21wcmVzc2VkX2JwcF94MTY7DQo+ID4gKwl9IGVsc2Ugew0K
PiA+ICsJCSpkc2Nfc2xpY2VzID0gMDsNCj4gPiArCQkqbGlua19icHBfeDE2ID0NCj4gaW50ZWxf
ZHBfb3V0cHV0X2Zvcm1hdF9saW5rX2JwcF94MTYoY3J0Y19zdGF0ZS0+b3V0cHV0X2Zvcm1hdCwN
Cj4gPiArCQkJCQkJCQkgICAgY3J0Y19zdGF0ZS0NCj4gPnBpcGVfYnBwKTsNCj4gPiArCX0NCj4g
PiArfQ0KPiA+ICsNCj4gPiAgaW50IGludGVsX2RwX2NvbXB1dGVfbWluX2hibGFuayhzdHJ1Y3Qg
aW50ZWxfY3J0Y19zdGF0ZSAqY3J0Y19zdGF0ZSwNCj4gPiAgCQkJCWNvbnN0IHN0cnVjdCBkcm1f
Y29ubmVjdG9yX3N0YXRlICpjb25uX3N0YXRlKQ0KPiB7DQo+ID4gIAlzdHJ1Y3QgaW50ZWxfZGlz
cGxheSAqZGlzcGxheSA9IHRvX2ludGVsX2Rpc3BsYXkoY3J0Y19zdGF0ZSk7DQo+ID4gIAljb25z
dCBzdHJ1Y3QgZHJtX2Rpc3BsYXlfbW9kZSAqYWRqdXN0ZWRfbW9kZSA9DQo+ID4gIAkJCQkJJmNy
dGNfc3RhdGUtPmh3LmFkanVzdGVkX21vZGU7DQo+ID4gLQlzdHJ1Y3QgaW50ZWxfY29ubmVjdG9y
ICpjb25uZWN0b3IgPSB0b19pbnRlbF9jb25uZWN0b3IoY29ubl9zdGF0ZS0NCj4gPmNvbm5lY3Rv
cik7DQo+IA0KPiBbIC4uLiBdDQo+IA0KPiA+IEBAIC0zNzEyLDIyICszNzIzLDcgQEAgaW50IGlu
dGVsX2RwX2NvbXB1dGVfbWluX2hibGFuayhzdHJ1Y3QNCj4gaW50ZWxfY3J0Y19zdGF0ZSAqY3J0
Y19zdGF0ZSwNCj4gPiAgCWlmICghaXNfbXN0ICYmICFpbnRlbF9kcF9pc191aGJyKGNydGNfc3Rh
dGUpKQ0KPiA+ICAJCXJldHVybiAwOw0KPiA+DQo+ID4gLQlpZiAoY3J0Y19zdGF0ZS0+ZHNjLmNv
bXByZXNzaW9uX2VuYWJsZSkgew0KPiA+IC0JCWRzY19zbGljZXMgPSBpbnRlbF9kcF9kc2NfZ2V0
X3NsaWNlX2NvdW50KGNvbm5lY3RvciwNCj4gPiAtCQkJCQkJCSAgYWRqdXN0ZWRfbW9kZS0NCj4g
PmNydGNfY2xvY2ssDQo+ID4gLQkJCQkJCQkgIGFkanVzdGVkX21vZGUtDQo+ID5jcnRjX2hkaXNw
bGF5LA0KPiA+IC0JCQkJCQkJICBudW1fam9pbmVkX3BpcGVzKTsNCj4gPiAtCQlpZiAoIWRzY19z
bGljZXMpIHsNCj4gPiAtCQkJZHJtX2RiZyhkaXNwbGF5LT5kcm0sICJmYWlsZWQgdG8gY2FsY3Vs
YXRlIGRzYyBzbGljZQ0KPiBjb3VudFxuIik7DQo+ID4gLQkJCXJldHVybiAtRUlOVkFMOw0KPiA+
IC0JCX0NCj4gPiAtCX0NCj4gPiAtDQo+ID4gLQlpZiAoY3J0Y19zdGF0ZS0+ZHNjLmNvbXByZXNz
aW9uX2VuYWJsZSkNCj4gPiAtCQlsaW5rX2JwcF94MTYgPSBjcnRjX3N0YXRlLT5kc2MuY29tcHJl
c3NlZF9icHBfeDE2Ow0KPiA+IC0JZWxzZQ0KPiA+IC0JCWxpbmtfYnBwX3gxNiA9DQo+IGludGVs
X2RwX291dHB1dF9mb3JtYXRfbGlua19icHBfeDE2KGNydGNfc3RhdGUtPm91dHB1dF9mb3JtYXQs
DQo+ID4gLQkJCQkJCQkJICAgY3J0Y19zdGF0ZS0NCj4gPnBpcGVfYnBwKTsNCj4gPiArCWludGVs
X2RwX2NvbXB1dGVfZHNjX3NsaWNlc19hbmRfbGlua19icHAoY3J0Y19zdGF0ZSwgJmRzY19zbGlj
ZXMsDQo+ID4gKyZsaW5rX2JwcF94MTYpOw0KPiANCj4gW1NldmVyaXR5OiBMb3ddDQo+IENhbiBp
bnRlbF9kcF9jb21wdXRlX21pbl9oYmxhbmsoKSBub3cgZHJvcCBpdHMgdW51c2VkIGNvbm5fc3Rh
dGUNCj4gcGFyYW1ldGVyIGFuZCByZXR1cm4gdm9pZD8NCj4gDQpEb25lIQ0KDQpUaGFua3MgYW5k
IFJlZ2FyZHMsDQpBcnVuIFIgTXVydGh5DQotLS0tLS0tLS0tLS0tLS0tLS0tLQ0K
