Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB7F606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 07:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OKyT64+7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D465110E822;
	Thu, 10 Dec 2026 07:52:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 272DE10E806;
 Thu, 10 Dec 2026 07:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796889171; x=1828425171;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=6NzOlwUgTZigll6eDizd/djChMZRm/2iDvRmd0sjSCs=;
 b=OKyT64+7jSjDSb53qzmZbpEiEfpiLrLBPdPLZP2gk9msBvOm0q59jUjV
 /oz/It198KCt8AlYmnmmNkcNMPAesdj8+4RntUmy+nXD791iMTmJRNgiw
 bZjRhLQrbJGaaxh0L6cjco4A/1CCnR7LH064yWEqu1rbuNL1oysw1fwEo
 1F28NNonLVDpczl5xQnEbncnn+f7itAvuVND502OJgpDUH65/uS9biwss
 urn72oNVkuJtsMKWeCK3vCSFhudM4N3HILTQN4Dl7qmD60pF5lLU7UDHJ
 kGZRe51+i+qOLcPdss/IJ1g0sYCjCSNjdiaUYkoM7LU/gLv3IQ+cic3MG Q==;
X-CSE-ConnectionGUID: KdGgQSvoTdujr+0ueK3S0g==
X-CSE-MsgGUID: nh4t+YNYQLegcMotR+PjVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5806129"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5806129"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 23:52:50 -0800
X-CSE-ConnectionGUID: dPVJW7cGRsGyZRnnMiz3ow==
X-CSE-MsgGUID: TeGWUSNjRpqbcPlYhIFT/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15322426"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 23:52:50 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 23:52:49 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 23:52:49 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.25) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 23:52:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YLSIVRQF1Z8hpOotAYxordhDP0w9bKMa+5sZbVD6mhFUdxNhTRh0pzV5VMUcuKe1BKEuSvV5ZVjyAtwZO4/UTi5qVEuDPt2AebxEgdnSksPrW9wNTmwhCMSybhThmXaudgOQoTirq7Vl5cO9VDHSMM46W7mMkvys5BlhMlwkESj3MZMXHpYrJXVlg9BKEIbz41Kf7VW6Zdrg97s7p5exSHhNG2kvP88q+MTRfjsPlorVmNjWRI4IlAqpSVHyhixwZRsfW7WBmyaL8BEFLdAXxi/cZpHDD5j7GSUdYYPAcxLiiG1DQM/ycxxGRJkX+coMJ0riCEnlYK/Z7qhxtdUfKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6NzOlwUgTZigll6eDizd/djChMZRm/2iDvRmd0sjSCs=;
 b=WNdGBD3xXVzc1tbu+f0JlCDvv7KLiQ6kEJEAUE6GwlGhQqeiitDvot2bJW2/1yhvE19FeiSfwBpOeEXUqPB1sBa2I6DrtGcmANr9ZBCuzTMTSbZSotFAqyq/egUwYYamuVFyw5ZdDtCFzXPuk2hpAYyhj+InSNjHebYdVSMf+HlcKGLBGAWHLwQeTTAm38e1kuEHVcR65qo0+9Jl3kBjNF3zKrOG/4zlV1joVkX5D4W4d4C6aygU/EUDFOPeJl9LWjX/UqBb6a3/63KMTskIr4Q2bR/qD55pzpr3YWI1Nl7Z39LzU2uu1rp+Oxz8uUFIGKYbtobt7pczBIb3+pqUbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BN0PR11MB5709.namprd11.prod.outlook.com (2603:10b6:408:148::6)
 by SA0PR11MB4656.namprd11.prod.outlook.com (2603:10b6:806:96::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 07:52:45 +0000
Received: from BN0PR11MB5709.namprd11.prod.outlook.com
 ([fe80::ad31:3f30:20b8:26c]) by BN0PR11MB5709.namprd11.prod.outlook.com
 ([fe80::ad31:3f30:20b8:26c%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 07:52:45 +0000
Message-ID: <a7b3442a-775d-42cd-8146-c775e9ab1ea5@intel.com>
Date: Thu, 10 Dec 2026 13:22:37 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] drm/xe/svm: Fix VMA use-after-free during AUTORESET
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <himal.prasad.ghimiray@intel.com>, <thomas.hellstrom@linux.intel.com>,
 <rodrigo.vivi@intel.com>, <tejas.upadhyay@intel.com>
References: <20261209083755.3298600-1-arvind.yadav@intel.com>
 <20261209083755.3298600-3-arvind.yadav@intel.com>
 <axnnW/MHLurXqqvf@gsse-cloud1.jf.intel.com>
 <axnrm5kKVppGgcBT@gsse-cloud1.jf.intel.com>
Content-Language: en-US
From: "Yadav, Arvind" <arvind.yadav@intel.com>
In-Reply-To: <axnrm5kKVppGgcBT@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0176.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1af::17) To BN0PR11MB5709.namprd11.prod.outlook.com
 (2603:10b6:408:148::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN0PR11MB5709:EE_|SA0PR11MB4656:EE_
X-MS-Office365-Filtering-Correlation-Id: 196e67f8-cf76-49c8-4516-08df569293a7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|22082099003|18002099003|261102123227099003|56012099006|261022105027099003|261028144727099003|261022075727099003|261026121527099003|261021121427099003|261021123027099003|10067099003|261026140227099003|261009220027099003|261009223327099003|261009221727099003|261009223027099003|261009221227099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: 4C9WUGn8Mi5zwz0XR365oZBl4TPpYateHRyNCJhJPThvFCm/RbyulvPKJwRmHZTxY+g5u60NbHAgdy5qgX/ykyIxgTDFOrc5GBSggduSIYrb8S+XXUhTm2wmFrXCyqLpJwBgHhl0v8VVaNtesqmk2enzcCigq3+hDquo1GGzREo449wp5b0Vz6QP/X5KCouk3q898Cbtv4PPxi61tXHolHkZ0SW14MuOfKEDjh8/jLV9jtGahbkEsKkqoiQuzgNz/KVQtErALZF2iUWaJquyU/MpwmuY8uYkkCJXQtEOKRxVLtfGOCHCRd5nwLvy4M5gzDQWlCgThqrJLW54quotCfjrAKS4V+1tcVzuN8gssxBxHSq++kbtn/n0pC8YK5F4zZhSBdIpNCU9ZS/biDcXAuhvROd7qgZOExp9kLr7HhJhm8XVKGa67KPzMLuMWEXbHUGUxqzfZwCornr7prVGGXyFGG0t8TRPbkAVNQoquwQCDq6OtjGLY68p0bdylNLtil2cr6qHiKx4If3R/fsBebmfuZFx2zLtdJ9TpFPye40Ezutqq3L+m6Y14S/a7kfKwg/tJ/8W7Z2zim+IQ6NVxJ5bLSJ8uFhdm6QhmuODaS+UItS1xl7KFU64jsoksOvWWFStXiQuNAbkqswWgSmCtI/lnXWffqIaYODnBcQL/Dg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN0PR11MB5709.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022105027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261021121427099003)(261021123027099003)(10067099003)(261026140227099003)(261009220027099003)(261009223327099003)(261009221727099003)(261009223027099003)(261009221227099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?T09EVTd5QlliNFhHbjNuUm9qQ1ZjVWE3TTRUTG1LYldLN0pUVWNPbS9LaDJ4?=
 =?utf-8?B?em5mTW54dTJHU1NWYkpRWlpQMVJkNVl6YnhYSXdKUnFMeVFjT1RzY3h4a0pC?=
 =?utf-8?B?SmFaZWVKN2VVSDdYcGc5b2hMWFNGbUtMcGdmdXNOV3ZqMlIvalY2RkQzQnVw?=
 =?utf-8?B?M2dISWJ3dXFVczhXRThRcStvcUQzUElSaU9CbnhnMUNoRTdxWUFTU2taWUwy?=
 =?utf-8?B?MFU5ZXJMUytsendhMVUySkkxN1JVQ0NiZHRGZnRXMHZueDJYa0FaK3k0TTRW?=
 =?utf-8?B?eFhwV2RmemYzTXpsMGVRV0pGeC9HZnRybTRMaEliU3l0NVZVQmJ1U2M3VUd0?=
 =?utf-8?B?WHdFSGdjMGRJMWRzclB6TFNMVDl6K2FBdnFCRnZCY3lIVWgwNS84cThaazdW?=
 =?utf-8?B?Z3MxRFpHZkZ0N1UvcnN6RWpIdE5YbXJUNnhtcTRjUVF4TVcreGZlTE9IY1FR?=
 =?utf-8?B?d0l2aDNuMkh6cTlkOXBCSGI0dzlsTjFjK21ZaWFSanU4aXVhV2hlRHF0cU5o?=
 =?utf-8?B?bUNvekpnNnJDaWNuQlhlNExJTGFmUFMzWEtkZlhRQzFtWWFwRCtXWWxCdldz?=
 =?utf-8?B?ZDRzTDJkOFRnWHk5ZWM4Z2xEZ1YvRmt2TE1OSXJuWXhKZlVYcDNqUmdCQ1Np?=
 =?utf-8?B?U3FzVjR0UjFBOC82OTVHOHV2Y1E5UVBvSDgyOUZHSnphS0JDeDV3TEI2QXBv?=
 =?utf-8?B?ZkduRXFCeFFhVEFZTEVQc3FNMUtNTVZOeGpFaEFoVVQ5Q1VCejQ5YmJ4QW5w?=
 =?utf-8?B?YVdEdHRuUmo0cnZwZWN5bHpUUWdhRkZUbUNjS0hQWGZobk5nemg5cldOM0sz?=
 =?utf-8?B?ekUvaFZVV0IxZUFtazZIMHZkaXRrNGp2R0l2VkRRYm1ickRyREQ2L3o0S2NX?=
 =?utf-8?B?U0phZUJ5cnFQTXd2M3NXTXhZTDE0eUdhT2RyYUF0bFNmNmNwLzJWeHRjVzBy?=
 =?utf-8?B?eDZYYnJPVHJtRVpaSndKdmFVaUtIWWZ0cWdaMW1SSU1lejU5NlFVL3pUcXE0?=
 =?utf-8?B?M0FjRWNUVm9BTjhaand5Q0Evc2xUMU5NVEovRkJXRm04V2NGWW1BUjJxRTgz?=
 =?utf-8?B?S0laZ25aWjlscGlCazA0VHZBZm5GS2RYV0lOQ29Wb2R0cjlja0ZncnVpZm1a?=
 =?utf-8?B?WEZpMktxM2kwZko4T2FydHJSZy9RdVlZYVhCRDhBMUVmZFhUSW5PY2c0U2d1?=
 =?utf-8?B?S2tnb3ZoL1pUQ3RQaWl6TVYycTl1ckdYc3k0WmNaazAxWGdKZTdudFJ6Q2M3?=
 =?utf-8?B?UklGS0g3MWxweXBFRUwrQjFPUTVvTUlvdEpmcGVMMVdRUVBQeFJ0TkdtcUNU?=
 =?utf-8?B?RTQxY1JmdkwvYmxCWS9PVVZkei8zSXBVTTNKODBqcFJPYlBBRjkrZy9rWW5y?=
 =?utf-8?B?YUpMSDROWFlpMWRmZjlnUU5zZkxxa294anJta2NwRlRjdVZoSnFDVmt2ckho?=
 =?utf-8?B?ejRIQ0cwbjQ0Ymp1cTI5Y2ZXdVQ0cWRlclE3dThDREU2SlVuKzdya0MxVWxI?=
 =?utf-8?B?Q3UzeWxBbE9uaEswMnlCcWVkUE96WFZjOHhsdUU2NGNFSnBtTXlHZzlDWFQw?=
 =?utf-8?B?QllUZVAwaVlPL2l3YTN0eGdKVUxQYks4VExYVEVCZVR3eTl2ejZOSnBOZnQ1?=
 =?utf-8?B?NGc0Y3dUOE5QMlV2Q2tFMHo4TGYrVy9XSmZPbkdjVEM3ZnM2bE54Z0VYM1Y4?=
 =?utf-8?B?NitRaTloalF6UTVhUjJnVHBTZ3JCZWUybVdxZmRLRVBidDNweGtGaGFncnZk?=
 =?utf-8?B?Mi9QN1FwdE1tRnNna0NlUENkT1pZSE52Slh1bnBUOVd2NXBpMVorWUVOZGJo?=
 =?utf-8?B?di9tZm55YmNQQ1M2VTgvZExoakxET29HY0htWHJ2eHRFQTRmbFJzS25CSFZP?=
 =?utf-8?B?M0c2VXFNS29TMkRJL0tTcFRqOGR2Y0ZBd3NtenB3Q3djU2RUZ2grYy9vS2Zo?=
 =?utf-8?B?cGZxRWE1eDBqNTd0eGhkYmpmTDNKMFU3cnBGM2VubUQzWG1GcG0zMGU0Nmhp?=
 =?utf-8?B?UjdBOFkrKzVxZXZKekNrSjI0akZXdnZISnF4a2ZoU0lYWkx6U0E4Ri9sZ1Rp?=
 =?utf-8?B?NE52c3hOWXk3M08zQjQ1K2M4Q1Uwc3kvT2FHNmRvRGhyZW9HY1grK0wrOFhs?=
 =?utf-8?B?WTBaUzZjUnNQWE1yTHFhZ0hJK2JGdDQ3Y0RVK05kSFZvSnc3aXdidXV4VFRL?=
 =?utf-8?B?a2creDV4OTQ1RUNsVGdZRVJjYkZmUUpmeUEyMTVYR04ybUN2N0tycWlzQ0sx?=
 =?utf-8?B?aWJoMk16aEhWbjNPQ3FFWU1wQXliN1BTYlQxUUcra2pFMXZFQ2RVTVFjcE52?=
 =?utf-8?B?WDNldlo1RE5rcGg4eDVHNWMxS0pDV2FtUGdjbGF3VXJRV2ZGcSthQT09?=
X-Exchange-RoutingPolicyChecked: FnBhCrTipYSZjAyj8bLgCC8wQsDoGXBqfjnRRQFZs5nIc+SD2Cwz/mFY+Bf23Cg0ZmUuUV/8QyKOi6eB+d4pXrwOL5J8lfkA6g/JiNRlTR1UmEb/M/HUWF14RAXCONBlu6j1h7op4dMN5KbKqnBpQvAWZP89/RjbMTUTwnA0MDU1zPvA1PXDCEAOMSHXebeY8FCWdB6chNvCrmREReNbNtTSjHBSiQAKlbMBGxY3hGgjOVSf/1IbsZGne4E30Yr8+lMWAzrjP0VyDBOEQv6YiTmbWv+En4MUikzqX4ltxFXO6JDPF3ye+JJSe3dXnt/nmbwAsx9h1aDbTkqjIc9U1g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 196e67f8-cf76-49c8-4516-08df569293a7
X-MS-Exchange-CrossTenant-AuthSource: BN0PR11MB5709.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:52:45.4015 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pM9t/9cchBUGszaS2JXeJpGTb9ZwKxYdj1EavzKkzwdmTo90dN52hT63vzYZik/n+o4nep+ODVBoflpf4TLBhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4656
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 10-12-2026 05:30, Matthew Brost wrote:
> On Wed, Dec 09, 2026 at 03:42:19PM -0800, Matthew Brost wrote:
>> On Wed, Dec 09, 2026 at 02:07:54PM +0530, Arvind Yadav wrote:
>>> Fault service and SVM garbage collection both hold vm->lock for read.
>>> AUTORESET can replace and free a VMA while a fault worker still uses
>>> it, causing a use-after-free in __xe_svm_handle_pagefault().
>>>
>>> SVM prefetch can also retain VMA pointers after xe_vm_bind_ioctl()
>>> downgrades vm->lock, allowing GC to replace those VMAs.
>>>
>>> Hold VMA references during fault handling and SVM prefetch. Keep the
>>> fault reference until error tracing is complete.
>>>
>>> Replace AUTORESET VMAs instead of changing their attributes in place.
>>> Under the GC mutex, check that the fault VMA is still current before
>>> acquiring an SVM range. If it was replaced, look it up again and
>>> repeat the permission and memory placement checks.
>>>
>>> The VMA lifetime race was reported as:
>>>
>>>    BUG: KASAN: slab-use-after-free in __xe_svm_handle_pagefault+0x297/0x1460 [xe]
>>>    Read of size 8 at addr ffff88813f879b70 by task kworker/u65:3/3115
>>>    Workqueue: xe_page_fault_work_queue xe_pagefault_queue_work [xe]
>>>
>>> Fixes: 941bcc1a4bbf ("drm/xe: Fine grained page fault locking")
>>> Cc: Matthew Brost <matthew.brost@intel.com>
>>> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>>> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>>> Suggested-by: Matthew Brost <matthew.brost@intel.com>
>>> Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>
>>> ---
>>>   drivers/gpu/drm/xe/xe_pagefault.c |  5 +-
>>>   drivers/gpu/drm/xe/xe_svm.c       | 94 +++++++++++++++++--------------
>>>   drivers/gpu/drm/xe/xe_svm.h       |  4 +-
>>>   drivers/gpu/drm/xe/xe_vm.c        | 76 +++++++++++++++++++++++--
>>>   drivers/gpu/drm/xe/xe_vm.h        |  2 +
>>>   drivers/gpu/drm/xe/xe_vm_types.h  | 11 +++-
>>>   6 files changed, 139 insertions(+), 53 deletions(-)
>>>
>>> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
>>> index fdc20ddfac27..5597f1ca47b9 100644
>>> --- a/drivers/gpu/drm/xe/xe_pagefault.c
>>> +++ b/drivers/gpu/drm/xe/xe_pagefault.c
>>> @@ -308,7 +308,7 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
>>>   		goto unlock_vm;
>>>   	}
>>>   
>>> -	vma = xe_vm_find_vma_by_addr(vm, xe_pagefault_addr(pf));
>>> +	vma = xe_vm_get_vma_by_addr(vm, xe_pagefault_addr(pf));
>>>   	if (!vma) {
>>>   		err = -EINVAL;
>>>   		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_VMA_NOT_FOUND);
>>> @@ -325,7 +325,7 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
>>>   	atomic = xe_pagefault_access_is_atomic(pf->consumer.access_type);
>>>   
>>>   	if (xe_vma_is_cpu_addr_mirror(vma))
>>> -		err = xe_svm_handle_pagefault(vm, vma, pf, gt,
>>> +		err = xe_svm_handle_pagefault(vm, &vma, pf, gt,
>>>   					      xe_pagefault_addr(pf), atomic);
>>>   	else
>>>   		err = xe_pagefault_handle_vma(gt, vma, pf, atomic);
>>> @@ -336,6 +336,7 @@ static int xe_pagefault_service(struct xe_pagefault *pf)
>>>   					xe_pagefault_addr(pf),
>>>   					xe_pagefault_get_error(pf), err);
>>>   
>>> +	xe_vma_put(vma);
>>>   	up_read(&vm->lock);
>>>   	xe_vm_put(vm);
>>>   
>>> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
>>> index bc6902b5bf57..ca06c692b922 100644
>>> --- a/drivers/gpu/drm/xe/xe_svm.c
>>> +++ b/drivers/gpu/drm/xe/xe_svm.c
>> I think all the extra garbage collector locks are unnecessary. If a VMA
>> is looked up and the resulting range attributes are changed by another
>> thread, the MMU notifier on the range will have fired, which means some
>> step in __xe_svm_handle_pagefault will trigger a retry. So I think we
>> roughly want to restructure __xe_svm_handle_pagefault to always return
>> -EAGAIN on any goto retry, as the caller function already has the VMA
>> re-lookup logic (albeit without the logic to take a reference on the new
>> VMA and drop the reference on the old VMA).


Noted, I will move the retries to the outer handler so each retry gets 
the current VMA, while keeping the migration count and timeslice.

>>
>> Something roughly like this is what I was thinking:
>>
>> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
>> index bc6902b5bf57..e6213b4295a5 100644
>> --- a/drivers/gpu/drm/xe/xe_svm.c
>> +++ b/drivers/gpu/drm/xe/xe_svm.c
>> @@ -1267,8 +1267,14 @@ DECL_SVM_RANGE_US_STATS(get_pages, GET_PAGES)
>>   DECL_SVM_RANGE_US_STATS(bind, BIND)
>>   DECL_SVM_RANGE_US_STATS(fault, PAGEFAULT)
>>
>> +struct fault_retry_state {
>> +       int migrate_try_count;
>> +       unsigned long timeslice_ms;
>> +};
>> +
>>   static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>>                                       struct xe_pagefault *pf, struct xe_gt *gt,
>> +                                    struct fault_retry_state *rs,
>>                                       u64 fault_addr, bool need_vram)
>>   {
>>          int devmem_possible = IS_DGFX(vm->xe) &&
>> @@ -1278,8 +1284,7 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>>                  .devmem_possible = devmem_possible,
>>                  .check_pages_threshold = devmem_possible ? SZ_64K : 0,
>>                  .devmem_only = need_vram && devmem_possible,
>> -               .timeslice_ms = need_vram && devmem_possible ?
>> -                       vm->xe->atomic_svm_timeslice_ms : 0,
>> +               .timeslice_ms = rs->timeslice_ms,
>>          };
>>          struct xe_validation_ctx vctx;
>>          struct drm_exec exec;
>> @@ -1288,7 +1293,7 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>>          struct dma_fence *fence;
>>          struct drm_pagemap *dpagemap;
>>          struct xe_tile *tile = gt_to_tile(gt);
>> -       int migrate_try_count = ctx.devmem_only ? 3 : 1;
>> +       int migrate_try_count = rs->migrate_try_count;
>>          ktime_t start = xe_gt_stats_ktime_get(), bind_start, get_pages_start;
>>          int err = 0;
>>
>> @@ -1297,13 +1302,6 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>>
>>          xe_gt_stats_incr(gt, XE_GT_STATS_ID_SVM_PAGEFAULT_COUNT, 1);
>>
>> -retry:
>> -       /* Release old range */
>> -       if (range) {
>> -               mutex_unlock(&range->lock);
>> -               drm_gpusvm_range_put(&range->base);
>> -       }
>> -
>>          /* Always process UNMAPs first so view SVM ranges is current */
>>          err = xe_svm_garbage_collector(vm);
>>          if (err) {
>> @@ -1442,9 +1440,16 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>>          drm_gpusvm_range_put(&range->base);
>>          return 0;
>>
>> +retry:
>> +       rs->timeslice_ms = ctx.timeslice_ms;
>> +       rs->migrate_try_count = migrate_try_count;
>> +       mutex_unlock(&range->lock);
>> +       drm_gpusvm_range_put(&range->base);
>> +
>> +       return -EAGAIN;
>> +
>>   err_out:
>>          if (err == -EAGAIN) {
>> -               xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_NONE);
>>                  ctx.timeslice_ms <<= 1; /* Double timeslice if we have to retry */
>>                  range_debug(range, "PAGE FAULT - RETRY BIND");
>>                  goto retry;
>> @@ -1474,7 +1479,11 @@ int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>>                              struct xe_pagefault *pf, struct xe_gt *gt,
>>                              u64 fault_addr, bool atomic)
>>   {
>> +       int devmem_possible = IS_DGFX(vm->xe) &&
>> +               IS_ENABLED(CONFIG_DRM_XE_PAGEMAP);
>>          int need_vram, ret;
>> +       struct fault_retry_state rs = {};
>> +
>>   retry:
>>          need_vram = xe_vma_need_vram_for_atomic(vm->xe, vma, atomic);
>>          if (need_vram < 0) {
>> @@ -1482,7 +1491,13 @@ int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>>                  return need_vram;
>>          }
>>
>> -       ret =  __xe_svm_handle_pagefault(vm, vma, pf, gt, fault_addr,
>> +       if (rs.migrate_try_count == 0) {
>> +               rs.migrate_try_count = need_vram && devmem_possible;
>> +               rs.timeslice_ms = need_vram && devmem_possible ?
>> +                       vm->xe->atomic_svm_timeslice_ms : 0;
>> +       }
>> +
>> +       ret =  __xe_svm_handle_pagefault(vm, vma, pf, gt, &rs, fault_addr,
>>                                           need_vram ? true : false);
>>          if (ret == -EAGAIN) {
>>                  /*
>>
>>
>>> @@ -342,20 +342,6 @@ static int __xe_svm_garbage_collector(struct xe_vm *vm,
>>>   	return 0;
>>>   }
>>>   
>>> -static void xe_vma_set_default_attributes(struct xe_vma *vma)
>>> -{
>>> -	struct xe_vma_mem_attr default_attr = {
>>> -		.preferred_loc.devmem_fd = DRM_XE_PREFERRED_LOC_DEFAULT_DEVICE,
>>> -		.preferred_loc.migration_policy = DRM_XE_MIGRATE_ALL_PAGES,
>>> -		.default_pat_index = vma->attr.default_pat_index,
>>> -		.pat_index = vma->attr.default_pat_index,
>>> -		.atomic_access = DRM_XE_ATOMIC_UNDEFINED,
>>> -		.purgeable_state = XE_MADV_PURGEABLE_WILLNEED,
>>> -	};
>>> -
>>> -	xe_vma_mem_attr_copy(&vma->attr, &default_attr);
>>> -}
>>> -
>>>   static int xe_svm_range_set_default_attr(struct xe_vm *vm, u64 start, u64 end)
>>>   {
>>>   	struct xe_vma *vma;
>>> @@ -379,8 +365,6 @@ static int xe_svm_range_set_default_attr(struct xe_vm *vm, u64 start, u64 end)
>>>   	if (has_default_attr) {
>>>   		start = xe_vma_start(vma);
>>>   		end = xe_vma_end(vma);
>>> -	} else if (xe_vma_start(vma) == start && xe_vma_end(vma) == end) {
>>> -		xe_vma_set_default_attributes(vma);
>>>   	}
>>>   
>>>   	xe_vm_find_cpu_addr_mirror_vma_range(vm, &start, &end);
>>> @@ -390,6 +374,7 @@ static int xe_svm_range_set_default_attr(struct xe_vm *vm, u64 start, u64 end)
>>>   
>>>   	vm_dbg(&vm->xe->drm, "New VMA start=0x%016llx, vma_end=0x%016llx",  start, end);
>>>   
>>> +	/* Replace the VMA so existing readers keep their original attributes. */
>>>   	err = xe_vm_alloc_cpu_addr_mirror_vma(vm, start, end - start);
>>>   	if (err) {
>>>   		drm_warn(&vm->xe->drm, "New VMA MAP failed: %pe\n", ERR_PTR(err));
>>> @@ -1302,19 +1287,27 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>>>   	if (range) {
>>>   		mutex_unlock(&range->lock);
>>>   		drm_gpusvm_range_put(&range->base);
>>> -	}
>>> +		range = NULL;
>>>   
>>> -	/* Always process UNMAPs first so view SVM ranges is current */
>>> -	err = xe_svm_garbage_collector(vm);
>>> -	if (err) {
>>> -		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GARBAGE_COLLECTOR);
>>> -		return err;
>>> +		/* Retry: process UNMAPs queued since the previous attempt. */
>>> +		err = xe_svm_garbage_collector(vm);
>>> +		if (err && err != -EAGAIN) {
>>> +			xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GARBAGE_COLLECTOR);
>>> +			return err;
>>> +		}
>>> +		err = 0;
>>>   	}
>>>   
>>> -	dpagemap = ctx.devmem_only ? xe_tile_local_pagemap(tile) :
>>> -		xe_vma_resolve_pagemap(vma, tile);
>>> -	ctx.device_private_page_owner = xe_svm_private_page_owner(vm, !dpagemap);
>>> -	range = xe_svm_range_find_or_insert(vm, fault_addr, vma, &ctx);
>>> +	/* Check that GC has not replaced this VMA before acquiring a range. */
>>> +	scoped_guard(mutex, &vm->svm.garbage_collector.lock) {
>>> +		if (xe_vm_find_vma_by_addr(vm, fault_addr) != vma)
>>> +			return -EAGAIN;
>>> +
>>> +		dpagemap = ctx.devmem_only ? xe_tile_local_pagemap(tile) :
>>> +			xe_vma_resolve_pagemap(vma, tile);
>>> +		ctx.device_private_page_owner = xe_svm_private_page_owner(vm, !dpagemap);
>>> +		range = xe_svm_range_find_or_insert(vm, fault_addr, vma, &ctx);
>>> +	}
>>>   
>>>   	if (IS_ERR(range)) {
>>>   		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_RANGE_NOT_FOUND);
>>> @@ -1459,42 +1452,61 @@ static int __xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>>>   /**
>>>    * xe_svm_handle_pagefault() - SVM handle page fault
>>>    * @vm: The VM.
>>> - * @vma: The CPU address mirror VMA.
>>> + * @vmap: Referenced CPU address mirror VMA, replaced on retry.
>>>    * @pf: Pagefault structure
>>>    * @gt: The gt upon the fault occurred.
>>>    * @fault_addr: The GPU fault address.
>>>    * @atomic: The fault atomic access bit.
>>>    *
>>>    * Create GPU bindings for a SVM page fault. Optionally migrate to device
>>> - * memory.
>>> + * memory. Caller holds vm->lock for read and owns the reference in *@vmap,
>>> + * which it must drop with xe_vma_put() on return, including on error.
>>>    *
>>>    * Return: 0 on success, negative error code on error.
>>>    */
>>> -int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>>> +int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma **vmap,
>>>   			    struct xe_pagefault *pf, struct xe_gt *gt,
>>>   			    u64 fault_addr, bool atomic)
>>>   {
>>> +	struct xe_vma *vma;
>>> +	bool lookup_vma = false;
>>>   	int need_vram, ret;
>>> +
>>>   retry:
>>> +	ret = xe_svm_garbage_collector(vm);
>>> +	if (ret && ret != -EAGAIN) {
>>> +		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_GARBAGE_COLLECTOR);
>>> +		return ret;
>>> +	}
>>> +
>>> +	/* The inner handler revalidates the VMA before acquiring backing. */
>>> +	if (lookup_vma || ret == -EAGAIN) {
>>> +		vma = xe_vm_get_vma_by_addr(vm, fault_addr);
>>> +		xe_vma_put(*vmap);
>>> +		*vmap = vma;
>>> +	}
>>> +	vma = *vmap;
>>> +	if (!vma) {
>>> +		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_VMA_NOT_FOUND);
>>> +		return -EINVAL;
>>> +	}
>>> +
>>> +	if (xe_vma_read_only(vma) &&
>>> +	    pf->consumer.access_type != XE_PAGEFAULT_ACCESS_TYPE_READ) {
> Also in my suggestion the reason why xe_vma_read_only doesn't have to be
> checked again is xe_vma_read_only is immutable while vm->lock is held in
> read mode (e.g., only a VM bind or madvise call could change this which
> takes vm->lock in write), compare this munmap, memremp which can happen
> at anytime, without vm->lock, which is what we guarding against here.


Agreed, The read-only flag stays unchanged so l will remove the repeated 
check from the SVM handler.

Thanks,
Arvind

>
> Matt
>
>>> +		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_READ_ONLY_VIOLATION);
>>> +		return -EPERM;
>>> +	}
>>> +
>>>   	need_vram = xe_vma_need_vram_for_atomic(vm->xe, vma, atomic);
>>>   	if (need_vram < 0) {
>>>   		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_NEEDS_VRAM_CHECK);
>>>   		return need_vram;
>>>   	}
>>>   
>>> -	ret =  __xe_svm_handle_pagefault(vm, vma, pf, gt, fault_addr,
>>> -					 need_vram ? true : false);
>>> +	ret = __xe_svm_handle_pagefault(vm, vma, pf, gt, fault_addr, !!need_vram);
>>>   	if (ret == -EAGAIN) {
>>> -		/*
>>> -		 * Retry once on -EAGAIN to re-lookup the VMA, as the original VMA
>>> -		 * may have been split by xe_svm_range_set_default_attr.
>>> -		 */
>>> -		vma = xe_vm_find_vma_by_addr(vm, fault_addr);
>>> -		if (!vma) {
>>> -			xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_SVM_VMA_NOT_FOUND);
>>> -			return -EINVAL;
>>> -		}
>>> -
>>> +		/* Look up the replacement VMA and retry with its attributes. */
>>> +		lookup_vma = true;
>>>   		xe_pagefault_set_error(pf, XE_PAGEFAULT_ERROR_NONE);
>>>   		goto retry;
>>>   	}
>>> diff --git a/drivers/gpu/drm/xe/xe_svm.h b/drivers/gpu/drm/xe/xe_svm.h
>>> index ffc1cc808102..07b9e44309b9 100644
>>> --- a/drivers/gpu/drm/xe/xe_svm.h
>>> +++ b/drivers/gpu/drm/xe/xe_svm.h
>>> @@ -109,7 +109,7 @@ void xe_svm_fini(struct xe_vm *vm);
>>>   
>>>   void xe_svm_close(struct xe_vm *vm);
>>>   
>>> -int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>>> +int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma **vmap,
>>>   			    struct xe_pagefault *pf, struct xe_gt *gt,
>>>   			    u64 fault_addr, bool atomic);
>>>   
>>> @@ -317,7 +317,7 @@ void xe_svm_close(struct xe_vm *vm)
>>>   }
>>>   
>>>   static inline
>>> -int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma *vma,
>>> +int xe_svm_handle_pagefault(struct xe_vm *vm, struct xe_vma **vmap,
>>>   			    struct xe_pagefault *pf, struct xe_gt *gt,
>>>   			    u64 fault_addr, bool atomic)
>>>   {
>>> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
>>> index 132c46142f58..9b4f05e4f162 100644
>>> --- a/drivers/gpu/drm/xe/xe_vm.c
>>> +++ b/drivers/gpu/drm/xe/xe_vm.c
>>> @@ -794,10 +794,18 @@ static void xe_vma_svm_prefetch_op_fini(struct xe_vma_op *op)
>>>   {
>>>   	struct xe_vma *vma;
>>>   
>>> +	if (op->base.op != DRM_GPUVA_OP_PREFETCH)
>>> +		return;
>>> +
>>>   	vma = gpuva_to_vma(op->base.prefetch.va);
>>>   
>>> -	if (op->base.op == DRM_GPUVA_OP_PREFETCH && xe_vma_is_cpu_addr_mirror(vma))
>>> +	if (xe_vma_is_cpu_addr_mirror(vma))
>>>   		xe_vma_svm_prefetch_ranges_fini(op);
>>> +
>>> +	if (op->flags & XE_VMA_OP_PREFETCH_VMA_REF) {
>>> +		op->flags &= ~XE_VMA_OP_PREFETCH_VMA_REF;
>>> +		xe_vma_put(vma);
>>> +	}
>>>   }
>>>   
>>>   static void xe_vma_svm_prefetch_ops_fini(struct xe_vma_ops *vops)
>>> @@ -2424,6 +2432,53 @@ struct xe_vma *xe_vm_find_vma_by_addr(struct xe_vm *vm, u64 page_addr)
>>>   	return xe_vm_find_overlapping_vma(vm, page_addr, SZ_4K);
>>>   }
>>>   
>>> +/**
>>> + * xe_vm_get_vma_by_addr() - Find and reference a VMA by its address
>>> + * @vm: the xe_vm, vm->lock held
>>> + * @page_addr: address to look up
>>> + *
>>> + * Reference non-mirror VMAs under snap_mutex without waiting for GC.
>>> + * For mirror VMAs or a lookup miss, repeat lookup under the GC mutex so an
>>> + * intermediate split/merge state cannot be returned to fault service.
>>> + *
>>> + * Return: Referenced VMA or NULL. Release with xe_vma_put().
>>> + */
>>> +struct xe_vma *xe_vm_get_vma_by_addr(struct xe_vm *vm, u64 page_addr)
>>> +{
>>> +	struct drm_gpuva *gpuva;
>>> +	struct xe_vma *vma;
>>> +
>>> +	lockdep_assert_held(&vm->lock);
>>> +
>>> +	if (xe_vm_is_closed_or_banned(vm))
>>> +		return NULL;
>>> +
>>> +	xe_assert(vm->xe, page_addr + SZ_4K <= vm->size);
>>> +
>>> +	mutex_lock(&vm->snap_mutex);
>>> +	gpuva = drm_gpuva_find_first(&vm->gpuvm, page_addr, SZ_4K);
>>> +	vma = gpuva ? gpuva_to_vma(gpuva) : NULL;
>>> +	if (vma && !xe_vma_is_cpu_addr_mirror(vma)) {
>>> +		xe_vma_get(vma);
>>> +		mutex_unlock(&vm->snap_mutex);
>>> +		return vma;
>>> +	}
>>> +	mutex_unlock(&vm->snap_mutex);
>>> +
>>> +	/* GC takes snap_mutex: drop it before taking the GC mutex. */
>>> +	if (IS_ENABLED(CONFIG_DRM_XE_GPUSVM))
>>> +		mutex_lock(&vm->svm.garbage_collector.lock);
>>> +
>>> +	vma = xe_vm_find_vma_by_addr(vm, page_addr);
>>> +	if (vma)
>>> +		xe_vma_get(vma);
>>> +
>>> +	if (IS_ENABLED(CONFIG_DRM_XE_GPUSVM))
>>> +		mutex_unlock(&vm->svm.garbage_collector.lock);
>>> +
>>> +	return vma;
>>> +}
>>> +
>>>   static const u32 region_to_mem_type[] = {
>>>   	XE_PL_TT,
>>>   	XE_PL_VRAM0,
>>> @@ -3104,11 +3159,17 @@ static int vm_bind_ioctl_ops_parse(struct xe_vm *vm, struct drm_gpuva_ops *ops,
>>>   					return err;
>>>   			}
>>>   
>>> -			if (xe_vma_is_cpu_addr_mirror(vma))
>>> +			if (xe_vma_is_cpu_addr_mirror(vma)) {
>>> +				/* GC may replace the VMA once vm->lock is downgraded. */
>>> +				xe_vma_get(vma);
>>> +				op->flags |= XE_VMA_OP_PREFETCH_VMA_REF;
>>> +				/* Run SVM cleanup even when no ranges were queued. */
>>> +				vops->flags |= XE_VMA_OPS_FLAG_HAS_SVM_PREFETCH;
>>>   				xe_vma_ops_incr_pt_update_ops(vops, op->tile_mask,
>>>   							      op->prefetch_range.ranges_count);
>>> -			else
>>> +			} else {
>>>   				xe_vma_ops_incr_pt_update_ops(vops, op->tile_mask, 1);
>>> +			}
>>>   
>>>   			break;
>>>   		default:
>>> @@ -3361,7 +3422,7 @@ static int prefetch_ranges(struct xe_vm *vm, struct xe_vma_ops *vops,
>>>   	int err = 0, idx = 0;
>>>   	bool skip_threads;
>>>   
>>> -	if (!xe_vma_is_cpu_addr_mirror(vma))
>>> +	if (!xe_vma_is_cpu_addr_mirror(vma) || !op->prefetch_range.ranges_count)
>>>   		return 0;
>>>   
>>>   	ctx.read_only = xe_vma_read_only(vma);
>>> @@ -5011,7 +5072,12 @@ static int xe_vm_alloc_vma(struct xe_vm *vm,
>>>   		if (!is_madvise) {
>>>   			if (__op->op == DRM_GPUVA_OP_UNMAP) {
>>>   				vma = gpuva_to_vma(op->base.unmap.va);
>>> -				XE_WARN_ON(!xe_vma_has_default_mem_attrs(vma));
>>> +				/*
>>> +				 * AUTORESET GC replaces the VMA without clearing
>>> +				 * attributes still used by referenced fault readers.
>>> +				 */
>>> +				XE_WARN_ON(!xe_vma_has_default_mem_attrs(vma) &&
>>> +					   !(vma->gpuva.flags & XE_VMA_MADV_AUTORESET));
>>>   				default_pat = vma->attr.default_pat_index;
>>>   				vma_flags = vma->gpuva.flags;
>>>   			}
>>> diff --git a/drivers/gpu/drm/xe/xe_vm.h b/drivers/gpu/drm/xe/xe_vm.h
>>> index 74140ef6cf21..1700c4a72fb8 100644
>>> --- a/drivers/gpu/drm/xe/xe_vm.h
>>> +++ b/drivers/gpu/drm/xe/xe_vm.h
>>> @@ -186,6 +186,8 @@ static inline bool xe_vma_is_userptr(struct xe_vma *vma)
>>>   
>>>   struct xe_vma *xe_vm_find_vma_by_addr(struct xe_vm *vm, u64 page_addr);
>>>   
>>> +struct xe_vma *xe_vm_get_vma_by_addr(struct xe_vm *vm, u64 page_addr);
>>> +
>>>   /**
>>>    * xe_vma_get() - Acquire a VMA reference
>>>    * @vma: VMA whose lifetime is already protected
>>> diff --git a/drivers/gpu/drm/xe/xe_vm_types.h b/drivers/gpu/drm/xe/xe_vm_types.h
>>> index 4df49b803d9e..cd7eddca3838 100644
>>> --- a/drivers/gpu/drm/xe/xe_vm_types.h
>>> +++ b/drivers/gpu/drm/xe/xe_vm_types.h
>>> @@ -183,7 +183,8 @@ struct xe_vma {
>>>   
>>>   	/**
>>>   	 * @attr: The attributes of vma which determines the migration policy
>>> -	 * and encoding of the PTEs for this vma.
>>> +	 * and encoding of the PTEs for this vma. GC replaces CPU address
>>> +	 * mirror VMAs rather than modifying attributes in place.
>>>   	 */
>>>   	struct xe_vma_mem_attr attr;
>>>   };
>>> @@ -240,8 +241,10 @@ struct xe_vm {
>>>   		struct {
>>>   			/**
>>>   			 * @svm.garbage_collector.lock: Ensures only one thread
>>> -			 * runs the garbage collector at a time. Locking order:
>>> -			 * inside vm->lock, outside range->lock and dma-resv.
>>> +			 * runs the garbage collector at a time. Also serializes
>>> +			 * fault VMA lookup and range insertion against GC.
>>> +			 * Locking order: inside vm->lock, outside range->lock,
>>> +			 * range_lock, mmap_lock and dma-resv.
>>>   			 */
>>>   			struct mutex lock;
>>>   			/**
>>> @@ -526,6 +529,8 @@ enum xe_vma_op_flags {
>>>   	XE_VMA_OP_PREV_COMMITTED	= BIT(1),
>>>   	/** @XE_VMA_OP_NEXT_COMMITTED: Next VMA operation committed */
>>>   	XE_VMA_OP_NEXT_COMMITTED	= BIT(2),
>>> +	/** @XE_VMA_OP_PREFETCH_VMA_REF: SVM prefetch holds a VMA reference */
>>> +	XE_VMA_OP_PREFETCH_VMA_REF	= BIT(3),
>>>   };
>>>   
>>>   /** enum xe_vma_subop - VMA sub-operation */
>>> -- 
>>> 2.43.0
>>>
