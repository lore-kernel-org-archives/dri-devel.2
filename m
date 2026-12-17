Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8D9606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MJk3H0Nn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D34D310E62F;
	Thu, 17 Dec 2026 23:19:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A3B2B10E641;
 Thu, 17 Dec 2026 23:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797549549; x=1829085549;
 h=date:from:to:cc:subject:message-id:mime-version;
 bh=M7w1knQEcBq2SHL60Kicixz5McQdVqyXbRr3hgcOtuQ=;
 b=MJk3H0NnoUIvGBHt8GbwHW7/fC5eKHGx4OzFHDComiSD+V5yUPZ6SHMT
 eWOLz8WlBzK1Eb1bW03deMj/eVv6IaqUd9+tE3iiX8brJB1WeeHtO2x1+
 5hX0LTYKXvmUf/jCmxf5y5I7TstkSrzM+iQTYHnQ1NPrfAHVpBxRnGaoO
 Z/suWmejNfrdigjOoF7bUdFZahEvJlidG3Z9VgG/dDGeh4bu5tdz/88o1
 AAa5nytxQD8+VsbbJkqgSFAxXb0Tz/vKl+5F+P+xE1gq5uoBMnCK/GIab
 k9Or4dN2sUSj2v1MHR5jSb+1O+GH9jv4dl997+8GGLXbMqHM5n64tojes g==;
