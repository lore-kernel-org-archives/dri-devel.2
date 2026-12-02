Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 871EF606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dsFxy65W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE17410E269;
	Wed,  2 Dec 2026 06:02:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D2A210E269;
 Wed,  2 Dec 2026 06:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796191349; x=1827727349;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=kPK9HJdxCivpUeBfnzkgeXx5BLamf/tokoHqSLPuCkg=;
 b=dsFxy65WXaJlf5CXAGgEmNnM1Ws4w5nVwLUfwQkVna1rEiJJ7m69Tq5X
 29+bJyvn9cllq7jL/w4hzLyrtsiwPe/mZwjW0XKJrIE8yD0D9eNE5KzO2
 YynPsOrUPT2lQJGYjto4XHdtb5Y0t/OhX4DHY734S7wFOv60c4KDRHawT
 AwB1Otg0iBUPYN7EEjRMFzFh2CWSTAg/599BKVG3nB9BsCM1hAQAsdiOT
 PUnL6vQR/uG5iDXYzHmcyq5NQ7W1Q4ckXztywUlcbN5ljwZicAPa4U7FG
 WOAOUPwsKjoMIh4zDRdJrqFqjKe4loolpf8Qzjoqn+yp+XQKlKctn7yjn A==;
X-CSE-ConnectionGUID: ANjeSoV0TFqAWKIcFGIIGw==
X-CSE-MsgGUID: YCS0qqApR8SbD7sqEhXDYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5005924"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5005924"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:02:28 -0800
X-CSE-ConnectionGUID: ZxCGaLtZT+qM9T0lOqAnsQ==
X-CSE-MsgGUID: 2OpI0rWcTleaKmJF8Tz1sw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13728781"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:02:28 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 22:02:26 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 22:02:26 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.28)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 22:02:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qZdrvB4ku17KdZXm+fyJiulIil5iTmpGe4vofXYxrkQIHq7pOydoGk8DyeSk04AZazwfQ60gVoqlHG277XIVV6pFBRQdbpyes/5tjzIgmw2dSlGnby+6GezvMC1UmpvFqYRl9l5adZpCBjiDWKENm3yj0ShMKTiQU++yNYlTt57KPmwU3w7Y0wPTDzlscfyx6LGbN/NUt6cozjxYxq+2u5kOX6h54KdQRJcmxp0SB+jQtwWJiXbu3pMlDEPFkBxK47DWheRSfNeiWKyP5/gk0CiQ3os45cIFFQGSBXKYNRQTxuXY5g3Ji16HarloZTu9lSdTgsZfkTffyGx/yqDwbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7LCyHuUUPdP+/Jgb3pgfRnHLRjDQJOFGf14lIFeOgO4=;
 b=QERzcX+O+wqCvRwkgjDmdvjw82+51AI6Qgva71VFCCrv/o9q1q3y4ezQOxIgQ/QGbsRN/PNmBVmTeSiTvNW5FoQd1tyv1PSB9Vj2xufiqgp9klz9Wjsmn4a4lYMS8dFT3cP/5UIrj6gU/CAZ9OK+og9ZqvZX1Ae0iP0Fg0NCLEPBu568a1WxwOYbIJjVOkynprYeolbimEZewrislPrA1pSLVsBpUdJcWjKAA9qyC/th+wiWi5Kw1FTJQYelQzeJRRSUbUZEa8u7albkFx0RUQoVHSN+8FXP2BR3Y5ubXQsMQrTPD5BkACbicit2Xvb/4g2PEu1ya8Cs/bzDbJ0EmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4677.namprd11.prod.outlook.com (2603:10b6:208:24e::23)
 by DS0PR11MB7926.namprd11.prod.outlook.com (2603:10b6:8:f9::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 06:02:22 +0000
Received: from MN2PR11MB4677.namprd11.prod.outlook.com
 ([fe80::5b69:f9a9:3a17:ceb9]) by MN2PR11MB4677.namprd11.prod.outlook.com
 ([fe80::5b69:f9a9:3a17:ceb9%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:02:22 +0000
Date: Tue, 1 Dec 2026 22:02:18 -0800
From: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
 Natalie Vock <nat@pixelcluster.dev>, Arun Pravin
 <arunpravin.paneerselvam@amd.com>, Matthew Auld <matthew.auld@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 <linux-kernel@vger.kernel.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v4 01/33] drm/ttm/pool: Allow backing off reclaim at the
 beneficial order
Message-ID: <aw-0ao3cJT3nZCF3@nvishwa1-desk>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-2-matthew.brost@intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201234915.3305331-2-matthew.brost@intel.com>
X-ClientProxiedBy: SJ0PR03CA0173.namprd03.prod.outlook.com
 (2603:10b6:a03:338::28) To MN2PR11MB4677.namprd11.prod.outlook.com
 (2603:10b6:208:24e::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR11MB4677:EE_|DS0PR11MB7926:EE_
X-MS-Office365-Filtering-Correlation-Id: d3091ad1-8453-4d57-2ed1-08df5039d4d5
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|366016|23010399003|10067099003|11063799006|56012099006|261021121427099003|261009221727099003|261009223027099003|261021123027099003|261009221227099003|261009220027099003|261102123227099003|261009223327099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003|4143699003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: ahIgTy1BZ7OrxNrdWeGYGlhjpwmzn+gO52tV31QlUA92pvxnwwsuWjrLdR7CJDAeLMTGX6FwNyIWZDlNENVdj2Rc6HfwgGpZmWLxroWCssIqh42RBkQgQz4o0nMvF238ZU6It2yfVS15O7ds/2v27WwKwGYsQtomoaTWMVYYNPrHiGuqWL6QHgq87CMMMd44GjWqwth7Q6RGOOVQi5a/qfHeEiIlVpveaNs8Jv/XCdLZ9f6kvbr4TOJp5qzL5M6LPnlolbjVOMoDud8RhKwNUMoBV7eW8nQuCFbpemke1LfpiHV8oRpQDmP9vs6QhHS4WyVhobv4qNWhwjYp/LZAXy8PekMLsmN01kzVuuIN1jW6FZGvdoChTaLBsJSgYaekpbsvrfdUBIGhI4pnX4EZ18T7aU8xOA39d37QPBE1pyhSXl3bECsx+3k6FpSlDAq3Yq1GSnFnT/3qxrjJJmngylLyaG55wTt8XmLAYX6+Ucsx6IIwjeD3YF7DKJ5Fyn7pigaLs+bF4lT162O2blLXhZnsKii5fCkVKU6eP9md1TLI+N4HLpFMhIZwULVYgvP2L1R3xzW8LFb3gJ8OgZ+5clZ6j43/D8UMPxh0U8qGt0s0X8lPVB+SfOj2I5NNnA8vC0K8jD59SJXstsDfMSeBGErx6mlBx7wAsz2yIRLI36Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR11MB4677.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(10067099003)(11063799006)(56012099006)(261021121427099003)(261009221727099003)(261009223027099003)(261021123027099003)(261009221227099003)(261009220027099003)(261102123227099003)(261009223327099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(4143699003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?7i9e4MQ9Qthdj0daT62iKfGWqLDvGb19vx6IEgGIPi7JUWHpHFFB/fGknD?=
 =?iso-8859-1?Q?FgC+rL8WYJpRrcM0BDbdHIsmDdKwMiksyQf/Q9dZNyQm3ceTlCjnwHNOb3?=
 =?iso-8859-1?Q?AiGONYJQwChmQk77sRiMuQtfvT8CCOzZeubvg9/DK9WV9xZqyksmemfvsV?=
 =?iso-8859-1?Q?+90G/b072mfk6cc/qEnClek7vOMGt7/isbT+ZDFLqkziDY7mLKZZO0K377?=
 =?iso-8859-1?Q?DeWMwlbGaMBcYXnMNdfpYObxBf/EB3ZatwDDUsnwkABGOg3DjlPb22HwkF?=
 =?iso-8859-1?Q?bbqN3ZJ9bRNKQgxUjtwMxBmadL/7sr5Wa1VixyALcwBYuSHVbq6qpHLzB0?=
 =?iso-8859-1?Q?BY1rYfX18GsO+JGsi9tv1nHBTs1V7Mg8qhhGAamaIESIY3TzVWDhh/J4GN?=
 =?iso-8859-1?Q?KaM9+2Uow+GoNM1lBsbR002RIVPzGQKsAnodzuY0ekdAagpFcvYyz/Ksyg?=
 =?iso-8859-1?Q?lgImsZUlYTSVDB0YkMRSOpNkPvnljAwAWaIGSyeldclBhi1fvz4LtcVCKA?=
 =?iso-8859-1?Q?ZVY1CBGoJkMhjwt7q3vpbHRHvN4V6dy9Lv9PYTM2HUqLK8oCAQXscIsqAE?=
 =?iso-8859-1?Q?NGOUfhkpvFvO9v5A/ubNyFyAk6hbtHxqHyRGfp2C1VkrDZ3cTITfNbiWsJ?=
 =?iso-8859-1?Q?s6ypabFdoKHAqnsBLVfnVBrsBrVMOjDZdsGs8jQHp1hd1BZUp410IgQpQm?=
 =?iso-8859-1?Q?/3M28wPxI/QxDktj94phw7qUWxeSA+mAct2ydthgfskm2M50Lvl5I6HI4y?=
 =?iso-8859-1?Q?mCYPRXVXPA5W5hQm6Vwy1TN0Wl0OGeFzunW9u1wMLDnZU0TxFRzCKNQlJ7?=
 =?iso-8859-1?Q?HaJEBwhlvObAf751Oh422PIgfH4cv62ccivSSh4fnqhGOjl1Z0zKT4jqcx?=
 =?iso-8859-1?Q?BjA+AIXURZCVTENYSshr+NG5jjwA8+0Y+O2P1UAKqALFuwdpEkzYEP/fTY?=
 =?iso-8859-1?Q?4Cior52fWEXnyDQ9WoZqAIuh51ALxzFfBcCJ1dUTjLY9oNlJP6yg8s7dZu?=
 =?iso-8859-1?Q?SRDLqz9/O8V3TspCrvqH+Qpb7zlyAcbymgl7W33kWJy5vvkn6lRhdtP1FP?=
 =?iso-8859-1?Q?a+y/XecLv84PFVkwNuDWV0PO4tOG2g6wscW64lWXOwdS2olH8LynA7H1QO?=
 =?iso-8859-1?Q?Y09cAyQJu94XmhYrewWSoe5tZjAwy9DKn8hikGl2945HCEnQr/uzGnkyj/?=
 =?iso-8859-1?Q?rTMJJvxbZdme/7Sho6oRpRsX8tAz2S55HAzHYJh8TDHlL/lQtOt1/4WdGm?=
 =?iso-8859-1?Q?OLO/548KPnLisYUQGGA96XRT6axFHemSyPnW/LTX/j1hN5tUO3yiMoI2NF?=
 =?iso-8859-1?Q?P0KUCLLPlf/Nq44rhLz4QSi+iLV/iYWZb9kL032aNpoHB6HrTB1LZ24E1L?=
 =?iso-8859-1?Q?c6Srl0EN2uRzFJZmcwq4y2gWaMrhWOXYiwMvfLwXI9NqkJK5Imj1QhRVmR?=
 =?iso-8859-1?Q?D/AEOZEYbeAmpCaijGP3AiI8sPjsXN19if7LEiMcpzyBtYUeWWU4cTOxvQ?=
 =?iso-8859-1?Q?/FFhz7kOvkgmPWLdKujSavQAHIvegkZbF2VPWG1ITsfxAsVvm7iWB27vF6?=
 =?iso-8859-1?Q?hKWFdb5aVjWBGWRJ+gkrSCx8/Ib2k1YQsLvRz3eqOT3w0wFUXd0W6k79BL?=
 =?iso-8859-1?Q?FppaXA7+KEbYZyXDlrIsxWihyJBXtagLigGqdNmEoXV1iALOUIJs5YbGsq?=
 =?iso-8859-1?Q?sexIgr0je77k54wi5IUl3moWlT8+QqerLahZnw7gOQO+eOki9MdFcNtMcd?=
 =?iso-8859-1?Q?q+dKaoFdh+jxR0gXgg2hqrIC0VH1lKDYTvbqd9wbkKqPUccTsGps3r8xCR?=
 =?iso-8859-1?Q?lIemqQucrhFIAZOxRxizRSXBt+zNRbocD0Axoa3e51XskmqW7mQu?=
X-Exchange-RoutingPolicyChecked: KM+kuvAqfWDhZZk/hUNWHhoEWfu8jf3V4Co1CmW4MTeM2Agp6VejwSYh3vAM3S5kAg0CyECLQdt+Ix+R3vQPn8QGoKzFznSETaSZxpGRyPujskRfjvAY3ZH+dm33JEylwJKElr+d003FGpeS+omYb0N7c0LasG4Is+Pgq8pVxrY83mqFWASDQW5Ukcc8HbjEt6UdCTyz4ExxxkS5O0hIbr4/T9/CkqHFSJtVJQlVJnW8p1e20Rjy7J5OQC3RpZAlEtM8bPW9budOrsrWVJR5gKiNYPZS6Vf9BYBFbl44Tdy373sggOlMabdJsi7+XyrSnsXiw892JkjwrIw17X2Xrw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d3091ad1-8453-4d57-2ed1-08df5039d4d5
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4677.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:02:22.6400 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jkeAGiYgu9JiIZZeoeEpziO7JkJBot0M+blWUGL6nOCKMD8/OtUoh9xtFPILeYW1tvH8NLWdytKBjTpg63Cf0q0wwSCbp/criqRgXpd4fr0fBiDCmPmebX87iF1E4yuD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7926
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 03:48:43PM -0800, Matthew Brost wrote:
>Allocating at the pool's beneficial order normally uses
>__GFP_RETRY_MAYFAIL to push hard for a contiguous high-order page. When
>beneficial-order allocations have recently been failing, this retry just
>burns CPU cycles in reclaim/compaction before falling back to a smaller
>order anyway.
>
>Add a beneficial_reclaim_backoff flag to struct ttm_operation_ctx and
>plumb it through to ttm_pool_alloc_page(). When set, the beneficial
>order is treated like the orders we already consider not worth stalling
>for: __GFP_RECLAIM is cleared so the allocation skips reclaim/compaction
>entirely, and the __GFP_NORETRY clearing / __GFP_RETRY_MAYFAIL promotion
>is skipped. Together this makes the allocator back off quickly to a
>smaller order instead of stalling.
>
>This is a no-op until a caller opts in.
>
>Cc: Carlos Santa <carlos.santa@intel.com>
>Cc: Ryan Neph <ryanneph@google.com>
>Cc: Natalie Vock <nat@pixelcluster.dev>
>Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
>Cc: Matthew Auld <matthew.auld@intel.com>
>Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
>Cc: Maxime Ripard <mripard@kernel.org>
>Cc: Thomas Zimmermann <tzimmermann@suse.de>
>Cc: David Airlie <airlied@gmail.com>
>Cc: Simona Vetter <simona@ffwll.ch>
>Cc: dri-devel@lists.freedesktop.org
>Cc: linux-kernel@vger.kernel.org
>Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>Assisted-by: LLM
>Signed-off-by: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>

>---
> drivers/gpu/drm/ttm/ttm_pool.c | 12 ++++++++----
> include/drm/ttm/ttm_bo.h       |  7 +++++++
> 2 files changed, 15 insertions(+), 4 deletions(-)
>
>diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
>index 6894536e85ce..16fd125d7375 100644
>--- a/drivers/gpu/drm/ttm/ttm_pool.c
>+++ b/drivers/gpu/drm/ttm/ttm_pool.c
>@@ -160,7 +160,8 @@ static int ttm_pool_nid(struct ttm_pool *pool)
>
> /* Allocate pages of size 1 << order with the given gfp_flags */
> static struct page *ttm_pool_alloc_page(struct ttm_pool *pool, gfp_t gfp_flags,
>-					unsigned int order)
>+					unsigned int order,
>+					bool beneficial_reclaim_backoff)
> {
> 	const unsigned int beneficial_order = ttm_pool_beneficial_order(pool);
> 	unsigned long attr = DMA_ATTR_FORCE_CONTIGUOUS;
>@@ -180,10 +181,12 @@ static struct page *ttm_pool_alloc_page(struct ttm_pool *pool, gfp_t gfp_flags,
> 	 * Do not add latency to the allocation path for allocations orders
> 	 * device tolds us do not bring them additional performance gains.
> 	 */
>-	if (order && beneficial_order && order != beneficial_order)
>+	if (order && beneficial_order &&
>+	    (beneficial_reclaim_backoff || order != beneficial_order))
> 		gfp_flags &= ~__GFP_RECLAIM;
>
>-	if (beneficial_order && order == beneficial_order) {
>+	if (!beneficial_reclaim_backoff &&
>+	    beneficial_order && order == beneficial_order) {
> 		gfp_flags &= ~__GFP_NORETRY;
> 		gfp_flags |= __GFP_RETRY_MAYFAIL;
> 	}
>@@ -830,7 +833,8 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> 		if (!p) {
> 			page_caching = ttm_cached;
> 			allow_pools = false;
>-			p = ttm_pool_alloc_page(pool, gfp_flags, order);
>+			p = ttm_pool_alloc_page(pool, gfp_flags, order,
>+						ctx->beneficial_reclaim_backoff);
> 		}
> 		/* If that fails, lower the order if possible and retry. */
> 		if (!p) {
>diff --git a/include/drm/ttm/ttm_bo.h b/include/drm/ttm/ttm_bo.h
>index 53d130a02111..cd3d3980dbce 100644
>--- a/include/drm/ttm/ttm_bo.h
>+++ b/include/drm/ttm/ttm_bo.h
>@@ -187,6 +187,13 @@ struct ttm_operation_ctx {
> 	 * when multiple BOs share the same reservation object @resv.
> 	 */
> 	bool allow_res_evict;
>+	/**
>+	 * @beneficial_reclaim_backoff: Back off from direct reclaim at the
>+	 * pool's beneficial order. Useful when beneficial-order allocation has
>+	 * recently been failing, to avoid burning CPU cycles in
>+	 * reclaim/compaction before falling back to a smaller order anyway.
>+	 */
>+	bool beneficial_reclaim_backoff;
> 	/**
> 	 * @resv: Reservation object to be used together with
> 	 * @allow_res_evict.
>-- 
>2.34.1
>
