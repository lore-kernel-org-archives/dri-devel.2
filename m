Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EC7606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cuF5/I7w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C531710ECAD;
	Mon, 14 Dec 2026 23:00:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C98310FB22;
 Mon, 14 Dec 2026 23:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797289217; x=1828825217;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=erO+N8qjZUBSh6xwiC8a/TAn4EssuTwq1XMgaHJrJ/w=;
 b=cuF5/I7wTCfTchzc+MmSUT1DG8CcOwm6Y3AkjXJtt9olegXjhTyq/9lf
 UGf+fsl9g6n/EB3NSQxID1z7M8RxThHCpgEUTlDJ6kmc6y6tGXIxsL9DC
 HnuDg3hQBHL8yNLoTLMO6Ysj5ngmLYEJH5w+42vjCz5yLoTcN36+S179q
 p7ufhq6Zet6ll+kg3r8lKdoI9nAaWn7mivQYFYhFczk6Jx++F/WNfP+GE
 6ycZVdzlAJ0+t9ImL/s5w2hixVgKBF4tp4eru5okqMgnueGrAI1hZd5bp
 HQ5J90enupa2gxhzwcgadetqm/DNeQamxLDEBMOVZMXqq/x1BATDL6yj4 A==;
X-CSE-ConnectionGUID: PidlEwJkT0GA1bHoSSYWtg==
X-CSE-MsgGUID: I45ytLT9S+up+gX57e+o8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="1093801"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="1093801"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 15:00:15 -0800
X-CSE-ConnectionGUID: kW7FCUyfTXuM1axwaZpVjQ==
X-CSE-MsgGUID: 9PbkyWjkSOy6o6heuHf3fQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16592228"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 15:00:16 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 15:00:14 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 15:00:14 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.10) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 15:00:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S88zmxBlyQaA04RsEyz4hVUur2pQX0E2+4X8sxegzb+PrChRqUSQKJLx2F6ZfBQFX5hgPqZumTzUnxs/SxEb+dTMZnxja4oykB37Si/ilIDw44iEy0n12YMU2+Yx/mF5k5rYeaqRTVNJpnOJ2uUi4zQbArSxgiMX454cjVG9OvQMs90uZLT8l8PVqkLwRwX+B0RyRgHCxqWEpxrthdW7yJfjDRcmbPsE3yCJqrZoxGEHXkZpx8Jo53wgskft6zUk0DrtntzG6fU57SGlXTNJ0ggdH94GiJIojzdJqy3CyeBFFMAYXReerrQMnxAD7Y1S5V0CKZeZIMYfQxn7CWIufw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C5IwzfYATC4GxsweQK10Gc9qsTDzmsJQCDewbIp0qvc=;
 b=uRlL6h3gn9jC1/w/zbeqXpvdk1Z4EnjXAtCCpSYSymCoEPsGbCBew2vlzxvuzeI+Q0XA3NTOpQDXrdwAOrahxPL50xvnWgORHkkaM4y8JVFFGNwQLxdfXgaZgfrLl+WzW8roaHT2eU7MBxXmaRORKDZRPpihkRUwVoZ6qpVLPKoPPXN9JVEVde5WSjrCvl5b435oDDccopfnVy0uaRfGpuk42ejtqWIkAHDjyORjAKHJ6688tIhpkBcxhG1/uSK4SsWpKjPgb+TZ5ZwF8HaB9ImL+aCdCcgTj/JA01x1pi4VseBo/7Zyd2rfZtIM9VN4mGBNOaRJyhaf8wZ9X7Bfsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SA3PR11MB992399.namprd11.prod.outlook.com (2603:10b6:806:58b::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 14 Dec
 2026 23:00:06 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 23:00:06 +0000
Date: Mon, 14 Dec 2026 15:00:04 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Natalie Vock <nat@pixelcluster.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>, "Arun
 Pravin" <arunpravin.paneerselvam@amd.com>, Matthew Auld
 <matthew.auld@intel.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, <linux-kernel@vger.kernel.org>, Thomas
 =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v8 08/29] drm/ttm: Add ttm_bo_defrag()
Message-ID: <ayB09GCTGu7QS0Zj@gsse-cloud1.jf.intel.com>
References: <20261211065042.961733-1-matthew.brost@intel.com>
 <20261211065042.961733-9-matthew.brost@intel.com>
 <nKSN4IeESQq6ZYLaLukC3A@pixelcluster.dev>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <nKSN4IeESQq6ZYLaLukC3A@pixelcluster.dev>
