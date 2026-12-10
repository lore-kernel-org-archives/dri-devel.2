Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D88D606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aH4CNKnx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA76210ED92;
	Thu, 10 Dec 2026 19:34:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6AEE810E14A;
 Thu, 10 Dec 2026 19:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796931277; x=1828467277;
 h=date:from:to:cc:subject:message-id:
 content-transfer-encoding:mime-version;
 bh=vyvVi8OOh8zDIYj1sRUCU63xA2zn2mCdsXYzyL9T4yc=;
 b=aH4CNKnxkMzXncnrwhFtXhFFVtai+42KEdH70OKO8N0ggoOE6F8NtPyP
 GHnqcHzsEpbQUquh82lXb7Nx/7DsHj7mzmOr8943RN2cqWynD4XNGloHD
 68R5nlWXv5dNNm27uqQ0uKW2YAJHH4vfJuT65BZ4hKlLCFy5E01W0Jb3S
 /HaLZaS0h46XqG/TJbK86UK8IwvO+6dKZirU3x1Xgmpe56baqCX+AiXmE
 sfuXIGLYmu7WEbmYXMvX+jlzhAW/xLUNcJwQ+cJWiFMddPdYg8sPJFVdD
 21NVaNvx0oz7v+UKv1nqTzIdegtMHoGMI5MvgiPyBUpV2iKkv95XVZjpN A==;
