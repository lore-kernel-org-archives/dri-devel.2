Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7880C606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 07:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W07rHXtw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E39610F25C;
	Tue, 29 Dec 2026 07:57:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 340EC10E080;
 Tue, 29 Dec 2026 07:57:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798531073; x=1830067073;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=Klkza1CXAMDRARAxjKUYY3fqsIYabr8D6UQdsfFhFOY=;
 b=W07rHXtwSINoKfcA+Wsh3Af/1k+ytIPJ2hUdEly2BpgZPhGXqmKHGmvq
 75ybwhDCnlrB/6YoMCzLQpnRYDK3CjVV2CMzdC3sBjmat3E/vTf09MOzX
 yDfdXrC2n4g+Ot+aVnBzdvld3Xz7cffuGXZpcRRjvb6Ip1LZ1caKTvyX0
 /lmBwUW5dSJOgiTuKVFW+gqeFjY3VSvdqVr5f/nZxIHdkTDpe71sQRQUq
 nvPMDaG/6qJAsBg4JXzD9eC6JNHmiIySTwn1X5Plct60dW7R0+NKje7Sp
 viKYsZeXF9ddprXdn55e8n7wy0rN/jFdWuEmjIOy92gpM0po9b9eIktft w==;
X-CSE-ConnectionGUID: yR9BTsa6RfGdmlYU0fn8uA==
X-CSE-MsgGUID: 9wfe1jc1R4qLKct9BuI0xQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7468723"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7468723"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 23:57:52 -0800
X-CSE-ConnectionGUID: 7xnotOjASb2QR2rWGvD7sw==
X-CSE-MsgGUID: 9iGBy4ACSZ+sR2jCyfKRYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20932165"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 23:57:52 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 23:57:51 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 23:57:51 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.61)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 23:57:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pkYFE2HKN+XozJn35kCO27gKNa3nyQxJT1tV+ZX781P+M+eVCTWApk2In2A0kAFcPCsy9s1BNDGwDzET1FTj7/VjpuzBNMxVNwxVRNrDWy4gnU2GN8YNWof1J+exWXgWkIvq8qn6jmLAx9OhxWQ9ZeSNkaQaH2ZBJjcFMBS9ZfZT/PwuaEyb9rNesizVdwzo4AenseWprv4xV5gfuX5i3TlOFBdwlM2mlPP5dk4wO2Ph5gLHsEe4kUadNPR1GXi87Y7/o8PFIyHoCvo/gYn6Lb7WWWGpRzIHZ/4J9lvjb9CpqDl3bNjXaSiSfMw4A7YbgmoglWGC9aT995OodrEaBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Klkza1CXAMDRARAxjKUYY3fqsIYabr8D6UQdsfFhFOY=;
 b=lXD80wew2Iy/rxDQBCklyK9OhJ/UcNbOxH8kP6CTHxFOxqpeJid9Ed4bHpnun+I37Xk+eWens23fhZzS9ilmbHx8JXio7KdaVYqRtBGUW4yA8gbtO8BFu9QVDvocawAuXNgatrXCy/GVTDtrE2soFj5iBXWf1CX18X+B0l1MyALlWSRGpySrWUWHztHrFKdomheAjGfjkaGUK0Wh+Jhk4dl8rWkH4n/lkjAIfukNZoNVfDJ+BTofxJezLVo80xhzJRNEsk9DmBIWW2UblNmL5oExn3kqRBl5wSNJEN6/WKfZ9LT1bUhVOJ+9XxGCNXEQC2Es70EQ07i6JjlkbNpy2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by SN7PR11MB6852.namprd11.prod.outlook.com (2603:10b6:806:2a4::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 07:57:48 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 07:57:47 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v8 10/19] drm/i915/dp: Compute the DP symbol based timing
 generator parameters
Thread-Topic: [PATCH v8 10/19] drm/i915/dp: Compute the DP symbol based timing
 generator parameters
Thread-Index: AQHdk4WBClwus1bDCkeBdovtQiFjt7dr6NCAgAfCuzA=
Date: Tue, 29 Dec 2026 07:57:47 +0000
Message-ID: <SJ0PR11MB50394ADB47CF8913C4CB3D08BA21A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-10-c193173c6215@intel.com>
 <sashiko-outbox-287125@kernel.org>
