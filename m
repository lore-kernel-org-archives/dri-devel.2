Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3D8606A685
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 16:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nodExbxz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BB9610E5AB;
	Thu, 31 Dec 2026 16:51:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77EBB10E2C3;
 Thu, 31 Dec 2026 16:50:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798735856; x=1830271856;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=cDHXoF+qbl1OEDGgCTSE9OCWlwDVe3t8fOKtw4MY2Qc=;
 b=nodExbxzlvmMvEOzzd7Ric4xWFu4ijWOU6oP4haxguow/yf3stRSdv1s
 sSGg+atobpVdJMs3mnEQ/I2vZdEgHlcuW0ewhdJs7mYrPeWDxALuzIE6l
 hcMkB30+k0rNCeL96U4XRmLtE1CaAU9qCdYauobH7/dKgweeSQyXaP+ka
 J1U3QM/AZpM94LpmePEgkdFHVkp741+muALBZvImJFdJcWDERTVAsG3PK
 SANItt72weVMy74/lN54Q008nrXy/e1b5YsQ3R4EAenMdJ7ww1dPM9sIA
 s3rgTmjqf6ByBS+HiJmiO4CQAuDaH0wd1jvXqI/htTq3F9jYH76MSCNls g==;
X-CSE-ConnectionGUID: ZzAzzSD9Sk6GeHrw6qYQ0w==
X-CSE-MsgGUID: vp0UpexgTDmZqn8UkvgHow==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7653144"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7653144"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 08:50:55 -0800
X-CSE-ConnectionGUID: kcy4UuQcQy2/0zyo3qdY4A==
X-CSE-MsgGUID: bHzKJbdoSPGK8Yo50HQ3eg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; d="scan'208";a="21260643"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 31 Dec 2026 08:50:54 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 08:50:53 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 31 Dec 2026 08:50:53 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.44) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 31 Dec 2026 08:50:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cTD8s32Xj/mvG1q7S+vmi7eaEeVAsAdUQQco4OcNMJnfczzMLDKCi/3EvdM2iVNXOV+8+qNc2G5BKjTj5Qs4HkxNIUABBi567pB1wQ0NDWn/bi8Eaji0060Z4aa6NW63NBV9SK9OhnukkC8YpCTiBX3XLnDHWc+s9p7InIZQh3wzNYnRMT1OxoKgijC2SIbrGPtZExLFS8XAj76B34Nge1jAWxZGARkmtv6tfmGzaY8Cv5PA0y7xpvlnUhsBVNvpGwtqR3CVXAM3hV91kQn4MdXu/p0Y2BSJC14DYcDTOJAZucM5PeugPcX/Qa1awkri+C1MtikgWjmckZSJUw3IQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cDHXoF+qbl1OEDGgCTSE9OCWlwDVe3t8fOKtw4MY2Qc=;
 b=IBI2YxvQHxPjKjrnyD68S55Qci26mr1T4KjPGLNizbJRzFecAENkKLB1fCJS+kf+j8+s2dTUQPDA28MCCadBZmiRZwCrAEkjhTByRtvHlpH37+ZBg0X+EzjOZ3eGMkuOs75xHY1MX+i9be/npkrekwOYAxPnEHEwQG7oUCkdqonZx0o6ArX1+umOBkub2cL/Ck4A+F3dluHkDDiDfm10pBvZF8MKIZ1n6KgqaIz2fae5AGpLvC/kutsjSvA9Qy/izv/YsU5uKqJwPoitofX7gKcVQ5H172h24eBnCZbF9olFQn0p7eRbJ6v91XNpIKdKoClPI1IyNgiBa2uMoGZLIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6440.namprd11.prod.outlook.com (2603:10b6:930:33::9)
 by BY1PR11MB8125.namprd11.prod.outlook.com (2603:10b6:a03:528::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.10; Thu, 31 Dec
 2026 16:50:47 +0000
Received: from CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757]) by CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757%6]) with mapi id 15.21.0779.004; Thu, 31 Dec 2026
 16:50:46 +0000
Message-ID: <8e65f321-5832-40b4-a5bf-39a8efbe089b@intel.com>
Date: Thu, 31 Dec 2026 22:20:35 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 14/19] drm/i915/display: Keep the symbol TG Data M/N
 across fastsets
To: Arun R Murthy <arun.r.murthy@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@linux.intel.com>,
 <chaitanya.kumar.borah@intel.com>, <uma.shankar@intel.com>,
 <suraj.kandpal@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v11-14-e306d093b529@intel.com>
