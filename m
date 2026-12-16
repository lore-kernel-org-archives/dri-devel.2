Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B1F606A6A7
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 20:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ldbnmIQI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1B88A10EA5D;
	Wed, 16 Dec 2026 20:09:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FDB210EA35;
 Wed, 16 Dec 2026 20:09:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797451782; x=1828987782;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=brbjgBFcJZRyb9K2/dmDfB/h5qVga+nQh4ITOH3caUo=;
 b=ldbnmIQIaUx3AzZDYkisFwNrQ9KVNpgQvTajAu6HyMbj0SQI89RMAEK0
 uf918JOIXyWHwq9E7/IhllRg0xMLmgY7JQkgW52z+GxME2OsRbE8JcIMe
 6XtfLIU3KoB2oQT1LYs9JP+H9z8+f6jSxbEbE+0id3xxkzXwBwQtUbSAG
 aXIYzSprPBePCFAmWN6vYQy8MvzeAa62CvbqLFFFU/fpkYJm7Od+yatzH
 w8ksIw6EJQYQNR7o0/sASKDIzZeVzIcnvGu0ogXjtlHegRP+kKVmTt/PJ
 j8kIxXti3zJbqc4cYJPFjCWAqHd/ODFzzvkObArWmJ0Qbhg5Rv1aJLO7y w==;
X-CSE-ConnectionGUID: Ut1T5wAFQU+jmzcPWeUZ+A==
X-CSE-MsgGUID: G7VpUqFmQhm9vNLbpVgscg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="157930"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="157930"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 12:09:42 -0800
X-CSE-ConnectionGUID: /G1Wqbv0SO+QJV3JO1vhrw==
X-CSE-MsgGUID: hDcGPFuNTqqq+VIMYR9cwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17531454"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 12:09:42 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 12:09:41 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 12:09:41 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.29) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 12:09:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KYVjNlaMkBQD9ZkNY9ti+vixinDH5lTIgbeumPfqmU5x48PILA3cpgVCAqMqP+bO8jrv7L1O8f1IznsBzSbivAIKSGZLLSDTYGYddtWemWwVwqfMBhzIbjIIUfTh4cR1KQ+uOixsEbPi1J5VWzshzRcwaSuaN44Tma52bQBG3KK8pEkyKIu0aayBmxnyet+VD4BrrbRXgf4eVUPTwaJLiLGxKyP+MfE+PNvTsvZNo9fdA2JSbNLU4KQPbe3QRbq3/CSYCsMJzgRIVh0KNCX+QC8WkQbwEJyIR7q83oJna3QArD2MadO9BSA48DLvryc/UGqS5YvKNAEtqmz3k99DdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+vdd6WpnGm1z7ZrUpx4KIObkY33MtGhGQNKUsvKt7bU=;
 b=GpA9QoKtYCiE8GV30lZSJ0p+d7Upw2w4xpuVLXfSP12NNZw3AW+xMkP7o9raH2+S9T2tHvkcGkpLDoiXjw92f5KvnJ55NtIYdZgmTIxvPwd8jsG3I/nrkyRanliF0cen/H+2BL2wdKvzZBThr7ft6xQ6saORFZ0sU0Hsr1TfroriplH7adgKFlxXNx18eM4nW4n/supU134O4p/V5zKucfwi7jEW61x6LJ/Y32Uu9ZxdK8QY2P2EsNGPbZVrGmSwjg3zcosLotfT4cUrmvKQlRwRBQvYbUP4sSOr9I0Ta8Kce88NG9LcQitOoAEilOdL64hhOkEeS6rhy1X/0h+9Tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by CH3PR11MB8313.namprd11.prod.outlook.com (2603:10b6:610:17c::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Wed, 16 Dec
 2026 20:09:35 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:09:35 +0000
Message-ID: <c8b35d87-a8cf-4734-9faf-81fcdefc71d0@intel.com>
Date: Wed, 16 Dec 2026 12:09:33 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/i915/gsc: zero MTL HECI header before emitting command
To: Ward Vandewege <ward@jhvc.com>
CC: <intel-gfx@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <suraj.kandpal@intel.com>, <alan.previn.teres.alexis@intel.com>,
 <rodrigo.vivi@intel.com>, <joonas.lahtinen@linux.intel.com>,
 <tursulin@ursulin.net>, <uma.shankar@intel.com>
References: <20261213234142.9060-1-ward@jhvc.com>
 <d29c1bae-3d33-47c3-90f4-304b2c54e79d@intel.com>
 <ayIJSn9m6P_bVHr2@countzero.vandewege.net>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <ayIJSn9m6P_bVHr2@countzero.vandewege.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0198.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::23) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|CH3PR11MB8313:EE_
