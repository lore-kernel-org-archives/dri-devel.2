Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02392606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MaHzfDLT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 535451126A4;
	Wed, 16 Dec 2026 09:54:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D5D8112693;
 Wed, 16 Dec 2026 09:54:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797414854; x=1828950854;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=6cUxIcFqzJcWa9bUJwTJO8QXp0niRek9DhC3FDB9oYc=;
 b=MaHzfDLTLw4MemSQWVp3cZCuzq86bu7AvjcaV+411+zgxSA4Ta32toIy
 24T4XnfxAYhVaSNMr83ciQHZ6q/fl4SUehdGudJrjsMBgT3gBkKymwMfZ
 lUyiK4Z7oEq14XHTA/dK2R4Xoo3HYDwlU/g7oKhIiewzwSA2ClBgX49Zg
 Okxsem0w4yo9KRqh3blU8SPkhs+C9HannVrUiUobv83RRX+bOvlQ7635v
 RXCX7tChmcb6uFq3IZNcUbxnXQZ91px1IBkqZfh/2co4XPpef2cKpYrpZ
 8U5rCnRqzW/NEcG4Ulfr4MCjz/uFCEuz08xwPbtHlDlvJoXAhsNCveg20 w==;
X-CSE-ConnectionGUID: EoePNkpqQ66jOm1K7rC+Ow==
X-CSE-MsgGUID: 1jIwMf9BQgqpGrHTv9t2/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="710403"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="710403"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:54:14 -0800
X-CSE-ConnectionGUID: ul4qLw2pTkW+S0lGHb7WDw==
X-CSE-MsgGUID: XoaCRUwjRcm4y3MFrG6Mjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="19285223"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:54:14 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:54:14 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 01:54:14 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.6) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:54:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lqUCCFoK0xVisEYJEqZW7gEZLtWT/cBtimB9RrSc5ouugk+xSxsoMtC3a6MNbbOUL/4lY1bSVnjf+zEx3x6yWTTYqLE9xcxYBKYbyL/N2ytWZ1fL0EDjS/uVU7OpXy6FrvO7+Mb/NXjjcnEh2fRXlzLy6YHyemcfbHM5OFVTynkTJvCbCItQ38DRUyd0m7IfUWV2RpYEy4oxMQn/K6apsV14OMhl72S4bwdNKKIk7LUMfF+Fn3FrWYDcJOsTsIU6+qqvgPpo5cxlmhPKcZTsbPN7LN1ghTT5Vg+57s/C6VIiwRvd8/ciIUPEKKEjLUJF9jPm8Gsa2YUIx06hEJlq1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9q46Qm/LdKF0TXL15Q2rJL41/SJykP6F06/3CB/Weh4=;
 b=NSPeo0SNnaUkf/MVGf1bponmuMAQbNFpjhfBMWl+GdNuXZYLAU/Dab6UqJBn7BdFv3ff5+kt3jNV9dXEK2GKvApp2ZRp6Ir/ftnDqXP4lLhKZxWrhJkWBBcpLPb3NGvH92TdSBfqD/lPEeQRUL1NMhY5JiFpSfVcBV7AJ7pXINb+sjsBi6mQHDLAVB6en9dlZxiGUOZXGrvTwleSISs79HiPeOaSIIiqUXUHSifTw2weChuBc6XcSsnH2TjCK5Dghhf/CnNGtX+4ahK0RTTQON6JZVMFCUzrLTijBgQMY+Yu2sCcO+f5+tSycca3A7g+0ITqQ+/ZpHWTwoxWe7fjxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by DM4PR11MB7375.namprd11.prod.outlook.com
 (2603:10b6:8:101::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 09:54:11 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 09:54:11 +0000
Date: Wed, 16 Dec 2026 09:54:00 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Krzysztof Niemiec <krzysztof.niemiec@intel.com>
CC: <dri-devel@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, David Airlie
 <airlied@gmail.com>, Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 Janusz Krzysztofik <janusz.krzysztofik@linux.intel.com>, Andi Shyti
 <andi.shyti@linux.intel.com>
Subject: Re: [PATCH v4 2/2] drm/i915: Remove drm_dev_unregister() from the
 error path during i915_driver_register()
Message-ID: <ti5ba5hixgmfgn4au6wuvscitk5mnfv2exdkn7li7gktdcoxfa@2qczag6rf6rg>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <20261104230555.71107-1-krzysztof.niemiec@intel.com>
 <20261104230555.71107-3-krzysztof.niemiec@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261104230555.71107-3-krzysztof.niemiec@intel.com>
X-ClientProxiedBy: WA3PEPF00000864.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::6ee) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|DM4PR11MB7375:EE_
X-MS-Office365-Filtering-Correlation-Id: d3746b07-e4dc-4ef1-b482-08df5b5a88cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261009223027099003|261021123027099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: n3/nX2hIW9klO43+fRQ6WZ9ZnfmPx8SNu32WotYhlh88Tkb5XWIqKT+rwTCNwQF6Ivd4Ed3k/K8MDW8eL+Ni3qoXwCiC+BKPlU8hKYKE9S2yJ0+xcmyhRr1oyD2LESDBR+ygXU/4lRwRL3e0N7PBG+7Jm0wk1DbEgROM4sy89wKYe006qp4HNI50B9BQpzTaDH06w/l6XW4daBiY3MT4ys75xCO39aoh7uebPcaK+8xN51anX6y93DF7mkJwSSBdYzqt4tywo0aAermwnXO8X/XOQ+psmhJCNmwpxmD2U0DtYd8d36oPJb83lJ963+DU1XxAnT0aarZzVgJ2GxOD2uhD8Yw1Jz6FdUIF6xihm3aCTFq5lTlucxSK3YQH45RPH0yojynIc3WJQDXmRFSLcYOU2t5Nd/2xq35VQ7nPt4QKWw1roYCEPdwzaTq/S5elFl/YjgZtDjzb9xRGS1kMFrgG7rftp58pBdMdJuVh6cS2G1p1WWpRRKYfzp0OWMfXGmh4wM2QxyFi/rZXJof5gbknQl23MbgN1jnaZAewO9AfwKYHDclmO/WjCLH3naZfzacvpt8u2aWX6qGmfq29zz42BzwrN+KC3/YWVpPA+iIhw5E72hRknBCTMCrQ7Y0sjLPEIFv8CAxYHSQiocGkWL9A9ZEFQz/m7QTl5T7s14c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eSt5K1Z0ODdrUExqY2tja2E0NTVhdHg3WGhGekFqRUEyN2lpV2FvOGV3ak1H?=
 =?utf-8?B?NXV0ODdzdkIvVjJ2a0VxMHdxUmFHZkZlbEZZeFNzWWNETmhWdE1hWHJiL3V0?=
 =?utf-8?B?WXF2eG0vOEM1NFBvTTZlMC9icGdXMTE2MTZJaEpVdmpWMUxCL3FSejB1RzhX?=
 =?utf-8?B?N3N4eFAzSG94YkhCa3FVZmFzaUpWNEpCcUh3TnpIb2NOZ0NxcmsyL2VvT3F3?=
 =?utf-8?B?RXRWc2JlUEpaZ1QwVmVrTXI2dnRjTGtyNzllWCtmT2V6S3A4eDBSSVRHeW5q?=
 =?utf-8?B?ZG5TNngrOUZvbGkyWThGdTN5bmhuekdkbnhqdG1VbC9uYlZhV09pdUlMbGIv?=
 =?utf-8?B?WXR5YjlWbUc4ZmpydEcyc0tGZWVsSml2MStEN0tucFBzOThkdnl1eWZyS1VW?=
 =?utf-8?B?UDNBd2UyeXNxZ2tNOHpYMFhVMnFzbEd3SHhoU3IwdlpBVUlBR3RacFEzN05B?=
 =?utf-8?B?R1BSNHpaVUtDbzR3WlhGbEo4emtuNGZhU1lEOW1zMS9DWlFLaStKbUhjTmlj?=
 =?utf-8?B?NDA2cjZtVkRmdVpyZEZWZDJRMUMzQlE0V29TTGtlZ0dRdDlkZkdPNmw0azhI?=
 =?utf-8?B?bEpCdlRtWXZyODY4QjRvaEQyOHBQOERXUkRUdEVKQ0dwNXk4MUhJYWVnajNI?=
 =?utf-8?B?d0F1SDAzSGk5Mm9lV0xDenl0TVVzV3BmT3I0Vy9qL09vTWVPaExBWFNZdnIy?=
 =?utf-8?B?QmhyQ3BOV3puRWVrTHcrZ09KaFV5clRKa3BoVG9aeURiRmZCd0E2WmlNekVR?=
 =?utf-8?B?MlE0TmNzekYrblJoeWhRMmM1ck9hL3lDTXBtN0U2WUkxNEphenVka1BtWlpm?=
 =?utf-8?B?QkZGOTN3OUtJanBrZzNQWDl4MDB5NXJoVW02cDJUZ08va04yZjFNVnB2VjBk?=
 =?utf-8?B?elBVc0tHazQ2OE9CQTNVK3NZbzRBeVlQd3d6TkhzYjNRYjhGUnJtMGNZRi9i?=
 =?utf-8?B?SkU1eVJOZUx2L3RoRVdKU2pPT0E2UEJ1ZTNJMWUrRFZKSHU4eEcrVFdmcnZa?=
 =?utf-8?B?SDFXYkZyNlVwaGc2RVkrTzA1L24xM3hqQXp6d1VyamtUaHhKM0JwOExNWGhp?=
 =?utf-8?B?WTRMQXB5UTBPdnIrZDhFYlJNVWhZbVZWelJuMWZCT0h1MEVEMTd3MmV4MGtm?=
 =?utf-8?B?c0RtTUJpM1dxdXBXVDkralhMQ0hnWC9oOUw1WjdWRm9TbFVPekdQVm1YRG51?=
 =?utf-8?B?aUJMcVd1M3haWmRWNnlUb3JSdXNVK3RpcWR0Rms5RUE1MlkwdlcxMGg2TXZk?=
 =?utf-8?B?ek5Sb1ZQY0RoWnBIT09BMzhTREJGYzNGaElVYTVUY1R1UDlwaFJIUE4wcktW?=
 =?utf-8?B?bGNSZm1CNjNmc2R4dHJaN1gwZFdnN2RMMG15R0l6dC8vdXZmb241bUFJWm9T?=
 =?utf-8?B?WUVLMHNkSXZOdTdHK0xJaTRxNmxpRzRaNS9EMW9Ldjh6Rm1BZEVQNVY1bVVW?=
 =?utf-8?B?WU5zUVhGd1QvNFF1NWppN2ZxdmF4ZWNsbjJtajJlTGFVZmNzZGRJOHdGY1Ri?=
 =?utf-8?B?ektXWDNCM2xUbU96NFZBUWtYOEhlMEpFaWx4bnVUbmdUM3FEd2prQVM5b0N1?=
 =?utf-8?B?bHY4TzhpYlpNd05sK2xQTVpKNVdrQXFDbmp2b2hlMkdkeE55VGtoeGhpLzFU?=
 =?utf-8?B?b29QUFdBZGxETWFkdDVTeDdIVytWWmlVR3VQS29BRytyenhBMGZpSGFDWEt0?=
 =?utf-8?B?a0lUL2VvamU3NDRwL2NrQlByYTVMRDRoQ2QrQzAvR283dzM1REV2WU9CaVQ4?=
 =?utf-8?B?ZnNPeUllNEU0L0RmTWRYS0VLQkI4dFZIL2s5T0pVNE5FenpXYWptL1MrRkdz?=
 =?utf-8?B?dUZIdE83TjhYUDhkTk52bFpaOHR1UE5WMFE0ek5jRWR1b2s4ZDMwMVFaN0E4?=
 =?utf-8?B?aFROZTVEMS8wR0lYZCt6MzRlR2dUbDRFV09neTNQY0pRR1FHZ0d0TXYxamF6?=
 =?utf-8?B?VXA5akVYU0M2Ty9ZZlR2bzF1Zk05bFNRQzVscEVoZ3JQM1JkOHQ5UklVOXhz?=
 =?utf-8?B?NFNrMVdzd0FZYlFjb0dxYXM2U0xEQ2F1RzcvYUJNa1o5c2JmdGxoTG02b3RV?=
 =?utf-8?B?dTlSdGI1akhUaWRSdHl4TzNJM2taTzJuRkxpTXV3SzZpL01KNXlyRzJqTVdP?=
 =?utf-8?B?WlFPTUY4QVpVWEpmNkdqUUhHenZ1eDJTdVNpcW55UTVzK2tuOWs1UnlGWkdl?=
 =?utf-8?B?WnVLNFRKVk5PbGZOSGhaeVVOT1JmSmRwcEx1QXFENUZSM3FOUnBSblRrUFgr?=
 =?utf-8?B?dmczVzRXR0VteVl6NHV1WnQ3VUJnbDQwNlRWT1Q4N0orK2NaTUFPa29FcGJP?=
 =?utf-8?B?VkJ1dWJVZWlhWjBRNUVpQ2RYTGQ1VFNET1V0cjhLZFlIQVB4U2FIdEVUU2xI?=
 =?utf-8?Q?Vs6j2tUwVkffoSJI=3D?=