Content-Language: en-US
From: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-14-e306d093b529@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0228.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f4::7) To CY5PR11MB6440.namprd11.prod.outlook.com
 (2603:10b6:930:33::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6440:EE_|BY1PR11MB8125:EE_
X-MS-Office365-Filtering-Correlation-Id: afe18339-0a62-4c57-f29b-08df675e37a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|376014|23010399003|1800799024|11063799006|56012099006|4143699003|22082099003|18002099003|261028144727099003|261026140227099003|261026130827099003|261026135527099003|261026121527099003|261009223027099003|261021130227099003|261021135927099003|261021121427099003|261021133027099003|261021123027099003|261022105027099003|261022075727099003|261022115727099003|261022113327099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: L+pFXD/gQAe7R0iwilMK//m+LCebL1n3pZ6IhCdEr+y/qM5H10g71V6INjf/Ex0ZAcCnhi6UMpz2O1A+pU3re81Uu2Q63qL2Zm9dHASptI3y+abTPvi2WQDErhZdeY1Kc4lycSR3ivO244szDttblb3WRkRVJPYP5U/XU66RYi2hHUr/yuiGOO0IDZa8t3QjW5Val/0sVWzwdsUrAqnXe1oCQlTJ8WMHU4QQmnBXqfHLHXx7RO7fJHB75vbXsrJRxFv74naTEa+l0a/LyEeETtdE/awfXX0dtzfZuw7x7YL6ojBVik3OOrtiLT5Ab8HSBRHw6xVQz3j92q4CKZwdr81WR9pnDf+XrAeT0r0RaQKOKFdUrmaXnaCTOO4uTxiAFGkPp/yPDKZGDLH6hi8EXjdv/ozYstiXGtSHzgtFqcLViuHOMIui7wiz9q9m0kxIJcjTvo+gpDSMKd6AHj4z/bqygDTjXIO2T6UITaQS5S8m/oS+6EqtEg1u/4NJOdlvK4faYwjEYRmuGVWQBMlWetDFQ0zskfdSA59ARdS9tqqj/Q9XGKgDieWEdJQJbiAr6LY3axCtauo+hx4PfVUfKkuN7rIhaiRNV22FMZbfFKISxpZcrNGhG8fhXEDLYfWelKFYqTdld5gitZvLWjIar9tGFQc2ETPy0hmO3eqanww=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6440.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(376014)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261026130827099003)(261026135527099003)(261026121527099003)(261009223027099003)(261021130227099003)(261021135927099003)(261021121427099003)(261021133027099003)(261021123027099003)(261022105027099003)(261022075727099003)(261022115727099003)(261022113327099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UlRLbUtGK2xXczZFS2NJZ1ZnT2tyWU9BZDcrbVQ3SDFReUFiVWZhRUpyVVFD?=
 =?utf-8?B?Wkp2dkFWOFlMNXNDdjN3ekJQNmU1ZUowZ05NK0xBRWlsNXpqNzNuZERFNVhD?=
 =?utf-8?B?QURhQWZRMm1UUVpZc21hbWRXMEh5OWo2YXFUbkJYVGdQMFdNUFcwLy91Ylp6?=
 =?utf-8?B?U3lTZXRIU1ZVUXQ3WnNrWnhTWGoxMmVTVkQ3dDFUZHQ4TU9Fb0d2dHB3MTZs?=
 =?utf-8?B?UlRoenc1MGNPN0EyNUlHZFlhb2t1K0gzN3IxZFF5RFdhK2doYndUdFpQUGFG?=
 =?utf-8?B?QXF5VGhkcGZhbzBaeTdMVnhTOHhHcVIvSXJZbjNIZnNFN3RYMUl4T2ZaVW1B?=
 =?utf-8?B?L2pjRnozTWQvYmhtNUwwZER2NjR1Q1FaTkplQ2w0RzFESjI1K0dGK1hXYXUx?=
 =?utf-8?B?VWpDbWpzek82NGJvNERrZmN6Rm9PN1pRNkRNYSs2d1B1M2IvZkgvT200NUM1?=
 =?utf-8?B?RUVsV2VsbGczb1psVlZCTEVlR3JiWmM0NnI4RVVmMUI3RDN5cy91NGFEdkMr?=
 =?utf-8?B?TWtjRDM2YXhscFhLVVZwRmdjOVFoaHQ0Nlo4L2l1RkhVUUF2Y2tPb1N0OHkw?=
 =?utf-8?B?SlBmYWZKOUNMYWcrOFJZUFo3eG81K0VDWkVTdEoxaU8vRWtIa2lvbHp2T3hs?=
 =?utf-8?B?MzBGbjlmSHdYZ3JUUWtGUmc5dU5LSVpPVXF6R2d5ZnVla2dwMjVwNXRWSEZV?=
 =?utf-8?B?M3FBRGp5bEJ5ZS8wTkF3NXB5MWR0VjB2azFDT1JkL1RYRFJuTmdTOGJQWWZ1?=
 =?utf-8?B?QnYxY0FVVzZCQWYyUkxtdERSR1ZyUVNtK1hCaUl3aE5SbWhZYUZwNEYwZzVp?=
 =?utf-8?B?aUhqN3ZwU0gzQ1pKUFF3VmUwZlN6MVhvQW1lZkFhamxVcUVBU0VSZ0hqNEFL?=
 =?utf-8?B?MHRnQkZkazBMZXVSUkZsTWZDZFdTWDVtNHYyR1VuK1AyZ0dPWFpNU2VqbnND?=
 =?utf-8?B?VktXQTRYYnYvUktsbksrZEhodWxubWY4OXJveXRtTTlzS3dJWldiaGZtcnNM?=
 =?utf-8?B?NldYZFJDRlZqQTh4cnBCcDhYNmt0RUhpZ2Q0Yk9xanpkYUdWaDBJMDZCUm42?=
 =?utf-8?B?TmtDWUphSFkrY3ZmeUVyUlBmVGtaMzFDNlZXZnllRld4bG1Qd2dYUkdJdnVi?=
 =?utf-8?B?UUkwcFJpVFRiZGNQUm1ZNEcrOEhhYVlmZkkzUCtxRkJXMDN4NVI5dGZpRkt2?=
 =?utf-8?B?WXZ6V2l0YWpYQkxNOWl3Sm5nbHp5amtQelJvUnFpejVWbjEvR1JIK1hyMVVa?=
 =?utf-8?B?ZWtTdTVrYTczZVJoc3Brcy8xdk4vYzZGcndrVCtudEpEWVhzWVB3bHhHalpF?=
 =?utf-8?B?UmZxWG1lL3hjczJGdnlkRzRJQlphZnhiM2VOOVZtNDhLNW9TKzM3d3VJRXRE?=
 =?utf-8?B?L1ROYlFiem9BWmRLSGh0N09TV3pNTWdtOVM2SGoyY2E2SURsajl3WElwMlgr?=
 =?utf-8?B?Wm9QRmllNG45MURIY2h5T01FdTFNVWc3N29GeTlNcGZEUDY1d3lrbGZqcXl5?=
 =?utf-8?B?MFBMZzYxVzBxTHpvWGszcnV5NGdvNzd4RVF5Rk5VcDBmVUc4ZjM2MlhBZGRT?=
 =?utf-8?B?UTY2TkxZRkduQjRQTnFRaDkwUmRYNmV6T3gydFBqOFY5RjV3NWxmMnZEVkg5?=
 =?utf-8?B?dUpraXpZLzFmdHNIUzJXZkJGa1ZORmZXNnA0dUloTGhwWkJmZUkzTTR1VURM?=
 =?utf-8?B?V0RKa25SWWczc1l5citaM2pocTkvUVBmdTc3Mm9xOGpYNnYvbmlIQk1id1Zy?=
 =?utf-8?B?ZXZnenAxTkVwZnk4Y0Z2aHJVZU4wR1M2cHV2ZGtHc0JmWG5OY3hJa2VpZVJJ?=
 =?utf-8?B?RWZ2WEZiekRqNkJ6RVU1M3M0R3dDcTl1bWRlUDRoZHBOZUVnelFDdm5tYUEy?=
 =?utf-8?B?SlNwMHV6bWhCS2Urei9jOXo1MDQvSWNIMGRYZkxIMitnbktWMlI3aVhjeWxD?=
 =?utf-8?B?MUlocGg0WDJLMExMR2tscnI4bFdkWFJCUC82QldtVGZGMWdwQWNHQ1dNTml6?=
 =?utf-8?B?ZW1jQ0Q2dEhnRC8zZmFrZ2MwSXl0UzN5WXM4OS9YMENtK3A5SUU5dzc2LzQw?=
 =?utf-8?B?b0x2QUovN09aMHlmeXlFMElXSSs4NHhSTGVBRkZTenZyK1l1N1d5NnNrbDRs?=
 =?utf-8?B?cFdWQ0NIamZRMHBZVGc5ajFFSGF4ZFFFSFF6bmtheEZ1czFNZ3ZJNS9KZmtB?=
 =?utf-8?B?ckxUTEZHQmFtYlVlamRJMDQ5NTVBWmFab2xkbS9uZ1NkdmNWbE8yMkpMOFl6?=
 =?utf-8?B?emhGUllOdnE3Q1kvQjlmQ2FKWi9tMUlIRzZabkg3M3NYNWdMaE40L1lGN0RL?=
 =?utf-8?B?Y29iUzBGbm8yZUZHVTFlYVA2YkhtdmswT2V6YjA5dStNdHRIMkdWTUVGT1Ja?=
 =?utf-8?Q?OxPBsxsSmvRVs8GYG2eJSu/SeJWcf0amduefvt2bkJeu5?=
X-MS-Exchange-AntiSpam-MessageData-1: N+cslCrQ/rvoQQ==
X-Exchange-RoutingPolicyChecked: FrPzeBH+luIL05wYtQX0hbz0WW5jus9i2NI8oSQxDLAyjirn0aNNYuMvOa7pZVpVSw6VN252hfHmizjL0DIBva8JNtWg3QQTWarp7Bba1wxywqoWVj+QXrpctGDHGAx6RYX8goYKMIrilbGUEBF5IyhDMgD2giuv3yKTtA1Z2eG9y4WT+1Oq7VBnRSWHyLQUul53d66GxcQrGe7H+fswpnxr5Da2M+XYtxJd4m0ms3nLuOLWJ0cvrd/bQ25ygbufSx5lunq3zftDqGmoRSlwfHURDoP9UUwcVSK0X3fPiuLy2Sg5DZhQ3XTilKUHk8xjRC53evL0tEWIkW/Ii8Tv+Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: afe18339-0a62-4c57-f29b-08df675e37a6
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6440.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 16:50:46.9168 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PccxWLgt3J8siDMvUZ57Go1xDS1nHHGwlZ4ujDxbUk7apvex14rYSc9C3Cos/osgFGVn99KiXMntbWvgFrcSQ1yEXtWnH652dWOlcHcSPD6bh6DD/PDe//Yf66yLjRhR
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR11MB8125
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
> The active port DPLL, and with it the symbol TG Data M/N, is updated at
> commit time. For fastsets the DPLL state is copied from the old crtc
> state at that point, as the new state may have been duplicated before
> the preceding commit updated it. Do the same for the Data M/N, as it
> depends on the DPLL state.
>
> v8: Copy the symbol TG Data M/N from the old crtc state for fastsets in
>      intel_encoders_update_prepare(), like the DPLL state (Sashiko)
>      Split from the Data M/N selection patch (Chaitanya)
>
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_display.c | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
> index e6d9f3645ad9f14098995a64790c2eee6e3ec579..2919e04d9ae89b21f22ddaaf7afe4e3d97416c6a 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -1366,6 +1366,20 @@ static void intel_encoders_update_prepare(struct intel_atomic_state *state)
>   
>   			new_crtc_state->intel_dpll = old_crtc_state->intel_dpll;
>   			new_crtc_state->dpll_hw_state = old_crtc_state->dpll_hw_state;
> +
> +			/*
> +			 * The symbol TG Data M/N depends on the SSC state of the
> +			 * active DPLL, so it needs to be kept in sync with it.
> +			 */
> +			if (old_crtc_state->dp_symbol_tg.enable &&
> +			    new_crtc_state->dp_symbol_tg.enable) {
> +				memcpy(new_crtc_state->dp_symbol_tg.data_m,
> +				       old_crtc_state->dp_symbol_tg.data_m,
> +				       sizeof(new_crtc_state->dp_symbol_tg.data_m));
> +				memcpy(new_crtc_state->dp_symbol_tg.data_n,
> +				       old_crtc_state->dp_symbol_tg.data_n,
> +				       sizeof(new_crtc_state->dp_symbol_tg.data_n));
> +			}
>   		}
>   	}
>   }
>
Changes look good to me:
Reviewed-by: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>

