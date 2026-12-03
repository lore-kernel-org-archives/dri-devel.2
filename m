Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 560E8606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 03:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YHmmfsfJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD89D10E2B5;
	Thu,  3 Dec 2026 03:43:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77D7810E083;
 Thu,  3 Dec 2026 03:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796269424; x=1827805424;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=6HbqH54FTj6J6IDEvMCupBARH+L0p82aSoe4yGvQea8=;
 b=YHmmfsfJOVQ7S3jo9EwbC/mkY/KOaRqceaTc1IukzDGKE1tTFPvHP6D5
 tvYMjw+SexhA0C/IZvWTywV5HxSG/YVz8fIOTf+cQczSqDGB+L0jaTJ8C
 AhMwiK9Sw5WBpi89FGglKRieuJIlv8D4JppsC2rUuD6ofoJX7zUCINMKF
 jFVZx6Q/lRR9j/qBHxmu3qcZcKRpamK6oL7MqmHJvB1vb/UzlHjQj+R2+
 hAI3ICRw5bxBneB3UdOnsaqpQsq8FDrqXQQVIR2AV1uPIgbNpO4w1/HO3
 CvBTEvS+ne32PGmvvNaAsVs8NLT/gqi3N4qLnT0xfHqEojfXXRO8ReGis Q==;
X-CSE-ConnectionGUID: fydXE9lzSPq8rOuTISBO2w==
X-CSE-MsgGUID: 1xkjs1VKRzasOOa3TrkAKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5218319"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5218319"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:43:44 -0800
X-CSE-ConnectionGUID: sBaZTOiEQTWCUMd2paQlEw==
X-CSE-MsgGUID: Qx3gVfVjQVOwOVfnm3yYYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13494841"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 19:43:44 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:43:43 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 19:43:43 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.41) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 19:43:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b2XlSGgmbEuWBl6wr9UWdjV1KPHvacMzsoDHIpXlYObcBpMBivTxjB/RoBREABeOcDnQrU0vfLUMH2VJKgpbYAoxI+TB8pphgwnpJmb0iXFzAKPEShnTbjAEwcwLwirJi8UiVNpYaVLisJuK3SLlubSIGGeT4Pnmpcw/rGyul3FLb4fwaHkibA39V1dbAFx4Nq41gbsVPIL5Bnx6ApfOUMXGAgS3wYVRggckdDsHq8GcOtdtbC3LmMPeXb7Oz96s1oPjuTVkgXcVO7MiQhOSK9zWbWuaCVtqFG0EtM/18MEYV29Jv6Flc2fdyruzRKSaM/AceYJisc39yZ/TBDkzAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OoZd3id62X/tIdj8z1tsuNrwn6Y3Wr/JSvgH6R2uPS8=;
 b=azXkSMLxfmkXn7MQeGElC7dpMi4XOfAj+Rr3TGGdxhbpVWEIWCIzFazT2I/kPG9nghx7vmVy6p9tLIyECFELroNtg2bDo6qgEDC6er30YqH4pkSQgEiQxDgFB2UfPf7SzXZNP+UniInusm6dCFooeYA5OI6NqXBWaRA6tiNKNXAe97Vz6oMZygvqCCgUdX2JUw8hqzUVjK0iQ6PSKXffw1hqhQvFXXxcz6i6+Nu282noJglAl+Zai7xJMwkfXtzHe9KR/xWW1gG9ik7q8B4eH5t4WqHwGBf7dMKqYRNqK7tY0md673jUB2jZyclfxSj56hwQGQoxwo28vRNXPBMlyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4792.namprd11.prod.outlook.com (2603:10b6:510:32::11)
 by PH7PR11MB6907.namprd11.prod.outlook.com (2603:10b6:510:203::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 03:43:29 +0000
Received: from PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289]) by PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 03:43:29 +0000
Date: Wed, 2 Dec 2026 19:43:26 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Arvind Yadav <arvind.yadav@intel.com>
CC: <dri-devel@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <thomas.hellstrom@linux.intel.com>,
 <maarten.lankhorst@linux.intel.com>, <mripard@kernel.org>,
 <tzimmermann@suse.de>, <airlied@gmail.com>, <simona@ffwll.ch>,
 <himal.prasad.ghimiray@intel.com>
