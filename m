Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D384D606A33C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DcBhKt3v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F15110E039;
	Mon, 30 Nov 2026 18:50:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 677BF10E039;
 Mon, 30 Nov 2026 18:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796064636; x=1827600636;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=T70VQ50Evb7vC6N9nNo/1LLAiYCw/fSR/1t19weYHCA=;
 b=DcBhKt3vwrSAnmPtuOeIkXPURWyzfhHYVReKejADwdev8WdvbqfOCmTf
 7Bb4Lx1njG1xTyIe7EAEHBXh1pVmRTOx3q2qahn+HV2mldkbzac05ApE1
 Lkai1twKGnWojXekpUf5WBrFgYbU0lQyl3qUEgdF+QbRLRRvt9wOj5YhI
 KYQgaH5X0QgzgSRkDLqc1jpEb7moxeNDpBLcYc6jaPb2/vGkTs2P8ouoD
 yNT/5FuPgLmcw6FP9RGkuu2LYPaHCSKxziVOGIkKNW7CkGylOq8l+B2sE
 GLsRb4GKY5u9/Sw76nH9y9suucZ6hkzW8tZnYesfX5TTiugQSpW5B3DMj g==;
X-CSE-ConnectionGUID: aawyaBv5T86UqqfuDRv8TQ==
X-CSE-MsgGUID: 3nq0/NXsQIOif/rqqqyhIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4762994"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4762994"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 10:50:35 -0800
X-CSE-ConnectionGUID: uuWHRFOKQ3yKvMh4sUr20w==
X-CSE-MsgGUID: Ni6WR7U+QLWV2bDQjBgNBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13312754"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 10:50:36 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 10:50:35 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 10:50:35 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.57) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 10:50:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zPfPvc7vDvPkoBVr5dm9GO7k5i99x6QcOe963O9WYmb7umbJYvg1HuCINQ1DzSGgREQ9Q+0aycmSkS7I5Mylp4q+wlW8fsDEqfLw/0fzCAyF+wu+S0QC6xX7D/VclYT2xtnCVPMV73V4gq7BStv+3am6uz+3i47srB59R9TMb/mlS4g7ZaqA0e5u3cKjpcSzfIV0YRwbf3+BOy04Kf4hiL+T9TWm9Cuk7Sq2Hth5V0PRYYhxN+LZNbiArCySgvFsxgrwMAFDfIUjJtMWr1J7Ogs0Fc1PZNzG7ElbcicHsLMTdUuD74IBXVdSH21LqrhFukQNDXeQmUlh7TMyaFVVtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T70VQ50Evb7vC6N9nNo/1LLAiYCw/fSR/1t19weYHCA=;
 b=DP7IFi/eM04v4FmN2IhVk5VMhgkdJypgNNauysJKAt0RKrQpTZbDsaRn6rYpraBpP2qcflrFwilgO3/aoRBuMAhL+NWTtYmC6TsLzBH8bA1t//BcTOsBGurekbR8Yz4UBJD96g+/QRWJqLOOQrz/XL0IRVetsNHmzYBywVj5rw13dhDTY/swJeFQD66uaNqn3SEYXyQvu1MiP0JwPlzk2ztFmeFpx1/Yj4CmLDJstgBsIvSBqo0PJId23D7JOiczLIB9NyBengdiOJWoVu69VXhYujkhGYH7ktOrpdpLZBXi4siBm7aV1mBekQpoKjcId7QsIo1KOkS4X9GYWG82tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH0PR11MB5524.namprd11.prod.outlook.com (2603:10b6:610:d7::6)
 by CH3PR11MB7844.namprd11.prod.outlook.com (2603:10b6:610:12a::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 18:50:28 +0000
Received: from CH0PR11MB5524.namprd11.prod.outlook.com
 ([fe80::21eb:d2a4:d1af:5d46]) by CH0PR11MB5524.namprd11.prod.outlook.com
 ([fe80::21eb:d2a4:d1af:5d46%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 18:50:28 +0000
Message-ID: <2076448c-9853-4dbb-9f8e-124c502237b4@intel.com>
Date: Mon, 30 Nov 2026 10:49:33 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/20] drm/ttm: Add ttm_bo_access_locked()
To: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, Mika Kuoppala
 <mika.kuoppala@linux.intel.com>, <intel-xe@lists.freedesktop.org>
CC: <simona.vetter@ffwll.ch>, <matthew.brost@intel.com>,
 <christian.koenig@amd.com>, <thomas.hellstrom@linux.intel.com>,
 <gustavo.sousa@intel.com>, <jan.maslak@intel.com>,
 <dominik.karol.piatkowski@intel.com>, <rodrigo.vivi@intel.com>,
 <andrzej.hajda@intel.com>, <matthew.auld@intel.com>,
 <maciej.patelczyk@intel.com>, <michal.wajdeczko@intel.com>,
 <dri-devel@lists.freedesktop.org>, Felix Kuehling <Felix.Kuehling@amd.com>,
 =?UTF-8?Q?Michel_D=C3=A4nzer?= <michel.daenzer@amd.com>, Alex Deucher
 <alexander.deucher@amd.com>
References: <20261109135549.4128280-1-mika.kuoppala@linux.intel.com>
 <20261109135549.4128280-2-mika.kuoppala@linux.intel.com>
 <3a2a052d-19ab-445c-9073-e49dbe2dd737@intel.com>
 <179481987310.38962.8679208943005551267@jlahtine-mobl>
Content-Language: en-US
From: Gwan-gyeong Mun <gwan-gyeong.mun@intel.com>
In-Reply-To: <179481987310.38962.8679208943005551267@jlahtine-mobl>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4P221CA0030.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:303:8b::35) To CH0PR11MB5524.namprd11.prod.outlook.com
 (2603:10b6:610:d7::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH0PR11MB5524:EE_|CH3PR11MB7844:EE_
X-MS-Office365-Filtering-Correlation-Id: 506bbbbd-1138-4aa9-2028-08df4f12cd36
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|7416014|6133799003|22082099003|18002099003|3023799007|261026121527099003|11063799006|4143699003|56012099006|261022105027099003|261028144727099003|261022075727099003|261026140227099003|261102130727099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 47FycpSdbSQ/6CGuL358uqlMf1R9f4KF0NYuNYGbWEzeYWDvXeKk6v5S/3Z5K6xD95hnHwFyRgPB/h9YYryTVa9PpbvVYDDxxYMBQRuuOn9EK2qzi3T8i6c0mq6pGzMsY9ctUmgpwMkiYNL3EtY+R42ljYbEeIXSEhMKTYevfkVuooLkMyCff0ic4bp8Xr5sJXVCgMh6wYPm523uQiRjpelNeOTUEa/Hqt7zpPek7xTuV6yR0OL3sLP1Yj2WgYNgf4sYFtI3iQ4sZKQ7x5kDGCfgxiZJQqCaNZJ+kgAgaFDqZicl9RvQTXjbt7c0WjKiaXwkVQLoOaxRI3T5qCOUa1+zlv+xBsYoWZD5OPqwQ7yDr29T6oYGZ+7qfMwP8rh+4/dpNYAvGKRJzVUWyGBZgSo1rIAxUK1qfikMkwDTiLoLulZWIUDOZRgdkVzVhWcZM0kphNwyZlWHN/EP0i/xqFNEa8KXzVGWFnBJJVrg1idZfVQ8PrSDkBBnK78aeBdDT0w5/2gmkY1COpvvtTbZR2yqE2qlaZwtxTgC7Lk6q4QUkjwleUES0/C81AgobpemNQQ8je++JrnqMA6k7WJBXYxYehZ0jRQsqKfIRlSYc8mStPTV7XJt9mMFLOPBgMYpkdd42wNWiOETED8x15LJquBU2+6ccSQb62JtG9CV9d8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH0PR11MB5524.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(6133799003)(22082099003)(18002099003)(3023799007)(261026121527099003)(11063799006)(4143699003)(56012099006)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261102130727099003)(261102123227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aFlYUTBHbS95M3hseUxsVVArdTFLNm93alJrLzB4T3plVllCaWRtKzdGTU1l?=
 =?utf-8?B?dk1yNlo4M3hyeWt3dmcrTzRUNTFBTlVHY2dSWHZzUTVWbVdFZHlhTVpOZ1Ur?=
 =?utf-8?B?Rm5MVm54NnZxWkg0VW13Z0x0UGNRVXo2YlZFcGJYYURkUWJNWEN4NExmczNs?=
 =?utf-8?B?ei9RSjd2d3JEK3hpQ1lPOHAyTzNKbUNEbTlobmthZ2RRaDEvb1hqa0NBUDFq?=
 =?utf-8?B?RmhVYjRNcm9KM1JCQnY5ampLUkVRbWZCNllwMlZVRTQwRlFvRFpJNHlFSHpJ?=
 =?utf-8?B?Nzd6Ti9rellBNGVsd3B4U3ZGNHo1Z013TGlTWlFiRkhLUittSXViWk1wSTBn?=
 =?utf-8?B?WlhzTUhUWDFRU1pkWmhKd013TXhIMHg4TVBiOHJocGZLejJpZFRaaU5JUzhW?=
 =?utf-8?B?Wlp1NDY0SVdPd0UzaGpSWElaajdsNGY2cUwySFpRYjdmUWpUMDUxZmhpZlcv?=
 =?utf-8?B?Z1V2L1JBSnpaZmVhR2tYYVBveHNqMEZLb2txUXRqOFR1SnZKTmZnd1VaVEwr?=
 =?utf-8?B?MUN2QWowbi9zaGxmVlQ0MmZxaDNOZXBQVkdGOUlXcDZqM2t0L04rSUlLQUFv?=
 =?utf-8?B?aFJiUFRwd2VwdHJrQTFiaktYeVRBMkRobHVNLzRhbDNyYUJDZEVJVC9HZkU5?=
 =?utf-8?B?VUtteTkzRVdDVTZyTEVlV0xoR3lmV2g5a2ZMai9mUllQTlNCRjZybVlCOUNY?=
 =?utf-8?B?clZQcVQyYzlFbXA1QzRGblNVYkxjMTBrZTB0L3B0Y3FvQnN1OXUzQXoyd3Jt?=
 =?utf-8?B?Zk5taURIbW02K0hyT2VWalBFZWQ5MzYzclFwYUQ3SGhpUFkva0Zvcis2UmI3?=
 =?utf-8?B?RXlhK1l1K2VBZDdRd2FpalUwZkxkbEY0cWg1VmxZUUtqVDM0QThpa1l1eFdZ?=
 =?utf-8?B?eUZsQ0h6TGdXUDdTZERUOStWWlgxd28zYmpETDBEbGxuWnhncHBYTjV0dVI1?=
 =?utf-8?B?Z2s1MUNqZGJuZjU5TTlFVkJXTU03UFk1WTBhRGJTSjZSdWNkSHdRajRqUUJH?=
 =?utf-8?B?REVCbnNXQi90eW9hMERTQWs4ZCt6dXR4VXlvdVFCcFhZZHpHNGk3Rk1qVjNw?=
 =?utf-8?B?TTFlMUtYTUNmTkEwQUpid0ZSNko0TWUrZ2xtTGVYTytST3p5Qk85a2NEZGxk?=
 =?utf-8?B?UTh6emd4Z3ovcThJalJoaEprRkVuNkhrOWZjbUNQSFFud01PVUFEVjhNUGxT?=
 =?utf-8?B?a0FJYmQ2RmQ5WHJhN1I3V25EcDBQVENpVytMUnR1NXFlVXJ2SW80aU5uaFkx?=
 =?utf-8?B?Mzd6SUwyUDRTSi9hV2Y0b0FYSnU0Y2k5bzQ3QlkvaGlDYnlabHJEYVFWRFFw?=
 =?utf-8?B?UkNyUW1pWWZhZGRYd0ZMRWJ4Zk1SakJ4N0JrY0pScG1xQUdlWFUxWWp0YU43?=
 =?utf-8?B?Yjd1VXUrUVRwMFR5S2V3TkNNVXFBemZYVEp4ekJLRkNhYkNpM1JHZHRWSklM?=
 =?utf-8?B?N1c4UytRVFZhVmx4THcxZGdGY3JnMHJyRzVQaUZtT2tpd2U1SDZuWUhrYVFO?=
 =?utf-8?B?d1pYSWxTM0ZhcG1MOHBzUDF4U0pibzk4Z1YxbTgrR1FLeVN4OEJ4dXFyZGgv?=
 =?utf-8?B?VnVqOHZIMVpWOUYyT3prcEFYay9jTnpyd3V0b0pManFuUG9pKzRBUFYraFhW?=
 =?utf-8?B?bG9Mdm0yN05UQXh2YTNnNkt0enhqVXZIKzNpVWY0bEtOL05QUERQK254Qk5l?=
 =?utf-8?B?VUtCaExxYTlVUGtYSTdCU1AvM3VjTzI5WVA3WEtSY2lPZEdxZ1FXRjdkS29s?=
 =?utf-8?B?K2VrQWZUY1Fnd1YyaUxKOWQ1ckF1bkxSdEw2dTdvcWFSNmxXam04eXpNTFd5?=
 =?utf-8?B?OWp5dk5IcnVEbDZqWWpSd1RZKy9mak1KUjJ5b0MwV1M2R1lkdHNlVGVUZS85?=
 =?utf-8?B?ck1ZMDJzVHlyMzIxc29SSktoMnArV1hKY3BuRGJHS3ltVm9Nb0MzSllSYmly?=
 =?utf-8?B?ejlCaitPR2JRcE1VcWF6WEgxbFFWdTBtaFVNUllCMWQ5eUtPc1NxUzFKQm9W?=
 =?utf-8?B?dFpPMUVnWnVITkFuYkZqd241SUJHYm16RTl2enduOG9kTWVDOXYwRzd3Yk5x?=
 =?utf-8?B?ZzY2UUJ2ejJpb2QrdU1DZUd4QUkwMUpaR1RjL2dMOEQ3SWZ2QVhyMkJBTmlW?=
 =?utf-8?B?RkEzNlptWTdpK2RRYklsbms0MG5VTFRMOUlJck02eGNzYmZId0xHOEplVmRJ?=
 =?utf-8?B?UXdmMERIaHdERHRkR2pnb3JqQmIySVhONGlzaU5oY21rQXo1ck0yWk9uSHY2?=
 =?utf-8?B?bzB1T2ZOMkhnQ1R5RVpXQlNVN3I3Nk5aUFphajFicFB3Q3BZY29aQ05ocTFM?=
 =?utf-8?B?MlZMeUFWMnBBc01HSFNaSE92ZTFXSTJqOGNlMGdDNytLNkRtcFNBSnFab3Nn?=
 =?utf-8?Q?SfBY4/2UlV7ebECQ=3D?=
X-Exchange-RoutingPolicyChecked: VPjfO0t3/UkfHbtD6yAW0QLyrI6YCBu1REih9x2uYdqICWEGracLaCCcvkljyrBYd97Ia0WhBz0qlxkbB19BcRsKkvEbDCVICl/+pSo6Nggv1JqIZq1sW/iwMzgq88wc0Xi7zg832Bjg4n+hMys1kAOGINMry9atwb/DwLezoQJwwSCLSZXHS6PdhxS8JZ4qtfxPa8YMeKTqU2zYsgsH3sMCDoyi4+uASR+pQ2JEmIsrhyY2ENLXTZSxIWfDAaOCrNa4agc8/EWkYB4g57EhEgx5qHgGAu+1v/20dKZ0KW1QNLN4q13LXFZz+45jUjArdG4enWY0Ro2rY08VqYzHDQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 506bbbbd-1138-4aa9-2028-08df4f12cd36
X-MS-Exchange-CrossTenant-AuthSource: CH0PR11MB5524.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:50:28.2519 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S5ULikxCMTx2hTTcm2IMNttXNKs83d4yS1mUwcpaFql7qbdonXhAG4OfZLR+vLg8/72Nydcvz6cM+TWDaLCfRVDxLOAThB+X/8wZ5qX3RPI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7844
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/16/26 1:04 AM, Joonas Lahtinen wrote:
> Quoting Gwan-gyeong Mun (2026-11-13 21:09:04)
>> Hi Mika,
>> the description of the "ttm_bo_access()" API states, "Should not be
>> directly exported to user space via a peak/poke interface."
>>
>> When the newly added "ttm_bo_access_locked()" is used in "eudebug", it
>> is ultimately exposed to user space via functions such as "pread" and
>> "pwrite". @Mattew Brost,I would like to inquire whether this violates
>> the considerations made when the "ttm_bo_access()" API was initially
>> designed.
> 
> This was already discussed during earlier series review.
> 
> Here, the application itself doesn't get a peek/poke interface, it's
> only the debugger process. The debugger process is also given heavy
> hardware flushing operations that are needed to flush out eg.
> instruction caches.
> 
> This interface is pretty much mandatory to facilitate memory access
> for debugger on our HW as the RCS/CCS/BCS engines may be stalled due
> to a later page-fault in the queue while dealing with first page-fault.
> 
> In that scenarion, submitting workloads to the engines to facilitate
> single word modifications to memory would simply be blocked.
> 
> It'd also fall off performance cliff for single-stepping as GDB at
> least on the Intel GPU instruction set is very heavy on sparsely
> accessing a lot of memory during single-stepping. We already had to
> separate memory access and memory flushing to different operations
> to make that more user-friendly for interactive single-stepping.
> 
> Regards, Joonas

Hi Joonas,
Thank you for the detailed explanation. I think I missed the discussion 
regarding the part you explained in the previous version.
As I mentioned in my previous comment, this patch is a simple refactorin 
and this patch itself does not seem
to pose any issues.

Reviewed-by: Gwan-gyeong Mun <gwan-gyeong.mun@intel.com>
