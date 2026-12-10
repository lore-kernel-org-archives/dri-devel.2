Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FAA606A69B
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C27+nzXb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4BA6112E48;
	Thu, 10 Dec 2026 20:00:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB4B5112E3F;
 Thu, 10 Dec 2026 19:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796932796; x=1828468796;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=HaIa7OBsvJTwNd0XqVk/d21XJZ8GMPtuHd1pVAaU1hc=;
 b=C27+nzXb5AHbwwLkN39LxJQiNJaIeSS/MzH92sPVA/Ai2eryhHIrvNLK
 Q+CK1KBoSk+xwHW7ym4Za55rBKHTMK30M3BY6+KNWNx3UrDqiMOVmXKbI
 OizEgis4HjIhGV8oGZtxrW/lJ2IeDBGtlSWBI4n3+oywhnZyShHN/cAba
 QJdaQReBlmtTwJ0wSz7EGojzOP6AQ4Wi7FuBxMyAeyfw6Y03+xNAwr9D6
 sHzXfPx95lZ23s2KY9BJT+pQV32ZlxBfQzGp12vC3iVgIwOxSfpQz9sWS
 FF8DOBkHRmjQhBPkizd+osf1IOrxuapHeeUiHOWKJBmCBskzkzgLm7PTW Q==;
