Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19940606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Eumx5yDd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 80CA610F51B;
	Mon, 30 Nov 2026 22:52:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 99C4810E0D2;
 Mon, 30 Nov 2026 22:52:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796079160; x=1827615160;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=bYqL840zMsrVo/Du6K5AzDIEXehb7nQ/f4MqZOi/lgU=;
 b=Eumx5yDdCxL6aSezmopDHvo6gg7ChqnbhSuZovfTGSCWQY++kKkbMd/y
 aBSI4A1KpkxLdc3M6JRNOebSXM2Lh5qBpjSZw1aDa9aLgP1NVboWK2928
 Z2KhgPNXIx7p+GQggvUY/UMk+iZYCgcDtnimunqranpcsr/pjO7ip4+hj
 Y2GFENLrsOWYB8MLb+fkMREpOO5O/jkxNsX5aDFtXO8SKAAajAkkpmwmx
 B0Aa7D0oAzQC2kCB2snz3kUfU61SHQm0/isJA7RiEubCHunDDkqX8su8R
 bbVR+kTTqc5Id9OOu99FO3xcPZRpKKg6gWGd83iX+vwy81ZaLgIeO2QsB w==;
X-CSE-ConnectionGUID: B/no25k5Tumo7AUIBkGS4w==
X-CSE-MsgGUID: 2G5uQWBpTPOpjTBaRY6G7g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4950573"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4950573"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:52:39 -0800
X-CSE-ConnectionGUID: 6Iw/x4LSR+q23BCzYp3HIg==
X-CSE-MsgGUID: pHcGzV6PR8Kwyzj3Z5RQKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13556109"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:52:39 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:52:38 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 14:52:38 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.58) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:52:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y/+f5eZmJepqT/NET6ZxTY3tFaTjBbrlAq7x70w27o9vGMlQKaaW1eJLRLKSLzru+1wLcVQ7wUJyc2vBCrTD+VFrITCIGfmgeQSk8hj3OL2+OLJQzD72VFKFfCNNTzYnB6cCHgtWmK4USGEF+gnTFM+uVJwgsFVdbTDlbod6WZVDaxyv7ZdmJJLZNppXBcVQ0eZKW5cQHZSGDt6f4MP3se4lanmwzua/LVHmpHYSgfrADo5tXmGEieYWAqGjwN/5tkEsa2fuZi0UMlIH+GsLMrdVucWdMinlSzpK2h7JtcpBJIHx6KMFAvcAUIxcshYEndrQmkVVgy5INA+q1bhQ+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2yNJYijgEXMjAHfqZAKvWyhTNzHlLzp7MAFsVL9oJP8=;
 b=J5bDJiIz6UgG3CowhUlrUk4CLyPVPoVhqmuXhyPG3M3IANHZsedEPh5C2EbUX4lThG91jxSPwF9KtGI1jbPRbmHm7Y6NFs1GJyAwM3nde80Hd7Aw9inlX/hdbEKNLhv0grBCk9hVM7/EwzpI2B1AiGwLMrCOStA++EsMx1pbseQKVCmg1Q5jGc3fMVXw+Yi5K0Xa8crqeUupL93vz7IgKDuSN+SQLmNLRmOhbowr7uvx1HejInNuBwQSxL0NWhtYRB/Dq/NHfP16NA8G2KevGMQRLDIwa1Mx77PYh+MBq0qxwFP8ppe6d+I7b1NoqIuPH+sCG831FCoB0Ze35JMqHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SJ2PR11MB8348.namprd11.prod.outlook.com (2603:10b6:a03:53a::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 22:52:34 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 22:52:34 +0000
Date: Mon, 30 Nov 2026 14:52:31 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
 Christian Koenig <christian.koenig@amd.com>, Huang Rui <ray.huang@amd.com>,
 Matthew Auld <matthew.auld@intel.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, <linux-kernel@vger.kernel.org>, Thomas
 =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v3 22/33] drm/xe: Add Kconfig.profile options for BO
 defrag configuration
Message-ID: <aw3+L7gB3XnzZkH+@gsse-cloud1.jf.intel.com>
References: <20260711025619.2540575-1-matthew.brost@intel.com>
 <20260711025619.2540575-23-matthew.brost@intel.com>
 <avEiW3AKOAi8Gy3C@nvishwa1-desk>
 <awXyqUnYNi7ptTRX@gsse-cloud1.jf.intel.com>
 <aw39YCmWOVljVgtj@nvishwa1-desk>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aw39YCmWOVljVgtj@nvishwa1-desk>
