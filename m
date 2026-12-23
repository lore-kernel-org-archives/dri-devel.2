Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC8E606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cWjpMonM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BB2110ED1C;
	Wed, 23 Dec 2026 00:32:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AD5510F0FD;
 Wed, 23 Dec 2026 00:32:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797985946; x=1829521946;
 h=message-id:date:subject:from:to:cc:references:
 in-reply-to:mime-version;
 bh=jPQOL7BGuVZTzETcnFQ+EVwtsnzXrTY03nhPL/9BJnk=;
 b=cWjpMonMqCdSA7fTUYjhxFF5e/JN7ViKaWgQTDf5p30vLAXDqkFn6I3P
 jCCkhIR6vQZ6sBARrKuI2KICmHhoHy0DMuAZk/AaOFWpzA4zID2h16YHH
 X+YuhNGJq5IIM6JfZD+nh5F1eIb7GDr7X+Auz7Qc2zXA0jJ341rvoY/z/
 llg7tKGrc6x9/MFh0t740/81XrTb5Nxw3hG6vnFb3YvXFmk1pC5/kpcQ/
 nxxQ4eJnVznu6VOgCRxCZHA/56tgN24U4A+Rgfzvg8kt38ayoYj6qYc8V
 7el1kdTsv4R55zJPd/dPmo211RR9SsaiML4kMXYdRDBvTY4exrlpn48fK Q==;
X-CSE-ConnectionGUID: vcTwU41pSVughhZ/O4YM9g==
X-CSE-MsgGUID: WcJYzJYZRXGzhk3JSvoR1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7124775"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208,217";a="7124775"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 16:32:09 -0800
X-CSE-ConnectionGUID: PrzSsG1QRLOF1JoPDjqF1w==
X-CSE-MsgGUID: 4M9TvjbnTlmMcfMMB2P/Qg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208,217";a="18897131"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 16:32:04 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 16:32:04 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 16:32:04 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.45) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 16:32:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qUtSXnUqAM042Ucf9rrMM/HQDtCEoTNjDxDVilR46bfNfE/p1u5olsu5b951hKWWDTzorihC64+e9UwFVu5S50WN9yaiUdUCtgjk340SdF3QmUw08aosYBki/W9va3nKkdSf8MSkulQtCrXUglOmcSxuzDX+fmhl/adlVt9IGvkbHwuvavahwMlyxGKkJOGjf5N4c9mX02jE0y+zEwVosXyv7tkPtXxPjyTHE+m1A7Myd/865SemBuc+biTCDiy/Q9vy4xO7g551fvKhrbmazOs37243oyXcVJtwHxxPTMOjHmiGk5J2/0mhf0kkwIe0IfLRHL20zkA1p3dDtvjRxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jPQOL7BGuVZTzETcnFQ+EVwtsnzXrTY03nhPL/9BJnk=;
 b=lmrhj786Dr6d9uFBa+IPlfpniM6jxuZG1evob51pOystcqQ6aDiCsrNbnBsFn85T1exRUXycFa13kBAfOREvPZiOjqZOeWpFz8zNmblrQRkM3pmaCJYd9tHyTRL6RLerT30DasdGBFI3zl9lGt4R3y/bCvf12mR0TewK73miVM/hgY3etvD9LAiaX8lpzFxEgqwIWyMvPUrm58VMyTU+XwS1X+IPHhLm1UON4Yk1jcTcbuqgk6dtOVaUqRNkc6UUpLtM8mbuSqiyeftwxZSbkOGOq5qhbIRZr8hKdLFupslrXKsyBh4BIAnRLXQrSeBN1TzGWvUoN7gZZoDKZK+9vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA2PR11MB4985.namprd11.prod.outlook.com (2603:10b6:806:111::8)
 by BYAPR11MB929424.namprd11.prod.outlook.com (2603:10b6:a02:84::28)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 00:32:00 +0000
Received: from SA2PR11MB4985.namprd11.prod.outlook.com
 ([fe80::4fb4:c6d2:2c42:1e4f]) by SA2PR11MB4985.namprd11.prod.outlook.com
 ([fe80::4fb4:c6d2:2c42:1e4f%7]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 00:32:00 +0000
Content-Type: multipart/alternative;
 boundary="------------JUsGe08oMdHByk9wD4N3wky7"
Message-ID: <c0103d3c-c2e6-4641-bfad-a135790eb173@intel.com>
Date: Tue, 22 Dec 2026 16:31:59 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] drm/xe/gsc: reload GSC FW after S3 when proxy init
 failed
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
To: Ward Vandewege <ward@jhvc.com>, <intel-xe@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, <julia.filipchuk@intel.com>,
 <matthew.brost@intel.com>, <thomas.hellstrom@linux.intel.com>,
 <rodrigo.vivi@intel.com>
References: <20261218035631.6263-1-ward@jhvc.com>
 <787b1b43-e769-4ee1-aaa3-d9224a22fe0a@intel.com>
