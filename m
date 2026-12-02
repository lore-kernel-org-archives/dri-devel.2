Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02FC606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iZbV3NCm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D39811123A6;
	Wed,  2 Dec 2026 16:40:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA2DE11234D;
 Wed,  2 Dec 2026 16:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796229605; x=1827765605;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=z2ucun5iS23N2jNXkcud0kvGbig9vG4l2ee7/wyMJDM=;
 b=iZbV3NCmA6roTh3mMwuZxLVu6q1hUDPoh4vmo3A76O1jCwfY8vX1r4Qd
 0ehS6uvaDDl6Y06UcjAMeFeVHElEOkxF7Z9b8IrF7IwoP3LKEdTMM6BIz
 eMunlqjEgZcDlvxocFfJMkyv00Gs8cqUWjnoTqMBIFUtrQIeboceiMhI+
 4w4a8l9AMish7trtjWyRDBslcexH1rTZyXnkQ90rZREc/9jSDyK75zpAD
 k1y3lFtTRiPTpigp0GdmaxmUmdVNg0jzENA3y0iJRuwCFocNfA47OjdMz
 6bKnDqDWlOTJP5kbQPma7J+OOIwRBmFWdjD0T2FMoB2a6BAuTfqsZ1nUT Q==;
X-CSE-ConnectionGUID: fDaxMZsWQCCbo+3Yd5Bgmg==
X-CSE-MsgGUID: KcBbkLMTTkizunZWswPidA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5022393"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5022393"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 08:40:05 -0800
X-CSE-ConnectionGUID: YliaBXSKSs68L++QfSAVew==
X-CSE-MsgGUID: P7k3BbadQairzATxVrwvvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13784436"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 08:40:04 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 08:40:03 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 08:40:03 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.35) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 08:40:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bW5VJCgX0ple5HLE8LlBUjvdO0NIoKJE1x4twSpFkOc4rOhGkI9E6HHQG8QzgdeVu44VoYdPJa2mU8+891bvO3PbrcjN4rmuZ690cM+m6OAi4e9sw8uq9XfytmLatbR0cloPNYU6P6kIHe/gqc7qxNX6u6b5Y2ZQdmSXhF5un3ctjFkmTkNcEHOxEwzDck7QKkeSHeRvvR+IKlQnrGEe2h8qhGmu00AnhkQQzEwxVZCy94tDOMOu6M03q2Jpr+S0TjmBn+Y+UUIKGwjV1h0JIma3/Pze7s3B4i/hnQQROiuVOtjkNbFHvqi+Nzb6Vnf0DEc01nc5VemO469PrVKHKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z2ucun5iS23N2jNXkcud0kvGbig9vG4l2ee7/wyMJDM=;
 b=ypjogKkInmkBI4O/EVP51LPHaLsBGUmTlBQgAfutO1zCzJbZQHbh6j5wSAq8sBTA7wwF+TRnIxhpQ4OITUyur7lNZusyDO2AkY4b40nO26hitGYv/ySXnYiLfi5ZH2BuO0ArByF9eLHXFql6ykKz6JcyY2qFXPw44vxahRJZBSKD+13pIVVOhxnoHgMm2ojghJWa8bH5UfSmxxOMB5pZFr6DV4lk/6nwbp3fc0tB5c6NvTJhDTDKvPCB0RIkgGwbXRl/Lr25iFRUrKT9i23sX/E7iV5FHfoZI+7fzzA+Pcj3L/Ts4Lc89ZW5G/lytProeu3HeptNSGpPqPAtJyhLPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA4PR11MB9131.namprd11.prod.outlook.com (2603:10b6:208:55c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 16:39:57 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:39:49 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <riana.tauro@intel.com>,
 <tejas.upadhyay@intel.com>, <zachary.mckevitt@oss.qualcomm.com>,
 <aravind.iddamsetty@linux.intel.com>, Himal Prasad Ghimiray
 <himal.prasad.ghimiray@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v8 3/3] drm/xe: Expose retired VRAM pages via drm-ras