X-CSE-ConnectionGUID: SWyhBDn6STKiC4VuLVVqmw==
X-CSE-MsgGUID: x76BylGbTbqNPLT44uoCpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5792405"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5792405"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 11:34:37 -0800
X-CSE-ConnectionGUID: YGrqUmz/Q0yuHU7DaGgOYA==
X-CSE-MsgGUID: y6jLzVn8RcG3cWBWHKK+hw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15474986"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 11:34:36 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 11:34:35 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 11:34:35 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.22) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 11:34:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PvxqniKC57gnveE7jI64uJ9+AH4XjyXsWDtsFak5Z6hxFNyIKSBxaxXqPCrf6Af8mD8epnIsMLVvO4z8L1xXJKSQ8kr+844QDlzSdRZzhjGBY+1Em0mucGT1YbQQgfKIvI7GCl/5xU47BTc1gAGHhFgYsHqK2kaC6lqnjznO4b/POtGS0w8w84xX5ACDbgWYsaHvsTNl2ahB+09vTXyc2rhDhzUBeWTSppL8/+EsiDgPCIACpUy5mQLiLjnJGOowGnEpi06Xq8Pbfcp9dn22FkhsemH3bjzLV+f+87c8yIDReMBdJIf2x3+v0EksV4eqBB97YMdCI1hUQ+BgZhQeew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZwrPUV1cG2j7QzX/ko2tL8HyVLp5tk6TjIurxoGO/k4=;
 b=VQ/2UM58y97MNQe1j7PYIjUnDj3k1vnPXXnNCVflSpff3mSJ+tyLjy91C/HukBgJJeIugiS2/QOdHY7xxdW5ZZiaZY2VVRxD/xl9xwZz1nzlBt5q6oY14GZIqoCqj2p5WFvXxsK7wlhYOx6gTJ+crf2VVgnp3AddbfCmAkJXitmuYtio0HeDJlJBd5SbsL5KKZIeM+FOM/Pbj4mCKPlZR/wvmnZ46/vHDjLehr0/rAwDXc6rXOqAXjZw4FiNxTg8VgztkrxHBtmMDTLfNE+nzQ8fBFAK7ZltQunS/Z86JkZ0FlShjV3KiwBBCLOnlnlWPGIPv8SdEqNdmcpqcACiiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by CY2PR11MB946807.namprd11.prod.outlook.com (2603:10b6:930:10f::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 19:34:33 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 19:34:33 +0000
Date: Thu, 10 Dec 2026 11:34:30 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Dave Airlie <airlied@gmail.com>, Simona Vetter <simona.vetter@ffwll.ch>
CC: Jani Nikula <jani.nikula@linux.intel.com>, Joonas Lahtinen
 <joonas.lahtinen@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Thomas Zimmermann
 <tzimmermann@suse.de>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Matthew Brost <matthew.brost@intel.com>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>, "Oded
 Gabbay" <ogabbay@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dim-tools@lists.freedesktop.org>
Subject: [PULL] drm-xe-fixes
Message-ID: <axr+xloYSEuXRx18@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0104.namprd03.prod.outlook.com
 (2603:10b6:a03:333::19) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|CY2PR11MB946807:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c517227-ecab-44a3-3cdb-08df56f49de3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|7416014|376014|366016|23010399003|18002099003|261102123227099003|10067099003|56012099006|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261021123027099003|261009223027099003|11063799006|261021121427099003;
X-Microsoft-Antispam-Message-Info: BK2xH7rAGWm5LxxttwMVfFvdIC6r6HpJi/f9ql3x5hcPryjcfHSR0XKvvpMldK6tgXPCMDozavupt8GquJborDo161Vh/kvjvmGhp7dyRRJcWgvpZ7cTfJSNlRuM4gaPUe1QOSY+C5aiiKuLxpEZNROiqVCxKhMrA0Ab9I4cr8uzVGr+DL7DJXu7kBydAefQ+5dcQHMIo7hngX6MnD1eZL12uxilCeLbLKi4ncui7yaNuUWZVmlXkRhe3aLgmmbzpbQXML8G4ySHxIrH9FtF95k35IZ6zwIV3M0bhlxwHnvqD4D4qNuEH54w5AljQI7xgZssFkbdkMGSMeLv5gUF2hLPwIOqlb2fPDKsBMZmfP6bueNtXhnHFZkkx6gUnBc6Z0JOcy+4ZEqgnI1fbxMjgCrPhC+GMMz9DcsmSawy0dRIS9FALj+gZL/ndrAQXQmFFg7FRQRcWRf9ClutfVx4Gxsb+oHt++yx5ZQWKfYYSlyUS8TApn8lye3b3ZzL10t41PatzruBXiBH1yD8LRRmTnH32Vo/DaqeULHS6d8EUiX0bjgSJIYZHlM11QSS3tXwtSLWSuIziS/EwwqgeH8kVOxyG0+Kn9NG34ZY1J/bjH7qHfE3bTloKPXUmubj5s4P
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(376014)(366016)(23010399003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261009223027099003)(11063799006)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?XBHhz4YioohUiLQIj3QtirmBMUoZYsJFx1ZdS0KpJthhwz3i2jz6TdrbPe?=
 =?iso-8859-1?Q?WnN4B0ahLrZypk36eYbsTOzzqnjevV1navk7zi6ppmI7Q7WVKWtMBrNxRS?=
 =?iso-8859-1?Q?THxo0BNgQ5lSN3dmjqU8GJXmunvUB+EBbquMGOpo5Ohhz7824sFKOY+YR1?=
 =?iso-8859-1?Q?1hyk3Oyr2A2ClOREYZZ4eKsuWR+RBAJ6WWHZ3lLoGwRbZmILow+t2Qmt61?=
 =?iso-8859-1?Q?CCdL9QHikqXH9zv/7lwqQX9LbYc0p6/ngPufCNaE012Lorp6vNSb0O5Kk7?=
 =?iso-8859-1?Q?mCm9g/6iOx8QnKH7qtY8EufJTA6C/RZYB4wQPMF8ipCjWGhRUombz2jUI8?=
 =?iso-8859-1?Q?QtdwOml+bcWDH8Ri9C34GmbiGPbIIE/5hUlEUMxRanltG2CqpQSqa5Okvh?=
 =?iso-8859-1?Q?x7o7BVs11uugWAgL4+P1gv1/ZhtlGIqSMU9cEXZG+z9iIQjUehYje+DEFr?=
 =?iso-8859-1?Q?Js5MU8EFy90sQRQynEvErs3ss9kFxQZCLiKF5+Kk/g6+y80w9b8qgyhEEM?=
 =?iso-8859-1?Q?Ch03ZKhFS1TdWwM6dhTmt3FhWc4bowKMvTg6EN+7IGOOSxmGGMpVJqqM4W?=
 =?iso-8859-1?Q?P/zP44NKndPafTLnpjI825Fn/jo45h9VPZ+bzKuP1SioLNcTIbhss+wNeL?=
 =?iso-8859-1?Q?jMiFwg5f0HH1IS2VO7HovF7kylNWwKSr21BTWmI+YdL6dbflOSllf4yN5E?=
 =?iso-8859-1?Q?+PJShSwZ3domxdYKGmnkrJk7aoVxQOSJ2pS0k8iIiP+qmKZ06TE+fy9OpM?=
 =?iso-8859-1?Q?fCOjqPhzv9HG/JDmdl0CBhVxtmYxGxPvitj21jIToGFEsYoZramB1cguN/?=
 =?iso-8859-1?Q?3UVe+CkP1JsCKu8X80v6uujesJ4GTWJPhnL5fqwepIT8ffKPSiTGlZk3bV?=
 =?iso-8859-1?Q?DAeuq5wiymh9mxTZZaVKzdxC+DqwGuNYhKK5varD1ixJsO6MgxY26O+XfB?=
 =?iso-8859-1?Q?zbbtS/gNJawXZ0x9xDPdhHyFpRGSerbSMwuuEYlkA+ND1C2z5oVnIbYMPT?=
 =?iso-8859-1?Q?ho9l3YKZFJCNEIwHdXRtsqafngor1whNZQbd6fvG+/ASalcSqXExtv8zPY?=
 =?iso-8859-1?Q?NsbRf+oDZ97+YjvrahwbeV3fO/XPHocVlijl0kMp3ZsWGEUaNNIy7VOOKP?=
 =?iso-8859-1?Q?hYAn3EC3ES/W6uLe1seNsE7F80IW9LSD+fHPwWQylh8iCiGnzSO85YLVJ1?=
 =?iso-8859-1?Q?yNZHOr7ObJUPRq5mPMFLSVs49qmmTohYXCkPVJ1xxVNArfNXfwZvFKWB9i?=
 =?iso-8859-1?Q?Qjry4HJN6z/0fhsjzYKt5hO1nLFiHT6T0bENVY57IIjXzXEFSqOHaiWVTR?=
 =?iso-8859-1?Q?kTNNRtd17OWQPPHclUmJREogvjV4K1YScl1z/a/UwANTD33LC7OsRm1K1R?=
 =?iso-8859-1?Q?oDRTLag1k/GOW2mupcKfix+WMmTSdOJ8dNnnd2ArtxfSaIWuy3c3DjRQ9x?=
 =?iso-8859-1?Q?dFdVhhoR23sXnoYmKRz09ubNARImhxrXJOM2idlMPgMaW/sMIbLNWSrren?=
 =?iso-8859-1?Q?zuyeM0x9s0ujpNiky2Q9QVEkoRbbTz7jGmCPYH0MlT+9Mo4IyE1bb3Ux9M?=
 =?iso-8859-1?Q?h0HvqbmwkQfLeL5KjGG3tM5a+OYu2ciBQAOzRzAg6rQVQL+9HcKui/YSww?=
 =?iso-8859-1?Q?BZFjwZJbJ5DWfKn2Kza4MMB7J/V3avdKFr08BQz16N5ezgceT59Ex6l/1u?=
 =?iso-8859-1?Q?OAs3EmRAOvFq83YFAq93h1aG+1ycdhmvrredwiA6iMtY/gJhVBRFcTI4Di?=
 =?iso-8859-1?Q?HDgP5mJFF+tPiTD+BlrHP96hmc6/a+rV9peTFz5itfgsEYH8rL4kr1NW8C?=
 =?iso-8859-1?Q?D3O5M+l1M7JyKMgih5s5oxr+DUR0UWk=3D?=
X-Exchange-RoutingPolicyChecked: AYgEgweuVFGQtm7icgHsB9BbGxb/AHnoUeZwaqdIOWOiF2Nf29NJ8JxW7dsuxI6pduMCzbhtDEsBD4Gs4fpmrETpErAJbF4qeiVWgQ+qm6q2qH+ifXv9WUSKancyB+6o+bCWBjQKLcJhuZtRUbUqflzUf+1CDMAVlVTYgdeD1ri0zkOVLTYcD7I/1E0OnnBFoIEmkn2HLL04qH01j+OOob/q6Di7iK5RJX1VMXcxntVUZsXCxb6pQvJW0zTRQiUxh4UONtSe8vyN/2kr/tZm+MnYs92YrabazfHT2jCzGtquOcG52SuquxGp36k4TscbO2YQjph1b+wwMxHN9XIZBA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c517227-ecab-44a3-3cdb-08df56f49de3
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:34:33.2471 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H+b6NUJyBYXNxmMtFECEmENPRsiFC7oEm6Gvzmp9d7tgreKZL0EJXsB/O55XIZMoB6xTRjQiWig0JDBY8oKCcg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY2PR11MB946807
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dave, Sima,

Here are this week's fixes. Thankfully, things have settled down, and we
only have a few fixes related to VF, GuC, and PM.

Matt

drm-xe-fixes-2026-12-10:
Driver Changes:
- Delay preempt fence retries during VF migration recovery (Tomasz)
- Don't send the multi-queue disable KLV to the media GT (Piotr)
- PM fixes (Vinod)
The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/xe/kernel.git tags/drm-xe-fixes-2026-12-10

for you to fetch changes up to 705ecb07a5fa51b70b6abba800817daebe93571c:

  drm/xe/pm: update the platforms supported for PM PME (2026-12-09 12:33:22 -0800)

----------------------------------------------------------------
Driver Changes:
- Delay preempt fence retries during VF migration recovery (Tomasz)
- Don't send the multi-queue disable KLV to the media GT (Piotr)
- PM fixes (Vinod)

----------------------------------------------------------------
Piotr Piórkowski (1):
      drm/xe/guc: Don't send the multi-queue disable KLV to the media GT

Tomasz Lis (1):
      drm/xe: Delay preempt fence retries during VF migration recovery

Vinod Govindapillai (2):
      drm/xe/pm: update pme flag on GT C6 state poll failure on runtime suspend
      drm/xe/pm: update the platforms supported for PM PME

 drivers/gpu/drm/xe/xe_device_types.h        |  2 ++
 drivers/gpu/drm/xe/xe_guc_ads.c             |  5 +++--
 drivers/gpu/drm/xe/xe_pci.c                 | 28 ++++++++++++++++++++--------
 drivers/gpu/drm/xe/xe_pci_types.h           |  1 +
 drivers/gpu/drm/xe/xe_pm.c                  |  4 +---
 drivers/gpu/drm/xe/xe_preempt_fence.c       | 19 ++++++++++++++-----
 drivers/gpu/drm/xe/xe_preempt_fence_types.h |  4 ++--
 7 files changed, 43 insertions(+), 20 deletions(-)
