Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE369606A323
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 17:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fhm6/0gh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3937210E1A2;
	Sun, 29 Nov 2026 17:31:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 208AB10E16B;
 Sun, 29 Nov 2026 17:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1795973474; x=1827509474;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=eNIk5YdWmEokVyi5GLSKq2tnaKnMJQ8t3+1gLe3m3Ys=;
 b=fhm6/0ghhJ5986tsY9fK2D4lqD1yNWY49+rXUMZT0xeSsT4dI4vTi30v
 CfsCpV6LH1zP9Slm8l9H4v1uOtTolZyIDGrNrsrT9GmIuu5DiBuhkHKPI
 9WjTbYaegu3xX1ajG9u6DCb+5qdUZ+Mv9SywwvlIm2AvuHPT+CSX/M9Fy
 t6teCInNJRmNXhMyZ62UjovrIp6LuvtG7Ia4otOcHKVnSgowaD/GaDyax
 Ew9Gpv2+YEaKZ9jlOTaSDAJgSrKW7NQ7+jyL8vsQjbcVesh/F36B00P+W
 0PCiFH8ijQWCJ/MTE0FHTAKItcG57R4CYJTGKp83Ce5N8DF/+t87/SEsc w==;
X-CSE-ConnectionGUID: EbUaYUMXS36eajAgSLZf1A==
X-CSE-MsgGUID: OznShhTdRZmOx6JF6VZVrA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4794443"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4794443"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 09:31:13 -0800
X-CSE-ConnectionGUID: NkFUcED3QtqnMtDirRbfOA==
X-CSE-MsgGUID: /Ip7gYtERaWl/N/AWFuYAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; d="scan'208";a="12780252"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 09:31:13 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 09:31:12 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 29 Nov 2026 09:31:12 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.28) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 09:31:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OtEpNTdAuX5NP8/pYQJ1CSPCOLg4W9fVPTyGPsKZeDYDIB8Vroe0QwoUMqBfXdoqipVYKljjZBJchKTxgjhEA/QNw1lzkCwkFzYhD8AoYHAjm0I2kC8DQoIG1dHVp1ysvXm/nFoeV7P+NWsK5QuLqzGPWqq8wLc3hbqP3truZ8pbqixeYTwAh1OMrrH8KIvbiYH1W202pQkdAV9okwC6Zkig/VW2fLdhfBCNGmNSdB09iEoP/Glibzd93LclHSDOR2nFrq1wi4Halq33Ai1ZnofwwU4sQoDEVdlLeUnhd3v/YnLakTbKUgLDVrMCEU3aKORUkH3iYPJ27UdoyrHlGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E+OJ0DFU1OvRIaisd7IjAlwohZyMqHJk4SMhEffuOIg=;
 b=iZWJAvtpGy3iv5iyjnWV5pFnTNFNmxmmpI3XeSRAwUED3HSBnvfdzV7gKG2CXGO13nXPudmUYUbowoEF6WrfvVBHM5EJXhQ7AiwArSb1U5/+k5olJg5KpQRl4z2DBFbPdBKSSLJQ9Zz6dPeR0TQ8+PwZ7S3+k3Iq+gxYIC8U6I5k3IXDaL/6g6IiB4/tH5xJaEWpWimxrtM7lhCkuzsIp46tmCoL4LhT01u0u0GYVXFPPMHjam+RSSX+bx6CBg1zxuwTpwBK6OTfh2c4C6vJF6qk3K5els3aoE7i/8MV88IRjXfYutp7v8b0LL771oVIY2rEKYFdA8s9JW/Rtd/9eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f1e) by SA1PR11MB7086.namprd11.prod.outlook.com
 (2603:10b6:806:2b3::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 17:31:05 +0000
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c7e3:9c29:8c22:715d]) by DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c7e3:9c29:8c22:715d%8]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 17:31:04 +0000
From: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, Aravind
 Iddamsetty <aravind.iddamsetty@linux.intel.com>, "Ghimiray, Himal Prasad"
 <himal.prasad.ghimiray@intel.com>, "Tauro, Riana" <riana.tauro@intel.com>
