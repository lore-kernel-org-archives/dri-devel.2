Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7536F606A68B
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PK27e1bH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0BBE11273C;
	Wed,  9 Dec 2026 22:40:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F3E4112737;
 Wed,  9 Dec 2026 22:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856029; x=1828392029;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=0wfUj2XQDPvA9M82IsEhlJb8vqREeX+GZumz3JdTE7s=;
 b=PK27e1bHUALnixEL+rmVEjWVZHiyKwNcSK6h0/cNJ3212L2r+fdomI/C
 QZkzfZKirN9sIla5+Q1clOrzTTaqfc2BO6I5qQuQvnXp4YNnzEcrRK8Ij
 vNKrs6nmi9obB6u02glJW2ElSzX88LJg/uZb34oCcDVQo8k3O8XlaPVlC
 43IppjREFLsipg2yhipy7/TYtsK+RquNqB+BFOQ9f3eocV7UvZ36a2Ff1
 l+MCwK17ytKDZqlopWeKi0e6NjSCB6k7hSL5pmq8x7kfscO10Myv+uVZw
 mnzBHGvJb20QZcv/0PPwO9xL2osKas8mlWaolLhUU0hB3JT57e78MakCL g==;
X-CSE-ConnectionGUID: u5RQaTJLSCGf1NNTDBzySA==
X-CSE-MsgGUID: etn9cRtPTBeV6viznfXdHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5761427"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5761427"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:40:21 -0800
X-CSE-ConnectionGUID: HuoulPTbQSWrRoPjo7JQRQ==
X-CSE-MsgGUID: yBcxNRHBQQyjud3E0BVEgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15226364"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:40:21 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:40:19 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:40:19 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.24) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:40:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WqncQtFPZwoQWsRNiwk7N2gu7pjgBGWlNu6AagyvAyvJe1w9OA+jW5OEOyEJPDnNxtLNU2+1F09NDGly8NiTifGTpUmGtGaJUvh87UXh4/TrKU9rqxDFDbpOVeaO/Rq5YlPoDeYTgnqX7zQ2ggJCqskgw6pVsBp+YJWmTyH7794b4ZcRWwk+CSnAYUp0Q06OdMf0DL87zIDv+/1u9H+JxO+t9CQzjnuGOegV2qWEdkRkOLHglyCmBPisAlymiEWB1F29ErAQJF5i2r0qtMGqlAKZdPfI9FQjo7DSu4u2oYp5Tlll+60OWw9OHmXzQl4tIeaDrKxCADiPG66f4E4P3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0wfUj2XQDPvA9M82IsEhlJb8vqREeX+GZumz3JdTE7s=;
 b=I7U3kJrv3AWPZ5FoifNfXehradt0Q50QZ3iVs3hQT9vcNQSFpXPK4Aw2W6M6CFTHCd+bkgkaUIeOqdWRStvKhnnybVA41+eC+IxyHuE7dJoBJGdtljXDdV4hcObY8bHniX8oTJVuZYIJRwGdpAsmYqw4K/loEwGtG/rmNgB56cJMuWTeEJv2VrwXTVOWhWXaW3TP+blTkuQ61TBaRcw2AXAokUQu2GxDekG51O1d7LnIWHGH7c2TUd16IqBOotgXfgIhaKfoJSzB3bBP+RW1AiooA2kLUQjHGn3f1/B69grMD6gAHJiyP9YTXWY0S+w+x8AH9UX2zjdqsStky4Btiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM6PR11MB4595.namprd11.prod.outlook.com (2603:10b6:5:2ac::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Wed, 9 Dec 2026 22:40:17 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:40:17 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, <tapani.palli@intel.com>,
 <lionel.g.landwerlin@intel.com>, <jose.souza@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>
Subject: [PATCH 2/3] drm/xe: Add query for the applied workarounds
Date: Wed,  9 Dec 2026 17:40:07 -0500
Message-ID: <b6933d465869f7d6b6d989dd801eaad7492a7ecb.1796855765.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796855765.git.rodrigo.vivi@intel.com>
References: <cover.1796855765.git.rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0186.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::11) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM6PR11MB4595:EE_
X-MS-Office365-Filtering-Correlation-Id: cb23284e-0e7e-4f75-0d1c-08df564565e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|6133799003|22082099003|18002099003|260925022911599003|10067099003|260925021911599003|260925021311599003|261028144727099003|261026140227099003|261022075727099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: UCjpAlUyT8HNegabp0pasEA10i9W2zpdTIohA3bB8nWNWAxpoeFr2A7vUUVdRP/mxUNfs9tYsU+oVHOM70PeJ+EkT1H5tHmRbqxnHgMz36cIwhnt19UvbFq7EpUpKpycMPwPgWjFgBGWPFv0Sw8ruGNsGwglRKA8xRutpflz77ZHrmEdBZjaKKUd/OHtM4gZTsCAJx+0p4P1N8dOFYKAKuAqdBD1jiLboEhX08m1cEr9DgG4PLDZyIe6y1fgyxy4B2z65M/M8uqnrqtiUdVzRDTetoPkkMz840JBKFPQWrV3n9Yc1vr7Rq0B7TUXw5xSal3d3fHCvAnFbC2JjfTwiNLvraz1fXK/15aQOVHbW3fYTaYMNP+DbnAv+4ZV15ed0L/Bz4HSNf7p2/Y6Yw7zjLVucn67ifxLjMP84XspgzdGBo6LBr0pupKr14NtYPR4ysUHFtaiwmkrHq9iAvjvYfM9NKb8Xlhb+wPXJX0/yQQjFfWvTBjxBiXQ4j6KCVKrC5iNQpGqhRhQgi6Jm2uINMT/WIN/VD9WSkoaF+xTZ12+eVRAIpNVJLSCvnAv2K2r9fz88pn4Q801iplqsOdfKg1GQMKUP6rZc0NUbxT7hfZEadG3/7wm0qJiQPfcuYUl
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(260925022911599003)(10067099003)(260925021911599003)(260925021311599003)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sp7vO+gcF7+onl/gkM/5rS2tv9sfslqS7Sy8Gxc/iF8s7JZQIR7El1zfH8Iy?=
 =?us-ascii?Q?GqUXMFU4hQ7j4HBPbdmvTe60nf9kklSEkxFh+/qIl/zoQPDFpvmzX/AilpuQ?=
 =?us-ascii?Q?GXPaLCEf+BEk6Olci8gRBas/0hligFZ/FiTBw819FFr9YUkQQGlGEixPekC0?=
 =?us-ascii?Q?rsDvh7J9bv8DAU67x0f6nJn5EUlROsoPLCn6TljElT/2hr/E/NLKBGaa+Orc?=
 =?us-ascii?Q?SMsNxg9M4IYCsaYgME+qGurFGeuxmFJgRxCrlq8BXQXfeUH12RIi0FK212kB?=
 =?us-ascii?Q?nne6piP1ZlMOQBUlljnsyoTne9Ncdz65lElVEKdC25qZZGy/TgOTdqJJFBnn?=
 =?us-ascii?Q?6PeyFzpaiFFAqZGaDe6jMHwk1ty+wQhnFQTomOvj0KR4XQSSjxZ712YSRFe0?=
 =?us-ascii?Q?87L6Fwg6byjmhzHeonB6iG+R5lKrHbZRgLlLS/ZUgpP5wBdTMwxTJrREYgyA?=
 =?us-ascii?Q?mOOfJkdmA36UW1yY7TDHSY4B6r5iNuvEOaO4ntAYOuJv6oDJaayM0SAchEdO?=
 =?us-ascii?Q?tb7Y0sIk+3J3/7Lq5p8E2oeNR1TUrQQImDH1gJS1AJ01MJOnVO+afrjW9m6x?=
 =?us-ascii?Q?upDsWOFCYwvdsCojKvyszlOF4T9spd0/Y+XIN0XCNJRpR2VlVSm9eb5qNqa0?=
 =?us-ascii?Q?lhiYu1/WLA0+nVjS67U+vmPDLhjJOsqhTP+E/xWjeyQbUMPG9m60d3nOiRpG?=
 =?us-ascii?Q?jcGRq/knDcubD7jlnoJZPY//6sS903H/TMfXS4aC0RH42q7/odOoe811eczd?=
 =?us-ascii?Q?+qBy2ydwOiij/m953c49lQqObCxUdF2j6mGANO/y9hliV2DX36EjEN3BBh08?=
 =?us-ascii?Q?YYNcVfPY1yG6DNDFXXubK7GTfdYNmpwwYRCYy/eUQ5d191IIPO04VzxFY9vv?=
 =?us-ascii?Q?F0PV3DufVgUrYvTrEcP5Y0OFClGENzjx9RLO8kg4LURyTa91q3Xo5XMkdIyw?=
 =?us-ascii?Q?qjKnEXZLGZVKfoB4ds6xCtIR279AvP14JXmxoxMWswnDGGb0ar0q11+ffeTq?=
 =?us-ascii?Q?QsnDQx7AYTr++G4hJZpPr2jnH5u/q86Z5HjWOJ5BZX+i12DsbD6HL95WjAQo?=
 =?us-ascii?Q?vkeaEpMpKDNC+P/Z5DOOZGGgOiNujSgQSaTZyzyBmvOG4qrRzA+MRdoGvgGF?=
 =?us-ascii?Q?ETGN+l2RYRMtFwaLf1GUw/p1GssZ1mPTRuUZulYsiCKHqSa/SfOPLxtV/SFJ?=
 =?us-ascii?Q?Tm/Vr1G54Bx3gSFnAlLtL4reCnfXkWds1C841AVyTfgN6VUkGHGW4hMAWU3h?=
 =?us-ascii?Q?ozGQ0VgmM1EkdDDlAdXL6beZNtv6FK7f9Y1oeUYiJMoGgqHnHmCkh6QYRYyT?=
 =?us-ascii?Q?toRuX6kgMfHtBzNT9+5ThdMygUote1N7/qc9PRZwmL/G8ZHiIgEPMFlAhOx7?=
 =?us-ascii?Q?EYmezm0QYscDPqR5eFHOFph4kIDtoFoOSF2/pmKnUsX8Kju1h4WadoL4nTzf?=
 =?us-ascii?Q?wJy/XEzT2xLh6mzGzRB3KCoyfWsu2WMyAzLvHvA2dL80XIH9Y/yty3Bh8czs?=
 =?us-ascii?Q?dH3MPY6QS9ln9PRGpOKDb0PSpqe6tdhFY0/pZVLxVGDJtkpeTsWg1NOaml9e?=
 =?us-ascii?Q?TzJ9iquMhliyBdntj+VkaZ5tLPKsUSo/ipVlHMzq2cgDK6u4eY1JA4yccS3u?=
 =?us-ascii?Q?VIMJdhI7YRaBDShUOFJNcuE6khyrv6wApKhq6vXB/R095pjczSmQYuQhKPwb?=
 =?us-ascii?Q?KlD2O6M6ZNHZwWZCc/UOma54HiGSpnY2QFPn1Yg4RZw9ILrQZqlWtfaI0Azo?=
 =?us-ascii?Q?Y3tWbKhF9Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: QAOexe7gfhHFMDTSA9LIvvgNsKs00lJ5pSoJd8gGMPCGzaar3C1n2YBvejDgor8inQFl4GtnhIWyLR4Gb7uCV78MilO4EBkl02Frnoch6u+B/wnsSDduDGsUh1qnMP4QLnj2F54MbUv5Q/UIWSy6gCC585khteYuagNm1iZdIQ0uauy6t4Hhq4FRVAqFgMNY2pSzsV/JhX42vT80dcJz3ZFYRphP9S9EJisGidoDOou5BLoqdrrTv3xx2Ae5jQ8nZ4H1J2FugrI2NmIN6ymSAW0UFWSV45QRQBVk9sZzSR0tHJPq4O3rZszWFLb4383bB/6Cz4R0zMdB1l39g2cwig==
