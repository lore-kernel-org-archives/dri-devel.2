Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA8E606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 18:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OdXkWssk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F57410E412;
	Thu, 31 Dec 2026 18:11:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D32C110E412;
 Thu, 31 Dec 2026 18:10:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798740657; x=1830276657;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=W49di+lJ1xFgvtTLcEO0oJnYyDVoUCyrwOae790cSGU=;
 b=OdXkWsskRcHgf2LXyoxGqYRC4vdSjgcVuOSmUA90K62cNQ/yRG41SJSd
 WUNMVYLLBncDwNsr+dLg+XBTHQ9xe3msvQhQyOvrdfSEgWf1tH4VL0j+W
 M9qdERZlHtzlkBkO7LnzyDZYl0msGRnVjgrjA/wF8DaDgiifdNrsOaCkb
 zyPiAuNUEwnyWl8kNFMArr52ne5IE78gMZct02qqZUFvVsNuP7nIHC4/m
 sWCRUXODkypt9Gcou/u3SNeaVWw9Y7WqyTjuY2u1piGtuEaJf87auKTD0
 9J7VhQY6u/Ned1/3AdytyX8wvbwrLc93jYaCvKW09/Ew08HozCDGqA1Jd g==;
X-CSE-ConnectionGUID: F/E+lkiYT/eVgbygxVK0EA==
X-CSE-MsgGUID: NONlZjxwRmu47TAHqz3NVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="2393187"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="2393187"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 10:10:56 -0800
X-CSE-ConnectionGUID: vhSlrFDmS5qLbSwFLK18GQ==
X-CSE-MsgGUID: bpV+p2yDQ8eFEw6ctplwfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; d="scan'208";a="18766133"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 10:10:56 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 10:10:55 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 10:10:55 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.5) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 10:10:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d4TloN+vpSTQ+o4iuw9l9YRgioVHs4th5Ay9LAiJ3OOw7svWxJuT8UtckyQxBwcbCq3DdZWgZzW0sSqeS7tHhdAyjXxqiVvzojSbv1ojYlvLUUMcoC3/71kcgqGjrlIBLweI+OWr14a27xzTmCb3I5iYds5b2YJmRsoPQL6Ap88HEPJDXSTkHb1XqPAARbqGVErw7w8YzxPdE5swb2ClrA0nG+nXhTEwvkHvxSXuBr+l0SQybRn+uW2MsChUwyxNuUAUV2co5EjdtHWe8/zOG/zrV5ejtcJdpNpu3ZT6aOitxNbhT0UitdyQXu6NFykabqWu0EFFxK2+baUggrDdTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7GBNctqzg6OtRY99nJl4ncbmwILPw8h0Q2fnOwcV3mQ=;
 b=po/JOKDB5GJ0TxbMSYH6H1k9YLX+9lLIxSF06BzNI3K15862ov98j7G7phsg9Ak/hG7c3/pTb+8ctWQSSCIWFYT2XU/qUfJq1Hu1K/xtvkyDq6YNjh9eUCCKCPI8mk13lGz8MkkFaKpv5vIxP5WqxZQwD8IZafrCdSDjWsdYL8GkowwYa+2sPHVHc0jFrJGfdMy/ozbGfj7uQeiwbKXg/uRyZosz+SwfDVh4htbQ8Klj9A1yyiXGVN0sqrQnZsQp3CqU4mul8K/9HVLYb18NFVC0vw3yAf1dD/JyiNAPxoA2UCGbhZZbSI9thYO5Z9RITOLdOJkNKUc8n2bPR4qyOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6440.namprd11.prod.outlook.com (2603:10b6:930:33::9)
 by DS3PR11MB9818.namprd11.prod.outlook.com (2603:10b6:8:365::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.10; Thu, 31 Dec
 2026 18:10:48 +0000
Received: from CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757]) by CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757%6]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 18:10:48 +0000
Message-ID: <7a93c9d7-db03-4b9d-baa6-3771f5f7b174@intel.com>
Date: Thu, 31 Dec 2026 23:40:36 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 16/19] drm/i915/audio: Program the Hblank Early count
 for the symbol TG