In-Reply-To: <sashiko-outbox-287125@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|SN7PR11MB6852:EE_
x-ms-office365-filtering-correlation-id: 62c575ad-545c-42cc-c524-08df65816dd9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|18002099003|22082099003|38070700021|10067099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|4143699003|3023799007;
x-microsoft-antispam-message-info: 2dh7JnRGRe1u39yXItSjvE/6Zlk+lgsb9pzcEVtNhzKx3KIovbgyWH8flyyRiSonFIlqMbeeAF1xkyDJnMcBBtG9hHGdac9MKiIWGZ+1zeueuUDJ6I0B07gBC5sIKHRC+PqzOBdeYiPCjJ/QrlCmtu0AGhKozGOnT5ogcqlNPx50DHJrgLXEoqHqhyMqZf42JsH4tv/fjluPKUPrfi9F89O4UBuyAef/rtPK8F834gk4dQxOlrNGM1dYoweDyXUa6QAaibJ2nrs17QdB8pDWK6vfYu1TKZfOJPc9iYNK3fC72AMoQwJJxeT0lX/NNF6udX5uHaZo+4hO7inMp8n6JMqISQKQPsrHwX3g0je2+PuBp3+Bf934ULZB3fOHxASMyr6xcRdAqNKi8/9suKhvqAjetVhuxVmBYFf4r1wbxIt3JqdTi3H4r9tgk+fST0NrDihnbaZPeSj+hdzob9agjLwNvfEbyVst67eYuEA+fzfnsygPASrk9wWzx5Ku0j4vzf86RNPHGZoQvjAR2ASb/8jZNPYmwlHEwM3/b1k9fsVmnSjMFh0rtCJFRL/Ssdv1SQ/VAnTiI3szRe8f/By62hPdSHjhh+8+JRlIV7LfdOIn2QtP7yvCYMFrfIBVFf9MePTgZwaRFXCadXYAEYV8/PluEy8y0RIZVWtCUhmLaouAMWbxgHSG6KciyrC92KNnfqgYFzbiopBI7n8PLqBuLOXeErYMDXFh/JJ75kwMyUw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ckhZTUxybm9tZ3NiYmh6UHhVbHN3eWp6cWhBN3F4WGZHMjF1bmRLTmt3OXFY?=
 =?utf-8?B?MjhZWWhUVFNOSjFORldhelczaDAyYWd5NmhReVM4R0djSG9nckFsREU2Mjhw?=
 =?utf-8?B?MVkvYmcrT3ZBbVZUUmZwa1d5UUZGVmszOVB4cGJsQkM1VkhTMGJWTXdoMWdn?=
 =?utf-8?B?Q2EvTUVDTXoxc3ZmM1h0Z2FiblhHTWc5SEY5RWJUcjFHOURBZ3gzK1BaUm5X?=
 =?utf-8?B?Y1d4MUIxR01jZXFTK0xTeUpPUS9UNE1JalIwYkdaZmRCK0FFTWpjTVFEMmNB?=
 =?utf-8?B?WTBRVEFiYWNJNVJGbzMrUTVzVHJoNVBPNW1uaVh2RUxjZjBtbUdiWWxMSlIx?=
 =?utf-8?B?Skd2ZXREeGQvaTVNWEF5dmhXd2pPL0NOR1Fya1pkUXhhbHZZcGZhYUIwbk1n?=
 =?utf-8?B?Z0FtcDU3emthcm9UT244OVMvbG5aSTBnQnlvNFNRMnl2WGc3Q2hCSjRibWgv?=
 =?utf-8?B?YjlJMFRHVWlFRmFxNW0xZUNjTjhqaWNiTTEyb3BoV0JkalVnZ1h2WXc1d1Va?=
 =?utf-8?B?NWtLWnBWQ1R3a012bWJHK2IwdzVQWENmd01kMG5JWE85a2pRV2FpUmxLZnpo?=
 =?utf-8?B?SHFPeTM3MkxYeUl6dkJpOHdTNFk1ZVNwQVViZEdDbVE5bDBWRDM5VzMwS2cy?=
 =?utf-8?B?RlN3UDRNMi9kajNNRzVZWHViOEo1SFJMeFpiVHFUNXNVMjFWRGVUS1BRWCtJ?=
 =?utf-8?B?ZW05SWorTlRpYlA3M1dsVzF1RzcrOVUrWEhtclYyZG53aXQvVlUwUDBwN0Yz?=
 =?utf-8?B?bklXYlVEM25kVDNuTTloRW52elpsbGxTa1FtRlVwc2w3N0hJNC8zRGRPVFFU?=
 =?utf-8?B?akkvYk1rV0pCalJvV01FMDNoR1BaOWlZblRtNWMrREF0ams1RUs3RUNCN3Fp?=
 =?utf-8?B?SlJvNmNSSW8xZnJEc0l3VzdsMlRTMDFZbmZ0VlRBbmpFQ3BmWERnMElCQTJm?=
 =?utf-8?B?aXl1V0IzdzFqMkVhM3FzOG1TcjJjS2hKOVVydlc2SHVCZEF1SXdmVTdjOHZT?=
 =?utf-8?B?Vkg2LzNDRVdzZnRsOUxldFRKbjlmZzBlWWZQL0ZCRys1eVNDTC85ckJOUGlK?=
 =?utf-8?B?UTFvek1MYUhPV05KUThxaDB2b1JBQzZsdzdMWVNFa1RFVmU0Tk1JWWNWTFlB?=
 =?utf-8?B?eGNTbjVIdTZQM1dxQ3VZNTU3eXUyekh6TyttN0ViVVRYVVA2VXgyVG1YdzN5?=
 =?utf-8?B?THFtNnZibWpyeEkvM1lmYVd0VjNINitzaHVXSklxNzZEWXhicGxvNUNvdHJ2?=
 =?utf-8?B?R0s4aDZIRzh0T0dzMjNsVlZLN2NSbUF5ZktGQnc4M055N2hIS0MyMGd1c29o?=
 =?utf-8?B?UzZkVmh0Q2pWRFFzQ0hxZ2w1N3hmNWh3RHpFQW81MThsSkNzODB6a0F3bzlP?=
 =?utf-8?B?YVIvWHZuajJ0YXc1N2pDRm9HZndVN3ozUGJ2czhKYWVlL3dLWG9LV2t0QlFx?=
 =?utf-8?B?dWdVWEJUcEIyU3daZlNVTEFPY3RzUlg2NGtSRkZJZ3hYckU3MlNzc3g2OXFT?=
 =?utf-8?B?dWFqMjdXT05paGpBQXM3UUcwNWx1NEcwWWFBT1ViUDJDa2p4SXRJalEvWEFE?=
 =?utf-8?B?bldrOEF6ekVhU2Myb2MrVEh4SFRTSFovaDR2OWxEa1diNDlBczBYNkw0NGUy?=
 =?utf-8?B?OUJOQnBWVUNWeG1QT2ZwYWsxKzFJY210UVp1T01TNnF3bmJ6cUd6T3AvMWFJ?=
 =?utf-8?B?NTNVbjNMeEt2NTlZTklNNTIrTHBEVVp4MmV5dzJ1ajJQdERTOEp1M040VXFl?=
 =?utf-8?B?S1FpbkkwT2g5cm1NMEhoR1o2V2lDemwyY1MzNVdiU1V2N0VCREtwV1BYNXVh?=
 =?utf-8?B?MzdIdlY4MVJLdGNKN04zemlxZDJyU3ZaZit3NEpRdnJ5MEoyNlRWUHBrMU5Z?=
 =?utf-8?B?bTIrRHFXV01NUnkxcXN3STNURUhBKzdjV0hUcGZJbUhkL1gxM1cwTElGRVov?=
 =?utf-8?B?U3BOeWY2WTAvQ0lGeEhOU09xQUxuY1hEYzNUcS9uM2RBTmc1b2U5ZlJSdVVF?=
 =?utf-8?B?TEQ0UERwRk9oUGdCdEt2M3hpVTArL2V6S1R4SFFFUVNsZ3ViSXJDNnk0VkZJ?=
 =?utf-8?B?VFd6aHR6L0h2UlQ3bXNwZjBlWklWS2RaOHc1TC81WUtLSk5ISi9DUzVRYXph?=
 =?utf-8?B?SDc1UFV2bVcxeERaNXBkWWJ0aDBqOG83bUJUeDc0NTBhYXlEd1VOYjgwdzZj?=
 =?utf-8?B?UEFSUUVEWkhiSDBmUG1rMlZ2VVFGUnhsc0lrQlR2Qjh4clhjRDFiOFFzL0Mx?=
 =?utf-8?B?ZlgzTDNEc3lVamY2YkpYWnRhL1hIODRoMWtoRTAxeG1UWWtubmhjMXdGVTVJ?=
 =?utf-8?B?Q3QyMlJoWGI0VU9ISjA4bldsOUp3U09MMmlmQXVERHU5bk1jY00xdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: kH6SUosjACoGjXv+gdGHzEnoObQvGMER9grirfixCsiQAJ6iiv6HErHWixQSxMFnLcuhy7/zoDpgnaOczI+sZQZXCyNhq2p3SQusyhavl5Xs5ev7EsjTP/KX2WxhKq/gAnWvLKZP5gnZbW4lM/j/SMehgueKRdRSOc9hHzfAmA3iDBAAoyRzndilk5mlEpQkSMWKgRzrolifrPcq9yKMEwZ9Q6lz1m7mlGgB1Sj0KOWsyefhcYT08EksfNl6KNC18mz9r+tC1pMRW3ZbePdgQsIumN/QL3Dw0ETyfHNUVmVCwidHU6HULoNXWcP4kDs3/2iGKME0pPYUjzQPbAFTCA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 62c575ad-545c-42cc-c524-08df65816dd9
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 07:57:47.7876 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yIZOuMum8Fxy0CFX7AIjG8mg/4sIqjL6XHBklAh/RXezKM1tCbbga5fzCzUxZnoFmogpVwSmDieuE+kUS54vhA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6852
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
MjQsIDIwMjYgMjo1MCBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjggMTAvMTldIGRybS9pOTE1L2RwOiBDb21wdXRlIHRoZSBEUCBz
eW1ib2wgYmFzZWQNCj4gdGltaW5nIGdlbmVyYXRvciBwYXJhbWV0ZXJzDQo+IA0KPiBUaGFuayB5
b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVu
dGlhbCBpc3N1ZSB0bw0KPiBjb25zaWRlcjoNCj4gLSBbTWVkaXVtXSBkcm0vaTkxNS9kcDogdW5l
bmZvcmNlZCBNU08gOGIvMTBiIGFzc3VtcHRpb24gaW4NCj4gICBpbnRlbF9kcF9jb21wdXRlX3N5
bWJvbF90ZygpDQo+IC0tDQo+IA0KPiBjb21taXQgYjgxM2E1YjhiN2Q2NzJkMzMxZTJkNTVhZWYw
Mjg4YjE2ZGJmZTQ5ZA0KPiBBdXRob3I6IEFydW4gUiBNdXJ0aHkgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPg0KPiANCj4gZHJtL2k5MTUvZHA6IENvbXB1dGUgdGhlIERQIHN5bWJvbCBiYXNlZCB0
aW1pbmcgZ2VuZXJhdG9yIHBhcmFtZXRlcnMNCj4gDQo+IFRoaXMgY29tbWl0IGFkZHMgaW50ZWxf
ZHBfY29tcHV0ZV9zeW1ib2xfdGcoKSB0byBjb21wdXRlIHRoZSBEUCBsaW5rIGxheWVyDQo+IHN5
bWJvbCB0aW1pbmcgZ2VuZXJhdG9yIHBhcmFtZXRlcnMgKEhBQ1QsIEhUT1RBTCwgQ0hVTktfU0la
RSwgYW5kIDEyOC1iaXQNCj4gRGF0YSBNL04gZm9yIGJvdGggU1NDIGRpc2FibGVkIGFuZCBlbmFi
bGVkKSBhbmQgd2lyZXMgaXQgaW50byB0aGUgU1NUIGFuZCBNU1QNCj4gY29tcHV0ZV9jb25maWcg
cGF0aHMuDQo+IA0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5
L2ludGVsX2RwLmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAu
Yw0KPiA+IGluZGV4IGEwNmI5OGM5MTc3OTYuLjc2ZDM1ZjhhNzNmZjIgMTAwNjQ0DQo+ID4gLS0t
IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcC5jDQo+ID4gKysrIGIvZHJp
dmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcC5jDQo+IA0KPiBbIC4uLiBdDQo+IA0K
PiA+ICsvKiBDb21wdXRlIHRoZSBEUCBsaW5rIGxheWVyIChMTCkgc3ltYm9sIGJhc2VkIHRpbWlu
ZyBnZW5lcmF0b3INCj4gPiArcGFyYW1ldGVycyAqLyBpbnQgaW50ZWxfZHBfY29tcHV0ZV9zeW1i
b2xfdGcoc3RydWN0IGludGVsX2RwICppbnRlbF9kcCwNCj4gPiArCQkJICAgICAgIHN0cnVjdCBp
bnRlbF9jcnRjX3N0YXRlICpjcnRjX3N0YXRlLA0KPiA+ICsJCQkgICAgICAgY29uc3Qgc3RydWN0
IGRybV9jb25uZWN0b3Jfc3RhdGUgKmNvbm5fc3RhdGUpIHsNCj4gDQo+IFsgLi4uIF0NCj4gDQo+
ID4gKwkvKiBUaGUgc3ltYm9sIGJhc2VkIHRpbWluZyBnZW5lcmF0b3IgaXMgdXNlZCBmb3IgOGIv
MTBiIE1TVCBhbmQNCj4gMTI4Yi8xMzJiIFNTVC9NU1QgKi8NCj4gPiArCWlmICghaW50ZWxfZHBf
dXNlX3N5bWJvbF90Zyhjb25uZWN0b3IsDQo+ID4gKwkJCQkgICAgaW50ZWxfY3J0Y19oYXNfdHlw
ZShjcnRjX3N0YXRlLA0KPiBJTlRFTF9PVVRQVVRfRFBfTVNUKSwNCj4gPiArCQkJCSAgICBpc191
aGJyKSkNCj4gPiArCQlyZXR1cm4gMDsNCj4gPiArDQo+ID4gKwkvKiBNU08gaXMgb25seSB1c2Vk
IHdpdGggOGIvMTBiIFNTVCwgd2hlcmUgdGhlIHN5bWJvbCBURyBpc24ndCB1c2VkICovDQo+ID4g
KwlpZiAoZHJtX1dBUk5fT04oZGlzcGxheS0+ZHJtLCBjcnRjX3N0YXRlLT5zcGxpdHRlci5lbmFi
bGUpKQ0KPiA+ICsJCXJldHVybiAtRUlOVkFMOw0KPiANCj4gW1NldmVyaXR5OiBNZWRpdW1dDQo+
IEFzIHJlcG9ydGVkIGJ5IEJvcmFoLCBDaGFpdGFueWEgS3VtYXIgb24gdjQgWzFdLCBjYW4gYW4g
ZURQIE1TTyBwYW5lbCBzdGlsbA0KPiBzZWxlY3QgYSBVSEJSIGxpbmsgcmF0ZSBhbmQgaGl0IHRo
aXMgZHJtX1dBUk5fT04oKT8NCj4gDQo+IE9uIFhlM3AsIG10bF9tYXhfc291cmNlX3JhdGUoKSBh
bGxvd3MgVUhCUiByYXRlcyBvbiBlRFAgZW5jb2RlcnMsIGFuZA0KPiBuZWl0aGVyIGludGVsX2Vk
cF9tc29faW5pdCgpIG5vciBpbnRlbF9kcF9jb21wdXRlX2NvbmZpZ19saW1pdHMoKSBjYXBzIGxp
bmsNCj4gcmF0ZXMgdG8gOGIvMTBiIHdoZW4gaW50ZWxfZHAtPm1zb19saW5rX2NvdW50IGlzIG5v
bi16ZXJvLg0KPiANCj4gSW4gaW50ZWxfZHBfY29tcHV0ZV9jb25maWcoKSwgaW50ZWxfZHBfY29t
cHV0ZV9mb3JtYXRzKCkgcGlja3MgcG9ydF9jbG9jaw0KPiBiZWZvcmUgc3BsaXR0ZXIuZW5hYmxl
IGlzIHNldCwgc28gb25jZSBpbnRlbF9kcF91c2Vfc3ltYm9sX3RnKCkgaXMgZW5hYmxlZCwgYW4N
Cj4gTVNPIHBhbmVsIGFkdmVydGlzaW5nIGEgVUhCUiByYXRlIHRyaWdnZXJzIHRoaXMgd2Fybmlu
ZyBhbmQgZmFpbHMgbW9kZXNldCB3aXRoDQo+IC1FSU5WQUwsIGxlYXZpbmcgdGhlIHBhbmVsIGJs
YW5rLg0KPiANCk1hc2tpbmcgVUhCUiBmb3IgZURQIGlzIG91dCBvZiB0aGUgc2NvcGUgb2YgdGhp
cyBzZXJpZXMuIA0KDQo+IENhcHBpbmcgTVNPIHBhbmVscyB0byA4Yi8xMGIgbGluayByYXRlcyBi
ZWZvcmUgbGluayBzZWxlY3Rpb24gd291bGQgZW5mb3JjZQ0KPiB0aGlzIGFzc3VtcHRpb24uDQo+
IA0KRXhjbHVkZWQgTVNPIGZvciBzeW1ib2wgVEcgZm9yIG5vdyBhbmQgYWRkZWQgYSBUT0RPIHRv
IHJldmlzaXQgdGhpcy4NCg0KVGhhbmtzIGFuZCBSZWdhcmRzLA0KQXJ1biBSIE11cnRoeQ0KLS0t
LS0tLS0tLS0tLS0tLS0tLS0tDQo=
