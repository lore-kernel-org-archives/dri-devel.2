Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F31D606A333
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EKspp2NJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A68E1125D7;
	Wed,  2 Dec 2026 21:25:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B5641125CB;
 Wed,  2 Dec 2026 21:25:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796246701; x=1827782701;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=Xxc2OgDzg8J+zJOwiPoBK0VqdOt5mOs+fuyahcbf8A4=;
 b=EKspp2NJNsPA/Qk/dD0pvmEFFu5JKXI4LrPybEAVaD5j/1WFSPIjF2Qg
 FZzzyxEqo3LJIkM1Jo/jwtEsaH5o0vrPGEM/jB2vBGkppn7q3cq/snglY
 11s/8llvPtg+qN5Yr/RytsriqLoE01YdP1Ode/C0u4F8JgszkePJbns3I
 hjH2wbaLMVOJ9+G0iuP5XMXPG8amyabSduAYijcHQ/X2MTyQHwJ/rhvKA
 VHW9TpDHR5RxB5RHxcaj4V7jjNHtYYXYeVW5r6yGdRZbtzlJl5ul/5DGT
 5oDEvTjR9Ldw6pdFn/deLrxNDNR55VFyvwqe+5IoTNz3rSueLx/vpHxIH g==;
X-CSE-ConnectionGUID: 4I7hKINzTZqUJvvLBkHI2A==
X-CSE-MsgGUID: uNf3syt5TnCb3yKvpTYcew==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5031784"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5031784"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 13:25:00 -0800
X-CSE-ConnectionGUID: CdAcEvvDQdO98hLP2dNeIA==
X-CSE-MsgGUID: G1H1sehaRbCLH8nDsu6e2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13649971"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 13:24:59 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:24:59 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 13:24:59 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.18) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:24:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PQJFWlk90UNLzBvGX6FVJuNhu+ChWWW0KP1Rk3oX7d2V836CQ41eCmDoaXdR0DmrZPIp0bkV0cyrGpr2Er2szm9VFZUEnSpzbs+p3K5T8AWjMbVv6JrKzwRt/5KEIA0kTEa19nSghg2J2jueC+p3QD5lboUpmP4IZj9pgTYZTd998ZgOufOPcV5Zsl/OLa3u2a42nKDIGp+tPx13qVCSNc1PqSwCZOrpYBNFf8Z2+sTTyN2Uor/IWiQavEBbBFYW2icZ8AxFm0iMVM/6NqGUTUYubS3F9pTrHWXvV1+ScBRIacmexAWOAwgBcyYD91T52DubUnCiPuBLyXIPDCZJfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U7tkXXcBMzdr9/KRh+1gozWviGE+doDyaE46BRYTYrs=;
 b=fxBBtQsr7jZzpS8XWTEOIt4iKG+nZB6VCWO7dF0FMwjq+XtYeG4SV1qci/7sveh5Mj7pDrGTyEPb7CuP4KwtN2m7XsU2VKHcCIzhzzCxhHsWoPhk80BMD2Qh8gNBo/GsQCYf79LRYnwRmOhLGU5MwbeIcVngbIK8lhzV5ZQG/M+yKFK4opH+lBUC+uaOhLSVRJm/jL1k1dcsPYtja0QeQCfI6ucUm6S2g89/usGVRwF/fqjJkN4AsOU0hOtYkDbXVfAFWjGJ9FyTtHs0gXpxlMH6NZTu7XzMayu8cvRTXNNc/5gQy+yNt2mbUDQ/tJQWPPjvbjkHWqsIzhZA8u4r2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SJ0PR11MB6816.namprd11.prod.outlook.com (2603:10b6:a03:485::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 21:24:54 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 21:24:54 +0000
Date: Wed, 2 Dec 2026 13:24:52 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
 Natalie Vock <nat@pixelcluster.dev>, Arun Pravin
 <arunpravin.paneerselvam@amd.com>, Matthew Auld <matthew.auld@intel.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 <linux-kernel@vger.kernel.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v4 19/33] drm/xe: Add defrag GT stats
Message-ID: <axCMpLBp+Hi8HHp/@gsse-cloud1.jf.intel.com>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-20-matthew.brost@intel.com>
 <aw_Aj2OGRD0VVpmm@nvishwa1-desk>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aw_Aj2OGRD0VVpmm@nvishwa1-desk>