X-MS-Office365-Filtering-Correlation-Id: da224c7d-90ba-4539-0063-08df5bb08181
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261021123027099003|10067099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: +aU7+VtYbJamQl65bc+R0sya/K+DtI6VpSazQ5R/r0JSefYjG9NrzlD8q2ZjXmm0raOEm7vGZdMpXX9btm21Z61w4HP+0nP4GHxRhQ1a2uOxlS74ep3OFJ8/Tvr7O4ihrAiFb5OLiheFiSN6pr82slUglP8xYTDufDnEfqxutY8s0PeJDZaeUmzqGsy+Ly3Vv9c0nhSnIBJzNaIKEb7JeoHmHWAEJwhn37UWKGcw476Ix4kTm48aezoMik38JQ5JI06bqZJ/h6PdasTcfzHmvMmBRLrlOxs4VP5gS3FvdbYebyKO1ApXJvnq2hgE7WfjVg2O7ErQMB3df1W8ySzXNLAsDjT82sqMEZRJYkSbSgmDnu7LXhR/fUmVtGiml/B5jgetLd9tyW+GiBp1Jh7iOPz1ZEmR8GUW7GMxQtqpCP7tTVl260O3ozXocQ206GxzfwDwR39CpIMPu9v7ivpQhUopJVfD6SagLBoFbx+sVWiCdmONumGbBtChn9Y5PiG8d//jMRiVeSs2kJnr/OECyrrTfabpV9dvF+2mT2RYmKm7ev9zBpwcSn8kNbLFRdn+/ABsiGYJqjIuoJPKwZvaduCijrrG8UoEqD9zlXcBf30lJwGlfenL+5UFTuGMHc7cDJWGmRgqXHQe3Bwn6rrf5hHjlXF2j3cRZlKeufxVWW0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261021123027099003)(10067099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NWJ1bC90a09OdUgwK3kvSGg1RHdEZkkzUFpuNXFJOStrRUpZSS9yL0krbllM?=
 =?utf-8?B?QTNNMFBPSUhvTW9VRktYd28wVzZlOEVYR3ZGSHhwVWlaLzRzazI5SEVYQ01w?=
 =?utf-8?B?VWZxb0h3ekdxTkRaQittaEZUOGtvdm5KalBnUGdla2kvVkhxV0haT2hDb29O?=
 =?utf-8?B?bXpOamR0R1lzTnp3L1R4a3E5Y2pjYVFZaWhtWGpBYlBYNHdDb09NemhRK25Y?=
 =?utf-8?B?VGVXcWxRWVdTNnVDS1RUSkVvZ09aMnc0TUg1QUVBa1E2TjBMWlkzbkMzTTRQ?=
 =?utf-8?B?QTc0WUZ6WlpHSUI5cFZIUGpxTEs1QVlMT0Z3cktQeWdNelRvN3FiY0hRTjVH?=
 =?utf-8?B?NExGcGw1K3VBaDJIMWJ5SnJFWVRqLzJjRUFpcjhMcnhFY3dHZnd4QmVEZkxh?=
 =?utf-8?B?Slo4NG80S1JRdjEyNzE2VmdRSlRyWUUwcjZ5S1J1RW90RkhnNWwzNmtKSkhk?=
 =?utf-8?B?TWdSSXZKaFRTV3o4S0M3WkFUVE9RR0NBNkp1Z2FsS2ppdjAxanVZcG56NWRt?=
 =?utf-8?B?MUdITDJkc3lhWjVlbWNreGJuRE5KeTd3SG9XK29JeWFIcDZqNG80MldkNDR4?=
 =?utf-8?B?bzM2VTgrVnVNUUhrQlQrdTdRTzlVeGJDamVQT1prMlNnTWkyTzlPVXN1c0JI?=
 =?utf-8?B?TlErK2ZoL0IyQ1ZMT0hpNmdKcU8zbnFRT2dQYWVBb25ScWFzSnJ6Y3kyRXp6?=
 =?utf-8?B?K2kyVkJFKzBEdVpMOXVONTdPRUR5Wk1Xc0IwR3ZZSkRJK0JRS2dPREVPajM0?=
 =?utf-8?B?LzNzTWIxWUlxR3dBUGY0TTVjekF5NHlsbk1mUHVveTJ2YTVTTkJ6R01vazhG?=
 =?utf-8?B?V1pGdFc1L1NUWGRGaVdoTWtVREwrREpua2t1SHlWSDkrRElmSEl5N0hHeFdh?=
 =?utf-8?B?dGhybmJmTlREREpzVVAvUHdXNktZaDFYVi8xU1VmVHIxaU52Y3FVUUhnZEZk?=
 =?utf-8?B?RStaRzFHdncxOHFaR1duTUxqT2JFZmYvQnRtSmNOS2RlZStpMkNEekU2Y3lP?=
 =?utf-8?B?V0M3N29OdXVJd1pQblN4bldyQVFTSkNjTUhyRUJtK2dwMkpjaE9TRUV1dFl1?=
 =?utf-8?B?b25NNnV3Q1VlaDBmWUYwSU1BMm55K28vcHFFNklXcmpINVRIM3VGaFZTM1NV?=
 =?utf-8?B?bzFodTk0L0ZZOGd3N295aitLMW5vNmVzcXdpU3hJRGxMVmMwS3h6NFcvWWR0?=
 =?utf-8?B?NTZvQUYwaXM1VFdJNGs3ZHhWNTZrTVpRUEJNUk9kenVESDNvMUZ2akx6ZjBS?=
 =?utf-8?B?VVVobjBPNVhKT3d6WjU1OE9xbzZRdTJmTXB2ZlpwbFhYN0xhcEp6S05FSmR1?=
 =?utf-8?B?RmxBY1BtYmorM24rV25RM2V2M0xPcHhEd0h3RDVyalViZWd4QzdNNFJxRVBZ?=
 =?utf-8?B?UVZPd2YwRmQ0eXhPc3pmNnEzTzZEQURSOUp0elliOEc1RS9Ic2Fid2hTcU1j?=
 =?utf-8?B?STBaSWxwMWxwNXZIMC84bjFqQWhvMGRISExkT1dVZ2NSamE2Sk1BMDlhTlpD?=
 =?utf-8?B?VUVNSmFEU1ZvWjlJeFBwZU9SdGhHNkROeG1JZDFiV1ViaG5EM05leDYzb2lO?=
 =?utf-8?B?SEZob1VDdk12c2xPazBFVUoxamgxdzBIMzVOWFZWaXcyNFlINi9GRzNQdFFz?=
 =?utf-8?B?M1JBa25LRCs1VHc2MFlvbUpnZnhZYmdSbnZiUVpTZVJKODVxKy92Tit5Q0Vh?=
 =?utf-8?B?emRDcTNWcTczU1hhcEluWkJHZWJzM1VPSkMwUXBEVDFwY0J0TW1SeGp3cnNO?=
 =?utf-8?B?VjNzeDd1Y29uZlhkVjh6QVFMeEZYcXE2dmZvT1MwMEVZWkhmM2RBcnRlUWlR?=
 =?utf-8?B?dzhjTjlnWmxVampuaFBEeHJQWHFWVkl6aEFwQnNUTld1TTRvTXpaWkxhR3g1?=
 =?utf-8?B?akdteWgxQUQ1anNTVm5NaXk0aDg2N0FEREpHelNUdmVEUlIxRDVYN1hja3pV?=
 =?utf-8?B?dTF1Q2M2NkxMeG1TTm5RcHJqUVB2Z0d1bjlmZHNsZHArTTh3OXc5ejFwTFgz?=
 =?utf-8?B?OFVsOTE2ckJIYkQ4b05SRzJRUFVrNGlNRjI3eHl6a2ZCbkxyaXFlUUFobE1x?=
 =?utf-8?B?NEp3VE1zV0xhMGluNUhOUXk5RktXMENMYVhzYXQrcmsrNVAxVS9kRmg0V3Ar?=
 =?utf-8?B?Z0haelU3bXJSU3VldzFoUlUySE41WHlwd0JIU2NIOUdtQVFyTzM5V3Zua1VG?=
 =?utf-8?B?em9PbERxd2wvdVhiWDMvUy9sd1V3VHd0c01BQXUvbENQNWRhSVJHYWRKWC9G?=
 =?utf-8?B?REZtM3RzWnVWWlhXMHNaT3F5d3Y5SXRPWGl4R0ZHdlp6SXpObHRGUS93RFMr?=
 =?utf-8?B?VHNURWZJVDY0TE5Nby9mbHVuNElvRTlKSU8zUVc0dkprMFpKdzFMVXZGeWVT?=
 =?utf-8?Q?+I0BcoSPWVGsX7JM=3D?=
