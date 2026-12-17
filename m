Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C5F606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BfrEeWki
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAFDC10EDD2;
	Thu, 17 Dec 2026 10:06:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D62AF10E3B8;
 Thu, 17 Dec 2026 10:06:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797501969; x=1829037969;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=+Lnhrum9rF2sWa+vWtgddKvufjiAi1cP72aj0HS8CxI=;
 b=BfrEeWki/4WQcKFDjyM0Al1kkt2APbSisBqDZ5s5wAKYNyCSHScOXzM7
 U5XOtwt4ZugQ5OD4gku2vh6PLwxXPCIqixNbXARHKb+25ip9UJ1qG3wDY
 RSKdFEgfGyoA3ABr4HAK44okgHrWFMDCBt7m7PsRcuifIRO20mF55Mbko
 hbNQDV6O5Qg4cAWghLvtW+PyHLVBhyZ9R4IopZ2aUunQ0VrFcIAv15v0o
 KxsPBYjN3yVWGzAkxqm7eh9LcCs4k13lT6hGLQQDx5kcc2KS+7BBSBBuA
 wd8s+SsySsH2c/8znALFVMwSykIjUqdaZcsfEEJBuERnvawxmJUQkANiV g==;
X-CSE-ConnectionGUID: Z6SM+mkyQrmRZZ5ZD+Tstg==
X-CSE-MsgGUID: tDSTVzdiSTGdr9dxdqHS/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6612015"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6612015"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 02:06:09 -0800
X-CSE-ConnectionGUID: QZKygk95RPqbv69L4jo7fA==
X-CSE-MsgGUID: OR6cNFN3Re6e1SJssEKMdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17590996"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 02:06:10 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 02:06:09 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 02:06:09 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.68) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 02:06:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GAMosIuvE2EirAkp7uu9y0UsKiqLMvOsTNe2bXW4HrGhSqZ1vVa3e7pzqFJXmaf8NT+hL1G77praU7ULfWMRfK4tTXGDciq1nGZ1GGN9/+yPAXyY/8rzFXf7v39KzCmaKwAHl+AVvON0pJaADC7symO/XREyDsoeE4nXBt3h658mla9LGVzjOgXYnklCE2ySIe75q5xSZoz2rFNJZcJ44p5cMRcqsqO8WUSezdaSBQVCF3bhx49Gm0vSfKbTJXV0IMrInQ6JZ/QEz5g5wVCmfcHLlc1fqlldiM4wBjhkMr7lR9WMg+6nBo3saz745OIkW2aFFyc3yrTIzWqjb4Q+2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+Lnhrum9rF2sWa+vWtgddKvufjiAi1cP72aj0HS8CxI=;
 b=EXiQBg2qf1MM5PCBxjZuGuUat3/huMGbOcebK2FKmxReoBncISifMW0/d+xRCne7Nhq1LkB8COQBNoEiJvaXqiLvxEpgKAhVDFxzlAuFiTrw09Zx/Xq2ir7Ni9cYvTlakl32+IElHR24od3iNf01NVXevIPBMHPiux1EDGLO7iTukFch/KTOVDyA7pjHyebQupMNOe4ld77NMmaR0ZYSP4CJq8FsE2FlNa3K9MTtzzBTwiuaawaQKIVmMuTWR+WLtyWaQzL9RBltwUzD/r7TvOB/ewsfg/embM3ZQQPvXYCGT9kv95BIdBuFqlLeXXQAquJfcYTl91K1uE5z42cfgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by DS2PR11MB913874.namprd11.prod.outlook.com (2603:10b6:8:405::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 10:06:06 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:06:06 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH 2/2] drm/i915/dp: Add UHBR13.5 to the source rates on
 display version 30+
Thread-Topic: [PATCH 2/2] drm/i915/dp: Add UHBR13.5 to the source rates on
 display version 30+
