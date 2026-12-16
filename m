Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EB4606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZW4Stkt4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1D8E10E296;
	Wed, 16 Dec 2026 13:53:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D021910E296
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797429189; x=1828965189;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=/PHHiFhs5oHH6iD6njkbWxrCerbswqyA5QWAFXLPydo=;
 b=ZW4Stkt48LzM+jdwgmYcyOw8vMfmlhYLJT0uwKeWzLz1AfZgn0lvnLRe
 hckMXnCqZzvIFmWUgXQfwC9NYpaVPGyjO9I+NeTsa9LXXfnR5ijCzEJgB
 4pzPs3eB/DmtXa1Z/tucCTFx3cNQml410wKCsv6eHt/uJ1QaFq9K7rET7
 JVdTps0avgOjNLCrMcw+z2eouzwzW7N5349yZI4mzL1OKTh7iYr3gcS+X
 UfCToin2d1zTsKXLthICPgI5Wfn5ovDKi/7iKPRfiOUXLHsjW69Gj0Qna
 MMHTcR+Hri42r/F8grLBfCsui7hnCCVFJsxwQREFUCKYuB9x67SfWJrDa g==;
X-CSE-ConnectionGUID: RM7+f6AxRC6mAUgGsqBtBw==
X-CSE-MsgGUID: euxUI4adQ8a3Rm7RxInyog==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6449116"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6449116"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:52:34 -0800
X-CSE-ConnectionGUID: dWBh+k6uRPOWRuetB3PrZA==
X-CSE-MsgGUID: lQ/Fj1MgSpukgvFUhwPnCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17260095"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:52:26 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:52:23 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 05:52:23 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.18) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:52:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=padj7Y0lurGXiz/lAyrvKlhxdYyXlOSrsoRuYteKpLodUsX5GPAAef3Pr3WZDWNVJ2xUDhbDL1DtuF0++a/T0NTgahdoLS31HBJMCyQ2m/KgFyYqp4XncDM/pK/7tlrxcoFPNHWbJBOnfmr7bE42DZqRCfpKPqJPuFxVaCUaudxuRyp2aIQ+mA5PPwy/Pi2mWNY/kfuc+VnHt+6/JF30F0HAt9zsl7HLEKJNQKUVPb1XqB37my72PrSpkq96UxbsvNnDCOD4fwfSomNguJ8NjO9b8iCGZBTp7bcynRIez4QZNIy5TBzN/KKHxCZeKrTTPUuY4TemRXPHYJ9GgaT+YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/PHHiFhs5oHH6iD6njkbWxrCerbswqyA5QWAFXLPydo=;
 b=u+7Lz27igksvl1p85R1DoSApe2LQa0ODc18Lpntk0TercniOb30tgrr1gc/Kyz8zDZ/kpCGeVSeluN4ZvgHFTUGfJyOe7p0LhvTibW6zwfXXXhXJRQC2cwByNdCR6KqEHSvouUkqX7vJr/qZBArHDZdSr+dIhCv8AalQON9YPzP9YL43bNK1PvU4ZjCRlKgdgquaxsqB+bXFSKCW1XEYIkmAfLxR2Uea7e4XLvF9nldwo8eUbQQp9b/Gv0uuq6EeFXA5SuNqeEoyDwOFtdGJylIkcVa+zzukRBl7Hj4eG40x2sFeT9uJlptP11opqq2lqfERhZNaD/Y8Dvzk1wa5WQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DS6PR11MB136360.namprd11.prod.outlook.com (2603:10b6:8:521::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 13:52:21 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 13:52:21 +0000
Date: Wed, 16 Dec 2026 14:52:16 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: <mhonap@nvidia.com>
CC: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>, "Alex
 Williamson" <alex@shazbot.org>
Subject: Re: [PATCH v3 9/9] vfio/pci: Refuse ioeventfds over write-excluded
 ranges
Message-ID: <20261216135216.a4bzmlfyqgknq35s@intel.com>
References: <20261213185557.4160807-1-mhonap@nvidia.com>
 <20261213185557.4160807-10-mhonap@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261213185557.4160807-10-mhonap@nvidia.com>
X-ClientProxiedBy: TL0P290CA0014.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:5::8)
 To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DS6PR11MB136360:EE_
