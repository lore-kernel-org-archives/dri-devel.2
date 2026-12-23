Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 128C9606A339
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 06:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YIAxZb09
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD3BD10E0C2;
	Wed, 23 Dec 2026 06:02:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97B5410E0C2;
 Wed, 23 Dec 2026 06:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798005718; x=1829541718;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=p/0PyNkD49YbO09B876Dy+bo/3DjpMjPdbtkow3o+W0=;
 b=YIAxZb09GL/kGr9oQCsFOX+XRJDUBPKw21yyTPGJI6lDRXH1yaopXPHF
 o5PTLVQT6F02WDIQnNWZ4AQftt+0gxx10JJjADVZOL191gp+1nusyzB1p
 K7CqM7Q1zZNZEsy3DY0Izl4a4s5on/ciU/SL4V83nn+L3NAfqF8+BuO4+
 Vdw2TTr3Dn+1ZqnVaEC/hOtf7DuOt9ni7CL75Kj+cJ9saMPh/IAji3W1a
 xNyqP3Gu/LftYVsxL0qwQ5ilFhlKxudKrtcg0Gi4KAYRvoqxnWT8ItbSW
 mWY4Na/PJqh/SWrLKoOwTs/q5owwSSBUuhuONnZfXdqtD1wLuONAq2HVh w==;
