Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB593606A332
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZuyMJxHg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 208F710FF8F;
	Tue, 15 Dec 2026 14:41:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3525210FF8F;
 Tue, 15 Dec 2026 14:41:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797345673; x=1828881673;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=5xVUEewGf/wY+xCdi700LPthGr/vVkAuJyvD/93HGKI=;
 b=ZuyMJxHgZv1yE6xtJsU19Q9cWfF6AbaoxkWjXNsoWclONeWzru6N/v75
 rAKwWq7T9Jr6wEXUMiMJBCImOgeuQlA3g1WtKjANdaMbDp6kwBCE1OKit
 rbiKqYH7MN5kZFCyuaP74qcd2cQdcRVs++NR4c0+skDdTmeaHQF8N++q8
 Hep/pP3iz13DxxPw5POmCXmRQGryZlFmCOaphJ112U8tyStnmEHxEt9Ta
 m7FDx3Ic0GtaVVQqIc7+UoF8XFsJfsd4ZzsmK6kO6y7U7wVxVlduNUl8r
 rwk7FopIKLHFUjAdBV0CDcvjxuHcdb81NBOMKqCECD8dtFz0ClAp4t+bI A==;
X-CSE-ConnectionGUID: /D65jDnjQXGqkdUwUDxS9w==
X-CSE-MsgGUID: px6Y7G+OSMyFFScFR0j4Gg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6401342"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6401342"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:41:11 -0800
X-CSE-ConnectionGUID: RltKA761TNmTgDFLZyJvqA==
X-CSE-MsgGUID: kSxG0vxESAuVSRyafJcdPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17206102"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:41:10 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 06:41:09 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 06:41:09 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.47) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 06:41:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NscyAMBa/eDro7UfOGoAjhPJQzpm8/WIGiSinGsdF/10i5EXtWg+OPBCMLvBOFiiSMlmu4XD57f2zeACYAHmXBxHEnHP0FzKzDVDnZ0Rvz1PLTmiV4m4BjRHK4LKwUZqhMIE7UAmhEwyVo+aCSMvMrDeuSvft+s3vLC5wX09t6T2f3UO8pka35MU5KdV4FdJbWM1nGTOC1a+XXovKy2tHZ41QLxIK2JUBsyslQ+FB/UfIPoGFFeCNdTs9lMQeybH0xKmP0Lxj8wCiL9g09Dd8qrHnAqAH4bl6OIXyYrU9u2mPJ7xuBYIzm7L/wwApLD9qLSAEygkwMB5ukiCgA7dbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5xVUEewGf/wY+xCdi700LPthGr/vVkAuJyvD/93HGKI=;
 b=Oj9t+AyTr7iVf1Q/Htj9fkQTlBU3CiGLPZolzAVufNnzk028PU00Yu4mTJYO9HD/dN6mViuGq5VQHQtRW9bs4wLrE4Rquei13s8De0UMeb+lry2QnwjilOyOf8ilm9WZ58Q/GNAasP7q/eSklJ3gAchSdKSJQzhXsha/9wdoaPfc6PdStvooyr7rSpJM6g6gU7PbnxUPyjJDnLgRqcYTINFm7X76fQ5uLKknAiPbejaUtaMw/Bxog05Ze/tJqwrji/c7/9rMMj/DkqRJU+z6ZvMT0ybcx0L/oeyX4Ta7fmEIE+AAKqkr4Qjll7dUPTwq7wnBgy3LCPnj/76c4Hk16Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 MW4PR11MB6740.namprd11.prod.outlook.com (2603:10b6:303:209::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Tue, 15 Dec
 2026 14:40:56 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 14:40:53 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, Tvrtko Ursulin <tursulin@ursulin.net>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, Matthew Brost
 <matthew.brost@intel.com>, Daniele Ceraolo Spurio
 <daniele.ceraolospurio@intel.com>, Andi Shyti <andi.shyti@kernel.org>, "Ian
 Romanick" <ian.d.romanick@intel.com>, Javier MV <javiermv@duck.com>, "Rodrigo
 Vivi" <rodrigo.vivi@intel.com>, <stable@vger.kernel.org>
Subject: [PATCH v2] drm/i915/gt: Report request watchdog cancellation as a
 context reset
Date: Tue, 15 Dec 2026 09:40:40 -0500
Message-ID: <20261215144039.3486209-2-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0292.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::27) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|MW4PR11MB6740:EE_
X-MS-Office365-Filtering-Correlation-Id: 681c5cd4-c69d-4a7e-bfb2-08df5ab96ba1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|261021121427099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261022105027099003|261022075727099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: Nm4bgf9V3EdVf32AjQV6OoDMTdfKDuBXU2ohDWwsLIpWtjoreeWThq2auxPUDA8EVRarvDYBZQByKu0dwXS10rW2lPkuYj1TrVvGtb3puEQSj8WZwqoey6ittcwIC2Pi6Rnw/GD97P8VKS+eF90Eyaz2cmaH2F4L9be+sJKPCPzRol5SBpP3E2mpla69E+YZXuQgyUeNplg6LFJkPNgOBk0+DhHFK888XqNDqVwPOPECCvbmESm+0P85xXAUvuonELTukTw7g2OIrI5+qwKRygJCI8rStrBuVAXpk5yrIWF3clJ4C+mKF9xJMHUVBfV4wSck8w35J3Cmd73C2h5CsMw8sf3cCN2UmpSDWHbqWA6G30tzhIWF4nMQKXe6gWmv6I4vMMHBydQXnh3EIKB/nSG+p4FDWle2cuFC8Qxa0AgtcfJZAwbQXTJcLw41MsD0xY7KOCLpXanQpFNFdm7IQ7Q7EnY3p0Rer476uZ4dZmBHiBEVZ0XZ/SZCNQxzSqnrZ00vcjUGAGJoKAZLcD7avFDmB5RWVMLTSbwICbc6/FLGPlR92kzNE5aoCdNUdPCPUtNEMTQKXhyWI3ujNQ58Zh0PbK8VB0Vixs62NUGAShQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(261021121427099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HKsk7aG4mgK874pnibQHlIJx4XIttjbtGYBeMaybfsfOqj25kCFrqIyb0LgI?=
 =?us-ascii?Q?1U0U7GtzNVrpQJQYinndsTT1h2EDxep4a4HdV/chcoRoRN4bPCepDnAMQ++l?=
 =?us-ascii?Q?Wx61n4/DdLjKuhl7NWFMj/Dg9yXPm6vd7KoPZ4De2ttSWO5RXXDOLEx3YVyN?=
 =?us-ascii?Q?9d15XupeX1kmOr/hWfyYn/Obst+L90e0W0yW41esWbvtceoNM8y0u6DG/aa7?=
 =?us-ascii?Q?hRwWJWM2HaiX8LRmqCHnJzz/BSv36sLg3iNRAx1smHTzXAUsdgVEmCMYl33c?=
 =?us-ascii?Q?L67xFMyaDLtRDZqjnL8HjTpEBuDXH7kBUjmTqdl4Z4yNfdlWSpsuGLOR7riD?=
 =?us-ascii?Q?hyzEm9AVxWSEsfjiPiLm3e3dHBO8bcQB1fWYo3B6Dlz/kdUU9LNe1lXaQEEU?=
 =?us-ascii?Q?4s7WZ+hrl/kH7fXAsXJTLtbzoDspVpHHY+2Yk9uN8f9JveBUQ3dtXpAWMKEV?=
 =?us-ascii?Q?9eYag/d9bCS8LiDMrhVZCcMkRpL30ezrutQmf6h8FR6J0LQHW7ruGd+HrdVu?=
 =?us-ascii?Q?c20x9tN+dwDUJP+/XDEB53WPeif2c5U4NAGs78jyE7ItEwo+nvzRtlBsGC+j?=
 =?us-ascii?Q?2F26yEhyV49LV6NKT4GRq3hS5n4ax3J6cqSVdoQ5MnzEORimx+cjOLBPEoXu?=
 =?us-ascii?Q?Gx2bK/ilKma84kcK7bRLOAqgRXW684kt6QwuDUMRziDU7iedxjDIh6TiWlYK?=
 =?us-ascii?Q?yUegFAu7Qd7B35IzqXVAEbmq6L1iBCkCIcxMsEf9fa1kN0Cq7BS8ns2niWSA?=
 =?us-ascii?Q?s2KCj0w1MNYwsWq7PC71rPdEs5+s1FHd2A+kjrQKUXfm/LKe2qq1o3j3Qg06?=
 =?us-ascii?Q?h4xA7biGZjS3LBEpF4MhPhTvAzuA0GXtbAbFGc+Irx9dBZQNMyVycN72Wia9?=
 =?us-ascii?Q?7T2PGr+80XPkVc7wNrW3+P/5d1jq87tHZdZ4WY4vY6GYijgKb8qHHstJDJVr?=
 =?us-ascii?Q?olnSSTyI1OZdJ86X/XTJ+q7BohqBky+7QMKwBBIWg97jE6zYXFp30yZkld3h?=
 =?us-ascii?Q?aWERlF4XSseMcfUJMQUNdlZcHPEfUsipT4lCqaDJwLmKPC6ePA9HVAbzbBn3?=
 =?us-ascii?Q?ugxWNXyJz1zdMKp3sfRqotFaDRXiWAi/qezn9c8dAnHG39rsOL0sL9WdtR5I?=
 =?us-ascii?Q?5WHSby7LeCwwEwTuaPpMrVDgl7vPd//34jH4eBbm7W8rrELNxTuawadMu6Cm?=
 =?us-ascii?Q?v/pJ4aPS0DpgqztKkRtg9YI4cKHs7KIG+45H7u4M+nJ7fbi07jc6AWfEerAc?=
 =?us-ascii?Q?W0P4vEv6mXvKV0GLGL9v27fZDCgiE/inZCrcGrJy9fFJI8txw8SMmSmazuuv?=
 =?us-ascii?Q?usedsjDPU7774Y/OUOpxLt3X0+leCTd2bq6FcBTVDZevGxoHQaFKLrJHctDK?=
 =?us-ascii?Q?NDqoBn24PYMQihDSIJSG5ihg3+AE5w1SdeyCFSuDimW8QNwB/mx2XQ4GVvxc?=
 =?us-ascii?Q?tywBCm/VcerjoNBbChkhK11iAt7YgY7uBN5VjAdcxKcKBuVlm94ECzzFBJ9M?=
 =?us-ascii?Q?kiRAHCzLxRAsdndbHcJteK2rA/17moDwUApDQghpMEp4fypJsJ5FeZtmtk19?=
 =?us-ascii?Q?LNUDH/3oYYpni8N65IhofywXOcJpSLpEMzgsvxWQ9obqQUzjC9larPEGJFRl?=
 =?us-ascii?Q?QbFYPLIvV+MFJvrQu+EF7b3A+MLmDXw5ozb8gGYinieRz4xNwtsARgA06NKm?=
 =?us-ascii?Q?WvLTl0aInkdNn5TkQ14FbDjH7jzzmAJA+jsvMbpfn7J21PZRoy8SwsRb1FW9?=
 =?us-ascii?Q?ssPSTdzO2w=3D=3D?=
X-Exchange-RoutingPolicyChecked: Jp42uIEYQXcbgGr/q6Y8KAMnEebQy3tBktTNRFhbeHOzLhcVKGNdiHPELvD+zSgMW1uOzLpXdQstxDqMSCybtpf33nwHOEaUI7hrrlNi/XTJMyQaTOwQqu1sn24J7ohaRgrt+VT0j7zUUYHlPDyZ8vUs/XDp41OhYXxcRlQ5FBgLGhp02FqihE7iyJHDBY2JbnjwIePceE+OKVoA9QtAG0qdMV0c/+QpsLY0J9ROHtc4y7vwkNtiec9ci90Z8hb2l3yZXBJA1zFUzB8sg/JEXFsbungFaMYCDcSYyB4pyPyTbAML86GPam8lnYydSnZ0BlyD+6iNIYdVmBYCLc96fg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 681c5cd4-c69d-4a7e-bfb2-08df5ab96ba1
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:40:53.3307 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bHauQ4rQKjMex/z2Q5XdvQ5AvHVdOhFnMpSULl8ATIuf5pLZ1cOM3VH8/MbyUyWWh11iLhe9RCGZt4LGmucwnQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6740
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The request watchdog cancels a request without recording a reset, so
userspace never learns its work was dropped. Vulkan apps get wrong
results with VK_SUCCESS.

Account it like a hang: guilty if the request had started, innocent
if not, and ban the context per the hang policy. Don't account it
twice if the cancel escalates to an engine reset.

Closes: https://gitlab.freedesktop.org/mesa/mesa/-/work_items/16166
Fixes: e8dbb566b338 ("drm/i915: Fail too long user submissions by default")
Cc: stable@vger.kernel.org
Tested-by: Javier MV <javiermv@duck.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
v2:
- Claim the request before accounting it, hold RCU around
  mark_guilty() (Sashiko)
- Patches 2-3 of v1 dropped, timeout policy stays as is (Sima, Joonas)

On GuC this needs Javier's "drm/i915/guc: Fix requests of a banned
context never completing". Without it a second watchdog expiry on the
banned context can leave requests incomplete.

Written with Claude Code (Claude Opus 5.5), reviewed by me.

v1: https://patchwork.freedesktop.org/series/181174/

 drivers/gpu/drm/i915/gt/intel_gt_requests.c | 16 ++++++++++++++-
 drivers/gpu/drm/i915/gt/intel_reset.c       | 22 +++++++++++++++++++--
 drivers/gpu/drm/i915/gt/intel_reset.h       |  1 +
 drivers/gpu/drm/i915/i915_request.c         | 11 ++++++++---
 drivers/gpu/drm/i915/i915_request.h         |  1 +
 5 files changed, 45 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_gt_requests.c b/drivers/gpu/drm/i915/gt/intel_gt_requests.c
index 93298820bee2..760b88a7578e 100644
--- a/drivers/gpu/drm/i915/gt/intel_gt_requests.c
+++ b/drivers/gpu/drm/i915/gt/intel_gt_requests.c
@@ -7,11 +7,13 @@
 
 #include "i915_drv.h" /* for_each_engine() */
 #include "i915_request.h"
+#include "intel_context.h"
 #include "intel_engine_heartbeat.h"
 #include "intel_execlists_submission.h"
 #include "intel_gt.h"
 #include "intel_gt_pm.h"
 #include "intel_gt_requests.h"
+#include "intel_reset.h"
 #include "intel_timeline.h"
 
 static bool retire_requests(struct intel_timeline *tl)
@@ -261,7 +263,19 @@ void intel_gt_watchdog_work(struct work_struct *work)
 				  rcu_dereference(timeline),
 				  f->seqno);
 			rcu_read_unlock();
