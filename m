Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7239C606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 17:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ldrGMUfK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E99910E53D;
	Thu, 31 Dec 2026 17:09:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03F1010E306;
 Thu, 31 Dec 2026 17:09:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798736967; x=1830272967;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=CG1S6Pbb1d4vxe2SDALtd0pH875rLFSRHEIPztLkEKI=;
 b=ldrGMUfKJsuvE7JkWTo8XY3EqFAowzNCojuac6rVGFvgWAEeVSJOHqgI
 ouKp4ray3EXoxMtPx9ZpQ4Epau2S4YUnwZH1LVl37HCuzflF2u/htoX+0
 ggrfMZzLVsTT/zULvXIyr+GV+1PcmMrtslYI375wTZu39iCC6GHWr4HhY
 uOrtaDHrCLGC6Lm6iEUfUERANwcE7N7O0ZctCN14YYbAD782uDaHwJreX
 exNhaT93Cd8bRnfcxatKulKDQI3yj7AfZ7yjSQZG3gyCjMXx823mJGn57
 2CS+5noyfzYy+uW5D2qgA3TQl2ptYvaWkIZC9bIVepAq/ycxo8HHuwvIP Q==;
X-CSE-ConnectionGUID: f1OmiAdvSAKLUtlRBltsmA==
X-CSE-MsgGUID: nSKPKKqPR2yi8j8s6TrtbA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7532978"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7532978"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 09:09:26 -0800
X-CSE-ConnectionGUID: mnOHHhZwSEu9bDxRpviSKw==
X-CSE-MsgGUID: uv94N0unT1yYWsj1txac+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; d="scan'208";a="20886115"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 09:09:26 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 09:09:25 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 09:09:25 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.11) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 09:09:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bp9Mt06wZ+MCq2h8J+d4pSSSJxxBFkhxGu5HP0zRhtiyfdHV82lxGIBqUlsbzJWAEdVv6dRNJa0GWnbpjLs5EmdddiqwUJDaJM7fLzH8SwiF4MArHQDjTbWaSOD4XyQcwCI8n5F21L+8sBDnLyvmBVnWymcQqSZphez5AC8UbkQe4994VWn1/TzJMUe3GKxs/ZygbkqESDnvTU2b31UWRo2J6cUM4PmAv6mBFCJbzFthCbcN/mo7sk6cssn+KzuhMeOm6ZksOgfdTRBivWlITttxUGE9bdSxupWNd/Y8pAGoF0LG+2d1pRGIdXRaNwgBXDHoK+VarRlg1s+VLHHsYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CG1S6Pbb1d4vxe2SDALtd0pH875rLFSRHEIPztLkEKI=;
 b=oq3Anab3nn1yjAu+IlSJg5q9SH7YOW7sxUfXghfBCFvpCgF374YzsMlR+14ptdJSAqxBpFsPjmU1xCozLOgPhK7sdRzfjp9NqeIkXAKe15aUCKfDvuXeBzAolnWHkb5+DxoDuO5DFjVyRWfXGRYN4awpyDC3kU41i2bL/8sAgVej3LnE35NhRz6fQRyF293WxTfwcY9y22fHbiUtXDuWxGGX2p4J40pSK9ohlwc6QzYJlkLbIpdYIPtpC89/rX/rk/45KjIowMQsyBrx80T+7Jc6zAeoQLHMsKfyJ0/V0F8nm+dLeyX11nfgueR4no68cQzyhIVCefojS/z1JF/4GA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6440.namprd11.prod.outlook.com (2603:10b6:930:33::9)
 by CH3PR11MB8188.namprd11.prod.outlook.com (2603:10b6:610:15e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 17:09:20 +0000
Received: from CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757]) by CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757%6]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 17:09:20 +0000
Message-ID: <0f70924c-266f-4f26-a502-4a95b05e1775@intel.com>
Date: Thu, 31 Dec 2026 22:39:08 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 15/19] drm/i915/display: Program the DP symbol based
 timing generator
