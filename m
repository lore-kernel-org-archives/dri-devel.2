Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8146606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NG4d5tWE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CFE010EEDE;
	Fri, 11 Dec 2026 19:49:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA3D9113578;
 Fri, 11 Dec 2026 19:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797018565; x=1828554565;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=W363I+qzDXCIXm7DlRiKzz8V83Q2vqPDGKwe06fgn3s=;
 b=NG4d5tWEbo1+kTEeGCSTBQxEvlZ5scz9mZ9sncmmognqpJU3iKh0WIuT
 l62Qf6Caev7dU4Jyt8Dk25MenMMmQi6xrtgyEiMcqFqUt9lrTqE/niDAj
 mCMffcf7yHlfnUZljDduAm8cs4kXsYTI/zDRM1UDO26yGc+gbcUuXDZbY
 uLIoYgJL+eKP/n72Pt0pciBCAjGspLkNaGRnXilrpgGpEuQ2uQiqpQVOi
 Bp6j54Swmteq2Q/4id9g0QOAZ9JozUSq8IcSYks1l9PtwbCVlN6AHCDju
 mWEsI2Lz5t8VpuWJWcfs1uWuuFZU6Jk5Jtp5EuY11rEn9rv6xQIvbqyCo Q==;
X-CSE-ConnectionGUID: 8Jtb7b3MSFyHHJwDSLwQZQ==
X-CSE-MsgGUID: 8IomxeJRR9uTZwXFestIhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6066209"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6066209"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:49:24 -0800
X-CSE-ConnectionGUID: SBJMfVsjSga6cwClMcCopg==
X-CSE-MsgGUID: +MFu3XrCTnOLFPVv8Eutxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15962382"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:49:25 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:49:24 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 11:49:23 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.22) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:49:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KJyen5d1LubeBlfUPt44Lf3FY2XI8T+C2wmuJ8gUOBInWlfuWKlPF34o3jJF7f60C4Xd4KtAqXbXMsbvoCUYuBD6SfUe+wcZJviFVpY0tgxRWTLbLiFv2HarQiWEATxt+/Ao391XkSG8HrQ6Ie53uTlsHQ2FkB7S3VOSpEUYgzXQudEtY0Z5Y8xBZdm+R5BBhamlMvV66fvv9f9A6UaY89e/49Jg2LzrtgPgNs2XRyyIn9wvLbkEzUQO5/RaA+ejf5qwNsh+6c5YDovt96/shhMtvmu6TMlKpP+wcKTP9EuPu43Rx/GLyMNbUGjqiIooDWOt+TxF5MO06SbNEIBQxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W363I+qzDXCIXm7DlRiKzz8V83Q2vqPDGKwe06fgn3s=;
 b=UI9TYurbupukKVXH6HMD7/hOJOTGrv2W/7PN9AP9EmqEtFH10dPvPMdH4CjvH/13qebcA+6S+oYigB/r7poOLD4zVrVGREt90fq4UN94N8zxpjONmeK/3WROWzBNFXCMRZS1j9Beh+ZJTpDzU8pYEghu3m3YM171sLG5hfeKkeuEwo4A4mvAUIZh4/KkOy5vzkXQ5nLwuYhNeMJ0DlxhesQXA0gl66vdK5v1wrjQXfUNiDi9Kte2JpLEzXmoTfV+b9eJN/nECeEbWPtDswF7/hp0EkJKsXakwThJ6TWN+vQyJt/fUfl3lJrxpa1jATfqBsqGhUqdPCJJQlgo132tYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SN7PR11MB6995.namprd11.prod.outlook.com (2603:10b6:806:2ae::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 19:49:17 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 19:49:17 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <linux-doc@vger.kernel.org>, Riana Tauro
 <riana.tauro@intel.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Donald Hunter <donald.hunter@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 1/2] drm/ras: Show retired page addresses in hex
