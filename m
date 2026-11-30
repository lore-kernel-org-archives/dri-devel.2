Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED2C4606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 04:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VogVOW3A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37D3610E090;
	Mon, 30 Nov 2026 04:25:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E9A610E090;
 Mon, 30 Nov 2026 04:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796012698; x=1827548698;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Z7roFKIcWrUYYb8tqfqWsruMGo5CzSCW0ihrzknlWHA=;
 b=VogVOW3Akzd47qC+ZetuP0yG/JAueJA54D52FUeeBWaCkmo4NxNrV3Y8
 Kzyki2bl2hEiAcTPcN0OsttryhdZ2oG1GBe/80qeDSqZDhAtE6TbV4K8Y
 dt0JZBTexFg9gNwydlG56BQQ179Pvb5dIA+Lxo9lzyiTTJb7p2/SU7uIz
 xfWnlTtG+x8GDe3zWMcnheHXbfVcztqgX1wx2VBJ8wbirQWFOaTELF+BI
 T4K0Xa+MXJ6rV1KwitbNcUn14c2QtL/3hQVsDof7kawmcpJhzCyMiGU61
 SeYUmyU45tLq7Bi5qIEn7ZELoc6oEDpm2tHNuAsae7VQlOwwUNqGkuOZR g==;
X-CSE-ConnectionGUID: 2D46vqBYQK2yCRx2gXzXiw==
X-CSE-MsgGUID: T8gjFQDRRX2A5a3WhKSQ1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4893864"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4893864"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 20:24:57 -0800
X-CSE-ConnectionGUID: 6SqOtL8IRruFLYamVhzq4g==
X-CSE-MsgGUID: PBbZNfsoRjutI9nX1z47tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4363389"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Nov 2026 20:24:57 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 20:24:56 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 29 Nov 2026 20:24:56 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.28) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 29 Nov 2026 20:24:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vtWzAjdML/d3vJX+YmJbT7BRepLVre+o1Pq2u+mjvbHPl0Kf+8yzPG/dFgcm+djucxLtvNo+h52fLBU9V1GBGQMYAYawtvT3rJYYiZ8DK0l9mUBnBUnd5uTL/mwychsoVBIcWiVCEdCB/WJ8Riq+ThO/3iqH/8pTxKkT5UT+bOG1gagu6wbFKr1Faokt0U45nHRXv0VneUH7MHJvacJcS6nH1Y84PLusH+M6Ul4XClIpDQFMdzfXQhqMjMZNZ9sWqvyDc7C9f7AMgrlWrq+XRgmOMiGLNRpB7KnBrK5UtCyGnWn5p4uI1G0lkb0vD1l6cwqNIdkYPMR4bPeOyT8m8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3J2xse1I29Oo3wh6cXAFc594k7JEOxe1MGPT7SiESho=;
 b=gEHO57qmqMqptVoEXZZD4EG+HTU0JFOOSqRf60WxkFr4G3MXkugxyBk2VD1QUR9iG/TS8IYnCuGEFZ6Ln5YZ3dqEKFhI8qnbsFOG0jXlss78ElrCQ0ajgVWd4Kj6nvKNQ97rgHKPYcw9kBYFjtMDBUCxCid/iSh5Z47ZcRSlcSLvZD8tYpcnzv6AJ5i8fSYMWml93KvGhUmPXfuqr/5CWil308O3DhlNip1pchIE1u7STpRCozwFcZ0gzg9PJfCZPgTLhGGkX3BdURPeMl/tT6Azmlsyr7sHRRo57YtmzEifK7pFEKrbUgJvMzfw23LtlcFv+k5zHdbLjne7LUVVeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 DM4PR11MB8177.namprd11.prod.outlook.com (2603:10b6:8:17e::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 04:24:53 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 04:24:53 +0000
Message-ID: <c5f64cb4-3993-4c6a-9996-1a8987df3f77@intel.com>
Date: Mon, 30 Nov 2026 09:54:47 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/3] drm/ras: Check the node type in node lookups
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Zack McKevitt
 <zachary.mckevitt@oss.qualcomm.com>
