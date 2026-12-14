Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1443A606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 18:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oDhBZkXl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A14010E8B7;
	Mon, 14 Dec 2026 18:55:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5AC710EC2B;
 Mon, 14 Dec 2026 18:55:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797274523; x=1828810523;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=8LWk0w909Zd8ZYvvTSoFaIOlxuc5kpui5A3o936VyFk=;
 b=oDhBZkXl9IpcHvxsWgfyX2Teo+CNCNpH6lr+eSQfda51+kLfY8fkUnRQ
 jIEUwHM6Ar7is+iI74n7ddQyVfj0psMFXu+WtpC+gh3HzDHHm9MBYZE89
 XLyYDYcfC5tgL8mrOjHlyTtR6E+wgntKmuqsOUGbJ7hq1l0JIOPWBSHqN
 sjVbUozfLfJT6Yu1Wr2rNE1p+tyBptk+grZG5508uHQQNqDZWGMGKiroj
 azXDjTJihsbYTLVB+/GxWxBRtKOHCow3neu39if/KKUqiUA5YOipFwa7i
 5kGLPdheCxL9vL4FtXDW0HCJ1/767zjM8T7yKVAcqH1GUfOHaUlVr0ESd Q==;
X-CSE-ConnectionGUID: Dry0wi6ISe24HRGfNLXwNQ==
X-CSE-MsgGUID: JqAA8CMDTEaGZo511BAAeg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6326127"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6326127"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 10:55:22 -0800
X-CSE-ConnectionGUID: 0d0/5FO0Rg+JTgL+EkPPNw==
X-CSE-MsgGUID: XVMFZZqlSjih5pUREsz5rw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16919639"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 10:55:22 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 10:55:21 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 10:55:21 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.10) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 10:55:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kGylO8DyDwR+NXcdoHmRiDIMlZh5bZVHL38OkbBxDcE3S7nFdhJ/ZENJMrW4hHchG6yfcaYV9e2EN1Lw9Yq2YFJcRQOMtHMoIp8PDNmi36uDvDYpGh92NGvQhsMKu+4soiRRsz7NJs7sCtz3G6/BEmNjpwteXLHPzFUIGuWmE2tX73m2KiDhA9PDQlYYZVbaQa7qvVZymaLxhGVdkx0Sz/fSxWJWzpWPa7c9v1Ii/dayB9ERXwfsYM7NFazUrUahYe3ip8SZjCrYGRT66JQuHVT8gGBB5SK1ibGd/iOZdSBToezEUblEkWZ6Fsgm/UMcVWIzUXvFdN2y11mTc6U3mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8LWk0w909Zd8ZYvvTSoFaIOlxuc5kpui5A3o936VyFk=;
 b=UiQsrsHLZoSxDUvEnYgEEOs3NdtTyjVznBecrIU1btgWW3I/PKzESzgh91hqeCpJBhBgIs/krE+WpiD72eCwxdfW0XW1V3Z5jRoypz2JHjMOyhEqOmcnvlr3ZIpVnCNx9GOGbczLEN62mqpm4hNbkTaIU9taP3mNv7t3S4EsjVEx4oOwRPwgQiXvpm1SACAO6+0VD6IEZQ8jnkkN+xnXSjGDlZiawL91Bc1w7BQRVvzpGDj7n0unhmiN6+s3ceqLxBZIkikdBIocI2PtaLsqmkXHN7qMEUmLF7YQiefs1N6/2y0D0V/mgfUa46fPpmQdIbbWCA+Z/4XZI23I1bgWIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8208.namprd11.prod.outlook.com (2603:10b6:8:165::18)
 by SJ2PR11MB7519.namprd11.prod.outlook.com (2603:10b6:a03:4c0::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 18:55:13 +0000
Received: from DS0PR11MB8208.namprd11.prod.outlook.com
 ([fe80::ecb0:7475:84de:ca9c]) by DS0PR11MB8208.namprd11.prod.outlook.com
 ([fe80::ecb0:7475:84de:ca9c%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 18:55:12 +0000
Message-ID: <da4d3ade-85d7-43ea-a438-079933b4ad62@intel.com>
Date: Tue, 15 Dec 2026 00:25:00 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/3] drm/gpuvm: Allow deferring the final free to a
 driver workqueue
To: Danilo Krummrich <dakr@kernel.org>
CC: <dri-devel@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 Matthew Brost <matthew.brost@intel.com>, =?UTF-8?Q?Thomas_Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>, Alice Ryhl <aliceryhl@google.com>
References: <cover.1797012992.git.sanjay.kumar.yadav@intel.com>
 <7979d6ed47577ae278e6ad965ed15d0e575dcca6.1797012992.git.sanjay.kumar.yadav@intel.com>
 <DNIBQ7DQ8FPN.5NB0VFMM4NPQ@kernel.org>
Content-Language: en-US
From: "Yadav, Sanjay Kumar" <sanjay.kumar.yadav@intel.com>
In-Reply-To: <DNIBQ7DQ8FPN.5NB0VFMM4NPQ@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0122.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:11d::16) To DS0PR11MB8208.namprd11.prod.outlook.com
 (2603:10b6:8:165::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8208:EE_|SJ2PR11MB7519:EE_
X-MS-Office365-Filtering-Correlation-Id: d1ab7f6c-4f4c-422f-3bb5-08df5a13c88f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|4143699003|56012099006|18002099003|22082099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261022075727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: P7caNigAmByIVlTKltyUkSj9IYfZnLBxGt9uojGzPeFOOWznr7bbmwGbssPO6qXojTvBgBdATKG9jJ9TxFJKNcgl/WMRyxb7vEFj3ZLhQd8DMnwwCiTvw6dW8S2hLNhrtW9Mr1aQI7478lgmrAXkSgxHreXw51XZg3U0spAaMbHiFXylmnQJ60mLCmpvUedGtvR11gnpIK2AD7RslfACh7KdUuLE4fV29wkDIpU7uMYrHMtM4y9mbHNcdLOt6txjV6rk3hTpzOResbkL5FuMtzGAfVVpwpybjV6FRUnni4+cwNEil7QEk0lRrSv/duqI/ijQEWN6I+KQqnt10oFA2yktzV4d4kiij8UT0DDhBd3dh9aDCDFY1xm2EPEsyVAV9RhS1321+R2NWD5KtNfG0DpdWSMhhiGbZJeFfnfnwfghenppESBSUMbPvOxcrM2l+kBSrDEGmHB+LbhLL/0DComO9DIzP0ZVtjApxJKwDwTZxJYZCIyfDL9UUwl5aA04Q+x7FstqF73YLtcXDD04fDaY8XRaDtI3U9VSBXGiH8xF93d8XueW6a5eF0GTIS7VTLKq5tfTPY13KcS0YGpVJ8ewQD23qxm7693h1QZMM5FUseL7IwUsD5kO9vAv6JXXxtBEzglf8m3xD2F4sHHYdNe/7Jm2vuWDN1IabPh/iu0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8208.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bHVwOG5udTYzWFNLbHF0Q0JadnNOUEFvQ3pyMFgvRURHS0U2UVZzejdONjNs?=
 =?utf-8?B?Q1JoSmxFMW9RNzliMGdpVWpUbVdRNWZzNVJHdGlnQXl1aDR4eGtrYXFFcERX?=
 =?utf-8?B?WUIxTTJYcGkrMm8zZXZyT0FKb2pYTFFFaDllMGVXUWR6VldMWDZGQjFCc1Ax?=
 =?utf-8?B?ZlI3aWJEMkQyMGJLSWhnWlBWNjcxVzZiNTBVMXRSRHBKOFNtOXJ4Y1ZLZlhn?=
 =?utf-8?B?TGtYSEV5Vm16N2lyZ2Nqdm9qSFFsNUF2QU1PUzlKODUxZm5aZk1pb085K0VG?=
 =?utf-8?B?bTJ6dlZaQWRUVHNBOE5rbWlydEcvaGNzNUhtY1RiNVQ0aVR5K29hZi9vRHBH?=
 =?utf-8?B?akJ5MW1SVHpTS1U5RlhGaitEcnJqbkZ0Kzlmb2NKdEZKMW40anR5dWJPTnQ3?=
 =?utf-8?B?RHQ5aEF3KzdlY2FsZ3dNbFRGZTNwZUJxb1k4TXVWWFR6TVc1Y0NjZURuV3lu?=
 =?utf-8?B?Wk5GY1BGT1UvYWUzZmhkR3lNb2tlU2ExSEhDbjhsaWpEK0dzRFhkZjVPbDRZ?=
 =?utf-8?B?ZFF0c1VRLzllTHdheExYckxESDVpNGFGUVZnZXlUL0h3N1MvdEh2WVRZZitB?=
 =?utf-8?B?cUdFVXFld21hM1huVVB6ajNNV1krVVc5VGtPV3JCNTdhNzVrWUd2T1RQeXpK?=
 =?utf-8?B?UEduTmo4SzZYVFVkeTVnKzVJQy9ZTVlFb25hNXVBUGxOcjk5VTRtR3AzSVlW?=
 =?utf-8?B?SEptVER6bDZLYzBvZVhRQllHUGxVb01ob2U3N1pDL2dYVzRuWDU3enNFZXBY?=
 =?utf-8?B?ZUpyM3F0VEZZQUF3UytObk1mcTV2akJBQjMxcVQ5TFIrWnBEQ3JKK3lvSzA3?=
 =?utf-8?B?N082aWhmbllUUnZkTXROZUJ2WDRJMGNwY3pTMDNiTTRDcEsyNHJqODZlSkZO?=
 =?utf-8?B?RVdrZUhJalVCeklkbEYxNnhZZXpzdzdxbWFERnNMWHNjdXBoYyt6c1EyKzBV?=
 =?utf-8?B?NGlSYktGT2U2QWREUnFrazZ0SGlsUkhraTJQa3pkdUJ3SlRwcC9vRDl3Mm9U?=
 =?utf-8?B?Q01yVnd3MTBnaUgvUFlQcUtQZUhoZW5rL3ZxKy9HQzFVdXN6VFgzWWwyTHlp?=
 =?utf-8?B?TGx0WVZXZ0pwRmFYdEx3RmhnaEZrR2dHeE5lRHBpaUcvWHhZSUFNRXZ4bXg3?=
 =?utf-8?B?clpWWVRhdFlqRkQ3UDNiSkJTL3JucnlNRE1lMVpiVXhFUldpSjN3UEJxUmtl?=
 =?utf-8?B?ckp6bEFRajZGT3prM0JQSVZrWGU1Q3R6b1c0SFZnL1BsNkNzdnljTVFzZWNT?=
 =?utf-8?B?RktNVURyZVQyMTBWRUo1Vm8rajVzLzBxdkdmWnBrbXJQT3dzNUlBL3lvNFNC?=
 =?utf-8?B?Z1kxN3ZSMkhYQVZZVm1veFhuNVJkeDN6UUNZYXE2Ly80SXhZK1JrZUFnMUxR?=
 =?utf-8?B?eU5JY2VLZDRrbWNjaXRWekNhbnlidUZRbkw3MGFGa1NvS0pkbFc2T3hzM0Z5?=
 =?utf-8?B?bW1MNFVVcmZQWk15d3ZHUUFpUWUvYWZwSUVuMWhSemxTRHJTQXRoNnJld2kr?=
 =?utf-8?B?eXFzakQ4VFdUcVEzU3JhdnFIMDlkYXovc2JoYldDZTVkRjRsU2h3YkdxYlFr?=
 =?utf-8?B?UFBrbHorSDZyNXRrUzdnNE0wQ3NVYUFSalBUcVp0aUJNUitST1hQbjBJSFJh?=
 =?utf-8?B?alNsQWRYcXhsWGFzNUpVMGlhKzJZRFoyQ3JGTmllNmhCRDAyalFucDFmVllL?=
 =?utf-8?B?Ym9lU2JOTFFkQWtxZHdmaGNLcG1oTXdVam9YWk0rN29QTTgrN3dzbEF0dTA1?=
 =?utf-8?B?V0twSzNqOUxObFlORDVMdFlSc010dHZhN1A0cjNzVE1XUWZlSHVUSFNtVE4z?=
 =?utf-8?B?QWM2c2o3Wkx3V1JjMGd1S2JJYzltazhVTFp5UEVkV0wwdWltQ0hCVmI3aEsz?=
 =?utf-8?B?aHRGdjFQMUNOVUV1S0Rpc1ozdTJyYXRNRkp6VlhRdzhjbkdDanorQVp4cTM1?=
 =?utf-8?B?R3dKbnVoYTc4ZnNGZFdWaURMOTNjcktpdXExaUNORUV1UjY3ZStRcTJLNkQr?=
 =?utf-8?B?QytNQ2FlS2NVMkxxeTdUU3ltbmsrOTNWVnExUytjTUJvRzhKUGtzYmZ6b1dP?=
 =?utf-8?B?YWpUb2NWeXBra0VqaDNJWUZsN013b1dPQ2JheWdKV0pJSzhsWVB3bDNjKzN1?=
 =?utf-8?B?eTVUcGIwbHRrRzlzeVVjdXhFbkRLeHg5QVgxeFRTWG0rRmcvaEZIS2RnT3Jm?=
 =?utf-8?B?bjU3U2Y4MUZ2b2xoblByUlFYSjRKcmJkb09NdFR0ek00WFNYcTcwOCtEMVov?=
 =?utf-8?B?TjdGSWZaZG5LcHpHOVpIS3kzejRzNW9yNHVYd3lJT2Y1QmxsTUVRU0xSc1hE?=
 =?utf-8?B?QXdnRjdxajBiM090M3pFdXpnS3JoWUt5WTRQUWFSUFZ2VjAwem5YODBvWmZn?=
 =?utf-8?Q?5I1mWjplDetu9tJ8=3D?=
X-Exchange-RoutingPolicyChecked: M6xBy3ljm5uc8n+k0OZcpQSvNTKmSUNfVrjIscja5IgpByHpaucboUiPlfeqHUanLvGf/JGRDjWx2WVG6oA7vsqbINiYhweW9nSt6rNWexjZXH0Ot+8J0fqwD/lvSB1R7WWc3cGpJyPBTyfgPIlmE0qWPuajPdJks12vtPKhX3rlssFrB/CWbSTh2fBa+hB7ep8zvrYYQjf438gnVNDsvpA1g1Mzx/7gCxgt6GIUWosQRxFbhR1l6sHBwIKOW8NbWJpfNBQpZ0QY5UjhoQGP4ELPx6gfwNTsdn84KokJSfz3RTdHRrEImo52N3UA82ZuhdSyQvL/VD8t4C/eRRn9UA==
X-MS-Exchange-CrossTenant-Network-Message-Id: d1ab7f6c-4f4c-422f-3bb5-08df5a13c88f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8208.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:55:12.7952 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MQysZ4BCBNnfT5hXt85UBeT5eKbp2BfzLggXwNQVU4ppmKvyaSS3M+zHOqdqpN/aeby4sjCwGPMWktxrY+Ga9zLGroYp+ej9gnQlDyZfyFs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7519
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12-12-2026 05:52, Danilo Krummrich wrote:
> On Fri Dec 11, 2026 at 8:41 PM CET, Sanjay Yadav wrote:
>> drm_gpuvm_free() calls &drm_gpuvm_ops.vm_free and then drops the
>> &drm_device reference taken in drm_gpuvm_init(), both in the context of
>> the last drm_gpuvm_put(). That put may come from atomic context, or from
>> a driver worker that the &drm_device release path waits for, in which
>> case dropping the last device reference there deadlocks.
> GPUVM should not outlive driver unbind, there's no value in having a GPU virtual
> address space manager after the hardware is gone.
>
> I don't see why the final drm_gpuvm_put() should come from atomic context, it
> should come from IOCTL context (e.g. VM_DESTROY) once the VM is idle or when the
> device is unbound (i.e. remove()).
>
> Now, a driver may defer the destruction through a worker, e.g. from VM_DESTROY
> for some reason, but it should never come from a worker that DRM device release
> waits for. It should be a worker that driver unbind (i.e. remove()) waits for.
>
> The lifetime model of GPUVM (despite being reference counted due to the lack of
> alternatives) is *not* shared ownership as in N entities own a GPUVM and it
> lives as long as there are entities.
>
> It is a bounded lifetime model; it lives from VM_CREATE until either an explicit
> VM_DESTROY or driver unbind.
>
> This is true for almost every driver private data structure; drivers have a
> bounded lifetime model that goes from probe() until remove().
>
> Now, I know about the lifetime model of Xe, and that it keeps everything alive
> beyond driver unbind and therefore has to synchronize access of device resources
> at the leaves of the call graph and that it certainly can't be changed over
> night.
>
> We discussed this, both on the mailing list and at LPC (see also my talk [1]),
> and the correct approach for subsystems and drivers in the kernel is to prevent
> further calls into the driver after driver unbind and destroy driver private
> data.
>
> That said, I am aware that we have to find a solution that works for Xe today,
> but this patch goes in the opposite direction of how the lifetime model of
> drivers in the kernel works and I don't want this in the core infrastructure.
>
> We should look for workable options to deal with this within Xe.
>
> IIUC, currently you have this:
>
> 	BO worker:
> 	  drm_gpuvm_put()
> 	    xe_vm_free() → queue destroy_work
> 	    drm_dev_put() → device teardown → wait for BO worker
>
> But if you put your own reference count on struct xe_vm, you can do this
> instead:
>
> 	BO worker:
> 	  last xe_vm_put() → queue destroy_work
> 	
> 	destroy_work:
> 	  drm_gpuvm_put()
> 	    xe_vm_free() → perform cleanup synchronously
> 	    drm_dev_put()
>
> In this case, Xe retains the initial GPUVM reference until destroy_work runs.
>
> [1] https://youtu.be/3A2vGbc_rxs?t=672
Thanks Danilo, agreed, will drop the gpuvm patch. v5 adds an xe_vm 
refcount, so xe holds its gpuvm reference until destroy_work,
which does the final drm_gpuvm_put() from xe_destroy_wq, flushed on 
remove(). xe_vm_close_and_put() removes all VAs and vm_bos before that,
so xe's reference is the last gpuvm reference, and will assert that.
