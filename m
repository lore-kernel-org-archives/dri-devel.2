Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743E4606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GZ2UJ3/B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E13F910F0FF;
	Tue, 22 Dec 2026 23:33:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 869E710EABC;
 Tue, 22 Dec 2026 23:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797982410; x=1829518410;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=kxk+s9f6lQIxki4Hu9rGM3Kj8EU5bCqlw1ExZNtYiyU=;
 b=GZ2UJ3/Blfvn3itrDG5nGbLPDnxk7+CRUYjBbJWD712yfB6Ngq5MFs+v
 fvBE9f+J0/UktyQSSPlwp1WYhLdAwrsfP/FZ2bHs9LRxlJMkSkcxNYFpl
 AN4z6y1Zs20vP7CNCGSIh4RloJ8DSM6NYp3npSojBUhBOkvOyAugFc/Px
 MVmBXL1p1xolzxjYMv12RQRIkxYnmeWomxB52vBo0NrDUiCELZsrierl1
 zhpHobTVDAb76IxE6QOAxHAdzfSZJ7n3e4IAJBP+qlIPJRJlcI3Gegs13
 dClCCKaKUskrugAVi1Q092xXwKWjCOqIawfd5F/I8JGENytf0+Kp1ulUt A==;
X-CSE-ConnectionGUID: fMXrNIcDRMKFRAYopnXU2A==
X-CSE-MsgGUID: g3dM1sbaTg6IAD9GYLRs6g==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="1042584"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="1042584"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 15:33:30 -0800
X-CSE-ConnectionGUID: 4EwMnzAWT12DQjI6g/sbvw==
X-CSE-MsgGUID: ls+wBsP0Txu4KHoN3hdMUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="20812809"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 15:33:29 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 15:33:28 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 15:33:28 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.7) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 15:33:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hS60k1EKc6tEDIdCovo0ej8kWAQFfhub4rTlRLLAhGcD39CsJXl3TMFxQHLS6ak3nVPL0cpnjYz2yb2Y0XrvawYApSdlgBAYT5kOs6CcRRD7hbV1qVVNLXsF0Dtujs5qR8a9pQL7YDoKnUgazmA6iu/bsh8Oh3jvfj7x1Myeim4BzrK5ZkPvlHy4x4mg/S6/7wSh0g7ABJeTGOajRbiPiU+KrgUmZVw1VT+pH33F89JIZmeCeY8xz7vvrJiPwYcCioNGcfTiEfBHgMD0qEdCKjKmaWe+dF339kB2DCbiMr4V0piigi/dbtCZzbkUYGLVCCgo94W0GWtm2TzPS+7/lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nkHzTOfl+OBFhDXa8HNWrZ/XjhE9TgWG4hY93obWu2A=;
 b=K/EbhndDhfwI8Jw519bqGfZpqO0VD0LlcLGac+TCE9R4K+LnX3COdYZvoiMD6q+6X/7I6Fizm+vTrpq/8hSwh2H+2z5TG7dyFS2szHRRHzKxtEAYb4eyjAobrYkQxkf8tzjYz/YioPilASUaosiW2QgN3sPsX1mXWeKshVcO8RxEQHBCm0OUQ9hEB2i+AGErNFEhkaouYDoqpOKm9MpMgbX7RnTYzxa4Fq5139UFEG7ThGp3HXpxuvJdCQY86y+GR9KI4ZGMwnNbgoV8UGuPxw8LcNkPEOLl7a5Xe4sx+COs0j064doSdDhZqab4PENZ/OIx0aU+Y4bch5JK/exJ7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by MW3PR11MB4651.namprd11.prod.outlook.com (2603:10b6:303:2c::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 23:33:21 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 23:33:21 +0000
Date: Tue, 22 Dec 2026 15:33:18 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <tapani.palli@intel.com>, <lionel.g.landwerlin@intel.com>,
 <jose.souza@intel.com>
Subject: Re: [PATCH 1/3] drm/xe: Track active whitelist entries
Message-ID: <aysIvjICRCuGe4Cz@soc-5CG1426VCC.clients.intel.com>
References: <cover.1796855765.git.rodrigo.vivi@intel.com>
 <b699d54e8eca6b448bb8494fab8bdf3e011cfde2.1796855765.git.rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <b699d54e8eca6b448bb8494fab8bdf3e011cfde2.1796855765.git.rodrigo.vivi@intel.com>
X-ClientProxiedBy: MW4PR04CA0124.namprd04.prod.outlook.com
 (2603:10b6:303:84::9) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|MW3PR11MB4651:EE_
X-MS-Office365-Filtering-Correlation-Id: 126baab7-1323-493e-c8bf-08df6083f6d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|261021123027099003|261009223027099003|10067099003|261021121427099003|5023799004|11063799006|260925021311599003|4143699003|260925021911599003|260925022911599003|56012099006|261022075727099003|261102123227099003|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: FXzzOaeRZ/4AEdB/OTyW6izWJD6Y8inwABSElonJCywK6ET2Xom8Q5Hpqx8i6QUH/oa4jZ99Xc6XRTO7b0JYgovXSIa7zRPOQjERSwy/mhlXvCIvblv5JOUjKS/4pzgAOxt8HcTX99Md+1NjiND0VACfQoxVxEAKsUv/DUSu2G9SZI1GW20kd9lJ/IGvRYZJcHzxV4WuNMCcnaZ6BN4+tDFaBTJaI52ehwtBdeYZcnhV6SSzR/VORkPxATjoR35Od2bcThoeF5U/EFdqRZUGZpq58Fb9xwaebc3n6suuYS37TNlMCM3aESFjTfEgS77W+7wq0VXLh8iAr0OEfAQQSSUwf0zI+tJ0y2ORuAwk3WP4o+3+DFg/PB87N0q7yzMG46rQQoO7oSOcAi+kjmFWYrD9XIc6hvtdbq09NZhNU6yTkgP39sJcmUCZzJGVJmkfTfv4zT3YrBmKM9RJpLce+v53ysUOf9XJEqbtFV6pAhgIcTxYxeOw88N0uzfteEV0kDLTU5z5q8k2pptwRUWzrOoXK1PrOX6xil8TDMokw+pfoK0Uw3/B8+nImwmnPC8i6uXHwmkYRxvQHELd3Ssc/Ouj6+gg6irk8u7jdypvYmxbq8Vyjji4ERpP0zoH1Bf9KEu0BzdD2JdgNw2T5sPE2USysaGwsgH0ud0YjaKpq2s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(261021123027099003)(261009223027099003)(10067099003)(261021121427099003)(5023799004)(11063799006)(260925021311599003)(4143699003)(260925021911599003)(260925022911599003)(56012099006)(261022075727099003)(261102123227099003)(6133799003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UTVUVE5tZVlGaVRsWjlNVWNTMHlZUW4yZFMwNFJoRTh4WURxbUpiUTRiOU9h?=
 =?utf-8?B?YmJOS3lVOHl0NDNNM1hlcDMvWGQ2SUNvb1dDUDhQQmxDTFVPZ2tUbUp6KzEy?=
 =?utf-8?B?bDB0dnFicTdBemh2TlpXTmsvUERJcDlmRVh1a2VsSFN2dCtNdFhMeTVDa3ZB?=
 =?utf-8?B?YmJKM0tlWEtpVFFKa1Y4TWN0TjlvT3dWNHdNQUtBSE93eUpmRFBMR2RtSXI5?=
 =?utf-8?B?ZFM1cy81cUdFbm0rZDRseEVFVFBYSVZyek5WNENIS0V3OFBWajNjeXN2ZzZX?=
 =?utf-8?B?TnpBVjRIdzRqd28yZzZSa09BYlhlOGpVQVZSd25lUVFnQmZBK0NFNnpuVWdp?=
 =?utf-8?B?bEZuRUwwVGk4dGcyQ1hxUy96NDc1b2h3a281Nm9LNU9ZeVFBemtPNXNNWFNa?=
 =?utf-8?B?ZS91dVh2QkZrMmNnTlBJRG9OVzI0TC9PZHhSMlZaOEZFSWlvWEtieXJEdlhN?=
 =?utf-8?B?clFwSVdwUjFFWG01M21xTktkczdsdDdQeUN6ZjNpSzdFMGlRblZXYkczQ0Zi?=
 =?utf-8?B?YVdBSU83cWhYcTgzTXpqSCtjVDNHYUlZK1JwV1JRMEFvemhpUUxwWlBzdUp3?=
 =?utf-8?B?eHU1T201ZEFhT0l3cjU0NHlFcTJjODNvY3h5YURBMERZTDA0NmFIc0dDVDFh?=
 =?utf-8?B?RzFjWW53K3dERS9tUk9Ed1p4aHZYR2l4U1IxdWhVaTZHQzFTNnF3djRMVW00?=
 =?utf-8?B?OU5hbjhqcy9nNTVic09Hb09vSndFL292M2NZQUlmOTA0azhWak14ekJMRmds?=
 =?utf-8?B?TDNQNFphOXJtUzBVblVNYU1WeFFyM3h5MjZkT1NOQ0R6cnNBZEJucXZFMjFq?=
 =?utf-8?B?ZGhGeVlrTVZxdXZiYkRhRkVwZzlWb0RsaVIvQ2hKaC90TU1PTlRZVkpnelYv?=
 =?utf-8?B?YWZOYzNFUHJTb08vSE5WSVd5SGluamZnNnoxWkVuOWhIUTJUT3FNUjdLQWxN?=
 =?utf-8?B?dDV3Z0V4RkxhMlFwcVpUVW0zNWRDRjdwa0MwaVBTRGIxZitncVd4Q0trdVZk?=
 =?utf-8?B?V2hxTU42U0FvUVR1b2JLS3lRN0xYNHZSRGtRYVpNaFA3aEJneHRnLzRWODNV?=
 =?utf-8?B?b1FDbnZyU0x4VEpuSDd3VVowd2RVSkhtNjFJOEdVSTFkK1BEU2tQdm1xYWg0?=
 =?utf-8?B?akM4elJtODdRTWVZZnJvR2RjWGVpUTVaakdOKzhCekZ3dXlNc3F6S2NJa3Q3?=
 =?utf-8?B?YTB1QnN1K3JJM1ZMOC9BUHczRGMxTG54UXlEeERuWkUrb0dsMGhOL3F1Yndt?=
 =?utf-8?B?ZkxibFlzVVlVRzg5SzVYQk16RGdkMitJSnhqQU1QYjhCVHhpK2czd1E0ekJC?=
 =?utf-8?B?RXhNNWhmNTRtU2t4L1dMZEdiQ0Vnckc1SWVJeFovVmhKY29rQjBjaWhwR29a?=
 =?utf-8?B?K0VFMFZGLzhCSmJqR1hDb1UzVUVHUWpQQ3Y2emtkcTc2RFJ4c1Jzdlkxc1U0?=
 =?utf-8?B?VDcyenJkMVFwN2x6SlovVmZrWElVOHpKTDdMNHJrTFNpVFBvWkd2UUxCamJy?=
 =?utf-8?B?UUJkc0M4TzdtSExpVnpzcWlrRmdJbmllS0pIV0tOWm9QS1lQMWxYb09rTUJa?=
 =?utf-8?B?SWtSeVBaTm9XTW9ObzN4cW9KNW5DRmlsWFE2SWJxSVZsa0hYVjgzdVc2SVZ6?=
 =?utf-8?B?VTE5WUpZczN4ODZ3OHlENVBqL1o5VnNENG9TZzc4YlFGUEpxVnowek9BZ2Mv?=
 =?utf-8?B?MmRUOXRCR0JHU0l5c2EzNnRhYXlWZUdMdkdnWkpZU3dqckt6TzZ1UytXTUhF?=
 =?utf-8?B?YzVacDdHOVJ5UWpQbERnankxcjNKbXZvOTVWTTZheTh1RFpZdExHTGtzL2dq?=
 =?utf-8?B?STN0WGNaUUhHTG56RUVKZzJsSlpCVE5WYjdubElnbmZ6dGZQY2lxNWd6RzND?=
 =?utf-8?B?bHR6aHljd1g5VnZLdzZiSEpSVGFQVnFkM1RRUXZPZ1Q1dkswUGttNGI3ZUFv?=
 =?utf-8?B?cTJuSUh6aStCK3lxb3lBMlE5LzQ0TVZWcUNnL0h2WENxVitsSnlqc1VxMTk0?=
 =?utf-8?B?V3BLT3NDY0RST0xXQ1k5dWZSOE5rMkh6RFhjRzdwblppSmhSQmpOTisvZU1y?=
 =?utf-8?B?bEtxUytOMzJ6ckVyeUN1WWxiR05mM3V6VE0zL2pCdTRwc3lZeEh0WTM5eWc2?=
 =?utf-8?B?c1pwOVAvblYwRUFYTlRReW1RdW9meU41TGtZbnROTEtHZXI3RXlaS2x3ZUcy?=
 =?utf-8?B?T0hPVHZMWktCWk9FYklRdWJHM0pmN2RVRVVMYnNuUXNDdjhTb08yaENMV2Ft?=
 =?utf-8?B?eU5NYzBHTGdEejE4OFE5cjhBYk1qS3R2VXlvMFQxRTdxNXFpc0IxV3NWTHJx?=
 =?utf-8?B?Y2xIanR1aGJOdGdzVUJIOVBKQVlVUEFOb2JKSU9TUWpSYVkyODJYeUxHVjdV?=
 =?utf-8?Q?RHffQuEWYYCI63mYsYNQOriQkfLKw4sIJrXvf?=
X-Exchange-RoutingPolicyChecked: JrQyk8m8nFOrJyXVC32Lna0y5l9cSqrTpI7Ry6OysCG+SfTPXXuIb2PEqSYiZiN6zalmHNZYw3KVAEmq1e+dXOftObUml+zJdErbPNWik/XNm0JmEQk838OuosWLvvuLhfs2oNpzi4auDKkXIO5TnDUcvRnLjIvFTp9nLEQ9EC8SUjGAyurG2T4xlmGaT0IhUjL/vcNYlMfAxcRa3RqDHebcD1/W+ku3GshRGZlqzRZOYynVNqpoOZDvYoyDMyoYkLS1F84lsU+oVwy5D601R4jvo/ORoNHpCJbP5ugHzwEUEdBNAKKgfcAtqd7eWDrA7XDjRhP1BwYVSYTntZACIQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 126baab7-1323-493e-c8bf-08df6083f6d6
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 23:33:20.9839 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QMdNgfenanETHYAlCSbTFhNom5S1ocnjAFZaRbkeEy67+3iUUwYJ8EJbaabhvqYzSL5OBjyy0/YiQ+f1TMGlBzbCUqDZJr5RDRGFxN2oFcc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4651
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 05:40:06PM -0500, Rodrigo Vivi wrote:
>Some whitelist entries are workarounds, like Wa_14024997852, but unlike
>the other tables nothing tracks which ones are active. Track them and
>show them in the workarounds debugfs.
>
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

LGTM,

Reviewed-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

Thanks,
Umesh
>---
> drivers/gpu/drm/xe/xe_gt_types.h      |  2 ++
> drivers/gpu/drm/xe/xe_reg_whitelist.c |  7 +++++--
> drivers/gpu/drm/xe/xe_reg_whitelist.h |  2 --
> drivers/gpu/drm/xe/xe_wa.c            | 13 +++++++++++--
> 4 files changed, 18 insertions(+), 6 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_gt_types.h b/drivers/gpu/drm/xe/xe_gt_types.h
>index cc7d6adb6aec..4b566d25eaec 100644
>--- a/drivers/gpu/drm/xe/xe_gt_types.h
>+++ b/drivers/gpu/drm/xe/xe_gt_types.h
>@@ -389,6 +389,8 @@ struct xe_gt {
> 		unsigned long *lrc;
> 		/** @wa_active.oob: bitmap with active OOB workarounds */
> 		unsigned long *oob;
>+		/** @wa_active.whitelist: bitmap with active whitelist entries */
>+		unsigned long *whitelist;
> 		/**
> 		 * @wa_active.oob_initialized: mark oob as initialized to help
> 		 * detecting misuse of XE_GT_WA() - it can only be called on
>diff --git a/drivers/gpu/drm/xe/xe_reg_whitelist.c b/drivers/gpu/drm/xe/xe_reg_whitelist.c
>index cab1b578ca0e..f0de1ffb3e59 100644
>--- a/drivers/gpu/drm/xe/xe_reg_whitelist.c
>+++ b/drivers/gpu/drm/xe/xe_reg_whitelist.c
>@@ -43,7 +43,7 @@ static bool match_multi_queue_class(const struct xe_device *xe,
> 	return xe_gt_supports_multi_queue(gt, hwe->class);
> }
>
>-VISIBLE_IF_KUNIT const struct xe_rtp_table_sr register_whitelist = XE_RTP_TABLE_SR(
>+const struct xe_rtp_table_sr register_whitelist = XE_RTP_TABLE_SR(
> 	{ XE_RTP_NAME("WaAllowPMDepthAndInvocationCountAccessFromUMD, 1408556865"),
> 	  XE_RTP_RULES(GRAPHICS_VERSION_RANGE(1200, 1210), ENGINE_CLASS(RENDER)),
> 	  XE_RTP_ACTIONS(WHITELIST(PS_INVOCATION_COUNT,
>@@ -212,12 +212,15 @@ static int whitelist_apply_to_hwe(struct xe_hw_engine *hwe, struct xe_reg_sr *in
> void xe_reg_whitelist_process_engine(struct xe_hw_engine *hwe)
> {
> 	struct xe_rtp_process_ctx ctx = XE_RTP_PROCESS_CTX_INITIALIZER(hwe);
>+	struct xe_rtp_process_ctx oa_ctx = XE_RTP_PROCESS_CTX_INITIALIZER(hwe);
> 	int first_oa_slot;
>
>+	xe_rtp_process_ctx_enable_active_tracking(&ctx, hwe->gt->wa_active.whitelist,
>+						  register_whitelist.n_entries);
> 	xe_rtp_process_to_sr(&ctx, &register_whitelist, &hwe->reg_whitelist, false);
> 	first_oa_slot = whitelist_apply_to_hwe(hwe, &hwe->reg_whitelist, &hwe->reg_sr, 0);
>
>-	xe_rtp_process_to_sr(&ctx, &oa_whitelist, &hwe->oa_whitelist, false);
>+	xe_rtp_process_to_sr(&oa_ctx, &oa_whitelist, &hwe->oa_whitelist, false);
>
> 	/*
> 	 * Save oa nonpriv registers to hwe->oa_sr, from which oa registers are whitelisted
>diff --git a/drivers/gpu/drm/xe/xe_reg_whitelist.h b/drivers/gpu/drm/xe/xe_reg_whitelist.h
>index c0248063d515..0110d499b9c5 100644
>--- a/drivers/gpu/drm/xe/xe_reg_whitelist.h
>+++ b/drivers/gpu/drm/xe/xe_reg_whitelist.h
>@@ -14,9 +14,7 @@ struct xe_hw_engine;
> struct xe_reg_sr;
> struct xe_reg_sr_entry;
>
>-#if IS_ENABLED(CONFIG_DRM_XE_KUNIT_TEST)
> extern const struct xe_rtp_table_sr register_whitelist;
>-#endif
>
> void xe_reg_whitelist_process_engine(struct xe_hw_engine *hwe);
>
>diff --git a/drivers/gpu/drm/xe/xe_wa.c b/drivers/gpu/drm/xe/xe_wa.c
>index 32e7e2ba5a64..ff0d976afcb8 100644
>--- a/drivers/gpu/drm/xe/xe_wa.c
>+++ b/drivers/gpu/drm/xe/xe_wa.c
>@@ -24,6 +24,7 @@
> #include "xe_hw_engine_types.h"
> #include "xe_mmio.h"
> #include "xe_platform_types.h"
>+#include "xe_reg_whitelist.h"
> #include "xe_rtp.h"
> #include "xe_sriov.h"
> #include "xe_step.h"
>@@ -944,14 +945,15 @@ int xe_wa_device_init(struct xe_device *xe)
> int xe_wa_gt_init(struct xe_gt *gt)
> {
> 	struct xe_device *xe = gt_to_xe(gt);
>-	size_t n_oob, n_lrc, n_engine, n_gt, total;
>+	size_t n_oob, n_lrc, n_engine, n_gt, n_whitelist, total;
> 	unsigned long *p;
>
> 	n_gt = BITS_TO_LONGS(gt_was.n_entries);
> 	n_engine = BITS_TO_LONGS(engine_was.n_entries);
> 	n_lrc = BITS_TO_LONGS(lrc_was.n_entries);
> 	n_oob = BITS_TO_LONGS(oob_was.n_entries);
>-	total = n_gt + n_engine + n_lrc + n_oob;
>+	n_whitelist = BITS_TO_LONGS(register_whitelist.n_entries);
>+	total = n_gt + n_engine + n_lrc + n_oob + n_whitelist;
>
> 	p = drmm_kzalloc(&xe->drm, sizeof(*p) * total, GFP_KERNEL);
> 	if (!p)
>@@ -964,6 +966,8 @@ int xe_wa_gt_init(struct xe_gt *gt)
> 	gt->wa_active.lrc = p;
> 	p += n_lrc;
> 	gt->wa_active.oob = p;
>+	p += n_oob;
>+	gt->wa_active.whitelist = p;
>
> 	return 0;
> }
>@@ -1009,6 +1013,11 @@ int xe_wa_gt_dump(struct xe_gt *gt, struct drm_printer *p)
> 	for_each_set_bit(idx, gt->wa_active.oob, oob_was.n_entries)
> 		if (oob_was.entries[idx].name)
> 			drm_printf_indent(p, 1, "%s\n", oob_was.entries[idx].name);
>+
>+	drm_puts(p, "\n");
>+	drm_printf(p, "Whitelist Workarounds\n");
>+	for_each_set_bit(idx, gt->wa_active.whitelist, register_whitelist.n_entries)
>+		drm_printf_indent(p, 1, "%s\n", register_whitelist.entries[idx].name);
> 	return 0;
> }
>
>-- 
>2.56.0
>
