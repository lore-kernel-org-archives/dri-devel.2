Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7371B606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Avca+Xv2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6C5510EA7F;
	Fri, 11 Dec 2026 20:51:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FA4610EEF0;
 Fri, 11 Dec 2026 20:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797022287; x=1828558287;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=F6EbHLU0LLbi5Te71RixtHg74Kr3H2PeB/LREUL6ox0=;
 b=Avca+Xv2qzPsCMJTnNI9EGzO0Mb3vgFjYyBVFTkiED36pzGl+8z0Z1qU
 k+8Ny1sX2LP1u/25eEdszGc/BfLMx4AmQqdjr0E63GsawezskPFXv1HFu
 4xgq3eHQ/gi3ReYwtN13eWPurR7DB+9pGAz+grk4+7SotJ9JH4qtXVO4E
 +Bsic4ycIWDlmE/FbRMMVko0/JkC2oizar/mxM3lr356cXRvFbEIm95bZ
 1QbpToUquZ5klRcZ4dv58bnRF2+w9eMUA56osy7tsot3BA/ZipVvcVwDJ
 l6W4CMIj3Q6quTaUUKEw2dmEfR4TGUrJWbwvgwmnhA9Q+Fjgzmztm1UrM g==;
X-CSE-ConnectionGUID: HmYpD3jQQqOGdgrevkxcLg==
X-CSE-MsgGUID: DLpD72WNS5OGcmM7AKcgsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5979697"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5979697"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:51:26 -0800
X-CSE-ConnectionGUID: JPHOiy9qR92yyW9VvQVciQ==
X-CSE-MsgGUID: 5DX0IgVCSD6iRpl8wUGWSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15742062"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:51:26 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:51:25 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 12:51:25 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.14) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:51:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cTKxZSJ1hpSO6CaXwV+wtT0JUugeY5ICqxuhMg27Y/8b0vQj27RNVZqFtQrxIRosbw4eiXK7iGRARGMklLJ7nuWyl81l8UHFyIcw5cB1MrklvfSWZyZjpOk+xHY+p/w2MXVd/Q42Ke6J0Z8hj/ZPFbHreF+IrzRfyAhhMwW4p65/XLAs+wDDgY0Fue7rEqVjpWDsyBrwIXgpyg0oMj8UxQIP00L4XF61qStvAtj0gi57xomfaO0Hj76E3dx9bK6DxPO213YycY7HLN2eStYwAr/cSNLwen5zF7KR7fhvzK1tELbrRBlHu/7V+wp7WjNSR8g7wvNEKcmOEFCpg0vg9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F6EbHLU0LLbi5Te71RixtHg74Kr3H2PeB/LREUL6ox0=;
 b=W8ZnCPRmtJfESPyLeY0hoLGiZjsHi2qio5jGYMt/8XxpjoUWCBtgsFFtCii7nNHHDu7BR6edY5yy5GvXqr2KmlmJwYxYOYKmsEnj+4xuyk1j2Vi1raLvhePnOE46hZlqDUmhDXS1YlZCYIYCYLtqZiA+0oqQdLhjlVo7AOfiUaXmVj3dP+xSs/OJjMto2vIkyoQpOBHSz5gtzkE+JXdpYrwlU+WMiPIQ5oppbpnlMJ692F3GcO8S17/yfNneJkmgV84C8MqyGZA8EsKKs9I7yWRhDUb1n4a4nKjgOlbUeAsRjGfxSLzaWzaxQCwFHAlUqbTi6uPccXPOvrYYwIvVAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by CY8PR11MB6962.namprd11.prod.outlook.com (2603:10b6:930:59::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 20:51:21 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:51:21 +0000
Date: Fri, 11 Dec 2026 12:51:19 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Baoli Zhang <baoli.zhang@linux.intel.com>
CC: <intel-xe@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <thomas.hellstrom@linux.intel.com>, <matthew.auld@intel.com>,
 <rodrigo.vivi@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <honghuan@amd.com>, <maarten.lankhorst@linux.intel.com>,
 <mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
 <simona@ffwll.ch>
Subject: Re: [PATCH 2/4] drm/xe/sync: Do not WARN when a user fence address
 is not writable
Message-ID: <axxiR/18Ld6Wo01q@gsse-cloud1.jf.intel.com>
References: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
 <20261211032536.115470-3-baoli.zhang@linux.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211032536.115470-3-baoli.zhang@linux.intel.com>
X-ClientProxiedBy: MW4PR03CA0097.namprd03.prod.outlook.com
 (2603:10b6:303:b7::12) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|CY8PR11MB6962:EE_
X-MS-Office365-Filtering-Correlation-Id: e50f851e-bec0-4a0f-0f8c-08df57c882c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|7416014|376014|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|261021121427099003|56012099006|261022105027099003|261021123027099003|261026140227099003|261022075727099003|261028144727099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: QLAeLsBoTNHo72yrjkByk5Qpd60AZqyYUmCWULOzjqfz046cB/yCh/udYdjHEMypK1CeEZy1msNj196vNnju5YO8zK6k1UNoKKxHIDlmRqXlkfmgEXbkLeAfPp0vVdm/CaFfIedCDu0JgyN3y7hQRMhdZb1W4VwRuJd9drSDJTvyMc9k7cHSjcHJUmwUOM3jB6piy8VO6f0gbOepC3b6EvWec29vcHjTRm4c12V7fOcWVobBZ1M6yPn7G4KlS+dedKx4av8L42I2HR+hQ0xfX6rOd+nuTfIXyLRB+Feq7m9YA01NX7m4ibwDGB1muNAA/r8hVXhGAedkKTdCj/ER7n8lV2C8pqsKAwIqa+YIu4QQ2u8JH9lIZ9GvfP6YuhESr8EVgh48QWVOy5RgfYA6xFTHsqaAVy55kYinsixmyHoNXAIH1mKQ5Lbia8RTd1s+6uDLz6qf5l6bau8qZ3UVInFXrumB/CabgLpry6JIeJDX5wD3cQUfMkijscFgDPXkDK/epl+DHGpLAkcBtZelstCThFchjqKEHR1L7YUyBT2TJZMxXsGQAO6g3OtNFYk55S4lhjVONDtjeXVszwcwEQ3MZ+NOuPPoZz3TzCYQTM1he7KbmAX7Turo/6faCZ8P971SOOLv+1YHhwXw0BG0kMCziRiAjWb5ivOqSY6ioBk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(56012099006)(261022105027099003)(261021123027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?e0zuvHcNsF9L49mwO7wv4WJNuXw1vdCnAX9aRd6Tg3ZZWnyWaxqdY5ukTQV9?=
 =?us-ascii?Q?CiZnJz23AkISRkXFqmnOA4Byy0wi5y1dSL6QWfEn51bHHbQfyeG4w4o5Nme4?=
 =?us-ascii?Q?h/I6wwgiEhRYW1cqyViXaoK5OrLPNiv2EynXX5AT7NRTtrDWAwK4FDCPLd1U?=
 =?us-ascii?Q?vnHQMw2N2Bb2J6+SaXU+IybJbHfh7QXTS8/FOINbC7x9pMp7SDuQERodl4TQ?=
 =?us-ascii?Q?N2BpYUac3b0oNpf5Kdfz3VncgmClF1rkfOQ4XeVTaxCts8i6VjY4cUvskbOT?=
 =?us-ascii?Q?HlyeTLZH5yFIdzI/m6p9W/zXJFHF54PnkDNFRb6YdYRHIfNxurTjfeNd8an7?=
 =?us-ascii?Q?PaAzjKRE0EddxvvmGZ9WB1lAaJ4pl6vx4184q3RGOrq4PXsaVyaEQ9ue1oVE?=
 =?us-ascii?Q?0E1LhCAnLidaiKG72r9CISIUo5Pt+p5jtyL7yTVlzofyyygNuHpKfzHgsE5D?=
 =?us-ascii?Q?20IdKX/Jt3eQxZHmaRSjJdoYpUTVcjQX7/8+7dBUCHLhpw6mHRGXhY1LzZi+?=
 =?us-ascii?Q?4rCMKbUdOEnW3aY3EqjX9969aALSiS/XaukdSqH8u+c1qg4kgXVQw+uY4rqD?=
 =?us-ascii?Q?ZnMyZVzdutf8GIceviP7Vvf1LtWRSFUHUY2syV9CnATkngOCJXeUU/0im05D?=
 =?us-ascii?Q?f4SoY3qF5Gzal9ecCMewGp6eHxfsd6NmRKxnSQbBrRlSIiQ9qzyi49xsPO70?=
 =?us-ascii?Q?8Ly2Xft4VrHqf0xi2vXsfgRHqqF9bZMkRy/L1NirztH5C2aw8P61GVqpsp/s?=
 =?us-ascii?Q?eaLULBPFgL6fOilKaJclDTRrM1QYzhIgwbxQlVsbVdGwyHwT6yZFIDvmzaKt?=
 =?us-ascii?Q?NkakoK2DiG0ODnp8qR/Skz8X8C8SUfkFOybmMpi8O/6uTYQwjS+ljUWgb0sf?=
 =?us-ascii?Q?grNy8yQ2ljTO/yIxQAhLEJ+iF+LFsw3+JtJVJgg/fNZEk7t7vU5pqm/7UhN2?=
 =?us-ascii?Q?fSFJL9jbwGkurEgFWmaYO4nunqO/J5yoLjbWe9bhuHEsjyi185Ws2gcrb6Hv?=
 =?us-ascii?Q?otODB2xluhBVv2WdJcYroB+Mqo1PKlfBLX6WtQR1oLYYb0GOsUMmodgLBy/C?=
 =?us-ascii?Q?oGP7LpP8MWTwOwZK+0YmEY66zd9Zd1Ate7JREOb5GiN+FRobTH/aNWh179af?=
 =?us-ascii?Q?XwvKdAQ+2tx7M0mgoUjEexhow9GLZYPUHycIu6BwDVBuP95xYbeJ1ks7eAp3?=
 =?us-ascii?Q?tDySBFF+Ho+WWIYiRLIovriJBojUYsSxKD5vmvNWcq6Of0Jqw+Ontj9nvnwT?=
 =?us-ascii?Q?rvfkbRFMLuV8KVvk8uYEWBFmDbe/sS+iAG/G/5Wv6bhN32LgFs7bD5J8F/tW?=
 =?us-ascii?Q?k/cUL6rO1otqjkdXxlMdjRtlwxKNRCaNLo8H3I1a7bBj4HR70bKkAI6MXxXd?=
 =?us-ascii?Q?jQ3n+7H2aZqwumYmn6TCOAEWgswuJWxnz+bgR3eSYzM+qoTQTRLuXlRg6ID0?=
 =?us-ascii?Q?bLJ8BL6TQQAzklyP6ZizX3uzsyR7xIYwyg1LPISu3YRckzN6h1i3Twq7/mke?=
 =?us-ascii?Q?3rFMi/yVtLagg2nFCJeQjFjL73TBMpxM44m5v0H4Lt7lhgbbjSltXTY8TFe8?=
 =?us-ascii?Q?mfLADOOZDQqUV/pXJd1Ci14iJiyi922imeNpBc5+Bw7xRBuoxWONbIUMRIAq?=
 =?us-ascii?Q?ab+Cj1rpCwePzKtYE8qW71e6gzYEyPlZDKgLjlW0Ljk8RgCccdB1R5c7TsHX?=
 =?us-ascii?Q?dgXOefsBf15rUEA2wLmdZ09jDW3lsHJaGlQhfRjlmPJuPXlYks1DQ/fNkkAU?=
 =?us-ascii?Q?jEYFqawM00TQfIPn/5z5zG3lH40bwHk=3D?=
X-Exchange-RoutingPolicyChecked: OTrFqZAtyj8wf2HpPcs+MupMq17JP0YDgvlnc57sOfhn1FinKUgVivbiZpeoXNnurtf4SWhNZ8yBMJHALDsVUQlR/oQ68aUbDq9mQM0GI3dLDM78y46YieXXtV1j5WOXWzm8FaUvU5wKg/papHnCr6hBh6XgruZ9vNuOA0t2pN5qgfMiQ6OJI/Bq4wuvmDLGVBO+a0tR4lgUVkWYsFfC8Wyjc87SOo7ZyQl9wfab+ygxFutNBv+URrDFFfAQNIth35cwNvQaKeNAWI03F+sCG48n9wS5sSoX34hEtwfcFEPWWfVPWkQlSZVKiI/RjccV9wjIrPKGuloF+2zGXgTYGg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e50f851e-bec0-4a0f-0f8c-08df57c882c4
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:51:21.0180 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NJEOWaktri5g5Bzi4YRzTOQhwvrMM+BN6PTU+Ft1yOletTBQGRyt+PgQyAqjHCA8QX9iJpCfkZy4h8NN6hS+gg==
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

On Fri, Dec 11, 2026 at 11:25:34AM +0800, Baoli Zhang wrote:
> Syzkaller hit a warning in user_fence_worker():
> 
>   WARNING: drivers/gpu/drm/xe/xe_sync.c:84 at user_fence_worker+0x347/0x3f0 drivers/gpu/drm/xe/xe_sync.c:84 [xe], CPU#7: kworker/u56:1/14
>   Workqueue: xe-ordered-wq user_fence_worker [xe]
> 
> A user fence carries an address in the memory of the process that
> submitted it. When the fence signals, user_fence_worker() writes the
> fence value there with copy_to_user(), and warns if that fails. But the
> address is only checked with get_user() when the fence is created. It
> may not be writable at all, or the process may unmap or write-protect it
> before the fence signals. So any process that can open the render node
> can trigger the warning, but WARN*() must not be used for conditions
> that user space can trigger (see Documentation/process/coding-style.rst).
> 
> Fix this by printing a debug message instead, as is already done when
> mmget_not_zero() fails.
> 
> Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
> Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_sync.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_sync.c b/drivers/gpu/drm/xe/xe_sync.c
> index 48a38d64a42ac..211539e7cbbe0 100644
> --- a/drivers/gpu/drm/xe/xe_sync.c
> +++ b/drivers/gpu/drm/xe/xe_sync.c
> @@ -83,7 +83,7 @@ static void user_fence_worker(struct work_struct *w)
>  	if (mmget_not_zero(ufence->mm)) {
>  		kthread_use_mm(ufence->mm);
>  		if (copy_to_user(ufence->addr, &ufence->value, sizeof(ufence->value)))
> -			XE_WARN_ON("Copy to user failed");
> +			drm_dbg(&ufence->xe->drm, "copy_to_user() failed, ufence wasn't signaled\n");
>  		kthread_unuse_mm(ufence->mm);
>  		mmput(ufence->mm);
>  	} else {
> -- 
> 2.43.0
> 
