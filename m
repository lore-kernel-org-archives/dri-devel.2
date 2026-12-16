Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5297606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n+ZarWuV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3651610E97F;
	Wed, 16 Dec 2026 12:51:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7221910E97F
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 12:51:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797425492; x=1828961492;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=SvH0BTvVGRXl1rRb8Q6C/oio28hEbB8AXkCK7+Or/tY=;
 b=n+ZarWuVjMf5DA9qQHuUjXwSrby2kdYVMNvbtn2FLXzfa0m1xUX633cb
 Zk2W6N0SekVbfXQs7sY4op3d9xWgrK19lMPFZQqQ8vvF6cXbTtiW4Ao5i
 Waw8ZgoqGdbFPUnd46TeXpE0+ZsMlSNEMf8n2msVeI077Q2bReOlp3ufp
 Y+3ruouPYmsRNsxZDLifMNPBczuKJlNpJlFvmeOb8uioYtIsr31jj7w+7
 YTq1wZnK5vxO19TXhI36Pz20HupL1w+6ZLbZbqv78r6BqbTJIwJYsPjAo
 y8/NcgqiUYXQU1kd5x0+8iT3SFC7dOZZ1wyerrN4tS7Ulftu7jmcS1n4C w==;
X-CSE-ConnectionGUID: HIhiU3hxSyiY3GfBpVkxlw==
X-CSE-MsgGUID: cxSO+Z1FTfWg6dzuNZ5KbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="1274058"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1274058"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:51:32 -0800
X-CSE-ConnectionGUID: ChIIU3rVRBueAb46c4cMYQ==
X-CSE-MsgGUID: 7duqFVCbTQyeh8sYG6DcFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17579844"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 04:51:31 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:51:30 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 04:51:30 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.63) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 04:51:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JN8KtJEIGksquBVwB2kRr9E0oJ8e3MfoSD+feHO2eofeg9LvBDeUBYZYkt/gBEc2M3Rb18V4XfYnx3t2NKr4gq2tFz2z0nhjG0UddHfV5JETpVse17jNuxmuSiJ1PfgMEAEwe0mYzswTptBHJrr9lqGwA19k7VQr23FZzh73Kx5iEeYkRlx6F1ck7DnYE6QAJL6FjI5ANxbV7OgbZSL69yeitBLcteGdcN33AH6Tjrzl9GZbhwOPexsugCPC0GLHz652ifNFguqplwffrijh/ceviBaH+l7luz1fMUnOmtZq+vBMW7AixvgoJthe03915Li6rAzO7dsRUDji9vu2jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OZTPWWrP71mn7WHGwebGHtyrxC4DKLMgq/TiWX60ZIg=;
 b=if2QocRdqGH2UIjt1MEqWXqNN2Ss1aY4NxeWPIHZNIsKEc0u0KjpAYmzAjIOQVEV0DUIyAVtAwmgMDDTpqMDibi90Pqytfp9qEYknJOfVCISoyr+NJNelWLFfzfudn61yWjAwGm2TTO6i7IMhnfZA1omJVviSgQ2KXYwOxeR74J3HatOXxK+nmhGg9ssUCBBK6cUBOrniOTRoxHwtgUOE+Qr/cIUN0POBMr5ytJzbZpZ5RjiwK1Xqe0wWfi2baiyxPKQ48gRNmkoPI02yuBbkVnWEUy8e+hI4OLjUn0rO19Z+sS9mh2tSB8e/vzRbwtyxz9AUvTwPCuTZ2XMovE4KQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DSWPR11MB9713.namprd11.prod.outlook.com (2603:10b6:8:356::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 12:51:27 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 12:51:27 +0000
Date: Wed, 16 Dec 2026 13:51:23 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: <mhonap@nvidia.com>
CC: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v3 0/9] vfio/pci: Per-BAR excluded ranges
Message-ID: <20261216125123.zavmympscvn6slm6@intel.com>
References: <20261213185557.4160807-1-mhonap@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213185557.4160807-1-mhonap@nvidia.com>
X-ClientProxiedBy: DU2PR04CA0350.eurprd04.prod.outlook.com
 (2603:10a6:10:2b4::22) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DSWPR11MB9713:EE_
