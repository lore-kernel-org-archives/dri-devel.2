Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC083606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gyWIKgO8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB1A310E9F8;
	Fri, 11 Dec 2026 20:51:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2E0F10E9F8;
 Fri, 11 Dec 2026 20:51:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797022314; x=1828558314;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=0crGrh5i5KygHMhj1LcGfIXqM5pFryKULyALnj69nKc=;
 b=gyWIKgO8WeqXueCTWsUaMKIVi31bx82Me08XuDXY4lkwVDtXP6FLIbr/
 T+xoZ+fAUMtf7O8J1/2v0DLl1GfMAp8KhZCVniAcL1kQCBJUpBywP/V8h
 q57x6OzoozHgzURFQgwe3P2x29GWCPEtthEuP6qL1kZS6js6rdm7EsUXz
 5VqptWgjO4Ksi01VUASKF+fV3Qh+x4lSTl3WHROEG0F+TN3nzBVnvXLPk
 Xmxpxez+srjyhxQL4gkHVIeXWpDIdVzVOcwzDinwkTJSJVXG0qFHRlvVN
 3+3GAVuPNJLPQqDnWY+SuPQ0DzeRLLrYL6kKp1Ig0PDYE/PtvV3MuFMNi A==;
X-CSE-ConnectionGUID: 6sDnnpzBRXiCEUKM6ibBYw==
X-CSE-MsgGUID: wF8kxg13RqGoPt6f+5tRAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5975063"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5975063"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:51:53 -0800
X-CSE-ConnectionGUID: SXvjIh4XTyu0WBJdJJByQQ==
X-CSE-MsgGUID: 8TAhoxFAR7mYni8jKhJY8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16370004"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:51:53 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:51:52 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 12:51:52 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.12) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:51:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Bt7iX+k6nb22hovN8//m55SI7ejcq0DQ9CYuPTLJF3YIpfORB0OHQkcQNvh0mUODt8dqgcbWdP66jJsYYwNkbvCdOIDWlozXEBM1rq94Uin0XUAIOWp4Ji6l8UW691iep+UekI/DoidFXohvGbi2vT2SHMwpinFqOa86HwRU2lx1LCMmosKXTN7NXrMSJBwcRUit61ByG5rlJuZncgDkVHkhxfnhDl2E4zZvaPW3O23WSVdOgnGlwvscaBRuB1ahxxkqYym1ZZA6sn7eCqztY1APyfeQArqEucPFesYJCElh3keMc7yE7mCG6R+dqsihuSUyYOHfksWWbfBpeBaBGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0crGrh5i5KygHMhj1LcGfIXqM5pFryKULyALnj69nKc=;
 b=im61sY3QyNsBKUjtGAQAxrqM/eECszOuOydeLmui6/k0WD52ubuCCJrqAQstwryKNDlVtOYupIjfEodl5ZytTB/ujOCoUOZQRhBEhd/BwFBxLdFYyY8keXGOF7NuN3N2HgxATofrmjvl5wBXATN0ZwmrML5mu/ehKSPIyogAEQ2rZDENL/XyYDZdVFBA+fQbvqGWf33jwIO25z/sJ9vscxaN5m2T1HRf5kEC1f3nSEpqAajbxvV0wugVI8oThkl7F/ifH6bcQvmb1pX6NC65eWMfBXL0TR/CrEUX9y+WeeiOH7GsSeHZgRUsSS7GV+s0IqUyNK0oTtgHQugSPcVZvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by CY8PR11MB6962.namprd11.prod.outlook.com (2603:10b6:930:59::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 20:51:47 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:51:47 +0000
Date: Fri, 11 Dec 2026 12:51:44 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Baoli Zhang <baoli.zhang@linux.intel.com>
CC: <intel-xe@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <thomas.hellstrom@linux.intel.com>, <matthew.auld@intel.com>,
 <rodrigo.vivi@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <honghuan@amd.com>, <maarten.lankhorst@linux.intel.com>,
 <mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
 <simona@ffwll.ch>
Subject: Re: [PATCH 3/4] drm/gpusvm: Do not WARN when a user-sized pages
 array cannot be allocated
Message-ID: <axxiYKeIWDPgQEly@gsse-cloud1.jf.intel.com>
References: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
 <20261211032536.115470-4-baoli.zhang@linux.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211032536.115470-4-baoli.zhang@linux.intel.com>
X-ClientProxiedBy: MW3PR05CA0022.namprd05.prod.outlook.com
 (2603:10b6:303:2b::27) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|CY8PR11MB6962:EE_
X-MS-Office365-Filtering-Correlation-Id: 375e1fc5-5c6f-414c-62b5-08df57c8923d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|7416014|376014|11063799006|4143699003|261009223027099003|261009221227099003|260925021311599003|18002099003|22082099003|261021121427099003|260925022911599003|56012099006|260925021911599003|261022105027099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 7K0biW8v/tMaPw3O/mmYR46qq09hK7S92u0TbLmA4OgRdrXB2t2MIQCmK84fYEsPUo1k3ilsCsv7+T7Bd38WAc7WSZoDe7dMic6/d2msDLLo3NnkPrXs0RV6zPD6AO19DLIgta26jUxTuMocdgjxrEV4UG5eksttP6/D+w+Y+DYweqkZ5bOY7M458aiND6jfF7yxZ34z27CyTDC8bFUdfOriSfLXyR885dNsW1LEZEYuYFOsCcY0bSqu1hXudxO7QiCOnaalI2dq4aW5DvmEwnxrHbe6//rc0MO9qjZnJ9tKCCt9hSQGIXnZUcj2/egS8qXsYfmVRoFgzL5lByL4E1GWhw1Q/jKUxci+NRovyOMFKouqqbZ5/Xfw0HJVmLmxF7W0St93ls/FSU3QdCO5tVpyGIyNpEOvc5pCqrE7BQXo6F4yjd6E5XmHeHzsQ4Mz6UQeCliLiLDscQhpqkh5WW1qpMVmdgVY0JwOZ7zZWTkFVqcYWRfXsfuiSrx7t7DFVRVeoynu3IJ1yTLuW+3DYEDDWn+yyvvXQ9yIHeUr2lXZWSF7AcH6btxOAgEcGF1fd4XFVd3WrADzC4fofIgGR+mA7hw8pYVjSIXSiiOzeQ4xN+kXRkEIYy4rPbiNS0xFE9OL14YmF2C31+820vouAvZQjz3IwPQfjdvq3Od20ig=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(11063799006)(4143699003)(261009223027099003)(261009221227099003)(260925021311599003)(18002099003)(22082099003)(261021121427099003)(260925022911599003)(56012099006)(260925021911599003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/aSthpwHYIa4XTY/Zbh7HkvUAEw77ssnp2AvtKPZt5WqETXfX6jEE6ji2CXL?=
 =?us-ascii?Q?E8NkeCsQDk1P7apt19OZcEZGgnrzxmq6+OVsZX96ouvFXmmjgXFlwI4+/oOU?=
 =?us-ascii?Q?Qh17UhsnYxN7ABEoKVqEx9zIa3eWjY4C6TpzczTjqk5uZCZdzzjvcH92YNnN?=
 =?us-ascii?Q?tKZw1b6LGx4SoSV83+oHW3wvbAp0Y0+rJX6oy6hv2PFdb/Dnf0UYMaiAGxZW?=
 =?us-ascii?Q?qpLxw9Gn3RKXoEjDOqV8ejoGPGCp9FX4PNmx3Woz63NfnoAU8gIVxF4inHZ9?=
 =?us-ascii?Q?R2POkHgXKB9K0LQcReJh66rxJhZZaox8UDY90+l/UgITxyy8VQp9tmyXF2Ki?=
 =?us-ascii?Q?mMKupoL7SmiOVSRnG9vJf/5iiV6hVLFSm0aEQkQL/FAHOGTMPVg8zfpl4MLX?=
 =?us-ascii?Q?z+yNRGKAxIXA2QJi0/SNLLUDjfqgf1FDk0KinbpxnfkTJeu+wKvdcX/NPDo3?=
 =?us-ascii?Q?Ql5T2pWcg9clYjIrWESKUEIl5NgcdEVzgbVH5tDSa3ULySkCdzSrxeL3v5u4?=
 =?us-ascii?Q?4rGtg/ck/dLYaCL7dwZm2pLBQ6Qw9yC+M5pnCtaiEAzrYaUH34aLNa6E9OiN?=
 =?us-ascii?Q?xwCBz/hTt7QhHgSTru9XBXSg1tJpup/0YfMJ1w5rv+NKUbMYyjW0DSZ9A3v2?=
 =?us-ascii?Q?8hL38luAwnRd0tnXYRD+MpAquUFN4r5tgf/rIfXgZfdTGflwwYy1wB7TxAeN?=
 =?us-ascii?Q?ytXUJ8lUxU2uu2BYJ4LAksOPCnA9Umqb3iWY+oTk0jURIJaWkclcXqBbRvpc?=
 =?us-ascii?Q?n3JnrXOONIYnv0tdx5hmBrGB5RTLIHZ92snL7bUUYSm0iaB7b6C+WhQktUtG?=
 =?us-ascii?Q?0rRyEvCcEyZYZsNll1/65lP2j/7AtaFNyuOgWGApf8uWnawCpmTBUawRKALz?=
 =?us-ascii?Q?Z/ihl2RmbuCD0bLqz/nbyN8r0emRGT4hK4qHtF57/eNnl03pYYFqlIKiOZmV?=
 =?us-ascii?Q?Z0M4EDm6W9+LseDNIAeCfVKrCazByl1BIkBUptFlrFgApIMXTy+QoYq5qiqI?=
 =?us-ascii?Q?Jigxnu80OChibn/DyDku+/j5P88sAWEh5+tQDIxN1CTEFsUMK0Z4aUWSK21y?=
 =?us-ascii?Q?LUr6lH1Ct3DmTEKZhTBb6Pxm+VxKORCvJEJsuHM0gJ68UtgBKYBb6S07s+wx?=
 =?us-ascii?Q?4b+KgMdAMjnsZSajdk/omzPCtIJpw7K/NcfKm6kHTsE9f9zVcfZnM2CrvqOW?=
 =?us-ascii?Q?DktPHeXnYNL+ve5hRViKwqVT7CsW54Vse2dQ9oVCDcBFr0vnwE+0BP3Wx++q?=
 =?us-ascii?Q?SNuUX3RliBWZ+3IQIWwJRhbFpMqeePyZl+WBy3zWhU4oqQ6AzRd7YUoGhPkt?=
 =?us-ascii?Q?/4dkqfjKdasTz4d2XItoFCOUSji34B0suQBCwYJrkf6vunZcyPJjDVdx6w9L?=
 =?us-ascii?Q?b5v0DfKb4UGOlTvozYmw1/P3QU88LaoZGTYrox7p19ZbZlxJv24MtdqZs2ZA?=
 =?us-ascii?Q?R6nYcClyMUuX/Qpt3AUCHslEhPmt3zIVyzKJaPH1LuKwC/aAFSl7xU4/pDBG?=
 =?us-ascii?Q?yF3xaWnBbraHLjodTHOrfo/YQMxlGaoXHFnorZRKSlWT8U+WjM8q9g0kvgq/?=
 =?us-ascii?Q?IMJxjxWb28v5A4iSQKBU2HjA1IcTeKJ7n7GxkVTgSLC8M87bEhV/JnhBP1K/?=
 =?us-ascii?Q?tcOnX+0iJN+jjJkvAgpkYpd8RuZARsRzbtYAA4+Z/TlBl2S4wxQ/Wij7IXsI?=
 =?us-ascii?Q?STcAvzyp6j+wsZSd6zsVJJugdI/fvb8bGtLnM/O3084QG3+jhwqr0J7Iinp1?=
 =?us-ascii?Q?UdAaAO1jAQ+JxqJmf88rVPhstA8mUNM=3D?=
X-Exchange-RoutingPolicyChecked: FCWTZ+UBffpXxDQ1jti3RD+BjJPb7EcEwrRNYQRsHxMBhT9V4QiQuvTeKFybrlBjE7xSOa54LmtQGHIFYoXyRvxuIFmWUcsP0lgMixwkffHojMKXu1f8n+4mRGUWPH8X13WvF+iyRGwU+vuEBcDFU/3jgn2moaYHI4z935QGvp7SpiRa+vT0YCmlBk76+sjCfZk/vAc4QUeaewaSZJE8FT2q4ZmkG2j2fpEXUj3T8is63ylq5MLRSdft1kZaM8HcJXBheMfdJjxrH/ygKR09IrfDopPgklosIDKMJPClwMj0mOarI/YjHe/nmHBs24xibhYOCmRbf3q/Aic/apweMQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 375e1fc5-5c6f-414c-62b5-08df57c8923d
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:51:47.0381 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bUv6wUbDI3wP/Kb5EnRo4q0WSxsE5hYlxQ8hqAmjIBTM1diCBqVLV6ZXX9txFGiggaLxnYSLRTN2d0J/8DlDhA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB6962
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

On Fri, Dec 11, 2026 at 11:25:35AM +0800, Baoli Zhang wrote:
> Syzkaller hit a warning in kvmalloc() while binding a userptr in xe:
> 
>   WARNING: mm/slub.c:7023 at __kvmalloc_node_noprof+0x743/0xa40 mm/slub.c:7023, CPU#9: syz.3.4/2783
>   Call Trace:
>    _kvmalloc_array_node_noprof include/linux/slab.h:1374 [inline]
>    drm_gpusvm_get_pages+0x55b/0x1df0 drivers/gpu/drm/drm_gpusvm.c:1504
>    xe_vma_userptr_pin_pages+0x25e/0x370 drivers/gpu/drm/xe/xe_userptr.c:77 [xe]
>    new_vma+0x84f/0xa30 drivers/gpu/drm/xe/xe_vm.c:2662 [xe]
>    vm_bind_ioctl_ops_parse+0xe7c/0x24b0 drivers/gpu/drm/xe/xe_vm.c:2840 [xe]
>    xe_vm_bind_ioctl+0xd29/0x2440 drivers/gpu/drm/xe/xe_vm.c:4077 [xe]
> 
> drm_gpusvm_get_pages() allocates the pfns and dma_addr arrays with one
> entry per page of the range. For SVM ranges the size is bounded by the
> chunk size, but xe passes the whole userptr VMA, whose size userspace
> chooses and which is only checked against the size of the VM. A large
> enough userptr makes the allocation exceed INT_MAX, which kvmalloc()
> refuses with a warning unless __GFP_NOWARN is given.
> 
> Fix this by passing __GFP_NOWARN to both allocations. The bind still
> fails with -ENOMEM.
> 
> Fixes: 9e9787414882 ("drm/xe/userptr: replace xe_hmm with gpusvm")
> Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/drm_gpusvm.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/drm_gpusvm.c b/drivers/gpu/drm/drm_gpusvm.c
> index de2fa2684e846..461fac8291cd7 100644
> --- a/drivers/gpu/drm/drm_gpusvm.c
> +++ b/drivers/gpu/drm/drm_gpusvm.c
> @@ -1829,7 +1829,7 @@ int drm_gpusvm_get_pages(struct drm_gpusvm *gpusvm,
>  			goto set_seqno;
>  	}
>  
> -	pfns = kvmalloc_objs(*pfns, npages);
> +	pfns = kvmalloc_objs(*pfns, npages, GFP_KERNEL | __GFP_NOWARN);
>  	if (!pfns)
>  		return -ENOMEM;
>  
> @@ -1849,7 +1849,8 @@ int drm_gpusvm_get_pages(struct drm_gpusvm *gpusvm,
>  			if (drm_gpusvm_pages_first_dma(&svm_pages[p], NULL))
>  				continue;
>  			svm_pages[p].dma_addr =
> -				kvzalloc_objs(*svm_pages[p].dma_addr, npages);
> +				kvzalloc_objs(*svm_pages[p].dma_addr, npages,
> +					      GFP_KERNEL | __GFP_NOWARN);
>  			if (!svm_pages[p].dma_addr) {
>  				err = -ENOMEM;
>  				goto err_free;
> -- 
> 2.43.0
> 
