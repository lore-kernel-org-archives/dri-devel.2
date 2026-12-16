Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D13606A327
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LObEKf/+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91073112915;
	Wed, 16 Dec 2026 14:00:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5BEB0112915
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797429625; x=1828965625;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=AziYZE3yo6g82o8NFZbmXId7tFf3B6mB93zzgPUo0Wc=;
 b=LObEKf/+XtPcC9x+JxNZZUe9Fzj5aL/F2J8NawL66xGG1jv8H0wybnHM
 CDoyk8/qf3HwkZbJUSd+evUhmLr3epTtfclK60ca5VIydfmrR9C2eeT2G
 +gyWK7T30/VU2t9ZhnfODeDP1wsuTFcV0zQgE5rTkuvxSrz+EjSKT8tnQ
 2rmHeK9pIxK6lbJbIteTmK1Db8DKiz5+Brbi7dTzEwR4YU61C3rJNLv0o
 l/WAuA7BaZmQsj+pZtzt+tjYokW/1ew834A2PB38LEX/vPvd1UJBgPsMm
 /JzKODgDQkf3mqfp8BL+pgNEF01tYGT/1pzPrMSrHgwe4Q1hzZXog4I/5 A==;
X-CSE-ConnectionGUID: DFHqqUNuRkGKnVfEz3jozg==
X-CSE-MsgGUID: odgDpYDVSdafjuXv3rSbcg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="720938"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="720938"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 06:00:25 -0800
X-CSE-ConnectionGUID: 5fXOl8z9SLqnRbfDndQmTQ==
X-CSE-MsgGUID: taO3qMNWTtezfAQ0wjte8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17853277"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 06:00:25 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:00:24 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 06:00:24 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.14) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:00:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V07zg92F8BeArJrlD2n8g77xWCcPG9p8CC5fRV2K4cSU8a7Ox7Xu8SsenZ4vrDEB0xLJcMFYucsqFsaLSLyEwD+EeMVv0pHFhOWzftTYuLS9XEb6Cv72w6f/DKoMSBtHfePICoZxzFg2QKaYbqnUImZo6my/dk59khuD6DUF/Awc57GF/wAvTX0xUuCNQ1vaKLhyGhuE3NFqzd+3aDKgRLExIvY8trPBnIPnnYDp6hDYwce/Y1XFS5ahND7qipCAShY6lXe4fl8z6DY3Z1FUYgHnPntQwbIO5dKr1/13kBmDUkYqpNMlJpsIKlAsy5HSiv/lh5oA7Ij+cBo6oPjO3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=asTygf6qbE3i3OltYbWrsVw+04OyjL6c25S3pmHCQbo=;
 b=Wgbc/e+aFgmh92DRS8AQmjmDj9MHogzxESS0IORHPxGmw3ArqzOM/JXFu/I9PSKOxkPpxUYiitYnVJ6/7lt8VUPEJtonNx3EsM9zZGopOenl/6PLzK26jcYXSLooOEgQZXpN/z2IkC0EH0jGhdA7eWGJBDKA/8C7vZkUX52yi0V3gbnHvF2JtXkNLCW3XYpT98eP/hZfp5mKq0Odqd0H6xCiTnYOsz9+kTPbvFNfJcATouNzTg63rvpoJC2qdMh9cgYGeYk1MVOc5Fkrv+Ay2vd8CfXjurX5jDVeLvJIlNwxYsickCs5o5NfQew5MJKLIDOd/IXV0bnVVwC6Slm+MA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by EAYPR11MB9969.namprd11.prod.outlook.com (2603:10b6:303:2d7::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 14:00:22 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 14:00:22 +0000
Date: Wed, 16 Dec 2026 15:00:17 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: <mhonap@nvidia.com>
CC: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v3 5/9] vfio/pci: Pass the excluded range of
 vfio_pci_core_do_io_rw() as a range
Message-ID: <20261216140017.wsv2gru2rqeunivm@intel.com>
References: <20261213185557.4160807-1-mhonap@nvidia.com>
 <20261213185557.4160807-6-mhonap@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261213185557.4160807-6-mhonap@nvidia.com>