X-CSE-ConnectionGUID: CXDjlRrGQ2qj8R/EbxXqpA==
X-CSE-MsgGUID: GcuGmEW/Rii0zjEr2hh01Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="701095"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="701095"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 11:59:55 -0800
X-CSE-ConnectionGUID: 4QkyiS38Qte4hvOM8aBWRA==
X-CSE-MsgGUID: c3ZoI9snQvmGKlnj/TXEBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17386588"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 11:59:55 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 11:59:55 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 11:59:54 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.53) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 11:59:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gwoA2ZcgnoCQ6wpHaZ9IUvS5Ji5ZOo+MIKnm7bbIfndk9FD/iaSk5ZTMwXiobXZMPFp3wsOolnR89bpSCxRWEabw2GYEmG+3J04VCFs11kwQZNl3JB8G9K2Xlvw4T+z8NBwR7oIb+K2Bzln7dPu9Lahe6PN0hRo1jq0aZ2q0NeO6qjaVUAxyFA7nHYCwXFiqyPc8NFjacQ3VnMvnDZ6e7bxHloa/Wr0mfeBPnOaWfP6JxfMh73+lXEP4UvB7HTYNHhgF20BwWDNpmMYw8QQHXS7UKZwpG/S8HuYh+jWbrPrunQ7/zxHQlrOT9f77h+SCIoJrSUR9ViaGCGYR/NdZDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f/0EcCB8JdkuZ5OPrsRqHgXiLKZeWE3r/m/T4zEqAAc=;
 b=kG3K7IsWJpgQi9mWHUDUpi7WtmB00Pa6UTxXLBbDKMvBWmjzt/p8Fk8uhDCuQIKD3MwZx+V9sfOz68EiNBhQM32oW7QL15CThIzoDAJUGkVhB0r6Hl83ytrwld2jgOmDEvJxv8d5/jwrXW0GQTcgNTDmDzha95xs7KdMkP/rUtC/7IzvZ/zov6qbsRGBO62HHwsZ1Yv6n0SEJtNyd0DBv1ncAYvXXbMGNmv2A8lyFlxKKl9stUqBuZt+/U89gQYg6ZdiQsjdmiU3RJkn5LVTt8IrF26Iq3sn+6EG5es+KzAMILDSMPMP8NnM1hGx4t+7StYuyU21haiJDF5eYdlrzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CY5PR11MB6211.namprd11.prod.outlook.com (2603:10b6:930:25::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Thu, 10 Dec 2026 19:59:50 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 19:59:50 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, Tvrtko Ursulin <tursulin@ursulin.net>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, Matthew Brost
 <matthew.brost@intel.com>, Daniele Ceraolo Spurio
 <daniele.ceraolospurio@intel.com>, Andi Shyti <andi.shyti@kernel.org>, "Ian
 Romanick" <ian.d.romanick@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 3/3] drm/i915: Don't count queued time in the request watchdog
Date: Thu, 10 Dec 2026 14:59:40 -0500
Message-ID: <20261210195937.1486041-8-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
References: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0185.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::10) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CY5PR11MB6211:EE_
X-MS-Office365-Filtering-Correlation-Id: fb7113d6-8fb5-46a2-7a74-08df56f82619
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|11063799006|22082099003|18002099003|3023799007|261022105027099003|261028144727099003|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: ftVbvZOv9+akicNR+vRQG2vwBWGceg0kBPgLr/JkGPGsm5KrKLnzFPo2cpKlfKfPc70916G9d2iP1TEzym4MI78BlSbK+YDGPwYpJf2gbHonQ1MOgH8VBROkNKDuQlko9JR9ZfBAIJWtHMLeZ+AL1QiGNI3TgAsLjvn6Q4zguOjxug0xT8HvTsRiMQcMsC32Yyg1EczfUPPLASHDMiAXYghcKLMSCnrCGQYmR1VwBh3yZQzzyCqHa0yKUUwmfYUSmigluGZg/Hjvo5MbmgTpKErAbQnSVqivCHKCtPCcSW5J7u+oQHS/f/c9tg4X1tZ41fAh4T9NedJZswmofEbROWAtzc0pV3O3jt0UAphO6WdC23Cp/AYL2Ov1VxjlYJ5KEIa9x5ZOQAOhl1SacWilXk2h9YJiPQPiknKMWbgn4JRyVqalA5/llKyTKfZ33llCnCyNNeFbakceyYXA2QKgLQ+E3WDWY158vkzlSdQiO+JtYo71gaKRWZlb5o1Nu7g+gg4LECKEmNIEmDXTe60/QB59vluceJ1yFDC5h19juBClhLVjmnMMsQe36cWpBtXAMhOQCgVIMlbZoG6bq/WaQ6dMson1EzsiGdD4DljDrbU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(22082099003)(18002099003)(3023799007)(261022105027099003)(261028144727099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XlXWC+9nOrzyH/d1ILSDvl43Zf2Cm8QPMpM6k/YOjW1qfQ8QGBiYDIzF4SNc?=
 =?us-ascii?Q?oUQUWPfM+FOI16eYFMQbFsgKoy/6wWMEO1jP5KECBFiOD1i7Nh046wcSLEvX?=
 =?us-ascii?Q?CZGKvFyys35VPU4tiGm0Amd0oYGi6oWEeor2EasJr/jlnx7fMfizaZTMRaWg?=
 =?us-ascii?Q?44mGPAdfDX/2+OD4X9JKobuFaCo2SohCxD8GTCDEC/1ybnmQlOPdKymKA20s?=
 =?us-ascii?Q?axjuVMzY0tv/kW0iJSVOhEc/ziD5D2FInIDxy7buO3ZOHiEuHBEOo/pwzS9G?=
 =?us-ascii?Q?VTqqqgiIIbtjiWYdb33JBElkZ0w3OwKUnwvXUMG+O/MkaQ25xTx2KEoOMc1q?=
 =?us-ascii?Q?oJCzGsXPhlqOrEnvfSd5eFhT1nky6JXcD4pkNfy+YVV5uKwRlXru3qWAHF3+?=
 =?us-ascii?Q?755GYv1sxQ8QX2FFw5X34M/Pnem9T9bla/rb0pwDXgJKwtjN3v2trI2p6EoF?=
 =?us-ascii?Q?5bN1k0Aoe2Ls8L+djNPrxPIkg+9cr2mVHLLFdtt0Gd9LyK+MRzfbhYcGiaTj?=
 =?us-ascii?Q?p5qml0d9QZGiMRNUcZhpoShZkJN1VB2owZ0+ydAZiOgSZOm/whrohxLnvKh1?=
 =?us-ascii?Q?aZ5XilZm/mbjIhtaBX5KFjQZ0czOxBKdmzxvvrr/EjDv/b3/xEHMFzQNAyc3?=
 =?us-ascii?Q?5KJB7zkjDrRGNEJEyYDHkoFupOpD1HRlKBkiojh2iKjjMgacafytc2eUJhn+?=
 =?us-ascii?Q?AyL00ckLqQ0Y3nFrpryzoE64d7I8Ofd+TMEZlkA++MQyzSp2naxXVS0hsDoQ?=
 =?us-ascii?Q?NIs8Obq/qnpy1XCeuAdo1G/SwVdgXb37RmShteZqQrKcFuwfhOb0jYUSz9ZP?=
 =?us-ascii?Q?obDx8N9APLUf1CdmHZsVrZTnAGW5aPUQX0M1bVmps1UYvoCe9Yn6BF44uIh0?=
 =?us-ascii?Q?egLS40XvSACyIIok/mcz2hvdgnpcGCU3bmsg1hxexZTbyYa3UqAEtVsrHhrg?=
 =?us-ascii?Q?DOs+yJlqguCOhnEWK/KA3/5+Xrt5pLaSVY5n2F36BiAs2dtZFYKIHwxcQ8eb?=
 =?us-ascii?Q?spSiXI3unT/jszTDFcrjurLG1v0Kz/MFQj3oMfPCdpykjQ565p4vk3vjCurE?=
 =?us-ascii?Q?gKa7Piv0PEWp+Een4Qvnw7hWRuTb5y3qCwoDx7OKEnTKNFDb3qJiPc3cKAlB?=
 =?us-ascii?Q?NCvum2N/OYJqIHtFKp/+2OKVhD/9O3o39neUWx3UuCJuuN9rqfV9ug1CY2hX?=
 =?us-ascii?Q?iancfQlc8FQgIU/FUK8F9/9ePMM2fJ/qhmP+nRUvI6okiOY3CbMn4v2cPRKc?=
 =?us-ascii?Q?RBKm0K0iRMhNgtMDM1QTNkjp5M/Thw0tz9GjBLsYENkJFb496yo0NMwdZ1eh?=
 =?us-ascii?Q?DugRvHvBnfki+e28gUdRGGtzGKYaliwVe4vIH6R3/WIkN40ETCUc1eEbzW73?=
 =?us-ascii?Q?jPzfNX+/7mYvkqS5WXYSTTp53Ro8d2T/Va+pa6SI0fhmtKV/u8thmiANxe2P?=
 =?us-ascii?Q?jIwd+UfzJgQIwPc5jFMjVZ/E0YR7Qn686RkwD74WchVFdQWbfLE2T3ALMYdg?=
 =?us-ascii?Q?H1mM8qVOgLA1jwb+tRqnlTRJ/+EFe46voXIoNg98zxGOp6AW872puRjPzuZM?=
 =?us-ascii?Q?5v7GUX28/HJb9xnmkPa0T022DJv0jH81x2FUbJky+oAyBAm3OTkaFP6I60co?=
 =?us-ascii?Q?bm81CJ7cfZ62aUhWSZVO40rq39dySHWoJoysZcjTMw/EI+icA992XbhuARMD?=
 =?us-ascii?Q?4jel7y5R3Q50JWt2TX7ShgPR3Yfs6uJMU4lPe7r7NY1r5TARCg2mZ6/XCq4/?=
 =?us-ascii?Q?gnuQPGFEMA=3D=3D?=
X-Exchange-RoutingPolicyChecked: R0x9QItdl5eAwzQoY/4iSSay1Y0YcFoke7WaY8aYPCV0p9q9r+e1EtryzSUoJIgjOHIN/MuGmxeD3MnCM+BGM0SN6KKEkBMa0FtM5ExF54PqKuz7Ge0bCH5KUD/GXCbt98NRHyQ7elEL4gJaL2kXp4fyq9j0VnMXyjoSY4ucJJDoYDlNujuc4qBpMBTAueiblBMMQTzeLiZ8QgnIiSYXtUz8IBMSTHK6GPlGb9rDHMS4AqLYTFcdw45KovCjYf9zFH4BmLemMz4xKeinHWmeTxjRYaI85Y4bhO7LUAKOVog6EGjhYttFI3TM3sOQCv30AQc2ugXmuMwI8S4L2v/X2Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: fb7113d6-8fb5-46a2-7a74-08df56f82619
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:59:50.2778 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OdOogurLukSaK/Sxzu6RyI6HVczC1ljZN0CwUPAVaOLQoO8OLHNSy2yROQXQkBET0sqHQf2XiCEHetxbTRzBIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6211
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

The watchdog runs from submission, so short requests queued behind
others get cancelled. When it fires, re-arm it if the request hasn't
started, or for the time left since it started.

Virtual engines keep the old behaviour.

Link: https://gitlab.freedesktop.org/mesa/mesa/-/work_items/16166
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/i915/gt/intel_gt_requests.c |  3 ++
 drivers/gpu/drm/i915/i915_request.c         | 50 +++++++++++++++++++++
 drivers/gpu/drm/i915/i915_request.h         |  1 +
 3 files changed, 54 insertions(+)

diff --git a/drivers/gpu/drm/i915/gt/intel_gt_requests.c b/drivers/gpu/drm/i915/gt/intel_gt_requests.c
index 1714b90c1037..a49487399e56 100644
--- a/drivers/gpu/drm/i915/gt/intel_gt_requests.c
+++ b/drivers/gpu/drm/i915/gt/intel_gt_requests.c
@@ -256,6 +256,9 @@ void intel_gt_watchdog_work(struct work_struct *work)
 			const char __rcu *timeline;
 			const char __rcu *driver;
 
+			if (i915_request_watchdog_extend(rq))
+				continue;
+
 			rcu_read_lock();
 			driver = dma_fence_driver_name(f);
 			timeline = dma_fence_timeline_name(f);
diff --git a/drivers/gpu/drm/i915/i915_request.c b/drivers/gpu/drm/i915/i915_request.c
index d2c7b1090df0..77954c59ece4 100644
--- a/drivers/gpu/drm/i915/i915_request.c
+++ b/drivers/gpu/drm/i915/i915_request.c
@@ -40,6 +40,8 @@
 #include "gt/intel_engine_heartbeat.h"
 #include "gt/intel_engine_regs.h"
 #include "gt/intel_gpu_commands.h"
+#include "gt/intel_gt_clock_utils.h"
+#include "gt/intel_gt_pm.h"
 #include "gt/intel_reset.h"
 #include "gt/intel_ring.h"
 #include "gt/intel_rps.h"
@@ -315,6 +317,54 @@ static void __rq_arm_watchdog(struct i915_request *rq)
 			       HRTIMER_MODE_REL);
 }
 
