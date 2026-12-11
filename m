Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A62606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CHR2nW3A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C4F7A112A08;
	Fri, 11 Dec 2026 19:54:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA45E10F526;
 Fri, 11 Dec 2026 19:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797018888; x=1828554888;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=xacTDxAbZq2YYwzTRzf6AYfMtf5zL5/b/i77vI9jRnI=;
 b=CHR2nW3ASH7+d+ghqovOsEo/jswMMVpQ48nb0UhKpnJBTKLardzxDzY7
 KwzyDcvwqhxTQ9gvwhshWXJ6CRoHN/UjS70h0Bozr57D0IXf13xlBwA8m
 doNeNwpbOrpvUVCoz7AkAtLvWmpAj5QOo537nXYz/aOH7L7+7Is9Nzd08
 I7SeQPRz2XQQ4vUTRvtOl1y+kbs8wvztpcFYBEXhyq2PZoRK9/HCDCNJ+
 L6+zvSQWTb0G75zxdfbwaquBXBsYwszDyPZwsRwoRuvj76uxO7NYs4MXS
 Sg7hVtzlU9dXWBc0uFkHwy9D8uZjJm2Ksnhe3Xq9gsnyETClH7CSbsS5g A==;
X-CSE-ConnectionGUID: YjZVCqIwQBiaminLQykTSA==
X-CSE-MsgGUID: moecl+naQoG3pxiM7BO+5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5958350"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5958350"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:54:48 -0800
X-CSE-ConnectionGUID: 5+0piuNHQNaWBvpwC5V1iw==
X-CSE-MsgGUID: 4cuqUaSnTXakCpB9mTHvxg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17597915"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:54:47 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:54:47 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 11:54:47 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.4) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:54:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JHDWTf3HZ9uBWk4u5L75/kPrfiACWLHYUjbuhGYsbABUCTzrAwtCGMatsPSFW6M0VT2JdjpPnSXZYAHGYEcBKyAdNn/8kgtOf5OIAMj49UFyCSZeiO3FfDgmqUFGbinvWRJTSDYSNP3SVHmaGRAuF3Kq40Oz+cuNXIGVS+4u3BT2IOPKnGuQnRojw5CjCszN8dXD7qlyaNO0jwJ2M0oFd7sFsuAEH178KVJqIRRYXF5444tJIDjyWH+gtWPdijzyDwoWr4LrV1QPATo01vMjSbVIl9l4M3DD9NJ3im0noofSUtQqcYG7RutHY7prcvEK7Qg2/rIcBLm57wL/tijskQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xacTDxAbZq2YYwzTRzf6AYfMtf5zL5/b/i77vI9jRnI=;
 b=CtMEPS1WxnAiG1kLhFg4j2m87p6qjxiO1UDXBBfKegA80PoytAu3qJMbRr+dlA//Fm0R8UYYQNYg4OQEEnTRVDDaNMjn6L04HYMotROr5YfnZ6jQTzti3ilIVO4p8Pllh6FKhoAdHnyvSv5PAV3lB/0MOo73PwsYY2ZUQ0KgCZ9Q8ZvcnEcihJleYtzJDA2+Q0uMkLLrTAgD9SZ32pzaB+JAvUEO1U574wztkSkQq6cMrQ3QhMNmDwODWougYCnEVnb1Trb9bY5JBssm+eER/rOTAgHu6A1YayhFE2GNmSIkO+7NkiemMyOul1rIgJbk1mICRhJLsGSE3FIPGambXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 LV2PR11MB864032.namprd11.prod.outlook.com (2603:10b6:408:3a9::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 19:54:36 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 19:54:36 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <dri-devel@lists.freedesktop.org>, <netdev@vger.kernel.org>
CC: <intel-xe@lists.freedesktop.org>, <linux-doc@vger.kernel.org>, "Donald
 Hunter" <donald.hunter@gmail.com>, Jakub Kicinski <kuba@kernel.org>, "Riana
 Tauro" <riana.tauro@intel.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 0/3] drm/ras: Retired pages follow-ups
Date: Fri, 11 Dec 2026 14:54:32 -0500
Message-ID: <20261211195431.3860301-5-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0238.namprd03.prod.outlook.com
 (2603:10b6:a03:39f::33) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|LV2PR11MB864032:EE_
