Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A0D606A6A1
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LikIuXT6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9522110E31E;
	Tue, 15 Dec 2026 23:16:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEE2710E314;
 Tue, 15 Dec 2026 23:16:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797376585; x=1828912585;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=PV60MgMVCPz2hVLnsG/wkaAwLCBfoZkUY/DIXNS5vDI=;
 b=LikIuXT6wVphk+Nu2ImcITSLAavuYZq8+g32z2X/r3hnpawJ5tCR0hA7
 xox31IsJBKTvfWTsgC//+OxZYYU/QtrSKe9hy/FAb3CjTHbDgMepPbcRu
 pKBA0n9gELrBG6yYiHZ92lG3zNH5XKtHfm0fEsisBybj4v/zy4BlVN9ti
 uePezcSY3zpJJyWFo21SPHb3t9TWuRN25S8Eu96DgALC/H4Ax2HOQA6lj
 O03ggKauFJI22SLURMlTSPlCEbFYIwgf3Cw2NcBJeL5qgZ5/Q5CPbyfE0
 RxBYpuilwRISYZSBRM72feFzdJfvDr8++sADcqK3RaD2vdKfY150tVckc Q==;
X-CSE-ConnectionGUID: fdmo16cgQaGqyq0dSGMZpg==
X-CSE-MsgGUID: ujF6T78LRuOJVWM6HxqiQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6345193"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6345193"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 15:16:24 -0800
X-CSE-ConnectionGUID: 40UD5C4IS6C0QocuEN4bXQ==
X-CSE-MsgGUID: rLkpI6OhQo+8nIamcU8T7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17104475"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 15:16:24 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:16:23 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 15:16:23 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.23) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:16:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OH8nn39hm3wYeuMPqLSr3UckM3QYf+Etw5hIuXVmS12H567Uh5x1OotbWhPM41AsaJ82Zgwnb6cxgU+DGhmFtE3WUaXsA4AXnHTPgrWyFVu8mKpocIp5yJ3Qk0AnL3f3OQFbRJvTTol6Wm375F7P6GhddGVbCiVhSbvNvbZ+JYNholrRscOs/iDvpxJEP6gHy0v6kSyUPndhzwu/o2l0zL4r1+moChd63Mr3ZKo94klIeThfsNsISluwIucxsZSabVH0ezhWyTGblBjbpM+vyp5lgUSNZa2YqFtvuN+JsIuw23PiZueykclIK86PbXgJzwqifO1Mxa76CddT7ssNNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PV60MgMVCPz2hVLnsG/wkaAwLCBfoZkUY/DIXNS5vDI=;
 b=NTzPX5Le9MDCcr1VAf353XBKY+RMiFk5EWZGVGl8nRkiAjyQbfavLNM/QN7BggV3AIR4Xrt+UUoJypPCjuGIj4ikVRM0z12q+zwXLBHMFEthf4dEBh4mcwLdzVinm1TiT0Xq5J4kl76l5cHZ426+05HHs+PekuNCW5bWPSPfNGDjHcmqvvCf+uerb9Eh+vBgTAujxvYqJe0GoBLoVaSpHtFIc9p/MGCGs+1rBkCOqsrUIqF1ymqsAU4HAJw6xqkhXfuqa3Yhh2yLQhY9Jw+Yng92FnfNsirDy1szt1LpxpdFIC8ywOR5W5JSnQqLBPULwb9Vo22vtN0FPYdKFzy0/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by IA1PR11MB8832.namprd11.prod.outlook.com (2603:10b6:208:59a::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 23:16:13 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 23:16:13 +0000
Date: Tue, 15 Dec 2026 15:16:11 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Bagus Hanindhito <hanindhito@bagus.my.id>
CC: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH 1/2] drm/xe: Limit the sg segment size of dma-buf
 mappings of TT BOs
Message-ID: <ayHKO6q8RPFWu81M@gsse-cloud1.jf.intel.com>
References: <20261208-xe-dmabuf-segsize-v1-0-e2c3d54001b5@bagus.my.id>
 <20261208-xe-dmabuf-segsize-v1-1-e2c3d54001b5@bagus.my.id>
 <axonTU2xuyd+3fW/@gsse-cloud1.jf.intel.com>
 <CAPAXV5mC-mhYs2W-b_UZJgs5cEsXmoE3uEhxmQLfG_rhVdHgxQ@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPAXV5mC-mhYs2W-b_UZJgs5cEsXmoE3uEhxmQLfG_rhVdHgxQ@mail.gmail.com>
