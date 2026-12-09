Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A70606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hp5Zgsei
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE9EF11273D;
	Wed,  9 Dec 2026 22:40:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43CB1112731;
 Wed,  9 Dec 2026 22:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856024; x=1828392024;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=u6cZCL0EUmMQkWTNkQ91tYJ6Xu3KVtANS8eyDt1XNHc=;
 b=Hp5Zgsein3JGwY1BosNdgYYUE0+URBSF4svhdPmH64A5ar9ABVw44yJa
 heQTIzG08Kt+E22Xv7KL4aj6eL+/s78vtsrK5yM3l8fSluVOQGyhKdyg2
 pbvuBozS8OLHk0TaXmtpPvUzndNKKB/aKyIoH9rC00rVihgC85R/geGAY
 LHIH086Vye2hXHXE5fLvj8ZOnUoHZxMudzBPAE7PBQo5iIgJt0T3HV7g7
 tS6+J9F2ZMBQuuumlW1UBFEoPXaAShlrg/Gzpp3l6G7n+IecXP1JFrKZq
 Yb9qrJVQCraw83fG854yGhB7j3vdmkaCrl6IjCDzeOfZiBdritszDI5H7 g==;
X-CSE-ConnectionGUID: Jl9/ejasSvqU9I2iXo1HZA==
X-CSE-MsgGUID: MZ0qzgceTeGBv6UX6eZ4jA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5761423"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5761423"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:40:19 -0800
X-CSE-ConnectionGUID: YtA8xZqETz60QPHjksCBIg==
X-CSE-MsgGUID: oQdhzyHaTE+adnHE82KPUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15226360"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:40:19 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:40:18 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:40:18 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.5) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:40:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eBsPYr/SgpPdBDWzB0lX77Qx0PDhSE+eCsGMfKkKJ1+BFXJ8wlvGLxk4G6QblC0dzZ725OVuXJww/EuiCBCd3YJXC7herI6BbopDA6YgqaXQf+hXYwOBuJyQvR++v8cQ6XQbTiZvJKZEh9PPqsebM6yEOCBEliEtv8mogZuMLlazjjYVIGckleFmv306W9+NAfpjkU9VroiFJ9IGMmR3qYxtu7Sc+pg2deTSRaivQH7dQ+kknWlhkLPjlIvn9ziYbLARH7nwW71w9vNZd6y7u5N1mSl10+GBKw7VLFQ/E8Zaa76QjKq+jO7qSplGcFGOCFyZpLQ74z2BaTDM2aqnYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u6cZCL0EUmMQkWTNkQ91tYJ6Xu3KVtANS8eyDt1XNHc=;
 b=UNzlnC0YFUBOUg3dweLNoXDp9TjE4sWvStTtDti67XCWy181FUaJrfhIL2UUa9iUU0cxE1ROARwug77SwxcMuVMEd5u+PDSv8XmAgDM4/omJbWmXOXHwk/D5XbPQGQeFXuzTXfTJNErI0TjwJDvUc1Cr0fb7AN79cTeL7X5QBV9FdNTYzwrSE5RkT/LPxxss8CVzzFQD0fEjKDzMVBgCiZ1VzfD7hhgWH2GZawCEyQwYgUoXNqSCvkivxcXTEgZS8D0bgYs9c7TBmPcJRBvP3bIpTOTBlqAHaWU+DnzbAUOtGAJUjXJQp34dqL8Hqz4I8njSlaMma/WjbL9wlS2nRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM6PR11MB4595.namprd11.prod.outlook.com (2603:10b6:5:2ac::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Wed, 9 Dec 2026 22:40:15 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:40:14 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, <tapani.palli@intel.com>,
 <lionel.g.landwerlin@intel.com>, <jose.souza@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>
Subject: [PATCH 1/3] drm/xe: Track active whitelist entries
Date: Wed,  9 Dec 2026 17:40:06 -0500
Message-ID: <b699d54e8eca6b448bb8494fab8bdf3e011cfde2.1796855765.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796855765.git.rodrigo.vivi@intel.com>
References: <cover.1796855765.git.rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0300.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::35) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM6PR11MB4595:EE_
X-MS-Office365-Filtering-Correlation-Id: f9f89b2c-b543-45c9-c6d7-08df564563fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|5023799004|6133799003|22082099003|18002099003|261021123027099003|260925022911599003|10067099003|260925021911599003|260925021311599003|261022075727099003|261021121427099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: OxKRxgFYKdarzrzi/m3b+qCt9zMyW+0gUYIkQl6f8NkKDPtai6koPScMo5/HaU0SUjwu0zRGGB+y7D9NuLsjNOkF2JJGOo6jAM/CtqvLotvd6YpSWjVU7gtncxagMAaBr+3syXTVveyph2bERUVt6U6HbuF8+H3tvTAO0rusgkYeevm4bPsRbBk9h/XzqFZNbTB71Z6Fr1MihjzLvUbyBIBrDxLrETO4YA6SvNLIw70y0NXQwJFOa/gCpfhOTJZgQ3EIwAsg/wxoZqEYSm+D+/Q+coa8fYX1ChPuukc4c9A7ZJX4RMoCWWoIlZOoZEsHzRpaOMlqALMv8IDLmaHYSSamrI42NGr9N1ImOR8AyizkpzLWqBchnC7HxxdKCK0bvKNj5fMuRt8s1NpCuJP5GHLmqGRH8YIgY6QSdpx5Jf0eb1aRBMuDo357VYCYUF+uJbnzcTKmHpXs4JV4R05ES1ic6yXGU+vY5DN4B9oqLJOjtQNiD+D8VWV2eE6Hwdi3fV4HsZfEJT2pvd9wtLqFoOmH/6uADlJbPfESNsFgX32Hlkdr9rnwDqn+hLZ0S7oBoVMbsa/Zg8FBZ2nblZ0pINY1ZoHmtGUwfiHVThptWH7yGkgwQrC9oA2Lj/4uI03A528pKm7dJK2XKQxPHuuFhAotSspRKj1AqxF1GH6obaA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(5023799004)(6133799003)(22082099003)(18002099003)(261021123027099003)(260925022911599003)(10067099003)(260925021911599003)(260925021311599003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?de0aJgTmFI4eHCeKVgFXzZtSBEGF7ArwWjVQzekLB0jetVrjeusYr8KdsJk5?=
 =?us-ascii?Q?ueX+dPsTN5ckZEvdppSYR6XZmATMF2cLKIt+p+BtQ7FfXMT5O9xXCIWsIfVs?=
 =?us-ascii?Q?TCgVqq/S+r+2EB4s7SXKp2pA+LRxpfLIA4Tr2mA+tnBaZOwzFxcSQIFMs3Eh?=
 =?us-ascii?Q?Yfran6WmFyET8GzjJSpt8m3Ifa3YqON51b4y+oZNAmRhdtU+aaNpWOeO3NRT?=
 =?us-ascii?Q?mLmbhXnu6+FwfpaJ2ywOQPjrOqbE3aSDvIY5S7RbfxSZf+nwm+qElZSVJuTW?=
 =?us-ascii?Q?p3CEvdmzrblTG54EPQxnlKBIq88M+JdzhUgmgZVF3OG+Z/3ZEulBsjx8NXCL?=
 =?us-ascii?Q?p9eFCSkM/Z+X8J4CJy/Xbpup9zL+H/C6WHXhz7gql8NX/DhghGp3Iux8ewbp?=
 =?us-ascii?Q?MLnwTnhPNNdBEszIviY3w6ZJluCFOoBlQymojVc+vV3p3GXaPMUeTZ1/fXaX?=
 =?us-ascii?Q?SF5GgElEXJuQOoK8wHl0IRk5Jvmjf3iXo9wtpInx4a0WVOqIzIPrVbsbFeYE?=
 =?us-ascii?Q?3sV8jD9tU43vQxCEPj98LKgMATH19iq86H6Pxfao6hgScPNPuaZQcsO99gBT?=
 =?us-ascii?Q?YwyeyYYPFRmhVAaWvevSPRvkHR6l1rK2BEVNEr/AOu+vwm/5FwTOcXNnCcuc?=
 =?us-ascii?Q?dgwsoljFITg8trXG8oRNb5vXCc7rbsSmQNqDoAs8z3HvN/YL3CqKiyJhD5MS?=
 =?us-ascii?Q?xDOtI4GXyxqGTU4CvNle1xuesvbVLlvU7Gkj/XSfW8AKeVGeETEh3tEjGnDF?=
 =?us-ascii?Q?PeJ7FYvSH9CiPLgUJZekOiiNbqQWrmBwtUf6ioEUx8vaSif8SMplFY9anWUG?=
 =?us-ascii?Q?dZdDjhB/1suP5+vCLpiapBhsWoeRvYvZ8CnLAzjjp+LypAPLcWwaWWRW9Irp?=
 =?us-ascii?Q?YYRx+0Ha4p9CNn7oWIcRAsEWrVrDqjUKXVse7/+d6Vbmx+XAG4aDn9sjVAoh?=
 =?us-ascii?Q?pWbD+y+Uvshq79XXaS2Gs+iVhwfvCjl1wWOgyTX8pE4tqAyHLEGu2R9h0YNo?=
 =?us-ascii?Q?Gzg35VEAQr1Oc75vFtvAELGuQPGCZwGTu/rC1DuKAzQ6d3lHxAJYDRi7DyMR?=
 =?us-ascii?Q?lnMoErVMq7Y1KBC7Iwa9pMRN5Afm0AQgxHLnr0O3FbuO9Iv4aQHKxiLgOQsq?=
 =?us-ascii?Q?BE1QNlGWSp/GP5jg6Cbk7Qgjtu3PSThtFxxxq2TT2SA2zE43WPy1RoCuPbl+?=
 =?us-ascii?Q?yMUXJqDosBGeclXfpjxqsx7SrsiC7C2g9ldoIUPaBKmS63fhlaI9rC1cJI1v?=
 =?us-ascii?Q?f3O/5M9+VQ7rBKDS7d4Sjmjzy9Q/iZ7UlS1sbpkMAHBQOLDdvknD9mW8CsRr?=
 =?us-ascii?Q?DukKuprXW9Ffm6xrIyYR/oUp4o/U4LZ6U9iuUwhpPMFkxf78Z9kizX1A0Pqk?=
 =?us-ascii?Q?YuJuNWYTEIYMJ2yN8Ry1BbYxfjettvXQRJbF/K+HcvhcP3Wv7g47yYfqHMxo?=
 =?us-ascii?Q?iJcQiinTQxIh2hpZxrizoiwz8zuGzkIfBNRm+L1WMpWTMrY/rtLlY4Gc5fNA?=
 =?us-ascii?Q?qeB622OgvunlG9l40rUOAIbUqpvG5s6DeToiOCdu26S3TTMZ71qjdhorjdgO?=
 =?us-ascii?Q?tu9R8DL3l2IhzxtGLsVQDCtCTn0W/oPRqXA6zB+TUmgU6uyS1AU7gO3/Uy6K?=
 =?us-ascii?Q?K7Q2gnJJp7lLS0VLV9kK2ugDRyf+N7yttwXxEqNwoW3011TYQ56R61VCch79?=
 =?us-ascii?Q?tybPTxrK6bBUNoCpI5LppZQCWWj1fah55VO74e9Myyte5/ZlAOt6Gsag7a4Z?=
 =?us-ascii?Q?plx0vr3lwg=3D=3D?=
X-Exchange-RoutingPolicyChecked: fmX1LHGh3iHutpDPwE3jwh4SVR7XTQ/mywGbbKah9u9AT9H6dj0uMUoAI4fUifFLf/mQH+ERpePICRzfhqSb4ndj2vs3aLLpqt8lHfB2sBLaRzIRhwx7CHwEChF2fxRjq2pfBKtqBdAljtoc0yJ7OMZVItKXbge5eju1J1fwFmRMSb6mbwLR/xL3aYJSCCV5w6UYvr1m22JQCn0US1b0L0V9j+d7HL3eaaDDEJUUCV7n4OuJcaphxDDbajlHvxJuiPc4QXQzI8FCvHv4y73FhPNlWq8S9HPS5X7JKLcwftagr2EsxJTH1ISZvWwMoLUyLA8VX5aSJ6og0m7L73jvcg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f9f89b2c-b543-45c9-c6d7-08df564563fb
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:40:14.4893 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XcQh5dxhgvmXibteT2L5M58XygvYZS/BXZXISFodcW2YAx/gVbyfXDs1xu/H80QbgAr5jrMAKKphEo3myulupQ==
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some whitelist entries are workarounds, like Wa_14024997852, but unlike
the other tables nothing tracks which ones are active. Track them and
show them in the workarounds debugfs.

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_types.h      |  2 ++
 drivers/gpu/drm/xe/xe_reg_whitelist.c |  7 +++++--
 drivers/gpu/drm/xe/xe_reg_whitelist.h |  2 --
 drivers/gpu/drm/xe/xe_wa.c            | 13 +++++++++++--
 4 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_types.h b/drivers/gpu/drm/xe/xe_gt_types.h
index cc7d6adb6aec..4b566d25eaec 100644
--- a/drivers/gpu/drm/xe/xe_gt_types.h
+++ b/drivers/gpu/drm/xe/xe_gt_types.h
@@ -389,6 +389,8 @@ struct xe_gt {
 		unsigned long *lrc;
 		/** @wa_active.oob: bitmap with active OOB workarounds */
 		unsigned long *oob;
+		/** @wa_active.whitelist: bitmap with active whitelist entries */
+		unsigned long *whitelist;
 		/**
 		 * @wa_active.oob_initialized: mark oob as initialized to help
 		 * detecting misuse of XE_GT_WA() - it can only be called on
diff --git a/drivers/gpu/drm/xe/xe_reg_whitelist.c b/drivers/gpu/drm/xe/xe_reg_whitelist.c
index cab1b578ca0e..f0de1ffb3e59 100644
--- a/drivers/gpu/drm/xe/xe_reg_whitelist.c
+++ b/drivers/gpu/drm/xe/xe_reg_whitelist.c
@@ -43,7 +43,7 @@ static bool match_multi_queue_class(const struct xe_device *xe,
 	return xe_gt_supports_multi_queue(gt, hwe->class);
 }
 
-VISIBLE_IF_KUNIT const struct xe_rtp_table_sr register_whitelist = XE_RTP_TABLE_SR(
+const struct xe_rtp_table_sr register_whitelist = XE_RTP_TABLE_SR(
 	{ XE_RTP_NAME("WaAllowPMDepthAndInvocationCountAccessFromUMD, 1408556865"),
 	  XE_RTP_RULES(GRAPHICS_VERSION_RANGE(1200, 1210), ENGINE_CLASS(RENDER)),
 	  XE_RTP_ACTIONS(WHITELIST(PS_INVOCATION_COUNT,
@@ -212,12 +212,15 @@ static int whitelist_apply_to_hwe(struct xe_hw_engine *hwe, struct xe_reg_sr *in
 void xe_reg_whitelist_process_engine(struct xe_hw_engine *hwe)
 {
 	struct xe_rtp_process_ctx ctx = XE_RTP_PROCESS_CTX_INITIALIZER(hwe);
+	struct xe_rtp_process_ctx oa_ctx = XE_RTP_PROCESS_CTX_INITIALIZER(hwe);
 	int first_oa_slot;
 
+	xe_rtp_process_ctx_enable_active_tracking(&ctx, hwe->gt->wa_active.whitelist,
+						  register_whitelist.n_entries);
 	xe_rtp_process_to_sr(&ctx, &register_whitelist, &hwe->reg_whitelist, false);
 	first_oa_slot = whitelist_apply_to_hwe(hwe, &hwe->reg_whitelist, &hwe->reg_sr, 0);
 
-	xe_rtp_process_to_sr(&ctx, &oa_whitelist, &hwe->oa_whitelist, false);
+	xe_rtp_process_to_sr(&oa_ctx, &oa_whitelist, &hwe->oa_whitelist, false);
 
 	/*
 	 * Save oa nonpriv registers to hwe->oa_sr, from which oa registers are whitelisted
diff --git a/drivers/gpu/drm/xe/xe_reg_whitelist.h b/drivers/gpu/drm/xe/xe_reg_whitelist.h
index c0248063d515..0110d499b9c5 100644
--- a/drivers/gpu/drm/xe/xe_reg_whitelist.h
+++ b/drivers/gpu/drm/xe/xe_reg_whitelist.h
@@ -14,9 +14,7 @@ struct xe_hw_engine;
 struct xe_reg_sr;
 struct xe_reg_sr_entry;
 
-#if IS_ENABLED(CONFIG_DRM_XE_KUNIT_TEST)
 extern const struct xe_rtp_table_sr register_whitelist;
-#endif
 
 void xe_reg_whitelist_process_engine(struct xe_hw_engine *hwe);
 
diff --git a/drivers/gpu/drm/xe/xe_wa.c b/drivers/gpu/drm/xe/xe_wa.c
index 32e7e2ba5a64..ff0d976afcb8 100644
--- a/drivers/gpu/drm/xe/xe_wa.c
+++ b/drivers/gpu/drm/xe/xe_wa.c
@@ -24,6 +24,7 @@
 #include "xe_hw_engine_types.h"
 #include "xe_mmio.h"
 #include "xe_platform_types.h"
+#include "xe_reg_whitelist.h"
 #include "xe_rtp.h"
 #include "xe_sriov.h"
 #include "xe_step.h"
@@ -944,14 +945,15 @@ int xe_wa_device_init(struct xe_device *xe)
 int xe_wa_gt_init(struct xe_gt *gt)
 {
 	struct xe_device *xe = gt_to_xe(gt);
-	size_t n_oob, n_lrc, n_engine, n_gt, total;
+	size_t n_oob, n_lrc, n_engine, n_gt, n_whitelist, total;
 	unsigned long *p;
 
 	n_gt = BITS_TO_LONGS(gt_was.n_entries);
 	n_engine = BITS_TO_LONGS(engine_was.n_entries);
 	n_lrc = BITS_TO_LONGS(lrc_was.n_entries);
 	n_oob = BITS_TO_LONGS(oob_was.n_entries);
-	total = n_gt + n_engine + n_lrc + n_oob;
+	n_whitelist = BITS_TO_LONGS(register_whitelist.n_entries);
+	total = n_gt + n_engine + n_lrc + n_oob + n_whitelist;
 
 	p = drmm_kzalloc(&xe->drm, sizeof(*p) * total, GFP_KERNEL);
 	if (!p)
@@ -964,6 +966,8 @@ int xe_wa_gt_init(struct xe_gt *gt)
 	gt->wa_active.lrc = p;
 	p += n_lrc;
 	gt->wa_active.oob = p;
+	p += n_oob;
+	gt->wa_active.whitelist = p;
 
 	return 0;
 }
@@ -1009,6 +1013,11 @@ int xe_wa_gt_dump(struct xe_gt *gt, struct drm_printer *p)
 	for_each_set_bit(idx, gt->wa_active.oob, oob_was.n_entries)
 		if (oob_was.entries[idx].name)
 			drm_printf_indent(p, 1, "%s\n", oob_was.entries[idx].name);
+
+	drm_puts(p, "\n");
+	drm_printf(p, "Whitelist Workarounds\n");
+	for_each_set_bit(idx, gt->wa_active.whitelist, register_whitelist.n_entries)
+		drm_printf_indent(p, 1, "%s\n", register_whitelist.entries[idx].name);
 	return 0;
 }
 
-- 
2.56.0

