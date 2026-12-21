Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 713DB606A334
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UjqviI/L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF52A10E5F0;
	Mon, 21 Dec 2026 08:49:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0167B10E1F7;
 Mon, 21 Dec 2026 08:49:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797842973; x=1829378973;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=daMhZ7iJQmVxIDxHS8eLV1AbxADv2rb4WUUNYhULjdc=;
 b=UjqviI/LRBE3CGPMT98ezF4C+uDlZ5gD6X1jscZZruY7y93KF1ZvxEj1
 BIoNVbZrd3Y07ylVS2U9hx3YrCFJIORoEcMbApZEILIO+1TJGk+zCTe7m
 90I/jm68pcTqI7kMhOztRB2MClcmCBL3whcGrUGJ608cEYLro81xVcqDX
 B3eWTYMW0E4f/f/YPS64WyxCxO4hvdjVwyAOCIo/D+tzeYjFEQGfRv74A
 Mf8bJ+JX9KKdpC/0n1ZaM8ZERAuZpJkb3MjG4SQulGs8qLXxM6lPHr45q
 VoPOH3+dtixP5Rph7+QQit4Udq/VYS602Z3deBBQu8rB8GGyQVIVF6fNF Q==;
X-CSE-ConnectionGUID: pZjnjxc5TiW8qykjzeLaEQ==
X-CSE-MsgGUID: +tQqcl/xQ6+X6GoY0YiRWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6839860"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6839860"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:49:32 -0800
X-CSE-ConnectionGUID: qwtm2R0mThC5u5Kj852Eig==
X-CSE-MsgGUID: VXD7xpCMRt+6BbPTfv1UKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18573639"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 00:49:33 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 00:49:32 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 00:49:32 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.20) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 00:49:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GB2rvKe9m/ZAumPbI5TqR8o5tCfKCjYUTy5NCTZhsATSotq8QVFvGa3zjxZamcXGP2caYkwfg168S1epzY9uA3s5+AlwqHEt8NYsH3UGzAYcQS5k+qByWij30uRx0isg58SQlbiXDb4XccHgoZU/PXhfxr43jCjB0rkTHwpgrRP1+0GnwSX3I47K+9wtYmWe5QDx4R70rRnkMlXCZCi0mamL339Dos3c/SJgnUYapz0+DYFTMKhMm4vWl9MBKRX4n4+U2kYddVnUOC6OePUKvNGturkcBUF5vm+N1OBONCCv9nS/Ad2yP59jSVxBlc7fwh28ds+hhpFMFQ5GkEIA4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=daMhZ7iJQmVxIDxHS8eLV1AbxADv2rb4WUUNYhULjdc=;
 b=dOtnysWPVPNsVTMBK86erLtRMdkNYQIwee2FJBTvp3/ndEugPJUAVpYjJsx8EF8OT69laOIJji1pxLMga5YzI3vUUEWFyRUf0TiVSn94JpzbUYmMwZEGVcSng8JNLXuB9fXkg8QOUIL4QWEfh+iGastHCM+znGwQsLXMCX6rIRYC2oq9i2E1SZMdlgec1cebCXGfiV8sj30wuKsj6YcWIYzqIHf7jYzEDNkx82k/kGIZXczzO+XyUdRak/pcI2R84lrz5tBNRJn9q88xP2YuyKDwJvW+rANYMnT9PdRsMagPLF7a7zCEPUfNIyPKg/bxcAQnxp71xkK3uXdOCPS+DQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV1PR11MB744206.namprd11.prod.outlook.com (2603:10b6:408:50b::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 08:49:29 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 08:49:28 +0000
Date: Mon, 21 Dec 2026 09:49:25 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Sasha Levin <sashal@kernel.org>
CC: Matthew Brost <matthew.brost@intel.com>, Thomas =?utf-8?Q?Hellstr=C3=B6m?=
 <thomas.hellstrom@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, "Michal
 Wajdeczko" <michal.wajdeczko@intel.com>, <intel-xe@lists.freedesktop.org>, 
 <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH] drm/xe/pf: Don't take the master lock in the adverse
 event handler
