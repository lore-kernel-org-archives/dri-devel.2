Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D046F606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DG/oB0sC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39D0710F30B;
	Mon, 30 Nov 2026 17:53:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6BC410F30A;
 Mon, 30 Nov 2026 17:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796061207; x=1827597207;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=sGQhrOZh5trvUvHkCdeb92ayfn/E63zllI7TmNR/xA0=;
 b=DG/oB0sClszUCpvzHJcbK+exFZ8kMSlAhzLeYbKZAmwvtobNHt05T8Vo
 fbgpRmu5V/B/lvaStDZXaf66BftDGCKhYO83TDjt0T2W6cKsHrSxR21vI
 YiSDcNcWhX15KAQWWRY3EYS9H8Y7gebqtf5xPTbKV6dQGl4nnKEB10JmC
 JE5gQlFytWU4YGFtnjmVcas5Eqv6j1GJIK/F1UsvYzgxZwTADb0I8GTOo
 d+E7aPaCSwnu+QjzM95lKISl6UAHlqH7iOIAggvT+JQ5dXBb4xjvRcSXa
 1zv0xeSwmhGYr8BEu5dAorEcqDOJU/e7K8QEfNfYwLWjTiDh9O13Hsmvb Q==;
X-CSE-ConnectionGUID: ie4ZTgemRVaUQPRbcf+Tvg==
X-CSE-MsgGUID: M25v9/wRRdajfoouowkpQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4968173"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4968173"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:53:12 -0800
X-CSE-ConnectionGUID: mlUgoZHdQxmoQSM8/8dLPQ==
X-CSE-MsgGUID: GV4lES3zQxiCOzGBP1FXig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="12838408"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:53:12 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:53:11 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 09:53:11 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.32) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:53:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VCtL9WPdT9WV5Wp5xsyJChVY1Su2ICFp9P0r7+we6fnqK+SkHbsQ0/Cr9I7xJtbwWnOxRXDs6yC4NsbyKdMiLIR76ytUbLRrdFfZ+6JFjUjaPh1qcXku3isxhf0MnWiZevjaHSWKvCfWE3ZlO2czh4t03f4iyjOyEn/kb41ynAxe1kzWp4WrvRxiMvFiGC54aOTyN1ijmLUyL60SgsToGlzxWhbQf8qQlKm1fJpUg8L/0Z/25RRdMFZHlWwoxYbc+EyD0iw8+ME3mTXLGbLClXDBX9V//Mo/D+AUxSQd9bHFDESznjv/RFMJdGgUwIEQ5QAA1U+XziCQ9ye/KWSYsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sGQhrOZh5trvUvHkCdeb92ayfn/E63zllI7TmNR/xA0=;
 b=Y2tRQGgK8f3mHSv+F77iWO/PA6u7rHmzxqaCflbxhCbmnwetkCk7bCUcKAh7BMkP5GH90YHYpxJ6UwZ17uehjaAZbAdaEiBKazOAcWgWt7iBhxbmPB006ZuWOKAtXemEcLgyQ4OCcbq21jUsIAPSI+m8hNM570xomoF1nEKCYtKlCVIEUoDzZW7j19KMpB8QBXOMPw4yqAHBSMBCux+ZFf3ZQwSRGYWJDw1Jkv+aoDTDuE/suSCiXf3yolCwASXJ3hiFDXKbv4KYbNoSY1xGNfacuCNFdc3SIU4LceQ6cwi6A0Co5RZNfHpqXrE/ryS/alhTssW8/0Fh+kZ/hbaA5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ1PR11MB6082.namprd11.prod.outlook.com (2603:10b6:a03:48b::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Mon, 30 Nov 2026 17:53:07 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 17:53:07 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 0/3] drm/xe: Expose retired VRAM pages via drm-ras
Date: Mon, 30 Nov 2026 12:53:03 -0500
Message-ID: <cover.1796060999.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0166.namprd03.prod.outlook.com
 (2603:10b6:a03:338::21) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ1PR11MB6082:EE_