X-MS-Office365-Filtering-Correlation-Id: 6952c852-0859-481e-be2b-08df5b734c8f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|1800799024|23010399003|376014|366016|18002099003|22082099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261102130727099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: OVEKnG/GJ14FAn7dBfnx0kEyxNhjgtA5fLgegTkDytNNr1B3UG8yggADscPyTAc7gd0CoJFUDK+6y3LNMjpcnpOLZaCVeVRnjmMcK1iYnO1oZ3iwRpMuvBbbUH1/NACjI93cqXGGwSbQo13PBr+6M+2jvxpLX+gQ3q1rohFNkpGrXJM/dDcdWCyQHWGwxOfVYkODSugFrTznQA9Zd/cq+AA055qBLCVBdsh+rtOD//3dwsZI64Pw42MP3ryo6YLOFtppABfK8hZcdCII6wwpDYeisXDih/+12I8zHNkEDShmXmXrhVqzMbh8sWpfveVXoiB9eTDJUHyEtXEz2P2QkNQGut0zkWYn9aOFYvAvwpd5ruaoM2nd4PGn49/7uc7611QWTP9dk0x3s6SPvKbkfTdyIAWvcwWZH35I72DEvXH2ijOlzgbUmYywCrF6jq1667B7hnoGBdzetvs4OH8ZVnLCSMOLQR29hJejO6zCuIyd8iw2mHlqBEEF2AUaSFGom3cOJqNDWeL52Yt9Yfcboqq00T8dH+SvfDUqk/YAyNC4YCMaKC7p6+KKMAkgsSWT+Oz7QwjelQjSw4LxV7FuRuFeqUaKppD/lynY6D0FCQ/VZfn0/XeLAJC+HiYaCkgS
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102130727099003)(261009223027099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L1dvN0RyT2VSZDBTSnZMdFVDckswR2xsS0FhRklhN1hYUlN6Q3NpeGgzbTkx?=
 =?utf-8?B?TXRjalNKdFdCbkgzSE43azFpU2p1aGdyNVI1bytUSGJCSmF1MTh4TzN4aTNv?=
 =?utf-8?B?NzhRYitVdnlrT01HUStSMDVMd21pdEtsa3dDZC9HS0pJVjduNm51L1JTSldy?=
 =?utf-8?B?MEtPeDZ2ZXVwU3NXTTFWYmNBS0JQclVTbEJOZHpHQnJGOUw5b0Jrd2pqMDZ6?=
 =?utf-8?B?NFZBeGxsWmtvYk9DbjVMVC9jSXRqWEpvUkFDejBoQkRUdmpkMTBjd08xd2xx?=
 =?utf-8?B?b3dkTkRTeGdXUmNHbXBjZXp4ekdMbUFqb09KWlI1dmhrQ24xV0dhVDBPbDRD?=
 =?utf-8?B?YXN2bWdwMk5JUkYxVlkzMHBLODJiK1EwU0h0dzRBL2tMRjcwNkVDVFdFenUr?=
 =?utf-8?B?M1ltOEoycm1hTDlXR0p3Y29KU2g2eGN4VlEvRWYwUHB5cmwrL29vcFM3RjVH?=
 =?utf-8?B?SnRrMDRwTFFVazVXV0xHR1RpZU1ETzIvVFlFTXJyamlyTGIyRXAzRzNNRmcx?=
 =?utf-8?B?MUJMcEVFeW0zTzdRV2k3UmVlQ28vTTVMc0dWZ2RFb2h2Y3ZIQ3ZXOHVubnEz?=
 =?utf-8?B?dEtUcS9ZY1dvRmI4NGNJRWRQUGdZbE8zbHZyamJTajF5M25iOGUzSTVGc2JU?=
 =?utf-8?B?QmttdVV6YW9xN0RBT25OMVVqdC9ITEkwTW5lU3FwcmZYRi8yMXFzeWdNTFlz?=
 =?utf-8?B?WGhoZDV0V21rQWEzTVI4cGhER3FUZ2dWVW1iUzZTdjBKc2ovWW8vRXFMYzgz?=
 =?utf-8?B?dGlPWGQxSG1oMDBoeVlKYk5Fa0RlK1IyS0Z6YXJid01CaDlMdzZ5Zzh6aWpY?=
 =?utf-8?B?d09zMjRHSGxqSkdicmh2TmJiUkFVeG5TUjFnNitZZTZYY2xNT3phQytCamcw?=
 =?utf-8?B?cWJOdzBtalNYdWFCdTRDcDhmVzB1R01rZ3lyUDU1Y2lXbTNXRjdkd0c2dnJO?=
 =?utf-8?B?US9EVWtIU0xjRkl3b0dzM0IyazVaN25Vcjh6WmxrdFpKekllWUVrWHozQUty?=
 =?utf-8?B?eVlKSXJSMDhpNlQ0c3VITzREVVE2TUFYSVBqWGcrd1pCNGg0cFhlaytpb0cw?=
 =?utf-8?B?TGMwb3ZqWUR0STRoQ1NhNUJBZ0FOcmttckdsQWxxY29uYXpuMWRCYW9KVnZE?=
 =?utf-8?B?YzV2TUFOMmhDUjlRQVdlbG9NSWY5djl6MHpFWW8vb0FsaUs0djFkWGZWYU1K?=
 =?utf-8?B?UFBKNWVuYm9PZVZDR3lMQWJBblFObXRpMzI3bk9BWThuMHVWRkwyWUtkbEZW?=
 =?utf-8?B?bVV0b1VDZ1F4OGx5cFF3eTlIZDdaL0t2aW55Ulk0alBFSVhLeVZEUGtpSjJh?=
 =?utf-8?B?QU8rTldCeGgyd29rM2VNSjMxTUJSTlFPcmRWVndhQVpvc1NzWnd3alc1Lzds?=
 =?utf-8?B?R01uTWt0eUkva3MrR0tmMjdsYU5yVWRPWXd1RzdNV3ZRQmI4UjFtRU5DTjBW?=
 =?utf-8?B?ZEcwY0hiT25uOVNOWDNmM3A3YnBFK0xqNHByWUlhM0x2a1ZjV244UnQzRkM5?=
 =?utf-8?B?dE9IQVI3M1dMcDc1MzZyQ1lUb1FOTkVsZ0VSKytIL29GTkpONkxNckFqSzBn?=
 =?utf-8?B?NUZUUVdoU1hlL3JLUkYzZ0hDclF3QlQ3cVNEeVFCZ0NTK29ISmwrOXlKenph?=
 =?utf-8?B?YTA2VTRtNGt1Y2tWQk1nSFFpYmt0WktZd3VQZTdsdGhTY0NJbUVpalZCY3JC?=
 =?utf-8?B?WUVTditRRk9NbTlXYnpKdzdYZjFMcWdwWTJrWW5jWkllSzZ2RkpCdEpJeC8v?=
 =?utf-8?B?L0tIa3QvL0JLc2p2ajRiRTg5TFp3ZjY3UUtnS3Q4K2duRDJNNmZKeEtoWmhI?=
 =?utf-8?B?OSsxTzJNRVNhYjA3SmU4NGU2VnFvNzJGR0dFUVJBSllocytKQkNXeVZZck1U?=
 =?utf-8?B?a1dXS2ZMdGl1Q05uaFVhcmtlVDJBbzN1bTZsNlFOMTlLTjdsT21PNy9BQVJo?=
 =?utf-8?B?S1h4bUEvVkVnU0RDOWVuVVFjelg3dFlDeCsva1k5MlFUL3c4T2IyYnpyMWZN?=
 =?utf-8?B?cGFWcFlMa1dIU2VIR0xjRjFoUnVlRnlUakgvV2FFMDVHbkI3RDZnVjl6NEhC?=
 =?utf-8?B?dWY2NmhJZUovQkN3TC9CWUx5VlF3eEhyWXRLblROdGNkd21hTG9rSzBTWUFk?=
 =?utf-8?B?dllmZEg0TXZhV2FDVFVncVJpMzZacStyNlVVSHhTVW80NHp3L3JyeEJBOG0x?=
 =?utf-8?B?Ukl5M0syWmlWY1Z0dWtvZTM4Tmd3Q0NzeXR2RkNudUtsS1o0RUExQWVtTkZW?=
 =?utf-8?B?MWtDZjNWcklwenEyRXQrS3ZoQ2R4N1krOUYvTFpsYXlhWWVFLzNGUGFyNmVS?=
 =?utf-8?B?TVFMTmhyTnlqVWsrOW4wQThvdjRLT3V3T1g4VlRSaU13UFJ4UGpIUTZmSjNs?=
 =?utf-8?Q?T7ohRa798izN/Zfs=3D?=
X-Exchange-RoutingPolicyChecked: mBNiySOPrn8LgTKps/OENsZ0iAeyqpcqwCm9naKc4TJltzZCgmQRbYadNV34bHBVN1rjFeqLRrF4qFOO9Xo/SpnaGLQGmKaL9Iv/bsto3JXvaTej66cKQzt97vOrE5JDB1iKfj+b/MaTfwZT+I7QBVk+9EdHff9lP82zYldPn4RKlR5MxBi5xvMtCUoWRVvN7HGAIp1D3C+7I12b6p4TKdk7DVUrh1jlXTjVogI6KNhnEWYmb6woXMNWCRm5nQxs4XBg4xK5RNvTKqdQmvskquOU2mEDN1/p88L3cBs3Kd1G6Z3FOIiTCvxfsjqtxFMEkS37YK4jbd3h0UW90/SeUg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6952c852-0859-481e-be2b-08df5b734c8f
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:51:27.5365 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CHvvQ837+b1hUzRKTA/4amA1G8of1CEnVV78XFJTSvLjkWiOlt3XNoar4e3FqIuj1kHtrEbemwPH05XLmEPgsi93oqVMMTeAlDWw/glIgb8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR11MB9713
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mhonap@nvidia.com <mhonap@nvidia.com> wrote on pon [2026-gru-14 00:25:48 +0530]:
> From: Manish Honap <mhonap@nvidia.com>
> 
> vfio-pci does not let the user access one range of a BAR, the MSI-X
> table. vfio-cxl needs the same for the HDM decoder registers of a CXL
> device, and Piotr's xe RFC [1] for ranges of an xe BAR. Alex asked for
> one generic interface [2]. This series adds it, with the MSI-X table as
> its first user.

Thanks for splitting this out. It works as a base for xe, and I'm
moving my xe changes on top of it.

> 
> Patches 1 and 2 release what vfio_pci_core_init_dev() set up on two
> error paths, which patch 8 needs. Patches 3 and 4 fix the two bugs
> Sashiko found in v1.
> 
> Patches 5 to 7 turn the excluded window of vfio_pci_core_do_io_rw()
> into a sorted list of ranges, each excluded from read, write or both.
> No functional change.
> 
> Patch 8 adds a list for each standard BAR, fixed while the device is
> registered, and puts the MSI-X table on it. The table location is read
> once, at init, instead of at each open.
> 
> Patch 9 refuses ioeventfds over write-excluded ranges, in place of the
> MSI-X test.
> 
> The vfio-cxl series adds the HDM decoder registers, and the mmap and
> dma-buf exclusion with them.
> 

For xe, the read/write trap alone isn't enough, since QEMU mmaps the
BAR and the guest then never goes through vfio_pci_bar_rw().

I have patches on top of this series that:
 - add a VFIO_PCI_EXCLUDE_MMAP flag: the pages holding such a range are
   left out of the sparse mmap capability, and an mmap or dma-buf
   covering them is refused,
 - export vfio_pci_core_add_excluded_range(),
 - use it in xe-vfio-pci.

A separate flag keeps the MSI-X table mmappable as it is today, while
xe can use READ | WRITE | MMAP, and vfio-cxl e.g. WRITE | MMAP.

I'll post them once this series is in, unless you'd rather carry the
mmap/dma-buf part in vfio-cxl. In that case, let's agree on the flag,
so both users can share it.

Thanks
Piotr

> Changes since v2 [3]:
> - 1/9, 2/9:
>   - Fixes tags dropped
>   - Reviewed-by added; the messages name the later users of the error
>     paths (Yishai, Jonathan).
> - 3/9:
>   - simpler fix (Alex).
> - 4/9:
>   - The message gives the alignment rule of vfio_pci_core_do_io_rw()
>     and the one-dword limit of an I/O Request (Richard).
> - 7/9:
>   - size_t loop variable
>   - the loop runs under a NULL check of the list instead of after an
>     early return (Jonathan)
>   - the MSI-X block moves into the non-ROM branch, so patch 8 only
>     replaces it (Alex).
> - 8/9:
>   - the message says why the ROM BAR keeps its list on the stack
>   - kernel-doc wording
>   - the registration helpers instead of refcount_read()
>   - u8 bar
>   - a comment on the clip of the table (Alex, Sashiko)
>   - the insertion point in its own variable
>   - the message says that a config read returning all ones also fails
>     the init (Richard).
>   - Blank line before the trailers (Jonathan).
>   - Patch order unchanged: Alex asked to keep the steps from v1 [4].
> 
> Changes since v1 [5]:
> - Patches 1 to 7 reworked after review, with Fixes tags added.
> - Patch 8 reads the MSI-X table location once, at init, and a config
>   read error fails the init with -EIO; patch 9 removes msix_offset and
>   msix_size. A range added after registration gets -EBUSY.
> 
> Testing:
>  - Tested with a passthrough ubuntu guest on VR-NVL72 system with
>    running CUDA/UVM workloads in guest.
> 
> [1] https://lore.kernel.org/all/20261105153738.1938345-1-piotr.piorkowski@intel.com/
> [2] https://lore.kernel.org/all/20261105085032.679881ff@shazbot.org/
> [3] https://lore.kernel.org/all/20261206123843.1727988-1-mhonap@nvidia.com/
> [4] https://lore.kernel.org/all/20261211165312.4db7b52b@shazbot.org/
> [5] https://lore.kernel.org/all/20261202093250.1683744-1-mhonap@nvidia.com/
> 
> Manish Honap (9):
>   vfio/virtio: Release vfio-pci-core state when legacy I/O setup fails
>   vfio/pci: Destroy the mutexes when vfio_pci_core_init_dev() fails
>   vfio/nvgrace-gpu: Return 0 for a successful resmem access
>   vfio/pci: Refuse ioeventfds at an unaligned BAR offset
>   vfio/pci: Pass the excluded range of vfio_pci_core_do_io_rw() as a
>     range
>   vfio/pci: Split the contiguous access out of vfio_pci_core_do_io_rw()
>   vfio/pci: Take a list of excluded ranges in vfio_pci_core_do_io_rw()
>   vfio/pci: Add per-BAR excluded ranges and put the MSI-X table on them
>   vfio/pci: Refuse ioeventfds over write-excluded ranges
> 
>  drivers/vfio/pci/nvgrace-gpu/main.c |   8 +-
>  drivers/vfio/pci/vfio_pci_core.c    | 151 +++++++++++++++++++++++---
>  drivers/vfio/pci/vfio_pci_rdwr.c    | 163 +++++++++++++++++++---------
>  drivers/vfio/pci/virtio/main.c      |   6 +-
>  include/linux/vfio_pci_core.h       |  18 ++-
>  5 files changed, 269 insertions(+), 77 deletions(-)
> 
> 
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> -- 
> 2.53.0
> 

-- 
