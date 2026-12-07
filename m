Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE67606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 22:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YUtIPsYo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6D4210E61A;
	Mon,  7 Dec 2026 22:59:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FBB910E4F2;
 Mon,  7 Dec 2026 22:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796684385; x=1828220385;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=PZYS0Iksh1RbVLgsFcFaOmfBPMiEF4BZgjlwxkrxNNU=;
 b=YUtIPsYoPba8XVVKIiH8TtqeA79w2sPG9CA3/1S4MwUWQOnsZz/zMcAn
 ZMn0lyks3OZUjSUhAli5YwbRo90SM7rYsDSObmUAvw6fgozYaxAiR64oa
 QRP3zK4RzaJB4dbjDy/1gG1ik3NhJvhIm/Welg9O7riCWW1jjHBlnQKUu
 GmTmqBEDY42/RPqSu9fipP3EkZTyFMNujxJAJumyWYt5uGU5HDxEMWYGX
 /tOx7ARxeWBtW5Vp45Pvf8cEDVLmpWizQawEPApcTUzFagc4romVeCKmF
 /VD8Ft/c6nN4zmf4L/Xk5tRdSNNEo4AV5PidaH+2kwwoUo53+tjiiQBcQ w==;
X-CSE-ConnectionGUID: CvV2ztn2RXCjj+lGf5Q7cA==
X-CSE-MsgGUID: LCEu06nHT9+RqVkviMd52w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="214542"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="214542"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:59:44 -0800
X-CSE-ConnectionGUID: TeVcsFpGQSyr7tEkCaP1TA==
X-CSE-MsgGUID: jRGHuI0aRBiqLGI71sTz0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6280556"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:59:44 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:59:43 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 14:59:43 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.42) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:59:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SIH1wdR00M9cGcu/+/aYsrJ36KU8BlPDl6CiI647o/LIiFlzHCgIW5H08fgnnvsQyAfXXUCELn3jonxdJ9z15noUcuOvBSpGMy/M1kceSqly33aQd8o7FDtk7LOEsWGSDC+0tXb5MhYi1Ng4F87/BRAxSRP+AAa/Hcuz2xI4TQuJ/JUzF+f1FL+x8lQIlBS8MZePNWhzeqC6OhFvp1odT6K3DBJuDPgF5SjoFVrbXySZgPX8Uopwt9KFmUPylWMXfMORgiH+CXL5J2JrOVhsgB0GE4/+PU5Fpo6gvnJE7trIsv+kfmD14jj4oZQuhNbq98RFDORJJUxrcplnM0ah0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ah1b06vyLJ+YjNyrJdWPfqh/mixdohDobr6SeVeioy4=;
 b=GZgYJUG4cVJy9rC86FOjA6sUgVp3SjcIzy3F/GklT/Ih+h57/fcxkaW3ulYW5P2E7X79tUOOy8ssoerNyGmEXOH/9tbBrZ9hlntuhZdqR7ABM5KafNfH331BO2iptXiCvdTcRnNPOpldxVjIfXdhdSA47UCag3o7nHqGfjpJMj7uC0957cii9YKjf9PdvJcQo0tkXkefyLPcZFOETSn5p7Lh7RPIJD9wwc3PdcDcQLaRmxu6Q2u7L1iVGrAJ0rSeSlpdTtKk1Ace92mzg3XDv28cYjZR/ufoZohehq4O4tAv4gRS1S4ksf2xK12bWfFhdRgvnHsKAgOKirilPhktoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4792.namprd11.prod.outlook.com (2603:10b6:510:32::11)
 by SA3PR11MB7626.namprd11.prod.outlook.com (2603:10b6:806:307::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:59:38 +0000
Received: from PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289]) by PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:59:38 +0000
Date: Mon, 7 Dec 2026 14:59:36 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Li Sheng <wirsbf@gmail.com>
CC: <intel-xe@lists.freedesktop.org>, <thomas.hellstrom@linux.intel.com>,
 <rodrigo.vivi@intel.com>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] drm/xe: Lock BO in xe_bo_dma_unmap_pinned()
