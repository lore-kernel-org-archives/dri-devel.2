Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB659606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:05:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PtnPjjsb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F6F510EA43;
	Fri, 11 Dec 2026 20:05:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20A3910EA43;
 Fri, 11 Dec 2026 20:05:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797019513; x=1828555513;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=5LP3ntFUkpE0Dd7JoZ24/BCgoieeo7m7JN7qd2IM6nI=;
 b=PtnPjjsbqCVaRw6i9xG3iKeXu4Zg/3TBQqh/rUiI6vyQ2gXg3+SfOghy
 cBJXuj7eb2uT4isd4zlJ8TOTj8tRYyEtYJKrza45+rFBc1i3hg6mpXhei
 Y6eHoPUCugr5JHlYwlWFGE29WyoFCTE7ROVGigt3gm26G6l+05YrJdz7I
 pMuAL4X5xEHD4NPiMUQtC+0yIPcw+UAbmRw/TXzqXueVWPKmtijqz4cNX
 nG+7wU4tZrx+gSAc6bE8HR8IfoCFK8n+W8tAbEZqpuLfJnU2jK8QmlUb9
 K59sdRtje+q9TMLVLACXmtWQ4KQGCKLEvH4r1pR8JlfMmFEOQ39MPpeaE g==;
X-CSE-ConnectionGUID: X/2mEZ+3SfyEgf2xiFNY9w==
X-CSE-MsgGUID: yBhWsYPFQyWE9eVXQEQU6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6031358"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6031358"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:05:12 -0800
X-CSE-ConnectionGUID: mAgmw62SQlGW3LaNqq/scA==
X-CSE-MsgGUID: 4fzURnJfS9m8J+qTamykog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16532555"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:05:13 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:05:12 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 12:05:12 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.70) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:05:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wo1pZquFur/5m2uONKmMTtDG+5v+Etp3WZ5E+d3P9vRmiuzkAT7l3A0yzQrIRWQ/zBH2PIIz5UNjwjkfh/9oY/32zC5GahoWywVI4Utv2RhJjEuIerw95UiO9creMaH9f8DSNjLWeEpZhhHX63jwtiRWhxjFW9AFqzztkqrxvLorCUHyRDVYZiW6g3qdGwON9+2tAFJajreEchQ2TVF1ZoJfkfbdRsMrC238nyN0Re/S6Liix/+iKUcAtxe8tBjjZGrTDnFozYweg357sTcWxpvnm+vyVYVtTtb1Y/dxAp+tSfSiaBaYwcV9EYs3jtl+Hnjkh5j328RdJQvnzRnE3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LB5WZMOYbGLj2rfvYMdT+OUDYzv83r9EdmIVVKJjV5o=;
 b=VEHruiP0IA5Xw/DKB7FFy4w8Px3/o/X9yL9zIUGcok2iesY1WuBU6iMuXjlyW54FJZnxtFMz16ADo0XaHrn2HhpgaWjMWSzjgFNV5bnwfP6nJvB0/3H/X//lYJ9YZWmw5VvmMxm/wMdbaZC70kKqGj3mx18JwR2wJ0i00Iu1UXCUMZGyz4dI0OzdbasdUeuTSwd20LhuHE97wqH2tPjcAxeD82Lgzx3nnRFOLNBtoT28NioJcbQzeWQxLcxKcdJgDw6+Vh+33msNBYFwV/aVI7UjqqqnOx7stLQeN/NQaT9YAJ6L4bw18G5zE2g0je10oVwUPcSc90VMHvFKMnAf3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by FT1PR11MB683923.namprd11.prod.outlook.com (2603:10b6:170:24::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 20:05:09 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:05:09 +0000
Date: Fri, 11 Dec 2026 12:05:07 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
CC: <dri-devel@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 "Himal Prasad Ghimiray" <himal.prasad.ghimiray@intel.com>, Tejas Upadhyay
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v4 2/3] drm/xe/vm: Defer the final VM free to xe_destroy_wq
Message-ID: <axxXcy36FsroBGJl@gsse-cloud1.jf.intel.com>
References: <cover.1797012992.git.sanjay.kumar.yadav@intel.com>
 <75210eb59ec224cdaf2df6706ee473dd0b664c35.1797012992.git.sanjay.kumar.yadav@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <75210eb59ec224cdaf2df6706ee473dd0b664c35.1797012992.git.sanjay.kumar.yadav@intel.com>
