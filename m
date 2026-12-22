Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED5C606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wf5VEWus
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E48010F0FC;
	Tue, 22 Dec 2026 23:29:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6E7310F0FC;
 Tue, 22 Dec 2026 23:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797982177; x=1829518177;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=eufCMMbS25/lqbN1uS/tC6gHWT/7vUG06y5WGV5Q7Lo=;
 b=Wf5VEWus6o0zG+KZ+fF/YJ3NjU/MMzPZJH+jA35ckrXiGfVtplKL4djZ
 c5wCw2XvLe9rpM+S2Qx0iDsldruT3I6XJ8B5keF+p262lIUx3pbiUIXHz
 b9MwhzdNLl19czHhTKOYXQ4XCD9qL1N+84LzC0Gg5bxR47OYp73Zs+gHg
 1ihkUBykCMJiBZHD+te2dLoNc5KagRkjVIAsyKIVhR7Y+8w9pYtcSOoKD
 OELWTbwYwSU3nSy36cJJAXVmaUp9qfwAu/ioz5cKZ+P9UBmm/QhMcDEob
 8RubsJS4t6AyTvHk2aIxyEVm32w/Oaxe/s8hb2jnqB8Qdi0qnMa132YxZ g==;
X-CSE-ConnectionGUID: TxYhIfCCSQuECxZ7QDS8ow==
X-CSE-MsgGUID: WfU1z8afTJ66CON6WGixsw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7121718"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7121718"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 15:29:37 -0800
X-CSE-ConnectionGUID: P/OOf7gXQC+FD44xEwtsNw==
X-CSE-MsgGUID: m6MmV7c/RaG81Bnb/UBzFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19175522"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 15:29:36 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 15:29:35 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 15:29:35 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.6) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 15:29:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iG28BNNFxAPow7drPxELwV7ugE+2Ch9BtjbExHDnEEzzCgVuecujyoQLzNLPdW1wgqXUHDfkaBiS4jqoh+d8CR/sojCyELuH4Qisvkj2XWx7cuemeqS8DTm2SIZOdVRTxcPG7a5y5ve9H7gMXf5l3AgY3+ZSJ2fXCyBgatgoLp4+SBhLd86vju96FZqs4XOAK2fEbZfLdtL2Gx6+Xa0ofNOoigSOqhzuQitgPb+8J2Ebwvjwl537VPrTWpB0r3/J6rU6HPqNadkN49w/pdpxGvHGNgTjQmm09T4ldg+OnvALKfZCQ1IYQSeC52Uj1mat0FPHka/XdLOiYk5NGEigkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eufCMMbS25/lqbN1uS/tC6gHWT/7vUG06y5WGV5Q7Lo=;
 b=X49yBu4H1dY4rgTsTCkYw56/gTWZaQUsdY8JCkQtUQJyApgzX7jbC9E5rR38pecxL8D6Z3R6pcUOgb6iknDa+h1H2NAyowgrxdaJb/53chOETzLeSYRmq2NMXojZD+DsV7bCELfy8vHul0fvf49PTDB5KOOULr359LME4PLPqM+NI85iLQK8IouqfGORoJl50TnoGCWYzKhDyihU+H8Q+2BmdbAzPFLHouIzVpDNx8TaTEaSuK2CaWpNEW9PBdrD5qBYjkSoY91JRZn/NmsV5H9TnyAt5b9fDi98+iL30xCo+hmi3aII2xkQy0vl00SIg2Gog/rvdFr7E0haTs46XQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by MW3PR11MB4651.namprd11.prod.outlook.com (2603:10b6:303:2c::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 23:29:34 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 23:29:33 +0000
Date: Tue, 22 Dec 2026 15:29:27 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <tapani.palli@intel.com>, <lionel.g.landwerlin@intel.com>,
 <jose.souza@intel.com>
Subject: Re: [PATCH 2/3] drm/xe: Add query for the applied workarounds
Message-ID: <aysH1+BVDqLYbioi@soc-5CG1426VCC.clients.intel.com>
References: <cover.1796855765.git.rodrigo.vivi@intel.com>
 <b6933d465869f7d6b6d989dd801eaad7492a7ecb.1796855765.git.rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <b6933d465869f7d6b6d989dd801eaad7492a7ecb.1796855765.git.rodrigo.vivi@intel.com>
X-ClientProxiedBy: MW4P222CA0029.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:303:114::34) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|MW3PR11MB4651:EE_
X-MS-Office365-Filtering-Correlation-Id: 07784f13-a78c-49d1-2c83-08df60836f2c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|261009223027099003|10067099003|261021121427099003|3023799007|11063799006|260925021311599003|4143699003|260925021911599003|260925022911599003|56012099006|261102130727099003|261022105027099003|261028144727099003|261022075727099003|261102123227099003|261026140227099003|261026121527099003|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: xT8Pgxqzfr7mofUsnIB7y96X2jA8BDS4bZwnP9XbScKVFSuplv0gJDKC2ht2/cFIW/M9c5PYGVzWTbg5GrpJvjCExOIVg7KIq3QCo/vkmOGnB96no3sf67Ow/vYTQ3czgfVWHQ7ceqbuviB+1H+esm74xGKEOPqNBCGZsoygp2z4fyIoARUwT00XUhphkvVWZE/TodzVHgHTPFyyEgMQmtYdV2OouFoMh9kza9kcPIM5IKh0KpAkQXeMgBbRXACWz19hGnqIY1GcSUZmdYCWOIP4pgD4RYipwKEv8ZnlEb5oMGQAcX9MMQwXl9GHRY3u4OsrgB3zaXGaL1i1WPbM6zXpL5io5muoOFUuRcsvkMfcMTpxa/JLiN1HPdkX+xNir/DAoHJ/rgbDpRI1MLZzsxalJzR6V2JVi0AJSrxg+pEIw1VSH4NQwMdVe5PCrY3QhXoHs3sXcX+gbo0GfmXuA/AP5Z94agmJ7LtmIKDQnW5qVxPTEXDHCo2M4X++G6ET2xraaLvD2YKretwmPaIdbGVLlJAYriSxjnFcbmtgy38jfRGeDNxsIgz15ynyu4I+UKRV1pmlhEPiDzM1lLBBC7s3I6B1xrOj2Zlad41bKmFw7jGgIhh2/rve2VOx62P5
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(261009223027099003)(10067099003)(261021121427099003)(3023799007)(11063799006)(260925021311599003)(4143699003)(260925021911599003)(260925022911599003)(56012099006)(261102130727099003)(261022105027099003)(261028144727099003)(261022075727099003)(261102123227099003)(261026140227099003)(261026121527099003)(6133799003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WUFjSGhBN0VqcDRLUC9RdjNNVmN3MHNDWFE5TEphZnFqSkcwa0hadjUrZXN5?=
 =?utf-8?B?QytCclhDSjdXbE1WOGNnV1lDU3hCZDdVSlgxb1NqSXg3MDVNYzNwY2JYWmwv?=
 =?utf-8?B?cWpuV0ErUEtzd2ZYSTE3NlBLVkJhbjBCZDhHbDdyTzNDQnptYnRsWHpIUVZN?=
 =?utf-8?B?KythZU5MekNWWFB2aVJsT0dXMldIU0I1TnhZcXVlbk16SS94WkUrL2NVdmUv?=
 =?utf-8?B?S0pPTkxIUDVTSzZGNXkwOUk4OGlqM3VyZmNqUmd5WjY2NnZNTzIrZG5XdXhL?=
 =?utf-8?B?U0xob0xGeFc2Y3FOVU5oR1dlUUFOYzV4ZTg1WEhjN0NmVzdzT0RFalNZbkJv?=
 =?utf-8?B?dU52Y2pwMU5Ed1NncFpmV1lPQ3NtZlVUeVFlM3ZVNDdReWxaTXhhZFpsb3Vr?=
 =?utf-8?B?RUwrY1ZFY1Bwcml2eWpTWVNsRWJQQWcyOVl6ajg0bnBSVml3QTdSUFd6dGYx?=
 =?utf-8?B?dWpEL1ZuNWJ3Yjl5QkJiVEEzU2c2VjlYT3AwME5NdHpuTHBBUWZzZW1hUXVy?=
 =?utf-8?B?V0NtQVlGRGRld3dGQ0NzTjQxTGZJWWtGWHk3aXQ1bjBuMTViMm5Qc2JVYTJC?=
 =?utf-8?B?VGY3VGxkL1BZb1FSSVl1S3lhVHVJMndiNXdxYTNMNFdiRnlRTit0eUR1WGJh?=
 =?utf-8?B?eUpLV1E3NzdDaHF4YXZBUGhING5OQ0hRUGQxSGFHMVNFaU5PTWFmYjZzZlFW?=
 =?utf-8?B?cnNOV0YxbnhPT2NpbCt2K25HVVZKaWJQREpNd2VBWTBqVFQrZk51MFhmRG5v?=
 =?utf-8?B?dTRZZzRWVklFMTVRZnl1SnpaZ3hib0hYS1NvbHYwRjNhRDQ4b0hEVjgwTXRN?=
 =?utf-8?B?VkRKUHJmU05ST2Z1a1NXQ0VneUx0SDZZTFd0akYvejdCSGY4Y0c0NHFha092?=
 =?utf-8?B?VUd4Z1UrVjZEYUVUNWd4SElvZlEyNEM0UWU0ODF6U0dUOFFiQ0R1L0psYms2?=
 =?utf-8?B?S1BFbmdJaHFIbjBDWHJwdzdJV1ZSdzJ2OXE5N1dwbjFwNW9QbGtvK0QvaXdv?=
 =?utf-8?B?ckZZSVRUcGd6dnJnU0hrb3M0bzFWUldRRy9mNEIzQk4zZ0hxZTN2UEt4SXNu?=
 =?utf-8?B?TkhHZmNzdVo2eWJBVkdQeWx1YWRCaEU3Vi92RWJoZVBZdWdtbC8rK0l4UkxB?=
 =?utf-8?B?bGlnR0xMc3FoQVplQjQ3aVI4d0E2K1RkeWQraC9yQWQrbExsaThleFAvRTUr?=
 =?utf-8?B?YVhpelBsSitGM0Z1MnY2Z3c1WWdlbnM2RzhCckVjaDFuWVZyM09lTzFkRFBV?=
 =?utf-8?B?L2taSmk5Z0dvanBhZVdnd3BYK1VtUUtVZStlNFVxbHhDZUVtMW0vV3RPVGVm?=
 =?utf-8?B?M1QwOTFUNFZ4TnJNcHhXdWptOE1qdGxMamtDdVpHTldGY3ZhMXVDQjNmd2tU?=
 =?utf-8?B?MWs3QTRCREFURzdmWFlJK0JUUDFUYUsxai9JNS92YldxZTRWWkZJWnQ1a25T?=
 =?utf-8?B?cE1nR3N0djVxbVlWWkNRSllCK3ZrK1VKU1BBWnFFcGpud0dRbDEvTWZscW4w?=
 =?utf-8?B?Y0VRN3F1T0NjTVlJZnc5VjVZQnJJY2xmdkRsZ2s4N2tSV3VmOGZtK3RhNnNv?=
 =?utf-8?B?TkNzZWFLcWtWRkhmY2tNRENSRWhyUDUreWUyUnluWVg4ZXBjcHNuOEdmbHVD?=
 =?utf-8?B?OU4vM2I1MXFLZml5Zkd6dk5QTE9NdW1TS0VKM0F0NlMvVzZXUHNBRk12a2hq?=
 =?utf-8?B?MmJDbU9ZRnlzdUpxTWlXaGJlVzdZN1QwNUhad2RKSnE5QTUyUEhsUHRBZnZX?=
 =?utf-8?B?dXI3L1BpYUtDMjA1Vzg0ZDkxenNHK05aaUFGODdtZnBpRVh3VXM5ZGcvNDFW?=
 =?utf-8?B?dTJ5QWpxOGJXandDMTFhOWxlamVoSUxKdGIxQTM4dmFGck5WelhCMlFOZ21T?=
 =?utf-8?B?eStwWjY4ZmV0R0duK25WendFRy9weTFTY1JUT0I0WGJ5YnFqVExQYXgraUtV?=
 =?utf-8?B?SGhWUUQrQ00wYk9tc1NsSkJtWmpTbXlNbDNEUkI2a2lJdUZranNQTkM4YjhT?=
 =?utf-8?B?NnFxZlM1U3l5SnJzbmExV0xQWnJvSi9VZnNldzdzMlZueEJ5bENqV2FSbzQz?=
 =?utf-8?B?M1hNU09vZVVNRzk1N2lWM1VCYjJGSVM0WHRYQWs3ODRWRlVnZ2VseHdRSTVM?=
 =?utf-8?B?TVNKOTN5RlByUVFJcGlNUDJUTis2Qy83cVBhaEkvdENYOHd1VjM4UEtQTHll?=
 =?utf-8?B?Mm1JTWQ1alJZbUJKTEhjMXhuOXFUL2tQL2EyaUh5RFEwdDF5aEJVMGFwa1hN?=
 =?utf-8?B?VUZpUkw1dXRIU0JYQTg0Y1VaUVJqd2laMXh5TnJUTTlTZzJOeUxOSDRRS0Nu?=
 =?utf-8?B?YmZBaTVnS3p0a2k1Tm5GRys2UXN0dTdWMHdsVkZuazZkeDJHVlNIbklkanoy?=
 =?utf-8?Q?Cc88729zTwrKTusyJvBkHa/mWLB1o3NYOAa5a?=
X-Exchange-RoutingPolicyChecked: l52Si13Lfdk1jhSRe7oBzUA/0VM4LnuZYjQqPBPHGhW7kEn1H+ojlP03OttLWJvypz6BYbDONxIhLeALN9lTPYlQWFsRiccgpnfjUOQ1ndJDTucWaliY6gHXWJWsBBQKsCIfWSxpjpFuq8e1folyIWERxxY1R3wHbwtUo2WkGHFh/qEPzJRRG9whZjTr7WipCcGVkjxee5PMNotikNLacJF/QoNROkVF4lv8o75W0OZoXr7c/uc4FrmD3rPceH+6T/EFVIkj4CcdAcN+Pf+LAD4cXaU+6gmXptlhii3cJwA8aRUCzMoLE8MIssqJl74EGzwR8lRu0Ap9OuZc3lq69A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 07784f13-a78c-49d1-2c83-08df60836f2c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 23:29:33.4286 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PatxNSoqcdBiFVy01+O3Bs3QcogX60z8vUiQ0lio7NFr0K9ENB/0vMe6cO+PYF073QPrsguODNGkuxOa6RZ0lUFyG/Nc3xZNHkB1lQdA/k4=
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

On Wed, Dec 09, 2026 at 05:40:07PM -0500, Rodrigo Vivi wrote:
>Some workarounds need both the kernel and userspace. Userspace can't
>tell if the running kernel has its part, so it either assumes it or
>guesses from the kernel version.
>
>Add DRM_XE_DEVICE_QUERY_WORKAROUNDS with the workarounds applied on the
>device, taken once at probe from the workaround names. Each entry has
>flags telling who applies it, so the ones done by firmware can be added
>later.
>
>Mesa MR: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47281
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>---
> drivers/gpu/drm/xe/xe_device.c       |  4 ++
> drivers/gpu/drm/xe/xe_device_types.h |  6 ++
> drivers/gpu/drm/xe/xe_query.c        | 34 +++++++++++
> drivers/gpu/drm/xe/xe_wa.c           | 84 ++++++++++++++++++++++++++++
> drivers/gpu/drm/xe/xe_wa.h           |  1 +
> include/uapi/drm/xe_drm.h            | 45 +++++++++++++++
> 6 files changed, 174 insertions(+)
>
>diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
>index d1a6ed2d1500..0995eabcb652 100644
>--- a/drivers/gpu/drm/xe/xe_device.c
>+++ b/drivers/gpu/drm/xe/xe_device.c
>@@ -1053,6 +1053,10 @@ int xe_device_probe(struct xe_device *xe)
> 	    XE_GT_WA(xe->tiles->media_gt, 15015404425_disable))
> 		XE_DEVICE_WA_DISABLE(xe, 15015404425);
>
>+	err = xe_wa_init_ids(xe);
>+	if (err)
>+		return err;
>+
> 	err = xe_devcoredump_init(xe);
> 	if (err)
> 		return err;
>diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
>index b1674a9e6c8c..dd36e5eec1f8 100644
>--- a/drivers/gpu/drm/xe/xe_device_types.h
>+++ b/drivers/gpu/drm/xe/xe_device_types.h
>@@ -265,6 +265,12 @@ struct xe_device {
> 		 * Device OOB WAs have been processed.
> 		 */
> 		bool oob_initialized;
>+
>+		/** @wa_active.ids: sorted IDs of all the active workarounds */
>+		u64 *ids;
>+
>+		/** @wa_active.num_ids: number of entries in @wa_active.ids */
>+		unsigned int num_ids;
> 	} wa_active;
>
> 	/** @device_uid: unique 64-bit GPU SOC identifier */
>diff --git a/drivers/gpu/drm/xe/xe_query.c b/drivers/gpu/drm/xe/xe_query.c
>index 727ccf2b4d22..2a17a5292635 100644
>--- a/drivers/gpu/drm/xe/xe_query.c
>+++ b/drivers/gpu/drm/xe/xe_query.c
>@@ -788,6 +788,39 @@ static int query_eu_stall(struct xe_device *xe,
> 	return ret ? -EFAULT : 0;
> }
>
>+static int query_workarounds(struct xe_device *xe,
>+			     struct drm_xe_device_query *query)
>+{
>+	struct drm_xe_query_workarounds __user *query_ptr =
>+		u64_to_user_ptr(query->data);
>+	struct drm_xe_query_workarounds *was;
>+	unsigned int i, n = xe->wa_active.num_ids;
>+	size_t size = struct_size(was, workarounds, n);
>+	int ret;
>+
>+	if (query->size == 0) {
>+		query->size = size;
>+		return 0;
>+	} else if (XE_IOCTL_DBG(xe, query->size != size)) {
>+		return -EINVAL;
>+	}
>+
>+	was = kzalloc(size, GFP_KERNEL);
>+	if (!was)
>+		return -ENOMEM;
>+
>+	was->num_workarounds = n;
>+	for (i = 0; i < n; i++) {
>+		was->workarounds[i].id = xe->wa_active.ids[i];
>+		was->workarounds[i].flags = DRM_XE_WORKAROUND_FLAG_KMD;
>+	}
>+
>+	ret = copy_to_user(query_ptr, was, size);
>+	kfree(was);
>+
>+	return ret ? -EFAULT : 0;
>+}
>+
> static int (* const xe_query_funcs[])(struct xe_device *xe,
> 				      struct drm_xe_device_query *query) = {
> 	query_engines,
>@@ -801,6 +834,7 @@ static int (* const xe_query_funcs[])(struct xe_device *xe,
> 	query_oa_units,
> 	query_pxp_status,
> 	query_eu_stall,
>+	query_workarounds,
> };
>
> int xe_query_ioctl(struct drm_device *dev, void *data, struct drm_file *file)
>diff --git a/drivers/gpu/drm/xe/xe_wa.c b/drivers/gpu/drm/xe/xe_wa.c
>index ff0d976afcb8..cf55ce8fc52b 100644
>--- a/drivers/gpu/drm/xe/xe_wa.c
>+++ b/drivers/gpu/drm/xe/xe_wa.c
>@@ -9,6 +9,7 @@
> #include <kunit/visibility.h>
> #include <linux/compiler_types.h>
> #include <linux/error-injection.h>
>+#include <linux/sort.h>
>
> #include <generated/xe_device_wa_oob.h>
> #include <generated/xe_wa_oob.h>
>@@ -18,6 +19,7 @@
> #include "regs/xe_guc_regs.h"
> #include "regs/xe_mert_regs.h"
> #include "regs/xe_regs.h"
>+#include "xe_device.h"
> #include "xe_device_types.h"
> #include "xe_force_wake.h"
> #include "xe_gt_types.h"
>@@ -1021,6 +1023,88 @@ int xe_wa_gt_dump(struct xe_gt *gt, struct drm_printer *p)
> 	return 0;
> }
>
>+static size_t add_ids(u64 *ids, size_t n, const char *name)
>+{
>+	u64 id;
>+	int len;
>+
>+	for (; name && *name; name += strcspn(name, ",")) {
>+		name += strspn(name, ", ");
>+		if (sscanf(name, "%llu%n", &id, &len) != 1 ||
>+		    (name[len] && name[len] != ','))
>+			continue;
>+		if (ids)
>+			ids[n] = id;
>+		n++;
>+	}
>+
>+	return n;
>+}
>+
>+static int cmp_ids(const void *a, const void *b)
>+{
>+	return cmp_int(*(const u64 *)a, *(const u64 *)b);
>+}
>+
>+static size_t collect_ids(struct xe_device *xe, u64 *ids)
>+{
>+	struct xe_gt *gt;
>+	size_t idx, n = 0;
>+	u8 id;
>+
>+	for_each_set_bit(idx, xe->wa_active.oob, device_oob_was.n_entries)
>+		n = add_ids(ids, n, device_oob_was.entries[idx].name);
>+
>+	for_each_gt(gt, xe, id) {
>+		for_each_set_bit(idx, gt->wa_active.gt, gt_was.n_entries)
>+			n = add_ids(ids, n, gt_was.entries[idx].name);
>+		for_each_set_bit(idx, gt->wa_active.engine, engine_was.n_entries)
>+			n = add_ids(ids, n, engine_was.entries[idx].name);
>+		for_each_set_bit(idx, gt->wa_active.lrc, lrc_was.n_entries)
>+			n = add_ids(ids, n, lrc_was.entries[idx].name);
>+		for_each_set_bit(idx, gt->wa_active.oob, oob_was.n_entries)
>+			n = add_ids(ids, n, oob_was.entries[idx].name);
>+		for_each_set_bit(idx, gt->wa_active.whitelist, register_whitelist.n_entries)
>+			n = add_ids(ids, n, register_whitelist.entries[idx].name);

Looks like the ids array would end up having WAs from both GT and Media, 
but how to distinguish them? Maybe add a gt_id. Also add a flag to say 
the WA is not tied to a GT. See drm_xe_workaround.

>+	}
>+
>+	return n;
>+}