To: Arun R Murthy <arun.r.murthy@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@linux.intel.com>,
 <chaitanya.kumar.borah@intel.com>, <uma.shankar@intel.com>,
 <suraj.kandpal@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v11-15-e306d093b529@intel.com>
Content-Language: en-US
From: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-15-e306d093b529@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0120.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d0::6) To CY5PR11MB6440.namprd11.prod.outlook.com
 (2603:10b6:930:33::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6440:EE_|CH3PR11MB8188:EE_
X-MS-Office365-Filtering-Correlation-Id: 933ceea3-cfde-425e-0cb6-08df6760cf74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|11063799006|56012099006|4143699003|3023799007|22082099003|18002099003|260925022911599003|260925021911599003|260925021311599003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: sq/UcTlEUL0fA/V+MQ615NLAUHz1BS5cDKero0iWwFTrbfCarRS5bsCYsfrGa1gDDp1P/F/CcPghFtgfDPlZ7G1b5/rNKpf6RC2gPKTurT41s10BO3WWxc+oHSz86GjVdQdzt5CnWi81f1NYhGOKl/HoSkpD7+HeGcd4siQwHphQm+VOBzJtC5K6AzqrrGD8v/icNVwXyg8fWJWb3Ck+kHg8whdj6VbAnTFXMfPG80J2SMX+uKqLR6Ct2BPieNvtVDqFAdfE94Co5cMUaPWaf1vsejUVEGNxBzcuw8QGkvY9oF1xCblzxieGJH5g6+W6+/3E6Rn/Ehz9NrVqfYoXGO48aIJNdA/J++KnirnQRGKfqOKvYdUqx42jPu34euyhB3RnRzBFlRCyqO9h7yalkJLRlWko4Zh8PH6gQTc60Vy+P57KrPcmvCLPpqm4YfZpy40Nzrc0rNS+CFEUEBPyfPwu8Vgtzj2WifyzbUE1kVXpBVx1dd1xgWI5PIxfHcjKybo3q5qFtCX4YepX7I8Gx8si6EVCUC3qF3C7poTnI2ArSo4N2zxVvGlzxc7cA2F6GAvebER30sxeNTOS7RjyeLm3biPpV4u4ezUpcH0TaM5x1iG4R69OCEm1T8ctUhXJZeCfnHJ9qusR8G1lbrC2wwATQvXcdY/PbLLy7Um59A0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6440.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(3023799007)(22082099003)(18002099003)(260925022911599003)(260925021911599003)(260925021311599003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(10067099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M3BtblVJTzZWbmxUM2g5YklYUVg0dmIvenlFMlhnRllnZUJ0VFFYa1J4S0tq?=
 =?utf-8?B?RG9uN2dXWU5DYmdoL0owZVpyMG8yaFpCMEJ6bFplYThhUWxxdCtsYnpjZWJ5?=
 =?utf-8?B?bDd0MzFWOUgwVytlVzVxaXJFTHBVaXJwV211MkdQWWF2eEcwVFk2bm5vS1hr?=
 =?utf-8?B?ZzVka0dxSjA1eTdTbzdnTERxb09MVWNEcWZCMis0cmxlOEdRdyt1eHkydndv?=
 =?utf-8?B?bGdGK1RwYUJCNUc4M2xqV3JDVFlraFQxOGtWSm4wd3E3MmpteVI5bklFSGQw?=
 =?utf-8?B?Y2hBenNIaVoyY1IvdW5veVN0cnN2ZHUyVzFpOFlmMnpwT3dRVmg3bUNWT2Yz?=
 =?utf-8?B?TmNFOWVUSFpQU2dyZ0VkMWdwcjQyeGpRNHQvZ1RxTDB4NFkzVnZsb0RWUlJ0?=
 =?utf-8?B?YUladlAvR21EYWV5OFN2SXdnZzFDa3hGalNyZWpESW92NTRmMmhoVzFZZjBV?=
 =?utf-8?B?Ly9IU3lvcUZ2dDBFQjdOYUM3eHhGV2g5NmFlbGNrNTRCNzNPemNMMUxmTjVM?=
 =?utf-8?B?bzF5MFVPMEZhdmZubzlWY0YvTkFXc0pJbFIyNzlJVmZjMlQ1K3pyVFN2K1Ns?=
 =?utf-8?B?V0RmeDVLQ0UwdkQrVEl0L2k1OXFjNGVMUkFReVVRUUh4VHdoQjQvcG5pSVBP?=
 =?utf-8?B?SXEyR2VCZDBtc3RaaGtFcDdFOWlaY3JEN0N4NUFhRFJZQ0l6K0hPeXBub3lt?=
 =?utf-8?B?UjFGR25MRHRIbTZ5aHFUN2VGQ3BXblUzeVJBeEtYbmJYY2I5SGZadUJXYVZR?=
 =?utf-8?B?TEYrZ0tqMVVudlFhaXpEVVY0YXdlNVJwWnpvbEpwMUxoLzM5ZXJrSW5FZmV4?=
 =?utf-8?B?aWI0MCt2YWRVMDBQQkxPK1FFNlNqV3NOYTlROFdLaldXWEl2aGJJL3pzYWx6?=
 =?utf-8?B?aGFuc2hxR0o2VTdRNDJMYkd5MlhJbko2ZWhwNTRzTXZSMkRNS2s5TG5USlA4?=
 =?utf-8?B?aVNodVNxMXhBbU9yWjNQeVNVQ1NYeXcwZWdxTlFFMTJLZ1dRY1hwbDV4NXBQ?=
 =?utf-8?B?OEIrZFB4a3lMSzhzemJQaUtBTUtyL0V5ZzNFNk5jQUJ3emNTRXQ0bnp6UGFh?=
 =?utf-8?B?R0YveTg4V1ZhTXdRTm1OR2tqT05TbDN5REFBTDRneHZ2SmFCR0NGSDNvWkNZ?=
 =?utf-8?B?SW5ZYklMWk83ekR3VXhkZS9JSEhvMVd0a2JjZWJBczJNZHE3WEg0cnYvM3dl?=
 =?utf-8?B?dnBMTUJJZE00WFdMVXdxK1ZBUmdUSjBHRlRSZ2NzMUgrSjNBd0prdnovN0s5?=
 =?utf-8?B?YlMyNk55UVhKWjJyVU5KaXJxZktneUo5RWtZak1MQ1d1eml4bzhYdU9NanRX?=
 =?utf-8?B?dkFyRlhmSytuV3d0SmdCMmJTR2ZUSDBHNWJCMGZHVXhDeEhzNjhSdkp1OFVa?=
 =?utf-8?B?M0V0TkI2K0ZCNlI0c2w4V0JBeEEzekRuRzk2cExWQkMvaVkwT0pBUU1uZCtC?=
 =?utf-8?B?ZlIyL3Y3cFloNVNBZHBKcERZQlYvOGpPZ1h2VGk3YzFmZEVsajJ2NkRKYTlj?=
 =?utf-8?B?RCtUTEprVE9GMStlNUt5dUpTVjB5YTNrNzhMVm93S1dacTlrUGo3cVBqWDl0?=
 =?utf-8?B?amF6Wkc3NCtNZjBtSWxnZldQQ0t5K2I2SXZnWGdKNUxZbzRZZWd0aEt0NUZC?=
 =?utf-8?B?V0Y5NWl3Z3p6SmozTklVS241VmczVG1YYjIyUU1sREhydnNUcjEvS0dKUTYw?=
 =?utf-8?B?SkpMd21ZMm5PMWhXeUZsS2tMbzVhZGFKVCt4YStMSmRVM3BHOTYrd0VXczJ5?=
 =?utf-8?B?WU56V2xXdUJFQzhwZCtmMm9STUxiVURKV0ZsMm5peHQ4TmcvL0c0L1N1L1Nt?=
 =?utf-8?B?NEhoMkZDcHdFbTZyWUQvSWhIL09XdlFVUFF6d2dVVU9yRUhVSjRsOFp1amhs?=
 =?utf-8?B?MkhCQUE3U3EvQlFCU1F2T1JBbjJ5U3FlRWUrQUcrM0RVdzdtTGp6K3d5S091?=
 =?utf-8?B?U3Y4VGVyY01BYlo2VTJNMjFLSUFzekYzVTd0SnBMdHh3ajhkVnFBcWVpdUVE?=
 =?utf-8?B?ZHVLMHo3VUVxNENNdlpFVkZhMitwY2YyUlozdG5KMWR4cEtrR1NWVlpiR0FG?=
 =?utf-8?B?SVlFVHk5ZHdKTVNUaDh4bXFKYk9KVHZsWUVlZVc0Nk5OQ043bkxFZnczalYv?=
 =?utf-8?B?L2xTaTdmU1E3WjBCSWZpdVFHc2svUWIwSnhMTGZ4QkNiV3VIQk5UNVgrUEd1?=
 =?utf-8?B?QWtpSDd0dEQ4Y2RKM1llZ2lqeXE5dE01MjRDRWg5c0FaRnN2R2hMcXk3bFI1?=
 =?utf-8?B?aW0zTVQ1YWJkYUlMa242WlkyV0NjaTVaSjNXUUE3TGw4akF4UUsvN0U2cVE0?=
 =?utf-8?B?SVExbEFsMzhWQi81TGtSaGVpVW9TUmcya1pudkc4MEhmbXlkelFMRDZiZi83?=
 =?utf-8?Q?f9QGxQmWahD/5RzZxh3KdhXCVmRWnUgJawXXMwJPQBFj2?=
X-MS-Exchange-AntiSpam-MessageData-1: dI5I9TnWXT9v7Q==
X-Exchange-RoutingPolicyChecked: g3iswNlGYhQqUV/ECedSRywbMpSH5G5+3v+vqAhZeY19FmcAADLIVtk4cY1EaQRFEMmyvcvJgO0nWee3bA3Ws/PTKyHAUVc6cEWO3RJKsoY+JhLBlkYV0OhVwapXUVWDlaD6OLUcfOMnfXzLXUGp1Fjy2qeD2Iwc7anFoqwKbbNvTIX+unRS46xuhE/kg9ejF/tpPvgbQsZRQrV0yHjzXZnMhf74RqHCs/xV1YuwUpwtJ5BL0P7rwX3QYPNJmIgJK45LcwWRdGdJfWN+n8+eeVRRR+A/AARWEAkzs8mct+7aBY3m55i9XM2NtjfY5aVSJ/6QwBjYwJq7joq4pUaFOA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 933ceea3-cfde-425e-0cb6-08df6760cf74
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6440.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 17:09:20.5863 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lVLwmZBkYRVpFkp2EPkyob8Dqqeh8iq3cEkHgZDE+WQOU/fGq66/jSxyR+Hazuse4Djm5U0Hp3lQJfT8MFVmf4I3cJhdM5vXPyjahEYJiOLTfcoa5oExN+rN5v84C/t3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8188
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
> Program the 128 bit LL symbol Data M/N before the LINK_N write which
> arms the double buffered update, the LL symbol HACT/HTOTAL/CHUNK_SIZE
> along with the other transcoder timings, and enable the timing
> generator via TRANSCONF.DP_Symbol_TG_Enable before the transcoder is
> enabled. Read out the state, and disable the timing generator when
> disabling the transcoder.
>
> v3: Remove redundant HAS_DP_SYMBOL_TG (Jani)
>      Use intel_de_read64_2x32()
> v8: Split the audio Hblank Early handling to a separate patch (Chaitanya)
> v9: Clear also TRANS_LLSYM_CHUNK_SIZE when disabling the symbol TG
>      (Sashiko)
>
> Bspec: 68849, 68922, 68943, 69961
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_ddi.c     |  2 +
>   drivers/gpu/drm/i915/display/intel_display.c | 93 ++++++++++++++++++++++++++++
>   drivers/gpu/drm/i915/display/intel_display.h |  1 +
>   3 files changed, 96 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
> index 983c9758706b7945993134a677a295197a5dd09f..497db4a660078d8e9ac79a13eb7b7f74ceb6f91d 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -4134,6 +4134,7 @@ static void intel_ddi_read_func_ctl_dp_sst(struct intel_encoder *encoder,
>   			REG_FIELD_GET(TRANS_DDI_MST_TRANSPORT_SELECT_MASK, ddi_func_ctl);
>   
>   	intel_cpu_transcoder_get_m1_n1(crtc, cpu_transcoder, &crtc_state->dp_m_n);
> +	intel_cpu_transcoder_get_llsym_m_n(crtc_state);
>   	intel_cpu_transcoder_get_m2_n2(crtc, cpu_transcoder, &crtc_state->dp_m2_n2);
>   
>   	crtc_state->enhanced_framing =
> @@ -4170,6 +4171,7 @@ static void intel_ddi_read_func_ctl_dp_mst(struct intel_encoder *encoder,
>   			REG_FIELD_GET(TRANS_DDI_MST_TRANSPORT_SELECT_MASK, ddi_func_ctl);
>   
>   	intel_cpu_transcoder_get_m1_n1(crtc, cpu_transcoder, &crtc_state->dp_m_n);
> +	intel_cpu_transcoder_get_llsym_m_n(crtc_state);
>   
>   	if (DISPLAY_VER(display) >= 11)
>   		crtc_state->fec_enable =
> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
> index 2919e04d9ae89b21f22ddaaf7afe4e3d97416c6a..a08a448c8945e3d4aa9da690aa576de3f7c86506 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -596,6 +596,15 @@ void intel_disable_transcoder(const struct intel_crtc_state *old_crtc_state)
>   
>   	if ((val & TRANSCONF_ENABLE) == 0)
>   		intel_wait_for_pipe_off(old_crtc_state);
> +
> +	/* Disable the DP symbol based timing generator */
> +	if (old_crtc_state->dp_symbol_tg.enable) {
> +		intel_de_rmw(display, TRANSCONF(display, cpu_transcoder),
> +			     TRANSCONF_DP_SYMBOL_TG_ENABLE, 0);
> +		intel_de_write(display, TRANS_LLSYM_HACT(display, cpu_transcoder), 0);
> +		intel_de_write(display, TRANS_LLSYM_HTOTAL(display, cpu_transcoder), 0);
> +		intel_de_write(display, TRANS_LLSYM_CHUNK_SIZE(display, cpu_transcoder), 0);
> +	}
>   }
>   
>   void intel_set_plane_visible(struct intel_crtc_state *crtc_state,
> @@ -1670,6 +1679,52 @@ static void hsw_set_frame_start_delay(const struct intel_crtc_state *crtc_state)
>   		     HSW_FRAME_START_DELAY(crtc_state->framestart_delay - 1));
>   }
>   
> +static void intel_cpu_transcoder_set_llsym_m_n(const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state);
> +	enum transcoder transcoder = crtc_state->cpu_transcoder;
> +	const struct intel_dp_symbol_tg *tg = &crtc_state->dp_symbol_tg;
> +
> +	if (!tg->enable)
> +		return;
> +
> +	/*
> +	 * These are double buffered, updated by the LINK_N write in
> +	 * intel_set_m_n(), so must be written before that.
> +	 */
> +	intel_de_write(display, DP_LLSYM_DATAM(display, transcoder, 0),
> +		       lower_32_bits(tg->data_m[0]));
> +	intel_de_write(display, DP_LLSYM_DATAM(display, transcoder, 1),
> +		       upper_32_bits(tg->data_m[0]));
> +	intel_de_write(display, DP_LLSYM_DATAM_EXT(display, transcoder, 0),
> +		       lower_32_bits(tg->data_m[1]));
> +	intel_de_write(display, DP_LLSYM_DATAM_EXT(display, transcoder, 1),
> +		       upper_32_bits(tg->data_m[1]));
> +	intel_de_write(display, DP_LLSYM_DATAN(display, transcoder, 0),
> +		       lower_32_bits(tg->data_n[0]));
> +	intel_de_write(display, DP_LLSYM_DATAN(display, transcoder, 1),
> +		       upper_32_bits(tg->data_n[0]));
> +	intel_de_write(display, DP_LLSYM_DATAN_EXT(display, transcoder, 0),
> +		       lower_32_bits(tg->data_n[1]));
> +	intel_de_write(display, DP_LLSYM_DATAN_EXT(display, transcoder, 1),
> +		       upper_32_bits(tg->data_n[1]));
> +}
> +
> +void intel_cpu_transcoder_get_llsym_m_n(struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state);
> +	enum transcoder transcoder = crtc_state->cpu_transcoder;
> +	struct intel_dp_symbol_tg *tg = &crtc_state->dp_symbol_tg;
> +
> +	if (!tg->enable)
> +		return;
> +
> +	tg->data_m[0] = intel_de_read64_2x32(display, DP_LLSYM_DATAM(display, transcoder, 0));
> +	tg->data_m[1] = intel_de_read64_2x32(display, DP_LLSYM_DATAM_EXT(display, transcoder, 0));
> +	tg->data_n[0] = intel_de_read64_2x32(display, DP_LLSYM_DATAN(display, transcoder, 0));
> +	tg->data_n[1] = intel_de_read64_2x32(display, DP_LLSYM_DATAN_EXT(display, transcoder, 0));
> +}
> +
>   static void hsw_configure_cpu_transcoder(const struct intel_crtc_state *crtc_state)
>   {
>   	struct intel_display *display = to_intel_display(crtc_state);
> @@ -1680,6 +1735,7 @@ static void hsw_configure_cpu_transcoder(const struct intel_crtc_state *crtc_sta
>   		intel_cpu_transcoder_set_m1_n1(crtc, cpu_transcoder,
>   					       &crtc_state->fdi_m_n);
>   	} else if (intel_crtc_has_dp_encoder(crtc_state)) {
> +		intel_cpu_transcoder_set_llsym_m_n(crtc_state);
>   		intel_cpu_transcoder_set_m1_n1(crtc, cpu_transcoder,
>   					       &crtc_state->dp_m_n);
>   		intel_cpu_transcoder_set_m2_n2(crtc, cpu_transcoder,
> @@ -2927,6 +2983,19 @@ void intel_set_transcoder_timings(const struct intel_crtc_state *crtc_state,
>   		intel_de_write(display, DP_MIN_HBLANK_CTL(transcoder),
>   			       crtc_state->min_hblank);
>   	}
> +
> +	if (crtc_state->dp_symbol_tg.enable &&
> +	    transcoder != TRANSCODER_CMTG0 &&
> +	    transcoder != TRANSCODER_CMTG1) {
> +		const struct intel_dp_symbol_tg *tg = &crtc_state->dp_symbol_tg;
> +
> +		intel_de_write(display, TRANS_LLSYM_HACT(display, transcoder),
> +			       TRANS_LLSYM_HACT_VAL(tg->hactive - 1));
> +		intel_de_write(display, TRANS_LLSYM_HTOTAL(display, transcoder),
> +			       TRANS_LLSYM_HTOTAL_VAL(tg->htotal - 1));
> +		intel_de_write(display, TRANS_LLSYM_CHUNK_SIZE(display, transcoder),
> +			       TRANS_LLSYM_CHUNK_SIZE_VAL(tg->chunk_size));
> +	}
>   }
>   
>   void intel_set_transcoder_timings_lrr(const struct intel_crtc_state *crtc_state,
> @@ -3093,6 +3162,26 @@ static void intel_get_transcoder_timings(struct intel_crtc *crtc,
>   	if (DISPLAY_VER(display) >= 30)
>   		pipe_config->min_hblank = intel_de_read(display,
>   							DP_MIN_HBLANK_CTL(cpu_transcoder));
> +
> +	if (HAS_DP_SYMBOL_TG(display)) {
> +		tmp = intel_de_read(display, TRANSCONF(display, cpu_transcoder));
> +
> +		if (tmp & TRANSCONF_DP_SYMBOL_TG_ENABLE) {
> +			struct intel_dp_symbol_tg *tg = &pipe_config->dp_symbol_tg;
> +			u32 hact, htotal, chunk_size;
> +
> +			hact = intel_de_read(display, TRANS_LLSYM_HACT(display, cpu_transcoder));
> +			htotal = intel_de_read(display,
> +					       TRANS_LLSYM_HTOTAL(display, cpu_transcoder));
> +			chunk_size = intel_de_read(display,
> +						   TRANS_LLSYM_CHUNK_SIZE(display, cpu_transcoder));
> +
> +			tg->enable = true;
> +			tg->hactive = REG_FIELD_GET(TRANS_LLSYM_HACT_MASK, hact) + 1;
> +			tg->htotal = REG_FIELD_GET(TRANS_LLSYM_HTOTAL_MASK, htotal) + 1;
> +			tg->chunk_size = REG_FIELD_GET(TRANS_LLSYM_CHUNK_SIZE_MASK, chunk_size);
> +		}
> +	}
>   }
>   
>   static void intel_joiner_adjust_pipe_src(struct intel_crtc_state *crtc_state)
> @@ -3417,6 +3506,10 @@ static void hsw_set_transconf(const struct intel_crtc_state *crtc_state)
>   	    crtc_state->output_format != INTEL_OUTPUT_FORMAT_RGB)
>   		val |= TRANSCONF_OUTPUT_COLORSPACE_YUV_HSW;
>   
> +	/* Must be set before the transcoder is enabled, so only on modeset */
> +	if (crtc_state->dp_symbol_tg.enable)
> +		val |= TRANSCONF_DP_SYMBOL_TG_ENABLE;
> +
>   	intel_de_write(display, TRANSCONF(display, cpu_transcoder), val);
>   	intel_de_posting_read(display, TRANSCONF(display, cpu_transcoder));
>   }
> diff --git a/drivers/gpu/drm/i915/display/intel_display.h b/drivers/gpu/drm/i915/display/intel_display.h
> index fbba7b9b4181ee9f3d42e5b18927af8f303dea44..60f4dfcfd44b3cce18d1c9ad8fdeb87663656d12 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.h
> +++ b/drivers/gpu/drm/i915/display/intel_display.h
> @@ -440,6 +440,7 @@ void intel_cpu_transcoder_get_m2_n2(struct intel_crtc *crtc,
>   				    enum transcoder cpu_transcoder,
>   				    struct intel_link_m_n *m_n);
>   int intel_dotclock_calculate(int link_freq, const struct intel_link_m_n *m_n);
> +void intel_cpu_transcoder_get_llsym_m_n(struct intel_crtc_state *crtc_state);
>   int intel_crtc_dotclock(const struct intel_crtc_state *pipe_config);
>   int intel_max_uncompressed_dotclock(struct intel_display *display);
>   enum intel_display_power_domain intel_port_to_power_domain(struct intel_digital_port *dig_port);
>
Changes look good to me:
Reviewed-by: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>

