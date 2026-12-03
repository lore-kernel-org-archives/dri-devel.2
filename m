Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F7C606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cOvX85Vd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 672311126E5;
	Thu,  3 Dec 2026 01:13:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4CDB810E415;
 Thu,  3 Dec 2026 01:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796260383; x=1827796383;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=daEL3/pq2RW5iNtUJjg5pQwr3cMI/WtWdGJcGN8MssY=;
 b=cOvX85VdJuG3KFy0McNCJwKThRhrgezZmXL8sGQsUPFkWXyZMQRXgi9M
 kyW1TVqq/1EuEesMbNuDO25HbYPNx4F/AT8iE9H8qVRWSh+WmgXSZdG01
 DKWtHfjCHT1KBFwEONsSAkCVnMCJl3GDeG8nqikwj3gPVTNjA/in3LzRd
 kyxdNHJpzf6r0Pps8maFebM4D4rAdHPkEyVR6gXhBlEcV1SXoJlZVmCI8
 D1Aw86Ax4uxtYHcUAQbndet2SgbLbJReQQSTWsDnr84CdvS38NLsGhr32
 WurftVQQbxjYIBOUAfGiMqh3yyUlE2MvnXvnzSci4Q7f8iZKKfmb+gNS3 A==;
X-CSE-ConnectionGUID: /2qBZeUESKWHDhzH+dueyA==
X-CSE-MsgGUID: /sPHsTC7R0qr8FPYYiap4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5213715"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5213715"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 17:13:03 -0800
X-CSE-ConnectionGUID: eBfuyKvzT52j574v4OcI1g==
X-CSE-MsgGUID: kNObYCK6RP+0yxUY22qf1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15413811"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 17:13:03 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 17:13:02 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 17:13:02 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.21) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 17:13:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CyriciqRHvsIf/97hmXOdU2tNyfXWUvGSxpBkNVTvUKM56BvRoqShvD2l2EliZ+c2q8gM0gykeuYhozDDGd3OsXnXKxb/5aCUf+BGaCDAkSyuE0fnPgK2GggpJ+usCINc9M/eII8l+TCiiDcmOUdjbRQd2hiWJpD7/FxBZJgRmojujTczoD7KWaThKvkpPyyTnM6sKRa6LsZVmrhFLw53Ewpr+byULV6bocbjLRUUZzFY4/OxGkWMMnIIGlh2h6OB02dk2Xu+aXKLWhoA9tY/k9vUwECwlWO70OehGURrcsF/wu5T4+tilWz5fnY+5xOf5OMBo572I2Gk9xEdDvkOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e4kJYS2xV/sIKTi3oPPugjLmZ/dWS6F/0NlwWUwWE44=;
 b=OcXmrKga/pvG0478mmL5V/Z/QWMcUSpC5l7Ie881Rf09kJ4gC0YFbkSwb/c2n4xP/lAq6xJFBLr/3hnZ3MytcRXtCEAevUikoZst6EwSEpF2C3N9MhWQIlZ46/gDxDGS/ymCbGpJb2jaGvOOxyd2poYXzszGZ0gFfQU0ls6tkBtwRVCmZhyQrIseQpfDrD3OohPo0Qa8RGeNeauN9KhjMbce+wkKKTQ91fF6ut32y2G2cBuetRjfJpuMw7F9ppdojI9KtbltEKM0LOpI4DkyjOw0q7okvpNWhAYW65d3hwX41oXmvIgrrhZNLSHCmG+eVDrSn9/6AIcWBh4TDR5jbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by AT6PR11MB072844.namprd11.prod.outlook.com (2603:10b6:170:10a::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 01:12:53 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 01:12:52 +0000
Date: Wed, 2 Dec 2026 17:12:50 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v5 26/36] drm/xe: Don't DMA map tt pages after device
 unplug
Message-ID: <axDCEieAy+31w+GT@gsse-cloud1.jf.intel.com>
References: <20261202233323.3743190-1-matthew.brost@intel.com>
 <20261202233323.3743190-27-matthew.brost@intel.com>
 <sashiko-outbox-246765@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-246765@kernel.org>
