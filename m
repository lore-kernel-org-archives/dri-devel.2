Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14595606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PHNHZfuL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86CCD11272D;
	Wed,  9 Dec 2026 22:40:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D0D04112726;
 Wed,  9 Dec 2026 22:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856015; x=1828392015;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=ZjvT/mpFidBCtKwyGcO+PWdj4nFKxIWVLCKviF7bOe0=;
 b=PHNHZfuLBD142KqzzX4bM2VD6zMltLTeWIbESGqXUEdH7CTIuoS3N/Id
 hjhZBezuTyH3RK+e9/JaSz/u9/C/gDAABJoKDgvq7mYgzYgEqjWQFZSgi
 rwe0ITODscA2HY9Ih9TEIJljnRLVDW388inrWbFv8O6r9hxpHZGJa24Ff
 ztgLPRG9Ae5LRreKxAiBbHEwn1wYY3SoqGxpLF260UQf9AdRDRhOE2BF4
 3s9Q+UkaCm1KDxBykmEoD0g45QS9xc0FW7+4adOQcdm4PVFn4+oo2tFHG
 XXrSqNMJrDZl5MncxvwEPK+xFKoNWesUN/2SMjtlmtcdd/iGrXRBVrjNn g==;
X-CSE-ConnectionGUID: +txpwYfKTem+uKIpTrHTeQ==
X-CSE-MsgGUID: N9gKOjoSRJiThlJCNvdgAg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5752733"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5752733"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:40:14 -0800
X-CSE-ConnectionGUID: 7fvIaeDAQWunWs+GUFTITA==
X-CSE-MsgGUID: tSB7GUIZSDekszPM3PoiLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15285493"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:40:14 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:40:13 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:40:13 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.23) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:40:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ywjzRZD9L2ilkhI738WL7SCg7UcorOipo/toaFY2JWQQLIAi5RIIL55bWyhIiPX6q1uqQKL7pQU0N5ec9A52BTsUbi2kGCB6SPiGAyzm+eYVDeWTbfp+XvHQPthmeoYgjyew6oR1x3XTr5SHA+YoJeq8ur4MjISAJ3U8I2jV5GMUuL4jC0pE2/FqUHjhmKPsqrGZtavkJ1iW7D26YRFx7kuRPmhINLy1v96FpHvCRmk3qJN9zRO1k1aBRlxO3xQFXpS8XJUGwnEnJFGCwRDnt1Wa2RORghenuAdLSXl9Om0oKEy3wl3TEeKwXHl/HqLAS7CANvK5KPUxLjLRq0GB1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZjvT/mpFidBCtKwyGcO+PWdj4nFKxIWVLCKviF7bOe0=;
 b=cEriubDn6jZDctHjOJqFDBlsYHbzBpZYwRL7FUsRDpkmgPh8BRcSCNT1ie34sjmO5aNPVKpF2bEnTkzQ4g5xBDLyOALHtZ2IQTEwfGH6+5J0hj4zIDpom1eO0l3IUYwZ5TvmuDqBU3ndLvgE1n4ZFEHvvnPj9KAwNWXhR4ypQ0o21NelUXjyeIq7cPy9kPJRfNMg0n9JZ1X/px5275cP4lp79cfYgtox9bCWAR6q6mxuKuX56MLN+W2Y/jBvxCh/zSUfuviloVuhrEuwBN2eS7kWFRLYFzOxo7FHdBvJ8nbfAOiADDZjWgB1seZTyxUNtDIO+1xv8BfZAME2S3IfdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM6PR11MB4595.namprd11.prod.outlook.com (2603:10b6:5:2ac::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Wed, 9 Dec 2026 22:40:11 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:40:10 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, <tapani.palli@intel.com>,
 <lionel.g.landwerlin@intel.com>, <jose.souza@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>
Subject: [PATCH 0/3] drm/xe: Add query for the applied workarounds
Date: Wed,  9 Dec 2026 17:40:05 -0500
Message-ID: <cover.1796855765.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR07CA0012.namprd07.prod.outlook.com
 (2603:10b6:a03:414::36) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM6PR11MB4595:EE_
X-MS-Office365-Filtering-Correlation-Id: 03de87e7-559f-4fc9-b6d0-08df564560bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|5023799004|18002099003|261021123027099003|260925022911599003|10067099003|260925021911599003|260925021311599003|261028144727099003|261026140227099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: xjjL+4c68uDp67agOgoWpkgqKcN9K93QRZRWqqnDAdoPnEntn/7a/1oX2KiP2WfrHJBZSila+2F8Fv2FeFFZGf8sEjLLeQtvEDmray6GSEDo/P5s2wXMi2jtb4in2k/7IB+DJuuxZ91QkAS0irCjaoIePeHzkRjsGKL7e+aU/FrXQPbLVWIRYGYxkF7HtXhWEANUWm4vXD0CmcNipwv770A4m6OPIuowbzP1S5QmNyaTt0eOUL/VhdTnFuwG8nLZuPDBYlYdkjGG9tivdhAtM795zu+v8et3iVU5ha7UC1cSDD4SUtj0XCVCrzwkvtUXb+ltaLcl5lxkYmAXT+fXTo5SjtFUBsOGkG4UBDH9IC1JeX3EX1QrLP3B9hH3xu2jrUKu6YT0s/LgDh30ol5R7cd47DOPL6GXj3utzV2A+DHZqVE/0J3j02BknH7NOXz1V/32kx3nEVnxlkz/tFGSqc/h4ZmA1Ntpx3rT7IUd9Qk5QlFADe2PTU5mQjiI9VJWDLKB0Ka8CKdzQj3CYhCsTukW327wtc5a6Fb5WJpI/UBwgmShAEPlH2KMmBl5cQS9Z/HW+2z9h2rVtQ0uyrtm3M7/nYcj44irxj5sG5ejhlEvZW2a9rZH0rC3vTXdNgSI
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(5023799004)(18002099003)(261021123027099003)(260925022911599003)(10067099003)(260925021911599003)(260925021311599003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yTyZWtfdH5BAXQAeJ+jQrSgZDinkk1zogRIqXi608HpOq4VGWBA7+QBs5QWl?=
 =?us-ascii?Q?zUB0WOCVxZXS/m3LPn+D20dn4poXVvwyq/wVJ6f1wYuSLy9c8mftUKEaLEo0?=
 =?us-ascii?Q?MzTp1cKMdmIpQAuCZeUZFJAAPE1o2sLHXppPJ5hNaGCuvDBgbcJkvQLsbutc?=
 =?us-ascii?Q?VGO2TEPwSrqA1qfwiam1gSnfabP3fFfLMiEtrmrT16KRPikk2E5NFxd7qX6x?=
 =?us-ascii?Q?0ao8VX9FT8HYZwAx2MP8cS3t42aRbL0yebcCofx85cWKPrKJfGHO8fX/3THk?=
 =?us-ascii?Q?vBvJuljOOplylORpAHQT6bvN5TR+ZIyIzJq1px69fCtEGx+/VwfPaIG+ys0T?=
 =?us-ascii?Q?JWwkQMGfFt1+7X0+f5lkuoUj82mOYV8Ezjgm2BTPyEtPMhMNLmcPiJQZgO+J?=
 =?us-ascii?Q?5qWwIslIdqTjhK+J8Y4v02JYIKpGJjddNfTyt8rEodZxT3MCZxVZhVJJ/vxx?=
 =?us-ascii?Q?0kT0g1RILWnhnbmGWET/Y+nG+2y7FVfUs9KforuS4VCqy0xcSieM3V5hharJ?=
 =?us-ascii?Q?iIcNMDLE7T47BrNUQu3k2czt5+tvw3id3uXH7zFqfX+3dxneqQXXoruq3pEl?=
 =?us-ascii?Q?LcA20nxq2U3bjtu8V1hMzrc+3+irrD42cDHQjUxc/HiPKRVxcMB7q3eTksPb?=
 =?us-ascii?Q?Vlxn8NIrdm2B3g5C9VdJfyLZ82BKy8Y6InfNT//ciABMaPj/Xqt9crNC6FPV?=
 =?us-ascii?Q?v7e9R7vqVMrgNfpUB7HIJz1WcoBnY+gQGPmXDlk0S4jUxcehQSbvLYuaKu4R?=
 =?us-ascii?Q?hxv9gv3T+QbIyYxrYRQJSSTgwXFVauel6077NkBnrro4AJWTDDfV1S2RSt7/?=
 =?us-ascii?Q?ehl1NB1kOM2rElO3ZSO6auOGWp+XZ2cz8p0cGqEB/ISp6a8scuKkaE3tgYdL?=
 =?us-ascii?Q?NX8ECaxLG8mNNvgV1bw/OMsFFWqlSkGuuuEggwa91G3pKBTKFTYK54Aoiq7c?=
 =?us-ascii?Q?+W1z91F4v1WsgYVjka13OIBygBD12HhEr90Q/FSWmoDwZgnKY82do3dOPUPB?=
 =?us-ascii?Q?HexIl4sTX94J7IBBwGsXp20NEf97ChrVxUgk/Ht+I74Uw7GDb1arHiXVqsYJ?=
 =?us-ascii?Q?20CDkrw0XS6IsZJuRllRcWCGaY03PS1pOKAIHfiOJ+Izbyap2E5G7/Z23h3A?=
 =?us-ascii?Q?DSWq9mWqi86hBd/QLfVEcDfhW0x2pToX7vAFFiDcxJ1SshtCILlR5I3NhHcX?=
 =?us-ascii?Q?L0k8/CYdiBhf4ORpx6d4vIEVVJ+KYwF1dozg+2FVQCMUfS7Gpxv9wYWl30HA?=
 =?us-ascii?Q?iqloUUS+LhT0jkp26mZG7Q8WFKubO9Vk8CwMtJu7/xwMrKA+LjlE2yr9pgUu?=
 =?us-ascii?Q?U3Le2GivjewBc9DbNQsyu8IQfGXf9vUrzZ1d70aWb82k1cPZlhyTVZFHrsXy?=
 =?us-ascii?Q?xAJczY+qHuXNo1RuA92MLZ+N3pLUUD397Y/0eZP7AROhk537tNqk6y2nBDY2?=
 =?us-ascii?Q?/J4Z3tqkFFyM/26yqu499sAUNRdkZM4OARrqbUq/OI4QZt1wdTHhfaVA/c8/?=
 =?us-ascii?Q?P2fCMFQtTzyJDWs/98oQ3laGuV2FwSKwoQ+1N4jZEXpYxmRk5i11XBZbsH/4?=
 =?us-ascii?Q?HGYgig/MXoWQHnRQTOzqrP8xGaY12lu8lVchOCK4KnR+z2pcgkMc0ADm2yTg?=
 =?us-ascii?Q?8+x/bcppbN36Dj1xyderJlSLHXKwtL8oEkgw36TM0NZVPITboYzlNePn7jRx?=
 =?us-ascii?Q?/BqimFv860f7wjPPlY51Yu2eb5xP7rAXVp/+u4pQhVffuF7Ob7LR8TrOUnjC?=
 =?us-ascii?Q?KPYGo09FRw=3D=3D?=
X-Exchange-RoutingPolicyChecked: eQq/Jmy+xH/pWHbhmaliaJTQm6pceNWAfFAAgnx3k6DD+2OTt5CQErretGucuaX7WY2CW+OFut+uzkug14RKAx1WggHm/L2wkreWCk51hn5pqOq6iUHS/QVJrXRhk1cp8HrrMXJLJhRhuqG3vV1fN1/CyzaFzevT5/AjU1dxLKctYIK+Qxd98Jvc5vHGlJ6QpcUy2dLXx55e6npyhtkxIOvN/S1g1T5oUh8RcBfRaXQeUtAbHCbTp3kxv4V9wWfRF6osU/kCZVQDWDPaM1Ont1qQ3gu+uKMa3k16n48sX56Izd+PghDS1PNSt9so1//ngCqDVuyKeS2V+0QOoeih8g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 03de87e7-559f-4fc9-b6d0-08df564560bd
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:40:09.9754 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A1nx1AUfihmiaG+swKSHMYyINiiwQM228mNfXaRQlkwtXK5BqCtkK77p9a8VUZYpfINTlO6fgr2d3HaUH14Odw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4595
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some workarounds need both the kernel and userspace. Userspace can't
tell if the running kernel has its part, so it either assumes it or
guesses from the kernel version.

This adds a query with the ids of the workarounds xe applied on the
device. Mesa uses it for Wa_14026781792. Each entry has flags, so the
workarounds applied by GuC can be added later.

Patch 1 tracks the whitelist entries, so Wa_14024997852 shows up.
Patch 3 makes sure new workaround names keep working with the query.

Tested on BMG: the query matches debugfs, the IGT test passes, and
iris and anv use it.

Mesa: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47281
IGT: https://lore.kernel.org/r/cover.1796855763.git.rodrigo.vivi@intel.com

Test-with: cover.1796855763.git.rodrigo.vivi@intel.com

An AI coding assistant wrote most of the code and the IGT test. I
reviewed and tested all of it.

Rodrigo Vivi (3):
  drm/xe: Track active whitelist entries
  drm/xe: Add query for the applied workarounds
  drm/xe/tests: Check the workaround names

 drivers/gpu/drm/xe/tests/xe_rtp_tables_test.c |  53 +++++++++
 drivers/gpu/drm/xe/xe_device.c                |   4 +
 drivers/gpu/drm/xe/xe_device_types.h          |   6 +
 drivers/gpu/drm/xe/xe_gt_types.h              |   2 +
 drivers/gpu/drm/xe/xe_query.c                 |  34 ++++++
 drivers/gpu/drm/xe/xe_reg_whitelist.c         |   7 +-
 drivers/gpu/drm/xe/xe_reg_whitelist.h         |   2 -
 drivers/gpu/drm/xe/xe_wa.c                    | 103 +++++++++++++++++-
 drivers/gpu/drm/xe/xe_wa.h                    |   3 +
 include/uapi/drm/xe_drm.h                     |  45 ++++++++
 10 files changed, 251 insertions(+), 8 deletions(-)

-- 
2.56.0

