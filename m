Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9936606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 23:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hd/6iJMz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 61C8F112697;
	Thu,  3 Dec 2026 23:41:29 +0000 (UTC)
X-Greylist: delayed 427 seconds by postgrey-1.36 at gabe;
 Thu, 03 Dec 2026 23:41:23 UTC
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 517C210EA2F;
 Thu,  3 Dec 2026 23:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796341284; x=1827877284;
 h=date:from:to:cc:subject:message-id:
 content-transfer-encoding:mime-version;
 bh=E29M8ovsfWBOH8vBdPUtuXOfH5vmqHh4Qj+672WyDkg=;
 b=Hd/6iJMzphjCnVp0+GQ6ykXSYANGmwHL46jO0Ja9cnqk3Q1Wb81C4BW9
 7Zp2BIY3VLySTvL9ZK8ZUGB2gR2RmJdO9vYtWSs2Y8ppqOPYqeh+6m7MG
 6LfnlLZLexOZqGIBiXuV/S3LKNmTeUV15TnPg3+KMVxJW0ebQYyPVIhJP
 cJhizbvpDF7wIP4oKDwjFjJoY7GIFw6YiG9wd38Z3XOs9edIs6TMg2OS3
 AGJLYQm8fqsvcRn0RaGBqMxiklfGqc9l0Q1eVFkZss8xPClBqlIuqgRSp
 6BdripH1qJcFkdTC0KfghHHUEJztxURYsqFfjKeXrRrniG+aYO9YUrSPd Q==;
