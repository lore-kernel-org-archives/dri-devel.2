Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0412F606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EBBw3NaZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54D9F10E943;
	Wed, 16 Dec 2026 12:53:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D0A610E943
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797425613; x=1828961613;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=G7ke7pNMA1e09jpxJHSrhJ1psbUGKmDVPY1k1MN6JZc=;
 b=EBBw3NaZiNjG8cVrEQgtJmiwJhsvAT0c8z6EwIPRFPtVftJIlF7KoHbB
 rTd5L6+4cfbQYsNl/sdmA9SRJNJxu42wNYgGxrEIsaRto7gVmbYQjxRYp
 2va77VCXylcM+IAV5vzZ/HB4z2MYrW2rh3CqIS/WI7ljFGSR9YAjIorr6
 KqVpJVJf54ePXzgyIThOTi0QbEAyRU0S+Pe9biF7fv8KGiQN8YDmFYRGr
 sgHAlNMwasZEjFyrHcGPwq9ys0Tw7J2jy1Gx2zIoqjAeN67M1Las6pLOT
 YeybuL4LKgHrJuViRRbVQ+WP7BqoHvC6QK5YHgRFAtK8vyeRf0s9gjR17 w==;
X-CSE-ConnectionGUID: iOZG5c7vRwiADu7CPKZFCQ==
X-CSE-MsgGUID: dRUhwf0qQRyPkbTjo1hurg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6549942"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6549942"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:52:51 -0800
X-CSE-ConnectionGUID: kfPfAfdMQMexIWIYS02/YA==
X-CSE-MsgGUID: 3/1CYk2IQEqbMRr2gzFJEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17398651"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:52:52 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:52:50 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 04:52:50 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.47) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:52:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rl3PYYFdqDbNN1/z8a9xNDBGm2N/ly+AvUBeGV+3gXaH3EyXVAUlN1+v6Eft0hW8cJCZsZShqViYrPdoaMDiMUAVprqUIryJxmkZ3sYKw7rhKTXrugDovBvLPv+FsmUAFIGPPvdp96a7ydz8xbiZrlFdgOWP1irW016e42IhTFhjxxUlRHm1BU7Mdpqq3VEjQ0Q3fFIydDFLNC/QP9G0bcOU4jR42EwOgMJfiFCXO4Yq5tgZrv/Bz6RJWChJBgsgdfLVzNeE6DTHfaAJZ6pwy2aEx+cKt7VaI++bmgaoLtgx6tqgtYBdqS/1mBpwul8XyzrfLoYafbWvR5ob+HCrRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G7ke7pNMA1e09jpxJHSrhJ1psbUGKmDVPY1k1MN6JZc=;
 b=RN+5kLxbb6x/RnMiecj2unjUgGA179uuvcLHIZKF4mOInH4tVXzku997oW+6p7opov/mUlATiziU5eg0THdVeNNzZtc+ngbPye4ff8W0NBcoVvR74LtOC5sQRDh6tTqRlR/idFFpUiKalqIxC9WzCuOq6Lx4mIVV4gvV4PYrqo6Vzoz7DMVxdy6zXoBeJZU7wkWCsRW+PXgw23Z/jTzCaSfVk+95sg5ExmUoqyjzDCx7augFzxaAUkCOWdS1w+EsWDU5qFTWCMXwHre1TnGPmsq4oM2g3TCaqmes41NR6X/owuQZ+eaAuAOh/g9Tfl8ognyZgs/NeDAbEjyM1dppYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH0PR11MB4838.namprd11.prod.outlook.com (2603:10b6:510:40::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 12:52:48 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 12:52:48 +0000
Date: Wed, 16 Dec 2026 13:52:44 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: <mhonap@nvidia.com>
CC: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v3 8/9] vfio/pci: Add per-BAR excluded ranges and put the
 MSI-X table on them