X-MS-Office365-Filtering-Correlation-Id: cea98e4a-ddee-4e71-38d7-08df5b7bce70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|7416014|22082099003|18002099003|10067099003|261102123227099003|261021123027099003|261026121527099003|261021121427099003|261009223027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: ZWEKM8n/WEeMalX1Kfvtw+oImzy9hneipeF7U7ENmGc6DP2udis4cuLjFqbzpvlvWSD4IlNFF4ZoZoAoG1UZJxvuGeVfNl/8cAngw/FC1V+MDPacnO1PGuZDzzUA+8gp3w66TvqUWIRoHkd+802yWzCyrp7oRPgppN0R/mDyLWulPQbePxFp9T+ttoK85gjfGHt2WHD1TemjWPyjAfc4dStFcKUtmWbQf4CUr+A7gdLLKaGGQynNS9DNUbXXCPwdLaDAPIV6oy8ra2tAescCzHmWW+tETJlEedY/lszArU9BVu+5EgdStmRiWRQ4aOHunUD1DyPmi30ew7tKC1qMJLkGUPsXNDg3QouvNMwHQMcdpa+tUlQrd5keQ0xvcUL5wRaKoh8YQH1AwpLDwsDeVVEH1E7AJbh4+Dfe7wPEPIBTvGgzN1+Nt3njvUjLpwkD+Rca5hW48cb9+ZwZT3zKOhPIrSXjiZQpIx9wRS1s4VmDxby3olGWKXfnJwd/vI/7iw7jANWA+8f7qVvSvxYGe7G9zKeF5fpQi5bioPVleOnjgGA2hxlfSeI2e6+/BaEwf7jZS96geUVp81iSDn17eanH3Dee3jrKmTkP/rUWaCdrmf7R/zwh1vGCNT4fDrFOHqxEnTfaCeucUp1azCqalV27IQVxCuIWo1U+XXsRtU0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(22082099003)(18002099003)(10067099003)(261102123227099003)(261021123027099003)(261026121527099003)(261021121427099003)(261009223027099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YkptUHF1VGVXSFpkVEJiTzFpREJ0YTNzaUxhQjZLZ1BPV014VGpodTZTOVNX?=
 =?utf-8?B?Zm5neUpoTkl4R2dNbVQzdUFOeVNSYmZSVTM5QUV3Yyt5bmdLVGkvOHlTcldu?=
 =?utf-8?B?ZXJqUUp2VVRzNnd4bHN0aXppcmgzWG0zU0U5eTErMkFrZjVpU0R6THhEQ3cr?=
 =?utf-8?B?bUgyM3NvcERySXRpVjYzMG42MWplRittNWh4NlBsS1dneW5mZTdjV25kTXQ0?=
 =?utf-8?B?dDhYWWpFTE50WXFhMllaVitMMzM5Q05tcmJVSy96NG8wZWxBVVhpNDJ0aW5I?=
 =?utf-8?B?NlA5N3VBLzJ0NU14NDVONCs0ZnVjblpXblo2UENhMEtyUU1hUktOTDZKM1hm?=
 =?utf-8?B?aVVpcWtXVTIrMUlqUHpkbDZuVHFJK1Y5U25hM3U2M1NJVHlwMDBTTm13RTVB?=
 =?utf-8?B?VXl0KzZlc2xRMndnZER2aFVibm5QNzI0eEVBMmw2R1VEQjErU2E5U0hmcWNY?=
 =?utf-8?B?RCtMdmlybUVnbHV4K2dyU1BQRkc5cXZHdkV2d0Z2MUc5aEFGd1RHN2dYak9I?=
 =?utf-8?B?TWhseHVMUEIyOWpOaWpkd1lNN2tFOTh4UDlYMEg0STYwc3R5VklUZGkwWFJa?=
 =?utf-8?B?bCtOak9VZTZzclplMWlZUmJCcGRpNVVEUXVISlVBQ25nVGhZclB0WktraWQx?=
 =?utf-8?B?OXdaaWVRVzcyUi8vdlZ0NzB0ajYwbzR6VXJmUFI0TVRzemZ5UUpTeHNEczRL?=
 =?utf-8?B?Z1FBTTJ5OTNTTzBxRmZiQzdOTDJuUU9uVUxLVjVhRlF0L1RaV3lQVFh5ampD?=
 =?utf-8?B?Q21vS3NUaUhLS2xiQnpNTG9wWDZtYkRkTk5QRVczN2RXUXJPMGMya0VmWXJG?=
 =?utf-8?B?bExLSHNib2ZnMmF3eEcwazYycjI3NGNtYkxLZkt0NkIwWWlSczlkTzlIdkJq?=
 =?utf-8?B?dk1pNkNXQTJzVEpNWllJa1B0eU9nVzg4SDZXczRrVWpSZDJTOForaFNHRlh1?=
 =?utf-8?B?TkRhTVVZeUVTVGNIbWRuVU9TeDdTQzBQTUI0eFB6QmlYdzYybkNxZkhWZXpO?=
 =?utf-8?B?cjNrQkJYcEh4YlRSaFI1cnNHSkw1c0YvSi9nblNjNWE1M0oyNDFsS1JwbXpO?=
 =?utf-8?B?UUdzSUt0cE9lbVpMV0JMM1dYbjlheWRsbUl3TS9DNUYxblFFRS96Qk1DN2VO?=
 =?utf-8?B?dVdQSXBtWFVveFZjK2hJeGoxeng3QndMNjhibTVQQ0UwRjM0RUVhUFhTMWpC?=
 =?utf-8?B?NUVQT3RPVHJqZTJNMklGU1JjZURmai9WYmNKSHo1dUNyMmFBekZRMWFyLzJB?=
 =?utf-8?B?MkJkU2tkWkV1SklFNzNOcDhFMkVDek41Vi9zeGZxSmlHZEhlT1hmQTBTN2p2?=
 =?utf-8?B?bFRKNE4vd2o2c2o2bitRNS9BMWY5MEdPSERhTENPaU5PSUxRR3lia3p4WDE0?=
 =?utf-8?B?OWI2VVAwaS8wRGhYMnlCMGw0NEt5QVpQaldLY1BrZm5NeXRzd0UweGxvK1lX?=
 =?utf-8?B?U1FrRnUyN09MYncyU25oSmo0VHd1dDhsSHRoWmV0dmR3MHJNV0owSnh0RjJ4?=
 =?utf-8?B?blp6eXNMY3h3V0d3OTdOS1FudHZOcFpqcXVPMlRRL3lJcnhVa1VQb3c1U3Ni?=
 =?utf-8?B?eGVYR1dZbWFUMlNqUzVCRUZmOFVHY3FyR3poeHdrWUp6cmdiaGV4STQzOHpx?=
 =?utf-8?B?TkJ2ajVrdnV1Ymw1MVkzTFFabWtPTmVhQ0x4cDRxVXhZc1RlZzUzRGlOM0h4?=
 =?utf-8?B?djhhVlNUU1pPbGhQcFhkVXcrZGFDSlV4OVZsVzR5QmJrTnpFbkhaNzNxakJ3?=
 =?utf-8?B?Wi9BSWlIeDUyZUNQSFFJcWs4VWhpQ1ViVENCZXh1UGdTWC90UzhtZ3RqV2sw?=
 =?utf-8?B?M0c3cjRsNjNtdVBNMm03Q3pVSkxwVHRtTWo2VW00Y0JqeUw1OXBvNmJ0elN1?=
 =?utf-8?B?VUFSK3h1clFReU5ITGptYnc4bWpmUDFkT3JhcDU2WG9FbmdHQUZIYkVmTitl?=
 =?utf-8?B?LzFORFlKVjJLeTQwTVJzQ2o2enExTHNEaU1la0tvTWJhMm1FUjFycjdlT3Zy?=
 =?utf-8?B?MzFVY3Y1cTlpWkhGcEJFclVHR2s0US9mWW1xYkZsS2JhYTdJLzhWbk4wTVVk?=
 =?utf-8?B?c01XUWdzNVhoeVZJTHpvbC9qZURJZmVGeXNMQitKeStobndudlh1RE8yOFZL?=
 =?utf-8?B?Y0RPOUhvMWdMRXJHZWZnN0RUR1NMNUJOZTdHMGNTeWxwM0VyUndjc1V6VjRa?=
 =?utf-8?B?Z1JlSFVNL1ZrNVNWc090dzFKWG9La3ZMZWlMSmJvV3AxSlJIdy9hTkhKVmxR?=
 =?utf-8?B?U2doVjdxZGljMUJlZlNTNmxOMWVoWjZQN2lBSkY0WmxHTUt6YWdCQkVKZmxW?=
 =?utf-8?B?WVY4cFVxdDFHcjdQdTRqQ015bURCdnB5d1VtSk1hOU53bFd4YmNIckxWc3dr?=
 =?utf-8?Q?VxZOYbtbxfeX3oyk=3D?=
X-Exchange-RoutingPolicyChecked: aImqRwxhqc3M6RcdtvxrlagXRWhbi5B62fZe1RblDVzMQd9YDgLxDlaSrERtGDkewrWLIqtqNDexP9aBXDXGn0/zng2gq989YpQb+EiDWVRtuohdw2WYGG7ijHmYjEVqqe7zFRqk5zCUr+KfYQxxkFK6Z9/KAX3um3Yro9m5Rnf136mNCPDhdOojXF8iMToTO7rbGuFUSuAXuoW+uVBMg5lVUd1mOo4SJultVrtUCbtN3kALmp9u4AL18LC6/luuYnJt/6e2JBoWa31w9qLCUZnB40vN2rbvM4xtDcbNCrhBdQKqRabLF+26s1J9pf6mLyMsM4tuE997+1Zn+hyEsg==
X-MS-Exchange-CrossTenant-Network-Message-Id: cea98e4a-ddee-4e71-38d7-08df5b7bce70
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:52:21.3739 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /NxDReUVsXvhZG+p1ANglbpvd+C4xQrmazjVLuxQw6U/8SmBXmSUHyHcGn945a6JG0oXEOXVIDHMVMgC/UwgrW5/VkAgJ1YAut/XBQ0+8fI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB136360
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

mhonap@nvidia.com <mhonap@nvidia.com> wrote on pon [2026-gru-14 00:25:57 +0530]:
> From: Manish Honap <mhonap@nvidia.com>
> 
> An ioeventfd writes the BAR directly when it fires, and it does not
> check the excluded ranges that vfio_pci_bar_rw() checks. Refuse one
> that overlaps a range excluded from write with -EINVAL. This replaces
> the open-coded MSI-X test. Remove the msix_offset and msix_size as
> those are not read anymore.
> 
> Suggested-by: Alex Williamson <alex@shazbot.org>
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_core.c |  2 --
>  drivers/vfio/pci/vfio_pci_rdwr.c | 20 ++++++++++++++++----
>  include/linux/vfio_pci_core.h    |  2 --
>  3 files changed, 16 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
> index 79def4c7b253..065973fd99f7 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c
> @@ -2248,8 +2248,6 @@ static int vfio_pci_exclude_msix_table(struct vfio_pci_core_device *vdev)
>  	offset = table & PCI_MSIX_TABLE_OFFSET;
>  	size = ((flags & PCI_MSIX_FLAGS_QSIZE) + 1) * 16;
>  	vdev->msix_bar = bir;
> -	vdev->msix_offset = offset;
> -	vdev->msix_size = size;
>  
>  	if (bir >= PCI_STD_NUM_BARS ||
>  	    offset >= pci_resource_len(pdev, bir)) {
> diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
> index 1cd91cd00daf..6ff4789ecf46 100644
> --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> @@ -449,6 +449,20 @@ static void vfio_pci_ioeventfd_thread(void *opaque, void *unused)
>  	vfio_pci_ioeventfd_do_write(ioeventfd, ioeventfd->test_mem);
>  }
>  
> +static bool vfio_pci_bar_range_excluded(struct vfio_pci_core_device *vdev,
> +					int bar, u64 start, u64 len, u32 flags)
> +{
> +	struct range r = DEFINE_RANGE(start, start + len - 1);
> +	struct vfio_pci_excluded_range *x;
> +
> +	list_for_each_entry(x, &vdev->excluded_ranges[bar], entry) {
> +		if ((x->flags & flags) && range_overlaps(&x->range, &r))
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
>  int vfio_pci_ioeventfd(struct vfio_pci_core_device *vdev, loff_t offset,
>  		       uint64_t data, int count, int fd)
>  {
> @@ -468,10 +482,8 @@ int vfio_pci_ioeventfd(struct vfio_pci_core_device *vdev, loff_t offset,
>  	if (pos + count > pci_resource_len(pdev, bar))
>  		return -EINVAL;
>  
> -	/* Disallow ioeventfds working around MSI-X table writes */
> -	if (bar == vdev->msix_bar &&
> -	    !(pos + count <= vdev->msix_offset ||
> -	      pos >= vdev->msix_offset + vdev->msix_size))
> +	if (vfio_pci_bar_range_excluded(vdev, bar, pos, count,
> +					VFIO_PCI_EXCLUDE_WRITE))
>  		return -EINVAL;
>  
>  	io = vfio_pci_core_get_iomap(vdev, bar);
> diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
> index d8e6dd6c6a2c..bbefe3c6af1a 100644
> --- a/include/linux/vfio_pci_core.h
> +++ b/include/linux/vfio_pci_core.h
> @@ -118,8 +118,6 @@ struct vfio_pci_core_device {
>  	struct vfio_pci_region	*region;
>  	u8			msi_qmax;
>  	u8			msix_bar;
> -	u16			msix_size;
> -	u32			msix_offset;
>  	u32			rbar[7];
>  	/* Flags only modified on setup/release - bitfield ok */
>  	bool			has_dyn_msix:1;


Looks good.

Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

> -- 
> 2.53.0
> 

-- 