X-ClientProxiedBy: SJ0PR03CA0386.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1::31) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|AT6PR11MB072844:EE_
X-MS-Office365-Filtering-Correlation-Id: 68468f0a-fb38-4626-2b60-08df50da8dad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102130727099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: z/VQhJ0ue57pLKOTcnsVuZS9lpgtsTkD7Y/mFGqmX22DuODGFNEG5l8QNoXM97DMp8qtVFXLOjyf1Qi6Y6g/uE/cq/l539Iv1TBM5xHWiscQhPdIzcqf49XhBzy+cT+CygTD5TKJ8xzuTxTsqcttQQvYFu4K+rakWK/1IYIOtpzwry8cZUiJekZaMLkM9AO1l2pJqnaYuppz/lLZD+WRMqZ0HJn3bs++T/hJHWv6A0/5SjoqTc2w++5ulwHg5NqyqkBWL7d6Amwd7n7SLa/teyGguFoNoeJEzTf0cIZoeQjFqNu25cmLpcC0wd17bQ8JKNQQ/4Ctb9g0SqdF8Avcrje/HLoLWXhcp8EexCVuNAJTbJWCoSNFnds8VGBhAB5gGFqzt2l1ABB8/sB1Ftwk00389QbfV3wPWNbL9O6mY6m9UZMTNPLUY4WFDaC61vKJCbsFynJEkpJdpN9qdLtNZoAO/1ytXqtTf03JvcGi/boafNpE3onuQtIB8LEQyh7OtNSriVuJaK7nqbkLJ8BwuEQW5atmSiH1Xz3fnN/Q22w0S+Dwv5o8ol9+U/F4m4bsKXcrVnOFv/KbyK8RaZRAE+DtgoPRZ8jUeSqCJGV4/4A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102130727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?6AntEybH1xUn1/qL6hFDL032NqNIQ4FQ2YqUE5cXKtS2+1jHinE0QkW+nm?=
 =?iso-8859-1?Q?pnZ1iW5BlL4sjizzssUTDN5b2nKfrwUMnlF1ki8yoyBnE5UxDF4jS0YBah?=
 =?iso-8859-1?Q?Jn6VZDYuMVyfTCVHM05QA1h+sJZn7YYtkpYG78fBG7+z1m2xzm1/L9ZBak?=
 =?iso-8859-1?Q?FzahTH7xiklNG04NzFTe55YyS+oThse++SloHUc0lmOau4aBdbGdNbK5c/?=
 =?iso-8859-1?Q?Jiqdb67VWzCGjfqtx6HosuekgTTu6MxSDoZMhIo7wQMffZTDEvjIHP4pf9?=
 =?iso-8859-1?Q?GxXGM5QMhLsv3IEEcgRgRdHhGBYPONaQWpy1624VrHcjXyjsotRu2U7dP0?=
 =?iso-8859-1?Q?jzZeY15A4MEQEPlrZMdGLZs6UTr9pN3KFrV3REfj0i15sKAc/ycnLagxzB?=
 =?iso-8859-1?Q?rfKjB3kKaJzBp0NjvRamtdb6Ny3y+7YODrF/5EYQMe9PHU2F6cvn2gQE/S?=
 =?iso-8859-1?Q?nEebq9BzPC/e7J1Gc8wJjtPv4qFqjPpvtWqAYj/Tiwoqs4tuuRWHtwXRUi?=
 =?iso-8859-1?Q?wznxaMghEniI1Lq2cfFHmvs5ahG2QiWa7/lJgML9TiLVor05UHhyAQK/av?=
 =?iso-8859-1?Q?uvWMO1KfZnM6JMZNvM3KagBYYLXbxivopLtoHt17jZ3p7pf8w1W1PBUX1q?=
 =?iso-8859-1?Q?+CtB7svOX0g6fgcSKJjKx723eggYxTXgtPDvqQ0Fdaq5ICJ8P68CRpTy+D?=
 =?iso-8859-1?Q?opXD33IdWS/su4BMZVRM1exzTJjt/5joHOmJuZOVgDwzrxeqF/a+6qYpot?=
 =?iso-8859-1?Q?7nTEnliaYFZlbXNnC4lIoN6CcgaNs6mYKTzwqPS+XwxUeUDiwywTCD/42H?=
 =?iso-8859-1?Q?2tfuDO7DRIoJPuwPGGuBqfn2MdQ5ogK+LQzS7gBtF5nwFuJ8kK6q/cLfAF?=
 =?iso-8859-1?Q?Ea/rHx4ogPQs67YzR//pA35g17cwJU8oIeiX46WNOAT37/l3HTOEbD+OHH?=
 =?iso-8859-1?Q?C3IH/nIjvdXwZsZA3DoUv0WSHHEf7E5CibS8gYmyRyONNUBUng1PYQUY7b?=
 =?iso-8859-1?Q?7z0Ds0pLOunKwjrfa4ltJjq5T9gjgM+ZDNi2o8zfVzfGgbJtE/szEYT8X2?=
 =?iso-8859-1?Q?oM3niY8jUwfMaDRuGt/9rmz93mucXvKBm47KlYU9vDpQCwCCAGjxkx+x1y?=
 =?iso-8859-1?Q?YqHgYFOU7gTIJAA0EFREEcdu7HUvHKf0KvdVR/iVqAljtMa95KD5oT02UO?=
 =?iso-8859-1?Q?lKgo1jiqkA0QKn0JC+fbHBNRJf3hSxde2uq/cYNfCCHUPxeHToL4LGNtbZ?=
 =?iso-8859-1?Q?vHoaEaOFxrRP4cYDKHZzGIOqCAipgfzt14vx6WW5cPHWzBdif1LytkdJqo?=
 =?iso-8859-1?Q?W7j8yeLgTIRFf4AIHEMcVDR54FwdYCKvnXidW2nVd5TYUeeGqR9N+5aLAF?=
 =?iso-8859-1?Q?PAWcnfM1pRCLmLlYB5Zsdw3RnyyyeawImG/bAtvcpoO8b0RZzRzwFUZ+gS?=
 =?iso-8859-1?Q?dp6QqQt0ah1fD6/yZUatt5JHBLEyE6l+0fGhfvOy3QH+CmwwL/XyJZduJm?=
 =?iso-8859-1?Q?/WPKf3evUMBZISYYVVirp60mgIUdkG1a5JnslvD8lg4GCmT7QOVS1nhKWg?=
 =?iso-8859-1?Q?GciPahgGEKnd8Z9pE75wrCB6LCxxEdTpy5JKokfken4DF8xYFQH+A9Fi5V?=
 =?iso-8859-1?Q?+TaCtvnvvfx/mtEtNcAfOTFnTEaN+BHewz9Z+UEk+PF/GuWq4nNbkfPJeS?=
 =?iso-8859-1?Q?9cwwq5TVJv4q3WzN57xKJXRkcHL6LGdLQyn1p9YHfMZ3AnU1TOzos82oC4?=
 =?iso-8859-1?Q?Zt6qRW0ON/M33EK4zAyUlldTnmUiYaVmeWn45Oj6DXOR+t01F86kOXTHp/?=
 =?iso-8859-1?Q?DxKy5EaMU0a0mTLq4m3PEk374EY4D30=3D?=
