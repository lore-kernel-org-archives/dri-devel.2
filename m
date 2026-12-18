Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFAE606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P17WETHi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35BF210EB78;
	Fri, 18 Dec 2026 23:20:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A50E210E19D;
 Fri, 18 Dec 2026 23:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797635997; x=1829171997;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=fmsArzzcl8D6xN783DJJ7wUICwrjQ0khb1ZsbZ9XSj0=;
 b=P17WETHiF9zfO//85aVCNM/mh9YzrI1axU0FxX4ae87zQ0EZV5XRFZxt
 58jsk5GvFIgAyEp1aZHWwp5AeB8b0P3x7ixAYv60EoEtUvLiHsN4Ds+hW
 RVKo4D42MigeQVa7HOXdXUyeNyffn50sSb06onAPrB2yZLbbkSOB4ivK0
 AcmYtp4CD1WsYDjBXLd3E3BS4Amsr9+WLcLuAgfOo+AYbvLwEcGclB+DY
 fgIwjLiSBAG8A61q7HQtlnuKHN1wCJiZpLugU7TsJvicApQVNPDqJ1dDp
 QasXSXK62UhqmtMsGndeTI0hPB5hC+BVaQew0MdvDTS4hDNVPLBufjkpl Q==;
X-CSE-ConnectionGUID: JOuufQq0SMK56QieUoqAYA==
X-CSE-MsgGUID: KBoHoaciTiWJ9nSmbDuRRw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6803919"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6803919"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 15:19:56 -0800
X-CSE-ConnectionGUID: ENvHrBRDQsuhog87+nS7gA==
X-CSE-MsgGUID: KKdw/G7LTwuW9gOL7PjQDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="20114378"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 15:19:56 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 15:19:55 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 15:19:55 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.15) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 15:19:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D8YiqqLwV5Lq6zn6wUbrub5sBlYXfX8knmfj7RWq1YQhp5KwUs8TVjFwYfM+HczOpKVaqELwVzv1Y4nDAbXRkBsMRbuVqIhx7agvtku8DL4OUTkFuVnV318erkyMgcAgdaPTJ0B4qec900f5hY02ntx6ZTO7sGysVrLWB71yiCJMLI0YA6nIlM7+c4GFwQ4AMBJmtXF74creLRSD8nufgm6m8eO5OUH95lV/xKF9u2OzRaJpyzfy6HwdU/hqn8x/h4w5pWtool6cpNbBWtLmALigrL1reS0xDRLg8Iwu3pLwMhcGxhtNMlM9hfUclKqfL3IaGuxbELO0WUcyTjZDMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fmsArzzcl8D6xN783DJJ7wUICwrjQ0khb1ZsbZ9XSj0=;
 b=S1UNcjphNb57h9IasDcshE30NOxSimQ5q7kweePDfhvZZequUBzkKtLXm0aHIfXzJz881FM2ncrZ9eN5QX2EvpfkkfUYKpzF8X11NayFGgbwqf1V5wlBbIR7ipWIgjg0ZiM8RuxkS5rt1skusAM0wsFuA+sCAg4QB0rMccXRN5oiq4GWufFATMSPFO++CzDIadNUUxQ4N4F8IQGU556nN0fogUbIsXPfcFXWFq9ZOmqq/v1AI7YSfdFLIvYxMU9dpY3O9iy8tHQlBg05w4hzL4tbDkUEG+5etJQMKOI4r2hRswOGjORgdwlKqEHQTKzWTtfR1ycPnCA8JMyk5Jx9Mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by BL3PR11MB6460.namprd11.prod.outlook.com (2603:10b6:208:3bf::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 23:19:51 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 23:19:51 +0000
Date: Fri, 18 Dec 2026 15:19:49 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: "Zhang, Baoli" <baoli.zhang@linux.intel.com>
CC: <intel-xe@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <thomas.hellstrom@linux.intel.com>, <rodrigo.vivi@intel.com>,
 <himal.prasad.ghimiray@intel.com>, <arvind.yadav@intel.com>,
 <matthew.auld@intel.com>, <airlied@gmail.com>, <simona@ffwll.ch>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH] drm/xe: Fix NULL sg table dereference when binding a
 DONTNEED VMA
