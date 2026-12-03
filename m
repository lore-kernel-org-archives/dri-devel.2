Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DC9606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eTq6hoB4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B46FE10E52D;
	Thu,  3 Dec 2026 00:25:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3563710E210;
 Thu,  3 Dec 2026 00:25:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796257546; x=1827793546;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=b9Df4eqKThf0amy2GDaBf0ltrrwiyOwW1xiTVgDtC7E=;
 b=eTq6hoB4o8/eZv6kAeTRB6JuF7F/hyNsJWbqJ6GFyzVFccqgDuxWxe9D
 36Kr/kH0mCV97Dffha919N5migvklPstqL490lWzT2OyRPdtixtfaoHv/
 M6CHfDKti/9nWX5BcRZm0GQqTyvHLb+nhZkMvKNu2VBsUVlzN9Zsmqd19
 4K5AUE0r3LYw906mc31GjeWeJ3+QVwhNbeYihRmqQNYYuMGUYdVgjxS+C
 GlqncxjQKlrCV6WhYr3fP/Ce9DKSlANQlMu77RsChFgdSuC3H8tnojtag
 CKpmGoP2+qKLFKY32Uq0cIRatfQ4PSHY6E4Y2eAAdNHDvsqMYRS6yHaKr Q==;
X-CSE-ConnectionGUID: aaoXFKsyQjiVzndnh8hKiA==
X-CSE-MsgGUID: 6yo1L394QW2vgqWLy5zxUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5110848"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5110848"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 16:25:45 -0800
X-CSE-ConnectionGUID: PkYi84ejRpeySmM8Kf29QA==
X-CSE-MsgGUID: VVk4Gb7RQ2C923T7mmgGbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13482323"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 16:25:45 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 16:25:44 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 16:25:44 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.63) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 16:25:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nIde3jXuC7Usx8voaOHLV1fWROS7bKOx2POTIZxPpJ5eIgHASLcVgjpFP/00trqQZmPKwPvPBQUUJDdVEfxt8l1Sl4mtf5UZFXIoAXPMRvhw5UjcFtGBTqZBSa6caTuK4B82AXBFXXPv/MweeqXfx2ytBH9YpxQrPkLlnqzYFTQNU4FXakEgek0NoBq4aYOuiiTKDCS73MHPVDjQ+YniV6D725VMTWsHDSPmK2i5Alyl2PqAuLoDGHsyfwVW5JLzaOJd8o6SwL2UYFpOzhr68z5wM+nQaVBRmgQ232lD64XZnTWq1O3LxDXwPqMirYDt8uZvP8E+tF2uM4qU1Opm9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OvkGLuQ4xythLosGB7N2d6f/srNRpWlYjIEG2vNEXRA=;
 b=j8FxyEITpHcgdNTjUMOXdJpAM0mRraVBWLC8fRR3nvCdh/VK5IKicqRraaI81Q3h3/6QArF0gr0Hvo1VNvwo+TrMfEbK8T5BJKrRKbJwLK7k5WJVSt+ZFHqRte5mk8DqEXt6u4mWkvrArOaVUncvtNKt7f920vgn94jWuT7T9iPAErB0njN1h/n1airJaj4SQywpbnB3FAW7inf7YTMSYCykaVYyQYO/T8ivZ66ve0O9h/ez1LNLVNEl11IhuyPE4HNw4p9/dKapRqv1ZbglZwwSdsq9gNn49fwgeaG+/LmX1TyYYW/zonAKSeETg/f2CIpIYHQ7/Q+WUffjNI1OyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM6PR11MB4674.namprd11.prod.outlook.com (2603:10b6:5:2a0::9) by
 LV8PR11MB8512.namprd11.prod.outlook.com (2603:10b6:408:1e7::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 00:25:35 +0000
Received: from DM6PR11MB4674.namprd11.prod.outlook.com
 ([fe80::f7d0:9b40:6fe7:70a]) by DM6PR11MB4674.namprd11.prod.outlook.com
 ([fe80::f7d0:9b40:6fe7:70a%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 00:25:34 +0000
Date: Wed, 2 Dec 2026 16:25:31 -0800
From: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Natalie Vock <nat@pixelcluster.dev>, Arun Pravin
 <arunpravin.paneerselvam@amd.com>
Subject: Re: [PATCH v5 13/36] drm/xe: Add debugfs stats for DMA-mapped pages
 per order
Message-ID: <axC2-z889iKLRm6O@nvishwa1-desk>
References: <20261202233323.3743190-1-matthew.brost@intel.com>
 <20261202233323.3743190-14-matthew.brost@intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202233323.3743190-14-matthew.brost@intel.com>
X-ClientProxiedBy: BY3PR03CA0014.namprd03.prod.outlook.com
 (2603:10b6:a03:39a::19) To DM6PR11MB4674.namprd11.prod.outlook.com
 (2603:10b6:5:2a0::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM6PR11MB4674:EE_|LV8PR11MB8512:EE_
X-MS-Office365-Filtering-Correlation-Id: 5046587d-2e04-4c2b-0017-08df50d3f246
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|11063799006|4143699003|6133799003|261009221227099003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261022075727099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: nE2jA/fIbtkEmAGVkW+RJnBDxMaqnImfHxtXBNDTcp76mo/iTg/1LpXVFwT/KrYK1GEvzk/oIt5GObFuiwasu6BO27kYhuK5VAl+gtsmq0Kqd53uVBQreGY7Z3PenfwP2FI+GWl72FlGi0Ums1LloZ9/dFysrd15xrvTCS2dH0rUSDUijST1TeBCtUdKvI7g+iGwmdxdpslBBd4ElPBG5jDONDMlzZo5DDdDAVzmqJBIjw7+6pRUvaTqxPtibvcIYQGowjHvfZ1jynYRGGdCi3jGCbUS619fAVvC3QilQ/TWc4tODPe1+NhSDsZtaJvgdYMaKgLmBWGUtiFZ5nbTELRA1koXII+cWZlsWM4IjUtU39zGcx3y2Znnv65iqkKfeh2YzVBSus8MFhNz6SwXUqBVY4XZh4HDpYIri8fzwzWF0fukUhoMaIUbCnV4rNwDs6MehZp7GPJWlY/6Gj9ikgqxeSGwTcJfteJj4Aea2BPyQLUUTzf7FABNQ4SZoQKDqg62VWdZpEpphJ0T1srF1dw/ZWe8d+7F2tHFPDxhyzKIZvV/sUS+DD9vUB/aM0iMXpO/gxwLPf661jZjCFfb+s6srCFIscdfIHo00VUgnMgU1irH5jnify3t8192JwUBjPNG1mvHEOE4F3M26CyR95mddovMVTjV1JYIG58j2Qo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB4674.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(11063799006)(4143699003)(6133799003)(261009221227099003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?tYDoK0erQsK0NZMFHDRuE0/1lBzP8JM9gIIRzLZrBMU7K+GCIp46aGkpPu?=
 =?iso-8859-1?Q?/2t3O4OzHx2Cs0W8ompz2nFyVd/8v9VRFBgCX1MY6E4AQ6qEuEZKnlmATB?=
 =?iso-8859-1?Q?BBjrRa3Xu6k5XR8trFg80yKOBHY2XbCazfHeQYs3BDNIUKwwIYc+cVJR67?=
 =?iso-8859-1?Q?F4fHn4EhzU9gKq0LEDHHAVFDSevQMZOfYlDTLdSoaJI6NWZMmUx2eXfeBL?=
 =?iso-8859-1?Q?IlDhQa9CWkSTK4ZMFZh42sYtQ3+Yg9LC06htjQAUrrn+lmL/kuUy6QKWkN?=
 =?iso-8859-1?Q?9HTxsXycQc1dm0KI3eRlzIweSlXuJ1z3O2K/0fwprQYh8rcm8YpRNMa5+b?=
 =?iso-8859-1?Q?6DLtkg451kTHBypHVihXc4L0ZRhEKm3irizAplymKRXiVok5o7qo53Ur35?=
 =?iso-8859-1?Q?v2xWX/BDUi7JAy6GrkLi2s8aWV5KURtBV9XFZfsPa+OIVHODU+GoU88aPT?=
 =?iso-8859-1?Q?bD1WWSl46zvvZ5bfUKQCsEkyVToEQQHrTF5n3u9AeGqyBEPGd307id8u8h?=
 =?iso-8859-1?Q?sbO4iZfK1wqONyVOWV3klkk1jPnLC7vdE6ibJS1aDv3Tz9ka7jFiDNwOyh?=
 =?iso-8859-1?Q?pRwITZVCvTsRsgCbkjOPDL3UGEqBnWraJX+W+VztE33c9ZshWLKi5v17c6?=
 =?iso-8859-1?Q?x4S82XUci385TkWVwYYIibXVDMsLNHeocMR5iBc8eUkpLOxuekxueyhwdr?=
 =?iso-8859-1?Q?7e7GyiRqBZ49rvFIZ2xtklKwtNvvVR1bPXC2FNrU61mdK1KBgd50Bo/hfv?=
 =?iso-8859-1?Q?GEvlo/0LZ77xMsl+iwly3EmJBReuDRz6nns85sglEPMhBOZnSAf/IJI2Pp?=
 =?iso-8859-1?Q?kOlG9E496CejxVPGww7iX/dZHQ/azy0h5jtXMxKJKIkFhkCTJL8B3kKd6j?=
 =?iso-8859-1?Q?nhwoyH+kbFgrC0pkN1JYLX07Mdg7I1T3A7lpT/dOTPIz7W3PA0HIbzCzKF?=
 =?iso-8859-1?Q?xHQfOm7zc95N0b/1TXnOeV0WhiOiuy1R8cQNA6hO8QltCQFnpupKYld6nT?=
 =?iso-8859-1?Q?+Wg/eTdt+/W0gUEmEK4WSkK0U19DEYkOaab+PrQtCgBYAaiIB8JPkQJULU?=
 =?iso-8859-1?Q?LzkeZLlI11QfyaOWN6qBGA9/z9idjbaCj792+5+5KkcwvJvvG4UxrkzWG3?=
 =?iso-8859-1?Q?1X6eHYDxgvP/LVp16CoqXnOcCwnVX6R1MqEc1pX2ZM4ozNgBNCQVN7iGSp?=
 =?iso-8859-1?Q?t/SGA6W+ZJQ77yLtQV8jtQN6+zWbUehUpGIrpE8gyIVi78YHGclpBY8fGb?=
 =?iso-8859-1?Q?ZHbDa9RYy2xNowtrodnhbG7y9w8PcZOjOIX4YpetaH4/du2g2bylZEasv2?=
 =?iso-8859-1?Q?3Vvf9SFtuVSpWGYeLtb1xbfyqXJBWe/Elj9JbibwFTxr4w4dGh/Cqqsh65?=
 =?iso-8859-1?Q?v5H6bbCu1FVcsqUgfAbbHyp0IezzoY6zl6JwtRnn4oHvhJ7HjFcZQzRF5N?=
 =?iso-8859-1?Q?9Inz4B4bN4ywmMpdBDWjS2WlqxLatLof8vZZsoqkfFlcL1klCyWyqkuA3b?=
 =?iso-8859-1?Q?7phURq63xizUpLsA9ThwbbJbrts1JiubKFFhkc23bPHsZrWRY4WHQUqEde?=
 =?iso-8859-1?Q?g1pk7/7/3plK5J+5s0kKfTaxcTkOlhbEqKrrt6V39MrmWqVQeisf88ZEXY?=
 =?iso-8859-1?Q?7gUGsCPIARotJmdcn2Zd6O6RQhpcI3pZ9Qz8ofDCzpsF/76nFpxjbMjuo4?=
 =?iso-8859-1?Q?UdcPMlhl14e3okqmaxCfdbkWRwMUZ3jzMA+dLR/QE1uKhxdQzCGz4/ozYn?=
 =?iso-8859-1?Q?S0SAAEB1uzdqrCYuUyBO6uCNCCzdJHdbxEXddGLJZl8KpF5Ftw7ybu7Bl0?=
 =?iso-8859-1?Q?vyGXUIAHL9GXrOrP26Zk/RhOnSwlWo+PNLGmmiTJw1bapUs6oS34?=
X-Exchange-RoutingPolicyChecked: S6FGAyota/icVRkYggNofmJm12cFzBcH9ZNX+rps2LOO5IbAzGH/7upF6/BS9L+p2xSzCo3hDLBMgeMKW6JsSt8JAoWfnp0WexGwuMF1gl7r/J5jXvQdBrnLBLcZil+3qVXA1YBW5iydJRgNVXPxBIQpJICDePOsverbReZjmsgwcmxhoagbyc3B8Z+qI+UYNT2O45SLT+u3mXOWLgS2JyanmjdrT7IyhQiEnSARFFrDnvuzU+T63oG5YJFxt+1FOLK+BxBt31YrjquUUBmy29KfwMM2JsGVflNxvIGccUOSn32vYhCHvEPmLYykWJBx1EtSBTg/eHEbg53PCz5kNw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5046587d-2e04-4c2b-0017-08df50d3f246
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB4674.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 00:25:34.8650 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lz1uV5LqcglOh1WgjAoiZUV+BWo5/h5oymlRHE5nPeMFTmfiZq4Upbhth+S6TdVCQIIXhxy6+Pu1ZKO+g5EriW6/A7AHSEw9OD7ERIP17BXLa/ozmolSf9ocEpXAs/Ah
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8512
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

On Wed, Dec 02, 2026 at 03:33:00PM -0800, Matthew Brost wrote:
>From: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>
>Expose per-page-order DMA mapping counts for the system memory that the
>xe driver maps for GPU access, split into two categories: TTM buffer
>objects, and the GPU SVM / userptr ranges (which share a single
>drm_gpusvm instance per VM).
>
>The stats are visible at:
>
>  <debugfs>/dri/<N>/dma_mapped_pages
>
>and are broken out into two rows (bo, svm/userptr), one column per page
>order, mirroring the layout of the TTM pool page_pool stat.
>
>For TTM BOs the per-order counts are derived from the DMA scatter-gather
>table: each mapped segment is physically contiguous, so its page count is
>split into the largest power-of-two runs (a segment of N pages contributes
>a 2^k chunk for the largest k with 2^k <= N, repeated for the remainder).
>Driving the accounting off the sg table rather than the pages[] array keeps
>it correct even when pages[] entries are cleared while still DMA-mapped,
>as happens on the defrag page-borrowing path. Dma-buf BOs are not
>accounted for in dma_mapped_pages stats.
>
>For the SVM and userptr ranges the accounting is driven by the
>drm_gpusvm @dma_map_account callback, which fires once per dma_addr[]
>entry at the exact point the entry is DMA-mapped and unmapped. This
>makes the accounting symmetric by construction and avoids driver-side
>walks that could drift across migration, partial unmaps and the iova vs
>non-iova paths. Only DRM_INTERCONNECT_SYSTEM entries are real DMA maps
>and counted; device interconnect (VRAM, P2P) entries are skipped, so the
>counter reflects only system pages actually mapped through the DMA layer.
>
>The callback is shared between the full SVM instance (fault mode) and the
>core drm_gpusvm_pages-only instance used for userptr, so userptr
>mappings are accounted in both the CONFIG_DRM_XE_GPUSVM=y and =n (but
>CONFIG_DRM_GPUSVM=y) configurations, into the same svm/userptr counter.
>
>Since the counts are only ever consumed through debugfs, gate the counter
>storage and all accounting on CONFIG_DEBUG_FS so that builds without
>debugfs carry no extra atomic traffic or device state; the drm_gpusvm
>callback is simply left unregistered in that case.
>
>On device teardown assert that every counter has returned to zero, to
>catch any unbalanced accounting (a leaked DMA mapping) during testing.
>
>Cc: Natalie Vock <nat@pixelcluster.dev>
>Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
>Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>Signed-off-by: Matthew Brost <matthew.brost@intel.com>
>---
> drivers/gpu/drm/xe/xe_bo.c           | 53 ++++++++++++++++++++---
> drivers/gpu/drm/xe/xe_debugfs.c      | 26 ++++++++++++
> drivers/gpu/drm/xe/xe_device.c       | 24 +++++++++++
> drivers/gpu/drm/xe/xe_device_types.h | 17 ++++++++
> drivers/gpu/drm/xe/xe_svm.c          |  8 +++-
> drivers/gpu/drm/xe/xe_svm.h          |  4 +-
> drivers/gpu/drm/xe/xe_userptr.c      | 63 ++++++++++++++++++++++++++++
> drivers/gpu/drm/xe/xe_userptr.h      |  7 ++++
> 8 files changed, 194 insertions(+), 8 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
>index c89b39b503fe..ff5610ba4b74 100644
>--- a/drivers/gpu/drm/xe/xe_bo.c
>+++ b/drivers/gpu/drm/xe/xe_bo.c
>@@ -398,6 +398,50 @@ struct xe_ttm_tt {
> 	bool purgeable;
> };
>
>+/*
>+ * xe_tt_account_dma_pages - account DMA-mapped tt pages per order
>+ * @xe: the xe device
>+ * @xe_tt: the xe_ttm_tt whose sg table to walk
>+ * @sign: +1 to add, -1 to subtract
>+ *
>+ * Walk the tt's DMA scatter-gather table and split each (physically
>+ * contiguous) segment into the largest power-of-two page runs: a segment of N
>+ * pages contributes a 2^k chunk for the largest k with 2^k <= N, repeated for
>+ * the remainder. Accumulate the count of 2^k pages into
>+ * xe->mem.dma_mapped_pages[k]. Driving this off the sg table rather than
>+ * tt->pages keeps the accounting correct even when pages[] entries are cleared
>+ * while still DMA-mapped (e.g. the defrag page-borrowing path).
>+ */
>+#if IS_ENABLED(CONFIG_DEBUG_FS)
>+static void xe_tt_account_dma_pages(struct xe_device *xe,
>+				    struct xe_ttm_tt *xe_tt, int sign)
>+{
>+	struct scatterlist *sg;
>+	unsigned int i;
>+
>+	for_each_sgtable_sg(xe_tt->sg, sg, i) {
>+		unsigned long nr_pages = sg->length >> PAGE_SHIFT;
>+
>+		while (nr_pages) {
>+			unsigned int order = min_t(unsigned int,
>+						   __fls(nr_pages),
>+						   MAX_PAGE_ORDER);
>+			unsigned long chunk = 1UL << order;
>+
>+			atomic_long_add((long)chunk * sign,
>+					&xe->mem.dma_mapped_pages[order]);

NIT...'chunk' here uses 'order' which is clamped value.
In xe_userptr_dma_map_account(), '1UL << addr->order' is used and
addr->order is not clamped. I think it is fine, just that this
asymmetry may raise eyebrows.

>+
>+			nr_pages -= chunk;
>+		}
>+	}
>+}
>+#else
>+static void xe_tt_account_dma_pages(struct xe_device *xe,
>+				    struct xe_ttm_tt *xe_tt, int sign)
>+{
>+}
>+#endif
>+
> static int xe_tt_map_sg(struct xe_device *xe, struct ttm_tt *tt)
> {
> 	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
>@@ -427,6 +471,7 @@ static int xe_tt_map_sg(struct xe_device *xe, struct ttm_tt *tt)
> 		return ret;
> 	}
>
>+	xe_tt_account_dma_pages(xe, xe_tt, 1);
> 	return 0;
> }
>
>@@ -435,6 +480,7 @@ static void xe_tt_unmap_sg(struct xe_device *xe, struct ttm_tt *tt)
> 	struct xe_ttm_tt *xe_tt = container_of(tt, struct xe_ttm_tt, ttm);
>
> 	if (xe_tt->sg) {
>+		xe_tt_account_dma_pages(xe, xe_tt, -1);
> 		dma_unmap_sgtable(xe->drm.dev, xe_tt->sg,
> 				  DMA_BIDIRECTIONAL, 0);
> 		sg_free_table(xe_tt->sg);
>@@ -1890,11 +1936,8 @@ int xe_bo_dma_unmap_pinned(struct xe_bo *bo)
> 			ttm_bo->sg = NULL;
> 			xe_tt->sg = NULL;
> 		} else if (xe_tt->sg) {
>-			dma_unmap_sgtable(ttm_to_xe_device(ttm_bo->bdev)->drm.dev,
>-					  xe_tt->sg,
>-					  DMA_BIDIRECTIONAL, 0);
>-			sg_free_table(xe_tt->sg);
>-			xe_tt->sg = NULL;
>+			xe_tt_unmap_sg(ttm_to_xe_device(ttm_bo->bdev),
>+				       &xe_tt->ttm);
> 		}
> 	}
>
>diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
>index bc62d1054d29..be533435097f 100644
>--- a/drivers/gpu/drm/xe/xe_debugfs.c
>+++ b/drivers/gpu/drm/xe/xe_debugfs.c
>@@ -8,6 +8,7 @@
> #include <linux/array_size.h>
> #include <linux/bits.h>
> #include <linux/debugfs.h>
>+#include <linux/mmzone.h>
> #include <linux/fault-inject.h>
> #include <linux/string_helpers.h>
>
>@@ -349,6 +350,28 @@ static int dgfx_pcie_link_residencies_show(struct seq_file *m, void *data)
> 	return 0;
> }
>
>+static int dma_mapped_pages_show(struct seq_file *m, void *data)
>+{
>+	struct xe_device *xe = m->private;
>+	unsigned int i;
>+
>+	seq_printf(m, "%-11s ", "");
>+	for (i = 0; i < NR_PAGE_ORDERS; i++)
>+		seq_printf(m, " ---%2u---", i);
>+	seq_printf(m, "\n%-11s:", "bo");
>+	for (i = 0; i < NR_PAGE_ORDERS; i++)
>+		seq_printf(m, " %8ld",
>+			   atomic_long_read(&xe->mem.dma_mapped_pages[i]));
>+	seq_printf(m, "\n%-11s:", "svm/userptr");
>+	for (i = 0; i < NR_PAGE_ORDERS; i++)
>+		seq_printf(m, " %8ld",
>+			   atomic_long_read(&xe->mem.dma_mapped_pages_svm[i]));
>+	seq_puts(m, "\n");
>+
>+	return 0;
>+}
>+DEFINE_SHOW_ATTRIBUTE(dma_mapped_pages);
>+
> static const struct drm_info_list debugfs_list[] = {
> 	{"info", info, 0},
> 	{ .name = "sriov_info", .show = sriov_info, },
>@@ -768,6 +791,9 @@ void xe_debugfs_register(struct xe_device *xe)
>
> 	xe_ttm_vram_debugfs_init(xe, root);
>
>+	debugfs_create_file("dma_mapped_pages", 0444, root, xe,
>+			    &dma_mapped_pages_fops);
>+
> 	for_each_tile(tile, xe, tile_id)
> 		xe_tile_debugfs_register(tile);
>
>diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
>index 86de5f183c0a..781324ef950d 100644
>--- a/drivers/gpu/drm/xe/xe_device.c
>+++ b/drivers/gpu/drm/xe/xe_device.c
>@@ -382,6 +382,28 @@ bool xe_device_is_admin_only(const struct xe_device *xe)
> /* Number of allocated struct xe_device */
> static atomic_t xe_device_count;
>
>+#if IS_ENABLED(CONFIG_DEBUG_FS)
>+static void xe_device_assert_dma_pages_zero(struct xe_device *xe)
>+{
>+	unsigned int i;
>+
>+	/*
>+	 * All BOs, userptr VMAs and SVM ranges must have been torn down by the
>+	 * time the device is destroyed, so every DMA-mapped-pages counter must
>+	 * have returned to zero. A non-zero value indicates unbalanced
>+	 * accounting, i.e. a missing unmap-side decrement.
>+	 */
>+	for (i = 0; i < NR_PAGE_ORDERS; i++) {
>+		xe_assert(xe, !atomic_long_read(&xe->mem.dma_mapped_pages[i]));
>+		xe_assert(xe, !atomic_long_read(&xe->mem.dma_mapped_pages_svm[i]));
>+	}
>+}
>+#else
>+static void xe_device_assert_dma_pages_zero(struct xe_device *xe)
>+{
>+}
>+#endif
>+
> static void xe_device_destroy(struct drm_device *dev, void *dummy)
> {
> 	struct xe_device *xe = to_xe_device(dev);
>@@ -405,6 +427,8 @@ static void xe_device_destroy(struct drm_device *dev, void *dummy)
>
> 	ttm_device_fini(&xe->ttm);
>
>+	xe_device_assert_dma_pages_zero(xe);
>+
> 	if (atomic_dec_and_test(&xe_device_count))
> 		wake_up_var(&xe_device_count);
> }
>diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
>index e4e2fba44c8e..f00fc544d21c 100644
>--- a/drivers/gpu/drm/xe/xe_device_types.h
>+++ b/drivers/gpu/drm/xe/xe_device_types.h
>@@ -6,6 +6,7 @@
> #ifndef _XE_DEVICE_TYPES_H_
> #define _XE_DEVICE_TYPES_H_
>
>+#include <linux/mmzone.h>
> #include <linux/pci.h>
> #include <linux/workqueue.h>
>
>@@ -307,6 +308,22 @@ struct xe_device {
> 		struct xe_shrinker *shrinker;
> 		/** @mem.stolen_mgr: stolen memory manager. */
> 		struct xe_ttm_stolen_mgr *stolen_mgr;
>+#if IS_ENABLED(CONFIG_DEBUG_FS)
>+		/**
>+		 * @mem.dma_mapped_pages: number of DMA-mapped pages per page
>+		 * order currently live for this device, for TTM BOs. Only
>+		 * accounted when CONFIG_DEBUG_FS is enabled, since it is solely
>+		 * exposed through debugfs.
>+		 */
>+		atomic_long_t dma_mapped_pages[NR_PAGE_ORDERS];
>+		/**
>+		 * @mem.dma_mapped_pages_svm: number of DMA-mapped pages per
>+		 * page order currently live for this device, for SVM ranges
>+		 * and userptr VMAs (both share a single drm_gpusvm instance).
>+		 * Only accounted when CONFIG_DEBUG_FS is enabled.
>+		 */
>+		atomic_long_t dma_mapped_pages_svm[NR_PAGE_ORDERS];
>+#endif
> 	} mem;
>
> 	/** @sriov: device level virtualization data */
>diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
>index bc6902b5bf57..3f90b8314132 100644
>--- a/drivers/gpu/drm/xe/xe_svm.c
>+++ b/drivers/gpu/drm/xe/xe_svm.c
>@@ -24,6 +24,7 @@
> #include "xe_tile.h"
> #include "xe_tlb_inval.h"
> #include "xe_ttm_vram_mgr.h"
>+#include "xe_userptr.h"
> #include "xe_vm.h"
> #include "xe_vm_types.h"
> #include "xe_vram_types.h"
>@@ -850,6 +851,9 @@ static const struct drm_gpusvm_ops gpusvm_ops = {
> 	.range_alloc = xe_svm_range_alloc,
> 	.range_free = xe_svm_range_free,
> 	.invalidate = xe_svm_invalidate,
>+#if IS_ENABLED(CONFIG_DEBUG_FS)
>+	.dma_map_account = xe_userptr_dma_map_account,
>+#endif
> };
>
> static const unsigned long fault_chunk_sizes[] = {
>@@ -947,8 +951,8 @@ int xe_svm_init(struct xe_vm *vm)
> 		}
> 	} else {
> 		err = drm_gpusvm_init(&vm->svm.gpusvm, "Xe SVM (simple)",
>-				      NULL, 0, 0, 0, NULL,
>-				      NULL, 0);
>+				      NULL, 0, 0, 0,
>+				      xe_userptr_gpusvm_ops_get(), NULL, 0);
> 		if (err)
> 			goto out_err;
> 	}
>diff --git a/drivers/gpu/drm/xe/xe_svm.h b/drivers/gpu/drm/xe/xe_svm.h
>index ffc1cc808102..f8b908a74ba9 100644
>--- a/drivers/gpu/drm/xe/xe_svm.h
>+++ b/drivers/gpu/drm/xe/xe_svm.h
>@@ -249,6 +249,7 @@ struct drm_pagemap *xe_drm_pagemap_from_fd(int fd, u32 region_instance);
>
> #else
> #include <linux/interval_tree.h>
>+#include "xe_userptr.h"
> #include "xe_vm.h"
>
> struct drm_pagemap_addr;
>@@ -296,7 +297,8 @@ int xe_svm_init(struct xe_vm *vm)
> {
> #if IS_ENABLED(CONFIG_DRM_GPUSVM)
> 	return drm_gpusvm_init(&vm->svm.gpusvm, "Xe SVM (simple)",
>-			       NULL, 0, 0, 0, NULL, NULL, 0);
>+			       NULL, 0, 0, 0,
>+			       xe_userptr_gpusvm_ops_get(), NULL, 0);
> #else
> 	return 0;
> #endif
>diff --git a/drivers/gpu/drm/xe/xe_userptr.c b/drivers/gpu/drm/xe/xe_userptr.c
>index 39806ca9f54a..28770bffeced 100644
>--- a/drivers/gpu/drm/xe/xe_userptr.c
>+++ b/drivers/gpu/drm/xe/xe_userptr.c
>@@ -8,9 +8,72 @@
>
> #include <linux/mm.h>
>
>+#include <drm/drm_pagemap.h>
>+
> #include "xe_tlb_inval.h"
> #include "xe_trace_bo.h"
>
>+#if IS_ENABLED(CONFIG_DEBUG_FS)
>+/*
>+ * xe_userptr_dma_map_account() - drm_gpusvm DMA-mapping accounting callback
>+ * @gpusvm: The GPU SVM the mapping belongs to
>+ * @addr: The address descriptor of the chunk being (un)mapped
>+ * @sign: +1 when @addr was DMA-mapped, -1 when it is being unmapped
>+ *
>+ * Account, per page order, the system-memory pages DMA-mapped for GPU access
>+ * through the drm_gpusvm_pages instance shared by userptr (and, in fault mode,
>+ * SVM). Only DRM_INTERCONNECT_SYSTEM entries are real DMA maps and counted;
>+ * device interconnect (VRAM, P2P) entries are skipped. The counts are solely
>+ * exposed through debugfs, so the callback is only registered when
>+ * CONFIG_DEBUG_FS is enabled.
>+ */
>+void xe_userptr_dma_map_account(struct drm_gpusvm *gpusvm,
>+				const struct drm_pagemap_addr *addr,
>+				int sign)
>+{
>+	struct xe_vm *vm = container_of(gpusvm, struct xe_vm, svm.gpusvm);

NIT...should gpusvm_to_vm() be moved from xe_svm.c to xe_svm.h and used here
instead?

In anycase,
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>

Niranjana

>+	unsigned int order = addr->order;
>+
>+	if (addr->proto != DRM_INTERCONNECT_SYSTEM)
>+		return;
>+
>+	/*
>+	 * The CPU-PTE map order reported by hmm can exceed MAX_PAGE_ORDER
>+	 * (e.g. an order-18 1GB mapping), so clamp the array index to avoid an
>+	 * out-of-bounds access. Clamping is symmetric across the +1/-1 calls,
>+	 * so the per-order counters stay balanced.
>+	 */
>+	order = min(order, (unsigned int)NR_PAGE_ORDERS - 1);
>+
>+	atomic_long_add((long)(1UL << addr->order) * sign,
>+			&vm->xe->mem.dma_mapped_pages_svm[order]);
>+}
>+
>+static const struct drm_gpusvm_ops xe_userptr_gpusvm_ops = {
>+	.dma_map_account = xe_userptr_dma_map_account,
>+};
>+#endif
>+
>+/**
>+ * xe_userptr_gpusvm_ops_get() - Accounting ops for the simple gpusvm instance
>+ *
>+ * The core drm_gpusvm_pages-only instance used for userptr (and, in fault
>+ * mode, shared with SVM) is initialised with these ops so that DMA-mapped
>+ * system pages are accounted and exposed through debugfs. Returns NULL when
>+ * CONFIG_DEBUG_FS is disabled, in which case no accounting is kept and the
>+ * instance is initialised without ops.
>+ *
>+ * Return: Pointer to the restricted &drm_gpusvm_ops, or NULL.
>+ */
>+const struct drm_gpusvm_ops *xe_userptr_gpusvm_ops_get(void)
>+{
>+#if IS_ENABLED(CONFIG_DEBUG_FS)
>+	return &xe_userptr_gpusvm_ops;
>+#else
>+	return NULL;
>+#endif
>+}
>+
> static void xe_userptr_assert_in_notifier(struct xe_vm *vm)
> {
> 	lockdep_assert(lockdep_is_held_type(&vm->svm.gpusvm.notifier_lock, 0) ||
>diff --git a/drivers/gpu/drm/xe/xe_userptr.h b/drivers/gpu/drm/xe/xe_userptr.h
>index 179f2aca26a3..52d9734ccecc 100644
>--- a/drivers/gpu/drm/xe/xe_userptr.h
>+++ b/drivers/gpu/drm/xe/xe_userptr.h
>@@ -151,6 +151,12 @@ struct xe_userptr {
> };
>
> #if IS_ENABLED(CONFIG_DRM_GPUSVM)
>+
>+#if IS_ENABLED(CONFIG_DEBUG_FS)
>+void xe_userptr_dma_map_account(struct drm_gpusvm *gpusvm,
>+				const struct drm_pagemap_addr *addr, int sign);
>+#endif
>+
> void xe_userptr_remove(struct xe_userptr_vma *uvma);
> int xe_userptr_setup(struct xe_userptr_vma *uvma, unsigned long start,
> 		     unsigned long range);
>@@ -161,6 +167,7 @@ int __xe_vm_userptr_needs_repin(struct xe_vm *vm);
> int xe_vm_userptr_check_repin(struct xe_vm *vm);
> int xe_vma_userptr_pin_pages(struct xe_userptr_vma *uvma);
> int xe_vma_userptr_check_repin(struct xe_userptr_vma *uvma);
>+const struct drm_gpusvm_ops *xe_userptr_gpusvm_ops_get(void);
> #else
> static inline void xe_userptr_remove(struct xe_userptr_vma *uvma) {}
>
>-- 
>2.34.1
>
