Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37D8606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 00:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SIs1LXcg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD21F10E6AC;
	Tue,  8 Dec 2026 00:48:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 887F910E210;
 Tue,  8 Dec 2026 00:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796690914; x=1828226914;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=F8CT//UgizAc0dP+VThU2+fdifev9b2dCHZSWKtLQ04=;
 b=SIs1LXcgKVIgkhWMwzNFMzWvZQQRZ4w/h4TUrM4Ko2EOmcspoDskpPrU
 mGxFQm7Gxc+0ixXGogd80p6Yl2iUMwx7m9OzdyKBANjuQ51JOAl1QHHWc
 FVovN3WWsoBhJs0EGM8fXtHJMbwaVmTEA69zmkfO16w1N6+Gen2mRgPmM
 LS/pr/r2evOIMNyBgPCFihtSi9uoCkfBRzvNOzzPJDdGoBE8wao4WH2ja
 fKMMYAZ83HqIcNJP/LHxejPxkdWlJAn8HHB0NeToRlucQJrT+s7JZKCxB
 UOV2kNcAtIteygP6/272SaxnQaiYDOnoakHr5ikxLnIMRRBXKhf4fyfim g==;
X-CSE-ConnectionGUID: iPAI2xCGTnGLNvmMgaMrrw==
X-CSE-MsgGUID: pwtqBBiSRoytc27I41Pg+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5606451"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5606451"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 16:48:34 -0800
X-CSE-ConnectionGUID: noFDC2b9TlShj/HXVDU8Mw==
X-CSE-MsgGUID: /nw4U2oZRUGFdx0o/6M00Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15150217"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 16:48:33 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 16:48:32 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 16:48:32 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.59) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 16:48:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cUPejYjMsN5PsbZo4L3ZvYxskbpksKa0E/L8ZsDH0jWUVLqNoIdmL0bHTy6EKduZbzdUsczhhn09dyfokb5i8taklEwa9j+8Uj0iUCschdymkmmT5WhMvGBkLdXYOfuB93cxQMjA4t2fZ1b4vsuqn2Wo2Wy0yuxP3Qvpz989w/CvT49VKCJdVY/3XboyhcIf5M4sqwFik50rP5c8IwI3ysOuinRCDQ7xUmo1V5BKNdU1ci23wlU0EDP7DQ4qcQDehZr/ZsfvK4hRQn59QqdGK12oAtECm2pdL4i7qO/1tBQEJqE9KAC4UZYOc23i4/ACszZWR0T206urrgQuk4g38g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F8CT//UgizAc0dP+VThU2+fdifev9b2dCHZSWKtLQ04=;
 b=G5DvQHK0SNAdlz3G51Z5V4ay4Kddhczu6AIRPiLPsop2BPvPfCLXcJIkscS9IxOdmTF6H2js+AWQ+m0CshG/EhSVOhhHt1+gx4cdBewOzdNWh8yHs5DqKFr0klCNhF4O8BeQbV1n4+YFd1Eya2sqTFo93aN1oXMStRTicR/Kl28NcaEBuJlQ9NyD0WMs0ijW1h8vAzDf1fl+FZBWfd09c618ZuFW0v4tHQIxCYTAAO6tzVN9+EXlPONPu578r/ehNnuPNxH1EbOnkGBqjNYkN9gEHTl/KxjJxwSbKLTjpSOl4/D3xS2KjyvRknIkh4RzMYkWoT4c3zA6lzBfyEFDiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 LV0PR11MB135625.namprd11.prod.outlook.com (2603:10b6:408:3e0::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:48:24 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:48:24 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, <thomas.hellstrom@linux.intel.com>,
 <riana.tauro@intel.com>, <tejas.upadhyay@intel.com>,
 <aravind.iddamsetty@linux.intel.com>, <himal.prasad.ghimiray@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v9] drm/xe: Expose retired VRAM pages via drm-ras