X-ClientProxiedBy: MW4P222CA0006.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:303:114::11) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SA3PR11MB992399:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c3befd7-afc4-420a-483c-08df5a35fea8
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|7416014|5023799004|4143699003|11063799006|56012099006|6133799003|22082099003|18002099003|261026121527099003|261022105027099003|261026130827099003|261021135927099003|261026135527099003|261021123027099003|261021130227099003|261021133027099003|261022075727099003|261022113327099003|261022115727099003|261021121427099003|261026140227099003|261028144727099003|261009223027099003|261009221727099003|261102123227099003|261102130727099003|261009220027099003|261009223327099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8Qyt6l2P/uRben5VAIDOzeXVtbCd9niWAUZratCMgJYTZ5xbddv8+QEs0eyx+FDcULS8y+qvDQL5CS4FZwxFYIQDgcde7BNF/7ArkSeQxT8SPlyNWuWXMFiXiTOoWDv0apSk144eLHIEc2vC0apJg8spExKl5KCq7U46N8Y/qrfodKW+ZGzGzJkEZNbxDUq711ODWmsyAS/J+coknUKmKTwFC68fNtR/+eNqaz/IDelW84CZY94EPcQpLUyYs17mXcOofDUlAfSpfAYYz0GKHL6fec5cfmzg/yuOStEtzDAtoyAiW9fFfoRSvsAmEWqtelKrrb7066QCQwbm95ypyg9O8K1zTIuSHm/Z7fSUeCfXfwPEqarJZwHKe5BdVeK9AQxsGOPV/eGrS6noXgdTIwAQkOar8s0tw/99Yq6xTpSH4edGWALhLyim0i4lyaf7qyZIUBIC6UYKdIF7S8hd6XwreJ3v0Fm3ygrznsAr0/AtmMkezBAs1PWdgRVB8P+/s4Y80kstS/NdAWr6MLGC7nLSsHkE/hXpoAd/jzQcZEhCSSPVmUbo/BqWeRmnDnqGlfgAATun9cp49THVndbl1b9Vr+H++XTDFX81A50uArWf+zZQR4WDEL3cxcsy8KUw+7EpQJ8IZE5y5jttFa5tJodx4f9BL+7Q+5jLJJ9FAe8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(5023799004)(4143699003)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261026121527099003)(261022105027099003)(261026130827099003)(261021135927099003)(261026135527099003)(261021123027099003)(261021130227099003)(261021133027099003)(261022075727099003)(261022113327099003)(261022115727099003)(261021121427099003)(261026140227099003)(261028144727099003)(261009223027099003)(261009221727099003)(261102123227099003)(261102130727099003)(261009220027099003)(261009223327099003)(261009221227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?h+xtu3WR+brLsrefbzAjiSkfyDDM6TCfb12ILclhRfxJhxNhs2OwjApG6T?=
 =?iso-8859-1?Q?ZzvrTE21K5lcrsABfF248urJN8hLygHKSmmwxWPUuPG8XGRjKJNbNfyGp1?=
 =?iso-8859-1?Q?EThKHPHdfVDQOkKHqItv9n79VFxrQsXnVkK1edBOoy/lIZMgHbCujQ4BM4?=
 =?iso-8859-1?Q?d/iJSSMDHHGHqpiU6DxPD4o/KQyMTO8oz5j0wlS8Msw34CsRDEhllXrH7k?=
 =?iso-8859-1?Q?ODjCxBEHDVi3g4Rf7rMPMlwpOVq0UsdkgWXSs0S04dhO88QhkKn4Bzjd16?=
 =?iso-8859-1?Q?zbgWd+C00qKMyz60UCgZZJx7QHbP/oKqgE5/PJlEJgw5Km/FS75wuyYlMc?=
 =?iso-8859-1?Q?wsbUHii3UXtET5yI+nbLAC6qrKXdW8WVb9dEHbDkksZNQgh1EPlnSg3Vp4?=
 =?iso-8859-1?Q?KlvugFgKXB1GSVA48hQ6XaG6AjuYTdORxrJDRlLL0HGvFQ4ieOlHaVi7iC?=
 =?iso-8859-1?Q?VZRQEltKw5+S0+9SvjUsCsE6yybtzPKa7ujCKVWhwSeRZ36//1Yb71/Rqk?=
 =?iso-8859-1?Q?sKBGvcvyszZ8JXlHHwFm0Dopra2Lg0bZD42XMFNIZ4pF/slg9RoR/2I83J?=
 =?iso-8859-1?Q?SWMfoPcLN/zSBP9zJrnBtTYCuj0aMZJHKu3Wo77oCJ4UQpmPbfpFOqhAcg?=
 =?iso-8859-1?Q?StU80trHsriLr05qT7CqNt4RMg+HWsRMCDw9OrJztcwxW0d7LIJB0qFI9C?=
 =?iso-8859-1?Q?57VZHM3ECGJ7COfqP21u5gsrZIM+KHHZpfzALADsxUtH4D3LmAuHcsdKp9?=
 =?iso-8859-1?Q?7TPXMxgETTsaQU84N/NotdF78U+kVc/mXvnKGYn61JSoZC4Y/U4lVvAt50?=
 =?iso-8859-1?Q?VYwtEaSULN2pvjGeNxrys2PJimNRj+sKhYxz4LxigkrFXcFeXRJalqqPBL?=
 =?iso-8859-1?Q?W14BF4IYLzf9SE6Qbok1IwHhDzz+XVdkMA5cWMSi1Ryc1I/usj9zBTni5Y?=
 =?iso-8859-1?Q?du9Njn9BD/SQ+DTtyhl0pFN2eM0RSF636+jw4AoHqHKG/yoMYwNthpfzxP?=
 =?iso-8859-1?Q?PUzCWxPxF8OKcaxbhYl6Sk0vh7KpMgAwNC+rKyPCqKuWO2iWiPeybeQtrN?=
 =?iso-8859-1?Q?Z4PFZ7XmNzKa0Gzu0QbGxRKOtOj7n3LwY7RL1drg1TZoq7IlOcaEVs3xmp?=
 =?iso-8859-1?Q?KHKRspEfCnD0FA4csiJDXexxcaVpuBXL+OZsvyE4KSAddHDYaSQA1c2l36?=
 =?iso-8859-1?Q?/ytrfp3esSksv7tX77bS3L5K0vLRGiXzwt7vx1Ph699jCLnhr+sOStfqdm?=
 =?iso-8859-1?Q?BBTsioqBJrEc3pEDKcw4SV8JD0xmflpnfi/JB5ATi/SxINBp0D2wubeLh6?=
 =?iso-8859-1?Q?zVfxDeMNfYmXbpVmaq8+y1lJ6NQ4/6jvdcqccAn70xdLoqP0JsUpcSx0XI?=
 =?iso-8859-1?Q?ZOsIagOAwVwLbPwo9XcgRUfIP5oXAQRlqhaer3LPho4gj+GI7ymDuFlXMg?=
 =?iso-8859-1?Q?pTAgUpJHMO21FJ0bcQ3MFdzfkX8pGRqP5P1xn+OiIYZ12o7atCfeXT2QUN?=
 =?iso-8859-1?Q?IwvODQvE4YPtsqwNwqwaSccmXf3CgJ97BHGKq0M4kttJv3LqyR4pg/Yq3d?=
 =?iso-8859-1?Q?Hysy8nlt9Xl4/wc/g1Vphw9FCfSjOyErMf/wzzwUAHcSfHWLOGgiu89A2O?=
 =?iso-8859-1?Q?/RcV/BpL0bspXMwulwy3DeBIIGYe6eDvH8nD/q4hOW5bZs7sJtzRLFfzVS?=
 =?iso-8859-1?Q?yXWwx06RY4d1xQ5c8DwKisIaoEzEFpivmjGLU8WCDkeTbEYg2lNe+hhUQW?=
 =?iso-8859-1?Q?/HmkUTFmQ2rAf0uPRD6AJab0WYqAyQ7Z9uDGv3Ha9p7WQmX2OcF98wj0Np?=
 =?iso-8859-1?Q?DwBlicH4Vg=3D=3D?=
X-Exchange-RoutingPolicyChecked: QW1ZZMu/21V8cpsSazwz9UpRtNDP5Azr+QVgevMgXliDpCEWcO84MgEqIegGtgaUOUn4ahq5tjXSBfDcThP4kYTKuMmccdPXdOejjcDi+OigsRjGnCZONuxHmgAMbhmFq4cAgYIRykkUUavKoCGoKEQBf4Olz8ewqB+gyuCXxfSJTOobUAYvbCia1nN5YoRistMyskmJmiu/fJp48v4/zRbozvPJYKpzIg2KIssVPc9sjTyKXRyTW2k9FAJ/IiXCaHgQMm7H/jHapByw4E06yvsWoaU/PXp3bKlw/pcFnn1BctAE28roT6UlYmuuGe0jCV3ujpNYci+cQRkAMEaLBQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c3befd7-afc4-420a-483c-08df5a35fea8
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:00:06.5038 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RKijiwjyCW9uANcPYdxj/kA51qFbFQcnn5gh4+B/t0qZWRWeBQzYERTSScnVbW6DJib2R0yyKO4CpvMAT9DYTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB992399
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 12:51:13PM +0100, Natalie Vock wrote:
> Hi,
> 

Still having issuers with your emails landing on my inbox (?).

> On Friday, 11 December 2026 07:50 Matthew Brost wrote:
> > A buffer object whose pages had to fall back below the pool's beneficial
> > order (see ttm_tt_suboptimal_pages()) keeps those sub-optimal
> > pages for its whole lifetime, costing GPU and IOMMU TLB efficiency.
> > 
> > Add ttm_bo_defrag(), a dedicated entry point that re-backs such an
> > object with beneficial-order pages. Unlike a move it leaves the
> > resource untouched and does not go through ttm_bo_validate():
> > 
> > - A new tt is created for the object and populated through the normal
> >   driver populate hook. ttm_pool_alloc() recognises the defrag state
> >   attached to the tt and builds it from the old tt: each beneficial-order
> >   aligned region backed by sub-optimal chunks gets a chunk preallocated
> >   with ttm_pool_prealloc_fill(), and every other chunk is borrowed from
> >   the old tt (same page, same dma address) rather than reallocated. No
> >   beneficial-order allocation happens under the dma-resv lock: when the
> >   preallocated chunks run out the rest is borrowed and the new tt stays
> >   flagged for another pass. Upgrading nothing fails with -ENOMEM.
> > - The new, optional ttm_device_funcs.defrag callback then lets the
> >   driver copy the replaced chunks, fence the copy into the object's
> >   dma-resv and switch its device mappings over to the new tt.
> > - On success the borrowed chunks are disowned from the old tt, which is
> >   released on a ghost object once the copy has signaled. On failure the
> >   borrowed chunks are disowned from the new tt instead, the new tt is
> >   torn down and the object is left as it was.
> > 
> > v7:
> >  - New patch (Natalie)
> > v8:
> >  - Add kernel fences to the ghost one by one, not as a container (Sashiko)
> >  - Add TODO for double-counted borrowed pages (Sashiko)
> >  - Document NULL pages and populate unwind requirements of .defrag
> >    (Sashiko)
> >  - Don't defrag if the beneficial order exceeds MAX_PAGE_ORDER (Sashiko)
> >  - Adjust for TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED removal (Sashiko)
> >  - Keep TTM_TT_FLAG_ZERO_ALLOC on the new tt
> > 
> > Cc: Carlos Santa <carlos.santa@intel.com>
> > Cc: Ryan Neph <ryanneph@google.com>
> > Cc: Natalie Vock <nat@pixelcluster.dev>
> > Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
> > Cc: Matthew Auld <matthew.auld@intel.com>
> > Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
> > Cc: Maxime Ripard <mripard@kernel.org>
> > Cc: Thomas Zimmermann <tzimmermann@suse.de>
> > Cc: David Airlie <airlied@gmail.com>
> > Cc: Simona Vetter <simona@ffwll.ch>
> > Cc: dri-devel@lists.freedesktop.org
> > Cc: linux-kernel@vger.kernel.org
> > Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> > Signed-off-by: Matthew Brost <matthew.brost@intel.com>
> > ---
> >  drivers/gpu/drm/ttm/ttm_bo_util.c       | 164 ++++++++++++++++++++++++
> >  drivers/gpu/drm/ttm/ttm_pool.c          | 158 +++++++++++++++++++++++
> >  drivers/gpu/drm/ttm/ttm_pool_internal.h |   2 +
> >  drivers/gpu/drm/ttm/ttm_tt.c            |   1 +
> >  include/drm/ttm/ttm_bo.h                |   2 +
> >  include/drm/ttm/ttm_device.h            |  35 +++++
> >  include/drm/ttm/ttm_pool.h              |  14 ++
> >  include/drm/ttm/ttm_tt.h                |   5 +
> >  8 files changed, 381 insertions(+)
> > 
> > diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_bo_util.c
> > index 8c5de3a0506f..c16bdb8d2c99 100644
> > --- a/drivers/gpu/drm/ttm/ttm_bo_util.c
> > +++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
> > @@ -40,6 +40,7 @@
> >  #include <drm/drm_cache.h>
> >  
> >  #include "ttm_bo_internal.h"
> > +#include "ttm_pool_internal.h"
> >  
> >  struct ttm_transfer_obj {
> >  	struct ttm_buffer_object base;
> > @@ -663,6 +664,169 @@ static int ttm_bo_move_to_ghost(struct ttm_buffer_object *bo,
> >  	return 0;
> >  }
> >  
> > +/*
> > + * Release @old_tt once the copy out of it has finished: hang it on a ghost
> > + * object fenced by @bo's kernel fences (which include the defrag copy), or
> > + * tear it down synchronously if the ghost can't be created.
> > + */
> > +static void ttm_bo_defrag_release_old_tt(struct ttm_buffer_object *bo,
> > +					 struct ttm_tt *old_tt)
> > +{
> > +	struct ttm_resource *res = bo->resource;
> > +	struct ttm_buffer_object *ghost;
> > +	struct dma_resv_iter cursor;
> > +	struct dma_fence *fence;
> > +	int ret;
> > +
> > +	if (dma_resv_test_signaled(bo->base.resv, DMA_RESV_USAGE_KERNEL))
> > +		goto destroy;
> > +
> > +	/* The ghost holds only @old_tt, @bo keeps its resource. */
> > +	bo->resource = NULL;
> > +	ret = ttm_buffer_object_transfer(bo, &ghost);
> > +	bo->resource = res;
> > +	if (ret)
> > +		goto wait;
> > +
> > +	/* Copy fences one by one, dma_resv_add_fence() rejects containers. */
> > +	dma_resv_for_each_fence(&cursor, bo->base.resv, DMA_RESV_USAGE_KERNEL,
> > +				fence) {
> > +		if (dma_fence_is_signaled(fence))
> > +			continue;
> > +
> > +		ret = dma_resv_reserve_fences(&ghost->base._resv, 1);
> > +		if (ret)
> > +			break;
> > +
> > +		dma_resv_add_fence(&ghost->base._resv, fence,
> > +				   DMA_RESV_USAGE_KERNEL);
> > +	}
> > +
> > +	/* Couldn't fence the ghost, so make sure the copy is done instead. */
> > +	if (ret)
> > +		dma_resv_wait_timeout(bo->base.resv, DMA_RESV_USAGE_KERNEL,
> > +				      false, MAX_SCHEDULE_TIMEOUT);
> > +
> > +	ghost->ttm = old_tt;
> > +	dma_resv_unlock(&ghost->base._resv);
> > +	ttm_bo_put(ghost);
> > +	return;
> > +
> > +wait:
> > +	dma_resv_wait_timeout(bo->base.resv, DMA_RESV_USAGE_KERNEL, false,
> > +			      MAX_SCHEDULE_TIMEOUT);
> > +destroy:
> > +	ttm_tt_unpopulate(bo->bdev, old_tt);
> > +	ttm_tt_destroy(bo->bdev, old_tt);
> > +}
> > +
> > +/**
> > + * ttm_bo_defrag() - Re-back a buffer object with beneficial-order pages
> > + * @bo: The buffer object, with its dma-resv lock held.
> > + * @ctx: The operation context.
> > + * @pp: Beneficial-order chunks preallocated with ttm_pool_prealloc_fill().
> > + *
> > + * Build a new tt for @bo in which every beneficial-order region currently
> > + * backed by sub-optimal chunks gets one of the chunks from @pp, while all
> > + * other chunks are shared with the current tt rather than reallocated. The
> > + * driver's &ttm_device_funcs.defrag callback then copies the replaced chunks
> > + * and switches the device mappings over, after which the old tt is released
> > + * once the copy has signaled. The resource of @bo is left untouched.
> > + *
> > + * No memory is allocated at the beneficial order under the lock: if @pp runs
> > + * out, the remaining sub-optimal regions are kept and the new tt stays flagged
> > + * with ttm_tt_is_beneficial_order_failed() for another pass.
> > + *
> > + * Return: 0 on success or if there was nothing to defragment, -ENOMEM if no
> > + * region could be upgraded, -EBUSY if @bo can't currently be defragmented,
> > + * -EOPNOTSUPP if the driver doesn't support it, or another negative error code
> > + * on failure. On failure @bo is left as it was.
> > + */
> > +int ttm_bo_defrag(struct ttm_buffer_object *bo, struct ttm_operation_ctx *ctx,
> > +		  struct ttm_pool_prealloc *pp)
> > +{
> > +	struct ttm_device *bdev = bo->bdev;
> > +	struct ttm_tt *old_tt = bo->ttm;
> > +	struct ttm_pool_defrag defrag = {
> > +		.src = old_tt,
> > +		.pp = pp,
> > +	};
> > +	struct ttm_operation_ctx populate_ctx;
> > +	struct ttm_tt *new_tt;
> > +	int ret;
> > +
> > +	dma_resv_assert_held(bo->base.resv);
> > +
> > +	if (!bdev->funcs->defrag)
> > +		return -EOPNOTSUPP;
> > +
> > +	if (!old_tt || !ttm_tt_suboptimal_pages(old_tt))
> > +		return 0;
> > +
> > +	if (bo->type == ttm_bo_type_sg || bo->pin_count || !bo->resource ||
> > +	    !ttm_manager_type(bdev, bo->resource->mem_type)->use_tt ||
> > +	    !ttm_tt_is_populated(old_tt) || ttm_tt_is_swapped(old_tt))
> > +		return -EBUSY;
> > +
> > +	if (pp->used >= pp->count)
> > +		return -ENOMEM;
> > +
> > +	/*
> > +	 * The new tt stays with @bo, so it must keep clearing pages on later
> > +	 * populates if the old one did.
> > +	 */
> > +	bo->ttm = NULL;
> > +	ret = ttm_tt_create(bo, old_tt->page_flags & TTM_TT_FLAG_ZERO_ALLOC);
> > +	new_tt = bo->ttm;
> > +	bo->ttm = old_tt;
> > +	if (ret)
> > +		return ret;
> > +
> > +	/*
> > +	 * Populating may swap out other BOs to stay within the global page
> > +	 * limit. @old_tt is the copy source, so @bo itself must never be picked,
> > +	 * even if @ctx allows evicting reserved BOs.
> > +	 */
> > +	populate_ctx = *ctx;
> > +	populate_ctx.allow_res_evict = false;
> > +
> > +	/*
> > +	 * TODO: Chunks borrowed from @old_tt are charged again when populating
> > +	 * @new_tt (to the global TTM page count, or by the driver for external
> > +	 * tts) and only uncharged once @old_tt is unpopulated after the copy,
> > +	 * so they are double-counted in the meantime. Make the accounting aware
> > +	 * of borrowed chunks.
> > +	 */
> > +
> > +	new_tt->defrag = &defrag;
> > +	ret = ttm_tt_populate(bdev, new_tt, &populate_ctx);
> 
> ttm_tt_populate checks for ttm_tt_is_populated() and early-exits, so
> it looks like this whole function is a no-op right now?
> 

No, new_tt is unpopulated so this definitely gets run.

> Not sure why you use ttm_tt_populate here anyway? Roughly speaking it
> does 3 things:
> 1) ttm_pages_allocated bookkeeping and swapout (which, as the todo
>     notes, is wrong for your use case)
> 2) Calling ttm_pool_alloc (which you redirect to ttm_pool_defrag_alloc)
>    (or it calls into bdev->funcs->ttm_tt_populate if that is set, which
>     is a footgun IMO as this patch adds the expectation of it being aware of
>     ttm_tt->defrag without documenting it or anything)
> 3) doing swapin for swapped-out TTs (which are invalid for your use case)
> 
> Why not add some ttm_tt_defrag which can do the proper accounting (and
> the the validation that ttm_tt_defrag_alloc currently does)?
> 

