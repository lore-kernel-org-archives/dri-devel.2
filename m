Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2C4606A32A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ij8Oiz5T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A962E10E2CB;
	Wed,  2 Dec 2026 05:37:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CB4310E2CB;
 Wed,  2 Dec 2026 05:37:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796189866; x=1827725866;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Np7WAN9OBtnHXGFy4GC5YnxFshmGF+XeePJLnM+F0Z8=;
 b=Ij8Oiz5TmhqH8HFCnVgZbf7SaaYLAjTDr9xQGpCdjvsWuo93F+DvXHK5
 r1pYm2NiJy0MLIx4ytKE91gFYlHQioC8ENk7by8ue/4ro/01DT0tA2nYV
 tGjWboNOk4CzAUkLseHAWGRRi9WxuUkK5EOZhOBXC3LcZ12s0ZZwt7ZBv
 rX1lsbJbEalqqZWHgHqXzU1NB5dgpL8qqLy4mzySjoG3z2gw8scOO0gJU
 NBbJ5eocdTUENYbRF7GojbztDAfq9paPtSKgwEnChXT8dwZtRV3nZRbgo
 cbXiLjYkllZFRWHYTG+7KUgsHDWhOKU2/McQVFAD7szzbDjOQPcdFN6aj g==;
X-CSE-ConnectionGUID: izfGbqQdQUaRnYZ54SChfA==
X-CSE-MsgGUID: O7XDTG9bQTOvNccOmTYr9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5007080"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5007080"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 21:37:43 -0800
X-CSE-ConnectionGUID: aEwE1pYZR3K3PL/5ZJWv2w==
X-CSE-MsgGUID: MwxxoCrPRQO9pK/uIdZ6QA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13270106"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 21:37:40 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:37:39 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 21:37:39 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.4) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:37:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uV6ldf4l19Sk+YJ//BQBjpcucbbsJveL4rKS5Mxxa7jtS5ecr+rC8Cky4ikO/oWkuh5uLxT7CaAL390VdI/mBq55fE4zGpk7ZX8ibRFivNwvRJ2Hh493tL3FlLhoI7RJSgqLTKwThu6t2nEaVJsRSF3HNWTGuhLUvWfO9KH8dTYvNhp1xbj+Da93XQfQY2eyX0yEi3qdIA7Q+ZRNVrRngqI08xuO04e0JPpZiCFogiXcW4JYwBBRA4kfDEX0W2pSGy5bb6oQDd3m/Zlv9SSAJFbhwN4SH3DcOnsCzhiguXOxZt7HUzQXbIOKPzfxVrOzDILY4r5+1+MLAanUr2beQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Np7WAN9OBtnHXGFy4GC5YnxFshmGF+XeePJLnM+F0Z8=;
 b=Tw5NFIYOBjjmmKWmy5PDTRJmMSYHeMatc/37Al8lL8ca3ULbMVX0x29CBb4SGOkQ4AofhVOYNLU+Lnp/3fppcdMgxpiMC7xIuX2+OtzqYohZ0ibiwvDX0fQq1f+v77cIvUf/8W2zYyYp5PbdG+buLKf+h71IkKLISQp3otqGcktYyy6U2EbPbe4aLvMEUbbhOsD0asMMC8rHM1Ot0TzYGw5+ag/dtDPDVb7o6dBv2OTyI0/lMZNwTHx0ksEQDlVevWoYy9Wk2252yZYQ4PJmLxxvurOkDcsplPNp9uF9W5AHVo8UZo7ysp+q7cOSpF/DwNGmQ8u1ZQ8u+QHRxrss+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 CH0PR11MB8235.namprd11.prod.outlook.com (2603:10b6:610:187::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:37:37 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:37:37 +0000
Message-ID: <32a0015f-aa9f-4b14-8156-14a770fcdc61@intel.com>
Date: Wed, 2 Dec 2026 11:07:28 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 3/3] drm/xe: Expose retired VRAM pages via drm-ras
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Aravind Iddamsetty
 <aravind.iddamsetty@linux.intel.com>, Tejas Upadhyay
 <tejas.upadhyay@intel.com>, Himal Prasad Ghimiray
 <himal.prasad.ghimiray@intel.com>