Date: Mon,  7 Dec 2026 19:48:21 -0500
Message-ID: <20261208004820.1639609-2-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0085.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::30) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|LV0PR11MB135625:EE_
X-MS-Office365-Filtering-Correlation-Id: dfa3d810-19b0-4c3e-1bbf-08df54c4f6d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261009221227099003|261009221727099003|261009220027099003|261009223027099003|261021121427099003|261009223327099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: rV3qOKbE5LqEMaIRQjWEoIocU289eloc3+wgP2YxksTkk6FZNjem46hfu0qvxIxkNOkAFpHKD09kDQc8miLUM6c/wDYlsTrfaQimMMG4SQ3zpdxpWvIA1g55eXKS4WukjPKe2+YiEJXAgt/EGu1H4icbH21lSt0bJjcB3XE/5mtOCbadT2CwLXpTDixRaG/kBrM4LKm1dYAuBw+vxl/XgAw3YxW4f0H2HIbYKIsRwasimv7pjiWSFd99FDj+LPxaGAZgbeqJulX264eCPU9fzUDPjrbIipyiEazhdGP8cfdHWAkc2bE2k3Op2lTZ+1aZ9lLXT7TWNtUdBFr6FkccGzGD6ElzaslLZwXXgNIg9gvWF9shJN5LkeYyex5ZCridKEW+r2ErMcfKe5PpMrrbIc3Bc6h7H72PYe1qluhvBMLes7gO6d1oo7FO3c3TWp4MrplKC9yicK44MPpAV4zhWrlLdeThCzxVJedLdM4PDUdIjCgs6RTTSUopbUwRrAmG80Eqd1a9ehGt50mcaX6bAqBbmMycbkhtKZN1oYhCcJquJf3yYwiBHVcTy4AhLuk+B/amqdMK5sfD62JyWuZW9FfNzaS9a/nsRkJk+uaGwvdD3bAZAAc5gHv/gzBq7BR1
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261009221227099003)(261009221727099003)(261009220027099003)(261009223027099003)(261021121427099003)(261009223327099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TzjbYvwpZZKIEnwuVtwcWjg/xduXYwGA7GBJv7CxOqj123MgY6r8GZs+cKqo?=
 =?us-ascii?Q?N6yS/jJEv8N2DjET4g96SPddfj0/MOW+4L3Bl78BUOSS6zYycdBtCOcpcA6E?=
 =?us-ascii?Q?8c5GhnfdSA3lSi0w3/mprkECWGswPsOTPImH/6v69W0wIKXWVIXYg9mvRKA9?=
 =?us-ascii?Q?QbEgs8p7yzu950kyI3ThlVD9xmlJpzajTJ89p95uhi0nR/El4rBInrMtw9X5?=
 =?us-ascii?Q?GrzOYiReZW/Bx5VVMrlBqAzvKZ8EU4zBACfEM3A2uJZ3+ZWSBE/F2/xp9otV?=
 =?us-ascii?Q?sZrQFKVCZk/O8X/jaIzMB7RIEPCjglW2ZbHLpIqBUH3CC4q8HFxK6QACd0rJ?=
 =?us-ascii?Q?ZUUp41tXd7lwNt7jaqA4LIWf40MvdgK0pPuyX3EArEJu5Tu5++322F79/ksN?=
 =?us-ascii?Q?QqCAQDZ8SvlmBFMPwRrNvazc7D2LlRJxYRKR0GSoo0SI5FRnINlDEFzr1wlT?=
 =?us-ascii?Q?S1n2Ctyon3cTFEAyuh4ahajZLTLYtONNa/U3D2rUUiyBzVQHPKIb1nOTJeGp?=
 =?us-ascii?Q?2HVQgmgQV1pfZfasFy0ECDG9fXdn6n/GlhFivkkXcGwo0H73sgJMC1lv0JXX?=
 =?us-ascii?Q?EmxCgz7bV31CqZj58Dc5QTxkpAyb+ZXpjkkN9pZEwexBFQltOc7emKn7SIsB?=
 =?us-ascii?Q?MGJDMAVDOzJjkNs//fnSzAihIeBjHjErE3CSxUQGQCpvGIq/MnxO2yXAzazi?=
 =?us-ascii?Q?wpRjl4el3iiSUrERImCrjcV0urllcN1J9MUFdEDeZcRqDmAF+a8Gi/hAgKn0?=
 =?us-ascii?Q?jDx80CaaU8HYVM5d4lKMVgOIruf3XtH8MVvnxoofWETeYZ3a/I98YT3ZMDEQ?=
 =?us-ascii?Q?4jdyYLr5luy0HjSaP/9KGp/O1+5FMnbUVz0MPQumOFvwexea8HCBULsgzdj4?=
 =?us-ascii?Q?g7WviuUFdalmp7G03qQoifORXZknnv9mWhXn//rDobhWAg/ocYRUvM4x1/LM?=
 =?us-ascii?Q?d5XFQuH7jv2zS/sLSNFTQ3nnvSvF67g3c51WzD01USDY10PlrcwP5nZX3fnv?=
 =?us-ascii?Q?zjuIQqHYV8O2/KFs+RnYwi2HheAOGPjQFsz+ezSsd+i8I8HGgc0dsr/Fd2Qc?=
 =?us-ascii?Q?1SCCQqgaXwi3qcDcifbfrQ475blgINsfrlhr7SlrsVdO5EjiLZB29536eIQh?=
 =?us-ascii?Q?2R+qUEmPYhkyS4IUD37qpQKA6HkuK4bU/qcT9xKCVkbexXIsmR0FI1i9ocfN?=
 =?us-ascii?Q?p649gepnitqp2QpwZavFzaMqLnq0pT+uwGTXlusVUL3lV5nOL1+o8fF3qhzi?=
 =?us-ascii?Q?5iff9guSiTpfM+H6VKN0tPZQivwj2+xUXnKbzNpWlvy8avxvHC4BTbrx4eu5?=
 =?us-ascii?Q?wazhNIEiY1206eInkU2bt16swP/2SLP0gMifyMS7ee4LCQlShToqmE4z0y/q?=
 =?us-ascii?Q?IEwBjrjHGVhgvopIm/1rCn8QGkmEPpOpDwl24pYsAKjvtbktzrT5xpG5lrQW?=
 =?us-ascii?Q?bSJeVfkgGv44x+fGi6xwTEFEU6E8cJZ9dugFcT88gytxCv12Fk8k6Hji792u?=
 =?us-ascii?Q?/G3vVq9XVl5UvWa/9gdiBI9NomF24M53yWo9/PMJ3/9z/trLY5gkdDxpsEka?=
 =?us-ascii?Q?5sjt+oX1FHSImCDnnDmqbM/bUTrzs8d0nE3Uqt3OiKWnYJ6OrDQQVVYw3n6I?=
 =?us-ascii?Q?wdrhi/iAAvSH7l9206svEZiTEogSJskDHcWV8rji7JMrhAbuNBm4epjmM2Un?=
 =?us-ascii?Q?kDuMIEAmjZ3kUSayHXRavwSfVSqPHb34JU+NjygGvuaaasLBZPgfdw9Uu5jG?=
 =?us-ascii?Q?+yjED7cOsg=3D=3D?=
X-Exchange-RoutingPolicyChecked: lYutB3x6JFMObSiAytANP2cOuGP2AIBfLrnXXJNA/vynVKORiJyQb9BzTtri19DClmLRx6OzZomco5COnhg0L3feBQTICgGKIeRy/hFOiRY8unxdWDM4AvEXsopCHPSuZFXqhsyoTHv30TYB8spHdxAOAcKz/WvNco1YjRyKiuyUx6FF9GcW7teSkui7avJ/UE1e1XE/5yrQIkrN67t+m2MAUFTuUW00uW/QSy9WgonXrMZ7v4skz08LZAqfHkAhZOs0N9Kh7hjCRlREVHn5+bjgOVkLJI4kReuMB3vVH5wEmYNTegEDpLRJtZ58FHT05QW0mImg63NsFGZtyogcxQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: dfa3d810-19b0-4c3e-1bbf-08df54c4f6d2
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:48:24.4146 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V/m159UvejKdhHerykZVaYHe5udn6bXO4H2JBHF9X3iiDU6U2v2WupPHc4s/LX6nT0u945tBOMRES2LA8Theww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR11MB135625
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

v8 (Rodrigo+LLM):
 - Rebase on the enable_vram_page_offline configfs attribute (Riana).

v9 (Rodrigo+LLM):
 - Rebase.

Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Signed-off-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
Reviewed-by: Riana Tauro <riana.tauro@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
Patches 1 and 2 of v8 are merged, so this is the last one:
https://lore.kernel.org/dri-devel/20261202150056.337399-5-rodrigo.vivi@intel.com/

 drivers/gpu/drm/xe/xe_drm_ras.c      | 78 ++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_drm_ras.h      |  1 +
 drivers/gpu/drm/xe/xe_ras.c          |  2 +
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 58 +++++++++++++++++++++
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |  2 +
 5 files changed, 141 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_drm_ras.c b/drivers/gpu/drm/xe/xe_drm_ras.c
index 86c589437a9f..adc7793ffcd3 100644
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
+	if (!xe->info.has_drm_ras || !xe_ras_get_enable_vram_page_offline(xe))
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
index dfe6ff34126c..1f41481274f8 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -1560,6 +1560,8 @@ int xe_ras_init(struct xe_device *xe)
 	get_offline_list(xe);
 	get_offline_queue(xe);
 
+	xe_drm_ras_register_retired_pages(xe);
+
 	/*
 	 * During probe, process and log any errors detected by firmware while the driver was not
 	 * loaded. Critical errors such as Punit and CSC are reported through Pcode init failure,
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index c3d2bccaa695..fb552c60be9b 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -10,6 +10,7 @@
 #include <drm/drm_managed.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_buddy.h>
+#include <drm/drm_ras.h>
 #include <uapi/drm/xe_drm.h>
 
 #include <drm/ttm/ttm_placement.h>
@@ -693,6 +694,63 @@ u64 xe_ttm_vram_get_avail(struct ttm_resource_manager *man)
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
index 3c1f1f8b8061..0e3081df0e7e 100644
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
 int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent);
 int xe_ttm_vram_inject_fault(struct xe_device *xe);
+int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_pages *list);
 
 static inline struct xe_ttm_vram_mgr_resource *
 to_xe_ttm_vram_mgr_resource(struct ttm_resource *res)
-- 
2.56.0

