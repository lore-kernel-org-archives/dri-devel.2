Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE51D606A690
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NMo61MBR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1069D10EDC4;
	Thu, 10 Dec 2026 19:59:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C01C9112E41;
 Thu, 10 Dec 2026 19:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796932792; x=1828468792;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=UcTRSCrlP9m5Hp7qhquHA5MoDy8tCn4Iat/DWkRrQsg=;
 b=NMo61MBRYNwTpqKZ8oxiRreNxK4xzK0d9zAQa5U140xRA9ZHuGQRtpl5
 7NmiuSGyLbHkfMQMt4zNf+qtjQkPqjsPa08AYCi6UT+LXRLdZ6UcVc1iT
 TZn8TisoPTvWAtu0hxScF8le97SxlAv4GDkWxImSbvwf5VyaTR8QiHzeC
 NZFaV+t3LNbAeDaktSga2sBoMhaMkr7vUb6dAv7l6c8DJhCBpd17S90US
 r+iwFEDLRjHLZMYv13/MUlaOdwKVh9E/qyAJWm3w8SFeB6mZd1YV3wunK
 m67kO2Gh2cfxZLtjy3mF0wbwxrLd6B+0ErZxw0+uWGM1UD2Ex8UkA1LL0 g==;
X-CSE-ConnectionGUID: CU3Khj0ARBeHPhukKRLAEQ==
X-CSE-MsgGUID: 2vkXhrnWRI6TrCZAKhpOsg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5823189"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5823189"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 11:59:51 -0800
X-CSE-ConnectionGUID: jLvbiZWBTgyt/feaGHmFVQ==
X-CSE-MsgGUID: 1LrnJA2iQWyFO4svY0FyXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16083215"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 11:59:52 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 11:59:50 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 11:59:50 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.42) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 11:59:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mXees+VYpuUtQ+osocuDrayQFzDHJT16OMcH5u37f75ZF0oR81G20ka109ViHjMH+pXMlBDLmav8mgqgyEy24RPhSgU/H+iwvdFa0E5dyNawmWOAZvT5u3G9D31XZmj1PnqokQW8jJiiXTPexmzRf9PlG+Z7Eb6xRqjYT9ArHZs7ElufEyL4FI06g/DOOllD0StOlS/5y1aSz2SATXIAyjVIfgEU3dF32pv2/N7wAhAfo0mh5UCSR/FnqV9733D6c7vgpWd6itTMYllxY/Fb5RGrQDnfSH1xm6jEQNlpicwoMLjcRxpMczPvsGSd+QDh+vo6Ei0NPWKoVP2PKa5OyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UcTRSCrlP9m5Hp7qhquHA5MoDy8tCn4Iat/DWkRrQsg=;
 b=jZd1YVrAjd1lHYI8DkGFdQWK9FAwYIyM6borKqypnXs4OwbgjxI1bYalCGgSDTqdaR4vv0JjdT6D2lXkZfQsYdimarlCLNyyHsynTveWyiHrVb3+OY1kWfnYbz1E5lhDd28htr7q8DxD5zb8zt5MjQUR4zi7vCq//04Bi6VtEIO+s/vs58YCzow+B1oKM4vlJR9FH0MfeGQ2cRtEGPay02WMrgc4gFmSfJe/lQ3Hq318m8Ndo4ACvA7PKpwJjrd5Y5fvdVIVQq3je/8ksmVseidak4UNYG0DDoCRfkuUapacujTsk3k4KU6tWU0BZOLmZyHH1Frd8KEDqRalbUi4Vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CY5PR11MB6211.namprd11.prod.outlook.com (2603:10b6:930:25::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Thu, 10 Dec 2026 19:59:48 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 19:59:47 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, Tvrtko Ursulin <tursulin@ursulin.net>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, Matthew Brost
 <matthew.brost@intel.com>, Daniele Ceraolo Spurio
 <daniele.ceraolospurio@intel.com>, Andi Shyti <andi.shyti@kernel.org>, "Ian
 Romanick" <ian.d.romanick@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 2/3] drm/i915/gt: Record request start time in the initial
 breadcrumb
Date: Thu, 10 Dec 2026 14:59:39 -0500
Message-ID: <20261210195937.1486041-7-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
References: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR07CA0074.namprd07.prod.outlook.com
 (2603:10b6:a03:60::28) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CY5PR11MB6211:EE_