Content-Language: en-US
In-Reply-To: <787b1b43-e769-4ee1-aaa3-d9224a22fe0a@intel.com>
X-ClientProxiedBy: SJ0PR05CA0040.namprd05.prod.outlook.com
 (2603:10b6:a03:33f::15) To SA2PR11MB4985.namprd11.prod.outlook.com
 (2603:10b6:806:111::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA2PR11MB4985:EE_|BYAPR11MB929424:EE_
X-MS-Office365-Filtering-Correlation-Id: 7adfad37-f3b3-4d85-6adf-08df608c2888
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|4143699003|5023799004|6133799003|8096899003|13003099007|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: HF/aYtnbzdaWl40HSry/7Gr4ta7KTSp7UrH9o/2TSCnDQLKu1LV94OhLkzreKhtJQhHmNvC3S0cnaVmu6bohtxJ9VOhD791VVpgvw5xEcg0vo6Qh53dp++WPBAJHpOaJbcFAWNoC+Dk12nBnGInnqjrI9FEnmnPq5pmmpUxT0ZNefRdALnoylXvFlhmBp9lYnHQe+h9rNiy8Ourk9C8DnDmN/pIbX2z0FX2NhpFynA0YsO012MVEnk8m0T0zlsimg+1ilK4LlCSoqfM/dV3LW6H0wRrdqltOut2qgqeK15zQCiJQqBnPPbj6vdTSeJxnCihi/yQDTwjuEtm6PAJaPWghUp2c9LNLVttoZ5hzfPJP1p53lkgimA7rOJkUTInwnZ5KTcZxyGkIoAxagDcdClpTnRhpLMHgXovP2pDHLUPvlv4jVVhUDt6oNqFGiK/xb0J8xjnxCAvysKDeEXoXW8bmY2H74qoRUd/AakKwi+NvInJj1HDH9IJq96rlyjOq1CtEaN++bwBSx1USqafQgVnWXRc3sN/To0l/0G9OhwiRyPvdj7UO5vS9mkKVEP+16luTn+abVNz9wQrzvtCaHPn2J7oH8YxWxmfTj7riVQ/DUe5yfhSZHMhBTmYGtpOe
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR11MB4985.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(5023799004)(6133799003)(8096899003)(13003099007)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R3dhVStMOHhWTUdtdlgvejVid1EyTm5hVHJUQmIyTHkrdXBJL3hrMjRGZEJP?=
 =?utf-8?B?a2xpeCtXZXJGWWJzU0s5VGVBclc1NU9vbGMrMng5Y2NWcit3cVpZSERmYWZo?=
 =?utf-8?B?UjNWWm1RNGZ0bXZNczZOSmMvTWJ0V29lNHBYRzZEbjJ3TmtFd1hjUTRrYVFR?=
 =?utf-8?B?YzQrek1SN0FDU21yUkpuUUxtODlVZFVkaHZQWjB6UldlN2J2SWkyTXF1TmRL?=
 =?utf-8?B?ZGZML3BxRHdYV0ZoSFUzMXFRMVRLZ0VmNVB0dTZabmVhNDRDYTZSL2lELzFJ?=
 =?utf-8?B?dzZ0RWl4RnVDellaaWV4QUdIN295M2hpVFlLVUdoLzQ4amJYTGJSTFdzdGdi?=
 =?utf-8?B?VU9icnBmb0xlN1d1YmtPSk5aVk43RHRJS0FsODVUZjE4Qkk4OXQ4bkQ5KzZY?=
 =?utf-8?B?TXJOQy9QOUgzenlvMWcrdlZBR2ZtNjR2TytJOEEwM1pxMEtQdmIzZCt4SC9F?=
 =?utf-8?B?S1EyQnBNQXlER0ZIZ1JBV1duSVFocFJibEoxdHhTR2ZVR2xjQmV4UWpsVS9j?=
 =?utf-8?B?N2RBYWpuZVhrT3Y3UElRcWZFczN4cmttdDAvMjZCcnovNVFpWGxBUXViZTJl?=
 =?utf-8?B?QkxDYVpVeDBEazgxWVBWd2xzYytFQXc4WU44aGtENUE2UlVmQThwb3VYTHNI?=
 =?utf-8?B?TENzdXprSWZjd01Qd0x5K0FCVnVEdE9ON1NPVWt0NVJsOWg2dm5aWUFEUklN?=
 =?utf-8?B?U2NPUUNZeitWeklDTWkzQlFiaElYV1BYcHA3dnY3aW5UYTVZVnA5bVdtVm5B?=
 =?utf-8?B?Z0FCb2ZobWE1QjRmamVRbGNoZnQ2TlMvUGxwUHBnRDlnMUVkb2toMXZoZzcy?=
 =?utf-8?B?Tk1yMjhCZ09wZGZ0QnRPZVdPK1c1OU1DL0tDZjRRTnNYQklxUm1YR0pWYkVx?=
 =?utf-8?B?K01QM0pzMEhic3hkck9vVWxUd1YyZWZjZUFIU21FbXBGSVQ4azdSTTBCcURl?=
 =?utf-8?B?NGZXWDQ1empyNENiN05Fald5bHJnWkFDbXdTNUVDNm82QWJCTGEwWkc4dkZF?=
 =?utf-8?B?YVliQ1FXWEt1NThWbEI1c2NOY003Ull2Mi9yY0RlMVNSejhvNitPZVB1djdU?=
 =?utf-8?B?QVZSNUpOcXRCWmU4bHdhNDBySnZiZC8vM3BCSDB5S1JxWGpXc0srTFRZUFJW?=
 =?utf-8?B?ZkFVNnBBTmxFS2hhOHlPcFFRSm9aRGlOTHFGWVVXNllUanhXZFE0QnV1Ylh3?=
 =?utf-8?B?NzBLY01LTERKUkFzT3lFZFBzR1BISjRRRTFSS0hxeHQ0bUdPTjdZa3FmTnM5?=
 =?utf-8?B?bjVmQUkzdC9ZNDBsWDdLcG9OQTVacTZMdW9UTGdqeERxaEEvL01XZmhCdFpI?=
 =?utf-8?B?RDdtRUNsMEN3RU1wM3Z2UHM4Z0VsSTBEUVRjMVA2QkhxcUpsOW5nYVNVOHEv?=
 =?utf-8?B?ZnJ2TWhnRXBzZU9vNUVCYllERUp3U01sOXBSRXNvTldGQS9mNWc4YUFCQnUz?=
 =?utf-8?B?bTFPdFN2UTNLYllwNjdJQTAzcGFxNHkvQkFXend3aHlicXNoZVpvYVF1Y3Yy?=
 =?utf-8?B?bFB1UW1mWEtzNUkybjFsak11T2RQK1B1ZUFvQWdmenNQV1VlRDU5VGxHMHkr?=
 =?utf-8?B?SkpHTVYwRG4rUTEweDhvZmF2alNKNVowZ3NxTWVtVmU5UGxRb1E1M1lETmNT?=
 =?utf-8?B?QlRvMzcrNWZNYzZlcmxzNEorejBja2d3Z0hvWmVOMUtFRFFWS0pyNEQvTlVv?=
 =?utf-8?B?L0ZxWGFQSzdvQXBDc1ZQZ0gyWUQ0YWk1SmxWbkZEdlFud0NwbmlHMFQrMlpI?=
 =?utf-8?B?Nlh1dnFqeWZsUFdQWXdBeGVaTytlazhuZXpwZmtqczhIRC9Rc1VFMU5tTEFZ?=
 =?utf-8?B?ODVrbXRtS0NoUjhDQ1lxbE9JbkRUdkdQVlhMZ3p0c2tCUnM0eXYvZE5BU1FI?=
 =?utf-8?B?eE1vVGVLblNiNS9ub0dsM2pYWkFxRy9LTEtwL3FBMG5oRStIYmtFd0JqaERu?=
 =?utf-8?B?WTc2ZWFIU0IxeUh6dlFrbUU2czUyTEZFQVB5b21WRnBTTENQL2hkMnQwc083?=
 =?utf-8?B?dTNEVlhhd2ZWa0tsSHdDc3BJTlo3UURJeERZWTdQV1ZmU1BPSzcreGp5VWxm?=
 =?utf-8?B?ZVdyakZRTUduaW01bSt2cnVkT1VPaUlPbnJyVkorNUlkZWFzcE5QQlVMM25s?=
 =?utf-8?B?SEUyMUxnR1ZMTnNhTXBrbURZQmFWcGZBRDEvWVNhMjZNeGZQUG05d3MxOHZC?=
 =?utf-8?B?OWt5RnIrRFRSRThaTWFzZTRDVWcrUGh4WjlSeFM0VUQwRmo3b0dxNllzdi9Y?=
 =?utf-8?B?b2pYWFFiMm5yMHJTNkJ5U0NCRXJSaVRxVHpqcFlmNkF3aUpaK0NWWG9UWVBC?=
 =?utf-8?B?blhzdUdDdVN6Tzc3dU9QeVd3d0xES0tpWjVBMmxKOXd6UnVCWXAvLzZTTmp2?=
 =?utf-8?Q?/5G32NveTEfsNS4E=3D?=
X-Exchange-RoutingPolicyChecked: PHDy2WUVG00USuxJ0HNvczUyIRH9risV+99yFle3yvuud5/NNeZCgQC23d8XAyyTZOixserD43XA6UGWJqrbU5C1wN3GV3TeoqDiCvkgjyTEXipsq68OuS2uUlUVA4EjZ2qE5DBSVPN2EPSmGMAMfV9vkU/hwPaTwNJ2dew8DE+8nZYr7Em/TDs7QTg/6xeaLkQs+oCv6crOvgrl1fQtk3nI262C7ceSHMAlW33hIXP2zFGrdpUc58Gk7Tf4GFbhuYfXeU8BMrDLyKzPIHdGP8GYw+VK1JuN5fuFE9zSveRbj3JykMIPIHQLg2ZB39Y0jnhgUI5EPGwhUivNKSd80w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7adfad37-f3b3-4d85-6adf-08df608c2888
X-MS-Exchange-CrossTenant-AuthSource: SA2PR11MB4985.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 00:32:00.3012 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lYf6vUZsMBKauMMFQCBi+50LfSU21VrYMPNmqp+rNgIsyYg8UXC1cFczPOJr3TXDoCnFAvCnA5FCt7Thm7hDMwoSSrZanD2O00rtjB4t/3M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR11MB929424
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------JUsGe08oMdHByk9wD4N3wky7
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/22/2026 4:24 PM, Ceraolo Spurio, Daniele wrote:
>
>
> On 12/17/2026 7:56 PM, Ward Vandewege wrote:
>> On Meteor Lake, media GT1 requires GSC firmware to be loaded in hardware
>> for MC6 (gt-c6) entry. When GSC proxy initialization fails on boot (e.g.,
>> missing mei_gsc_proxy, unbound MEI, passthrough, or firmware-disabled
>> Intel ME), gsc_work() marks &gsc->fw as XE_UC_FIRMWARE_LOAD_FAIL.
>>
>> Unlike lighter GT resets or D3hot, ACPI S3 (deep) powers down the media
>> tile on iGPUs and resets GSC hardware (HECI1 FWSTS1 returns to 0). On
>> resume, xe_gsc_load_start() currently returns early on
>> xe_uc_fw_is_in_error_state(&gsc->fw), leaving media GT1 pinned in gt-c0
>> (0% gt-c6) and preventing CPU package C-states deeper than PC2.
>>
>> Track proxy initialization failure separately in gsc->proxy.init_failed
>> (protected by gsc->lock). When gsc->fw is in error solely due to a
>> prior proxy failure and HECI1 FWSTS1 reports that the GSC hardware is
>> back in reset, allow xe_gsc_load_start() to reload GSC firmware while
>> skipping proxy initialization on subsequent reloads and updating the
>> stale comment in xe_gsc_load_start().
>>
>> Keep &gsc->fw in XE_UC_FIRMWARE_LOAD_FAIL across proxy-failed reloads so
>> PXP readiness queries continue returning -EIO and concurrent GT resets
>> cannot overwrite the error state, track in-flight reloads with
>> gsc->proxy.reload_in_progress / reload_done so xe_gsc_stop_prepare()
>> and xe_gt_sanitize_freq() wait or defer appropriately, and clear
>> gsc->proxy.init_failed if a subsequent gsc_upload() fails.
>>
>> Fixes: 2160f6f6e3cf ("drm/xe/gsc: Do not attempt to load the GSC multiple times")
>> Closes:https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9965
>> Signed-off-by: Ward Vandewege<ward@jhvc.com>
>> ---
>> v3:
>> - Keep &gsc->fw in XE_UC_FIRMWARE_LOAD_FAIL during proxy-failed post-S3
>>    reloads (returning early from the error-state branch in
>>    xe_gsc_load_start()) so PXP readiness queries continue returning -EIO
>>    and concurrent GT resets cannot overwrite LOAD_FAIL (Sashiko).
>> - Track in-flight proxy-failed reloads with gsc->proxy.reload_in_progress
>>    and reload_done under gsc->lock so xe_gsc_stop_prepare() waits cleanly
>>    and xe_gt_sanitize_freq() does not lift WA_22019338487 prematurely
>>    (Sashiko).
>> - Clear gsc->proxy.init_failed on gsc_upload() failure (and return -ENODEV
>>    on -EEXIST when proxy failed), and reset proxy reload state in
>>    xe_gsc_reinit() (Sashiko).
>> - Avoid redundant unlocked XE_UC_FIRMWARE_LOAD_FAIL write when gsc->fw is
>>    already in error state (Sashiko).
>>
>> v2:
>> - Drop xe_gsc_proxy_component_bound() and never re-attempt proxy init
>>    after a prior proxy init failure (Daniele).
>> - Drop redundant gsc->proxy.init_failed = false reset (Daniele).
>>
>> Tested v3 on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
>> NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles: GT1
>> gt-c6 ~100% and CPU PC8 ~69-78% after both resumes, with clean HuC
>> re-authentication and GSC reload without proxy.
>>
>> Note: My address is not yet on the CI allowlist, so Patchwork will not
>> auto-trigger CI; a manual retest from a Patchwork project owner would be
>> appreciated once v3 looks good.
>>
>> Note: An AI coding assistant was used to assist with source analysis and
>> drafting; all drm-tip builds, S3 cycles, and hardware measurements were
>> run and verified on physical hardware by the author.
>>
>>   drivers/gpu/drm/xe/xe_gsc.c       | 132 +++++++++++++++++++++++++++---
>>   drivers/gpu/drm/xe/xe_gsc.h       |   1 +
>>   drivers/gpu/drm/xe/xe_gsc_types.h |  10 +++
>>   drivers/gpu/drm/xe/xe_gt.c        |   3 +-
>>   4 files changed, 132 insertions(+), 14 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
>> index 8edb8cee3cbd..567a7fc94063 100644
>> --- a/drivers/gpu/drm/xe/xe_gsc.c
>> +++ b/drivers/gpu/drm/xe/xe_gsc.c
>> @@ -187,6 +187,14 @@ static int gsc_fw_is_loaded(struct xe_gt *gt)
>>   			      HECI1_FWSTS1_INIT_COMPLETE;
>>   }
>>   
>> +static bool gsc_fw_is_in_reset(struct xe_gt *gt)
>> +{
>> +	u32 fwsts1 = xe_mmio_read32(&gt->mmio, HECI_FWSTS1(MTL_GSC_HECI1_BASE));
>> +
>> +	return REG_FIELD_GET(HECI1_FWSTS1_CURRENT_STATE, fwsts1) ==
>> +	       HECI1_FWSTS1_CURRENT_STATE_RESET;
>> +}
>> +
>>   static int gsc_fw_wait(struct xe_gt *gt)
>>   {
>>   	/*
>> @@ -265,8 +273,13 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
>>   	struct xe_gt *gt = gsc_to_gt(gsc);
>>   	struct xe_tile *tile = gt_to_tile(gt);
>>   	unsigned int fw_ref;
>> +	bool proxy_failed;
>>   	int ret;
>>   
>> +	spin_lock_irq(&gsc->lock);
>> +	proxy_failed = gsc->proxy.init_failed;
>> +	spin_unlock_irq(&gsc->lock);
>
> Why do we need locking around gsc->proxy.init_failed? 
> gsc_upload_and_init is called from a work queued by xe_gsc_load_start, 
> so those can't race. The only other user I see is xe_gsc_reinit, which 
> is only running post-flr, and we should already be making sure that 
> the worker is not running at that point (xe_device_suspend calls 
> gt_suspend prepare which eventually reaches 
> xe_gsc_wait_for_worker_completion).
> If there really is a risk of parallel execution that I am not seeing, 
> then just reading the value under lock will not work because the value 
> might change right after we release the lock.
>
>> +
>>   	if (tile->primary_gt && XE_GT_WA(tile->primary_gt, 14018094691)) {
>>   		fw_ref = xe_force_wake_get(gt_to_fw(tile->primary_gt), XE_FORCEWAKE_ALL);
>>   
>> @@ -285,10 +298,20 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
>>   	if (tile->primary_gt && XE_GT_WA(tile->primary_gt, 14018094691))
>>   		xe_force_wake_put(gt_to_fw(tile->primary_gt), fw_ref);
>>   
>> -	if (ret)
>> +	if (ret) {
>> +		if (ret == -EEXIST)
>> +			return proxy_failed ? -ENODEV : -EEXIST;
>> +
>> +		if (proxy_failed) {
>
> This could use a comment to explain why we clear the proxy.init_failed 
> in this case
>
>> +			spin_lock_irq(&gsc->lock);
>> +			gsc->proxy.init_failed = false;
>> +			spin_unlock_irq(&gsc->lock);
>> +		}
>>   		return ret;
>> +	}
>>   
>> -	xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_TRANSFERRED);
>> +	if (!proxy_failed)
>> +		xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_TRANSFERRED);
>>   
>>   	/* GSC load is done, restore expected GT frequencies */
>>   	xe_gt_sanitize_freq(gt);
>> @@ -299,9 +322,19 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
>>   	if (xe_huc_is_authenticated(&gt->uc.huc, XE_HUC_AUTH_VIA_GUC))
>>   		xe_huc_auth(&gt->uc.huc, XE_HUC_AUTH_VIA_GSC);
>>   
>> +	if (proxy_failed) {
>> +		xe_gt_info(gt,
>> +			   "GSC FW reloaded without proxy (previous proxy init failed)\n");
>> +		return -ENODEV;
>> +	}
>> +
>>   	ret = xe_gsc_proxy_start(gsc);
>> -	if (ret)
>> +	if (ret) {
>> +		spin_lock_irq(&gsc->lock);
>> +		gsc->proxy.init_failed = true;
>> +		spin_unlock_irq(&gsc->lock);
>>   		return ret;
>> +	}
>>   
>>   	xe_gt_dbg(gt, "GSC proxy init completed\n");
>>   
>> @@ -372,10 +405,27 @@ static void gsc_work(struct work_struct *work)
>>   
>>   	if (actions & GSC_ACTION_FW_LOAD) {
>>   		ret = gsc_upload_and_init(gsc);
>> -		if (ret && ret != -EEXIST)
>> -			xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_LOAD_FAIL);
>> -		else
>> +		if (ret && ret != -EEXIST) {
>> +			if (!xe_uc_fw_is_in_error_state(&gsc->fw))
>> +				xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_LOAD_FAIL);
>> +		} else {
>>   			xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_RUNNING);
>> +		}
>> +
>> +		spin_lock_irq(&gsc->lock);
>> +		if (gsc->proxy.reload_in_progress) {
>> +			gsc->proxy.reload_in_progress = false;
>> +			complete_all(&gsc->proxy.reload_done);
>> +			spin_unlock_irq(&gsc->lock);
>> +
>> +			/*
>> +			 * Restore WA_22019338487 freq cap once the post-S3
>> +			 * reload has finished (whether it succeeded or failed).
>> +			 */
>> +			xe_gt_sanitize_freq(gt);
>> +		} else {
>> +			spin_unlock_irq(&gsc->lock);
>> +		}
>>   	}
>>   
>>   	if (actions & GSC_ACTION_SW_PROXY)
>> @@ -408,6 +458,7 @@ int xe_gsc_init(struct xe_gsc *gsc)
>>   	gsc->fw.type = XE_UC_FW_TYPE_GSC;
>>   	INIT_WORK(&gsc->work, gsc_work);
>>   	spin_lock_init(&gsc->lock);
>> +	init_completion(&gsc->proxy.reload_done);
>>   
>>   	/* The GSC uC is only available on the media GT */
>>   	if (tile->media_gt && (gt != tile->media_gt)) {
>> @@ -509,6 +560,17 @@ int xe_gsc_init_post_hwconfig(struct xe_gsc *gsc)
>>   	return err;
>>   }
>>   
>> +bool xe_gsc_reload_in_progress(struct xe_gsc *gsc)
>> +{
>> +	bool reloading;
>> +
>> +	spin_lock_irq(&gsc->lock);
>> +	reloading = gsc->proxy.reload_in_progress;
>> +	spin_unlock_irq(&gsc->lock);
>
> Same issue with locking here, if there is an actual risk of racing 
> here then we can't just lock read and unlock as the value might change 
> after unlock.
>
>> +
>> +	return reloading;
>> +}
>> +
>>   void xe_gsc_load_start(struct xe_gsc *gsc)
>>   {
>>   	struct xe_gt *gt = gsc_to_gt(gsc);
>> @@ -518,15 +580,37 @@ void xe_gsc_load_start(struct xe_gsc *gsc)
>>   		return;
>>   
>>   	/*
>> -	 * The GSC HW is only reset by driver FLR or D3cold entry. We don't
>> -	 * support the former at runtime, while the latter is only supported on
>> -	 * DGFX, for which we don't support GSC. Therefore, if GSC failed to
>> -	 * load previously there is no need to try again because the HW is
>> -	 * stuck in the error state.
>> +	 * On iGPUs, the GSC HW survives GT resets and D3hot, and at runtime is
>> +	 * only reset by driver FLR or ACPI S3 (D3cold is only supported on DGFX,
>> +	 * for which we don't support GSC). If GSC failed to load previously,
>> +	 * only retry when it failed solely at proxy init and the HW is back in
>> +	 * reset (e.g., after S3 resume) so media GT can re-enter MC6.
>>   	 */
>>   	xe_assert(xe, !IS_DGFX(xe));
>> -	if (xe_uc_fw_is_in_error_state(&gsc->fw))
>> +	if (xe_uc_fw_is_in_error_state(&gsc->fw)) {
>> +		bool proxy_failed;
>> +
>> +		spin_lock_irq(&gsc->lock);
>> +		proxy_failed = gsc->proxy.init_failed &&
>> +			       !gsc->proxy.reload_in_progress;
>
> It shouldn't be possible to be here while the worker is still running, 
> so reload_in_progress should be guaranteed to be false at this point 
> (and below).
> Also, same question about locking for gsc->proxy.reload_in_progress as 
> for gsc->proxy.init_failed.
>
>> +		spin_unlock_irq(&gsc->lock);
>> +
>> +		if (!proxy_failed || !gsc_fw_is_in_reset(gt))
>> +			return;
>> +
>> +		spin_lock_irq(&gsc->lock);
>> +		if (!gsc->proxy.init_failed || gsc->proxy.reload_in_progress) {
>> +			spin_unlock_irq(&gsc->lock);
>> +			return;
>> +		}
>> +		gsc->proxy.reload_in_progress = true;
>> +		reinit_completion(&gsc->proxy.reload_done);
>> +		gsc->work_actions |= GSC_ACTION_FW_LOAD;
>> +		spin_unlock_irq(&gsc->lock);
>> +
>> +		queue_work(gsc->wq, &gsc->work);
>>   		return;
>> +	}
>>   
>>   	/* GSC FW survives GT reset and D3Hot */
>>   	if (gsc_fw_is_loaded(gt)) {
>> @@ -561,6 +645,12 @@ int xe_gsc_reinit(struct xe_gsc *gsc)
>>   	if (!xe_uc_fw_is_loadable(&gsc->fw))
>>   		return 0;
>>   
>> +	spin_lock_irq(&gsc->lock);
>> +	gsc->proxy.init_failed = false;
>> +	gsc->proxy.reload_in_progress = false;
>> +	complete_all(&gsc->proxy.reload_done);
>> +	spin_unlock_irq(&gsc->lock);
>> +
>>   	return xe_uc_fw_reinit(&gsc->fw);
>>   }
>>   
>> @@ -569,8 +659,24 @@ void xe_gsc_stop_prepare(struct xe_gsc *gsc)
>>   	struct xe_gt *gt = gsc_to_gt(gsc);
>>   	int ret;
>>   
>> -	if (!xe_uc_fw_is_loadable(&gsc->fw) || xe_uc_fw_is_in_error_state(&gsc->fw))
>> +	if (!xe_uc_fw_is_loadable(&gsc->fw))
>> +		return;
>> +
>> +	if (xe_uc_fw_is_in_error_state(&gsc->fw)) {
>> +		if (!xe_gsc_reload_in_progress(gsc))
>> +			return;
>> +
>> +		/*
>> +		 * Wait for an in-flight proxy-failed post-S3 reload (FW upload
>> +		 * and HuC auth) before stopping the GT so we neither reset
>> +		 * mid-load nor stall waiting for proxy init that is skipped.
>> +		 */
>> +		if (!wait_for_completion_timeout(&gsc->proxy.reload_done,
>> +						 msecs_to_jiffies(1000)))
>> +			xe_gt_err(gt,
>> +				  "failed to wait for GSC FW reload before uc stop\n");
>>   		return;
>> +	}
>>   
>>   	xe_force_wake_assert_held(gt_to_fw(gt), XE_FW_GSC);
>
> Right below here there is a call to xe_gsc_wait_for_proxy_init_done(), 
> which won't work if proxy init failed. I think it might be easier to 
> just replace both the completion wait above and the proxy_wait below 
> with a call to xe_gsc_wait_for_worker_completion(), which should 
> ensure that all GSC operations have completed, no matter what they 
> were. This would have the negative effect of waiting for in-progress 
> non-init operations to complete before allowing a GT reset to go 
> through, but IMO that is an acceptable tradeoff considering that we're 
> already in a GT reset situation (unless I'm missing some other dependency)
>
>>   
>> diff --git a/drivers/gpu/drm/xe/xe_gsc.h b/drivers/gpu/drm/xe/xe_gsc.h
>> index ce390bffb163..52eab401f673 100644
>> --- a/drivers/gpu/drm/xe/xe_gsc.h
>> +++ b/drivers/gpu/drm/xe/xe_gsc.h
>> @@ -17,6 +17,7 @@ int xe_gsc_init(struct xe_gsc *gsc);
>>   int xe_gsc_init_post_hwconfig(struct xe_gsc *gsc);
>>   int xe_gsc_reinit(struct xe_gsc *gsc);
>>   void xe_gsc_wait_for_worker_completion(struct xe_gsc *gsc);
>> +bool xe_gsc_reload_in_progress(struct xe_gsc *gsc);
>>   void xe_gsc_stop_prepare(struct xe_gsc *gsc);
>>   void xe_gsc_load_start(struct xe_gsc *gsc);
>>   void xe_gsc_hwe_irq_handler(struct xe_hw_engine *hwe, u16 intr_vec);
>> diff --git a/drivers/gpu/drm/xe/xe_gsc_types.h b/drivers/gpu/drm/xe/xe_gsc_types.h
>> index 5aaa2a75861f..b7fb6cd1c123 100644
>> --- a/drivers/gpu/drm/xe/xe_gsc_types.h
>> +++ b/drivers/gpu/drm/xe/xe_gsc_types.h
>> @@ -6,6 +6,7 @@
>>   #ifndef _XE_GSC_TYPES_H_
>>   #define _XE_GSC_TYPES_H_
>>   
>> +#include <linux/completion.h>
>>   #include <linux/iosys-map.h>
>>   #include <linux/mutex.h>
>>   #include <linux/spinlock.h>
>> @@ -60,6 +61,15 @@ struct xe_gsc {
>>   		bool component_added;
>>   		/** @proxy.started: whether the proxy has been started */
>>   		bool started;
>> +		/** @proxy.init_failed: whether proxy init previously failed (protected by @lock) */
>> +		bool init_failed;
>> +		/**
>> +		 * @proxy.reload_in_progress: whether a proxy-failed post-S3
>> +		 * reload is active (protected by @lock)
>> +		 */
>> +		bool reload_in_progress;
>
> This variable is actually unrelated to proxy functionality, so IMO it 
> could be moved outside of the proxy substructure and renamed to 
> no_proxy_reload_in_progress. However, see comment below about 
> potentially dropping it.
>
>> +		/** @proxy.reload_done: signaled when a proxy-failed post-S3 reload completes */
>> +		struct completion reload_done;
>>   		/** @proxy.bo: object to store message to and from the GSC */
>>   		struct xe_bo *bo;
>>   		/** @proxy.to_gsc: map of the memory used to send messages to the GSC */
>> diff --git a/drivers/gpu/drm/xe/xe_gt.c b/drivers/gpu/drm/xe/xe_gt.c
>> index d52a4a330661..6e8ea8b5a333 100644
>> --- a/drivers/gpu/drm/xe/xe_gt.c
>> +++ b/drivers/gpu/drm/xe/xe_gt.c
>> @@ -1101,7 +1101,8 @@ int xe_gt_sanitize_freq(struct xe_gt *gt)
>>   
>>   	if ((!xe_uc_fw_is_available(&gt->uc.gsc.fw) ||
>>   	     xe_uc_fw_is_loaded(&gt->uc.gsc.fw) ||
>> -	     xe_uc_fw_is_in_error_state(&gt->uc.gsc.fw)) &&
>> +	     (xe_uc_fw_is_in_error_state(&gt->uc.gsc.fw) &&
>> +	      !xe_gsc_reload_in_progress(&gt->uc.gsc))) &&
>
> AFAIU this extra check is needed because we keep the GSC in error 
> state when we reload, right? Any reason not to just move the GSC back 
> to LOADABLE state when we decide to attempt a reload of the FW on 
> resume? We can then move it back to either transferred or error state 
> in gsc_upload_and_init, thus unblocking this function. This approach 
> should also allow a simplification of the error handling in gsc_work 
> since it won't be possible for the GSC to already be in error state.

just realized that this was answered in the changelog and it was to keep 
the pxp queries working fine. I think it might still just be easier to 
sanitize the state on reload and then just expand 
xe_pxp_get_readiness_status to return -EIO if gsc->proxy.init_failed is 
true. Maybe have an helper in the GSC file that we call from the PXP 
function.

Daniele

>
> Daniele
>
>>   	    XE_GT_WA(gt, 22019338487))
>>   		ret = xe_guc_pc_restore_stashed_freq(&gt->uc.guc.pc);
>>   
>

--------------JUsGe08oMdHByk9wD4N3wky7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <br>
    <br>
    <div class="moz-cite-prefix">On 12/22/2026 4:24 PM, Ceraolo Spurio,
      Daniele wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:787b1b43-e769-4ee1-aaa3-d9224a22fe0a@intel.com">
      
      <br>
      <br>
      <div class="moz-cite-prefix">On 12/17/2026 7:56 PM, Ward Vandewege
        wrote:<br>
      </div>
      <blockquote type="cite" cite="mid:20261218035631.6263-1-ward@jhvc.com">
        <pre wrap="" class="moz-quote-pre">On Meteor Lake, media GT1 requires GSC firmware to be loaded in hardware
for MC6 (gt-c6) entry. When GSC proxy initialization fails on boot (e.g.,
missing mei_gsc_proxy, unbound MEI, passthrough, or firmware-disabled
Intel ME), gsc_work() marks &amp;gsc-&gt;fw as XE_UC_FIRMWARE_LOAD_FAIL.

Unlike lighter GT resets or D3hot, ACPI S3 (deep) powers down the media
tile on iGPUs and resets GSC hardware (HECI1 FWSTS1 returns to 0). On
resume, xe_gsc_load_start() currently returns early on
xe_uc_fw_is_in_error_state(&amp;gsc-&gt;fw), leaving media GT1 pinned in gt-c0
(0% gt-c6) and preventing CPU package C-states deeper than PC2.

Track proxy initialization failure separately in gsc-&gt;proxy.init_failed
(protected by gsc-&gt;lock). When gsc-&gt;fw is in error solely due to a
prior proxy failure and HECI1 FWSTS1 reports that the GSC hardware is
back in reset, allow xe_gsc_load_start() to reload GSC firmware while
skipping proxy initialization on subsequent reloads and updating the
stale comment in xe_gsc_load_start().

Keep &amp;gsc-&gt;fw in XE_UC_FIRMWARE_LOAD_FAIL across proxy-failed reloads so
PXP readiness queries continue returning -EIO and concurrent GT resets
cannot overwrite the error state, track in-flight reloads with
gsc-&gt;proxy.reload_in_progress / reload_done so xe_gsc_stop_prepare()
and xe_gt_sanitize_freq() wait or defer appropriately, and clear
gsc-&gt;proxy.init_failed if a subsequent gsc_upload() fails.

Fixes: 2160f6f6e3cf (&quot;drm/xe/gsc: Do not attempt to load the GSC multiple times&quot;)
Closes: <a class="moz-txt-link-freetext" href="https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9965" moz-do-not-send="true">https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9965</a>
Signed-off-by: Ward Vandewege <a class="moz-txt-link-rfc2396E" href="mailto:ward@jhvc.com" moz-do-not-send="true">&lt;ward@jhvc.com&gt;</a>
---
v3:
- Keep &amp;gsc-&gt;fw in XE_UC_FIRMWARE_LOAD_FAIL during proxy-failed post-S3
  reloads (returning early from the error-state branch in
  xe_gsc_load_start()) so PXP readiness queries continue returning -EIO
  and concurrent GT resets cannot overwrite LOAD_FAIL (Sashiko).
- Track in-flight proxy-failed reloads with gsc-&gt;proxy.reload_in_progress
  and reload_done under gsc-&gt;lock so xe_gsc_stop_prepare() waits cleanly
  and xe_gt_sanitize_freq() does not lift WA_22019338487 prematurely
  (Sashiko).
- Clear gsc-&gt;proxy.init_failed on gsc_upload() failure (and return -ENODEV
  on -EEXIST when proxy failed), and reset proxy reload state in
  xe_gsc_reinit() (Sashiko).
- Avoid redundant unlocked XE_UC_FIRMWARE_LOAD_FAIL write when gsc-&gt;fw is
  already in error state (Sashiko).

v2:
- Drop xe_gsc_proxy_component_bound() and never re-attempt proxy init
  after a prior proxy init failure (Daniele).
- Drop redundant gsc-&gt;proxy.init_failed = false reset (Daniele).

Tested v3 on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles: GT1
gt-c6 ~100% and CPU PC8 ~69-78% after both resumes, with clean HuC
re-authentication and GSC reload without proxy.

Note: My address is not yet on the CI allowlist, so Patchwork will not
auto-trigger CI; a manual retest from a Patchwork project owner would be
appreciated once v3 looks good.

Note: An AI coding assistant was used to assist with source analysis and
drafting; all drm-tip builds, S3 cycles, and hardware measurements were
run and verified on physical hardware by the author.

 drivers/gpu/drm/xe/xe_gsc.c       | 132 +++++++++++++++++++++++++++---
 drivers/gpu/drm/xe/xe_gsc.h       |   1 +
 drivers/gpu/drm/xe/xe_gsc_types.h |  10 +++
 drivers/gpu/drm/xe/xe_gt.c        |   3 +-
 4 files changed, 132 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
index 8edb8cee3cbd..567a7fc94063 100644
--- a/drivers/gpu/drm/xe/xe_gsc.c
+++ b/drivers/gpu/drm/xe/xe_gsc.c
@@ -187,6 +187,14 @@ static int gsc_fw_is_loaded(struct xe_gt *gt)
 			      HECI1_FWSTS1_INIT_COMPLETE;
 }
 
+static bool gsc_fw_is_in_reset(struct xe_gt *gt)
+{
+	u32 fwsts1 = xe_mmio_read32(&amp;gt-&gt;mmio, HECI_FWSTS1(MTL_GSC_HECI1_BASE));
+
+	return REG_FIELD_GET(HECI1_FWSTS1_CURRENT_STATE, fwsts1) ==
+	       HECI1_FWSTS1_CURRENT_STATE_RESET;
+}
+
 static int gsc_fw_wait(struct xe_gt *gt)
 {
 	/*
@@ -265,8 +273,13 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
 	struct xe_gt *gt = gsc_to_gt(gsc);
 	struct xe_tile *tile = gt_to_tile(gt);
 	unsigned int fw_ref;
+	bool proxy_failed;
 	int ret;
 
+	spin_lock_irq(&amp;gsc-&gt;lock);
+	proxy_failed = gsc-&gt;proxy.init_failed;
+	spin_unlock_irq(&amp;gsc-&gt;lock);</pre>
      </blockquote>
      <br>
      Why do we need locking around gsc-&gt;proxy.init_failed?
      gsc_upload_and_init is called from a work&nbsp;<span style="white-space: normal">queued by xe_gsc_load_start, so
        those can't race. The only other user I see is xe_gsc_reinit,
        which is only running post-flr, and we should already be making
        sure that the worker is not running at that point
        (xe_device_suspend calls gt_suspend prepare which eventually
        reaches xe_gsc_wait_for_worker_completion).<br>
        If there really is a risk of parallel execution that I am not
        seeing, then just reading the value under lock will not work
        because the value might change right after we release the lock.<br>
        <br>
      </span>
      <blockquote type="cite" cite="mid:20261218035631.6263-1-ward@jhvc.com">
        <pre wrap="" class="moz-quote-pre">+
 	if (tile-&gt;primary_gt &amp;&amp; XE_GT_WA(tile-&gt;primary_gt, 14018094691)) {
 		fw_ref = xe_force_wake_get(gt_to_fw(tile-&gt;primary_gt), XE_FORCEWAKE_ALL);
 
@@ -285,10 +298,20 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
 	if (tile-&gt;primary_gt &amp;&amp; XE_GT_WA(tile-&gt;primary_gt, 14018094691))
 		xe_force_wake_put(gt_to_fw(tile-&gt;primary_gt), fw_ref);
 
-	if (ret)
+	if (ret) {
+		if (ret == -EEXIST)
+			return proxy_failed ? -ENODEV : -EEXIST;
+
+		if (proxy_failed) {</pre>
      </blockquote>
      <br>
      This could use a comment to explain why we clear the
      proxy.init_failed in this case<br>
      <br>
      <blockquote type="cite" cite="mid:20261218035631.6263-1-ward@jhvc.com">
        <pre wrap="" class="moz-quote-pre">+			spin_lock_irq(&amp;gsc-&gt;lock);
+			gsc-&gt;proxy.init_failed = false;
+			spin_unlock_irq(&amp;gsc-&gt;lock);
+		}
 		return ret;
+	}
 
-	xe_uc_fw_change_status(&amp;gsc-&gt;fw, XE_UC_FIRMWARE_TRANSFERRED);
+	if (!proxy_failed)
+		xe_uc_fw_change_status(&amp;gsc-&gt;fw, XE_UC_FIRMWARE_TRANSFERRED);
 
 	/* GSC load is done, restore expected GT frequencies */
 	xe_gt_sanitize_freq(gt);
@@ -299,9 +322,19 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
 	if (xe_huc_is_authenticated(&amp;gt-&gt;uc.huc, XE_HUC_AUTH_VIA_GUC))
 		xe_huc_auth(&amp;gt-&gt;uc.huc, XE_HUC_AUTH_VIA_GSC);
 
+	if (proxy_failed) {
+		xe_gt_info(gt,
+			   &quot;GSC FW reloaded without proxy (previous proxy init failed)\n&quot;);
+		return -ENODEV;
+	}
+
 	ret = xe_gsc_proxy_start(gsc);
-	if (ret)
+	if (ret) {
+		spin_lock_irq(&amp;gsc-&gt;lock);
+		gsc-&gt;proxy.init_failed = true;
+		spin_unlock_irq(&amp;gsc-&gt;lock);
 		return ret;
+	}
 
 	xe_gt_dbg(gt, &quot;GSC proxy init completed\n&quot;);
 
@@ -372,10 +405,27 @@ static void gsc_work(struct work_struct *work)
 
 	if (actions &amp; GSC_ACTION_FW_LOAD) {
 		ret = gsc_upload_and_init(gsc);
-		if (ret &amp;&amp; ret != -EEXIST)
-			xe_uc_fw_change_status(&amp;gsc-&gt;fw, XE_UC_FIRMWARE_LOAD_FAIL);
-		else
+		if (ret &amp;&amp; ret != -EEXIST) {
+			if (!xe_uc_fw_is_in_error_state(&amp;gsc-&gt;fw))
+				xe_uc_fw_change_status(&amp;gsc-&gt;fw, XE_UC_FIRMWARE_LOAD_FAIL);
+		} else {
 			xe_uc_fw_change_status(&amp;gsc-&gt;fw, XE_UC_FIRMWARE_RUNNING);
+		}
+
+		spin_lock_irq(&amp;gsc-&gt;lock);
+		if (gsc-&gt;proxy.reload_in_progress) {
+			gsc-&gt;proxy.reload_in_progress = false;
+			complete_all(&amp;gsc-&gt;proxy.reload_done);
+			spin_unlock_irq(&amp;gsc-&gt;lock);
+
+			/*
+			 * Restore WA_22019338487 freq cap once the post-S3
+			 * reload has finished (whether it succeeded or failed).
+			 */
+			xe_gt_sanitize_freq(gt);
+		} else {
+			spin_unlock_irq(&amp;gsc-&gt;lock);
+		}
 	}
 
 	if (actions &amp; GSC_ACTION_SW_PROXY)
@@ -408,6 +458,7 @@ int xe_gsc_init(struct xe_gsc *gsc)
 	gsc-&gt;fw.type = XE_UC_FW_TYPE_GSC;
 	INIT_WORK(&amp;gsc-&gt;work, gsc_work);
 	spin_lock_init(&amp;gsc-&gt;lock);
+	init_completion(&amp;gsc-&gt;proxy.reload_done);
 
 	/* The GSC uC is only available on the media GT */
 	if (tile-&gt;media_gt &amp;&amp; (gt != tile-&gt;media_gt)) {
@@ -509,6 +560,17 @@ int xe_gsc_init_post_hwconfig(struct xe_gsc *gsc)
 	return err;
 }
 
+bool xe_gsc_reload_in_progress(struct xe_gsc *gsc)
+{
+	bool reloading;
+
+	spin_lock_irq(&amp;gsc-&gt;lock);
+	reloading = gsc-&gt;proxy.reload_in_progress;
+	spin_unlock_irq(&amp;gsc-&gt;lock);</pre>
      </blockquote>
      <br>
      Same issue with locking here, if there is an actual risk of racing
      here then we can't just lock read and unlock as the value might
      change after unlock.<br>
      <br>
      <blockquote type="cite" cite="mid:20261218035631.6263-1-ward@jhvc.com">
        <pre wrap="" class="moz-quote-pre">+
+	return reloading;
+}
+
 void xe_gsc_load_start(struct xe_gsc *gsc)
 {
 	struct xe_gt *gt = gsc_to_gt(gsc);
@@ -518,15 +580,37 @@ void xe_gsc_load_start(struct xe_gsc *gsc)
 		return;
 
 	/*
-	 * The GSC HW is only reset by driver FLR or D3cold entry. We don't
-	 * support the former at runtime, while the latter is only supported on
-	 * DGFX, for which we don't support GSC. Therefore, if GSC failed to
-	 * load previously there is no need to try again because the HW is
-	 * stuck in the error state.
+	 * On iGPUs, the GSC HW survives GT resets and D3hot, and at runtime is
+	 * only reset by driver FLR or ACPI S3 (D3cold is only supported on DGFX,
+	 * for which we don't support GSC). If GSC failed to load previously,
+	 * only retry when it failed solely at proxy init and the HW is back in
+	 * reset (e.g., after S3 resume) so media GT can re-enter MC6.
 	 */
 	xe_assert(xe, !IS_DGFX(xe));
-	if (xe_uc_fw_is_in_error_state(&amp;gsc-&gt;fw))
+	if (xe_uc_fw_is_in_error_state(&amp;gsc-&gt;fw)) {
+		bool proxy_failed;
+
+		spin_lock_irq(&amp;gsc-&gt;lock);
+		proxy_failed = gsc-&gt;proxy.init_failed &amp;&amp;
+			       !gsc-&gt;proxy.reload_in_progress;</pre>
      </blockquote>
      <br>
      It shouldn't be possible to be here while the worker is still
      running, so reload_in_progress should be guaranteed to be false at
      this point (and below).<br>
      Also, same question about locking for
      gsc-&gt;proxy.reload_in_progress as for gsc-&gt;proxy.init_failed.<br>
      <br>
      <blockquote type="cite" cite="mid:20261218035631.6263-1-ward@jhvc.com">
        <pre wrap="" class="moz-quote-pre">+		spin_unlock_irq(&amp;gsc-&gt;lock);
+
+		if (!proxy_failed || !gsc_fw_is_in_reset(gt))
+			return;
+
+		spin_lock_irq(&amp;gsc-&gt;lock);
+		if (!gsc-&gt;proxy.init_failed || gsc-&gt;proxy.reload_in_progress) {
+			spin_unlock_irq(&amp;gsc-&gt;lock);
+			return;
+		}
+		gsc-&gt;proxy.reload_in_progress = true;
+		reinit_completion(&amp;gsc-&gt;proxy.reload_done);
+		gsc-&gt;work_actions |= GSC_ACTION_FW_LOAD;
+		spin_unlock_irq(&amp;gsc-&gt;lock);
+
+		queue_work(gsc-&gt;wq, &amp;gsc-&gt;work);
 		return;
+	}
 
 	/* GSC FW survives GT reset and D3Hot */
 	if (gsc_fw_is_loaded(gt)) {
@@ -561,6 +645,12 @@ int xe_gsc_reinit(struct xe_gsc *gsc)
 	if (!xe_uc_fw_is_loadable(&amp;gsc-&gt;fw))
 		return 0;
 
+	spin_lock_irq(&amp;gsc-&gt;lock);
+	gsc-&gt;proxy.init_failed = false;
+	gsc-&gt;proxy.reload_in_progress = false;
+	complete_all(&amp;gsc-&gt;proxy.reload_done);
+	spin_unlock_irq(&amp;gsc-&gt;lock);
+
 	return xe_uc_fw_reinit(&amp;gsc-&gt;fw);
 }
 
@@ -569,8 +659,24 @@ void xe_gsc_stop_prepare(struct xe_gsc *gsc)
 	struct xe_gt *gt = gsc_to_gt(gsc);
 	int ret;
 
-	if (!xe_uc_fw_is_loadable(&amp;gsc-&gt;fw) || xe_uc_fw_is_in_error_state(&amp;gsc-&gt;fw))
+	if (!xe_uc_fw_is_loadable(&amp;gsc-&gt;fw))
+		return;
+
+	if (xe_uc_fw_is_in_error_state(&amp;gsc-&gt;fw)) {
+		if (!xe_gsc_reload_in_progress(gsc))
+			return;
+
+		/*
+		 * Wait for an in-flight proxy-failed post-S3 reload (FW upload
+		 * and HuC auth) before stopping the GT so we neither reset
+		 * mid-load nor stall waiting for proxy init that is skipped.
+		 */
+		if (!wait_for_completion_timeout(&amp;gsc-&gt;proxy.reload_done,
+						 msecs_to_jiffies(1000)))
+			xe_gt_err(gt,
+				  &quot;failed to wait for GSC FW reload before uc stop\n&quot;);
 		return;
+	}
 
 	xe_force_wake_assert_held(gt_to_fw(gt), XE_FW_GSC);</pre>
      </blockquote>
      <br>
      Right below here there is a call to
      xe_gsc_wait_for_proxy_init_done(), which won't work if proxy init
      failed. I think it might be easier to just replace both the
      completion wait above and the proxy_wait below with a call to
      xe_gsc_wait_for_worker_completion(), which should ensure that all
      GSC operations have completed, no matter what they were. This
      would have the negative effect of waiting for in-progress non-init
      operations to complete before allowing a GT reset to go through,
      but IMO that is an acceptable tradeoff considering that we're
      already in a GT reset situation (unless I'm missing some other
      dependency)<br>
      <br>
      <blockquote type="cite" cite="mid:20261218035631.6263-1-ward@jhvc.com">
        <pre wrap="" class="moz-quote-pre"> 
diff --git a/drivers/gpu/drm/xe/xe_gsc.h b/drivers/gpu/drm/xe/xe_gsc.h
index ce390bffb163..52eab401f673 100644
--- a/drivers/gpu/drm/xe/xe_gsc.h
+++ b/drivers/gpu/drm/xe/xe_gsc.h
@@ -17,6 +17,7 @@ int xe_gsc_init(struct xe_gsc *gsc);
 int xe_gsc_init_post_hwconfig(struct xe_gsc *gsc);
 int xe_gsc_reinit(struct xe_gsc *gsc);
 void xe_gsc_wait_for_worker_completion(struct xe_gsc *gsc);
+bool xe_gsc_reload_in_progress(struct xe_gsc *gsc);
 void xe_gsc_stop_prepare(struct xe_gsc *gsc);
 void xe_gsc_load_start(struct xe_gsc *gsc);
 void xe_gsc_hwe_irq_handler(struct xe_hw_engine *hwe, u16 intr_vec);
diff --git a/drivers/gpu/drm/xe/xe_gsc_types.h b/drivers/gpu/drm/xe/xe_gsc_types.h
index 5aaa2a75861f..b7fb6cd1c123 100644
--- a/drivers/gpu/drm/xe/xe_gsc_types.h
+++ b/drivers/gpu/drm/xe/xe_gsc_types.h
@@ -6,6 +6,7 @@
 #ifndef _XE_GSC_TYPES_H_
 #define _XE_GSC_TYPES_H_
 
+#include &lt;linux/completion.h&gt;
 #include &lt;linux/iosys-map.h&gt;
 #include &lt;linux/mutex.h&gt;
 #include &lt;linux/spinlock.h&gt;
@@ -60,6 +61,15 @@ struct xe_gsc {
 		bool component_added;
 		/** @proxy.started: whether the proxy has been started */
 		bool started;
+		/** @proxy.init_failed: whether proxy init previously failed (protected by @lock) */
+		bool init_failed;
+		/**
+		 * @proxy.reload_in_progress: whether a proxy-failed post-S3
+		 * reload is active (protected by @lock)
+		 */
+		bool reload_in_progress;</pre>
      </blockquote>
      <br>
      This variable is actually unrelated to proxy functionality, so IMO
      it could be moved outside of the proxy substructure and renamed to
      no_proxy_reload_in_progress. However, see comment below about
      potentially dropping it.<br>
      <br>
      <blockquote type="cite" cite="mid:20261218035631.6263-1-ward@jhvc.com">
        <pre wrap="" class="moz-quote-pre">+		/** @proxy.reload_done: signaled when a proxy-failed post-S3 reload completes */
+		struct completion reload_done;
 		/** @proxy.bo: object to store message to and from the GSC */
 		struct xe_bo *bo;
 		/** @proxy.to_gsc: map of the memory used to send messages to the GSC */
diff --git a/drivers/gpu/drm/xe/xe_gt.c b/drivers/gpu/drm/xe/xe_gt.c
index d52a4a330661..6e8ea8b5a333 100644
--- a/drivers/gpu/drm/xe/xe_gt.c
+++ b/drivers/gpu/drm/xe/xe_gt.c
@@ -1101,7 +1101,8 @@ int xe_gt_sanitize_freq(struct xe_gt *gt)
 
 	if ((!xe_uc_fw_is_available(&amp;gt-&gt;uc.gsc.fw) ||
 	     xe_uc_fw_is_loaded(&amp;gt-&gt;uc.gsc.fw) ||
-	     xe_uc_fw_is_in_error_state(&amp;gt-&gt;uc.gsc.fw)) &amp;&amp;
+	     (xe_uc_fw_is_in_error_state(&amp;gt-&gt;uc.gsc.fw) &amp;&amp;
+	      !xe_gsc_reload_in_progress(&amp;gt-&gt;uc.gsc))) &amp;&amp;</pre>
      </blockquote>
      <br>
      AFAIU this extra check is needed because we keep the GSC in error
      state when we reload, right? Any reason not to just move the GSC
      back to LOADABLE state when we decide to attempt a reload of the
      FW on resume? We can then move it back to either transferred or
      error state in gsc_upload_and_init, thus unblocking this function.
      This approach should also allow a simplification of the error
      handling in gsc_work since it won't be possible for the GSC to
      already be in error state.<br>
    </blockquote>
    <br>
    just realized that this was answered in the changelog and it was to
    keep the pxp queries working fine. I think it might still just be
    easier to sanitize the state on reload and then just expand
    xe_pxp_get_readiness_status to return -EIO if
    gsc-&gt;proxy.init_failed is true. Maybe have an helper in the GSC
    file that we call from the PXP function.<br>
    <br>
    Daniele<br>
    <br>
    <blockquote type="cite" cite="mid:787b1b43-e769-4ee1-aaa3-d9224a22fe0a@intel.com"><br>
      Daniele<br>
      <br>
      <blockquote type="cite" cite="mid:20261218035631.6263-1-ward@jhvc.com">
        <pre wrap="" class="moz-quote-pre"> 	    XE_GT_WA(gt, 22019338487))
 		ret = xe_guc_pc_restore_stashed_freq(&amp;gt-&gt;uc.guc.pc);
 
</pre>
      </blockquote>
      <br>
    </blockquote>
    <br>
  </body>
</html>

--------------JUsGe08oMdHByk9wD4N3wky7--