X-MS-Exchange-CrossTenant-Network-Message-Id: cb23284e-0e7e-4f75-0d1c-08df564565e7
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:40:17.5430 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PbixoSzEeu26xuAvpTJJFgUy3WbqrciQplXKifnK+/OUXzFDY+N+HqMAqI7uF268zeP9AK5xOIthm9aSKdGadw==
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

Some workarounds need both the kernel and userspace. Userspace can't
tell if the running kernel has its part, so it either assumes it or
guesses from the kernel version.

Add DRM_XE_DEVICE_QUERY_WORKAROUNDS with the workarounds applied on the
device, taken once at probe from the workaround names. Each entry has
flags telling who applies it, so the ones done by firmware can be added
later.

Mesa MR: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47281
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_device.c       |  4 ++
 drivers/gpu/drm/xe/xe_device_types.h |  6 ++
 drivers/gpu/drm/xe/xe_query.c        | 34 +++++++++++
 drivers/gpu/drm/xe/xe_wa.c           | 84 ++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_wa.h           |  1 +
 include/uapi/drm/xe_drm.h            | 45 +++++++++++++++
 6 files changed, 174 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index d1a6ed2d1500..0995eabcb652 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -1053,6 +1053,10 @@ int xe_device_probe(struct xe_device *xe)
 	    XE_GT_WA(xe->tiles->media_gt, 15015404425_disable))
 		XE_DEVICE_WA_DISABLE(xe, 15015404425);
 