Message-ID: <20261221084925.q57eczblxjonxw34@intel.com>
References: <20261218164751.3544106-1-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218164751.3544106-1-sashal@kernel.org>
X-ClientProxiedBy: WA3PEPF00000524.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::66e) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV1PR11MB744206:EE_
X-MS-Office365-Filtering-Correlation-Id: 57e83f4b-dda6-436b-7a0c-08df5f3f52d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|3023799007|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1j1OeKk5g+gXi9pPcBBJnq67efFvlGiQLbjLrzCI31YBgYh4MKmnGpYo42uYQ7HePTrrZ4KwYJOH+/eTPB7g+nLB7I4k6xQqr8J5grYiKqOZUdQsajJEk8QqrVzJJPHN3GDlFLmgM2xvSJBhmEw2qG+zE1lQV8z9qZFajEc8Bk4sKkIrHLEzNd9KBiw2usgdvjqBC9VfaQ6FsImXHrdzNzA0swbU3CkUrRTwcWSqY76OokAvk5fnbLbb9yfNUWgdGoP4sqPmEnj5M4f3+o2t+aM6cqHbQq8LUdE8vD2ZVXZItNEFZExV8hs5GzZ+EKABA5hdfYs8ggS+HcAxrH92iRFbzzhRRq1bgo3ffSOE76+B2lVGhrqhlgFYCt1GJ1fei72yasfTWgrR1HXknPGh06FtgGdSLIoCUzaMISX0TH4eYiLmUGU7BeAOSB9S02y5o7aPwAUAQtdd4C+pEqAFgYlNRCF9LQ3eseN0l+XiPo1s9oWXp/FvcUZuTWPdzupsxzL8PDyQcxryiC+N3GIqmHfABlAb4+c0pZZr4bdJ3gHi+KgsyEQ2H2PUPLBjjT5tF2Y72gPiJ2p5OyewHqxyOoka9Fc31kllHJmuseoVWfyCFWgpAx+GVWZKbjiuuIfQ/QgofJP60R4ruH0Hf6o4vMm5M/m/szVApVhzuNxpVc8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(3023799007)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TWtIUDZ2ZHlWNUt5ek1saFpJYUxiSDhSc0Jac2FDczZMaFFLeUFhcC9Td3Ns?=
 =?utf-8?B?aFA3MnM2K3VQODQ2L1pnNGR1eU9VMXRBY3ZYNURjYTdRbkFQcnRQRHlsenhK?=
 =?utf-8?B?NXp0MkRzN3kyZktZam1NUG5TUWdtQUI1Y0tCYUF1Y3REbXM5THVGT25mZ2hj?=
 =?utf-8?B?NEM2bUk3dnY1UGFPa2UrRHpFZzBRcytrQmkyRmxkeE5hOGd0SGJudkYyTjF4?=
 =?utf-8?B?ejlYckhUK1Z1RkVGMnRWTWRpSWw0Q2pYYlZyOHhtWS8rR0FLZUN6d3VZdTJO?=
 =?utf-8?B?eXNIOGxGWFBNbGlRaHgvdUIxRmJqdkhNTU5nZVJnWnM4UVBxdkl1Zjd2ZFBN?=
 =?utf-8?B?c2NyUnVwYWQvK09QdDQvUXVuUlcwNzRLWTJJU1FETWZpQ01aVEIxbWtWdlZB?=
 =?utf-8?B?Y281MHJwemJuMjB2d1N1amoyYlhSajZJSHpHdndJUjh3b09sbHQzZ1BwMitt?=
 =?utf-8?B?bDFOaVdmM1RLNmhQTFF0cVhDME5UUG12b1o5UmZxdGNWVVRhcG1IdXpjU01L?=
 =?utf-8?B?S0FHK09wRnJuaWZjMXpNakI1eEJKMHJmYmVXckNTUUFWZnlNU0ZYTHVFZy9j?=
 =?utf-8?B?aTJxck9MdGtLdlg2djNFYnZpcWFOSUl4QXFpUDNqUVArSEFyWkxZS3k1RCtX?=
 =?utf-8?B?cWNWUmlRNUFnejd5T0xFazljQkY4UG1PNFdIUWdEa2M4bHJ4eTNFbTZjbnEw?=
 =?utf-8?B?MkJYSk1KWlRSNk5LcGdHUGFPV0hRcVZDTy9DeFFKeVZIZGU4Umh0b3RTNnBa?=
 =?utf-8?B?TmxGVDNzbjliaVJaZmdQVWUyYWlaamNZV1YwQUNHNHYrakVkMFNNNk5BZEIz?=
 =?utf-8?B?c3JNcXdPS0xzb0lQaXloRm1idld0RTJaZ2pMKzhjYSs1VXFiMHJLbmd3b2ZE?=
 =?utf-8?B?UStlVUxLMlRGWlJvKzBCUjU4OFBaaUFkcHFtbkFUdHIxaXptMUZxMS9NV1l0?=
 =?utf-8?B?S0VtbWJKYVFtUXpMQXEzVnZRSlozeWlBcWJPQnJwK3F3R3NneWxrZk1Ld0xT?=
 =?utf-8?B?Q0ZBeldacnFjbGNrKzc1bkpXeHdUaW1maFl4aVNBMHAzVStaYWpuREMrU01t?=
 =?utf-8?B?aWhLSzU5YVVBbXRHa1NGQk84U0FYbG00SVVZN0F3d1VyZnRYSThXZEM5WWpj?=
 =?utf-8?B?UGRXN2JTb0dXN2J2SE5KYURmaGFNV3llZnFjeCtqNkJPY3c5SFNBdVMzMmhM?=
 =?utf-8?B?dkllaGRlL1BHallWOUxSSldtVnJ1TWlYOEozQkRnT1dTa2RrTWI5SmxHdHhz?=
 =?utf-8?B?S3JvM0hPd0xZVkhCVXdoOFpIYVdkMk94UXdPR29PaVAzTTRJZ1JrbDBIMzRY?=
 =?utf-8?B?YXBtR3FTTWk0UDluS0FuMHBlSzFEVTdFbzIxUzZBVVQ3SFBIUjFObmxnZkkw?=
 =?utf-8?B?bnZLaHJPbnE5MUMvSVJTc1dwZzNDMFVqWWZaV2ZtQ3ROV3FRN0dJRlBnQmts?=
 =?utf-8?B?VU1ZRW1qRDBZZ2JoOGxXbXBYZ0tFOTBGMko0NTgwVWFnVi92eXlaUkkxT3p3?=
 =?utf-8?B?V01iNEJWS2tqNFBucVhHZ1pXcVZhdlVMdEtrUzBLUkxwYXU5UnVMSUp3dWVN?=
 =?utf-8?B?clhzaTJGQzdSWmI2Vjlua0pyL0VzTTBDNkh2VWtqODA4ejNUTk04MlY5MnFN?=
 =?utf-8?B?VFM3dXpZR28vWm82TUpXQkprSTc1TVM5VUUyR2JDRG5XakxtcDRPeUl5d1Z3?=
 =?utf-8?B?c2xGYlI1NFVZU0JuVTVmWjZTeEJvS1BZcjZkTDBmb1RXY0xjUWtwSkdORUp2?=
 =?utf-8?B?ZDJsaldNYWY3b000T3hGTTZhakZxL0xXUHFudzhKNGpxOHZwTnBTUFhvTWpB?=
 =?utf-8?B?RDZQWjM1NGV1SE52cS8xL3g0UjUxV1VBeEt0M1cwa1kweHZ5MER1L3NWVmRv?=
 =?utf-8?B?UWR4Y2tCb0IvTXJydW82ZXFnVFRVVngvd0lybkRWYUhiZU9IMFdMMUdoaHA1?=
 =?utf-8?B?cEkxbVpkRXBJN3VrTnZIenk4eWRZWXlNNVBsbkZBSWJzdklNNmNKWkY3Y0Vk?=
 =?utf-8?B?QnJZYlE0Nk51RmpnQ0srZkF3KzMwekdZT1pyNDFZYTNHcmhtWHdZcEpJdDNF?=
 =?utf-8?B?VElzZVRNT3lTcXZMQUl2V1hIUXhtZlR4VFZxOUIya25tUXV5cE41TlhXSXZN?=
 =?utf-8?B?ZHpYNVJPWm5iTE1TRmdsODh1NTE5QXM1cGVJMlpVYzJpMnYyRm4zT1Vmc3Zy?=
 =?utf-8?B?ZEhXZXVrOW5sVUp0OEZOdksyT05OM1dWcUZPdGp5OTVKMUR5UW11M0lGUyty?=
 =?utf-8?B?aUNHWVF6SjdnQ3RGZlFkZ1kycytHaG51SHNxTVRIR2h1cm1aOEJEYzJnRGJD?=
 =?utf-8?B?bVA3TXo4Y0dleEttZDJSQmJtWEJKbDk0M0NHclNjaDgrL09zMzRoSDBGcmp0?=
 =?utf-8?Q?jo5TgQ4l5rmriTqM=3D?=
