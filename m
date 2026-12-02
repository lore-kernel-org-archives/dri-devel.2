Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60A8606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aZ2S9nBj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 131951123AB;
	Wed,  2 Dec 2026 16:39:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4AF57112358;
 Wed,  2 Dec 2026 16:39:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796229586; x=1827765586;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=DEQUufMyDhh1wet3uRZ3kwq7Dg7hpqkNujgvEEBP8m4=;
 b=aZ2S9nBjMo9+4vaAJQTwErODgHrBV9yiELbYwCSgxzsOwndhuch+IXQt
 qTNeWORXlkaiaXbBrZwDgPKiM+JoyVzu+P+1nzehayaFJ6DIsdwg9aACs
 Pp2g3Q8wJoAvLttsR3Ph4Lz7vbhgiKmakPUl9HdPTI48xkd0DR3a0XBrs
 91DHyjv+pkikUb2RMZ0DAfjaEU9QN+rQcsaDGEGjPX8LDLczJnamMGKYK
 956UPgT7FyNbc7pY3yaQRE58M1DlKwwL+kjkuFWyDCFjaGTroe4ShgI8d
 bIWQhWNlJ8/PwpSTobGsSRTXGtK9tQ9sCcbUHh7ge2RfWfuAGFhlKNl5I A==;
X-CSE-ConnectionGUID: gF2aKIloQjyqVWAvY4WCVg==
X-CSE-MsgGUID: kSfV4nt6QdmCOiWpbAAO0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5179080"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5179080"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 08:39:46 -0800
X-CSE-ConnectionGUID: 3hvABpxURT+Yz3Qqg0Qb8Q==
X-CSE-MsgGUID: Va8SJihgQJCHaIjR2tnGfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13394580"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 08:39:46 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 08:39:45 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 08:39:45 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.16) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 08:39:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N3Ofd4hi4eAw/xYygsA5gq1M68fP0CFYqIqHcuwb16ewNIa0XZsyW3xIsCpaNDZ6YqXCKcT7Zn5+YDpZEWw/QMAtPc1YH/LRa1qs6tvZhszYc9ujn+ow85/4xCKO/8FAjz+GDCO8VnwXmgM+jkL9G/2Z8pJkxkakJU2LtIVGzuyhM1fYssT8jruZdJeBFSBAFWy0qNqBSQFEG8XGR0ZL5WMJmckMbA6XtUHle5I+rlRcUXCBF9yyaYvEwAgUFroc/IwfLGh3UCXjRmkog1yKxLt2lakuk2lOpPVRBvUM/SR9S14ntVYetvJAAX4dMWpO24jOBpYtxq2DNv4qwEE2KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DEQUufMyDhh1wet3uRZ3kwq7Dg7hpqkNujgvEEBP8m4=;
 b=FTORLaX5OchOpUm+mwwud4DZ7pH9CzLOEiN9FI521V1c5K4gOjQQeptnQ285mxPSgaZcmK1t3aMJpLZIliqxvAbJ59kd1Ug61piH1wkcYH1AJ8haegtTVRABYUstaPd5rY+1y3NMQpc5D92NpK6sX3SJ7/c6OlkjNGuIbYC5Mq5yXCGQHOLhD7+Ow9ohUKvQ1Tfs/ZNkS362lo73Nz0eF5bp7yQt2cmMfEMPsFon9zb/jby12ILxssQv0+gnXOoFNCjWg1lmJzoD0BUVqCtF2ZEKKEHWDpIUnaWipChfG8FvVuvIF5MnikGGgs9iYENyO60+VbZi8IV6VcIy5dJTaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA4PR11MB9131.namprd11.prod.outlook.com (2603:10b6:208:55c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 16:39:40 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:39:40 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <riana.tauro@intel.com>,
 <tejas.upadhyay@intel.com>, <zachary.mckevitt@oss.qualcomm.com>,
 <aravind.iddamsetty@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v8 0/3] drm/xe: Expose retired VRAM pages via drm-ras
Date: Wed,  2 Dec 2026 10:00:57 -0500
Message-ID: <20261202150056.337399-5-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ2PR07CA0005.namprd07.prod.outlook.com
 (2603:10b6:a03:505::29) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA4PR11MB9131:EE_
