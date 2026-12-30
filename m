Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B157606A68B
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 12:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KHNFRuRj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB8D510E1AF;
	Wed, 30 Dec 2026 12:40:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F2A310E00F;
 Wed, 30 Dec 2026 12:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798634443; x=1830170443;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=YrfRxfmLvOY2D/unCr/o71cU6Jr9OOnTk1qCqYUoZsc=;
 b=KHNFRuRjHddQRpbhxeYJWfviT227jdZ9bOg3jrwpYVN27/H5Defnhg0R
 KVrAlpmkk0kd7rKsPWMyvvgn/4cAhKhwFeGS92AHv14xCQKkHaW4cRvwM
 NiXRK1exyUzLEUnz79y7J5jFIXbomhH5SVa2ZK/pCwRsHgQi7A53SzSlh
 a8pygJppy4SPnaiNlbRngoJekXnicRQ/NF/VegteyIKxZu+wx3pGlFiif
 Ih6ejc8t3LWY+PtOUtyqgVSaJoOSYJe4Vl6qU7ZUkrBZcTORsGVxlzIPn
 p3AoWvRpO3eTXfGpdCZN1HX5ew9B/EAoYhGDxdsMPDqOPxaLwwzHNvdaa w==;
X-CSE-ConnectionGUID: PweaNLZ4RxyPn0ToIT1swQ==
X-CSE-MsgGUID: 7q38twXSQ6SFoSlkgYm/uw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7495778"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7495778"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 04:40:42 -0800
X-CSE-ConnectionGUID: YPBnDMwrQVOR3ner8/8dJw==
X-CSE-MsgGUID: IF7bf1UaTZ20e0e7y4vGoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="17345569"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 04:40:42 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 04:40:40 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 04:40:40 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.2) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 04:40:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=In36h/b/PL/blUzzFlV7beRO2Di56hG/UBzN3WXsnsR+OHcI4hk9S/w7lfUzF2KoB8ETK0R/1n+2OzJF/qeig0oWJqL+Vi64jAMx0DPBXYZgYWjTmllrbzV/+MvrmzWdONi6hwIAcnSd+cZ6DEyFPgSxzRY3qBwKBzhU7cW5hiDrrcHHMiDk5LnBhRI8LXq1ZjQSPM3nzCXbRHmGjIP7v9D8dLVjUcWaZ7VrBSGiAUw72GRe76BU1THwpn4XJ81m/7lh83e5r6Syuk6mEGw0TsagBWzHbhL/FUB2rT3RdeNKDVI+a17CMbQ01VNI+R+7sznWXcI6Hvqsx+d9kbt5jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YrfRxfmLvOY2D/unCr/o71cU6Jr9OOnTk1qCqYUoZsc=;
 b=tznlObp/GEnRYFveTQFoAXKD9yPSNnrLH8N0ecbb2WIebHHnkT7cCU1tpeMlwEZ360U8k/6w2LXMldzT4nQNl/NXs4j34icSt8UWXx8JoZDhHoKF6BXQHPsK+9Cg4cmUOzRzkhbKuJ1w05TM03I6KjyHvnHjNKzkOZ/n3dzvipO7EAbqk4lE7csR6th664Ryx+yH+Zfd+WDe7yCqoejYLfbQH7Nv//bhBTPXhIQGDqXRUAMriw0pS7toPEFk7vGbF4JVbx1eH4ktGWJ4+El47ihUACbbFIW32O9kkAtV3kFkvFHKbkRsddJNrSDNgxHB4+c5bxFAsRRTxeJizGRQsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6440.namprd11.prod.outlook.com (2603:10b6:930:33::9)
 by DM4PR11MB5279.namprd11.prod.outlook.com (2603:10b6:5:38a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Wed, 30 Dec
 2026 12:40:38 +0000
Received: from CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757]) by CY5PR11MB6440.namprd11.prod.outlook.com
 ([fe80::90ea:c216:8cc7:3757%6]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 12:40:38 +0000
Message-ID: <0c4d94cc-512d-4e8b-a36f-f7b2a8f78d7e@intel.com>
Date: Wed, 30 Dec 2026 18:10:29 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v11 01/19] drm/i915/dp: Factor out the DSC slice count and
 link bpp lookup
