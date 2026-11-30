Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4209606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HAG/O7oc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DA0C10F318;
	Mon, 30 Nov 2026 17:53:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E521710F30D;
 Mon, 30 Nov 2026 17:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796061212; x=1827597212;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=xwHdKQ62Ockb06aQ3zz8UgG+6jD8HdbQwYpE+SKHNCE=;
 b=HAG/O7ocLcpCw50JUnTMWcHGKD/Rerbn6piXMiya13XrwyCQefW4AB4C
 d+Gd2AHnlhm45sle+XjgUuXxe0cSP223i3YbY6RQAUb0+re1qzj1AyyL2
 2Dm802lFBVJhb7z/gt/H7xIYsnwrr2a5sZIpLvbyhoepiK9X7W3P0WU9W
 ob469C/7t7T3JbbCf5G0jeI4aCW3Gc+Z54JK22K0V84GJo43eOJDh4syK
 gDQHeAyIYM4oU/wnqyWb1eKqqcI5Hd3/5saJkVSa/f9ENwnGCYncO9Txs
 o5uUoycd7sI+0euv02H+ug1igTT/bORG220Bf4miLEaTGXs+xae4zKXAt Q==;
X-CSE-ConnectionGUID: JIv84/5KQtiewQxgtF3MZQ==
X-CSE-MsgGUID: KSDH5BiBRVmQAGavgmpBkg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4968203"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4968203"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:53:17 -0800
X-CSE-ConnectionGUID: +vPt6QVRSrWz13iW3qtShg==
X-CSE-MsgGUID: +NUQtcLDQ3CP/XXuvMQbUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="12838422"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:53:17 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:53:16 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 09:53:16 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.48) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:53:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r7p5oPxxIUgXu7BhWZil8CqZBCSxsr+N4BWvJqm1GLuK9vWyFOo46+qRbvCmNIzPZz33QIIBQ2Rl1u+tX/i8+A+Qpf0CRRbVOBi/Qj5wQ5SboHJDeJ8H9KkcqYcJFGRNUWHEbj2RVejvFsV6wAKGbK7L0TPNkXwYfLMaKRixmfEPCsQ83ocvlA9hXp4IAa65JtUd/dtrRZ94CdBbxnruKl7QPxrLDqaDUwb5p9sNjtFXv6Mj/KX2UPtGrhjU1ZWjt1yg7uvcGFyPcxjVlheKiPAZqbjjX5SjIfJzectVcfsg+OT6vKdtoMR3tCG48sxevNnQmqo/gC/82g6qaqKzLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xwHdKQ62Ockb06aQ3zz8UgG+6jD8HdbQwYpE+SKHNCE=;
 b=pPliKMp/Tz3aB8eLgKMUhIlIYnKayKtxl3A53nclKjwFJsu74jnwxjC+k5NcSmGCtv/kAGewLRjhBEcfrzhjmufMXCdzVzN56ALFV9ANPewKImJliazKCd61V0ShSOihlvce8VZdCSh8v2V0V+QIg4bi7xsIt5SW8elTaVj9kkYvrOpp9i1/p1O63P8cmnD0kZSMGPDtNMEM+opN15KvqZVzhhvZPS3vG2AjTBo/JC0k3iEqxsTKYIRc8nvbUV3afN01swvWTbtpxU4wX5OaETPPDCMHWnp3tvJ2c5S3wOtO83SXgx79laznSTO57GZb1x3wURxyjuBgVCsUWcl79w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ1PR11MB6082.namprd11.prod.outlook.com (2603:10b6:a03:48b::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 17:53:13 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 17:53:13 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Aravind Iddamsetty
 <aravind.iddamsetty@linux.intel.com>, Jakub Kicinski <kuba@kernel.org>,
 "Riana Tauro" <riana.tauro@intel.com>, Raag Jadav <raag.jadav@intel.com>,
 "Zack McKevitt" <zachary.mckevitt@oss.qualcomm.com>, Jeff Hugo
 <jeff.hugo@oss.qualcomm.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 2/3] drm/ras: Add retired-pages node type
Date: Mon, 30 Nov 2026 12:53:05 -0500
Message-ID: <dfa9baca79a59238e261ffa8657a01e55a38073e.1796060999.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796060999.git.rodrigo.vivi@intel.com>
References: <cover.1796060999.git.rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR05CA0055.namprd05.prod.outlook.com
 (2603:10b6:a03:c0::37) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ1PR11MB6082:EE_