X-ClientProxiedBy: VIVP296CA0086.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:35b::18) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|EAYPR11MB9969:EE_
X-MS-Office365-Filtering-Correlation-Id: 7869d185-30c8-48bd-1e7e-08df5b7ced3d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|23010399003|366016|4143699003|56012099006|11063799006|22082099003|18002099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: hJp0Pyt1ZYASIDFw8aHubO7OSb3rsVzHjFCdQOjCroqRZhpME1t7DSarY/ce8JapOxON01NSDmZQBKxaGy6bsgy/B8cdRZkPseIm/bH9+I1Zip4GubfqHLNT0cUsX8xXZcc1pLMOZfjlYh25tlK63IPG6ZTbGAF5Dcbn9BtncqccoxkhzI6Q366+7D1UnxTZ4iPZ4mid/KF3PK8wHuHUCFyoLGikEdtFbaQixhTR5BlQ+z8AQna5AtAFrILkeV0gkgnVjTTebD2E6iwn4YO0MydodqJosD8vWOxi/o7WwinDqMgIDSSGyOnjvKeTYl58z52NV5Uo0HGpLZxzCjmBdhA5E9uJXiA2VZrnxvsw57fuHO1gR8qLhYPdfERvqdrjE+Jmxpa/C/CP5GBP8cTI8XPezgAH7SRFVzNaAIBgKiEHVNbqs2k870LdPvdCfjVs6Bce97Flo0AsiuSKXw1H3ekGXWVstBCr39gqRLCAlQQoCTDzqDzMKZWBxbw1APVwHlyZvZwcO81h2n7Za+01pIIeJrxK+2BgNZxyNNxcEaO6FHGD8nUdBhxbUl3BNGSaRVRNFRZPdCrYcDCHaRYkaVjJzPszkd1phoYZ+IEl4Lwc8hr7zTzUizs3NOiVWPkHSWjR0nnRq372s0jhgCQgBtF+ziDE9fOUFPsqPcQhXQE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(4143699003)(56012099006)(11063799006)(22082099003)(18002099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YjFlczFHUWlCRmJPV3JvVUpyeGhIV0w1M3FJc2xRTks4VnYxczhNT0J0VjVK?=
 =?utf-8?B?MEtZMDl0Z1Z2VUtIOE1uTHNteDRFSUsrSnk2QXZPVUlyTkF4VXlHQWhibnlQ?=
 =?utf-8?B?VkhnWUtmaTRvRlVjUk5ZaDRlMXBZRTc1UWh1eTN1NjAyU2NmSW9PSGJTb2tJ?=
 =?utf-8?B?TXFjdmwvYS9UMDRQMkdDam5oMndGVjdXVldYbWcwUlZVcERDZDBLclNQNlhh?=
 =?utf-8?B?ek9wUmc4U21pOEl2Znc2UGFXcmNoQVlSK1gyTGdoS1ViOUNwWHBMNHpqTkQ0?=
 =?utf-8?B?QmUwekxkNDRUVG1zK0ZtVStOVGcranAyc2VpTk83TUdsM25XcUVGR0NNL3V1?=
 =?utf-8?B?QWVQWlprcFFmSXBUV21MNmswR3JzOE42M3RZYTV4UFYvZFNYbHhvZEFzVE9t?=
 =?utf-8?B?WXUyUklKOWdEa3lXNVZDUkt6cVdHdGtadCtuT1diYmV1cmh1WkJiOUVyeVNG?=
 =?utf-8?B?WHN5UVpnajdNR0o3OGh2U0h4ZE4vMkluUmVtV2NaaDFUYW1OUE5yZjVZNi9v?=
 =?utf-8?B?MjgySVBZRDBRcXZDRGtjYzgydEVEa3dHM1ZpMmZsbVcrY1BnR0tuc2ZLUnVy?=
 =?utf-8?B?VllmNlo0bnFWVm1wc3UzaCtrTC9rMWlqWU96bnV3d3FOem9GRWUzblphajdX?=
 =?utf-8?B?WnREYjJyOTlXUi9CN09vVWkrYTNIT3Y1YlZwUzhIK0Jyck05Y2U1L0dDaVdN?=
 =?utf-8?B?K0RBWm9MNmpWb2gwRGZBQlFOMGNsN2g0MUFidExSYmFxbDkvaXl5cnpFN2lE?=
 =?utf-8?B?bHJwNVVTRWNtK3N1WXI1NDRUQkNRNysyTjcrVUpaelBSNFFFTW5STUwveXBH?=
 =?utf-8?B?Q2VPQm5uOFBmOHJudlI5dGw5dGYyQXJkM3hJUkxYWkgzS2t0NXpDdkVEZS8w?=
 =?utf-8?B?UXhKWGgvT0t1bC9GSU9TUkhZbWJsYWJDNW5tSzN6clJvd0VCV0FPc0FLUFVH?=
 =?utf-8?B?dEtsRzVPbWtqV0tILzQzQ05FYTF4emNodGd2VUs4azlLRDRoQU5aL2orc0lq?=
 =?utf-8?B?NmM5WWpIcEp2bDhCSXk0L3E5dHVXUmlxR1FlRXpmQnJPNDhUM09KNUg5SnM4?=
 =?utf-8?B?ZWY2K2VKVklXR2R4enBhRGNxYWZKVDlodVZzUGJEejZZWElUSWVvUURhWUwz?=
 =?utf-8?B?MGZqWndMeWRvajBIRFdWVXVvb1BtUjZzQ2NGYUtRRDlmSEVOdXFhU0R2bE40?=
 =?utf-8?B?TWhabzlidng0S1FHNmROclFTZDhsUUdnUkNoRHRLWXZsNGVjWDZTTTRIa2gr?=
 =?utf-8?B?Um5nZUJtZUppNkdrUTJvUmhaNnM5SnhQLzYydmdFLzlhb1VsUVIyMEVMNUx5?=
 =?utf-8?B?OG5pWExvNmt1eW1BbWM4VE5QNUx5by9QV294U0VSR1V4MGxxOC84TzdKRmhB?=
 =?utf-8?B?cGFpOW9BK1EyS0JhRzhvUTIyWGJoVjVaanVzQ3lOdWdQVGF5NHdTWGUzY0xa?=
 =?utf-8?B?WFRZQTBReW9Yd2JmWWJOVFo5SW5YWXFhSFB6RnBwQ1QvWkgrNE45YzJiNWpl?=
 =?utf-8?B?VDIzMFI3U0RDQ1hGbnU5eFEreFV6emluUVFDcmdaSDZWQXEzV3F6dk1MZDJK?=
 =?utf-8?B?dldoRTNZZEh4Y2M0anV1ZUZRZEJlSStpdTJOSVRtSnRBMGZ2RnRvQnRBVHFV?=
 =?utf-8?B?ZVJpcTQ2ZzFWOTVMYmVhbWsyeDdweUVwOE1pemhzMU1MNEEwclJQK0w5YXB0?=
 =?utf-8?B?QTVEQTU2aTV1M1VuMEEyMG01RDFxYlN6OXJ6WmRkZ3ZMVnpoU2M0WncwQUVN?=
 =?utf-8?B?aThZUkJ3dmhBekxDd3BFRjZ1eE5zbmUxQlZGM21nNE5TK0ZkVVliRTlEU0FV?=
 =?utf-8?B?cys3Uk5YTXFFRE96QlZJc3Q2NUNWMnJHNTVYRnVlWWpDamFwdTFIRmxiTVBR?=
 =?utf-8?B?ZTlERWxHclRSTE13bWR1RW1NMmpheE5mWkhSWU9NaHBoVFp0K3FGb1RxMXYy?=
 =?utf-8?B?Y3VOZmdiV1BrQXdLV3BzN1MvQ0Q0UGRlWUtJNUpyTytFcEEwVWxBclh3NDkr?=
 =?utf-8?B?T05JOXRwT2Z4R2F1RElXYWJHQTZpTTdKU3dmS0RXblAvRWZraFFlZFlkaE5V?=
 =?utf-8?B?ZGdUWTVNWVpjOUJQcjN4S3J1bXFDUnZQekFCMlJwSVlYeUtwY1hqOXNuN2xy?=
 =?utf-8?B?Zmd6Sk1JOVRzTXRmUmFSUHFoK3liSjZyR2xyR2MyYm96QnFHNzdQQndwTSt5?=
 =?utf-8?B?S3hFVUZ6QWFMcit2L3BOaHpqOHovUXdsUnRWUThtTmlmUEthM2RDYW5Ic1VX?=
 =?utf-8?B?cGJobnErTHBNcDlEdzM4SXpTSk9FckhxN1ppUmlJc2VSams3ZVNWY3JlaEZK?=
 =?utf-8?B?OXBod2wvK2hRSUxUdklUUTR6QzB3RVJMN3pYdy8zb0FGVnVMLzY2OC9Ma3Fs?=
 =?utf-8?Q?DWtuvb2mtGkyE1qA=3D?=
X-Exchange-RoutingPolicyChecked: jS6cr01XYImH3hRSlr6eK53huxpq3vDI6m58O46ntImQYj9L7auIS2KKLdd8ITtUCw/TJ1xOftifQNUlU2Wdg2Y5AN/u5AC+PwpTv98x76T1UqfPnL9z1Clq1uYuiiHVPcif4g1Wq9sn49W3MuWQc5CcJmHH+v/6W7rr2OJYbz/9tl8rDFnlz9Yh53XDfPOF/mBz2HgQ7SQF5oWLchggPshUSpjAeV4dy77/RQPxMX8sCqAVYsuomXINXDg634HYb17WijCWluTM18Xai1uTsF7ofEif8ZvDyAhLh1WuE4KykHpdwXSYYJzS0goa29hBk0ZpgMGZJHJtT/FNG6m61g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7869d185-30c8-48bd-1e7e-08df5b7ced3d
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:00:22.5912 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qyZj09m6JIex5YanoSTkx5rNBYzcIVEmLr5QUiEAE4HTnGqtNKffcf5ms32yyjPIt+ZP0/a26o4jHlxu8g1IzZpYTs52R714KE7p/K4xCwo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR11MB9969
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

mhonap@nvidia.com <mhonap@nvidia.com> wrote on pon [2026-gru-14 00:25:53 +0530]:
> From: Manish Honap <mhonap@nvidia.com>
> 
> A BAR of a CXL device can hold the HDM decoder registers as well as
> the MSI-X table, so vfio_pci_core_do_io_rw() will need more than one
> excluded range. Replace x_start and x_end with a pointer to a struct
> range. A caller that does not exclude a range passes NULL.
> 
> No functional change.
> 
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/nvgrace-gpu/main.c |  4 ++--
>  drivers/vfio/pci/vfio_pci_rdwr.c    | 34 ++++++++++++++++++-----------
>  include/linux/vfio_pci_core.h       |  5 +++--
>  3 files changed, 26 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/vfio/pci/nvgrace-gpu/main.c b/drivers/vfio/pci/nvgrace-gpu/main.c
> index 994ff2227bb9..f75d073d740b 100644
> --- a/drivers/vfio/pci/nvgrace-gpu/main.c
> +++ b/drivers/vfio/pci/nvgrace-gpu/main.c
> @@ -787,7 +787,7 @@ nvgrace_gpu_map_and_read(struct nvgrace_gpu_pci_core_device *nvdev,
>  		ret = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
>  					     nvdev->resmem.ioaddr,
>  					     buf, offset, mem_count,
> -					     0, 0, false, VFIO_PCI_IO_WIDTH_8);
> +					     NULL, false, VFIO_PCI_IO_WIDTH_8);
>  	}
>  
>  	return ret < 0 ? ret : 0;
> @@ -925,7 +925,7 @@ nvgrace_gpu_map_and_write(struct nvgrace_gpu_pci_core_device *nvdev,
>  		ret = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
>  					     nvdev->resmem.ioaddr,
>  					     (char __user *)buf, pos, mem_count,
> -					     0, 0, true, VFIO_PCI_IO_WIDTH_8);
> +					     NULL, true, VFIO_PCI_IO_WIDTH_8);
>  	}
>  
>  	return ret < 0 ? ret : 0;
> diff --git a/drivers/vfio/pci/vfio_pci_rdwr.c b/drivers/vfio/pci/vfio_pci_rdwr.c
> index 5cd033b78093..36ad643f7196 100644
> --- a/drivers/vfio/pci/vfio_pci_rdwr.c
> +++ b/drivers/vfio/pci/vfio_pci_rdwr.c
> @@ -127,17 +127,19 @@ VFIO_IORDWR(32)
>  VFIO_IORDWR(64)
>  
>  /*
> - * Read or write from an __iomem region (MMIO or I/O port) with an excluded
> - * range which is inaccessible.  The excluded range drops writes and fills
> - * reads with -1.  This is intended for handling MSI-X vector tables and
> + * Read or write from an __iomem region (MMIO or I/O port) with an optional
> + * excluded range which is inaccessible.  The excluded range drops writes and
> + * fills reads with -1.  This is intended for handling MSI-X vector tables and
>   * leftover space for ROM BARs.
>   */
>  ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
>  			       void __iomem *io, char __user *buf,
> -			       loff_t off, size_t count, size_t x_start,
> -			       size_t x_end, bool iswrite,
> +			       loff_t off, size_t count,
> +			       const struct range *excluded, bool iswrite,
>  			       enum vfio_pci_io_width max_width)
>  {
> +	u64 x_start = excluded ? excluded->start : 0;
> +	u64 x_end = excluded ? excluded->end + 1 : 0;
>  	ssize_t done = 0;
>  	int ret;
>  
> @@ -204,7 +206,7 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  	struct pci_dev *pdev = vdev->pdev;
>  	loff_t pos = *ppos & VFIO_PCI_OFFSET_MASK;
>  	int bar = VFIO_PCI_OFFSET_TO_INDEX(*ppos);
> -	size_t x_start = 0, x_end = 0;
> +	struct range x, *excluded = NULL;
>  	resource_size_t end;
>  	void __iomem *io;
>  	struct resource *res = &vdev->pdev->resource[bar];
> @@ -224,20 +226,25 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  	count = min(count, (size_t)(end - pos));
>  
>  	if (bar == PCI_ROM_RESOURCE) {
> +		size_t rom_start;
> +
>  		/*
>  		 * The ROM can fill less space than the BAR, so we start the
>  		 * excluded range at the end of the actual ROM.  This makes
>  		 * filling large ROM BARs much faster.
>  		 */
>  		if (pci_resource_start(pdev, bar)) {
> -			io = pci_map_rom(pdev, &x_start);
> +			io = pci_map_rom(pdev, &rom_start);
>  		} else {
>  			io = ioremap(pdev->rom, pdev->romlen);
> -			x_start = pdev->romlen;
> +			rom_start = pdev->romlen;
>  		}
>  		if (!io)
>  			return -ENOMEM;
> -		x_end = end;
> +		if (rom_start < end) {
> +			x = DEFINE_RANGE(rom_start, end - 1);
> +			excluded = &x;
> +		}
>  
>  		/*
>  		 * Certain devices (e.g. Intel X710) don't support qword
> @@ -257,12 +264,13 @@ ssize_t vfio_pci_bar_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  	}
>  
>  	if (bar == vdev->msix_bar) {
> -		x_start = vdev->msix_offset;
> -		x_end = vdev->msix_offset + vdev->msix_size;
> +		x = DEFINE_RANGE(vdev->msix_offset,
> +				 vdev->msix_offset + vdev->msix_size - 1);
> +		excluded = &x;
>  	}
>  
>  	done = vfio_pci_core_do_io_rw(vdev, res->flags & IORESOURCE_MEM, io, buf, pos,
> -				      count, x_start, x_end, iswrite, max_width);
> +				      count, excluded, iswrite, max_width);
>  
>  	if (done >= 0)
>  		*ppos += done;
> @@ -336,7 +344,7 @@ ssize_t vfio_pci_vga_rw(struct vfio_pci_core_device *vdev, char __user *buf,
>  	 * to the memory enable bit in the command register.
>  	 */
>  	done = vfio_pci_core_do_io_rw(vdev, false, iomem, buf, off, count,
> -				      0, 0, iswrite, VFIO_PCI_IO_WIDTH_4);
> +				      NULL, iswrite, VFIO_PCI_IO_WIDTH_4);
>  
>  	vga_put(vdev->pdev, rsrc);
>  
> diff --git a/include/linux/vfio_pci_core.h b/include/linux/vfio_pci_core.h
> index 2f3fa2787737..d311534b185d 100644
> --- a/include/linux/vfio_pci_core.h
> +++ b/include/linux/vfio_pci_core.h
> @@ -18,6 +18,7 @@
>  #include <linux/uuid.h>
>  #include <linux/notifier.h>
>  #include <linux/pm.h>
> +#include <linux/range.h>
>  
>  #ifndef VFIO_PCI_CORE_H
>  #define VFIO_PCI_CORE_H
> @@ -196,8 +197,8 @@ void vfio_pci_core_disable(struct vfio_pci_core_device *vdev);
>  void vfio_pci_core_finish_enable(struct vfio_pci_core_device *vdev);
>  ssize_t vfio_pci_core_do_io_rw(struct vfio_pci_core_device *vdev, bool test_mem,
>  			       void __iomem *io, char __user *buf,
> -			       loff_t off, size_t count, size_t x_start,
> -			       size_t x_end, bool iswrite,
> +			       loff_t off, size_t count,
> +			       const struct range *excluded, bool iswrite,
>  			       enum vfio_pci_io_width max_width);
>  bool __vfio_pci_memory_enabled(struct vfio_pci_core_device *vdev);
>  bool vfio_pci_core_range_intersect_range(loff_t buf_start, size_t buf_cnt,

LGTM:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>



> -- 
> 2.53.0
> 

-- 
