Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 028ED606A338
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V2uJ9L2w
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69B56112965;
	Wed, 16 Dec 2026 14:17:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3514B112965
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797430666; x=1828966666;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=538RXMKjiQLXqRNne1j/qv3MT4/oitj20w2fsN5cXEU=;
 b=V2uJ9L2w8V6JCDiIeCotgjdMB/QDw8+wUh/jK23IFdg+/sodh7UU0UFb
 jCs4QllCkSAuMVfaWAoceLySdpHZ9VyPGOF4kyV316zqLoofVcMSTksDA
 haVNFsI9vEqI66cTVKsTIN7u3E2B2EYjVMKO3fTIL3MT9AGZi2KiK+3lu
 YbUYvHl6zu1EAXPxU5RI5bjdHa+E2Ysux6+D9eOjmqhOBV0WGwq72U9li
 uTWL5twC3hCh/k8r+IK5EoQpm10NiqafqPLw6LPwmTVCHOp18Ksj2aSF5
 wnqlIDCfknBPqAAzRzPIPHSInRYMD52XUhyT3E9XnybvrEWtTKpJ5Qiym Q==;
X-CSE-ConnectionGUID: G17iH102QLS1l/2Qt937Ew==
X-CSE-MsgGUID: eT4C8DfnQgSF3LnfIJhsRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="154373"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="154373"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 06:17:45 -0800
X-CSE-ConnectionGUID: BdEXzZOiRpqBGpN9TNseSg==
X-CSE-MsgGUID: sdUS2e5qTm23FF93uzPkXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17304353"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 06:17:45 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:17:44 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 06:17:44 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.24) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:17:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kJoIjMgblDdfSvhiZyioBtrax2Uclp3j5WCEQhdnm+ZZEsjnYMeHEz8fTbjqnySXb7zJa7B33BjCfoTBQUYJjFKVLaGeM4CsV0GwIOQA9toEgzB/ar7yjvWEjzgfZEjd6Suy/pHin8hfFuypcdlpRia4tQCqwz1VRM5BTnrXYdY2ld2fbolkpnzCl6yganP4Jb2YHBelIZq23TQ4O0aWxX2MqWmFHdAxFfpjmyqJ5SnS5vMZC0lDETiBEotHqiBTrliOMdWV/BqajLXhejXuSpSUqKvmfiAd5FusJfZyje8lu4/Xh8rj4FpRqZHBjz5xhk0/kPpiow4NG4LcRq9feQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4ARoipQSLxnpuuSMYwmf0uL1SPEYFteNaG12x1qOZqk=;
 b=n8Dilww++UtEt2k8R0hY25TACR5DsOgY/6b4XLYk2IrYCZoSuwNSqq7HdgZfdUek9eJYeJ8bu4YNe7ZyElPwaJZI8oaDxPOV5Gyzf2A0JylBFCu0CQ7kt/54cjBnq3f1rvCgU6i7CycvX6Acg1v4EcfKPnaLJ8LD57UuFF6SwPIdZLT+i9k6SWmOC8BMvhbfphBZFzDRyq+5uzBe/FvV/C5olNm1wB282t3Nz0+IFWUti7bSHJtVT2G8KNMKV+mpP2gCxinmxYwV2hB/0vaUHrxqP0xH3Ji1++D/C/Es+XsUAWAcFXcfc/IxBlZe6skh3pNBpjZ/7ElGtXKJkcHWHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CYYPR11MB8307.namprd11.prod.outlook.com (2603:10b6:930:ba::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Wed, 16 Dec
 2026 14:17:41 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 14:17:41 +0000
Date: Wed, 16 Dec 2026 15:17:35 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Manish Honap <mhonap@nvidia.com>
CC: Alex Williamson <alex@shazbot.org>, "jgg@ziepe.ca" <jgg@ziepe.ca>, "Yishai
 Hadas" <yishaih@nvidia.com>, "sumit.semwal@linaro.org"
 <sumit.semwal@linaro.org>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "virtualization@lists.linux.dev" <virtualization@lists.linux.dev>,
 "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linaro-mm-sig@lists.linaro.org" <linaro-mm-sig@lists.linaro.org>,
 "linux-cxl@vger.kernel.org" <linux-cxl@vger.kernel.org>,
 "jonathan.cameron@oss.qualcomm.com" <jonathan.cameron@oss.qualcomm.com>,
 Richard Cheng <icheng@nvidia.com>
Subject: Re: [PATCH v3 7/9] vfio/pci: Take a list of excluded ranges in
 vfio_pci_core_do_io_rw()
Message-ID: <20261216141735.jufvbux645r6mabl@intel.com>
References: <20261213185557.4160807-1-mhonap@nvidia.com>
 <20261213185557.4160807-8-mhonap@nvidia.com>
 <20261215161313.007b7a64@shazbot.org>
 <IA1PR12MB9030FF846F62FB66B4F60D93BD5E2@IA1PR12MB9030.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <IA1PR12MB9030FF846F62FB66B4F60D93BD5E2@IA1PR12MB9030.namprd12.prod.outlook.com>
X-ClientProxiedBy: VI1PR07CA0148.eurprd07.prod.outlook.com
 (2603:10a6:802:16::35) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CYYPR11MB8307:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a57a45c-6269-4d73-cfa3-08df5b7f582a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|366016|23010399003|22082099003|18002099003|261021123027099003|10067099003|261102123227099003|261026121527099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: rs+tvasjV8e7EDztTwFfuQuPtNAyNryl9Bgd7SHNRFrNsUmU/FmtkZ4Wc/DYllKIdG8c61haf4GtQbljFFyo7xI9e7IE2usY2Nob7HjgRCazrU9WCX14aacTUEsEsXz/S+0TW+/NRjKgO+ljGwgcbiz/XteVxWy0kEx4uiLrqHN0CBiVVPaBTn4LrLov/p6ffLW3CWUL7phLib9HSGeDgPa22RKaKy9pw0TuR9z7fjWXvqAocRUL9Ru9Ldwpbi/4qj+DRfidL4Lb62zLedvakapBj/3I1OC9GV2VYtW+d1zEu3Qqk/6mgZBOpUBC+DO1a869PwyN5Kqpx/9b6TdyaOuUvTATzJvrIwAyig8De+8HEdl4GsVTm++YctcfuZ+wB93ESfX70/rf6YWFseW7SziHx/xz7xDdgK7Iumd1KMwF87yFli7mFADenbivjgmUtjGuA/cU+tbrN16Ka93790ry6kVBU0W3x1f60eQodNe0SCP3e6hBijq3p94FO8wlTmA6Mvb8aR98oHu+dMtu1rJb9HC/dDPUHTTcgYkqKeYBM07bNQZ1KknobDOSIry3A7Ya2DiPChqIVpewzYNAX0hZyuOsnJyCY8uMf8mmzp+tiJata22JVNHdkaXJTNsLQ/W+CecQ/N/h9t77ncgkMh7I6bDcGWX6fvXhe16WkYA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261021123027099003)(10067099003)(261102123227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VUF3cnZoMVpLWEo1azNVZUhSbVc2eE1iY0k2Qkwyck55VlZ2WjFUUTl6N1Rl?=
 =?utf-8?B?UkduRThSQWhWcFBsWTZhVmNtRWtqSGtCQ2JvTzlUTy9Pbm5zbVY1RHBPT1Fn?=
 =?utf-8?B?NUx6SDArM1VLMXdsWUV2NWNoZTFSSjZmR3I0bW9VN3RBRlB1NnFleUdjMkMw?=
 =?utf-8?B?WkdFTGR1UmVLNnB4d0Jla1NmV0wrT3JkUlUyUnVEKzZ0Sm1PRVpkVDUxb0Qz?=
 =?utf-8?B?WWNJQjIza2tmOG5EL0tZcGdHelVQVmJFeXlzZWxHNWhjdFVoZ3N2N21ITkE0?=
 =?utf-8?B?R2ltaFh0RWovVXR3N0dzQTdad2FhaGl0ajg4SEx1d3pQMm84cURTWCs0UVU3?=
 =?utf-8?B?YWN0ZktRYUtwejZxSXdNVC94SFR5dFdlcGNac0tvMGx4ZVFXNlN3K3lGMUg0?=
 =?utf-8?B?NUY2d0xtSHI3UCtxUlhNT0dHWFVqM3ZjcWF4QVZOTmUvVkh5Vko3QkZTZDZC?=
 =?utf-8?B?S3doQXdObC8xT2JGOUkxOUFIWE1TSTdHMVFCRWNLRmtOc1B4Rld1azhZT0E0?=
 =?utf-8?B?UDFCeHZvb1NGbm5vV3dxMlRPQ0ZxUC9XZnRDSEhKS3pQcTQ1aFdoSHFxc3VG?=
 =?utf-8?B?NFRjeTd1L2p1bWl6ckR6c2dJS3FjYXRnVWJYSE5IalpXYlNYYllOVnVreHN5?=
 =?utf-8?B?Vk9ob0ZsOU04bE4vNWVvTDZGNmVMSnIvOUtIQjBhSlRGejI2UnBsRWZ0TEFS?=
 =?utf-8?B?TUZOZVlVUjRJdTQyMnkrOFBBUlJSSzlqc2xPWTJrWDc5eWdvZFlGd2IzZkR1?=
 =?utf-8?B?MkdyYllvSlQ3Uzh4MGkvZ0xvWHZRZVNOVTJ2YWVxTTE3N0pPN1R0NVkrZ3lX?=
 =?utf-8?B?aENDZ2lxZGY1dkpKOFVZZE4xbjhWeVRWSEFmamtZWkhxSmZGSm1qcUw0eFdy?=
 =?utf-8?B?Sms5cUo1c3RXTytRYmFMVW85d3g3SStORWlLUlI3TDJvZmVIS04wTGJ4R0Rt?=
 =?utf-8?B?ZldhRk55R1NGeForTm5ybmY2Ull2dWlTaUM5T3dSN0pVNWw5RFRJdFU0MzFx?=
 =?utf-8?B?SUw4NlAvSkhPMUxuZ2l6dnovZWJweXpzVVZiRUpXeWJ3bTViNUhnZnNKRlg3?=
 =?utf-8?B?Rmx0dXJWMm1SQzFmc3VndUlWcXQ1T0hnSUdhcTBrZ0ZYMVRYdjJYbG5mUUEw?=
 =?utf-8?B?ckIvY2M3NlZVNjlHTTg2Nk5UWmRlY0N6UnZLMUk3NW5JMzRFQ0FZdE0zeFVS?=
 =?utf-8?B?Mms5ZnBGQlpGZWYvNlBmbEVtZ0ZNMWtrcytlTTQ2aGx0QnBtcndacmpELzNq?=
 =?utf-8?B?TGJYOTd1aU85SnJFeTcyRlpndFNaUEt0bEhmR2orZlpGZjQxZkhPTXZrZjFR?=
 =?utf-8?B?QmhKMHVOUnhjQ01nY3RyWHdpV01aTGNhYTRUMHFQR0xNWHg2Z3kwaEtIRkFB?=
 =?utf-8?B?UDVYYnNNa0JzWjJnMGdrb0dtOCtKU2dHTzRlakRhUjlpTndpK3g4UXdleXNo?=
 =?utf-8?B?OWdSbTZmY1B5Q1VRNjUvSTN6OVp5djhiMjZQYUh6OHVsMU1ab1ozYXRCUkM5?=
 =?utf-8?B?SWx3dllLLytuYUpIdVpEcWpHQVphZHg0UjUwS3R3aXNnZ0Eyc0NpaTY5cDVa?=
 =?utf-8?B?VDRWS0pYNmpTOFQ2WWRxcytUYzRWSGE0VnJmcDhWQzByamxKNVB3NTk0S21l?=
 =?utf-8?B?R292eU9qZGRmeXFkQStQQytCejdMczhKN3NiY3RuNnp1VDduMm1ZV3BxdTlO?=
 =?utf-8?B?cWlodnNEQml4UG50RVMvdGNjeE5oMFFweS9mdXFmeVZXWGxmU1FKV2laQnRl?=
 =?utf-8?B?VWV6Nm8vTURVdW9YdmFxdjhXd2Z4RFMrampTei9HY2JIbTZieTloeUdTaUEy?=
 =?utf-8?B?VmpWdEZtaU14QzJ2MlMwNk40QjVpeUZBQXROOGMvZ1AzaFNONXA0WGlRUFJ2?=
 =?utf-8?B?SENhaEFFYWRENlVsU3BoaTRRazIvOWVtRXdxamI5aytvcm1tTHhDK1JFUFBO?=
 =?utf-8?B?bkp3MnFraTRSLy8rR1RKdjdUUjlwM3pYZlhDSFJLTXM5cXpGYVhSVVkwRnJj?=
 =?utf-8?B?SnA4cUNEdXRMZGwwangxZGVBUmlVenAvZnQ3cHpxRndxM3VlU2pBZDRjT0RQ?=
 =?utf-8?B?WkNpbFhSSklJdlZzeFNtZXVhUWF2TThWblVNU3pIVXlJZnIwVE1HT0xwbUZ1?=
 =?utf-8?B?a1RZNmQxSmZGS1RXOVh3VWRrYmtWZjgrRG15NEZXWUU1am94T01TckdTSUU0?=
 =?utf-8?B?UXFWbCtzQi8rYVRSRWUxWFZzTENYL0FUbjI0bldmTGQzVTJGMlYvV0x0TGYr?=
 =?utf-8?B?YWw0V0JMWDNZMUFjdFhWVlkrQUU2MVlLYjAwc3lsK3N2eFB6SllZc1F3VW5X?=
 =?utf-8?B?NmJub2owb0lIa050aVBGK1Y0cTh4YnJzdW8yV0ZEYnlqeVVlcytxRld2LzZM?=
 =?utf-8?Q?+WPP68r7XUAQKdBU=3D?=
X-Exchange-RoutingPolicyChecked: LafoVflSe5cbYjL2oZSBfazJXGFaO3EQy+uJC4wAqaqcoovVuDAQkG8fZRW2u1EYBbkGqn+e/KFjP7j94prKGP3zepVzvGAegYOvZBItWlq3bdZJ4p2D4OKmWC/X8U38bFWh5qhKZNkhmKOixZs0lrcQ+9puXG/Esb5Y3u6j0LHgl19fKRDQcZuy1RKkRkyEBE/HF1SGGcyzPVWhJ5O5h+6RwOMub3DSLuZYMYTKbtDTOG+DTqcQ7+bpcYCMdT6Pd2Kxmk2/w7bJ2rF4AHZSAo6uJEcsZHKdv6d20rUXhe2I+lsFteQeWh978PwgmQPmBWfDmClEs1LIEUo2KA6kBg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a57a45c-6269-4d73-cfa3-08df5b7f582a
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:17:40.9685 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C6FlJ8diJ6SV7lm/+6RthGbI/dfTsIcAO+/RLhLOvRskC92oZhdYQQnansU00ngHKB9gwpacTp9F7KVMrtMaKz67/UcT7FHwGYqQqY+mgoc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8307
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Manish Honap <mhonap@nvidia.com> wrote on śro [2026-gru-16 03:16:37 +0000]:
> 
> 
> > -----Original Message-----
> > From: Alex Williamson <alex@shazbot.org>
> > Sent: Wednesday, December 16, 2026 4:43 AM
> > To: Manish Honap <mhonap@nvidia.com>
> > Cc: jgg@ziepe.ca; Yishai Hadas <yishaih@nvidia.com>;
> > piotr.piorkowski@intel.com; sumit.semwal@linaro.org; kvm@vger.kernel.org;
> > virtualization@lists.linux.dev; linux-media@vger.kernel.org; dri-
> > devel@lists.freedesktop.org; linaro-mm-sig@lists.linaro.org; linux-
> > cxl@vger.kernel.org; alex@shazbot.org;
> > jonathan.cameron@oss.qualcomm.com; Richard Cheng <icheng@nvidia.com>
> > Subject: Re: [PATCH v3 7/9] vfio/pci: Take a list of excluded ranges in
> > vfio_pci_core_do_io_rw()
> > 
> > External email: Use caution opening links or attachments
> > 
> > 
> > On Mon, 14 Dec 2026 00:25:55 +0530
> > <mhonap@nvidia.com> wrote:
> > 
> > > From: Manish Honap <mhonap@nvidia.com>
> > >
> > > vfio-cxl will exclude the HDM decoder registers of a CXL device from
> > > writes only, in a BAR that can also hold the MSI-X table.
> > >
> > > Take a list of struct vfio_pci_excluded_range, sorted by start, in
> > > place of the single range. Each entry says whether reads, writes or
> > > both are excluded. vfio_pci_bar_rw() passes a one-entry list built on
> > > the stack; VGA and nvgrace-gpu pass NULL.
> > 
> > Nit, we pushed the MSI-X branch into the non-ROM BAR branch of
> > vfio_pci_bar_rw(), which I would agree is not a functional change, but deserves
> > an acknowledgment in the commit log since it looks otherwise unrelated.
> > Maybe something like:
> > 
> >   With the single entry list on the stack in vfio_pci_bar_rw() the MSI-X
> >   exclusion range is pushed into the non-ROM branch to make it
> >   programmatically impossible to corrupt the list.  The MSI-X table is
> >   only valid within a non-ROM BAR anyway.
> > 
> > I can fold this on when applied, but I do want to give last call for review on this
> > series if Jonathan or Richard (or others) want to have a last opportunity to find
> > issues or toss in their R-b.  Thanks,
> > 
> > Alex
> > 
> > PS - Please Cc your maintainers and active reviewers when posting.
> 
> Sorry, seems like some issue in my posting script. I will make sure to correctly
> CC reviewers and maintainers from next time.
> 
> > 
> > >
> > > No functional change.
> > >
> > > Signed-off-by: Manish Honap <mhonap@nvidia.com>
> > > ---
> > >  drivers/vfio/pci/vfio_pci_rdwr.c | 85 ++++++++++++++++++++------------
> > >  include/linux/vfio_pci_core.h    | 11 ++++-
> > >  2 files changed, 64 insertions(+), 32 deletions(-)
> > >
> > > diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c
> > > b/drivers/vfio/pci/vfio_pci_rdwr.c
> > > index b5d54b818b29..ea014e981d1f 100644
> > > --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> > > +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> > > @@ -172,42 +172,61 @@ static ssize_t __vfio_pci_do_io_rw(struct
> > vfio_pci_core_device *vdev,
> > >       return done;
> > >  }
> > >
> > > +static int vfio_pci_fill_reads(char __user *buf, size_t len) {
> > > +     u8 val = 0xFF;
> > > +
> > > +     for (size_t i = 0; i < len; i++)
> > > +             if (copy_to_user(buf + i, &val, 1))
> > > +                     return -EFAULT;
> > > +
> > > +     return 0;
> > > +}
> > > +
> > >  /*
> > >   * Read or write from an __iomem region (MMIO or I/O port) with an
> > > optional
> > > - * excluded range which is inaccessible.  The excluded range drops
> > > writes and
> > > - * fills reads with -1.  This is intended for handling MSI-X vector
> > > tables and
> > > - * leftover space for ROM BARs.
> > > + * list of excluded ranges, sorted by start and not overlapping.  A
> > > + range
> > > + * excluded from the access drops writes and fills reads with -1.
> > > + This is
> > > + * intended for handling MSI-X vector tables and leftover space for ROM
> > BARs.
> > >   */
> > >  ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool
> > test_mem,
> > >                              void __iomem *io, char __user *buf,
> > >                              loff_t off, size_t count,
> > > -                            const struct range *excluded, bool iswrite,
> > > +                            struct list_head *excluded, bool iswrite,
> > >                              enum vfio_pci_io_width max_width)  {
> > > +     u32 flag = iswrite ? VFIO_PCI_EXCLUDE_WRITE :
> > VFIO_PCI_EXCLUDE_READ;
> > > +     struct vfio_pci_excluded_range *x;
> > >       u64 pos = off, end = off + count;
> > >       ssize_t ret;
> > >       size_t len;
> > >
> > > -     if (excluded && excluded->start < end && excluded->end >= pos) {
> > > -             if (pos < excluded->start) {
> > > -                     len = excluded->start - pos;
> > > -                     ret = __vfio_pci_do_io_rw(vdev, test_mem, io, buf, pos,
> > > -                                               len, iswrite, max_width);
> > > -                     if (ret < 0)
> > > -                             return ret;
> > > +     if (excluded) {
> > > +             list_for_each_entry(x, excluded, entry) {
> > > +                     if (!(x->flags & flag) || x->range.end < pos)
> > > +                             continue;
> > > +                     if (x->range.start >= end)
> > > +                             break;
> > > +
> > > +                     if (pos < x->range.start) {
> > > +                             len = x->range.start - pos;
> > > +                             ret = __vfio_pci_do_io_rw(vdev, test_mem, io,
> > > +                                                       buf + pos - off,
> > > +                                                       pos, len, iswrite,
> > > +                                                       max_width);
> > > +                             if (ret < 0)
> > > +                                     return ret;
> > > +                             pos += len;
> > > +                     }
> > > +
> > > +                     len = min(end, x->range.end + 1) - pos;
> > > +                     if (!iswrite) {
> > > +                             ret = vfio_pci_fill_reads(buf + pos - off, len);
> > > +                             if (ret)
> > > +                                     return ret;
> > > +                     }
> > >                       pos += len;
> > >               }
> > > -
> > > -             len = min(end, excluded->end + 1) - pos;
> > > -             if (!iswrite) {
> > > -                     u8 val = 0xFF;
> > > -                     size_t i;
> > > -
> > > -                     for (i = 0; i < len; i++)
> > > -                             if (copy_to_user(buf + pos - off + i, &val, 1))
> > > -                                     return -EFAULT;
> > > -             }
> > > -             pos += len;
> > >       }
> > >
> > >       if (pos < end) {
> > > @@ -227,7 +246,10 @@ ssize_t vfio_pci_bar_rw(struct
> > vfio_pci_core_device *vdev, char __user *buf,
> > >       struct pci_dev *pdev = vdev->pdev;
> > >       loff_t pos = *ppos & VFIO_PCI_OFFSET_MASK;
> > >       int bar = VFIO_PCI_OFFSET_TO_INDEX(*ppos);
> > > -     struct range x, *excluded = NULL;
> > > +     struct vfio_pci_excluded_range x = {
> > > +             .flags = VFIO_PCI_EXCLUDE_READ | VFIO_PCI_EXCLUDE_WRITE,
> > > +     };
> > > +     LIST_HEAD(excluded);
> > >       resource_size_t end;
> > >       void __iomem *io;
> > >       struct resource *res = &vdev->pdev->resource[bar]; @@ -263,8
> > > +285,8 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char
> > __user *buf,
> > >               if (!io)
> > >                       return -ENOMEM;
> > >               if (rom_start < end) {
> > > -                     x = DEFINE_RANGE(rom_start, end - 1);
> > > -                     excluded = &x;
> > > +                     x.range = DEFINE_RANGE(rom_start, end - 1);
> > > +                     list_add(&x.entry, &excluded);
> > >               }
> > >
> > >               /*
> > > @@ -282,16 +304,17 @@ ssize_t vfio_pci_bar_rw(struct
> > vfio_pci_core_device *vdev, char __user *buf,
> > >                       done = PTR_ERR(io);
> > >                       goto out;
> > >               }
> > > -     }
> > >
> > > -     if (bar == vdev->msix_bar) {
> > > -             x = DEFINE_RANGE(vdev->msix_offset,
> > > -                              vdev->msix_offset + vdev->msix_size - 1);
> > > -             excluded = &x;
> > > +             if (bar == vdev->msix_bar) {
> > > +                     x.range = DEFINE_RANGE(vdev->msix_offset,
> > > +                                            vdev->msix_offset +
> > > +                                            vdev->msix_size - 1);
> > > +                     list_add(&x.entry, &excluded);
> > > +             }
> > >       }
> > >
> > >       done = vfio_pci_core_do_io_rw(vdev, res->flags & IORESOURCE_MEM, io,
> > buf, pos,
> > > -                                   count, excluded, iswrite, max_width);
> > > +                                   count, &excluded, iswrite,
> > > + max_width);
> > >
> > >       if (done >= 0)
> > >               *ppos += done;
> > > diff --git a/include/linux/vfio_pci_core.h
> > > b/include/linux/vfio_pci_core.h index d311534b185d..c13d3e5ef6b1
> > > 100644
> > > --- a/include/linux/vfio_pci_core.h
> > > +++ b/include/linux/vfio_pci_core.h
> > > @@ -154,6 +154,15 @@ struct vfio_pci_core_device {
> > >       struct list_head        dmabufs;
> > >  };
> > >
> > > +#define VFIO_PCI_EXCLUDE_READ        BIT(0)
> > > +#define VFIO_PCI_EXCLUDE_WRITE       BIT(1)
> > > +
> > > +struct vfio_pci_excluded_range {
> > > +     struct list_head        entry;
> > > +     struct range            range;
> > > +     u32                     flags;
> > > +};
> > > +
> > >  enum vfio_pci_io_width {
> > >       VFIO_PCI_IO_WIDTH_1 = 1,
> > >       VFIO_PCI_IO_WIDTH_2 = 2,
> > > @@ -198,7 +207,7 @@ void vfio_pci_core_finish_enable(struct
> > > vfio_pci_core_device *vdev);  ssize_t vfio_pci_core_do_io_rw(struct
> > vfio_pci_core_device *vdev, bool test_mem,
> > >                              void __iomem *io, char __user *buf,
> > >                              loff_t off, size_t count,
> > > -                            const struct range *excluded, bool iswrite,
> > > +                            struct list_head *excluded, bool iswrite,
> > >                              enum vfio_pci_io_width max_width);  bool
> > > __vfio_pci_memory_enabled(struct vfio_pci_core_device *vdev);  bool
> > > vfio_pci_core_range_intersect_range(loff_t buf_start, size_t buf_cnt,
> 

With the commit message update Alex suggested:

Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
-- 