X-Exchange-RoutingPolicyChecked: Kb+U0K/+0jnJQgAt4Jfsi4T2Bt5v2XVhBdlyvImN6CZ/klmspp9ZLQrOnh1QHLlc3M/u3gVYjZ022JVxFQ0jhhmhG5cDE/jKeW2He95Gw60t57o+QERUOECU0f2pcHjGw4y3bGX7rGZ4zSxgYCDQl7epGnSAZ6v7iWdC2zgQ+mONn1nhLY4nye/YGYrhaMRjO1wa8sTO3cdc14q9qk3YpA8xGgVBDsaTqyU/T425l2vj30ShVouqfg70UkTJrbwIQuHCubsHOTV7kKVCwd9ySdGj+PlYPBlFSEoiJ+7t7C2G0NwjlN640GDM+XdNrtRt0g7y45KfUZlohDhwT+OCBA==
X-MS-Exchange-CrossTenant-Network-Message-Id: d3746b07-e4dc-4ef1-b482-08df5b5a88cb
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:54:11.0868 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l4/EehIJz+0hzNb1FhIzMmqtcNpWkDfwMteqR4MdSX4N5XXamlebOvF4KSETCeUhUOZax9vZGU7n/c4tT3aJnzeHabea+tfd7o5LKGwbaMY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7375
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