References: <cover.1796060999.git.rodrigo.vivi@intel.com>
 <21df333f4b1e83c0f5bad75c17dac68fee415155.1796060999.git.rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <21df333f4b1e83c0f5bad75c17dac68fee415155.1796060999.git.rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0144.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b9::11) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|CH0PR11MB8235:EE_
X-MS-Office365-Filtering-Correlation-Id: 614b45e3-58d2-49fd-702d-08df50365f8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|260925021911599003|260925021311599003|260925022911599003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: jViGiRMw1tn2qrGCj8+PG6s5WwFZPZ+EVEK1QA9nYgPUX+uO7NFvBzBKGQEuRkFzxPRmzy8hVbIOTVZEYt/4OCEyO9kTQHNCSP/AfyfT5K+MNGpGQ22kheW3ar+m/1xrDDuhf6zXNasRHE+mzaBFKPIU65S8AoftQq93afgB2gl50F4/yvN25YAtQT0Xkv7P07FXu9aevdHYfdTha9g/RZ1P7rxlqwTPQ4B8B9zHVelJ+Kz9Q6yG/Z3zi/KsmgqalUOf3ZR6Wqktt6Gr4iXBVoDQ0g6V+Yz3txsVCQltlerO78VSEtB49uRjYpHzwbvJdBHq2ylMvEvi5QTJxYTt1HMaN5gcd8xtGKYsGqFfw8BidTp6muAMK11RT/0uUuYTXqdXTkuNrMnsH4WWhp/vvzK9t9PG8iSpymE+ycmpdsaETIR5XsuyLbQ6aLGzv1vMjEtJepds0f+rUIcxNRlBhqEdJ3AXhGJFcFPJVLKG3UOFZ2Nv8tTzr3Gpdez7ZX+QDxzZwBCvQjn0bbA2396RmHU7AS2P5/LbW++1ISNAdteV7/DqBSLSYHV/ZEmCzcPe7tZsyOLmypXr/tIxoTCMNENPxx5UWG7yXmdj6Nahq3qYGq9rH3+pTsgx2yq+tGYY9ZLcQ1ROubAXvBQNokNc9UXh+7GnzZWfhy0Y6ff6R9I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cklkTzBVckF0dTNzRmhFYm4veXFnV1FOREkvdWRsN2VJN3BJc0d4VGZ3WWNM?=
 =?utf-8?B?eURZcUdwRXh6Y1NmeUIrMndRRmx6L09rd1hvMmVzQzdGYXVQcCtwQ2lITFQw?=
 =?utf-8?B?NEgzdTlqcytxWjNjWjJiT0YwYjhBWTVzNnZ3MzJUdHF1blJldFJLMG9zaTht?=
 =?utf-8?B?QS84MkFqTCtzQTAwR01RYkN2M01rUVd3WEN1ang3ZHMxOXRDV1lxVEIwRTBZ?=
 =?utf-8?B?eWpzand5aWllQnhKdG1ycE1Qd0xFUzFrN3BZZWU1ZjA2em40WWxFdzBxZWwx?=
 =?utf-8?B?NWQrOXM1Q21TZGttY0s5TEtONEZwRXl6NVpBNnQ5bUNwbk1oYjlMQjVXaVFR?=
 =?utf-8?B?SDZyMzZmcUc4YUZkZXNweFhIVXpEYUUvR2NhQkY3TklPV29jYTZxMGpzM3pz?=
 =?utf-8?B?RjV6MzRxNDFsVy9Vc2ZKdW5UUnovanRvTERzdEpOMURIcnBjZ2JjNjg0M1Rv?=
 =?utf-8?B?NHV0L3krZTJuT2s2YkpmZTF4WUtwZGdaVmtlNWdIWitLUFh5blYvTGQwY0tv?=
 =?utf-8?B?eEdJQXRnZzErSW9PMEVidWgwM3p2QzZqMDRpSDhrRllJZzc2cEMwRW9Ja0xO?=
 =?utf-8?B?R3RSRG83Nno2SVJ5eW1MSFRLUElWUW9hNzRyZ3hxMGNyNWV5Z0tSTUtXcndR?=
 =?utf-8?B?MXI5T2l3bGhaL0NjY0F6TFk1N0FsZ0RIZ1dVUE1ETDhGcDJ6bmNtRHdTSng0?=
 =?utf-8?B?OVk0VjRMNGNiNThURC95K3kza1Q4UDJkSnFRZkZtdzBrVWFmTzRhc1Azemg1?=
 =?utf-8?B?Z0ErQnJDS3lmcVppWkQwbklXaFRxdHowaE94dGQ3NFlVcWYreTdlOE5sVWZQ?=
 =?utf-8?B?cG41RnlGM28xVTFsOUFSUlhuQ3VzWmtjWURSWHpVcnAvOXRmQ0QzUkF1aHFz?=
 =?utf-8?B?OFQzdHJUUjVzeUdzcExiZzA0bExtdjl3RUZlSGVTVWhSSTA5YVo1dm5tcGRs?=
 =?utf-8?B?a3c5eFN4QTQwMVE1RXB4OSs2WWNjSG1IMHI1QVo1K2tmR0xpWTAyZm5qbm4z?=
 =?utf-8?B?RXJMZjFkdGhhbks1K2RRajFWQnpaWnp6Y1FqRUNmWFM5cUFITGs5OHhtTmda?=
 =?utf-8?B?R3g4dkxGUmNhRjdXUUd0U25iMVI2b0p1RXAzalRXUEEydVpXWHFjemdDRm90?=
 =?utf-8?B?T0s1ZmY3Q01pRE52TEpsVWUvRmVZVVA0aGFrcVNTWHhTbEpzZUpZZVpKeGQx?=
 =?utf-8?B?cjJPcFNONkgzeGdkU2ExSG1KTElrNUtYZ1lMWVB2Q0VWQW5SUm9Ub1NZRDlZ?=
 =?utf-8?B?NzJHejVMV2pIQXYrZ1NFQWtkekVDVHBLSk9oWDBkV2NJcEdwaVFMMnpKNyti?=
 =?utf-8?B?am9ic3VGUEg2dnl5VEpsblRNYS9NT1FPZnZTWDNVRjR6dDh0Q2ZoTk84Vk5q?=
 =?utf-8?B?TFllR1NhcmNlUDNBRkpaRmY3bHd1WHdSTlovZVVsRy9vWmF4UVVGOXdQcDlO?=
 =?utf-8?B?SHNTSlg0VjUxdFZ0bmg4QVVWa1REWThndmQwVU1scWZJZHdNK1ZHbVUrcjl2?=
 =?utf-8?B?QnBPSFpHSm9OdVNqekdIakxlT0VMMDdUSlFOdjREdWdnOVgzZUNYckgxdXhL?=
 =?utf-8?B?MVBDbzAra1JsbVVDcFNhakl4NkprTndraVRVemhpR2ZrTjdiNzhvaEdkWnJD?=
 =?utf-8?B?WFgrVW0wSGV2UmFsbVVtUURxSVRFYVpKdDhKaWhmTCtJZkkrQktzb1FtdEM1?=
 =?utf-8?B?R2t6MWxrcFlDZURZYmROUlRjNGxwaElsbzl2QjdoTk1sNjFZekV6Rkl0V2pB?=
 =?utf-8?B?cEI5WjMwV3ZHaEZjdHFZSGF0c1o2WVQ0WjZ4Vmo3N1FGdTFTVmUveWFsSzlh?=
 =?utf-8?B?V2psVjBRdmFyOWxDSXJsc0tUSmQyQXFtQjhoWkhwTWgvZ3M5dFQrUnZzcGM3?=
 =?utf-8?B?Zk13a09sWjRkcGR1bUQzWjdRWDRYVXVFNGFLWUxNYnYxYjAyOTBnMDNTaVZl?=
 =?utf-8?B?Z3V3QjNFN0k5UnNvb0FtSTFDaTUzUzJNNVBmbUUwTy9zbXR0V0ZlZFloWmJx?=
 =?utf-8?B?ZnBjY1JXMjkyMzF1bGoyM1N3R3FNK29MeE1ublF0b0pWV09mL2Y2dDFMc3lx?=
 =?utf-8?B?eU5IZTRVbjE2TWxmbGw4anlVb2lOWlFweDR1MmNPcSt2eVNRUlc2cHlqcTVi?=
 =?utf-8?B?NXFXd2xXblM0blphMGIzVzNSMlJuSUFac1Vvek5JTmxTdGZBNVg2Qyt2cG82?=
 =?utf-8?B?OTBOYjIvWHlmRGhlMUROSDdjeUtmM3FzY0pSMWpEbXpWSmMwZmJLejBxWlBm?=
 =?utf-8?B?Sm1KMUdjMlAzUllCTXpxWlZJUHNWMWJlcElMelFzN3ZRb3JGa0htOW5nT29i?=
 =?utf-8?B?TUZoUFEzT1JsRWFKak5xMFk1RURMZTdOV3lXa2ROdG9IUmF2ZnFGdz09?=