X-CSE-ConnectionGUID: 8QQhGcj3StK8MBFU4sEgBw==
X-CSE-MsgGUID: NZQN53jDS+OZhnA45V5aLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="69606"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="69606"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:34:17 -0800
X-CSE-ConnectionGUID: phyWCTH0R1a/grQ435bUKQ==
X-CSE-MsgGUID: 2QMmmTieSEuU5uN0EXQaug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13723518"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:34:16 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:34:15 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 15:34:15 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.2) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:34:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Wbj7yEPiFmxjyKQFVvNqHli6+nptH9r7Q4+sGkqPaMn9LljOKtHnIUUOXq34Tlltv5vaxq8bc4U6X959kfXayIMfUJ7sOZNhFiJIrriqxo8EMKtyxxl0GUasIibNgfj316NdcsP4nPKOSu/LFMahyrO/iqRNF8foCer3UGP4S9u85TkpGvWf9s6fGtm9SMr1NpVt5QisoMkjSDIkBTqDjpzvEhO+PLOtAecaB7canJ7CyiRD1q63d8fAoR+D8SCvRcaIjWYgUGbj2u4+4FebCAq7hfQjmZCocJ+c3AAjHrllluMMNR2h17YlKTLGoYC46OAMBhRK7RO9izacwnO5wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o7S4+I7bCNn8J5zaRpgOiDZS29JpEL8yvuoUlXeP/tk=;
 b=oAxBbY+oe2n5hpRRqC4K+SjaBpKBdlLmslorOheWnhP+t9a215qw6PXfAnq/k3KIf2ics1//7Lt1M8uDcgUD4A4oMO+vVRt+JjuEij65sKYIvUAcnBuW1WPfCpQj/sBTy8XP8ByvKkhioLtW6bk5EgsaRaMdoxCti9vbE+If2mgnn2hYBY1MbZIi/fd/wa5EYLGBoOACgaJv7P3FSgQuLtkRYTS2eKy9ThNz4eAP/mYrmQwrcgv/Rz6rJUpt1sDDZw8VR8SusEjTi4QjoIqu7HfzKv1FKJl6DGw8cnR5lPVx/zuqmyDjIuwZH2aWyvNKyHF3anFvXl8VLNcP04LW8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4792.namprd11.prod.outlook.com (2603:10b6:510:32::11)
 by IA6PR11MB975055.namprd11.prod.outlook.com (2603:10b6:208:5ec::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 23:34:12 +0000
Received: from PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289]) by PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 23:34:12 +0000
Date: Thu, 3 Dec 2026 15:34:09 -0800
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
Message-ID: <axH8cbzkP6lyl4a9@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH8PR15CA0022.namprd15.prod.outlook.com
 (2603:10b6:510:2d2::19) To PH0PR11MB4792.namprd11.prod.outlook.com
 (2603:10b6:510:32::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB4792:EE_|IA6PR11MB975055:EE_
X-MS-Office365-Filtering-Correlation-Id: 14532b97-d260-499b-6ac2-08df5195efb0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|7416014|23010399003|18002099003|261026140227099003|56012099006|261021123027099003|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261026121527099003|261022075727099003|10067099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: Rhm6fpG1cSRjfqAkpM+w+ANc9GdyatUsGhRXYJkQv00aaLKRepfEu9W+VSC2tfiYzoXj4G7DpPYAvb6qIoJqqBAUDfc38GF1WhFMsvoXPjAgrXPk4jDJQHqqU01MD8Tz82MpaoGwtuxxeSs2X/VdT6Ou9y9PhvI7UgoplumpJTs1r2Bw5vEMVT6yveyb+xhgEmyYbh6ZTnl3jiAgdtqUr9JsoV97JdYkGCR3mtvqfBzKOg7MdfJ8Kg8QnfLeedtY1DtBh5ILuCJdcVOrpCHbY/Fxa0NilN1p++0NDgG7nl4kAuobmC8AiWBOvETz4DBQggTmStFKvU69Sgc/39M7DV0Z3zMF0UYwolo1zsmlB5hEBXVU1n3HdSrkv8dMWuMHnwStG4u7Wk3xRssF/PZmSxW9lHDgpw2NVrrnXxME5T6eaEti8F8QaqT6bmp+n7QeYn0HBfBRiE7OBYuC/ZZ9fWQbipgjXMj4vwmx811f/b6+xjLWXWdlSJ4P7tSD2JVJceaYXbB9DuVgfXU9upr7YwmAcj/j6QOr6Vu/yBMHC3x5eICgW8dNw02mz/Tso49mzmH++aV7lQfZgjFtzSrtqL++d75yefJJ9I2GzL2zWji348xtF+DQurnDdtLWuVok
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB4792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(18002099003)(261026140227099003)(56012099006)(261021123027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261022075727099003)(10067099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?9xUR68YRDmBm+Y1XEKMaExNTjREU6tAn96cv6l+z9bNRbJpirXMjcXJ+Bg?=
 =?iso-8859-1?Q?EQeB1TCaVwmO3vQ3WWn+VPOO5VXq9omnKq1dSH9D4/H6X4BKCIRj+hslN1?=
 =?iso-8859-1?Q?y680JQY4anX3OJ37UUzoquHwyfWQiFJerZasXViWOhWg8VoV8b0sWrvMC5?=
 =?iso-8859-1?Q?tMgf41orbQ/Dj5mgaw53vPfYhks+R+fN3TWWPUCs7PuYwpRYXAGOEBnOrx?=
 =?iso-8859-1?Q?bf2l2DC2rEjK8measmLTbqVeot2kEjy96GTbBdMUJH2+jfYBCwH9c8rD3v?=
 =?iso-8859-1?Q?uSz1z9mORBdqslNJF1T1XxH6HjLs2j+Jlusqq+2pw9OkJ58Y1nNIyCXK+P?=
 =?iso-8859-1?Q?WreB8YaiMsnrut8wbzayICHRuFqBEACTWR4QpYAPeshehbunoZ+OXqKZH9?=
 =?iso-8859-1?Q?kysSALDDcoSWfNiv5/tP+JCeB6RMtddHuvq15rWnZDcrv5Kk3SkSnwaUem?=
 =?iso-8859-1?Q?mJMe7UP5YMsacZ4EX/P+n6Djz04plPhXDSxD5GRY/OScH9QG3OtwRi7UKj?=
 =?iso-8859-1?Q?uUra7aOwITUqFTU811/3oJln0zSGscvmGOVr0GCQKTCbfjlQ+h19r0+Qs3?=
 =?iso-8859-1?Q?YmQBpe2r3oAcaThYebjZo0v0CS+095dcmV9n6xwgRg3afIYwEp3G5COQMe?=
 =?iso-8859-1?Q?gNbGlkdanBDDgjLAW0ySVkEGr/fiDMlNtZaN34IW4LQcMC5BHOnCWo4olC?=
 =?iso-8859-1?Q?mNX5yo/OSQC6B2EtxzEMqSzeBfbpUHyEv4VDIxT68j+0SEibGr959NfXwi?=
 =?iso-8859-1?Q?4NDAd2s/kXUUzvXffd3u7wYdnUvTz1zeS8h8xMTzP+1GgODGz8omrDF48X?=
 =?iso-8859-1?Q?3SaenXxNvS05sbEdFjrTq+AJsD+KlkwaxaMGVRmMGmHmYLxGCDSaJrDhdV?=
 =?iso-8859-1?Q?ModKZl2IlGJSY0a8kcqFvy1oLnv/TZsh6kDMD/eaVySkY6jNvX0iXXg0gh?=
 =?iso-8859-1?Q?ETKllHYVmFzWSw+Vb6uGfk36z+Wfyv1dtb+UY/q8TBEyi1Zr3fnOL1JBgO?=
 =?iso-8859-1?Q?78VxKCX2d4C6mt2Xf+YZuasPw9cyIIM9faeCDyzRMXaA+QV+81IN8eoSXt?=
 =?iso-8859-1?Q?e4blnzZEcZJK54Y9HtoAhQI9740S47HFwLdNp3wCnRs5bh/Rs0YovupTKk?=
 =?iso-8859-1?Q?EKII5W+iL/DKe98XcnKzpBH3V9yby4xKZky5KxpWtS3GuGhzmCP1pQWUOC?=
 =?iso-8859-1?Q?XDRn+J52tIvXbfe23y2zs+C9IZ8fXC2z69y0EXO5lZG/WBL6C7qgbew1rt?=
 =?iso-8859-1?Q?0NkKc8+qnB5qMmICLwOjMh3UxYLtsl2b7pD8tTimjMKCBd9ysM2gADnD0t?=
 =?iso-8859-1?Q?svAEdMFNMjgI8AXXbgdxf+GXb4ALhRR18UNYKePlScpMzXxoDLlKeocCQE?=
 =?iso-8859-1?Q?w4nLwng3xLvcEPJpPSCmpfxn6hBiJuKtfB7ls6g/QHCQmi4UNfUBDMumkv?=
 =?iso-8859-1?Q?NkQtOz1QHzpAqfETLIbpScp25d1wvcvm8E9U18Aq4Jmghm5Ft6mG/kJ4Al?=
 =?iso-8859-1?Q?jfnnCrxmPZH6MaK0rXaXQdpAcqnZw2uZAYJOZuTw8fhwoPJil51ojdcjmd?=
 =?iso-8859-1?Q?0b1oZ/MALzQuM5R0qac+ZmwqK9yJqCnNKbOPfO72PYlPosCPYezZCeFs0Z?=
 =?iso-8859-1?Q?cc7JZwC2sHMMfhILLxOa7EMsd+03tzGZtaOU5TDUIIgI2VZ2hI0sln6BSC?=
 =?iso-8859-1?Q?J1q1z+8rI21ASQjgTNMvkICMPP7plQAmgk6Ft203i3q+5bf1+8KAfa6/2h?=
 =?iso-8859-1?Q?9Yham6iYqEcgoPXhwkEYjBxdBRZDfUtZLtqc29slzf7SXejYaTZrj+Den1?=
 =?iso-8859-1?Q?VyMfdkZWGjZ7WPytMDKMnswpHbJCnB0=3D?=
X-Exchange-RoutingPolicyChecked: OR1VmpBEXATzjbWoMXOJfjB0w7n3t30euXBPuJvVuE3v+Ch+5rS/awPrkrPsIAuFJTa87U1WL5glH5y8J/+LcPEOzZ2HuZUiLp8Rba5DRfV417uKiK5EtSl9Zn0TqHips7lUI6q9pk3Zg+YxjrEk55MEIoZuiGFcITn33tXbdcofXPDLisfj4VrVg7OPpqXYtqQjTwtO44+jdwbJo/KMxrhZBWVXtx5WSlrkr6y7AfYDgGjurfaVLz3AxNovedC2R/7ZYElZqxS5CP8Kp7TwpCku2NeNEpfBS4hF/+NrVRWesHIdzDzhVIfmYpxY75ULHaUXRZUFO32bXIuCozqJPQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 14532b97-d260-499b-6ac2-08df5195efb0
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 23:34:12.4366 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mZXwsIXO28V4SnD1eyBvn3knJZEZjl9f2Rc2OQbV4s8RBYmvIdZgNJeiTfoxbqG3GE4U3NchIz1f1bcUOboZxA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR11MB975055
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dave, Sima,

Here is this week's PR for drm-xe-fixes. It has been a busy week, with
more patches than I would have liked, but all of them are quite small.
The fixes cover memory safety issues, OA, RAS, SR-IOV, and GuC-related
problems.

Matt

drm-xe-fixes-2026-12-03:
Driver Changes:
- Hold a fence reference while waiting for migration (Bommu)
- VSEC requires soc-remapper (Michael)
- Restore default PF scheduling on failed VF enable (Marcin)
- restore userptr invalidations on VMA op unwind (Auld)
- vf: Free preempt fences on rebind worker retry (Thomas)
- survivability: Fix infinite loop in aux info traversal (Sk Anirban)
- hwmon: Improve mailbox power limit init and visibility (Karthik)
- guc: Scale suspend wait timeout with preempt timeout (Himal)
- Unplug the drm device on probe failure (Raag)
- Bump the LRU on a successful page fault (Brost)
- OA fixes related to cleanup stream on PCI unbind/remove (Umesh)
- migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE (Auld)
- allow callers to specify interruptible suballocator waits (Auld)
- configfs: Fix out-of-bounds read in parse_wa_bb_lines (Stuart)
- GuC state machine harding checks (Umesh)
The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/xe/kernel.git tags/drm-xe-fixes-2026-12-03

for you to fetch changes up to 768b0a41fe043deeacca43848f141cb8eff5eaca:

  drm/xe/guc: Sanity check GuC-reported hwconfig table size (2026-12-02 09:55:37 -0800)

----------------------------------------------------------------
Driver Changes:
- Hold a fence reference while waiting for migration (Bommu)
- VSEC requires soc-remapper (Michael)
- Restore default PF scheduling on failed VF enable (Marcin)
- restore userptr invalidations on VMA op unwind (Auld)
- vf: Free preempt fences on rebind worker retry (Thomas)
- survivability: Fix infinite loop in aux info traversal (Sk Anirban)
- hwmon: Improve mailbox power limit init and visibility (Karthik)
- guc: Scale suspend wait timeout with preempt timeout (Himal)
- Unplug the drm device on probe failure (Raag)
- Bump the LRU on a successful page fault (Brost)
- OA fixes related to cleanup stream on PCI unbind/remove (Umesh)
- migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE (Auld)
- allow callers to specify interruptible suballocator waits (Auld)
- configfs: Fix out-of-bounds read in parse_wa_bb_lines (Stuart)
- GuC state machine harding checks (Umesh)

----------------------------------------------------------------
Bommu Krishnaiah (1):
      drm/xe: Hold a fence reference while waiting for migration

Himal Prasad Ghimiray (1):
      drm/xe/guc: Scale suspend wait timeout with preempt timeout

Karthik Poosa (1):
      drm/xe/hwmon: Improve mailbox power limit init and visibility

Marcin Bernatowicz (1):
      drm/xe/pf: Restore default PF scheduling on failed VF enable

Matthew Auld (3):
      drm/xe/vm: restore userptr invalidations on VMA op unwind
      drm/xe/migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE
      drm/xe/sa: allow callers to specify interruptible suballocator waits

Matthew Brost (1):
      drm/xe: Bump the LRU on a successful page fault

Michael J. Ruhl (1):
      drm/xe/vsec: VSEC requires soc-remapper

Raag Jadav (1):
      drm/xe: Unplug the drm device on probe failure

Sk Anirban (1):
      drm/xe/survivability: Fix infinite loop in aux info traversal

Stuart Summers (1):
      drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines()

Thomas Hellström (1):
      drm/xe/vf: Free preempt fences on rebind worker retry

Umesh Nerlige Ramappa (5):
      drm/xe/oa: Ignore a HW tail pointer outside the OA buffer
      drm/xe/oa: Use the drm device address_space for the OA stream fd
      drm/xe: Reject vm_ops->access on BO mappings of an unplugged device
      drm/xe/guc: Reject a duplicate deregister-done G2H
      drm/xe/guc: Sanity check GuC-reported hwconfig table size

 drivers/gpu/drm/xe/xe_bb.c                 |  4 +--
 drivers/gpu/drm/xe/xe_bb.h                 |  9 +++++-
 drivers/gpu/drm/xe/xe_bo.c                 | 15 +++++++--
 drivers/gpu/drm/xe/xe_configfs.c           |  6 +++-
 drivers/gpu/drm/xe/xe_device.c             |  2 +-
 drivers/gpu/drm/xe/xe_guc_buf.c            |  4 +--
 drivers/gpu/drm/xe/xe_guc_hwconfig.c       | 19 ++++++++++++
 drivers/gpu/drm/xe/xe_guc_submit.c         | 34 +++++++++++++++-----
 drivers/gpu/drm/xe/xe_hwmon.c              | 16 ++++++----
 drivers/gpu/drm/xe/xe_migrate.c            | 22 +++++++++----
 drivers/gpu/drm/xe/xe_oa.c                 | 50 +++++++++++++++++++++++++++++-
 drivers/gpu/drm/xe/xe_page_reclaim.c       |  2 +-
 drivers/gpu/drm/xe/xe_pagefault.c          |  6 ++++
 drivers/gpu/drm/xe/xe_pci_sriov.c          |  1 +
 drivers/gpu/drm/xe/xe_sa.c                 |  6 ++--
 drivers/gpu/drm/xe/xe_sa.h                 |  9 ++++--
 drivers/gpu/drm/xe/xe_survivability_mode.c |  8 ++---
 drivers/gpu/drm/xe/xe_vm.c                 | 37 +++++++++++++++-------
 18 files changed, 200 insertions(+), 50 deletions(-)
