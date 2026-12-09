Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07EFC606A330
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZK6ayaQg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D3EB1121D9;
	Wed,  9 Dec 2026 11:59:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D2B71121D9;
 Wed,  9 Dec 2026 11:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796817559; x=1828353559;
 h=content-transfer-encoding:date:message-id:cc:subject:
 from:to:references:in-reply-to:mime-version;
 bh=cE6a2lXLkdA7KvYd2n8jTXA5t0L83J+moeHXiDpQNzE=;
 b=ZK6ayaQg1FqlZP/eiJMYTwnwEJKU+jpsHdZtf4Oi8fGh3YClcEUsbU4t
 GAH8ry6Q96U/5RIgutfTPno5aoK1BrRNrdNEbtJENE45rEjD1/eSpBZeM
 ls70e9CfntHfFemKZhC5H6hTEPTs6qextCInJe4Djv0PrhIAo4UarX1FA
 3acLhr1TAZVxM3CWt/iDnQU/DXOYKC2z17tnziyDmaPuNpOwNy2TCJqJF
 k8EmqhrX+zxnDEiDbZbmHggJ1lkVU+qsVDPpfCqufDu9SUAxn05N0iV4d
 aHFBa7vQ51B6u2Wp9GLWdZct19zRjaslZiUTNXQ7LiPJjvMTo9B3Zd5H8 w==;