Date: Fri, 11 Dec 2026 14:49:12 -0500
Message-ID: <20261211194910.3856703-5-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211194910.3856703-4-rodrigo.vivi@intel.com>
References: <20261211194910.3856703-4-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ2P221CA0007.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:a03:5db::18) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SN7PR11MB6995:EE_
X-MS-Office365-Filtering-Correlation-Id: 83d9e791-e3cc-43ab-2050-08df57bfd747
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|11063799006|6133799003|261009223027099003|22082099003|18002099003|260925021311599003|260925022911599003|260925021911599003|261022075727099003|261026121527099003|261028144727099003|56012099006|261026140227099003|261022105027099003|10067099003|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: V3VDLKUjH6+9TEVjrPAILxAN0eZnr7c2Vd/dPJB+iZgP9C7X/CQ9BLOBgO0nojBF5qZITeNylsYu485gMGlWT7MfvbOtF/aXDgqsRmoT08uBc6+grmRs69VIBQTj+Gn7rM+3eyCGILHKaFuVlyxWTFoCIdqvI6GWA9r4WOFcqVvaQ3pXicMtDq4kl9X7yGYeRmHhXvT3aplWGxNvCqD3Rtmc9yA1mhGF3vLgHyiOxptCVnq0Nj/O/iSfFISvZ/1CoFTextmm63wYueFFCmEFtPVIRKF6PFeY5CTb9iUBiogj7tRKQwBZnR7NX1lAB6DJpvKMCx/ZlJFK5JBvZOVODDrzn25w2dZAdR41s/DRWWtaAIJvQNDNFOBJdvRpR0RPFAT/BlWspxXdkp7GVntzR4A4o+eM43qo+Ci1zA8du1oaUk6PsXrBN59u/I8QzGP5SIN26fVXGZ4viRqb2YfmAIshpEwjvZvfXfdncZQwOPUUL4nS+vTltUi/og3j/EAtxrmhZQcoljKFct+z8tei7QDv0pvf+MHYrsU2j4r8p0MHMJcc1+gdx5mUXU6fSXnFv2S/HhIHh+0PByitp5wIb5qCnjdExVy3KwU2CpN6wNVNM0ZaS/bpdGtGUT9yVO9xWt2/KUR/JQ9morCnv6wEPMx7vhDtGZvj5Ai0i8yoUTQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(261022075727099003)(261026121527099003)(261028144727099003)(56012099006)(261026140227099003)(261022105027099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fGU/e6/W/si1fjMRvHtdB49a90YiRdxMtEXoUfe+xGAYiNAvMDOeuQqDgktD?=
 =?us-ascii?Q?S718+55csCFP2Zf4MCeStNiNTFoITCPSZPc+LLQtsl5ucBQUx70TUGnbIvXz?=
 =?us-ascii?Q?Nboz3ZJHqWly04bvSLRXrqPSo/4Jl+Hq3zTZH5Wi0WIcuqEVp575s5w07ZUx?=
 =?us-ascii?Q?ZutVAVup0lmlDUj9aCWhPhiRtzPZD3ihVeaCe3jEnAdJAJWJ/XzFW366UGUk?=
 =?us-ascii?Q?oVfGowSVhAYHTMEAftk2PJDKSbeFAmy9vh7P0uJ2k9wk2MGjyOu8zkb7NXBm?=
 =?us-ascii?Q?2dEraU5ayljmpDRm2mreF7v/aR7mJpOz3nHQ3S60fLkYIFgbasz9/70wj0Ob?=
 =?us-ascii?Q?t6Ker5A4j5GqM0MxckUkAu5tjVMJWhh77ZMwVT4O3sBAUPyFBJaTPF20Cl2/?=
 =?us-ascii?Q?1JWXXkMIUOeazoIYgjxGY1mmC3lurmvEWgjcwfiZAe/d2lu82KkKjarYE9mD?=
 =?us-ascii?Q?6NInf+6IezbkCSh11/idGis7d2B0tBQRPn0dHCvE9W8iEaFpK+7xcZaFmMSJ?=
 =?us-ascii?Q?BRPyk0Vf//MdQWQuP6Q59qIFW6j5m2pwHKmhOkHEWGRV74dVL2Y0cXNjdIUi?=
 =?us-ascii?Q?+i7Kqd+xhPs25YjdyEHWt+50/fl8wb31KGbRhNh+814XSUyKtNbdYknvSjkg?=
 =?us-ascii?Q?vQuWH/QLUkp0UqboNOnI9xiCuL03FlsCfqCUvDgi2Vi1FD2qxHmqj+GeZZ/E?=
 =?us-ascii?Q?LU8KZ0mX/XHhCX33M9A3WH5kgwuD/qSd2mbL0fPIHxglJJaoFAMfPVnY1M6u?=
 =?us-ascii?Q?UESXltl9GiwpXb7gJhxI9BhJoqBlCaHgM8BNyfmYM08MYBWqz9FkngrbIc65?=
 =?us-ascii?Q?/kQKf7r58dATSm9rwQNzMMIvgAybax+pRvU1gXtk/XhOSbbxgmec+/4aqCFz?=
 =?us-ascii?Q?qGK9tGiun+cgkiz0btrAB0qWBRPbBao++F0NMSYXoqIEe5irWzl8GPm/7F6r?=
 =?us-ascii?Q?U/G07ZD3tFbo7MRczOj6EL66YiSehnyUWvwTigodr5zlH8thDXvHWdep6+Ap?=
 =?us-ascii?Q?Kk03sOVHd+QfQ2ErroRSXNF+GIPS2KIEGrtBROSXsGBlpmVdls2pC3hEgYFK?=
 =?us-ascii?Q?N1y4D0919xnE5+ahEVA2Esluf2qfqZYGmqrvnITUUNrJiwor2JPg73tJLd+d?=
 =?us-ascii?Q?XLgGbR01jWzFqjOI8s3ptA8YW4enDa1nsGsycQIx6Iv4iCtMiAbqEbFtgS6p?=
 =?us-ascii?Q?J+bsqTL/EB9+IQJC+jjpex9YzvaXA511SKXNFdBu5y6a60XVMX8x2ZWZxToo?=
 =?us-ascii?Q?Q4oN6Q9O9BWJczb8Lz2tSUdIUPUWZbZaBP0jOxpAgsKeI1t9AYkqG8GaEeI3?=
 =?us-ascii?Q?SNbGCKjW/zTw8WUaa9fwyNmtVGOldJ9tMBOXQqMQfN69zRHR0744hagTO2Ub?=
 =?us-ascii?Q?+HQNADFvI50vw1Bx6QzG61a+Za349vsHv4THGIrMk+Vk4zcCbfe0DOxqQzM1?=
 =?us-ascii?Q?HtIs6c4vHTgnboNkq25m+JQ3zI9sVfzB+7enPInoYugfqiXNn8Q88HXI59dy?=
 =?us-ascii?Q?UAL+veRtO/t061MVK76I92UapBWL6nYoyafYqFOWQh6CbZBgMpMsAaC0wXBE?=
 =?us-ascii?Q?kiXW4AJTI4qt6NSJX049hTkTZZfUzOsG3WDpc/Yejc396cXcqJUZ6HCk115s?=
 =?us-ascii?Q?yu5Eii4uS6RHInitE4UMfvJdYLgVBiJ+QhiE4TkM3p8s8PH5wbPSarVUXGpM?=
 =?us-ascii?Q?btNs4BMARATyju/vwiMH5zkKFKEij84a+uLG+WuTyhZ7CxFw8zTwg+VsTgrl?=
 =?us-ascii?Q?dajlXMoMLA=3D=3D?=
X-Exchange-RoutingPolicyChecked: Dwy98itOOPOwZpyzOrjqhFLzymsTUAIFOlR7rpUVIxW/oCiPcJPek3GRoV//WMK9vEIbwnBL9o8dkPSh7QJ2BGt10eXBmjx0pxvV6LfKrB2MbJwVRFxgaPuZccCJsweerIJPVKph60/+zODJYKyekFnVQgp29FeoDoT40sxim+s3XLXslO3DT0O7AqZl9Tngw9sJpwu4+dsgibGIRWStXijJgWkeUgkVAwddKsiBNXLyW9m+csczA9fbIS+S2crjnCUKjLspfRh7P8fTvanAOQkBAIffIzTbbQgBa1bN5IqzW/YMUNkydWq9P9nKzET3HhY7sZoHsqh3zSAmOjpRiw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 83d9e791-e3cc-43ab-2050-08df57bfd747
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:49:17.4914 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vcir/ygEUq8HixfNCNT9Jivbek2fWuGiltqenYDnP17xu5pFzYc5qbvc0Ijnv2X0dcqufQxEJo0YBXAaN1qF0w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6995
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

Add display-hint: hex to the retired page address, so tools like ynl
show it in hex, as addresses usually are. The hint only affects how
the value is shown, so the uAPI and the generated code do not change.

Suggested-by: Riana Tauro <riana.tauro@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 Documentation/gpu/drm-ras.rst            | 4 ++--
 Documentation/netlink/specs/drm_ras.yaml | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/gpu/drm-ras.rst b/Documentation/gpu/drm-ras.rst
index edc2436c2ddc..e57b4048b5e4 100644
--- a/Documentation/gpu/drm-ras.rst
+++ b/Documentation/gpu/drm-ras.rst
@@ -162,8 +162,8 @@ Example: List the retired pages of a given node
 .. code-block:: bash
 
     sudo ynl --family drm_ras --dump get-retired-pages --json '{"node-id":2}'
-    [{'address': 12806983680, 'size': 4096, 'status': 'retired'},
-     {'address': 12806987776, 'size': 4096, 'status': 'retired'}]
+    [{'address': '0x2fb5b1000', 'size': 4096, 'status': 'retired'},
+     {'address': '0x2fb5b2000', 'size': 4096, 'status': 'retired'}]
 
 Example: Query the maximum number of retired pages of a given node
 
diff --git a/Documentation/netlink/specs/drm_ras.yaml b/Documentation/netlink/specs/drm_ras.yaml
index 7cab42685568..d74fa7d229b3 100644
--- a/Documentation/netlink/specs/drm_ras.yaml
+++ b/Documentation/netlink/specs/drm_ras.yaml
@@ -168,6 +168,7 @@ attribute-sets:
         name: address
         type: uint
         doc: Device address of the retired page.
+        display-hint: hex
       -
         name: size
         type: uint
-- 
2.56.0

