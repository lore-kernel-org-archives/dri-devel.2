Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD21606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jtuQk48+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3FACB10E64A;
	Wed,  2 Dec 2026 21:28:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0728610E299;
 Wed,  2 Dec 2026 21:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796246875; x=1827782875;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=JL2wCx03Ig18v2k/5XXmMKt+JqCi2fYWoARILFETOPY=;
 b=jtuQk48+T6lr0uAmrHrlMrthztxdS/FYKJCj/81OiVyuCRU5EfToDfV3
 Uz8MMt0oiLDGtfHwv4aukTfoNOF1L5ZxC2maC+Nlg1gfPeUBK8kfC4S4Q
 w9KLY3cIJeLUdrgEwtu3cB2vRUyKu9OHPKqklbhzj75xMolYNPYxVNjtD
 w5VFEkKWCA+rmN2UpFY0WvRLRQayCMHjpSIZkdaP4GxT9DdOU7MzDrGQO
 +Ii4OU65b94cxIAH2JPq/5Tqn/fG42Wh2hnnXU51/gQuU5HomvLmK9hr6
 ry6uJnjw/CxXIIZcaQjCGZZ54N3BQjxL2mm9guhNI5yUGcsUgZmZkwXvD Q==;
X-CSE-ConnectionGUID: 2ArFOwIfRQ+iEw/oPxTdvA==
X-CSE-MsgGUID: LRWwA0U8Roac7Ju87IsYkg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5083256"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5083256"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 13:27:55 -0800
X-CSE-ConnectionGUID: Lmqvd6MBTIatIK7H94PVfQ==
X-CSE-MsgGUID: 9In37nkZTGaPHeWFdSja4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13565467"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 13:27:55 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:27:54 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 13:27:54 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.71) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:27:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NEnh9uzxITfbaQNhMfVJ1qIPBUeNZq6Eye4c2I1c4gOzR+XhRfS2hQhI4YYmqgzWfnexAt/0830wprg0Psu3n+lh6Z9gEig9KveAonZth/xRJpuuiQg7PFSbZPfoT9wBVDTdfYj7XQLtN1Blq2TAFJRQV9rYZbqUSj0QvowqMmbIcuxnZtQNpZiOGt2pdyXbU5VdpFYNFkRkOsux/a1JchZvjHvWCvNbA4LXGRbjr5RyEwIH1Nzf7D6GvmFA4bKmsc94wYF4ArXAqcbwH42rQO7l6Lhk7ejPsW96zNdhWnifubQpNa4996ZZehz5OKmbgrvINV5xZJea4dx0zjsijQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xxryCYzSk+9kkmseQ7UTD4g5ARiggybndM4Ik26guUg=;
 b=G82cNZ95+71cxG4hp/4IQvBY59wEC0WhyrOSbve/ZjM3JNzldwRircJmiSUjkFEd+k1Fvb/XZXeIpJ6UgxJowmHVgSmH+dEeMLHD4Evo2NPDYdhoNZ/vyM0eqHOZCocBURY8VAN+wlPmSoiWpa4A6sANA00jcJ3eXfwNjd8Hj6PxlPkgBkpGz/+M0c4GZMgNh3ZKBORt6hTdCCEw/a5DkbPQDhjvwNhvxk9RSX7z1p7iEaO3aHx4KGYZem4HeNAIIfSmDzo21BL49wrJ0L7blTi3nrWvwI2ASaky4XExvLnxTQeC/wYeE2OX375q2HkqCptrrdMWSDqD8mJwasaVgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SJ0PR11MB6816.namprd11.prod.outlook.com (2603:10b6:a03:485::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 21:27:51 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 21:27:51 +0000
Date: Wed, 2 Dec 2026 13:27:49 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v4 20/33] drm/xe: Add Kconfig.profile options for BO
 defrag configuration
Message-ID: <axCNVcy1TZOeRP9h@gsse-cloud1.jf.intel.com>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-21-matthew.brost@intel.com>
 <sashiko-outbox-244452@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-244452@kernel.org>
