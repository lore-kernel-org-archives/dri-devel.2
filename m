Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2E2606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ad+3c08+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 14D9E1123CA;
	Wed,  2 Dec 2026 16:39:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD82F11234D;
 Wed,  2 Dec 2026 16:39:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796229588; x=1827765588;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=CEWlw4WQGHeNAVqls8uzo+b078WXSabBzBraLEWQcWI=;
 b=ad+3c08+AJI0hOYlCTaldaSyln4djbyBFL8e5fqCAi6NbXOcmEul/apo
 kGlvz/WDYSj3IAnpRQ/334jnlafydqGMSP4d2wp5YeQCYvigR8fj23K6t
 2aP7s8PTDyNGvm52ao1JlfD4AG0FK8gN5dBiW5OR3rRkI7xoY6BPElDI5
 Dq72/CPB0qufeZH5oLAYRvqYEiz+At/MJBc+MDWPWkfjmHTAlpzWZUGKZ
 T5XcPkDJgBNjvyCOnjan6RM2GWtAAcbXWA05KhBrsRfE/44cCf4hjCNlK
 zCfdmTBHOQY2D35pFSyr1ZgzfISG1kPiXQvlByG2IG2+3XirJAbCH5Zq8 g==;
X-CSE-ConnectionGUID: AdQP12M7TuSAHT3kTkANGA==
X-CSE-MsgGUID: ZielJ/A6ThGpw3TzRNCgSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5022365"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5022365"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 08:39:48 -0800
X-CSE-ConnectionGUID: HDxfGQfnSQeJ96T5mSyOwQ==
X-CSE-MsgGUID: I4h4MN7+R3OG1N6pn9OI6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13784323"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 08:39:48 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 08:39:46 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 08:39:46 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.27) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 08:39:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yV4VLeqLYDaydTgh1qHF2A54gb6meCbkBQXdAC6dpGB9cluBFCC5EquLSubIaUPTuHxpzXGauBYfsAgVq42dlnYihwrCg5CxPclocpo2ZrBax79kjkfJ+u9reJKlJG2ej98Jzild1MIhoLYc0VsUXQ39WixiKe+FUDuLZ0qS2BiElAX46JAMXGnqPiicGNOCw0tDhDwh+Tyjz5tS1S+2++t+E7HuZ23VlSKI2UYXvXymONf0WoZ0grlbRTuuaB9xrUMi7uJbjWMMlriU+/eSsEyNFWAH9xUFHd7efdN2mQAu2OAUxqFSeMMFKJqv8YwrPyIJPgy9f10CY9hkF+q3EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CEWlw4WQGHeNAVqls8uzo+b078WXSabBzBraLEWQcWI=;
 b=JJADaBhb3kFOoEZqZrWjKlZmoWgQSedU7Opb3XkhqEDDUP0uHlpS8r0WJLR2OF1zCgLv/vxebQ55HyMLPv9Yfhqg+bjUi+3OhNBYVgbl6BBBZfPsJhxdA7o+s6wHdWnPUtDiu7XozBoFzEn86+CAxW1MnLWmBHbS6swiyTr1bV1+AZZg3byNJK0dHjd/2z27HuA+R0B3fJ80nOP47JCin1B3hLuQIqDY4Kz+aLVUYtznYfausko7jkju4E2FgNklzXLXPTTQZ+DOazqzp3DWzPEnrNRQTXf2QQcbrx8LPrk8uwsc9QeE1mSzXWvtVUI9sBinq6UOdSru0Dkk0U6kuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA4PR11MB9131.namprd11.prod.outlook.com (2603:10b6:208:55c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 16:39:42 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:39:42 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <riana.tauro@intel.com>,
 <tejas.upadhyay@intel.com>, <zachary.mckevitt@oss.qualcomm.com>,
 <aravind.iddamsetty@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v8 1/3] drm/ras: Check the node type in node lookups
Date: Wed,  2 Dec 2026 10:00:58 -0500
Message-ID: <20261202150056.337399-6-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202150056.337399-5-rodrigo.vivi@intel.com>
References: <20261202150056.337399-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0238.namprd03.prod.outlook.com
 (2603:10b6:a03:39f::33) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA4PR11MB9131:EE_