References: <20261127181750.806528-5-rodrigo.vivi@intel.com>
 <20261127181750.806528-6-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261127181750.806528-6-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0P287CA0007.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:d9::18) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|DM4PR11MB8177:EE_
X-MS-Office365-Filtering-Correlation-Id: 19ebdcf2-3e21-443c-03f0-08df4e99e160
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009220027099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: zpoAPUCowrHjLLmsEK0mGdtr/+tPIjRwQPAGO858Qof+m7+fmFhSPBqQrmoawLG/nP46Cp0Uw9vcVK+71aUC5b7NJ+zja+3+IH9pcSCXiSOmRWkjy4svE8j2l2fnp5E31+q8nzLmcRL9loYMKULh1kjWW6T3Kvaz9Ce0SstT3CsPisx0zt6AgMlQ9igiuK2wn8KtMIi8cseJn9OVMLXlxX7aQ5hwNY4fGsUAZ+3AZyTjtr4nL6Mlil3ZtPFOVx9RRIF/bNFzIzTYT6eqwdDXCRx2dHpM0Dj5sjZjrZHgOSjGDJmZ9KSZzASUmoQGqgEEtsxxWB37ccHeM0SWLfjhsF6ADeqhJAgPIe+NfuRER7fR8cOEjmR0VlCiBbhMX11m6dPbSWLdCvnrSkdr7/mLUF5LycKjZuD2A0iugxCbQ5n5/o8qwXxUOhfh0ep89ei88RZ9eYe3hIwsEIjbbtjTfqrRSNd1caupuJ+pSq94OaehuzmrnK7ftLEb5Urdbq8xnT5vYzykY762wNq7EFOrucfOVkGcuwo6FWRdWJPgMYyqHvuItW3FKmu8LPYZFlp0pvbmPgW7BOGohI4PzQ61VsnihLWxs//uCSE+q9iTaNJJUbsai1TK0cazlT84bSyCbChsht8fYGB6q2b7vAvPv7QzZxMJJMbpLYX27UmfpmE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009220027099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WUQxSnNYN0FNK0s5WXhNWDBOeW9Ec1V0NEdGdElQRVA3RFlzeC9iMW5TZkoy?=
 =?utf-8?B?RkhjZGQrV3dJVms2WW5pQUVSaDFCT1JpWUdnL0FDeGROTTVpZGl5UWVmdUJh?=
 =?utf-8?B?N1ZGWElmVG0wTkFQK2dkaEN4NDcvMnB1WDNWM0ZsM0Fwd0p3TTdCNDJ3UGV4?=
 =?utf-8?B?OWsvOXF5YzBkRm1VUGRYdnV1VDlXWkIvV0hXOGlFeG5sbWJWUGh4bFpZZTFD?=
 =?utf-8?B?T2NyVWdOczNKOFdDRHBLdjc0RGVtNHhWKzFTeTRnT1hoZDVBMFEvTVVtWWV1?=
 =?utf-8?B?TlhtQWY1M2cwbDI2YUVhVXlzOXZySmIvYmU5cklEeGtiYW4rUmRNek1nT3pt?=
 =?utf-8?B?bFVvZEt0aGNaMDFiZDNMRFQyZjlVWFRkVWluOVFYMkN0ZE5ZRW0vNE1EWWs1?=
 =?utf-8?B?cnNCRWUvWWhSUitxMW0wSDBmN2FkVUprN3dhUCtjdjZqVmp0NUx5M0lZMnVW?=
 =?utf-8?B?bWNKSjJoR2U2VEZDSXpSdUx6MGtLVmVHUkFxZHRqTGJTMU9pQ2c0NTllSFAr?=
 =?utf-8?B?aXdjRnNuOHRKbXlaMXFoTk1YL0tCWlIvRWdzTE9MOVdMcGhhRnAvbU1PSmNM?=
 =?utf-8?B?R29RcCs0OXRaMi85dTBZM1JuTUZ3U3pMMFAvUmszdTBBMi9vTzBTUjFMeEtn?=
 =?utf-8?B?OHNQRzBIZFpxTmI1RC8vbU1JM2x1VlFYWUFrZnNtQmgranRoZFRPelBUc3lI?=
 =?utf-8?B?N01WcWNkejQrVXRSVHQvNFpyWFpuUzZkcDE0ZDk2NUt4RjZOV0hSTHlpT25Z?=
 =?utf-8?B?dWRta3U2cE5jUFFoeEtXV2FJSHUvMldCWlhpUXBXbWZQaWZMWThzc3gxbi9K?=
 =?utf-8?B?VFRqVEhxU2ZYaWlBK2NzZDR4YXVpdmVVOVM0QzNwYkNuWTUzeVhiTlc2LzdQ?=
 =?utf-8?B?RlhNS2crd3ZpVWZXQWxKbitwOWc3WHJnUXVhMTV4bUhUQmJaS2w1Q2xyOGc4?=
 =?utf-8?B?QlBPNHNHcXJlTTZsRVV1SVN5ck9iTDBTZStxUXBKeG1tMkFLNnU2N1JCUW83?=
 =?utf-8?B?R1JCbnc5ZEZ3dXo4STJkTk5wenlxZFdxMjVUVGk4cVdlcHEvajAvZmVZNWYw?=
 =?utf-8?B?dm9RUmx4UVgyMDVxZUZzVVdXOWhtTFdFc0VES1Fwa0hFTmlhUEtUelFxUjhq?=
 =?utf-8?B?dUtWN1FhR1hGR3hzSDZCK1J2RHhQSEtwV2pQNzBpaERCTDRkbi9PZ3hFWFcr?=
 =?utf-8?B?emZzT2NwRVdWRUQ5dndsTVVzVml4c0tPcFNUZ05ObjFSK3E2NkxpT0JPL1E3?=
 =?utf-8?B?ZmdCU253WDNvNTh6Y200UW1yTVM1WEdQL0IzM3RzR0ZxN2tsOElIWjFHdXc3?=
 =?utf-8?B?bnhleFlqc3E4L3NPOTlIdnhvd3NoSXdPalJOaUR1eGlxVmdEZ2xXVFE1MGE5?=
 =?utf-8?B?RWc3c0ZHYmpMQXlHZUhQbjhjQjRwZjVhOXo0ZHZHcmI1bkIzbExRdzlEWU5n?=
 =?utf-8?B?RlJvUzM1R2FqYnJnQzRHNXEvalZmK2dwS0krNXUzT2dlRlFlRTJtTTVIQ3RM?=
 =?utf-8?B?WElDNlR4VjlVbmswM1hzSnc1dWdjMFFmK1l0dzJvQkFWbjJMYm50TU5EWWFN?=
 =?utf-8?B?V2pYOUx1em9EYTlDRlBmS3QycEcweXJTcFhIcU5UV0JRWmxFSWZFdE1IbUto?=
 =?utf-8?B?YnhRbzZ3Q0xFOEJrOG9URHFmV3gyQnRNa3AzVnQxVVY3NjI0YkIvNnJGYlJV?=
 =?utf-8?B?TzcwRWlLcE9YOVlXYytSNXdFSXZCenU1NXNMaHQyczFQaUhWUDBBaVQwWWo2?=
 =?utf-8?B?SEFLR3NPMENsR09xdGcrbWpDZzBhWnlENCs4R3gyL1pRb241MWhhbnlRTzdI?=
 =?utf-8?B?RHh4SlA3UERqcUpteFNpNXg2L1J2d0MxNjEzTkJDZGhTbm5UeEZ2RUNZWS9t?=
 =?utf-8?B?bkZPc0hTeVBWd0crVzBkaEZCTVh5THZJdVZ2M3NzVVdyenFmNlI5bndZMnhL?=
 =?utf-8?B?MWE3Ym1MSEFpVkdFcWRYa2NhTVZHdTkwSWQ2ZU1UV2RFK0liUDVBUTJ2Sjdy?=
 =?utf-8?B?VWhZU2Nram1oRERralNyWXB4NUJnQ0ZSKzRGOTlKMmZXenlaTzQ1R2hPWFFm?=
 =?utf-8?B?bjhYVHJRV2htNUk2QksyTFBQV0x6S0xwbmpNdFlZMnR3WGxLempUWjM4OWRR?=
 =?utf-8?B?Vll0Q2VMSkZINks0VkY1eDF6NVFrNEd5Y2JISHZsbGNpZmFobGs3TldNSjF4?=
 =?utf-8?B?M1JJeUZQYkZMbHZxc05ZT0hoeTZrRkNtbTErNkhaMTFBbURseG9ZamZLcmpK?=
 =?utf-8?B?MmFtNEZJV0RvSWpyYm9vY0tyTEF0MWVhVFV6WnJ4VWRXV0VPdW1RUnlxSERm?=
 =?utf-8?B?ZnJVTGsraVNlOHRFazQvVGRDcjloTGRINUxpTXE5QXpPN3ZGVkk3Zz09?=
