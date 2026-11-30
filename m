Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB95606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dC1VbEoj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34EB110F309;
	Mon, 30 Nov 2026 17:53:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C1B310E934;
 Mon, 30 Nov 2026 17:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796061201; x=1827597201;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=T6r8DRGm6KbBoZ6Uae3QlGjaSbzBnYcrWhmZehpdeZw=;
 b=dC1VbEojWlzdV3szMJvcnRUY9QFgYRgAOz67C2LbHO7FTRrpiFvqLVLr
 ufTutF1DraQzie7z7VZLKM8WUUqdQ8JBRoPLLideL1D3XY+fCC3fimb/l
 laayTh9PLdjagpenzml+IuYSLz+pvCmi8baf0G3Q9rdANR8E5JlA6QTm0
 QUh97Y0hE7FlBB2BqmzCK7JfNZqcGlcoKGa/M7yaWJzITjKKYgNDG/lxx
 VuxmnVl7ge/zaSQvYU19INlwMVdFtgu2i0QlEaD5V7YTnIAJ4cjnGjUDT
 0PYHpPmoesxTybz3Yspny6NZMRZ2dwDGk6b3bFWKl1rGXbtUgKjC44qBR w==;
X-CSE-ConnectionGUID: XhkM7+LWS5uFdTSU/Xlutg==
X-CSE-MsgGUID: HaEtefT1SmmdY5TGv0rR0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4811682"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4811682"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:53:20 -0800
X-CSE-ConnectionGUID: Qc3HDScVT5O1yqySPllFrg==
X-CSE-MsgGUID: 1lI7xtPTRjq1nyS3+tu8cg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="15002426"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:53:19 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:53:18 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 09:53:18 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.51) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:53:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jbk/r6jXbn5+P86UTyZA9VFu/Fa/z4lkkrNgmBAxY52+0xoOMBD9y5hq0ZTWwN/uV+XMJ8+mOGphEFDjyFXxouQ+rBHQf1SDOOI3JcOuTVGhxlpRxO1Yo//9vR4CPyijRlH/1jnNbrq6ohwTsblcvAmH7RLv97r+oIp2UD7O/WVJKMC8peJBV+kjmTela6bywsDs7WXJ0mRZKOzg7988aDSdWHElAByR+ZfqWMScJthyejFmYiWGlOVhPpRdAGyycT4lMGBsPlube06iHMOW5kAug8k7kAwBZ5jyVkBJLQRxHQM1XAzlgILumXePhtwfWEsgvnI67BZjIntUOkSRgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T6r8DRGm6KbBoZ6Uae3QlGjaSbzBnYcrWhmZehpdeZw=;
 b=c3uWYqMNk0AgAfEIrR0ZOHOAeK2LbbvIfK2SuHqb2kBLIw4Un38rNxuypaMxY8WGFCyPIPmVubvlZeBZdD3Y5K4mKJshvfsCSHoZaf+w2aumjwFRiqcdLN07k3BxfvFe7uXeVRvy+McpPVp2hC2goru1R4vYwamqNNn+1JKtt95ahYkfSMP0zo1FGuMNCMt+nkqEw/Hd/ne32QLyY/pEMO+fWxeWGWWyas7VtOQd+gPGehglHs6RnvN3IdVtlNRbEuYm3NeIqf9A4EZEbOZqdYq2D+1k8Qvb0lJtymEkAHgYtnchr72VOBwMq+l9obph5R9cv9FA1RWwwrhjmXUtQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ1PR11MB6082.namprd11.prod.outlook.com (2603:10b6:a03:48b::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 17:53:16 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 17:53:15 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Aravind Iddamsetty
 <aravind.iddamsetty@linux.intel.com>, Tejas Upadhyay
 <tejas.upadhyay@intel.com>, Himal Prasad Ghimiray
 <himal.prasad.ghimiray@intel.com>, Riana Tauro <riana.tauro@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 3/3] drm/xe: Expose retired VRAM pages via drm-ras
Date: Mon, 30 Nov 2026 12:53:06 -0500
Message-ID: <21df333f4b1e83c0f5bad75c17dac68fee415155.1796060999.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796060999.git.rodrigo.vivi@intel.com>
References: <cover.1796060999.git.rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0034.namprd13.prod.outlook.com
 (2603:10b6:a03:2c2::9) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ1PR11MB6082:EE_
