Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6668606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mw6xlxmR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3ABC113570;
	Fri, 11 Dec 2026 19:54:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A42B113557;
 Fri, 11 Dec 2026 19:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797018891; x=1828554891;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=xG8/I3Qpv37eM1AORFTvQgGGKfg9VByNbaOc2w9WVtU=;
 b=Mw6xlxmRCefCIzYqCbUsqJpFvsskld6u+8iWTNVcuHtU01XbH1621pUE
 I52tY8+fhHHPjVKR1CuUsLAiNh7jkDyGqN9OJGMK2DNtM/+ZXkoG97ZVJ
 vyFDiePDvekanzE3E2MU8Y5BRcNv/k8M4uLhVidbK8qnOri8dM6fru7pU
 rWvFmu8BBUK1bm1Y5AWC7BKRcFe0g76W2ktykqIcnBqB7olvZNkHPOvo3
 B1MI49o89n5/AF+CQxSizrv/+yNRbKE6dFj5K/ZhgPOy7e6Ovche1n/QL
 wJx2dneVbGWpz+o0dmcnV5sJWCu2sYfood0DzcZ/bQszg/JLbvNwdFQMv A==;
X-CSE-ConnectionGUID: R7ECxHX+Ts+jnvfyJC1ytw==
X-CSE-MsgGUID: ZmPAlzQLT7aqNRTPXSdLog==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6066843"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6066843"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:54:50 -0800
X-CSE-ConnectionGUID: z9wWl5zFQ7ClRFM9mqBEKg==
X-CSE-MsgGUID: UiKeQW+3S1aBsJWjZ/tEEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15963611"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:54:50 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:54:49 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 11:54:49 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.4) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:54:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VQAtPwmrwf3fSMO8aZfbddkjuazm++L0qNyaFYtpOxDf0ksStCwANGvgnOrS9ziaFp7NkFHzfX5TFvsbt3xZdyidkwpNlJpFBeyMFbFZcnjlsQjNxLEupd9qir2jHBD2cLbZ43lXupxA/hSxtLSFcypHTTb2tmEGoFGF9wRshiGeuheVFmqHrcu3dmcZKy2O38nXi6sn9QkHKePFVzIxx3A+b40WE6RPHcL02YH+AVA58giqoiDEzRh86mqfL+KIk5dUQ0NeZ8D37REKTEWLhCfHgdIRt3zddbZsboCgScVZuY7S3lxJz/fQgzyS7/E6u2vmgLkcSVL41NDtqPlKrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xG8/I3Qpv37eM1AORFTvQgGGKfg9VByNbaOc2w9WVtU=;
 b=eE3Ysicypc7IFZwbSny9mtQpTyezJQVQPKxLtl197ZJhCW805NEyfaFHsWZK+jGJh+ie5bWRhMplP25QFsPfxja3vHV5MsGDQ1dml0PtpXlA+w9PvFgvb4nTA23573oNNQF5XUE3Q0k8gVMT6wuYoYWmEv9T/eAE82UN3wMPhjEhwD/FHIjY26MJfip+We8yTsDitkXvB9eOfrAoO0aYUhnl6c4Z1MhfNeST+YZ/c6Vlz8XH8RUzQ21yc1mn6gI4AYzYYfhRr61KEn3pwwPEVIbaLIonhyEKxYBgfHo5aPoKj/QuD7Hb2vt5LcN74EwaBxMQGfcB4Na1d9wE+Mfu0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 LV2PR11MB864032.namprd11.prod.outlook.com (2603:10b6:408:3a9::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 19:54:39 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 19:54:39 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <dri-devel@lists.freedesktop.org>, <netdev@vger.kernel.org>
CC: <intel-xe@lists.freedesktop.org>, <linux-doc@vger.kernel.org>, "Donald
 Hunter" <donald.hunter@gmail.com>, Jakub Kicinski <kuba@kernel.org>, "Riana
 Tauro" <riana.tauro@intel.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 1/3] tools: ynl: apply display-hint to uint and sint
Date: Fri, 11 Dec 2026 14:54:33 -0500
Message-ID: <20261211195431.3860301-6-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211195431.3860301-5-rodrigo.vivi@intel.com>
References: <20261211195431.3860301-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR04CA0009.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0::19) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|LV2PR11MB864032:EE_
X-MS-Office365-Filtering-Correlation-Id: f3940cfb-d3b7-4438-699e-08df57c09749
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|10067099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|261028144727099003|18002099003|11063799006|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: nZvj6qO70VDXdJk71j4e32UYEY6hOJZ6lg1CGKXbpGahoH8RYJmIfyrzgw4iTqwo+uwRvKnk7imc4+UmOpUjSqGqMfMpOQOFRtBS0Zvworrbdz03l4kj9a1UaYzY4IRbsQRwm65ps/MA87K2n5yEv6co23oNMHIxecGUY2iugVSzh2wzOiVj3fr50hoRNYZWkNLHmBpd3woMIcMZktiB1ip9vAZNGGPtsj3f9I4c9Z2ADoqjqH/OmREfhtxhULo0sYxu0NDXX3faOc0pZIjJOIueaxrALv2Ij85gkcvTKpds3JRSZZ+AUsMNflASzRUSE5UDKAFyRoTFVUh2o4WMFbUIVbb8WaDvlbqXaX4kAJZNPkXDw/4sQsTzD5UK8mZ27RzGen22oNHuimLHaZT9IzX7Y7mTN9eOb5ZaWRSn7QICM5nX34pKN9MvdyMoZSP6X4Y9+hIIcse/o+zKRkOBEHuaoThNoWDlD2HFakfhdJhTJGkjjJW0aSnuLIGopVQBtMpaP3lsz6SNdSckOJGX6BS4+yEJJti8PxPJhQSTkTME4OSRuMEHfFulCV6icDf/MLt0HoI/xgY3hLnLjlTLQ5FhwynWFLmPq1DQKeDqShfqQMQoauHNzzArbw6ldaGSvU83L3AxSq00T6WFePFOR03GI/PraWCMleQYpqyPgTo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(10067099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261028144727099003)(18002099003)(11063799006)(56012099006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?84WfpimUa5ugboB3gxYIFBz7nLpiFcVAXdPOCCqaVa00RRyd0rEJRQVEQmg4?=
 =?us-ascii?Q?rFzyBavfxCf7Xcp+cSozJpLQ6zNDAQCoZAahh7vtMTA805cr+l+D/LFy2UUo?=
 =?us-ascii?Q?V+5C2q0QoR73GCtrXzVrESoczPr+sdd1cHXBYfU0aejCB3w2W4JOGsK5rhDt?=
 =?us-ascii?Q?zkicStGWS4mSpLEnebk5jYnAbEZOTTDCaU8SkJub0NBdG79yE21fKrLYI9VX?=
 =?us-ascii?Q?BKhWKziCs5R907phWuYHXr3JQ6lanba7wDpcfAXmnyxvBzU15hHtlZVGq6mV?=
 =?us-ascii?Q?LoVVHNIt24K50ARvpnuupn9VFHnVLvrCzPXIIDqmzYRoq30qSij58CAa4lqF?=
 =?us-ascii?Q?ofzevTVNXptJ2bv48NvW1E8KKR2AGVSloCp6QBNELV6mWJvalv/35k/kwKSe?=
 =?us-ascii?Q?MWYnUdcElMUP/2IkSot1YStQwAcsYwcjSTHYBurQbYH9zsRATwsf248cq+pN?=
 =?us-ascii?Q?vEa2g2y7bRSrXO5+NgN5ca+qd1ubJH6yqOWlnz9GFnoixpkYjrnyH3bOzxrU?=
 =?us-ascii?Q?cKfhz8tHai14zxf3kfO+zyOdILgku7TT3cYFoqGCaDaMRH0sWn3Ya/zSpuWS?=
 =?us-ascii?Q?/oUJe7x/ThayRZg8PMcCfQf+6YUDCYH6A6eTfuhjybcJD24YQyjHaReoofew?=
 =?us-ascii?Q?VctRAtprPLNpHLTCM7vHf1ZkzKKhNbxzEaYKn7foYxohvJTc4w4NMD4f6wrX?=
 =?us-ascii?Q?Vol/PkaOp/YIO+x9FlPljNKQZ/ifEbebHCEL99i/fZ34OWzW96chqkPkv/3N?=
 =?us-ascii?Q?4ngrpM/XWcIt+f999kbq8UhSH6mEMEta0w5zBeJSWNizIHQUvyp28dBe1Vgc?=
 =?us-ascii?Q?W6lbr2q+k6Z6lIdVzWktHa/+9NKBp/1s74/2udIvS2p5IxRMZC2WGpE16rYl?=
 =?us-ascii?Q?gGB9Afw+uDahDe164F7upjiywCHwnKSNC+elF+IjxKiPCIf/YKZsVlIoy3KE?=
 =?us-ascii?Q?jgak775wVmT8qEyO3iGGGMikG4kDbBlT6VfqaTxIGDZKxCmAZvoh+knOql1O?=
 =?us-ascii?Q?6Rxc5qRGuOK4X3Xa0R61uYCx/2b6ns/FHmc7APsDjWjClnRmViFnx42TWtwd?=
 =?us-ascii?Q?qLajZJzffDJJ0EJ1z+EP39FDO7F15Uyz2iKhxJjNfGdscNN1As42MDLrf+mw?=
 =?us-ascii?Q?aCmVJ9SaEfZNGWDG3aDFcj9wNQvT46gQh/ftfFluEiNivbxkJo6Mya2Okvua?=
 =?us-ascii?Q?AhB1iXED99QZMynaWN5tBeEonqTPxdWty/J/tDm1RwDCkZCEavCMGeGmyHmA?=
 =?us-ascii?Q?o+D7OE9RjmvKG3g/scnNG4NOcBr4EOv90KlHR5zCls+r5S/HksAJRPUrRAb6?=
 =?us-ascii?Q?JyzxTGpaNZVqfrz+U5jA3DvgUrDVGuXtN/YL8d8g2gIIPPXwx9kI9pqA/OVD?=
 =?us-ascii?Q?pnxt2YTPXqbA9Bb02l4DPxfmvVDxEtADWJgqgG+urG57vHDatEmU9nZlgZ7h?=
 =?us-ascii?Q?FdD1NzPLLRBDViCvlUHU0n/sI0jmTOw3E0aSoo5DyWSslcFlWGMEFDQUKkQ7?=
 =?us-ascii?Q?4w9/Mf9ZiSKqrI6wfj98J5AeCiep11B/3TWcS3EKfXMluRUYDOm447jGpgCH?=
 =?us-ascii?Q?QbIQGOBa1dJUn6Bb5G8FVdqNhmLeQ8U45GpYqRMFv1maDuCQRC7zAyuhfy2q?=
 =?us-ascii?Q?1pC/eWbaQz4qbgSJPF7Y5r95IVqkQyp/Tu8OQASqEAup0lWtVT1xODPFVPwS?=
 =?us-ascii?Q?Jd4TL8s6mJ7AVMkwPK4YX05TiXfPXpwP8CB8X54OtD64W6BR2NV1XqMsI1jw?=
 =?us-ascii?Q?idHsLfQV+A=3D=3D?=
X-Exchange-RoutingPolicyChecked: fm3WnAhnGqrvmScK7NG1vDSVNVuKCsKqzIIz1i0ZZkpTUwn7Ap5puy+fFqRgZC0FLryUKjUN1/oKnUd7Cw+6bZFKlVDhutda3Krc/JK7mCGKvfCCB8kUWuXZApTJ6XPhKlcDK/H9g54vXTK43LBK0Dt1/bIMB6n91KD+0nXdGS4VWm4uP42XqFMy0snnErHNOL+k5/ZxTPe2RShiRGXjuwz2mTSK0FCudsC4itDyZVJn5qTQEZ7SDCpKrNsIXNrXsrXMUA7k7dnrZhdEqxj17XJ6kogdiFR2YaHgLEBR52P6rCTRMUWs5y+vam5SVJOVDdwOstZfY+aA/Lci+c2TSQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: f3940cfb-d3b7-4438-699e-08df57c09749
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:54:39.5576 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y9SQaUUPvkkNrHT6tWXJC3HuidNt/J3x/si85wc17cbXics7oKJCTy1GLXIO8jITlFcG8vK6U7olnwWJpbvUxA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB864032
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

The display-hint of an attribute is applied to the fixed width scalars
when decoding, but not to the variable width uint and sint ones, which
are still printed as plain integers. Encoding already accepts the
formatted string for them.

Apply the display-hint to uint and sint too, so for instance an address
with display-hint: hex is shown in hex.

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 tools/net/ynl/pyynl/lib/ynl.py | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/net/ynl/pyynl/lib/ynl.py b/tools/net/ynl/pyynl/lib/ynl.py
index fb5acb8acded..01c67ee0a875 100644
--- a/tools/net/ynl/pyynl/lib/ynl.py
+++ b/tools/net/ynl/pyynl/lib/ynl.py
@@ -1084,6 +1084,8 @@ class YnlFamily(SpecFamily):
                     decoded = attr.as_auto_scalar(attr_spec['type'], attr_spec.byte_order)
                     if 'enum' in attr_spec:
                         decoded = self._decode_enum(decoded, attr_spec)
+                    elif attr_spec.display_hint:
+                        decoded = self._formatted_string(decoded, attr_spec.display_hint)
                 elif attr_spec["type"] in NlAttr.type_formats:
                     decoded = attr.as_scalar(attr_spec['type'], attr_spec.byte_order)
                     if 'enum' in attr_spec:
-- 
2.56.0

