Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5B4606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 12:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cj45aBQj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C30BC10F80E;
	Tue,  1 Dec 2026 12:01:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FD5710F837;
 Tue,  1 Dec 2026 12:01:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796126481; x=1827662481;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=14zqNUqVzwjfD71wJteZYtNhIxOrwySOeSwui+LE7xI=;
 b=cj45aBQjo2TaU7Cp1331hhOAoHtEYDZTbeY9MbwS7pHcs4qK3A8m8kZO
 laihdqtF1VYJ/O7RtVjZpPL74TFW4ICKXKgAgsYEef9pPBIaheYerslnG
 R3D1B1rDGGJto892ZwmoQZIHbcvExR7wPoiAjqmSdAxOPhLVNHv1RFnrD
 hglJ8onGnvLfu6WBjRKcL4gKsdMR42bV/pdXbM7vidHwXsN2x8coIK1AC
 OiaVjBRmksP7p9+9gQV2S1eohr+ePYiTa7w0NnrTe0PiGWIzJud+D0bDl
 PDgAJjVFyJKeLsyDM24wvoE6YRdD8XRsL0R1Hq+VNRrbgj/t7jSfcUeng w==;
X-CSE-ConnectionGUID: zAvo9DcESpS1ALkNgEWliQ==
X-CSE-MsgGUID: 5PJIXXn7T1O1+HLUbUZ4WA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5017205"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5017205"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 04:01:21 -0800
X-CSE-ConnectionGUID: 4bEzggupRvO8vqMA+OqQTw==
X-CSE-MsgGUID: KvdedgWyQ86M5+r78RbrmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13201395"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 04:01:20 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 04:01:20 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 04:01:20 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.6) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 04:01:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A794lbrsUjm0x7HM6Mz7tTbfycKcZRrIArW33rIecjWq6YJ4hZkAxwSH28KNXhM6lsBtdvJsa5lxGcKKPE+4PljSoIqqmOwMnytmBjJR8irpio7pm4ZxUVz2rZiT1RWPsOt4ldPkm7skmSTL/oT39Rt3Tl0Nm4MnmY09YZqL4LUWzjdPsRWkC8GjkSHUF7WZuBHdIoplOtiwX2W+AOcK2lWi2d9wwyAkNggKUY860U49fsi3e/EPwGIRq6YwC0zbgMF+xQ0W2IkGl1RIe/L7cN4TBd6+n1LHc1sPZ0w7uZUJ4jdb8RJlga2nXM1v6yYbJYK8exWzjioTAs1GWdfMdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=14zqNUqVzwjfD71wJteZYtNhIxOrwySOeSwui+LE7xI=;
 b=p/l8FJZc+SRHyVCxEz7Bv4Mq3yyzQBS+RvNYKOGtdkfXHdM5QB3kgD4yRoU9Zk0ATsHarkgnFsi5WqQmYO4ZYOAdodwTghgpQE762LOZb3HvxZmQFD3dTN13tSs3Ob4vrBLMNUvdaTOsGHN7UAefsSACqp5ndalBw1ybSJad94dUD2eDSUxjABWEzCngXUsK67ieqGchR/d6MY12siQ3Ou1Md1/8eWdMnROqJnqZ42odYWI0edkx0iq9hfoerE1KfPs5YMtCTAQYoonD50CgDV6l1n6JsRr8AKwPffeUpFe2RK5NCB7ahVvxK7eLZWttMJO4b4rD0XWmpHEkFdoXvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by IA4PR11MB136013.namprd11.prod.outlook.com
 (2603:10b6:207:141::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 12:01:18 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 12:01:18 +0000
Date: Tue, 1 Dec 2026 12:01:08 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <intel-gfx@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 "Andi Shyti" <andi.shyti@linux.intel.com>, Janusz Krzysztofik
 <janusz.krzysztofik@linux.intel.com>, Krzysztof Niemiec
 <krzysztof.niemiec@intel.com>
Subject: Re: [PATCH v2] drm/i915/gt: Adjust usage of SFC_DONE registers on
 Gen 12
Message-ID: <uoj6jv6x6o75x6at2hlsrncp7bzno3nuyv5hqczyeeuqtiepbj@hoozvk6vywu7>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <20261105071426.1159739-1-krzysztof.karas@intel.com>
 <DMRGNFDLB3ZA.299FJI2NDXLOL@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <DMRGNFDLB3ZA.299FJI2NDXLOL@intel.com>
X-ClientProxiedBy: DU2PR04CA0166.eurprd04.prod.outlook.com
 (2603:10a6:10:2b0::21) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|IA4PR11MB136013:EE_
X-MS-Office365-Filtering-Correlation-Id: 467b5e0e-adfc-441b-924e-08df4fa2ce9b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261022105027099003|261021121427099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 8YMOG5+3TaUOURhkFL+5mYVU9mZZ2jPI60njVz2LA6D8SQNdba7MxNDoEfEOFhevyWLR2l9eMBYUh0ICQCzreD8fetSrZNxhIvfsoNd0q12FNF9u3PBHWazVMfLfkaF/5c+qNdn++eByosZvtQdBNkilHZ/TbE5Ve/5bCMPbtfLd1ouR/7Ip+IRIdhfUXX5u5piDhO20BWyT5x0FubZhhHg6KBD+xoJYH3EOBt1i6kYEzb60T5dsaLJeMFJ+bmv02IOiOQ2HXWq5uCB3XdUq0DsjpEvQXQCRGjF3gpdwVh4NeSeIhe9rCE13P+RSpOgl+b28lJp5LdPEkmVwulCrUjknF46FoKXetVp0StZc6mm7UNh8hyAOOmfX4mYoJ+5Y0yshJzguovGpPQAXq0u0l/zyVUFepLs8GbrZJejOsY6H5QfahaB1CYcSLnPLVRHWm3c5eDLU3nfkGe41s/GBdjdXvpWW6PgBBwo1NWH8NSzbfWAwk3pUJKEBSLagGWGNBa/lMabczN/VnUQ4OiSAQDto1aDyelLh9fFVNIleHGGKyE3klVRqbvqynTnx/gDri/A/YlBNRgnWBjULhePeWuUknxyysbUhdCLNXoz809SOjmLdwm7lVxXV/if+Rxd5iOPv7SQRNujzDWGGRl3yUHraMEE2ncjrm4whoUiTYYI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YVpubzJGSjNha2RkTVRVQU5ZbzhsZzgrcG1NdTJUaDRqQWYvZk52VXppWi9x?=
 =?utf-8?B?dFFhVnozZE84SjZwNTB3Y0N1ekVia2EvNUpaNFE4TkNwVkdiUTNnQjBLdkFC?=
 =?utf-8?B?bTNyaVVsZ1pVcko3ZzlzbUl2RmpVb2UxSlB3SENGdnErZTdqaVl6Ly9OdTdJ?=
 =?utf-8?B?NEJlaG1HUEJTRlV6ZHZDekgyVHJHY0RGdXkyTXF6eGF4cTh2dnFOVC9QN213?=
 =?utf-8?B?TUZya3U1V09yN1lWVFIxdHNIR2lDLytzUVFaVWprV0YxV3g1cFQwTnhOV2NF?=
 =?utf-8?B?aFZkT1NGZnJXOUQ5SUNxSUtlSTFicHJwQ0Z5UitPVk1PeEpwbHhCbnpzVTJO?=
 =?utf-8?B?d3BjbElWbk8rZURKcWRPdGhPcXB2NmE2ZFQyak5iTkZPN2FVS1FXUkdRRUI1?=
 =?utf-8?B?Rms0MWhva0daakR5Y1Viek5hTlFPdzdlQklqWStFQmdIa29mdmFCM09iL0Mv?=
 =?utf-8?B?a3pRTzVUWEw5NlpLK3kvcnJraXBIOWtCQndFTU1DWmZDc2RIaHBQcExPTGd5?=
 =?utf-8?B?K0FVaGpQTkhCZ1l3RWR5VWpCV0IwMDBQQUdqUmc0d2lvMmk4RlphMzBXYlJN?=
 =?utf-8?B?eElhYzVEbG5sQk9PS0l1ZWx0T1JDU3dJUVYyMmVXUERvM3ZKQ1VvRDdINW04?=
 =?utf-8?B?NEpXVzl1VWd5QVdZZWlVM1kvSnN2N0YyZGM2eERjaXBJQjZaTUovQ0czMnJ1?=
 =?utf-8?B?SzJ1aDZ1SjBqRUo3UXBaWlZuWVNiRkxsZ1k4VlZ1QytYYnpyZVF0aDg0cGNS?=
 =?utf-8?B?TTBiaFEycGxLZW9tTDhZWHkrakplN3A2UGk0NWp2a2RlOEdrTy9YZkZETUlr?=
 =?utf-8?B?eGUxbDRFaGYwOVljK3g3TTRiRC9DVE01REhpWEpFOHA1bkdJUVFVeVUxeG5o?=
 =?utf-8?B?MHhoeFRIUXhJNkwxcUNyN3FhdGRBTWZlMkRza1FnQlJma3orQ0xPSzBkMmZT?=
 =?utf-8?B?aVQrUmN2NWw0Yy9lVjV5cWhOUVdZT3cvcStub2owL0pHMGlicGRtU0RPNlV0?=
 =?utf-8?B?OFAwRFFGa2xuK2t3cGt0dllRL1ZRZ2dRWWt3WWNodml3c0dPMHo3TWJ0UTdn?=
 =?utf-8?B?U2ZtelkxcjZvWUZxSmgwcmRubkR2VUZjWmV4WTRSQ2VUbWk5NDVxdUVPWWNT?=
 =?utf-8?B?dlA1UWNyOGNSZm0zODQ3NWxRSGdnM1QrL3BaZWltek45aDV2RWdQTjlWZTRI?=
 =?utf-8?B?OWJqemw2b0ZCZ1ZyM0pwbXNIYnBOeGdTNDVPdkdSUHhTQzdHSWQ0eGNuU1dP?=
 =?utf-8?B?ci9KS0FBMGlpYkkzUFJYckNQdE9zQndUSTRUQ2RzbFowY2lCTVZvOGhMaWJC?=
 =?utf-8?B?V1h3QmVhSFpzVDhOMnNra2pTWDNGc0RScktuY25EMDNZS1VXc3p5eUpaLzBY?=
 =?utf-8?B?RkQ1ZDNKS3BoVWI1UUpYYWVwdjMwa3kzYVNKVWpVUlBsNTdrM01WajhzRFB2?=
 =?utf-8?B?eklrMk9WcDBXckNZOE9mU1h2YThrNThBOS9CQm1zSXhJdWZ6bmJXZ2F5dytD?=
 =?utf-8?B?UzRWTGZCczZqRGR0ZkFvc3BmWlBSVGQ4cjhLZ1lGRFZLSFdYVFdvZFFORHZo?=
 =?utf-8?B?NUxCbjhXZkVSV0J4VnRzb3d3ZlhUMVAzRlpOcGRuMjhscXQzVmxiMyt0TjNx?=
 =?utf-8?B?VUdhUHZQU1grYVNQZTJVbkJFaFphc3V1Q2FSMnR2WTRUckNKQXFBNlVzWXkr?=
 =?utf-8?B?S204NTdmUXR3VFAxdUFiN3dDWHhmbVJkdmxpUUwvZ2w1TjdWL2ZrVnErMlZY?=
 =?utf-8?B?Um5VOXd5U1d6c1daRXpZZHhwYU56TUNRN3hOSDFGS05zOTkrcFVWQzFXTXpl?=
 =?utf-8?B?d3FFRkdzY0FsVnliVFMxdStnTkFxb2dDc0FFVHJwSWZ6ZGExL3FLblRON3Ra?=
 =?utf-8?B?eWt5aVNHZ1JITFJpbjNWNHk5RjZ2NnorcTYxOUZhVGp5aTMwNjkyUFhoZGtz?=
 =?utf-8?B?NTdhN1luV0xNME5jRWtiVEZ6bmxHWFNnTXRDTys4clNzT1lJQ0V3aGpuYjA0?=
 =?utf-8?B?NXlXdUZXWVM1S3VHUDVDYkdidVVIMTBaZ2hoNERsTmkwMXpXTWk3OGN2M1pD?=
 =?utf-8?B?Z3NuVE9oOWhLTzVuY0lhQ3AxY3lnRWdPN3dDeDZSMlZxRzdkRW9Ob0EvTEhu?=
 =?utf-8?B?Y0NPTDd2S25aaVlTcUhIVEJLLzZycFpkNzBPaE83STdncWdmT2hZenZXTzhn?=
 =?utf-8?B?VTFtNGVKTVNzR3B1ZEY0VVVPY1JFV3Z4bjU0SXhIUFBHTEp4blk2TitUWlZO?=
 =?utf-8?B?WUFBVW1SMUl5N2RzZUFLWmxwSTJGU0pkUjZKa3pWcW03OWRaNGN6a05zb2RQ?=
 =?utf-8?B?VjFHZUp0NVluM3Q3K1cxUGNvT1Rna0V2Qm5TbVlZWk9lMzV5OFZJejgxVHoy?=
 =?utf-8?Q?krE8Q6x7oF8PQOA8=3D?=
X-Exchange-RoutingPolicyChecked: ieJeKSx69SyCLfHhnjVKhJYJx3/mjFdKnY8lEYRLew99H/DAUjr7ul1YGGDnhs7oT3m7nLce/7uyDHjxr3JfGKN7J30XvfSo8K2Tz6FFTKUPCfAH2vIttUPuZQcUj3ts9qr38gsyyuc3HAzcFAuKiwEnqccV63kOEz+bijatDN9cP8TXB6p7ZbozGEJLx537osU1+JgAEt7p93NHnkAuTyn7H3bkz81DORC9bzDOaGvjvSpvF5D+GrKCNYmfEbwJHpflHsjkLbt62mTkhz2i69qOIdgubJvh8v8UOtWlQQ9WNJ3WXR6C3XsrHaBzHBPLwoUhcqDFK6PWJd9nDpUtrA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 467b5e0e-adfc-441b-924e-08df4fa2ce9b
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:01:18.0778 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rBxKEaD3arxagw5+Us47k/7YSG/gdKZGR8yPCvT+CnnZw87c+EdQ5XZo7S8btv0xTKgbVeUBPeVBJx6c3OS75HukKvMvqRQFJ0H4LPDwjK4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB136013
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

[...]

> > index 865b61057566..88e6d706210c 100644
> > --- a/drivers/gpu/drm/i915/gt/uc/intel_guc_capture.c
> > +++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_capture.c
> > @@ -88,7 +88,7 @@
> >  	{ GEN12_SC_INSTDONE_EXTRA,  0,      0, "GEN12_SC_INSTDONE_EXTRA" }, \
> >  	{ GEN12_SC_INSTDONE_EXTRA2, 0,      0, "GEN12_SC_INSTDONE_EXTRA2" }
> >  
> > -#define COMMON_GEN12BASE_VEC \
> > +#define COMMON_GEN12BASE_VC \
> s/VC/VD/ ?
Yup, good catch.

> 
> and if
> #define GEN12_SFC_DONE(n) _MMIO(0x1cc000 + (n) * 0x1000)
> - SFC_DONE(0) = 0x1cc000
> - SFC_DONE(1) = 0x1cd000
> - SFC_DONE(2) = 0x1ce000
> - SFC_DONE(3) = 0x1cf000
> 
> >  	{ GEN12_SFC_DONE(0),        0,      0, "SFC_DONE[0]" }, \
> >  	{ GEN12_SFC_DONE(1),        0,      0, "SFC_DONE[1]" }, \
> >  	{ GEN12_SFC_DONE(2),        0,      0, "SFC_DONE[2]" }, \
> mtl_lists captures SFC_DONE(0..3) always. On the MTL media GT,
> __xelpmp_fw_ranges (intel_uncore.c) has this entry:
> ------------------------------------------------------------
> GEN_FW_RANGE(0x1cc000, 0x1cffff, FORCEWAKE_MEDIA_VDBOX0)
> 0x1cc000 - 0x1cdfff: VD0
> 0x1ce000 - 0x1cffff: reserved
> ------------------------------------------------------------
> 
> So only SFC_DONE(0) and (1) are in the documented range.  SFC_DONE(2)
> and (3) (0x1ce000, 0x1cf000) are marked reserved.
> 
> I don't know how GuC handles reserved registers. Could you please either
> trim the list to (0) and (1), or explain why reading (2) and (3) is fine.
Yeah, GUC generally responds to MTL only with these registers.
I ran tests on all members of Gen 12 and none of them seemed to
respond to the capture of SFC_DONE list on either vecs or vcs.

I'll remove 2 and 3 from the list.

> 
> 
> > @@ -117,9 +117,9 @@ static const struct __guc_mmio_reg_descr gen8_vd_inst_regs[] = {
> >  	COMMON_BASE_ENGINE_INSTANCE,
> >  };
> >  
> > -/* XE_LP Video Enhancement Per-Class */
> > -static const struct __guc_mmio_reg_descr xe_lp_vec_class_regs[] = {
> > -	COMMON_GEN12BASE_VEC,
> > +/* XE_LP Video Per-Class */
> > +static const struct __guc_mmio_reg_descr xe_lp_vc_class_regs[] = {
> > +	COMMON_GEN12BASE_VC,
> >  };
> >  
> >  /* GEN8+ Video Enhancement Per-Engine-Instance */
> > @@ -189,7 +189,22 @@ static const struct __guc_mmio_reg_descr_group xe_lp_lists[] = {
> >  	MAKE_REGLIST(gen8_rc_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_RENDER_COMPUTE),
> >  	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEO),
> >  	MAKE_REGLIST(gen8_vd_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_VIDEO),
> > -	MAKE_REGLIST(xe_lp_vec_class_regs, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),
> > +	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),
> > +	MAKE_REGLIST(gen8_vec_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),
> > +	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_BLITTER),
> > +	MAKE_REGLIST(gen8_blt_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_BLITTER),
> > +	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_GSC_OTHER),
> > +	MAKE_REGLIST(xe_lp_gsc_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_GSC_OTHER),
> > +	{}
> > +};
> > +
> > +static const struct __guc_mmio_reg_descr_group mtl_lists[] = {
> > +	MAKE_REGLIST(xe_lp_global_regs, PF, GLOBAL, 0),
> > +	MAKE_REGLIST(xe_lp_rc_class_regs, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_RENDER_COMPUTE),
> > +	MAKE_REGLIST(gen8_rc_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_RENDER_COMPUTE),
> > +	MAKE_REGLIST(xe_lp_vc_class_regs, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEO),
> a
> Convention for CLASS_VIDEO is vd(e.g. gen8_vd_inst_regs).
> 
> > +	MAKE_REGLIST(gen8_vd_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_VIDEO),
> > +	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),
> >  	MAKE_REGLIST(gen8_vec_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),
> >  	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_BLITTER),
> >  	MAKE_REGLIST(gen8_blt_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_BLITTER),
> > @@ -354,7 +369,13 @@ guc_capture_get_device_reglist(struct intel_guc *guc)
> >  	struct drm_i915_private *i915 = guc_to_i915(guc);
> >  	const struct __guc_mmio_reg_descr_group *lists;
> >  
> > -	if (GRAPHICS_VER(i915) >= 12)
> > +	if (IS_METEORLAKE(i915))
> > +		/**
> Those are kernrl doc comments style.
I assume you want to change the style here.

> 
> > +		 * MTL is the only member of Gen 12 with SFC_DONE registers supported by
> > +		 * error capture in GuC firmware, so use a separate list of registers there.
> > +		 */
> > +		lists = mtl_lists;
> > +	else if (GRAPHICS_VER(i915) >= 12)
> >  		lists = xe_lp_lists;
> You never mention other gen12 platforms (TGL, RKL, ADL, PVC), and this
> change is gonna affect them as well.
Yeah, this should land in the commit message. The GUC still only
ever responds to this on MTL and I found no trace of anybody
ever requiring to have these registerscaptured on other
platforms.

I'll also CC GuC folks in the thread of v2.

> 
> >  	else
> >  		lists = gen8_lists;
> 
> 
> 
> 
> 
> -- 
> Best regards,
> Sebastian
> 

-- 
Best Regards,
Krzysztof