X-MS-Office365-Filtering-Correlation-Id: ec1fd424-bbe8-4455-2aeb-08df5092ddcb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|10067099003|56012099006|261026140227099003|261021123027099003|261022105027099003|261028144727099003|261026121527099003|261021121427099003|261022075727099003|261102123227099003|261009221727099003|261009220027099003|261009223327099003|261009223027099003|18002099003|22082099003|11063799006|261009221227099003|6133799003;
X-Microsoft-Antispam-Message-Info: vlDrvqQjiY2N/lRLVej/O6fxngbpf8it766h3xSkI5IND1Y3htMpIT/RmNP6aKPajke0siXRxfEZptTxUNPhR+61jBdxSCMSrp8ZpuQ95wZC1LlK7naOSMYqAkZavCI3PVbkk3HH0/cwZ3S/emN7wITXBBSJ4cpOmXsL+hTx7eUPfQCgD2Ht4Rg+DUC3iqBA3RVbAPGVx+nQArYrLUztCy5U6atW9zcrJNtNVLo8fkowCvMLLQl9d145qEaG+VIWyVjNC8Lcb3cguALTD+JfLNJZ3KwSnlPuJZ43oE0hEJ293aFyQIpT2Vq5ya2KtqU7WEs7jrvKXu/+6ezQBjXV7s3o0tkAn2oe9HrIzF4kNaS8vtfwMPlI9F5EfZnnUCXBFTf/gKJQYW6FJyW4PAyvoFSYdMI1yJMrYPf9BALe6BzYZdc2b//7JKpcmIBcdbJlAN/MqD+x+zERHgvVCWCyerpNAtfL6fdFPrAfhC7ogKdQ2+TBHCvhs4faYtZ2THswzPSbvSHakWHWiB8W61o2IMdF4MjQVgKa6hw5O/LvqrEngws9rriUfWAPYRqqGmYJ9lD/86tICASrhXjLMtS064Z5S7bgQC4CokLiE4/tATLKxIHKpa7GWk5opY/I4ckrNlUtxIU7m2jiyyX/m0YYNh5jYloSs6KsZQj3P0EjDJg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(56012099006)(261026140227099003)(261021123027099003)(261022105027099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009221727099003)(261009220027099003)(261009223327099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(261009221227099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PSHqnzaU237u0T0YRDLvHrmVaHidiuviMqceHESfveRY6NTXJErU/J6jM92N?=
 =?us-ascii?Q?jZIJcp2OMAPk0t9MfWKE/E84I/iVlyLq22zDe/szrhEfX34QbPDwI+fSzR2B?=
 =?us-ascii?Q?K34U2/WlAmgQLnhn3xjccpzZTs94x4N9MhCcL35N+D5yA9lKwDmlHo0uhFV+?=
 =?us-ascii?Q?E82Zhuhpkf/g5ngM9mi1JLo3F4XJ/MqgoEoZbItiu4jG+af/nZFRspPjG8uy?=
 =?us-ascii?Q?sPbhrxS+6qcOnKAy/S1tcHf0F9OBSVu2Urvu4UEsNr0rHRGIAa1tCajTSmO0?=
 =?us-ascii?Q?A49mhG3fIvlMUUf1Sn2JnfBJHrjbDTEuWG+Gs3FPFFZ1Jbi8ErXN/1QPT78I?=
 =?us-ascii?Q?TWjbFa49HoXy/fm22NZTqMRHKevWSLTwOBizqsddakEhAFwQEmboJZEGtCsP?=
 =?us-ascii?Q?CqhDqYpMTiEwyVOMoQGZetLFpeZ3q1pOeN9UlgQ44DbRn2yvLOGpFoT7Pvtw?=
 =?us-ascii?Q?qhUD0oirJkfxuy84joDpCBsVRmtCKGgGbE3/9jKEN4OiBJD6NPt9szSdm+FJ?=
 =?us-ascii?Q?xH/kAVtyQYy+QtgldPZhms6WRWMrdYXkPa8MDmxK2pXZnAzj9FvS0KWh37Q1?=
 =?us-ascii?Q?XRvPV13C8/lqKFJG7KOAoro5fHApWFM02xCbdCA+ODdsXt3mNKDYHuh6+lIW?=
 =?us-ascii?Q?Sz/Vzrpu5Zs+CvGKUoH2n98umm0yTQ3A1rdPTRgEss29rAlu71548K/DJBcH?=
 =?us-ascii?Q?9iuHUv2ZcOdpRKiePIZQvL485xbqFY6y7emMinLUg3RwK6b1YmcJBagqn/NT?=
 =?us-ascii?Q?t5V043jgiQqCab+moeWsDF7rcJGgnnrL64Pahqa/7f7li4ypaHdytexBEvVf?=
 =?us-ascii?Q?eLR/MlK1MAZqBzgvSPve0Tfr3QZl1Jpf6Trh/YBh2+4XdMSFr3PVzEl+kIwO?=
 =?us-ascii?Q?FufGL54JYKoTjS81MvSCbKAuVH5Vdg0yoeNCnqXM/ZXE9/+i+UB4GA9foZg9?=
 =?us-ascii?Q?TpgqLyecS+iDFR9aiYJpdaR7TERa72qbWmvBfn8E7U2uo9Z7cMvxJbpPt6iR?=
 =?us-ascii?Q?4Xki2cGwcfM2+E0+Di4qeuwa7YKCsNgp3hIgk8sbT5C30rRYY9L798EGnINH?=
 =?us-ascii?Q?NfmLx2YZAxhzPS3v+f5PlzEzxRutkbuU5rMUgCNIZNKl8kbeaS9UwPazO6vN?=
 =?us-ascii?Q?Mx6v0N/LdPgKFUeE61T8cfI6dGvj5Iwi4jc9oFzlioWJD8VRG21pmIkdWqO/?=
 =?us-ascii?Q?rX1YfPT2zl75IK0uoHPL+NPm5Mxr9m5zfvqEbyNlfOrUBJd+wTBNY4/CwSYL?=
 =?us-ascii?Q?9Ie1B8+yhcI1+HdEJb2OyfmYluSF3dY2LEDSiUR20t7XjcDnFvG4tUarO2+s?=
 =?us-ascii?Q?DIgo+ZK0MfZMTTWscvEazAXKmpXGDIW+wMkzIgw5zuhX0CqsRpFDaiKY6e5t?=
 =?us-ascii?Q?TmAT+SapgwR63WXmHd/u74K+HY8eSU7Fi54+wmOnVjDkzuxsG/81RXv5DVQn?=
 =?us-ascii?Q?N5aumVhbt7WF2vefr2YsOJx/xWeJDowQu5qMkfQ/0Zx9RoZAaG6NAolyNn/N?=
 =?us-ascii?Q?JFjWooyqirsRMduR4VOyAEV5PfEOLApl1SiGg4qQHlmJDOZzCaJHkchizE0o?=
 =?us-ascii?Q?Zl370cWD2LQJW5V0JqZQRxaTR95URyqFeJUxK7sdBd/sZJ9a3Krfgp4lA/3k?=
 =?us-ascii?Q?Xa7bKUl2OvKu9/YWCRHYgjGsHZ0L2L7UF2oHu2Sb8a+xcXsu6UuDstnUQYJZ?=
 =?us-ascii?Q?hAjfimWECwdtiKLtA1jCQnMtjVg9t8lXEgpOEmnbMwPHOcDVV7UYZSWzbhZY?=
 =?us-ascii?Q?M8fSsKdQJA=3D=3D?=
X-Exchange-RoutingPolicyChecked: bfdw7nV4HG2O6J/zoZsceiNvvhJLT3XAnx2Mrln+z0DSimFUrbkcYWIFd3cF4u2lVym5xeVmV5wQKydEs/B5UQWS3tfa63aXsqi6E0Ui2EJKzbf+9i/s85aEqAHxLIgqFZp4ONVwy+qbDiULFxClVHrYnWRMFRPODDS79FlCr3mzFQAStJGZ+tw/CtKW40kP6QT76j81gliM4/Yk5kme9Ay1KfaeUTyxWVSvL9SYuUE82AW5omXDotutlU5PN5Sd8I3PzNSXA1FvxJOtRuGRiuPRlWVD+U4WmqLSlBwJ0I/9CQIZUNSy+pBmkedL1AarnDzlV5kAWhuKmnr21hTW3w==
X-MS-Exchange-CrossTenant-Network-Message-Id: ec1fd424-bbe8-4455-2aeb-08df5092ddcb
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:39:42.8598 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xFwn2+4ss3sLEelftBXY6ADwrZZGz4Cyw6iQaN1/IaTOXmbCwOoT91SPNWpIkqWdzYlZdUl6H8NVUvso4TO3JQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9131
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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

