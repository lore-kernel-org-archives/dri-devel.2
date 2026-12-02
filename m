Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69CF6606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bklRYDhu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C62AD10F9F3;
	Wed,  2 Dec 2026 06:09:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 882AE10F798;
 Wed,  2 Dec 2026 06:09:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796191774; x=1827727774;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=ZAjPX1iNCyYG72wXb30lbCjxPLOBYD6jCGTBH+edaFM=;
 b=bklRYDhuhND8zbGPGERahFwLDHWlzyuI2n/hsKH7kai/A4Db1Ch6b+da
 h5pMpKa+2DmYzuwzwsiUdNrCJhq0IAkiExUq4jJvB7Dj8lYo/FBmbW4YE
 h3RcnJos/+bv235RVSYIYirid2pc5gvQt1XxK8PUIU8M/ABkM64ylyAy8
 sFLrZ/PH+O8YqfuZX0Yh5uDvF1g3rNOTKwdpsgl7Rt3pvUmEuRqrmNFdc
 7buuYfkpyeFFX6JevCzlN1jJfk7eC1Xa0cBTlP81NNJ1Y0c8xTSN25Xts
 UPGpfFJ9JNshl1+g3Ydjzu+UjYyVzVdtuJeVv5jxGMOUq1Z+4M4df64JJ A==;
