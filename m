Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F58606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 22:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UxKQ2Dp2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FFE910E360;
	Mon, 30 Nov 2026 22:17:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 45FD410E360;
 Mon, 30 Nov 2026 22:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796077053; x=1827613053;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=0IRqd8BkL6QpCbJbv3MRah9QL6w0E1J1gE479NodR/c=;
 b=UxKQ2Dp24sjDkhuoHR7GfotIP7TNEBphzmRBG/SpcatXZgfB0MaftjhO
 Yl5gRFgPubOUXn8hlq5MsHiuzm0Z6jN5z/e+SQi4cFFeK1iedf8AI7q5T
 oDzDf4Peau0BpTNW2CM8dG5HUzlp04p8YZOmjpsW5x2WOHfofrj5Fm/59
 hcqWkydabPjNgS93evzrb5MWbvn7ZCBy8K5PQeWl0CVHSo72SuNGw1RPX
 MwRX5ls+No8twqwd4EgK1IpQsEd1PpHbpsYO2IGPKNJ6nsPnw3z/8dqwK
 SQMAtKQPWC9/WQTl+IMcK9akbUYZkBXDxrO8syL8YUR0CNWQkzVLWiNvk Q==;
X-CSE-ConnectionGUID: hjNzqFQzSoC5e1jfjT9jIA==
X-CSE-MsgGUID: eIFTNgeYTV2jaYdAQb3AwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4975730"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4975730"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:17:32 -0800
X-CSE-ConnectionGUID: hEhCYF9tS0uBKQcVaHyqXA==
X-CSE-MsgGUID: EolUxuxzTt2q0IAbntr5LQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4537760"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:17:32 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:17:31 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 14:17:31 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.34) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:17:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UOUVYwjLclCd16OktfgP2/hc++wwNivQb00B5MHxcNkP1P69IpCch9Q2q+ftKMlGGxWSkMcLvLBiauYd5NdDvZACpgr7lNgj9yGm+rXVGpLmhy0cfMVPyUcIBPpg7J4pFFuMVL4HEah/Nwyt6lsAispHR+enAHA4zOGfEHs0AkjM8ubnVKuuDSjQBL9wqTM6quBBLeBbNhLrvGox45Q579r1GM7zcKdgUs+sKjHIExE7Ejj8RAYxe3UoV2nRVwYbjjiE4btmpogaBz5MDvge8x8/nvdiDALK2slElkrCP4t00mx5fmvo3WzaRoLkQyFW0zFcWBKF5psLUYzKEjxWDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0IRqd8BkL6QpCbJbv3MRah9QL6w0E1J1gE479NodR/c=;
 b=FeO1R8o+dCI5qlCUXXWjX9Ip3kxSCJgwns7ribqH2WnivJGuj4W0GVy+0oGDG3mLYDoOU/+pKoGPlAGlUGthSBjL6o43oKkWba6hyNzW2O6rtjtaE6IDDK2Y5M03jWjRfvefv0U0YjVQM3AINQqj6qbTYDLIwHOXGUMHjnEbUtJwutW4nqW6pjyFX/Myu7Rqpi1/7iaS2i8XA4V5KoFp1/EdEBC642q4OqLhW+COy4G9Hv9oW3wf2IuYs6a5eDAJmk4qZ8IYUw8cYOepawUI5c7YbtPDaTHd02NtvJK1J2ppBjdbKa/+9He/ZZX8SIGytr5BF1K9wRawUSEfdz1pDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH0PR11MB5524.namprd11.prod.outlook.com (2603:10b6:610:d7::6)
 by LV3PR11MB8726.namprd11.prod.outlook.com (2603:10b6:408:21a::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 22:17:20 +0000
Received: from CH0PR11MB5524.namprd11.prod.outlook.com
 ([fe80::21eb:d2a4:d1af:5d46]) by CH0PR11MB5524.namprd11.prod.outlook.com
 ([fe80::21eb:d2a4:d1af:5d46%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 22:17:20 +0000
Message-ID: <a5e97a8a-6d8c-40c4-a33b-94735800e263@intel.com>
Date: Mon, 30 Nov 2026 14:16:24 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 03/20] drm/xe/eudebug: Add documentation
To: Mika Kuoppala <mika.kuoppala@linux.intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <simona.vetter@ffwll.ch>, <matthew.brost@intel.com>,
 <christian.koenig@amd.com>, <thomas.hellstrom@linux.intel.com>,
 <joonas.lahtinen@linux.intel.com>, <gustavo.sousa@intel.com>,
 <jan.maslak@intel.com>, <dominik.karol.piatkowski@intel.com>,
 <rodrigo.vivi@intel.com>, <andrzej.hajda@intel.com>,
 <matthew.auld@intel.com>, <maciej.patelczyk@intel.com>,
 <michal.wajdeczko@intel.com>, <dri-devel@lists.freedesktop.org>
References: <20261109135549.4128280-1-mika.kuoppala@linux.intel.com>
 <20261109135549.4128280-4-mika.kuoppala@linux.intel.com>
Content-Language: en-US
From: Gwan-gyeong Mun <gwan-gyeong.mun@intel.com>
In-Reply-To: <20261109135549.4128280-4-mika.kuoppala@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0273.namprd03.prod.outlook.com
 (2603:10b6:303:b5::8) To CH0PR11MB5524.namprd11.prod.outlook.com
 (2603:10b6:610:d7::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH0PR11MB5524:EE_|LV3PR11MB8726:EE_
X-MS-Office365-Filtering-Correlation-Id: d79b36a9-dda3-4d0d-0521-08df4f2fb35a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|5023799004|56012099006|11063799006|261021121427099003|261022075727099003|261021123027099003|261028144727099003|10067099003|261026140227099003|261022105027099003|261026121527099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: QQxs7I0D8/Y/FiLujasDnl+D5+Uho10KBLJ6UnBscZzan5kjoiHZ/oxzx6hE8Ags4/WAvwLU7zW7+zGv2cCX2GKE/1bTwY01MolTv0UDmcsuqTRIoKHNGjSevuwgYJgwFEzwt5hRru29pLkMa+JpzgHWRdCnTxYqXjixwp+KZgVZfxze33QJ3Sr0GRqhe+nhPmHq5C2LK2IUpvmytwx8WrFzno0MVRKtcfQhb8yFpgk6FJ4V/k8IHxzp4z0yuA4lI6kPZsPOVjliJnD5ca9hTnm5NSzWbV77wuC+khBYy1USFPZ05QUJ5RLyxuj146mOsFsOXLNTJrrUhpFk/aFHf5EEoTaDpeuS9d/b8TJEEB8nQgrRtCNyGZlsfpW4+OyZ5klLNxvRRpAlOhOnc7CPXS2UnUzqKpcbeVgOnFhKAMBXXnxDip6wt9nqEdcBgvItul0SIqJOgCb1vqe1sw5mYcMujdACZyqHtpHM4BtBQIP1VxmSkRTvuwiQcGD4iMmQQeFNhdzdTpIoh0B6pybcdTtx7BvMrBAIDSfS7kGbv47HHgwrqmrYn909ig6bAIE68EF45WPM5xUARDRHGBpOkNPRW2sfmztQWLTdIypxwq+ZhsQtj2hiqeGKDW/jtN8iU8z0iTbrXNp+S4GtmZkWTdEZ5gVUqP9gLYVnCCeGqN0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH0PR11MB5524.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(5023799004)(56012099006)(11063799006)(261021121427099003)(261022075727099003)(261021123027099003)(261028144727099003)(10067099003)(261026140227099003)(261022105027099003)(261026121527099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NWg4MFN1VE9rWDZ4R2Z2RGZ3NDR5RHNydnlpTkJrZjFhaVJBaWtkTEdBRHBE?=
 =?utf-8?B?NzFQVVU0RDNLVlNiN29udEk4T2JjcnFuUUZQUE50ZFJzNmM3UXU5ZGVzMjgr?=
 =?utf-8?B?TjVLR0x5SHdGZkJZQ2VZdzhiN2pmTUV1NU1yY3JGWnhxWFBIbCt1L2txQW8z?=
 =?utf-8?B?ZjZWb1p4NUFpMENQcG9pcjRQZU8yTzNRRW1JakJlUnFBM0ZhTGNPQXpPZlpn?=
 =?utf-8?B?N2hoOVBUbEl1OGErdGoxNCtUZWlzY3pIRk91RWYveEtvMXdnRGEwRG9IaUJJ?=
 =?utf-8?B?bGNTazdYMTQ4Q1o3cmIzenZzN0EvRkhVd282cHhKa2w1NVlYU0VSYmpYTWtI?=
 =?utf-8?B?Nm9CT3hZWndNdmtNRnJoNURDd3d3TlNkQ216M05yNXMrT01LOW9QbEluVEdn?=
 =?utf-8?B?YlRydlFVeXdjeWhFQVpaTVZKM1FBbmVtOXJVQXRVSnRQTG82QnlTL0VLWTJx?=
 =?utf-8?B?LythUFhtWHcrbFhDcWZxaTZtWkduaFVRKzJqM2hoaHJtbmk3bnhrRk90cmdR?=
 =?utf-8?B?NS9NUEQxczNvd1N5d0Rjb3A5aXZNRzFWaXJ5eloxc04xV0cwaW1QY0ZxajBU?=
 =?utf-8?B?bHJJNW0vd2ZkUkx4N1JHbE9KVjh6cXMwTEN3N013RW9mVGFPN2prTWJNQmo2?=
 =?utf-8?B?U3VTdXJNRENDVWxDWDlDRk5GS2NaU210cTNqUEFvR25zakhpV2h6ckREc3ZV?=
 =?utf-8?B?Tk5XRHIzTnI1aUEvZjI4eEZ2SU9qK2tzeERqRGlIWFRHb29TOGV2VVMxK3Ju?=
 =?utf-8?B?d1lGb1QxN2VUYWplOGJTL2t2aGVMK3RkSllTUjVOZkwyUitBazJUa283cSsx?=
 =?utf-8?B?RWx6S1Y5eXBXNTdmNXJtajFmeWZlSHAxeVBzNW5xeE5CSmtDR1hVN05MZmha?=
 =?utf-8?B?RXozWnNOQWxmbGdUVWNiallUUll2ajF2c1lyd3ZWMWRYUWFra21IK1FhVmhu?=
 =?utf-8?B?Sk1UUFdUdWc5TDNKUzF4WEN6MkpNOVpCSEovdURjN2pWUnZQTE9rTXF3WkNE?=
 =?utf-8?B?MnJFbjU3RU9idGdya0k3TUdqb21ZQU95N3ZBSWU2Z1VQSzdNQVl1TnNVNTFK?=
 =?utf-8?B?TzhReWF2cXdMLzN3SnFpZW9QczF5UStpNWhPVkxGdm51dFdDNWlnbkZJVWUv?=
 =?utf-8?B?N3FUQjl6OU10QjFaY0N0WUJpNGQrR3M3WFBSVUtFb3ZIblgvRittQnlJeGxr?=
 =?utf-8?B?bzFnbVNaZkIrSUlLSHNqWk4rZnczSk5kQnV4anFGTGhvNDhqdEk3V3VjcGhO?=
 =?utf-8?B?TG1NM1Z3THpQdndHYmZJTVI4L1dWa2RoazJnVlg4a0IyUEUxbzFWenNKb01G?=
 =?utf-8?B?clpkaFZXQ0lCR3pLLzdMUUdZMm5lK2wxTjdEQmNKWGtDdVFqNnd4b3dJMEpu?=
 =?utf-8?B?ekFualZaQWJ2RVVjRThFSEIxaFhrQ0Z4TUQyZ0ZSNFFtL3B6akF1NlRmNUdz?=
 =?utf-8?B?c051cnFEZVNnek1XdFBFVzhkWGJsWEI3N2hXQTV4SnJhaDR5V3locGlIamlU?=
 =?utf-8?B?WWJQSGxGcWFSR0l1UnphczFCRGc0Yk5UK1UvcTVRU1l6MlNZeWVNWXV1NytR?=
 =?utf-8?B?NXBhWTgySE55ZUhTU2VyL1R6VHI0YVp0dTdDeFdFekRsRWkwRkpNblBtSnJr?=
 =?utf-8?B?aFlieTBQSUpWZGVkNTBydlRDVHVWbVRPT2gzWlZHVlp1MENLSURZRkFjYm9S?=
 =?utf-8?B?d3hpUXY4SmpGb3p4Tnl0NUs4TVYwTWdKY0p2bkxLc2NaYzdSWCs2d3EvMjZn?=
 =?utf-8?B?cjU2SmF3bVE3L2t6YXpRMm1IOGR6ZUUrMXArTjFnUENZNHltMzFzb2VqZmln?=
 =?utf-8?B?M1FsbzA3LzIyNm9qQVlWL0kwdWwvWWNWTGJhcnVER04vSmpkY0lmTjY4azhl?=
 =?utf-8?B?NXBjUGhvYTV3aDQ5elc2TXBBN21EeFR6UklXR3k2L3h0ZjZyMUFyT1p3akFo?=
 =?utf-8?B?KzRTMk5ZcGhlVXhRUUdvbUkxdVFCOXdWT3Z0TGR6ZVFrMFFxbyt2VFNSZ1JU?=
 =?utf-8?B?UlhBcDNHTVZoTVVWeFpJTW9CSHEzdllVUGNoVTRFYWJTSWVhWXlCNVFkOS9r?=
 =?utf-8?B?Ujg2STlsNWx6L25keldicGdwbERxb1ZqUWNZMzZZZXU5aHRidldQbTlORkdl?=
 =?utf-8?B?TUM2Sjc5bDBSM2JPamMzaW8zWkpQR09Yd0s0TTZpVXBOaTNXUFlaWm5kSmdH?=
 =?utf-8?B?WFBPNFBzQ1ZqRzUzcHhTano5cjd4NnZMeEM5RXZQWVFLK21Ub2NkZjhaWlJF?=
 =?utf-8?B?L3ZmWDF1d0lvdUw1RGNTeC90Q2RXSXg4alZkYmp0amQ2RUp3T2NhR1VlcHFy?=
 =?utf-8?B?WmE1QWs3VEJBcXpvNFE1NFIzc1BDNjZQaWVGaEhlNkJLUXRaZWo2TlJ5dnJ0?=
 =?utf-8?Q?SSaDhoL6sbCWCAVI=3D?=
X-Exchange-RoutingPolicyChecked: P041IFktERlv8DQfBFbJogoG/tMNelxcGxBs1qqzZMo24R0g80RkheJvZk3CHbq4S6hnWr5qTlLOoH4uccPIaWtNnmXEMk8D7I88MMmRwUUsx+a7Z7YvbOXARZ1mN/MQ5h0DV4HI3HlPF2evXKH/xu1R/So9CbE7Gsum7Lx9U6+dTEDWNi6cNtF+JXSTOI1z0pOOWycyCPf5bVcfBNQ2cK6DV5SG+IQ3JNrYP3CHQJCvWWaFBieItTKCCLwYNBMvhYI5ieK9eDQe+eGriJwn/M/aNjKSSSO//uWmMux2waWgg4bRuCdU9WJhYQzHFAdZpmtx5ZZ1vq05B2+Fi1trKA==
X-MS-Exchange-CrossTenant-Network-Message-Id: d79b36a9-dda3-4d0d-0521-08df4f2fb35a
X-MS-Exchange-CrossTenant-AuthSource: CH0PR11MB5524.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:17:20.2771 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EZjr9OLDp89afeFUSDhwS/4trvO/WuUCmOcgdMmITm7f/kB2wpRkj0SAj9W5g3FcgEUYX0g9Aw07wmGydxQJwKNim4xnUx4lUDf0KUcdy+Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8726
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/9/26 5:55 AM, Mika Kuoppala wrote:
> Add core documentation for connection setup and events.
> Follow-up patches can then incrementally add their workings.
> 
> Signed-off-by: Mika Kuoppala <mika.kuoppala@linux.intel.com>
> ---
>   Documentation/gpu/xe/index.rst      |  1 +
>   Documentation/gpu/xe/xe_eudebug.rst | 56 +++++++++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_eudebug.c     | 19 ++++++++++
>   3 files changed, 76 insertions(+)
>   create mode 100644 Documentation/gpu/xe/xe_eudebug.rst
> 
> diff --git a/Documentation/gpu/xe/index.rst b/Documentation/gpu/xe/index.rst
> index 0247a255f7e6..8d4abdfe71a7 100644
> --- a/Documentation/gpu/xe/index.rst
> +++ b/Documentation/gpu/xe/index.rst
> @@ -36,3 +36,4 @@ The display, or :ref:`drm-kms`, support for drm/xe is provided by
>      xe_configfs
>      xe_gt_stats
>      xe_sigid
> +   xe_eudebug
> diff --git a/Documentation/gpu/xe/xe_eudebug.rst b/Documentation/gpu/xe/xe_eudebug.rst
> new file mode 100644
> index 000000000000..a73f8bd9a8e9
> --- /dev/null
> +++ b/Documentation/gpu/xe/xe_eudebug.rst
> @@ -0,0 +1,56 @@
> +.. SPDX-License-Identifier: (GPL-2.0+ OR MIT)
> +
> +===================================
> +Xe EU Debug (eudebug)
> +===================================
> +
> +.. The uapi header is also included in full by driver-uapi.rst, so keep
> +   the structs pulled in here out of the global C namespace to avoid
> +   duplicate declaration warnings.
> +
> +.. c:namespace:: xe_eudebug
> +
> +Overview
> +========
> +
> +The EU Debug (eudebug) subsystem provides an interface for debugging
> +Execution Unit (EU) workloads on Intel Xe GPUs, independently from
> +CPU process debugging. This enables tools like GDB (via gdbserver-intelgt)
> +to debug GPU compute workloads through the Level-Zero Debug API.
> +In practice, this allows SYCL/DPC++ workloads submitted by the
> +compute-runtime to be debugged interactively.
> +
> +
> +Connection Establishment
> +========================
> +
> +.. kernel-doc:: drivers/gpu/drm/xe/xe_eudebug.c
> +   :doc: Connection Establishment
> +
> +Events
> +======
> +
> +.. kernel-doc:: drivers/gpu/drm/xe/xe_eudebug.c
> +   :doc: Events
> +
> +Reading Events
> +--------------
> +
> +.. kernel-doc:: include/uapi/drm/xe_drm_eudebug.h
> +   :doc: DRM_XE_EUDEBUG_IOCTL_READ_EVENT
> +
> +Base Event Header
> +-----------------
> +
> +The debugger receives events with the DRM_XE_EUDEBUG_IOCTL_READ_EVENT
> +ioctl on the eudebug file descriptor. Every event has
> +:c:type:`drm_xe_eudebug_event` as a header.
> +
> +.. kernel-doc:: include/uapi/drm/xe_drm_eudebug.h
> +   :identifiers: drm_xe_eudebug_event
> +
> +Resource Event Types
> +--------------------
> +
> +.. kernel-doc:: include/uapi/drm/xe_drm_eudebug.h
> +   :identifiers: drm_xe_eudebug_event_vm
> diff --git a/drivers/gpu/drm/xe/xe_eudebug.c b/drivers/gpu/drm/xe/xe_eudebug.c
> index 0a57d99fc5e8..61572c006d22 100644
> --- a/drivers/gpu/drm/xe/xe_eudebug.c
> +++ b/drivers/gpu/drm/xe/xe_eudebug.c
> @@ -19,6 +19,25 @@
>   #include "xe_macros.h"
>   #include "xe_vm.h"
>   
> +/**
> + * DOC: Connection Establishment
> + *
> + * To debug a target DRM client, the debugger must first establish
> + * a connection using :c:type:`drm_xe_eudebug_connect`.
> + *
> + */
> +
> +/**
> + * DOC: Events
> + *
> + * Resource creation/destruction and hardware state changes are
> + * delivered as events to the debugger.
> + *
> + * To read an event, ioctl DRM_XE_EUDEBUG_IOCTL_READ_EVENT command
> + * can be issued with prefilled :c:type:`drm_xe_eudebug_event` as argument.
> + *
> + */
> +
>   #define cast_event(T, event) container_of((event), typeof(*(T)), base)
>   
>   static const struct rhashtable_params rhash_res = {


Looks good to me.

Reviewed-by: Gwan-gyeong Mun <gwan-gyeong.mun@intel.com>