X-MS-Office365-Filtering-Correlation-Id: 25339255-a10c-43f5-053a-08df5092dc2b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|10067099003|56012099006|261026140227099003|260925021911599003|260925021311599003|260925022911599003|261021123027099003|261022105027099003|261028144727099003|261026121527099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|18002099003|11063799006|261009221227099003|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info: wYV9wOFcX8ma3JQ0dm5VSzCS0j67lPSbAIT0tkmrpStSlpaLbYbCuSnPXB9WKWRnOCoga4is6hFBt7V8WQMVJbBXyj6+JYrmvWC4dJqRilvpdIqch89nvTmpx4FcOmrN0ICIH2yWsRcATVdG5zVZTqBK74F5EHhdmKhhGbfxVB9yh+syfzESWkrPWDnkiE76+goTes5G4DvwZF4c8QV2jKmRPjYgVKb7Z+t5yA4b4+oNmZrKqbCrPosGa3E1rGOxJzijmTMgxVRWJODcvNpkOtBI4rsAwu1+zt2/vAJ0e/VA7snseseVJVGqV9wLpcJCVufGl21+34omzhLn/+VnwfDAHsFpPViJYYHcpdCsEyHHR1hYnwaqR6g9wWxuaVgwmPoqVbcCFRq44B1ZPB6ucvHHRkUlTR+AaRlyuCTX0DMktqpIWb1cKh4yWa739xo/yII/GiZ7gzIVPjxb5dc5qz4shKrWsmw0Idfr0xmsHmQVjufjwYtb0MW6GSEfzwgYbTrO3DOd3APAe4P3SRS/r8P/+aa0Q+lDW8eMb4OUuNESGhGLZ8s9vn7Vb57HfQtgvlpLasrfxmhbniiU+BTdS2YJJY/fr6XnwtBnOsVFE7e3uAFhEJjucijAjl2Jbowy
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(56012099006)(261026140227099003)(260925021911599003)(260925021311599003)(260925022911599003)(261021123027099003)(261022105027099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006)(261009221227099003)(5023799004)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xIT0f/KSFYH/HDWxNE9dUa++AZZMndbctUe+0m41dkEzKcIHU9hs3I6Ji98b?=
 =?us-ascii?Q?ydKPDH1mbkDXcs49pQAaRs1RvjgNLpqwVaiiJeLeHKbTFyQMbf5J31N9Ry3G?=
 =?us-ascii?Q?FE4g4yoBdgyvdhkV0oymJcgWAmP5SVqZ+Vsxd0tfstOSAtkHwq6+WE83zTY3?=
 =?us-ascii?Q?ae9bhOPMkBF6SHj/ebsJOv7dS99NeHxqas1SV/b5tipFdxNlVcK98TU1nLGX?=
 =?us-ascii?Q?OxjWErSYd1bs+TmDfr/ljdgCXTE8UB3vfmguMZTDHWmghGVCbBwkmj2otz+S?=
 =?us-ascii?Q?p7ml8/KzkfYfpTF9jXT+wR1rAxkh+viCTks/fYYH+zmx2/VKjhpnkY7mYO3k?=
 =?us-ascii?Q?McJRuEz5yTnERqFJNxqpeeyPIDNwle9ara6dFGekGwYammGWn3v0JD/aRqkE?=
 =?us-ascii?Q?8esl4p9ulTqZm7EHmG/QnEYMpeEPavAD/P4UgCgA2IhrY2Gfp+xNHpjf/O0Q?=
 =?us-ascii?Q?irPifjHROQ0jzI/ozxSd5H4chvE3Ho8u8wDlEn3ks+lb8sP4E7GikXyeKq6y?=
 =?us-ascii?Q?B9F2wKARFBe/RvCcxuy/vG/LS+HQJSp/PmWwdLyIU2JJih6PI1KFMvFZ3fHb?=
 =?us-ascii?Q?NNs05ZNuWeTtEa1m9/xmyhnneWuvzR5wDDJ6Iz4KF188GSwGpmy1C3BWUe7e?=
 =?us-ascii?Q?XzoXrjubmhRBxs8ZATb8jAPaJ0GxjBqt71jRjNxWa0eAl1thXa22rZMPzqDa?=
 =?us-ascii?Q?Vuq2QR9aywV1Lp9k7VpAPygTq8jlr5KXZsb2ZoGttz5l6mAbBxF5W/GmU2ml?=
 =?us-ascii?Q?zunflvQEXnX91/Bc8c7MsOHUYoz4xoSmrs2zExzRbfpGsVRvLLMF0EoImTf7?=
 =?us-ascii?Q?+MVl/cEN9JMttcjehaV63T3H2qnCU2xQEVMDzoETb5fIRfMRhL2cvQhQ9R98?=
 =?us-ascii?Q?4Q/Y496y1MqIHcDJjNEKp/k7XgQPSY+e141BivGP8wF8d4hvomUwSF+oP7Fn?=
 =?us-ascii?Q?qqETJ+Muzoc6ZcpXT6T1PP5/Jl2lKYLj8lJMkBZecsmaBmsdMGFBx7hCoi2F?=
 =?us-ascii?Q?gMQfVJQUvG7zHPimJiFrOamX8DYUsQEEMYSJvSzWAbkqYe41OdV1r8+sfdUi?=
 =?us-ascii?Q?j27QjzLIO5Dt3ZvfsPEoWCIEWMQWQA/os+LKkFXKQJ9tDMDGwlp4h+v03OOK?=
 =?us-ascii?Q?L4GczHqv65gGJOV7VdiqOoMNqsJiqLJaxWcerc6vvhBSavNDtrDqI4xXYcWl?=
 =?us-ascii?Q?DNQeZU8zHTgn+X+UVVW8wiIkpd5VQCxaDc/Q7uazntHakrygXpIRlH68SrFi?=
 =?us-ascii?Q?Bu1MGxn3c3x5xdlrzmFONG6Ud7YwZG5wn1TAsl0is/gW1bCRsZNt1CKn0zQ6?=
 =?us-ascii?Q?my7DAwYz/xbnOpo1V3/colXDyf8aprRxxohj6Es6T6oaiq8DH87djt5VQId9?=
 =?us-ascii?Q?a33bLlxgpmQg1au9BsvpGKk6NcxTqCSedlO/QnEGpob4dFHqtUeE7OIKAiyD?=
 =?us-ascii?Q?0RKmZAGGssMiVGFfttt9VQwHdMPUYgtloqtuSUA79mg6/g7ei3ygpqPuP0h6?=
 =?us-ascii?Q?GX3yh9+NAJCkljkCSnsNHksDPKIY1nudu9kXvfwyf39wqtsFpTdIGL529aca?=
 =?us-ascii?Q?ONx/TnYhz7IK9Xneox15tHNDDcVktHNnvcnNMqK8dk2zdQtd7U4EqmwVknoi?=
 =?us-ascii?Q?/9eITj/bi0i6GZz2+56pF0YfotiLtFJBQjOTZDHAjqB75otaP1XAbwMtPy3S?=
 =?us-ascii?Q?U7mFliv5G/CpNbhtSZalcmBT1/rRRel1GYpFV+pQxeF+BbYH0ccFWvxp0xd1?=
 =?us-ascii?Q?r11ivMH9yg=3D=3D?=