-			i915_request_cancel(rq, -EINTR);
+
+			if (i915_request_set_error_once(rq, -EINTR) &&
+			    !i915_request_completed(rq)) {
+				bool banned = false;
+
+				if (!intel_context_is_banned(rq->context))
+					banned = __i915_request_watchdog_reset(rq);
+
+				__i915_request_cancel(rq);
+
+				if (banned)
+					intel_context_ban(rq->context, NULL);
+			}
 		}
 		i915_request_put(rq);
 	}
diff --git a/drivers/gpu/drm/i915/gt/intel_reset.c b/drivers/gpu/drm/i915/gt/intel_reset.c
index 6053f3e8aa27..facc5542fb77 100644
--- a/drivers/gpu/drm/i915/gt/intel_reset.c
+++ b/drivers/gpu/drm/i915/gt/intel_reset.c
@@ -125,6 +125,8 @@ static void mark_innocent(struct i915_request *rq)
 
 void __i915_request_reset(struct i915_request *rq, bool guilty)
 {
+	/* Already accounted by the request watchdog */
+	bool cancelled = READ_ONCE(rq->fence.error) == -EINTR;
 	bool banned = false;
 
 	RQ_TRACE(rq, "guilty? %s\n", str_yes_no(guilty));
@@ -135,10 +137,12 @@ void __i915_request_reset(struct i915_request *rq, bool guilty)
 		i915_request_set_error_once(rq, -EIO);
 		if (!i915_request_signaled(rq))
 			__i915_request_skip(rq);
-		banned = mark_guilty(rq);
+		if (!cancelled)
+			banned = mark_guilty(rq);
 	} else {
 		i915_request_set_error_once(rq, -EAGAIN);
-		mark_innocent(rq);
+		if (!cancelled)
+			mark_innocent(rq);
 	}
 	rcu_read_unlock();
 