Subject: Re: [PATCH] drm/gpusvm: Retry invalid inline DMA mappings after HMM
 faults
Message-ID: <axDlXn55hn5mgFnk@gsse-cloud1.jf.intel.com>
References: <20261202080817.55658-1-arvind.yadav@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202080817.55658-1-arvind.yadav@intel.com>
X-ClientProxiedBy: SJ0PR03CA0215.namprd03.prod.outlook.com
 (2603:10b6:a03:39f::10) To PH0PR11MB4792.namprd11.prod.outlook.com
 (2603:10b6:510:32::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB4792:EE_|PH7PR11MB6907:EE_
X-MS-Office365-Filtering-Correlation-Id: b5d96cc2-977b-403a-3403-08df50ef985d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|261009223027099003|261009221227099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261028144727099003|11063799006|261022075727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: H2ZuWQu4347zuwjfoTKgh0TVgsIfRCU3r5d03BD7/x5DOITtkIoeznpgSiRLUKnh/KpvEOce2tzvFoVYc0iJc00s631rr4vit6jSk06k/83y29/Z7q2LqoSvNJbsRB5GYy+TFxmjq1dlVjUCR8eyWg1onG3PFHyGgU3ucA0GVr549HPUZHO1bhkTmynxltzBCwKKXUYn19OBD6lbwJmzF4oUA26IeI5FQpTBOWU2MbLaN4qhd6qRzhHd+jz3TYL6RMRbIc0167TzLa0ScEUTUX8kWFmdHL7geCzhh9OZvw21d0OkjsZS3WhtV2rZujrlvtnorJ3O0FVeXbuhYzJxF1btYk7uS3Y5zHEyY76L1ObwIBAST//VyyUkI1CnXDWl6KQsK6Uw2zfIJ6IUckqJyXXPSekicRyb/ZB1ydpVOQ9+dIJnXDHlGemRbuGST2zybvEeHzVmbjCI21Iu+E8NlbfcBBsdYRy7MNA9EDspFRSieS5VXcvP+g7B3gF9a1GUyIQbHm+focbwp8tcs9bO0NDzomh+N5PO6Ee+uAKssDX2cKgLyQ4DRbsWH9zedNIuFiv4pB39RyUQ+jI+LkQOZARg2ID7LgXf4RIKCbsH0VNdjGkJ/x9fo36uNFHD0OZdFGUyWEsOp0fGc61zJjxURlCmZstEu/Ud2L+FpbFvgJI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB4792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261028144727099003)(11063799006)(261022075727099003)(261026140227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?iQGv4WS9Pbuw13PodZ/t8yrIaq98mmK6w0ZZgZ2B451H2A2hjet/kgLbD4?=
 =?iso-8859-1?Q?w3rbdeAQLZdkKral+6inSHSVz9O/uxa3pUl5YmHpRXaokDLLtwMxIbK9cf?=
 =?iso-8859-1?Q?hYlkMfywoME8lyEjIeXIgHF0Ecwc9brw8vBvPfsZIPRGl4Q+6HNV7EgXIs?=
 =?iso-8859-1?Q?D6IVOCggxBWo3AqQ/C31Vxbu+Y8GaofsNGgNAIm2515re4DnTI7ieSJVsv?=
 =?iso-8859-1?Q?Hsd1RCPga+YXvpP86pWgrgIC9gtazS9Do8TUMXWKocPHA6ZmQ1fLxBLJdT?=
 =?iso-8859-1?Q?ZAVqN5eB5YTCs/Be3GrrjRif/ahOuShCCAsGTsy99NX9eh3YhWa1PiMY6R?=
 =?iso-8859-1?Q?N0OrMzWhUbbfTKmMEFgtKN751u1AS0LVmEva+mOYr2ao0U1RHrWuqeXE5G?=
 =?iso-8859-1?Q?vBhNnJiWpPYrQ0SqLMtdv1AlhlB7ZIc5wVfZuEcW3rFrto2Mkx85BdwafI?=
 =?iso-8859-1?Q?XSKDQuxxRi5ls6MW6sHMywua3v7HDeVZmkbOPplDA3Ck/0gLSgQgfIGIcv?=
 =?iso-8859-1?Q?oh+rSw4eamAflNeHIO9Lk9qpkXkJW9R/5YtotVhsQb2//R4O5MNBtjMZPU?=
 =?iso-8859-1?Q?uSgWlPy9MEXozbRVvJA8GSyqL3jiX7449jf09aoyyc5silLbMBnWqQxAKO?=
 =?iso-8859-1?Q?DKzqq5Cu1doGBylJMIGYjYuVN8X3eeIh58Aj+/mDm0yP5aZa/SHfikOjkY?=
 =?iso-8859-1?Q?7jNqVTG2IzNNVh8tjLu4Sx/iNS2jh1Q8pXNOO02NoZvoAJ2fmTdRHDdUFn?=
 =?iso-8859-1?Q?xg7Bhx95JainWaE9TBcmvrKcEXESq6dqIrDNvMSdynZ3YugFVNWRJsynWo?=
 =?iso-8859-1?Q?j1JjWZ2zSjFJtJBiLr+2ZaXXrpbdvj16RypJqcpszFA33WfoWAnWZ7gQbb?=
 =?iso-8859-1?Q?IIMuTxaRWojmaRJSGtVmzsfaOZu7zhWsj3cY/bVn33EqTA9avY/w7ip45W?=
 =?iso-8859-1?Q?/0mnuZ6Op8jsRrBSQaTc5PfIC8EjgdGWRa/mQ6mjuw/ue23kj0vCUSWeSu?=
 =?iso-8859-1?Q?rhXvdpcOIUTn3nn3lvsHu0h3bazC48t8a2WAECVw2Qup/5a6nhRsHqkVbS?=
 =?iso-8859-1?Q?10FI1Hx+r3SoKIhzIt6/bz6NvcVFCEsuTCre3lf91mkz6EVpw+0WvkiJPu?=
 =?iso-8859-1?Q?wmLMt8F1Q/9j3EA9DM6oOMERXx5vWdjatqglBqsvjvMefE2y+Lxu+EC8m6?=
 =?iso-8859-1?Q?AEHS2AvGVDK2L2kH+sYFwWsU10OkGRu8YiNlqJvLX/lM5FObyZCgjo+Uzz?=
 =?iso-8859-1?Q?4lfMaQg9npw1l0KPBuTOcYbFbtzW7KbHv1mFPAF63jmXc8EsmO18cDFtzv?=
 =?iso-8859-1?Q?Ke5dKDk7+Fk6/0MhwBFIIGezXr/wsj8QdQnBwko9kd2tynAiyTYY86tlKI?=
 =?iso-8859-1?Q?NkVyxRzNAD4VmS6qDtc2b99BY/BlYcjfrZyWZea6MG6O9Vv6wTHDqG1LUi?=
 =?iso-8859-1?Q?OAeGdL5DuSR09HSiTbHuJ6lz0k/0aL4sL6V60D+n7TfazxdmznELVpzyAJ?=
 =?iso-8859-1?Q?QlSQjoZ1OQW5a3fyWDcQtDTKotGxx70N1mHd87FmAVR8SRl98H4FJ0zazH?=
 =?iso-8859-1?Q?X///yzbkbEmYk4Bv3+YMt+r1OhUPEQVbR8OVfNjEIU/KB4E2mw/1llUTfM?=
 =?iso-8859-1?Q?nmcGft8LCsQDjLPnkGr/tNWZjTAMy2WKqzhdTy2qkOlOQTeE5ODmbFkAqE?=
 =?iso-8859-1?Q?sFHrcTCMD3I43Bx2v7dJLdYQeJ7niGkStYINvC/BUo/Th5KR6zW+/0LR8q?=
 =?iso-8859-1?Q?SC6Pa/HvhDFSeLO00pv6gh8A2J+nR8BYfJ5UgPMyp4xayMhzgCDCNiCIZm?=
 =?iso-8859-1?Q?mhIeM5F2fyNpYWeS5hsc0qZIFfwxpk8=3D?=
X-Exchange-RoutingPolicyChecked: PFS6c1PbyN5q4nBnQTWTFdhcxcb4PCXCyTp0F5WQmiIJydwPQgCvbEVJ0K6B7BH/haOxuQLTEYq+yhjD6xXhVyogA2pLMmCNBmeVQm1sVmcBLAREstmFE3U/s6P+eIskXOR0Q0/fuYG/oiqiVSdxZoPVQ3ftJu7WQklUXhe4zk6fLiWDVYmO/y7r1KVi4xYr8O1WPNXVJAbmW4R26C3OliwZs0vq0udDFQ4oJQySUkMqgVycHX7KiLqhlkv7aZtyEWOEfe0SRb3N6fQ+BjTfDh7JvF4sv0qrN0tm7PdLY26MIjQWspRZ+73HyrITVk7MgNXm2zm8ivp24okYF+C4Yg==
X-MS-Exchange-CrossTenant-Network-Message-Id: b5d96cc2-977b-403a-3403-08df50ef985d
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:43:29.5419 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Im8kkAXR5rL7G4K8Q8wa/E/19DYJScGz1iQ7Z5I3Px1udJKWBa8g731/OhDsW02jQPFiHP3r5o24d4/wMFOkZQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6907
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 01:38:17PM +0530, Arvind Yadav wrote:
> When a devmem callback is present, drm_gpusvm_get_pages() continues
> through HMM even if the existing DMA mapping is valid. Invalidation
> during this window can unmap the DMA mapping while leaving its inline
> storage intact.
> 
> HMM refreshes notifier_seq internally, so the later sequence check
> can pass. The inline entry causes DMA array allocation to be skipped,
> but the mapper then treats the stored DMA address as an array pointer.
> This results in:
> 
>   BUG: KASAN: user-memory-access in drm_gpusvm_get_pages+0xe12/0x1380 [drm_gpusvm_helper]
>   Write of size 16 at addr 000000027abfd000 by task kworker/u64:71/693678
>   Workqueue: xe_prefetch_work_queue prefetch_work_func [xe]
> 
> Before mapping, check for invalid inline storage under the notifier
> lock. Clear it and retry so a DMA array is allocated before the mapper
> writes to it. The retry uses the existing timeout.
> 
> Fixes: 8d242e452ed7 ("drm/gpusvm: keep a single DMA mapping inline for THP")
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>
> ---
>  drivers/gpu/drm/drm_gpusvm.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/drivers/gpu/drm/drm_gpusvm.c b/drivers/gpu/drm/drm_gpusvm.c
> index de2fa2684e84..fd071eb85e24 100644
> --- a/drivers/gpu/drm/drm_gpusvm.c
> +++ b/drivers/gpu/drm/drm_gpusvm.c
> @@ -1888,6 +1888,17 @@ int drm_gpusvm_get_pages(struct drm_gpusvm *gpusvm,
>  			if (drm_gpusvm_pages_valid(gpusvm, &svm_pages[p]))
>  				continue;
>  
> +			/*
> +			 * HMM may refresh notifier_seq after invalidation, leaving stale
> +			 * inline storage. Clear it and retry to allocate a DMA array.
> +			 */
> +			if (svm_pages[p].flags.inline_dma_mapping) {
> +				__drm_gpusvm_free_pages(gpusvm, &svm_pages[p]);
> +				drm_gpusvm_notifier_unlock(gpusvm);
> +				kvfree(pfns);
> +				goto retry;
> +			}
> +

I don't particular like the retry here - we have a valid set of pages
from HMM but are in a bad page state. Can't we just clear the inline
mapping upon unmap - that actually seems like right fix...

e.g.,

diff --git a/drivers/gpu/drm/drm_gpusvm.c b/drivers/gpu/drm/drm_gpusvm.c
index 92f46aad71f3..2ca936930fc1 100644
--- a/drivers/gpu/drm/drm_gpusvm.c
+++ b/drivers/gpu/drm/drm_gpusvm.c
@@ -1305,6 +1305,11 @@ static void __drm_gpusvm_unmap_pages(struct drm_gpusvm *gpusvm,
                        i += 1 << addr->order;
                }

+               if (flags.inline_dma_mapping) {
+                       svm_pages->inline_addr = (struct drm_pagemap_addr){};
+                       flags.inline_dma_mapping = false;
+               }
+
                /* WRITE_ONCE pairs with READ_ONCE for opportunistic checks */
                flags.has_devmem_pages = false;
                flags.has_dma_mapping = false;

Matt

>  			err = drm_gpusvm_dma_map_pages(gpusvm, &svm_pages[p], pfns,
>  						       npages, ctx, dma_dir);
>  			if (err) {
> -- 
> 2.43.0
> 