X-ClientProxiedBy: BY3PR03CA0023.namprd03.prod.outlook.com
 (2603:10b6:a03:39a::28) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SJ2PR11MB8348:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c9f69da-7c1b-4e38-c20a-08df4f349f6b
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|7416014|376014|56012099006|10067099003|260925022911599003|260925021311599003|260925021911599003|261026121527099003|261022075727099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|261009220027099003|261009221727099003|261009221227099003|261009223027099003|261009223327099003|18002099003|22082099003|4143699003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: ael44Vi/M25LryR0WrkshOp7SA63yef55/0wzyNsUKsgjvwf59+Vm8G9+vgAkHax8N00lnpB8MHoc7MrYBBef7cJFKt2P6ND9HYz9d6Sei3gVoFdNfl4ieMIyvDtF8PmXcfZk5K/Q21T2jDEL5hrgklCkRCjBBBWSa7VwNE2gZga/pXeZjYDB3zcv42WXePsZK8SsHrqvWi5BXG/Yx/QSTyMD58Xm+YSzZbvwrOjwIZEYn8TQIsOSkH6aBr/IW865XupfhuVPmy7oehyqaLznlwBe9GbalZuOQ30IZQHcmWNEg0XD6jiWIUbkCnrmlZeenAJEhjNDOBNvEHS4GsSIreGMeHJUWa7W5zkliummt14ornKA5mWZVuURbDmU86bCB6fKBm9K5rDa77TB8b+8oPfC3bA3CvMOTuXIMzjfBMIe5K5qILEtfR9FUzusriS8vBy9yyCXH/rZoWDbJUbCjoZdnesk5Ra1RhpS3BsZu1kvxVG4nnNyEpYX3a1DUTrApQa9CGQr7rh7jiCG5XOKZ6ZCLpCtMm6pwWZ7+R5V/DmAOABUz+sABdVAuhBQeJNzCIQm4STnxsU3olxzr8C/2MaXt+ux1NvQPoLiExbdzruw3Yvqo1Suu9mlI8NB9ezdhl/MO/bUNFpbs1xcxU2e88YTesutRxSdG77pN+aGFk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(56012099006)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261026121527099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009220027099003)(261009221727099003)(261009221227099003)(261009223027099003)(261009223327099003)(18002099003)(22082099003)(4143699003)(5023799004)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?luISux0OKj92fEU/FpQ5XxZmQL2st81J5DFTZohcKsU+DL/J+ck5wul6WB?=
 =?iso-8859-1?Q?aQWSXD/vfSJTeZnYPCTr7j4b1dIQP392N9A9OoPz3cS/Hsgk1S9QTh3qFB?=
 =?iso-8859-1?Q?jYxC1HDJS4ayeWe1/vrAlFroTy23Lu/FIfYd1iTuImTk1sB+NxQ5aF0bgy?=
 =?iso-8859-1?Q?Vmv4pv974/JKWGqKqo+dnoIIWG2wOPaf8bfb/N+IH0Sz1t/HiHiHynP/W0?=
 =?iso-8859-1?Q?YupXR4KoDI//irsaZXbqP1Xfi2LNvye61AWeZnKXNQ9FSUF7+Mi5mdiSNN?=
 =?iso-8859-1?Q?5Vva9tD04I46ovYdE5/p+MHTBCFBODC6EAkWiGsYkCSR3fyUxCFpzEkiOu?=
 =?iso-8859-1?Q?ZHmS/e1ctiAXzYsnB8sc10O0m6UMnLZx1dT1XrDw/xkmZepBXNt5ZboN83?=
 =?iso-8859-1?Q?fxqI24zKCmFAXjDG+xveDdhOjepIlI+Ydk6jylNhrqzAVNNSehx/ALQioj?=
 =?iso-8859-1?Q?0IYIij0/2siaSR8mY3VTMwZ5DhFgjdshamL4lz0ttB6qqAW2uSf/6DPqjd?=
 =?iso-8859-1?Q?fs6W9aUfuoHXvi4eQ5+/FS4A4J+MSBqz7gXBJQZtbwRz4YhtzmF5U3uP2j?=
 =?iso-8859-1?Q?QH8T21EbymBK+GmCLIKwSR7jawkbbiN2naQHuARm9tn8cZ0E85fxMkKddZ?=
 =?iso-8859-1?Q?4e3lCgS8YgXxsmsbgZi0d2p8aHxOPl8IJr8nPr902bWa+uoic2TF4GUz4K?=
 =?iso-8859-1?Q?PI5gueiaSEB+Mt82PK+hb7FrxHqcHfwgJ5oc4vKfWvsZGJUKFb5IQqmRFB?=
 =?iso-8859-1?Q?FGY7YEXQlGxIueZYQTe67cgQbWz9xi7j75kVj6kLMHUsiBBIZkalnCqnCV?=
 =?iso-8859-1?Q?GgtGjrLBH2kl8o/e5DdOgeNwoHI/NAByXuHZ6ll2cxWot2sWlLQPn1JJ74?=
 =?iso-8859-1?Q?zJZrXcU6QbUKHQrrXNSKTSlygXIYPUiq99xPy+yLcbQwAGDx2IOEsHIsfm?=
 =?iso-8859-1?Q?GT79KR1J7oYm5JAB4/xJ35H2xTHUWj21QL3TXWq0Gz3OhzqGCcz4nDh3v2?=
 =?iso-8859-1?Q?ElZZoHB+YIOP99VPzDQi/bJm5EPACNjM1EJOugQ+rKLX2uPC2WQrANXEoc?=
 =?iso-8859-1?Q?X81gz3EaPEZ221FyXiUGtnG0LlcDEbFbAf/P/mQjKfHEezznyVO3vetF5z?=
 =?iso-8859-1?Q?BbBlezMHOF7hUF0XWVl9JmwhqvRxYEccnEmYexXEgyAtCr9qY2E2iDjUtM?=
 =?iso-8859-1?Q?dTbDighODZI2dlwncBoHqZ/pYfHZNOQjvMn8hjD4VBfWqFm+AX8gkdmVFK?=
 =?iso-8859-1?Q?egXS0MkB5oqWgXVb1dv/4rTCVslglALiWLgDwTyjVN91m0tuF3qYjvpPgG?=
 =?iso-8859-1?Q?d+twvlNGMC9XVEyqiSMNKmotBY1rmlpsqoCupV3njvBywywTeGotiK1fdc?=
 =?iso-8859-1?Q?3OUlaWrLD4H6MHr+t4HxzPGLZ8jMrqtmrvP1/Zz80tex+fUyOXbljjIVCH?=
 =?iso-8859-1?Q?YgEP4Qg/u6fN5vkqMk+rpFQ0HfpYNzyTj+JC4pSJlfEbMjTku4maSMaNPb?=
 =?iso-8859-1?Q?td2PWFPdCTH3L0t3NwyVGHzHf7LRD4UzCzDuu/LoTtYC8wWSqbr8COXz6V?=
 =?iso-8859-1?Q?nUKs1Lg+vxpIs3D1zkPXXVPneg4TGZoPKC3kg3Z8QjCGaz3yep0Yua3d1j?=
 =?iso-8859-1?Q?wA1lDILhHJTskha2EM9SgNh1A68C/jh81kXvFtijlphQmUcVSnn/mqlgsP?=
 =?iso-8859-1?Q?MX8q/si5+ZW1VCHuU8ywwCHQ+lpZ2CoeOMGqPIakwkLvB8B9RAcIlGwsNL?=
 =?iso-8859-1?Q?sa+vt6BeQCHT4BSazrPPUkepKmn+T8uoLA8esjDVLANz1VGaLRiZ+sZukx?=
 =?iso-8859-1?Q?opUcM25vVA=3D=3D?=
