Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5774F606A323
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CdfbYwT+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF1FF10E520;
	Wed,  2 Dec 2026 10:43:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 207F710E520;
 Wed,  2 Dec 2026 10:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796208222; x=1827744222;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=poielO4yJZsngXnHTiYvOCWICgydFqHgVHa4ocCAMjA=;
 b=CdfbYwT+pPPsLlj0Z9oiblwNJJ9Hzsvms8vfuhMVuOLoNUHnlpcAMes7
 15Ls07ur0R19KwQuQSqLniSMhooAlfShr1HPihaF+PXC+7m/q7JdJ9fRz
 fQC6i4ulOCx13FZCcupjKT8qJBqDca/AIOTG8jDRxJneshzCq4uqkkX6M
 zMZ5Gmok17TiJW7TZfH2syBDqJZQQ0DD7HcBoKCOaatt1Lcliz/f0Yc4N
 HI0/HGnOE4+mxkSgF/mW+Iv7B+ZPPioe+e/OzHhaq9rISbFxz2KXeNBGN
 RTEmuEuiawmN7oDM4X9og1DvOrKPXQ78p/caTtqfqTB3MI/fvPpiy6iF3 g==;
X-CSE-ConnectionGUID: s0n4N7HdSzi6Jm3d1BTA3g==
X-CSE-MsgGUID: By43hDCeSUuly2MAAkV1mg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5141494"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5141494"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 02:43:42 -0800
X-CSE-ConnectionGUID: HN+vjs3YR7CEVB3Eu76YmQ==
X-CSE-MsgGUID: z/LHstuNTJquMbGMnczaRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4948967"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 02:43:39 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 02:43:38 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 02:43:38 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.14) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 02:43:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y6rIEmPm9IW4f2wZIHpOBet2UE0adhXHSOkfb0AUzSPr6brq6F0CI/RreqhjRrSyC8FFs3RL/Yn2F4fZZqO0oW0UKv/wmfPPQFs3591ePLepi5tPYP0Tuq2oPI/8SVOyzWis6dDxnlTBkeNpuf7HN/FUaiylicx8c/IXyAC6A18cg8Wpu9kDV4/HyGkvkeI01FnETOBsGYAhqBp1M1Bq/0BZX13+6BKdkXKFwBSOCrutDOl1qmqXD9FYrS3ZWJsv21uxrwz6FFkSyTBGuhWrGD1r3ofzx/vXwHmyBRjtl6pWMwJwYjK8DJVZqoMGbyeRGyl+59Z2pXAFxdTK8+xKKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=poielO4yJZsngXnHTiYvOCWICgydFqHgVHa4ocCAMjA=;
 b=YMKZRirOZCMy2Ts1GAIS9fKCUdmvYHOOr2m2O9kxAoEdr3tGe8wh2hmTLmUuC5x6kKbEXFJq/u6rh70NvbA4E9l2pFdiD6JaDVZMW8XkJdPEDujbIE0NyEwQJwHcKDbU/ih2IKXhnrNUCmteOqjoIzYRPojJKEb0LY7SELWmi5BZ9PelT/i+j8XmbTbjxfASMY4cma+g6x4MdIe8TwpEN7QpyOw4i7qlX4kjJgZsZMo6fUMyruhr0YqUYQcZF3wPcDEh+CSOnENehjPAiHDCExxas/QNrnx8EbxHL5Ufc2qu46/8aUBX4WLI8NjvSP1rbRZxmtIrUP2GXi6XSIhoSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by CY2PR11MB637721.namprd11.prod.outlook.com
 (2603:10b6:930:110::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 10:43:36 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:43:36 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, Andi Shyti
 <andi.shyti@linux.intel.com>, Janusz Krzysztofik
 <janusz.krzysztofik@linux.intel.com>, Sebastian Brzezinka
 <sebastian.brzezinka@intel.com>, Krzysztof Niemiec
 <krzysztof.niemiec@intel.com>, Krzysztof Karas <krzysztof.karas@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>, Alan Previn
 <alan.previn.teres.alexis@intel.com>, Umesh Nerlige Ramappa
 <umesh.nerlige.ramappa@intel.com>
Subject: [PATCH v3] drm/i915/gt: Adjust usage of SFC_DONE registers on Gen 12
Date: Wed,  2 Dec 2026 10:43:11 +0000
Message-Id: <20261202104311.796860-1-krzysztof.karas@intel.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0020.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:3::9)
 To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|CY2PR11MB637721:EE_