Message-ID: <ayW/lZRhpux6laKY@gsse-cloud1.jf.intel.com>
References: <20261217013224.2207406-1-baoli.zhang@linux.intel.com>
 <ayR/mkc7vzeVtx61@gsse-cloud1.jf.intel.com>
 <1895b8c5-263f-4ce0-aa92-41316e840a90@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1895b8c5-263f-4ce0-aa92-41316e840a90@linux.intel.com>
X-ClientProxiedBy: MW4PR03CA0249.namprd03.prod.outlook.com
 (2603:10b6:303:b4::14) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|BL3PR11MB6460:EE_
X-MS-Office365-Filtering-Correlation-Id: d20d1622-2d19-46e5-0f25-08df5d5d6aae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261021135927099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|6133799003|56012099006|5023799004|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: JkXv5rd3cy+TdLGCVsBTA0emJaIbIhqEpYm76Sf/dj9Ca5DoqSeDsmraU5HPKiHZPm65Zmsa3Y/Y0P+1FmT1d9Xn4IBn9Lvue/a56p+AZaQo6LekWXtt291vOTHFd7jZtZaXPBn7l2q8NK1KDCJeNRopDFT/TGDCX7/j4McVNUzmV1Ry6MZGX8qu79zSS+Gn+EqR3adoCaySGWT9oiRdv4x/KIDxceHns8A1bLauFJarEfVvqgwGIrmyEHu8N+HgjSrpwW9D6PU47SVtUOfB8HbcRGnzES5f2MUc4b/tpm/WmNcKQDmvx6BzejroqoZI0jJFBjO+amIFwqBSdGjZvLDlTFO8/VpD0bbYiuZWGY3LTOnHtHplLjqzvXd0AW7VLTBnztRqLwdppNJTX63QBbnZlgWrsW4jtG/nxgLSvgzL/btzCk97b26+9TnDsPPhN04403j88eGkLK3guDzeFlV/1zeozVtRiuQHeBwOvL7NXhcDowNwlwv1HPjktdUq22eUGikposxqtK6yMFwhBCZoW0g1jBQuxc3kneJ2XjRfL+pzHmZqngOQDoqKS91ftfUoBa+bPCSRMZPi4w5s193WPCR3bs6heyAmcYg0U9WomXWZ3Q6+dIX84pKcpxRg0QE1LCxOJnjHP5nSmaLT0rpzoikLiR8PpCjbXDBeoS4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021135927099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(6133799003)(56012099006)(5023799004)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QlE4a2JoVkxhN3FoMk0yVFRvTzUrMkQ0QWw4YXVURUZubEduNkFucXlFYVhn?=
 =?utf-8?B?b0loeGhFQWJaR2d6SGQ3aXZSZWJCTTB6OElRbk9Ea0Q1VXRQOExlbWtZQnZJ?=
 =?utf-8?B?TEk1WTZpajh2dTMrR3o4QThhT2ZMdTltbHEyN3JYMGVnSHVQbHNiWmZYTTM0?=
 =?utf-8?B?ZFlxTDFkYTVHVzB5eEFtZVZaWE9Ed2xtWVVKZ0U1ZVZTcHYyamRhTmt6ZGJ2?=
 =?utf-8?B?eHAyTEQxRi9CMzNob3lJY2lwdUM0YTRRNjJlcWJLOSs3aEozbncxT3BJem9q?=
 =?utf-8?B?U2Uwb1NXOEFCSmtDazg0bW9aa2tMNTRBKytncFcwc01KdHYzeFJMdmV1UU9W?=
 =?utf-8?B?M3NqZEpoR2tPUlU1NmxKZ1pRTVdvVVp4M3VEc05vZU5semQ5cGRTYW1sTEJD?=
 =?utf-8?B?N21iUVJ4OEFrU1M1Z0JEZ2tPTjRCOFV4ellZK0p6RSs2eTc0U1VtbVM2RENE?=
 =?utf-8?B?ZWdEWDgxMU9LNGphcVEzUUthZ1VSOUJRd1Y5TFFSdUNmaURDL2g4R2h1bXdh?=
 =?utf-8?B?VjBUR0FPMjJsY0ROVEFPZnh1WVVVWitvRlZuZjhLL2huVElrQ0pRNENkbkIx?=
 =?utf-8?B?Y0VmM0hJcmVISUxHeUcxakg4dnJWUGkzZHVWNmo3N1hNazJHMjIzVnQ0WWhZ?=
 =?utf-8?B?OGpPZmR2aWVWSFVCTFpjaEVHWGxnaTlrZUxneUFxYmhuSHpzcHArWjI1MEd1?=
 =?utf-8?B?bm50Q01aNmI3b1ZqSTZsWWVIUmZ0L0drNFQ4emN4WlNxcWJRZG5mQXlQMjgv?=
 =?utf-8?B?MFQvYW1YQkxOb1UyRFZFNXIxR1BkczB4S1lmTkgzWmRDWXVRUyttRGRtUXN5?=
 =?utf-8?B?UG12bjlCcmZwWi9XWTZKV2FTelMyVzZmbW1MeUFiMG9xQTRmeVJOeURHMER2?=
 =?utf-8?B?TWVITHduYXl3b0xXd1crbml0RFNHT2JKL2xKQ2hSaTdGcHpmWHdMS3BJZkww?=
 =?utf-8?B?MXlXSWVUd0djYTlVamQ0d2o2WHM5UWZEOGo4a2dQVkVZbkNRcmVCUFRFT1Er?=
 =?utf-8?B?cU1jTlhKeUVPL3ZYUkJUWkE3RFJzcXBiUERFOUplL21kUGloUlYrR1Y5OWZM?=
 =?utf-8?B?LzVZRjk1SUdpaEcxelAySlNsMm1kdmdZenFPbUdPd2I1WENEci9XSUtvcmRs?=
 =?utf-8?B?WlVWRDZxcnlXeVcxT1MvVDNYMTlWWHdtT1VXam9GUzZ3RXpNUjdQTmxxTDZx?=
 =?utf-8?B?SnF0WVFQTzk4UUpMOHRqRTlnRTI3S29VWVAwVjdFWXFzMHlRazBjakZnbHA0?=
 =?utf-8?B?alk1UjFwSE4yZ2RwVTZsUS9naWlJY1VCQ2pnQ0h2Wkd3QzUrekNwNDhJbVY5?=
 =?utf-8?B?SmI1emM5NXRPMjBMVDNnS3NWTVk0bHdsTXQyRnlXU1c5TTZna0NNRXpheDYr?=
 =?utf-8?B?dTdjS0Rmd2FGbXlOc0NXVHZhNy9nV2R4SVJDNXhMR3FqbmErZzc0TFNpSEp2?=
 =?utf-8?B?WXpFUUFNOW0vY3BsUHZOQzFXUlNDRFRFdWVDc05VNHB1UVlIb1FLVmFsd1Rm?=
 =?utf-8?B?R1VneTFvdEhoVkh2Q1dJVFVSN2xmVWN1MHlvSUtISzFBMGc5VmFURFhMRjlo?=
 =?utf-8?B?dGRIdGtZeGVoNjFZVTFmM3B6dkV4c1JXeFdSRktnTnVzWkxTVy9DTm9JVzd1?=
 =?utf-8?B?b3cwdjYrTkRoeXB3VVcrazBSNE5uSjJhVlV3ZkNIalByaGltbTc1a1k5aDZM?=
 =?utf-8?B?UEd5S1I0c2xjTENhM0Q2Qi8zVjZ0NWhMdjdTc2VnVkFFUWVyWXcyYWV6TnZa?=
 =?utf-8?B?SFpkbmJqemtEVFZSalRUZnhsQUxzN3hpZWdkL0JNZmk0V2lEcEg0amNna0Rv?=
 =?utf-8?B?bUdHNVcwNE04ZWhQR0ZMMG93TkpXbU1vdlh6UHZKb1pqb2xKeDNGR3pJaFc4?=
 =?utf-8?B?VUhKb1E0SnVoT1NoMWMrTWFlaGdSclVHR0ZyYi9MRmwwNVJRaVlwNFU3U0hT?=
 =?utf-8?B?RkN4TW1kbmRESnlYK1poZlN4SEpUeTNmQWpUSVBYRWZBWWpDeWVrNWxpakRY?=
 =?utf-8?B?SzlYdXY2eHlWTWZqTUxrS2wrRjFhTjZVR1VVQ0gyNHl1akVRMmRhd0JKd3hD?=
 =?utf-8?B?aUFMUXAzVW1yaXBTOXhuYnRoekpjM3B2RzNqUHdLNHR0L1poa3czbnR0d2Fp?=
 =?utf-8?B?anNITGJGNDFBYjk5MTJRbnJ4UjNrN2RncUxuc3p2Vlpram55QlNWN1ExTkZM?=
 =?utf-8?B?RjBRQzJmaUZpeWZMRjNyMlN2NDlGbzJpMzlQSFgxR0FWUzU1N1hVRFRPT2FB?=
 =?utf-8?B?TlM1TWZHd1BlQTNkYzFzWkdod3hTMDRaWWYzcEhTSDhKOWhablRTY2xkRHEx?=
 =?utf-8?B?Mkd0ckY2SWsyWkxxZUdNaGNySnc3Z2h6YW1ENmtVV2sxcUp6c0g5UT09?=
