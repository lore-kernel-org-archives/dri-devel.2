Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE20606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VxAvznMU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 865EC10EB22;
	Fri, 11 Dec 2026 20:49:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A130B10EA77;
 Fri, 11 Dec 2026 20:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797022154; x=1828558154;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=NMAxdHGaB7ZbB549iAYw4jfDDK9XM/AwxF4f0pxakdM=;
 b=VxAvznMUUtJ9uOVo6gdK4CKYMehrcLB/EenKjpdZ+VAvl99tN/UjDhrH
 FxfxGLrhUJ7MSUHUJYBS3mrybOlPVTM8k5YPQ39Y1fsrI8lvmOq0qwlN3
 aLmNtevtxoHqd8x0MyyledVuO5qtIJbgMKDBy8QuvTOJsMfAK7hyS1TM7
 7OVkEti+nsXs44jiC48JF1PMXiwkbeGVtH6NNYNNhSCwDULemx5ZIhAQz
 mJwNntSUikUpl3V8QbN4JmWXgznqHDpGdJohw0lhPtuX0t/27+l9Jdppw
 wlNcSx2zDWDeEvIWetO39mGGGHiAhyXtkiVbjJsb/CO++YnccKDn974q3 w==;
X-CSE-ConnectionGUID: CyBlKG+dSaW/IMeaAle/cw==
X-CSE-MsgGUID: vJwWC2pjTEeO56bhBqBj7g==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5979516"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5979516"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:49:14 -0800
X-CSE-ConnectionGUID: CFVAgGlpTRmGZt7rC1rBMQ==
X-CSE-MsgGUID: wd4h0MskQ+GtAEE21zXhfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15741400"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:49:14 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:49:12 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 12:49:12 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.41) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:49:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A/+LqMDXYuM1KIZhOAecvLP74EMtV5ode/lZP4yocZsEbzLEOiP3oRW1B2482Csv81hbWJwgB6eg1q30XrGEnjXuQajoMcvFVmL0RBv0WlWDPDaAFEwiGqCAMHpnwobxz3TLVvQ9dYo0RaNHG8wnV3I8tsGgrdqRUdIs1+Z/cQyfYuHIPJl+xemeZ94UEos4Pk8sWXu8DJ7SPhQZ64vAM0fd8qqcHc1k9rRqzkbjXSazzDATMPCRzaI7g2UmzIst+yRSbbQJLRJyoQMQVmt781kMDQqFkqa/AxCxlKrkVzwFiNJ9dHUMg8upLGSuQ7CCIIkgp/4TzLTwuJhfwNMWMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NMAxdHGaB7ZbB549iAYw4jfDDK9XM/AwxF4f0pxakdM=;
 b=onBCHcxaWrt/Nll8AkZtwr0ndrB9S8t7VrANI0SdPjrLdS1oJ1j4aYEdd0uDZq1LdoMoPkO2of7psiX1C6O0Eco3MJyIwzOcSppKVErtQbq9s+CALwD3ZB7YQlF1r6+eO6HDnrJib40fw+7e0RqEW5a2DovhwgDyCxOLY/hHzm/fQ6HZJDeyR8fEk2SmVAEC7XNONfyWdGb6rBMJ4kwPtyIHYHQIVLpsDkN552Fr1uH+sx2i4BcJ8/WWYO7pNwvp6LtJW1CjV1PzxEippe+oPcS36YWEVcQfX+8oepXMv1SZITqmrF/2DVt2HQqkkJzoqW4rhzVopKb57FD0PO8KFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by PH8PR11MB6780.namprd11.prod.outlook.com (2603:10b6:510:1cb::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 20:49:09 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:49:07 +0000
Date: Fri, 11 Dec 2026 12:49:05 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Baoli Zhang <baoli.zhang@linux.intel.com>
CC: <intel-xe@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <thomas.hellstrom@linux.intel.com>, <matthew.auld@intel.com>,
 <rodrigo.vivi@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <honghuan@amd.com>, <maarten.lankhorst@linux.intel.com>,
 <mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <stable@vger.kernel.org>
Subject: Re: [PATCH 1/4] drm/xe: Reject binding a VM-private BO into another VM
Message-ID: <axxhwZyOxXZzdacR@gsse-cloud1.jf.intel.com>
References: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
 <20261211032536.115470-2-baoli.zhang@linux.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211032536.115470-2-baoli.zhang@linux.intel.com>
X-ClientProxiedBy: MW4PR04CA0090.namprd04.prod.outlook.com
 (2603:10b6:303:6b::35) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|PH8PR11MB6780:EE_
X-MS-Office365-Filtering-Correlation-Id: eb5374d3-6e26-4ff7-3481-08df57c8332b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|7416014|11063799006|4143699003|18002099003|56012099006|22082099003|261021121427099003|261022075727099003|10067099003|261028144727099003|261026121527099003|261009223027099003|261009221227099003|261026140227099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: QUApglVspEgK2KAJ67Qr/BCH77acxFOaj+9RD2xXFFKHC/PdNX9NuQFlMyCX71hWylgoz74ILcxfv2LnHZ4zP0gEoIIapCOuAJ6cv9SDyjin7pBm1OSp6GMFusr9YVf+VKrdozEbp7TvJsWiDc6Kr5rHD2pyG4GFRkfXk0xjcAep1inJng5lWBN4103xb4VlC0pQInx2UdZN/aFF7ac45ke4QkLYimuo2MsTkG5Yf3h9fivFL7erNAv9wiEL07kqG8w9lHb0shwDaM/pA2syOCX2RqXeXKpdfaftavzX4CJgT9W69xn9uJnjSGYc4qDjRCoPppfDpl52IchbWACebN88d1GXlsRjiOLY9XePn/S4W+s+YFjvgEUoAZOeSRvCQI2sceImQzcRf+rF7s/VqRMmfgyMbxN7Z7Prn267ZwhWSzY4S6DCsIIXx0l8zmdHRXSr553R2Gbw/aP8i3qeeBQQsBEMf/V3btpdw/LgdIfNCZtVYmfrJrQu+3k6P2dY9+kt7DePMhlHMjKsKAjrZ3hHjknibRZIiwlXOnuhCPKAcPxsOyj8ql3Knx4hAWvhyt9yXzFpAzXXFNMvc1+DYnWQ5xxVLzqXOTByNPoPhLzv3th817iCkh0ADVW3OOTG5bZc4S7iKXSo26PoH7oHEsMDbTBqVgACkihhF8dc/O4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(7416014)(11063799006)(4143699003)(18002099003)(56012099006)(22082099003)(261021121427099003)(261022075727099003)(10067099003)(261028144727099003)(261026121527099003)(261009223027099003)(261009221227099003)(261026140227099003)(261102123227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6MPRLyjMSLQghInnDj27YCJ4q2mcmnUYJRNSfW3As9pKPo/iZb2+dEtIli+r?=
 =?us-ascii?Q?D261+/4eE8MBv7nLz8ts1SidbTTjmotPaBbMrqwLpDnHiAV1XRQdAoYnp0Yq?=
 =?us-ascii?Q?edBkBCSTN1IdyjQkT2Rbzs237Nyfg4gsbxiNy/c9ZQdcZOvHr8+YZ5IcS0mp?=
 =?us-ascii?Q?EZ6zKU74btu8SqXP4e6qo87HnZ/eWQTx4YSMWnDaSslEHEw+unb7zNEdqo/C?=
 =?us-ascii?Q?FcphuXZ1V/WtOLxNqfrLl3rKgERd4F2VleyuYVbi2CfzXqvY7Px8x+lHMcvu?=
 =?us-ascii?Q?rwh/iHYT8IPiAplyv/icmwAXJxhPWx+2vonBtwqAxKuDwYi1SLqdiIjDS7Vf?=
 =?us-ascii?Q?MAj2yiiqxI9tqW0PsHszh4UupS/yF3k/DG2b/YzgPCdM4x+qlioJPS8lG7kM?=
 =?us-ascii?Q?ObBaAna85CFxKdCTAqyNL5GH4UmULa57eSgv/MvFvHklk/g+fgR5GTL9u53M?=
 =?us-ascii?Q?V5L/6fQNkwRoczZiZwWFWHtPc4petwHk0FE0Y9RMsDEKdM6G+vri9OhzJxyq?=
 =?us-ascii?Q?Y6+/DWx8wWpP4NDUACn6ahKq+VloBcTx3QNMYD5PZKEk5XhNzbhg2lT/3cdh?=
 =?us-ascii?Q?eL3fyidJiQ7KcsJ02d2fH6JLE0SFhChsDVq6UyGY9dOQLXBYNeQub8wg3UTa?=
 =?us-ascii?Q?i0hSs3gQ7rTGJdX0RiQwaxTxTbhJpJy5hwd+yspjyyDXmyrF+67a9OW88t9V?=
 =?us-ascii?Q?mOnKtrNhvwxgko0GsSbfOhqsGIlPXsJlA8/UT3E5Uru8xXs1yNk4LrIGCFJZ?=
 =?us-ascii?Q?MDqigjrwT6Ap4CWRm7jOcNv1q4vqdjQ5h6wHQFylgvijklXhMjWKB5XO79Vq?=
 =?us-ascii?Q?Tm2LG4N3NneRlN41+U3w4MDciMrdmQu8YgERITGG7C+uei3rbInzDyDsoDCg?=
 =?us-ascii?Q?2h+ExOGZN6HoZrt2Pf5Zj6XZGQC8sMYYo+27kRrTZnSXW9e6L336uuZ7Br9Z?=
 =?us-ascii?Q?vTOXVXDgmbfhdJuCU+lTdipO9g+PePk6pl63jQHlUl+eMVvH9bS3FmI0hEax?=
 =?us-ascii?Q?msb/lGap3G/oRV9gJYcuF7OHmC4sSoIXyqVjgAxQzL4vrkDWpEm3bRgksoSZ?=
 =?us-ascii?Q?V0iacuxkXBn1UyUW1hbxQVO/k3RbBTWIIhLispZndwcoOAZ9HyTrWu4UUo4r?=
 =?us-ascii?Q?YCBIhDMzjOd+jevlbvQZLmgfQGJaXg1yxPj8qB/qVjVYA50/vLnkk3wgYVcv?=
 =?us-ascii?Q?99zHoJ3tnntBIfdbwaX1AeBM3dsRc/4vdWeh/l4SmpzE5+1TF3CTJMKpeNFQ?=
 =?us-ascii?Q?i63gAsDamPTIaMHtIEwnLlAI34qt/Y8eHlNBFu7Sk9y91z4cjP+JxC18cNXZ?=
 =?us-ascii?Q?QUPGdJW1Xjab42INYZBnI3hIsEYsj8UEk9k30Se1QRsz4F2tRi6A6EwEjdzr?=
 =?us-ascii?Q?UWw1/OAnqP/JvOdqFrAytndh+AYfLEy/TAF2rRow2kDk6OlQxZvxADvdQyYh?=
 =?us-ascii?Q?xLhaXoAHykijbwfEcNJALcB3k7aikIoxueDFqaitLOZbmiAIJni6//P70qVn?=
 =?us-ascii?Q?BM4P5OTRUlQsO8LHZFdd02KnlLs+moNOyZQ9zlIIWok4C8UbmZBjVD/S+eXC?=
 =?us-ascii?Q?6oJWBuduoDErnRHMihCmcQPXNV1asglcje8Os3ZfzxH5GG7BtaFyclSg60n8?=
 =?us-ascii?Q?k1ZoPuj3Af1OQYXLNdPK2+DiV/u9IAHgZ8uHcQb4h+wzWB5lIT7z8vCVNyNR?=
 =?us-ascii?Q?WLMHKq8lsxXKsQvO17ZWOn0kJ4M70/5YKOkZgqAHEynNUyme1vU3FS5JYa4Z?=
 =?us-ascii?Q?XEc4LI3AFS/sgmg+rupJglH2ZE/ePAg=3D?=
X-Exchange-RoutingPolicyChecked: hyLe/x8UJhEClJy3fEOxWVHoJlGJ+5I53KzEZX2wfcH6Q8+6qRmBEPYDBMK6HvMy674fQXJpM+eWcHksruYi1cG906JXsEI8c8HbzPCbxOq7nYURsl9aSztMGTcfHNzac0mSs29peEWYFgIwaD8IpOMkSpOdVuKT6OLOVMxpzGhQM9us9XpS0L8WLCSe4MDcrISH/tgZro0acLOm0fKrcQOcJfOTx2xrm2yquK3Xg1z2SDq+9/TOgTh4OmmFa32UlDLXip3iEFjKwuL6yvKpaz4IsFTHuxrgxuYmLSeb46oOnhFdfi32i62SgP5SPjau2eDPO4jt+SuxatTbCXjlrg==
X-MS-Exchange-CrossTenant-Network-Message-Id: eb5374d3-6e26-4ff7-3481-08df57c8332b
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:49:07.4824 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ElEXGjgNb1cYE10mYH94jOCudU6M1HbPELfRpXj0SJ+uimLRAquf/M9KYWrXUE5D+KmOXPI1A3OjkbMvedQqkA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6780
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

On Fri, Dec 11, 2026 at 11:25:33AM +0800, Baoli Zhang wrote:
> Syzkaller hit a series of warnings when closing a DRM file:
> 
>   WARNING: drivers/gpu/drm/xe/xe_bo.h:210 at xe_vma_destroy+0x727/0xd10 drivers/gpu/drm/xe/xe_vm.c:1271 [xe], CPU#4: syz.0.9641/58278
>   ...
>    xe_vm_close_and_put+0x821/0x1640 drivers/gpu/drm/xe/xe_vm.c:1967 [xe]
>    xe_file_close+0x249/0x350 [xe]
>   ...
>   WARNING: drivers/gpu/drm/drm_gpuvm.c:2143 at drm_gpuva_unlink+0x29b/0x390 drivers/gpu/drm/drm_gpuvm.c:2143 [drm_gpuvm], CPU#4: syz.0.9641/58278
>   WARNING: drivers/gpu/drm/drm_gpuvm.c:1661 at drm_gpuvm_bo_destroy+0x241/0x4d0 drivers/gpu/drm/drm_gpuvm.c:1661 [drm_gpuvm], CPU#4: syz.0.9641/58278
> 
> A BO created with a vm_id shares the dma-resv of that VM, and the uAPI
> says such a BO must only ever be bound to that VM. But xe_vm_bind_ioctl()
> does not check this, so the BO can be bound into any other VM of the
> same file. The driver treats a BO with bo->vm set as private to the VM
> it is mapped in, and assumes the VM lock also covers the BO. For
> example, xe_vm_close_and_put() destroys such VMAs holding only the lock
> of the VM being closed. It then unlinks the VMA from the BO and updates
> the BO's VMA counts without holding the BO's dma-resv, which belongs to
> the other VM. Those updates can race with operations on the BO done
> under its own dma-resv, such as binds in the BO's VM or eviction.
> 
> Fix this by rejecting the bind with -EINVAL when the BO is private to
> another VM.
> 
> Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_vm.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index c774804ca5567..d23874a403e7c 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -4180,6 +4180,12 @@ int xe_vm_bind_ioctl(struct drm_device *dev, void *data, struct drm_file *file)
>  		}
>  		bos[i] = gem_to_xe_bo(gem_obj);
>  
> +		/* A BO created with a vm_id shares that VM's dma-resv */
> +		if (XE_IOCTL_DBG(xe, bos[i]->vm && bos[i]->vm != vm)) {
> +			err = -EINVAL;
> +			goto put_obj;
> +		}
> +
>  		err = xe_vm_bind_ioctl_validate_bo(xe, bos[i], addr, range,
>  						   obj_offset, pat_index, op,
>  						   bind_flags);
> -- 
> 2.43.0
> 