X-Exchange-RoutingPolicyChecked: JQPfYSPkAjxfqJRR2Z3+NPMjzQOz3NGqr1UNsTJkqVNYd2nFpiJljQzX3NY8X7zYLtMFfu0jCL/BphMtKI1VUSaArlmjSy+2kp8BV27mt8ysPO5ns630X8DiuWT5fLquL0FnXBAJE3VDqR4sD9xt9IVXQFQisnasA+03aD+5qkcyb/ahnwEMKEu7+ZM4IL132eFT6Sfb5dJtG0fhrg8E0DYhDf78ripUO26ojeMnVhK3F1SqkPNhgniNqrsOKgfrM/PwEeYXKzjZf8/39nZyLZcp2i8/yvmfgEQqVq469Hk80IP8f6r/srCMhzbab3lBq1NRSXhFoRf5c7ccsIoHDw==
X-MS-Exchange-CrossTenant-Network-Message-Id: da224c7d-90ba-4539-0063-08df5bb08181
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:09:35.6531 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2HYbfrx9I2dzbay93cgrmsmNcGFuI9vtir/OypMGaPL7FPdrelLhS8OjOuwlUCjHjNSKoESMM3FwI13g6zdHsXXqDYfoY5mzHPtguJCCLeA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8313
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/2026 7:45 PM, Ward Vandewege wrote:
> On Tue, Dec 15, 2026 at 03:56:50PM -0800, Ceraolo Spurio, Daniele wrote:
>> On 12/13/2026 3:41 PM, Ward Vandewege wrote:
>>> Unlike xe_gsc_emit_header(), intel_gsc_uc_heci_cmd_emit_mtl_header()
>>> does not zero struct intel_gsc_mtl_header before populating fields,
>>> leaving gsc_message_handle, flags, and status untouched.
>>>
>>> intel_huc_fw_auth_via_gsccs() reuses huc->heci_pkt without memsetting
>>> the header beforehand (since commit 08872cb13a71 ("drm/i915/mtl/huc:
>>> auth HuC via GSC")). When HuC auth receives GSC_OUTFLAG_MSG_PENDING on
>> Are you actually observing GSC_OUTFLAG_MSG_PENDING being returned by the GSC
>> for the HuC load? If so, is it happening every time or only sometimes? I
>> coded the handling of that to be future-proof, but that wasn't actually an
>> expected return for HuC auth on MTL.
>>
>> No problem with the code change itself, but I want to understand what's
>> happening to make sure we're not just hiding some other issue.
> Yes -- I instrumented intel_huc_fw_auth_via_gsccs() to confirm directly,
> and it happens every time (both cold boot and post-S3).
>
> For context, this is on MTL-P (8086:7d55) with Intel ME disabled in
> firmware (Dasharo coreboot), running mtl_gsc_1.bin r102.1.15.1926 and
> mtl_huc_gsc.bin 8.5.4. I haven't tested with ME enabled, so I don't know
> whether disabled ME plays a role or if it's normal for this GSC FW build.
>
> Trace from cold boot + one S3 cycle with this patch applied (logging
> msg_in->header before intel_gsc_uc_heci_cmd_emit_mtl_header(), and
> msg_out->header after each submit):
>
>    [    5.636161] i915 0000:00:02.0: [drm] GT1: Loaded GSC firmware i915/mtl_gsc_1.bin (cv1.0, r102.1.15.1926, svn 1)
>    [    5.636183] i915 0000:00:02.0: [drm] GT1: HuC: GSC auth pre-emit: in_handle=0x0 in_flags=0x0 in_status=0x0
>    [    5.656393] i915 0000:00:02.0: [drm] GT1: HuC: GSC auth attempt 0: in_handle=0x0 out_flags=0x1 out_handle=0x8215ef2248f7d94a out_status=0x0 out_size=36
>    [    5.720947] i915 0000:00:02.0: [drm] GT1: HuC: GSC auth attempt 1: in_handle=0x8215ef2248f7d94a out_flags=0x0 out_handle=0x0 out_status=0x0 out_size=52
>    [    5.720959] i915 0000:00:02.0: [drm] GT1: HuC: GSC auth reply: huc_out.status=0x0
>    [    5.721261] i915 0000:00:02.0: [drm] GT1: HuC: authenticated for all workloads
>
>    [  223.298768] i915 0000:00:02.0: [drm] GT1: Loaded GSC firmware i915/mtl_gsc_1.bin (cv1.0, r102.1.15.1926, svn 1)
>    [  223.298784] i915 0000:00:02.0: [drm] GT1: HuC: GSC auth pre-emit: in_handle=0x8215ef2248f7d94a in_flags=0x0 in_status=0x0
>    [  223.318549] i915 0000:00:02.0: [drm] GT1: HuC: GSC auth attempt 0: in_handle=0x0 out_flags=0x1 out_handle=0xdb40adabb9760bfb out_status=0x0 out_size=36
>    [  223.383286] i915 0000:00:02.0: [drm] GT1: HuC: GSC auth attempt 1: in_handle=0xdb40adabb9760bfb out_flags=0x0 out_handle=0x0 out_status=0x0 out_size=52
>    [  223.383293] i915 0000:00:02.0: [drm] GT1: HuC: GSC auth reply: huc_out.status=0x0
>    [  223.383510] i915 0000:00:02.0: [drm] GT1: HuC: authenticated for all workloads
>
> Attempt 0 consistently takes ~20 ms before returning out_flags=0x1
> (GSC_OUTFLAG_MSG_PENDING) with out_status=0x0 and a non-zero handle;
> attempt 1 (after msleep(50)) then completes cleanly with out_status=0x0
> and huc_out.status=0x0. The same ~85 ms GSC-load-to-HuC-auth delta shows
> up across all 15 earlier i915 runs (14 at 84.3-84.9 ms, 1 cold boot at
> 95.6 ms) and all 5 xe runs (84.3-85.3 ms) on this laptop.

Thanks for the detailed data.

Reviewed-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

>
> (Also, Patchwork noted my address isn't on the CI allowlist -- if this looks
> good to you, could you trigger a CI retest on Patchwork?)

I don't have re-trigger permissions myself, so I can't do it myself, but 
I asked one of the other devs with permissions to do it, so you should 
get results soon.

Daniele

>
> Thanks,
> Ward.