X-CSE-ConnectionGUID: 39PFhQYUQ9qn+5pIrprMWA==
X-CSE-MsgGUID: pjD68996Q/66mKjra3rK+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7051893"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7051893"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 22:01:57 -0800
X-CSE-ConnectionGUID: iEMt4ZxbTROo1FhDC9o7yw==
X-CSE-MsgGUID: tgZjg7xwQd2VtKWTRU9Wrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="15867555"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 22:01:57 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 22:01:57 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 22:01:57 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.22)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 22:01:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MJ8pl3qzej2jJGOYDE0AwErve1KxmqMsQORyq0hZIC1uNg9KnLjjV2TN1aaijzkTtC+4mtrIYWjaYNeYZvKvjy68TzzJbiVkCaibNF7J1AFzJDG1kEWrIzZBGSFoGSXnyLxyUpTfntRiRSOLnYiJHDoExI/FmKf1E8LxC3RuQhECoZ2xlcQkC/1kRjx/EMFWulR751lcpjANHyDZ4cQlQpqMYsvGIfSDpK/KDH+10l+fRGVWLH7c4Pqz/WZ6vCL7Sj700ulEWm4cjYUPaiEjiTHIX/VPq+uhKO+dxKzlr7/9GCsbtugD8ysVZ3uKWIazJgK0CJnJU7Z+NeNGfyscwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p/0PyNkD49YbO09B876Dy+bo/3DjpMjPdbtkow3o+W0=;
 b=ejEsGeEGX0ni64zMucxFcZlWP51km/sxRrxrIKPvAZ9TfdTmtKTg9Mq61/c0Le14LCqcSw3fR2MJadqu0MxyhVDgPoo+jQCKwpbGnERFDRIugM0BH4tG55mvnV2D+QFJQu3pYqrzPyemYrfYyjhxLMdbn0YUttzZVFKGqRtpUxKzSJ5gkJM3cgsDaGwyYJo7F9KjqTPo30PmB1/EJmkmozAjF94ZSaEtu+R22olGPa28aFHSA3F5LN3T5nWxxItoa2zg/Bw91VRMh5syWSULvm8VfAW3pt0dXrLPHmfKgXWP0qXZtdhnzUNlC23zqTQzjXxFa1RPPkie6OeivP6p5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BYAPR11MB2534.namprd11.prod.outlook.com (2603:10b6:a02:c2::19)
 by DM6PR11MB4513.namprd11.prod.outlook.com (2603:10b6:5:2a2::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 06:01:54 +0000
Received: from BYAPR11MB2534.namprd11.prod.outlook.com
 ([fe80::ef6a:9bdd:738d:19cd]) by BYAPR11MB2534.namprd11.prod.outlook.com
 ([fe80::ef6a:9bdd:738d:19cd%4]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 06:01:53 +0000
From: "Manna, Animesh" <animesh.manna@intel.com>
To: "Hogander, Jouni" <jouni.hogander@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>
CC: "Kandpal, Suraj" <suraj.kandpal@intel.com>, "Nikula, Jani"
 <jani.nikula@intel.com>
Subject: RE: [PATCH v7 09/20] drm/i915/alpm: table based establishment period
Thread-Topic: [PATCH v7 09/20] drm/i915/alpm: table based establishment period
Thread-Index: AQHdZQyNFc98fIhMkkWEQbdOlad2C7cz4vYAgDaR7HA=
Date: Wed, 23 Dec 2026 06:01:52 +0000
Message-ID: <BYAPR11MB2534299C6C1964BDE704914CF927A@BYAPR11MB2534.namprd11.prod.outlook.com>
References: <20261026054001.799894-1-animesh.manna@intel.com>
 <20261026054001.799894-10-animesh.manna@intel.com>
 <5fed14c7b49282a500567f12a57ace69a649f773.camel@intel.com>
In-Reply-To: <5fed14c7b49282a500567f12a57ace69a649f773.camel@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BYAPR11MB2534:EE_|DM6PR11MB4513:EE_
x-ms-office365-filtering-correlation-id: 84824415-60b8-4673-4649-08df60ba3e39
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|38070700021|18002099003|22082099003|10067099003|3023799007|261009223027099003|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261021123027099003|261022105027099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: pd9XL0X9NuPmYb04bsTU2BCVnGvYxbFV40jOm6GOY4caJN+jSxenfIQ9slz4n3c5QEQxrTc5ELdWuphCrXUurM3LC8p+hJE3d0NuLwUgo7Y9bIBm866WvCp66RrA9pVsfXblS2CwYzY+hyx2Y7Dc8fOl7mdhntWdG3hVryTV4hzk96dU6yMu7vBnVUi1AAJLZUM3lz6mjhKITiYKAPyC+81/r5gW52HvpB8RYJVeRku/ult707ty+qebtFugikB6BIslYATQV7p/xMYbLNwED69e+X9QuO88Z4ZNWr8my30DiPWlFAAQnek1eUrxO+CFle3nNVnCZBKoRYFD77JxE73dUmlwzVwDrESOAj29W8/MKRW2iMgH7G4JXNKBFDzdlCug8DSS/KXcuBDPknc7cymXGpsY4GYl3HP83tJFxn/HpDozMoovHV2Y3iO6OyzeVJzW8X22Agrl1ULzIHmzTk/wErzp0ihIk4Wt0AApNMaFIv6NeKvU0onUEgAQNXb6zg1dal1f44V5YnW1TTJTwo7kJEQ+s0+ZIcNJdw17AEUtfSzMfdVQqTdTwubkjz2mSOSGH0su3seaJt36vqrwXQHyaU1ngB6zfrQ9OkUtpemDE5ubykWYq9O1wOVZEJjxhSnGzvnaNdS7KJ4k+pV5Ai6YnzhKNQzxItmQh3Pad5OiaZIihdjXaKZkx1IkPfEBg77PcIotQgFxeEPWGOo2JQ==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BYAPR11MB2534.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(38070700021)(18002099003)(22082099003)(10067099003)(3023799007)(261009223027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021123027099003)(261022105027099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RUMwQVBla0l1d2NreE84c2tkaFhuNm9qMGR6UDgvd2xCQmxkNnhyczhWVkxm?=
 =?utf-8?B?VjA5UkQ5TFBQQWV1WkFzWExySWt4bENQdlRZdnVQU1JLeEdZNm1Lb3hhcWlB?=
 =?utf-8?B?OW1TRXNGa084enZnc0dGYnFZdVV2UmJHeWlMRE45WGROcDJEaGVyaFRXYTZn?=
 =?utf-8?B?UXJDczhNbXhuSjhsWlNlL2kyVTczcGdRcThsbjFiVGhHbzdKL0x0UXNONWV3?=
 =?utf-8?B?S283N3dXMmt0WXU3WWJPK1prdkhyZmNkY1VFVTJ0ditlbUVSMmJsUXRZbXdO?=
 =?utf-8?B?eG9WcTFKZ0FDdEt5bHBRL1d2ZHR2ZDgwazdoR21PbGdyRzVtVjBocFYwYmVy?=
 =?utf-8?B?WHdZY3pzb2l6T2pId2ZrZVJMM3U4enFHMThIYUxUS3hoeHkwL2owQnh0emdW?=
 =?utf-8?B?K3ZIdWNrcDVsaURYdmRyRU4wZGdEejQxTE1SdGxtRFZ2RXZybW16c0pOUktR?=
 =?utf-8?B?bjBqZTBWeEoyRW80dW1tSmpVVGQ3U0czUmJTeVFOZ0FMYUdhNFNDRklXbXh1?=
 =?utf-8?B?cmZKbEFmbVNQZW80VUhabkdQUDRRbktWRHVVWWxGelV4RldpZUZENEdrdTNJ?=
 =?utf-8?B?Vmd2UUZRQmhWbU5vc3psbG05aklmQjdhOUVZRnBUaEtjbkQ4UnpLd0kyQVI1?=
 =?utf-8?B?c3V6MG9KSElkbTFsVVovaDcxZytoQ3NtNHRoQmV2b3Y2UEk1MlBTSEVzdWI3?=
 =?utf-8?B?bzQ3amZ0dm5VU2tBcG9IeWp1NFBvbVh5RStpVTNFWWJCejBaOGF4N0NSQlBt?=
 =?utf-8?B?YjVIU3V3c0JaaGYveHhaL05halpiQjBwOGZBNkdncnNEdG1XKzhyYUNaS2RV?=
 =?utf-8?B?bXE1RTRjTWpXOUw4cTlQUUkwejYwMEN4VVhnVUY2djF2bWd1SmV3dTJGNnJH?=
 =?utf-8?B?K2hzSTE3bGNvNCtkMW4yMGhMYnZKazRoaEVUQ0dWdXd0TDkzNVI2TmZSUGRh?=
 =?utf-8?B?SzUwNjZUZ1lERXVFRStIVUxJM0JEY1RQS3Q5SWsxb2xCVWZ2YzJIRjdxK21q?=
 =?utf-8?B?UzhNQi9HUFVVNVdjSjhXV2VRRHhDNWMwRStKY0oyMjNoQTZvcWdleHNGbXha?=
 =?utf-8?B?Wk1uclZZcExTam9IeHdpRmc2UUhRVVpHWUhvU25qMU5TVWR2OUF5WmdjTmFi?=
 =?utf-8?B?WXVzdER1RTVxUnFac2NwTmZEb1ZnK1pvSTNta0xReDVSRVAvdVNpVEl4alc3?=
 =?utf-8?B?d0ZtcUxiT2lEU1RUT1VGajlaSFZOVzkxbWVHckxJVkJpVFRab3k0VFNndFJm?=
 =?utf-8?B?UFRmT0tNRHYreG1ObTgyU2U2REk1bGtUd2JCRHk5UU1qcWM2SjdsRnN1eFhQ?=
 =?utf-8?B?SzFOMFBaVkpMcGV3QUI0OE5UNzh5QzBGaVM1V1hWalNkdS93cTVuK29KaytO?=
 =?utf-8?B?dm1DWSt6N0luTm5kSTF1eXpRdCtScXJGbGFhQ0hDNTh1aUdSQUR3bytXNDB2?=
 =?utf-8?B?blo5ODBBaWRiNW9NMGp0YzEwbDFHbkpkZkdLbmUzRlc3Y2UrY2t1UG1oM2ti?=
 =?utf-8?B?ZGkzV3VnOFVQQTFiOG1SVUNlb1huRjBQMm9ZcHREbi9FYUdMeFJ3cU5UYk1C?=
 =?utf-8?B?WkNYMFhBOGRmTjh4SzV5RFhiSkgzV0srZ3p4bjUvaWdSQ2t5M1d6bmxjNWdx?=
 =?utf-8?B?UlBieUJEeER6ODI2RFd2WFpHMFFwMnNSSS9pY2x5SFFvejZqRHp1M01WQXN4?=
 =?utf-8?B?bWIzMzY5eGJEMStrSE9ucElZRW1IRks2VDlmaEVieGY4V09nQ05rWndJaTNX?=
 =?utf-8?B?ZUJUaVVmYWd1aENjRk9CUzRnMzREYk5tditkZmY0OE81RVNTWFZQc2ZOcm9D?=
 =?utf-8?B?RXNMVS9IeExzeHdGSmhnVVhvbTRiS29lM0FaM25XaEVYVFJkNWRGcEM1L3VE?=
 =?utf-8?B?aTF0WUNzMkFkM3N4VEgvMDVxN3dGd09vYWwwQUdEeFB3VXNGWkswUEh3UkJz?=
 =?utf-8?B?V0M1OTdFbXdvTnZHU21Ta0lrMnkrUnJ1cEdmRlI4dTRSakt2UjdXeDRFQXVw?=
 =?utf-8?B?UXJBQmRFNVBEM0cwREg1RCtqWTdUeFNHbDQvTXdnUHpBc3IyaTI3RFpnTURY?=
 =?utf-8?B?SkNEOWYyalJTaWl1dUxSWG5vem0yTVJKN2kwNmNrM3Y2c055RmQzQVhaQ2g4?=
 =?utf-8?B?ZEcrc1FkN2VpZEFhczhJL041NEVVbnA2OThadjZoUnNlSFZhYkdNY0R1ekVr?=
 =?utf-8?B?OUF1UUFaaTFPSFZZN3h2aW9HRzJHNmJCUit5Q0NWTWhqaTZyOG5FSlJvTTh0?=
 =?utf-8?B?Y3EyVXp0S20zTFQwOWYvRkMzaGkrQ3VNTWJQamVmdmUzWldUV3Zwa1AyUUVJ?=
 =?utf-8?B?blFnNG9RM2NRc0g4SHZSTVZycHBmSkxLaC9adFpKVzlYMGVSRjNaUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Soq+oSZdE58xYg1Bl3bC5Xt3IZh4NWdOqC3ZHBx506cGlbNZgdMQte/xJZcpAlEj4+bf+tKx6AXXYaNiXTIW0L7hu2He1CvCWgVmFs0HRUrCV/9k3BQqJxOlroakJ+s9G+JHzY9sKndciV5fdRqYOCx5EvKpupl2s52Scj/t2PKbE3uvELk/koAHYui7UnTgyFZ8+N8ah8ql5eKxpJ25hdBZTQPoZrgmfGVXtEoMlTgomrmd8H0jQRRQyhNtNrwqb0/F1Zr2c1BcrjCUTa3H0QjUr+o2T7wFjU3wb4ZEBwO/Jmi9MhNWkGSZsHlEDytRmylz4gx5cyLxcalmixmvJQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BYAPR11MB2534.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 84824415-60b8-4673-4649-08df60ba3e39
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 06:01:53.3612 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NDjBwpcCO82ymxbN9xU3c7ui8IXIAVjh+7zU9lQRqi+L88kM/p1tuZ6u8D5s9UWl4HsmJOrTOPeuPlxjQN8o6w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4513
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogSG9nYW5kZXIsIEpvdW5p
IDxqb3VuaS5ob2dhbmRlckBpbnRlbC5jb20+DQo+IFNlbnQ6IFdlZG5lc2RheSwgTm92ZW1iZXIg
MTgsIDIwMjYgNTo0NiBQTQ0KPiBUbzogaW50ZWwteGVAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBk
cmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBNYW5uYSwNCj4gQW5pbWVzaCA8YW5pbWVz
aC5tYW5uYUBpbnRlbC5jb20+OyBpbnRlbC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IENj
OiBLYW5kcGFsLCBTdXJhaiA8c3VyYWoua2FuZHBhbEBpbnRlbC5jb20+OyBOaWt1bGEsIEphbmkN
Cj4gPGphbmkubmlrdWxhQGludGVsLmNvbT4NCj4gU3ViamVjdDogUmU6IFtQQVRDSCB2NyAwOS8y
MF0gZHJtL2k5MTUvYWxwbTogdGFibGUgYmFzZWQgZXN0YWJsaXNobWVudA0KPiBwZXJpb2QNCj4g
DQo+IE9uIE1vbiwgMjAyNi0xMC0yNiBhdCAxMTowOSArMDUzMCwgQW5pbWVzaCBNYW5uYSB3cm90
ZToNCj4gPiBXaXRoIExUVFBScyBwcmVzZW50LCB0aGUgZXN0YWJsaXNobWVudCBwZXJpb2QgY2Fs
Y3VsYXRlZCBieSB0aGUNCj4gPiBmb3JtdWxhIGlzIHNob3J0ZXIgdGhhbiB0aGUgdmFsdWVzIHRh
YnVsYXRlZCBpbiB0aGUgRFAyLjEgVkVTQSBzcGVjIGJ5DQo+ID4gcm91Z2hseSBvbmUgTEZQUyBw
ZXJpb2QgcGVyIExUVFBSLCBldmVuIHdoZW4gbWF4IHNpbGVuY2UgYW5kIExGUFMNCj4gPiBwZXJp
b2RzIGFyZSB1c2VkLiBUaGlzIGhhcyBiZWVuIG9ic2VydmVkIHRvIGNhdXNlIGZsaXAgZG9uZSB0
aW1lb3V0cw0KPiA+IGR1cmluZyBBTFBNIHRlc3Rpbmcgb24gYSBzZXR1cCB3aXRoIExUVFBScy4N
Cj4gDQo+IFdlcmUgeW91IHNlZWluZyB0aGVzZSB0aW1lb3V0cyBhbHNvIHdpdGggYWxsIHRoZSBm
aXhlZCBjYWxjdWxhdGlvbnMgaW4gdGhpcw0KPiB2ZXJzaW9uIG9mIHRoZSBwYXRjaCBzZXQgYW5k
IHdoZW4gdXNpbmcgbWF4IHNpbGVuY2UgYW5kIGxmcHMgcGVyaW9kcz8NCg0KQWZ0ZXIgcmVjZW50
IGZpeCB0aGUgZGlmZmVyZW5jZSBiZXR3ZWVuIHRhYmxlIGJhc2VkIGFwcHJvYWNoIGFuZCBmb3Jt
dWxhIGJhc2VkIG1pbmltaXplZCB0byArLy0yMCBucyB3aGVuIHVzaW5nIG1heCBzaWxlbmNlIGFu
ZCBsZnBzIHBlcmlvZHMuDQpTbyBjdXJyZW50bHkgZHJvcHBlZCB0aGUgdGFibGUgYmFzZWQgZXN0
YWJsaXNobWVudCBwZXJpb2QgaW4gdjguDQoNClJlZ2FyZHMsDQpBbmltZXNoDQoNCj4gDQo+IEJS
LA0KPiBKb3VuaSBIw7ZnYW5kZXINCj4gDQo+ID4NCj4gPiBVc2UgdGhlIGVzdGFibGlzaG1lbnQg
cGVyaW9kIGZyb20gdGhlIFZFU0Egc3BlYyB0YWJsZSBmb3IgdGhlIGxpc3RlZA0KPiA+IGxpbmsg
cmF0ZXMgd2l0aCAxIHRvIDYgTFRUUFJzLiBGYWxsIGJhY2sgdG8gdGhlIGNhbGN1bGF0ZWQgdmFs
dWUgZm9yDQo+ID4gbGluayByYXRlcyBub3QgaW4gdGhlIHRhYmxlLCBMVFRQUiBjb3VudHMgYmV5
b25kIHRoZSB0YWJsZSBhbmQgd2hlbiBubw0KPiA+IExUVFBSIGlzIHByZXNlbnQsIHdoZXJlIHRo
ZSBmb3JtdWxhIGFscmVhZHkgbWF0Y2hlcyB0aGUgc3BlYy4NCj4gPg0KPiA+IHYyOiBBZGQgY2hl
Y2sgZm9yIG5lZ2F0aXZlIGVycm9yIGNvZGVzIGZyb20gZHJtX2RwX2x0dHByX2NvdW50KCkuDQo+
ID4gW3Nhc2hpa29dDQo+ID4gdjM6DQo+ID4gLSBFeHBsYWluIHdoeSB0aGUgc3BlYyB0YWJsZSBp
cyB1c2VkIGluc3RlYWQgb2YgdGhlIGZvcm11bGEuIFtKb3VuaV0NCj4gPiAtIERyb3AgdGhlIG5v
LUxUVFBSIHJvdyBhcyB0aGUgZm9ybXVsYSBtYXRjaGVzIHRoZSBzcGVjIHRoZXJlLg0KPiA+IC0g
RHJvcCBsaW5rIHJhdGVzIHdpdGhvdXQgdGFidWxhdGVkIHZhbHVlcyBhbmQgcmVwbGFjZSB0aGUg
bGluayByYXRlDQo+ID4gwqAgZW51bSBhbmQgc3dpdGNoIHdpdGggYSBwb3J0X2Nsb2NrIGJhc2Vk
IGxvb2t1cCB0YWJsZS4NCj4gPg0KPiA+IENjOiBKb3VuaSBIw7ZnYW5kZXIgPGpvdW5pLmhvZ2Fu
ZGVyQGludGVsLmNvbT4NCj4gPiBTaWduZWQtb2ZmLWJ5OiBBbmltZXNoIE1hbm5hIDxhbmltZXNo
Lm1hbm5hQGludGVsLmNvbT4NCj4gPiAtLS0NCj4gPiDCoGRyaXZlcnMvZ3B1L2RybS9pOTE1L2Rp
c3BsYXkvaW50ZWxfYWxwbS5jIHwgNDMNCj4gPiArKysrKysrKysrKysrKysrKysrKysrLQ0KPiA+
IMKgMSBmaWxlIGNoYW5nZWQsIDQyIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkNCj4gPg0K
PiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2FscG0u
Yw0KPiA+IGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9hbHBtLmMNCj4gPiBp
bmRleCAwMDgzNzUyZDk0ZjAuLjJiZjJjYTk1NjQzOSAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJz
L2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2FscG0uYw0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1
L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfYWxwbS5jDQo+ID4gQEAgLTEyNCw2ICsxMjQsNDIgQEAg
c3RhdGljIGludCBnZXRfbWxfcGh5X2xvY2tfbGVuKGNvbnN0IHN0cnVjdA0KPiA+IGludGVsX2Ny
dGNfc3RhdGUgKmNydGNfc3RhdGUpDQo+ID4gwqAJcmV0dXJuIGludGVsX2RwX2lzX3VoYnIoY3J0
Y19zdGF0ZSkgPyBNTF9QSFlfTE9DS19MRU5fVUhCUiA6DQo+ID4gTUxfUEhZX0xPQ0tfTEVOOw0K
PiA+IMKgfQ0KPiA+DQo+ID4gKy8qDQo+ID4gKyAqIEVzdGFibGlzaG1lbnQgcGVyaW9kIGluIG5z
IHdpdGggTFRUUFJzLCB0YWtlbiBmcm9tIHRoZSBEUDIuMSBWRVNBDQo+ID4gc3BlYy4NCj4gPiAr
ICogVGhlIHNwZWMgdmFsdWVzIGFyZSBjb21wdXRlZCB3aXRoIHRoZSBtYXggc2lsZW5jZSBhbmQg
TEZQUw0KPiA+IHBlcmlvZHMgYW5kDQo+ID4gKyAqIGFyZSBsb25nZXIgdGhhbiB3aGF0IHRoZSBm
b3JtdWxhIGdpdmVzIHdpdGggTFRUUFJzIHByZXNlbnQuIFVzaW5nDQo+ID4gdGhlDQo+ID4gKyAq
IGZvcm11bGEgcmVzdWx0IGhhcyBiZWVuIHNlZW4gdG8gY2F1c2UgZmxpcCBkb25lIHRpbWVvdXRz
LCBzbw0KPiA+IHByZWZlciB0aGUNCj4gPiArICogc3BlYyB2YWx1ZXMgZm9yIHRoZSBsaXN0ZWQg
bGluayByYXRlcy4NCj4gPiArICovDQo+ID4gK3N0YXRpYyBjb25zdCBzdHJ1Y3Qgew0KPiA+ICsJ
aW50IHBvcnRfY2xvY2s7DQo+ID4gKwlpbnQgcGVyaW9kWzZdOwkvKiBpbmRleGVkIGJ5IExUVFBS
IGNvdW50IC0gMSAqLw0KPiA+ICt9IGx0dHByX2VzdGFibGlzaG1lbnRfcGVyaW9kc1tdID0gew0K
PiA+ICsJe8KgIDE2MjAwMCwgeyAxNTU2NzAsIDE4MTE2MCwgMjA2NjUwLCAyMzIxNDAsIDI1NzYy
MCwgMjgzMTEwDQo+ID4gfSB9LAkvKiBSQlIgKi8NCj4gPiArCXvCoCAyNzAwMDAsIHsgMTUxMzEw
LCAxNzI0NTAsIDE5MzU4MCwgMjE0NzEwLCAyMzU4NTAsIDI1Njk4MA0KPiA+IH0gfSwJLyogSEJS
ICovDQo+ID4gKwl7wqAgNTQwMDAwLCB7IDE0ODA1MCwgMTY1OTEwLCAxODM3ODAsIDIwMTY1MCwg
MjE5NTEwLCAyMzczODANCj4gPiB9IH0sCS8qIEhCUjIgKi8NCj4gPiArCXvCoCA4MTAwMDAsIHsg
MTQ2OTYwLCAxNjM3NDAsIDE4MDUxMCwgMTk3MjkwLCAyMTQwNzAsIDIzMDg1MA0KPiA+IH0gfSwJ
LyogSEJSMyAqLw0KPiA+ICsJeyAxMDAwMDAwLCB7IDE1MzY1MCwgMTc3MTIwLCAyMDA1OTAsIDIy
NDA2MCwgMjQ3NTMwLCAyNzEwMDANCj4gPiB9IH0sCS8qIFVIQlIxMCAqLw0KPiA+ICsJeyAxMzUw
MDAwLCB7IDE1MTM1MCwgMTcyNTIwLCAxOTM2OTAsIDIxNDg2MCwgMjM2MDMwLCAyNTcyMDANCj4g
PiB9IH0sCS8qIFVIQlIxMy41ICovDQo+ID4gKwl7IDIwMDAwMDAsIHsgMTQ5MjIwLCAxNjgyMjAs
IDE4NzI5MCwgMjA2MzIwLCAyMjUzNjAsIDI0NDM5MA0KPiA+IH0gfSwJLyogVUhCUjIwICovDQo+
ID4gK307DQo+ID4gKw0KPiA+ICtzdGF0aWMgaW50IGdldF9sdHRwcl9lc3RhYmxpc2htZW50X3Bl
cmlvZChpbnQgcG9ydF9jbG9jaywgaW50DQo+ID4gbHR0cHJfY291bnQpDQo+ID4gK3sNCj4gPiAr
CWludCBpOw0KPiA+ICsNCj4gPiArCWlmIChsdHRwcl9jb3VudCA8IDEgfHwNCj4gPiArCcKgwqDC
oCBsdHRwcl9jb3VudCA+DQo+ID4gQVJSQVlfU0laRShsdHRwcl9lc3RhYmxpc2htZW50X3Blcmlv
ZHNbMF0ucGVyaW9kKSkNCj4gPiArCQlyZXR1cm4gMDsNCj4gPiArDQo+ID4gKwlmb3IgKGkgPSAw
OyBpIDwgQVJSQVlfU0laRShsdHRwcl9lc3RhYmxpc2htZW50X3BlcmlvZHMpOw0KPiA+IGkrKykg
ew0KPiA+ICsJCWlmIChsdHRwcl9lc3RhYmxpc2htZW50X3BlcmlvZHNbaV0ucG9ydF9jbG9jayA9
PQ0KPiA+IHBvcnRfY2xvY2spDQo+ID4gKwkJCXJldHVybg0KPiA+IGx0dHByX2VzdGFibGlzaG1l
bnRfcGVyaW9kc1tpXS5wZXJpb2RbbHR0cHJfY291bnQgLSAxXTsNCj4gPiArCX0NCj4gPiArDQo+
ID4gKwlyZXR1cm4gMDsNCj4gPiArfQ0KPiA+ICsNCj4gPiDCoHN0YXRpYyBpbnQgZ2V0X2VzdGFi
bGlzaG1lbnRfcGVyaW9kKHN0cnVjdCBpbnRlbF9kcCAqaW50ZWxfZHAsDQo+ID4gwqAJCQkJwqDC
oMKgIGNvbnN0IHN0cnVjdCBpbnRlbF9jcnRjX3N0YXRlDQo+ID4gKmNydGNfc3RhdGUpDQo+ID4g
wqB7DQo+ID4gQEAgLTEzNyw3ICsxNzMsNyBAQCBzdGF0aWMgaW50IGdldF9lc3RhYmxpc2htZW50
X3BlcmlvZChzdHJ1Y3QNCj4gPiBpbnRlbF9kcCAqaW50ZWxfZHAsDQo+ID4gwqAJCWludGVsX2Rw
X2xpbmtfc3ltYm9sX3NpemUoY3J0Y19zdGF0ZS0+cG9ydF9jbG9jaykgKg0KPiA+IDEwMDAwMCAv
DQo+ID4gwqAJCWNydGNfc3RhdGUtPnBvcnRfY2xvY2s7DQo+ID4gwqAJaW50IGx0dHByX2NvdW50
ID0gMDsNCj4gPiAtCWludCBudW1fbWxfcGh5X2xvY2ssIHRjZHM7DQo+ID4gKwlpbnQgbnVtX21s
X3BoeV9sb2NrLCB0Y2RzLCBwZXJpb2Q7DQo+ID4NCj4gPiDCoAlpZiAoaW50ZWxfY3J0Y19oYXNf
dHlwZShjcnRjX3N0YXRlLCBJTlRFTF9PVVRQVVRfRURQKSkgew0KPiA+IMKgCQludW1fbWxfcGh5
X2xvY2sgPSA3ICsgRElWX1JPVU5EX1VQKDY1MDAsDQo+ID4gdG1sX3BoeV9sb2NrKSArIDE7DQo+
ID4gQEAgLTE1NSw2ICsxOTEsMTEgQEAgc3RhdGljIGludCBnZXRfZXN0YWJsaXNobWVudF9wZXJp
b2Qoc3RydWN0DQo+ID4gaW50ZWxfZHAgKmludGVsX2RwLA0KPiA+DQo+ID4gwqAJdGNkcyA9IG51
bV9tbF9waHlfbG9jayAqIHRtbF9waHlfbG9jazsNCj4gPg0KPiA+ICsJcGVyaW9kID0gZ2V0X2x0
dHByX2VzdGFibGlzaG1lbnRfcGVyaW9kKGNydGNfc3RhdGUtDQo+ID4gPnBvcnRfY2xvY2ssDQo+
ID4gKwkJCQkJCWx0dHByX2NvdW50KTsNCj4gPiArCWlmIChwZXJpb2QpDQo+ID4gKwkJcmV0dXJu
IHBlcmlvZDsNCj4gPiArDQo+ID4gwqAJaWYgKGx0dHByX2NvdW50ID4gMCkgew0KPiA+IMKgCQkv
KiB0bHcgYW5kIHRjcyB2YWx1ZXMgYXJlIHRha2VuIGZyb20gRFAyLjEgc3BlYyAqLw0KPiA+IMKg
CQlpbnQgdGx3ID0gMTMwMDA7DQo=