X-MS-Office365-Filtering-Correlation-Id: 67c71564-21e9-47bc-fe1e-08df57c09580
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|261102123227099003|261021121427099003|261009223027099003|261021123027099003|261026121527099003|18002099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: tM2EqKgK8aY7++tn7SgFRm7IX8zgJRxrVCRKFhNWhF6g8ZnXCLjr6uzHo9sireArIwB75KPfA6eANH3NsEJnN3Q1v69Jhrc5oIqRwwqseNFkOYBxXHHC3/qStI1mRHbJTutlLi4wAWqzWZU7oN0DEL2aPXeJdeYhJpe+lAkKh7nvDRHNKwjYR7KHHI/tt27+h2nTHN5jfms1W0Twoi4h6y3f9ofmt49JOF9d9g5gh1Mhtz9Vwl/U8k+1C4N9Fz3Jw2a5QH08w03LhrhTbJYTrO5XeZZDj3TmGw8wSJ+wq8M7rKALwBCNjeB70gnVyJDDnqDfggpS8/WUdJM/nE81l2os40yQp5vJiQREmnzJ4vpZG+4IFcn4tHHI2Vs3hb4lypHUtuHs3AiloexCCxDeiNuOyz2RSDroPyU/ZeeuPUAj8u4vW7xP5UmJKDdvkoGUMwbC7CZvV1gyEMO2Q3dAvXC/Tn7PycCS2qjh9i2vDwhIltB81scEZ/+OPLoxSMUA2hhWFu1UYmpyG6MQcD4Vp72VuRWaiG5nl8Ps/VHG1OolxwCHO6jkNbhfG+K6/PiIMcIdU+vyjiGUe+vQ/w2E01MSiuosCUs/sDMnNJ9KH83ce/lVLHxP0Olh/yBp5mqj0Il6PkZu0dwSq2J3F4JxNQqqX1HiGW6SgTvlPxnVK3Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(261102123227099003)(261021121427099003)(261009223027099003)(261021123027099003)(261026121527099003)(18002099003)(11063799006)(56012099006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aFF4clJCa0czY3huUW5xaUJ0R00zVlFhSDJGUVJVd1lOdmROV2IyMlhmd2l3?=
 =?utf-8?B?ZWhkS0pZYThSM2oxSmxHWktqR2ZUZzJaOERBaVUrVjdzUlI5QkRINXI1THZ0?=
 =?utf-8?B?RmlDRy8yRjc1UGxPcEhiZlRDK2Q3NWZ4ZkVZWjA5MXU4TUFYSjZENllUU0Rs?=
 =?utf-8?B?ZUtINDFZWjNzMWVtU1ZZZlZpUGNsTGlOUHVCL1l6MWF0R0NOWUxMbGt2bm5v?=
 =?utf-8?B?MmhOam44d2o2aVJtcVRNOE5ZN2J1UXJKNlJzVVB2SWVjTHhmc3ZTNWpuSWht?=
 =?utf-8?B?b3lhMEFIRnI0ZHhjYlJYM1NoTTREdWU0OEsrV0JyYVdMOHlUcHlkZ3VpZU4y?=
 =?utf-8?B?dWhuS3R2UWw1Qk8wRk1jT0F5VU9qeHFVSFc1dmpIdDhZdDNXU24rWDVXMDcw?=
 =?utf-8?B?OG5XT2I1TWVaMHJkUWgrNkNvM05MRDhjTEZBUCt5dmhlMk93NlR4b2FvTFEv?=
 =?utf-8?B?eHB5YjU2YXFoWFVTQzFGVzdFRU42UmYwU2I4aW9OVnRxTnd2L2lLOHNkQ0RN?=
 =?utf-8?B?VEMwYmQ5YVp5a3psQko2Z3dYcktJai9ZTG5PTlZtbi9JbG8yRi8rNTR1K3FD?=
 =?utf-8?B?UUlPSWJqZVdLZkl3MnNiK3dkMlg1amZUbklPdHlaNktDbG9NSGhoTUNsckNU?=
 =?utf-8?B?UUNvWjRVdkg3MTNwQThYYUN6R05Od2pGQUlqZG5nSUhBU0dreTdXTGZjOXR4?=
 =?utf-8?B?NC9Qc0lDcDIvSC94U3Zuaks2MXBVR0Y0QzdIZDdTT3IyYXRMekVXZ0xmOVRh?=
 =?utf-8?B?b29xbmwzMkdGUzNLcWxhK25YNmVnU3R0emdpVXgvQUxYTDgybXk1VkZkZjRD?=
 =?utf-8?B?cml2SXVnd0IwclI4dnJtKzc0QmFraDE5d05vdTFXeFdoMU1HSEZua01zNS8r?=
 =?utf-8?B?SDFXbWtkdTh1LzdCK21YcFd6L0dnak05VlVCZnNWL082T2VyaE03VkRaSTJZ?=
 =?utf-8?B?WUFmbkNkRml0OHVPS2VFUlRVYWdsU09pM3VUbk5YL3ZqMlZ1RkZBeDVGUTdx?=
 =?utf-8?B?YUFpdnNjS0gwQU1MRFArRE01S0hNek5JL1ZXS0NxdndBRmFWSXcwa0lWWlgr?=
 =?utf-8?B?VVdhQThyYThIR3dqV0d2Q1JrS2pscUVpYTczOFJDaGR0aE16ZHJDNTlHelpw?=
 =?utf-8?B?d3hoVkloOGhUdk80NDkzQVdNM1IyR200cXdnSXRWS3VnSU41aU5ia3RObXR6?=
 =?utf-8?B?T2p4MVdaQVNQUU4zM1JOdUUyV3oybUFRaEs3cnI0UTRhWEZjNmpHdDhabUJ6?=
 =?utf-8?B?VkxZT250Yk1EN25JR2VaaXB6aEFWVCt6YjdZa21BT0IvZlJFZ0lrWHpMS2lW?=
 =?utf-8?B?QktteUZWR1laUUl6L3ZpRUFoVndtcU11Wi9wZnk2YXkwaWN6dEdaNmZYSjBv?=
 =?utf-8?B?aEhjNnQxYi9saU50eHdWMVVDZVNSd0d1UXJQTDlnVWN4QjBwTEZuTUVUbTlP?=
 =?utf-8?B?SWoxOTRhUHd5cXArTDB3amVMR1lzdk5GOStIUGp4cXIzZ2QyWWdxMmdGQjJs?=
 =?utf-8?B?QzZiY0lqaTFSNVVzZlBzYUNabWRwZDh6cXA2K3pwRytTdGN3ckRKbEJoakll?=
 =?utf-8?B?bkk0SnlsSXJaOExjek5Vc3BZY3FzWmFNUkNBMDdMNS9zQVN3Tkg1SUM2K3Zo?=
 =?utf-8?B?ZVpOM1hRUytrRjd2M2VJQm5aRStNK0o3L1BzdjNVMXMzMWpBOHY1SVBndW0v?=
 =?utf-8?B?UExrQ1VwWGFtTXJ5Q1A0eFJmazkrd01nMERLK05GMlNNZE9LYmE1OXBMVzdp?=
 =?utf-8?B?VFV3bG1FN1VpQzJ5clZYcGF4UnFKc2NtNGNTSEVLVDBzd2dHZlA1L2d6R2VW?=
 =?utf-8?B?YmlOdmpRaHBhZ2pkQlhaaE0xNHovVUtaQ01ob2RJNExOYmVaODFCekR0SHRp?=
 =?utf-8?B?cjgyaWtmWmg5RXVJa1dyMGRubHkrR2kxUlBDekUzRkJjTHhydGhJSCt5Rnhp?=
 =?utf-8?B?SFhidktHY1pDbzR2SXNQN3EzUGZ3Ukx3RzZMTWhXZTdhRG5QVkVZdmFJeTV1?=
 =?utf-8?B?YTlpczBPTHRrRENpWC8ybTlkQUN4eTd4andCTHlFUzZEZHA3K1IveEJuem9z?=
 =?utf-8?B?TGphZ0NEZVRCUGFNaVMxQ0JOek8yQTVvRmhvakZyaGtGNHZZMURwRVdsb0tG?=
 =?utf-8?B?TGRSODB5N1N5UVpiRk9FejY5TWlCUkQ1UVByeU03SU4zTHFQTW1tQU1xNEdQ?=
 =?utf-8?B?TGJvS1ZXV3A4YXFPbEdvb0l3ZTR1dGp2WVE4aFNCNEkyOUwxR2JVSXlMbUQ5?=
 =?utf-8?B?R3NVUXVwTmRubk1CVk9EeGhrcTZia3A0cHZDbWNnUHp1UUJvdDVRemNRQmg0?=
 =?utf-8?B?UmIrdEF4aExrNno3aDZPbWNEejFRUmR2c1ZNaTJPd2Q3eDBJZEh4Zz09?=
X-Exchange-RoutingPolicyChecked: NQRLcZ9TVohz+OfeaLjudOKJ3ojS2wPojXPQi0Hqny3ZsSH63k+bITzkHaHpWjC5iFX+Nu3gEtV9hd9etrZBm8kiaSX/7EyG7HgtxacxWB0PP9A9shOkWIfrznNLMqXxal6nGkO88DNiXsnj3BwLca19q5TcMiErHrYNitypKN6ATyooHCqdnYg8uGKSt0lDS5aYDXaDAksENnH+5hkpxtNYVC/mPxyx+rTEQh67ObePt7WxcflMUGrbCV4SpM5h8/FIalJncUzZAuGqKz07/eGuhWrQh+uQc0aTXI2EUNnxD72h3CFraZmO+Tm6+83JCSzLcEiLf3YpA+rsLAuWmg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 67c71564-21e9-47bc-fe1e-08df57c09580
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:54:36.5924 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XR6HJ+tNvEN4DvvoIRoUGUKlqxeN+j6Ghp0T8wXWPMFUrmlNJE5sPAG6+R6mbMGcZivHWHhkSoeq9Qfletb+zw==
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Small follow-ups to the drm-ras retired pages:

 - Patch 1 makes ynl apply the display-hint to uint and sint, which it
   does for the fixed width scalars only. It can go through net-next.
 - Patch 2 shows the retired page addresses in hex with it, as addresses
   usually are.
 - Patch 3 clarifies that a retired page is a page that has been offlined
   for good.

Sorry for the quick resend... Forgot the base ynl patch in the first
submission.

Thanks,
Rodrigo.

Rodrigo Vivi (3):
  tools: ynl: apply display-hint to uint and sint
  drm/ras: Show retired page addresses in hex
  drm/ras: Clarify that retired pages are offlined pages

 Documentation/gpu/drm-ras.rst            | 7 ++++---
 Documentation/netlink/specs/drm_ras.yaml | 1 +
 tools/net/ynl/pyynl/lib/ynl.py           | 2 ++
 3 files changed, 7 insertions(+), 3 deletions(-)

-- 
2.56.0