X-CSE-ConnectionGUID: EP2gJEVYSAyEJf3fsyXE4A==
X-CSE-MsgGUID: vBl3zJjpQym+YSNi6T9zcg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6588232"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6588232"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 15:19:08 -0800
X-CSE-ConnectionGUID: BqjA2fleT6KZMppoGXkxQg==
X-CSE-MsgGUID: kXTy5DlcQXWjVBY8ueu/VA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9347061"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 15:19:09 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 15:19:07 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 15:19:07 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.18) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 15:19:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EHVC8mc/MsB+1UYf4DFLFRfp9GFiKuxE09V66SSHayEmFUS1QjlqzMupef08RkYbXT789XxTrgDSS+UUPfR7WNrI705nbU3vlh3+x6NDN7Re72z2xQ/wX8YFOXEo7EgfDdYawyyr1qkjBkVQyGSGiqmrH1I/I/FtpVd9VGXjhnW8rklycFxcN29H7wqWkWFl+nD/4Ad5YVGmtLezTamZAYzZlPCjhOInAJ4SjZjwbeaODFzvMFa9VpmxConevdzBXvDsztWHULS1T1gFhuzaobLw7vcu1NBuo4AsEu3ANtpuHBrj0Bg3Pujnu0et1DbYDMGJrKrIt8mziEN57/2tIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M7w1knQEcBq2SHL60Kicixz5McQdVqyXbRr3hgcOtuQ=;
 b=M0TYJK7l3KqhGNjnfTLAr5ierWJIc2p+dI0cy6nR1aEZjm4+js6aFsnczidMjVb1yqBljW9TbrhUZrJ4GgBeb4FD77v3JkZpBGl33tnsQZBR6W64/JHiKY5xCRAKtm2OzVkDZlWTJ5o8N3YtJkvITHEElal3PCgnF/qmnsboBQcK07HOGx8l6d5u+bhyhVkoxNuMjTXULeFVqm+NrlSjZO4Awr+oebdfiU5CR8rQTcMbuon9OreZPWOfiKOhdlSzNgKZEF2jz1jIp5taEh/dUsrtbxU0vqsUJw7Ck0fG5FhdMUvrCApcL541uloaMO3scCcR99ZKKTwE6pWf0GcdyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SA1PR11MB9801.namprd11.prod.outlook.com (2603:10b6:806:4da::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 23:19:04 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 23:19:03 +0000
Date: Thu, 17 Dec 2026 15:19:00 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Dave Airlie <airlied@gmail.com>, Simona Vetter <simona.vetter@ffwll.ch>
CC: Jani Nikula <jani.nikula@linux.intel.com>, Joonas Lahtinen
 <joonas.lahtinen@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Thomas Zimmermann
 <tzimmermann@suse.de>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Matthew Brost <matthew.brost@intel.com>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>, "Oded
 Gabbay" <ogabbay@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dim-tools@lists.freedesktop.org>
Subject: [PULL] drm-xe-fixes
Message-ID: <ayRt5EdsNH9XdqnW@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: SJ0PR05CA0100.namprd05.prod.outlook.com
 (2603:10b6:a03:334::15) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SA1PR11MB9801:EE_
X-MS-Office365-Filtering-Correlation-Id: 3bcfcb72-e500-43ec-c43a-08df5c942392
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|7416014|18002099003|10067099003|261022075727099003|261021135927099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003|261028144727099003|6133799003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info: R1QG5HLCLIBvRXMxGt17WhOeDMsidoxAqpEZ4OUzwHIze791bgXoHVj/BtNU4HDDFwhiuDGvdaF2VBPFX5Ye8IHBuKog6wDh5pLPLUXxrD8e7DO8rFL57G9qP6oSJyxOsWIBgseVLAsjwUUA/pmw6HzmOmOeA8dGxucXIaAA2YKQUAohT81NX2iEj5/9vQAc+AOq5QZbH7R7nXKyb/2LeW0qtDt9fU5r7ay6K1Ra0CnPYyZleHidxPO0RiKybP5crqagTg6TAU9VQuMIpewpZOpE8tbXQ0LWNS+ktm0KUuPy+5rOySm5jo5/zLPZ7cNTFp4x98oeHPGwr9XNxH1BnFeC0e9WGRsbW5b22TB0lka9BMj4okVwLSxP/LgPFhUMOsHogIzFYnH2SHNDWUeL8Z18wlJqErvA8JfZUvlnn2+JdbdVwpRdafek2xwVtdVqsJKIxG6EFJk173DhUwNAlXNXGvGn33JiQ5WBnhui0xFNLOEmZSsndWq50LQwSfXmav/0g3Np2MV6wXMy4tsHyYsQvUi7qIYhHWc9bYWSUUbflVJCTgOX+nGxijF8ywga8p8vvRxZJ3a913p/SRhWIVZNDh35zRzsrlK2MRHvV0E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(7416014)(18002099003)(10067099003)(261022075727099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003)(261028144727099003)(6133799003)(11063799006)(56012099006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Lnh48eJ/lPq/1QsVgLSZddWlStyU1GtwuyevwH9PAE1ggFE7B7pZP2Z3pjy3?=
 =?us-ascii?Q?pDRaSi7IFiqk3rD1m6Gbv4E6EPK1yrj7EtvcmK4GN6cVySSkKuPRgdfj5fRB?=
 =?us-ascii?Q?7NvH00oX4rXaVLEM0FZbXK5WNuq/p9Bm7QBDaoe8C0TwXX/bKrRVqxKRazgX?=
 =?us-ascii?Q?TEYmijd25k1YuZ6zsbvjZfOSuFDzBquyo9LKXvjVFGDOldzgPoH+dnS2IDn/?=
 =?us-ascii?Q?RhWIei4gXSIUGJ1HfhMxVRf7pSV4RexnGdlU1a1hautoJZYMhekIiFGZ9bvb?=
 =?us-ascii?Q?DHm2hhJQ/Al1v61e/j8aaIW4OsU1ebs3VRKsU9UJzSi488ENyu8Y58h+gHBO?=
 =?us-ascii?Q?Zw8vN+n4ZT8olVvaKK4wDTlGApvZQCMre/ns1ISuqBQlzQIjGjQ2jxF8AcSs?=
 =?us-ascii?Q?y7f8C9itpOSLYSBofPUhphEqYvfmwNi1Nr0O9c5kSwsTksyvDyX2EV3sPLw7?=
 =?us-ascii?Q?GAY8j2j6Vg2a0MwmjImhfvr0fF/w/FQPbxiDjDQaPBRh4qsI5wLH+eTwNYbK?=
 =?us-ascii?Q?AVeF4bab0ZtcWJRmmIyN2cBruwoQOlFeDGNu7xMe1lAyhtx5jC2IjAhFeFXF?=
 =?us-ascii?Q?pwjssfpsAXFy4MyzaLxdQ1fbgDS66wWbk7R4HJE7YUdEoz6sn842i23/oF9d?=
 =?us-ascii?Q?eTzB4k6wuLbC56UgBD0AFXN+I9F2xyYst6WW+RvAtCEpsqKkGcVJyAm/oktB?=
 =?us-ascii?Q?NnKAshLkjhRkgqxG3MSo/P8ocD5OZi0EAxmW1Tbaerkoq8+RV6zbc0KZmuqN?=
 =?us-ascii?Q?kEvJegQJl8AYVjcwIOIYfcs7nQYUU2e48wisgzFWlrJpLV1TuUjTuGt3eOvJ?=
 =?us-ascii?Q?B5bmlETfvkF9Af4hwjyI6sL8TX28BkEK5oZGopBEGPfj+Wgu7j5Fka0qCOWf?=
 =?us-ascii?Q?3nnhJvMSsgMoBEGYJU89vyRRVyAPhr6/coMJdjdZXMFz3pAZ+OCRpIck6+HH?=
 =?us-ascii?Q?O7ce3IKlUerNuhx7uYdQh1d6g3+n5JgUv8KHxIolxO/uiUY9Tc1e0TTpEr/J?=
 =?us-ascii?Q?jkOKv7rfKId3sR9mnvXwM/SwmkTLONlIxVvmpN4jSwitH7QwNJd84t5A81lD?=
 =?us-ascii?Q?GLzbLEuwielLYKcsb15qxmZK06+8EvHWDxZ3JvXVpyfYKPMASlaqfuCEGl0n?=
 =?us-ascii?Q?GKN1EAQ97QKHh+BFit2rXrYoGS3RENDsQHElbnCSDOXQ7Yh5cQguWEXmt6SM?=
 =?us-ascii?Q?KhNEYSRfB2v6CQE+joZbOOkx6m1Kz1I4Aj9vU2+dgLsVSXAGmHVFqZXTDURd?=
 =?us-ascii?Q?qPQXJ5+L3N6pUz7+/bfVfJldohX6mL2peJT2O0rv8tDZK+TdYNyCN+fZ4eB9?=
 =?us-ascii?Q?awSzd/XN2X9XT1Trwz91nA9TmLp74pgb3Mw2vyMmh2pIjlgVHR3TgnOQCs0Z?=
 =?us-ascii?Q?YkdBS6/ZAnz3QjxYKfNOc7HPwRXaszg0rm6x5I87+ihWNV/OnmTvi8IobH11?=
 =?us-ascii?Q?az1TCXZUx9HL+je0BDjtIfq+eBqqVGW+7U0FN5vW/n5S0gQ0x2Vk7dy35Wtn?=
 =?us-ascii?Q?lqei8DuarPEdbrSVm2q/WqooCUb3FRvWVDq6saS9nxujh/cAsSrSFukzZTvn?=
 =?us-ascii?Q?i5fJ5Qfbn0YTdIUq8qqI88R+fUyW/325jEI/Hv8656UUF8ZCOi2ZwYxgxEmZ?=
 =?us-ascii?Q?zGkYx1969GKuQEr3rmagC1F0eLetzZbIIceEsR8yvpGZQ/2TAMaMryZo69jZ?=
 =?us-ascii?Q?mk0cUDwDg9bRB68Xht1jZIzILhKYI2+rZAHklAkbqT313WbTGloUEPMxCMYI?=
 =?us-ascii?Q?DEPqv5DZWA=3D=3D?=
X-Exchange-RoutingPolicyChecked: OXyAnqi9bDWTDEp+Os7w2JdFWqcn2qCJt4Nnuvo6p8BibaU3goq1x1pu3iYgi6Ec8EFgbM+YWHWRHGSkwxLt4oMMnkMOW1GH/aD2WRshl2vPd0AOVgwz6xsFie5V6Hpn5KuPzWUtxH0tZc+e6qKvP3rEiL06exo2JWitrjsZGT70DOlox82W7tvPu+Cl5AtYtvFIRXciD09RgcqnYQc1wCmMvsTn2ur52cIwnTkK6//MJwmDlksJnGfoJmoh0640IlkR6lkAcPHQTQetEMV1XTUQkcjLsqOTayEzc/xrz7Jw/cB0yJk1bqDNTnP/9MkWSftGVAlPbxAd1vyqZh0sHA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3bcfcb72-e500-43ec-c43a-08df5c942392
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 23:19:03.2910 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YMF6NPGq5WjCvDs/MV8S0v5dZwqIUekxS93dp99ux/0II9I1ZyOqdqkmmaVYXP/JJ8tzhFClf7SK+yXL3T2biA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB9801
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dave, Sima,

Here is our final fixes for 7.4. Nothing major here, which is nice to see.

Matt

drm-xe-fixes-2026-12-17:
Driver Changes:
 - xe_late_bind_fw: Correct fan count parsing (Karthik)
 - restore TDR timeout for kernel queue (Himal)
 - A couple GuC log fixes related to memory pressure (Ryan)
The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/xe/kernel.git tags/drm-xe-fixes-2026-12-17

for you to fetch changes up to d0147a1e569aabf0a50efd2df05ad276b45ff52a:

  drm/xe/guc: Reduce GuC log snapshot chunk size to 16 KiB (2026-12-17 15:06:29 -0800)

----------------------------------------------------------------
Driver Changes:
 - xe_late_bind_fw: Correct fan count parsing (Karthik)
 - restore TDR timeout for kernel queue (Himal)
 - A couple GuC log fixes related to memory pressure (Ryan)

----------------------------------------------------------------
Himal Prasad Ghimiray (1):
      drm/xe/guc: Restore TDR timeout when resubmitting jobs after GT reset

Karthik Poosa (1):
      drm/xe/xe_late_bind_fw: Correct fan count parsing

Ryan Neph (2):
      drm/xe/guc: Fix chunk boundary overrun in crash dump check
      drm/xe/guc: Reduce GuC log snapshot chunk size to 16 KiB

 drivers/gpu/drm/xe/xe_guc_log.c      | 83 +++++++++++++++++++++---------------
 drivers/gpu/drm/xe/xe_guc_submit.c   | 12 +++++-
 drivers/gpu/drm/xe/xe_late_bind_fw.c | 12 +++++-
 3 files changed, 69 insertions(+), 38 deletions(-)