X-Exchange-RoutingPolicyChecked: pSPiusoa97e3TSNyNVSHql7ufoA653WFZoDpUJPAjAoO0EXWKavFzhDOHgcdWbTa2oJV1QUHHVY6GaSnVqH6To2Y8o1UM6OswWtiT8pe+jFq52cbisK20LMu/x1IZ1ZnpW5D5wMu80/V5uiGGlJtSwo/q2bRiDU6NRRBoVCjWG98IMPyj5nbGvDymu60q5QEYU+1h1lqgDyhWcD2l0gp8oxKLta6GqrsVrQ2vMEpU1AO8tq2jHeH2wIo7j+SXk4RQRAupsGm64efd9gm3qpgJVUo2PxlcNXsxhMtjOx9VAuhiPYzLquy3YM5UuVkmO7k/kaqBH52NYjvWfoPBU/YGA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 68468f0a-fb38-4626-2b60-08df50da8dad
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 01:12:52.4456 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QoRrbivq7IDnKkM2yMEaFJtwzJWe8SjK2p84D5nI1dqL8he7pAGJyTWwV2PoAOjeySWDU9L7EUCHf4vLQEmdiQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR11MB072844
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 11:52:46PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/xe: broken VRAM dma-buf eviction on unplug in
>   xe_tt_map_sg()
> --
> 
> commit 6ee99dc07c1b583a7ad70334282ca88f6e39b4b1
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/xe: Don't DMA map tt pages after device unplug
> 
> This commit rejects DMA-mapping ttm_tt pages in xe_tt_map_sg() with
> -ENODEV once the DRM device has been marked unplugged.
> 
> > diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> > index 41092e2810b42..8ff92b2c91761 100644
> > --- a/drivers/gpu/drm/xe/xe_bo.c
> > +++ b/drivers/gpu/drm/xe/xe_bo.c
> > @@ -499,6 +499,16 @@ static int xe_tt_map_sg(struct xe_device *xe, struct ttm_tt *tt)
> >  	if (xe_tt->sg)
> >  		return 0;
> >  
> > +	/*
> > +	 * Once the device is unplugged, xe_bo_pci_dev_remove_all() has dropped
> > +	 * (or is about to drop, under each bo's lock) all DMA mappings. Don't
> > +	 * create new ones, e.g. when an exported dma-buf moved out to system
> > +	 * is migrated back to TT by begin_cpu_access(): such a mapping would
> > +	 * outlive the device's IOMMU group and crash on unmap.
> > +	 */
> > +	if (drm_dev_is_unplugged(&xe->drm))
> > +		return -ENODEV;
> 
> [Severity: High]
> Does this break evicting exported dma-buf BOs from VRAM during device
> removal?
> 
> In xe_device_remove(), drm_dev_unplug() runs before
> xe_bo_pci_dev_remove_all():
> 
> drivers/gpu/drm/xe/xe_device.c:xe_device_remove() {
>     ...
> 	drm_dev_unplug(&xe->drm);
> 
> 	xe_bo_pci_dev_remove_all(xe);
>     ...
> }
> 
> When xe_bo_pci_dev_remove_all() evicts an exported dma-buf BO from
> XE_PL_VRAM0 or XE_PL_VRAM1, xe_evict_flags() selects tt_placement so the
> BO moves to XE_PL_TT before XE_PL_SYSTEM.  That VRAM-to-TT move allocates
> a new ttm_tt and calls xe_bo_move() -> xe_tt_map_sg(), which now fails
> with -ENODEV because drm_dev_is_unplugged() is already true.  As a result,
> ttm_resource_manager_evict_all() aborts with a warning, the exported
> dma-buf BO is left in VRAM, and xe_ttm_vram_mgr_fini() returns early
> without running gpu_buddy_fini() or ttm_resource_manager_cleanup().

This looks right, I think we need make exception for exported dma-buf
BOs here.

Matt

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261202233323.3743190-1-matthew.brost@intel.com?part=26
