Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FBA606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dpAnOH1L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E903112CD4;
	Fri,  4 Dec 2026 07:42:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C42810E11B;
 Fri,  4 Dec 2026 07:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796370117; x=1827906117;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=RzAJyiadjmTKpwc8O/xOHF8AQTBZdUzDfllJm9KJMsM=;
 b=dpAnOH1LO69QdfQJPiwUazE1QYL/yd7UIUU8qq2TypSQ+Ldq/allS277
 9q9r7pZ5ARFWtiDK5gwMwDzAJ4m0VuzgSiOf8L/Y1f1UWrdrS7GI1dEfQ
 Uvi5wpRqubYqjrZMbrLTLhbu7AQMV94whitqn2S6DvJhmcuwQU80hVi+v
 wvdVslx8/EQ7qAbasfRKQla8xlizuDpcetEUs4JFyv28U2cPRrat+NG2i
 Jwqk+atUm9TtdZ601lRTs0LXcfoTCsqzgX/JyJeX6EIQ9YdEXB6i7KZx1
 eKvhq5t/nVc+/8h9AxrSBNDDKUll4YWXtCMJaGVfFaH8sbXgVTJ4m+hsk A==;
X-CSE-ConnectionGUID: U3wvVdkxRQSfrRJ+JwVr3w==
X-CSE-MsgGUID: wJcB8Cy0R/CsCkZVZx5HlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5207730"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5207730"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 23:41:56 -0800
X-CSE-ConnectionGUID: XZCeoBV0Qbe4PaGtYGxYPg==
X-CSE-MsgGUID: DrciB6zaTDC3YxOSbcz9XQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15987002"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 23:41:55 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 23:41:54 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 23:41:54 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.54) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 23:41:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pPad+6tCrNCqXdDtUawfNfqgJMzNPLP34p7zH5eVoF1pTqJ4nQtxIJ9KFopfumA1eceIusIMNhkcMpM+yEMBpoeOMwhnMJm2zftzJWncgMhCQInQ13pfrXUtJn+WfmzylluUzerZjaJPbvieCApM8+4FYreuSIwDjtQRlNzfYMUOFsWqt/0c/TWh4QcuEVtBQx/5yUuwbVxgZtxzAVlV6D9Krk7+5Q9Ck1mKyXY2l+Km30LGyfh2x74By4b55w5HCeeNHKCG7aMgEqGRV6yF9onX+ZwgFznqWXLLPWps2FMIYoFXDMrGFHiGwMIyiozrB2WbrBaavXItH5JneoKL/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RzAJyiadjmTKpwc8O/xOHF8AQTBZdUzDfllJm9KJMsM=;
 b=fVbNU0wAgZOUfyNvJH2TeWU3Z4KjkTf7pMFB2tBtr5MmkGmXQA7dtDZAwvi+UEagtkeasASgQG3sa745hrNLMroO4YjgG6VIS5MAEkcu7ajMkS3URtJhhpBxiX4oDHQ2IhIa5EGj8SxH7aZ6TiLzuOwKjCsraJ/zZ302vLBdO87uvltkiilM7JUL5G7YKSovMA6rezvMN7f6AWO/Onb98Cpc/1GVl/CGPC5PidhwlSgZ8EdDcc6YeslHOA4qQpoe/3VHBCH517t1RoTsIh2FPqhAuAWhXoBIvR0yZFqD0aqW0C6Z6L3jaQCtjMh8LO4Isqthfx04FviT2wZDLmDxhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BL1PR11MB5383.namprd11.prod.outlook.com (2603:10b6:208:318::20)
 by SA0PR11MB4541.namprd11.prod.outlook.com (2603:10b6:806:94::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 07:41:51 +0000
Received: from BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1]) by BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1%7]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 07:41:50 +0000
From: "Shankar, Uma" <uma.shankar@intel.com>
To: "Nikula, Jani" <jani.nikula@intel.com>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "Linus
 Torvalds" <torvalds@linux-foundation.org>, Dave Airlie <airlied@redhat.com>,
 Simona Vetter <simona.vetter@ffwll.ch>, Joonas Lahtinen
 <joonas.lahtinen@linux.intel.com>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, "Brost, Matthew"
 <matthew.brost@intel.com>, Maxime Ripard <mripard@kernel.org>,
 =?utf-8?B?VGhvbWFzIEhlbGxzdHLDtm0=?= <thomas.hellstrom@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>