X-Exchange-RoutingPolicyChecked: OP/Owvey5Sqve0HtUZWKa2FBrBvu8yeBhB/FftS4rZFSSeL6t3EQxbdceJ7C0LpCG5Qc4GfU1lcZwOuzqn2KEDuB5P4fiyx6m7tIPQEDCiw+wZ1069cLv4qNEyFUt76FAkFnDinOuIToKWjufx8MQvsQefJ9rZCWDp8QYVluqylCapW75GznB8MRC/MP5Kv6T2XVO0f0jn8fIHVWbI6a3AUn/cn8Ho9i7vjhBW6GLuQIJI7FWPfqWq6IB2yBrMIIrHskiWsfQuE1MJ4dKgf4pMNBNMHPMD868WrSd4IWv1D0zYg21loPNVSHLqy7/r+3mRo7Y50fAtokVeq+vqRIZA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c9f69da-7c1b-4e38-c20a-08df4f349f6b
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:52:34.2850 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LV3MjA+n16sfQgwSdLUdgtGDuo9aIam0IU04g5IFCS1E4iYHcEkUJqiiNbt2O5t0TtFQQAtIXufZnbNDE6UwBQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8348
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

On Mon, Nov 30, 2026 at 02:49:04PM -0800, Niranjana Vishwanathapura wrote:
> On Tue, Nov 24, 2026 at 12:25:13PM -0800, Matthew Brost wrote:
> > On Sun, Nov 08, 2026 at 05:31:07PM -0800, Niranjana Vishwanathapura wrote:
> > > On Fri, Jul 10, 2026 at 07:56:08PM -0700, Matthew Brost wrote:
> > > > Add Kconfig.profile options to make XE_BO_DEFRAG_* defines configurable:
> > > > - DRM_XE_BO_DEFRAG_RECLAIM_BACKOFF_THRESHOLD: Threshold for TTM reclaim
> > > >  backoff
> > > > - DRM_XE_BO_DEFRAG_SIZE_LIMIT: Maximum number of bytes to defrag per
> > > >  work run
> > > > - DRM_XE_BO_DEFRAG_INTERVAL_MS: Default delay before defrag worker runs
> > > > - DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS: Upper bound for defrag worker
> > > >  interval
> > > >
> > > 
> > > Assisted-by: LLM
> > > 
> > > NIT...Would runtime knobs be useful than these compile time knobs?
> > > 
> > 
> > Yes, I think these will need to be made into runtime knobs. We'd still
> > have Kconfig for default though.
> > 
> > > > Update xe_bo.c to use these Kconfig options as defaults via #ifdef
> > > > guards, maintaining backward compatibility with hardcoded values when
> > > > not configured.
> > > >
> > > > Additionally, disable defrag completely when XE_BO_DEFRAG_SIZE_LIMIT is
> > > > set less than 2M by returning early from xe_bo_defrag_update() (and
> > > > xe_bo_defrag_remove()) so BOs are never added to the defrag list or the
> > > > worker kicked; xe_bo_defrag_add() and xe_bo_defrag_schedule() assert the
> > > > limit is at least 2M.
> > > >
> > > > Cc: Carlos Santa <carlos.santa@intel.com>
> > > > Cc: Ryan Neph <ryanneph@google.com>
> > > > Cc: Christian Koenig <christian.koenig@amd.com>
> > > > Cc: Huang Rui <ray.huang@amd.com>
> > > > Cc: Matthew Auld <matthew.auld@intel.com>
> > > > Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
> > > > Cc: Maxime Ripard <mripard@kernel.org>
> > > > Cc: Thomas Zimmermann <tzimmermann@suse.de>
> > > > Cc: David Airlie <airlied@gmail.com>
> > > > Cc: Simona Vetter <simona@ffwll.ch>
> > > > Cc: dri-devel@lists.freedesktop.org
> > > > Cc: linux-kernel@vger.kernel.org
> > > > Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> > > > Assisted-by: GitHub_Copilot:claude-haiku-4.5
> > > > Signed-off-by: Matthew Brost <matthew.brost@intel.com>
> > > > ---
> > > > drivers/gpu/drm/xe/Kconfig.profile | 40 ++++++++++++++++++++++++++++++
> > > > drivers/gpu/drm/xe/xe_bo.c         | 26 +++++++++++++++++++
> > > > 2 files changed, 66 insertions(+)
> > > >
> > > > diff --git a/drivers/gpu/drm/xe/Kconfig.profile b/drivers/gpu/drm/xe/Kconfig.profile
> > > > index e07517d120e0..e0aade41f53e 100644
> > > > --- a/drivers/gpu/drm/xe/Kconfig.profile
> > > > +++ b/drivers/gpu/drm/xe/Kconfig.profile
> > > > @@ -74,3 +74,43 @@ config DRM_XE_ENABLE_SCHEDTIMEOUT_LIMIT
> > > > 	  to apply to applicable user. For elevated user, all above MIN
> > > > 	  and MAX values will apply when this configuration is enable to
> > > > 	  apply limitation. By default limitation is applied.
> > > > +
> > > > +config DRM_XE_BO_DEFRAG_RECLAIM_BACKOFF_THRESHOLD
> > > > +	int "BO defrag reclaim backoff threshold"
> > > > +	default 2
> > > > +	range 1 1000
> > > 
> > > Is the value of 1 intended here? As mentioned in patch 16, this will
> > > reinforce the self backoff loop.
> > > 
> > > NIT...Also the max value of the range here and below seems too higher
> > > than the default value. Not sure if that is intended.
> > > 
> > 
> > This is getting dropped. As I mentioned in other patches I'm changing
> > this blindly turn off reclaim for all foreground allocations and only
> > allow the defragmenter to flip on reclaim. This is the desired behavior
> > for all client systems to avoid missing page flips at all costs.
> > 
> > > > +	help
> > > > +	  Once this many BOs are tracked on the device defrag list (i.e. were
> > > > +	  backed with a sub-optimal page order), request that the TTM pool backs
> > > > +	  off from aggressive reclaim at the beneficial order during populate,
> > > > +	  so that allocations make forward progress instead of stalling.
> > > > +
> > > > +config DRM_XE_BO_DEFRAG_SIZE_LIMIT
> > > > +	int "Maximum bytes to defrag per work run"
> > > > +	default 33554432
> > > > +	range 0 1073741824
> > > > +	help
> > > > +	  Maximum number of bytes the defrag worker will process in a single run
> > > > +	  before yielding and rescheduling itself. Set to less than large page
> > > > +	  size (2M) to disable defrag. A defrag move synchronously reallocates
> > > > +	  and re-copies a BO's backing store, which is not free. If a large
> > > > +	  number of BOs become eligible at once, processing them all in one
> > > > +	  worker run would hold things up for a long, unbounded stretch.
> > > > +	  Instead, cap the work done per run and requeue, spreading the defrag
> > > > +	  effort out over time.
> > > > +
> > > 
> > > The disable mechanism is confusing (0 to 2MB). May be add a separate runtime
> > > knob for enable/disable and change the range here to start from 2MB?
> > > 
> > 
> > Ok.
> > 
> > > > +config DRM_XE_BO_DEFRAG_INTERVAL_MS
> > > > +	int "Default delay before defrag worker run (ms)"
> > > > +	default 25
> > > > +	range 1 1000
> > > > +	help
> > > > +	  Default delay before (re)running the defrag worker, in milliseconds.
> > > > +
> > > > +config DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS
> > > > +	int "Upper bound for defrag worker interval (ms)"
> > > > +	default 15000
> > > > +	range 100 1000000
> > > 
> > > The range here overlaps with that of DRM_XE_BO_DEFRAG_INTERVAL_MS and it
> > > accepts value lower than that of DRM_XE_BO_DEFRAG_INTERVAL_MS.
> > > 
> > 
> > It does but there isn't a way Kconfig to enforce this. If someone really
> > wants to compile with a broken Kconfig, IMO that is a user problem.
> > 
> 
> Side effect this is, given in patch 20, interval_ms is calculated as,
> interval_ms = min(INTERVAL_MS * 2, INTERVAL_MAX_MS), the wrong config
> (INTERVAL_MS > INTERVAL_MAX_MS) ends up scheduling the worker sooner
> in the first time instead of intended backoff.
> 
> May be we can assert for such wrong configs in defrag_init_early function
> as below?
> xe_assert(xe, XE_BO_DEFRAG_INTERVAL_MS <= XE_BO_DEFRAG_INTERVAL_MAX_MS)
> 