X-MS-Office365-Filtering-Correlation-Id: e8b3f553-0aa6-4036-04ec-08df4f0acdb5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261021123027099003|261022105027099003|261102123227099003|261021121427099003|261102130727099003|261009223027099003|261009223327099003|261009220027099003|261009221727099003|261009221227099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: MmpGqhFojEz8aJ8L2cSbSCRsWxC3LhfVMjLUY4g3gwqKE1rty3h+MpPxOIigOhAkyrayTFZm7mlc2LEFEw0KXP5MnPhQdGkEI8LUhFZR4YVMtam0LImycEXOhPZfye5/pyK5dGaGwbF8SOnUoAdXZSJJ+NpXJgw1mcEz+mVMv70x0E1uuYX6Lvh9zvOdCnP7Jb8A8RFsenm1/Bn5I5rLAwzCe/xcEeeyxzebbBcibw76RUxWQuuXqhCRka/D8MOZVkMy+I7lotP3lrjyfC4tvsw31KlnAYlqnO6t58YuWyvYybxx0aeNsPr/9WpJXa9V7gRRQN/UEen5cTkz1UbydZwPNwThSsVJ2/OfoHUX65LZsKlcrRwCAUqVS+DmLIhUO0brDoqUYLKIR9pIIEm3lic1KDW1g2SrPvA8mkThWDGvcz3FzV2KYu0puNb99BqVO6nVU/Uy23hVMAG1vtin5mG41L5lvCqx/x9olUP34do1dYV8b0lgEsC/xvOr+Lx1iHANqp4ELPPQC2TfvpBai0S7biFrZNWA8gYPWiYhsXIiqQ3YtugXRfBoaJ+sjThgBQi1kntt0bITxeps8i2okwUWQFygdJYP0Ax2s3j+tpxp9im0Ncrk9NhHmjXXWzkgGS/956T37ATry82f8fAw+LDokFabaK2OAu9qLtdAT8M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021123027099003)(261022105027099003)(261102123227099003)(261021121427099003)(261102130727099003)(261009223027099003)(261009223327099003)(261009220027099003)(261009221727099003)(261009221227099003)(18002099003)(22082099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?9DJaihBlKObXcnQwsKJq4N+1164CFdFvq4kTxkQjc5uHwXbDhKeberH0jD7W?=
 =?us-ascii?Q?Jw/WNQoY0J2s6OuRrluv4DcxRXN9K2Yb3VmcuJ5SZPJsCsvKzDKkSaxocdii?=
 =?us-ascii?Q?Kh+EDXxt3202iuxZ2Y4hLJhvHuYhYXDmsHqVBOHLVbWXoTuRXT8VUPj6y2yk?=
 =?us-ascii?Q?CzHI6U8wE7hk8bwBTt9RDVjosm/P/cvXzijE2gxsRNbaylkd1O3gu6uhPqZ9?=
 =?us-ascii?Q?iy8MLqLlDC+psl9XjZ0yyZ2/WPQsX45hM5xbzNRtB5a6VFAYXXXhrLYnmHbT?=
 =?us-ascii?Q?acPs3sYPXNdyNqmfuF3bpYhJG888tnFZIlXRWqKtmalM4m7+w0FkXfOd4LMA?=
 =?us-ascii?Q?956gS6X9/x/57/v4UBhhrEw8S+rkQdvwhFGPZ/7599gBOU1qSLYxRecZ1hz8?=
 =?us-ascii?Q?f+4gDCex1JWzIJpLVPuWQb14FNAPZ1JZa26DegaCOF6IaonWwb9IV78tHhaV?=
 =?us-ascii?Q?saJiNAH/Lctky6mYDkHwGFhtGlRYSE/qSmm/a8vcU5duax5BgaDlGenTmtDZ?=
 =?us-ascii?Q?66KQtjO2czwgcXyI4Bzqwieq1p0pbxH2BiqkWUEnSjYbPUqQ/MmnJ6/4H3/R?=
 =?us-ascii?Q?9LRoqACtV+xkRcyPoRmwzUmxyI2FNuHrZO71y/g1+8ZLVcqxrb+DVNRCh4IJ?=
 =?us-ascii?Q?kNsgEFL+JNAMZxHEhcwebDlcXxeiYlsrDY5LFsAoQNS5rGvkQcjL5GwhghtP?=
 =?us-ascii?Q?fM94rcb6zZeWIWw4J8X77Ax4KpyJsWPwdA5a9nlcQw0y1Tm2r5syVttIKMg8?=
 =?us-ascii?Q?1YqT36JvNB3ab7MDMhlMx+YoIz58d3t0ImuQLYa4nLYAuAWlKqB577RKKLVB?=
 =?us-ascii?Q?x1AWhC4fQipXB8FR6yTKnxbROTxGwUQSrwcusRGZ+lItFJyMYOFPiHBl39aG?=
 =?us-ascii?Q?J7jCqN7f8a1FPSJGIKaSGiP8xn776/uhgqMnejUSleRthOOAHoTUKKtiBrrB?=
 =?us-ascii?Q?r5tEEpgtlJ56et9Gmf19oR4txWqER0Bl25F9Y8BL6iaJf+aR9pCHix37BxnG?=
 =?us-ascii?Q?g4apfWhHNSoFEweVvxsLc9AU7voNoaYnoH5KCbdBEKm0F1lx9HhyD4OHbH1s?=
 =?us-ascii?Q?22DeOyimyRHx7J5G/imMSfh6Fp0siqPubQkqn8TIOAq4Xp3hPf6gouagUkLo?=
 =?us-ascii?Q?YiTznw2qurQItcB+XqVKTivGND4x3969Z0J4EMxLy5Hp+/GxsAN3oR0qLK9P?=
 =?us-ascii?Q?b73Jm8u1/X88/KMTejaZURClPM/pbNQCiVVWt/76BORV5B4T80UttYdudHnc?=
 =?us-ascii?Q?PiIvWBseZkJCvhz+jlf4Mdm2bMutK2XDtA0/Pl9UOYAevAiF2t/LQgfz+CRm?=
 =?us-ascii?Q?NMr8uXY664rVpwPsLhckq0t4YqxvSNSrThm3b4afNRBhfMQd6qkujWi6YXwk?=
 =?us-ascii?Q?Hv02s9xxT8q1SjQUqjrYSde2OkwsE/yEeXMshf6VYPNPpuoRraXAzeSJalxs?=
 =?us-ascii?Q?xX7Gzs6YHItPLUv+NA/ruu4rGjfoq4tF3TrnIEdQivfttw6016qX4rUP+6ZV?=
 =?us-ascii?Q?8PiYOlsiW9SbxCTqcrHy9cfZxI22aXM/ebnli/P+Kc1i58NyOo9iqlA33Mx4?=
 =?us-ascii?Q?HNwyc1q5NhOfjGQuGH2Y+EXd2929pUK0c2Ioy9yUDayNBTOZVIuKcU390OV7?=
 =?us-ascii?Q?oD79FTJ1cItPjRhp+ey90n986wG2zWbsIfdP6EaAZvt+MrR9tjTtV1ZqxT1p?=
 =?us-ascii?Q?TY57PbT6KAefH4m85v2d0d+vhTZWLSSY3FXzP8XR4H+iZzJfgEpe/o4tJKs7?=
 =?us-ascii?Q?mTGLUAjm7Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: Ae9Q8sknrWycTxlsONy1Hyx9H/3LZQI2emHe89zQxSqXZODm7Elpp/zSbR810L0WHGS8xZrfBeqO8cwjwFTHsR6RXH21Qw4+3FEsFPgTKwnYcKK8JpH8AYrvj7OClQnFH8VDFsZmKzPjr/YDND/bTu+5vLXhIBROQ+yk1ji8t19FrbRFkhgCgPPP2wGUExF8+rFAzHszAZJTyQbLcpKg61FGsFcc6MmtH7Niexq/G7Y8+ASE0wl/qQlt0BwJv2wE+xVPST1ppBHzOEGQj5hQe0S8577cQZXWCkme9URqYMjz2ym4QBNZl6i/Z/etalfc+KTgS1mJ9p/Rg6cIB5TqAw==
X-MS-Exchange-CrossTenant-Network-Message-Id: e8b3f553-0aa6-4036-04ec-08df4f0acdb5
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:53:13.2126 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sREDydIX59nXIU67v26i1EZdqtVFiaj7+jaQzAxxXlB+CUFGKhusPSBSwip+oY+xNpSC2hMcKTOrAZCzF6s/9g==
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

From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>

Add a retired-pages node type to drm-ras so drivers can report the
memory pages they have taken out of service, with two operations:

 - get-retired-pages: dump one entry per page with its address, size
   and status (retired, pending or failed). The list is read once, when
   the dump starts.
 - get-retired-pages-info: return the maximum number of pages that can
   be retired.

v3 (Rodrigo+LLM):
 - Split the drm-ras core from the xe user.
 - Flatten the page attributes and name the node type retired-pages
   instead of retired-resources, avoiding the over-wrapping
   anti-pattern pointed out by Jakub: the type-specific nest and the
   resource-type enum are gone.
 - Use uint for address, size and max-pages, no pad (Jakub).
 - Start the status enum at 1.
 - Move max-pages to its own do operation instead of a leading dump
   entry.
 - Set NLM_F_DUMP_INTR from a driver generation counter.
 - Report unknown node IDs with NL_SET_BAD_ATTR.
 - Removed deprecated Assisted-by tag.

v4 (Rodrigo+LLM):
 - Check the dump consistency once a page message is filled (Sashiko),
   and on the final NLMSG_DONE (local Sashiko), so NLM_F_DUMP_INTR is
   not lost.
 - Make the error-counter operations reject other node types (Sashiko).
 - Hold a node reference in the new handlers (local Sashiko).
 - Rebase on the telemetry node type, moving the type check of its
   handlers into drm_ras_node_get().

v5 (Rodrigo+LLM):
 - Split the node and callback checks in the clear-error-counter doit,
   and write the new handlers like the error-counter ones, with
   put_node labels and an inline dump loop, for consistency (Riana).
 - Drop node-id from the dump entries (Riana).

v6 (Rodrigo+LLM):
 - Take a snapshot of the retired pages when the dump starts, instead of
   asking the driver for each page, so large lists are dumped in linear
   time. The snapshot is consistent, so NLM_F_DUMP_INTR and the
   generation counter are gone (Riana).
 - Move the type check of drm_ras_node_get() to its own patch (Riana).
 - Let drm-ras own the snapshot array, which drivers fill with
   drm_ras_retired_pages_add(), and do not sort it (Riana).
 - Pass the info to the driver in a struct, so it can grow, and drop
   node-id from the get-retired-pages-info reply (Riana).
 - Document each retired-page-status value, which also documents them
   in the uAPI header, and reword the max-pages and info docs (Riana).
 - Name the dump hooks pre/post like the other drm-ras ones, and use
   struct nlattr for the message headers (Riana).

v7 (Rodrigo+LLM):
 - Move the clear-error-counter split to the node type patch (Riana).

Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Raag Jadav <raag.jadav@intel.com>
Cc: Zack McKevitt <zachary.mckevitt@oss.qualcomm.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Signed-off-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
Reviewed-by: Riana Tauro <riana.tauro@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 Documentation/netlink/specs/drm_ras.yaml |  78 +++++++-
 drivers/gpu/drm/drm_ras.c                | 240 ++++++++++++++++++++++-
 drivers/gpu/drm/drm_ras_nl.c             |  26 +++
 drivers/gpu/drm/drm_ras_nl.h             |   6 +
 include/drm/drm_ras.h                    |  68 +++++++
 include/uapi/drm/drm_ras.h               |  34 +++-
 6 files changed, 446 insertions(+), 6 deletions(-)

diff --git a/Documentation/netlink/specs/drm_ras.yaml b/Documentation/netlink/specs/drm_ras.yaml
index 0f1ceb705d3d..7cab42685568 100644
--- a/Documentation/netlink/specs/drm_ras.yaml
+++ b/Documentation/netlink/specs/drm_ras.yaml
@@ -16,16 +16,33 @@ definitions:
     type: enum
     name: node-type
     value-start: 1
-    entries: [error-counter, telemetry]
+    entries: [error-counter, telemetry, retired-pages]
     doc: >-
          Type of the node. The error-counter nodes expose reliability counters
-         for a hardware/software component, and telemetry nodes expose an
-         interface for reading and writing telemetry values to a device.
+         for a hardware/software component, telemetry nodes expose an
+         interface for reading and writing telemetry values to a device, and
+         retired-pages nodes list the memory pages that have been taken out
+         of service.
   -
     type: flags
     name: telemetry-field-mode
     entries: [read, write]
     doc: Bitmask of access modes supported by a telemetry field.
+  -
+    type: enum
+    name: retired-page-status
+    value-start: 1
+    doc: Status of a retired page.
+    entries:
+      -
+        name: retired
+        doc: The page is reserved and out of service.
+      -
+        name: pending
+        doc: The retirement is queued, but the reservation is not complete yet.
+      -
+        name: failed
+        doc: The reservation failed, and the page may still be in use.
 
 attribute-sets:
   -
@@ -140,6 +157,30 @@ attribute-sets:
         doc: >-
              Bitmask of access modes (read/write) supported by the
              telemetry field.
+  -
+    name: retired-page-attrs
+    attributes:
+      -
+        name: node-id
+        type: u32
+        doc: Node ID targeted by this retired pages operation.
+      -
+        name: address
+        type: uint
+        doc: Device address of the retired page.
+      -
+        name: size
+        type: uint
+        doc: Size of the retired page in bytes.
+      -
+        name: status
+        type: u32
+        doc: Retirement status of the page.
+        enum: retired-page-status
+      -
+        name: max-pages
+        type: uint
+        doc: Maximum number of pages that can be retired.
 
 operations:
   list:
@@ -287,6 +328,37 @@ operations:
             - field
             - field-name
             - mode
+    -
+      name: get-retired-pages
+      doc: >-
+           Retrieve the pages retired on a retired-pages node, one entry per
+           page. The list is read once, when the dump starts.
+      attribute-set: retired-page-attrs
+      flags: [admin-perm]
+      dump:
+        pre: drm-ras-nl-pre-retired-pages
+        post: drm-ras-nl-post-retired-pages
+        request:
+          attributes:
+            - node-id
+        reply:
+          attributes:
+            - address
+            - size
+            - status
+    -
+      name: get-retired-pages-info
+      doc: >-
+           Retrieve the retired pages info of a retired-pages node.
+      attribute-set: retired-page-attrs
+      flags: [admin-perm]
+      do:
+        request:
+          attributes:
+            - node-id
+        reply:
+          attributes:
+            - max-pages
 
 mcast-groups:
   list:
diff --git a/drivers/gpu/drm/drm_ras.c b/drivers/gpu/drm/drm_ras.c
index c9707d69611d..618b6a44c95b 100644
--- a/drivers/gpu/drm/drm_ras.c
+++ b/drivers/gpu/drm/drm_ras.c
@@ -69,6 +69,14 @@
  *     Each field contains the uAPI defined enum string, its numerical value,
  *     and its mode bitmask, which encodes read/write capabilities.
  *
+ * 11. GET_RETIRED_PAGES: Dump the retired pages of a given node.
+ *     Userspace must provide Node ID.
+ *     Returns one entry per page with its address, size and status.
+ *
+ * 12. GET_RETIRED_PAGES_INFO: Get the retired pages info of a given node.
+ *     Userspace must provide Node ID.
+ *     Returns the maximum number of pages that can be retired.
+ *
  * Node registration:
  *
  * - drm_ras_node_register(): Registers a new node and assigns
@@ -121,6 +129,13 @@
  *     + The driver can optionally provide a pre_doit callback, telemetry_pre(),
  *       to enforce permissions checks on telemetry operations.
  *
+ * - RETIRED_PAGES:
+ *     + The driver must implement the query_retired_pages() callback, adding
+ *       each retired page of the node to the snapshot of the dump with
+ *       drm_ras_retired_pages_add().
+ *     + The driver can implement query_retired_pages_info() to report the
+ *       maximum number of pages that can be retired.
+ *
  * Netlink handlers:
  *
  * - drm_ras_nl_list_nodes_dumpit(): Implements the LIST_NODES
@@ -147,10 +162,26 @@
  * - drm_ras_nl_telemetry_list_fields_dumpit(): Implements the TELEMETRY_LIST_FIELDS
  *   dumpit operation, enumerating all telemetry fields and their supported
  *   access modes for a telemetry node.
+ * - drm_ras_nl_pre_retired_pages(): GET_RETIRED_PAGES dump start operation,
+ *   taking a snapshot of the retired pages of a specific node.
+ * - drm_ras_nl_get_retired_pages_dumpit(): Implements the GET_RETIRED_PAGES dumpit
+ *   operation, listing the retired pages of the snapshot.
+ * - drm_ras_nl_post_retired_pages(): GET_RETIRED_PAGES dump done operation,
+ *   freeing the snapshot.
+ * - drm_ras_nl_get_retired_pages_info_doit(): Implements the GET_RETIRED_PAGES_INFO
+ *   doit operation, fetching the retired pages info of a specific node.
  */
 
 static DEFINE_XARRAY_ALLOC(drm_ras_xa);
 
+/* State of a GET_RETIRED_PAGES dump */
+struct drm_ras_retired_pages_ctx {
+	/* Snapshot of the retired pages, taken when the dump starts */
+	struct drm_ras_retired_pages snapshot;
+	/* Index of the next page of @snapshot to dump */
+	u32 next;
+};
+
 /*
  * Per-command netlink context. Overlaid on the callback storage (cb->ctx) for
  * dumps and on genl_info (info->ctx) for doits. @node pins the node targeted by
@@ -162,6 +193,8 @@ struct drm_ras_ctx {
 	unsigned long restart;
 	/* Node targeted by a telemetry get/set doit */
 	struct drm_ras_node *node;
+	/* State of a retired pages dump */
+	struct drm_ras_retired_pages_ctx retired;
 };
 
 static_assert(sizeof(struct drm_ras_ctx) <= NETLINK_CTX_SIZE);
