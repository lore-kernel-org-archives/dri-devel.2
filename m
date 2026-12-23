Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DC7606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 00:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N5GPa/MB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41C6210E644;
	Wed, 23 Dec 2026 00:47:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E463A10E644;
 Wed, 23 Dec 2026 00:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797986854; x=1829522854;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=e8dSdjDRetMlOzC2BIMNvuQ8z8ydCvJaFyIypl59dj0=;
 b=N5GPa/MBbVvvJtqyelQhxb39W1AnPavOCphp/ye9qefn8kzuVMCPHxL0
 T2wDbMiHD4ZC1imfzHtGu5eFqPP+twbioA41llFULSRTvjSvS8YM49VUh
 RY4bcVyAhouD0nXlCu5wQuKbr7PgSSgvT1wtYM9oRpqXpQyKhBDCERCzY
 Ke7RcR/n7CetoIRprJTJzQK6IpAmuMfRWjESwBZbgsyGqWRsaCv0uPcWq
 McSzQe+lBylxeDGE9/GxAmr5p/KeuuFpXwx2vrMMGblun0FF8ByMB28d5
 qNfQ44UTYivNKqxbVC7sUGgrSCGI+g1qXVlBrOR6OzDKJnPkCjOHanma5 w==;
X-CSE-ConnectionGUID: +fMhJE7mSt69IYHbGFMd7g==
X-CSE-MsgGUID: u2RTsJ08TLe0CCtwH7vnzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7121886"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7121886"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 16:47:33 -0800
X-CSE-ConnectionGUID: ww/sDh5NSAaT6OyytF8SrA==
X-CSE-MsgGUID: JcscamMTR26T1JRa644nzQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="21115607"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 16:47:33 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 16:47:32 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 16:47:32 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.12) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 16:47:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RTZWKEM90OQgOp/G5NAqW/qxgU7PAMaOWuvEbbNL/IXy71aA477lWumvXKm7tOT1WLlbhAmFkBnSt/S/4t84smL9fZQGwzte+PUNKS38OneOtIdeuDmjacKpknxfHTELKeyK6vbIzkOvzPHaR0NxBn1rWpOtVooiQqPZB6FnVm2CtW9DFCVgi4XQr2liTypm3RaQ4Om6UW7zegLEZXHd5mQvTQKOCHzVKOEkyY/HUtqWfoBihigV5jVGxYLTn47FOXSLMqo8+pj2NZKiDoh0cWHn+s+vrFa0W9o9wT7dZuIEbbQ5wLM92x2JIReBkTBllqeKVYBfOWMmDieSLmhz6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e8dSdjDRetMlOzC2BIMNvuQ8z8ydCvJaFyIypl59dj0=;
 b=UT7Vl+4YjdNwUlQHi1j56Li+wFDxlxJFIVtBAlRs8sI0hkvOHAx/z4o8Bxu9ptVRpnQsNR4VfvhJbEmGC7uOaDSZyGNrO8OcuqZLxnHmUKJPO/Akds8+LRyVVnDAH845MfGb+SPqnrY93gY+qekxEiklEhs7uQWmDjS9O3W8ExfIBoIppK8bbzfNg9cIG9TllWDHCfOnvrYeaTN98a9q6RfUjhN2xyNYhNqsUKCfcOh8ZUq4zPtXJaFf5f1h6g7Mm21gL1vYiT5ug/GQ/aZn74BSe0QolHRIkRYwAunF5zoah327KVrXwQP8p+GNagySuHHzPSnFdPmTUkIacwzB6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA2PR11MB4985.namprd11.prod.outlook.com (2603:10b6:806:111::8)
 by MN2PR11MB4694.namprd11.prod.outlook.com (2603:10b6:208:266::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 23 Dec
 2026 00:47:29 +0000
Received: from SA2PR11MB4985.namprd11.prod.outlook.com
 ([fe80::4fb4:c6d2:2c42:1e4f]) by SA2PR11MB4985.namprd11.prod.outlook.com
 ([fe80::4fb4:c6d2:2c42:1e4f%7]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 00:47:28 +0000
Message-ID: <895b06fb-3657-4379-9786-8cac38b71b74@intel.com>
Date: Tue, 22 Dec 2026 16:47:28 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/i915/gsc: reload GSC FW after S3 when proxy init
 failed
To: Ward Vandewege <ward@jhvc.com>, <intel-gfx@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, <jonathan.cavitt@intel.com>,
 <alan.previn.teres.alexis@intel.com>, <rodrigo.vivi@intel.com>,
 <joonas.lahtinen@linux.intel.com>, <tursulin@ursulin.net>,
 <uma.shankar@intel.com>
References: <20261218035554.6224-1-ward@jhvc.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261218035554.6224-1-ward@jhvc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0235.namprd03.prod.outlook.com
 (2603:10b6:a03:39f::30) To SA2PR11MB4985.namprd11.prod.outlook.com
 (2603:10b6:806:111::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA2PR11MB4985:EE_|MN2PR11MB4694:EE_
X-MS-Office365-Filtering-Correlation-Id: 078a5e37-9fa0-4c3e-d7c2-08df608e5200
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261102123227099003|261009223027099003|261026121527099003|261028144727099003|56012099006|261022075727099003|261026140227099003|261021121427099003|6133799003|261021123027099003|11063799006|5023799004|261022105027099003;
X-Microsoft-Antispam-Message-Info: XaeieE6kYVC7tNVu/qnWRWTAo+ihDdHB2mqXkIoxeC6GTqeS5uFddz0mxsAF2XDS9HUqWkxdctccaJ2eiDpYr+ZaX5QIgCamcYLvtt0ZG6pCqqb2QmdHxJVwxqfx4qzGyb4eLsxllhLUIkClhmdMGbe2XRMTK+3B4rTH5/M8rwMsaPw1xEy8s6NLnm/0+lIgbtxe8v0S4savFL4AFqPVaPNoqhgElnvn+0Q/XVBiTbPQLI5s1Y5B9JuFAvaVlWSVtT5R3t+qsSn7VbHnvatvXmvlBqzjr795PvuQ/yiXrUnmRzqRmMZ+5RKf83FMD0TKU6XO3bfjVDSWguTjsW1UURCkXe89lKMqQdrbfZdw8lQ63I6XPK1ElSvlkxih4ABi3ozYOh3kXsT+CxBSQS0+Xnb6iEh8er1s6jW1lbbA+wrsMi9/RkEhEinyigFcHR5qW25FXDuMmD6VaCn3S4pkEw843oHAOabM2fitw+zyfX8N2O7WRf6QhbEoY0YthsmsMg3U/7pNHLFWfV7UtBsxdMXxMKoTXwg47lkU/SeusRzq8I0DpjtJ70VgbQz6V6564psU2Zcc49rmishfR5KSgz+IlCKaRB3yGtde/ILauPhaB8S9CM087SwJ3HgWWqvN
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR11MB4985.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261009223027099003)(261026121527099003)(261028144727099003)(56012099006)(261022075727099003)(261026140227099003)(261021121427099003)(6133799003)(261021123027099003)(11063799006)(5023799004)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K2g4amdRaHp4T2ZNMXRzL0hFc01LRmRRcG1TYUg0MXZtaEUrNTI4dGd0dE1O?=
 =?utf-8?B?MXBlSCtXL3VJNVBKS2ZDRHUzU003Ri90ajByUkNTUFRQbGZTNVZFcTNXQ0Ft?=
 =?utf-8?B?M09pNGNHTk45SlN6ZHdZRHRaUjdQU2s0ejBMSEJ6Q3docjRHTEJVbHg0REpS?=
 =?utf-8?B?R25ZcmRpYTloRWNEMkxuUDl0UFFVdXBEQTVHVm9Sbkk2NVRUK0Vaak5mL0Ev?=
 =?utf-8?B?NXJ3NTFCS1RVcHFZWlpFYnNQSDR6UzM1aWtaekxQN2JxSXhlaG9JUW1hU1NY?=
 =?utf-8?B?VXF6KzVDeWJKQXpPTHk1bnFDNW83MkIyNDhaQlBtcU5YUDI0RnZ0ZFZzQTdl?=
 =?utf-8?B?MHAxU21GUkhSaTB4MkNFM09aN0NXdWQ0MzFsTXBveUR1MXUvQmdxdkovZnZD?=
 =?utf-8?B?VlVDZW9pbzVOZ3dOUnhUVlVqUTU1Q3NZUWJVYThDNzZuZmxiMGRERkh5SFcz?=
 =?utf-8?B?OE0wRE1SKzNxRm94bVpmL0hLOW9nYnhkUTJZWmpSTnBkdmhBZDB6b1BuRU9W?=
 =?utf-8?B?dkdMYWRkcG5PQTFLSVlHRFVtZVZLeUtDemdRZk9iRHgzam1kWU4vVUFLaFpO?=
 =?utf-8?B?OVFlalMvVWhZT1NUck8zSGhjUWpFYzA1ZnFHa0Z3a0dyN3Z6aXZZazdzdmNi?=
 =?utf-8?B?TjV5bVRKazRoaFNBaEUzQkVLc3RNS3ZDajl0ajFMYk9qODVhUzNTOHYyL1Q3?=
 =?utf-8?B?aElZZU1RQkhGLzNReWFtT2t0VTkyQm9vWVc5aGpxZnpsWFNQcnNmTnB5Y1JX?=
 =?utf-8?B?ZHNCZ1NhbDJTWlJYSFQ4QVhndFBDd3NvNXBQakpWbi9Ta0FlRVBJNmdTS0RG?=
 =?utf-8?B?d2FBcE5kRnRsdEhPZGVIRlZhY3I0TmpnbXBTcldTV3ZCeEc1Q292K2lpeHJU?=
 =?utf-8?B?ZHhNRXhhMStPQUJjcnJzQXd3M1dxalg1eGU5WFVqVlB4bloxQnpkaVZ1Q0dt?=
 =?utf-8?B?RktHU2ordWZaYzY4WFIxUURNdUwxd2JOeGpmcUlmRlZjTzIzeWoyZ2kzL2t3?=
 =?utf-8?B?SExLcDlOcnVSU3RWNEl5V253Znh1UUgraGNIZTF5LzhiUDFhNVZrMm5mUkpY?=
 =?utf-8?B?WVZvL2xIVnBwL1dYZU1Ta2xCVHhScFFsc3NHNkdIVVA5WGNWbkltWnNPQmYx?=
 =?utf-8?B?ZnNsanNDTEdXd1d6eWhFdS83ZXljSmJWMHNkWlpZTm50L2J0NStOak9xdkQ5?=
 =?utf-8?B?anhBbkh6Q1FYYjE5c3BWczBudXJDc3NUN21mRm9acFFzMzdnc2tPaEdEVUtH?=
 =?utf-8?B?VnVDb0JuTEREWGxrYjRtRC8wK2ZnOEk3QVgxd0FTdG83c0VTNFFBaDVmOC9I?=
 =?utf-8?B?YklWYmpQOWluQStqN3QxbEFFZVM0N2FmYXphblJGYWE2SXpOeDJsZDNPNldO?=
 =?utf-8?B?MmVQR3J0NTA5UWJ1ZVp2TzN5N1kzU3BWdlg5Q01WS1ZMVGtnTFJxVWFNQVAw?=
 =?utf-8?B?REM1bnUzZlJON2cyWGtodFpJNnZQQWtHNG5ERDRYWERpQzhBb2dGWUJXdElO?=
 =?utf-8?B?c09uNmVwYXowbnQyM21HbGJ5bmNVbnR5OEFWK3VTZTcrRmJFTTFPL3pyTmxY?=
 =?utf-8?B?MXAyZTI2QUlyUm1VL1RTUHNWN3BzdWJXQVVBOGR5a05YaDZWNHFGNGF1STBv?=
 =?utf-8?B?REFpS3d2eGdLV1BHcXlDa05jV0pvM1oxNElwb0prSUUvZkc3Z2FiaThxRVBM?=
 =?utf-8?B?eVJXbXd5V0M3c0Q0b1ZHVkdmUm1WbG9sdlBCSytkRWl6cWsxYTBsZDBaU1VH?=
 =?utf-8?B?bUs4NXJHUVg1Z3oxMWFwVEp5a1lXZ0ptSWNjUFp5NUMrbnZ3YTNhblZlek5Q?=
 =?utf-8?B?dVZQZkdqdlRDWVN0cEx1Uk02SHBhb0NiMW1rU1VOSDcxN29sRGdqNnBteVor?=
 =?utf-8?B?WUt1ZzIyTld4VzRpNDZhNER3WUVqR3psNEpLZW5ISjlEZ3BXWXJ0R0EzalhK?=
 =?utf-8?B?OTRqL2pwSVZVU0UwV3c0K2srQ3BWMzZhNERia1krVnNwYmRHSmZpeCtQNXFE?=
 =?utf-8?B?MlprRHNKeHAxTXRyUllRNzRkcjRza1d2ZnRLczE4S2RESG83bnV3TGxzQkEv?=
 =?utf-8?B?b3kwYlMxRXNvNllDT3R4T3JuMGp5b3ZoMGdmRWdJdytDbm51ZDJiY0JZYTJJ?=
 =?utf-8?B?UGRKOGhWVUM4YWRMY2VCYXRUTElrZ2Zoak9LS3N5R3B3QXFNQ2ZPY3RmaU52?=
 =?utf-8?B?Q1gvSjBtRWFUcEg0anNzb2F0MHVDSmpVWmh6SXpGKzM1UHBxeE1mMnNvUnBK?=
 =?utf-8?B?WEk4SEwxNUJDWEZlWU1kZ08yb2dOTUpzR2p3VlRVTTBha1JZT1c1WG5yZkY0?=
 =?utf-8?B?bysvQjM2T2RYVVFJQTNja3FBY0VDcDdoTmdGbXMwUm1nTHJuMDhWZ2tnZHhR?=
 =?utf-8?Q?pBGakTCLUlH9Kw6A=3D?=
X-Exchange-RoutingPolicyChecked: jfhl5x7jezI0hJ7KOmc3w5wNkzDxkvHQbRUEUcAYiRhE2RL3vSFm5mw1cKXgcWreGH9PMAmN8jA3dsD8d9tOo1BRI5SKB2kC1EWVrqLWx86usJs6HVdzSPUPLB8pjmqpge2i4mpCgYC7n91Enh9GrSU1xb/eFH4ofeu3xQY+xQBMDBLaP9YfxfHWjQBa6I1TfzXXbSeSTgdKtIW1p5xRuxbelmcY/sxikB3v/h+mANnzWm5c7qaQKyfkIyy6/pNW33KmOIDXKdMcW6uZwTwa2OCeNaxrgB2MZTTlDqEnGm5iXcwkp7rhSW2/LkAX33YM2EvBaWNprLcjfwQuv2DK8Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 078a5e37-9fa0-4c3e-d7c2-08df608e5200
X-MS-Exchange-CrossTenant-AuthSource: SA2PR11MB4985.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 00:47:28.8699 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z4SE3qilp9TUf8MR/eFKDTVGuHcXylxE7l7OvVi6/AV7K3Q+KzfUSvQaD3cnoIl7yxdnprEAQ08E90fxiHwE5jgYcKoK4pxVuzLa60Lztx8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR11MB4694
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



On 12/17/2026 7:55 PM, Ward Vandewege wrote:
> On Meteor Lake, media GT1 requires GSC firmware to be loaded in hardware
> for MC6/RC6 entry. When GSC proxy initialization fails on boot (e.g.,
> missing mei_gsc_proxy, unbound MEI, passthrough, or firmware-disabled
> Intel ME), gsc_work() marks &gsc->fw as INTEL_UC_FIRMWARE_LOAD_FAIL.
>
> Unlike lighter GT resets or D3hot, ACPI S3 (deep) powers down the media
> tile and resets GSC hardware (HECI1 FWSTS1 returns to 0). On resume,
> intel_gsc_uc_load_start() currently returns early on
> intel_uc_fw_is_in_error(&gsc->fw) and skips reloading GSC firmware,
> leaving media GT1 pinned at 0% RC6 and preventing CPU package C-states
> deeper than PC2.
>
> Track proxy initialization failure separately in gsc->proxy.init_failed
> (protected by gt->irq_lock). When gsc->fw is in error solely due to a
> prior proxy failure and HECI1 FWSTS1 reports that the GSC hardware is
> back in reset, allow intel_gsc_uc_load_start() to reload GSC firmware
> while keeping &gsc->fw in INTEL_UC_FIRMWARE_LOAD_FAIL and skipping
> proxy initialization on subsequent reloads. Clear gsc->proxy.init_failed
> if a subsequent firmware upload fails so upload failures are not retried
> repeatedly.
>
> Fixes: 59d3cfdd7f96 ("drm/i915: Do not attempt to load the GSC multiple times")
> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18084
> Signed-off-by: Ward Vandewege <ward@jhvc.com>
> ---
> v2:
> - Drop intel_gsc_proxy_component_bound() and never re-attempt proxy init
>    after a prior proxy init failure (following Daniele's xe review and
>    Sashiko's MEI async rebind race report).
> - Clear gsc->proxy.init_failed when a subsequent firmware upload fails so
>    upload failures are not retried repeatedly (Sashiko).
> - Keep &gsc->fw in INTEL_UC_FIRMWARE_LOAD_FAIL across proxy-failed
>    reloads and protect gsc->proxy.init_failed under gt->irq_lock.

Regarding the keeping of &gsc->fw in INTEL_UC_FIRMWARE_LOAD_FAIL, I 
think a better approach would be to change the callers outside of the 
GSC file to check intel_gsc_uc_fw_proxy_get_status instead, updating it 
to also check proxy.init_failed. That way we don't have to handle the 
case where we reload the firmware while intel_uc_fw_is_in_error is still 
true.

>
> Tested v2 on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
> NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles: GT1
> RC6 ~100% and CPU PC8 ~73-77% after both resumes, with clean HuC
> re-authentication and GSC reload without proxy.
>
> Note: My address is not yet on the CI allowlist, so Patchwork will not
> auto-trigger CI; a manual retest from a Patchwork project owner would be
> appreciated once v2 looks good.
>
> Note: An AI coding assistant was used to assist with source analysis and
> drafting; all drm-tip builds, S3 cycles, and hardware measurements were
> run and verified on physical hardware by the author.
>
> Dependency note: On MTL i915, full post-S3 HuC re-authentication and GT1
> RC6 recovery also depend on two companion i915 patches submitted
> separately ("drm/i915/gsc: re-enable GSCCS idle messaging on reset and
> S3 resume" and "drm/i915/gsc: zero MTL HECI header before emitting
> command", which has Reviewed-by and passed i915.CI.BAT / i915.CI.Full).
>
>   drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c | 22 ++++++++++--
>   drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.h |  1 +
>   drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c | 41 +++++++++++++++++++----
>   drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.h |  1 +
>   4 files changed, 57 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c
> index d550eb6edfb8..1dcd76d24e80 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c
> @@ -65,6 +65,11 @@ bool intel_gsc_uc_fw_init_done(struct intel_gsc_uc *gsc)
>   	       HECI1_FWSTS1_INIT_COMPLETE;
>   }
>   
> +bool intel_gsc_uc_fw_is_in_reset(struct intel_gsc_uc *gsc)
> +{
> +	return gsc_is_in_reset(gsc_uc_to_gt(gsc)->uncore);
> +}
> +
>   static inline u32 cpd_entry_offset(const struct intel_gsc_cpd_entry *entry)
>   {
>   	return entry->offset & INTEL_GSC_CPD_ENTRY_OFFSET_MASK;
> @@ -445,11 +450,17 @@ int intel_gsc_uc_fw_upload(struct intel_gsc_uc *gsc)
>   {
>   	struct intel_gt *gt = gsc_uc_to_gt(gsc);
>   	struct intel_uc_fw *gsc_fw = &gsc->fw;
> +	bool proxy_failed;
>   	int err;
>   
> +	spin_lock_irq(gt->irq_lock);
> +	proxy_failed = gsc->proxy.init_failed;
> +	spin_unlock_irq(gt->irq_lock);

Same as with the Xe patch, I can't see a use-case where we need the 
locking around gsc->proxy.init_failed, but if there is one then this 
code won't work since the state can change after unlock.

> +
>   	/* check current fw status */
>   	if (intel_gsc_uc_fw_init_done(gsc)) {
> -		if (GEM_WARN_ON(!intel_uc_fw_is_loaded(gsc_fw)))
> +		if (!proxy_failed &&
> +		    GEM_WARN_ON(!intel_uc_fw_is_loaded(gsc_fw)))
>   			intel_uc_fw_change_status(gsc_fw, INTEL_UC_FIRMWARE_TRANSFERRED);
>   		return -EEXIST;
>   	}
> @@ -508,7 +519,8 @@ int intel_gsc_uc_fw_upload(struct intel_gsc_uc *gsc)
>   		goto fail;
>   
>   	/* FW is not fully operational until we enable SW proxy */
> -	intel_uc_fw_change_status(gsc_fw, INTEL_UC_FIRMWARE_TRANSFERRED);
> +	if (!proxy_failed)
> +		intel_uc_fw_change_status(gsc_fw, INTEL_UC_FIRMWARE_TRANSFERRED);
>   
>   	gt_info(gt, "Loaded GSC firmware %s (cv%u.%u, r%u.%u.%u.%u, svn %u)\n",
>   		gsc_fw->file_selected.path,
> @@ -520,5 +532,11 @@ int intel_gsc_uc_fw_upload(struct intel_gsc_uc *gsc)
>   	return 0;
>   
>   fail:
> +	if (proxy_failed) {
> +		gt_err(gt, "Failed to reload GSC firmware %s %pe\n",
> +		       gsc_fw->file_selected.path, ERR_PTR(err));
> +		return err;
> +	}
> +
>   	return intel_uc_fw_mark_load_failed(gsc_fw, err);
>   }
> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.h b/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.h
> index bc9dd0de8aaf..fd6125c47285 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.h
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.h
> @@ -15,6 +15,7 @@ struct intel_uncore;
>   int intel_gsc_fw_get_binary_info(struct intel_uc_fw *gsc_fw, const void *data, size_t size);
>   int intel_gsc_uc_fw_upload(struct intel_gsc_uc *gsc);
>   bool intel_gsc_uc_fw_init_done(struct intel_gsc_uc *gsc);
> +bool intel_gsc_uc_fw_is_in_reset(struct intel_gsc_uc *gsc);
>   bool intel_gsc_uc_fw_proxy_init_done(struct intel_gsc_uc *gsc, bool needs_wakeref);
>   int intel_gsc_uc_fw_proxy_get_status(struct intel_gsc_uc *gsc);
>   
> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c
> index 3d3191deb0ab..716d1a0c38ac 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c
> @@ -18,6 +18,7 @@ static void gsc_work(struct work_struct *work)
>   	struct intel_gsc_uc *gsc = container_of(work, typeof(*gsc), work);
>   	struct intel_gt *gt = gsc_uc_to_gt(gsc);
>   	intel_wakeref_t wakeref;
> +	bool proxy_failed;
>   	u32 actions;
>   	int ret;
>   
> @@ -26,15 +27,23 @@ static void gsc_work(struct work_struct *work)
>   	spin_lock_irq(gt->irq_lock);
>   	actions = gsc->gsc_work_actions;
>   	gsc->gsc_work_actions = 0;
> +	proxy_failed = gsc->proxy.init_failed;
>   	spin_unlock_irq(gt->irq_lock);
>   
>   	if (actions & GSC_ACTION_FW_LOAD) {
>   		ret = intel_gsc_uc_fw_upload(gsc);
> -		if (!ret)
> -			/* setup proxy on a new load */
> -			actions |= GSC_ACTION_SW_PROXY;
> -		else if (ret != -EEXIST)
> +		if (!ret) {
> +			/* setup proxy on a new load unless proxy init previously failed */
> +			if (!proxy_failed)
> +				actions |= GSC_ACTION_SW_PROXY;
> +		} else if (ret != -EEXIST) {
> +			if (proxy_failed) {
> +				spin_lock_irq(gt->irq_lock);
> +				gsc->proxy.init_failed = false;

Please add a comment to explain why we clear this variable here since it 
is not intuitive.

Daniele

> +				spin_unlock_irq(gt->irq_lock);
> +			}
>   			goto out_put;
> +		}
>   
>   		/*
>   		 * The HuC auth can be done both before or after the proxy init;
> @@ -53,6 +62,10 @@ static void gsc_work(struct work_struct *work)
>   		if (intel_uc_uses_huc(&gt->uc) &&
>   		    intel_huc_is_authenticated(&gt->uc.huc, INTEL_HUC_AUTH_BY_GUC))
>   			intel_huc_auth(&gt->uc.huc, INTEL_HUC_AUTH_BY_GSC);
> +
> +		if (!ret && proxy_failed)
> +			gt_info(gt,
> +				"GSC FW reloaded without proxy (previous proxy init failed)\n");
>   	}
>   
>   	if (actions & GSC_ACTION_SW_PROXY) {
> @@ -69,6 +82,9 @@ static void gsc_work(struct work_struct *work)
>   				 * step has failed so mark GSC as not usable after this
>   				 */
>   				gt_err(gt, "GSC proxy handler failed to init\n");
> +				spin_lock_irq(gt->irq_lock);
> +				gsc->proxy.init_failed = true;
> +				spin_unlock_irq(gt->irq_lock);
>   				intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_LOAD_FAIL);
>   			}
>   			goto out_put;
> @@ -86,6 +102,9 @@ static void gsc_work(struct work_struct *work)
>   				intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_RUNNING);
>   			} else {
>   				gt_err(gt, "GSC status reports proxy init not complete\n");
> +				spin_lock_irq(gt->irq_lock);
> +				gsc->proxy.init_failed = true;
> +				spin_unlock_irq(gt->irq_lock);
>   				intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_LOAD_FAIL);
>   			}
>   		}
> @@ -302,11 +321,21 @@ void intel_gsc_uc_load_start(struct intel_gsc_uc *gsc)
>   {
>   	struct intel_gt *gt = gsc_uc_to_gt(gsc);
>   
> -	if (!intel_uc_fw_is_loadable(&gsc->fw) || intel_uc_fw_is_in_error(&gsc->fw))
> +	if (!intel_uc_fw_is_loadable(&gsc->fw))
>   		return;
>   
> -	if (intel_gsc_uc_fw_init_done(gsc))
> +	if (intel_uc_fw_is_in_error(&gsc->fw)) {
> +		bool proxy_failed;
> +
> +		spin_lock_irq(gt->irq_lock);
> +		proxy_failed = gsc->proxy.init_failed;
> +		spin_unlock_irq(gt->irq_lock);
> +
> +		if (!proxy_failed || !intel_gsc_uc_fw_is_in_reset(gsc))
> +			return;
> +	} else if (intel_gsc_uc_fw_init_done(gsc)) {
>   		return;
> +	}
>   
>   	spin_lock_irq(gt->irq_lock);
>   	gsc->gsc_work_actions |= GSC_ACTION_FW_LOAD;
> diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.h b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.h
> index c8082cf200fc..6a75ce119da4 100644
> --- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.h
> +++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.h
> @@ -50,6 +50,7 @@ struct intel_gsc_uc {
>   	struct {
>   		struct i915_gsc_proxy_component *component;
>   		bool component_added;
> +		bool init_failed; /* protected by gt->irq_lock */
>   		struct i915_vma *vma;
>   		void *to_gsc;
>   		void *to_csme;