@@ -146,6 +150,20 @@ void __i915_request_reset(struct i915_request *rq, bool guilty)
 		intel_context_ban(rq->context, rq);
 }
 
+bool __i915_request_watchdog_reset(struct i915_request *rq)
+{
+	bool banned = false;
+
+	rcu_read_lock(); /* protect the GEM context */
+	if (i915_request_started(rq))
+		banned = mark_guilty(rq);
+	else
+		mark_innocent(rq);
+	rcu_read_unlock();
+
+	return banned;
+}
+
 static bool i915_in_reset(struct pci_dev *pdev)
 {
 	u8 gdrst;
diff --git a/drivers/gpu/drm/i915/gt/intel_reset.h b/drivers/gpu/drm/i915/gt/intel_reset.h
index 724ea6d64f33..33c99b9246a1 100644
--- a/drivers/gpu/drm/i915/gt/intel_reset.h
+++ b/drivers/gpu/drm/i915/gt/intel_reset.h
@@ -39,6 +39,7 @@ int __intel_engine_reset_bh(struct intel_engine_cs *engine,
 			    const char *reason);
 
 void __i915_request_reset(struct i915_request *rq, bool guilty);
+bool __i915_request_watchdog_reset(struct i915_request *rq);
 
 int __must_check intel_gt_reset_trylock(struct intel_gt *gt, int *srcu);
 int __must_check intel_gt_reset_lock_interruptible(struct intel_gt *gt, int *srcu);
diff --git a/drivers/gpu/drm/i915/i915_request.c b/drivers/gpu/drm/i915/i915_request.c
index d2c7b1090df0..2852647c31cb 100644
--- a/drivers/gpu/drm/i915/i915_request.c
+++ b/drivers/gpu/drm/i915/i915_request.c
@@ -760,14 +760,19 @@ void i915_request_unsubmit(struct i915_request *request)
 	spin_unlock_irqrestore(&engine->sched_engine->lock, flags);
 }
 