Thread-Index: AQHdjeEk5FW3Dfw5ukW+KbCWdYRF97dgquoAgABVRiA=
Date: Thu, 17 Dec 2026 10:06:06 +0000
Message-ID: <SJ0PR11MB5039198BC75BF245E7723405BA5D2@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261217-uhbr13-v1-0-d8998fc6717d@intel.com>
 <20261217-uhbr13-v1-2-d8998fc6717d@intel.com>
 <sashiko-outbox-274482@kernel.org>
In-Reply-To: <sashiko-outbox-274482@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|DS2PR11MB913874:EE_
x-ms-office365-filtering-correlation-id: 9418291d-22de-4513-de95-08df5c255dbd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|4143699003|6133799003|3023799007|38070700021|22082099003|18002099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261026121527099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: mf/ct8MrK4YirxUjAo4UUmQEbYve7jAQK28PjagsLtuJxMp2DIOF2b1deWCEZG3RkVEOmmDB9PxREH9wV9Iptj89XWZokvBL6FqVg/G7pm/gu0EjV9ELVpv4eTgo0fgIqy87WzcBM8zWPSQXaApMErBWP9wXBP1d0nCntaGBrkWZmWYUQDwONKJWG7lyZCVYxW88WW+QUBUNQhTuAKESG6SMHfO9ezLx3eJLM4HAUL6leG6lN9jlNZLGzf4SF3ua+Jq5NgtbKz686OhrIlTB0sEJtreaiOVpV2VP1l0ybJyW4M+yzg4t1rEyaPOfmeiploTBnaUCKlZtyGdH5BpUWUfnX7R4vqjErVskAaDGGi77iSQgE0tmIjog3X00z+efy8j2dc8x3rH1aMOBm9QVwvJ/W7LUiO3N4dCA5hlW/h9l7eusJmF05oRKVvsPXU0fsqZ4as7HyE5Hq/5aYZ/sjDIordj5akdubtsEkvYomnDqJyAD4ij8J1utsevnIQeWy5yi7KBADce8Y3Px7hjUZjtnHYHOW5k/FJu0VsyO481EGBgf4QIk85nSLp4p1n5Y2AfE4qIVbB5rDN167shNCAEy1KmWGvkCPuAAdTZkw+XIjbQfYqm1g1hFru1+yapX3+W2yNMCfmUTbF5xhASJUah+Vz2Q+/h4GIpJDxlevYI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(38070700021)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QW45SHE5Nnh2VHVFbmlaQU5QdFhMemxBV0FvYmJiUXhlSjZUZnBWNDhXdEE4?=
 =?utf-8?B?R2hNV1g3RTErUUk5VzRPVmlDZG9vMzI1QkpqMzNsaFlpQlN2bi9GUFF3TXJ2?=
 =?utf-8?B?dzJ3dHVOQXpVTGlMUXBMUnNpZ2dBOHhyM09QNzAxVWNNUy9Qd1J5NFJES0Ro?=
 =?utf-8?B?STBVK01ZYkRyUjdaalIyUkdTay9BMG10bkFwdE53bVJJSEpIcTM5amZ3Q21H?=
 =?utf-8?B?VkpRQ0JCUlpQWHorRFJVU01JREV3OXhLQWlxZG1UakoxVEdWeGdlNVN5WGFx?=
 =?utf-8?B?THdFMDlvVklzcS9xUlhhOUJ0VllFMTZzUkk5Q21PRFdDSCswV1VTajV5dURT?=
 =?utf-8?B?STdBcDRPYU9MNzNPeitPeUFXQk5HWnFyem1YV3pBSUJXc1Y0bTJzZ250ZGZF?=
 =?utf-8?B?WDhRekJTTXp1NzZBSTVCM2FRc2N5eUkwem1WbEd6ZGV1NE12YXlMUUVuVmIy?=
 =?utf-8?B?cytaclY5dWZWVmpMNFlnMkxSSnp4ZXRzQWVzTmRjMHI1TllUM1ZLYTlLemFo?=
 =?utf-8?B?em82Q2E0enhuQTM3SnJFRndHMmJ6Y2dpV1dKN0NJWHVhMFVGNFphcUx6YU13?=
 =?utf-8?B?K0NqYk9PLytYdHZlVEpDcnl6bXVBMTgwU1R0QkRNdjBGYWRUQUdYYytoTFJY?=
 =?utf-8?B?TlBMWmU4dUIzdnFrMlBpaG5kbm5jdE95V2lnTmJKWU12N1hkb3BRci80ZXNE?=
 =?utf-8?B?WkVHQjRKd254cTJMUlZDYmN2UFBKUUFxclJoNnVTMWFqMFFTTmlXV2FVOS9u?=
 =?utf-8?B?RkhUeEpZUlFnNXNIcEdqcUswKzhtMUlVVkw5aVNhSEpRc1BReGNhVlR0SkNy?=
 =?utf-8?B?VlBuL0RUWUdXTlkwanJ2QzBxbnA4SFgxS0hvck51OGp1VnNOOTRYcXhEQW1w?=
 =?utf-8?B?L3BZTFhTTUZqRHVXaG9WNmZua3l4eWRwbHpReHNPNXR6NmpuTkVrS2RISEYw?=
 =?utf-8?B?enkrbkZ1SVZweEtMbjVoZml1WXRUQ2ZjdXg0UDZ1bmR0WTJFUFdaNW50NkNG?=
 =?utf-8?B?OUs4N3BEZEhPc203YzJpU2NHd1lFb1RiemxiY3VOM2pHNnFXcU9SMDYxSG4r?=
 =?utf-8?B?dm1QTEtUU0NqblZMVU1OQ0lxQmhJZFM1aHlnMVZsbXlmTWhOZFJnK2hZN2Fv?=
 =?utf-8?B?Z01wbHQxQmFuMC9hR2FNM3B0dk42ZktmWHNaZi9mWkRSTkRjVW1kemQ5TDBT?=
 =?utf-8?B?QWxHZzQwYms5UVdGWFZLQlhsRDB1OTdkdlpqQlRIeDQ1NDdFSDVEY09odjUx?=
 =?utf-8?B?UWN4SklsYkpJUEtIbnhTU3F1M2xuWnJIZzFZSklPb1ZOZVd5RWV2RWkwUTJk?=
 =?utf-8?B?M0hjZnJGRmlaN0UxL2lvM3NwL0ZmbnpjQ1duMlgwNUhZSm9BNWdQdkhEZFU4?=
 =?utf-8?B?Nll2aDZKM3VvckhmNlh5NDhFUDZGTTQxVlFNdnFiRHFlMEZtOG9UTndjTVkx?=
 =?utf-8?B?bHMzVjBVbGFSd3pYb2c2Sk9mejBlV3FqWElpRkVrRHROcGtmS29IQkFzUnFM?=
 =?utf-8?B?ekRjYmVwUE1yek5YVW1jK0thMWJRWFkvZ0RCaFlEdDdkTUpOVklnYmFWaGlF?=
 =?utf-8?B?VERRenBLWXJJOUNkZVBKWUw4ZHR4QnZCRzdGekRnbHk3YlNSWmlpQlV5eGFu?=
 =?utf-8?B?VXpDT3Q1R2E2a01NZ1Jldy93djRUVnFBcWRVRkR3TFZWRkpoN1U4MHh3S1Y2?=
 =?utf-8?B?TzhkcHorcEpUc2ZaUDdabkdKOFlPWk5sVmx3a05VbUhnZnFBNDVVNDJDTGR4?=
 =?utf-8?B?L0diN0VwajFvTVpENjdpUjJVRzFJcmJJa2lFTENMcFBndnBNRTI0NUJwWkdI?=
 =?utf-8?B?clgyMHVyVDNXTEpEMGZ5c3NiVWJidUpMbjBMaW9kYzhqYmhycldXc0JuT3A3?=
 =?utf-8?B?OHdrQ01Ed1UzOVBaZ3p6ZFNZMm9mZnNWb1dhOWRCUU9xTEhSbnlqWW04Y2hS?=
 =?utf-8?B?SXpvbmRMcTNUN0h3R2ZLSi9Gb24wWjNic3NUYlpKRk1WVVBCcURhY0JsTmQ4?=
 =?utf-8?B?VEdRSDNxUlpMU0x5UjZnN1hJQUEvT0pzK0t2dGpMOFdnd3V5ZXQ1a1d5enAx?=
 =?utf-8?B?aU9PdXBxRlVYbDNCWHR4UTZGZWF6VkxMRlZjcEp4MUtHWnI0UzdkM2l1V2g5?=
 =?utf-8?B?Z0hVZ1UvcmoxeWJIcTJuWEZVZTk2c1RWU295enE3dlRnT1VJL05JemRxaTFh?=
 =?utf-8?B?QVVSMVQvWm1wNXYxRHZxUU40d1JUbkc5WUdUWVdYQzRmSzMvVGdMZS9paDA0?=
 =?utf-8?B?cHk0eHBqMWp3WEt5cjdWbDBuVmtXSEp4cUxKdS9JVVFLS1RGL0J0WFpZQ1N1?=
 =?utf-8?B?azVoUitvV3B6allBKzIxN09XWWdac0VoelJXbXYwbWhjZ2dPaWtLQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: pD4H6CfxPKRPakgqYmn2jRjkhy8mS4njG2zIyyZ6scGjV7oYuiz6AdzKsenQY2NJOVP6VrEpaUowtm/XZZoqss7u6OZEH77Hja9Zii7OB1WqK4Ztc7vWgtryPXKbSp1AxARhUziJF/No1RQcMPqUEaocd1VnVD7XuWoB9QMQM9K3CLCFYqYW1FtUorKZ/6B/50Vunkd2WpDEaRFaeuR916ED6O02vw9lOiJRCsfgIIVE6DIgkQJd/IEsoGjskk7bYFqmf+QzX2+QGonbxq/c4KRD+DjywJzDHRfSrKCTKLDdW0ZGSACSbaqe/yvnoh+jS0N0V7IdQBqmP1jo9ktozw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9418291d-22de-4513-de95-08df5c255dbd
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 10:06:06.5858 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pkf+C9UXqqhuX97+2Y94OrRb92AoKj4yVHMMYFpuRkxuHKsEVo1EMwUBj+HCNzW1PmQyVbdpTsugV8ohkUMW7A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR11MB913874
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gU2VudDogVGh1cnNkYXksIERlY2Vt
YmVyIDE3LCAyMDI2IDEwOjI5IEFNDQo+IFRvOiBNdXJ0aHksIEFydW4gUiA8YXJ1bi5yLm11cnRo
eUBpbnRlbC5jb20+OyBpbnRlbC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOw0KPiBpbnRlbC14
ZUBsaXN0cy5mcmVlZGVza3RvcC5vcmc7IGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmcN
Cj4gU3ViamVjdDogUmU6IFtQQVRDSCAyLzJdIGRybS9pOTE1L2RwOiBBZGQgVUhCUjEzLjUgdG8g
dGhlIHNvdXJjZSByYXRlcyBvbg0KPiBkaXNwbGF5IHZlcnNpb24gMzArDQo+IA0KPiBUaGFuayB5
b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAyIHBvdGVu
dGlhbCBpc3N1ZXMgdG8NCj4gY29uc2lkZXI6DQo+IC0gW0hpZ2hdIGRybS9pOTE1L2RwOiBVSEJS
MTMuNSBoaXRzIE1JU1NJTkdfQ0FTRSBpbg0KPiAgIGludGVsX210bF90YnRfY2xvY2tfc2VsZWN0
KCkNCj4gLSBbTWVkaXVtXSBkcm0vaTkxNS9kcDogTm92YSBMYWtlIExUIFBIWSBlRFAgZXhwb3Nl
cyBVSEJSMTMuNSB3aXRob3V0DQo+ICAgUExMIHRhYmxlIGVudHJ5DQo+IC0tDQo+IA0KPiBjb21t
aXQgOTY1OGNhMmY3NmFhZTFhZWUxMjllZjZkZGE3NzhiYThmYzdjOWRiZQ0KPiBBdXRob3I6IEFy
dW4gUiBNdXJ0aHkgPGFydW4uci5tdXJ0aHlAaW50ZWwuY29tPg0KPiANCj4gZHJtL2k5MTUvZHA6
IEFkZCBVSEJSMTMuNSB0byB0aGUgc291cmNlIHJhdGVzIG9uIGRpc3BsYXkgdmVyc2lvbiAzMCsN
Cj4gDQo+IFRoaXMgY29tbWl0IGFkZHMgYSBwdGxfcmF0ZXNbXSBhcnJheSBjb250YWluaW5nIDEz
NTAwMDAgKFVIQlIxMy41KSBhbmQNCj4gc2VsZWN0cyBpdCBpbiBpbnRlbF9kcF9zZXRfc291cmNl
X3JhdGVzKCkgZm9yIGRpc3BsYXkgdmVyc2lvbiAzMCBhbmQgbmV3ZXIuDQo+IA0KPiA+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMNCj4gPiBiL2Ry
aXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiA+IGluZGV4IDZlM2EyMGM3
MjNmZmEuLjRiYTE1MGMyNzE2ODUgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5
MTUvZGlzcGxheS9pbnRlbF9kcC5jDQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlz
cGxheS9pbnRlbF9kcC5jDQo+IA0KPiBbIC4uLiBdDQo+IA0KPiA+IEBAIC02MDIsNyArNjA2LDEx
IEBAIGludGVsX2RwX3NldF9zb3VyY2VfcmF0ZXMoc3RydWN0IGludGVsX2RwICppbnRlbF9kcCkN
Cj4gPiAgCWRybV9XQVJOX09OKGRpc3BsYXktPmRybSwNCj4gPiAgCQkgICAgaW50ZWxfZHAtPnNv
dXJjZV9yYXRlcyB8fCBpbnRlbF9kcC0+bnVtX3NvdXJjZV9yYXRlcyk7DQo+ID4NCj4gPiAtCWlm
IChESVNQTEFZX1ZFUihkaXNwbGF5KSA+PSAxNCkgew0KPiA+ICsJaWYgKERJU1BMQVlfVkVSKGRp
c3BsYXkpID49IDMwKSB7DQo+ID4gKwkJc291cmNlX3JhdGVzID0gcHRsX3JhdGVzOw0KPiA+ICsJ
CXNpemUgPSBBUlJBWV9TSVpFKHB0bF9yYXRlcyk7DQo+ID4gKwkJbWF4X3JhdGUgPSBtdGxfbWF4
X3NvdXJjZV9yYXRlKGludGVsX2RwKTsNCj4gDQo+IFtTZXZlcml0eTogSGlnaF0NCj4gQ2FuIGEg
VHlwZS1DIHBvcnQgaW4gVEJULWFsdCBtb2RlIG5vdyBzZWxlY3QgMTM1MDAwMCBhbmQgaGl0DQo+
IE1JU1NJTkdfQ0FTRSgpIGluIGludGVsX210bF90YnRfY2xvY2tfc2VsZWN0KCk/DQo+IA0KPiBX
aGVuIGEgRFAgMi4xIHNpbmsgb3IgVVNCNC9UQlQgdHVubmVsIGFkdmVydGlzZXMgVUhCUjEzLjUs
IG5laXRoZXIgcmF0ZQ0KPiBzZWxlY3Rpb24gbm9yIFRCVCBQTEwgY2FsY3VsYXRpb24gZmlsdGVy
cyBvdXQgMTM1MDAwMC4gIEF0IG1vZGVzZXQgZW5hYmxlLA0KPiBpbnRlbF9tdGxfcGxsX2VuYWJs
ZV9jbG9jaygpIC0+IGludGVsX210bF90YnRfY2xvY2tfc2VsZWN0KCkgaGFzIG5vIGNhc2UgZm9y
DQo+IDEzNTAwMDAgYW5kIGZhbGxzIGJhY2sgdG8gWEVMUERQX0RESV9DTE9DS19TRUxFQ1RfVEJU
XzE2Mi4NCj4gDQo+IFRoYXQgbWlzcHJvZ3JhbXMgdGhlIHBvcnQgY2xvY2sgdG8gMS42MiBHYnBz
LCBicmVha2luZyBkaXNwbGF5IGJyaW5nLXVwIG92ZXINCj4gVEJUIGFuZCBjYXVzaW5nIGEgcG9y
dF9jbG9jayBzdGF0ZSBtaXNtYXRjaCBpbiBpbnRlbF9tdGxfdGJ0X2NhbGNfcG9ydF9jbG9jaygp
Lg0KPiANCj4gU2hvdWxkIFVIQlIxMy41IGJlIGZpbHRlcmVkIG91dCBmb3IgVEJULWFsdCBsaW5r
cywgb3IgZG8NCj4gaW50ZWxfbXRsX3RidF9jbG9ja19zZWxlY3QoKSBhbmQgaW50ZWxfbXRsX3Ri
dF9jYWxjX3BvcnRfY2xvY2soKSBuZWVkIGENCj4gVUhCUjEzLjUgZW5jb2Rpbmc/DQo+IA0KV2ls
bCBoYW5kbGUgdGhpcw0KDQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBEb2VzIHRoaXMgZXhwb3Nl
IDEzNTAwMDAgb24gTm92YSBMYWtlIExUIFBIWSBlRFAgY29ubmVjdG9ycyB3aGVyZQ0KPiB4ZTNw
bHBkX2x0X2VkcF90YWJsZXNbXSBoYXMgbm8gVUhCUjEzLjUgZW50cnk/DQo+IA0KVUhCUiBpcyBu
b3Qgc3VwcG9ydGVkIG9uIGVEUCAxLjQgc28gMTMuNSBkb2VzbuKAmXQgZ2V0IGV4cG9zZWQgZm9y
IGVEUA0KDQo+IEJlY2F1c2UgaW50ZWxfZW5jb2Rlcl9pc19jMTBwaHkoKSBpcyBmYWxzZSBvbiBO
b3ZhIExha2UsDQo+IG10bF9tYXhfc291cmNlX3JhdGUoKSByZXR1cm5zIDIwMDAwMDAgZm9yIGVE
UCBlbmNvZGVycywgd2hpbGUNCj4gaW50ZWxfbHRfcGh5X3BsbF90YWJsZXNfZ2V0KCkgcm91dGVz
IElOVEVMX09VVFBVVF9FRFAgdG8NCj4geGUzcGxwZF9sdF9lZHBfdGFibGVzW10sIHdoaWNoIHN0
b3BzIGF0IDgxMDAwMC4NCj4gDQo+IElmIGFuIGVEUCBwYW5lbCB3aXRob3V0IGEgVkJUIHJhdGUg
Y2FwIGFkdmVydGlzZXMgVUhCUjEzLjUsIGF0b21pYyBtb2Rlc2V0DQo+IGZhaWxzIHdpdGggLUVJ
TlZBTCBpbiBpbnRlbF9sdF9waHlfcGxsX2NhbGNfc3RhdGUoKS4gIFNob3VsZA0KPiBtdGxfbWF4
X3NvdXJjZV9yYXRlKCkgY2FwIExUIFBIWSBlRFAgdG8gODEwMDAwLCBvciBkb2VzDQo+IHhlM3Bs
cGRfbHRfZWRwX3RhYmxlc1tdIG5lZWQgYSBVSEJSMTMuNSBlbnRyeT8NCj4gDQo+IC0tDQo+IFNh
c2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIx
Ny11aGJyMTMtdjEtMC0NCj4gZDg5OThmYzY3MTdkQGludGVsLmNvbT9wYXJ0PTINCg==