X-MS-Office365-Filtering-Correlation-Id: 77a9db24-8b5b-42eb-cd7d-08df4f0acf4c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261102123227099003|261021121427099003|261009223027099003|261009223327099003|261009220027099003|261009221727099003|261009221227099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: mHDdhxQex4cFVRdzOd8y/5zax5FxjI+MjfWJ2/lBoPIA+aL9xGwWKkCWoIJ+Lb61WctgLBsgpcREm2/Rlf3dtR6izC8RIvUfvQT0dcW/1OxjnKDd3LTHocyrYtYVePwCard4tAxfEKT+YASUDgxsnexYwbHYGpyYfYVy25/C4+NljeOJXBZYKUlIS+OlRk9jWVW8Zsn39gO4mpkvcy025SJ9RLyXPS/BLeN/vqm+C38iZxePxz9tkAlNR4+B+5JqcvhXlaAvaYPzDFuF7SzqRekpdrKKwMObJIj39aTC5bXWdQiDqfrV0xqvqIxSUd1H2hDd6wXHJ6OeBusDZcRDlP2bBwIEWacmaUT87+m5J/UISSbZS954To/+vC/ogzR8Hublg21wyazaw5BE82OdtclhtCjIRZ2MXLH+7jn+xNm2BrWSggjHLjrT3RJ3zB7OehxCbkKF74YacDqqfILh04uQqqXVK1CM8Z3UAASFD7Jkr6aQT+QRW8c4qzYKUYKeumoOQoUIXCJOApVxNsUWAeX0lCe0pzwF9ToBgezT2yvxF36e/dsbu9oFIU4bN+OImYL0tRQIsHfH5hx8YOD/unjy4RlZ2Mf4EAVFyAEpmpB0Gh4NTutzm9fldh7DxUC7IfowOL/j6ViW4Ix4BrcHlyso/Fe8IBJ18MR4CVrZq/4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261009223327099003)(261009220027099003)(261009221727099003)(261009221227099003)(18002099003)(22082099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bp/vMAJzh9x7uZVf+fycFJVc+ETEOUsiyWE4uODkj0h5m282VLK3EzQlqQwR?=
 =?us-ascii?Q?WZ5Ce7m3GDt7HEey8UDeUIQ7doq26O7lbhilA48+1kzYvLbWm++VgtjLbiWT?=
 =?us-ascii?Q?pSviWUsyIdLYnFhWFRHSXY2LKBD5dgJ6+oDaranLWDXB6sPDneh7GDfaBRKr?=
 =?us-ascii?Q?vbl5e1DcF1bTN/xOm/nXZamPIjcgDLG23CJmc4QX93L74fH2NxG3IOKTmLTL?=
 =?us-ascii?Q?UucDk8zqD0X3q3LEsVLXlSG2PuYMaerXIlmZFJ/6NHHGKJuNZYbN21JBe1Yb?=
 =?us-ascii?Q?RBcj73alzO+OMlmjPnimxoC2FeUzE3IueqYVT8nV1tGBH0ZNqel9iMZRRKrX?=
 =?us-ascii?Q?jLjh0XGuJXQl7n/UoQr/v2XOM3DoPBM6UeQ8CV6qR0tTRBz31VT7tNTKyBQV?=
 =?us-ascii?Q?fa3NbwW6mTsj805qdCdtXeGDt0acE3Cs8mqydnevj0KfFPo3C2tLf1ZFwC8N?=
 =?us-ascii?Q?vQd4sCCqk2XUK58UZnZeY+FBIRyjGZeciDdLK5VSxTE1sCoAmWZtwC+bBMA5?=
 =?us-ascii?Q?bCKhHU+UkoMTzDlCU9rbMHehk41atszIcmrvCvaifQ3Yj4Lc9IivXO/zeWuG?=
 =?us-ascii?Q?SStkkvvbY9e6zbQWTMc03TE504sp0zsLiwAZ6asUF2iw9GtmutZ1TwEPf5oR?=
 =?us-ascii?Q?VujhhFM5Qz/BO+P+yprKOBDtolCEnH520Qy9nGEJZCIgQyirmOqlDdfGh87x?=
 =?us-ascii?Q?ZO8HHAkAfSULIBUf5J+iJEYnZIbru8lpb3YV9Srfu4VldNl3Urs/hmiS1HwA?=
 =?us-ascii?Q?trJ13LSUA9/mlXfYthPN839mJeuzwuvzdOMus6NdyRvyjR5NmFJdjlcL+I1M?=
 =?us-ascii?Q?kvce6PGkRzKU237J5m4aZzg/rme+AYUNFeNN79yO8whrSJriieDWQO1YvM4m?=
 =?us-ascii?Q?ArOGZGvc44+EqWI0wZE7D4HbgZFe7fSRDzjb9sUzEQbaiki928Z8+WjuW9/M?=
 =?us-ascii?Q?eyECq2+XyCyiHF7gCCvt2X4kRQ1Ji7JfohHGxdI8ZBk65KpIZ9FW4mApAUwO?=
 =?us-ascii?Q?HCD2j1U76cBElF0UJpx6jgs5gUwFan4zuU5t547xHF3h1R+ROPPaWxSEdxAz?=
 =?us-ascii?Q?Xi7wt67FTDxMWrLWWAZEWb9QObfIWkM7pL4Ea1gspZM77Lo1O97Uo4sJ96cM?=
 =?us-ascii?Q?4VqVO3873HctoGYPVWWUfGfCOfqEEtrVvcnTzW1t5t3rmRnf2GIfZFmCB2mh?=
 =?us-ascii?Q?zKzXpOQ1r+RvkUYbhaPueqsoNTvC75EUGpP2XJQxnE572NYzEjMVeBKuY6i/?=
 =?us-ascii?Q?OBi3VCCGr9TQO7CsHH2r7YEFuNAFU803aKR9Z4y2f+sSXqJ9aM+FgPMCLek4?=
 =?us-ascii?Q?MIQ+5lVSApF82McbDrph3RN6ODUH7njtKlBUcE/0C/m2qVqph0ZsEOPIkAr9?=
 =?us-ascii?Q?zYTGR3jKpexC3KLb+D87fPsyIHIcsw2E295zAnfny+eOSU5Xmh33opC4o8ST?=
 =?us-ascii?Q?EwDTQtlK3Ez1nMMW4RKQqj0WHgwYtvLSbPnLidboLiR7Or+EWeCyyKpigSq8?=
 =?us-ascii?Q?Jy3/53Yi/1eUtE0t5nSWTo51pR/kMqTHIvTYMXWeeSkvlU7V2A8X1yvBChG3?=
 =?us-ascii?Q?cOL1aF1puuVoiiFFGpDpXS1ueJTb4GcG8Bb7qytcS9SjqWluI3EeVFzrSEd4?=
 =?us-ascii?Q?GMu7Kq63DOG2y6HNs7JdRbcOEjl2Rp8MsMld8OGAd0EThQ/alK0I32h314px?=
 =?us-ascii?Q?S3/erOLmAHucOn8rg1tzi6sGO7jfIrHE4pRNaZv1grXvI6MzZ+Pkn6W1AjpT?=
 =?us-ascii?Q?ENn8LR2J9A=3D=3D?=
X-Exchange-RoutingPolicyChecked: gtqEU3nEzJdlMVGdiPo6uRNcRF06diMIWE2c8z44amBJptTKSNFXps5nB0h/+/NbmRFlZ4Jw3R/1NDXgqoZ4LSsGECjwixfvhvWFugeL9wj6I2t24+j0HxhOu/XiorJrtbVlrhYtcmi90JBE/WzpanAPmZMRij1zrBTUakdACmaJ7T4U8g0j7ZZmMmytqYrI9hSmhrqAOwwrMKW02LpiIkVo/8ZM0KjmjRglvUM7CBd3x6nv6rLvKWjKucwv30B2Jwh9Kj6vBPieczk9Zyd1xx3U6LZGwlAM5abbluCqY3ZfAi4RC5S09Y72yhsKmuG5dSWrl6DQ18gxuPUuZbolBQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 77a9db24-8b5b-42eb-cd7d-08df4f0acf4c
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:53:15.8666 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A7RaAQLe2jMT6s61J2nLkrVij+LPUOEBf3knMCCFF1z7Nv1+qhuFIAOPlqo1DilF2BwryZV+3q7SAOkUom41ng==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR11MB6082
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>

Retired VRAM pages are only visible through the vram_bad_pages debugfs
file today. Register a drm-ras retired-pages node so userspace gets
them, and the maximum number of pages that can be retired, through a
stable interface.

The snapshot of the dump is taken in one pass over the page lists of
each VRAM manager, under its lock.

v3 (Rodrigo+LLM):
 - Use the drm-ras retired-pages node type, which replaces the nested
   retired-resources layout (Jakub).
 - Walk the lists under mgr->lock instead of RCU, which they are not
   protected by, and stop reading the buddy blocks (Sashiko).
 - Add a generation counter for interrupted dumps.
 - Keep the vram_bad_pages debugfs file for now.
 - Remove deprecated Assisted-by tag.

v4 (Rodrigo+LLM):
 - Register the node at the end of xe_ras_init(), once the retired page
   lists are fetched. That point is only reached with a system
   controller, which replaces the XE_CRESCENTISLAND check and keeps the
   node off VFs (local Sashiko).
 - Report the list generation also when no page is left (local Sashiko).

v6 (Rodrigo+LLM):
 - Add the pages to the drm-ras snapshot in one pass over the page
   lists, instead of a walk per page, and drop the generation counter
   (Riana).
 - Do not read the pages of an unplugged device (Riana).
 - Return -EINVAL when firmware reports no max pages (Riana).
 - Do not register the node when page offlining is disabled, and do not
   fail probe if the registration fails (Riana).

Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Signed-off-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
Reviewed-by: Riana Tauro <riana.tauro@intel.com> (#xe_drm_ras)
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_drm_ras.c      | 78 ++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_drm_ras.h      |  1 +
 drivers/gpu/drm/xe/xe_ras.c          |  2 +
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 58 +++++++++++++++++++++
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |  2 +
 5 files changed, 141 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_drm_ras.c b/drivers/gpu/drm/xe/xe_drm_ras.c
index 86c589437a9f..7490281095ae 100644
--- a/drivers/gpu/drm/xe/xe_drm_ras.c
+++ b/drivers/gpu/drm/xe/xe_drm_ras.c
@@ -13,6 +13,7 @@
 #include "xe_device_types.h"
 #include "xe_drm_ras.h"
 #include "xe_ras.h"
+#include "xe_ttm_vram_mgr.h"
 #include "xe_wedge.h"
 
 static const char * const error_components[] = DRM_XE_RAS_ERROR_COMPONENT_NAMES;
@@ -272,6 +273,83 @@ static int register_nodes(struct xe_device *xe)
 	return ret;
 }
 
+static int query_retired_pages(struct drm_ras_node *node, struct drm_ras_retired_pages *list)
+{
+	struct xe_device *xe = node->priv;
+	int idx, ret;
+
+	if (!drm_dev_enter(&xe->drm, &idx))
+		return -ENODEV;
+
+	ret = xe_ttm_vram_get_retired_pages(xe, list);
+
+	drm_dev_exit(idx);
+
+	return ret;
+}
+
+static int query_retired_pages_info(struct drm_ras_node *node,
+				    struct drm_ras_retired_pages_info *info)
+{
+	struct xe_device *xe = node->priv;
+	int idx, ret = 0;
+
+	if (!drm_dev_enter(&xe->drm, &idx))
+		return -ENODEV;
+
+	info->max_pages = xe_ras_get_max_pages(xe);
+	if (!info->max_pages)
+		ret = -EINVAL;
+
+	drm_dev_exit(idx);
+
+	return ret;
+}
+
+/**
+ * xe_drm_ras_register_retired_pages() - Register the retired VRAM pages node
+ * @xe: xe device instance
+ *
+ * Called once the retired page lists are populated.
+ *
+ * Return: 0 on success, negative error code otherwise.
+ */
+int xe_drm_ras_register_retired_pages(struct xe_device *xe)
+{
+	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
+	struct drm_ras_node *node;
+	int ret;
+
+	if (!xe->info.has_drm_ras || xe_ras_get_disable_vram_page_offline(xe))
+		return 0;
+
+	node = drmm_kzalloc(&xe->drm, sizeof(*node), GFP_KERNEL);
+	if (!node)
+		return -ENOMEM;
+
+	node->device_name = kasprintf(GFP_KERNEL, "%04x:%02x:%02x.%d",
+				      pci_domain_nr(pdev->bus), pdev->bus->number,
+				      PCI_SLOT(pdev->devfn), PCI_FUNC(pdev->devfn));
+	if (!node->device_name)
+		return -ENOMEM;
+
+	node->node_name = "vram-retired-pages";
+	node->type = DRM_RAS_NODE_TYPE_RETIRED_PAGES;
+	node->query_retired_pages = query_retired_pages;
+	node->query_retired_pages_info = query_retired_pages_info;
+	node->priv = xe;
+
+	ret = drm_ras_node_register(node);
+	if (ret) {
+		drm_err(&xe->drm, "Failed to register DRM RAS retired pages node (%pe)\n",
+			ERR_PTR(ret));
+		cleanup_node_param(node);
+		return ret;
+	}
+
+	return drmm_add_action_or_reset(&xe->drm, cleanup_node, node);
+}
+
 /**
  * xe_drm_ras_event() - Report drm-ras error event to userspace
  * @xe: xe device structure
diff --git a/drivers/gpu/drm/xe/xe_drm_ras.h b/drivers/gpu/drm/xe/xe_drm_ras.h
index 723229b2cffb..a6fc2255986d 100644
--- a/drivers/gpu/drm/xe/xe_drm_ras.h
+++ b/drivers/gpu/drm/xe/xe_drm_ras.h
@@ -13,6 +13,7 @@ struct xe_device;
 	for (i = 0; i < DRM_XE_RAS_ERR_SEV_MAX; i++)
 
 int xe_drm_ras_init(struct xe_device *xe);
+int xe_drm_ras_register_retired_pages(struct xe_device *xe);
 void xe_drm_ras_event(struct xe_device *xe, u32 component, u32 severity, u32 value);
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index f8113530068d..2dd1391724c9 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -1523,6 +1523,8 @@ int xe_ras_init(struct xe_device *xe)
 	get_offline_list(xe);
 	get_offline_queue(xe);
 
+	xe_drm_ras_register_retired_pages(xe);
+
 	/*
 	 * During probe, process and log any errors detected by firmware while the driver was not
 	 * loaded. Critical errors such as Punit and CSC are reported through Pcode init failure,
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index 36d47de8b11b..7658ce9f1bd9 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -10,6 +10,7 @@
 #include <drm/drm_managed.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_buddy.h>
+#include <drm/drm_ras.h>
 #include <uapi/drm/xe_drm.h>
 
 #include <drm/ttm/ttm_placement.h>
@@ -625,6 +626,63 @@ u64 xe_ttm_vram_get_avail(struct ttm_resource_manager *man)
 	return avail;
 }
 
+/**
+ * xe_ttm_vram_get_retired_pages - Get a snapshot of the retired VRAM pages
+ * @xe: xe device instance
+ * @list: drm-ras snapshot to add the retired pages to
+ *
+ * Return: 0 on success, negative error code otherwise.
+ */
+int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_pages *list)
+{
+	struct xe_ttm_vram_offline_resource *pos;
+	struct drm_ras_retired_page page;
+	struct xe_tile *tile;
+	u8 id;
+	int ret;
+
+	for_each_tile(tile, xe, id) {
+		struct xe_vram_region *vr = tile->mem.vram;
+		struct ttm_resource_manager *man;
+		struct xe_ttm_vram_mgr *mgr;
+
+		man = ttm_manager_type(&xe->ttm, XE_PL_VRAM0 + id);
+		if (!man || !vr)
+			continue;
+		mgr = to_xe_ttm_vram_mgr(man);
+
+		guard(mutex)(&mgr->lock);
+
+		list_for_each_entry(pos, &mgr->offlined_pages, offlined_link) {
+			page = (struct drm_ras_retired_page) {
+				.address = pos->addr + vr->dpa_base,
+				.size = PAGE_SIZE,
+				.status = DRM_RAS_RETIRED_PAGE_STATUS_RETIRED,
+			};
+
+			ret = drm_ras_retired_pages_add(list, &page);
+			if (ret)
+				return ret;
+		}
+
+		list_for_each_entry(pos, &mgr->queued_pages, queued_link) {
+			page = (struct drm_ras_retired_page) {
+				.address = pos->addr + vr->dpa_base,
+				.size = PAGE_SIZE,
+				.status = pos->status == XE_PAGE_RESERVE_FAIL ?
+					  DRM_RAS_RETIRED_PAGE_STATUS_FAILED :
+					  DRM_RAS_RETIRED_PAGE_STATUS_PENDING,
+			};
+
+			ret = drm_ras_retired_pages_add(list, &page);
+			if (ret)
+				return ret;
+		}
+	}
+
+	return 0;
+}
+
 static int xe_ttm_vram_purge_page(struct xe_device *xe, struct xe_bo *bo)
 {
 	u32 q_flag = DRM_XE_EXEC_QUEUE_BAN_REASON_PAGE_OFFLINE;
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
index d77f067d197b..7fdcd9836148 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
@@ -9,6 +9,7 @@
 #include "xe_ttm_vram_mgr_types.h"
 
 enum dma_data_direction;
+struct drm_ras_retired_pages;
 struct xe_device;
 struct xe_tile;
 struct xe_vram_region;
@@ -33,6 +34,7 @@ void xe_ttm_vram_get_used(struct ttm_resource_manager *man,
 			  u64 *used, u64 *used_visible);
 int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr);
 int xe_ttm_vram_inject_fault(struct xe_device *xe);
+int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_pages *list);
 
 static inline struct xe_ttm_vram_mgr_resource *
 to_xe_ttm_vram_mgr_resource(struct ttm_resource *res)
-- 
2.56.0

