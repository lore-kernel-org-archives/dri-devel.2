Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7BC606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 23:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JD8oDy66
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E45410E314;
	Tue, 15 Dec 2026 23:21:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 740E110E314;
 Tue, 15 Dec 2026 23:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797376869; x=1828912869;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=z5xx2WmUgzlk6YVbE2QxC5xKK3HocYmz8ag7rdSmQpU=;
 b=JD8oDy66tYrYZ4HmGIdw9xodAbmk5BQxuG+cYzF45QayP480/4mV/QSV
 YFL04QnbDj6adikWFIdduUbc1yv72Z2PV1ir6zqebzLYnjnkorUbIG6u0
 nnqSg/ABvHPx/mYxD8l0VlAB/jPmdSChVi/kuSf4B+5UTjwVBXCN2v1y7
 YRZeUKKavtMT0mAnHj3EUxfDDHTYyIk3jeo+Gma4vfCS2DpswaPDu2S56
 0eqWuBjg/iIgQQV6xUZQsJMW65TAP1eJeCpnpXSuBRDAAP0jRWQiMcXOp
 rqXzP0UT1pEC2LVBiXragUtABw+wSS4FDEKiT+EG+h86Exsb3CwVZC4JR Q==;
X-CSE-ConnectionGUID: dVmbW4znSjSmeWqPicvCdg==
X-CSE-MsgGUID: iix23AxJQkiERu5gV+t9AA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6384979"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6384979"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 15:21:09 -0800
X-CSE-ConnectionGUID: YqSqs885RyGJ/6W85ppDTw==
X-CSE-MsgGUID: 0n4YO87WRWOEAPArfLmyJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17320693"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 15:21:09 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:21:08 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 15:21:08 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.69) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:21:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LoNfBbU4Jb1/IY84M9NN252XjEbUyn4PjrPusuOrUpzlh8ksEBuJT+4Ua3S0+iQ1bnOHbDR82nrCIV5RLCLkNykKKPf9dcvOlBUSuLpM0wsausAhjep3a+RvVH/39qd8yURBBS+l54zno7I+qLT+gEESMZxIs1raD9RnFUhJgI0/QEeXCdK3Elx3+ik8G7N6w0RgNbenxyWzYlpgEToRb2JJEKAj1v2hcCL1xkzXIdjEH1FFg30/hGS9HoCh8yYP5UxLiSBgzwBKj2/7hGeAYLiSlc/Kh3rHXP2/OdHkvVTPNLRtcd5q1lohhnVbkCy97tRRt8RV4NQAlan+Pes1Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z5xx2WmUgzlk6YVbE2QxC5xKK3HocYmz8ag7rdSmQpU=;
 b=vFwnXT72xHWZJpXlS+eFe1zb/xsOAhm+6sVLjY7xVQCRaPm8RtZd+uy79+D5FfagxbWi7K9GW4uTWOp2mEhnGErJIC6yegeTRXnXwBRHq8RRAc4wj/YqqqKjG9kuL7OGC8w86F5E4CcH/Rl4vaTtMTTmRWF3/KykCu+rCTMfjODK5lvW3+OKn/+9L+H7Vbc0Yx7aqGQxPjVBbLD8ti/xUBqNjbl9uNkX+iEO/NnnizIL+bBUQa8aBgZG+WAlLftrjw9a3dpUl/Ugv32DEw1+58rRnNcEelxAR/UBt7bl8IEmz+gij97VR3ETtNdjOh8LwVdy64MEkHu67jqStL0aGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by IA1PR11MB8832.namprd11.prod.outlook.com (2603:10b6:208:59a::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 23:21:04 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 23:21:04 +0000
Date: Tue, 15 Dec 2026 15:21:02 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <hanindhito@bagus.my.id>
CC: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: Re: [PATCH v2 1/2] drm/xe: Limit the sg segment size of dma-buf
 mappings of TT BOs
Message-ID: <ayHLXoYL+bUt951n@gsse-cloud1.jf.intel.com>
References: <20261215-xe-dmabuf-segsize-v2-0-bfeb50d8494d@bagus.my.id>
 <20261215-xe-dmabuf-segsize-v2-1-bfeb50d8494d@bagus.my.id>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-xe-dmabuf-segsize-v2-1-bfeb50d8494d@bagus.my.id>
X-ClientProxiedBy: MW4P222CA0015.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:303:114::20) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|IA1PR11MB8832:EE_
X-MS-Office365-Filtering-Correlation-Id: b598ddef-27a0-4327-9f2e-08df5b0216f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|6133799003|261026121527099003|261026140227099003|261021123027099003|261022105027099003|261022075727099003|261021121427099003|22082099003|18002099003|56012099006|261009223027099003|261028144727099003|261102130727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 4lqiQG3zmZN9XZsh9LYVZVHNYxBann2njN9fAkV71yBapRpD4MdMDa0veHDAzDr4rn7aGFyT1JDK+dQ+Rj4x3ohO/Y+C6DCi04GQVzZ/zFo9IM1Reo57s8dOOqW5sJV0sA024kVUOrqJi6JDdk9qQt/HE414e6oVE7WN8SxvPgZ/VqTph4QacSBopzeEmXrsjPMclD6AC5vQEnhKtXdZBPNcI7mATkuSjYQb7G/DJetkabxqxAaActf1jPjCJQWpiXt9z/cNk5243JxB8G3EAlVMTTEjpk0punJvBws7CRujKY5DQwBtkt94I/P0oDSXxYaZKwOnV1jk0CjuhIHCq97rZ+yeLyHUsZG6Bx4l64sAHLk6kEYFiwOZTWW3c9K35Ssc1IVE9npD2uxP/IBknXgYVrndMe2HLC26igxjiTAa8an6QUFsb57VwpJKvHd/m2gB5VaXvMXpsBgBDB61/AMfPgq8vP+ZUXCpnS30b+jkJr7r7bWaqloyaDL0o1JNfU4NHSyJQ9Vo4NqVuM8oql5OukqLQBWUPyqCwTfVtNz7DIcfpL4D0QxoPLEymOAGLEgKlxImQCk8dLscWdgQveh/s+lfymF4V+fhuwcsC1WaSl15ftWpUbAuVjRDjGgV
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(6133799003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102130727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?LiF9QCAHkMTrgMfHiG0kXfu3YHPI0Gv2cNxDMSLR6oixczKGtCLX768k7Vm9?=
 =?us-ascii?Q?sQeLjLODNeflJVchbX1NCuYbSMmiR3bj0TOYovRPOYuTLzH2bCx8E3blnpF5?=
 =?us-ascii?Q?FTcjEam+ss/4FGRUrVmAzZW05VSDQTJ8I7GZ1EftKqxgJzZ6jPwxjSnnEH5C?=
 =?us-ascii?Q?nFGlegW1e2ZgdWuXju13H2mYjJv4mrhjt8jBjPl4Osfp/potWtRtlUnOMOkH?=
 =?us-ascii?Q?ruF5Pyw8sl0SI88ikPWoeW41ImGlo1spIK1/dO5UnSGX99MDKf61mlUs03wr?=
 =?us-ascii?Q?MWNYOyLCWi8KedDftLGfdaSRLezz5RxDTY0v4k1WUaLSaiyuyHJm22aUNT1s?=
 =?us-ascii?Q?UuCyg/rc3FglvCT70YPc/NKgQrY0wU8w0MWs8dN1IpTbwR9oBMUy00R5xWlS?=
 =?us-ascii?Q?5LTimwrJnIt2j8lZCmYdTLFLF4T44ciS0APNb+hFTKGjXL+/yDi41QdKXVJl?=
 =?us-ascii?Q?dKJrQC5hzm9Ta2AVicDvNKzaQDQwK77C/9PGKNiZHYAFe/fzK+Z7+Fs+sDjo?=
 =?us-ascii?Q?iXCn4EMS4uQvPGHFok1ZUeiv1+NcPmQuRqw7gEhUf/iqdY0JiGqFbjEapakc?=
 =?us-ascii?Q?Z/8Bez65Tq9JAXthUMa8xZIBFSc8eFIr5m4nKiM1a8Zx2nJ5roSk/1bm/Q1v?=
 =?us-ascii?Q?udE9luAhaj0zX5a9zhsrBm7GPlCM+G/vGOLKgR3lg9nSUxi+eynh2XDXQ7Gj?=
 =?us-ascii?Q?vzBXwXtOJN+Br/j9UlZY8NJEhQXqzNywQRnJlJSkr0cOr1usm140H8exfd4M?=
 =?us-ascii?Q?pcRWB50yjV8lzGp98iltFqJxsOMJsL4UNhOYBOiYviA+4BjaEiiF5bwStESB?=
 =?us-ascii?Q?86U8tY6KtTIS8mPbRl2iZsE5h08Gk357Nd2NkKUqPFuS5ZWuwycZhQ52cFW3?=
 =?us-ascii?Q?ecBvmghsoKzvb19uoS8lktDQE+SmugvruaB7FTi+MWrXWr7dwGgw3Qu4az4m?=
 =?us-ascii?Q?S6hJvNU7qnWoQZFoqJACaAPwVj2kISgU47NeihBio+JYXesVyJTwaNYCzcYE?=
 =?us-ascii?Q?QN+td++KocV1QtDtWsxKXN2mG/s800FvdX+5VKv/8imoNSQZUk/kp5lx+owS?=
 =?us-ascii?Q?GJF0adrvCgOUxM6b78H/7OsPscejiKL7X872wcFX+i0qYTvwfmcY50kxX9ls?=
 =?us-ascii?Q?yZE20CmxN5JSZEZKrxGLT53LTXPWJln5vb/M6Hb1AeDcYQ6pSWcBsLnr6Vyf?=
 =?us-ascii?Q?tB4+SUPmQyX+XpvSjk0YrBRuzSOhER6xVfKveuI6zsDgbakQnsBDiRPCZDJ6?=
 =?us-ascii?Q?1+j8/4yM2mnsKmeOAtXgbwUHQkf7Z9vEy/1t//lZp4bZ6T3oJs85lKGz6PF9?=
 =?us-ascii?Q?gMJkGTx9i/mZwTHpf0Haqvmq4eZIggYNzVYgr5jZABi0T1gGAllIzBxvOd8B?=
 =?us-ascii?Q?aUqlfsKK8k+6iEyOSLEAa6AP6ol2kBX8y5TwfMUgKbLSd3TxQ8fcPiDR8onQ?=
 =?us-ascii?Q?syBYd8rRZ3XGcd6v7R8myj9zWfGL1iSzV4wiZAYvIP6cIejHz8KcIlPeLKvP?=
 =?us-ascii?Q?xraESci3Vll4uJhxL27+zU3aLm/A/drDukq3n/SKrNH7ZPakLUDC/q+kSt9r?=
 =?us-ascii?Q?KuP7sgORjy3sPnJuNki+Hj74csNIZy/0GnzOtwW/krvylvOr8lvmoKmQVJat?=
 =?us-ascii?Q?47NPNyk8ULVsfX+2UO1a4v3B1pLN+L84SB+fhsVL+TyoUpHUrH7n/aaiR+y6?=
 =?us-ascii?Q?38BZGKYG+ZfMmlUqx8ulwNjiR0gdmINMVWz8lpcal2hN5XG+f4vRDZygEAQU?=
 =?us-ascii?Q?24U0eKKXzU+Bor8xRAV7RNNUvOCKyuU=3D?=
X-Exchange-RoutingPolicyChecked: h4PQhojIMyakUSIFnLkmG35ttRFk0sCRKdjAabHo9J7sMVxjN/2ZZMV3czZzzMs1CfUbqamocQExHiocTWfRT9HaW8MVNmMADpou8gE/HcS0jth2KsLCbNdn2jK56Vme9jJPjugh1bnXA9gqvqRa3Gk91Bprex8Rk40z6fn32vR8nxKwSQsI27J5keSitmtJnv9liooacmAWpnqIKaMaOjqMnn0wbxnbjyQvl7+kqb39ZUhPMce/vpjg75okmjCTVo8jyguMHvCzgo3xYhEvzDBf/ZviiqLD41KkcgWZKPM5MQByKtx8e41VRjPKHYfHxY1lvQqtfMvJsgiCJX91JA==
X-MS-Exchange-CrossTenant-Network-Message-Id: b598ddef-27a0-4327-9f2e-08df5b0216f9
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 23:21:04.5020 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 21VTOho9PiJrOcXPi/dyX5OW25OGr52hIjY3BGvWZm/j82pytI0VyoYeJ5SX6BXLupf1TJWYRMMfdKUpGxpfAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB8832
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 02:53:46PM +0000, Bagus Hanindhito via B4 Relay wrote:
> From: Bagus Hanindhito <hanindhito@bagus.my.id>
> 
> xe_dma_buf_map() builds the sg table of a BO in XE_PL_TT with
> drm_prime_pages_to_sg(). That function limits the segment size with
> dma_max_mapping_size() of the exporting device, not with the
> max_segment_size that xe sets with dma_set_max_seg_size(). These are
> separate limits: dma_max_mapping_size() comes from the DMA backend, and
> the direct and IOMMU backends return SIZE_MAX unless swiotlb bounce
> buffering is used. sg_alloc_table_from_pages_segment() truncates that to
> UINT_MAX, so physically contiguous pages are merged into segments of up
> to 4 GiB - 4 KiB.
> 
> When the importer is behind an IOMMU, iommu_dma_map_sg() pads segments
> so that none of them crosses the importer's DMA segment boundary (4 GiB
> for PCI devices) and adds the padding to the length of the previous
> segment. With segments larger than 2 GiB, this can overflow the 32-bit
> sg->length.
> 
> Without commit 1c8f6308e557 ("iommu/dma: Catch scatterlist length
> overflows") the length wraps, iommu_map_sg() maps less than the
> allocated IOVA range and the error path frees the IOVA range without
> unmapping it. Every retry of the mapping then logs
> "DMAR: ERROR: DMA PTE for vPFN 0x... already set" once per page. With
> that commit iommu_dma_map_sg() catches the overflow and the mapping
> fails: -EOVERFLOW internally, returned to the caller as -EINVAL. Either
> way a second GPU cannot import the BO.
> 
> This is the overflow that xe_sg_segment_size() already avoids for the
> sg tables of xe's own TT mappings. Build the dma-buf sg table with
> sg_alloc_table_from_pages_segment() and xe_sg_segment_size() of the
> importing device, since the padding follows the importer's segment
> boundary.
> 
> Also round the limit down to a multiple of 2 MiB. The limit is
> 2 GiB - 4 KiB on these GPUs, and the padding after segments of that
> size can then be a non-multiple of 2 MiB. Such padding shifts the DMA
> addresses of the rest of the BO relative to their offset in the BO,
> modulo 2 MiB, and xe_pt_hugepte_possible() then rules out 2 MiB GPU
> pages for that part when the BO is bound at a 2 MiB aligned GPU VA.
> 
> Seen with two Arc Pro B70 GPUs and the Intel IOMMU in DMA translation
> mode: an 8 GiB host USM allocation in a Level Zero context spanning both
> GPUs, used from the second GPU, made VM_BIND on that GPU fail. With this
> patch, host buffers of 4 GiB + 4 MiB, 8 GiB and 12 GiB copy correctly to
> and from the second GPU, with no DMAR errors.
> 
> Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")

I'm going to give this an RB and pull this but I actually this is bug in
drm_prime_pages_to_sg which should be fixed there [1].

I suggest posting a follow up based on [1] and duke it out with the DRM
misc maintainers.

Anyways, this patch looks like a correct fix to me and ok with a bit of
code duplication carried in Xe for now.

Reviewed-by: Matthew Brost <matthew.brost@intel.com> 

[1] https://patchwork.freedesktop.org/patch/777924/?series=180995&rev=1#comment_1441342

> Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9944
> Cc: stable@vger.kernel.org
> Signed-off-by: Bagus Hanindhito <hanindhito@bagus.my.id>
> ---
>  drivers/gpu/drm/xe/xe_dma_buf.c | 34 +++++++++++++++++++++++++++++-----
>  1 file changed, 29 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
> index 90c9b90de55..25961d8ee7a 100644
> --- a/drivers/gpu/drm/xe/xe_dma_buf.c
> +++ b/drivers/gpu/drm/xe/xe_dma_buf.c
> @@ -119,6 +119,7 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
>  	struct xe_bo *bo = gem_to_xe_bo(obj);
>  	struct drm_exec *exec = XE_VALIDATION_UNSUPPORTED;
>  	struct sg_table *sgt;
> +	unsigned int max_seg;
>  	int r = 0;
>  
>  	if (xe_bo_is_purged(bo))
> @@ -138,11 +139,34 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
>  
>  	switch (bo->ttm.resource->mem_type) {
>  	case XE_PL_TT:
> -		sgt = drm_prime_pages_to_sg(obj->dev,
> -					    bo->ttm.ttm->pages,
> -					    obj->size >> PAGE_SHIFT);
> -		if (IS_ERR(sgt))
> -			return sgt;
> +		sgt = kmalloc_obj(*sgt);
> +		if (!sgt)
> +			return ERR_PTR(-ENOMEM);
> +
> +		/*
> +		 * iommu_dma_map_sg() pads segments so that none of them crosses
> +		 * the importer's DMA segment boundary, and the padding of a
> +		 * segment close to 4 GiB can overflow sg->length. Limit the
> +		 * segments to xe_sg_segment_size() of the importer instead of
> +		 * the dma_max_mapping_size() that drm_prime_pages_to_sg() uses.
> +		 *
> +		 * Also round the limit down to 2 MiB. Otherwise the padding after
> +		 * full-size segments can be a non-multiple of 2 MiB, which shifts
> +		 * the DMA addresses of the rest of the BO off their 2 MiB phase
> +		 * and rules out 2 MiB GPU pages for it in the importer.
> +		 */
> +		max_seg = xe_sg_segment_size(attach->dev);
> +		if (max_seg >= SZ_2M)
> +			max_seg = round_down(max_seg, SZ_2M);
> +		r = sg_alloc_table_from_pages_segment(sgt, bo->ttm.ttm->pages,
> +						      obj->size >> PAGE_SHIFT, 0,
> +						      obj->size,
> +						      max_seg,
> +						      GFP_KERNEL);
> +		if (r) {
> +			kfree(sgt);
> +			return ERR_PTR(r);
> +		}
>  
>  		if (dma_map_sgtable(attach->dev, sgt, dir,
>  				    DMA_ATTR_SKIP_CPU_SYNC))
> 
> -- 
> 2.51.0
> 
> 