X-ClientProxiedBy: MW4PR04CA0089.namprd04.prod.outlook.com
 (2603:10b6:303:6b::34) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SJ0PR11MB6816:EE_
X-MS-Office365-Filtering-Correlation-Id: c59c9260-e2a6-41c0-5239-08df50bb1e58
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|11063799006|4143699003|261009223027099003|22082099003|6133799003|18002099003|10067099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: tAC5qdKLswtZNitHoG4SlucyWNP9Ez5/IQflnHXJAnwAiZLOgiGcznJxb1lgExzdPcHpWHZ/tJQobpU8Vb8iXcHV2ZrGPh0QpozG5yRdwMCsVQAv/ajgROdfAPYblfip8FTx6K5SmQymDmK+snOpckFx6fjM95Il5u3/8W0RgDGYVi3s52ulM8YoaueMe7bXMNcsBuwdL50Mi5cSpo2AOkDjImsAedKTIeo5CzfxB2rEtlgPoY1yi5QqQZEPtBkn9W7W8w1WoUWSgoInHZ6FZvgeXz39kU56HgCfeh03ZURou4TpHb6xEKk/SnLaTXB6xIwppXQOEx3h+r+oPra6OIkbfiU474DJNxIC5cynNXCbh6iMlsxt0c1CONwwhSGKTqa0gF2NpQpNr1YnOICavzEs4zGaVfHTrfsk8A9Z6W3PcutnySVq2Qrj0jB9N+Gjl+2tKr3/BreHUa12ivnG8GfP6qBdl5UYz92gIsSu6MujcRxXVHOTQzrVBWTe4OfsvKDqTKUjpiJonBR0gtqiXeUv2woZyXfE8i94qqFrqWl73X0IISEl7G96Zrag8eB71rEeEjY/X5yF10A0IrIT4h6HXkP3IaXmsS4ljqq+7S8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(11063799006)(4143699003)(261009223027099003)(22082099003)(6133799003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?wdYm4q4IhYTze/aAT302wTMCG+8tJuVpqLSB+QsRX6V/2Zdu17E6jJPVDN?=
 =?iso-8859-1?Q?+1Gu7x2kUdhbox6zmKvftk2ussqjfn7kTqqx8Tz/TEg99957V78kE3WdHO?=
 =?iso-8859-1?Q?JRHv5bwWrhoucQ6W5wQ4SqsGTxCBIqB0mBEAizrxQLoxENSR++9v4SnpQb?=
 =?iso-8859-1?Q?6Y012kK2VuMaI8iQ4tGlmy2W5b7cwoEi/uM0uUWirOr9z4m8JUtqUk46Be?=
 =?iso-8859-1?Q?iqKP5UXY4lVDMW7unWWRcw3dk0SFYBi0BsABXZ4i9LWQEzA39e9yWTokfb?=
 =?iso-8859-1?Q?t+j8YoWoJ7pmxYNl2FFidZlyzA0783KGDErPObpwIHrn4rqQsPNN/B+D2M?=
 =?iso-8859-1?Q?WbpnEUbERMxwE6zs375OlITqr3uCokjAGJDIN44wtgrDK4Yz3Fa+El9aCY?=
 =?iso-8859-1?Q?oeX54hrTcDuhmzvvO3tMb7FzoAm69bHBG6GxbCNuq7ClZsjIcFqYtZt7QX?=
 =?iso-8859-1?Q?abzWgnM/GVRIfKc1qZgmBfIY6cMLpXoW5oa3BOuZMi2OqGpSK7/Xbi2N8f?=
 =?iso-8859-1?Q?+KvqxL/f8SoDgxAArUKDtByL9MBg9BJYMlKkK+EO/NDfWgzqgqaq6UPS/1?=
 =?iso-8859-1?Q?scyuMp01Cy63otQjhIaVPAapqfh+9UU/yZIcus4TZ8/rLoh2nswimpGqOL?=
 =?iso-8859-1?Q?8YUv3y8oTIB31ORkkjqgvHDhMveIwdoPSzk0K6KLrZFpdTSimxgVv7UZLL?=
 =?iso-8859-1?Q?ceXqIfqKBK7xTxfFvqBnTugZ3sqcGI7XIqwsSp5HnFFhBwgBK+fTwmOcqf?=
 =?iso-8859-1?Q?y+/jgVcnOgw+ClKG/+EHZTOWTDcqC60Rpv05+J7stLhBaCnvS9IP7Lo/YE?=
 =?iso-8859-1?Q?yJ5xGWMQuK32miHZJ9Wz/0P0uUoGfobzEpvwdhcmrwmiMWIY9s8Dr6IXAa?=
 =?iso-8859-1?Q?sBsffSys37dpbqMwiSVDvIgdVRAslG0MLwd1ScV412Mvqw6/T86vLpcS3M?=
 =?iso-8859-1?Q?xITODvSEJtsS0sNTBVJVvQmne08kUnOGXcqJyyW4pLkVbVM8aRv3YNi6En?=
 =?iso-8859-1?Q?LVHWIEMd25fQUvIJQxjNerSNkwhjpk3frYRmjjlYErek2GTFwQurzrg/iu?=
 =?iso-8859-1?Q?i3rrDdotqhshkRNqtThy8E1t+dq+wzMcZhwvncAz2sKMcHjqLseHsx3gO/?=
 =?iso-8859-1?Q?ZIelT4BEKRKDCzklZLkDIh3iH1Mtmiyk3AoS9X82UVQnaKsOUFQenlCr3Z?=
 =?iso-8859-1?Q?kiIF54uuGL9Q5C2mosAGVcYo9sRqa5wCA+XILhq+qbTdyvmNXxgQzJ/+fq?=
 =?iso-8859-1?Q?TcoUb3kYqB0Vx/Z9j30jxP8NCXR7vho9eu1joIIO8V6nUP66T0URBVP2pz?=
 =?iso-8859-1?Q?2xp/1bR3Ud3Mrk/PblKEYSFsU5fnfDaDeeveY9jIpOCr8EuawIISQcO1Uz?=
 =?iso-8859-1?Q?AevsyuYnF6p5+TZdmGBtdLTKF3fJ2eJAjpWAQZIG29tzHpPys8RD+VihI9?=
 =?iso-8859-1?Q?Sr85Z32EtYBcQX+NUL3KsP4w0m4vIH0AZ01ogCWH64Dy7SY7mC2BvoVyKF?=
 =?iso-8859-1?Q?wPwJRdLFBTmnPBAPCMAVUbzLhX993d65/vMCZGY8nKA8kUw3O8tcytZSuD?=
 =?iso-8859-1?Q?pWj/RgLftIVH2P8Ut0Hh9H5cRyeWkoC5pwDMN7zI9ZFE5LBVuEuSNTIvZS?=
 =?iso-8859-1?Q?eNZrSrO6o5LD+OS/+NcV4KT/RIkmjVXxSGIN2i8Kf8XBU79iz+WrY2SCVS?=
 =?iso-8859-1?Q?BYV17anm64yCqgCXwJL6Mg9dVLQr+FB4A+CsJKhDeRvISP7MI+pLxOjK7V?=
 =?iso-8859-1?Q?fZEeHglp8TLIIXJe9FHo3yCpjZY52zNNtzzfNra92A8O6BviiouU0siADZ?=
 =?iso-8859-1?Q?sfVXzyhKsdPuv5w0nAgICJ7txIsgNSY=3D?=
X-Exchange-RoutingPolicyChecked: RlAxoqpyMR/uey+R2bCPOCgJP+Da7R0umt+inq1IqH0vgafQY1X+UnzCkkV4WGrkIreMxWjfsYNXnOA2oafc0Vvr9xC54uqxbPofN+ZVEwpo+aL9ivbL/0buQ1eZLqYmfP3kRo1+lB4saVyaGk+Uf/i0jXqZlZ78RNAA9jntFplITpU7u2EnMGfi1lVXlSkd2B0rPlCbTg6SrvjEBRxlXp1BqCVW3Uxqu1LCc5XgJtlIjMdUdoUhY+9AbvlPsZ+J/lHzSRhUY8RK1QR8W19dERcpPuRgkwsxJgf0js07f6/wETcFjD1qQ9u+Vus4O7RieEuH3RcA+uBeOLgqtv5bDQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: c59c9260-e2a6-41c0-5239-08df50bb1e58
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:27:50.9104 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lUkIvFJ515eIH+R9EyiVx7NpHqBMaXypwSI4Yl60PBVAeesMZfyTb6RGDU9Bn2TkKAGwW8uXK2EY50jsXYDg7A==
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 12:12:06AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/xe: infinite loop in xe_bo_defrag_worker() via
>   xe_bo_defrag_remove()
> --
> 
> commit 93a4dcdfe58d2b5b08f059f81feab1aae6bf5286
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/xe: Add Kconfig.profile options for BO defrag configuration
> 
> This commit adds Kconfig.profile options for the BO defragmentation size
> limit and worker intervals, and disables defragmentation when
> XE_BO_DEFRAG_SIZE_LIMIT is configured below 2M.
> 
> > diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> > index 417a94432458b..9725c79af5f1f 100644
> > --- a/drivers/gpu/drm/xe/xe_bo.c
> > +++ b/drivers/gpu/drm/xe/xe_bo.c
> [ ... ]
> > @@ -1332,7 +1353,7 @@ void xe_bo_defrag_resume(struct xe_device *xe)
> >   */
> >  static bool xe_bo_defrag_supported(struct xe_device *xe)
> >  {
> > -	return !IS_VF_CCS_READY(xe);
> > +	return XE_BO_DEFRAG_SIZE_LIMIT >= SZ_2M && !IS_VF_CCS_READY(xe);
> >  }
> [ ... ]
> > @@ -1393,6 +1415,9 @@ static void xe_bo_defrag_remove(struct xe_bo *bo)
> >  {
> >  	xe_bo_assert_held(bo);
> >  
> > +	if (!xe_bo_defrag_supported(xe_bo_device(bo)))
> > +		return;
> > +
> >  	if (list_empty(&bo->defrag_link))
> >  		return;
> >  
> > @@ -1412,6 +1437,9 @@ static void xe_bo_defrag_update(struct xe_bo *bo)
> >  {
> >  	xe_bo_assert_held(bo);
> >  
> > +	if (!xe_bo_defrag_supported(xe_bo_device(bo)))
> > +		return;
> > +
> >  	if (xe_bo_needs_defrag(bo))
> >  		xe_bo_defrag_add(bo);
> >  	else
> 
> [Severity: Medium]
> Can the xe_bo_defrag_supported() early returns in xe_bo_defrag_remove() and
> xe_bo_defrag_update() trap a BO on xe->mem.defrag.list and cause
> xe_bo_defrag_worker() to spin forever?
> 
> xe_bo_defrag_supported() also checks !IS_VF_CCS_READY(xe).  During
> xe_device_probe(), drm_dev_register() and xe_display_register() run before
> xe_sriov_init_late() sets xe->sriov.vf.ccs.initialized = 1, so a BO can be
> queued onto xe->mem.defrag.list while IS_VF_CCS_READY(xe) is still false.
> Once IS_VF_CCS_READY(xe) becomes true, xe_bo_needs_defrag(bo) returns false
> in xe_bo_defrag_one(), which calls xe_bo_defrag_remove(bo) to unlink the head
> BO and returns ret = 0, consumed = 0, and needs_more = false.  Because
> xe_bo_defrag_remove() now returns early without unlinking bo->defrag_link,
> the while (defrag_bytes < XE_BO_DEFRAG_SIZE_LIMIT) loop in
> xe_bo_defrag_worker() repeats indefinitely on the same head BO.

I'm switching this over to a static answer in IS_VF_CCS_NEEDED.

Matt

> 
> Since xe_bo_needs_defrag() already checks xe_bo_defrag_supported(), could
> these two early returns check XE_BO_DEFRAG_SIZE_LIMIT < SZ_2M directly (or be
> dropped from xe_bo_defrag_remove()) so already-queued BOs can still be
> unlinked?
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201234915.3305331-1-matthew.brost@intel.com?part=20