+	err = xe_wa_init_ids(xe);
+	if (err)
+		return err;
+
 	err = xe_devcoredump_init(xe);
 	if (err)
 		return err;
diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
index b1674a9e6c8c..dd36e5eec1f8 100644
--- a/drivers/gpu/drm/xe/xe_device_types.h
+++ b/drivers/gpu/drm/xe/xe_device_types.h
@@ -265,6 +265,12 @@ struct xe_device {
 		 * Device OOB WAs have been processed.
 		 */
 		bool oob_initialized;
+
+		/** @wa_active.ids: sorted IDs of all the active workarounds */
+		u64 *ids;
+
+		/** @wa_active.num_ids: number of entries in @wa_active.ids */
+		unsigned int num_ids;
 	} wa_active;
 
 	/** @device_uid: unique 64-bit GPU SOC identifier */
diff --git a/drivers/gpu/drm/xe/xe_query.c b/drivers/gpu/drm/xe/xe_query.c
index 727ccf2b4d22..2a17a5292635 100644
--- a/drivers/gpu/drm/xe/xe_query.c
+++ b/drivers/gpu/drm/xe/xe_query.c
@@ -788,6 +788,39 @@ static int query_eu_stall(struct xe_device *xe,
 	return ret ? -EFAULT : 0;
 }
 