X-ClientProxiedBy: MW4PR04CA0329.namprd04.prod.outlook.com
 (2603:10b6:303:82::34) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|IA1PR11MB8832:EE_
X-MS-Office365-Filtering-Correlation-Id: 79c1beee-bb99-4ea0-636a-08df5b01693c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|6133799003|261022113327099003|261026121527099003|261026140227099003|261021123027099003|261022105027099003|261022075727099003|261021121427099003|22082099003|18002099003|56012099006|261009223027099003|261028144727099003|261102130727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: sJBtB20RCTiKLdcF7KysjBi4DvrYMEoh1ljrvwL9pRm8OFpI+Igga+Tdt/gLTfp3c2SWAkaACJKYkVS/O920QnFWXmmXpa53EYD0Q8TY/wdpHhhX9/mEvdO8V0xgizqRfE/eStv1rR1/ctdWvATLubyCHfAIXdS4Y4SV8+DqdvEXKHKM8wy2YzfC1UXsMr4YbbbtQ+xH5d3WD+ivudhvyJ7MSN9J3ZIEbyglUrpetEIz19LHH7pMGOh3UVfTbbtwZDzvWCnmXqBFhRdfu1jIrLZvIKa+UF23G6OtKPDIW8X+NgMGuTB/60NJucZLzOOhS5jK6PrihqlnyyRr8T3T/Lx8o0P4NH8ppDl5rIaG9kNyTmfLTVAtcTgYJtJSA4pHV3pWq1icCYW6iU9oqfOhTG7yYr/zgHSIbOaRkDnHhqkUP6iruDY66ZI4PFRhj/b96Er6bnrZR6+UabDWfznGD9TBb72xe9CMQCdRi3L28sZ5+8pJGyAUHXrzRzH7q2S0lmLDNo28lJmmpZ0FQkiDVO+qbVow03D3Vd6vj+TRCiT+zaUy31KchsruIxjdCxqbUJNmmPfC3hc8jvn7/jueraLTHvsHeES/SDAIBdrIR6yybTHXtA6KknPUmymxvR+C
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(6133799003)(261022113327099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102130727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WUFmeU10c3FUc0NzZnA1TnJ5RXMwc25ON0ZHUWt0cDJRalpQZUR5N0k4MWpD?=
 =?utf-8?B?cTZySzFqdXNjemxOTUZPMk90QTZtUGtWcEdmNU9rb0ZCM3VOSXNNQkMwREt0?=
 =?utf-8?B?aFQ3TGI4TXM5WWFBSjcwb05ERm1SN05CNWRPd2Yxb2RwTUN0aVNtWS9hcm1o?=
 =?utf-8?B?aUpYSWw0L0NidWRuSUVzS1Vzckg1WXBpZURqQTQ2cGhiaUtLckxGbVNhY3Uv?=
 =?utf-8?B?RDFQWEE1bzRieitqRnlsNVZYK2VDRjhURHRaVVl6a20xMEtBTWR3QUo2RjRq?=
 =?utf-8?B?MTJkS0N1S2REbjJ2M1BGelRFbWtnQ3NYU0VGRVdsMzFqVGRWbVJpaGY4ejlx?=
 =?utf-8?B?eWNoVVJqUUM5a0h0RHVQTEZlRU1uMmNLMmpOYVlEYlhzMFAveW95Uzh2VXgr?=
 =?utf-8?B?YkVJeG53ZHkzWE1FbmRGVWw3akRrYkdWZjd1YklsbDF5d25pS2xrV2VSSncr?=
 =?utf-8?B?b3ZIZ3FRMkxuNFhnaHBqZVd1YWRZQjI5dGJuU3RibFV3bDVTU0FCc2E4N28x?=
 =?utf-8?B?MTFlTVpjTXBLamxoRFBUV0FCMWtraWNpYUkyaktKK3FJditVWk1za2xib0N4?=
 =?utf-8?B?WGVzSW4rTDhJSmRmZHV1c25wOE9iVG9wUStNeDVsTGFaMlVOZG5zMGdCQXk3?=
 =?utf-8?B?SmlNejRRcFdaSzhtSmJBelVDQU5SRHJjQUtVenpsT3d3U3JjNTNTb2o0cDFt?=
 =?utf-8?B?NDRWbnBEbmlRWEFMSFllMTY2SThZNU91bm05NWtHWGtZcTNjelY0K2V5N0VB?=
 =?utf-8?B?UGNEb1BCMm5xdEpWUmhxeTNRS3lRQTZTRlByT0xVQWpuZ3U3RSszcDJGOENa?=
 =?utf-8?B?ZTVSQTNDRVZScitDSkFidGRvUFlZbXc5M2xwcnlxOEpacTNGZ1c3Q1dTa2tn?=
 =?utf-8?B?N25YZU1yNE1wRDFJd3hhaDRLYWwxUU5QTE5lcnRVVlgzWkc3U3VRcTFlNWxn?=
 =?utf-8?B?YXl6L2doemphU2wxcDF0UU5peEdCcFFnV1lLVnQ4SW5LTXh4T3lDNlJSMVor?=
 =?utf-8?B?K1M3ZGZYRkRUanNSZjdZUjdWcmZpdS9CVmdHbHpKQnhLM1d6anNFOHVsLzBl?=
 =?utf-8?B?L2xGbHNCWVhVQW8ra3Z5alRoYnBpUXd5YzFFUVdLNk1JNTBlSlMwTTNCcVdU?=
 =?utf-8?B?RGIxR2xBaDgvZ2ZvK21XdjArYnQ4aC9PNkdjWENQMUVxOWJhMjFmWnZQbHg3?=
 =?utf-8?B?TG9PdWd4TGx4aFozSjNoc1JHK0NYcHlyZGJKT3hLM1QwR1RTNThKRGwxd1dj?=
 =?utf-8?B?bTZLTGRsUDA2Y1p3Wk04bDFIVzlOOGJjRGlvUnNnTkNaWHFhK2tNV2tUenFl?=
 =?utf-8?B?YVlaNGZnVy94a1RHTVl5UzQ3NGhLd0FVTHpmSVZoUmpjSVRzcDR4MVNEOVNB?=
 =?utf-8?B?OTExOFhDMzh3UUdkbFpoUGRUL0kveDlIL1piYTBVVHlCenY3NXNtaGoyVW4r?=
 =?utf-8?B?WUpVR3Ayano3alVFQ3BNTDZWWTErUmtwdkVMUlRMdndpTWNWUVFlTVM5RGdV?=
 =?utf-8?B?bnJqeExnMzRQTmN1cjJUekVDZ0xnZnVmTEZsZDhCMi9DbUU5cUphbVZISXNN?=
 =?utf-8?B?OVlCWG5TSEI2SVREeVRLQnNLV2xXc0JVMlJnZEd0L1hEbDNIMW0vQ1B2RmU1?=
 =?utf-8?B?RmhGVGlzL0c1aWF6VEVUdjQzc1h6ZEpMYVJKTDBid2JBaWI1cUdENkh3NFNN?=
 =?utf-8?B?Q21wVmVvT2lKalZmV0lWd00xVVpPelkyaXhCcURoK2JpdUxNZTJCSWp6R3dz?=
 =?utf-8?B?T2xDM0wweWVST0c2QkpteEZGem91a1dad3JiVmh2ak13WjgvWXhMS3d5Z3FQ?=
 =?utf-8?B?Z3Q3d0JHc3ZsZE9OUitiZWdGNVFTVVVZbm96Q3FtNU1oSEdtaW1kc2NuOXZZ?=
 =?utf-8?B?cVFFako2UElvRmlBY2tsc1hqTlJpcDdRS1dSNStlTDlKZElMbjlNUUtYbmFV?=
 =?utf-8?B?V2xSTm00dXozNHp5RG9ucVFQTUlYcXhMRjRaWFEwaXlUeXhLRUQyZzdXSU9L?=
 =?utf-8?B?NW56ZkZ0UGxKWUN3UkE5dDBQWlh2ZktOMkR1VTZqVzF3MHRoQjRidlQxV0JC?=
 =?utf-8?B?aDQ5em5TQnNPeFdkWERwMU5hNlZibW1UanJDNEF2SzlnNzF0bkRUQWtmOUNC?=
 =?utf-8?B?ZEZiS0Y3Y1ZlLzZSdGJxZVBGT3kwaFJiYm1aVnJyN3lWcmFDVWdWZzdXWFR3?=
 =?utf-8?B?cjVIZVpRenhEM0cyQkxONHlsa2hMQ21OWWgrd29laDBWZUFDS3lOK3NyRkdY?=
 =?utf-8?B?U1VPTXBVVDU2dmovdklLUEFXaCtneXoxbW04Ukt6V29mMnd5TEZNWTRhTmRV?=
 =?utf-8?B?dW4vTDdsdnZIMW1qOE50bTM3bFNnNlRCZWIxbzUydVVaU0lON2Uya3Q1TUU5?=
 =?utf-8?Q?8td5c1p4Jv10E9nw=3D?=
X-Exchange-RoutingPolicyChecked: cOiz1EMAJxHc5G/9sWyGpcmT8zASahVtKgeila5PzA772uNWjnDmH/LbdWdHw21rIcWlaljB5bSxrB9uttlc6OWcFnJl29MUfCVTdO6irzFnCHOTSq/7CarKoGkGiRigUZNOzuZHnJb3XN/mjCNclqVL94fSFjmii3YokJa+yvpEco/duhbim+vaQ88RGYhMB0qzItE48FrpYYcSsjfuX9bo9y0PMSKQUvJkoFeJVdXpZYFGBGxkp4gavg74BP1C+5m3S78nXn82oncJ7ghPb08wbdjD1BIoZEyYdrI+VKEWwIrrfB401NOpwVVmNp374eM+6ayT0WGIki/GOwLaNQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 79c1beee-bb99-4ea0-636a-08df5b01693c
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 23:16:13.0525 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZPN81+2Kyizq5g314x+u4KxwLS27AW9rQnWmV5rFCaBxxdQ7da5Vg9B7ecwYgLD3DnPlfaVCxXR1h8zZ2bZO3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB8832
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 01:10:59PM -0800, Bagus Hanindhito wrote:
> Hi Matt,
> 
> Thank you for the review, and for the Reviewed-by on patch 2.
> 
> On Wed, Dec 09, 2026 at 08:15:09PM -0800, Matthew Brost wrote:
> > On Tue, Dec 08, 2026 at 07:55:24PM +0000, Bagus Hanindhito via B4 Relay wrote:
> 
> [commit message and diff trimmed]
> 
> > I'm little confused by the problem here.
> >
> > Xe set dma-segment size here:
> >
> >  677 static int xe_set_dma_info(struct xe_device *xe)
> >  678 {
> >  679         unsigned int mask_size = xe->info.dma_mask_size;
> >  680         int err;
> >  681
> >  682         dma_set_max_seg_size(xe->drm.dev, xe_sg_segment_size(xe->drm.dev));
> 
> Yes, and that part works: dma_set_max_seg_size() stores the value in
> dev->dma_parms->max_segment_size, and dma_get_max_seg_size() reads it
> back (include/linux/dma-mapping.h). On this machine it is 0x7ffff000
> for both GPUs.
> 
> > And drm_prime_pages_to_sg should fish out this value, right?
> >
> [...]
> >  861         if (dev)
> >  862                 max_segment = dma_max_mapping_size(drm_dev_dma_dev(dev));

Actually upon 2nd thought isn't this just in drm_prime_pages_to_sg?

e.g., Shouldn't this be s/dma_max_mapping_size/dma_get_max_seg_size?

Maybe send this one as follow up.

Matt

> >  863         if (max_segment == 0)
> >  864                 max_segment = UINT_MAX;
> >  865         err = sg_alloc_table_from_pages_segment(sg, pages, nr_pages, 0,
> >  866                                                 (unsigned long)nr_pages << PAGE_SHIFT,
> >  867                                                 max_segment, GFP_KERNEL);
> [...]
> >
> > i.e., after Xe calls dma_set_max_seg_size, shouldn't
> > dma_max_mapping_size return the same value as xe_sg_segment_size?
> 
> Good question. The short answer is no: they are two separate limits,
> and drm_prime_pages_to_sg() only looks at the one that xe does not
> set.
> 
> dma_max_mapping_size() never looks at dma_parms. It asks the DMA
> backend instead (kernel/dma/mapping.c):
> 
>         if (dma_map_direct(dev, ops))
>                 size = dma_direct_max_mapping_size(dev);
>         else if (use_dma_iommu(dev))
>                 size = iommu_dma_max_mapping_size(dev);
> 
> This is the largest single mapping the backend can handle. In the
> direct and IOMMU backends it is only limited when swiotlb bounce
> buffering is involved: iommu_dma_max_mapping_size() returns SIZE_MAX
> unless the device is untrusted, and dma_direct_max_mapping_size()
> returns SIZE_MAX unless swiotlb bounces for the device.
> 
> On this machine, the IOMMU is in DMA translation mode and both GPUs
> are trusted, so dma_max_mapping_size() returns SIZE_MAX. At line 865,
> that is passed to sg_alloc_table_from_pages_segment(), whose
> max_segment argument is an unsigned int. That truncates it to
> UINT_MAX, and sg_alloc_append_table_from_pages() aligns it down to
> 0xfffff000. So a single segment can be up to 4 GiB - 4 KiB long.
> 
> I also checked this on the running kernel. A bpftrace probe on
> dma_max_mapping_size() shows both values for the same device: it
> returns SIZE_MAX, while dma_parms->max_segment_size is 0x7ffff000. The
> result is the same for both GPUs.
> 
> xe_sg_segment_size() itself shows that the two limits differ. It
> starts from min(UINT_MAX, dma_max_mapping_size(dev)) and then halves
> the result, to 0x7ffff000 here. The comment in xe_bo.h gives the
> reason: the padding in iommu_dma_map_sg() can overflow sg->length. xe
> passes that halved value to dma_set_max_seg_size() at line 682 above,
> but drm_prime_pages_to_sg() never reads it. So the TT dma-buf export
> path does not get the cap that xe applies to its own TT sg tables.
> 
> Why the size matters: iommu_dma_map_sg() makes sure that no segment
> crosses the importer's segment boundary, which is 4 GiB here (the PCI
> default). When a segment would cross it, the IOVA of that segment is
> moved up to the boundary, and the gap is added to the previous
> segment's 32-bit sg->length. With segments of up to 2 GiB - 4 KiB, a
> segment plus its padding stays below 4 GiB. With segments close to
> 4 GiB, the sum can overflow.
> 
> Two more details:
> 
> - The limit has to come from the importer. drm_prime_pages_to_sg()
>   takes it from the exporter's device, drm_dev_dma_dev(obj->dev), but
>   the table is mapped with dma_map_sgtable(attach->dev, ...), and the
>   padding follows the importer's dma_get_seg_boundary(). That is why
>   the patch uses xe_sg_segment_size(attach->dev). With the two B70s
>   here, both devices give the same value, so either would work on this
>   machine, but they need not be the same in general.
> 
> - The IOMMU code does not fix this later. iommu_dma_map_sg() does
>   consult max_segment_size, in __finalise_sg(): it checks the limit
>   before merging segments. But it has no step that splits a segment
>   that is already too long. And the overflow happens before that, in
>   the padding loop, where the overflows_type() and check_add_overflow()
>   checks added by 1c8f6308e557 catch it.
> 
> These are the symptoms we saw in issue 9944 without the patch:
> 
> - On 6.17 (without 1c8f6308e557), the hung process was in
>   xe_vm_bind_ioctl -> ... -> xe_dma_buf_map -> iommu_dma_map_sg ->
>   intel_iommu_map_pages, and the log was flooded with "DMA PTE ...
>   already set" warnings.
> 
> - On drm-tip, the process was killed after 56 minutes. A stack sample
>   showed VM_BIND in xe_dma_buf_map(), building the sg table in
>   drm_prime_pages_to_sg().
> 
> With the patches applied, the same tests pass (patch 1 on 6.17,
> patches 1 and 2 on drm-tip).
> 
> One change for v2: I will round the limit down to a multiple of 2 MiB.
> Sashiko pointed out a side effect of the v1 cap of 0x7ffff000, and I
> was able to confirm it:
> 
> - The v1 cap can cause padding at a 4 GiB boundary that is not a
>   multiple of 2 MiB. That padding shifts the DMA address relative to
>   the offset in the BO, modulo 2 MiB.
> 
> - For a BO bound at a 2 MiB-aligned GPU VA, the shifted ranges cannot
>   use 2 MiB GPU pages, because xe_pt_hugepte_possible() needs the DMA
>   address to be aligned where the VA is.
> 
> To check this, I traced the sg tables returned by xe_dma_buf_map() in
> two tests on the second GPU: a probe that maps a 12 GiB host USM buffer
> (run three times), and a copy test that copies 4 GiB + 4 MiB, 8 GiB and
> 12 GiB between host USM buffers and a device buffer:
> 
> - With v1, in one of the three 12 GiB probe runs, there was 8 KiB of
>   padding after two consecutive 0x7ffff000 segments, and the last
>   5.04 GiB of that buffer was shifted.
> 
> - With v2, TT input segments are capped at 0x7fe00000 on these GPUs. I
>   checked all 12 traced tables of 4 GiB or more from the two tests. In
>   every one of them, the DMA address minus the BO offset stayed
>   constant modulo 2 MiB.
> 
> - The copy test passes at all three sizes with both versions.
> 
> In v2 I will also add the dma_max_mapping_size() versus
> max_segment_size explanation to the commit message of patch 1, and
> carry your Reviewed-by on patch 2.
> 
> Thanks again,
> Bagus
> 
> On Wed, Dec 9, 2026 at 8:15 PM Matthew Brost <matthew.brost@intel.com> wrote:
> >
> > On Tue, Dec 08, 2026 at 07:55:24PM +0000, Bagus Hanindhito via B4 Relay wrote:
> > > From: Bagus Hanindhito <hanindhito@bagus.my.id>
> > >
> > > xe_dma_buf_map() builds the sg table of a BO in XE_PL_TT with
> > > drm_prime_pages_to_sg(), which merges physically contiguous pages into
> > > segments of up to UINT_MAX & PAGE_MASK bytes. When the importer is
> > > behind an IOMMU, iommu_dma_map_sg() pads segments so that none of them
> > > crosses the importer's DMA segment boundary (4 GiB for PCI devices) and
> > > adds the padding to the length of the previous segment. With segments
> > > larger than 2 GiB this overflows the 32-bit sg->length.
> > >
> > > Without commit 1c8f6308e557 ("iommu/dma: Catch scatterlist length
> > > overflows") the length wraps, iommu_map_sg() maps less than the
> > > allocated IOVA range and the error path frees the IOVA range without
> > > unmapping it. Every retry of the mapping then logs
> > > "DMAR: ERROR: DMA PTE for vPFN 0x... already set" once per page. With
> > > that commit the mapping fails with -EINVAL. Either way a second GPU
> > > cannot import the BO.
> > >
> > > This is the overflow that xe_sg_segment_size() already avoids for the
> > > sg tables of xe's own TT mappings. Build the dma-buf sg table with
> > > sg_alloc_table_from_pages_segment() and the segment size limit of the
> > > importing device.
> > >
> > > Seen with two Arc Pro B70 GPUs and the Intel IOMMU in DMA translation
> > > mode: an 8 GiB host USM allocation in a Level Zero context spanning both
> > > GPUs, used from the second GPU, made VM_BIND on that GPU fail. With this
> > > patch, host buffers of 4 GiB + 4 MiB, 8 GiB and 12 GiB copy correctly to
> > > and from the second GPU, with no DMAR errors.
> > >
> > > Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
> > > Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9944
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Bagus Hanindhito <hanindhito@bagus.my.id>
> >
> > I'm little confused by the problem here.
> >
> > Xe set dma-segment size here:
> >
> >  677 static int xe_set_dma_info(struct xe_device *xe)
> >  678 {
> >  679         unsigned int mask_size = xe->info.dma_mask_size;
> >  680         int err;
> >  681
> >  682         dma_set_max_seg_size(xe->drm.dev, xe_sg_segment_size(xe->drm.dev));
> >  683
> >  684         err = dma_set_mask(xe->drm.dev, DMA_BIT_MASK(mask_size));
> >  685         if (err)
> >  686                 goto mask_err;
> >  687
> >  688         err = dma_set_coherent_mask(xe->drm.dev, DMA_BIT_MASK(mask_size));
> >  689         if (err)
> >  690                 goto mask_err;
> >  691
> >  692         return 0;
> >  693
> >  694 mask_err:
> >  695         drm_err(&xe->drm, "Can't set DMA mask/consistent mask (%d)\n", err);
> >  696         return err;
> >  697 }
> >
> > And drm_prime_pages_to_sg should fish out this value, right?
> >
> >  850 struct sg_table *drm_prime_pages_to_sg(struct drm_device *dev,
> >  851                                        struct page **pages, unsigned int nr_pages)
> >  852 {
> >  853         struct sg_table *sg;
> >  854         size_t max_segment = 0;
> >  855         int err;
> >  856
> >  857         sg = kmalloc_obj(struct sg_table);
> >  858         if (!sg)
> >  859                 return ERR_PTR(-ENOMEM);
> >  860
> >  861         if (dev)
> >  862                 max_segment = dma_max_mapping_size(drm_dev_dma_dev(dev));
> >  863         if (max_segment == 0)
> >  864                 max_segment = UINT_MAX;
> >  865         err = sg_alloc_table_from_pages_segment(sg, pages, nr_pages, 0,
> >  866                                                 (unsigned long)nr_pages << PAGE_SHIFT,
> >  867                                                 max_segment, GFP_KERNEL);
> >  868         if (err) {
> >  869                 kfree(sg);
> >  870                 sg = ERR_PTR(err);
> >  871         }
> >  872         return sg;
> >  873 }
> >  874 EXPORT_SYMBOL(drm_prime_pages_to_sg);
> >
> > i.e., after Xe calls dma_set_max_seg_size, shouldn't
> > dma_max_mapping_size return the same value as xe_sg_segment_size?
> >
> > Matt
> >
> > > ---
> > >  drivers/gpu/drm/xe/xe_dma_buf.c | 24 +++++++++++++++++++-----
> > >  1 file changed, 19 insertions(+), 5 deletions(-)
> > >
> > > diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
> > > index 90c9b90de..1339b0b48 100644
> > > --- a/drivers/gpu/drm/xe/xe_dma_buf.c
> > > +++ b/drivers/gpu/drm/xe/xe_dma_buf.c
> > > @@ -138,11 +138,25 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
> > >
> > >       switch (bo->ttm.resource->mem_type) {
> > >       case XE_PL_TT:
> > > -             sgt = drm_prime_pages_to_sg(obj->dev,
> > > -                                         bo->ttm.ttm->pages,
> > > -                                         obj->size >> PAGE_SHIFT);
> > > -             if (IS_ERR(sgt))
> > > -                     return sgt;
> > > +             sgt = kmalloc_obj(*sgt);
> > > +             if (!sgt)
> > > +                     return ERR_PTR(-ENOMEM);
> > > +
> > > +             /*
> > > +              * Limit the segment size for the importer: iommu_dma_map_sg()
> > > +              * pads segments so that none of them crosses the importer's DMA
> > > +              * segment boundary, and the padding of a segment close to 4 GiB
> > > +              * overflows sg->length. See xe_sg_segment_size().
> > > +              */
> > > +             r = sg_alloc_table_from_pages_segment(sgt, bo->ttm.ttm->pages,
> > > +                                                   obj->size >> PAGE_SHIFT, 0,
> > > +                                                   obj->size,
> > > +                                                   xe_sg_segment_size(attach->dev),
> > > +                                                   GFP_KERNEL);
> > > +             if (r) {
> > > +                     kfree(sgt);
> > > +                     return ERR_PTR(r);
> > > +             }
> > >
> > >               if (dma_map_sgtable(attach->dev, sgt, dir,
> > >                                   DMA_ATTR_SKIP_CPU_SYNC))
> > >
> > > --
> > > 2.51.0
> > >
> > >
> 
> 
> 
> --
> Bagus sent from mobile; apologize for brevity.