X-CSE-ConnectionGUID: fSMlR93HT3iIO5ka9wHlmA==
X-CSE-MsgGUID: M06fZDVgRNSSRjlog8BkFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5700759"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5700759"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:59:19 -0800
X-CSE-ConnectionGUID: zLgaNNLKRGqfN4mGuXO2hg==
X-CSE-MsgGUID: bH7DsT45TfKhbtUn3UP6AA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15646359"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:59:18 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 03:59:17 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 03:59:17 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.19) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 03:59:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pF6118XV6q5j64ZRWMy1+Os4TDyfgqIkn1/9pBqMv9IHXmBbCYmKR0ngaz5RVybJyBjQGkgnVJfqfGgHt8IV8DpI4LgThfCEMOy7DFQEEonf+ygEzIGCHyYMN0be6kbAkTHswwZ2i3oxuL1CVCigxqxoIENzts70BpMaCMqY1YuI1ZutzHSUUFuHJnr4SsUktDarpeRWiQGg40Iiansg4Zf5BFOed9TUuJX172CObA+mwcP3rn96RhJ87bLX5kgJzNAaKa3gFq4K7JvcNxy7QeYnZwnYrRlvwVzf4FZ946lD2ryUCxSZ+dJDKI7y/exTmyFToj3iQFlnUCRg8xE5+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cE6a2lXLkdA7KvYd2n8jTXA5t0L83J+moeHXiDpQNzE=;
 b=L1NnW/T+BANBJLmHV9+3p57zNfq54roTcnoTvbkumayFkeLxPKAeWeqs3JN8+J3lFk3tyAvtaop5+5P5+TRsxSLY/K0ZRBZ04T+cDoXlkLHkDUZMIwFpbFnM3WZ9OzriLc/R8UD7JEJWZCqdB10Xrk9d6R0yI+W9Ez0UPp7ReQAlwx6Da4O1PO1ehNDRWn7cJOwRWHmHXt44QWrakIPG6YVaeN1tmFhylokbW4jlwvqCTFAtTbZm0k6MplSFhdSogpk7tBekTDz5yxgMORkUoLmsY23SlWDKTM3w+CuKTy1c+josCPXycJOE2NVCCAHKii9TuZgBzqa6s5ADcqAzIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by DS0PR11MB799746.namprd11.prod.outlook.com (2603:10b6:8:4ee::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 11:59:10 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 11:59:10 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:59:21 +0100
Message-Id: <DNG6O0FFJX08.4PTIARR7BYES@intel.com>
CC: <dri-devel@lists.freedesktop.org>, Andi Shyti
 <andi.shyti@linux.intel.com>, Janusz Krzysztofik
 <janusz.krzysztofik@linux.intel.com>, Sebastian Brzezinka
 <sebastian.brzezinka@intel.com>, Krzysztof Niemiec
 <krzysztof.niemiec@intel.com>, Daniele Ceraolo Spurio
 <daniele.ceraolospurio@intel.com>, Alan Previn
 <alan.previn.teres.alexis@intel.com>, Umesh Nerlige Ramappa
 <umesh.nerlige.ramappa@intel.com>
Subject: Re: [PATCH v3] drm/i915/gt: Adjust usage of SFC_DONE registers on
 Gen 12
From: "Sebastian Brzezinka" <sebastian.brzezinka@intel.com>
To: Krzysztof Karas <krzysztof.karas@intel.com>,
 <intel-gfx@lists.freedesktop.org>
X-Mailer: aerc 0.22.0
References: <20261202104311.796860-1-krzysztof.karas@intel.com>
In-Reply-To: <20261202104311.796860-1-krzysztof.karas@intel.com>
X-ClientProxiedBy: WA3PEPF0000085E.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::6f4) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|DS0PR11MB799746:EE_
X-MS-Office365-Filtering-Correlation-Id: 271b1b61-a502-48f8-3f9d-08df55ebd5e8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: YVEHp+yDMokhpU93UiFDuZQveMaNI0Fuel85Zx3kai+ytmUz7EAmJEJP/5mNywzJYaA1UyMOtYxU4hJAdzRkN+7cWk6+4oWKC0FBELHm1zwmsB+58/RjUuLy2xk7DyxwbSFSa0BcNzKgFAz+SiYpB+bbCpd36gbpuiV4nBlTFnRUncMPQrKglK3qyFGDq5YNOVSU6aKKgI0UaEXVw4It753R2WOFIiVFuELy9ZRCRzveaCGEms3nv6Pzsiwns/MruUOm3HYec92wBvTC2tbQE6X2RA7wOVwvtRiVwN6MQVqQMEzA0MCQeeqTJEqr+tYrbhHH+GnZGw49IFVmfOoiB2CzFDt1K0/94rrzoDWBSrPERpYaHNdjSlR5lzXhu/qfBOJkYrtm6jIHUldAiqIfFBt0p5q/qjIn3awFxseVv4Gu6XI9sedP+7YQ2y5ojIJuc5YpVQhfNob8uwYOZ1D4XsFY2P3SV7HYPtr8pKZfX3hzZhDj/21knEUe8iUSI7kQrsR3NVsiU/IABX18WZ1Pu8RcyBNCJGIxYaJKzmHpQba6LJe8+svkWMNSlAeUGYm16ypfJJ09AMP94UbjgQjWwzjsaRv3o5k9i72dhoZ2scw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a0ZtUEkyZlNXM0lKVkNRN2V2dHQ0VzN6WTdjZ202WXV5T0VKOG9qY2YxMlFh?=
 =?utf-8?B?WktDQmovMHBhbG5xWWRqalpnYVpXM2Z2T0Fzamx6dXNBMldtSHBxRVRTWW1u?=
 =?utf-8?B?OExjQWNMalI1Tmlzcy9QODVPeU0wTU8rY3JodVlVVElMV01QNWg2T1NQcEdT?=
 =?utf-8?B?UkJNR2hVdVp6KzVjWlpaMVJ5Snp2a2NVZjdFMmlBWWJOUnhsRUNqRUptbTZ0?=
 =?utf-8?B?bktjcXlNZENwVFg0SGlMN04rNk5QbjV4OGdpOFdUY3Y1clR0LzNENzQ3dlJM?=
 =?utf-8?B?cU1rc3g1VWtxd1VNbUEvR1pEbUpaQmtIWGh2cWh1b0Ewa0VBOFFWV3VDTytz?=
 =?utf-8?B?V21GK3dGRXJ6dGJ4OFl5NFc1NGNmT2MzTmRKTWRHYStqRmllemVmTmNPdURh?=
 =?utf-8?B?bDAvQTM1anZYZ2F4TDQrZzA1TXp1TDRKbmNEdTVhNzVTbExzZnNUV1JGeDRp?=
 =?utf-8?B?eFl5bDF0aFpRTG1JbHNibHJNR0pqZHFBTUxNQjk5YzVNUjRuN0JwTEFCV0N1?=
 =?utf-8?B?TERBb2ZYNmRITDQ4VGY2c0xSdm1sRWVmNlNqSklSd3lUaU5iTUVsblpSSG5z?=
 =?utf-8?B?d003TEhaV25vTCtJRXhINU1Ed0JmOFhwdGhpQzdhN2laUkY2TVZmMU1vNXAr?=
 =?utf-8?B?d2NGZlFIZUxLWFNHOEZOU3grM3M2ekszeVRXZTd4Z0FBdGxFUlBwSlJodG1E?=
 =?utf-8?B?cFBBNzJKRnR0dG9xREhGRnEvR1pEOTZXZmNkNFVjenpNQzIvR29jZXdaNFU2?=
 =?utf-8?B?Z0pkTkt4SlhBbVNaT0FOOUJ6SVRsUFJNcndvVWhzOFdwMzMrMDhKUWU2Mzl1?=
 =?utf-8?B?VW9SOHFseDZJOWtsbE1QN3BjbTJVWHV5N1gxMFFsdFdQeE9PZWhBK1ZXSVo4?=
 =?utf-8?B?S01EZGpLWkY1WVlBa2ZzdGYzR2ZiZHY0ZHJ5Y0FOYlRwNHVXRkE4b25laUs3?=
 =?utf-8?B?Sy9zakd0TzZweXF6SXlqZGplZ2FxRnhiTVdUOGZQaFE2Q01wVEcwcG51RTBn?=
 =?utf-8?B?WDdFUndCUUh1dkZOckxKVVdmKzN1dzBoOGFlWTJzSnFVeHFZRzIzZFBJdHdv?=
 =?utf-8?B?ODBCME5jUEFrRE95Ynhwb0pZZ3FHUy9xbDhHQklTVHZpSVhlQlF3dE9nVjZs?=
 =?utf-8?B?dFJDRTJmYnZ3QjJIVjlPemZGWEFlN3NtWUNZb0FMaXJaNzl5dldXNnArSHJv?=
 =?utf-8?B?YVZGdEtXSHZFb2o5aHFiWitRSm5KSTFSVUlHdUhudEtlYm94N0x0UkJsVXha?=
 =?utf-8?B?SGZ2WnZIQVA0WWdxUkV5L2V4ZW5WZlFwcnhxVHU0dTJxWU5VSTNjNzJuWG1o?=
 =?utf-8?B?ZUgvU3NSODVVb0dNUXBUWGRhVFFWV3hIK2taeVpLRThWd2hibFlySXlKYlln?=
 =?utf-8?B?M3h1V2NTejNodlg3cUU1ZVZRdWM3NUNmanM5eDFNTk5rQS9FVC9LbWZhN2da?=
 =?utf-8?B?c1laVmZNS09QZlFoRy9jclM1MEM4dTJmSTE0VENEb29ZRldoWHQ3aUpYbDFZ?=
 =?utf-8?B?cHFiQ1hoblhHMXJrWVJBbVpOWS8xcWNIbndqa203RVh2MjJ0WmxadnJzQ2lU?=
 =?utf-8?B?TWdwNDd0KzRXYjlIY2lvVGduUU52cmdRak9BVUVxMm5MMklGSUNuOFhjV2pT?=
 =?utf-8?B?RHg5ZGhkcVdhQmlINk45eFg4aWtNZFNDYkhiZEtpelllL1VJUTNqMDUyWGhy?=
 =?utf-8?B?Skw2TnFoSmRwdXgzanhSamZtaHJpUG5PbjRYQWJhc0JCT3psUVJUVmVMaG1I?=
 =?utf-8?B?RlZ4SmtzOFlCY3BLelZuVlBnQVJKTndCOElLbWpiMzc1K3dUYmhYMCtLdUVo?=
 =?utf-8?B?QkY2NzVvbWpMUUZHaEFmL0J3TUJOZHk2VmdET2Via0x3bU9ZZU9XVFNpcnJl?=
 =?utf-8?B?bHcyS0tTTHZYN29xcVU1Skh3dUdYcUZURE43OHpMb3NWZTlQVnVZd29QQXUw?=
 =?utf-8?B?ZUc3d1BEVGpiT0laalB0cnliQW8rKzRYZ2xVUTV3SGtrWXV6azJHSk40Smlt?=
 =?utf-8?B?dmFaOUc4R2h0VDVxMmJWYnZ1ditZeGNTek5DTm9MMnRObk9uUFBMU2FUcW9h?=
 =?utf-8?B?WnJQSUs0T0JsZUh1aG9pSU8wRndNcTVDUVZXVmNabW5WcTBJdnNoU3h6bFBu?=
 =?utf-8?B?d1ZtNVd0dVdQVWdqcHljMUNzTG5GY29TL05iYWl5TG9QaW5ONGJHMy9hTjNT?=
 =?utf-8?B?SEJDQThmTFo2dVAya3BoRlJhbHdGZjROZ0F4MkRxRnR3NGc5bUlJZ25QdVYw?=
 =?utf-8?B?ZzlqQ2dweUNydkVFSUErUlpqWHcyVngyMWFGMHF0U0d3b2JCVCsrOTZSRDMx?=
 =?utf-8?B?MEFFelNFNlFObUJZM2NtVWxwV2xhWTNsbXF2N2Z1QWM1UFBNZHVZYzdwRWY3?=
 =?utf-8?Q?b0jmEDLTD2FU3vdc=3D?=
