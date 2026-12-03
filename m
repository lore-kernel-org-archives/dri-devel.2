Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D9C606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JXQX4ssk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3899110EB2C;
	Thu,  3 Dec 2026 00:45:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2270410EB2C;
 Thu,  3 Dec 2026 00:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796258746; x=1827794746;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=phq5i9Hd7cSV2I4blPjxRNDlrb5YileYeobV+rIGgHE=;
 b=JXQX4sskdB3n4oPs6xjs6NTDozSH4LT4hcJgXxWMjo/tLzgEaw5X0egW
 bjHnCSepZQGTIBRyJ4/5Ch2BxrpryZykqBGm3qseaPBzG2vjHLfIudra8
 AaMnejo8WI2ctiOL5yx2H4pNDBZQLPupUNX8Qq/CQeHULth6lKS9Wj+oY
 YbNt/M26wHGgyAK6iQx7XJ4///se1E4YjC4wvZ/yB4UL/lMmstvaMfhkW
 ZZLZvRrisWVKEOtjGSFQyqLUVfZpX/RWqjukn+IDw9jm+Be35TrzUmwFJ
 zRUX5Jp0cV7vR6m+sMId/Io1ULfagO5ifei7ivTq97RyRQBUYAQbsU1Lj g==;
X-CSE-ConnectionGUID: rbc6LD0ISsqpLBhc7lEUkg==
X-CSE-MsgGUID: F4dlTXiOTF+Dj8EZYB48Kw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5083132"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5083132"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 16:45:45 -0800
X-CSE-ConnectionGUID: FO4i+c58RhWsR7xdLciNWQ==
X-CSE-MsgGUID: 9qH95ZCiQHOBE+RthVRuow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13485740"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 16:45:46 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 16:45:44 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 16:45:44 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.2) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 16:45:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Se1kkNBlg9lN12xn6dWA/4yDqet0XJAchjoI+UDTVWYKjjFBwhO7AblUZEcl+4TL6N3etdPz0Zgr0bJTvrJ33QLbNAY1TM1SPsPAiA2qInRrmr8Zo+5qPVTpCcHPWwpTwO+YhcYKc/vzIKTMk6jQwq8CXpOVEKEzTOBnEKNm/9oIA7Lkp6jICXW8XRv8pL3iuNmT2duswRcneFJ113lxxhuegJAVaXqkCpqJp0i02yFJdRKu3IbhvCLNATGF+ZPgDe2ea2uemGyrdRi5ZxMUvYRD9D7fFVCQrcZIuC+EEp2QS8mukvpNj3ESeZSgHXq2SMa7t+cbDsKzDvJkshQfXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HZxx22vRXJtu+LHvhtRd8+QWp9Yb4RbOeXDSWCD2x6M=;
 b=XBfbpQQZjMD8eA3LmvB8N9nUjPpfNto0rlEusVcVvZRwgEAa2PnciqHmY2WeqpsbI0bQSljW9bzmlmzycNjI3OFF+xCgQwA/SWvuhI1uLoJckukfiYzOlup203Zf/Lm1eWtlA1m5louFiG642pvAK4CSrAwOs9Do66V8qnCIw8e2C7AXzh87scDh8RTujH9eUBb7WO5UI0xEN8lBPEzQlbpnCc4hz7IGFvsRqGo6FR7yK3d9pvdkzgvG1Hu+aZLWD3KVX0USLmnMnmq4WEDK5BVAAHF+Hho1T64/x79XT7uZxv1jLhHK7W3WKQIDU5dU3RAVzvu4lA4viVpA8bYdXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB4792.namprd11.prod.outlook.com (2603:10b6:510:32::11)
 by LV8PR11MB8608.namprd11.prod.outlook.com (2603:10b6:408:1f0::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 00:45:41 +0000
Received: from PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289]) by PH0PR11MB4792.namprd11.prod.outlook.com
 ([fe80::fec9:8db4:c768:8289%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 00:45:41 +0000
Date: Wed, 2 Dec 2026 16:45:38 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>
Subject: Re: [PATCH v5 16/36] drm/xe: Handle defrag moves in xe_bo_move()
Message-ID: <axC7sm7AJB6f6BCW@gsse-cloud1.jf.intel.com>
References: <20261202233323.3743190-1-matthew.brost@intel.com>
 <20261202233323.3743190-17-matthew.brost@intel.com>
 <sashiko-outbox-246784@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-246784@kernel.org>
X-ClientProxiedBy: MW3PR06CA0004.namprd06.prod.outlook.com
 (2603:10b6:303:2a::9) To PH0PR11MB4792.namprd11.prod.outlook.com
 (2603:10b6:510:32::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB4792:EE_|LV8PR11MB8608:EE_
X-MS-Office365-Filtering-Correlation-Id: 840194cc-5e95-4b27-262c-08df50d6c194
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|10067099003|56012099006|11063799006|261102123227099003|261021121427099003|261026140227099003|261009223027099003|261028144727099003|261022105027099003|261026121527099003|261022075727099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: WRx+6n44M79Sl6eDc3PnfbC0iqzToWKN1Vn6NZTrzCRO4RIPrcMAxGrx0WvLrATUfAlwdhcLVq0MnduQKH3Tr58+IM4IOuB1FmvIFNLJF5milsWAwS41pCw+vvilsBfBEDcAmrharyEDgmkRW7gr/rs7ilInVDEFrmiLz7un5zkR8NUwO7KNqRUwLxk0zC3I1xctuCFOyvPmGRljjzv7A53AQrfR/gvQROoZ3RWVg0doZJw2C7+0bkcE03blMtfGU4ozz1kcJlTwc+chQDNhF6/CL9k3mVZ2uzUS6PdQgdUoE2NNisBcSCi+7Anyp31qv1pjsQdIZCLUIekZkEGewnuJk55EXCL4f5pJRpdKw7EdLhUURMKk1MPHMBDRK2WjyLslprlMvUbyc71wi/E3apU4nJcLMZAuM396dThTzbSnf8aI5Tn/Guz9OYpJ137PFLa6MLETdDtxTR8SzpUGZxwzquh+WiWklL/QV3IE/hThrO2W6LA3F/qXpTdbiJLazcwc/e/4AD4Bz3c2DK/CChjfgiC4QFGh9dEzKdc5woD6XX+r47cdnpWHWSEv8l2qtbwj7jKcBVqpYRo1dZht2yYWuNN54dO8kGvWiLrWleQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB4792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(10067099003)(56012099006)(11063799006)(261102123227099003)(261021121427099003)(261026140227099003)(261009223027099003)(261028144727099003)(261022105027099003)(261026121527099003)(261022075727099003)(18002099003)(22082099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?vCX54sVJomEV7PAIuERxM0fYMRynVD8AImuq2OhRRAo6ytcHSuMRj7Udmn?=
 =?iso-8859-1?Q?+PoBWvlhFgt7qyBD7VBq4j0hse7hkgoKB3vMBq/rnGEZD60z67Xiy5Xy3b?=
 =?iso-8859-1?Q?sY03DT/7fliDPg2Dg8wY/2fi1XlUtVsU6RE06kPBMw0Y+Kz58RJvK4R2on?=
 =?iso-8859-1?Q?0IXRNcjhlSJCAD3rzsIuADk/zUUeLLh8fac2TUBZi/Jkj3Fg5jcyDKwkCP?=
 =?iso-8859-1?Q?BoAlyQbcwzXmgm81Zkw6BOThjC/QmR38QOzCpP3CQzq6S9hVK85OUmuahI?=
 =?iso-8859-1?Q?NNz6aThYVbSOPOGkUJ1YXuM+W04GsKjRwm38rKPpvrhXQtLJuReDcWy5N3?=
 =?iso-8859-1?Q?+2uzREhrgulpzJdoc65wRjwrFiyXsoV8dcpF781Lv6cnWstLK+qpj0ERdc?=
 =?iso-8859-1?Q?JkKo2UxRQfo39dgR+FJXxCjYWIsXxsFfN2echJwvKBa02FrwT3ZsPLW3an?=
 =?iso-8859-1?Q?T3tjiPRcT/4C60teSRcFWy6uz2Z5jSsQu1qw6NFRiebm6nOFEhUlWFlbeT?=
 =?iso-8859-1?Q?t6YqDiFQf7UWVNslRNNLIh3Cdhwmdv+ceAbu0qoWG4i9X6Fm4ReDT21cXC?=
 =?iso-8859-1?Q?TAMPxIseaLxw9tn6v4TsXpwkoLZHdpI82aNfi8gmtPbYHNbI0AEDbRMCCh?=
 =?iso-8859-1?Q?JyFHyTcqtlhoPiTtfwAjTjPFtRV16mBZ2a5rHGf9DH+x3rOzE6OO80ge4l?=
 =?iso-8859-1?Q?fFbzek9m+dinAdEcU1ump9iXA6lkPOCcnMFhn0fZVLJVzxdnwmdRnyTJDb?=
 =?iso-8859-1?Q?KcikI0HSXmqn7jnziKE+YHyYT6mouBpM1PhZeRsJe1jFqyoNC+VIaEWfcE?=
 =?iso-8859-1?Q?GzJg2C5+/7ULkPdTVVjjmT+JDyCCZGER/KMsAUF5rBJMVCZTgNZNhjA829?=
 =?iso-8859-1?Q?m9k5GOutJRBDvkBbAObja6YKl/7sZBRXbiVucI9y6rgT3Sc+m59Ts27ZqH?=
 =?iso-8859-1?Q?9sl0qflEiQlf3516BVJ+Qhun8m4XSBUjUuNUGu9/iVMuoCtdwEsZyN+w3P?=
 =?iso-8859-1?Q?dZkAY8YZJ6P13+A1XMFZXXKjKsJBUvb4bZ1F1kB5KVRXlkBI4yGM/CeRaP?=
 =?iso-8859-1?Q?Smywh2nX27VqJxIQEtbrb0391DDbG4vi4iAh35k55mFnDo27Iuv2CLCUD+?=
 =?iso-8859-1?Q?L5+B1AwlL/pOeSOs2wZXP8Ko6AYkiqIAAX1W683FyezRdGEUbNzcJdIqhv?=
 =?iso-8859-1?Q?0TNvHp6bg7G2n+fXcrDjN3ghkvuAUe953Jeg2AkjUTme0KG05Ojq7yqwhm?=
 =?iso-8859-1?Q?/RHM5UuljWDLCQ3Jz0h9xF+6LkHd5xkFCNwBkZVUX7G8b8VZQPaJJe1rV3?=
 =?iso-8859-1?Q?QDqK2XeiSiS3U6yVuj+KH31VPbX6RJO2vbkBTbd9FlWlPZYx1Shk6EGhmw?=
 =?iso-8859-1?Q?A/vxMhOykgJfXqsl0Q29CjQVt7AZdrJ0DMRZ73821iqVyb7vBuR1zTOmH0?=
 =?iso-8859-1?Q?cevqgQ2m7Pxg4CsiV6l3vczQdJzBeFADvh7y7HBXFVBmRerbOGt68THsFs?=
 =?iso-8859-1?Q?/ygoA5wQqV/tiBaVFbQ2J4ANdr706KUHiwbU2PHOS8Xgh0PIw0S5HCdAhP?=
 =?iso-8859-1?Q?gLDVXLBjwZxwEuQzxmDCzAzhyk3l+LK/GStCVfji7TWnE8r/264ZtUEM0s?=
 =?iso-8859-1?Q?Sgp4dwXIzbbAW1Kq9zQSqjcydIZY/if76Wtasu7sKk3S9w+nsjK1DKcpBq?=
 =?iso-8859-1?Q?2ybqNCK6AQTrkxoLj/NRY/B5DvqE/bDnaza34BeBU38YL24ZbvN4ApNe1J?=
 =?iso-8859-1?Q?UmzPmz+ZgoR7a3+BHyGZ0Sm2JX0j3NI9bf1BiDp9vdT4vZLdYaoywtbu4S?=
 =?iso-8859-1?Q?tsbwgvgAgqDCwuylgjkXGe3EDDHD+aw=3D?=
X-Exchange-RoutingPolicyChecked: h7cNywjKiNd29JNcSHvzCUnkauY899tV3EC8u+dwUmNJJ0jASCekcnZ98dtp6fdfL2Z2Bt4q+NkaF7rlJ0MtJnZ5EvZ2UtdTZyFAiBKbP+k3ZXOE5k/C+/wGq7R9TTgWO3Lb9X/sZ6cUgjMoyyXxvn9EZJuYpbmYIBOOHdkvzlYOzKwp/XJRJoaM4esrsal37WTYgpq8a1KYVUF+ImUZ+/GLsTNsnlaZCmZwPkGQtC3Gc39gyvte/+z8TGpTzJDU7fTi5jv6kz0wmseI1oJ5lZdi+bO18vbw6MAw6QKLKe3gELI2O0T08ZxgGDYsTB0Me2CAyz6u/zJZTg6YwmyJmg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 840194cc-5e95-4b27-262c-08df50d6c194
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB4792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 00:45:41.1754 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5fR0RyaX/pA87p1dYYHgZpQIcfinxTBp/hP5jUw/l1viFjd3H8H8VgtLRtVHg0HJXPuHSV5xSlfVLxUnTEjzGA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8608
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

On Wed, Dec 02, 2026 at 11:55:44PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] drm/xe: loss of FlatCCS extra TT pages on DGFX defrag in
>   xe_bo_move()
> --
> 
> commit fb1ace888ac8c6157078a250c431da6e90c2457a
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/xe: Handle defrag moves in xe_bo_move()
> 
> This commit updates xe_bo_move() to handle defragmentation moves by
> copying data from the BO's stashed defrag_old_tt to the newly allocated
> backing via xe_migrate_copy_defrag().
> 
> > diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> > index 98c0b32e95439..4c735ec8754ea 100644
> > --- a/drivers/gpu/drm/xe/xe_bo.c
> > +++ b/drivers/gpu/drm/xe/xe_bo.c
> > @@ -1291,6 +1291,7 @@ static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
> >  	bool move_lacks_source;
> >  	bool tt_has_data;
> >  	bool needs_clear;
> > +	bool has_defrag_old_tt = !!ttm_bo->defrag_old_tt;
> >  	bool handle_system_ccs = (!IS_DGFX(xe) && xe_bo_needs_ccs_pages(bo) &&
> >  				  ttm && ttm_tt_is_populated(ttm)) ? true : false;
> >  	int ret = 0;
> 
> [ ... ]
> 
> > @@ -1463,6 +1474,12 @@ static int xe_bo_move(struct ttm_buffer_object *ttm_bo, bool evict,
> >  
> >  		fence = xe_migrate_clear(migrate, bo, new_mem, flags,
> >  					 ctx->interruptible);
> > +	} else if (has_defrag_old_tt) {
> > +		struct xe_ttm_tt *old_xe_tt =
> > +			container_of(ttm_bo->defrag_old_tt, struct xe_ttm_tt, ttm);
> > +
> > +		fence = xe_migrate_copy_defrag(migrate, bo, old_mem, new_mem,
> > +					       old_xe_tt->sg, handle_system_ccs);
> >  	} else {
> >  		fence = xe_migrate_copy(migrate, bo, bo, old_mem, new_mem,
> >  					handle_system_ccs, ctx->interruptible);
> 
> [Severity: High]
> Does this lose the saved FlatCCS pages when defragmenting an evicted
> VRAM BO on DG2?
> 
> On discrete GPUs with FlatCCS and GRAPHICS_VER(xe) < 20 (DG2), a
> compressible VRAM-only BO evicted to XE_PL_TT stores its saved FlatCCS
> state in extra TT pages starting at xe_bo_ccs_pages_start(bo), and
> xe_bo_needs_defrag() admits that evicted BO for defragmentation when

We shouldn't be defraging VRAM-only BOs which are evicted, this is real
issue and a one line fix in patch 14. Will fix.

Matt

> ttm_tt_is_beneficial_order_failed(tt) is set.  During the defrag move,
> handle_system_ccs is false because IS_DGFX(xe) is true, and
> xe_migrate_copy_defrag() only copies [0, xe_bo_size(bo)), leaving any
> newly reallocated 2 MB chunk overlapping the trailing extra CCS pages in
> bo->ttm uninitialized.  When the BO is later validated back to VRAM,
> corrupted FlatCCS metadata is restored.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261202233323.3743190-1-matthew.brost@intel.com?part=16