+static bool watchdog_running_ns(struct i915_request *rq, u64 *running)
+{
+	struct intel_engine_cs *engine = rq->engine;
+	intel_wakeref_t wf;
+	u32 start, now;
+
+	wf = intel_gt_pm_get_if_awake(engine->gt);
+	if (!wf)
+		return false;
+
+	start = READ_ONCE(rq->hwsp_seqno)[1];
+	now = intel_uncore_read(engine->uncore, RING_TIMESTAMP(engine->mmio_base));
+	intel_gt_pm_put_async(engine->gt, wf);
+
+	*running = intel_gt_clock_interval_to_ns(engine->gt, now - start);
+	return true;
+}
+
+/*
+ * Don't count the time a request spent queued behind others, only the time
+ * since it started. It stays bounded, since the requests ahead of it are.
+ */
+bool i915_request_watchdog_extend(struct i915_request *rq)
+{
+	u64 timeout = rq->context->watchdog.timeout_us * NSEC_PER_USEC;
+	u64 running = 0;
+
+	if (GRAPHICS_VER(rq->i915) < 11 ||
+	    intel_engine_is_virtual(rq->engine) ||
+	    !i915_request_has_initial_breadcrumb(rq))
+		return false;
+
+	if (i915_request_started(rq)) {
+		/* The 32b timestamp must not wrap within the timeout */
+		if (timeout > intel_gt_clock_interval_to_ns(rq->engine->gt, S32_MAX))
+			return false;
+
+		if (!watchdog_running_ns(rq, &running) || running >= timeout)
+			return false;
+	}
+
+	hrtimer_start_range_ns(&rq->watchdog.timer,
+			       ns_to_ktime(timeout - running),
+			       NSEC_PER_MSEC,
+			       HRTIMER_MODE_REL);
+	return true;
+}
+
 static void __rq_cancel_watchdog(struct i915_request *rq)
 {
 	struct i915_request_watchdog *wdg = &rq->watchdog;
diff --git a/drivers/gpu/drm/i915/i915_request.h b/drivers/gpu/drm/i915/i915_request.h
index b09135301f39..4d1a3fcdb174 100644
--- a/drivers/gpu/drm/i915/i915_request.h
+++ b/drivers/gpu/drm/i915/i915_request.h
@@ -433,6 +433,7 @@ void __i915_request_unsubmit(struct i915_request *request);
 void i915_request_unsubmit(struct i915_request *request);
 
 void i915_request_cancel(struct i915_request *rq, int error);
+bool i915_request_watchdog_extend(struct i915_request *rq);
 
 long i915_request_wait_timeout(struct i915_request *rq,
 			       unsigned int flags,
-- 
2.56.0