Hi Krzysztof,

On 2026-11-05 at 00:05:55 +0100, Krzysztof Niemiec wrote:
> During driver probe, in i915_driver_register(), if drm_dev_register()
> fails, the code enters into an error path. In it, a call to
> drm_dev_unregister() is made as part of cleanup in case drm_dev_register()
> returns an error. However, this is unnecessary, as in case of an error
> drm_dev_register() undoes its own setup in its own error path.
> 
> Calling drm_dev_unregister() after a failed drm_dev_register() also
> generates a superfluous WARN_ON() from drm_client_sysrq_unregister().
> drm_client_sysrq_register() is only called in drm_dev_register() if
> there was no error in the latter. drm_dev_unregister() calls
> drm_client_sysrq_unregister() as it expects to be called after a successful
> drm_dev_register(), in which case the _sysrq_register() counterpart is
> called. However, if the call to drm_dev_register() failed,
> _sysrq_register() is never called; calling drm_dev_unregister() will
> cause _sysrq_unregister() to be called (unconditionally) with no
> corresponding _sysrq_register() call before it, which is caught in the
> aforementioned WARN_ON().
> 
> Remove the redundant call to drm_dev_unregister() in case
> drm_dev_register() returns an error.
> 
> Signed-off-by: Krzysztof Niemiec <krzysztof.niemiec@intel.com>
> ---
> Changelog:
> 
> RFC -> ... -> v3:
>   no functional changes
> 
> v3 -> v4:
>  * rebased
> 
>  drivers/gpu/drm/i915/i915_driver.c | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i915_driver.c
> index 5787f40ac62e..d25145b33db4 100644
> --- a/drivers/gpu/drm/i915/i915_driver.c
> +++ b/drivers/gpu/drm/i915/i915_driver.c
> @@ -618,7 +618,6 @@ static int i915_driver_register(struct drm_i915_private *dev_priv)
>  	if (ret) {
>  		i915_probe_error(dev_priv,
>  				 "Failed to register driver for userspace access!\n");
> -		drm_dev_unregister(&dev_priv->drm);
>  		i915_pmu_unregister(dev_priv);
>  		i915_gem_driver_unregister(dev_priv);
>  		return ret;
> -- 
> 2.55.0
> 

LGTM:
Reviewed-by: Krzysztof Karas <krzysztof.karas@intel.com>

-- 
Best Regards,
Krzysztof
