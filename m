Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4213606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 18:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MXyFn73L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69DE210E631;
	Thu, 31 Dec 2026 18:25:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2AF1D10E5E8;
 Thu, 31 Dec 2026 18:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798741498; x=1830277498;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=EUHyLZxry3PHWLAyUI2/ma1NtLP7V9dB0gGsyfXUoZo=;
 b=MXyFn73L76cCW/W5geTV43/NqwbdDaGbzCIlsn3IkfrRT0SyolmCPa0o
 xERl2D5+9/93OVoCK8RDT2ltbMIvTVxFvFIEqU1GFgEPndCOsjZ9bY40T
 +uSZPbc2jRzcsL51+t6lt2IIw7M9XdIjCoZZ8KqEsZGoeoL5enIqz3Cb+
 WazYrijs94Pp9GJ90GQjVVL8BxYj+H0a5pVz0BofykP0VDTAWMA9Po5sF
 JDjGQRQQYQoMFYipG1VxWDwo/YMjalgzqAhAYPIXN6uTfwY0NSiX0ysNv
 GGWblzyLBGIllRvgd2c0XqTBg8Q5LMpxgNfvDbyUBA05GTCXvkb03b7+5 g==;
X-CSE-ConnectionGUID: uOf5CifvTg+8E8v0O3+9rA==
X-CSE-MsgGUID: UFyL3GWvSGmo8UuodaGAzA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7560432"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7560432"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 10:24:58 -0800
X-CSE-ConnectionGUID: D6XqE8q2Sbu24npd94fN+Q==
X-CSE-MsgGUID: Ghv84568SqWtBeDFqs/B4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; d="scan'208";a="20863114"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 10:24:57 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 10:24:57 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 10:24:57 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.66) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 10:24:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u2vkkm7RWxIiCZuqplf1PYMhpD6JAuZwRbgN98gnnfT+/6DeoSVJqoa7OrPJCRcPEkcXabUzgHJeySGSAs9cmNJivTqxS/LQKAAkYaUAOWm+SpEn9Pc49u7wEjl44GxXwWqoGOm+cTC4eE+bM9pfF0EjwJ3/B0jU/FSmXsXIKdOa78ZDSrt/6TxQR3BemkKYf6v0dDQxYb3FoFwfY5rsGDnySb8mztX2EnKpmz/zPZtMe5SpJC2PIf4MBtRibPI4KRiGuLIQ+wSdJ4CFg225eDWCpVj+EHyRfi5e6Kt1Dbd/Y/CZcuT7izkXmWvvQcVusj//xDnS1nOu6/51J+pc5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EUHyLZxry3PHWLAyUI2/ma1NtLP7V9dB0gGsyfXUoZo=;
 b=w/iFL0kU2vQlQmmUrKc09Xt6rOXPTC3mP8n/lxOsXAN/rT1/F2LnGq0cPReTm/9RGV5YryffwXtmzZ+oSEop75PaLevMZjwu4olvc1T9PBDSXnoMgzErBKbMSiUnTCoRrEaaOCrXXCZF+0X6S/344dWqqm6ahHl7Pxx7auScRGGduyx6WLOISAlFE75b+8SOMxOSiU5SXyICNQaXCIXDPXHUeSLdoLR5ysQVy/jXDZSMUOaVb7eS9d1jRawf1sOelfDxDRikMD0c3+ZL0cOFyz/zQprtM9ULDhJd5NTCWV2b43K+HX8EbX8sWBj3wGhmB250dQIGwIKLAnJWJ9rR8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6440.namprd11.prod.outlook.com (2603:10b6:930:33::9)
 by PH7PR11MB7988.namprd11.prod.outlook.com (2603:10b6:510:243::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.10; Thu, 31 Dec
 2026 18:24:52 +0000
Received: from CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757]) by CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757%6]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 18:24:52 +0000
Message-ID: <872bad1c-34bd-46e7-be58-1d3ff1182d47@intel.com>
Date: Thu, 31 Dec 2026 23:54:42 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 18/19] drm/i915/dp: Enable the DP symbol TG
To: Arun R Murthy <arun.r.murthy@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@linux.intel.com>,
 <chaitanya.kumar.borah@intel.com>, <uma.shankar@intel.com>,
 <suraj.kandpal@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v11-18-e306d093b529@intel.com>