X-MS-Office365-Filtering-Correlation-Id: 57e64d95-da0a-4344-44b2-08df50611e9c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|56012099006|10067099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: i9UmpQAcSwFJ9b3tBtcu4oxTVsT6eWp+1lhyOMkNEuLtkhqGFgUCMEq+LCMiNJAQpYIiRaXdpCN7L/GOPmNQoI3uvaBOBVs9Oqe7DuNbt3l84nqdbjOoQi/6qQPhhobVt/Wq0yd0SncKRT0xd17lUYksxA+TEK0/TEOPG6BAGYC2m+VB+MA2OrWwoztqvbA/STKcGAeehOh6EhyJ1a1jX/M+iBk2GTH75JdRLeiUBZD8bQ7S7Y4WTTNrxkdUG2ZlCJ/c+s+klzQiuOW/9Ct/zhmlxz22MjAo+i75+8mwRrmhpitM35tpND1KMoYaT6tggJlKwB6lb+X88r5J9iCLV35rn6Hb2vfK7a7WRVWyK+UWEcpheo85IW8yknkbFhiAVjIq5qL3F9oogN3yFCgPd2IYwfDvjga3c/y9v4ZsHwBIacaX7nE4fVtPN7uZEsXxHzi2QpmjlGq2GoqcOusxYPnE0jX+Xz6QdORMJKOtRQaMs4qSRcUmixJYM15Ug+0KUAhh3Recx6fII1S0tDDkTCLn39dEQOq7RqJqeSzLgsYLVYzE18pOeymFaEy1UO95Lc5wdvRoxloyuvGHHDRWcc1u3eOhjdjUao+dTm/N7GzudlnRKc6HhNU9qK2RWVnD
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(56012099006)(10067099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5ZgXm4uCI3RZIyYqULLgPJV6jEgwfeYGW8EYXl9rdsSq3yd/VKWwWEnN57kg?=
 =?us-ascii?Q?EnUtOvI+DmNB4O4I3HCFCPZxGLLTd1rCnNQtCNHsci6Wb63x0bQO6zLdqISU?=
 =?us-ascii?Q?kc2wbJkW8aOtltSfUyXLQLyORJImrQbjSWWFhebEseILLfSQqqJPuTvE8/Ls?=
 =?us-ascii?Q?jC9+y5pA6pa0MM1Sbf/GGao623XuDbYl+KXXXDg4B2BAq1QkYSWM830w5xBt?=
 =?us-ascii?Q?vjPEh14Crri2Te9p2RCM1dIA1s398sOvEiXx2rBMWMrFMfZGstXhX+171uY6?=
 =?us-ascii?Q?chm0hns6FpJKPlzasXcV9swlZspn0pY/LZfK0HaaxPez52944SNfTH9TIKm5?=
 =?us-ascii?Q?HEMJaaq8us14DGW021C2K0StBVvF0Ut4nQY6Ym4JmVcw8Np7HWQLAnbuIr7y?=
 =?us-ascii?Q?EqO05zg42kR4cv45qNIKy8P14OxgdGtWvVbkxBcVNrM6uzVsh0Mraj1d7cYr?=
 =?us-ascii?Q?Lx6oFYRniVLLEFB6p9qGlc2oUeZScVPkTGqHb0WIqh3Dd8tlrgu7qSdoH/PM?=
 =?us-ascii?Q?8ajbAvxu6fYuCoF66EiZQ513d8lqk17o0VMsvyvrfYQkq4ikY5KAv1Zp7BzY?=
 =?us-ascii?Q?Ekn0bRZgzY1l8v0mJbMmN/xCjmq2/mR9IUaao9c1tblhsdBlp/pGoSBH24MW?=
 =?us-ascii?Q?s6kgFtb19TdLW36WhYFy95TiMqAbtVfyZhMWsZx/sEN8vEzko+YNAkKbXjxy?=
 =?us-ascii?Q?bbzF/HlBDLXYUsDqZtrBpj++vg7An3/qE/AMBD4phy6tKQ5RU4gebMh7KGdV?=
 =?us-ascii?Q?IY/A5tu9m5Oh5X63xChGKuoD1xL6aGU7Yyy2JPKrGf9T3nPRuTwmUZ9xrgkb?=
 =?us-ascii?Q?fGY5PoslUnOQfnxGjrw5WkrbCAeHi663jNbAbIBaU/cC1BJqkF9AcTZsnKLZ?=
 =?us-ascii?Q?VE5+wKe1YLUQ4A5/P6VP25axch27LHCU5tgrE/sDAJ+06Wc1n9tiKiB4wyNX?=
 =?us-ascii?Q?XTSOqPqGnI6dh/VOYzAOH5OxOwoWupq71yDkZzLryL+luNI+3jX+YikxM39L?=
 =?us-ascii?Q?/+cO2nafTTWX5GMD0oLCUtN/NN7b2vUoK5VVLClXwKBYRo1jg49DA+ygzVdO?=
 =?us-ascii?Q?wpJZCBclCzutYn+iIBkm3zyMbxQIcZtFX9rooIydXk8JO3GWcmR79sE92Y0m?=
 =?us-ascii?Q?9uo8zaBI0QnUG6v9ruv/HIcxzJ2b9GKSO+HEdqTLvOrYhLFPHo62ie+SI1h2?=
 =?us-ascii?Q?cmwMS5isW9R9+ST10hGnoEAtafiZ/T8MFyBBuafKd/JyVYPJi7QmZ0+Diz/1?=
 =?us-ascii?Q?zD3jPO2wDCd6Mc4xQF+rwTJ9k2fEju8RfD0o2793mUI1u+O7U7ziyetsEb4P?=
 =?us-ascii?Q?DCc+8Hxa7kspd0tBhSwRS0Kj0memwfOq1OBqdMxMiAiG95104CaJHKcSx9xp?=
 =?us-ascii?Q?IqdhmHj841N08rht9jy5GwnshEJ9+gaSNd7S2sToEqzy20T5MMQ/flge7g17?=
 =?us-ascii?Q?bCiciHVgJxIne2O+A59zP/9Uq82FVb1yfsvD6Oa1Y/6TLdndz2FzqLv5cDN/?=
 =?us-ascii?Q?hMHHxsIjGnYEOeKT0ts9rwNtLjLbKB+cm1HAjkMNVehll/atzBNXZ+TWdRoT?=
 =?us-ascii?Q?ZNnfkNRxNIDIwy3bvvni0IqfGRmsIPfi9Xo5Qv6xu/r6TaGmpt7Rx+f9Fyig?=
 =?us-ascii?Q?OfOU713lnW+R1DdI2WtEInUx3htB7Q2rFEippCeKmSBYdRMhn6zt/IsEo3SW?=
 =?us-ascii?Q?PZr0sMOnfpzoOo1yVo+yvnC/tf3FQf6RJhDdI2yzENT6gNUficDsB6llc1O5?=
 =?us-ascii?Q?x5zKtzdbfQ/gFVNAjUqDhsVTzo4U9Hg=3D?=
X-Exchange-RoutingPolicyChecked: E4/y8zeQYMgxjjxTtQ+zwKEvWE6D0SIvqu71jDIsO882Vm3OEQwOjQHPJAZx+n/y30M7ZYo0BkJT5LlRY3WtmZKatFhpvWuO+5dK0+miH1wECsxk7V6e/joMBZ/kmMaEdQkfamefBkJJwKyGZ5GZUABbUG1rsSP8cBc2aZOktJgNz1S1pivnBlFRAwbzqpyuYYkf4wdcLdEkUK2E9rUObhizSJvtr3LPHnk2J4qNNsfx+pmuS04anf2sBKPd0LO4Ld3VxCN86E3mn5yLBODYA3MMEyBN+vMzrqNg/74F3rde6vw8o93j0hQ3veDT8d/1SsIT+EcdW7yR39zAPCO8RQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 57e64d95-da0a-4344-44b2-08df50611e9c
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:43:36.6832 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bxwdcoSrttMq2BWYMIBY0AZySigCeIRi/d1HcCooJu4/bESDOjRYqQqR89QJdgRae8fdXi9HbBc7njSWqhvmthVsQ8dJEBtqmOoedR4JY0E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY2PR11MB637721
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Initial, empty XE_LPD register list for Video-Enhance class was
introduced in [1] until [2] filled it out with debug SFC_DONE
entries, but it was never explained in any of those commits why
using those registers for VECS class specifically was chosen.
Furthermore, currently, it is tracked as a regression
(see Closes tag below).

Currently, gem_exec_capture@capture@vecs0-smem runs report
partial captures on DG1, DG2 and MTL [3].
SFC_DONE resides in the VD forcewake domain and is available
only when the corresponding VCS engine is present (explanation
from [4]), but XE_LP capture table currently associates these
registers with VIDEOENHANCE.

Furthermore, GuC firmware supports SFC_DONE registers in error
capture only for MTL platforms, DG1/DG2/TGL/RKL/ADL are not
included, which was confirmed with experimentation.

Make a new list of register lists for MTL and use SFC_DONE
entries only when that platform is detected. MTL media GT has
only VCS0 and VCS2, so only SFC_DONE[0] and SFC_DONE[1] exist
there; 0x1ce000-0x1cffff is reserved. For other platforms from
Gen 12 (TGL/RKL/ADL/DG1/DG2) pass an empty list for VECS class.

[1] commit 24492514ccbd
    ("drm/i915/guc: Update GuC ADS size for error capture lists")
[2] commit 8b72c21618de
    ("drm/i915/guc: Add XE_LP static registers for GuC error capture.")
[3] https://intel-gfx-ci.01.org/tree/drm-tip/index.html?testfilter=igt@gem_exec_capture@capture@vecs0-smem
[4] commit 24d032e2359e
    ("drm/i915: Only access SFC_DONE when media domain is not fused off")

Fixes: 8b72c21618de ("drm/i915/guc: Add XE_LP static registers for GuC error capture.")
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/16904
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
Cc: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Signed-off-by: Krzysztof Karas <krzysztof.karas@intel.com>
---
v2 -> v3:
 * Renamed vc -> vd (Sebastian);
 * Trimmed SFC_DONE list to entries 0 and 1 (Sebastian);
 * Replaced kernel-doc style comment with a regular one (Sebastian);
 * Mentioned TGL/RKL/ADL in the commit message (Sebastian);
 * Added GuC folks to CC (Janusz).

v1 -> v2:
 * Changed commit title (was "drm/i915/gt: Use VCS instead of
   VECS for GuC error capture on Gen 12") and commit description;
 * Enabled SFC_DONE on MTL's VCS engines and disabled these
   registers on DG1/DG2;
 * Added a new list for MTL;
 * Renamed relevant objects vec -> vc.

 .../gpu/drm/i915/gt/uc/intel_guc_capture.c    | 37 ++++++++++++++-----
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_guc_capture.c b/drivers/gpu/drm/i915/gt/uc/intel_guc_capture.c
index 865b61057566d..2664bfeef337e 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_guc_capture.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_guc_capture.c
@@ -88,11 +88,9 @@
 	{ GEN12_SC_INSTDONE_EXTRA,  0,      0, "GEN12_SC_INSTDONE_EXTRA" }, \
 	{ GEN12_SC_INSTDONE_EXTRA2, 0,      0, "GEN12_SC_INSTDONE_EXTRA2" }
 
-#define COMMON_GEN12BASE_VEC \
+#define COMMON_GEN12BASE_VD \
 	{ GEN12_SFC_DONE(0),        0,      0, "SFC_DONE[0]" }, \
-	{ GEN12_SFC_DONE(1),        0,      0, "SFC_DONE[1]" }, \
-	{ GEN12_SFC_DONE(2),        0,      0, "SFC_DONE[2]" }, \
-	{ GEN12_SFC_DONE(3),        0,      0, "SFC_DONE[3]" }
+	{ GEN12_SFC_DONE(1),        0,      0, "SFC_DONE[1]" }
 
 /* XE_LP Global */
 static const struct __guc_mmio_reg_descr xe_lp_global_regs[] = {
@@ -117,9 +115,9 @@ static const struct __guc_mmio_reg_descr gen8_vd_inst_regs[] = {
 	COMMON_BASE_ENGINE_INSTANCE,
 };
 
-/* XE_LP Video Enhancement Per-Class */
-static const struct __guc_mmio_reg_descr xe_lp_vec_class_regs[] = {
-	COMMON_GEN12BASE_VEC,
+/* XE_LP Video Per-Class */
+static const struct __guc_mmio_reg_descr xe_lp_vd_class_regs[] = {
+	COMMON_GEN12BASE_VD,
 };
 
 /* GEN8+ Video Enhancement Per-Engine-Instance */
@@ -189,7 +187,22 @@ static const struct __guc_mmio_reg_descr_group xe_lp_lists[] = {
 	MAKE_REGLIST(gen8_rc_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_RENDER_COMPUTE),
 	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEO),
 	MAKE_REGLIST(gen8_vd_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_VIDEO),
-	MAKE_REGLIST(xe_lp_vec_class_regs, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),
+	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),
+	MAKE_REGLIST(gen8_vec_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),
+	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_BLITTER),
+	MAKE_REGLIST(gen8_blt_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_BLITTER),
+	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_GSC_OTHER),
+	MAKE_REGLIST(xe_lp_gsc_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_GSC_OTHER),
+	{}
+};
+
+static const struct __guc_mmio_reg_descr_group mtl_lists[] = {
+	MAKE_REGLIST(xe_lp_global_regs, PF, GLOBAL, 0),
+	MAKE_REGLIST(xe_lp_rc_class_regs, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_RENDER_COMPUTE),
+	MAKE_REGLIST(gen8_rc_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_RENDER_COMPUTE),
+	MAKE_REGLIST(xe_lp_vd_class_regs, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEO),
+	MAKE_REGLIST(gen8_vd_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_VIDEO),
+	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),
 	MAKE_REGLIST(gen8_vec_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_VIDEOENHANCE),
 	MAKE_REGLIST(empty_regs_list, PF, ENGINE_CLASS, GUC_CAPTURE_LIST_CLASS_BLITTER),
 	MAKE_REGLIST(gen8_blt_inst_regs, PF, ENGINE_INSTANCE, GUC_CAPTURE_LIST_CLASS_BLITTER),
@@ -354,7 +367,13 @@ guc_capture_get_device_reglist(struct intel_guc *guc)
 	struct drm_i915_private *i915 = guc_to_i915(guc);
 	const struct __guc_mmio_reg_descr_group *lists;
 
-	if (GRAPHICS_VER(i915) >= 12)
+	if (IS_METEORLAKE(i915))
+		/*
+		 * MTL is the only member of Gen 12 with SFC_DONE registers supported by
+		 * error capture in GuC firmware, so use a separate list of registers there.
+		 */
+		lists = mtl_lists;
+	else if (GRAPHICS_VER(i915) >= 12)
 		lists = xe_lp_lists;
 	else
 		lists = gen8_lists;
-- 
2.34.1