X-MS-Office365-Filtering-Correlation-Id: f968a87f-5d3c-42d8-c1fc-08df4f0aca72
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261021123027099003|261022105027099003|261102123227099003|261021121427099003|261009223027099003|261009221227099003|18002099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 6/9t6po+ymYznfVHitMvqjMj9E8r8cptMqzE1QQIgINDE65VIfpQ3fNsqLkV583N34PchkhCVeF4RAykvqaMDeMCo/ystrDkkZ+t6HIy867gJx+4UJUOGIuWLeXaiX+VTgTF84ZYhRWWeRiowl3ld9kQV2yrwsEkJGxmoMD8YmbEMIU7UDH3t6D+xF35/nHmG7qB//1ApnXNrJyIxYS0OrKS48RF88aeAhrnRuq/a9i7oGvXLxJjfPBWTi1bSDTzTIWKPyM8Mka+FrTHLI59Y/rEReALmnG5/TcNyPVW6YqshC5paEU+jnmfB36PZ9rbu43WRsKunJj6sub67L5Lk9qRn13VMNnGQojsF2Wl6kgCpRqyNhbdTLU/eF9sGI89z4AgXWPEP6C4zJDMI38dw86DYRSSzzNzGBf8mxHccUnHNV7vy08EhS/R4LV21yehJFFgS2acPzIAWPT19d+VH2Q27kah4Oi1Bkx3fKb/scEi8Irohe/OH38IAaytb5mVhTssdxhMJ6/Fn3uaYzrdkXJtETsFI9RFDRDx+fQx6oy5gCFOuOQCVPxhE0Cx8NZCrTXG2lpbE9HXeyuX/aXjriIqVJKJngClm8ytyio3cepiM3D6dOBZz6e9j1bPXbec
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021123027099003)(261022105027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261009221227099003)(18002099003)(5023799004)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?CVo9y2gFuc0qrKNraYfewbTTQ+8KqFCM1yITJmjt5LTJ0GttCGjhxCVo0nMD?=
 =?us-ascii?Q?Kbt8cJh981hc6Ealn8K9j2XLLs+6C5Wiuw6stv5CRhaLlmjJN/HKMalGCzxo?=
 =?us-ascii?Q?K+34dkWQpBD+bAtcLAIN/wFpMgaG5CG2GfiQX/f2SMQeAY+x8TSFdndbjLxw?=
 =?us-ascii?Q?98zvu/BdE4EY8UUGT4USYZVkRVKXoLhm49OSBBMa7b/ugQ7Fj8zvgaN5arEY?=
 =?us-ascii?Q?xItUvvmNGXY2PFxsmxSoxxELvhDxhfwWRvd5jz5G8+T+tC8ljzH5qaVPVGXQ?=
 =?us-ascii?Q?BVfZvJteZjXLiHDGNFPr9pKrhu6t410wNHWf4dJGLgYB0UElcw3y3i63wczK?=
 =?us-ascii?Q?xgzDr4UvewdzdXnI5w6pi/ed2HNrI863qzyTKp/jCYPBFoAQDAL62CwnLLe5?=
 =?us-ascii?Q?r8Z67r3f0/J/HTzM+mWTjuLn5YraQYMnAQUlNmNshILODNNXfvY1PdliSwPz?=
 =?us-ascii?Q?UshmmWcRsnbgXgJ3jB41pQzwJsw07a9McbXCCIpr/Yfzb+5loumnAixqaoHu?=
 =?us-ascii?Q?AZk6wvlG+V/O9nQZjoHo523n6BHqSNqx+0AiRtCQyFyQ5mRcTVq9GPgGeSBX?=
 =?us-ascii?Q?B2u08hiO8WVwXeoQXhCNXkGONFxnn6YWy0gZGgdM74AxRR0kDdCpwFQRZpHn?=
 =?us-ascii?Q?XeX/Lq/joDHQY4faGQYRag/xZ3PBD98T+mOypF2jUoRDiti78aLhHz1xf8Zm?=
 =?us-ascii?Q?7kZjSAcm6gtoBZwbflnzddb6eo6nUruStpLioQYAwlcNIUXXs0zmwY1kx4kY?=
 =?us-ascii?Q?IVu3jS2MRvSNZFsQdmpCY1sVHcTSnih8oAZUTOp+0eEbKqVUbm3ZJFi2yFOw?=
 =?us-ascii?Q?n6x2ajWc7mRnoctEShlqbiFhcC/mzwlL0jd/049H6KrjZ/6JrpsPD0nk+s3M?=
 =?us-ascii?Q?rIK1shYNVepNSpQfjNi6p2zyVG2WsHIBjyFOAY44WLQQ5vRyA158wUUnEouO?=
 =?us-ascii?Q?il4JMPi54YtwFOXAb/FBfFIRYv2qRa/Fp3k3LknZfY6UKk+sgsKY3GLyj/9L?=
 =?us-ascii?Q?Yxx+6H3J1W4ukm2oaQ9NFGV15FgbzNMTX5mEbpR6WXGTUzNBCQ8HcUVlnOUu?=
 =?us-ascii?Q?zZxnH6JEa9pJwyRUmMazxDHjRXxww08Q6J2m477dOHxc9CueH/8uOhkZD4rB?=
 =?us-ascii?Q?Fm6o2Mjh9FgpkEhQc/x4rwC+DiSBzBpuhgAGDNT4woVUKQerMVwOi5gNfn6i?=
 =?us-ascii?Q?b1tOhSi/aD4uddfDfWOqlSHdY4OK6aJNKKHM8T1DD5AnrhucpYk/U2F6Bz0f?=
 =?us-ascii?Q?Jb6Z89lJkG79VrGz16v5/zbKY7JPKcIa5ykYKeuIQi+LypsQJc4wK/RZc3vr?=
 =?us-ascii?Q?C41WafgL4HGieqtBTM6OgvZTgwzQ1uaaeR/bqa5EnTb1l+KDlNvQg2Kv3lLK?=
 =?us-ascii?Q?edbS7Z2PlyxpXCmOJr2Wawaz+clKCdTgwQBqAvnwFHp2T1pW9MoTXSSu+MBw?=
 =?us-ascii?Q?1hfz/mqvJNrQV1GQF76+NwrZP3BMRDrVCujOoHlJdVm7i9C4T4ADxuRf3IFY?=
 =?us-ascii?Q?G/fueE0aFF3DC8EFIHZtDkDtirpaWcB1mKoMnPcTF2nyHvXny6Dndv2StpCU?=
 =?us-ascii?Q?26NkD38qY+d1zlENbYaIanbTGrHKjaZGxsCp2VY0deoCJ6m/56PN6Ct8DxpN?=
 =?us-ascii?Q?2AcVPMzNqY/MnZICwgvC3MPpZYeIUP9LnRaKQ/vfg7p8OBeXS54WEx/IJliL?=
 =?us-ascii?Q?vd5XVaupXxOklVLjnipBkUicABztpC6J/WnUaAZx5f67kJQeZM6UuvbbYIom?=
 =?us-ascii?Q?XDJhDKWTaQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: NIjPKL74N/7l9ZTacYM/HbKNLJHRVzQBIqoTIoVN715rJvput9AuQqepMFDreVNOV92C6v9XD9WtVa0j2E6XEq2bGFl70JAGGy1L265JJLWkczhjZmb/QJiq/4jfivUWBdDKocqF79tBt+vapiAhjpi9ij6HnJ5ntFAks5UHCpj58Vk7+ipJQCWRyemaBxBQrEHiBY66Iv0bipSB+OUTC9mQ70C1E269AHVxZFLtzkoe9Xpa7asKSTXe2Qg244UpiJQzOIakKP21SHAWiWhy4SNpR8AKxGLFcinMH6Q0lOstCHJ2DcJxja7K0dMhP3qhm9QFAbSAEu9TQUsFLV7v1A==
X-MS-Exchange-CrossTenant-Network-Message-Id: f968a87f-5d3c-42d8-c1fc-08df4f0aca72
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:53:07.6718 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZP63QVC547PIYsGagw+N4Ux0AnmtwFeL/mMtkTqwM+/THJpPs0y9QDRtQYO4peYZ1VEeyBZWuDE8Z2m62TuWtw==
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is v7 of:

https://lore.kernel.org/dri-devel/20261127181750.806528-5-rodrigo.vivi@intel.com/

It moves the clear-error-counter split to patch 1 (Riana), collects
the review tags, and is rebased on drm-tip.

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
 11 files changed, 611 insertions(+), 24 deletions(-)

-- 
2.56.0