X-ClientProxiedBy: MW4P222CA0029.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:303:114::34) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|FT1PR11MB683923:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a7488e0-3042-4d5d-a8ee-08df57c20e87
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|261026140227099003|261102123227099003|10067099003|261028144727099003|261026121527099003|56012099006|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: Ttr1pubRqElphacSjl+JuDqIsMDSqverdDWKbtjno5QlShJpsOtvd2X2QIH7UDrAv2m8y/SELdS0jh8/9mXEFP80Xo+mhdKQfpm3QQqlVkESkEHmA8n4uXPfuOHMx+rKrgHhOg9NmztEvyybudg6n6jLGf2Eu1Cj1DyXCWaZ9ytcLieGzdxLDryOdKsRZNjsaE3AbnaEkYn8T1M94YBtziFr5WDk6QbovhUFQ1M9xuXFADGrlZgNbN5/tGZ5sr6YYBzg5Wb+lSgvjiMtZ8mFMd9uwdfxm3ybKo6CKQLYXJOz5deN29nRLCkM1Z8B/IWEmupsp7JcXVglATWjUnxIEDwlmKiwLT/t+aXVeNK1CidsqegHoKnPy7N0xCowZ88ME75NvGQahF6MBw60gLwIakOYr03ne+ungSxY9SRDfHuMGXGM4koCcbE2FvBaeDoNabnaoodILoFHQp7BSg/NymQYuYqZj3ayLWYAxJndzDVaCrWtu9Q2s9yuHFZJ99Q9ZFaqOO9aJj5Ayk9JQujaA8QrK7TGgItoMKKqU88E8L0pKzk3T1F83RkyZYIdv8jb+Q5eZHO1smXKY6Rxa6VTvjC5uff50fiP8fjn6fofW9LGcCdC4+0jyffnfxR/+zqH7P6dPMUDUlr6uhJzIhGXXDaKOyBWOCEXA7XMsvbVX7Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261026140227099003)(261102123227099003)(10067099003)(261028144727099003)(261026121527099003)(56012099006)(18002099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?uTM7XfqJLGD3zTMrCEkUlWLfdrHauGWkCh4yiWSKrCZWWBqeJnxzc9pNrJ?=
 =?iso-8859-1?Q?UWYd7VtZLHW2zCYY/MryKsfe2fUOxhAhO9gG6Yxs0YlncaU5EaVaA7JECd?=
 =?iso-8859-1?Q?hI7YvS454ys0eVHYMtjU3Ket9l90le+OnkZy4MsQkU0gt0U+l3uWbzgaxJ?=
 =?iso-8859-1?Q?7OWzGSv9x3WFBYZ3qq539CM+b5w4i3FRML2/6yq0+qGV8O9Du1Xn6xFzzW?=
 =?iso-8859-1?Q?nO/OzmDXGzpprTJvvHbe0pO2CBn0gpWPV/oYn4fYugBTaaHjqzJ1gzaMt5?=
 =?iso-8859-1?Q?KbhrOcJHLrM2k3DxUED3Azn1jg1AmEKNwLfHs8c5IeUA68qdiSjWg1EKYi?=
 =?iso-8859-1?Q?KhfjMBmUJMU2ZbfDdpSybkSl0SF9AHEVVoLZVPtxaPHsbyNBRVgqGc3WV/?=
 =?iso-8859-1?Q?59o5tZC8zYOy6Lb9fzVCgnKeWKl4GE+YYi+UG6aY0TPw/ouxU11379SDjv?=
 =?iso-8859-1?Q?r57W4InI1cYO4JL4UnS0q5k6Jwtzcj9OVZVuUsSAFdoRKTC+ImCCwZi8d1?=
 =?iso-8859-1?Q?qfvYBIQ8dgU+a5/W59wkiFxdnv0PajEXrWXvVDquAzc9+AswVT9xokgSu9?=
 =?iso-8859-1?Q?FuMYkzVZFvCeYB5celi3lBeld+emd5h34lady8k2wYMEiHgQtFIcarpBsX?=
 =?iso-8859-1?Q?czEUECEDvzhPTr7SnUIqeqxzvDkBsqW/qex1RzPljuLzxsXUyunF3lhPoX?=
 =?iso-8859-1?Q?pBzYBVSNbgvMGNPIem3v7WcheslhHqjP5wxBN2nTxAM6lBtyo+JuJb4gBC?=
 =?iso-8859-1?Q?nVaQTEVxiXwy79azAO1ie5B5UAnR1stcjjVNNZpeGwpwiWvlPuQy/fr1bO?=
 =?iso-8859-1?Q?Ui2cdTwCtEh9DOBjNwm4kYwDgqdiFTDPH78WoS/a0b4cVZRAy1sw5cmZep?=
 =?iso-8859-1?Q?OU7AmtuQLBrC+zuyjcl9cI1Oia4IN61cmDOmywJnEgBBRIYhf6DFt4RzPY?=
 =?iso-8859-1?Q?d33u5GwW+PiofJ9Dfcu91jK2XlOPFLTX4WRrfh7vvFjPvYzGk5gcueDijo?=
 =?iso-8859-1?Q?rKPUD+IcYIP2bONibbB+NdETub4i/MQBf/Rkbd/3D3/xyRxZ98h5pfJB+B?=
 =?iso-8859-1?Q?Wj2/JLFgTTV1vnJRzkebwDNyeTewkCeizT8Hh+zd32yzfxXPFn7wMI+EF1?=
 =?iso-8859-1?Q?4qJ5e0TigNpUCj8jnfYmECDkHdSNp9HcyFvNd4LKT90eOLHqA4WZD5BZyp?=
 =?iso-8859-1?Q?bCeAmM99pbPtx+zMbIeWUMGFCdR5yBNh0+KcmrWQ90O5Lu/bpq3geN0PoQ?=
 =?iso-8859-1?Q?7Yc7te26YDq6Yky2FP0WxFDNv/FVu9VMJJa6uGudnvPIP51XJknHe/OjOt?=
 =?iso-8859-1?Q?pUrxg2F2TKSEAoHG6zI9/WezEooMaDrywgGXzEikMRSD3rHBZrWOVaTwnv?=
 =?iso-8859-1?Q?ycBzqLZIJaSfmyHHeQ/bZLjsQsYAiuvhfEuG8PGOIqAxQ4xfyuT9XmCzTQ?=
 =?iso-8859-1?Q?9egNCH2KitrYQdyE6cYW+rsG2/zwWBX7Bq96pT/xb/oZzsJrUrTEE8UruB?=
 =?iso-8859-1?Q?LP5RAyVPM5QNEWdAGZraPmgwBs6PSpB5/kxJ+J7NqB0DahUUNQzXfIXsOc?=
 =?iso-8859-1?Q?U/grbOQtcYAwT4qNeiXPtE6MhQPOcjt0/n/C2EmB+50HBgJL+rkdmHf8Dj?=
 =?iso-8859-1?Q?RTdndO4BKZ9OLER8XTn7Jh1PuZl9Rkza0YbN5NB0x+eS4MOxlmhOwvf0sw?=
 =?iso-8859-1?Q?VNZ8cyhfXNE2vmshaD3xK1P3wsv2Cyc+ML1PItPWCH/tYFRHKUyQz1WRJ1?=
 =?iso-8859-1?Q?ujFRlnFJ06ff5742q9DsV2FAryly9vToBqlZ5EwsHNDDrKi6ggx+g83tv0?=
 =?iso-8859-1?Q?SlVjHP0F4w=3D=3D?=
X-Exchange-RoutingPolicyChecked: dtxXCEny1MCuL1EyG9wO9aBZ900KbG1KIkOLCsNDjMtjc9OJjbkGRHp7SWfqrR1NdweXRGpyvQ4UWtTaID18Az/9kUcmB/vWjgMouJw7t93GLEi5K2mL1m4wUYOwg72BqxoeiYPKQpzZTlfC08Svff/WXfGxJMe15HVAS0zFI3MG7bepmoxw9UhPy3KhD6bIzlfVo5c3cgwRrkS5Y1tDm1CcOkr6/JQmlaAucwT6XUqRTqLvnkW8Z9EUlyt3fMAO+IsiCMRbky2+h/WFYb5hBrgkVyTYISQAWD4pJ/zW5UpIh9l+4MwZcRwqcX2t3goU/+ecDAtgXLJikL7Az2acXw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a7488e0-3042-4d5d-a8ee-08df57c20e87
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:05:09.0644 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +ylfIHGflKBG3y5kqPXhBvq2N9vCKeJrzj7gth34ZPxCx3NyVKsBoY8yN39w8OvEs65K7Y2itdI+eUCbLflSUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB683923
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 01:11:22AM +0530, Sanjay Yadav wrote:
> Since drm_gpuvm holds a device reference, the last VM put can run
> device teardown in a worker that teardown itself waits for, like the
> async BO free worker:
> 
>   WARNING: possible recursive locking detected
>   kworker/7:0/50249 is trying to acquire lock:
>   ((work_completion)(&bo_dev->async_free)), at: __flush_work+0x25d/0x640
>   but task is already holding lock:
>   ((work_completion)(&bo_dev->async_free)), at: process_one_work+0x26d/0x890
>   ...
>   Workqueue: events xe_bo_dev_work_func [xe]
>   Call Trace:
>    flush_work+0x2d/0x40
>    xe_bo_dev_fini+0xe/0x20 [xe]
>    xe_device_destroy+0x19/0xa0 [xe]
>    drm_managed_release+0x8b/0x170
>    drm_dev_put+0x69/0x90
>    drm_gpuvm_free+0xc2/0x2e0 [drm_gpuvm]
>    drm_gpuvm_put+0x48/0x80 [drm_gpuvm]
>    xe_ttm_bo_destroy+0xfa/0x320 [xe]
>    ttm_bo_release+0x70/0x310 [ttm]
>    ttm_bo_fini+0x3c/0x70 [ttm]
>    xe_gem_object_free+0x1a/0x30 [xe]
>    drm_gem_object_free+0x1d/0x40
>    xe_bo_dev_work_func+0x3a/0x60 [xe]
> 
> The TTM delayed delete worker can hit the same via ttm_device_fini().
> 
> Deferring only the VM destroy isn't enough, as drm_gpuvm_free() drops
> the device reference in the caller after vm_free() returns. Use
> drm_gpuvm_set_free_wq() to run the whole final free on the
> module-lifetime xe_destroy_wq, and drop destroy_work. xe->destroy_wq
> can't be used, as device teardown destroys it.
> 
> v4:
> - Defer the final free in drm_gpuvm (Matt).
> - Split out the xe_ttm_bo_destroy() put reordering.
> 
> v3:
> - Defer the final VM put from BO destroy, also covering TTM delayed
>   delete (Sashiko).
> - Drop the inline free in xe_bo_dev_fini() (Sashiko).
> - Add Fixes: c2d72717e0a9.
> 
> Fixes: c2d72717e0a9 ("drm/gpuvm: take refcount on DRM device")
> Fixes: 0e33330f1238 ("drm/xe: Add struct xe_pt_job_ops")
> Cc: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_module.c   | 13 +++++++++++++
>  drivers/gpu/drm/xe/xe_module.h   |  2 ++
>  drivers/gpu/drm/xe/xe_vm.c       | 27 ++++++++-------------------
>  drivers/gpu/drm/xe/xe_vm_types.h |  7 -------
>  4 files changed, 23 insertions(+), 26 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_module.c b/drivers/gpu/drm/xe/xe_module.c
> index 897724cb5cfb..88c53c03e5de 100644
> --- a/drivers/gpu/drm/xe/xe_module.c
> +++ b/drivers/gpu/drm/xe/xe_module.c
> @@ -127,6 +127,19 @@ bool xe_destroy_wq_queue(struct work_struct *work)
>  	return queue_work(xe_destroy_wq, work);
>  }
>  
> +/**
> + * xe_destroy_wq_get() - Get the destroy workqueue
> + *
> + * See xe_destroy_wq_queue() for the lifetime guarantees of the returned
> + * workqueue.
> + *
> + * Return: the module-wide destroy workqueue.
> + */
> +struct workqueue_struct *xe_destroy_wq_get(void)
> +{
> +	return xe_destroy_wq;
> +}
> +
>  /**
>   * xe_destroy_wq_flush() - Flush the destroy workqueue
>   *
> diff --git a/drivers/gpu/drm/xe/xe_module.h b/drivers/gpu/drm/xe/xe_module.h
> index 6272d9e41207..a8aca07846fb 100644
> --- a/drivers/gpu/drm/xe/xe_module.h
> +++ b/drivers/gpu/drm/xe/xe_module.h
> @@ -9,6 +9,7 @@
>  #include <linux/types.h>
>  
>  struct work_struct;
> +struct workqueue_struct;
>  
>  /* Module modprobe variables */
>  struct xe_modparam {
> @@ -30,6 +31,7 @@ struct xe_modparam {
>  extern struct xe_modparam xe_modparam;
>  
>  bool xe_destroy_wq_queue(struct work_struct *work);
> +struct workqueue_struct *xe_destroy_wq_get(void);
>  void xe_destroy_wq_flush(void);
>  
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index c774804ca556..882d1c855f7e 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -1646,8 +1646,6 @@ static const struct xe_pt_ops xelp_pt_ops = {
>  	.pde_encode_bo = xelp_pde_encode_bo,
>  };
>  
> -static void vm_destroy_work_func(struct work_struct *w);
> -
>  /**
>   * xe_vm_create_scratch() - Setup a scratch memory pagetable tree for the
>   * given tile and vm.
> @@ -1788,8 +1786,6 @@ struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
>  
>  	ttm_lru_bulk_move_init(&vm->lru_bulk_move);
>  
> -	INIT_WORK(&vm->destroy_work, vm_destroy_work_func);
> -
>  	INIT_LIST_HEAD(&vm->preempt.exec_queues);
>  	for (id = 0; id < XE_MAX_TILES_PER_DEVICE * XE_MAX_GT_PER_TILE; ++id)
>  		INIT_LIST_HEAD(&vm->exec_queues.list[id]);
> @@ -1828,6 +1824,12 @@ struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
>  
>  	drm_gpuvm_init(&vm->gpuvm, "Xe VM", DRM_GPUVM_RESV_PROTECTED, &xe->drm,
>  		       vm_resv_obj, 0, vm->size, 0, 0, &gpuvm_ops);
> +	/*
> +	 * The last VM put may come from atomic context or from a worker that
> +	 * device teardown waits for, and may drop the last device reference.
> +	 * xe->destroy_wq can't be used, as device teardown destroys it.
> +	 */
> +	drm_gpuvm_set_free_wq(&vm->gpuvm, xe_destroy_wq_get());
>  
>  	drm_gem_object_put(vm_resv_obj);
>  
> @@ -2102,10 +2104,9 @@ void xe_vm_close_and_put(struct xe_vm *vm)
>  	xe_vm_put(vm);
>  }
>  
> -static void vm_destroy_work_func(struct work_struct *w)
> +static void xe_vm_free(struct drm_gpuvm *gpuvm)
>  {
> -	struct xe_vm *vm =
> -		container_of(w, struct xe_vm, destroy_work);
> +	struct xe_vm *vm = container_of(gpuvm, struct xe_vm, gpuvm);
>  	struct xe_device *xe = vm->xe;
>  	struct xe_tile *tile;
>  	u8 id;
> @@ -2134,18 +2135,6 @@ static void vm_destroy_work_func(struct work_struct *w)
>  	kfree(vm);
>  }
>  
> -static void xe_vm_free(struct drm_gpuvm *gpuvm)
> -{
> -	struct xe_vm *vm = container_of(gpuvm, struct xe_vm, gpuvm);
> -
> -	/*
> -	 * To destroy the VM we need to be able to sleep.
> -	 * drm_gpuvm keeps at least one device reference at this
> -	 * point so xe->destroy_wq must still be alive.
> -	 */
> -	queue_work(vm->xe->destroy_wq, &vm->destroy_work);
> -}
> -
>  struct xe_vm *xe_vm_lookup(struct xe_file *xef, u32 id)
>  {
>  	struct xe_vm *vm;
> diff --git a/drivers/gpu/drm/xe/xe_vm_types.h b/drivers/gpu/drm/xe/xe_vm_types.h
> index 9e11c1142c3c..9b61e8bf86d5 100644
> --- a/drivers/gpu/drm/xe/xe_vm_types.h
> +++ b/drivers/gpu/drm/xe/xe_vm_types.h
> @@ -314,13 +314,6 @@ struct xe_vm {
>  	 */
>  	struct list_head rebind_list;
>  
> -	/**
> -	 * @destroy_work: worker to destroy VM, needed as a dma_fence signaling
> -	 * from an irq context can be last put and the destroy needs to be able
> -	 * to sleep.
> -	 */
> -	struct work_struct destroy_work;
> -
>  	/**
>  	 * @rftree: range fence tree to track updates to page table structure.
>  	 * Used to implement conflict tracking between independent bind engines.
> -- 
> 2.43.0
> 