@@ -789,6 +822,208 @@ int drm_ras_nl_set_error_threshold_doit(struct sk_buff *skb, struct genl_info *i
 	return ret;
 }
 
+static struct drm_ras_node *get_retired_pages_node(const struct genl_info *info)
+{
+	struct nlattr *attr = info->attrs[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID];
+	struct drm_ras_node *node;
+
+	node = drm_ras_node_get(nla_get_u32(attr), DRM_RAS_NODE_TYPE_RETIRED_PAGES);
+	if (!node)
+		NL_SET_BAD_ATTR(info->extack, attr);
+
+	return node;
+}
+
+static int msg_put_retired_page(struct sk_buff *msg,
+				const struct drm_ras_retired_page *page)
+{
+	int ret;
+
+	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_ADDRESS, page->address);
+	if (ret)
+		return ret;
+
+	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_SIZE, page->size);
+	if (ret)
+		return ret;
+
+	return nla_put_u32(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_STATUS, page->status);
+}
+
+/**
+ * drm_ras_retired_pages_add() - Add a page to a retired pages snapshot
+ * @list: Snapshot passed to the query_retired_pages() callback
+ * @page: Retired page to add
+ *
+ * Return: 0 on success, or -ENOMEM if @list cannot grow.
+ */
+int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
+			      const struct drm_ras_retired_page *page)
+{
+	struct drm_ras_retired_page *pages;
+	u32 capacity;
+
+	if (list->count == list->capacity) {
+		capacity = max(16U, 2 * list->capacity);
+		pages = kvrealloc(list->pages, array_size(capacity, sizeof(*pages)), GFP_KERNEL);
+		if (!pages)
+			return -ENOMEM;
+
+		list->pages = pages;
+		list->capacity = capacity;
+	}
+
+	list->pages[list->count++] = *page;
+
+	return 0;
+}
+EXPORT_SYMBOL(drm_ras_retired_pages_add);
+
+/**
+ * drm_ras_nl_pre_retired_pages() - Take a snapshot of the retired pages
+ * @cb: Callback context for multi-part dumps
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int drm_ras_nl_pre_retired_pages(struct netlink_callback *cb)
+{
+	const struct genl_info *info = genl_info_dump(cb);
+	struct drm_ras_ctx *ctx = (void *)cb->ctx;
+	struct drm_ras_node *node;
+	int ret;
+
+	if (!info->attrs || GENL_REQ_ATTR_CHECK(info, DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID))
+		return -EINVAL;
+
+	node = get_retired_pages_node(info);
+	if (!node)
+		return -ENOENT;
+
+	ret = node->query_retired_pages(node, &ctx->retired.snapshot);
+	drm_ras_node_put(node);
+	if (ret)
+		kvfree(ctx->retired.snapshot.pages);
+
+	return ret;
+}
+
+/**
+ * drm_ras_nl_get_retired_pages_dumpit() - Dump the retired pages of a node
+ * @skb: Netlink message buffer
+ * @cb: Callback context for multi-part dumps
+ *
+ * Appends one message per retired page of the snapshot. The dump resumes from
+ * the next page after a buffer overflow.
+ *
+ * Return: 0 if all pages fit in @skb, -EMSGSIZE if the buffer filled up
+ *         (requires multi-part continuation), or a negative error code on
+ *         failure.
+ */
+int drm_ras_nl_get_retired_pages_dumpit(struct sk_buff *skb,
+					struct netlink_callback *cb)
+{
+	const struct genl_info *info = genl_info_dump(cb);
+	struct drm_ras_ctx *ctx = (void *)cb->ctx;
+	struct nlattr *hdr;
+	int ret = 0;
+
+	for (; ctx->retired.next < ctx->retired.snapshot.count; ctx->retired.next++) {
+		hdr = genlmsg_iput(skb, info);
+		if (!hdr) {
+			ret = -EMSGSIZE;
+			break;
+		}
+
+		ret = msg_put_retired_page(skb, &ctx->retired.snapshot.pages[ctx->retired.next]);
+		if (ret) {
+			genlmsg_cancel(skb, hdr);
+			break;
+		}
+
+		genlmsg_end(skb, hdr);
+	}
+
+	return ret;
+}
+
+/**
+ * drm_ras_nl_post_retired_pages() - Free the retired pages snapshot
+ * @cb: Callback context for multi-part dumps
+ *
+ * Return: 0.
+ */
+int drm_ras_nl_post_retired_pages(struct netlink_callback *cb)
+{
+	struct drm_ras_ctx *ctx = (void *)cb->ctx;
+
+	kvfree(ctx->retired.snapshot.pages);
+
+	return 0;
+}
+
+/**
+ * drm_ras_nl_get_retired_pages_info_doit() - Query the retired pages info of a node
+ * @skb: Netlink message buffer
+ * @info: Generic Netlink info containing attributes of the request
+ *
+ * Return: 0 on success, or negative errno on failure.
+ */
+int drm_ras_nl_get_retired_pages_info_doit(struct sk_buff *skb,
+					   struct genl_info *info)
+{
+	struct drm_ras_retired_pages_info pages_info = {};
+	struct drm_ras_node *node;
+	struct sk_buff *msg;
+	struct nlattr *hdr;
+	int ret;
+
+	if (!info->attrs || GENL_REQ_ATTR_CHECK(info, DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID))
+		return -EINVAL;
+
+	node = get_retired_pages_node(info);
+	if (!node)
+		return -ENOENT;
+
+	if (!node->query_retired_pages_info) {
+		ret = -EOPNOTSUPP;
+		goto put_node;
+	}
+
+	ret = node->query_retired_pages_info(node, &pages_info);
+	if (ret)
+		goto put_node;
+
+	msg = genlmsg_new(NLMSG_GOODSIZE, GFP_KERNEL);
+	if (!msg) {
+		ret = -ENOMEM;
+		goto put_node;
+	}
+
+	hdr = genlmsg_iput(msg, info);
+	if (!hdr) {
+		ret = -EMSGSIZE;
+		goto free_msg;
+	}
+
+	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX_PAGES, pages_info.max_pages);
+	if (ret)
+		goto cancel_msg;
+
+	genlmsg_end(msg, hdr);
+
+	drm_ras_node_put(node);
+
+	return genlmsg_reply(msg, info);
+
+cancel_msg:
+	genlmsg_cancel(msg, hdr);
+free_msg:
+	nlmsg_free(msg);
+put_node:
+	drm_ras_node_put(node);
+	return ret;
+}
+
 /**
  * drm_ras_nl_pre_telemetry - Look up the telemetry node and enforce permissions
  * @ops: Generic netlink operations
@@ -1106,7 +1341,6 @@ int drm_ras_node_register(struct drm_ras_node *node)
 	if (!node->device_name || !node->node_name)
 		return -EINVAL;
 
-	/* Currently, only Error Counter and Telemetry endpoints are supported */
 	switch (node->type) {
 	case DRM_RAS_NODE_TYPE_ERROR_COUNTER:
 		/* Mandatory entries for Error Counter Node */
@@ -1118,6 +1352,10 @@ int drm_ras_node_register(struct drm_ras_node *node)
 		if (!node->telemetry_get || !node->telemetry_fields)
 			return -EINVAL;
 		break;
+	case DRM_RAS_NODE_TYPE_RETIRED_PAGES:
+		if (!node->query_retired_pages)
+			return -EINVAL;
+		break;
 	default:
 		return -EINVAL;
 	}
