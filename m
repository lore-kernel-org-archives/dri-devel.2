Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76433606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 23:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gGDAlKLh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9AFE10F56E;
	Mon, 30 Nov 2026 23:54:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB99710E09A;
 Mon, 30 Nov 2026 23:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796082867; x=1827618867;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=sqTcseW/MPUtAUCoCR0HA6PX+RhghRdu0O5cAcTeU8U=;
 b=gGDAlKLhE8NRmyRdbwJACmk0dLt6aDPy8Ko+NKY9yuX15pQRzjFrUKqN
 vKZm0loZM4z1DockMfyz+bMvBKiGVTNYNVqafnhOtuLweghzjfkot4lQr
 X50c1cJqkU2cxHDFz3Btd7lSkYMn/uYYxke8hHlERi0YqCydYwA4mtyur
 zadTVHSqbDK0wCv0OHSveD6od7tL6Ylu9gb/90b2MhsDcUDjPdUin7DQh
 mF3iqz46rgDgBxMIDr/AWSVyKK+gNsOwHoCkQVugvI+mArcYi8LAmtdwF
 X1H15SlnkPmND6wR1oGSylkgV0bVzQYAsLPxIFdUc9SDGINrNF6Thwj0O w==;
X-CSE-ConnectionGUID: Fig3pCfDSuO235Uicqs0ng==
X-CSE-MsgGUID: easRaYf5RRe1biuo4khITg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4780853"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4780853"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 15:54:26 -0800
X-CSE-ConnectionGUID: dTbqr+CkTY67OC6apnx5Fg==
X-CSE-MsgGUID: DBVV84RsQsycHSiiznO4hQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13397233"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 15:54:26 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:54:25 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 15:54:25 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.10) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 15:54:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vT8Jlt9BsAaDkWFeYCh015VDuKi9sg+xwEqi9ZaluJyTfhPunfzfp6C/C7+RYidl2JtBq9/P2vREb1Y0sONM7g3t4MH+vsAwxKCObIRkvqXDKMtpPBRgB7JZgRS0vfX8u8HcFpV1VKk2psJFVpQccM/hPo52oG81fCtGTefCejnH8eHrLNMG5tYB6+HbktZpihbGWDbwbDGd5TrmbsDn2x5l3scyhgT1rl4KHlIrcIFr9FsqmkOBqh+ceVam1X09rcxlTzkreSZStiSpJnfj+goqexyNa30IVUBUX52RBiWoIEuLq0mcmsdMPVdF3j0/JEJ6D/MbYCbqCwoJ8/wmhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sqTcseW/MPUtAUCoCR0HA6PX+RhghRdu0O5cAcTeU8U=;
 b=jEBYDI4NDVsmCsT2S2Y9/SXAOvmGV88LEtLDhz/VsBHmWcDTvIfaorzXZL/UI8ed6lVrvlsDx6esWmLp+vwqFe4bEmNtrkvQRiHwmIZzSAEtivtOIfMJm3BCntKVFG6oCdBEZTk04q2iy8Lfl9pa1Wt437x8ffpkYr7iEAo9b9SLNucCx0z5RhVPElGUOJ/E71ovPeG3by3o4i2r2p1JzkQqF5Dp2uF9hnFogU8Id4qo0sHj1YTKVz9FHcXsba/b6538hWYCPN/LrjM7AxHIL7EEawRSUMUEj4IaNnHbVO1DxGQww7Rzb1yhdN0b2g4Pdz0lI3TU7MowP5/iSJAmvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH0PR11MB5524.namprd11.prod.outlook.com (2603:10b6:610:d7::6)
 by PH0PR11MB7423.namprd11.prod.outlook.com (2603:10b6:510:282::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 23:54:12 +0000
Received: from CH0PR11MB5524.namprd11.prod.outlook.com
 ([fe80::21eb:d2a4:d1af:5d46]) by CH0PR11MB5524.namprd11.prod.outlook.com
 ([fe80::21eb:d2a4:d1af:5d46%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 23:54:12 +0000
Message-ID: <5d919723-f14a-41ca-a99d-401b6455661a@intel.com>
Date: Mon, 30 Nov 2026 15:53:15 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/20] drm/xe/eudebug: Add connection establishment
 documentation
To: Mika Kuoppala <mika.kuoppala@linux.intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <simona.vetter@ffwll.ch>, <matthew.brost@intel.com>,
 <christian.koenig@amd.com>, <thomas.hellstrom@linux.intel.com>,
 <joonas.lahtinen@linux.intel.com>, <gustavo.sousa@intel.com>,
 <jan.maslak@intel.com>, <dominik.karol.piatkowski@intel.com>,
 <rodrigo.vivi@intel.com>, <andrzej.hajda@intel.com>,
 <matthew.auld@intel.com>, <maciej.patelczyk@intel.com>,
 <michal.wajdeczko@intel.com>, <dri-devel@lists.freedesktop.org>
References: <20261109135549.4128280-1-mika.kuoppala@linux.intel.com>
 <20261109135549.4128280-5-mika.kuoppala@linux.intel.com>
Content-Language: en-US
From: Gwan-gyeong Mun <gwan-gyeong.mun@intel.com>
In-Reply-To: <20261109135549.4128280-5-mika.kuoppala@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0380.namprd04.prod.outlook.com
 (2603:10b6:303:81::25) To CH0PR11MB5524.namprd11.prod.outlook.com
 (2603:10b6:610:d7::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH0PR11MB5524:EE_|PH0PR11MB7423:EE_
X-MS-Office365-Filtering-Correlation-Id: 227f15fa-1db4-4a47-4b61-08df4f3d3b51
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|18002099003|22082099003|4143699003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info: SMT1m/ZQBG0MbbDSSm//2SRTgF8e/6RBKCeRHqNvZeNNsYlSejBUgG0fAOo3afufh/5Wjep6LSDFS89J1KGrJi4+kPtZRGOACehNpN6hqeVwJ6Z1XpFrqfcUPS9s/JYUnl4HU+Pel7Yb7CJLds0q/mWFWSH6xOSYN3b/Rb+oD2OxU4zvVY838p1ymMG7rI3gDE04ZfkfRpXiAx1z2rSPnoJYwteIgF/aQxI1hM9Ktvfq6hmfCZXF4Bf3L27GrRybbAQ8lg2477O++naGfMKhL1ahQmR1ySGbydb3WWlUJY+noRbmPi5gXC+C+prEtyoihnyfR6O2IfAjcLWMHSk/YdwKNdyQRPbvnrNpTTTQueK3yhfuoyNJBrDHO7bjZvJ0prVDaRnSQIX/mveILklGorGHVAP2NGy7dTDEQEuIb07Cfo8UAJosBv27+12Y+tIfgpvZEJGbpn+EFLr7fuadB9lZ8AYkMp20gkOP7dgK1/7dMcmjykOGOu7EKi1dSQuNscKffXZuKE5Gyiv6OSmxWo+RwzfIBFWxf+wUSM3qoeXBrREImsULCfU4lvkHaNvT2oVBsdAvQ85zurZECwp+7DNtFi2kWPapc2Lu4hzuohosmjCQgI6Q2lMKJ5WC/fs5iX4rouvvYoLv/8u67GkcGoFrq8jzpl0Wj6iBkhBNlbk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH0PR11MB5524.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006)(5023799004)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N0JaQlRCOVFlSFJTTXVWWHdJL3dmN0VTUDQ3blN5Nmd1VWU0bFQvS1ZXVVVo?=
 =?utf-8?B?RmFGMGRCZmJDamZuTDVaUFFtZy90MUxuczVWdHV0UnA4QWNlcFhPZkpTbW5F?=
 =?utf-8?B?R0lvajNkNFEzTGVxZGdzbmM5UW91ZVgyVGN0T2lpUzBvZnUxb3J4VWpvSEhG?=
 =?utf-8?B?YkFUT1VWd04rZmQ0RitWSnUzcFFyeWhZdnhUVTUrOGd1S2VCckx3aExjemZv?=
 =?utf-8?B?b20wL094ZEE5U3hzVDJwbEpISEhlajBveW9GYUZCYXdielNnWmVaNkdDVkRz?=
 =?utf-8?B?MnpOb2NkbWxFeFVyVXBydU9oVUVYdXdBUklUdlNramEySlFDQjRZQ0tPYmVp?=
 =?utf-8?B?bXNJaENPQTRoYXEyREV3RUwzRUhpWTQyT2MwM0ZYdFVJOXgySzFyLzBlMEtz?=
 =?utf-8?B?WHlKZHlGZ25BTGk2MzdMSUZiNVFLV2d2VW9JcDg2WGE2OXVYMmlmaVI1SE9O?=
 =?utf-8?B?eXgvTWRtbSt3TXkxdTJydzI5S1dtQUFYZXVVQWVXemRtK2NxZktxaDlZRzJz?=
 =?utf-8?B?eTBGbklrbmZXWHRYdFVzOWUvckVacXY5S3pBbUhWZ0lkMm96QzhyeHBoOTh5?=
 =?utf-8?B?b2lWMWF6NGpjcjFvZVMzVXhRaEx0L2tXSXFqQUJtRVo1L25FOURuNWx4Wk5R?=
 =?utf-8?B?ZFVQelkwRUF2cllDZnBFY01YVGtER0k1empBRThNaStXZjl0NGxTcitUakhO?=
 =?utf-8?B?aHhJWXlnOGFNcVhabkhxUHdDRmlGdzRRVk9hV1pJeFVFQ1FVTkVLZ0tsM3cx?=
 =?utf-8?B?Yk44VUlYejVlUzFDRWJ1YmNmRzU2OWxrTG9wdno4WUxtc1ZXcWxCWld2YWx0?=
 =?utf-8?B?QjBZQ20zaDlUc1JQR2pzT3JmMTVITFJjbUp4Qlptc2NCU3YyZ0FZcmxWWmc3?=
 =?utf-8?B?cVZDYVFiYXF2bTBGTzJZUFlhVkpTT1d6cUZDYko3SWQvM25hVGtSYnV3RStm?=
 =?utf-8?B?TTY2RmtONXZ6RDJkcFo2ZzloazNBY3padXlNNmh3OWEzRldZYnRYR0ZLb0dR?=
 =?utf-8?B?MDhSK3piaTRRaU1nZGZmNFRmZUFIMmJEdnpDRS84UG1QOXNEQzQyaEJzYmFy?=
 =?utf-8?B?dEMvc0J4ajN3NXRZVXhwWG1oWHBIR3ZhUVA0V0tmdE1TellOWTBjeFAxRnEy?=
 =?utf-8?B?SldHb0Q4KzJrNGlWb0FqU0hmTW15NlBMUVYwcm5LWDR4aXNuWjBFdzU4ckdW?=
 =?utf-8?B?MHhJejZKU0lMSkdsRjRJSkpZc2F1VXJtNjl2UVJaT0VGTkJKWHBzcmRwZzZJ?=
 =?utf-8?B?OEtBTkROYjNHQVd0VkltTW5Pb2FjY0MvUnlMUnZDYUxHV0UvQnVYTmV0cVJ3?=
 =?utf-8?B?V3FJNm5kdll6NHNDeG9nWkN2aDN2YmI1d1U1RE9EUUxlNFJEckhyRjRMcUth?=
 =?utf-8?B?QjRxek85eEUxdW5CQVFQd0lWenUrcFNrWVJWNmVMNUhLd29UckFIanlPemp0?=
 =?utf-8?B?c2M3RXQ2TFFJcVN0Y3c2ejIxSitMOVU0YkpVSEJhSHIycDZVZUpjYnpsNGtj?=
 =?utf-8?B?Z0pIeVJkMktjU2p1OFZSUm9TMWtDd1phV1lUbk00VStIRUVyTG5aU0RaRWJO?=
 =?utf-8?B?ZUJnNkNXcXA3d25qYlJPWTNNMlBxVHVTZjVWZExVRUN5d25NSGVFUDVTUGph?=
 =?utf-8?B?ZVVrU3JOTmkySTJINHozd0FzMTllNzI0LzlvYy9XM1VFTjlseHFrUEZjbE50?=
 =?utf-8?B?MEQyL3UyM200bTJ0Tms0RGcrcXRjVUhZRXZOSDFadVRHb3NyVGlrL0p3K2dJ?=
 =?utf-8?B?OEVZQTZZUEVCSnNuZGp0azdLcVYrYXhPWEVqOXdRSmtISEdSSkdGU3FqS3NM?=
 =?utf-8?B?aDZlQTZYcGZZMllQSzRnNW5DTmJoZ3NaU0NadTFyVGkwT1lEMEZvMEVPenFh?=
 =?utf-8?B?M0ZzUGppZHR0bCtzcThZU0paQzJTTnZLQVdqRE1lVmxXOGFwSTJhYThFWU1j?=
 =?utf-8?B?dmhpc2U2eU83emQ0V0ltRk1jK3IrZloxWDh4d2JuQmRNaFlId2N2eWZtRElh?=
 =?utf-8?B?a3hVa2Z3VjVsVzVPTTRjRERCZHFvMERXaTE4RVh4K2xkSjMxaG5vTzRlWGlR?=
 =?utf-8?B?aW8xaWpRSDlzbXBhR3VqOWtML29WNDhYcytFbm5JZ2llNDJReVdNZzkwK1BI?=
 =?utf-8?B?OVNDOFFpSGpTZzM3bHNNc1k1TmQvazNZWFZaYVYveGxlMkZvSGV4d1ZqU1dj?=
 =?utf-8?B?cUg2OGppVTU2cEF2REpJdkRFaFNyZUJMSU4yNGQwV1RqYnp2bXM5Z2JnTnhY?=
 =?utf-8?B?MVBnTnpKVTJwZ3lwczJEc0dITzRqc0xHbjIrZmxUSE1IcStDREtFb3h5SlBk?=
 =?utf-8?B?QzJhbFhjZDhEV0VRangvdU9zYkRML2F0ZFZKN3Y5aC8yWFEweEdlcjNpS0pF?=
 =?utf-8?Q?086o+3kT9O2RHCPI=3D?=
X-Exchange-RoutingPolicyChecked: Za5AOtvxnP0/s40C6We2wamhylCkofUALO91tDUA/VcZ0iC6ZiZtUKY/hC6NuFHG6nPUFPYJvmrRMoCL7SnVqr2VZd85tgQLi8nORr9n4DTq5G2U0EOh3xHJ9f9kINIXXk+YnIx2Sb26/q84cDojDgdoelRKJLnTqOfr8flsp5AI4HsrvPN+HFJZKlXivsYoUGXU/viuhy0pp8V+qU6rjtCZl4LxWhW8rt8X8wzXcgiGVk0A5E3ZBotb+6bYRyMXaxkoHnHPXOwP1+A75ZVBkbuuzy0DxiBAVsFIXRQcC9pIjrVpfbrfeuYQFgvHW5IhpCflhnFmK2cWIxk8LXCMsA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 227f15fa-1db4-4a47-4b61-08df4f3d3b51
X-MS-Exchange-CrossTenant-AuthSource: CH0PR11MB5524.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 23:54:11.8662 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y2uVqbVk+O0oKmGaJKKZJtOM4y+BR+53UvaEiv0Eyb5c+mRPS67zYHCUDGyXiWaZ9V9qzna5SqHgZVBZ876jIu9wtwFPXOC2qj+ftfimXTg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7423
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/9/26 5:55 AM, Mika Kuoppala wrote:
> Add documentation for connecting to a target DRM Xe client
> for debugging.
> 
> v2: improved Pipe and Fork documentation (Sashiko)
> v10: qualify the ptrace_may_access() parity claim per fd
>       acquisition method (Claude)
> 
> Cc: Christian König <christian.koenig@amd.com>
> Signed-off-by: Mika Kuoppala <mika.kuoppala@linux.intel.com>
> ---
>   Documentation/gpu/xe/xe_eudebug.rst |  11 +++
>   drivers/gpu/drm/xe/xe_eudebug.c     | 104 +++++++++++++++++++++++++++-
>   2 files changed, 114 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/gpu/xe/xe_eudebug.rst b/Documentation/gpu/xe/xe_eudebug.rst
> index a73f8bd9a8e9..9c6070784e84 100644
> --- a/Documentation/gpu/xe/xe_eudebug.rst
> +++ b/Documentation/gpu/xe/xe_eudebug.rst
> @@ -27,6 +27,17 @@ Connection Establishment
>   .. kernel-doc:: drivers/gpu/drm/xe/xe_eudebug.c
>      :doc: Connection Establishment
>   
> +File Descriptor Acquisition Methods
> +-----------------------------------
> +
> +.. kernel-doc:: drivers/gpu/drm/xe/xe_eudebug.c
> +   :doc: File Descriptor Acquisition Methods
> +
> +Security Model
> +--------------
> +.. kernel-doc:: drivers/gpu/drm/xe/xe_eudebug.c
> +   :doc: Security Model
> +
>   Events
>   ======
>   
> diff --git a/drivers/gpu/drm/xe/xe_eudebug.c b/drivers/gpu/drm/xe/xe_eudebug.c
> index 61572c006d22..d18ba28f43b1 100644
> --- a/drivers/gpu/drm/xe/xe_eudebug.c
> +++ b/drivers/gpu/drm/xe/xe_eudebug.c
> @@ -23,8 +23,110 @@
>    * DOC: Connection Establishment
>    *
>    * To debug a target DRM client, the debugger must first establish
> - * a connection using :c:type:`drm_xe_eudebug_connect`.
> + * a connection with the DRM_IOCTL_XE_EUDEBUG_CONNECT ioctl, issued on a
> + * DRM file descriptor of its own for the same device and taking a
> + * :c:type:`drm_xe_eudebug_connect`. On success the ioctl returns a new
> + * file descriptor, the eudebug file descriptor, on which the debugger
> + * reads events and issues the eudebug ioctls. Closing it ends the
> + * connection.
>    *
> + * The interface has to be enabled for the device first, by writing 1 to
> + * its enable_eudebug sysfs attribute; until then the connect ioctl fails
> + * with -EOPNOTSUPP. See Documentation/ABI/testing/sysfs-driver-intel-xe-eudebug.
> + *
> + * The debug target's DRM client file descriptor is passed into the
> + * connect ioctl via :c:member:`drm_xe_eudebug_connect.fd`.
> + * This is the fd that the target process obtained from open('/dev/dri/cardX').
> + *
> + * This file descriptor must be a valid DRM client fd in the debugger's
> + * (calling) process context. For debugging an Xe DRM client in
> + * another process, pidfd_getfd() can be used to acquire a duplicate
> + * of the file descriptor from the target process. See
> + * :ref:`File Descriptor Acquisition Methods <fd_acquisition_methods>` for
> + * details on how to obtain the target's fd.
> + *
> + */
> +
> +/**
> + * DOC: Security Model
> + *
> + * If you are inside the same process, you can connect to your own DRM client
> + * by simply passing its fd to drm_xe_eudebug_connect.
> + *
> + * For a remote process, possession of that process's DRM client fd is
> + * the capability: the connect ioctl adds no credential check of its own.
> + * What sets the bar is therefore how that fd was obtained.
> + *
> + * Taking an fd from a process that did not offer it goes through
> + * pidfd_getfd(), and the kernel enforces credentials there.
> + * __pidfd_fget() requires ptrace_may_access() with
> + * PTRACE_MODE_ATTACH_REALCREDS, under the target's
> + * signal->exec_update_lock. That is the check ptrace(PTRACE_ATTACH)
> + * makes, and the one process_vm_readv() makes under the same lock in
> + * mm_access(), so for this path the same ptrace_may_access() rules apply
> + * as in CPU process debugging with gdb. Most of the File Descriptor
> + * Acquisition Methods end up here, including those that only use procfs
> + * to discover which fd number to ask for.
> + *
> + * Two methods do not involve ptrace_may_access(), because nothing is
> + * being taken. With SCM_RIGHTS the target sends its own fd over a unix
> + * socket, which is the target consenting. With fork() inheritance the fd
> + * belonged to the debugger before the fork and the child merely
> + * inherited a copy of it.
> + *
> + * See :ref:`File Descriptor Acquisition Methods <fd_acquisition_methods>`.
> + */
> +
> +/**
> + * DOC: File Descriptor Acquisition Methods
> + * .. _fd_acquisition_methods:
> + *
> + * There are multiple ways to get the target DRM client fd for
> + * another process:
> + *
> + * Unix domain socket
> + *     The debugger can receive the DRM client fd from the target via a Unix
> + *     domain socket using SCM_RIGHTS ancillary data. This is the standard
> + *     mechanism for passing file descriptors between processes, but requires
> + *     coordination to establish the socket connection.
> + *
> + * Pipe
> + *     The target sends the fd number through a pipe, and the debugger
> + *     duplicates it via pidfd_getfd(). This requires coordination between
> + *     the processes to establish the pipe and synchronize the transfer.
> + *
> + * Fork
> + *     If the debugger spawns the target process via fork(), a DRM client
> + *     fd can be shared across the fork boundary — either inherited by the
> + *     child from the debugger, or acquired from the child by the debugger
> + *     via pidfd_getfd() after the child opens the device. This is useful
> + *     when the debugger launches the target directly, similar to how gdb
> + *     spawns inferiors.
> + *
> + * Ptrace
> + *     The debugger can attach to the target process using ptrace. It can
> + *     intercept the return value of the target's open() or drmOpen() call
> + *     by inspecting registers at syscall exit to catch the fd when it is
> + *     created. Alternatively, if the target has already opened the device,
> + *     the debugger can read the target's memory using PTRACE_PEEKDATA to
> + *     locate the stored fd value in a known variable or data structure.
> + *     Once the fd number is known, pidfd_getfd() can be used to acquire a
> + *     duplicate in the debugger's process context.
> + *
> + * Procfs
> + *     The debugger can look through /proc/<targetpid>/fd for file descriptors
> + *     and inspect /proc/<targetpid>/fdinfo to see which of those
> + *     are for an Xe DRM client, then duplicate that fd number with
> + *     pidfd_getfd().
> + *
> + * Brute force
> + *     The debugger can duplicate each fd listed in /proc/<targetpid>/fd
> + *     with pidfd_getfd() and try to connect with it to see if it succeeds.
> + *
> + * In both procfs methods the fd has to be taken with pidfd_getfd(). Opening
> + * /proc/<targetpid>/fd/<N> instead opens the device node anew and yields a
> + * new, empty DRM client of the debugger's own, which connect accepts but
> + * which is not the target.
>    */
>   
Hi Mika,
Wouldn't it be okay to include this patch in the previous patches, 
"drm/xe/eudebug: Introduce eudebug interface" and "drm/xe/eudebug: Add 
documentation"?
The added and updated documentation itself appears to be good.

Reviewed-by: Gwan-gyeong Mun <gwan-gyeong.mun@intel.com>

>   /**