X-Exchange-RoutingPolicyChecked: hC/OH7bmURwtpSA9ITPvRB8rGxHU8zzDXpkI1TFdWKGr4oaGinRUH3WfuwSjFztvo7i/owJJvQChXN+f8H9U1qZPD05CnmHmGb3HMDO87Wsg8Y902amAOYJ8jlFm1UkLOo0GIUxkVmV/FA0oxs/GvAzf46J+7pN/oRXHUCJi+QQ0AY2yT6pQLfsQgkwXhDiOAyfM0AxlP2GlmYwT8jZSYYxihy8cbOiGY6xIHSjELqF68DMpPQCVBlUliWIPcP6AElIl3WgQCMZVwdIsHQ57o7ySR5PVvFwoUMARHjSgbL1tzWv0gAUlLz8wvUBn6SHVsaICRSJ4dcsiwsSTDJdBWg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 57e83f4b-dda6-436b-7a0c-08df5f3f52d9
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 08:49:28.9012 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WPblgIj9HskjKOBJfzTkBgRAMM6EhFq95/qqsZ3lvXQwbJEeAgA9nu6CEepoFuuCgoCpo6+aAp9zufmmIQ8ePdPnzF9Wc7Cow1czn0I8GJg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR11MB744206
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sasha Levin <sashal@kernel.org> wrote on pią [2026-gru-18 11:47:51 -0500]:
> pf_handle_vf_threshold_event() runs under ct->lock and calls
> xe_gt_sriov_pf_config_get_threshold() for a debug message, which takes
> the SR-IOV master mutex even when debug output is off. PF provisioning
> holds the master mutex while it takes ct->lock to send to the GuC, so
> it can deadlock with the G2H worker, or with itself when it dequeues
> G2H messages to free credits.
> 
> Drop the threshold value from the message so the handler no longer
> takes the master mutex.
> 
> Found with slockdep.
> 
> Fixes: 335d62ade5fe ("drm/xe/pf: Track adverse events notifications from GuC")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_monitor.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_monitor.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_monitor.c
> index a85ba44353789..dfa7975610c6e 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_monitor.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_monitor.c
> @@ -6,7 +6,6 @@
>  #include "abi/guc_actions_sriov_abi.h"
>  #include "abi/guc_messages_abi.h"
>  
> -#include "xe_gt_sriov_pf_config.h"
>  #include "xe_gt_sriov_pf_helpers.h"
>  #include "xe_gt_sriov_pf_monitor.h"
>  #include "xe_gt_sriov_printk.h"
> @@ -56,9 +55,8 @@ static int pf_handle_vf_threshold_event(struct xe_gt *gt, u32 vfid, u32 threshol
>  		return -ENOTCONN;
>  	}
>  
> -	xe_gt_sriov_dbg(gt, "%s exceeded threshold %u %s\n",
> -			origin, xe_gt_sriov_pf_config_get_threshold(gt, vfid, e),
> -			xe_guc_klv_key_to_string(threshold));
> +	xe_gt_sriov_dbg(gt, "%s exceeded threshold %s\n",
> +			origin, xe_guc_klv_key_to_string(threshold));
>  
>  	pf_update_event_counter(gt, vfid, e);
>  
> -- 
> 2.53.0
> 

-- 