+static int query_workarounds(struct xe_device *xe,
+			     struct drm_xe_device_query *query)
+{
+	struct drm_xe_query_workarounds __user *query_ptr =
+		u64_to_user_ptr(query->data);
+	struct drm_xe_query_workarounds *was;
+	unsigned int i, n = xe->wa_active.num_ids;
+	size_t size = struct_size(was, workarounds, n);
+	int ret;
+
+	if (query->size == 0) {
+		query->size = size;
+		return 0;
+	} else if (XE_IOCTL_DBG(xe, query->size != size)) {
+		return -EINVAL;
+	}
+
+	was = kzalloc(size, GFP_KERNEL);
+	if (!was)
+		return -ENOMEM;
+
+	was->num_workarounds = n;
+	for (i = 0; i < n; i++) {
+		was->workarounds[i].id = xe->wa_active.ids[i];
+		was->workarounds[i].flags = DRM_XE_WORKAROUND_FLAG_KMD;
+	}
+
+	ret = copy_to_user(query_ptr, was, size);
+	kfree(was);
+
+	return ret ? -EFAULT : 0;
+}
+
 static int (* const xe_query_funcs[])(struct xe_device *xe,
 				      struct drm_xe_device_query *query) = {
 	query_engines,
@@ -801,6 +834,7 @@ static int (* const xe_query_funcs[])(struct xe_device *xe,
 	query_oa_units,
 	query_pxp_status,
 	query_eu_stall,
+	query_workarounds,
 };
 
 int xe_query_ioctl(struct drm_device *dev, void *data, struct drm_file *file)
diff --git a/drivers/gpu/drm/xe/xe_wa.c b/drivers/gpu/drm/xe/xe_wa.c
index ff0d976afcb8..cf55ce8fc52b 100644
--- a/drivers/gpu/drm/xe/xe_wa.c
+++ b/drivers/gpu/drm/xe/xe_wa.c
@@ -9,6 +9,7 @@
 #include <kunit/visibility.h>
 #include <linux/compiler_types.h>
 #include <linux/error-injection.h>
+#include <linux/sort.h>
 
 #include <generated/xe_device_wa_oob.h>
 #include <generated/xe_wa_oob.h>
@@ -18,6 +19,7 @@
 #include "regs/xe_guc_regs.h"
 #include "regs/xe_mert_regs.h"
 #include "regs/xe_regs.h"
+#include "xe_device.h"
 #include "xe_device_types.h"
 #include "xe_force_wake.h"
 #include "xe_gt_types.h"
@@ -1021,6 +1023,88 @@ int xe_wa_gt_dump(struct xe_gt *gt, struct drm_printer *p)
 	return 0;
 }
 