diff --git a/drivers/gpu/drm/drm_ras_nl.c b/drivers/gpu/drm/drm_ras_nl.c
index 589c6445eff7..3fadd8742760 100644
--- a/drivers/gpu/drm/drm_ras_nl.c
+++ b/drivers/gpu/drm/drm_ras_nl.c
@@ -59,6 +59,16 @@ static const struct nla_policy drm_ras_telemetry_list_fields_nl_policy[DRM_RAS_A
 	[DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID] = { .type = NLA_U32, },
 };
 
+/* DRM_RAS_CMD_GET_RETIRED_PAGES - dump */
+static const struct nla_policy drm_ras_get_retired_pages_nl_policy[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID + 1] = {
+	[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID] = { .type = NLA_U32, },
+};
+
+/* DRM_RAS_CMD_GET_RETIRED_PAGES_INFO - do */
+static const struct nla_policy drm_ras_get_retired_pages_info_nl_policy[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID + 1] = {
+	[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID] = { .type = NLA_U32, },
+};
+
 /* Ops table for drm_ras */
 static const struct genl_split_ops drm_ras_nl_ops[] = {
 	{
@@ -126,6 +136,22 @@ static const struct genl_split_ops drm_ras_nl_ops[] = {
 		.maxattr	= DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
+	{
+		.cmd		= DRM_RAS_CMD_GET_RETIRED_PAGES,
+		.start		= drm_ras_nl_pre_retired_pages,
+		.dumpit		= drm_ras_nl_get_retired_pages_dumpit,
+		.done		= drm_ras_nl_post_retired_pages,
+		.policy		= drm_ras_get_retired_pages_nl_policy,
+		.maxattr	= DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID,
+		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DUMP,
+	},
+	{
+		.cmd		= DRM_RAS_CMD_GET_RETIRED_PAGES_INFO,
+		.doit		= drm_ras_nl_get_retired_pages_info_doit,
+		.policy		= drm_ras_get_retired_pages_info_nl_policy,
+		.maxattr	= DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID,
+		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
+	},
 };
 
 static const struct genl_multicast_group drm_ras_nl_mcgrps[] = {
diff --git a/drivers/gpu/drm/drm_ras_nl.h b/drivers/gpu/drm/drm_ras_nl.h
index 7a1cba70fd50..9d6c43279eb1 100644
--- a/drivers/gpu/drm/drm_ras_nl.h
+++ b/drivers/gpu/drm/drm_ras_nl.h
@@ -17,6 +17,8 @@ int drm_ras_nl_pre_telemetry(const struct genl_split_ops *ops,
 void
 drm_ras_nl_post_telemetry(const struct genl_split_ops *ops,
 			  struct sk_buff *skb, struct genl_info *info);
+int drm_ras_nl_pre_retired_pages(struct netlink_callback *cb);
+int drm_ras_nl_post_retired_pages(struct netlink_callback *cb);
 
 int drm_ras_nl_list_nodes_dumpit(struct sk_buff *skb,
 				 struct netlink_callback *cb);
@@ -34,6 +36,10 @@ int drm_ras_nl_telemetry_get_doit(struct sk_buff *skb, struct genl_info *info);
 int drm_ras_nl_telemetry_set_doit(struct sk_buff *skb, struct genl_info *info);
 int drm_ras_nl_telemetry_list_fields_dumpit(struct sk_buff *skb,
 					    struct netlink_callback *cb);
+int drm_ras_nl_get_retired_pages_dumpit(struct sk_buff *skb,
+					struct netlink_callback *cb);
+int drm_ras_nl_get_retired_pages_info_doit(struct sk_buff *skb,
+					   struct genl_info *info);
 
 enum {
 	DRM_RAS_NLGRP_ERROR_REPORT,
diff --git a/include/drm/drm_ras.h b/include/drm/drm_ras.h
index 76bdcc6f96a5..26bc9006f0d7 100644
--- a/include/drm/drm_ras.h
+++ b/include/drm/drm_ras.h
@@ -28,6 +28,41 @@ struct drm_ras_telemetry_field {
 	u32 mode;
 };
 
+/**
+ * struct drm_ras_retired_page - A retired page reported by a driver
+ */
+struct drm_ras_retired_page {
+	/** @address: Device address of the page. */
+	u64 address;
+	/** @size: Size of the page in bytes. */
+	u64 size;
+	/** @status: Retirement status (enum drm_ras_retired_page_status). */
+	enum drm_ras_retired_page_status status;
+};
+
+/**
+ * struct drm_ras_retired_pages - A snapshot of the retired pages of a node
+ *
+ * Owned by drm-ras. Drivers only add pages to it with
+ * drm_ras_retired_pages_add().
+ */
+struct drm_ras_retired_pages {
+	/** @pages: Array of the retired pages. */
+	struct drm_ras_retired_page *pages;
+	/** @count: Number of pages in @pages. */
+	u32 count;
+	/** @capacity: Number of pages @pages can hold. */
+	u32 capacity;
+};
+
+/**
+ * struct drm_ras_retired_pages_info - Retired pages info of a node
+ */
+struct drm_ras_retired_pages_info {
+	/** @max_pages: Maximum number of pages that can be retired. */
+	u64 max_pages;
+};
+
 /**
  * struct drm_ras_node - A DRM RAS Node
  */
@@ -184,6 +219,34 @@ struct drm_ras_node {
 	int (*telemetry_set)(struct drm_ras_node *ep, u64 *field, s64 *value,
 			     s64 *status);
 
+	/* Retired-Pages Related Callbacks */
+
+	/**
+	 * @query_retired_pages:
+	 *
+	 * This callback is used by drm-ras to take a snapshot of the retired
+	 * pages of a node. It must add each retired page of the node to @list
+	 * with drm_ras_retired_pages_add().
+	 *
+	 * The @query_retired_pages is a mandatory callback for
+	 * retired_pages_node.
+	 *
+	 * Returns: 0 on success, negative error code on failure.
+	 */
+	int (*query_retired_pages)(struct drm_ras_node *node,
+				   struct drm_ras_retired_pages *list);
+
+	/**
+	 * @query_retired_pages_info:
+	 *
+	 * This callback is used by drm-ras to query the retired pages info of a
+	 * node.
+	 *
+	 * Returns: 0 on success, negative error code on failure.
+	 */
+	int (*query_retired_pages_info)(struct drm_ras_node *node,
+					struct drm_ras_retired_pages_info *info);
+
 	/** @priv: Driver private data */
 	void *priv;
 
@@ -209,12 +272,17 @@ int drm_ras_node_register(struct drm_ras_node *node);
 void drm_ras_node_unregister(struct drm_ras_node *node);
 int drm_ras_nl_error_event(struct drm_ras_node *node, u32 error_id, const char *error_name,
 			   u32 value);
+int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
+			      const struct drm_ras_retired_page *page);
 #else
 static inline int drm_ras_node_register(struct drm_ras_node *node) { return 0; }
 static inline void drm_ras_node_unregister(struct drm_ras_node *node) { }
 static inline int drm_ras_nl_error_event(struct drm_ras_node *node, u32 error_id,
 					 const char *error_name, u32 value)
 { return 0; }
+static inline int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
+					    const struct drm_ras_retired_page *page)
+{ return 0; }
 #endif
 
 #endif
diff --git a/include/uapi/drm/drm_ras.h b/include/uapi/drm/drm_ras.h
index 56e0588af5d5..834741da2459 100644
--- a/include/uapi/drm/drm_ras.h
+++ b/include/uapi/drm/drm_ras.h
@@ -12,12 +12,14 @@
 
 /*
  * Type of the node. The error-counter nodes expose reliability counters for a
- * hardware/software component, and telemetry nodes expose an interface for
- * reading and writing telemetry values to a device.
+ * hardware/software component, telemetry nodes expose an interface for reading
+ * and writing telemetry values to a device, and retired-pages nodes list the
+ * memory pages that have been taken out of service.
  */
 enum drm_ras_node_type {
 	DRM_RAS_NODE_TYPE_ERROR_COUNTER = 1,
 	DRM_RAS_NODE_TYPE_TELEMETRY,
+	DRM_RAS_NODE_TYPE_RETIRED_PAGES,
 };
 
 /*
@@ -28,6 +30,21 @@ enum drm_ras_telemetry_field_mode {
 	DRM_RAS_TELEMETRY_FIELD_MODE_WRITE = 2,
 };
 
+/**
+ * enum drm_ras_retired_page_status - Status of a retired page.
+ * @DRM_RAS_RETIRED_PAGE_STATUS_RETIRED: The page is reserved and out of
+ *   service.
+ * @DRM_RAS_RETIRED_PAGE_STATUS_PENDING: The retirement is queued, but the
+ *   reservation is not complete yet.
+ * @DRM_RAS_RETIRED_PAGE_STATUS_FAILED: The reservation failed, and the page
+ *   may still be in use.
+ */
+enum drm_ras_retired_page_status {
+	DRM_RAS_RETIRED_PAGE_STATUS_RETIRED = 1,
+	DRM_RAS_RETIRED_PAGE_STATUS_PENDING,
+	DRM_RAS_RETIRED_PAGE_STATUS_FAILED,
+};
+
 enum {
 	DRM_RAS_A_NODE_ATTRS_NODE_ID = 1,
 	DRM_RAS_A_NODE_ATTRS_DEVICE_NAME,
@@ -73,6 +90,17 @@ enum {
 	DRM_RAS_A_TELEMETRY_ATTRS_MAX = (__DRM_RAS_A_TELEMETRY_ATTRS_MAX - 1)
 };
 
+enum {
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID = 1,
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_ADDRESS,
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_SIZE,
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_STATUS,
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX_PAGES,
+
+	__DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX,
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX = (__DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX - 1)
+};
+
 enum {
 	DRM_RAS_CMD_LIST_NODES = 1,
 	DRM_RAS_CMD_GET_ERROR_COUNTER,
@@ -83,6 +111,8 @@ enum {
 	DRM_RAS_CMD_TELEMETRY_GET,
 	DRM_RAS_CMD_TELEMETRY_SET,
 	DRM_RAS_CMD_TELEMETRY_LIST_FIELDS,
+	DRM_RAS_CMD_GET_RETIRED_PAGES,
+	DRM_RAS_CMD_GET_RETIRED_PAGES_INFO,
 
 	__DRM_RAS_CMD_MAX,
 	DRM_RAS_CMD_MAX = (__DRM_RAS_CMD_MAX - 1)
-- 
2.56.0