Subject: RE: [PATCH 1/2] MAINTAINERS: Change drm/i915 and Intel display
 maintainership
Thread-Topic: [PATCH 1/2] MAINTAINERS: Change drm/i915 and Intel display
 maintainership
Thread-Index: AQHdg2abhFvTnPOUK0yhzJNr6C8vpbdMfh6A
Date: Fri, 4 Dec 2026 07:41:50 +0000
Message-ID: <BL1PR11MB5383C45EE1F4057C53C07426F44A2@BL1PR11MB5383.namprd11.prod.outlook.com>
References: <20261203204011.28738-1-jani.nikula@intel.com>
In-Reply-To: <20261203204011.28738-1-jani.nikula@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5383:EE_|SA0PR11MB4541:EE_
x-ms-office365-filtering-correlation-id: db384b50-08c9-4f6a-3353-08df51da0f27
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|7416014|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261102123227099003|261021123027099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261009221227099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info: VQGkGIqTSM0PywDbIMfUoikIaaJkxAN8+90djS4+WFc7Cl385vSG/mlNmJBkQtxa6EJXR7g6Yf4ILjn5fBfzwFQvdFuL03EpQxrCCyriFh5BndyFgk5ic/cXccolMTiMLke7qqSt2I9eZ+W8UmESTKcavCLpOxLTf1HLya+q2aKO4mqKGiO0jgdfmobG+iEs6eoLT0fDSgZVo5I7Zv+qPrcpFFy/MRrYqr6hRN2+JddOcH1vKloB+RGSexHwpmnB2YkH3+RkSVMj1KVuGKmkQXKwqHnt9RD5e9rEhwlVXYuW/pZXyaerqjxINmcpjbd+aJZnWlGPaKoibr/WhMrjjKf+k7xhpj+TOn3CSZgbvvT4mEq7aya+FPNosxkwk/Pbcj34ySS51oVxIM/WoJFq3lGgoCyctXeAKsqwVYQnKZ2AdOF/5SLz/MhpnJfi/F6crasrGEdSCvWv1i5xWx9az4i/d1tMF9l1nXsR6TxULtkzwQyDO2WE/qb26/U4kSMKUlkbYabUcHMMdT9gkAh+vMJdjAeACbbWguZ71p5TVF99AAh00hWCHn7i65DujV5XZb9Hf8iZce3VEsd/o6lrH+V0AjoaOmVTouytuAsGIz2bN3Xmd8UoTOoF3sRG/tQLudwSRH0+VuMGqNCHu+azPKGG+URW4GFj8J8Cz/PIjyvIh2XjcdQw3DJGb5kzKrxL
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR11MB5383.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261009221227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?d3JiNHZibytZUmhEZ3hDL3FDaFB3RS92WFNPNFEwcWszM0tjMjBBVXJRWkJu?=
 =?utf-8?B?clVtS0lVRUZpM3ZuMzNYaEFNejljdG0xanp1OWhGY25ndDBOcTlHRW9YaUJ2?=
 =?utf-8?B?Nyt2VGVaVGxuelhVWnFoQVRGeGZhTzZINERZVmE0Y2dvblB4Mms3L3ZpWi9J?=
 =?utf-8?B?TlZETkt5Q2VhdGlaaFpSc2dEbVczYlFWVWlpMWNLaHBYTnJKV3ZtTWQ3dGhp?=
 =?utf-8?B?UmdsVzhMaWU3T1M4cUZwVkNZNlZwVkRuaDlzaEpjUW5NUm5scmVIYmpXa0Jw?=
 =?utf-8?B?c0dnaGlYeForeENIbmJhbXIybEVUSHI0bmUydFJ2Wkk1bVZlRmp3alRSUTQ4?=
 =?utf-8?B?UEtnNTRmZTIydXU5NXkwOXFXSXpYS3J5bnJhbU1VTlA5N2dWVTB0cDhhT3RM?=
 =?utf-8?B?UzZRNmlZdUQ4Ym5SZ1dDbUVmWmY1TXJkQ0RqY3NEd1pDaDA4THVWdEJTMzRl?=
 =?utf-8?B?SmhUVlFZeUZkMzd2bFduYkZhMS9ncXJpc2R0ekpUUENFeS9GSXBaViswV0hl?=
 =?utf-8?B?QlhZTHpvYWZEam5ralBMdG94NU12c0Jna1d6NmZvdDJlREhpOCsyRTlVRWFh?=
 =?utf-8?B?dGVYTXEzWTBzRCtVQ3NOV0NsaFFmc0RwNXFVRk1SMjE5R0F6TG5yVE1hWUN4?=
 =?utf-8?B?dFVLTmxDUGRjS01RQmFxUHBYZGdpb21GcEpWTWN0cTIreVhIOHJqeVRlZDlE?=
 =?utf-8?B?a0wwZjlFTGpjb2VmR2NNcWpnbEFSV1ZKTmZicGhkZVR4VGI5Tm9Ob2xRTVFW?=
 =?utf-8?B?OXJlQTEvTFVnbDRxY3JLczRIM0N3b2lsY3phOGtHZDg4a3ZiVUppN1UzVG1n?=
 =?utf-8?B?YU5Bb2lFQThBM1JWQkpKMG9KU2ovQzdFaHVpb0NzS0FSeVYvOG1vSjlCQnZp?=
 =?utf-8?B?UXFHWXNJbWhBZVcwdkVMMDNEYnlvNXl1Mm9DeUE0L0w4ckJNN3hncE15T250?=
 =?utf-8?B?UEw0cmh0dVhLNGRKNFZpWitRVGc4QmpRNnhCWkpUT0hhK1VkNHdHWk9Ja05y?=
 =?utf-8?B?OE84bjc5emZ0UHM0bm15T2RTejJ5VWRYL0crL3NEMjAxZHpLaXNrR1pMOW5S?=
 =?utf-8?B?MjZXeTRWNzVqRGdkUzQyVUxPQjdaakFLVXNrL3BuZUtCd1Y1NFQvRHdjYnVy?=
 =?utf-8?B?dm1WMEMvNmZTOXk4NTVtcjd6azBFSFpDZVVoNVdYNkJ6aitvSGdocXcxUWpa?=
 =?utf-8?B?WGtjYk96VitGUjAreGJPN0JzRjhVakJuOExJM3RIc1hMOXdQM0pMWHJuRWpP?=
 =?utf-8?B?VXRmNDk1QVI5QUtvNHhVVHFieGhDTFN0UU83Z0tXODhnak9tbkJzNGdjdkp6?=
 =?utf-8?B?VTBNZkl4VFMxeUk4Zk9HbjlpbkxTaGhLRDVEWHlRTUVFZXloYVhmNzE0N0FM?=
 =?utf-8?B?UnJVS0NBOFdjYWtnMk9JcCtTQnFtLzI2ZTAyNFZVZnZuQzVwNkpJVVE1TGl0?=
 =?utf-8?B?UGZtQ2h5a1lWUFFZeFFLOGdBeEJIUERLWEdiQ08wVDR1WXNQaTdvREF2NXJ5?=
 =?utf-8?B?cjVoMmc3L3UrM0tvTnF5NXBhSXk1dnY4Z3liS0wvV05pUUNjTGdReDltUHB3?=
 =?utf-8?B?S1YvN2ZNdmZFZmJZRFhGdE0xVlcrbGxhc1BjaG9MQU1BRVdwSHFoQVA4Z2hh?=
 =?utf-8?B?VFM4dXJPOURvNVNjMjIwY1B2Y0lXS3VTcjhXck5LZTFiN0NYSURKS3VrNUEz?=
 =?utf-8?B?bm82bjIyMnBBTFZaM3NIZDFJUnNKMWlOY1VyMGU2TEV0SnBtMHkray9RS2VJ?=
 =?utf-8?B?aFoyTEN3R1o3RGk1ejJHWU1vellnVkQ2a3NwaUZIbkxVU1VndTdRNmlLUXdx?=
 =?utf-8?B?QXMyQzV1eHFNTDVqTGFHb0ptY296U2xrbVNzSlh1ZUd2c2RLQnNrUTRCK2tX?=
 =?utf-8?B?d1pEMC9IMFNlWlJRdGFtZ296WngzTG1QVnd4RjFsMUlwa1ZXREE5SzNOcW9L?=
 =?utf-8?B?QkE1SDFwdWlvREFBTld2R3hYQ1Faa2NPWVF5ZDlxRU0wZk5nVjc4dzZxeVJz?=
 =?utf-8?B?RndKVnduSnJiK3EyV2lVK2hsL3YxdDg2ei96djB3TEVaLzU3Vjg1Sy9IL09y?=
 =?utf-8?B?ZFBrTUptVE56NUF6SndUZzFEK2NaY2Q4Nlh5bUhXTDhJbmdzdk5BN0t4c3Jx?=
 =?utf-8?B?SWRWZDNpNXM2K3dnaFV4TkpObUdsbXJOQVJkT0NkRHAySlhHZnIyVHZvZDZa?=
 =?utf-8?B?SVZmRmNNa1d5ZVh3dnVpd1Q2aWZIWWRvVkYxK0RvdHZGSFREdWMvV0tXVG41?=
 =?utf-8?B?RGUzMmFrOUM3NnNjNzBnMHFxWkRBc05ubE80YjZtUDVJRGZ0Vk5BRHVMR1c0?=
 =?utf-8?Q?XxWKsogWmpH0RRWJP+?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: kc2Zuqzg5BJihlP2KCl9xH6qRqQx8K8VRrhXiJ/cGG+oTx2wm96NjECIMMCM7BfyjsPK5DMbZgLdIgwu4srM+nhX02KukoYF9u12ADq+NDV1+3cuZsNBwtBOSu9/J4wBONF6xfxvcaJXMjya5gVLW/vIGXq2TPoNgnOmZ6AJF/WATvn1lQ6EEnTnpKfmCTKjEp+kVwZwAw4sta8gaPCSzfbZOlRPYqXKH4QF980OfCB6tc6U+BQIFkAlct/X5hxAL13X3H46mBWRlIBO7TB/pJVD+ohAXRFvTu9WfqXdqDeaaOwN5IekaswfD9eJE2TAjlZNgKhfNNvUBu18gdxCbw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5383.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db384b50-08c9-4f6a-3353-08df51da0f27
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 07:41:50.8426 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kpc2zNQrOHY3KPCc9vZiJqCeqz+qfdQYGSaB4LgQd+t69joaRHBYTWQFedbcUojoWbBoSF8D3KDI7J3DQoxT0A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4541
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTmlrdWxhLCBKYW5pIDxq
YW5pLm5pa3VsYUBpbnRlbC5jb20+DQo+IFNlbnQ6IEZyaWRheSwgRGVjZW1iZXIgNCwgMjAyNiAy
OjEwIEFNDQo+IFRvOiBpbnRlbC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBpbnRlbC14ZUBs
aXN0cy5mcmVlZGVza3RvcC5vcmc7IGRyaS0NCj4gZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3Jn
DQo+IENjOiBsaW51eC1rZXJuZWxAdmdlci5rZXJuZWwub3JnOyBOaWt1bGEsIEphbmkgPGphbmku
bmlrdWxhQGludGVsLmNvbT47IExpbnVzDQo+IFRvcnZhbGRzIDx0b3J2YWxkc0BsaW51eC1mb3Vu
ZGF0aW9uLm9yZz47IFNoYW5rYXIsIFVtYQ0KPiA8dW1hLnNoYW5rYXJAaW50ZWwuY29tPjsgRGF2
ZSBBaXJsaWUgPGFpcmxpZWRAcmVkaGF0LmNvbT47IFNpbW9uYSBWZXR0ZXINCj4gPHNpbW9uYS52
ZXR0ZXJAZmZ3bGwuY2g+OyBKb29uYXMgTGFodGluZW4gPGpvb25hcy5sYWh0aW5lbkBsaW51eC5p
bnRlbC5jb20+Ow0KPiBWaXZpLCBSb2RyaWdvIDxyb2RyaWdvLnZpdmlAaW50ZWwuY29tPjsgVHZy
dGtvIFVyc3VsaW4gPHR1cnN1bGluQHVyc3VsaW4ubmV0PjsNCj4gTWFhcnRlbiBMYW5raG9yc3Qg
PG1hYXJ0ZW4ubGFua2hvcnN0QGxpbnV4LmludGVsLmNvbT47IEJyb3N0LCBNYXR0aGV3DQo+IDxt
YXR0aGV3LmJyb3N0QGludGVsLmNvbT47IE1heGltZSBSaXBhcmQgPG1yaXBhcmRAa2VybmVsLm9y
Zz47IFRob21hcw0KPiBIZWxsc3Ryw7ZtIDx0aG9tYXMuaGVsbHN0cm9tQGxpbnV4LmludGVsLmNv
bT47IFRob21hcyBaaW1tZXJtYW5uDQo+IDx0emltbWVybWFubkBzdXNlLmRlPg0KPiBTdWJqZWN0
OiBbUEFUQ0ggMS8yXSBNQUlOVEFJTkVSUzogQ2hhbmdlIGRybS9pOTE1IGFuZCBJbnRlbCBkaXNw
bGF5DQo+IG1haW50YWluZXJzaGlwDQo+IA0KPiBUbyBicmVhayBwYXR0ZXJucywgeW91IGhhdmUg
dG8gYnJlYWsgcGF0dGVybnMuDQo+IA0KPiBBZnRlciAxMisgeWVhcnMgb2YgZHJtL2k5MTUgbWFp
bnRhaW5lcnNoaXAsIGl0J3MgdGltZSB0byBtb3ZlIG9uLg0KDQpUaGFua3MgSmFuaSBmb3IgYWxs
IHRoZSBjb250cmlidXRpb25zIGFzIG1haW50YWluZXIgYW5kIGd1aWRlIHRvIEludGVsIHRlYW0N
CmFuZCB0aGUgY29tbXVuaXR5IGluIGdlbmVyYWwuIEJpZyBzaG9lcyB0byBmaWxsLCB3aWxsIHRy
eSB0byBrZWVwIHVwIHRoZSBzdGFuZGFyZHMNCnlvdSBoYXZlIHNldC4NCg0KVGhhbmtzICYgUmVn
YXJkcywNClVtYSBTaGFua2FyDQoNCj4gSmFuaSBvdXQsIFVtYSBpbi4NCj4gDQo+IEZpeGVzOiA0
N2Y5NTY0NzdkYzYgKCJNQUlOVEFJTkVSUzogVXBkYXRlcyBmb3IgZHJtL2k5MTUiKQ0KPiBDYzog
TGludXMgVG9ydmFsZHMgPHRvcnZhbGRzQGxpbnV4LWZvdW5kYXRpb24ub3JnPg0KPiBDYzogVW1h
IFNoYW5rYXIgPHVtYS5zaGFua2FyQGludGVsLmNvbT4NCj4gQWNrZWQtYnk6IERhdmUgQWlybGll
IDxhaXJsaWVkQHJlZGhhdC5jb20+DQo+IEFja2VkLWJ5OiBTaW1vbmEgVmV0dGVyIDxzaW1vbmEu
dmV0dGVyQGZmd2xsLmNoPg0KPiBBY2tlZC1ieTogSm9vbmFzIExhaHRpbmVuIDxqb29uYXMubGFo
dGluZW5AbGludXguaW50ZWwuY29tPg0KPiBBY2tlZC1ieTogUm9kcmlnbyBWaXZpIDxyb2RyaWdv
LnZpdmlAaW50ZWwuY29tPg0KPiBBY2tlZC1ieTogVHZydGtvIFVyc3VsaW4gPHR1cnN1bGluQHVy
c3VsaW4ubmV0Pg0KPiBTaWduZWQtb2ZmLWJ5OiBKYW5pIE5pa3VsYSA8amFuaS5uaWt1bGFAaW50
ZWwuY29tPg0KPiANCj4gLS0tDQo+IA0KPiBDYzogTWFhcnRlbiBMYW5raG9yc3QgPG1hYXJ0ZW4u
bGFua2hvcnN0QGxpbnV4LmludGVsLmNvbT4NCj4gQ2M6IE1hdHRoZXcgQnJvc3QgPG1hdHRoZXcu
YnJvc3RAaW50ZWwuY29tPg0KPiBDYzogTWF4aW1lIFJpcGFyZCA8bXJpcGFyZEBrZXJuZWwub3Jn
Pg0KPiBDYzogVGhvbWFzIEhlbGxzdHLDtm0gPHRob21hcy5oZWxsc3Ryb21AbGludXguaW50ZWwu
Y29tPg0KPiBDYzogVGhvbWFzIFppbW1lcm1hbm4gPHR6aW1tZXJtYW5uQHN1c2UuZGU+DQo+IC0t
LQ0KPiAgTUFJTlRBSU5FUlMgfCA0ICsrLS0NCj4gIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlv
bnMoKyksIDIgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvTUFJTlRBSU5FUlMgYi9N
QUlOVEFJTkVSUw0KPiBpbmRleCBlYjQ0MWYyYTM3MWEuLjk0MWU2NDAxOGQzYiAxMDA2NDQNCj4g
LS0tIGEvTUFJTlRBSU5FUlMNCj4gKysrIGIvTUFJTlRBSU5FUlMNCj4gQEAgLTEzMzgxLDggKzEz
MzgxLDggQEAgRjoJZHJpdmVycy9tdGQvZGV2aWNlcy9tdGRfaW50ZWxfZGcuYw0KPiAgRjoJaW5j
bHVkZS9saW51eC9pbnRlbF9kZ19udm1fYXV4LmgNCj4gDQo+ICBJTlRFTCBEUk0gRElTUExBWSBG
T1IgWEUgQU5EIEk5MTUgRFJJVkVSUw0KPiAtTToJSmFuaSBOaWt1bGEgPGphbmkubmlrdWxhQGxp
bnV4LmludGVsLmNvbT4NCj4gIE06CVJvZHJpZ28gVml2aSA8cm9kcmlnby52aXZpQGludGVsLmNv
bT4NCj4gK006CVVtYSBTaGFua2FyIDx1bWEuc2hhbmthckBpbnRlbC5jb20+DQo+ICBMOglpbnRl
bC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+ICBMOglpbnRlbC14ZUBsaXN0cy5mcmVlZGVz
a3RvcC5vcmcNCj4gIFM6CVN1cHBvcnRlZA0KPiBAQCAtMTMzOTIsMTAgKzEzMzkyLDEwIEBAIEY6
CWRyaXZlcnMvZ3B1L2RybS94ZS9jb21wYXQtaTkxNS1oZWFkZXJzDQo+ICBGOglpbmNsdWRlL2Ry
bS9pbnRlbC8NCj4gDQo+ICBJTlRFTCBEUk0gSTkxNSBEUklWRVIgKE1ldGVvciBMYWtlLCBERzIg
YW5kIG9sZGVyIGV4Y2x1ZGluZyBQb3Vsc2JvLA0KPiBNb29yZXN0b3duIGFuZCBkZXJpdmF0aXZl
KQ0KPiAtTToJSmFuaSBOaWt1bGEgPGphbmkubmlrdWxhQGxpbnV4LmludGVsLmNvbT4NCj4gIE06
CUpvb25hcyBMYWh0aW5lbiA8am9vbmFzLmxhaHRpbmVuQGxpbnV4LmludGVsLmNvbT4NCj4gIE06
CVJvZHJpZ28gVml2aSA8cm9kcmlnby52aXZpQGludGVsLmNvbT4NCj4gIE06CVR2cnRrbyBVcnN1
bGluIDx0dXJzdWxpbkB1cnN1bGluLm5ldD4NCj4gK006CVVtYSBTaGFua2FyIDx1bWEuc2hhbmth
ckBpbnRlbC5jb20+DQo+ICBMOglpbnRlbC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+ICBT
OglTdXBwb3J0ZWQNCj4gIFc6CWh0dHBzOi8vZHJtLnBhZ2VzLmZyZWVkZXNrdG9wLm9yZy9pbnRl
bC1kb2NzLw0KPiAtLQ0KPiAyLjQ3LjMNCg0K