Looks like VF and PF view of the applied WAs differs on the same device.  
VF only has LRC and OOB WAs. Should we tag the VF output as partial so 
that it is apparent to UMDs?

>+
>+/**
>+ * xe_wa_init_ids() - Store the IDs of the workarounds active on the device
>+ * @xe: the &xe_device
>+ *
>+ * The IDs are taken from the workaround names, skipping names without one,
>+ * and stored sorted and without duplicates. Call it once all the workaround
>+ * tables are processed.

Should we remove the duplicates or tag them as applied to both media and 
Primary?

>+ *
>+ * Return: 0 on success, negative error code otherwise.
>+ */
>+int xe_wa_init_ids(struct xe_device *xe)
>+{
>+	size_t i, j, n = collect_ids(xe, NULL);
>+	u64 *ids;
>+
>+	if (!n)
>+		return 0;
>+
>+	ids = drmm_kmalloc_array(&xe->drm, n, sizeof(*ids), GFP_KERNEL);
>+	if (!ids)
>+		return -ENOMEM;
>+
>+	collect_ids(xe, ids);
>+	sort(ids, n, sizeof(*ids), cmp_ids, NULL);
>+	for (i = 1, j = 1; i < n; i++)
>+		if (ids[i] != ids[j - 1])
>+			ids[j++] = ids[i];
>+
>+	xe->wa_active.ids = ids;
>+	xe->wa_active.num_ids = j;
>+
>+	return 0;
>+}
>+
> /*
>  * Apply tile (non-GT, non-display) workarounds.  Think very carefully before
>  * adding anything to this function; most workarounds should be implemented
>diff --git a/drivers/gpu/drm/xe/xe_wa.h b/drivers/gpu/drm/xe/xe_wa.h
>index f4da2b271396..1ab96c69cf72 100644
>--- a/drivers/gpu/drm/xe/xe_wa.h
>+++ b/drivers/gpu/drm/xe/xe_wa.h
>@@ -24,6 +24,7 @@ void xe_wa_process_lrc(struct xe_hw_engine *hwe);
> void xe_wa_apply_tile_workarounds(struct xe_tile *tile);
> void xe_wa_device_dump(struct xe_device *xe, struct drm_printer *p);
> int xe_wa_gt_dump(struct xe_gt *gt, struct drm_printer *p);
>+int xe_wa_init_ids(struct xe_device *xe);
>
> #if IS_ENABLED(CONFIG_DRM_XE_KUNIT_TEST)
> extern const struct xe_rtp_table_sr gt_was;
>diff --git a/include/uapi/drm/xe_drm.h b/include/uapi/drm/xe_drm.h
>index 578f0c1eb43e..1eab7f5e2cc7 100644
>--- a/include/uapi/drm/xe_drm.h
>+++ b/include/uapi/drm/xe_drm.h
>@@ -710,6 +710,7 @@ struct drm_xe_query_pxp_status {
>  *  - %DRM_XE_DEVICE_QUERY_OA_UNITS
>  *  - %DRM_XE_DEVICE_QUERY_PXP_STATUS
>  *  - %DRM_XE_DEVICE_QUERY_EU_STALL
>+ *  - %DRM_XE_DEVICE_QUERY_WORKAROUNDS
>  *
>  * If size is set to 0, the driver fills it with the required size for
>  * the requested type of data to query. If size is equal to the required
>@@ -764,6 +765,7 @@ struct drm_xe_device_query {
> #define DRM_XE_DEVICE_QUERY_OA_UNITS		8
> #define DRM_XE_DEVICE_QUERY_PXP_STATUS		9
> #define DRM_XE_DEVICE_QUERY_EU_STALL		10
>+#define DRM_XE_DEVICE_QUERY_WORKAROUNDS		11
> 	/** @query: The type of data to query */
> 	__u32 query;
>
>@@ -2182,6 +2184,49 @@ struct drm_xe_query_eu_stall {
> 	__u64 sampling_rates[];
> };
>
>+/**
>+ * struct drm_xe_workaround - A workaround applied on the device
>+ */
>+struct drm_xe_workaround {
>+	/** @id: hardware workaround number */
>+	__u64 id;
>+
>+	/**
>+	 * @flags: who applies the workaround. More flags may be added for
>+	 * other agents, like the firmware.

In some cases KMD and GuC would both apply a WA. We should call it out 
in the comment above that this is a bitmask and may have multiple 
entities applying the WA. That way UMD code checks are implemented 
accordingly (bitmask checks instead of absolute values).

Also if a KMD enables a WA in GuC, does that mean FW applied it or KMD 
applied it? OR both? (Ex. KLVs etc.)

>+	 *
>+	 *  - %DRM_XE_WORKAROUND_FLAG_KMD - the kernel driver applies it
>+	 */
>+	__u32 flags;
>+#define DRM_XE_WORKAROUND_FLAG_KMD	(1 << 0)

#define DRM_XE_WORKAROUND_FLAG_DEVICE   (1 << 1)    /* not tied to a GT; gt_id is 0 */

	__u16 gt_id; /* to determine if Primary or Media GT */
>+
>+	/** @pad: MBZ */
>+	__u32 pad;

pad would become u16 if gt_id above is added.

>+};
>+
>+/**
>+ * struct drm_xe_query_workarounds - List of workarounds applied on the device
>+ *
>+ * If a query is made with a struct drm_xe_device_query where .query
>+ * is equal to %DRM_XE_DEVICE_QUERY_WORKAROUNDS, then the reply uses
>+ * struct drm_xe_query_workarounds in .data.
>+ *
>+ * Some workarounds are split between the kernel and userspace. This lists
>+ * the workarounds applied below userspace and who applies each of them.
>+ *
>+ * On a SR-IOV VF, the workarounds applied by the PF driver are not listed.
>+ */
>+struct drm_xe_query_workarounds {
>+	/** @num_workarounds: number of entries in @workarounds */
>+	__u32 num_workarounds;
>+
>+	/** @pad: MBZ */
>+	__u32 pad;
>+
>+	/** @workarounds: the workarounds, in ascending order of id */
>+	struct drm_xe_workaround workarounds[];
>+};
>+
> /**
>  * struct drm_xe_madvise - Input of &DRM_IOCTL_XE_MADVISE
>  *

Other considerations: (may be out of scope here).

- allow_read_ctx_timestamp and allow_read_queue_timestamp are some of 
   the names used for whitelisting and ideally should be converted to
   FtrXXX names so that UMD is aware of it. 

- Any plans to export gt->tuning_active as well in current or future 
   queries?

- Should the query fail in Admin-only PF mode?

Thanks,
Umesh

>-- 2.56.0
>