X-ClientProxiedBy: MW4PR04CA0209.namprd04.prod.outlook.com
 (2603:10b6:303:86::34) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SJ0PR11MB6816:EE_
X-MS-Office365-Filtering-Correlation-Id: ed4eaf0b-b8fe-44fa-7551-08df50bab544
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|7416014|11063799006|4143699003|261009223027099003|22082099003|18002099003|261021123027099003|10067099003|56012099006|261026121527099003|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 4nOhhTh8Bk3+bqGwXmcZ2B7IckZlPnJtY43quScm9ozYJj6CnSvpp+t+ByD62ho2xWUKIIVS0J0XT8Y6eaJ4K1PuEZZwTjln0KQ9tt790vNE3bkx3sken7afxNYxKOGub2UpPFp61PjDJtInVkxM8yh03IyOuVddrs7iYVJPih6UbRhNWB99HGLtfqB3tEQ8wh5nRks+T8K4OMZ1g4Bcp4APggcOC6xmRh7WIxyfClCibVOinBSg+DsCdLZcZT1RGD82RzHrKJhFEbNq3pOJ60dL+PydEmDCIyx+69Ofy8ahdus2HQFSS0Tgu79w1JCyEvJ5/mzdCIqlSIGDcLCHlxQN43I8Q0hUryeEDd5CqWsI417/aTaXiP2fBXvCg/KzU2PlWtBb1NoAkIaeaAfLoJPEo9QE5x4yIofmBf9VXSS0RpiywKTU+fJGIUNtJSJg8gcKYJlq82lnxruRSMBRiwDaKtAUJppOODE8ZmOaQ+zB1qnvnL0IHlFT7gflyrlnQK+dxRTkRWMysF7q9wSpsEMRtyP83zX+U/0v1rYhJpjAm/8JWaL+25+gnA0bP/tiwjZiZVPjx2F7WmDDxYCiToBftosbTfHd0wzuB1dvbDJatTx61BCLi/R5WTNAU7jq1IlmrKjLccrnfgYKHjBoi17gUO8AYwDUHAC9fUI2e18=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261021123027099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?HI2opuw81eWRwDGMI0oht3s3YND5Zfbk26l2RoGv/cW1dUHSGlx42uV8Pb?=
 =?iso-8859-1?Q?C95lRYUszV6u/3RTdqw8q0706biAF/IL4WiOsTkT1vwwDuXJkSuBoCrGYt?=
 =?iso-8859-1?Q?K/m8xfaVy4jrJa3bJpMckgnWoz2HBeqUmBpP7ASe8OIV11WC4cCfd2GkPv?=
 =?iso-8859-1?Q?I3d8AagLKJoGsoQCZzC/18Z92sG6+DHftB5MuDTwcnQC1lqBQ3C6e+QQCI?=
 =?iso-8859-1?Q?seu+Ajk/UhDm0eXHhycts6H3BK/SHFW7cAC1AyBXx2xEivXPrRIBya+OTZ?=
 =?iso-8859-1?Q?9pDahKa1LV6E6SDk8gfqZFRH+yAxJrZBI/EmppI8miTgbHbFOTLI3ffwsk?=
 =?iso-8859-1?Q?H7093u6pAfuNXMaunnEURP/9g3tIWFgycmrcfGsOY82d/Qf40uLk3mXqGp?=
 =?iso-8859-1?Q?h38FTI37TRvOxocelGwHqvExm6yxS1SIJv6ZPMJaZkY6paiBPMnP/BzY1k?=
 =?iso-8859-1?Q?HPoB/v78NzJrBknUWLwPIvn9s5UjUVo6yylVRVB/bLfxhfd1IOwv4/t///?=
 =?iso-8859-1?Q?HktiWLWk5SD3t3R47wm+ChhlmanEPzKL3XvGwrVR0JfvzzUF+RTb0WFJo2?=
 =?iso-8859-1?Q?2gfGXQb0N5rkSwMlYEt4IZRIrEdhiiYR7Z5WNnzS8+D2AZDHsG99aqQsz0?=
 =?iso-8859-1?Q?yp8aKZNPHBiztZ18zneA1R/M5XZKcKws1HijwKXo2eF0hP6cumSDUEhsfh?=
 =?iso-8859-1?Q?9CETkS9Vb7j8dVvtx2BERfOgRiEDVWUgvoQ/SQp/+KGwEomFl+3Srrq/SQ?=
 =?iso-8859-1?Q?xqS69WCD4cfEMcF2aZV4WsbhVWJHVAdAE8zQVd0yfTSalshrqd4HYPXe6B?=
 =?iso-8859-1?Q?AqlA+kgcJaGBNgXQPe3NkJpVEnIIk1w+QTj7mZTYshxNXSkUGaCgXU+/sl?=
 =?iso-8859-1?Q?lzdNGXe7PMiR0MgR9Tp0P4OiHLPLKgJFGjXG+jrI4hgm/rK/3e1iPwGakC?=
 =?iso-8859-1?Q?cxdS4S4I3ECtb1dfK4bTC+SXXL92530WLVODtPlwYgPGsDmh8mcvD2yv3y?=
 =?iso-8859-1?Q?BHfnOHcYbnBprz2QrgZW/nSOQm/s2LJncMbX7nroZ88HAjVmxMa2gcnXdF?=
 =?iso-8859-1?Q?+PH3mzDvWiFTcwEQ2fVZCrk97uqDyB4iAgSoiSbf3mUiIuTViU/qFExLi7?=
 =?iso-8859-1?Q?yQF0JMLXSBevkdLudziha64mN85zVkSoJmAWTERoXg2B40npBruH1G1Bir?=
 =?iso-8859-1?Q?mBHfj5PK+MLJn2Y0sDvF8eHJ4XLgpMu1pPYB51bV/tidgS9bGbjgCkvroO?=
 =?iso-8859-1?Q?27lqbZ+rXyfY5LZqNh4TEsYyxPxKKfJKdhSG09wk764X/acpHZx3Iq9jMh?=
 =?iso-8859-1?Q?AiAgHRJ/xfQniL3tJX4L6DVXOIVwHz0vfrycGmDwzvtFw9t/EHyWOtucxJ?=
 =?iso-8859-1?Q?hR0S6FjgFQdo9i+DFs7+M4Rv8l4XA40oFp669YEsXdT4BYdFdD7U3ADijD?=
 =?iso-8859-1?Q?rjHe/NVxy9uGPj1XaVXPA9Q/Tnbc86kRGLP8938Gdl9MVSBe4P6vGTZ0BO?=
 =?iso-8859-1?Q?Tbja1ZboCARBvhg3gtSBwISGcUBEtrk52Nl5C6HUqxtjEo0cL9oMLM8Fty?=
 =?iso-8859-1?Q?CsGNYhjYzDQ3z2rs+Cp7cmwa7BnN9TUtZ0RXs7HIy45eWguO9uUbRvhgVf?=
 =?iso-8859-1?Q?XlEhStoA6A3M63EtfguFUJl76TXLcMPJL5Iu9NyYaRMQOq9DwKddwTuIwN?=
 =?iso-8859-1?Q?wF2f2YWlvV+I/5Bfni5d2ILv40IO5AtsCQZbFWKdOTxIfkoTsuECadvRfS?=
 =?iso-8859-1?Q?54EG8pUdO/c7v7gwAT0vfggfGUMAnjmJ+V5HW4XE8Q0+6HhIQFK+nduIpz?=
 =?iso-8859-1?Q?awjp17vLTqq7XCgbJ0QNVsbxXS+TCnU=3D?=
