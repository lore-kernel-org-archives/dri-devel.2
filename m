Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EDE606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z8xW7oxz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C876310FC31;
	Wed,  2 Dec 2026 07:35:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 772C610E0F2;
 Wed,  2 Dec 2026 07:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796196911; x=1827732911;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=FEg6gMLO+Llvt2u67wQ3Vj07JtPe0iZ8eOsbmM+tiXE=;
 b=Z8xW7oxzOg9WpRhY/l2eBpXnqxqHEakbzGhFQvAS7PeZqtnHfubpCYCH
 9OM9AVPv3tgXl0U2l2mG2Kj5oZ8WmV1eoxiAlRABVZiYhcIZwY2vEhB7g
 7VoKfP2CJw0iCSRFdz1FbVs5XCsPRD1Fg+HQP0/Y1eBdjFfyN6e2dZaej
 4UGFUY0AK0fMiQAkbXpenKqu8RjC4x0swHC01/ZW73rndxGLbHtGMeIyD
 PtMJjhV4htFfQE1P/XCzhHpH6puvzMsxsP5JhQsdk+BvOiW4+JwdUbD6f
 ahzoDKiCRbLp6HWI68ZDO90a1xwyq3UmS44WJQDWqnMtKl4GMzviyUYAz w==;
X-CSE-ConnectionGUID: 9pY/uPScQpmTMLs3B6q0kw==
X-CSE-MsgGUID: oElq+5dyRm6cMAQwDgOeZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5207419"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5207419"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 23:35:10 -0800
X-CSE-ConnectionGUID: ZPOh5JGVT5emm+Yh1FzPgQ==
X-CSE-MsgGUID: HtNvr1nIRwGT23dX9Qd+xQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13734249"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 23:35:11 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 23:35:10 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 23:35:10 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.3) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 23:35:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jor64A7u1AStHiVeQB8VFDUiY3wkU5l8J5w7gXmBx287fgvJbaus8z2mmd9hAy6xA8MoWB3nFSXHGsH1dbzdYO8DyiCFb+W7/4jyu9YhhJHkPASnGsDIWLDxxJIT22z+cuXB7PLQBoKhPivT64Hfwrxh/H5Oq4mFA3jqEzqrI9WvWfI4Rs3omAxaV44QRVGENjJWw/UgGgtv+sBjzvmj4sWYBcOOanca5wFDVYcKxt4gs351NVVKlA0KKfRKuPtfp7O0yV8FtZeJFDVKW6DyrWkVrynKBVsP99/RJEkl0Wf2ZVjQeeax2bgrXgRU1ML2TfApmUlJAT6S07dCMKgRzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8EBp7T/28Q7k3/PcbGMzp6MUdxB87ZZquv4wijS/GQs=;
 b=Mdzqf4iu+x99UsL+InKuTE60qEak6L4bd6M1WzVBU0T52OlSZCz7Kzi1RntZLrrTkjdPTYITSpCPJCkfmZ0wKK+sBjvB/TeYJ4MPwlOwBSWhZgOP8Q5kRH6ERlZOl33TZfxmFOjpodRuCPnv00Jh9NgKNtNXkbLbhohXEt4I4HQOES9gwZJbBuk0d60OCvXkdIkA8GDaAav9XTeKpjTaOAzEpxwdxAlyzVMOMBw9RRhSPPNI2LoGEP3rloOyqUNNtE/CHTWuEGk21kW1I0csjD5OUjmUdKflHV+orE1/917HiKZ1c2W6iq0C8C0KpwNgidRYqeDOVaMvrLjFmVdqWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MW3PR11MB4684.namprd11.prod.outlook.com (2603:10b6:303:5d::14)
 by DS7PR11MB6198.namprd11.prod.outlook.com (2603:10b6:8:9a::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.9; Wed, 2 Dec 2026
 07:35:06 +0000
Received: from MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315]) by MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 07:35:06 +0000
Date: Tue, 1 Dec 2026 23:35:03 -0800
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
Subject: Re: [PATCH v4 25/33] drm/xe: Add IOVA-based xe_res_cursor variant
Message-ID: <aw_KJ6ZYSoJ0DdDT@nvishwa1-desk>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-26-matthew.brost@intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201234915.3305331-26-matthew.brost@intel.com>
X-ClientProxiedBy: BYAPR21CA0030.namprd21.prod.outlook.com
 (2603:10b6:a03:114::40) To MW3PR11MB4684.namprd11.prod.outlook.com
 (2603:10b6:303:5d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PR11MB4684:EE_|DS7PR11MB6198:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c43a76a-7fd2-4d6e-400a-08df5046c8f2
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|7416014|376014|1800799024|56012099006|10067099003|261022105027099003|261026140227099003|261021123027099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: 8k4GTdj0U4z8thc0eZv/CFqaAR9F+nLpew9wK+QvXzWEKt6LXgUJJSwYXw5HZw7tfZgkKspHDIq3ZICLSkFT0+urTzj+FRHqYN1Cttz58g+u106OdZiULUd5Ft0viCBFW6cXD45hFyWYUJ3rYH5jmx41FuisFOyI2j9gHF8Fy8NGUG3puN7l6vxrfQj/mHjfEYVj0SgBJtsS6oUYY/RWSngoCdlL3Q0sdWBHslUDTFWYkR/WJD3Bt01Kxd1IZKFxW3Rk66vLrgsOTlKthUCsYJzC4SH+Ct/1i7U/blGJKI7k4TKGzI9X+XzRgcWxkCd70cRIiHCULnWFWa0eQnS7sIpmabuPMgoqCQq1toJczDJl4hRGjrlor1HtszeePCCUp0eo6J6rSFUAA7tYI+pD9ch7g+J4IgB+bxFFNC67waiL3QQ+4CrqZpfj4Xivgq7dsiSqwXz5+5fhGDjWn+hhR8w8rMciSPbAXg3GnMyj6fdQKwbndkiJsmxibNe58IbXnHonl71GYbAI5OuaHahvK25C1sypPZCQRh6vjvDreJpGKyVg+U6CqrLwdw29EVkfeDKsxfjJPUIh/ORWcWkp0AlHvyQ+DCi8oLi2jI6zjGzmz+JDtj9yJhZhuSxM6VnmBFDG2Kp8a9Dy9R/hEpMpvG8CkO6msqTLVwyNgnz/b1Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW3PR11MB4684.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(56012099006)(10067099003)(261022105027099003)(261026140227099003)(261021123027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?wkuQjVwMYXGFxwSEnv+Nr4Q8eBWpM6uj0AL3jeXSxv4amx2aVwoz5PYTzn?=
 =?iso-8859-1?Q?sxQoaOm9otvp/hlr8w3XAjIuh3Mtp5X8mqnGREblwbkSp6Xcu/zAcXVYG/?=
 =?iso-8859-1?Q?zQK4WBUUTWRksXENwe5iln0llo3iz2rbI3VyMo6MvB2hp3E3eLk1SrJLPs?=
 =?iso-8859-1?Q?zbKK2cL9mHoqZXiPob31EYGvrp1yMTezrRtL+HJfIIZ93O5GFJSKwN4NWH?=
 =?iso-8859-1?Q?cAiPzgNNt5VVLu9d0dlFysvCWCicZFXgJj0rSDHI4pLVH9B4MfBjthgiam?=
 =?iso-8859-1?Q?7Ii6xUgZMb/HhYW/oHrfd9HRNApXpasbIOxes52x4B/tDHC4TtIREkX/L7?=
 =?iso-8859-1?Q?syfdR8IkD2B/O4ET9QXI0t1o7cQG+OTLsIx/SHedb6kFyD4273248KV0j+?=
 =?iso-8859-1?Q?rF50haNtrjXofcCNgvfoQfD4krS/sHN+y8117p3XEueDY8YRZAPngl37a2?=
 =?iso-8859-1?Q?Lu69YtDvv3GlBzXaGNycI76+Xr6bpof5BYRfVoI90EuIAghVsTAVIBiWVZ?=
 =?iso-8859-1?Q?jN6+uYmrV2m4ZePpT4y2uiLpuTx5ze9gj9X7gbVlyJnkhCpd5hvOC3U4Az?=
 =?iso-8859-1?Q?gpHDXzjljnaliwSgbAkXsq1u4FWrSF7eq6u3wRp3OSSDAgjeozIA1HrXNy?=
 =?iso-8859-1?Q?xV2bCS0jVkVT0PP6UJiQzm7IWCjxHiPvx5qzLdf5rVwq29k4XiPsbPWJwU?=
 =?iso-8859-1?Q?fSMpxz6caB9jkkGQkYAUZKd11WMgpQHz1SO++QMf2lbbyDljfOF6KqtTe4?=
 =?iso-8859-1?Q?yhP/SRq66Bzz1wxqpglrW95Fk5QkzYkAhi+3RXtfbW95/7n8siTuGvjRol?=
 =?iso-8859-1?Q?7yPnQi0fhC/fSFWtk1h0mVjGFMTNQVeDIih10f6BUNpa8comf8afEvMCmZ?=
 =?iso-8859-1?Q?QPKTUDMF8MI9uI4ciBRsXfyH9aY5wlQNUoxqAS0JaONRjJyNKgUTOjq4h0?=
 =?iso-8859-1?Q?eZloJDDBvgBN6+bG1D7vKhhN47l1ftPEnyPlq3/48V/nHrafPOm7xiVR9P?=
 =?iso-8859-1?Q?1yTd/syVV8lWbhYDEo/WKfH8sFfcMMkS+BhMCkLsX3EiOZycVLUEuiTITH?=
 =?iso-8859-1?Q?sFpWjL/Zhbn3FuS9I5loCP2pQ6ND8CbUDz/ox/otcEkKaTMiOPXJ4xkH8k?=
 =?iso-8859-1?Q?qAdg5iUXCXtY/9szVC0/5GIKR+k+J0xscUAMRjJHfKvSd7mZnI49NI4ng1?=
 =?iso-8859-1?Q?cSzweYxCKkSVCqFbuJRKNQ6jk5n7b4SgtgYKBnCW5wSjXwucKJgJX8Z610?=
 =?iso-8859-1?Q?3TVHqSKUaVQ3s4HuVWSY0MPTpyB1aMesU7aaXnPRGhs16dlu/ihVqJLgSF?=
 =?iso-8859-1?Q?J3Yo0TLbvSIW8H5osYpoUKYwXVqG5JQxKmEirRsMHVRi4VVuvsEbFxT0NB?=
 =?iso-8859-1?Q?NGS0+m+QzMUDXTUePk9zz543z64kZYInW4M91+T+C973vEeLBj+GooAUfJ?=
 =?iso-8859-1?Q?zbRwd1QKucitFUjH1H/k7zxwlRwfYnebJh34gBP/pzhU3IJI+w0l0bvFEg?=
 =?iso-8859-1?Q?6hAonN2zVwQyR/Qhekx/1f2yOh8J4+0R7EgxX1FWl8Y1IiRd5TjS0s1vnP?=
 =?iso-8859-1?Q?n/EyhrSkpdo753hwdYF8ifMG+KCVmvaSaxgMEFxzSnukLeRCqA2npwOqnP?=
 =?iso-8859-1?Q?lRIp937drI8G9e2UtkB8eMKP1NORD5SKSiCV83QNTNzh6pc9O83PKu2COV?=
 =?iso-8859-1?Q?3dIt2agbp4cMZDjL9CKe1ezZ+8+gEBR1S86bozofKYiJJHkVZL3iWxwTNl?=
 =?iso-8859-1?Q?hOaWUcVnB+LHXJG0FBqQyp2gKK9e5tvj9rURyDJmdFSKxZF7JgLe8qOGvs?=
 =?iso-8859-1?Q?eeNoqUkWtNPlNpbUHU93OEdijLSsH54f8CTxK0rvLNammm3B4Leb?=
X-Exchange-RoutingPolicyChecked: ULx07kB+EgqqVrl3pGQGoZl3E280qcfwrc8wdC8fi9N1Lqky0kGSxKMbqa12wWtTRvGhwswtGxWhtr8j3cPYOygwQKDXBUFK4kX+VJ8C7WR0/6LPCJX4fO4lBrmoAOL1P3O8IYUZNOGm0igk2K/lG0bHKwIIugup/u654s9oy8sedpP5fWlGMa02qOdbIEkwRCSFlolBZDSl8HQ/RU4hsz3a2SNELZZHjAPlX2GEkv/tP6ujZlz4MIkINTw1fP0CJEQ/qPXvckvu99T6A50aDgs2yDC0D/bFI7fi9+eE/tyCnhfhspcK/RXLhg9cja4bYN2hgXCaj4IrzzIepJnzwQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c43a76a-7fd2-4d6e-400a-08df5046c8f2
X-MS-Exchange-CrossTenant-AuthSource: MW3PR11MB4684.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 07:35:06.2124 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d65GR1Peug362kT9pdyMEUb7zn1k426VWD1n4HaOcRNCUiXoN9ZAr2LYT5nGpOyLM8NbBSad02GvuTLz0Zsxdn7JnWHpsh6gKXfEvlnM9Xv5aea8hxasqrhXmkT3DDqs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6198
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

On Tue, Dec 01, 2026 at 03:49:07PM -0800, Matthew Brost wrote:
>Introduce xe_res_first_iova() to walk a buffer that was DMA mapped using
>the IOVA-based DMA API (dma_iova_try_alloc() and friends). Such a mapping
>is described by a struct dma_iova_state and is a single contiguous IOVA
>range, so the cursor walks it as one segment.
>
>Add an is_iova flag to struct xe_res_cursor to distinguish this case.
>When set, xe_res_dma() returns the IOVA backing the current position
>(state->addr + cursor offset), xe_res_next() advances within the single
>contiguous segment, and xe_res_is_vram() returns false since IOVA
>mappings never point to same-device VRAM.
>
>The flag is explicitly cleared in the existing xe_res_first(),
>xe_res_first_sg() and xe_res_first_dma() initializers so stale stack
>values cannot leak into the new path.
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
>Reviewed-by: Matthew Auld <matthew.auld@intel.com>

NIT..missing patch verion history,
but LGTM.
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>

>---
> drivers/gpu/drm/xe/xe_res_cursor.h | 52 +++++++++++++++++++++++++++++-
> 1 file changed, 51 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_res_cursor.h b/drivers/gpu/drm/xe/xe_res_cursor.h
>index c3a037e5f34e..b3ff92b4d837 100644
>--- a/drivers/gpu/drm/xe/xe_res_cursor.h
>+++ b/drivers/gpu/drm/xe/xe_res_cursor.h
>@@ -24,6 +24,7 @@
> #ifndef _XE_RES_CURSOR_H_
> #define _XE_RES_CURSOR_H_
>
>+#include <linux/dma-mapping.h>
> #include <linux/scatterlist.h>
>
> #include <drm/drm_pagemap.h>
>@@ -67,6 +68,12 @@ struct xe_res_cursor {
> 	u64 dma_start;
> 	/** @dma_seg_size: Size of the current DMA segment. */
> 	u64 dma_seg_size;
>+	/**
>+	 * @is_iova: Whether the cursor walks a single contiguous IOVA
>+	 * mapping described by a struct dma_iova_state. When true, the
>+	 * DMA address is @dma_start + @start and never points to VRAM.
>+	 */
>+	bool is_iova;
> };
>
> static struct gpu_buddy *xe_res_get_buddy(struct ttm_resource *res)
>@@ -93,6 +100,7 @@ static inline void xe_res_first(struct ttm_resource *res,
> {
> 	cur->sgl = NULL;
> 	cur->dma_addr = NULL;
>+	cur->is_iova = false;
> 	if (!res)
> 		goto fallback;
>
>@@ -224,6 +232,7 @@ static inline void xe_res_first_sg(const struct sg_table *sg,
> 	cur->dma_addr = NULL;
> 	cur->sgl = sg->sgl;
> 	cur->mem_type = XE_PL_TT;
>+	cur->is_iova = false;
> 	__xe_res_sg_next(cur);
> }
>
>@@ -256,6 +265,40 @@ static inline void xe_res_first_dma(const struct drm_pagemap_addr *dma_addr,
> 	__xe_res_dma_next(cur);
> 	cur->sgl = NULL;
> 	cur->mem_type = XE_PL_TT;
>+	cur->is_iova = false;
>+}
>+
>+/**
>+ * xe_res_first_iova() - initialize a xe_res_cursor with a dma_iova_state
>+ *
>+ * @state: struct dma_iova_state describing a single contiguous IOVA mapping
>+ * @start: Start of the range
>+ * @size: Size of the range
>+ * @cur: cursor object to initialize
>+ *
>+ * Start walking over the range of an allocation that was DMA mapped using the
>+ * IOVA-based DMA API (see dma_iova_try_alloc()). Such a mapping is a single
>+ * contiguous IOVA range, so the cursor walks it as one segment. Subsequent
>+ * calls to xe_res_next() advance within that range and xe_res_dma() returns
>+ * the IOVA backing the current position. xe_res_is_vram() always returns false
>+ * for such a cursor.
>+ */
>+static inline void xe_res_first_iova(struct dma_iova_state *state,
>+				     u64 start, u64 size,
>+				     struct xe_res_cursor *cur)
>+{
>+	XE_WARN_ON(!state);
>+	XE_WARN_ON(start + size > dma_iova_size(state));
>+
>+	cur->node = NULL;
>+	cur->start = start;
>+	cur->remaining = size;
>+	cur->size = size;
>+	cur->dma_addr = NULL;
>+	cur->sgl = NULL;
>+	cur->dma_start = state->addr;
>+	cur->mem_type = XE_PL_TT;
>+	cur->is_iova = true;
> }
>
> /**
>@@ -284,6 +327,10 @@ static inline void xe_res_next(struct xe_res_cursor *cur, u64 size)
> 		return;
> 	}
>
>+	/* IOVA cursors are a single segment, fully consumed by the above. */
>+	if (XE_WARN_ON(cur->is_iova))
>+		return;
>+
> 	if (cur->dma_addr) {
> 		cur->start += size;
> 		__xe_res_dma_next(cur);
>@@ -335,7 +382,7 @@ static inline void xe_res_next(struct xe_res_cursor *cur, u64 size)
>  */
> static inline u64 xe_res_dma(const struct xe_res_cursor *cur)
> {
>-	if (cur->dma_addr)
>+	if (cur->is_iova || cur->dma_addr)
> 		return cur->dma_start + cur->start;
> 	else if (cur->sgl)
> 		return sg_dma_address(cur->sgl) + cur->start;
>@@ -352,6 +399,9 @@ static inline u64 xe_res_dma(const struct xe_res_cursor *cur)
>  */
> static inline bool xe_res_is_vram(const struct xe_res_cursor *cur)
> {
>+	if (cur->is_iova)
>+		return false;
>+
> 	if (cur->dma_addr)
> 		return cur->dma_addr->proto == XE_INTERCONNECT_VRAM;
>
>-- 
>2.34.1
>