To: Arun R Murthy <arun.r.murthy@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>
CC: Jani Nikula <jani.nikula@linux.intel.com>,
 <chaitanya.kumar.borah@intel.com>, <uma.shankar@intel.com>,
 <suraj.kandpal@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v11-0-e306d093b529@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v11-1-e306d093b529@intel.com>
Content-Language: en-US
From: Dibin Moolakadan Subrahmanian <dibin.moolakadan.subrahmanian@intel.com>
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v11-1-e306d093b529@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0063.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b7::8) To CY5PR11MB6440.namprd11.prod.outlook.com
 (2603:10b6:930:33::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6440:EE_|DM4PR11MB5279:EE_
X-MS-Office365-Filtering-Correlation-Id: 229d1b0c-5a3b-4258-e2b9-08df66721b44
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|261223233116899003|376014|18002099003|22082099003|10067099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261102123227099003|261026121527099003|261009221227099003|261009223027099003|6133799003|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: aLXmKm9mIde07F2Fg9hCP53vkutdOW1AHx274r3v/9ayeS7yiaeCBKTTTslVXBHmCVtdPyfDjSxOSs3AOpyjYtMnNpNhTAc2LNMX+IBml1Ycs9nvFO3N8VL7SOEgPNtfbWDenvM91Ep7NGmIaw/u7IX8V2LP7OOy61EAtsftMA9n7Pe7haTjN+ifiQP1g4hiSvudU6VTcN/qlUH3KCxzwIF/PgEaaoteEe31SmkTm0hLALe66BXyP0YaCUNfb01qHWk344jPUzQlSYyWmbcEy71V/4m7g35ms5mYs43HAKED3zHgW/BmNXUTQ7KY7l4cut9AcX+KxSkWeYW79ojFG0NfHUzxsQMHcDzWu9qgNNVI5LJLAtwdXyHp4aKi08b5qt5pfDNYWf2bnLgvMhsrQ4h3WO9GvdR02QtN+X/eHoTZt2eehY4+ogN3uzeCtwQFaUJA7HOs+JxblD5WGgeLEaMxgwQWNZJW9finroExFv4MhhgtrOVYH1lRem8pbavfKN7smrM45dIy7nDTg3HxyHVfDU8pnRy95C1mXQjXcr4zrvcCkkOFRnWJUOOJl5DqDsnFdKCGJ24M31+W2LGIJ9N6CNEDMJDTicYA6S/EH4AhPfYVbDI7IilphVT5f6WntBSFVpezPEX1YkZST7nFBHsFAlBTpqnlgb2XpLpjGXc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6440.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(261223233116899003)(376014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261009221227099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eU13dUxnNzY2M2JpTEJYZGw1K1FrYld3dlRaeldkTXk5V2g3T2FlbUk2Sksx?=
 =?utf-8?B?dDhKVjhWMmF3TEtRR014WDdXV0ZYYnlXQnFXNTMweVJTNTNWQ1hoL0xYVEtG?=
 =?utf-8?B?TURYdGhudksxdmNVWkpYZE0xWVM3N0o3dm9EV0crd2MxYUxKOEFIYkhNNkVz?=
 =?utf-8?B?NU5WZzJFT3dsVEJ5STloTUxpcy93emhmZlc2elZEQU1oMzV4ajdTK25mcTF1?=
 =?utf-8?B?YityOEVXOWlLeDNsYWExWDNMSmxCRjVEM2RmS3U3RGFWSUYrWWlENU5GOXNU?=
 =?utf-8?B?SlhURHhBL3hjQnpmRUZUbzZDcmN0RDhsQytqYmE2Qmh2TVo2K3VCdHRmK05J?=
 =?utf-8?B?Zmk3Um5FWVFwa2hpcU5FaXNlYXRBQnRPMmdRb0hJa1VjeHZ1aUZaQytVa2Qy?=
 =?utf-8?B?aXM1ODF2TDR4QXliVno4QVViSEt5SjBDa05IY3FPZUlqdCtkTDdDaUVFbGc2?=
 =?utf-8?B?bXVKQTBmWnJyNEp0eGs1Ty9QZjRoOFozNThWdUpDUTgxNzdlVFVuZGlseFM1?=
 =?utf-8?B?d0tSNkorOStZKzEwWnlqZURlR214OCtZUS8yYjMxd2FJcjY2ZVE1UmRCMDJE?=
 =?utf-8?B?Z3J6bnIzS2d0MTRvV08wUE5ncnl0dGdNNDZpaTJRdmFybUZsL1NIaHRCcmJT?=
 =?utf-8?B?blZjYmhsZHNSWEs0N0xMWXEzQlFkcUtpVjNBZ3cyejRtd0JwekgvaFJQS1B4?=
 =?utf-8?B?aWx1cnRiOEVZdkVtdDR5MERPSENpVFJrVk5NSngvQ29jYlk5aERlOHhBVFF6?=
 =?utf-8?B?QkkwYkl1bXI4TUIwbUliVUd6RENuZVVSaDBkcWJYQmpvZjJZL3NEWGxJcG8z?=
 =?utf-8?B?NVVRWmVlZk9KWk9GLzF0MTdTcG5XSWs2dDhSSlVLbGp1ek5DWFpZV1N0RG9B?=
 =?utf-8?B?d3dOaDJEUGhMVFVTMFoybVdkM2ZyeXlSNjFPMTJBSWs4TkFodnRiMFVLL0k5?=
 =?utf-8?B?LzgxVDVPZ002QmRhMUVCQnJsM2ZVTmxCNFJCUGdhSU5RclRjWk91Q1NNMkZh?=
 =?utf-8?B?OWszZnRQRkFJL3Y0aVpTNXBOMzVIdkFXRUUxeVZNcGpnUWV3QTdMdWI2TTJS?=
 =?utf-8?B?SDlQWDZkRU5jbTZ5R1p6M1VQT0VQdkxmeTAvVG1VQy9OT29kc0tLM1BHanhy?=
 =?utf-8?B?OEwvYVRhMUR5THhOZWpMNEcvaExReUdsdXkzamQ0TXJxRzRSNUpVN29lQ2Jo?=
 =?utf-8?B?UElxNVgxMW9ITzh6WVhFdllLWHJvV1NkQTZ0N1RKYTNkQUt1UmxaQWxUeTVT?=
 =?utf-8?B?c1FmamVlOXNwSjU2ZmlLTzJ5bHo3cGV6czNEWE1zSmpuT3VIRVZxbUNmZ0Vy?=
 =?utf-8?B?a0wrMktnWmlTSmFvK012UitwcWdaUW44MGZ0S01qUHNudW0rOXVQTUlDRWpV?=
 =?utf-8?B?ZnlabjUwa25FaWZkQ3VXb0pPeDhjTlVoekhiZDAvcWZHcFVvcE5xdUdsbk5J?=
 =?utf-8?B?eFpmVitMWStpbDdVdWwwSHMvOFVBd2p3UU5NT3lCVGRaYUZFaUZ6NVZ6NXZs?=
 =?utf-8?B?bnhLekVnVXk1aEJOWjMzVGdaYkRRbXEreTFYRXFFb2cydXowVXd4WmRseGVT?=
 =?utf-8?B?cE84cWtIUEJGdUoxeTF0bXB0U1o3VDR3ekFFMGh6RVZyRmVPeFRaQlYrYWdS?=
 =?utf-8?B?TXZJTkNRREhTdWU2WHVNWldoSUpzV0VrRkpEUXFKZlVqSmxhblkxRExleUFl?=
 =?utf-8?B?cHR0enM4U3JtZ0p0OFdSMk55aHJkRmRVdVpDZ0hTRFFQYm1tWWlpV09aQU5a?=
 =?utf-8?B?WUV0WkY2WjRzRVM5dWp0MlBZRTRqcHVmYU1mZVBEYURUTzRiQmwwVEsrd3dy?=
 =?utf-8?B?ZUtLYWhiNEVzcTFHS0R3czJDZDkvbnpJUHlHVGNmdXhxdVhkd0hWOXducjcy?=
 =?utf-8?B?VFF1RDVBbThSWDNFYWltQmNhaHNmbDJKdTh2VDZyRU1JcEh5WXNBb0FvWmk4?=
 =?utf-8?B?YUt5ZGhraVEvWFVaTGZtdG91dVBLTFNEZ2VnVWo3RWRweVIzaThySituWHBz?=
 =?utf-8?B?M3lybytzT3d2WjJyUHd5K2NlaW9iWHJMTVMxQW5xRmtCZDJJNkJucHVqS1hN?=
 =?utf-8?B?cTc3UlVoOTloQUp0aHBCM25zbzV0WExxZ1dHWkhCSjNFMHhIcm9YNW00Mkpq?=
 =?utf-8?B?ZTlGVTlKNkV5ZW1HUlNKdUJFdUpwVmp0RFJESUNTcTNjc0VRTXc0eENqWEFG?=
 =?utf-8?B?VmhhdXBaOWVSRkxsMVQzNk9Ya2NjTnRPVUhkdjhMRWg5a25YaVVDQnlIWm9Q?=
 =?utf-8?B?eThGL1B4eXRqSVhCbWo5Sll4UVFHcU56dklPaW5Ub0k1VWtva1F1Yi9sc3pI?=
 =?utf-8?B?VzcrcGNJcXhMeDI2RGZSQ0YzdnFuT042V1NlcGdHM1laNkF2M1dZV2pFeEhP?=
 =?utf-8?Q?wnABrVekEJy79pZUe6UJkoTmiiNTpQLY/V2itbkJt5jcu?=
X-MS-Exchange-AntiSpam-MessageData-1: tzBJIB/SXTMjlQ==
X-Exchange-RoutingPolicyChecked: Xgo1mDgh/YGxZULsGEpOhjwXhJ5MkGZRbKzeTRCg70CghqxJhm7L+wm49GcsgEnKOy2mWzpihoAQd772yFSbG/YQNCPSRY8M6YlYhnJkQskBgMkNE/kCLxAlhnZkli4y/13Wy5oiyI+v/Jc3LzBQssUX1Jrfk6nUd8uQPTUQGtcS82nJUmPfxWgTKnWosJW1oPPVkmTcE4QSddNh0+dZO7W7by2JCNV8o+ccYKhb/DAa1XJIa8a5UbY4tKzO36S83EO1D7acRBYNFRuVUMAdJswnD7w4ulkKPahlGZl7ayJF10d2wrCUKmZYC6cYvpA0rfTaYSW904RHtStEvGd/Tw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 229d1b0c-5a3b-4258-e2b9-08df66721b44
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6440.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 12:40:38.0853 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gj4XJTipjR5SqzkQZAzM5eayZmWjYfEXkH8lVpxL3docK7JRklnVAJ915taMLUFVwAo48BZ4QvC8lZsLA5lSndBS/D3IJ/59yQLu5XCmmbC84xYPL/HJvbNQtZi4shPk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB5279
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/2026 9:07 PM, Arun R Murthy wrote:
> Move the DSC slice count and link bpp determination out of
> intel_dp_compute_min_hblank() into a helper, so that it can be shared
> with the upcoming DP symbol based timing generator computation.
> No functional change.
>
> v3: change intel_dp_get_sclice_and_link_bpp -> intel_dp_compute_ (Suraj)
>
> v8: Use the slice count already in the slice config instead of
>      recomputing it, drop the connector argument and the error path
>      (Sashiko)
> v9: Return void from intel_dp_compute_min_hblank() and drop its unused
>      conn_state argument, drop the redundant dsc_slices initialization
>      (Sashiko)
>
> Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
> Reviewed-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_dp.c     | 47 ++++++++++++-----------------
>   drivers/gpu/drm/i915/display/intel_dp.h     |  3 +-
>   drivers/gpu/drm/i915/display/intel_dp_mst.c |  4 +--
>   3 files changed, 21 insertions(+), 33 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index b643d9d9a663f0a01cb06eb63b5f8989c154de32..92e3c3c12b91b9bbd2d6f58b4f72296ea9761828 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -3688,13 +3688,24 @@ intel_dp_queue_modeset_retry_for_link(struct intel_atomic_state *state,
>   	}
>   }
>   
> -int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
> -				const struct drm_connector_state *conn_state)
> +static void intel_dp_compute_dsc_slices_and_link_bpp(const struct intel_crtc_state *crtc_state,
> +						     int *dsc_slices, int *link_bpp_x16)
> +{
> +	if (crtc_state->dsc.compression_enable) {
> +		*dsc_slices = intel_dsc_line_slice_count(&crtc_state->dsc.slice_config);

Before this patch, intel_dp_compute_min_hblank() calculated the slice
count itself. Like the old code, the helper checks compression_enable,
so a call before intel_dp_dsc_compute_config() returns the uncompressed
values (0 slices and the uncompressed link bpp); that is not new. What
changed is that once DSC is enabled, the helper relies on slice_config
instead of calculating the count. On the compute path that is fine:
compression_enable is only set after slice_config is filled. On a HW
readout state it is not: intel_dsc_get_config() sets compression_enable
but only reads out streams_per_pipe (see the TODO there), so the helper
returns 0 slices with DSC enabled.

Patch 8/19 ("drm/i915/dp: Check the symbol TG fit in the remaining SST
BW paths") already handles this in intel_dp_config_required_rate(). The
DP tunnel code calls it from get_initial_stream_bw() on a HW readout
state, so when the slice count is 0 and slice_width is nonzero, it gets
the count from the DSC PPS. Patch 10/19 uses the new helper for
intel_dp_compute_symbol_tg(), but patch 8 still has its own copy of the
lookup. Only that copy handles HW readout.

Can we move the PPS fallback into
intel_dp_compute_dsc_slices_and_link_bpp() in patch 8 and use the helper
from intel_dp_config_required_rate() too? That keeps the workaround in
one place. Full slice config readout can stay outside this series, as
you suggested on v7.


> +		*link_bpp_x16 = crtc_state->dsc.compressed_bpp_x16;
> +	} else {
> +		*dsc_slices = 0;
> +		*link_bpp_x16 = intel_dp_output_format_link_bpp_x16(crtc_state->output_format,
> +								    crtc_state->pipe_bpp);
> +	}
> +}
> +
> +void intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state)
>   {
>   	struct intel_display *display = to_intel_display(crtc_state);
>   	const struct drm_display_mode *adjusted_mode =
>   					&crtc_state->hw.adjusted_mode;
> -	struct intel_connector *connector = to_intel_connector(conn_state->connector);
>   	int symbol_size = intel_dp_is_uhbr(crtc_state) ? 32 : 8;
>   	/*
>   	 * min symbol cycles is 3(BS,VBID, BE) for 128b/132b and
> @@ -3702,36 +3713,20 @@ int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
>   	 */
>   	int min_sym_cycles = intel_dp_is_uhbr(crtc_state) ? 3 : 5;
>   	bool is_mst = intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST);
> -	int num_joined_pipes = intel_crtc_num_joined_pipes(crtc_state);
>   	int min_hblank;
>   	int max_lane_count = 4;
>   	int hactive_sym_cycles, htotal_sym_cycles;
> -	int dsc_slices = 0;
> +	int dsc_slices;
>   	int link_bpp_x16;
>   
>   	if (DISPLAY_VER(display) < 30)
> -		return 0;
> +		return;
>   
>   	/* MIN_HBLANK should be set only for 8b/10b MST or for 128b/132b SST/MST */
>   	if (!is_mst && !intel_dp_is_uhbr(crtc_state))
> -		return 0;
> -
> -	if (crtc_state->dsc.compression_enable) {
> -		dsc_slices = intel_dp_dsc_get_slice_count(connector,
> -							  adjusted_mode->crtc_clock,
> -							  adjusted_mode->crtc_hdisplay,
> -							  num_joined_pipes);
> -		if (!dsc_slices) {
> -			drm_dbg(display->drm, "failed to calculate dsc slice count\n");
> -			return -EINVAL;
> -		}
> -	}
> +		return;
>   
> -	if (crtc_state->dsc.compression_enable)
> -		link_bpp_x16 = crtc_state->dsc.compressed_bpp_x16;
> -	else
> -		link_bpp_x16 = intel_dp_output_format_link_bpp_x16(crtc_state->output_format,
> -								   crtc_state->pipe_bpp);
> +	intel_dp_compute_dsc_slices_and_link_bpp(crtc_state, &dsc_slices, &link_bpp_x16);
>   
>   	/* Calculate min Hblank Link Layer Symbol Cycle Count for 8b/10b MST & 128b/132b */
>   	hactive_sym_cycles = drm_dp_link_symbol_cycles(max_lane_count,
> @@ -3773,8 +3768,6 @@ int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
>   	}
>   
>   	crtc_state->min_hblank = min_hblank;
> -
> -	return 0;
>   }
>   
>   int
> @@ -3875,9 +3868,7 @@ intel_dp_compute_config(struct intel_atomic_state *state,
>   		intel_dp_check_m_n_ratio(pipe_config, &pipe_config->dp_m_n);
>   	}
>   
> -	ret = intel_dp_compute_min_hblank(pipe_config, conn_state);
> -	if (ret)
> -		return ret;
> +	intel_dp_compute_min_hblank(pipe_config);
>   
>   	/* FIXME: abstract this better */
>   	if (pipe_config->splitter.enable)
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i915/display/intel_dp.h
> index 98185459dc3324980e5fb6d5d399d1333291de8e..20b4217460a18cc42894aba580154643cc3f7f3b 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.h
> +++ b/drivers/gpu/drm/i915/display/intel_dp.h
> @@ -216,8 +216,7 @@ bool intel_dp_has_connector(struct intel_dp *intel_dp,
>   int intel_dp_dsc_max_src_input_bpc(struct intel_display *display);
>   int intel_dp_dsc_min_src_input_bpc(void);
>   int intel_dp_dsc_min_src_compressed_bpp(void);
> -int intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state,
> -				const struct drm_connector_state *conn_state);
> +void intel_dp_compute_min_hblank(struct intel_crtc_state *crtc_state);
>   
>   int intel_dp_dsc_bpp_step_x16(const struct intel_connector *connector);
>   void intel_dp_dpcd_set_probe(struct intel_dp *intel_dp, bool force_on_external);
> diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/drm/i915/display/intel_dp_mst.c
> index 0d9f0b653fba792d7e03009fa8abc402315abf6a..d9e2de24907e3f5aa208716466f90139f075a315 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c
> @@ -739,9 +739,7 @@ static int mst_stream_compute_link_for_joined_pipes(struct intel_atomic_state *s
>   			return -EINVAL;
>   	}
>   
> -	ret = intel_dp_compute_min_hblank(pipe_config, conn_state);
> -	if (ret)
> -		return ret;
> +	intel_dp_compute_min_hblank(pipe_config);
>   
>   	return 0;
>   }
>