Date: Wed,  2 Dec 2026 10:01:00 -0500
Message-ID: <20261202150056.337399-8-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202150056.337399-5-rodrigo.vivi@intel.com>
References: <20261202150056.337399-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY1P220CA0050.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::12) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA4PR11MB9131:EE_
X-MS-Office365-Filtering-Correlation-Id: 870c74dd-48a0-4e70-037e-08df5092e188
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261026121527099003|261021121427099003|261022075727099003|261102123227099003|261009221727099003|261009220027099003|261009223327099003|261009223027099003|18002099003|22082099003|11063799006|261009221227099003|6133799003;
X-Microsoft-Antispam-Message-Info: LuDQgOLk+BM5MZQl0rDUJep1wSHjQ3B4og3nUsnqxgYt5qS4SjHxrVb2MEwlluNHtmR9h0rJm/aMkFJ5uTIf7OESn9jqoIt5B9Kl3FXQqpxzKCU8lst3aoYmG2+JtuwDrZFk+tUKZozQYekhrZjky5iv6uSW2B1NEQm8Ut9y4W1zIIz9F4QYG0qdyBqChS/I3CH3qWJPlWBPlm1NvWeLFVvB/K51Dj4N7TL2S/HNL8Go+0BOzQMHRASmhif9wQd8Vwjg7OrgnoV7dEyCYwBP4TM659MY4HpiwMNkatLWwD6+xqvgre9hhoMzqLFftifdhq3SXnaizTCoDhvc5S4kGbonffi8jiLNZGrBKqKoVOaJw2AfN1li10AFyYZ5LcCb9Kgw7iqlXMvohuOPMHwDacq7kMGeaPhN7bDebFLy3lh3WflWPLNSzV/0pqRx3i79T7PjpdGhcuiBUFtfq5hAH/VGLs19uhfg0svItxkl+7+0ouJFp1Q7xQc8XM/Sc8syGVowx0CpKOJD9wh9R2NBt8GaewsaAOQ03oxxuS81eS61qTP4rtkZTniA4dEr7JbEBv4TYynvhFSpZisCDm57D+SJTn73VKQdG9pEFN16NrvIzEXQpIwqkT225cPUIExDuF0kBXFPXsO3MbX0L4cJ4rARhovzCPdGiLxPtMmTJmw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009221727099003)(261009220027099003)(261009223327099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(261009221227099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZzbUMjiW6B3xiwxxEdYMPAt0OliiOL80t5N47w+pTwLrJIwispnmz3UGEuoS?=
 =?us-ascii?Q?cI7sw7KJIn+ug1c7Q4MldlBnVgPWiIGe+8eB3C8BrUl9BmgIEV/aafGTqPIM?=
 =?us-ascii?Q?tckUG9VP+aR/d6BDg7ODegW9O/utrLU6Af2cQ3KY8cfrhm5FqmZG6n/28BBV?=
 =?us-ascii?Q?7cB8/rneEqlQOg0odvpv7g6YpU1aSu4UvbVPpuMSSMgaelRZVsVMWZimwF24?=
 =?us-ascii?Q?darCt3fYSlLPbZpdWW/q1wGbUzBhEilZYWhjk+VjEcZvd7UEitcJJmokPCCq?=
 =?us-ascii?Q?w7oTXUa4fGOvTMl3ExD0MbzklC2oxIb38KuoSe7E5W/xG+S9KgVkBdPaqUm/?=
 =?us-ascii?Q?irPnce2awWHw0hrTU/vio8GnlRfo1wT4Ci3/S/eYjEX24fif/ZNDWKYp+i0l?=
 =?us-ascii?Q?fXNWmv22OfNaq+Xqzw4ORUgbllBf472tm/UCh6+IPyo+wTXYMiTATnqYQBYB?=
 =?us-ascii?Q?Dqsq4M+Gt3iWUXcLHu9zmCThJr2voNK3jCdS8CPOA6ZbAWp2ByqphwmJMf7t?=
 =?us-ascii?Q?gaiBk8mxiL13MIDOSzrRpcQYdNux8upB9wvYqgORullXlj7uN3nGxEz/C+q7?=
 =?us-ascii?Q?lHSTfc6JVrs/aIFxBVCuI8rzqrrsNc+DxQ03lekn+52KxP/ksPa05KjUsHT8?=
 =?us-ascii?Q?bnriwLUGR6IqunGnno1G5hOc39/TMTn7uwer240bsSBnH4RwkhjxysIOW3u3?=
 =?us-ascii?Q?XH/BOD4uvwZk8kYl6Yop+mbzbPGqO4m//zzc0b21ERxiRza6U4ZlKMIxyGj2?=
 =?us-ascii?Q?j2qVH+ATUpBqLAeA6gER89rxhAyqKOPADLtsdXPuxyBg5kJ7kZI2mVk1dnCC?=
 =?us-ascii?Q?Dwq8ayvcwTnINvUnxh3fH7MbE/shYT21bEZOqLPzSpj3ytzu2cj9EVQ5NDVy?=
 =?us-ascii?Q?A/RGrCahxp8Zb7JoGl6OQ0YRrF4hXD1Jj6ET+XknZeTrauXaxdMNqg/Mnkyi?=
 =?us-ascii?Q?rCa2HoxQ/AcjF8IAlRg1eFSvbycRmkVxzihk8s6rB15kC9mu3M15RNmJhNdl?=
 =?us-ascii?Q?uOnhOpgxVaAICa4DDf9Q1+JebcCvXN8+GKJq9EUULUi2IoZePVuCdzOob2yK?=
 =?us-ascii?Q?XGx8Tb0CYybJsl+7HzzS/Lx51n4ZhI0PQdIAt1PCE8di5rPUa1sg4kNejT3j?=
 =?us-ascii?Q?xFNFNgrkNRbJBOEW2Z+xna5Y1/Y2/c07lOXB9vtGMHoqmDBSi+raXKi/Rd7r?=
 =?us-ascii?Q?C9EBRGGtG0xO4i2DPyuWI3mYHcvfsSOqknU6KBAenNPV45hEfPEbCK3s2FL+?=
 =?us-ascii?Q?oKYnSG2Y6ABG6Z5jT1TldvhX/pUWuFKariXn0PAlrp5a9fl69eYV+vYFqXLl?=
 =?us-ascii?Q?cLLVmEBVzqxUqZNso/LyU43OMPmxMx2tKVUyVsUp44V03wBaLRv0ov6MVGux?=
 =?us-ascii?Q?3HG32WL3t9DBv4ytYx+WGHZYSV6WRDc0UPT2CmFPj1a0scTb3HIoleN5+Y24?=
 =?us-ascii?Q?ib4qzS5Mgu3JjbrLhgpUlrUbOuNPjlJBpDEPAw3c9br3gnqolh3xJpY1FFbz?=
 =?us-ascii?Q?zPlOe/bmmDyp6e1CvI9eNfgN8tLYgC7qPLqde1Q+ueja+QXFX6sBH7N+oYLz?=
 =?us-ascii?Q?TcT5I0c6a7QAlKYPbP8UnCOSkmb+1vXr0+9jqbC1zIaRRdaMHWW0JCXmgtds?=
 =?us-ascii?Q?iWAcwjxsT3uq8SJ8LKcgg/GWYFvst5UiWjNU63v0BWpnzIn4cAuDvuwGmZXt?=
 =?us-ascii?Q?WYdbsJppbCpS7t1BgowTrnBBvT3/s+BD3n6l5zTVy9nyCE+bu4stqqq19oSL?=
 =?us-ascii?Q?avE9SqQIpg=3D=3D?=
X-Exchange-RoutingPolicyChecked: QGx6YbI5ynKH/HiX7/SLuCfgJxBAGkBY1zrTOHBagqJVBvVqZ1rq8HO7TPKox3jNzwTxW9a8I4ezk5mPGNQRCTv3rS67R6uiPiYe+lZyoTJHC8ES5mGfxRbbSf/JKrppAY0m8l1cBDenYO+tJYe3MgykkQjK4oHQJWvs1NLU44NiCBwm+wRAueLFq7+3xE6pEJ7OMunZNe0RtEJhjyx3fQJLG2gTd8ZxW3Y55P2kTL1ZHLW2jiWBmZwn8PcvstiIITCGvfyJNj0yK60IWecTjGpMfStM4+yWMwO9OeAzX24mBKU7B+gzdu0y9Z5PsQHvxwWOLpqVHnYvL9RfDHHI5w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 870c74dd-48a0-4e70-037e-08df5092e188
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:39:49.1853 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nFjxb9GMXVxlrH+Sk7pcZldnghxgdwFza7UCqsdtI2sm04uJOkgWbPJ4FUdUuc3W9mWNz8krrRbbkguytVO0OQ==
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

From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>

Retired VRAM pages are only visible through the vram_bad_pages debugfs
file today. Register a drm-ras retired-pages node so userspace gets
them, and the maximum number of pages that can be retired, through a
stable interface.

The snapshot of the dump is taken in one pass over the page lists of
each VRAM manager, under its lock.

v3 (Rodrigo+LLM):
 - Use the drm-ras retired-pages node type, which replaces the nested
   retired-resources layout (Jakub).
 - Walk the lists under mgr->lock instead of RCU, which they are not
   protected by, and stop reading the buddy blocks (Sashiko).
 - Add a generation counter for interrupted dumps.
 - Keep the vram_bad_pages debugfs file for now.
 - Remove deprecated Assisted-by tag.

v4 (Rodrigo+LLM):
 - Register the node at the end of xe_ras_init(), once the retired page
   lists are fetched. That point is only reached with a system
   controller, which replaces the XE_CRESCENTISLAND check and keeps the
   node off VFs (local Sashiko).
 - Report the list generation also when no page is left (local Sashiko).

v6 (Rodrigo+LLM):
 - Add the pages to the drm-ras snapshot in one pass over the page
   lists, instead of a walk per page, and drop the generation counter
   (Riana).
 - Do not read the pages of an unplugged device (Riana).
 - Return -EINVAL when firmware reports no max pages (Riana).
 - Do not register the node when page offlining is disabled, and do not
   fail probe if the registration fails (Riana).

v8 (Rodrigo+LLM):
 - Rebase on the enable_vram_page_offline configfs attribute (Riana).

Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Signed-off-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
Reviewed-by: Riana Tauro <riana.tauro@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_drm_ras.c      | 78 ++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_drm_ras.h      |  1 +
 drivers/gpu/drm/xe/xe_ras.c          |  2 +
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 58 +++++++++++++++++++++
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |  2 +
 5 files changed, 141 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_drm_ras.c b/drivers/gpu/drm/xe/xe_drm_ras.c
index 86c589437a9f..adc7793ffcd3 100644
--- a/drivers/gpu/drm/xe/xe_drm_ras.c
+++ b/drivers/gpu/drm/xe/xe_drm_ras.c
@@ -13,6 +13,7 @@
 #include "xe_device_types.h"
 #include "xe_drm_ras.h"
 #include "xe_ras.h"
+#include "xe_ttm_vram_mgr.h"
 #include "xe_wedge.h"
 
 static const char * const error_components[] = DRM_XE_RAS_ERROR_COMPONENT_NAMES;
@@ -272,6 +273,83 @@ static int register_nodes(struct xe_device *xe)
 	return ret;
 }
 
+static int query_retired_pages(struct drm_ras_node *node, struct drm_ras_retired_pages *list)
+{
+	struct xe_device *xe = node->priv;
+	int idx, ret;
+
+	if (!drm_dev_enter(&xe->drm, &idx))
+		return -ENODEV;
+
+	ret = xe_ttm_vram_get_retired_pages(xe, list);
+
+	drm_dev_exit(idx);
+
+	return ret;
+}
+
+static int query_retired_pages_info(struct drm_ras_node *node,
+				    struct drm_ras_retired_pages_info *info)
+{
+	struct xe_device *xe = node->priv;
+	int idx, ret = 0;
+
+	if (!drm_dev_enter(&xe->drm, &idx))
+		return -ENODEV;
+
+	info->max_pages = xe_ras_get_max_pages(xe);
+	if (!info->max_pages)
+		ret = -EINVAL;
+
+	drm_dev_exit(idx);
+
+	return ret;
+}
+
+/**
+ * xe_drm_ras_register_retired_pages() - Register the retired VRAM pages node
+ * @xe: xe device instance
+ *
+ * Called once the retired page lists are populated.
+ *
+ * Return: 0 on success, negative error code otherwise.
+ */
+int xe_drm_ras_register_retired_pages(struct xe_device *xe)
+{
+	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
+	struct drm_ras_node *node;
+	int ret;
+
+	if (!xe->info.has_drm_ras || !xe_ras_get_enable_vram_page_offline(xe))
+		return 0;
+
+	node = drmm_kzalloc(&xe->drm, sizeof(*node), GFP_KERNEL);
+	if (!node)
+		return -ENOMEM;
+
+	node->device_name = kasprintf(GFP_KERNEL, "%04x:%02x:%02x.%d",
+				      pci_domain_nr(pdev->bus), pdev->bus->number,
+				      PCI_SLOT(pdev->devfn), PCI_FUNC(pdev->devfn));
+	if (!node->device_name)
+		return -ENOMEM;
+
+	node->node_name = "vram-retired-pages";
+	node->type = DRM_RAS_NODE_TYPE_RETIRED_PAGES;
+	node->query_retired_pages = query_retired_pages;
+	node->query_retired_pages_info = query_retired_pages_info;
+	node->priv = xe;
+
+	ret = drm_ras_node_register(node);
+	if (ret) {
+		drm_err(&xe->drm, "Failed to register DRM RAS retired pages node (%pe)\n",
+			ERR_PTR(ret));
+		cleanup_node_param(node);
+		return ret;
+	}
+
+	return drmm_add_action_or_reset(&xe->drm, cleanup_node, node);
+}
+
 /**
  * xe_drm_ras_event() - Report drm-ras error event to userspace
  * @xe: xe device structure
diff --git a/drivers/gpu/drm/xe/xe_drm_ras.h b/drivers/gpu/drm/xe/xe_drm_ras.h
index 723229b2cffb..a6fc2255986d 100644
--- a/drivers/gpu/drm/xe/xe_drm_ras.h
+++ b/drivers/gpu/drm/xe/xe_drm_ras.h
@@ -13,6 +13,7 @@ struct xe_device;
 	for (i = 0; i < DRM_XE_RAS_ERR_SEV_MAX; i++)
 
 int xe_drm_ras_init(struct xe_device *xe);
+int xe_drm_ras_register_retired_pages(struct xe_device *xe);
 void xe_drm_ras_event(struct xe_device *xe, u32 component, u32 severity, u32 value);
 
 #endif
diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 57d3f4b92fad..49f49fc23aa3 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -1525,6 +1525,8 @@ int xe_ras_init(struct xe_device *xe)
 	get_offline_list(xe);
 	get_offline_queue(xe);
 
+	xe_drm_ras_register_retired_pages(xe);
+
 	/*
 	 * During probe, process and log any errors detected by firmware while the driver was not
 	 * loaded. Critical errors such as Punit and CSC are reported through Pcode init failure,
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index 58e9612e5486..4d5e96a97abe 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -10,6 +10,7 @@
 #include <drm/drm_managed.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_buddy.h>
+#include <drm/drm_ras.h>
 #include <uapi/drm/xe_drm.h>
 
 #include <drm/ttm/ttm_placement.h>
@@ -625,6 +626,63 @@ u64 xe_ttm_vram_get_avail(struct ttm_resource_manager *man)
 	return avail;
 }
 
+/**
+ * xe_ttm_vram_get_retired_pages - Get a snapshot of the retired VRAM pages
+ * @xe: xe device instance
+ * @list: drm-ras snapshot to add the retired pages to
+ *
+ * Return: 0 on success, negative error code otherwise.
+ */
+int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_pages *list)
+{
+	struct xe_ttm_vram_offline_resource *pos;
+	struct drm_ras_retired_page page;
+	struct xe_tile *tile;
+	u8 id;
+	int ret;
+
+	for_each_tile(tile, xe, id) {
+		struct xe_vram_region *vr = tile->mem.vram;
+		struct ttm_resource_manager *man;
+		struct xe_ttm_vram_mgr *mgr;
+
+		man = ttm_manager_type(&xe->ttm, XE_PL_VRAM0 + id);
+		if (!man || !vr)
+			continue;
+		mgr = to_xe_ttm_vram_mgr(man);
+
+		guard(mutex)(&mgr->lock);
+
+		list_for_each_entry(pos, &mgr->offlined_pages, offlined_link) {
+			page = (struct drm_ras_retired_page) {
+				.address = pos->addr + vr->dpa_base,
+				.size = PAGE_SIZE,
+				.status = DRM_RAS_RETIRED_PAGE_STATUS_RETIRED,
+			};
+
+			ret = drm_ras_retired_pages_add(list, &page);
+			if (ret)
+				return ret;
+		}
+
+		list_for_each_entry(pos, &mgr->queued_pages, queued_link) {
+			page = (struct drm_ras_retired_page) {
+				.address = pos->addr + vr->dpa_base,
+				.size = PAGE_SIZE,
+				.status = pos->status == XE_PAGE_RESERVE_FAIL ?
+					  DRM_RAS_RETIRED_PAGE_STATUS_FAILED :
+					  DRM_RAS_RETIRED_PAGE_STATUS_PENDING,
+			};
+
+			ret = drm_ras_retired_pages_add(list, &page);
+			if (ret)
+				return ret;
+		}
+	}
+
+	return 0;
+}
+
 static int xe_ttm_vram_purge_page(struct xe_device *xe, struct xe_bo *bo)
 {
 	u32 q_flag = DRM_XE_EXEC_QUEUE_BAN_REASON_PAGE_OFFLINE;
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
index d77f067d197b..7fdcd9836148 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
@@ -9,6 +9,7 @@
 #include "xe_ttm_vram_mgr_types.h"
 
 enum dma_data_direction;
+struct drm_ras_retired_pages;
 struct xe_device;
 struct xe_tile;
 struct xe_vram_region;
@@ -33,6 +34,7 @@ void xe_ttm_vram_get_used(struct ttm_resource_manager *man,
 			  u64 *used, u64 *used_visible);
 int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr);
 int xe_ttm_vram_inject_fault(struct xe_device *xe);
+int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_pages *list);
 
 static inline struct xe_ttm_vram_mgr_resource *
 to_xe_ttm_vram_mgr_resource(struct ttm_resource *res)
-- 
2.56.0