X-MS-Office365-Filtering-Correlation-Id: 630fc645-1ec8-4be1-5b87-08df56f82481
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|11063799006|6133799003|22082099003|18002099003|10067099003|56012099006|261021123027099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 7go8Q/gjU2LMyw2LSIhctopFjCEZJbS5rVZlsbqKpq5AJcHwArj1PfIWFr+1ARBS2tzJHJ2sxfJJN01+0bIxvkYHVgbbGuFZJ/lfTXXEJhBcmCy8ZgEsH7wIUXcM2v973zvbUbTWjqLaAKYKZVG6RmPgryhKWk54oTzNd01vUkKEm/heD7uZmCio/RSh8x2dJz2hZUZ59uljXLr1JgirJ+GrTqSwxIKc6/ZBS5ffp7M8zDohzdLHF+CUojaTPnza9qWueumHLcNvJ20xjgYW9am7D7nH9C2RC/SMKNcWIoLYl5Vr9aYgoqnBiG1ECSPExrfi3W44MFq1x1ZWJmPw194mp6pIgsWLURr5jnJh0C5uoCdlKYgKL6WJOyllT6HmWwK5XC4fwc3cjwCO7/yTl+rp/f/nC7ZFejme5ML6mnx5vzuLONN0NG82NkixPpvBJmBerUOsfr21GOmvNK2oWDP2wi4P+6hfygJ60YTcLeipyYH8jIZ9NY6kIUANx4vNmW+43vX1Lo7/jZ23wUKvT8UEk52jr2mjr8tAWFVoh/Tv7a5Amo/jly8jIRTEh9ZmE0pwFVfFIsSPYl4RPEaFUnIrfRb71tIE80qp7oopuMQAnPpYiUgyAxqFc9EkOlsQcAsjr7Z6Lv0ykt+Hl9IKNoqyTrYo4XvqhcshxL8T9FQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3YFAY2PkrEZkpdcyiNx8NQ2eIM/bXSBokQlLeWRpEz/Kn590N/nk2StQ3RL6?=
 =?us-ascii?Q?qGpzVlJthwRObDgwZlDCt6E4Mgl9vBjiri6ZMZpgA4RV9V/DoDLqWvU6FRuI?=
 =?us-ascii?Q?LRv7Mzv1tskWT0w89yq3jIYVETTNcFTjmfSN0++nJ3r0DNlESN9eyuukkzlz?=
 =?us-ascii?Q?McJ5WS2e+BCUnboOdq8n5FFsdKAO6m+IhSffDUbs5IOPyjN5ozQelep3EapY?=
 =?us-ascii?Q?TFtr2WL4TbLfwdk53bgw6ZCiIYgf+c/0xW4e6o9VFjI+mNtWc/XEoCVNP9qa?=
 =?us-ascii?Q?D7fRWVZP9n/HaSE8L9Rw5qTNde7ORCNRNXklH0Z93IS9sEjkDO/ar0QEh2uT?=
 =?us-ascii?Q?M5bNdx1b1c+In3dKvrAapy2g6PhkpzkmYNmduLm34nW5z6ybG9lUXscaP7dd?=
 =?us-ascii?Q?sWhX1n0dOiD78KL24Ei8T9VgTC8xhZzjAocB474yId8ftdU3AiLGelFrv1iv?=
 =?us-ascii?Q?FdB5NQ2Q7woOschWkpYDWmIqsE9N5xnugK20GXPxQx2myLjkeEQXsDP3yl5h?=
 =?us-ascii?Q?HugHUHlVgQT4hwwJXYtbYk1n+76yh4KmSMZOZAzo6ZVb3pTwj5B3vykDlrgP?=
 =?us-ascii?Q?GjYJNR8BR5PuNRcnKuXumE1dfF+HOh9+Ng+puhdsSLPTeIBlcemJiBXrWxlU?=
 =?us-ascii?Q?nkbihy9wvwn7/F+ksV5FjA4p+Aqk2ZbIK4Uiwm2jJe8KGXM+xd2LKTnh+G0r?=
 =?us-ascii?Q?frKqOBvRk68u9SYb2KeVSU/Fa1BFuiSODwRnGZmCUVK/95UZwkDywA0o0lig?=
 =?us-ascii?Q?SGBmrcdyNsbZHB5whFVghnmr1QXFZSvOztiOLxTD4QZs3kowufRkQhydNd9H?=
 =?us-ascii?Q?BaR4lBYdzHqdJd1q/4G9bv2bREBEjnCv8r/uy0Sl1fkO+aQT1BiH3g4bUvpF?=
 =?us-ascii?Q?gmKqUsDRcR5UGmgVmfgzCitgx4eTDyLnqlRuxGOEqnCW8aP59DK5OW7lDh1H?=
 =?us-ascii?Q?3FCO596oMqEmOuluK++YNHbbuJ+w96LmApfAhBIOH3WeOk1DA0t/cD18y6h6?=
 =?us-ascii?Q?RlGLgaHDJ4esA5tt1ri9GsmPAirWxV05T3l/M4Mt6qYqNYCkhxlGKLEnaaGr?=
 =?us-ascii?Q?mbXgP5TXIN43bX7JWu+Z3M/pIt/zdiTw01FwIfWHzxS8bLW/qeI58UFfdvqk?=
 =?us-ascii?Q?lO2lqlgrkjgVlVt/8dRs16qko6Y0SyKstSLIARYdnAdhCpFxY1oxivDK7o4v?=
 =?us-ascii?Q?4/jSA3AmSTzjvYQTyKCea+eQ/E2Hc14zPMfyS1+AyWp80EphD00l1OGHIKUR?=
 =?us-ascii?Q?PSD3HF6VwYm/AkYonAuVbF/kEXitxCXKjsWHsfUwK1/WqA2FtTzVd9gjdJc4?=
 =?us-ascii?Q?JqWXnnxI0vQn8dyEqSCzbktWrQdqabB7BBQxeasMx7a8p/Ywg/QBKEtnWwps?=
 =?us-ascii?Q?G4UYZMacq8W/C40Yi6PBPQG15qjnn8aubjiRhXvTnUkkxzIt/iv/2tLO6QkF?=
 =?us-ascii?Q?HwVV8cblhdQY6K6Sk1LDMvQdY4uH9PLEylcvx+IktycOHVs3nm5GnVESQBdy?=
 =?us-ascii?Q?YXnJoq8SM37eX7T5WyAaDgRwFUG6uaihxOtMSPuXt/ozB0rqlvX1eT7yLlJC?=
 =?us-ascii?Q?zXdxXAJUaWff9kL72/qKoDt3t8kKf5nUbFullXz0hdCBf4P5Ote42sV84/To?=
 =?us-ascii?Q?FKzHO1wjDHf9j7GxGF389XLySksWrdLHXYWbSY/s8bRyF0htfzPI6FxVlH+N?=
 =?us-ascii?Q?oS+Xrq1g3uydafPyQPDr/4nkKS96lEDgt5REovE7+fKeHK2hXxdNKU2cv+0W?=
 =?us-ascii?Q?zFrie6bJDQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: erMORusYhia0ikICPe/ny8R71bwTWy84elqStJUqk49Tkp6zqT7AhM7oQUhaeLxfwb7o+xrf0LeDjSOCL/JwlPN6pqycD6rXcSs+WHd7bpU+SZMDEt72jibWAVzqcwCGFqhMAOWaa8H1pUcFCPLkjmlwCnpBciFwf01jGPURXZriOvg2QMVOxbVn+fhpTtt51B/TfQjwz31oIfxJkXWjSo8k9yOjBCUpurk/Cqp7w9+rcUC9ILnZMqljb/uYpGYZj5xlMq71PRCYkT0FbX0WNJ5INhRdb30iyax3TKQ6thsPBwrCNraFBG87XGWiUtjwhA0myfN3AA4KZZNLgvkqAw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 630fc645-1ec8-4be1-5b87-08df56f82481
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:59:47.6816 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5cpjXB3Z45JEM8mYXdnUbVQkG8UqHx/GJkuK6PJvR4wgjcpm84KGxGlORd9KQOQUxZYNiT3L/Kdk0qXZwZpUbg==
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