Message-ID: <axc6WAW5RZz4nY+1@gsse-cloud1.jf.intel.com>
References: <20261206034613.558542-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206034613.558542-1-wirsbf@gmail.com>
X-ClientProxiedBy: SJ0PR13CA0106.namprd13.prod.outlook.com
 (2603:10b6:a03:2c5::21) To PH0PR11MB4792.namprd11.prod.outlook.com
 (2603:10b6:510:32::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB4792:EE_|SA3PR11MB7626:EE_
X-MS-Office365-Filtering-Correlation-Id: e86e5b22-af1d-4412-ec3e-08df54b5c509
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|5023799004|6133799003|22082099003|18002099003|56012099006|261026140227099003|261026121527099003|261028144727099003|10067099003|261021123027099003|261009223027099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: OHue7r/sr6xJcRZr/KOO7xpYHVfqaUOOHkGFjglCBy7b/EiCkgk+LrsTcxaJFRkXinQV8JY/niS/Ws0Aus2LTfBf4br75XIYKls/KnUi4Ani3HAyddeOHx1TD0+XHNev07nnIzCyb7lLiF/4MP7MjUFKu5VFFtmY0WsxYJJOVjNH0A7ZzXRJWoCCmI5Ft7UcaT9wRBYo9zQgyH2zZ+MJjXPgZNTfYA1MGUWL7nhY7K1dycTTJDyVDHHFmG7TcBGknnhRVN+xvhEHJzPLWNIxM4ZhXwfQd0IkZm7pFhzdXAPCW/dit4ON/9oWKEzJtDJRZ233iy/S+7xKqvWj/PNhdyulZblOXLU1Mo1VCvRXD4goX+fHTYt2OEdAk147dxAnu5uCJgl2sEK769wu91J9o68DI+ZngXXmJP/vo6wJ1+EHdeYAz+XY5aa+Av44RMqPj9TDAQEmlM9Apd2Bca5229oikoZDLJ1IlvazX61rOjyDsPVuFnIb7zTlY/26ShkyTAAJPI8uYbAmql+heujRHI5rDqGIm0z5QfJIWae4xIWoJS2uTnBzTdo1hLc5cVjX49ylrEsafhMO2zbf+jZwxorHp6oshe76X578CYXfeU00bSaj9QJqjA3BtueNqqBG
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB4792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(5023799004)(6133799003)(22082099003)(18002099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(10067099003)(261021123027099003)(261009223027099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?acoiJ0Ybt8mkkRJ0HeQL952ZX9lVYu55gONVOCeI+9opAoa+m8fFd6kEFwy9?=
 =?us-ascii?Q?gh5I3fCmdUhERlo0N9AU/haVbCEPuZx3Glm8BU4YmwItg6Q28QJ8r/yrGst6?=
 =?us-ascii?Q?N5eTPGCSOThbf/fIhvmIrggIOoNpide5xqsMqkp3Gmhc6pJjibfXIXuzx8Vh?=
 =?us-ascii?Q?BmdHx7776pAe953GcG4Uykn6sCQfEXxHIwhZ1Xzw31U4ccoyT6T90lQ52Yjp?=
 =?us-ascii?Q?yNorLwpqlPvLZTsa+mjaBvPJ0Yh3zN/VUtZyXviILgjt00Cq/r+3CkY81a4Q?=
 =?us-ascii?Q?nVwIMzomvFCnuIGV1xG/7qkKhAcj37nP647Y6u5iowM6hm5yYagCvFMM8A7U?=
 =?us-ascii?Q?CbRTJi1AX8i5ZkP3h07ltvHZXG9nQljJgpItPKYLioYrLoUqPJktCV/iCVwR?=
 =?us-ascii?Q?qxguSi0guLc6T/eTjenSO9xULdIXUAI/y+9v/fzsovAf7Il4P1R5AKijKPi9?=
 =?us-ascii?Q?s6tLtTVX6gj/G1A74eFzS98fBUcS/IUyIqtOCOJGw7+KPO2cHQAKxHxXR8ln?=
 =?us-ascii?Q?XGWe3afEtu0xAKaKHbOwsIG93jgrUxZX66Wkl/JDH2Bd0zXpbxCdz/R78VGM?=
 =?us-ascii?Q?bkDvlnLXHDw5gRj0PLZbN1/NMDmp17eUE03rMMPqIuFHQVNAc+zc4u2VT4U2?=
 =?us-ascii?Q?ffmXjf4ZGDsGYUmy/kJDpx795ZDSiWxgTS+WgC7NhVCN6isHdN/qDBYDE42E?=
 =?us-ascii?Q?Pgy8tXfxLk/vx5W6VaSE75shmXGlok96ljFWCfiGCLPped30qE1lHUXeHV/o?=
 =?us-ascii?Q?7vc/ndWtzYpuUjg3MRgFgNkiBNxkLYtZ/Ph8AJ9lm+eJ2itEfSAbDsgEaD1x?=
 =?us-ascii?Q?9bHQM9nCfB3vCLrEiOdL9hx67qwb+PB29T06NytJPeP1Qql6MboDq/ZcVbiz?=
 =?us-ascii?Q?EvgFMnCICnXd4BC6Fn3DscRH5IU2m5sAX/ubYrBMNvbsU+3NyTFEUuKc4eOK?=
 =?us-ascii?Q?/UsWWaDu88lEKLNe+uEalUjSC7FhYPhSY3Nj3Sqd6iY6mxzEySjFLW6UT9X/?=
 =?us-ascii?Q?7uTXuvZu4i9+RxWGiMIYf1qkJOErHrLKOGPin66gtkuYZQ45+7DD3EnfFcsX?=
 =?us-ascii?Q?xXcXkkjvN9JGkU59xhE+H315KV1nPZX5wvGOQPcBuwK8DZCFBKnIsRoHmkBW?=
 =?us-ascii?Q?YcXyPkmDEIRiJYaRGfHqooSKj5nVM+qGR2zOSJHVzJBMyNg59702NuKuUlM+?=
 =?us-ascii?Q?sTnX9g/tSQofd2JQ9RJ0V6ek1FYUD8kvBo81QaY09fXYWUGmkzS71E9XtWXt?=
 =?us-ascii?Q?i0cEZPmq7c9OP+MOQGa3esFFyLFVMkyYRN4iswpMxYf0HertK9M5+fG8kH33?=
 =?us-ascii?Q?/L7duUqUUL/81Emk5OI/ixnYbK9Gi5XU5yZAtZwDFkS01NDKWW28yUTe33s1?=
 =?us-ascii?Q?tUBIv9O/71PDRS06IP8tfcvY9/PIFqovsP9ND1jOdpzfVUcZHlM6Y6LxWvtc?=
 =?us-ascii?Q?nWBsMzafqFQfqe+cXxjYeT34NdSglUu4rkZGhku5u9dlOODo3aTpm6gujplK?=
 =?us-ascii?Q?ZVNuu+LwiHpToJZGZgfRb26mUnNQfdAXnm/J2hdR4fBR32H4CRhWhb+hLtT8?=
 =?us-ascii?Q?nIZavAQax/usPbETJVuwm+xOWvKh++CvRQUZ0TxkN6TtrOoD7Dp3uRUhTxj6?=
 =?us-ascii?Q?V8juiq+idDvBzbNkJ5uY1+Oa89VZNpieAOt9WWQOw//e+X0BSks5UsvZwYl9?=
 =?us-ascii?Q?WJ/LFqyHuZtz9F9RXzLee5b6Alex7bH2uemGF6BykqQ/lPlVUWdeDFA5b3pD?=
 =?us-ascii?Q?XBCHTbGrnQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: TfO59WOc84J3i3HcC8R9+6IpV1EMWGr4b7QuiZArWcwlLMP/3IohJWkBZ0OQIqdLxeSVa+HWgduWMXk8AdwcnqTf6NtFBU3d306nz0AjVzU34rxvrJZwJxFfXF8YsqchbGb34kVIJUywT22fQKzsWUCSmk32nOIpkeqBx5d/2S7gTsrDTT33fFoSSLL8Aj/g9NDExh5USjuvYaU4iNaYwUzBR5DugFhYhAqH+6LleTYrQv26K6fcfmdINIlBXJfGQnkHNMhUFILiTWrTlCXoD0o8OTyxMDZwTxHo2rDHV/11n8Z4VoshubjpPuwHLwbWOqvc6rQ/M0jJscMG5h53gg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e86e5b22-af1d-4412-ec3e-08df54b5c509
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:59:38.4034 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 26TCo1z9C7SoLwIYyyQ4yXTk9NIvc2eAtwKRP1Hw94IAbZEKFTTespNcaJTAq8IQxVRvoL9Y1R7cYc8dJQjAJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7626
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

On Sun, Dec 06, 2026 at 11:46:13AM +0800, Li Sheng wrote:
> xe_bo_dma_unmap_pinned() is invoked via xe_bo_apply_to_pinned() during
> PCI device removal (xe_bo_pci_dev_remove_pinned()) and driver teardown
> (xe_bo_pinned_fini()). xe_bo_apply_to_pinned() drops xe->pinned.lock
> before calling the callback without holding the BO reservation lock, so
> every other xe_bo_*_pinned() callback acquires the BO lock internally.
> 
> xe_bo_dma_unmap_pinned() omits xe_bo_lock():
> 
> - For pinned external BOs on xe->pinned.late.external (pinned via
>   xe_dma_buf_pin() -> xe_bo_pin_external()), reading ttm_bo->ttm and
>   freeing xe_tt->sg without the BO lock races with concurrent TTM
>   unpopulate/destroy paths (xe_ttm_tt_unpopulate() -> xe_tt_unmap_sg()
>   and xe_ttm_tt_destroy()), leading to double-unmap, double-free of
>   xe_tt->sg, or use-after-free of tt.
> - In the ttm_bo_type_sg branch, calling dma_buf_unmap_sgt() without
>   holding the BO reservation lock (aliasing import_attach->dmabuf->resv)
>   violates dma_resv_assert_held().
> 
> Acquire xe_bo_lock(bo, false) before reading ttm_bo->ttm and unlock
> afterwards, matching xe_bo_restore_pinned() and
> xe_bo_notifier_unprepare_pinned().
> 
> Fixes: 3cbb651117ff ("drm/xe/bo: Add a bo remove callback")

Thanks for the patch and this is correct but we have this fixed here:

https://patchwork.freedesktop.org/patch/776140/?series=180217&rev=3

We get a fixed merge soon.

Matt

> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
>  drivers/gpu/drm/xe/xe_bo.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index c89b39b50..febfda241 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -1878,7 +1878,10 @@ int xe_bo_restore_pinned(struct xe_bo *bo)
>  int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
>  {
>  	struct ttm_buffer_object *ttm_bo = &bo->ttm;
> -	struct ttm_tt *tt = ttm_bo->ttm;
> +	struct ttm_tt *tt;
> +
> +	xe_bo_lock(bo, false);
> +	tt = ttm_bo->ttm;
>  
>  	if (tt) {
>  		struct xe_ttm_tt *xe_tt = container_of(tt, typeof(*xe_tt), ttm);
> @@ -1897,6 +1900,7 @@ int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
>  			xe_tt->sg = NULL;
>  		}
>  	}
> +	xe_bo_unlock(bo);
>  
>  	return 0;
>  }
> -- 
> 2.56.1
> 