+void __i915_request_cancel(struct i915_request *rq)
+{
+	set_bit(I915_FENCE_FLAG_SENTINEL, &rq->fence.flags);
+
+	intel_context_cancel_request(rq->context, rq);
+}
+
 void i915_request_cancel(struct i915_request *rq, int error)
 {
 	if (!i915_request_set_error_once(rq, error))
 		return;
 
-	set_bit(I915_FENCE_FLAG_SENTINEL, &rq->fence.flags);
-
-	intel_context_cancel_request(rq->context, rq);
+	__i915_request_cancel(rq);
 }
 
 static int
diff --git a/drivers/gpu/drm/i915/i915_request.h b/drivers/gpu/drm/i915/i915_request.h
index b09135301f39..b53117fe8f0f 100644
--- a/drivers/gpu/drm/i915/i915_request.h
+++ b/drivers/gpu/drm/i915/i915_request.h
@@ -433,6 +433,7 @@ void __i915_request_unsubmit(struct i915_request *request);
 void i915_request_unsubmit(struct i915_request *request);
 
 void i915_request_cancel(struct i915_request *rq, int error);
+void __i915_request_cancel(struct i915_request *rq);
 
 long i915_request_wait_timeout(struct i915_request *rq,
 			       unsigned int flags,

base-commit: 508ef3a1c389c1e24eb9a96d673bc09297527d2c
-- 
2.56.0