Message-ID: <20261216125244.m5zkdmsjrlwz7gey@intel.com>
References: <20261213185557.4160807-1-mhonap@nvidia.com>
 <20261213185557.4160807-9-mhonap@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261213185557.4160807-9-mhonap@nvidia.com>
X-ClientProxiedBy: DUZPR01CA0183.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b3::21) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH0PR11MB4838:EE_
X-MS-Office365-Filtering-Correlation-Id: f93376ff-0838-48df-45d3-08df5b737ca0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|18002099003|261009223027099003|10067099003|261021121427099003|261021123027099003|261102130727099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261022115727099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: DCtAOFJkfXEyWPoUxULLk7CL2DzBE1u9xBs+0sH2po4X1FDBnZw2RgJZ1c6i9EQTQJjSFb3Cjz1cj6lNFtt2nGB3icdbXZNc17mjaJ/ENcI+V2h6D224RVhSvAKlydnnaGRwXVUKYRA+j/pdsuxTX1/C16dCp/IO0ogHR7GkzBGY/1iNZ7RHO68wk13Yb1nUcoO/CShWuGNXn/nXJOrIlAOSQY8WZzafAinFJqQ5Fw9gQ6AIveTGgToYxw/Nf04jK/EVe3nETxVfBdM/Bm1tvhAjR9UngIfFgKO0Ngz0CAgi8W+qMmZierp85qZAZJeMp8vBAmpQoCNC1K+d+IdXDQtTCvbU+L+oPv1aF+FDX94B5Nwm5AdEnouB9THcUQTb5UzP1cQoW+KqJ+HnTXDmB9GOFVOXkjGcX8Ox1YU6tNQHeTPFVSj7s6YsiG6UlT2WLifoSv1qSnikV2B1guptmxWHRNHhZs5g74OVcDYYHoFFoMjVMy3O9yD68Bn2ooiLzj3n/3xY28dwbrLLD/nSMvJc/0khqT7zaknO0va7tzvGCEO0ytDlWUb8IoP/mlVlpiJKzuNQSUSzOFw59T0YmAyoCUD5/MAhQlBMe4nY7YxjqG6VZMoKNa1yLbF/t9j2SKLyDRnVptb7qXMMCRPc2RaYM5Lt1YrVxQTvbRww7ho=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261009223027099003)(10067099003)(261021121427099003)(261021123027099003)(261102130727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261022115727099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YzNzOWg4MDJHY0F4K1FucncwNnI1ek42Q0FqZzdXeExBU2VQSEkrVXhySVZs?=
 =?utf-8?B?bzNEOFA2UldlNHlLTTJTUnZvZ0ZVQS96TWxwdzBnTHdVdjVZTXBGUEhUWDVC?=
 =?utf-8?B?OWdFK2VoemN2TWk4T1RmK1FqNklTb3BpWFBBS2ZjQXhSTVczdUdVdmVEUWRQ?=
 =?utf-8?B?SDNIK3YyVHpMM3JDbXpObXZCaEhBK1FoMlp4YS9JR3MxeEdXYjVUbXdwRlc2?=
 =?utf-8?B?ZzhMZkNJbmZmaE8zVDdwV0RIbGZhY0VhQk9UdWRIdnlOQnd3VnVHblB0VU15?=
 =?utf-8?B?SXdSZ1NYaHdaQmdReU05bFl5TEMzV0hORDQrU28wTWtqbkNQUlZSd2Rod0Q4?=
 =?utf-8?B?WWdlUS9sNXZsNW1wTzAwRytEWE85TEJUYnZuaENQbVJrKytaNUNOSDltQzd6?=
 =?utf-8?B?TTJPdmU3TnBPMGhsVXR6eVZENzlpbTUyRHNyUE5lME45TGJQVnppUlNMMmwv?=
 =?utf-8?B?ZXhwS3pib3RxWjg4SVVQT2laQzVLMkR0cDhrK05LSUdoa0JSZUN0dndFSXg3?=
 =?utf-8?B?MW9pWng2R1RNdnJleUVlOW5nZ0JPRTFMeVpYditzcTdHdURTeTVNNEdlQS83?=
 =?utf-8?B?cDdBU1hGbGtZM0ZXK2Y1U3h0WHdEM1VaY1RkRzZOcVBDRUdwV2tjR2J2UlVN?=
 =?utf-8?B?WU14UVJBZGdDZmpmVWN6aDR3Q2liOURPRmF5YjFWY2pGaDZPTVl4Z0pZT09Q?=
 =?utf-8?B?TWRYVUhsTTZ1aFNSKzNmSDFFT1V6ZnJVWU1tYlR0SU9GRnoxWHpZL0pMYWpZ?=
 =?utf-8?B?cGJta2xhdlI1KzZ6UVpqekQyajYvK1dWVTFuWXk4ZlIxM2cvLzBLWndaTGly?=
 =?utf-8?B?UHpoZ0NvTzhmSDhacVJJbnZta0o1TUUzZS9KeUJETXRaL1VFVzMwU2FJc0FR?=
 =?utf-8?B?YTlmQkxXeEMzVE1XQ3pTTFZXU213ZzJ1bjlMYVhEL2t6OFRwTjJkZ3FmaE1p?=
 =?utf-8?B?ZWdkVWFydksybnVzaGRCTStpaFRkWXRQTk5TMWVGTE1EbktqU1U1RW1YUWc4?=
 =?utf-8?B?SktDUUp1VzBqUWIwWmtFVmR5R1ltSjFpU05Hb3ZWTGVPcUJFRFJwVnFLbU9s?=
 =?utf-8?B?cWtDTGdPZkFCNFJUckoyVTlIamwzZ2hLd2k0Ym1zUFFTWi9HZFJodG1JSzJL?=
 =?utf-8?B?RzBMSytjVW8rKzU1OVk3UU5PWm9wWk02aldZN250ZVdqNEQwUWhmQ0pucm9k?=
 =?utf-8?B?MW1GcTJ2NGFETkhvSnRLTzBCR01Gc2dTYVRUdE1ZdXl6dVBPMng2SmNaV3hZ?=
 =?utf-8?B?YnN0Y1pwTzBaQVdvOWsvaUJiWCs4c1JSWUVoejBNWFMyNTBRQ3Z1WUdCeVQv?=
 =?utf-8?B?WGl4cWRicm1XUEVaUFZhdFM2K2ZVOCtCK3pRN3RSN09YMDRHcTVvZTFNQktT?=
 =?utf-8?B?U1NiZ1pCK2VyQy9aSFhld1pqVkJWaXg2Rlc0RFFXNHBZMm9nckFXVUsvMTZI?=
 =?utf-8?B?NHZOdFgxaCtZRENVVVBiSFB2NDl6RnNhZmZBTXRWckFIbVZTSm9Fd0dPZUZ1?=
 =?utf-8?B?eDRuRFloTlJLU2UvcDdDNWcySS9wLzRjcXJBS1gzWG1OU3QzbDJQTFNtZ05l?=
 =?utf-8?B?d2kwOFNQNjdrNDNwUXBzMjFDWjVxS3dZckFTVlFIbFlVc1EzbXgyTmFhZWJ4?=
 =?utf-8?B?SzBnWnlneDZlQ21PU2EzWThZNXhiOHU0OHhzSGhDYTR0aVZ6ZFBxbmV4Q1ZT?=
 =?utf-8?B?dm9qRkxIZXhDTW1XSGlodzBsYW9EWXVQNEI4TjQ1blpwSlMwaTloQ3dWb1k1?=
 =?utf-8?B?V0hnaHFldm9CU2l0MXFpMXllTy93VW02NjRmK1ZUQnVrSTNpWndiWU8rSUgz?=
 =?utf-8?B?T1dNbTl5YkZTdWttV3ZtSktvTFpJNG1PZEJtZlVhTWJyaDNqRkNGMytUQ1BX?=
 =?utf-8?B?dTlkU1prM0lsZjdKL3VrVjFGY3JXano0dXREY01Pc3I5QlgwamdxMzFqVTFs?=
 =?utf-8?B?R0dnUDlBY01DVkFsblpiUW8zNTVueFRrL2JpRFlWSnhVRDV1TFppdHJvSFho?=
 =?utf-8?B?RHlWNGo3U2R5NkVPZTV5V1hIWExmZGhTQzJzeXY4THRpWEtqK1BkdzNwN1o0?=
 =?utf-8?B?eDBjb3drY29RbzZtUFpRYklUVHp4Nzd3bGltTDd0eHRTWHlGZFc5WVNDdWFH?=
 =?utf-8?B?Y3gwTEpXK2JhT0tZRzJmSEYrcC9ubTVVRmcwQi9yejdnbmMvQWJGMnB6Y0s1?=
 =?utf-8?B?YW9QTUJFZmE4anQ2bkNGMHpZQWVGbFRCVEJBUVNwRHVTamJ4TStnYmtaYURO?=
 =?utf-8?B?QWR5Yk1ndkpqbjRJMzE0RW9QcFJxendaSE9MNE1qOHQ5d292WEZyU3NFV1c1?=
 =?utf-8?B?R3J3aXZSQlFLakFaN0t5TWMxSE44MnZyenhYc1ZPTFhERGZlVk5zSElhKzd6?=
 =?utf-8?Q?yvki4M7aRg6k5GaY=3D?=
X-Exchange-RoutingPolicyChecked: Uh4sXpzfIxD2Uq54RN5QQw4M6xg/bnzOH42xM1th6wbHwq0liY6jtLEZpDPenCjgzKrdLAuwjt5XN17Sby0oC/4iTienMB6JyXal/GC6wpBdqwTIUxfVVMtbL+Aeh6G92yPSH4waJmc5beA+OHi3oRFrrBfGCyBE5ZUlnPAXpWDQSx9+zs0kfx5d8wKUwtxaOPUUC2JQkcuc35kRtBg3VTzXh3NEvolTBXdNhz2gPFfOoCoabK0T4Pe1FEYnprxLiE/E9VEuLX1NTlI5kQr+nG+edvSWhbDTQQax3zmWIw5wIn4BYvbusP33glar5U+rwnA7A1a1jCX+aKYRJ99ang==
X-MS-Exchange-CrossTenant-Network-Message-Id: f93376ff-0838-48df-45d3-08df5b737ca0
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:52:48.1252 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7fxZ9CzRY8GGWINuyPO8xByifPwrUphChplZun1l6bdxqnEn2hmzcy/jKe+XoGC0yvuZiTmIhh3qGdkuM/Ra0ihkQc3CY58sXZt7B/iOSz4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB4838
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mhonap@nvidia.com <mhonap@nvidia.com> wrote on pon [2026-gru-14 00:25:56 +0530]:
> From: Manish Honap <mhonap@nvidia.com>
> 
> vfio-cxl will add the HDM decoder registers of a CXL device as a
> second excluded range of a BAR.
> 
> Keep a sorted list of excluded ranges for each standard BAR, built in
> vfio_pci_core_init_dev() and freed in vfio_pci_core_release_dev(). The
> lists do not change while the device is registered, so readers do not
> take a lock; a range added after registration gets -EBUSY and a
> warning. An empty or overlapping range, or one past the end of the
> BAR, gets -EINVAL.
> 
> Decode the MSI-X table location once, in vfio_pci_core_init_dev(),
> instead of at each open, and put the table on the list of its BAR,
> clipped to the BAR. A config read that fails or returns all ones fails
> the init with -EIO. A table whose BIR or offset is outside the standard
> BARs gets a warning, and vfio-pci does not add a range for it.
> excluded_ranges[] covers only the standard BARs. The ROM BAR keeps its
> list on the stack, because its excluded range starts at the end of the
> ROM image, which pci_map_rom() finds in the ROM headers on each call.
> 
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_core.c | 146 +++++++++++++++++++++++++++----
>  drivers/vfio/pci/vfio_pci_rdwr.c |  16 ++--
>  include/linux/vfio_pci_core.h    |   2 +
>  3 files changed, 137 insertions(+), 27 deletions(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
> index 92887de0c83c..79def4c7b253 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c
> @@ -580,7 +580,6 @@ int vfio_pci_core_enable(struct vfio_pci_core_device *vdev)
>  	struct pci_dev *pdev = vdev->pdev;
>  	int ret;
>  	u16 cmd;
> -	u8 msix_pos;
>  
>  	if (!vdev->disable_idle_d3) {
>  		ret = pm_runtime_resume_and_get(&pdev->dev);
> @@ -629,22 +628,7 @@ int vfio_pci_core_enable(struct vfio_pci_core_device *vdev)
>  	if (ret)
>  		goto out_free_zdev;
>  
> -	msix_pos = pdev->msix_cap;
> -	if (msix_pos) {
> -		u16 flags;
> -		u32 table;
> -
> -		pci_read_config_word(pdev, msix_pos + PCI_MSIX_FLAGS, &flags);
> -		pci_read_config_dword(pdev, msix_pos + PCI_MSIX_TABLE, &table);
> -
> -		vdev->msix_bar = table & PCI_MSIX_TABLE_BIR;
> -		vdev->msix_offset = table & PCI_MSIX_TABLE_OFFSET;
> -		vdev->msix_size = ((flags & PCI_MSIX_FLAGS_QSIZE) + 1) * 16;
> -		vdev->has_dyn_msix = pci_msix_can_alloc_dyn(pdev);
> -	} else {
> -		vdev->msix_bar = 0xFF;
> -		vdev->has_dyn_msix = false;
> -	}
> +	vdev->has_dyn_msix = pdev->msix_cap && pci_msix_can_alloc_dyn(pdev);
>  
>  	if (!vfio_vga_disabled(vdev) && vfio_pci_is_vga(pdev))
>  		vdev->has_vga = true;
> @@ -2165,6 +2149,127 @@ static void vfio_pci_vga_uninit(struct vfio_pci_core_device *vdev)
>  					      VGA_RSRC_LEGACY_MEM);
>  }
>  
> +/**
> + * vfio_pci_core_add_excluded_range() - Exclude a BAR sub-range from read and write
> + * @vdev: vfio PCI device
> + * @bar: BAR index, below PCI_STD_NUM_BARS
> + * @start: offset of the range in @bar
> + * @size: length of the range in bytes
> + * @flags: VFIO_PCI_EXCLUDE_* accesses the range is excluded from
> + *
> + * Ranges on the BAR do not overlap and are contained within the BAR.
> + *
> + * Return: 0, -EINVAL for an invalid or overlapping range, -EBUSY once the
> + * device is registered with vfio, or -ENOMEM.
> + */
> +static int vfio_pci_core_add_excluded_range(struct vfio_pci_core_device *vdev,
> +					    u8 bar, u64 start, u64 size,
> +					    u32 flags)

Fine as static while MSI-X is the only user. My follow-up exports it
for variant drivers, to be called between vfio_pci_core_init_dev() and
vfio_pci_core_register_device(). The -EBUSY check below fits that well.

> +{
> +	const u32 valid = VFIO_PCI_EXCLUDE_READ | VFIO_PCI_EXCLUDE_WRITE;
> +	struct vfio_pci_excluded_range *x, *pos;
> +	struct list_head *next;
> +	struct range r, bar_range;
> +	u64 bar_len, end;
> +
> +	if (WARN_ON_ONCE(vfio_device_try_get_registration(&vdev->vdev))) {
> +		vfio_device_put_registration(&vdev->vdev);
> +		return -EBUSY;
> +	}
> +
> +	if (bar >= PCI_STD_NUM_BARS || !flags || (flags & ~valid))
> +		return -EINVAL;
> +
> +	bar_len = pci_resource_len(vdev->pdev, bar);
> +	if (!bar_len)
> +		return -EINVAL;
> +
> +	bar_range = DEFINE_RANGE(0, bar_len - 1);
> +
> +	if (!size || check_add_overflow(start, size - 1, &end))
> +		return -EINVAL;
> +	r = DEFINE_RANGE(start, end);
> +
> +	if (!range_contains(&bar_range, &r))
> +		return -EINVAL;
> +
> +	next = &vdev->excluded_ranges[bar];
> +	list_for_each_entry(pos, &vdev->excluded_ranges[bar], entry) {
> +		if (range_overlaps(&pos->range, &r))
> +			return -EINVAL;
> +		if (pos->range.start > start) {
> +			next = &pos->entry;
> +			break;
> +		}
> +	}
> +
> +	x = kmalloc_obj(*x);
> +	if (!x)
> +		return -ENOMEM;
> +
> +	x->range = r;
> +	x->flags = flags;
> +	list_add_tail(&x->entry, next);
> +
> +	return 0;
> +}
> +
> +static void vfio_pci_free_excluded_ranges(struct vfio_pci_core_device *vdev)
> +{
> +	struct vfio_pci_excluded_range *x, *tmp;
> +
> +	for (int bar = 0; bar < PCI_STD_NUM_BARS; bar++) {
> +		list_for_each_entry_safe(x, tmp, &vdev->excluded_ranges[bar],
> +					 entry) {
> +			list_del(&x->entry);
> +			kfree(x);
> +		}
> +	}
> +}
> +
> +static int vfio_pci_exclude_msix_table(struct vfio_pci_core_device *vdev)
> +{
> +	struct pci_dev *pdev = vdev->pdev;
> +	u64 offset, size, bar_len;
> +	u32 table;
> +	u16 flags;
> +	u8 bir;
> +
> +	vdev->msix_bar = 0xFF;
> +	if (!pdev->msix_cap)
> +		return 0;
> +
> +	if (pci_read_config_word(pdev, pdev->msix_cap + PCI_MSIX_FLAGS, &flags) ||
> +	    pci_read_config_dword(pdev, pdev->msix_cap + PCI_MSIX_TABLE, &table) ||
> +	    PCI_POSSIBLE_ERROR(flags) || PCI_POSSIBLE_ERROR(table))
> +		return -EIO;
> +
> +	bir = table & PCI_MSIX_TABLE_BIR;
> +	offset = table & PCI_MSIX_TABLE_OFFSET;
> +	size = ((flags & PCI_MSIX_FLAGS_QSIZE) + 1) * 16;
> +	vdev->msix_bar = bir;
> +	vdev->msix_offset = offset;
> +	vdev->msix_size = size;
> +
> +	if (bir >= PCI_STD_NUM_BARS ||
> +	    offset >= pci_resource_len(pdev, bir)) {
> +		pci_warn(pdev, "Invalid MSI-X table location (BIR %u, offset %#llx)\n",
> +			 bir, offset);
> +		return 0;
> +	}
> +
> +	/*
> +	 * Keep the MSI-X excluded range within the BAR, so that an MSI-X
> +	 * table that overhangs the BAR does not fail device init.
> +	 */
> +	bar_len = pci_resource_len(pdev, bir);
> +	size = min(size, bar_len - offset);
> +
> +	return vfio_pci_core_add_excluded_range(vdev, bir, offset, size,
> +						VFIO_PCI_EXCLUDE_READ |
> +						VFIO_PCI_EXCLUDE_WRITE);
> +}
> +
>  int vfio_pci_core_init_dev(struct vfio_device *core_vdev)
>  {
>  	struct vfio_pci_core_device *vdev =
> @@ -2185,6 +2290,12 @@ int vfio_pci_core_init_dev(struct vfio_device *core_vdev)
>  	INIT_LIST_HEAD(&vdev->dmabufs);
>  	init_rwsem(&vdev->memory_lock);
>  	xa_init(&vdev->ctx);
> +	for (int bar = 0; bar < PCI_STD_NUM_BARS; bar++)
> +		INIT_LIST_HEAD(&vdev->excluded_ranges[bar]);
> +
> +	ret = vfio_pci_exclude_msix_table(vdev);
> +	if (ret)
> +		goto err_destroy;
>  
>  	return 0;
>  
> @@ -2200,6 +2311,7 @@ void vfio_pci_core_release_dev(struct vfio_device *core_vdev)
>  	struct vfio_pci_core_device *vdev =
>  		container_of(core_vdev, struct vfio_pci_core_device, vdev);
>  
> +	vfio_pci_free_excluded_ranges(vdev);
>  	mutex_destroy(&vdev->igate);
>  	mutex_destroy(&vdev->ioeventfds_lock);
>  	kfree(vdev->region);
> diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
> index ea014e981d1f..1cd91cd00daf 100644
> --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> @@ -249,7 +249,8 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  	struct vfio_pci_excluded_range x = {
>  		.flags = VFIO_PCI_EXCLUDE_READ | VFIO_PCI_EXCLUDE_WRITE,
>  	};
> -	LIST_HEAD(excluded);
> +	LIST_HEAD(rom_excluded);
> +	struct list_head *excluded;
>  	resource_size_t end;
>  	void __iomem *io;
>  	struct resource *res = &vdev->pdev->resource[bar];
> @@ -286,7 +287,7 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  			return -ENOMEM;
>  		if (rom_start < end) {
>  			x.range = DEFINE_RANGE(rom_start, end - 1);
> -			list_add(&x.entry, &excluded);
> +			list_add(&x.entry, &rom_excluded);
>  		}
>  
>  		/*
> @@ -298,23 +299,18 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  		 * worked reliably for years before qword access is enabled.
>  		 */
>  		max_width = VFIO_PCI_IO_WIDTH_4;
> +		excluded = &rom_excluded;
>  	} else {
>  		io = vfio_pci_core_get_iomap(vdev, bar);
>  		if (IS_ERR(io)) {
>  			done = PTR_ERR(io);
>  			goto out;
>  		}
> -
> -		if (bar == vdev->msix_bar) {
> -			x.range = DEFINE_RANGE(vdev->msix_offset,
> -					       vdev->msix_offset +
> -					       vdev->msix_size - 1);
> -			list_add(&x.entry, &excluded);
> -		}
> +		excluded = &vdev->excluded_ranges[bar];
>  	}
>  
>  	done = vfio_pci_core_do_io_rw(vdev, res->flags & IORESOURCE_MEM, io, buf, pos,
> -				      count, &excluded, iswrite, max_width);
> +				      count, excluded, iswrite, max_width);
>  
>  	if (done >= 0)
>  		*ppos += done;
> diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
> index c13d3e5ef6b1..d8e6dd6c6a2c 100644
> --- a/include/linux/vfio_pci_core.h
> +++ b/include/linux/vfio_pci_core.h
> @@ -152,6 +152,8 @@ struct vfio_pci_core_device {
>  	struct notifier_block	nb;
>  	struct rw_semaphore	memory_lock;
>  	struct list_head	dmabufs;
> +	/* Set before registration and freed at release: readers take no lock */
> +	struct list_head	excluded_ranges[PCI_STD_NUM_BARS];
>  };
>  
>  #define VFIO_PCI_EXCLUDE_READ	BIT(0)


Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>


> -- 
> 2.53.0
> 

-- 