+static size_t add_ids(u64 *ids, size_t n, const char *name)
+{
+	u64 id;
+	int len;
+
+	for (; name && *name; name += strcspn(name, ",")) {
+		name += strspn(name, ", ");
+		if (sscanf(name, "%llu%n", &id, &len) != 1 ||
+		    (name[len] && name[len] != ','))
+			continue;
+		if (ids)
+			ids[n] = id;
+		n++;
+	}
+
+	return n;
+}
+
+static int cmp_ids(const void *a, const void *b)
+{
+	return cmp_int(*(const u64 *)a, *(const u64 *)b);
+}
+
+static size_t collect_ids(struct xe_device *xe, u64 *ids)
+{
+	struct xe_gt *gt;
+	size_t idx, n = 0;
+	u8 id;
+
+	for_each_set_bit(idx, xe->wa_active.oob, device_oob_was.n_entries)
+		n = add_ids(ids, n, device_oob_was.entries[idx].name);
+
+	for_each_gt(gt, xe, id) {
+		for_each_set_bit(idx, gt->wa_active.gt, gt_was.n_entries)
+			n = add_ids(ids, n, gt_was.entries[idx].name);
+		for_each_set_bit(idx, gt->wa_active.engine, engine_was.n_entries)
+			n = add_ids(ids, n, engine_was.entries[idx].name);
+		for_each_set_bit(idx, gt->wa_active.lrc, lrc_was.n_entries)
+			n = add_ids(ids, n, lrc_was.entries[idx].name);
+		for_each_set_bit(idx, gt->wa_active.oob, oob_was.n_entries)
+			n = add_ids(ids, n, oob_was.entries[idx].name);
+		for_each_set_bit(idx, gt->wa_active.whitelist, register_whitelist.n_entries)
+			n = add_ids(ids, n, register_whitelist.entries[idx].name);
+	}
+
+	return n;
+}
+
+/**
+ * xe_wa_init_ids() - Store the IDs of the workarounds active on the device
+ * @xe: the &xe_device
+ *
+ * The IDs are taken from the workaround names, skipping names without one,
+ * and stored sorted and without duplicates. Call it once all the workaround
+ * tables are processed.
+ *
+ * Return: 0 on success, negative error code otherwise.
+ */
+int xe_wa_init_ids(struct xe_device *xe)
+{
+	size_t i, j, n = collect_ids(xe, NULL);
+	u64 *ids;
+
+	if (!n)
+		return 0;
+
+	ids = drmm_kmalloc_array(&xe->drm, n, sizeof(*ids), GFP_KERNEL);
+	if (!ids)
+		return -ENOMEM;
+
+	collect_ids(xe, ids);
+	sort(ids, n, sizeof(*ids), cmp_ids, NULL);
+	for (i = 1, j = 1; i < n; i++)
+		if (ids[i] != ids[j - 1])
+			ids[j++] = ids[i];
+
+	xe->wa_active.ids = ids;
+	xe->wa_active.num_ids = j;
+
+	return 0;
+}
+
 /*
  * Apply tile (non-GT, non-display) workarounds.  Think very carefully before
  * adding anything to this function; most workarounds should be implemented
diff --git a/drivers/gpu/drm/xe/xe_wa.h b/drivers/gpu/drm/xe/xe_wa.h
index f4da2b271396..1ab96c69cf72 100644
--- a/drivers/gpu/drm/xe/xe_wa.h
+++ b/drivers/gpu/drm/xe/xe_wa.h
@@ -24,6 +24,7 @@ void xe_wa_process_lrc(struct xe_hw_engine *hwe);
 void xe_wa_apply_tile_workarounds(struct xe_tile *tile);
 void xe_wa_device_dump(struct xe_device *xe, struct drm_printer *p);
 int xe_wa_gt_dump(struct xe_gt *gt, struct drm_printer *p);
+int xe_wa_init_ids(struct xe_device *xe);
 
 #if IS_ENABLED(CONFIG_DRM_XE_KUNIT_TEST)
 extern const struct xe_rtp_table_sr gt_was;
diff --git a/include/uapi/drm/xe_drm.h b/include/uapi/drm/xe_drm.h
index 578f0c1eb43e..1eab7f5e2cc7 100644
--- a/include/uapi/drm/xe_drm.h
+++ b/include/uapi/drm/xe_drm.h
@@ -710,6 +710,7 @@ struct drm_xe_query_pxp_status {
  *  - %DRM_XE_DEVICE_QUERY_OA_UNITS
  *  - %DRM_XE_DEVICE_QUERY_PXP_STATUS
  *  - %DRM_XE_DEVICE_QUERY_EU_STALL
+ *  - %DRM_XE_DEVICE_QUERY_WORKAROUNDS
  *
  * If size is set to 0, the driver fills it with the required size for
  * the requested type of data to query. If size is equal to the required
@@ -764,6 +765,7 @@ struct drm_xe_device_query {
 #define DRM_XE_DEVICE_QUERY_OA_UNITS		8
 #define DRM_XE_DEVICE_QUERY_PXP_STATUS		9
 #define DRM_XE_DEVICE_QUERY_EU_STALL		10
+#define DRM_XE_DEVICE_QUERY_WORKAROUNDS		11
 	/** @query: The type of data to query */
 	__u32 query;
 