Yeah, this looks to be a bit cleaner. Some of the Xe-side populate code
needs to get pushed into ->defrag(), but it seems simple enough to do.
The pool chosen for pre-alloc needs to be carried through in
ttm_pool_prealloc. Lastly, yes, with a couple of changes, proper
accounting seems doable as well. So, adding ttm_tt_defrag will allow us
to use it instead of ttm_tt_populate.

Thanks,
Matt

> Natalie
> 
> > +	new_tt->defrag = NULL;
> > +	if (ret)
> > +		goto err_destroy;
> > +
> > +	/* CPU mappings of @old_tt must not outlive the copy out of it. */
> > +	ttm_bo_unmap_virtual(bo);
> > +
> > +	bo->ttm = new_tt;
> > +	ret = bdev->funcs->defrag(bo, old_tt, ctx);
> > +	if (ret) {
> > +		bo->ttm = old_tt;
> > +		ttm_pool_defrag_disown(new_tt, old_tt);
> > +		ttm_tt_unpopulate(bdev, new_tt);
> > +		goto err_destroy;
> > +	}
> > +
> > +	ttm_pool_defrag_disown(old_tt, new_tt);
> > +	ttm_bo_defrag_release_old_tt(bo, old_tt);
> > +
> > +	return 0;
> > +
> > +err_destroy:
> > +	ttm_tt_destroy(bdev, new_tt);
> > +	return ret;
> > +}
> > +EXPORT_SYMBOL(ttm_bo_defrag);
> > +
> >  static void ttm_bo_move_pipeline_evict(struct ttm_buffer_object *bo,
> >  				       struct dma_fence *fence)
> >  {
> > diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
> > index 39065c1ba09b..e33e0c27635c 100644
> > --- a/drivers/gpu/drm/ttm/ttm_pool.c
> > +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> > @@ -1046,6 +1046,161 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> >  	return r;
> >  }
> >  
> > +/*
> > + * Borrow the @nr page chunk at @off of @src into @alloc. The pages stay owned
> > + * by @src until ttm_bo_defrag() commits.
> > + */
> > +static void ttm_pool_defrag_borrow(const struct ttm_tt *src, pgoff_t off,
> > +				   pgoff_t nr, struct ttm_pool_alloc_state *alloc)
> > +{
> > +	ttm_pool_account_chunk(alloc, nr);
> > +
> > +	memcpy(alloc->pages, &src->pages[off], nr * sizeof(*alloc->pages));
> > +	alloc->pages += nr;
> > +	alloc->remaining_pages -= nr;
> > +
> > +	if (alloc->dma_addr) {
> > +		memcpy(alloc->dma_addr, &src->dma_address[off],
> > +		       nr * sizeof(*alloc->dma_addr));
> > +		alloc->dma_addr += nr;
> > +	}
> > +}
> > +
> > +/* Install the next preallocated chunk of @pp into @alloc. */
> > +static int ttm_pool_defrag_install(struct ttm_pool *pool,
> > +				   struct ttm_pool_prealloc *pp,
> > +				   struct ttm_pool_alloc_state *alloc)
> > +{
> > +	unsigned int i = pp->used++;
> > +	struct page *p = pp->pages[i];
> > +	dma_addr_t dma = 0;
> > +	int r;
> > +
> > +	if (alloc->dma_addr) {
> > +		if (pp->dma_addrs) {
> > +			dma = pp->dma_addrs[i];
> > +		} else {
> > +			r = ttm_pool_map(pool, pp->order, p, &dma);
> > +			if (r) {
> > +				ttm_pool_free_page(pool, pp->caching, pp->order,
> > +						   p, false);
> > +				return r;
> > +			}
> > +		}
> > +	} else if (pp->dma_addrs) {
> > +		ttm_pool_unmap(pool, pp->dma_addrs[i], 1U << pp->order);
> > +	}
> > +
> > +	ttm_pool_allocated_page_commit(p, dma, alloc, 1UL << pp->order);
> > +
> > +	return 0;
> > +}
> > +
> > +/**
> > + * ttm_pool_defrag_disown() - Drop the chunks a tt shares with another tt
> > + * @tt: The tt to clear the shared slots of.
> > + * @src: The tt the chunks may be shared with.
> > + *
> > + * A defragmented tt borrows chunks of its source tt (the same struct page at
> > + * the same index) instead of reallocating them. Clear @tt's slots for every
> > + * chunk it shares with @src, so tearing @tt down leaves those pages to @src.
> > + * Used to unwind a failed defragmentation (disown from the new tt) and to
> > + * commit a successful one (disown from the old tt).
> > + */
> > +void ttm_pool_defrag_disown(struct ttm_tt *tt, const struct ttm_tt *src)
> > +{
> > +	pgoff_t i = 0, nr;
> > +
> > +	/* Defrag never runs on DMA-alloc pools, so page->private is the order. */
> > +	for (i = 0; i < tt->num_pages; i += nr) {
> > +		struct page *p = src->pages[i];
> > +
> > +		nr = p ? 1UL << ttm_pool_page_order_nodma(p) : 1;
> > +		nr = min(nr, tt->num_pages - i);
> > +		if (p && tt->pages[i] == p)
> > +			memset(&tt->pages[i], 0, nr * sizeof(*tt->pages));
> > +	}
> > +}
> > +
> > +/*
> > + * Populate @tt as a defragmented copy of @defrag->src: every beneficial-order
> > + * aligned region of the source backed by sub-optimal chunks gets a chunk from
> > + * @defrag->pp, everything else is borrowed from the source as is. Once the bag
> > + * runs dry the remainder is borrowed and @tt is left flagged as sub-optimal.
> > + *
> > + * Source chunks are self-aligned (see __ttm_pool_alloc()), so a sub-optimal
> > + * chunk at a beneficial-order boundary means the whole region is made of
> > + * sub-optimal chunks, and every offset visited here is a source chunk head.
> > + */
> > +static int ttm_pool_defrag_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> > +				 const struct ttm_pool_defrag *defrag)
> > +{
> > +	unsigned int beneficial = ttm_pool_tracked_order(pool);
> > +	struct ttm_pool_prealloc *pp = defrag->pp;
> > +	struct ttm_tt *src = defrag->src;
> > +	pgoff_t bnr = 1UL << beneficial;
> > +	struct ttm_pool_alloc_state alloc;
> > +	bool upgraded = false;
> > +	pgoff_t off = 0;
> > +	int r;
> > +
> > +	if (WARN_ON_ONCE(!beneficial || ttm_pool_uses_dma_alloc(pool) ||
> > +			 pp->order != beneficial || pp->caching != tt->caching ||
> > +			 src->caching != tt->caching ||
> > +			 src->num_pages != tt->num_pages ||
> > +			 !src->dma_address != !tt->dma_address ||
> > +			 !ttm_tt_is_populated(src) || ttm_tt_is_swapped(src)))
> > +		return -EINVAL;
> > +
> > +	ttm_pool_alloc_state_init(pool, tt, &alloc);
> > +
> > +	while (alloc.remaining_pages) {
> > +		struct page *p = src->pages[off];
> > +		unsigned int order;
> > +		pgoff_t nr;
> > +
> > +		if (WARN_ON_ONCE(!p)) {
> > +			r = -EINVAL;
> > +			goto err_free;
> > +		}
> > +
> > +		order = ttm_pool_page_order_nodma(p);
> > +		nr = 1UL << order;
> > +		if (WARN_ON_ONCE(!IS_ALIGNED(off, nr) ||
> > +				 nr > alloc.remaining_pages)) {
> > +			r = -EINVAL;
> > +			goto err_free;
> > +		}
> > +
> > +		if (order < beneficial && IS_ALIGNED(off, bnr) &&
> > +		    bnr <= alloc.remaining_pages && pp->used < pp->count) {
> > +			r = ttm_pool_defrag_install(pool, pp, &alloc);
> > +			if (r)
> > +				goto err_free;
> > +			upgraded = true;
> > +			off += bnr;
> > +			continue;
> > +		}
> > +
> > +		ttm_pool_defrag_borrow(src, off, nr, &alloc);
> > +		off += nr;
> > +	}
> > +
> > +	if (!upgraded) {
> > +		r = -ENOMEM;
> > +		goto err_free;
> > +	}
> > +
> > +	ttm_pool_alloc_state_finish(tt, &alloc);
> > +
> > +	return 0;
> > +
> > +err_free:
> > +	ttm_pool_defrag_disown(tt, src);
> > +	ttm_pool_free_range(pool, tt, tt->caching, 0, off);
> > +	return r;
> > +}
> > +
> >  /**
> >   * ttm_pool_alloc - Fill a ttm_tt object
> >   *
> > @@ -1067,6 +1222,9 @@ int ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> >  	if (WARN_ON(ttm_tt_is_backed_up(tt)))
> >  		return -EINVAL;
> >  
> > +	if (tt->defrag)
> > +		return ttm_pool_defrag_alloc(pool, tt, tt->defrag);
> > +
> >  	ttm_pool_alloc_state_init(pool, tt, &alloc);
> >  
> >  	ret = __ttm_pool_alloc(pool, tt, ctx, &alloc, NULL);
> > diff --git a/drivers/gpu/drm/ttm/ttm_pool_internal.h b/drivers/gpu/drm/ttm/ttm_pool_internal.h
> > index cbb17a2129fe..6f234ceb7a34 100644
> > --- a/drivers/gpu/drm/ttm/ttm_pool_internal.h
> > +++ b/drivers/gpu/drm/ttm/ttm_pool_internal.h
> > @@ -30,4 +30,6 @@ static inline unsigned int ttm_pool_beneficial_order(struct ttm_pool *pool)
> >   */
> >  bool ttm_backup_fault_inject_folio(void);
> >  
> > +void ttm_pool_defrag_disown(struct ttm_tt *tt, const struct ttm_tt *src);
> > +
> >  #endif
> > diff --git a/drivers/gpu/drm/ttm/ttm_tt.c b/drivers/gpu/drm/ttm/ttm_tt.c
> > index 748f67995097..549d6b071178 100644
> > --- a/drivers/gpu/drm/ttm/ttm_tt.c
> > +++ b/drivers/gpu/drm/ttm/ttm_tt.c
> > @@ -165,6 +165,7 @@ static void ttm_tt_init_fields(struct ttm_tt *ttm,
> >  	ttm->restore = NULL;
> >  	ttm->backup = NULL;
> >  	ttm->nr_suboptimal_pages = 0;
> > +	ttm->defrag = NULL;
> >  }
> >  
> >  int ttm_tt_init(struct ttm_tt *ttm, struct ttm_buffer_object *bo,
> > diff --git a/include/drm/ttm/ttm_bo.h b/include/drm/ttm/ttm_bo.h
> > index cd3d3980dbce..6f0a37911bdd 100644
> > --- a/include/drm/ttm/ttm_bo.h
> > +++ b/include/drm/ttm/ttm_bo.h
> > @@ -457,6 +457,8 @@ int ttm_bo_mem_space(struct ttm_buffer_object *bo,
> >  		     struct ttm_operation_ctx *ctx);
> >  
> >  void ttm_bo_unmap_virtual(struct ttm_buffer_object *bo);
> > +int ttm_bo_defrag(struct ttm_buffer_object *bo, struct ttm_operation_ctx *ctx,
> > +		  struct ttm_pool_prealloc *pp);
> >  /*
> >   * ttm_bo_util.c
> >   */
> > diff --git a/include/drm/ttm/ttm_device.h b/include/drm/ttm/ttm_device.h
> > index 5618aef462f2..80494feeb92b 100644
> > --- a/include/drm/ttm/ttm_device.h
> > +++ b/include/drm/ttm/ttm_device.h
> > @@ -208,6 +208,41 @@ struct ttm_device_funcs {
> >  	 * adding fences that may force a delayed delete
> >  	 */
> >  	void (*release_notify)(struct ttm_buffer_object *bo);
> > +
> > +	/**
> > +	 * @defrag: Switch a buffer object over to a defragmented tt.
> > +	 *
> > +	 * @bo: The buffer object. @bo->ttm already points at the new,
> > +	 * populated tt.
> > +	 * @old_tt: The tt @bo was backed by. Chunks shared between @old_tt and
> > +	 * @bo->ttm (the same struct page at the same index) already hold the
> > +	 * right content and need no copy.
> > +	 * @ctx: The operation context.
> > +	 *
> > +	 * Called by ttm_bo_defrag() with @bo's dma-resv lock held. The driver
> > +	 * must copy the content of every chunk of @old_tt that is not shared
> > +	 * into @bo->ttm, ordered after all existing accesses to @bo, add a
> > +	 * DMA_RESV_USAGE_KERNEL fence covering the copy to @bo's dma-resv, and
> > +	 * point all device mappings of @bo at @bo->ttm. @old_tt is kept
> > +	 * populated until @bo's kernel fences signal.
> > +	 *
> > +	 * On error the driver must leave no device mapping referencing, and
> > +	 * nothing in flight writing to, @bo->ttm; TTM then restores @old_tt.
> > +	 *
> > +	 * Chunks are shared between @old_tt and @bo->ttm until ttm_bo_defrag()
> > +	 * hands each chunk to exactly one of them by clearing its slots in the
> > +	 * other's &ttm_tt.pages. Drivers supporting defrag must therefore:
> > +	 *
> > +	 * - tolerate NULL entries in &ttm_tt.pages of a populated tt in their
> > +	 *   &ttm_device_funcs.ttm_tt_unpopulate hook, and
> > +	 * - not call ttm_pool_free() to unwind a failure in their
> > +	 *   &ttm_device_funcs.ttm_tt_populate hook after ttm_pool_alloc() has
> > +	 *   succeeded, as that would free chunks still owned by @old_tt.
> > +	 *
> > +	 * Optional. Without it ttm_bo_defrag() returns -EOPNOTSUPP.
> > +	 */
> > +	int (*defrag)(struct ttm_buffer_object *bo, struct ttm_tt *old_tt,
> > +		      struct ttm_operation_ctx *ctx);
> >  };
> >  
> >  /**
> > diff --git a/include/drm/ttm/ttm_pool.h b/include/drm/ttm/ttm_pool.h
> > index c7727ff63dcd..ec1f20278a3a 100644
> > --- a/include/drm/ttm/ttm_pool.h
> > +++ b/include/drm/ttm/ttm_pool.h
> > @@ -37,6 +37,7 @@ struct seq_file;
> >  struct ttm_backup_flags;
> >  struct ttm_operation_ctx;
> >  struct ttm_pool;
> > +struct ttm_pool_prealloc;
> >  struct ttm_tt;
> >  
> >  /**
> > @@ -107,6 +108,19 @@ struct ttm_pool_prealloc {
> >  	unsigned int used;
> >  };
> >  
> > +/**
> > + * struct ttm_pool_defrag - Defragmentation state for populating a tt
> > + * @src: The populated tt being defragmented.
> > + * @pp: Preallocated beneficial-order chunks to upgrade @src with.
> > + *
> > + * Set on the new tt by ttm_bo_defrag() for the duration of its populate. TTM
> > + * private.
> > + */
> > +struct ttm_pool_defrag {
> > +	struct ttm_tt *src;
> > +	struct ttm_pool_prealloc *pp;
> > +};
> > +
> >  int ttm_pool_prealloc_fill(struct ttm_pool *pool, enum ttm_caching caching,
> >  			   struct ttm_pool_prealloc *pp, unsigned int count);
> >  int ttm_pool_prealloc_dma_map(struct ttm_pool *pool,
> > diff --git a/include/drm/ttm/ttm_tt.h b/include/drm/ttm/ttm_tt.h
> > index 920f98315324..76c0ced2f5ea 100644
> > --- a/include/drm/ttm/ttm_tt.h
> > +++ b/include/drm/ttm/ttm_tt.h
> > @@ -133,6 +133,11 @@ struct ttm_tt {
> >  	 * ttm_tt_suboptimal_pages() to access.
> >  	 */
> >  	pgoff_t nr_suboptimal_pages;
> > +	/**
> > +	 * @defrag: Defragmentation state, set only while ttm_bo_defrag()
> > +	 * populates this tt. TTM private.
> > +	 */
> > +	struct ttm_pool_defrag *defrag;
> >  };
> >  
> >  /**
> > 
> 
> 
> 
> 