X-Exchange-RoutingPolicyChecked: bB3XK5hWp3IqdxgnnXPqqnMlMbwvZ9pMJyx9+t9tFxqBKX5ws750BkJ6q1y+jm37IIW5wIAuv7hYqEAtVEOf83dtM3e7eQu6dv0ilAhpTDypo706JFnjupiIHIRqhEcArZ50FYZz0TuYcA94c96mxaauIiuaxAIZtV9fBc4h84ttYn7+67qb1wORPbAo3hvWEcb/6N6VFt965ONZP0ngIRdJQIZzZEIEYlWtsF5NjIpMsrpTAIGTLKATnGMR0ymAfsVEAHnOaDMByi9r6Jf4Xg3qtIl0jEUEDv2ySMalvw1f2By60ayZZVvwRq9RK9EGCWT7XwFwl8lWXvMzWpyJOw==
X-MS-Exchange-CrossTenant-Network-Message-Id: ed4eaf0b-b8fe-44fa-7551-08df50bab544
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:24:54.6772 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rc4CovzKQ+M910kBbRJkAFSKkK/w6scUngHwaYm/JlohEN4w/Mu3gB0QxrVbicHmY0e8Zs+m/CrEH3LmXX39ww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB6816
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

On Tue, Dec 01, 2026 at 10:54:07PM -0800, Niranjana Vishwanathapura wrote:
> On Tue, Dec 01, 2026 at 03:49:01PM -0800, Matthew Brost wrote:
> > Add observability for the page defragmentation worker.
> > 
> > Introduce four primary-GT statistics counters: defrag_added_count
> > (BOs queued onto the defrag list after being backed at a sub-optimal
> > page order), defrag_success_count (BOs fully re-backed at the beneficial
> > order), defrag_partial_success_count (BOs only partially re-backed at the
> > beneficial order) defrag_failed_count (attempts that failed and left the
> > BO on its original backing) and defrag_mb_moved. The
> > ineligible/already-removed fast path is intentionally not counted as
> > either success or failure.
> > 
> > Cc: Carlos Santa <carlos.santa@intel.com>
> > Cc: Ryan Neph <ryanneph@google.com>
> > Cc: Natalie Vock <nat@pixelcluster.dev>
> > Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
> > Cc: Matthew Auld <matthew.auld@intel.com>
> > Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
> > Cc: Maxime Ripard <mripard@kernel.org>
> > Cc: Thomas Zimmermann <tzimmermann@suse.de>
> > Cc: David Airlie <airlied@gmail.com>
> > Cc: Simona Vetter <simona@ffwll.ch>
> > Cc: dri-devel@lists.freedesktop.org
> > Cc: linux-kernel@vger.kernel.org
> > Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> > Assisted-by: LLM
> > Signed-off-by: Matthew Brost <matthew.brost@intel.com>
> > ---
> > drivers/gpu/drm/xe/xe_bo.c             | 18 +++++++++++++++++-
> > drivers/gpu/drm/xe/xe_gt_stats.c       |  5 +++++
> > drivers/gpu/drm/xe/xe_gt_stats_types.h | 17 +++++++++++++++++
> > 3 files changed, 39 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> > index 37d13c7a715c..417a94432458 100644
> > --- a/drivers/gpu/drm/xe/xe_bo.c
> > +++ b/drivers/gpu/drm/xe/xe_bo.c
> > @@ -28,6 +28,7 @@
> > #include "xe_dma_buf.h"
> > #include "xe_drm_client.h"
> > #include "xe_ggtt.h"
> > +#include "xe_gt_stats.h"
> > #include "xe_map.h"
> > #include "xe_migrate.h"
> > #include "xe_mmio_gem.h"
> > @@ -1365,6 +1366,8 @@ static void xe_bo_defrag_add(struct xe_bo *bo)
> > 			if (kick)
> > 				xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
> > 			list_add_tail(&bo->defrag_link, &xe->mem.defrag.list);
> > +			xe_gt_stats_incr(xe_root_mmio_gt(xe),
> > +					 XE_GT_STATS_ID_DEFRAG_ADDED_COUNT, 1);
> > 		}
> > 	}
> > 
> > @@ -1482,8 +1485,21 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
> > 	xe_dbg(xe, "Defrag attempt on BO size=%zu: ret=%pe consumed=%llu\n",
> > 	       xe_bo_size(bo), ERR_PTR(ret), *consumed);
> > 
> > -	if (!ret && ttm_tt_is_beneficial_order_failed(bo->ttm.ttm))
> > +	if (!ret && ttm_tt_is_beneficial_order_failed(bo->ttm.ttm)) {
> > 		*needs_more = true;
> > +		xe_gt_stats_incr(xe_root_mmio_gt(xe),
> > +				 XE_GT_STATS_ID_DEFRAG_PARTIAL_SUCCESS_COUNT,
> > +				 1);
> > +	} else {
> > +		xe_gt_stats_incr(xe_root_mmio_gt(xe),
> > +				 ret ? XE_GT_STATS_ID_DEFRAG_FAILED_COUNT :
> > +				       XE_GT_STATS_ID_DEFRAG_SUCCESS_COUNT, 1);
> > +	}
> > +
> > +	if (!ret)
> > +		xe_gt_stats_incr(xe_root_mmio_gt(xe),
> > +				 XE_GT_STATS_ID_DEFRAG_MB_MOVED,
> > +				 *consumed >> 20);
> > 
> > unlock:
> > 	xe_bo_unlock(bo);
> > diff --git a/drivers/gpu/drm/xe/xe_gt_stats.c b/drivers/gpu/drm/xe/xe_gt_stats.c
> > index 2a40924660ee..5ab0a9fa09dc 100644
> > --- a/drivers/gpu/drm/xe/xe_gt_stats.c
> > +++ b/drivers/gpu/drm/xe/xe_gt_stats.c
> > @@ -161,6 +161,11 @@ static const char *const stat_description[__XE_GT_STATS_NUM_IDS] = {
> > 	DEF_STAT_STR(PRL_2M_ENTRY_COUNT, "prl_2m_entry_count"),
> > 	DEF_STAT_STR(PRL_ISSUED_COUNT, "prl_issued_count"),
> > 	DEF_STAT_STR(PRL_ABORTED_COUNT, "prl_aborted_count"),
> > +	DEF_STAT_STR(DEFRAG_ADDED_COUNT, "defrag_added_count"),
> > +	DEF_STAT_STR(DEFRAG_SUCCESS_COUNT, "defrag_success_count"),
> > +	DEF_STAT_STR(DEFRAG_PARTIAL_SUCCESS_COUNT, "defrag_partial_success_count"),
> > +	DEF_STAT_STR(DEFRAG_FAILED_COUNT, "defrag_failed_count"),
> > +	DEF_STAT_STR(DEFRAG_MB_MOVED, "defrag_mb_moved"),
> > };
> > 
> > /**
> > diff --git a/drivers/gpu/drm/xe/xe_gt_stats_types.h b/drivers/gpu/drm/xe/xe_gt_stats_types.h
> > index 24abeb9f2137..40f83a77ce31 100644
> > --- a/drivers/gpu/drm/xe/xe_gt_stats_types.h
> > +++ b/drivers/gpu/drm/xe/xe_gt_stats_types.h
> > @@ -137,6 +137,18 @@
> >  * @XE_GT_STATS_ID_PRL_ABORTED_COUNT: Times the page reclaim process was
> >  *   aborted.
> >  *
> > + * @XE_GT_STATS_ID_DEFRAG_ADDED_COUNT: Times a buffer object was added to the
> > + *   page defragmentation list after being backed at a sub-optimal page order.
> > + * @XE_GT_STATS_ID_DEFRAG_SUCCESS_COUNT: Times the defrag worker successfully
> > + *   re-backed a buffer object at the beneficial page order.
> > + * @XE_GT_STATS_ID_DEFRAG_PARTIAL_SUCCESS_COUNT: Times the defrag worker
> > + *   partially re-backed a buffer object at the beneficial page order.
> > + * @XE_GT_STATS_ID_DEFRAG_FAILED_COUNT: Times the defrag worker failed to
> > + *   re-back a buffer object at the beneficial page order.
> > + * @XE_GT_STATS_ID_DEFRAG_MB_MOVED: Data (MiB) actually (re)allocated while
> > + *   re-backing buffer objects at the beneficial page order. Chunks borrowed
> > + *   from the old backing for free are not counted.
> > + *
> >  * @__XE_GT_STATS_NUM_IDS: Number of valid IDs; not a real counter.
> >  *
> >  * See Documentation/gpu/xe/xe_gt_stats.rst.
> > @@ -203,6 +215,11 @@ enum xe_gt_stats_id {
> > 	XE_GT_STATS_ID_PRL_2M_ENTRY_COUNT,
> > 	XE_GT_STATS_ID_PRL_ISSUED_COUNT,
> > 	XE_GT_STATS_ID_PRL_ABORTED_COUNT,
> > +	XE_GT_STATS_ID_DEFRAG_ADDED_COUNT,
> > +	XE_GT_STATS_ID_DEFRAG_SUCCESS_COUNT,
> > +	XE_GT_STATS_ID_DEFRAG_PARTIAL_SUCCESS_COUNT,
> > +	XE_GT_STATS_ID_DEFRAG_FAILED_COUNT,
> > +	XE_GT_STATS_ID_DEFRAG_MB_MOVED,
> 
> NIT..I thought you were planning to update documentation that all stats

Let me just adjust kernel doc.

> will be applied to root GT. And also add new 'removed_without_defrag'
> and 'total suboptimal bytes' stats.
> 

I think with the debugfs entry these are less important - e.g.,
removed_without_defrag can be infered from the state of the two.

Matt

> In anycase,
> Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
> 
> > 	/* must be the last entry */
> > 	__XE_GT_STATS_NUM_IDS,
> > };
> > -- 
> > 2.34.1
> > 
