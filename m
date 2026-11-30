Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7581606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KO0VJofq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 436D910F30F;
	Mon, 30 Nov 2026 17:53:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E83F10F30B;
 Mon, 30 Nov 2026 17:53:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796061208; x=1827597208;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=CEWlw4WQGHeNAVqls8uzo+b078WXSabBzBraLEWQcWI=;
 b=KO0VJofqLtY7PhDbanb1ObUyYN+TMfk190qS1fFe9PtvWM58CqynB4Ak
 GbFSWjCf6I+73vFoDY8D5WSBSjyc6pGqIneBGFXcf0ME+FOX77JsE9EV7
 Erg6hSY8/V9WfNQuS2TX+F2iIS8jxRKtB7Y+Mf+aAN11gD4d77B4O0ULk
 V2Ar8nixSGagtMgb4WJoKnph6KngeHZ7GsOl3lTPP/fQqio5YNB+njUnx
 nnB01xKtUXHZXprA4KwDYruc/Apl1nfDLKNezs+xPGwNtiHXnSUsgSov1
 2bHJxIxf+6SnlJ+L2slUn7jT7crd4duClUasGbGZQpkZ4SwIPF3EGxXvY g==;
X-CSE-ConnectionGUID: f5yfNP+aQTiFCwANmn4stg==
X-CSE-MsgGUID: w54b+/dYTLOktILmnfoYDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4968185"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4968185"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:53:15 -0800
X-CSE-ConnectionGUID: ErIgAYznTgKHrzfklJtK9Q==
X-CSE-MsgGUID: WMvJNGTmSI+Ed0S/PX7a0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="12838414"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:53:14 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:53:13 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 09:53:13 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.10) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:53:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nEGWV5Xs9awRJZFDFsNVdpIG/czxukQNrhYkiSLEV5YZ46knXZbAmbQL9rnUt4YM/ZqLJ5ZlVkLU8ihlvy7n6X2EXCUq89OJ5QB/tuHtYDuLk6mAVIbBrSL48YmaMQTCJJHepYbmXy2remlaSepORLLGCRi5lihaiioUASuJZRu7nlnl2MnPnK2DR2zxKoXjBihvsY9flP+s0rdxAHNhnVlVRBOL1+MBIOfRCEpLpcKu00fjaXb5HFOviINA2cHPA0uqvm53cMJWOX+vYIlqVHwhaKqQek0MkK5z2/fLm2XMZ2yIiZg9FQIYohr0je+tSoWMZleZCJOla+kQzSsUDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CEWlw4WQGHeNAVqls8uzo+b078WXSabBzBraLEWQcWI=;
 b=TYQjOuDHS3FepVKHUVFDV1yCXhPhb0emzoVFIdk20RrcSVL6zlmuiOH19PI51HGYKf2EeR6k599P3f5KL+A9uz9XHI9rZKapRrJ824oVp2O1yZbMb/p1o00AEXG81JFBpZnDg+QBMRd/jg9Wqmv7M2z21xLukxRXmG9zEQJ9j5jlc38TYI5CywlF9/GlY/FhBiPCTTA+cGUh/jW5liflf51s8AWBbLrPwv3Zu3Wwe5NrMrVJE9nn+KroRiULkpvLOjpgyGGNafWQmThnUFBZwzFx8JrfamLirW2rbDc0hDXDn8IcerlBSAeZcmTm4arSEqIagUQnWnX1Mmm1egOQzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ1PR11MB6082.namprd11.prod.outlook.com (2603:10b6:a03:48b::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 17:53:10 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 17:53:10 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Riana Tauro <riana.tauro@intel.com>, Zack McKevitt
 <zachary.mckevitt@oss.qualcomm.com>
Subject: [PATCH v7 1/3] drm/ras: Check the node type in node lookups
Date: Mon, 30 Nov 2026 12:53:04 -0500
Message-ID: <c46880a370b80e290534c0b3bc7b54f9adc705c5.1796060999.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796060999.git.rodrigo.vivi@intel.com>
References: <cover.1796060999.git.rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0176.namprd05.prod.outlook.com
 (2603:10b6:a03:339::31) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ1PR11MB6082:EE_
X-MS-Office365-Filtering-Correlation-Id: 62144609-d2db-46b9-e474-08df4f0acc1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261021123027099003|261022105027099003|261102123227099003|261021121427099003|261009223027099003|261009223327099003|261009220027099003|261009221727099003|261009221227099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: Z+wjA8SgxYV+rX2uK2FinBhMVCOHh/pN0XpuhaHWU7Q/4yQRYGbH48/juDB3ROaw9ySqV5t0thHPcROfanqHsjy1+g/ErFrGSMLiaaJiK54HbPdun27J6PFz7SwoB95BAPghbQZsXjM3vAh3ixhrU1xsT7CT4LxFacS9vP1qRiJQ0bM5ikhaHGjmx8e/9gt8doDI7dgUuPXGzS0Dkk3NNJxL/KbWW0rC1FvqlBN3Hw5HPJYyrTVikJ3yRAs0hqmISWI6p1GCL2kwzNcMSAHHmA/NP18Qaw2JcaZpsI8EANRwiY4Kif2QAXGAcxQ9pyX51Cssn9HOjHJzW8jZb/o18f/2T96wlu0kMPG49sVQ0Xggx9E696ZynVRGCdnwBB5xH/9fpQEznO0lqylU9dOeyOWP+kj8L3Qrrw1zoTLKvZ9F//RhK328vTnOZ8P+BQloFJxFerzPPWuODkbazRWk6mIujJIWK15Azf3atkEzBwXQ/oqV4mh2JK182Lch4MEsr/1W9zUC9uTlp8qPUF3tLyQ40VLKLWc+QIEdQ1WBSCjlSIYdRHE+2g2+3Qi4FBIn4xm4gw3HY6HxJW1kaZiYmlFKkPA7VJzT4z801OG7vrEiKZEspIeAs0zNJ1tOjjen80wuVQL5fkRSun3ORDn+UVJwwBTnkEhs+Re2bSaDQ6M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021123027099003)(261022105027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261009223327099003)(261009220027099003)(261009221727099003)(261009221227099003)(18002099003)(22082099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?aMitVhRQcdQxrgtze17trfcdFfaBHYH52QraIjPyXYcW/EVSJHbhAgDV3JWR?=
 =?us-ascii?Q?V0RfJN5ssTqClLNqWBmNqDns/O5wodXL62ldlissRP7W+YY2bWAKjLCT2Y0U?=
 =?us-ascii?Q?14qRbTdR28F66EsOXI6/ufQ15fea05JAsx6eufIfa0IWzLZIoneiRLGX5dBb?=
 =?us-ascii?Q?ApT7FYR6SgNLaqMF4IWigM1eRhOm6b8JEbjs9ol4ryhFXxpcxCvpLd1txp25?=
 =?us-ascii?Q?Asyx46IMZKykWGh76IxSWN9XwZLteBW5zw470xJEDzcqAb1Y60Qo0/9S0fDx?=
 =?us-ascii?Q?ESYRrc8dvx7fNL4F9i1Giu/tMtgUBc9jXRsIjsSXoQkRod/x05iD08PjTDn6?=
 =?us-ascii?Q?1FfHdwYcYrf9Jc3JQ3tmmEKEG0oeSVlFlffsVELNx0PQg4RXAdoCfq+1kTNa?=
 =?us-ascii?Q?vqrggosQ8yJnBqDEbKyt4vRH8BvpkEUbEoZ5h0TxV1hMRYFxvCVHKXJR3rPu?=
 =?us-ascii?Q?hEDc/SLeF14kd2V/7GsO8cVG7YEakkbAJhfjT8nFRcKkPkp8q8Gbf5yE28jq?=
 =?us-ascii?Q?F821E2PE8B7KIXjYJNeFDF7C0sTC8P+CSwrI2gdRPfZPvRyVZUSxSqUhQ88a?=
 =?us-ascii?Q?0/qb3oYbMAhcePyHLdCAeoGNkLMLu24RDsHO3qlcBA92EsaoQLYM8W+iL1B9?=
 =?us-ascii?Q?gMb6tFACmkVKzmbUsHkWWXqcxeFXXu+8E4OW00q+jMKF8+CJcm0Q2VEJutQa?=
 =?us-ascii?Q?AxB9e1MFOxqtm8kMNAGkYPsGwPA/rG7sUzdfrL8nhHhaE+NvPagUxJQqe942?=
 =?us-ascii?Q?RCFU39DxuG57VxrjBI/+S20irFdD5OhaL2PD/fAISNDhe01fQpI2umyCBnnI?=
 =?us-ascii?Q?Kt/7JPqM4toywCoGtdB8ae9TYWO6lhCvMOQs6BCamnNyHlOaxx823MdpTm/F?=
 =?us-ascii?Q?/hwziVn8QWZbqpy8wme2J3AywUUzUmEeKhnyc9E8RcJ1/9d+0rDm0kAsC1Uy?=
 =?us-ascii?Q?KSb63JdcSLCzFoGGg9m+lz0DVLYws/qisXWiV9CND31GbrpO/PnkrAT62jEy?=
 =?us-ascii?Q?u45dw9XHbz0GduUNyfdjVO+j++bDOHpWlBndaw7jRhV1TM3zdlA5OSqbfXAW?=
 =?us-ascii?Q?oTJsyeU/QkRDe93lKxDk8rtpZ0fHh2kZqqZBlOlmjfRlElKlQF0Os+Yd1Ilm?=
 =?us-ascii?Q?ePvYu8lJYs/9Z5i6Aqb/ca3UYngEhuAHImKE2MNXYx2SgBnF84xHgHEUKj1D?=
 =?us-ascii?Q?96jv3JXmvYteO6tQypfrkxAs0DnapKXuI64jnowbcEK8+Q+Rjh5Np+AdHGE3?=
 =?us-ascii?Q?pfs0QYmAqlQ89gaXNue00ZfkLvj3IoQZpFZgH/mqmATXlO29UTyXZ8VNEQOw?=
 =?us-ascii?Q?mfTwXAHtAgtHE9TtHqFDMRK9ExIi3VajNP9gbVHPoq8mDX5myTFfXK0C6PSG?=
 =?us-ascii?Q?QgcTr7foV/FWx04oOPwCgz0/JuNPt6GJOy2QvlCEeiLH2RbTrNZYs5oCdsu3?=
 =?us-ascii?Q?71N+6tjdVLV4BgUtw7n1rrY0rHYTaToTbN/5IFsQj+vGKcvd08afr2ee/JSx?=
 =?us-ascii?Q?k8oxEkOLnIhgoSqKkZJR7GI1ZEvY1myu8pDmpP3+ZU5fTkOHZ9pIwmM1pAPv?=
 =?us-ascii?Q?faX6TWW3jsNcNKMfuXZAaumNAqK0TI5jLyekOzl0S1Pzy1kewtfJIPwGF1Mx?=
 =?us-ascii?Q?54Jqsh+Ak+2QKDE00PYGwZs6b7WedPNUel7aH7lizfML6yNI1yBSyOtLfMff?=
 =?us-ascii?Q?TGdRGFCwz0YlRzyj+BvNQ63LeriKSsS91yveZb0j8Iux2uySwRXkOO24XA9r?=
 =?us-ascii?Q?2otGc1a5ew=3D=3D?=
X-Exchange-RoutingPolicyChecked: GIQqydQ/0BEkxFwqfRy5/C5mwzdluPwv5T9C6IsOtyK1jTqjjpTGLM+Y5K44Yqr6A/uB+jvwqtAWRcIHffukxQ1o8Hzz8bE/1jj5VEXHIy+b+yn7Rzu0bLZycL3kc06JgFPwe5F3qveZDy0m1cacfcYAcYGdWbMVmKdQ/MjYBravQ7NXHkaV8YcwqS80VkPV28UmZd0LUqdlNkm4RXZ/HiOAbsvqcThmCTDVGmVBwD+y2+KLeyq4OwNYvG3kua34maiIEEMEXudTZJ7YM8kMUny92ilt80T6a2PUGH7VF1hcPdk0LHGMpFtU/zp8sI7D2V3mxWhMhdCvMS3yD3muyQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 62144609-d2db-46b9-e474-08df4f0acc1e
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:53:10.4508 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NpLUAcRfWutgnamg8MNeRifORqDzNTSQcONfmFtY1Xf9gCPG7fhfHG7HWiEAYS5IQKJlroQbG1XJcysUouBBfw==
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_ras_node_get() returns a node of any type. The telemetry handlers
check the type themselves, but the error-counter ones do not, so an
error-counter operation on a telemetry node fails with -EOPNOTSUPP or
walks its empty counter range, instead of reporting -ENOENT.

Pass the expected type to drm_ras_node_get(), so a node of another
type is not found, and drop the type checks of the telemetry handlers.
While at it, split the node and callback checks in the
clear-error-counter doit, with a put_node label (Riana).

Fixes: c95c93b6e26c ("drm/drm_ras: Extend DRM RAS interface to include telemetry nodes")
Suggested-by: Riana Tauro <riana.tauro@intel.com>
Acked-by: Zack McKevitt <zachary.mckevitt@oss.qualcomm.com>
Reviewed-by: Riana Tauro <riana.tauro@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/drm_ras.c | 42 ++++++++++++++++++++++-----------------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/drm_ras.c b/drivers/gpu/drm/drm_ras.c
index 82fcc766b84b..c9707d69611d 100644
--- a/drivers/gpu/drm/drm_ras.c
+++ b/drivers/gpu/drm/drm_ras.c
@@ -169,6 +169,7 @@ static_assert(sizeof(struct drm_ras_ctx) <= NETLINK_CTX_SIZE);
 /**
  * drm_ras_node_get() - Look up a RAS node by ID and take a reference
  * @node_id: ID of the node to look up
+ * @type: Expected type of the node
  *
  * Looks the node up in the global xarray and, if found, takes a reference to
  * it so that it cannot be freed while the caller is using it. The lookup and
@@ -179,16 +180,19 @@ static_assert(sizeof(struct drm_ras_ctx) <= NETLINK_CTX_SIZE);
  *
  * The caller must drop the returned reference with drm_ras_node_put().
  *
- * Return: the referenced node, or NULL if no node with @node_id is registered.
+ * Return: the referenced node, or NULL if no node of @type with @node_id is
+ * registered.
  */
-static struct drm_ras_node *drm_ras_node_get(u32 node_id)
+static struct drm_ras_node *drm_ras_node_get(u32 node_id, enum drm_ras_node_type type)
 {
 	struct drm_ras_node *node;
 
 	xa_lock(&drm_ras_xa);
 	node = xa_load(&drm_ras_xa, node_id);
-	if (node)
+	if (node && node->type == type)
 		refcount_inc(&node->ref);
+	else
+		node = NULL;
 	xa_unlock(&drm_ras_xa);
 
 	return node;
@@ -412,7 +416,7 @@ static int doit_reply_value(struct genl_info *info, u32 node_id,
 	u32 value;
 	int ret;
 
-	node = drm_ras_node_get(node_id);
+	node = drm_ras_node_get(node_id, DRM_RAS_NODE_TYPE_ERROR_COUNTER);
 	if (!node)
 		return -ENOENT;
 
@@ -461,7 +465,7 @@ static int doit_reply_threshold(struct genl_info *info, u32 node_id, u32 error_i
 	u32 threshold;
 	int ret;
 
-	node = drm_ras_node_get(node_id);
+	node = drm_ras_node_get(node_id, DRM_RAS_NODE_TYPE_ERROR_COUNTER);
 	if (!node)
 		return -ENOENT;
 
@@ -603,7 +607,7 @@ int drm_ras_nl_get_error_counter_dumpit(struct sk_buff *skb,
 
 	node_id = nla_get_u32(info->attrs[DRM_RAS_A_ERROR_COUNTER_ATTRS_NODE_ID]);
 
-	node = drm_ras_node_get(node_id);
+	node = drm_ras_node_get(node_id, DRM_RAS_NODE_TYPE_ERROR_COUNTER);
 	if (!node)
 		return -ENOENT;
 
@@ -699,20 +703,24 @@ int drm_ras_nl_clear_error_counter_doit(struct sk_buff *skb,
 	node_id = nla_get_u32(info->attrs[DRM_RAS_A_ERROR_COUNTER_ATTRS_NODE_ID]);
 	error_id = nla_get_u32(info->attrs[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_ID]);
 
-	node = drm_ras_node_get(node_id);
-	if (!node || !node->clear_error_counter) {
-		drm_ras_node_put(node);
+	node = drm_ras_node_get(node_id, DRM_RAS_NODE_TYPE_ERROR_COUNTER);
+	if (!node)
 		return -ENOENT;
+
+	if (!node->clear_error_counter) {
+		ret = -ENOENT;
+		goto put_node;
 	}
 
 	if (error_id < node->error_counter_range.first ||
 	    error_id > node->error_counter_range.last) {
-		drm_ras_node_put(node);
-		return -EINVAL;
+		ret = -EINVAL;
+		goto put_node;
 	}
 
 	ret = node->clear_error_counter(node, error_id);
 
+put_node:
 	drm_ras_node_put(node);
 
 	return ret;
@@ -770,7 +778,7 @@ int drm_ras_nl_set_error_threshold_doit(struct sk_buff *skb, struct genl_info *i
 	error_id = nla_get_u32(info->attrs[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_ID]);
 	threshold = nla_get_u32(info->attrs[DRM_RAS_A_ERROR_COUNTER_ATTRS_ERROR_THRESHOLD]);
 
-	node = drm_ras_node_get(node_id);
+	node = drm_ras_node_get(node_id, DRM_RAS_NODE_TYPE_ERROR_COUNTER);
 	if (!node)
 		return -ENOENT;
 
@@ -808,10 +816,9 @@ int drm_ras_nl_pre_telemetry(const struct genl_split_ops *ops, struct sk_buff *s
 		return -EINVAL;
 
 	node_id = nla_get_u32(info->attrs[DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID]);
-	node = drm_ras_node_get(node_id);
-	if (!node || node->type != DRM_RAS_NODE_TYPE_TELEMETRY) {
+	node = drm_ras_node_get(node_id, DRM_RAS_NODE_TYPE_TELEMETRY);
+	if (!node) {
 		NL_SET_BAD_ATTR(info->extack, info->attrs[DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID]);
-		drm_ras_node_put(node);
 		return -ENOENT;
 	}
 
@@ -892,10 +899,9 @@ int drm_ras_nl_telemetry_list_fields_dumpit(struct sk_buff *skb, struct netlink_
 
 	node_id = nla_get_u32(info->attrs[DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID]);
 
-	node = drm_ras_node_get(node_id);
-	if (!node || node->type != DRM_RAS_NODE_TYPE_TELEMETRY) {
+	node = drm_ras_node_get(node_id, DRM_RAS_NODE_TYPE_TELEMETRY);
+	if (!node) {
 		NL_SET_BAD_ATTR(info->extack, info->attrs[DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID]);
-		drm_ras_node_put(node);
 		return -ENOENT;
 	}
 
-- 
2.56.0