X-Exchange-RoutingPolicyChecked: Vdb0Zw1rZEELzThY+vg9xaDAoSXUznhEmKdTke/mkXIVKDyqPig4hO7lBIIlyhP62OZJZIlx3kmy/BwA+BmvVawrvkdxYy05Tjf/FNBZkRRyvMa6HmVFAnmfCaXaj/Xyza4bfPTJtRYZGe7rCFBGh8eYcqmsJk2aJSLUuzLtB0OnZ/bY1LrabZpxh4gc/+lpgrZ78XWx55t7mg+a2Pr4SLb/S55fXG7lOlyf7Vt6AJ2I04EeaHk+9I8aRJEaE5+KPxCl05S5Kme3DqdPnV4/pByIBEKeKHvn2n8h7r+WfinKaAyhbqciJ/jMtQKn+sdtfnpFNCP+thcVpBK0uNE5lw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 25339255-a10c-43f5-053a-08df5092dc2b
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:39:40.1266 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E64EfFAbKCtXJ80bw1Z0u/eISWnOgPcStxszkX+BlK+IiTgCAgnkJgfPQukjmM2bRHU4d0rB3zHY+DyihssuDg==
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is v8 of:

https://lore.kernel.org/dri-devel/cover.1796060999.git.rodrigo.vivi@intel.com/

Changes:
- Document the retired-pages node type in drm-ras.rst (Riana).
- Rebase on the enable_vram_page_offline configfs attribute, which
  fixes the build on today's drm-tip (Riana).

Userspace consumers:
- IGT test and tool:
  https://lore.kernel.org/igt-dev/20261127181133.801215-10-rodrigo.vivi@intel.com/T/#t
- Level Zero sysman:
  https://github.com/intel/compute-runtime/pull/1071
- XPU Manager:
  https://github.com/intel/xpumanager/pull/200

The node can also be read with the in-tree ynl tool, without any changes:

  ./tools/net/ynl/pyynl/cli.py --spec Documentation/netlink/specs/drm_ras.yaml \
      --dump get-retired-pages --json '{"node-id": 2}'

Thanks,
Rodrigo.

Aravind Iddamsetty (2):
  drm/ras: Add retired-pages node type
  drm/xe: Expose retired VRAM pages via drm-ras

Rodrigo Vivi (1):
  drm/ras: Check the node type in node lookups

 Documentation/gpu/drm-ras.rst            |  23 +-
 Documentation/netlink/specs/drm_ras.yaml |  78 ++++++-
 drivers/gpu/drm/drm_ras.c                | 282 +++++++++++++++++++++--
 drivers/gpu/drm/drm_ras_nl.c             |  26 +++
 drivers/gpu/drm/drm_ras_nl.h             |   6 +
 drivers/gpu/drm/xe/xe_drm_ras.c          |  78 +++++++
 drivers/gpu/drm/xe/xe_drm_ras.h          |   1 +
 drivers/gpu/drm/xe/xe_ras.c              |   2 +
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c     |  58 +++++
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h     |   2 +
 include/drm/drm_ras.h                    |  68 ++++++
 include/uapi/drm/drm_ras.h               |  34 ++-
 12 files changed, 633 insertions(+), 25 deletions(-)

-- 
2.56.0