To: Arun R Murthy <arun.r.murthy@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@linux.intel.com>,
 <chaitanya.kumar.borah@intel.com>, <uma.shankar@intel.com>,
 <suraj.kandpal@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v11-16-e306d093b529@intel.com>
Content-Language: en-US
From: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-16-e306d093b529@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0007.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:176::17) To CY5PR11MB6440.namprd11.prod.outlook.com
 (2603:10b6:930:33::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6440:EE_|DS3PR11MB9818:EE_
X-MS-Office365-Filtering-Correlation-Id: 43450d2a-d124-4886-c215-08df67696592
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|23010399003|376014|1800799024|11063799006|56012099006|4143699003|3023799007|22082099003|18002099003|261021123027099003|261021121427099003|260925022911599003|260925021911599003|260925021311599003|261028144727099003|261102123227099003|261009221227099003|261009223327099003|261022105027099003|261009223027099003|261009221727099003|261026140227099003|261026121527099003|261022075727099003|261009220027099003|10067099003;
X-Microsoft-Antispam-Message-Info: aBzByVawPxHbTjuXK2M7b4eIcKOXzczDwTPN/RXVaoZEVY4azcg05xa0SN+gnK1OoI57n7sCgT1n1WBCoUjnvTkYwTvCWA4dowseQak+XlufFzyXSx36DgUOvuYCF5TS1wv4e20vVdaNWWZmOcs1Imq1K1DITinPijJKKTBNiSc9tmuabkDWCAPM3ldkWiOSQ5XmQmJIh31ykHTRyoJRFYrNuqXK0AjQrRI+CjBgFET6i/xoXtmvVdJbs5KH13mKriXVdqPDA8/lrV8/lzNwf8Q9fsK1eUdbWgzkiKW2PfS3VuHntw6qiMHW93GO+cX0yXUBz8qMge2bw0wY8bob5J26iItwnTF4DY7+u9EmJe2mLnONZFkuVAUMGh8RzaYA8Mr/jFUrqwy9pPaBP/QbAhTTOXHh1kgQjrBOh2Y9teliooy544/pH1wdLw+CKCMdR+LvQ8og7/4OUgtSz/ku6DUfofWSNZkm1DLyMP9LdGSC5z7gUQ6s5Kq/uLW1CKIy+f2BU5Fwgb17bc4Hq9p2B7Fd2dN4pkwrh205x0O5Z1Po4kpK1P65dMxIw0M9qJ16aWrHIjis23tU1ZTgBXP8gDirIIp9kJwCehOYGVd4Ak0Otp24xcojnCZeVJSvk+/qIjx64ZuVwLqSPxLpbGI5vGXZY/6AUdzXCIlgTJd8IxM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6440.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(3023799007)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(260925022911599003)(260925021911599003)(260925021311599003)(261028144727099003)(261102123227099003)(261009221227099003)(261009223327099003)(261022105027099003)(261009223027099003)(261009221727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261009220027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZTlmNTQwQk9zVUM1MUNvNGFOcXh0RlBmdGR6Njd2MGZVM3BSUnRUZlloek9I?=
 =?utf-8?B?ZkliaWd4TUdYeW55RDg2eWUxbUNqdDdndHVyZE5tbGhYOXZmM0ZnU0Jyd3Vr?=
 =?utf-8?B?MzJmb01sRVpZVnJ0WnBMczlPaUtSSkxaWWVHd0djM0dNeURjc3F2ajVYYU93?=
 =?utf-8?B?Uk5wbU12RU5uMHI0R2MvUERhVkJzczlnaTJlbjhZOW9nZHZlc1E0eXNyVk1D?=
 =?utf-8?B?by9hMTZaNnJGSk0vVGwzMm9YQTRGT3AzU2RMWDM1YStpZlZET0s3OEJnNkdi?=
 =?utf-8?B?clh6OEVhTTE1dXYzNmNtMGNoMEJlZDNrMzJYVTFVNkRqLzJtd1Q3Y0NXaTNK?=
 =?utf-8?B?dldEckUraXlSTm9ibk1USjBjZWdDS05ERTZTNXNWK0p0dDkxS1NGUWl6ek9Z?=
 =?utf-8?B?VjZHS0pBelVYNHNQQlRtV3JBMnhMVXhlbSs4eENvU1l2SFRQLzlrN3FubWpv?=
 =?utf-8?B?OVhTSDQ0QjZYZ2w3TG9jQVkycWx1L1FZeThWVzBnL09XdUcxOFltU05Nc0Jp?=
 =?utf-8?B?ejFnQ1BycEVyM2l1K2luaEllbFo2RTRSaDRlNmltVXZVUUsrd25rZDA3WVlE?=
 =?utf-8?B?MmVQMmwxc241NmlrLzVxVlkxcjljZFE3NzRaSlNLdFRQSmZwOWZRTXJVNkRC?=
 =?utf-8?B?bHZmd1RKaGg5VmxDMkN2QUVqL2ttQ0dIVnBkb1JhYWNvclFuZnJ4aDVvYVFH?=
 =?utf-8?B?TFYwV2dTbERmQ1VuWWlvbjVoVjFLTWttZElOekF4N3dxYURpMVZTb1d4TkdI?=
 =?utf-8?B?ZUZOOUgrekNqT1R3NkdZa01zOElFSnpEYUFvM2JDZ29JbFJQcTVyYjRYRlds?=
 =?utf-8?B?Y0srTzB4OU1WR2dFTXp0NTJEWXRhQWovblY3K0NtcVVFOWFhTm90QUI5akNZ?=
 =?utf-8?B?VENDTXdkY2FtbThkWUJIY2JZdHNqQ1pqdG1Ed1AyUGFvVFd0aXhMVjRpTDdl?=
 =?utf-8?B?Tk1acU4zeXQwOFM1cDB1ZmJsaFpBdFNheUNXZXNIbUpZTlVLUkpnN24xNytF?=
 =?utf-8?B?UmJRN1BvOC96L0lkQTZiNUpacjl1RDcrWUhJdGlJWGJLWDJZQjRDVDZyUytj?=
 =?utf-8?B?czR5aU1UOEs2aWtwZWI2dmZYaFk3cnJMbHo4M05nS3Evbmltb3hzc0dHY1FZ?=
 =?utf-8?B?RWJYcElLVm1Qb3B3eSt6YWNxMzhUYytDNW5pS3hzYlFTZzVQVHY0SkRmaDRx?=
 =?utf-8?B?NXVvT0hRa1dFQmtreVlXUFMxVWhPYW9sK1ZER3Zldldza1dhNkhnTy9mZFJP?=
 =?utf-8?B?cVpyNWtNaHdPNDFTdG1vUldab3JKTzJyTi92aHFaWk1TNGJpRFJkQzYyM3c4?=
 =?utf-8?B?RjBCVExuajZ4MTIyUHpKWWJwbDdlTlFVNXlWR2t1OEIvL2NsZ205ZDlMd004?=
 =?utf-8?B?R1V5ZWlRaC9VV2x2Znp5alI2Wk4ycVhUM1JnZEdVTHZkZU1BZmQ4c21HeHdm?=
 =?utf-8?B?SzhEZDg3alJPcGlDQnZ2U3Q3Y3REaUxGQkZQcHR5MEZDMzhRLzVpNjZRTGFP?=
 =?utf-8?B?RE5ET1l1eFd0STJrSy9ZSmJTT0k3UDJZb0pvSXZoemlEMlc2bUdwbDZqYTg0?=
 =?utf-8?B?ZUpUZXJ1TVdrUklIOWkrOUNJdFpGSUJiSUY5WkE4eHYxbVN0cjRRR1dWNTRx?=
 =?utf-8?B?Ly9DejlvbkxDMng3MTIxeWhLaDBwWVB1NEZ4b0VTays0eWdybTJ4L1J5UkpB?=
 =?utf-8?B?VlRBdWE2bHVqcFoxS3FjVlNpTHhQcHY5R3lvQXFnMjdTY01lY1hJaDBQUmNy?=
 =?utf-8?B?NG9zRTIyVGUwVkNHSVZrOFNpQkFuN0JYZ1p2OWZ0L05uNG1mQnNRZlNhRy9p?=
 =?utf-8?B?LzJ3R2hjdlJsMkNYUS9YUE9tM0JuNHY1NXFtcVRRMUY0OTExcithVFU5d2t6?=
 =?utf-8?B?d05FV2o5Tk5VS2VScVlyZDN3MzNPOU1kb1g4eTNZYzB5MDREcDRablMrRU5l?=
 =?utf-8?B?a3dDRmg1UU5NbFc0ejRKK1BUSnl1V0EvSEs2Um00QisyNU5XWFVYck9PbGFM?=
 =?utf-8?B?amt2d2l1TlVHVWxZd3IvY3VtWW9namlIMVhVVnVkNXFXK21sakdxKzg0WDdM?=
 =?utf-8?B?b1B3bUR2Qm41dFZWV0owZnVEU2JrVnVocjlNbDhDV1orN2MzTmlaSnhCTTNY?=
 =?utf-8?B?bUgwTWExOXFiblUySk5sYmY5dnBlRXo1SE1VMWFoNTM0bXZCQnBKK1U2SW9z?=
 =?utf-8?B?S05CVFlsOFA1WGw1SGF3eXNLMk5kVjg2N1ZUQ2lFVExvbzVEdUJjalVoU29j?=
 =?utf-8?B?ZTI3K2F1ay81VGVZdHVuMVA2eTA1a1FabjBLcldaY1hXTElrN0dRR0FxZGJ1?=
 =?utf-8?B?VWdteHZSSmhzcExQNWR5NFBtOFdwYTFnSS95QnVDQWN5ekdXbEhIYTdyak1Y?=
 =?utf-8?Q?lm+dMxfFIUhMsyCJ9mM/bZ2975rIhK+bAr6Oj0ATH4FO/?=
X-MS-Exchange-AntiSpam-MessageData-1: rB+JLvi7B2vH1A==
X-Exchange-RoutingPolicyChecked: I6aMuGrYtZjU/rjENAoTXGEGZIEHcbniz9Tzx+s5VodtJtg1HlaAclUSOtNv18lUORW3KLYmv8c6fph5sPIAGUZ9847/8VWJ99QMU9wszULNnrl9DuHnDgwOLSkObCYgbHs/d5na2pCj+To46heBgUsQvQ2TZNYmPoVYwGq4qDVbl9Rtaf0HBcpB8xz2lyho+5P0Bd77rU+a0z3kN4Lrju0oegwTAB2k6FlXRXBSh6+RAS5ZAG5CA/hy1NLrfos+3KxT3uADEe6FB6Jafbll8vd6/0cXiLsZhCQ2SylpaWl802BgmHoB277zg4gZM7jP1GBYrf/3tdPnSz/hFfqbaQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 43450d2a-d124-4886-c215-08df67696592
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6440.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 18:10:48.4421 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OwIvPiDH1Hp2RcTt1M+7Sm7bPad4LfKBnwI3CD+JohHrcxptMcz2rGpNV+De86csrXVeoYlEK07KhRy0XWNIAYQsQDZwafP5Z5Y2IzqQVb4wEfAVdXZD0B78q1kNb8wl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR11MB9818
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/2026 9:07 PM, Arun R Murthy wrote:
> The Hblank Early count of the audio and the Early Count Scaling of the
> transcoder are a pair: with the symbol based timing generator the count
> is based on the Hactive symbol cycles, 96 of them at most (rolled down to
> fit the Hactive) with x1 scaling, when the audio SDP split is enabled.
> Program the count along with the scaling, and clear the scaling again
> when disabling the transcoder.
>
> Run the audio programming also for MST streams using the symbol timing
> generator, and program the samples per line limit for it as for the 4k
> DSC case. Clear the per-transcoder audio state when disabling the audio,
> so that it doesn't leak to the next mode.
>
> v4: Program the Hblank Early count paired with the x1 scaling
> v5: Audio: pick the Hblank Early count in symbols, rolled down to fit the
>      Hactive symbol count of the symbol TG, in enable_audio_dsc_wa()
> v8: Run the audio WA also for the symbol TG on MST (Suraj, Sashiko)
>      Clear the per-transcoder AUD_CONFIG_BE fields on audio disable
>      (Sashiko)
>      Program the samples per line limit for the symbol TG as for 4k DSC
>      (Sashiko)
>      Split from the timing generator programming patch (Chaitanya)
> v9: Calculate the samples room in 64 bit, to avoid the overflow with the
>      high UHBR link clocks and the underflow with a narrow Hblank (Sashiko)
> v10: Calculate the samples room with the link symbol clock and the crtc
>       timings, and keep the limit at 1 for a narrow Hblank
>       Program the Hblank Early count only with the audio SDP split enabled
>       Force a full modeset for the symbol TG read out from the BIOS, the Early
>       Count Scaling is not read out (Sashiko)
>
> Bspec: 68849, 68922, 68943, 69961
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_audio.c   | 89 ++++++++++++++++++++++++----
>   drivers/gpu/drm/i915/display/intel_display.c | 22 +++++--
>   drivers/gpu/drm/i915/display/intel_dp.c      | 13 ++++
>   drivers/gpu/drm/i915/display/intel_dp.h      |  1 +
>   4 files changed, 108 insertions(+), 17 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_audio.c b/drivers/gpu/drm/i915/display/intel_audio.c
> index 32f8c5e55319fbbf5a10558d067cc5e05f242b01..6154b719ee8e19c7ec7769b3c7d040d32b187da0 100644
> --- a/drivers/gpu/drm/i915/display/intel_audio.c
> +++ b/drivers/gpu/drm/i915/display/intel_audio.c
> @@ -401,6 +401,24 @@ static void intel_audio_sdp_split_update(const struct intel_crtc_state *crtc_sta
>   		     enable && crtc_state->sdp_split_enable ? AUD_ENABLE_SDP_SPLIT : 0);
>   }
>   
> +static void disable_audio_dsc_wa(struct intel_display *display,
> +				 enum transcoder cpu_transcoder)
> +{
> +	u32 clear = HBLANK_START_COUNT_MASK(cpu_transcoder) |
> +		NUMBER_SAMPLES_PER_LINE_MASK(cpu_transcoder);
> +
> +	if (DISPLAY_VER(display) < 11)
> +		return;
> +
> +	if (DISPLAY_VER(display) == 11)
> +		clear |= HBLANK_EARLY_ENABLE_ICL(cpu_transcoder);
> +	else
> +		clear |= HBLANK_EARLY_ENABLE_TGL(cpu_transcoder);

This runs on all ICL+ platforms, for HDMI and DP, and doesn't depend
on the symbol TG. So I think it would be better as a separate fix before
this patch, since it changes the existing platforms too.

Also, clearing the count changes it for the other DP streams. 0 in the
count field means 8, and enable_audio_dsc_wa() rewrites the count only for
the 4K DSC (or symbol TG) case. So after an audio disable, a later DP audio
stream without 4K DSC gets a count of 8, where without this patch it keeps
its previous value (32 by default). Bspec 68943 also says the Hblank Early
Enable bit "must be maintained or re-applied if it was changed previously
by SW". Should this leave the enable bit and the count alone?


> +
> +	/* Don't leave the per-transcoder state behind for the next mode */
> +	intel_de_rmw(display, AUD_CONFIG_BE, clear, 0);
> +}
> +
>   static void hsw_audio_codec_disable(struct intel_encoder *encoder,
>   				    const struct intel_crtc_state *old_crtc_state,
>   				    const struct drm_connector_state *old_conn_state)
> @@ -438,6 +456,8 @@ static void hsw_audio_codec_disable(struct intel_encoder *encoder,
>   	if (intel_display_wa(display, INTEL_DISPLAY_WA_14020863754))
>   		intel_de_rmw(display, AUD_CHICKENBIT_REG3, DACBE_DISABLE_MIN_HBLANK_FIX, 0);
>   
> +	disable_audio_dsc_wa(display, cpu_transcoder);
> +
>   	intel_audio_sdp_split_update(old_crtc_state, false);
>   
>   	mutex_unlock(&display->audio.mutex);
> @@ -493,17 +513,45 @@ static unsigned int calc_hblank_early_prog(struct intel_encoder *encoder,
>   
>   static unsigned int calc_samples_room(const struct intel_crtc_state *crtc_state)
>   {
> +	const struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
>   	unsigned int h_active, h_total, pixel_clk;
> -	unsigned int link_clk, lanes;
> +	u64 link_clk, hblank_room;
> +	unsigned int lanes;
>   
> -	h_active = crtc_state->hw.adjusted_mode.hdisplay;
> -	h_total = crtc_state->hw.adjusted_mode.htotal;
> -	pixel_clk = crtc_state->hw.adjusted_mode.clock;
> -	link_clk = crtc_state->port_clock;
> +	h_active = adjusted_mode->crtc_hdisplay;
> +	h_total = adjusted_mode->crtc_htotal;
> +	pixel_clk = adjusted_mode->crtc_clock;
>   	lanes = crtc_state->lane_count;
>   
> -	return ((h_total - h_active) * link_clk - 12 * pixel_clk) /
> -		(pixel_clk * (48 / lanes + 2));
> +	/* The 128b/132b symbol clock is lower than the 8b/10b one for the same rate */
> +	link_clk = intel_dp_link_symbol_clock(crtc_state->port_clock);
> +
> +	/* Do the math in 64 bit, the hblank * link_clk product can overflow 32 bit */
> +	hblank_room = (u64)(h_total - h_active) * link_clk;
> +	if (hblank_room <= 12ULL * pixel_clk)
> +		return 1;
> +
> +	/*
> +	 * 0 would mean "All Samples available in buffer", i.e. no throttling,
> +	 * so keep the limit at 1 sample for a narrow Hblank.
> +	 */
> +	return max_t(u64, 1, div64_u64(hblank_room - 12ULL * pixel_clk,
> +				       (u64)pixel_clk * (48 / lanes + 2)));
> +}
> +
> +static int symbol_tg_hblank_start_count(const struct intel_dp_symbol_tg *tg)
> +{
> +	/* The Hblank Early count is rolled down to fit the Hactive LL symbol cycles */
> +	if (tg->hactive >= 96)
> +		return HBLANK_START_COUNT_96;
> +	else if (tg->hactive >= 64)
> +		return HBLANK_START_COUNT_64;
> +	else if (tg->hactive >= 32)
> +		return HBLANK_START_COUNT_32;
> +	else if (tg->hactive >= 16)
> +		return HBLANK_START_COUNT_16;
> +	else
> +		return HBLANK_START_COUNT_8;
>   }
>   
>   static void enable_audio_dsc_wa(struct intel_encoder *encoder,
> @@ -513,6 +561,7 @@ static void enable_audio_dsc_wa(struct intel_encoder *encoder,
>   	enum transcoder cpu_transcoder = crtc_state->cpu_transcoder;
>   	unsigned int hblank_early_prog, samples_room;
>   	unsigned int val;
> +	bool set_samples_per_line = false;
>   
>   	if (DISPLAY_VER(display) < 11)
>   		return;
> @@ -524,9 +573,22 @@ static void enable_audio_dsc_wa(struct intel_encoder *encoder,
>   	else if (DISPLAY_VER(display) >= 12)
>   		val |= HBLANK_EARLY_ENABLE_TGL(cpu_transcoder);
>   
> -	if (crtc_state->dsc.compression_enable &&
> -	    crtc_state->hw.adjusted_mode.hdisplay >= 3840 &&
> -	    crtc_state->hw.adjusted_mode.vdisplay >= 2160) {
> +	/*
> +	 * Whenever the audio SDP splitting is enabled, the Hblank Early count has
> +	 * to be based on the Hactive LL symbol cycles.
> +	 */
> +	if (crtc_state->dp_symbol_tg.enable && crtc_state->sdp_split_enable) {
> +		/*
> +		 * The Hblank Early count and the Early Count Scaling (x1,
> +		 * programmed in intel_enable_transcoder()) are a pair.
> +		 */
> +		val &= ~HBLANK_START_COUNT_MASK(cpu_transcoder);
> +		val |= HBLANK_START_COUNT(cpu_transcoder,
> +					  symbol_tg_hblank_start_count(&crtc_state->dp_symbol_tg));
> +		set_samples_per_line = true;

Is there a reason the count is programmed only with the SDP split
enabled? Please let me know if there is another reference for this.

 From Bspec 68943, my understanding is that the Hblank Early programming
applies whenever DP audio is enabled, and for the symbol TG the table
lists "ANY" DP mode: a count of 96 symbols (rolled down to fit
HACT_LL_SYM_CYC_CNT) with x1 scaling.

sdp_split_enable is set only for UHBR, and for SST only if the sink
supports it. So for an 8b/10b MST stream, or a UHBR SST stream to a sink
without SDP split support, it looks like intel_enable_transcoder() still
sets the x1 scaling, while the count stays at whatever is in
AUD_CONFIG_BE (8 after disable_audio_dsc_wa()), or with 4K DSC, the pixel
TG value from calc_hblank_early_prog(), which is calculated in pixels and
can be 128.

Would it make sense to program the count for all symbol TG streams with
audio, so that it always matches the x1 scaling? Since this is the
regular Hblank Early programming for the symbol TG rather than part of
the 4K DSC WA, maybe it could also go in its own helper, outside
enable_audio_dsc_wa().


> +	} else if (crtc_state->dsc.compression_enable &&
> +		   crtc_state->hw.adjusted_mode.hdisplay >= 3840 &&
> +		   crtc_state->hw.adjusted_mode.vdisplay >= 2160) {
>   		/* Get hblank early enable value required */
>   		val &= ~HBLANK_START_COUNT_MASK(cpu_transcoder);
>   		hblank_early_prog = calc_hblank_early_prog(encoder, crtc_state);
> @@ -539,6 +601,10 @@ static void enable_audio_dsc_wa(struct intel_encoder *encoder,
>   		else
>   			val |= HBLANK_START_COUNT(cpu_transcoder, HBLANK_START_COUNT_128);
>   
> +		set_samples_per_line = true;
> +	}
> +
> +	if (set_samples_per_line) {
>   		/* Get samples room value required */
>   		val &= ~NUMBER_SAMPLES_PER_LINE_MASK(cpu_transcoder);
>   		samples_room = calc_samples_room(crtc_state);

calc_samples_room() is the 8b/10b pixel TG SST calculation from the
4K DSC audio WA (Bspec 68943). For the symbol TG, Bspec 68943 only gives
the fixed 96 symbol count with x1 scaling, and I couldn't find a samples
per line calculation for it. Please let me know if there is another
reference for this.

With the symbol TG, it also gets the 128b/132b symbol clock for UHBR, and
the full link instead of the stream's time slots for MST, so the result
may not be right for these streams. Is the samples per line limit
needed with the symbol TG?


> @@ -562,7 +628,8 @@ static void hsw_audio_codec_enable(struct intel_encoder *encoder,
>   	mutex_lock(&display->audio.mutex);
>   
>   	/* Enable Audio WA for 4k DSC usecases */
> -	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP))
> +	if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP) ||
> +	    crtc_state->dp_symbol_tg.enable)
>   		enable_audio_dsc_wa(encoder, crtc_state);
>   
>   	intel_audio_sdp_split_update(crtc_state, true);
> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
> index a08a448c8945e3d4aa9da690aa576de3f7c86506..ecd3b2dcb1770ad313887d257bdeb2695dda2f06 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -529,9 +529,18 @@ void intel_enable_transcoder(const struct intel_crtc_state *new_crtc_state)
>   		return;
>   	}
>   
> -	/* Wa_1409098942:adlp+ */
> -	if (DISPLAY_VER(display) >= 13 &&
> -	    new_crtc_state->dsc.compression_enable) {
> +	/*
> +	 * The Hblank Early count is in symbols with the DP symbol TG, no scaling.
> +	 * The matching count is programmed by the audio code, see
> +	 * enable_audio_dsc_wa().
> +	 */
> +	if (new_crtc_state->dp_symbol_tg.enable) {
> +		val &= ~TRANSCONF_PIXEL_COUNT_SCALING_MASK;
> +		val |= REG_FIELD_PREP(TRANSCONF_PIXEL_COUNT_SCALING_MASK,
> +				      TRANSCONF_PIXEL_COUNT_SCALING_X1);
> +	} else if (DISPLAY_VER(display) >= 13 &&
> +		   new_crtc_state->dsc.compression_enable) {
> +		/* Wa_1409098942:adlp+ */
>   		val &= ~TRANSCONF_PIXEL_COUNT_SCALING_MASK;
>   		val |= REG_FIELD_PREP(TRANSCONF_PIXEL_COUNT_SCALING_MASK,
>   				      TRANSCONF_PIXEL_COUNT_SCALING_X4);
> @@ -583,9 +592,10 @@ void intel_disable_transcoder(const struct intel_crtc_state *old_crtc_state)
>   	if (!display->platform.i830)
>   		val &= ~TRANSCONF_ENABLE;
>   
> -	/* Wa_1409098942:adlp+ */
> -	if (DISPLAY_VER(display) >= 13 &&
> -	    old_crtc_state->dsc.compression_enable)
> +	/* Wa_1409098942:adlp+, and the Hblank Early scaling of the DP symbol TG */
> +	if ((DISPLAY_VER(display) >= 13 &&
> +	     old_crtc_state->dsc.compression_enable) ||
> +	    old_crtc_state->dp_symbol_tg.enable)
>   		val &= ~TRANSCONF_PIXEL_COUNT_SCALING_MASK;
>   
>   	intel_de_write(display, TRANSCONF(display, cpu_transcoder), val);
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index fa80bb147e5a1457ad5b2ae80e177bab3ec76e02..c14ad04f07bd94cc866fc667a198181eb1cbf8f9 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -4755,6 +4755,19 @@ bool intel_dp_initial_fastset_check(struct intel_encoder *encoder,
>   		fastset = false;
>   	}
>   
> +	/*
> +	 * The Early Count Scaling paired with the audio Hblank Early count is
> +	 * not read out, so the BIOS state can't be trusted for a fastset. Set
> +	 * connectors_changed, as the fastset check could clear mode_changed.
> +	 */
> +	if (crtc_state->dp_symbol_tg.enable) {
> +		drm_dbg_kms(display->drm,
> +			    "[ENCODER:%d:%s] Forcing full modeset due to the DP symbol TG being enabled\n",
> +			    encoder->base.base.id, encoder->base.name);
> +		crtc_state->uapi.connectors_changed = true;
> +		fastset = false;
> +	}
> +
>   	if (CAN_PANEL_REPLAY(intel_dp)) {
>   		drm_dbg_kms(display->drm,
>   			    "[ENCODER:%d:%s] Forcing full modeset to compute panel replay state\n",
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
> index 0f92cf6ad0acd3307b9af662ac43043c63ec6fee..396a498e76f2efa3e930b13a3c9454fa43e77372 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.h
> +++ b/drivers/gpu/drm/i915/display/intel_dp.h
> @@ -97,6 +97,7 @@ bool intel_dp_is_uhbr(const struct intel_crtc_state *crtc_state);
>   bool intel_dp_has_dsc(const struct intel_connector *connector);
>   int intel_dp_link_symbol_size(int rate);
>   int intel_dp_link_symbol_clock(int rate);
> +
>   bool intel_dp_is_port_edp(struct intel_display *display, enum port port);
>   enum irqreturn intel_dp_hpd_pulse(struct intel_digital_port *dig_port,
>   				  bool long_hpd);
>