X-Exchange-RoutingPolicyChecked: VGd5jvkxQMQo5goatGEmqYaSma47CWxM79YGDZLd9tFQ2IhOihwsjME/EykY8JXOYEtb9HXLIGMH29RY+gtQ64suxuyEF9VBy7gE7w2nbT6u1fYoiLJVcukm5jr9pzV8B+RLmHAlgCyXjrgjMAfaJWey6DKIa3cUuXmcC5PHMUZdMDCKPDXtEPsDMEVku20Pymx4kHuHMRkqYCyTtp6DfVvazXIVhamMsfSllFxNrOjTJhYnyLvqoKIgp267863s3cp61cBPFcqdXlsh08s8EAoRyj12ljT1XeHSwBRfupO19NYnjKgsxhJ+loS5tM0ntpTCdy1Hyoc4jSTW2fJZKA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 614b45e3-58d2-49fd-702d-08df50365f8d
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:37:37.2896 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vjGkpa2o1QnVfdK+sRtet7OvlaehCVQOFxFelTBODcedmG4Sk/XpnomkyTOukWbLbA3DvqystAamKkz09GZ7Og==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR11MB8235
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 30-11-2026 23:23, Rodrigo Vivi wrote:
> From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>
> Retired VRAM pages are only visible through the vram_bad_pages debugfs
> file today. Register a drm-ras retired-pages node so userspace gets
> them, and the maximum number of pages that can be retired, through a
> stable interface.
>
> The snapshot of the dump is taken in one pass over the page lists of
> each VRAM manager, under its lock.
>
> v3 (Rodrigo+LLM):
>   - Use the drm-ras retired-pages node type, which replaces the nested
>     retired-resources layout (Jakub).
>   - Walk the lists under mgr->lock instead of RCU, which they are not
>     protected by, and stop reading the buddy blocks (Sashiko).
>   - Add a generation counter for interrupted dumps.
>   - Keep the vram_bad_pages debugfs file for now.
>   - Remove deprecated Assisted-by tag.
>
> v4 (Rodrigo+LLM):
>   - Register the node at the end of xe_ras_init(), once the retired page
>     lists are fetched. That point is only reached with a system
>     controller, which replaces the XE_CRESCENTISLAND check and keeps the
>     node off VFs (local Sashiko).
>   - Report the list generation also when no page is left (local Sashiko).
>
> v6 (Rodrigo+LLM):
>   - Add the pages to the drm-ras snapshot in one pass over the page
>     lists, instead of a walk per page, and drop the generation counter
>     (Riana).
>   - Do not read the pages of an unplugged device (Riana).
>   - Return -EINVAL when firmware reports no max pages (Riana).
>   - Do not register the node when page offlining is disabled, and do not
>     fail probe if the registration fails (Riana).
>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Signed-off-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
> Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Reviewed-by: Riana Tauro <riana.tauro@intel.com> (#xe_drm_ras)
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_drm_ras.c      | 78 ++++++++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_drm_ras.h      |  1 +
>   drivers/gpu/drm/xe/xe_ras.c          |  2 +
>   drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 58 +++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |  2 +
>   5 files changed, 141 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_drm_ras.c b/drivers/gpu/drm/xe/xe_drm_ras.c
> index 86c589437a9f..7490281095ae 100644
> --- a/drivers/gpu/drm/xe/xe_drm_ras.c
> +++ b/drivers/gpu/drm/xe/xe_drm_ras.c
> @@ -13,6 +13,7 @@
>   #include "xe_device_types.h"
>   #include "xe_drm_ras.h"
>   #include "xe_ras.h"
> +#include "xe_ttm_vram_mgr.h"
>   #include "xe_wedge.h"
>   
>   static const char * const error_components[] = DRM_XE_RAS_ERROR_COMPONENT_NAMES;
> @@ -272,6 +273,83 @@ static int register_nodes(struct xe_device *xe)
>   	return ret;
>   }
>   
> +static int query_retired_pages(struct drm_ras_node *node, struct drm_ras_retired_pages *list)
> +{
> +	struct xe_device *xe = node->priv;
> +	int idx, ret;
> +
> +	if (!drm_dev_enter(&xe->drm, &idx))
> +		return -ENODEV;
> +
> +	ret = xe_ttm_vram_get_retired_pages(xe, list);
> +
> +	drm_dev_exit(idx);
> +
> +	return ret;
> +}
> +
> +static int query_retired_pages_info(struct drm_ras_node *node,
> +				    struct drm_ras_retired_pages_info *info)
> +{
> +	struct xe_device *xe = node->priv;
> +	int idx, ret = 0;
> +
> +	if (!drm_dev_enter(&xe->drm, &idx))
> +		return -ENODEV;
> +
> +	info->max_pages = xe_ras_get_max_pages(xe);
> +	if (!info->max_pages)
> +		ret = -EINVAL;
> +
> +	drm_dev_exit(idx);
> +
> +	return ret;
> +}
> +
> +/**
> + * xe_drm_ras_register_retired_pages() - Register the retired VRAM pages node
> + * @xe: xe device instance
> + *
> + * Called once the retired page lists are populated.
> + *
> + * Return: 0 on success, negative error code otherwise.
> + */
> +int xe_drm_ras_register_retired_pages(struct xe_device *xe)
> +{
> +	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
> +	struct drm_ras_node *node;
> +	int ret;
> +
> +	if (!xe->info.has_drm_ras || xe_ras_get_disable_vram_page_offline(xe))

This is failing build now because of a recent change.
commit a6276b686dd3607638d8d24049253ff62def784d  drm/xe: Invert 
vram_page_offline configfs attribute

Riana

> +		return 0;
> +
> +	node = drmm_kzalloc(&xe->drm, sizeof(*node), GFP_KERNEL);
> +	if (!node)
> +		return -ENOMEM;
> +
> +	node->device_name = kasprintf(GFP_KERNEL, "%04x:%02x:%02x.%d",
> +				      pci_domain_nr(pdev->bus), pdev->bus->number,
> +				      PCI_SLOT(pdev->devfn), PCI_FUNC(pdev->devfn));
> +	if (!node->device_name)
> +		return -ENOMEM;
> +
> +	node->node_name = "vram-retired-pages";
> +	node->type = DRM_RAS_NODE_TYPE_RETIRED_PAGES;
> +	node->query_retired_pages = query_retired_pages;
> +	node->query_retired_pages_info = query_retired_pages_info;
> +	node->priv = xe;
> +
> +	ret = drm_ras_node_register(node);
> +	if (ret) {
> +		drm_err(&xe->drm, "Failed to register DRM RAS retired pages node (%pe)\n",
> +			ERR_PTR(ret));
> +		cleanup_node_param(node);
> +		return ret;
> +	}
> +
> +	return drmm_add_action_or_reset(&xe->drm, cleanup_node, node);
> +}
> +
>   /**
>    * xe_drm_ras_event() - Report drm-ras error event to userspace
>    * @xe: xe device structure
> diff --git a/drivers/gpu/drm/xe/xe_drm_ras.h b/drivers/gpu/drm/xe/xe_drm_ras.h
> index 723229b2cffb..a6fc2255986d 100644
> --- a/drivers/gpu/drm/xe/xe_drm_ras.h
> +++ b/drivers/gpu/drm/xe/xe_drm_ras.h
> @@ -13,6 +13,7 @@ struct xe_device;
>   	for (i = 0; i < DRM_XE_RAS_ERR_SEV_MAX; i++)
>   
>   int xe_drm_ras_init(struct xe_device *xe);
> +int xe_drm_ras_register_retired_pages(struct xe_device *xe);
>   void xe_drm_ras_event(struct xe_device *xe, u32 component, u32 severity, u32 value);
>   
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index f8113530068d..2dd1391724c9 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -1523,6 +1523,8 @@ int xe_ras_init(struct xe_device *xe)
>   	get_offline_list(xe);
>   	get_offline_queue(xe);
>   
> +	xe_drm_ras_register_retired_pages(xe);
> +
>   	/*
>   	 * During probe, process and log any errors detected by firmware while the driver was not
>   	 * loaded. Critical errors such as Punit and CSC are reported through Pcode init failure,
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> index 36d47de8b11b..7658ce9f1bd9 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> @@ -10,6 +10,7 @@
>   #include <drm/drm_managed.h>
>   #include <drm/drm_drv.h>
>   #include <drm/drm_buddy.h>
> +#include <drm/drm_ras.h>
>   #include <uapi/drm/xe_drm.h>
>   
>   #include <drm/ttm/ttm_placement.h>
> @@ -625,6 +626,63 @@ u64 xe_ttm_vram_get_avail(struct ttm_resource_manager *man)
>   	return avail;
>   }
>   
> +/**
> + * xe_ttm_vram_get_retired_pages - Get a snapshot of the retired VRAM pages
> + * @xe: xe device instance
> + * @list: drm-ras snapshot to add the retired pages to
> + *
> + * Return: 0 on success, negative error code otherwise.
> + */
> +int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_pages *list)
> +{
> +	struct xe_ttm_vram_offline_resource *pos;
> +	struct drm_ras_retired_page page;
> +	struct xe_tile *tile;
> +	u8 id;
> +	int ret;
> +
> +	for_each_tile(tile, xe, id) {
> +		struct xe_vram_region *vr = tile->mem.vram;
> +		struct ttm_resource_manager *man;
> +		struct xe_ttm_vram_mgr *mgr;
> +
> +		man = ttm_manager_type(&xe->ttm, XE_PL_VRAM0 + id);
> +		if (!man || !vr)
> +			continue;
> +		mgr = to_xe_ttm_vram_mgr(man);
> +
> +		guard(mutex)(&mgr->lock);
> +
> +		list_for_each_entry(pos, &mgr->offlined_pages, offlined_link) {
> +			page = (struct drm_ras_retired_page) {
> +				.address = pos->addr + vr->dpa_base,
> +				.size = PAGE_SIZE,
> +				.status = DRM_RAS_RETIRED_PAGE_STATUS_RETIRED,
> +			};
> +
> +			ret = drm_ras_retired_pages_add(list, &page);
> +			if (ret)
> +				return ret;
> +		}
> +
> +		list_for_each_entry(pos, &mgr->queued_pages, queued_link) {
> +			page = (struct drm_ras_retired_page) {
> +				.address = pos->addr + vr->dpa_base,
> +				.size = PAGE_SIZE,
> +				.status = pos->status == XE_PAGE_RESERVE_FAIL ?
> +					  DRM_RAS_RETIRED_PAGE_STATUS_FAILED :
> +					  DRM_RAS_RETIRED_PAGE_STATUS_PENDING,
> +			};
> +
> +			ret = drm_ras_retired_pages_add(list, &page);
> +			if (ret)
> +				return ret;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
>   static int xe_ttm_vram_purge_page(struct xe_device *xe, struct xe_bo *bo)
>   {
>   	u32 q_flag = DRM_XE_EXEC_QUEUE_BAN_REASON_PAGE_OFFLINE;
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> index d77f067d197b..7fdcd9836148 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> @@ -9,6 +9,7 @@
>   #include "xe_ttm_vram_mgr_types.h"
>   
>   enum dma_data_direction;
> +struct drm_ras_retired_pages;
>   struct xe_device;
>   struct xe_tile;
>   struct xe_vram_region;
> @@ -33,6 +34,7 @@ void xe_ttm_vram_get_used(struct ttm_resource_manager *man,
>   			  u64 *used, u64 *used_visible);
>   int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr);
>   int xe_ttm_vram_inject_fault(struct xe_device *xe);
> +int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_pages *list);
>   
>   static inline struct xe_ttm_vram_mgr_resource *
>   to_xe_ttm_vram_mgr_resource(struct ttm_resource *res)