X-Exchange-RoutingPolicyChecked: nGaXu9Dh/4r4mB4FpBjQpdVmCKVUg1oWQSjBkCUc93y6iZaOvzBVptp4ttbf3b3wVRPG/tCMHUEUiWmG7JRbuAeWQ+Y1krtVHw0+Ffr19H+YY8hWLnWvrfUdUGW+buq2sg3Nxb+SxwYsf9REyE8c5ysLD18PHr6fU97PNiznVxImnswy2dmV0iWdEz6EK1DxCONctKozpkLNCtMx6UCf578AMBJOKtumIExsWt2vcv062Fd+XpzyhmMAPMiZR4TrxzaVPmi6ca1kYsCuT2nswj5vXkYZ2fhFp0iYOEMEPwIzWgk9ZrbghzJdkQGb1aznXkAMHmsQfgwkovzhDCTGSA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 271b1b61-a502-48f8-3f9d-08df55ebd5e8
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:59:10.5393 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cyX9DnxXcw+lOwWwOwrrJwbeuZF5uGRgUh6vm/D8yuKZ6MfREfM+2DPy7G3ApZa/5LWMtSMm2lmOHgvyGJbFbRTDwWknt18Fd61qIw5KWhY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB799746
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

On Wed Dec 2, 2026 at 11:43 AM CET, Krzysztof Karas wrote:
> Initial, empty XE_LPD register list for Video-Enhance class was
> introduced in [1] until [2] filled it out with debug SFC_DONE
> entries, but it was never explained in any of those commits why
> using those registers for VECS class specifically was chosen.
> Furthermore, currently, it is tracked as a regression
> (see Closes tag below).
>
> Currently, gem_exec_capture@capture@vecs0-smem runs report
> partial captures on DG1, DG2 and MTL [3].
> SFC_DONE resides in the VD forcewake domain and is available
> only when the corresponding VCS engine is present (explanation
> from [4]), but XE_LP capture table currently associates these
> registers with VIDEOENHANCE.
>
> Furthermore, GuC firmware supports SFC_DONE registers in error
> capture only for MTL platforms, DG1/DG2/TGL/RKL/ADL are not
> included, which was confirmed with experimentation.
>
> Make a new list of register lists for MTL and use SFC_DONE
> entries only when that platform is detected. MTL media GT has
> only VCS0 and VCS2, so only SFC_DONE[0] and SFC_DONE[1] exist
> there; 0x1ce000-0x1cffff is reserved. For other platforms from
> Gen 12 (TGL/RKL/ADL/DG1/DG2) pass an empty list for VECS class.
>
> [1] commit 24492514ccbd
>     ("drm/i915/guc: Update GuC ADS size for error capture lists")
> [2] commit 8b72c21618de
>     ("drm/i915/guc: Add XE_LP static registers for GuC error capture.")
> [3] https://intel-gfx-ci.01.org/tree/drm-tip/index.html?testfilter=3Digt@=
gem_exec_capture@capture@vecs0-smem
> [4] commit 24d032e2359e
>     ("drm/i915: Only access SFC_DONE when media domain is not fused off")
>
> Fixes: 8b72c21618de ("drm/i915/guc: Add XE_LP static registers for GuC er=
ror capture.")
> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/16904
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
> Cc: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
> Signed-off-by: Krzysztof Karas <krzysztof.karas@intel.com>
> ---
To me it looks good. Let's wait for the GuC folks to confirm.
Reviewed-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>

--
BR
Seba