X-CSE-ConnectionGUID: yVeTgBSxRK6AzhqqYo+W2A==
X-CSE-MsgGUID: KWKRms/sRsehDMPqaVGTmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5006005"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5006005"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:09:34 -0800
X-CSE-ConnectionGUID: 6v3XP9QXQG+A6Or3DNP+Ug==
X-CSE-MsgGUID: qxIviEYuQny8oo/CWSsOeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13423934"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 22:09:33 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 22:09:32 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 22:09:32 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.19) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 22:09:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h1U0XBtE91lNKqkp0BUA2t9nKmbRUlHe2JtpY3mLO6kmL9/l61dIpzHwu1K+YNIibq9dup/B7zF+acQIsPlB91x37I1g7wG68UFkcmYz5fxOZFnDzqN5/FpY66LlAQZOyi6xOR+eCItarAvToeLqH4cpbfezbRDgDpEaWLOrAnjSZm2taqOSnhhzjHA42CKwUBOPgk2qSvqOqJgA/skyc5BRUDNJfwz2udq0sQYnksS7uV1XPd29wI0vx9OPhfhc3JxmaZftvwstMzBycT6E5MOkySjbVXU2G8HP2qJWewz2md0BueJZnY6cSsNYprZnKLPlSBP9WHbh+7Ngr/G/gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dOlnaonaE8OnU3RCzBLIadL0yKPOJg9Xk5BEuxFb+6Q=;
 b=PSobPGM5sfXhlRNit847peUJ0IHtwOFPYO2AQiimZNv1PcAy5O+u0LKI9lZaT2Jm+gThtTRN4Y6eKTJaQMyxeqTZBy963g1KWnp1R1wHqWGHxxYWgc+xc2WliycQs0/pmCu8UHW4sHM/UQ7psPsnnXLQ9FWE0RoQBjpuj1zgWZ7SiKcksDw2Z3k5eYo3X1C8Az89hcXxFnlLVvanRECwjZsc+xlZMmJebpL6TBzwyeJfCv09aldNxitWmqEPt99EVT8sBR5N6ZwESAV+xUVAe4f8MrhLjfF+LgiFbVA0e/lVTo69jTaJl8g+vQu5JT9vSoVU2t8Zz2z+pJxH1rOy0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4677.namprd11.prod.outlook.com (2603:10b6:208:24e::23)
 by CH0PR11MB5236.namprd11.prod.outlook.com (2603:10b6:610:e3::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 06:09:22 +0000
Received: from MN2PR11MB4677.namprd11.prod.outlook.com
 ([fe80::5b69:f9a9:3a17:ceb9]) by MN2PR11MB4677.namprd11.prod.outlook.com
 ([fe80::5b69:f9a9:3a17:ceb9%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:09:22 +0000
Date: Tue, 1 Dec 2026 22:09:18 -0800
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
Subject: Re: [PATCH v4 06/33] drm/ttm: Add fault injection for
 beneficial-order allocation failures
Message-ID: <aw-2DkFaklS8HylQ@nvishwa1-desk>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-7-matthew.brost@intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201234915.3305331-7-matthew.brost@intel.com>
X-ClientProxiedBy: SJ0PR03CA0002.namprd03.prod.outlook.com
 (2603:10b6:a03:33a::7) To MN2PR11MB4677.namprd11.prod.outlook.com
 (2603:10b6:208:24e::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN2PR11MB4677:EE_|CH0PR11MB5236:EE_
X-MS-Office365-Filtering-Correlation-Id: 1a79eab7-8b54-45be-0efc-08df503acee7
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|10067099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261009223327099003|261009221227099003|261009220027099003|261009223027099003|261009221727099003|11063799006|4143699003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: M8oU6gebseiNrZsxa2eGpJxNH814wLJ9UssrkQxNyPCKL1RQx7v1q1NYZDyQTWAp34bkruMM2FEyAhiAWiQVqsoDu+Xmh61CkIgj87HDMyw9IMNxK/I5Hy5e/HhqeEMuAAnxCnwUcNfUTOGpPYujk6xUONBdu/LznbxH+JdofHA9MdP4VlS5Id5WdO3UPc5wdYtUFCT4yZ8sHDxV5VPBDSTJY2geK+Agr7GBN4NvuljTQgfj/NlOtaazdpiXsQZIR+ILl51q/SM3G7w3wZJmCw8Zgz7enDcZGpovZYvcQe7BxO4EHFWsBBQ5Z/zMViu9Fy/J4P8HgWKbLUjguyWwjTueqfRCEIV0Wr+4SHRAW3ENCcuQS6GOnf1RFE8l7Mh7CS1njndw3bVUWEqkmj4xVfnaTwXBLk26uK4s+sKyEp+NcWyFFJM9xzH+wv0Gz0R7ntvPR4qiA785Dd5953HzY4+t9V+D099YzMyv0PleEqN+zqgT38akdfTaxL2MSkMcVzHeFWIMsZbQjyME3sP7aqdyemxXTIF1OKHmAaQC412BUX5tUc39yBKTFczplKKuG8AP1OdEJiqq4Qev7OFK49c+gJyQwyIw22XiTD/ODOtOqcAg9pEtZA7XfZFt93Kiw8uLMb0ZfY0OGIPyupeoW3o0tfOzeXz8+b8NofoPhC4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN2PR11MB4677.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261009223327099003)(261009221227099003)(261009220027099003)(261009223027099003)(261009221727099003)(11063799006)(4143699003)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?dFsc3am9syKYYtzSVsWCVQP7rkMHux2ra/+38gJ3/lnfioWyp+W4S7vYMc?=
 =?iso-8859-1?Q?BLtsD8tZQkA0sl0Ahdzh6aOk0TYbqKnCwjoEp+/n07FwHYHE9G/HVbewHc?=
 =?iso-8859-1?Q?U0ZCFrrRrfXnUlyfQL+YnipXm5xk4AeMBxAPjs/zp3g0oE2HMmGaZEblzD?=
 =?iso-8859-1?Q?pARj1mgvxL0h7NSZhZlOafDRENZG0fc3eroXVIvd0UXo6OBkUFqaXhUSwv?=
 =?iso-8859-1?Q?HHv8Axi0so9718mn90SEWKsgcWXe00PN5NyXUcxuLSllPWyHfWH4YrdwBc?=
 =?iso-8859-1?Q?rM4ReN+X5XvPLRGScEiQOA2yJMf9DUDzc/I0l0KHXjXY52r4Fe6PCnhbjy?=
 =?iso-8859-1?Q?e4cg40XIdBoJQ2wZoNodTwxlGXgH2EQ/BC311EwOUPOw05XLUooRSCiPPO?=
 =?iso-8859-1?Q?4HP36pv5lumeXwdI3r/+6XYbw33kpey+ixxuhohshuE4P9WsaCeU+/dKB1?=
 =?iso-8859-1?Q?vwiNtwav7GheNb4MA1UN8Nn7aZpZGoF78i/BR5aDoub3MUwDe/m2jCAZN0?=
 =?iso-8859-1?Q?3OszHFnzoasN2UoGYmzpk7lTwXrHmsG2+M9Qf8FlNhGYmTxiI1rIFWkMa3?=
 =?iso-8859-1?Q?3YyVfExlEwTzXpKiSfzhgae2MLefMGWzIP9ucOKsjALwc2hI7HHLjCVWyo?=
 =?iso-8859-1?Q?u1dx43fTMgx+L58usDpPB5+fcfzlVFJZMxhKomZVZGTM2k9P23mcpbA/wq?=
 =?iso-8859-1?Q?d+uqkFxtNJZKtNuiALWpL9RPMROcBjwGr47eHDlfdl6QU1RcJSD46Bibb6?=
 =?iso-8859-1?Q?b9/sCdviY1h+hWe/YhLIg5/ftt1Jsa2RkBMnxM8IcMDj4fp/VlmPtZseB0?=
 =?iso-8859-1?Q?o4R1vdpHLB6jnSO9EiEZKyjA1wyb1Xvz+cbGswc8YipJahQAKVr/aBFlsd?=
 =?iso-8859-1?Q?FAgGUhO52GbWD/RcU96THgfLbdQ9i6xhu88Q7K3Hu0dZwT8zQ8DwT/RoXN?=
 =?iso-8859-1?Q?ht1Lx/zPQ489udmZGphhWN10OM7MEEFq3TwvDEGL7R1NRubDo6Y1wzZHIy?=
 =?iso-8859-1?Q?KVnkxWqszfhmwYBqxTJgXqSAgzoGd7uCz1QH8GOYZuA6UrrT+3VJkTO21V?=
 =?iso-8859-1?Q?0ucFZ6xciT1USyqh7A+6OyVv2/LC50geV1KvG3ay095U4A6am1YvnleiJp?=
 =?iso-8859-1?Q?HTRMnVTo8q1kUaoYNvkgMWf4FWh1rt27j1CFnd6MRRw1s/0Iy99i9AZX6l?=
 =?iso-8859-1?Q?UG9PQz/Y7/j7MVQa8XeG/EghKIDeGf93O//zfyWKaLopquYBKu7zuYDXgZ?=
 =?iso-8859-1?Q?PBS0Hfh3CfS32PzHTFRghdU6m5OF5K4atAr+ZiW142WdPe2GTosZ1CnvG/?=
 =?iso-8859-1?Q?ifc71P96oaGXamvxwJmtcfBRjhjIGWiXH8Dx8QOoJ1kY6uxBDO7CzxDTw2?=
 =?iso-8859-1?Q?/lQ5Huxahd4iEOShu9bv1lM448qZO0BwxZwRCA50Ryf3EtAlz+vEkh7n3u?=
 =?iso-8859-1?Q?rsn5bAa+u0IUd9H9mAQagukqI7u3uRim2sZaivzACZLGB2E4rfA9uHdr4T?=
 =?iso-8859-1?Q?Fg6ZZDnOuHfVviNS4WFZPtmwb/LFjHRQpv2W38n6ahLI9MaM8nLwWACV+t?=
 =?iso-8859-1?Q?t54hnwnJz9+GxY9GEzSua3r/i0kldiLvbZ3zB+ElwEcJYt4L8RPj7QsOPt?=
 =?iso-8859-1?Q?Zwy2wPYA6WGj4d4mlO9mEKHzOETKw3qyBVyhD2j5gbcpO0DzzYLiEKVrP+?=
 =?iso-8859-1?Q?qDUhJOpylK2zBl9IEX5cijEQvEPPhQFePMs5OWrJbSymNOo8LpayjXVeOk?=
 =?iso-8859-1?Q?JmOKsV3AtU6YuRuf76LAXXSLGVF27kYuNNc6m7vPfg7ZntjG92dzoG1azn?=
 =?iso-8859-1?Q?6GzveuGLUDHvP9SCtA1tY0uMaLr3fF64X8A0m1snmQuXhkeglaAy?=
X-Exchange-RoutingPolicyChecked: O4skMqmRj1D4HFbfKPgm/Da2EHhhLnSEjc7MmoUzK/11vc9k5U6Kwae0FTi4aT+BPJ/742zxAgqJNPBv/1DkH04UB+AVR/K0UIZnsFg41p+Cbp0zR5sRT6Ja0RF99NlHKzo5jPuwRu7p43+110S1VablKVuzTvg6L0nkMcjutm2GFoCJmf7pjQ36mzHgaSJawRuNAsCVPeNDZ6GgEpzMPE2905rsq175QXKYBy8CLG9UCosHqq5K4iaWGUx3G3Dw3SMXDZV9FQ3RqBo5vWtn3p2j1HoP26WCpO/QlN1GJX/zotoGfavHgziK9IAKbFXzNhxFwI7ocx7b5tv+uatDfg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a79eab7-8b54-45be-0efc-08df503acee7
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4677.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:09:22.1182 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p3EfRTYJX14bVmnqqnpmEyULnmS2OV3FKm6bjRZ1P3Fxc5idWjLV+ra6JYukdLHca4FNoO0MTBcXHP95dvi/zYKu+Bk2jJLXgoGZChB2uAwD6hHnbq0pnZrtoTO68yj2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR11MB5236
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

On Tue, Dec 01, 2026 at 03:48:48PM -0800, Matthew Brost wrote:
>Add a beneficial_order_fault_inject debugfs fault attribute, mirroring
>backup_fault_inject, that forces allocation at (or above) the device's
>beneficial order to fail in __ttm_pool_alloc(). When triggered, both the
>pool take and the system page allocation are skipped for that order, so
>the allocation falls into the existing lower-the-order path that sets
>the TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED tt page flag (and bails out with
>-ENOMEM for defrag moves).
>
>This lets the TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED tracking and the
>driver-side defrag path be exercised deterministically, without having to
>drive the system into real memory fragmentation to provoke a sub-optimal
>backing.
>
>The knob is registered at
>/sys/kernel/debug/ttm/beneficial_order_fault_inject and compiles out
>when CONFIG_FAULT_INJECTION is disabled.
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
>---
> drivers/gpu/drm/ttm/ttm_pool.c | 35 ++++++++++++++++++++++++++++------
> 1 file changed, 29 insertions(+), 6 deletions(-)
>
>diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
>index 0480d5f58069..a117bd9089af 100644
>--- a/drivers/gpu/drm/ttm/ttm_pool.c
>+++ b/drivers/gpu/drm/ttm/ttm_pool.c
>@@ -53,6 +53,7 @@
> #ifdef CONFIG_FAULT_INJECTION
> #include <linux/fault-inject.h>
> static DECLARE_FAULT_ATTR(backup_fault_inject);
>+static DECLARE_FAULT_ATTR(beneficial_order_fault_inject);
>
> /*
>  * Exposed to ttm_backup.c so a mid-compound subpage can be made to fail
>@@ -827,21 +828,34 @@ struct ttm_pool_alloc_iter {
> 	unsigned int order;
> 	enum ttm_caching page_caching;
> 	bool allow_pools;
>+	bool fail_beneficial;

If using kernel-doc for the structure, the fields need documentation.
With that taken care of,
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>

> 	struct page *p;
> };
>
> /*
>  * Acquire a single page for the current order, leaving it in @it->p (NULL on
>- * failure). Tries a same-order pool page, then a fresh system allocation.
>+ * failure). Tries a same-order pool page, then a fresh system allocation. Fault
>+ * injection can force the beneficial-order paths to "fail".
>  */
> static void ttm_pool_iter_acquire_page(struct ttm_pool_alloc_iter *it)
> {
> 	struct ttm_pool_type *pt;
>
>-	/* First, try to allocate a page from a pool if one exists. */
> 	it->p = NULL;
>+
>+	/*
>+	 * Fault injection: pretend allocation at (or above) the device's
>+	 * beneficial order failed, forcing a sub-optimal backing. Exercises the
>+	 * beneficial_order_failed tracking and the driver defrag path without
>+	 * driving the system into real fragmentation.
>+	 */
>+	it->fail_beneficial = IS_ENABLED(CONFIG_FAULT_INJECTION) &&
>+		it->beneficial_order && it->order >= it->beneficial_order &&
>+		should_fail(&beneficial_order_fault_inject, 1);
>+
>+	/* First, try to allocate a page from a pool if one exists. */
> 	pt = ttm_pool_select_type(it->pool, it->page_caching, it->order);
>-	if (!it->p && pt && it->allow_pools)
>+	if (!it->p && pt && it->allow_pools && !it->fail_beneficial)
> 		it->p = ttm_pool_type_take(pt, ttm_pool_nid(it->pool));
>
> 	/*
>@@ -849,7 +863,7 @@ static void ttm_pool_iter_acquire_page(struct ttm_pool_alloc_iter *it)
> 	 * this also disallows additional pool allocations using write-back
> 	 * cached pools of the same order.
> 	 */
>-	if (!it->p) {
>+	if (!it->p && !it->fail_beneficial) {
> 		it->page_caching = ttm_cached;
> 		it->allow_pools = false;
> 		it->p = ttm_pool_alloc_page(it->pool, it->gfp_flags, it->order,
>@@ -866,6 +880,9 @@ static void ttm_pool_iter_acquire_page(struct ttm_pool_alloc_iter *it)
>  */
> static int ttm_pool_iter_lower_order(struct ttm_pool_alloc_iter *it)
> {
>+	bool at_beneficial = it->beneficial_order &&
>+			     it->order == it->beneficial_order;
>+
> 	if (!it->order)
> 		return -ENOMEM;
>
>@@ -875,7 +892,7 @@ static int ttm_pool_iter_lower_order(struct ttm_pool_alloc_iter *it)
> 	 * pages. Record it so the driver can later try to defragment the object
> 	 * back to beneficial order.
> 	 */
>-	if (it->beneficial_order && it->order == it->beneficial_order) {
>+	if (it->fail_beneficial || at_beneficial) {
> 		it->tt->page_flags |= TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
>
> 		/*
>@@ -886,7 +903,10 @@ static int ttm_pool_iter_lower_order(struct ttm_pool_alloc_iter *it)
> 			return -ENOMEM;
> 	}
>
>-	it->order--;
>+	if (it->fail_beneficial)
>+		it->order = it->beneficial_order - 1;
>+	else
>+		it->order--;
> 	it->page_caching = it->tt->caching;
> 	it->allow_pools = true;
>
>@@ -1623,6 +1643,9 @@ int ttm_pool_mgr_init(void)
> #ifdef CONFIG_FAULT_INJECTION
> 	fault_create_debugfs_attr("backup_fault_inject", ttm_debugfs_root,
> 				  &backup_fault_inject);
>+	fault_create_debugfs_attr("beneficial_order_fault_inject",
>+				  ttm_debugfs_root,
>+				  &beneficial_order_fault_inject);
> #endif
> #endif
>
>-- 
>2.34.1
>
