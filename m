Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41407606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HSiG0rtU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2CAD10EB00;
	Tue, 22 Dec 2026 10:09:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3568310EB00;
 Tue, 22 Dec 2026 10:09:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797934171; x=1829470171;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=wH3g7r0tBOzrwcHtvHsrXgzmELQgOeOelDkmJXTprh4=;
 b=HSiG0rtUhW7+oTf/NzoXGXc5hi9VxErXr3CVLssb7dIJ7rhALX1UcVab
 Mr8cU5fXDIPXkCN73BNV4IHG+UBSW+jnjtx2MUY3qmN5wz1tFlTAugZnu
 3VlyE6lhkj+2faJDJ7OM7XPTDQlfYab+I3rhsXtYFq6dCJKyXT5V6lcx8
 y1J+KgvEZdh9yWJE5eDnVbwcmGYE8Xz+ZVvNm45YYEfe4OnEAhLOhoS50
 1o5YT3/LDDuCtNA/bki0/QLl1QaLksT0vsGeGD0XZFWpqp5UE93Sp0riv
 A4dabxlyGUcng1WsnO0K+yZqJb68pMZnm3bvdZ7Mdi/BkphNScX49vxOg Q==;
X-CSE-ConnectionGUID: XoZfyTXbRsC3LKpVnEf+Ag==
X-CSE-MsgGUID: 4vzsq0IGRGuO3U1nG/DCIw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6923682"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6923682"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:09:29 -0800
X-CSE-ConnectionGUID: z6IvjaWYTKG5oNaS8cq1nQ==
X-CSE-MsgGUID: eXz3BKaDTk+eBqZ1T+iCPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19254136"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:09:28 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:09:27 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 02:09:27 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.32)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:09:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KqkJwWvNnxKll7IXqO5Mgq/N9hzgFDPKDtSbczm8w1Gq/Mc70T1admfdKYyaWrfWXc8MzfG0hJnaIe+QD3mbSA+2xzWshsgikSRDvJH5yjPjU0VU885KyQjU2p71+t9lS4REPZJR1e9REN/yYeNswZpT5XdG3TfhClZJipGw89S38bXvU+bnvJFooUDTlu2NF0g+8KLJa7jlrAU8G/N91I7S79OxQJzdD+35TFkPRQWHno7Em469JWKQL9EN/FQRKc49oKBVCOKpLGVqekkoqT1OGnRp3UCHULF6LU7tyMXVEoHkAWFz0AlI4YIC+alJzzgsSVdi4bAjLUR3FO0Xrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wH3g7r0tBOzrwcHtvHsrXgzmELQgOeOelDkmJXTprh4=;
 b=U+tlIATtbw8sO7tbO0nysHpezvirNm/Dp6jRpqE1Q7NmpBnw26+qTbTEF9cwq9+H9o6fDrl6bucw+DkgJ2WMqyf1ZLFZ+utt8bjSYt1g6Ffm7V8lthVoMokYt+hWxIQG06LOpajIelGiGPIXhPs+VahIkcR1Q5IheYjU87OpuDUcGce+Ce+Vrd/u996LxUvIGanfymd22dPvff7tTJfX2YV/hEdil7GC/nZI8LL1xfLXVVpPOosYGQIU2DvexToYNyAZp3KGRJ24DrnocP0o11RuP9LeaNFLcZfnqSJXlAAmT0jC77X5+b3IF4WGFebAe8tmHAICEfzVxASDDQtgSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH3PPF67C992ECC.namprd11.prod.outlook.com
 (2603:10b6:518:1::d28) by DM4PR11MB8202.namprd11.prod.outlook.com
 (2603:10b6:8:18b::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 10:09:24 +0000
Received: from PH3PPF67C992ECC.namprd11.prod.outlook.com
 ([fe80::a673:e02e:5d92:5ee9]) by PH3PPF67C992ECC.namprd11.prod.outlook.com
 ([fe80::a673:e02e:5d92:5ee9%8]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 10:09:24 +0000
Message-ID: <2a95daca-f064-4a72-912c-822a8912c65f@intel.com>
Date: Tue, 22 Dec 2026 15:39:12 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/xe/svm: Wait for unbind fence before unmapping
 pages
To: Li Sheng <wirsbf@gmail.com>, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 "Rodrigo Vivi" <rodrigo.vivi@intel.com>
CC: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
References: <20261222095349.2614445-1-wirsbf@gmail.com>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <20261222095349.2614445-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0022.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:b8::7) To DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PPF67C992ECC:EE_|DM4PR11MB8202:EE_
X-MS-Office365-Filtering-Correlation-Id: c634a587-96c6-4a82-98cc-08df6013a66e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info: WjLqDtui44dvQ1+2h2TZhc7TbQJZvtS1737EfiHDc/gHLmOWqrje5xiVNFEiJ0pESka9nh9fx22gnDg9CKiS/rP5l9qylUPvawRyeY73po0JMOy1zDrqy9ic9B8cgdTYmEt7EhQYReWNnlzA8XusXw/TtfEjqBOH3E5iTXsIFWuxnCHu85501czp1oScuW8GG2MaVEECEjL61BMvQZmfeH1fvpjfqxbOGyS3PfgcFVl7VQyy9J/lJg97ldm2A3mDI/74yCbSTdb8UPCB3zf8mkYjQgqftLSikUkGswPKyAYOb3FMyOAmPKcX6ubUI5MC9RbY3ZZjBJCM6KD95rDsRr+YYRfuJ0TLItaKUWutLas2Jur80t1E5W4Mx1R3EG59HG5XRsAjM3n7PAgrK2u47dWGnmACBK9pWg+0a5tvkt/oPLWmH5eeAWE8+PJK+j3jYZ34yJS2r5LpH7hS5vPYjwcC9q0OIxdIc26g4KPXFYslrFUeEebypbCQtM7X8GqfXV3Lxul5RtyhXNvaHxU2K+ym3WQ5XbZir6SolBh8z4UeA4JFCj05gxjcrEi1YUgF8N4KxuQ2vzQsKwl/8OWjeFSBJfOWBT0R/zbyBwfszBE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH3PPF67C992ECC.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Sng0aDBiYk1OcU9QMmZJRXpNa0F3c3lCaTN4ekwvV3ZLanpZdTZ2Vm1laTFZ?=
 =?utf-8?B?VGZxbjZLd2duVGlEM29CZXg3dFJRVVBxWXBzUTJYNXJJay9ZWXZ0VGNidXFJ?=
 =?utf-8?B?SGlOZ05PWk9FenhSQ25WWmdHUnJBZnNHN212QWorNlF2MGFWb1YvMXNXUnFM?=
 =?utf-8?B?dHloT0RFY3VWUWs1aDFOSDZ2dnJCbGJPNzF2WjBBdnNsYnQ0NEdvbzMybUEx?=
 =?utf-8?B?S3JJRVJxRXJZVFc3S1M1YXIrdTRDZFJnVDFsTzhGWUNXbC8rallQM1F2UVFt?=
 =?utf-8?B?Z1Zac3FmMWxsbmpZWDR3Wjg3eUJXRFlRclp4N2hLMFhHY25ROWNObkFsVWli?=
 =?utf-8?B?eENlSTBrK2J6MHFFL1lOS2h1YVBxc2VhR3Y1aG5LZEhtRDBkRjh5TXdhMzZn?=
 =?utf-8?B?elVveWdlRFlKV090T0NZcndaNFBkZ1AxZmgwaFlwZDlFN2srZURuSmdWOStW?=
 =?utf-8?B?dGxZQ1J5RVBKalhrbHI0VjZ3dTV2TjNpeEJvem1kM0lhRlYwUjg5NjdwRndN?=
 =?utf-8?B?ekIrbUVqOTlVYW9kUWNpbDlGN3N5bzM0TjU3Zml0SlpIdW5EcmJOSTQ1aTdB?=
 =?utf-8?B?UWZOeGVQQXRDenlPa0pPd2FBQmRsU2VWaElDVnFmZlUybXVMbUpXcVVvSzlI?=
 =?utf-8?B?ckNCVkVXRlR6eWpIYjNJUnY2SWFhN3lCdGJDY1RYa3o2OUx3UllmVnZnM1NN?=
 =?utf-8?B?Q01IQmlCRzdUL3ZKSXRidmhwQ0RzWFBramQ0NVA2MTYrSlJxZVpiNGFqRHVG?=
 =?utf-8?B?VFYwazJWZ1pZQmt0UmVFWEdpYWlUbG9iTTIyWWFlLy9NRUpYVXlrS28rVG5o?=
 =?utf-8?B?emV2aVRUVFR4cGY2cHphaUlKZmh4a0IzQURoSXlSQmVWa1RCVVpWU21VZTJW?=
 =?utf-8?B?QSt5a3dMY1l3SktXeVQ3bUI4dVpsUk9aYjRTQXVQc0xhYi8zQjZsRUNoaVgr?=
 =?utf-8?B?emw1WldBNjh1MUJqSEdmUi9IN1BYMzFQSDVkajRSRjRKZmE1cTUyaytRS3VH?=
 =?utf-8?B?M3lOVUlqTThROGhZZjhlb0N3VkJPMllPUnVMUGsxclNSMzcrT3FuRDRuczhX?=
 =?utf-8?B?YkdoVnZ5ZW54ZGo2aGlYa1d5aU9pK3NCMkJvZDVzTm5wb2tveXJUdFBTNmsv?=
 =?utf-8?B?ZFQxQUY5cjVNMkIvaXRvdkRqdUVNeXpTQU4vNmNMWkxOMjhlTmRzR0xobkYz?=
 =?utf-8?B?R0NvcEVNbm9xdE5sYXhsa3JiZFZvaUplb0E0NjgrYTlMcUdrNGt0SGtaLzMr?=
 =?utf-8?B?cnFuYS9GR0t0OGRsWVQwdlJ2RTFWSGFpcVROUjRubmFRSjRYREw4MmJIT2oz?=
 =?utf-8?B?cU55dEtXblB5OFl5T1B6NEZpNnlEOSt4UHFkNzR3UDFnYklocDFPSEpPNjBh?=
 =?utf-8?B?NXhUajdSUDcza2R1Z09UOWsxRzNxSDVMTUlKV1N3UC8zNk9vemcwL0Z4UHhn?=
 =?utf-8?B?Q3k1Z2Q5Q0tJSjUyRTQ1bUZER3pFaFMvL3pwOWxxOXF1K3B0NldrMHlMQTBM?=
 =?utf-8?B?b2xieVQxVDNTNEZsLzM1SmJVSXQ1ellvamw1VEhqejdWWlROZEVmbGxUV2tm?=
 =?utf-8?B?OGFRWVVURC84Sko4bDdjWE5EbnNNOVhzNEgyQVZUc2pQR2JvMng5T2JFbFo3?=
 =?utf-8?B?eDBob0pYZWZrWFUrVUMxemZwRWRQMU9oSW9QbWUxZFQ1MDkrQTRBWUNISmxH?=
 =?utf-8?B?RTc2U1lZdWNLclR3c2RWalhUcnU0ZE5wa1hvZ2dpaDZPZWh1ajcrZVFaek9K?=
 =?utf-8?B?MkpGL2NyTGsxZ3pmekdxODJ0eU54VDlBS2x4YXBibDlxZUMyc0d1bGh2VlUx?=
 =?utf-8?B?QXVIT2lLU3JUUllXZlA1MW4yVThxVUpEMlZOVmErZkdsZDNSR3lweS9NeUhj?=
 =?utf-8?B?d1FBWVBSSUczWEphZmRGTytLZHVZVGphMTUxb2dNU2J2cmJMeVJjS1ZxMlNx?=
 =?utf-8?B?U3dMOTZ6Zm9nVzY4SFAxaUVvN2ZrYUxHUkU0UVVQYVNFVENjK29BZWhUWis4?=
 =?utf-8?B?cTd4ZStWbElUSk91T1RVcXpxTG9NSEszYXkraUNxZE1LYitEbjhVQUp6WjlM?=
 =?utf-8?B?L2ZTdHk4bWpkQjkzWExacWM5WG1BU1ZIK1FzYWdsbEhYR0s3TFAwaDh4UmNO?=
 =?utf-8?B?eUVHWVc0Y001Vjl0aWhsRkpSWDVwMm9sWENrQzB0akM5bCs1NDByZUJWTThw?=
 =?utf-8?B?L3orMTY1UkU4cTBYWlFtOWZMTGUwSEZucUdEQnk0L1IyR3dqV2MzR21yTGhN?=
 =?utf-8?B?NG1jTG5lbHE4alJ3VzB4UEF2ZkVvUy9HMmM1MFJ3TGQ5WC82dUd1bURQVzJF?=
 =?utf-8?B?TWM5ZGpYdUI3bjYwM1BBd3BzbStxR3VRZzFvd3l0VUNwMDZ5Wmw5R3h4T2lF?=
 =?utf-8?Q?ODVHYeQUNcwguTsc=3D?=
X-Exchange-RoutingPolicyChecked: njl6cXyHbs2AvXL46N8i7a0CNfSOURVpJNCnj3SVJakpkhpXTHmDASaOK5dKx/tOAXGjMX7VjAlT7mByNSgU2H0rX9QmHsnh09Bj3JBX3kyrlbKmnzh3XbDtZUysUrtice9+aKUGVtXRexKlKZOxaWkSIoB9D4OEH0rTekRv7Lg1wEfbmJw+3afobSjHGD59pRoRAZvGeteA/dxqWYOqyfq+ZOW7etYm2vVQqx78Bg5+qX2IsuhtxVSadJ+off2VpavpQTJph7etKhoT+LPZCEKnclIevOrFD7qEz/FteTuNUWsHeH4FGuEvmm0+vw/Fsygxgf2p7va0+Oujay1MFA==
X-MS-Exchange-CrossTenant-Network-Message-Id: c634a587-96c6-4a82-98cc-08df6013a66e
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF691668CDD.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 10:09:24.3892 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2R0LDZf7UYU5+1R5tTG8z9lY/LKAkn55/abwakwSHefxva8LrGbfUMz0G6uHHYQ9v4M/5cmsvvSZ8hjSQ33xxmEQr3PtoaDbBmdN7BzYgE4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB8202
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 22-12-2026 15:23, Li Sheng wrote:
> __xe_svm_garbage_collector() calls xe_vm_range_unbind() and immediately
> drops the returned dma_fence without waiting for it to signal before
> calling drm_gpusvm_unmap_pages().
>
> When __xe_svm_garbage_collector() was only invoked after
> MMU_NOTIFY_UNMAP, xe_svm_invalidate() had already invalidated the GPU
> TLBs and unmapped the pages. However, xe_svm_unmap_address_range() now
> invokes __xe_svm_garbage_collector() directly from the madvise path on
> ranges that still have valid GPU mappings. In that case
> xe_vm_range_unbind() queues asynchronous page table unbind and TLB
> invalidation fences, so dropping the fence allows
> drm_gpusvm_unmap_pages() to tear down and free the IOMMU DMA mappings
> while in-flight GPU accesses may still use them.
>
> Wait for the unbind fence before calling drm_gpusvm_unmap_pages() when
> the range still has active DMA mappings. On the MMU_NOTIFY_UNMAP path,
> xe_svm_invalidate() has already cleared has_dma_mapping, so skipping
> the wait avoids serializing pipelined garbage collection unbinds.
> Because range->lock is held, has_dma_mapping cannot transition from
> false to true here; a concurrent invalidation can only clear it via
> WRITE_ONCE() after completing TLB invalidation.
>
> Fixes: 6ad887f378c8 ("drm/xe: Allow CPU address mirror VMA unbind with gpu bindings for madvise")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
> v1 -> v2:
> - Only wait on the unbind fence when range->pages.flags.has_dma_mapping
>   is set so MMU_NOTIFY_UNMAP garbage collection stays pipelined
>   (Sashiko AI review).
>
> v1: https://lore.kernel.org/dri-devel/20261222092808.2602344-1-wirsbf@gmail.com/
>
> Compile-tested drivers/gpu/drm/xe/xe_svm.o (x86_64 gcc, W=1); not
> tested on Intel Xe hardware.
>
>  drivers/gpu/drm/xe/xe_svm.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index 0a2e2f847..cd73ca603 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c
> @@ -310,6 +310,7 @@ static int __xe_svm_garbage_collector(struct xe_vm *vm,
>  				      struct xe_svm_range *range)
>  {
>  	struct drm_gpusvm_ctx ctx = { .in_notifier = false, };
> +	struct drm_gpusvm_pages_flags flags;
>  	struct dma_fence *fence;
>  
>  	range_debug(range, "GARBAGE COLLECTOR");
> @@ -327,6 +328,10 @@ static int __xe_svm_garbage_collector(struct xe_vm *vm,
>  			drm_gpusvm_range_put(&range->base);
>  			return PTR_ERR(fence);
>  		}
> +		/* Pairs with WRITE_ONCE in drm_gpusvm.c */
> +		flags.__flags = READ_ONCE(range->pages.flags.__flags);
> +		if (flags.has_dma_mapping)
> +			dma_fence_wait(fence, false);

LGTM.

Reviewed-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

>  		dma_fence_put(fence);
>  
>  		drm_gpusvm_unmap_pages(&vm->svm.gpusvm, &range->pages,
>
> base-commit: 4c07419defdb41806bfb8d0d94264ac6e7ac76b9