Actually I think a BUILD_BUG_ON will work - the kernel just won't
compile if someone tries a bogus Kconfig.

Matt

> Niranjana
> 
> > > > +	help
> > > > +	  Upper bound for the (exponentially backed off) defrag worker interval,
> > > > +	  in milliseconds, so repeated failures don't push the retry arbitrarily
> > > > +	  far out. 15000 ms = 15 seconds.
> > > > diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> > > > index 073d926ef9ac..0bdd1c920404 100644
> > > > --- a/drivers/gpu/drm/xe/xe_bo.c
> > > > +++ b/drivers/gpu/drm/xe/xe_bo.c
> > > > @@ -49,7 +49,11 @@
> > > >  * aggressive reclaim at the beneficial order during populate, so that
> > > >  * allocations make forward progress instead of stalling.
> > > >  */
> > > > +#ifdef CONFIG_DRM_XE_BO_DEFRAG_RECLAIM_BACKOFF_THRESHOLD
> > > > +#define XE_BO_DEFRAG_RECLAIM_BACKOFF_THRESHOLD	CONFIG_DRM_XE_BO_DEFRAG_RECLAIM_BACKOFF_THRESHOLD
> > > > +#else
> > > > #define XE_BO_DEFRAG_RECLAIM_BACKOFF_THRESHOLD	2
> > > > +#endif
> > > >
> > > 
> > > Looks like The 'ifdef's are redundent here as the config params without any
> > > dependency take the default value and hence will always turn out to be true.
> > > 
> > 
> > This is existing style for everything in Kconfig.profile
> > 
> > e.g. Look at xe_hw_engine.h
> > 
> > > > /*
> > > >  * Maximum number of bytes of newly (re)allocated backing the defrag worker will
> > > > @@ -65,17 +69,31 @@
> > > >  * Only pages a move truly reallocates are charged; pages harvested from the old
> > > >  * backing are free, so an object larger than the budget is upgraded in
> > > >  * budget-sized slices across runs.
> > > > + *
> > > > + * Set to 0 to disable defrag completely.
> > > >  */
> > > > +#ifdef CONFIG_DRM_XE_BO_DEFRAG_SIZE_LIMIT
> > > > +#define XE_BO_DEFRAG_SIZE_LIMIT			CONFIG_DRM_XE_BO_DEFRAG_SIZE_LIMIT
> > > > +#else
> > > > #define XE_BO_DEFRAG_SIZE_LIMIT			SZ_32M
> > > > +#endif
> > > >
> > > > /* Default delay before (re)running the defrag worker, in milliseconds. */
> > > > +#ifdef CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MS
> > > > +#define XE_BO_DEFRAG_INTERVAL_MS		CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MS
> > > > +#else
> > > > #define XE_BO_DEFRAG_INTERVAL_MS		25
> > > > +#endif
> > > >
> > > > /*
> > > >  * Upper bound for the (exponentially backed off) defrag worker interval, in
> > > >  * milliseconds, so repeated failures don't push the retry arbitrarily far out.
> > > >  */
> > > > +#ifdef CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS
> > > > +#define XE_BO_DEFRAG_INTERVAL_MAX_MS		CONFIG_DRM_XE_BO_DEFRAG_INTERVAL_MAX_MS
> > > > +#else
> > > > #define XE_BO_DEFRAG_INTERVAL_MAX_MS		15000	/* 15 seconds */
> > > > +#endif
> > > >
> > > > static void xe_bo_defrag_worker(struct work_struct *w);
> > > > static void xe_place_from_ttm_type(u32 mem_type, struct ttm_place *place);
> > > > @@ -1126,6 +1144,7 @@ int xe_bo_defrag_init(struct xe_device *xe)
> > > >
> > > > static void xe_bo_defrag_schedule(struct xe_device *xe)
> > > > {
> > > > +	xe_assert(xe, XE_BO_DEFRAG_SIZE_LIMIT >= SZ_2M);
> > > > 	schedule_delayed_work(&xe->mem.defrag.worker,
> > > > 			      msecs_to_jiffies(xe->mem.defrag.interval_ms));
> > > > }
> > > > @@ -1152,6 +1171,7 @@ static void xe_bo_defrag_add(struct xe_bo *bo)
> > > >
> > > > 	xe_bo_assert_held(bo);
> > > > 	xe_assert(xe, xe_bo_needs_defrag(bo));
> > > > +	xe_assert(xe, XE_BO_DEFRAG_SIZE_LIMIT >= SZ_2M);
> > > 
> > > xe_bo_defrag_init_early and xe_bo_defrag_init still runs if defrag is
> > > disabled which can be avoided.
> > > 
> > 
> > I'd rather not special case the init functions as they are harmless to
> > run. Also if we switch runtime control of the defragmenter, you'd always
> > have to call the init.
> > 
> > Matt
> > 
> > > Niranjana
> > > 
> > > >
> > > > 	scoped_guard(spinlock, &xe->mem.defrag.lock) {
> > > > 		if (list_empty(&bo->defrag_link)) {
> > > > @@ -1185,6 +1205,9 @@ static void xe_bo_defrag_remove(struct xe_bo *bo)
> > > > {
> > > > 	xe_bo_assert_held(bo);
> > > >
> > > > +	if (XE_BO_DEFRAG_SIZE_LIMIT < SZ_2M)
> > > > +		return;
> > > > +
> > > > 	if (list_empty(&bo->defrag_link))
> > > > 		return;
> > > >
> > > > @@ -1204,6 +1227,9 @@ static void xe_bo_defrag_update(struct xe_bo *bo)
> > > > {
> > > > 	xe_bo_assert_held(bo);
> > > >
> > > > +	if (XE_BO_DEFRAG_SIZE_LIMIT < SZ_2M)
> > > > +		return;
> > > > +
> > > > 	if (xe_bo_needs_defrag(bo))
> > > > 		xe_bo_defrag_add(bo);
> > > > 	else
> > > > --
> > > > 2.34.1
> > > >
