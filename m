Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8F8606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 22:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UDZljRNu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDD8610E7CB;
	Fri, 18 Dec 2026 22:17:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16DEE10E1CE;
 Fri, 18 Dec 2026 22:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797632266; x=1829168266;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=kZ/YOqCUORmXwuM3zaqV91XRJNVfBAbpA0NTAIRpqaI=;
 b=UDZljRNu7jOi/PMxNP53iPcv36/QC9MAPKr9YZx2zcis+w7QGcrSPWSa
 Xte8Ffr5KW7aCLfnfT5tkrZheNdaRxuSwFtmFvDHU3YzhYK+z9EYVtR6o
 U1vlr1EUGxTjRMsaPEj01cddonfc3lE1kDGmz+Em+vaBfZPbcte1l4HVN
 JiQhBqE6av0Wb1WkzeMBcai3LdXobYtkZj0SDWlESqXURS9UBFR5tbztz
 y0On+oAXDvAd2UqlitKpvFyi/FTPEoX99p0t4rgF+yPCWbATcsjX77atx
 n4NwgJuVaxnQTbj39No/3VOqKHdj/tBSZZ/s4Baktr9Sbl/aQpTKib9Ra g==;
X-CSE-ConnectionGUID: 5hC9T0hESRmQ/VHnYJ1ing==
X-CSE-MsgGUID: j1tWRVVjT/Kk/j3C0dQaSw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6743887"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6743887"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 14:17:45 -0800
X-CSE-ConnectionGUID: wMNa8afgRsqreXlPCP9qLQ==
X-CSE-MsgGUID: 4Pf7eMlkQrSEFN4QbmGQJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18863047"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 14:17:46 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 14:17:45 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 14:17:44 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.46) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 14:17:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DaLoZ9CiRkq3dOQq8tjI9TUnI8DrP2WI5v3HsHdug+gykIv4NBKX3izpVvjNo5yWFMvg4D/hGURFOu9EOfULYj5jxYCr/Cgjvn/XjsMn+XeHNIh3AoZGsfRETN9KFKfUHJ3EAIw+8zcemsQxVBRXopaouljaZdhWdbfNpswafln2/b+1jKnqNnrtZ3F3QotlpvwQz/97ITv1EoEMUqAu+6SnZVpLm8XLEBYw/Qledq8iKZA0xDeEV8NOnTwOye+TiubfpUr3t6bIj6KTwKJUP8UFfb/t62AEKTDd9CCZ54ZSRjQGLHi/TupdufpJa/ug7aUhqhqfbqLj+XB86gT2RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kZ/YOqCUORmXwuM3zaqV91XRJNVfBAbpA0NTAIRpqaI=;
 b=mGt3+4u8bLEgXyu1CxtEkNrFGJwKx+6ffY15lsw9dmAf0sS2I5OyFRMYo5YiAUh5dUfMnv89xP4n4QlGGmQZf/9c9ForI08xaZUZ9kSFSJ0fbksLsjpJ/cwUtcw8knMHenGK2U/PrjvD4iBkA7fcwd7TdldzvUWRPLy7EtLgBBcDwk97I2nrpyk7YV/1K5M2JuLI9ta1XoI5NY2sufqVU6XQ5S79lqInu832RGSsmA8YZmHjq5ZVmEBSrYrTZWfD0W5OAqQPaQD0lQJztLhcCPPlkrOIzJkL2a1l8+v8MWkeyaffiGS/QWLhKnnu/YX0ZZv44SUYakAi02zRCL57hA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by MW4PR11MB7101.namprd11.prod.outlook.com (2603:10b6:303:219::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 22:17:40 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 22:17:40 +0000
Date: Fri, 18 Dec 2026 14:17:38 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Baoli Zhang <baoli.zhang@linux.intel.com>
CC: <intel-xe@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <thomas.hellstrom@linux.intel.com>, <matthew.auld@intel.com>,
 <rodrigo.vivi@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <honghuan@amd.com>, <maarten.lankhorst@linux.intel.com>,
 <mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <stable@vger.kernel.org>
Subject: Re: [PATCH v2 5/5] drm/xe: Don't add fences to the BO of a never
 bound VMA on unbind
Message-ID: <ayWxAoOICZr8LbVJ@gsse-cloud1.jf.intel.com>
References: <20261218062243.106482-1-baoli.zhang@linux.intel.com>
 <20261218062243.106482-6-baoli.zhang@linux.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218062243.106482-6-baoli.zhang@linux.intel.com>
X-ClientProxiedBy: MW4PR04CA0195.namprd04.prod.outlook.com
 (2603:10b6:303:86::20) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|MW4PR11MB7101:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d30a6c1-38bf-4dc4-4647-08df5d54baa5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|11063799006|5023799004|4143699003|6133799003|18002099003|22082099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003|261022105027099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: cdib5YSlHdroHW8HcGYST2VQYL13DpChTisfOK+FNBQBff+Q2fQbeRCCpYiZFO2YgMrzdE06fLI83sPJ3Iih7+jg+IcxYu/G57r5uOV/PBtaTHXrRSRygmPkImKMtU5ggCkDZ6aHzO3h0Q5fx+X7S4lk2N61/SIO4Hgyz+eRqzxxDM23hvXkMgb40USjd1PbRyJfg0R+a38x45iR5Cwrb+GCLmYL+ySqEZXz3xWTMgAt7wAbL9Pkf2sShg1OXwEodcO5faDOwKCrMwFFG4a7NYZJo7aTNWqvTZq+SEQ5HAQya6J3gOMd6y/4MJkiKvP4t50ZIuk4bKEL77OWCqUmOH2HTWxqlpbEN+Od6EoJjWwMP3guGBDUIawOGxvk3cCDZ1S4nIPbRGTms6TLJp4n15hiVnf304e9k0m/veOjXDUeB1/V9+s0RCJKGP0BisU+blIti82CfVkAb3lIaaSynHBbtU2JCBhZ/mlvOLBDc4BlX2aoeO3Jymanlmdx+uP7AQPZlH6vHZwsjKpAM3Q0VJQgiDjrBJERWX0iqrQ4JhY+xcogq5lcMpo3cO7L3nOcbkGNIuT6Td8w08EFBVcGKbQ8G0DajJHb/I9YGmu3YUIG0RjWSf/l6o9dtE9jyi29jd+lRtla42NB9X+2avXQ32PtXoQ0vxvkeyuLskRZsks=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(11063799006)(5023799004)(4143699003)(6133799003)(18002099003)(22082099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003)(261022105027099003)(261026121527099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?pXcARRmWquEcL1oZ3EjjrPWCdJfsq5EUVt8vP/iUtnPnieXuImooK10TNII3?=
 =?us-ascii?Q?3xUcWwa/q23tovbGo2eKL58ET4o4IV+2hlFL/bsEwLVbhTJ1AF+MtDP33YEE?=
 =?us-ascii?Q?Cxwguzgxc/G/RrWLOzfZxxDCghozv3xWLgUUkuYeychuBZ4vddPV9O9RLgs5?=
 =?us-ascii?Q?N1tYM+7/BGqYU5I0+1O7Ob+wk0pOZeISUjD4RwY9RQlBKisID7sa4wK9hMLj?=
 =?us-ascii?Q?PT9X6ErOScKqaKyrfczGQe7hlSZ3GuzSzYyxlFBNg2uSF6KNBuA7ZE/wlWgy?=
 =?us-ascii?Q?7gZt/wphoXwCU5tdwHBsrgETaWiElEPvmtov5BB4vcA7A7e8s15G1rh13Qjc?=
 =?us-ascii?Q?aUqXgCibmYl12yKiqjpOrE0XXjsrVN1x37WW/nCxF5czki1JrsmclsgyUGT3?=
 =?us-ascii?Q?ZUoP0PaIKfVsVqzzFDFy7g/1JYmONSOIWyaTYZ+Mes4z3sD/nwEFnupQLRhq?=
 =?us-ascii?Q?IuFCY8VO+0RMUZ8eWLP+bFowS9cKbeotWnfEWZHbSEHBnpi/iIxLmxpGPZ2Q?=
 =?us-ascii?Q?tEzzQvFg+8r+Ga23KnZJqsrYAtv7FJUOcPVGtIOEoHgbeR5/rqATHN10fxJ2?=
 =?us-ascii?Q?9sdtfP2nb/EbFDSvbO5rmgbeLL560mDIFjg3NAEuke4sMpJ3h1sZeiqA7Yel?=
 =?us-ascii?Q?uSQ/lIpCbFVeuUQlVrNuK036RrLJWzSnuz0HvLxUOSGTZ35QKzYbWyUvlKHj?=
 =?us-ascii?Q?HNUqn68pgLpHdobOiiVE0/h+eakXolUNJ2h5WNOCgpFm8m5c79EhoFlR38fT?=
 =?us-ascii?Q?inyakqrHIOEpHdTYX4nQxBGYJkVGRVS4MbXFe1QWquG8QnfdTt88OG26Rb6t?=
 =?us-ascii?Q?yWtR8PetOqdDWSN9oHkynIqGK9nu7XkfhK62qFl41paOzrIgDiM2u+MU3x+A?=
 =?us-ascii?Q?qgGRaHr/xe6q801aMVsPM3Gn83SGkGjaZ+xd/UaJHLvb3FM5ftybo7pRZe3n?=
 =?us-ascii?Q?2gDWRE2lxWXX9/kL8JyNHgtMB3b8WVYQqJ1dMwIl0IUAAEyngdD1wXhsN51r?=
 =?us-ascii?Q?g9/kika063qGFUSauonSUUtRcl+CDXupJ8gPJ7e0bxoSxu32nRUezmuiS2N7?=
 =?us-ascii?Q?PIxZei7vDglrCEecg892+TL09g3nETcOA2TYetMcUQt0bMlTm9X0hCP8vo0R?=
 =?us-ascii?Q?9opyEpcnRpgaTlZWgaNCCR5OqEqWcNNQdyzwg5qnUwREqLB//HN6ER5RfRUX?=
 =?us-ascii?Q?4h3ZuxRGJGn88XK87nZ442x3xzzXftrxNKjmny8PzRIkAUi3baOvtZy+WH/Y?=
 =?us-ascii?Q?YIRXs4ACIKtvizn8nJhweh8cCHMPvJuweeClEPdY1Oqx/nDtV2yiBwgGt/uH?=
 =?us-ascii?Q?OkO2Vy82xzn3Dez4z71fztsK6UO4OcYPq0StVKhtE+VEe/AaUO6GykNQKICq?=
 =?us-ascii?Q?fUZWJqXft//kKghvH5AfnHoCgQ1CtfN5nxt09XQMivR6V6bh4onq65R9bIFK?=
 =?us-ascii?Q?Uof+wPUV55Er8XmIyU+ehW1lryC1n2SdmIYB54uP+D+VIsKZUSoOVr6Y3RzQ?=
 =?us-ascii?Q?IsJdsTmri9qoI79zg3cZL6Xywjbx4KCRlpKy20/LUYHaWCs0TfOylH/hMiM9?=
 =?us-ascii?Q?JhPzP2N4CBlbU4JzD8e8Mog+8YZ/G2HCy2P6ABjQY8+emn/H+mTJjjYKsC5W?=
 =?us-ascii?Q?LXWIDPUmMESKcouMZjcE+5XWNqkz7I1MLkeE3XpApWbNIb0JxqlaPFx7q++m?=
 =?us-ascii?Q?qC7+VHJpOotOSu150bQX7H54+5veWLU5OGddgyDhrFT5D8mtP1/ia5o81LDw?=
 =?us-ascii?Q?oDsMHnP/ww=3D=3D?=
X-Exchange-RoutingPolicyChecked: gs/gc8UXwd1ZNnd8I0IIz6j3NlmVimwjEHO5UZ7YG8JY1UA1RuhfWfQ03GVQiCCzv0VzfpsB50h62cOZNUzi5JmnokZbyaaedicRHjQgv2p6vX6bTJwuT6+915ru+hEpShxbqaZRBn5HZ0eoxaHrBsmgyEgejwSIMMC/HqIXRS0xznmNbffqt7j+TUfkKnaEZtGqGoe1DejXBm9XddBtjp2qgYnkMEeWvFvC+qtfNsx1AKLR8W0xgZYYmaWnH1OVPO7hrhGzZPCk8ZTGA+lsGK4XdSFM4wzTgdxoTLpkIXllkXRwAzMDp5v+aZXvuDCbjRmDynv+Dto79/w4X+aQGQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d30a6c1-38bf-4dc4-4647-08df5d54baa5
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 22:17:40.1792 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sUz/tYcU/6iR4Tegy1IlhTnHnM5vg+qU+tC3yXpUrvHipD9lSpCIce9VHRPJ+5xUmGI3yB52PcztmrEgSNlF1Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB7101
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 02:22:43PM +0800, Baoli Zhang wrote:
> Syzkaller hit the BUG_ON() in dma_resv_add_fence() that catches a fence
> added without a reserved slot:
> 
>   kernel BUG at drivers/dma-buf/dma-resv.c:319!
>   RIP: 0010:dma_resv_add_fence+0x783/0x840 drivers/dma-buf/dma-resv.c:319
>   Call Trace:
>    unbind_op_commit+0x34a/0x7f0 drivers/gpu/drm/xe/xe_pt.c:2576 [xe]
>    op_commit+0x796/0xa30 drivers/gpu/drm/xe/xe_pt.c:2650 [xe]
>    xe_pt_update_ops_run+0xfcf/0x1de0 drivers/gpu/drm/xe/xe_pt.c:2861 [xe]
>    ops_execute+0x2f0/0x470 drivers/gpu/drm/xe/xe_vm.c:3446 [xe]
>    vm_bind_ioctl_ops_execute+0x39a/0x770 drivers/gpu/drm/xe/xe_vm.c:3615 [xe]
>    xe_vm_bind_ioctl+0x1ebc/0x2460 drivers/gpu/drm/xe/xe_vm.c:4118 [xe]
> 
> unbind_op_prepare() skips a VMA that isn't bound on the tile, so it
> doesn't reserve fence slots on the VMA's BO. But once any operation in
> the bind updates the page tables, op_commit() runs for all of them, and
> unbind_op_commit() adds the bind fences to the BO of an external BO VMA
> anyway. If the BO's resv has no free slot left, this hits the BUG_ON().
> 
> This happens, for example, when a BO is bound to a fault mode VM without
> DRM_XE_VM_BIND_FLAG_IMMEDIATE and then unbound, before the GPU faults it
> in, in the same bind ioctl as an unbind of a bound VMA.
> 
> Add the fences only if the VMA was bound on one of the tiles, the same
> condition the userptr handling below already uses. Nothing was unbound
> from the BO otherwise, so there is nothing for it to wait for.
> 
> Fixes: e8babb280b5e ("drm/xe: Convert multiple bind ops into single job")
> Cc: stable@vger.kernel.org # v6.12+
> Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_pt.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
> index b35c4901d77e0..76066cb22fc8b 100644
> --- a/drivers/gpu/drm/xe/xe_pt.c
> +++ b/drivers/gpu/drm/xe/xe_pt.c
> @@ -2629,7 +2629,12 @@ static void unbind_op_commit(struct xe_vm *vm, struct xe_vma *vma,
>  
>  	xe_assert(vm->xe, !xe_vma_is_cpu_addr_mirror(vma));
>  
> -	vma_add_fences(vma, fences, fence_count, usage);
> +	/*
> +	 * Nothing was unbound from the BO of a VMA that isn't bound on any of
> +	 * these tiles, and unbind_op_prepare() reserved no fence slots for it.
> +	 */
> +	if (was_present)
> +		vma_add_fences(vma, fences, fence_count, usage);
>  
>  	vma->tile_present &= ~tile_mask;
>  	if (!vma->tile_present) {
> -- 
> 2.43.0
> 