X-Exchange-RoutingPolicyChecked: gbeZ11c8eZBAm9tk3PHwq1ZG7AAaZPZssi028ekcBniKOl7uKKjDCsLBWGaTTL1CFrb1OcOF6e9DJvSPjXSkLkpg8IPL/KE89uqqa09fLwfOmbPcVRQtu3Q4bsa47CxNBM/uw2khW9+yE8oMq/5For1pgmtmdERkNide1Bq5C1YUq+kCdVW77umlUte/91N5gNuU6CJgaKEcwbBDjsmtVxkinXojLW5ut7ut6fG/HdKieHiCUWwAuUJzpzBDQDN/jp/2cPWgZKxB451BgoM1n2ncwNqTjGtYClDugzA1JJ6quqlz0a8BrP19uRio5t1s2mrpVRftPmm5zRdHKeXapw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d20d1622-2d19-46e5-0f25-08df5d5d6aae
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 23:19:51.4803 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c+ILH4q43FGGn3gnmUmyyQ9VbSHREH60CkiYB1L3alm2HYkaApi4GeE57x6XdyHC6eFWFyrNUMlypkZqYPV4eg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR11MB6460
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 01:35:14PM +0800, Zhang, Baoli wrote:
> 
> On 12/18/2026 8:34 AM, Matthew Brost wrote:
> > On Thu, Dec 17, 2026 at 09:32:24AM +0800, Baoli Zhang wrote:
> > > Syzkaller hit a WARNING followed by a NULL pointer dereference in
> > > xe_pt_stage_bind() on a Nova Lake integrated GPU. It can be reproduced
> > > by binding a system memory BO, running the shrinker with
> > > "echo 2 > /proc/sys/vm/drop_caches", marking the BO's range DONTNEED
> > > with DRM_IOCTL_XE_MADVISE, and then unbinding part of that range:
> > > 
> > >    WARNING: drivers/gpu/drm/xe/xe_res_cursor.h:219 at xe_pt_stage_bind+0x1d31/0x20e0 [xe], CPU#1: xe275-repro/3494
> > >    ...
> > >    Oops: general protection fault, probably for non-canonical address 0xdffffc0000000000: 0000 [#1] SMP KASAN NOPTI
> > >    KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
> > >    RIP: 0010:xe_pt_stage_bind+0x1b0d/0x20e0 [xe]
> > >    Call Trace:
> > >     bind_op_prepare+0x345/0xae0 [xe]
> > >     op_prepare+0x941/0xab0 [xe]
> > >     xe_pt_update_ops_prepare+0x3ab/0x650 [xe]
> > >     ops_execute.part.0+0x2cf/0x1cc0 [xe]
> > >     ops_execute+0x2f0/0x470 [xe]
> > >     vm_bind_ioctl_ops_execute+0x39a/0x770 [xe]
> > >     xe_vm_bind_ioctl+0x1ebc/0x2460 [xe]
> > > 
> > Can we get an IGT for this?
> Sure， will have that.
> > > The shrinker moves the idle BO from XE_PL_TT to XE_PL_SYSTEM and unmaps
> > > its sg table. The partial unbind is a remap, and the new prev and next
> > > VMAs inherit the DONTNEED attribute. Since commit 23fb2ea56cb4f
> > > ("drm/xe/madvise: Track purgeability with BO-local counters"),
> > > vma_lock_and_validate() doesn't validate the BO of a VMA that is not
> > > WILLNEED, so the BO stays in XE_PL_SYSTEM without an sg table.
> > > xe_pt_stage_bind() only skips the sg walk for a purged BO, and passes
> > > the NULL sg table to xe_res_first_sg().
> > > 
> > > vma_lock_and_validate() looks at the VMA's attribute, not at the BO's
> > > state, so this also happens when another VMA keeps the BO itself
> > > WILLNEED.
> > > 
> > > Fix this by clearing the PTEs in xe_pt_stage_bind() when a VMA that is
> > > not WILLNEED is bound to a BO in XE_PL_SYSTEM, as is already done for a
> > > purged BO on a non-scratch VM. The move to XE_PL_SYSTEM marked the BO
> > > evicted, so these VMAs are rebound to its pages once it is validated
> > > again. Scratch PTEs can't be used instead: pte_encode_vma() sets
> > > XE_PTE_NULL only for a purged BO.
> > > 
> > > Fixes: 23fb2ea56cb4f ("drm/xe/madvise: Track purgeability with BO-local counters")
> > > Cc: stable@vger.kernel.org # v7.2+
> > > Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
> > > ---
> > > Tested on a Nova Lake (NVL-H, 8086:d742) RVP with a v7.3.7 based KASAN
> > > kernel: without this patch, the reproducer below hits the WARNING and
> > > the oops above every time. A variant that also maps the BO at a second
> > > address and leaves that VMA WILLNEED, so that the BO itself stays
> > > WILLNEED, hits them too. With this patch, both pass three runs each, and
> > > so does the reproducer on a fault-mode VM.
> > > 
> > > Also with this patch: a test that marks the remnants WILLNEED again
> > > after the unbind and writes to them with MI_STORE_DWORD_IMM finds every
> > > value at the right offset in the BO, so the cleared range is rebound to
> > > the BO's pages on the next exec. 960 runs of the reproducers and that
> > > test in 4 parallel loops passed with nothing in dmesg. The IGT
> > > xe_madvise, xe_vm, xe_exec_store, xe_exec_basic, xe_exec_fault_mode,
> > > xe_exec_compute_mode, xe_exec_threads and xe_waitfence subtests (436 in
> > > all; xe_evict skips on this GPU) give the same results with and without
> > > this patch. Build tested on v7.4-rc7 with allmodconfig and W=1.
> > > 
> > > Reproducer, run as root (error handling trimmed):
> > > 
> > > 	int fd = open("/dev/dri/renderD128", O_RDWR);
> > > 	struct drm_xe_vm_create vc = {};
> > > 	ioctl(fd, DRM_IOCTL_XE_VM_CREATE, &vc);
> > > 
> > > 	struct drm_xe_gem_create gc = {
> > > 		.size = 0x10000,
> > > 		.placement = 1 << 0,		/* system memory */
> > > 		.cpu_caching = DRM_XE_GEM_CPU_CACHING_WC,
> > > 	};
> > > 	ioctl(fd, DRM_IOCTL_XE_GEM_CREATE, &gc);
> > > 
> > > 	struct drm_xe_vm_bind b = {
> > > 		.vm_id = vc.vm_id, .num_binds = 1,
> > > 		.bind = { .obj = gc.handle, .range = 0x10000,
> > > 			  .addr = 0x1a0000, .op = DRM_XE_VM_BIND_OP_MAP },
> > > 	};
> > > 	ioctl(fd, DRM_IOCTL_XE_VM_BIND, &b);
> > > 
> > > 	/* Shrink the idle BO: XE_PL_TT -> XE_PL_SYSTEM, sg table unmapped */
> > > 	sleep(1);
> > > 	int dc = open("/proc/sys/vm/drop_caches", O_WRONLY);
> > > 	write(dc, "2", 1);
> > > 
> > > 	__u32 retained = 0;
> > > 	struct drm_xe_madvise ma = {
> > > 		.vm_id = vc.vm_id, .start = 0x1a0000, .range = 0x10000,
> > > 		.type = DRM_XE_VMA_ATTR_PURGEABLE_STATE,
> > > 		.purge_state_val.val = DRM_XE_VMA_PURGEABLE_STATE_DONTNEED,
> > > 		.purge_state_val.retained_ptr = (uintptr_t)&retained,
> > > 	};
> > > 	ioctl(fd, DRM_IOCTL_XE_MADVISE, &ma);
> > > 
> > > 	/* Unbind the middle: the prev/next remnants get bound */
> > > 	b.bind = (struct drm_xe_vm_bind_op){ .range = 0x4000,
> > > 		.addr = 0x1a4000, .op = DRM_XE_VM_BIND_OP_UNMAP };
> > > 	ioctl(fd, DRM_IOCTL_XE_VM_BIND, &b);
> > Please convert this into an IGT.
> Yes, copy that.
> > >   drivers/gpu/drm/xe/xe_pt.c | 13 +++++++++++++
> > >   1 file changed, 13 insertions(+)
> > > 
> > > diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
> > > index aeeac0f1ab83e..fc1b36f49f55c 100644
> > > --- a/drivers/gpu/drm/xe/xe_pt.c
> > > +++ b/drivers/gpu/drm/xe/xe_pt.c
> > > @@ -857,8 +857,21 @@ xe_pt_stage_bind(struct xe_tile *tile, struct xe_vma *vma,
> > >   	xe_walk.target_leaf_level = xe_pt_target_leaf_level_from_bo(xe, vma);
> > >   	xe_walk.needs_64K = (vm->flags & XE_VM_FLAG_64K);
> > Shouldn't we just treat this like if the BO is purged, either way the BO
> > isn't validated...
> > 
> > e.g., rough patch (I'd make is_purged_or_dontneed a proper helper in
> > xe_bo.h though).
> > 
> I tried that today, but it keys off the BO's state, and the bug depends on
> something else: whether the VMA skipped  the validation, and whether the BO
> has pages:
> 
> 1. vma_locak_and_validate() skips validation based on the VMA's
> purgeable_state. If the BO is also mapped at another address that stays
> WILLNEED, the BO itself is WILLNEED, xe_bo_madv_is_dontneed() is false, and
> we still call xe_res_first_sg() with a NULL sg table.
> 
> 2.A DONTNEED BO that is still in TT has its pages. Treating it as purged
> clears the remnant PTEs (or, on a scratch  VM, writes PRESENT PTEs to
> address 0, since pte_encode_vma() sets XE_PTE_NULL onlyuu for purged BOs).
> Nothing  rebinds them: madvise(WILLNEED) does not, and the BO was never
> evicted. so after WILLNEED returns retained with 1, GPU access to the
> remnants faults.
> 

Ah, yes. I had condition wrong but change in structure I'm suggesting
should work with the right condition...

e.g.,

static bool xe_bo_is_no_dma(struct xe_bo *bo)
{
       return bo && (xe_bo_is_purged(bo) ||
                     xe_bo_is_mem_type(bo, XE_PL_SYSTEM));
}

Then... s/bo && xe_bo_is_purged(bo)/xe_bo_is_no_dma(bo) in xe_pt.c 

> I tested my patch and  your proposals with the new xe_madvise subteste:
> 

Thanks for the test! I tested by suggestion above and it seems to work.

Matt

>   subtest                      stock       v1         your diff
>   rebind                       pass         pass       FAIL: page fault, CAT
> error [18]
>   rebind-scratch         pass         pass       FAIL: CAT error [33]
>   shrunk                       oops        pass       pass
>   shrunk-mixed           oops        pass       oops (same WARN + KASAN
> null-ptr-deref)
> 
> this patch checks the VMA's state, like vma_lock_and_validate(), plus
> XE_PL_SYSTEM, so it only clears PTEs that have no pages behind them. The
> move to SYSTEM marked the BO evicted, so the next exec rebinds them.
> 
> Welcome more comments, thanks Matt.
> 
> > diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
> > index 42b3fb544861..a2b14b581075 100644
> > --- a/drivers/gpu/drm/xe/xe_pt.c
> > +++ b/drivers/gpu/drm/xe/xe_pt.c
> > @@ -445,6 +445,11 @@ xe_pt_insert_entry(struct xe_pt_stage_bind_walk *xe_walk, struct xe_pt *parent,
> >          return 0;
> >   }
> > 
> > +static bool is_purged_or_dontneed(struct xe_bo *bo)
> > +{
> > +       return bo && (xe_bo_is_purged(bo) || xe_bo_madv_is_dontneed(bo));
> > +}
> > +
> >   static bool xe_pt_hugepte_possible(u64 addr, u64 next, unsigned int level,
> >                                     struct xe_pt_stage_bind_walk *xe_walk)
> >   {
> > @@ -459,7 +464,7 @@ static bool xe_pt_hugepte_possible(u64 addr, u64 next, unsigned int level,
> >                  return false;
> > 
> >          /* null VMA's and purged BO's do not have dma addresses */
> > -       if (xe_vma_is_null(xe_walk->vma) || (bo && xe_bo_is_purged(bo)))
> > +       if (xe_vma_is_null(xe_walk->vma) || is_purged_or_dontneed(bo))
> >                  return true;
> > 
> >          /* if we are clearing page table, no dma addresses*/
> > @@ -494,7 +499,7 @@ xe_pt_scan_64K(u64 addr, u64 next, struct xe_pt_stage_bind_walk *xe_walk)
> >                  return false;
> > 
> >          /* null VMA's and purged BO's do not have dma addresses */
> > -       if (xe_vma_is_null(xe_walk->vma) || (bo && xe_bo_is_purged(bo)))
> > +       if (xe_vma_is_null(xe_walk->vma) || is_purged_or_dontneed(bo))
> >                  return true;
> > 
> >          xe_res_next(&curs, addr - xe_walk->va_curs_start);
> > @@ -594,7 +599,7 @@ xe_pt_stage_bind_entry(struct xe_ptw *parent, pgoff_t offset,
> >                  struct xe_res_cursor *curs = xe_walk->curs;
> >                  struct xe_bo *bo = xe_vma_bo(xe_walk->vma);
> >                  bool is_null_or_purged = xe_vma_is_null(xe_walk->vma) ||
> > -                                        (bo && xe_bo_is_purged(bo));
> > +                                        is_purged_or_dontneed(bo);
> >                  bool is_vram = is_null_or_purged ? false : xe_res_is_vram(curs);
> > 
> >                  XE_WARN_ON(xe_walk->va_curs_start != addr);
> > @@ -818,7 +823,7 @@ xe_pt_stage_bind(struct xe_tile *tile, struct xe_vma *vma,
> >           * For non-scratch VMs, we force clear_pt=true so leaf PTEs become completely
> >           * zero instead of creating a PRESENT mapping to physical address 0.
> >           */
> > -       if (bo && xe_bo_is_purged(bo)) {
> > +       if (is_purged_or_dontneed(bo)) {
> >                  is_purged = true;
> > 
> >                  /*
> > 
> > Matt
> > 
> > > +
> > > +	/*
> > > +	 * Binding a VMA that isn't WILLNEED, such as a remap remnant of a
> > > +	 * DONTNEED VMA, doesn't validate the BO. If the shrinker or an
> > > +	 * eviction moved the BO to system memory, it has no pages to map:
> > > +	 * clear the PTEs.
> > > +	 */
> > > +	if (bo && !is_purged &&
> > > +	    vma->attr.purgeable_state != XE_MADV_PURGEABLE_WILLNEED &&
> > > +	    xe_bo_is_mem_type(bo, XE_PL_SYSTEM))
> > > +		clear_pt = true;
> > > +
> > >   	if (clear_pt) {
> > >   		xe_assert(xe, !range);
> > > +		xe_walk.clear_pt = true;
> > >   		curs.size = xe_vma_size(vma);
> > >   		goto walk_pt;
> > >   	}
> > > 
> > > base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> > > -- 
> > > 2.43.0
> > > 