@@ -2182,6 +2184,49 @@ struct drm_xe_query_eu_stall {
 	__u64 sampling_rates[];
 };
 
+/**
+ * struct drm_xe_workaround - A workaround applied on the device
+ */
+struct drm_xe_workaround {
+	/** @id: hardware workaround number */
+	__u64 id;
+
+	/**
+	 * @flags: who applies the workaround. More flags may be added for
+	 * other agents, like the firmware.
+	 *
+	 *  - %DRM_XE_WORKAROUND_FLAG_KMD - the kernel driver applies it
+	 */
+	__u32 flags;
+#define DRM_XE_WORKAROUND_FLAG_KMD	(1 << 0)
+
+	/** @pad: MBZ */
+	__u32 pad;
+};
+
+/**
+ * struct drm_xe_query_workarounds - List of workarounds applied on the device
+ *
+ * If a query is made with a struct drm_xe_device_query where .query
+ * is equal to %DRM_XE_DEVICE_QUERY_WORKAROUNDS, then the reply uses
+ * struct drm_xe_query_workarounds in .data.
+ *
+ * Some workarounds are split between the kernel and userspace. This lists
+ * the workarounds applied below userspace and who applies each of them.
+ *
+ * On a SR-IOV VF, the workarounds applied by the PF driver are not listed.
+ */
+struct drm_xe_query_workarounds {
+	/** @num_workarounds: number of entries in @workarounds */
+	__u32 num_workarounds;
+
+	/** @pad: MBZ */
+	__u32 pad;
+
+	/** @workarounds: the workarounds, in ascending order of id */
+	struct drm_xe_workaround workarounds[];
+};
+
 /**
  * struct drm_xe_madvise - Input of &DRM_IOCTL_XE_MADVISE
  *
-- 
2.56.0