Subject: RE: [PATCH v6 3/3] drm/xe: Expose retired VRAM pages via drm-ras
Thread-Topic: [PATCH v6 3/3] drm/xe: Expose retired VRAM pages via drm-ras
Thread-Index: AQHdfpumNnGEwfT7N0etxQpZdJCVVLdFTcFg
Date: Sun, 29 Nov 2026 17:31:04 +0000
Message-ID: <DM3PPF4C5964328CF63DEBBF5C3A834874B814F2@DM3PPF4C5964328.namprd11.prod.outlook.com>
References: <20261127181750.806528-5-rodrigo.vivi@intel.com>
 <20261127181750.806528-8-rodrigo.vivi@intel.com>
In-Reply-To: <20261127181750.806528-8-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF4C5964328:EE_|SA1PR11MB7086:EE_
x-ms-office365-filtering-correlation-id: ea7ad6b3-f62d-465e-3a52-08df4e3e8b98
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|10070799003|11063799006|4143699003|6133799003|261009220027099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|22082099003|18002099003|260925021311599003|260925022911599003|260925021911599003|56012099006|10067099003|261102123227099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|38070700021;
x-microsoft-antispam-message-info: F6XbYTP/UEbUL6A5YkhnzUZDWdqHMu3q3AWNK2cfOauhgKIZokT/0w/PEmVsbGQLPI4A/G08TLcUw1/TMH+UPmNnqe/86WvgdLmmqgpqRR/ocgCqIomGwfHm4OqlNOtPADHF9DSHAvIlWE/+yz7klbDd0EHDxf/1TdjEcWxefZt/moDrboPSvVuyy3UO+n3ut71HfWXtWYM+UhTDp9sQ/jhHiQV1slT1464SnLQNQ3F9W0RS7RuATr8JLYOlEoVRTc93+iKSeU/esOsh46+HcLDf/qSoU0jRQHirFEwIb3kAZ7lpKvww8OZ47LQ6JNYNJ1BWPYNZdpKXA41Iwy2G8CmC7Bs/+oYhNnGOXX62hMl2KI4aQwZptdSKrmobGFNPw8WtJDf8yhDnOCVxuOGi99J4+DBnhUzcUsCS5gyYSKFswcovt8d28H9QDf0B7XGg8FLI8sZhMoxaB+Y9nm8+jeUnKzVm9Bh/8fI7/9bEeDlW8vfZs4nRPLXSvOrWd1hvhNmhs6d6nmUsEkibZmDZZgrJ074I2D7AusjTdzv6LGwIgdsFX+oZJiTW1NnS26lfc9BTCs+7UrhlWtOxN00xyxZJibG92NwfL5Ho0QopcjI6T3sEEuA83eQsi+1oTXnkWEErnA/aWAey8UTv0lKhssAr3uB+IkAYQfWT3RMXIEDqOsZD75UQpTj008TO6CGbyR/duSQSzUQqHBq/byFyIeiEwg69NQrqAoQovqD4Jpk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PPF4C5964328.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10070799003)(11063799006)(4143699003)(6133799003)(261009220027099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?EwNbENrHK3y4hv8Ftw0agSHq71iD82RFMxlfpWbM2MXdbIRiWNdlHoR2aXUz?=
 =?us-ascii?Q?nMs5gPmTuMqM5MJzQgWT7lVer7QnjL2ik53QfFflLL1c0l76IAE2i7VO0Ja3?=
 =?us-ascii?Q?qWxf3mEoNexrSR7JUuK9fa03E3rGo0zedGYGUuxxwBMLZrrrlnh3ypRgRwA7?=
 =?us-ascii?Q?cy7wcNJIlPayzVjtAPeX77U4SAIiNYMbavIqfaofU1ZhPUDsTtS5Au0TBavx?=
 =?us-ascii?Q?/V5MWrshJld3hWPhAXMAMFBnpEnWrEbmoeVc+Y7oET1xSIerx5bjIaqHYH0/?=
 =?us-ascii?Q?bmXmmslus3I7sGqy92B+7oK9PTn60Hn1G8nMJyztjMG382s62SMXzmINQ0Nd?=
 =?us-ascii?Q?EgzQxWKO4ABi3IEEzxwnYfk6AXq/VZOq97fR555PaIBh4p73V0SiC2JljEPp?=
 =?us-ascii?Q?NiAkNdFPQ5eMb9vs2NK6qBzZW6LLu7plSVJ8l5F0hM3gXQW2mONRZPaDRKg7?=
 =?us-ascii?Q?zK0LhkW/vEqUvG+3N4ibxQzVI0Idd0GYs1+c7L0gLhTXK35tOmqSJ++6Lwm8?=
 =?us-ascii?Q?qtinNa4mKsVyZvJQi0SHGn1g4FiiQ8DidufF7yVlT/0Nyyaka4kFACC6CoKf?=
 =?us-ascii?Q?MgDDUNXhKyN88QjlMBFCNcLvvqswA7ycUKK6N/sjos3uIaRQq0LYlEe3Bo3t?=
 =?us-ascii?Q?YSNArOtN+59eQR0r38M6MutqY1OHYLiuDoTUmKQ3Q7RvP5NB1QAmShDFcbvs?=
 =?us-ascii?Q?Ur91vtzeYvEXxpLYfUj3i02Sc66dtl67R7KyEVefgzjni2zD7bAjxJV/iW6J?=
 =?us-ascii?Q?Evii+o0SKWSAvnfrvZ0IQjEPTSofvas/hxjl+kNJ1W3VbDuKrTYjvUDaJMUz?=
 =?us-ascii?Q?icTcwEgnklhBmRKe++Gg0rr6k4NpGd+nMJKZVx1gikpOU0qvMmW6c7l+n59h?=
 =?us-ascii?Q?V01tkv6WUN/mDITPp5/Eb1yCJITgEmoXOj5+GGaCA1VH1LpJoE0CH7EAWLi8?=
 =?us-ascii?Q?1I+1rDvBMxvxRvoygBBlEhiw4cWq1xdkYoYcAZd4q76HgTW0yjFdC7hQb8Cj?=
 =?us-ascii?Q?/OFHmYFlYuk7k1R7wUP32MrPj1FXYMYXK4R/8oe03ND6WFfVqgfG0fofJrX0?=
 =?us-ascii?Q?n46ej7djU6DwYaRIybXxQSMRctonH2D1yuib+Xz5OwDzOpUMZvXG9iQiu9te?=
 =?us-ascii?Q?WzyJpIoXZyX/gBxW1ir0lPIYEyjQUkhYQUZ0mXkSAOA1PAB3q2jMRPNkjA3/?=
 =?us-ascii?Q?nHWIK5G+em0P848rYq+K+bcvx+Mi0vN4ofL5R/mWjA6MHCIWXNtAc/q6T/rO?=
 =?us-ascii?Q?Wwm/8OLg2SyFzBINmcoCcRImgjH/AcGOO5lH9t6G9ySAHJL9qJEMiwG1M90U?=
 =?us-ascii?Q?EnQQ4Sp8kEqRiNlfSBw5bO5fNNZBlFDpfvbZlWGXcPvyVDHAVVb82JcbD55Q?=
 =?us-ascii?Q?6LzQc5lLh6vGgqii/ppiwXgatNNbvwTJY85mVwC1EuLJHsYFwKVsufbsywuv?=
 =?us-ascii?Q?25j/hw1GMnrTuKibdWxO9NBiX4Af+I6q2j1pI1wwsJlWJ8GH4ZCsdlD27B1A?=
 =?us-ascii?Q?xcxbRT0sFUaxChI5O9DHahEwnSlhHFvFGE91J1PbzQJL52dQ7t5IS0FmfAay?=
 =?us-ascii?Q?MkEQhsPY+16kDB1q9PzwNogeDnsGcqxvOqP+UE9rWmUsIQuQ2EvDjvSW7rxE?=
 =?us-ascii?Q?b5WNlqSdui7o3ablFynw5wB1fhe0IJorivJTJbtF8PS3jGrVZN6a+ypn7fxt?=
 =?us-ascii?Q?3dzIHPsX9lU0M/Cl9RYUNX4zL76OtWhM+Vmb1TcDgCSLDrnbUi7yJbvurFKY?=
 =?us-ascii?Q?gW6VMRAc0pjF4gKfFV11Oga1TP8Rmq1ABEoU3jQc6TZQXwOoNWaYAzSaf0sF?=
x-ms-exchange-antispam-messagedata-1: +6oPe9OSUN7hBA==
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: MB/yikYAQIV1ma/xlI4N3sc/Dwty5W0aDzZ/MUSw5y46IWAKrQQwtZNJ6m/OHFZJisHvDuYFk/qkqv8hipTHf2WZQeNnLuP9drwYoeok7ZvdGhtotmQ7UoER7HwZwoCIa1hcvgF7NW0G4vTlkYq9wP3w/zLdmw4Mg93pmkGDqiEZ1fe+In9dExK03KMby/8rtJK133Lv9qhkngTAFpNV3bYrs9woncnYzrnS1C/tgyYkGRBI9kDk1+0fEw+4LJ+CdQoS8VQXxKsKm3eu/Y2L9R+Eyn7Oh4kA2UZUNdUQpiEUKjECdEWXWscKmZtwj4nsS3icI6aXrVcT39RNJwMmaQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF4C5964328.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea7ad6b3-f62d-465e-3a52-08df4e3e8b98
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Nov 2026 17:31:04.6535 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8iT6Cy3pXJ2ye4Hgxt4/MgbO0YyA7yieeyNKwDCDBCQzFKblyD2PLZNGhLFQW5PubyedizJ6Hv53se6vAB21ewonOOmzl0rascgpDnUHaS0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB7086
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Vivi, Rodrigo <rodrigo.vivi@intel.com>
> Sent: 27 November 2026 23:48
> To: dri-devel@lists.freedesktop.org
> Cc: intel-xe@lists.freedesktop.org; Aravind Iddamsetty
> <aravind.iddamsetty@linux.intel.com>; Upadhyay, Tejas
> <tejas.upadhyay@intel.com>; Ghimiray, Himal Prasad
> <himal.prasad.ghimiray@intel.com>; Tauro, Riana <riana.tauro@intel.com>;
> Vivi, Rodrigo <rodrigo.vivi@intel.com>
> Subject: [PATCH v6 3/3] drm/xe: Expose retired VRAM pages via drm-ras
>=20
> From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>=20
> Retired VRAM pages are only visible through the vram_bad_pages debugfs fi=
le
> today. Register a drm-ras retired-pages node so userspace gets them, and =
the
> maximum number of pages that can be retired, through a stable interface.
>=20
> The snapshot of the dump is taken in one pass over the page lists of each
> VRAM manager, under its lock.
>=20
> v3 (Rodrigo+LLM):
>  - Use the drm-ras retired-pages node type, which replaces the nested
>    retired-resources layout (Jakub).
>  - Walk the lists under mgr->lock instead of RCU, which they are not
>    protected by, and stop reading the buddy blocks (Sashiko).
>  - Add a generation counter for interrupted dumps.
>  - Keep the vram_bad_pages debugfs file for now.
>  - Remove deprecated Assisted-by tag.
>=20
> v4 (Rodrigo+LLM):
>  - Register the node at the end of xe_ras_init(), once the retired page
>    lists are fetched. That point is only reached with a system
>    controller, which replaces the XE_CRESCENTISLAND check and keeps the
>    node off VFs (local Sashiko).
>  - Report the list generation also when no page is left (local Sashiko).
>=20
> v6 (Rodrigo+LLM):
>  - Add the pages to the drm-ras snapshot in one pass over the page
>    lists, instead of a walk per page, and drop the generation counter
>    (Riana).
>  - Do not read the pages of an unplugged device (Riana).
>  - Return -EINVAL when firmware reports no max pages (Riana).
>  - Do not register the node when page offlining is disabled, and do not
>    fail probe if the registration fails (Riana).
>=20
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Signed-off-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_drm_ras.c      | 78
> ++++++++++++++++++++++++++++
>  drivers/gpu/drm/xe/xe_drm_ras.h      |  1 +
>  drivers/gpu/drm/xe/xe_ras.c          |  2 +
>  drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 58 +++++++++++++++++++++
> drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |  2 +
>  5 files changed, 141 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_drm_ras.c
> b/drivers/gpu/drm/xe/xe_drm_ras.c index 86c589437a9f..7490281095ae
> 100644
> --- a/drivers/gpu/drm/xe/xe_drm_ras.c
> +++ b/drivers/gpu/drm/xe/xe_drm_ras.c
> @@ -13,6 +13,7 @@
>  #include "xe_device_types.h"
>  #include "xe_drm_ras.h"
>  #include "xe_ras.h"
> +#include "xe_ttm_vram_mgr.h"
>  #include "xe_wedge.h"
>=20
>  static const char * const error_components[] =3D
> DRM_XE_RAS_ERROR_COMPONENT_NAMES; @@ -272,6 +273,83 @@ static
> int register_nodes(struct xe_device *xe)
>  	return ret;
>  }
>=20
> +static int query_retired_pages(struct drm_ras_node *node, struct
> +drm_ras_retired_pages *list) {
> +	struct xe_device *xe =3D node->priv;
> +	int idx, ret;
> +
> +	if (!drm_dev_enter(&xe->drm, &idx))
> +		return -ENODEV;
> +
> +	ret =3D xe_ttm_vram_get_retired_pages(xe, list);
> +
> +	drm_dev_exit(idx);
> +
> +	return ret;
> +}
> +
> +static int query_retired_pages_info(struct drm_ras_node *node,
> +				    struct drm_ras_retired_pages_info *info) {
> +	struct xe_device *xe =3D node->priv;
> +	int idx, ret =3D 0;
> +
> +	if (!drm_dev_enter(&xe->drm, &idx))
> +		return -ENODEV;
> +
> +	info->max_pages =3D xe_ras_get_max_pages(xe);
> +	if (!info->max_pages)
> +		ret =3D -EINVAL;
> +
> +	drm_dev_exit(idx);
> +
> +	return ret;
> +}
> +
> +/**
> + * xe_drm_ras_register_retired_pages() - Register the retired VRAM
> +pages node
> + * @xe: xe device instance
> + *
> + * Called once the retired page lists are populated.
> + *
> + * Return: 0 on success, negative error code otherwise.
> + */
> +int xe_drm_ras_register_retired_pages(struct xe_device *xe) {
> +	struct pci_dev *pdev =3D to_pci_dev(xe->drm.dev);
> +	struct drm_ras_node *node;
> +	int ret;
> +
> +	if (!xe->info.has_drm_ras ||
> xe_ras_get_disable_vram_page_offline(xe))
> +		return 0;
> +
> +	node =3D drmm_kzalloc(&xe->drm, sizeof(*node), GFP_KERNEL);
> +	if (!node)
> +		return -ENOMEM;
> +
> +	node->device_name =3D kasprintf(GFP_KERNEL,
> "%04x:%02x:%02x.%d",
> +				      pci_domain_nr(pdev->bus), pdev->bus-
> >number,
> +				      PCI_SLOT(pdev->devfn), PCI_FUNC(pdev-
> >devfn));
> +	if (!node->device_name)
> +		return -ENOMEM;
> +
> +	node->node_name =3D "vram-retired-pages";
> +	node->type =3D DRM_RAS_NODE_TYPE_RETIRED_PAGES;
> +	node->query_retired_pages =3D query_retired_pages;
> +	node->query_retired_pages_info =3D query_retired_pages_info;
> +	node->priv =3D xe;
> +
> +	ret =3D drm_ras_node_register(node);
> +	if (ret) {
> +		drm_err(&xe->drm, "Failed to register DRM RAS retired pages
> node (%pe)\n",
> +			ERR_PTR(ret));
> +		cleanup_node_param(node);
> +		return ret;
> +	}
> +
> +	return drmm_add_action_or_reset(&xe->drm, cleanup_node, node); }
> +
>  /**
>   * xe_drm_ras_event() - Report drm-ras error event to userspace
>   * @xe: xe device structure
> diff --git a/drivers/gpu/drm/xe/xe_drm_ras.h
> b/drivers/gpu/drm/xe/xe_drm_ras.h index 723229b2cffb..a6fc2255986d
> 100644
> --- a/drivers/gpu/drm/xe/xe_drm_ras.h
> +++ b/drivers/gpu/drm/xe/xe_drm_ras.h
> @@ -13,6 +13,7 @@ struct xe_device;
>  	for (i =3D 0; i < DRM_XE_RAS_ERR_SEV_MAX; i++)
>=20
>  int xe_drm_ras_init(struct xe_device *xe);
> +int xe_drm_ras_register_retired_pages(struct xe_device *xe);
>  void xe_drm_ras_event(struct xe_device *xe, u32 component, u32 severity,
> u32 value);
>=20
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c in=
dex
> d14ee40d0440..39895f6a040c 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -1519,6 +1519,8 @@ int xe_ras_init(struct xe_device *xe)
>  	get_offline_list(xe);
>  	get_offline_queue(xe);
>=20
> +	xe_drm_ras_register_retired_pages(xe);
> +
>  	/*
>  	 * During probe, process and log any errors detected by firmware
> while the driver was not
>  	 * loaded. Critical errors such as Punit and CSC are reported through
> Pcode init failure, diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> index 36d47de8b11b..7658ce9f1bd9 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> @@ -10,6 +10,7 @@
>  #include <drm/drm_managed.h>
>  #include <drm/drm_drv.h>
>  #include <drm/drm_buddy.h>
> +#include <drm/drm_ras.h>
>  #include <uapi/drm/xe_drm.h>
>=20
>  #include <drm/ttm/ttm_placement.h>
> @@ -625,6 +626,63 @@ u64 xe_ttm_vram_get_avail(struct
> ttm_resource_manager *man)
>  	return avail;
>  }
>=20
> +/**
> + * xe_ttm_vram_get_retired_pages - Get a snapshot of the retired VRAM
> +pages
> + * @xe: xe device instance
> + * @list: drm-ras snapshot to add the retired pages to
> + *
> + * Return: 0 on success, negative error code otherwise.
> + */
> +int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct
> +drm_ras_retired_pages *list) {
> +	struct xe_ttm_vram_offline_resource *pos;
> +	struct drm_ras_retired_page page;
> +	struct xe_tile *tile;
> +	u8 id;
> +	int ret;
> +
> +	for_each_tile(tile, xe, id) {
> +		struct xe_vram_region *vr =3D tile->mem.vram;
> +		struct ttm_resource_manager *man;
> +		struct xe_ttm_vram_mgr *mgr;
> +
> +		man =3D ttm_manager_type(&xe->ttm, XE_PL_VRAM0 + id);
> +		if (!man || !vr)
> +			continue;
> +		mgr =3D to_xe_ttm_vram_mgr(man);
> +
> +		guard(mutex)(&mgr->lock);
> +
> +		list_for_each_entry(pos, &mgr->offlined_pages, offlined_link)
> {
> +			page =3D (struct drm_ras_retired_page) {
> +				.address =3D pos->addr + vr->dpa_base,

As per design doc, we were supposed to expose PFN. Are we good with this ch=
ange?

Apart from above comment, fetching stats of offlined and queued pages info =
and their status seems fine, LGTM,
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>

> +				.size =3D PAGE_SIZE,
> +				.status =3D
> DRM_RAS_RETIRED_PAGE_STATUS_RETIRED,
> +			};
> +
> +			ret =3D drm_ras_retired_pages_add(list, &page);
> +			if (ret)
> +				return ret;
> +		}
> +
> +		list_for_each_entry(pos, &mgr->queued_pages, queued_link)
> {
> +			page =3D (struct drm_ras_retired_page) {
> +				.address =3D pos->addr + vr->dpa_base,
> +				.size =3D PAGE_SIZE,
> +				.status =3D pos->status =3D=3D
> XE_PAGE_RESERVE_FAIL ?
> +
> DRM_RAS_RETIRED_PAGE_STATUS_FAILED :
> +
> DRM_RAS_RETIRED_PAGE_STATUS_PENDING,
> +			};
> +
> +			ret =3D drm_ras_retired_pages_add(list, &page);
> +			if (ret)
> +				return ret;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
>  static int xe_ttm_vram_purge_page(struct xe_device *xe, struct xe_bo *bo=
)  {
>  	u32 q_flag =3D DRM_XE_EXEC_QUEUE_BAN_REASON_PAGE_OFFLINE;
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> index d77f067d197b..7fdcd9836148 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> @@ -9,6 +9,7 @@
>  #include "xe_ttm_vram_mgr_types.h"
>=20
>  enum dma_data_direction;
> +struct drm_ras_retired_pages;
>  struct xe_device;
>  struct xe_tile;
>  struct xe_vram_region;
> @@ -33,6 +34,7 @@ void xe_ttm_vram_get_used(struct
> ttm_resource_manager *man,
>  			  u64 *used, u64 *used_visible);
>  int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr);  int
> xe_ttm_vram_inject_fault(struct xe_device *xe);
> +int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct
> +drm_ras_retired_pages *list);
>=20
>  static inline struct xe_ttm_vram_mgr_resource *
> to_xe_ttm_vram_mgr_resource(struct ttm_resource *res)
> --
> 2.56.0