X-Exchange-RoutingPolicyChecked: FoxJJSrMCwdilKfW341rhr+JZ9gBDCuRTOGmEnyko6GOJttS/8Xqz3iGo4cPIaXx67IkMa4BnEIOwY9SDox93Uueb2fhIuKdhWK/6xiLQ0GChtuRhpo+mtX158QX2DsADd3HvTT7MXKZZKVYtTRyPFZfOHfUuUZQIipW4yLugQ8WIJiEt5BCWGzm9BABCfwTFPzdKJeSsTJTNWsJb6GtfZMA/rzPW30GJAAYmhfjnRi5FiEB9UN6c17aQDjJ6uDB6Qz1QhRDiXC47s3XTtFLFX4+cx5IHT77ognx5LWXL+7iLFswGeSlKj4cMdetALFcHWdEUSq+tXHuRqaAjEBfJQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 19ebdcf2-3e21-443c-03f0-08df4e99e160
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 04:24:52.9333 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BS5CtGzKgre0tB5eKne48QUMrPxBgTCMRkDIFpefxdjkmHvQBtvqp31yjr/9YFYog9sYtEpcWizT88Gz/lX8Zw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB8177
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 27-11-2026 23:47, Rodrigo Vivi wrote:
> drm_ras_node_get() returns a node of any type. The telemetry handlers
> check the type themselves, but the error-counter ones do not, so an
> error-counter operation on a telemetry node fails with -EOPNOTSUPP or
> walks its empty counter range, instead of reporting -ENOENT.
>
> Pass the expected type to drm_ras_node_get(), so a node of another
> type is not found, and drop the type checks of the telemetry handlers.
>
> Suggested-by: Riana Tauro <riana.tauro@intel.com>
> Acked-by: Zack McKevitt <zachary.mckevitt@oss.qualcomm.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>