Content-Language: en-US
From: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-18-e306d093b529@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0076.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d8::10) To CY5PR11MB6440.namprd11.prod.outlook.com
 (2603:10b6:930:33::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6440:EE_|PH7PR11MB7988:EE_
X-MS-Office365-Filtering-Correlation-Id: 95dbc9cc-9b4a-4247-d734-08df676b5c5b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261021123027099003|261022105027099003|261021121427099003|261022113327099003|261022075727099003|261009223027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: nwfMpNXAfGPrbyxTxzl9+9mPffqGLVjt4g/kPm/5GVPMCYI5BkZkTP8OU5QEsRuPuhoYrwG4TTStCmsIlyfg71cos3t7dXPbSaNTe+t/oNa6z6rJCD7ZIDgrDmvZ+p8LVvkjW7csn59mToFReVjzEE7/jipdhTukgjEBguzmBYkeMSfsIO0ZmuGlW4dEl80LEOhh+C5rBlc9nncaWwreTLMB6kymVs1ai8kwj7ntno4x5Z9V+RVNhPXxoOGx81Vs6NSaY+81xJpIu4IPvwUf2ZrHRqCm4Rv0627+WC0and5WXUIIA/VfbW7xZfxsxOm6n9kzQaDSLXHpVxLm+sThDVs0JEgHtrlWJi2j/x2GMxwbD81djeqrzp2xWakkMtrdUlTotkNSJoLPaE+w9M5g3+ygnKp6IpqBvwbJ76mmbMoennPgx17MOYXr3n/AsdyVbm3/mzDa+CjZRRB1H7dYDz8fJ8k1YErj7AMwgXGKEyvGLQRhtrOiFEckeTld2YFUZ7ueF2Zj2UtaXYaQKN4fWI6r4hRH0xUfj0URhzYiErYiRmhMbulHc4vKIFPRc8PuuR9drol/DKR8oMgfgwRtFO+1ou42KeS8iu/akHIg0APr4ezsZJqeSYv9ZoTrTGMxWrQD8x8Sdby5IRkE8wE+dKc9eX6JzI4c924nx6GoJnY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6440.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022113327099003)(261022075727099003)(261009223027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(4143699003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Mno2OFNjOWpUM1o2NkZ2VzdnNkpKWlF1bDZ6UzNiUU9DT0JWbFVUdEVuUzFN?=
 =?utf-8?B?cG8wTlNzVzg5UFVocnlrK1dvQU15WEJ0QlY4amYyNHR2Sjg1dVhpUE1zY0lG?=
 =?utf-8?B?d3Q1aTdqRDh1c1pLOTBIZFN1T3F3ekh6SXZYR28vQUwyUWp1U0pld0xoUUU2?=
 =?utf-8?B?NFIrRWNhQ1ZWT21DTG5xanI4bW12dHZDTlBjeW5tRTRjdVRKMGYzRWpnalcv?=
 =?utf-8?B?Qm43bSt1c3B5ZE1qa1R0THVPTzdVU0xNc2R2WEVLVmlVTkphclVLdzczT1Q2?=
 =?utf-8?B?UitTWFFjUVBPZTVhN1JzaGJ6YklsRDVEUTFMODAvQ09FN2k2Nll2YzM1R01M?=
 =?utf-8?B?dUJiRkNKUWpUVnhpNXFESUs2anVRcXhyRzQ0Nmlnalk4QWpJbUpmZjl6TFkw?=
 =?utf-8?B?Y201ZndWU3RPUUUzR2M0aFYyRVB5Zy9oK3JRRi9Za3cyUW9jTFBJNk84Mkpk?=
 =?utf-8?B?VkZYWjlTUDd5Y21OZTFqUkdBalBha01jZlluVS9TcDU3K3VDUDZwRnpUQWtB?=
 =?utf-8?B?RldCRDVYVS9pU0NTNDJWYWRVck5Pb0VBT0hDZkRPTWdzVCtibE13UHl2RTZM?=
 =?utf-8?B?bXBSZ2l6c3d5SEJHY2hUZVdCV0liQ3VpS3Y1ZUFUOW04K0hGOUJhby9KR3pV?=
 =?utf-8?B?L2plNnhPdjZqM1VOanlOUVlRMXRuNFJLOGp0OUpTQjUvMHd2dHZla2tKbDd3?=
 =?utf-8?B?UmEvcDdDU2xLby80eVgxbEZOaEtKdlJSdFFuSEErd2ZCd0VWZ1N2U1IwTlp4?=
 =?utf-8?B?Y25BRnp1NWQweXkyUXBadWZUMko3MG5wQjh4eWVhUmlBblRpTHhVazJwWE15?=
 =?utf-8?B?YlFrZWNXdHRncmwwcis5MVAyVEgyUUlkQzRGeVR3d2NjY0ZwendERzdoMGEw?=
 =?utf-8?B?T1lib3gxOTljSmRBRnFWYk9CL055bjRxVzVRajZMM2oyZnhoY2lqSmZXSW9k?=
 =?utf-8?B?Z2laQ29lSEt0aUVrZ2xGbjlNWkcwUnRCeDRVSi80dUQ5ODZibXd0RHMremVr?=
 =?utf-8?B?WUJab1ZVVkRaR0RCR2ZVcVptNjJMd2R2TU14NlJMOFZKQklwOHZ6b2d5L0hQ?=
 =?utf-8?B?YnhmclBGQmRXSGFCZEo4dnRYck1RaFcybGhzSGZFNXZvVFNGcEpCMGpycE9U?=
 =?utf-8?B?Znl2SnprSUJMM1l5NU1lZ1J4NURBQVR3a2hNK0pvTWd6V2dpSG5YOXNHMXhJ?=
 =?utf-8?B?QmxSWU5lSm92OEhoUUtwV1ZjVjY2aXVoR0U3K3ljMXlrbVRKTnJXblQ2Wkps?=
 =?utf-8?B?VVhHeGtVK0Z5QTRaTWI2aTJGRytGbXFydjZNZ1VHOUZwWTlXM3VLbEdXQnhT?=
 =?utf-8?B?S2hCNDlGblg0WVVtMWw4NG5mdmJKQTUxbHVROUQvNkVnRXlCL3o0TU5oWEUv?=
 =?utf-8?B?V0NFOVZkb1M1VUg2SEUxVy9ES2VxeWZYSW1RYUNlbWlFdkRXOXpYb1dDSDBa?=
 =?utf-8?B?Mk1iTlVaRklLTmdsOU04bzFKNUMvYUlaRWltc3FRTWlYVE12dXg0Ymc5WXl0?=
 =?utf-8?B?OEZad1RzR3RHb2VtTk1qOWVLcDFwQzJtczV3bUdGOXpDa3J5MXM1b0F5WDJP?=
 =?utf-8?B?Y1htVDdOYWVZU25DdVBPUEozOFB3dDdwTTB0NnFzNFhGM2ZnbjVOSC96VGVu?=
 =?utf-8?B?UVlqVHcyMlVmRzlFY0RhNXJTczJ1UDJsczNrR1FDbExkT1NENWtQYXZrU3Qx?=
 =?utf-8?B?Vk9RVytqbWUvTHJFR2xSN1N4WHpmMFRIMTRPQnFnSDVvdXZtUTNRb203Wmw1?=
 =?utf-8?B?UllrN1dlZEgvZGJTOU1yWU1VK2Y2TndNdkh2ci9qS2FvZktYVDMzQjRoN203?=
 =?utf-8?B?cXZnYmtra0dVbk5BM2dIVHRzejZWQlQ5UWlibHRxblh2OHg2Zi85SXlpREp4?=
 =?utf-8?B?Zm05SS9venhMVVlHeXNuSnJrUldPR2UrcXI5WHF1TUE3UjJVWkZMc3RFSGxU?=
 =?utf-8?B?V1Z6Wmlma09GK3hqS1llSG9DdTFjS2g4SFR5aHNqZG9JQUE2UlpnQ2lzOUpX?=
 =?utf-8?B?LzJFNGU4TVJmWnA1SXVoaTFJT3dQUHBPUTU5WWphaFlnVk1waFpUYVlrQXZJ?=
 =?utf-8?B?cHptOC82M3ZhZjdXenhPVy94WGxQSWtlMFNEWFZKYVZFaUJUTUFXekNFbGJ3?=
 =?utf-8?B?YlBIMnRWM1hLclVLdVg5WXd5ckVXWWdoamM5RFcwOHdVZmd2SUgvYnZoMDk4?=
 =?utf-8?B?QkR1MEZIRGJxeWhiNFB2OXU1dlNCcGZVQk9ENTN6QVh6RXNOUDltb2xvOVA3?=
 =?utf-8?B?d2hmQTZnTEVKaytjcXgwcjhtT3c4MjJCNTh1Qy9yOWFjVVR3a2RFRTExelND?=
 =?utf-8?B?L3U2V2RONUhvNHVzNjYyVHd2UWV6RWtRK010bE5yK2d3V3Q5U21tSG96SzRw?=
 =?utf-8?Q?OUGvxfkzSpG1y9KFSHYWjtbGVZFcvMWcwd23dtYEUosX4?=
X-MS-Exchange-AntiSpam-MessageData-1: 5zjT4c4z8h6eJQ==
X-Exchange-RoutingPolicyChecked: ZNIS5jeEjvqaGcTxTg8jCVtP7P70gmdbLiefQsO1bo1iQMBjz28PEBX9UkY0RvaDs0B+zLrU2+PJjQn5osp8+8rZZU1t4rh1PKkH4qrtqOz8/rcbdPpV2qCRrbt2ZBkwXE7GDTkEbHdhtkufXwE1H2VKQXcr+Z9x1owI2urTGgi8R9Owjh0rezrjkfP93HmJ55ILtEVa/rZCuyUwi0vu6YT7+Dz/bjPlZeK5VKt+KDQP3+cEq0H2QNYjAkq/69IyqzKkY6XOkA2T/NqEOI5FpC6tXINKRK3rvaaQdlBS7yV3P61HdfTs229OKpU+dk6sCMR8G89dDiGSDZTkHEFrIw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 95dbc9cc-9b4a-4247-d734-08df676b5c5b
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6440.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 18:24:51.9560 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oHMlzvj41iW0lmxwpXxKkFqPUfoH0jcXbPQWwtuJ0Bdv72OGQkuvr5/Ndh4ZSpYy0fzhU0nCkWhJ0Gq3PbD724mnvOqJ8mTS1VWlXVLwd0guYdIuTnkRoAieU1818wuu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7988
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/2026 9:07 PM, Arun R Murthy wrote:
> Enable symbol TG for 8b/10b MST and 128b/132b SST/MST on the platforms
> supporting it.
>
> v6: dropped debugfs knob (Jani N)
> v8: Split the pixel TG fallback removal to the compute patch and the
>      debugfs knob to a separate patch (Chaitanya)
> v9: Don't use the symbol TG with eDP MSO, which is only supported with
>      8b/10b SST, instead of hitting the MSO warning in the compute
>      function with a UHBR link rate (Chaitanya, Sashiko)
>      Validate the modes with the max 8b/10b config, if they don't fit the
>      UHBR one with the symbol TG, as the BW can be limited, e.g. by a DP
>      tunnel (Sashiko)
> v10: Also validate DSC modes with the max 8b/10b config when the UHBR
>      symbol TG DSC stream does not fit, e.g. with a DP tunnel (Sashiko)
>      Skip the 8b/10b fallback of the mode validation with use_max_params
>      (Sashiko)
>
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_dp.c | 83 +++++++++++++++++++++++++++++++--
>   1 file changed, 79 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index cb91337d0bcecb7ebaf9f1af8b81fdbaa9e5e847..dd3a027bab32c85a01c3d883c8b4e00f34c50ccc 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -1304,14 +1304,25 @@ bool intel_dp_has_dsc(const struct intel_connector *connector)
>   }
>   
>   /*
> - * The symbol based timing generator is to be used for 8b/10b MST and 128b/132b
> - * SST/MST, but only once all the pieces needed for that are in place, which is
> - * done by a later patch.
> + * The symbol based timing generator is used for 8b/10b MST and 128b/132b
> + * SST/MST, but not with eDP MSO, which is only supported with 8b/10b SST.
>    */
>   bool intel_dp_use_symbol_tg(const struct intel_connector *connector,
>   			    bool is_mst, bool is_uhbr)
>   {
> -	return false;
> +	struct intel_display *display = to_intel_display(connector);
> +
> +	if (!HAS_DP_SYMBOL_TG(display))
> +		return false;
> +
> +	/*
> +	 * TODO: Revisit the MSO exclusion: either cap the eDP MSO link rates to
> +	 * 8b/10b, or add MSO support to the symbol TG.
> +	 */
> +	if (!connector->mst.dp && enc_to_intel_dp(connector->encoder)->mso_link_count)
> +		return false;
> +
> +	return is_mst || is_uhbr;
>   }
>   
>   /* The max Link M/N ratio with the pixel based timing generator */
> @@ -1520,6 +1531,7 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
>   	struct intel_dp *intel_dp = intel_attached_dp(connector);
>   	enum intel_output_format output_format;
>   	int max_rate, mode_rate, max_lanes, max_link_clock;
> +	int fallback_link_clock = 0, fallback_lanes = 0;
>   	struct intel_dp_link_config max_bw_config;
>   	u16 dsc_max_compressed_bpp = 0;
>   	enum drm_mode_status status;
> @@ -1547,6 +1559,53 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
>   						  mode->htotal, 0, output_format,
>   						  link_bpp_x16, 0);
>   
> +	/*
> +	 * A UHBR config with the symbol TG can require more BW than an 8b/10b
> +	 * config with the pixel TG for the same mode. If the available BW is
> +	 * limited (e.g. by a DP tunnel) so that the mode only fits with 8b/10b,
> +	 * validate the mode with the max 8b/10b config, both without and with
> +	 * DSC. Not with use_max_params, then only the max config is used.
> +	 */
> +	if (drm_dp_is_uhbr_rate(max_link_clock) && !intel_dp->use_max_params) {
> +		struct intel_dp_link_caps_iter iter;
> +		struct intel_dp_link_config config;
> +		struct intel_dp_link_caps_order order = {
> +			.key = INTEL_DP_LINK_CAPS_ORDER_KEY_BW,
> +			.dir = INTEL_DP_LINK_CAPS_ORDER_DIR_DESC,
> +		};
> +
> +		intel_dp_link_caps_iter_start(&iter, intel_dp->link.caps, order,
> +					      INTEL_DP_LINK_CAPS_FILTER_ALL);
> +		for_each_dp_link_config(&iter, &config) {
> +			int rate, req;
> +
> +			if (drm_dp_is_uhbr_rate(config.rate))
> +				continue;
> +
> +			rate = intel_dp_max_link_data_rate(intel_dp, config.rate,
> +							   config.lane_count);
> +
> +			fallback_link_clock = config.rate;
> +			fallback_lanes = config.lane_count;
> +
> +			req = intel_dp_stream_link_required(connector, false,
> +							    config.rate, config.lane_count,
> +							    target_clock, mode->hdisplay,
> +							    mode->htotal, 0, output_format,
> +							    link_bpp_x16, 0);
> +			if ((mode_rate < 0 || mode_rate > max_rate) &&
> +			    req >= 0 && req <= rate) {
> +				max_link_clock = config.rate;
> +				max_lanes = config.lane_count;
> +				max_rate = rate;
> +				mode_rate = req;
> +			}
> +
> +			break;
> +		}
> +		intel_dp_link_caps_iter_end(&iter);
> +	}
> +
>   	/*
>   	 * We cannot determine the required pipe‑join count before knowing whether
>   	 * DSC is needed, nor can we determine DSC need without knowing the pipe
> @@ -1609,6 +1668,22 @@ intel_dp_mode_valid_format(struct intel_connector *connector,
>   								   output_format, pipe_bpp,
>   								   bw_overhead_flags);
>   			}
> +
> +			/*
> +			 * The symbol TG DSC stream can need more BW than the
> +			 * pixel TG one, retry with the max 8b/10b config.
> +			 */
> +			if (!dsc && !intel_dp_is_edp(intel_dp) && fallback_link_clock &&
> +			    drm_dp_is_uhbr_rate(max_link_clock) &&
> +			    drm_dp_sink_supports_fec(connector->dp.fec_capability))
> +				dsc = intel_dp_mode_valid_with_dsc(connector, false,
> +								   fallback_link_clock,
> +								   fallback_lanes,
> +								   target_clock, mode->hdisplay,
> +								   mode->htotal,
> +								   num_joined_pipes,
> +								   output_format, pipe_bpp,
> +								   DRM_DP_BW_OVERHEAD_FEC);
>   		}
>   
>   		if (intel_dp_joiner_needs_dsc(display, num_joined_pipes) && !dsc) {
>
This patch also adds the 8b/10b fallback to the mode validation, for the
case where the mode doesn't fit the max UHBR config with the symbol TG,
e.g. with a DP tunnel. Can we mention that in the commit message too?

With that updated:
Reviewed-by: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>