Store RING_TIMESTAMP in the unused second dword of the request's HWSP
slot when it starts. The request watchdog will use it.

Gen11+ and watchdog contexts only.

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/i915/gt/gen8_engine_cs.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/gt/gen8_engine_cs.c b/drivers/gpu/drm/i915/gt/gen8_engine_cs.c
index 071c1cc45257..2af6eb0f2cc8 100644
--- a/drivers/gpu/drm/i915/gt/gen8_engine_cs.c
+++ b/drivers/gpu/drm/i915/gt/gen8_engine_cs.c
@@ -435,16 +435,28 @@ static u32 hwsp_offset(const struct i915_request *rq)
 
 int gen8_emit_init_breadcrumb(struct i915_request *rq)
 {
+	bool start_ts = GRAPHICS_VER(rq->i915) >= 11 &&
+			rq->context->watchdog.timeout_us;
 	u32 *cs;
 
 	GEM_BUG_ON(i915_request_has_initial_breadcrumb(rq));
 	if (!i915_request_timeline(rq)->has_initial_breadcrumb)
 		return 0;
 
-	cs = intel_ring_begin(rq, 6);
+	cs = intel_ring_begin(rq, start_ts ? 10 : 6);
 	if (IS_ERR(cs))
 		return PTR_ERR(cs);
 
+	/* Start time for the request watchdog */
+	if (start_ts) {
+		*cs++ = MI_STORE_REGISTER_MEM_GEN8 |
+			MI_SRM_LRM_GLOBAL_GTT |
+			MI_LRI_LRM_CS_MMIO;
+		*cs++ = i915_mmio_reg_offset(RING_TIMESTAMP(0));
+		*cs++ = hwsp_offset(rq) + sizeof(u32);
+		*cs++ = 0;
+	}
+
 	*cs++ = MI_STORE_DWORD_IMM_GEN4 | MI_USE_GGTT;
 	*cs++ = hwsp_offset(rq);
 	*cs++ = 0;
-- 
2.56.0