Reviewed-by: Riana Tauro <riana.tauro@intel.com>

> ---
>   drivers/gpu/drm/drm_ras.c | 30 ++++++++++++++++--------------
>   1 file changed, 16 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/gpu/drm/drm_ras.c b/drivers/gpu/drm/drm_ras.c
> index 82fcc766b84b..5ae6d0a3b751 100644
> --- a/drivers/gpu/drm/drm_ras.c
> +++ b/drivers/gpu/drm/drm_ras.c
> @@ -169,6 +169,7 @@ static_assert(sizeof(struct drm_ras_ctx) <= NETLINK_CTX_SIZE);
>   /**
>    * drm_ras_node_get() - Look up a RAS node by ID and take a reference
>    * @node_id: ID of the node to look up
> + * @type: Expected type of the node
>    *
>    * Looks the node up in the global xarray and, if found, takes a reference to
>    * it so that it cannot be freed while the caller is using it. The lookup and
> @@ -179,16 +180,19 @@ static_assert(sizeof(struct drm_ras_ctx) <= NETLINK_CTX_SIZE);
>    *
>    * The caller must drop the returned reference with drm_ras_node_put().
>    *
> - * Return: the referenced node, or NULL if no node with @node_id is registered.
> + * Return: the referenced node, or NULL if no node of @type with @node_id is
> + * registered.
>    */
> -static struct drm_ras_node *drm_ras_node_get(u32 node_id)
> +static struct drm_ras_node *drm_ras_node_get(u32 node_id, enum drm_ras_node_type type)
>   {
>   	struct drm_ras_node *node;
>   
>   	xa_lock(&drm_ras_xa);
>   	node = xa_load(&drm_ras_xa, node_id);
> -	if (node)
> +	if (node && node->type == type)
>   		refcount_inc(&node->ref);
> +	else
> +		node = NULL;
>   	xa_unlock(&drm_ras_xa);
>   
>   	return node;
> @@ -412,7 +416,7 @@ static int doit_reply_value(struct genl_info *info, u32 node_id,
>   	u32 value;
>   	int ret;
>   
> -	node = drm_ras_node_get(node_id);
> +	node = drm_ras_node_get(node_id, DRM_RAS_NODE_TYPE_ERROR_COUNTER);
>   	if (!node)
>   		return -ENOENT;
>   
> @@ -461,7 +465,7 @@ static int doit_reply_threshold(struct genl_info *info, u32 node_id, u32 error_i
>   	u32 threshold;
>   	int ret;
>   
> -	node = drm_ras_node_get(node_id);
> +	node = drm_ras_node_get(node_id, DRM_RAS_NODE_TYPE_ERROR_COUNTER);
>   	if (!node)
>   		return -ENOENT;
>   
> @@ -603,7 +607,7 @@ int drm_ras_nl_get_error_counter_dumpit(struct sk_buff *skb,
>   
>   	node_id = nla_get_u32(info->attrs[DRM_RAS_A_ERROR_COUNTER_ATTRS_NODE_ID]);
>   
> -	node = drm_ras_node_get(node_id);
> +	node = drm_ras_node_get(node_id, DRM_RAS_NODE_TYPE_ERROR_COUNTER);
>   	if (!node)
>   		return -ENOENT;
>   
> @@ -699,7 +703,7 @@ int drm_ras_nl_clear_error_counter_doit(struct sk_buff *skb,
>   	node_id = nla_get_u32(info->attrs[DRM_RAS_A_ERROR_COUNTER_ATTRS_NODE_ID]);
>   	error_id = nla_get_u32(info->attrs[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_ID]);
>   
> -	node = drm_ras_node_get(node_id);
> +	node = drm_ras_node_get(node_id, DRM_RAS_NODE_TYPE_ERROR_COUNTER);
>   	if (!node || !node->clear_error_counter) {
>   		drm_ras_node_put(node);
>   		return -ENOENT;
> @@ -770,7 +774,7 @@ int drm_ras_nl_set_error_threshold_doit(struct sk_buff *skb, struct genl_info *i
>   	error_id = nla_get_u32(info->attrs[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_ID]);
>   	threshold = nla_get_u32(info->attrs[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_THRESHOLD]);
>   
> -	node = drm_ras_node_get(node_id);
> +	node = drm_ras_node_get(node_id, DRM_RAS_NODE_TYPE_ERROR_COUNTER);
>   	if (!node)
>   		return -ENOENT;
>   
> @@ -808,10 +812,9 @@ int drm_ras_nl_pre_telemetry(const struct genl_split_ops *ops, struct sk_buff *s
>   		return -EINVAL;
>   
>   	node_id = nla_get_u32(info->attrs[DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID]);
> -	node = drm_ras_node_get(node_id);
> -	if (!node || node->type != DRM_RAS_NODE_TYPE_TELEMETRY) {
> +	node = drm_ras_node_get(node_id, DRM_RAS_NODE_TYPE_TELEMETRY);
> +	if (!node) {
>   		NL_SET_BAD_ATTR(info->extack, info->attrs[DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID]);
> -		drm_ras_node_put(node);
>   		return -ENOENT;
>   	}
>   
> @@ -892,10 +895,9 @@ int drm_ras_nl_telemetry_list_fields_dumpit(struct sk_buff *skb, struct netlink_
>   
>   	node_id = nla_get_u32(info->attrs[DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID]);
>   
> -	node = drm_ras_node_get(node_id);
> -	if (!node || node->type != DRM_RAS_NODE_TYPE_TELEMETRY) {
> +	node = drm_ras_node_get(node_id, DRM_RAS_NODE_TYPE_TELEMETRY);
> +	if (!node) {
>   		NL_SET_BAD_ATTR(info->extack, info->attrs[DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID]);
> -		drm_ras_node_put(node);
>   		return -ENOENT;
>   	}
>   
