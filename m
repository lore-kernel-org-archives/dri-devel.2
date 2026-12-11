Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF893606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 01:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K5Nj2ToE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4587B10EE09;
	Fri, 11 Dec 2026 01:12:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64FEC10E930;
 Fri, 11 Dec 2026 01:12:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796951531; x=1828487531;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=r5jQjsrznryziRABiPv3gN1nkc2UdHz5eB2g7fwU7ME=;
 b=K5Nj2ToEOgWpJ9taOWyp8MWuKIWdrnXj4GM/gBdz9F9o8JlcCO4dEkB5
 yjiI6sXA4bt9whHlG0UfvwQQ1ErGwX0SdmwYrZQ+hZUqoNhYWDWiPHweb
 a68KgctWdqulK0YvtQlxi53ybQTO+R/4KB4m3267Cn/4e3S4l9jyxQKIo
 Q0DEXCdJY1vUxfh6/n0mWHHidmt8a+yIlZmyih0dy9w5WD/yZxZOBve/k
 FYc3DqYXqirLTB/nqxf5LfE6eAMpIBDNsuQE0PnM10dEYa3brvVR7EbTe
 iUBS2e14LfFppfMj7GRImMTnP8p5MLPjqiWGWNgNcOeAtWuwxsoJnw6RV g==;
X-CSE-ConnectionGUID: z1e5W9LJR9qiyi4aFBdKpw==
X-CSE-MsgGUID: GlCprs0SRZOI5CgD7rQGyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5988227"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5988227"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 17:12:10 -0800
X-CSE-ConnectionGUID: 9hATQ1wTQkCaVQ79v4+tqA==
X-CSE-MsgGUID: BOUchtkwTByH1DqmB/2Fmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15689538"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 17:12:09 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 17:12:08 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 17:12:08 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.21) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 17:12:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HoO1C/LnftTppwE41gcjj1/S0POpjMaObj+ruiAVHOIULLuDj5MhLgEtapCZgBeG3JBbLyh2/5RvgLFjzTbdXSNbCfvNr7AQMbM6t2yreWCIbLt3PSFV1Yh+huJAKLJeVHcfdgoeezW5CuD4EGElFPXD+YohruAjvpzUk23nDHc3ihd0by5pJq3UTWAlwhtHC1F9Ejyr8StpybJ63v4Dh+trhuPMFKxmA7aCxwIVj97yLaHVEwB+bQDJm8Ll5jz6FHwE/vuwuRDrz/7mF7wy6wpwhlLfEexPu5KT1qFy6eAwb1t65+ZGrQkvteCWSqMdCauqW//vRdWtEPq5Xodlzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l4j2Jt2BqCrSkG6jf6xXACwnkN2sRFrzhfTTOpx0saM=;
 b=CKGvjQpq5Es7qVQGNoxXKjV2qyOx9lNULZaVBbqIeH4PfjdCnDoCcFR79edbBeDBkzDNaX9dAMTT2o3UHL5zG3/BT0ewHB8Q7T1ptMW074QcV2LHHqcpn06RhJzfhFRBw0eqbCVf7I3uo8Mf9TUbUMyE0fSpAmrqtaeGbqIjEmROhGoUWnV2IQz+E4GjlzDrebc1UlTqIfauaXm2Wf5r9dv/7set9s4BY2+B2bXUPZdvGU4nVd4Hs4QxUml9SXqIeFarGLk5EOKJ/4tCWMr0zfKdpdxlaW9rkojEMjo6kN/PCuML6MXehLcNU85wodQAKtp3fbPncKO37zKidjf6mg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SAAPR11MB845451.namprd11.prod.outlook.com (2603:10b6:802:303::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 01:12:06 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 01:12:05 +0000
Date: Thu, 10 Dec 2026 17:12:03 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Natalie Vock <nat@pixelcluster.dev>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>, "Arun
 Pravin" <arunpravin.paneerselvam@amd.com>, Matthew Auld
 <matthew.auld@intel.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, <linux-kernel@vger.kernel.org>, Thomas
 =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v6 08/35] drm/ttm: Harvest beneficial-order pages on
 defragmentation moves
Message-ID: <axtN4zDEmnUwR7qA@gsse-cloud1.jf.intel.com>
References: <20261203202352.4153159-1-matthew.brost@intel.com>
 <20261203202352.4153159-9-matthew.brost@intel.com>
 <cvZhRNdeS0GRz3o_iLcTAA@pixelcluster.dev>
 <axtNZOS2bp52xgoj@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axtNZOS2bp52xgoj@gsse-cloud1.jf.intel.com>
X-ClientProxiedBy: MW4PR03CA0110.namprd03.prod.outlook.com
 (2603:10b6:303:b7::25) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SAAPR11MB845451:EE_
X-MS-Office365-Filtering-Correlation-Id: b26367eb-4be7-40f4-726c-08df5723c56e
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|23010399003|376014|366016|1800799024|11063799006|4143699003|5023799004|6133799003|261009223327099003|261009221727099003|261009220027099003|261009221227099003|261021133027099003|261021135927099003|261021121427099003|261021130227099003|261009223027099003|261021123027099003|261102123227099003|18002099003|22082099003|261026140227099003|261102130727099003|261022113327099003|261022105027099003|261022075727099003|261026135527099003|56012099006|261026130827099003|261022115727099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: aMhfjYaMoE+SCPpkQhJmJ+G8p/R0XV2Kz1lmhA/DfYFTbMcUFFqa6IrBQpBnqcG+eO5bAVGKo9w8lH9YsKKc45UA1q3NO85KS8IFv/e693ygEt3JEkwof3xNARzTHXrxst9CfC/laD5U7BPV5Ve96KlVvNn1GHaAreGkXzUBXJmua9uSbCR8CcdttpxGuxW/47mT91hV9bKsmwZUjaARKDaD6DjYq581RqJvZ9KlU6Ki6EjTUZ8dQxBuGmZ8qfdUdzEwNAcQOeeQIl5RqvTuska06f0IyrVct02H2gxopthm+eNi38aQlOxJmB9lawzJZovoXrFQtRmt+MqBrn/b7A55H+4JZMvVKJ0O+bRSLqHhiaf9pLmuNiga9c25ifiEa2VTtUSOYy/JKJlUoaLcdFGpSx9NsLR13Se9lYJ4dH2ORNvzqYWI0BuTV0bveQDdYDgeeMMEQdEaD+0AMTAoXeD3mrnNy8j1xKFosKDopQ8IGNqamcVOm0Otavtzzdcwbk2OFjHM22H79oHobzhxUqjkjKhXiNXEf89oy14XphIq0C1tXL/LgFiRbWyoQfek5XwUdeQIvKuljKMoDYWUl1L1aSDBRGD0rlmoBqmDYYs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(23010399003)(376014)(366016)(1800799024)(11063799006)(4143699003)(5023799004)(6133799003)(261009223327099003)(261009221727099003)(261009220027099003)(261009221227099003)(261021133027099003)(261021135927099003)(261021121427099003)(261021130227099003)(261009223027099003)(261021123027099003)(261102123227099003)(18002099003)(22082099003)(261026140227099003)(261102130727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026135527099003)(56012099006)(261026130827099003)(261022115727099003)(261026121527099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?0G9m4aYkXii7vuQ9SS4UnleOFTzndJ3l7FmM/sOnr+m/XjrhtrWdIjniUB?=
 =?iso-8859-1?Q?G0DLXHq2qftk6ca03IXFcVBL2iW9uLrigy35E9z5XgM5XHCfy+YMpK4tEF?=
 =?iso-8859-1?Q?o/jaj/Cz+cjyLJkYUFAfdIxUHoXRxOXTEeI1kbO/V9A67Ds9YkaUN/C3DD?=
 =?iso-8859-1?Q?25eKDaMd7L9OT8dZGRoOssJ2LfNSE34yJ7/ynlKpX3b7usPQpEgFw8NAzh?=
 =?iso-8859-1?Q?9/+Y8AM2S8wTBqBIWjmEohrqgz9xmkQ6SZuecvebNeh0QnHA+6ByF68WUT?=
 =?iso-8859-1?Q?2p79PJFfVMByqA2hpqE+zy2WgkCMS7i1bfBGGFu0ORoAEnN/vJVTbKRYxT?=
 =?iso-8859-1?Q?3ZvsMACR61jOog4srrFZfbbeVhOhxbDc6fULxN1oNT5tAww69RT1VHz1+B?=
 =?iso-8859-1?Q?a7NcWwMPmLvSCzABCyNusSN0vvMRShyehkSch7Psvjcmofu1V8h2cKoqzu?=
 =?iso-8859-1?Q?Mz6SMKRuFmRliC5YS3gjrILrR0+fb2f2XpcNwKHT3UTCC8k3q+bZVHz/IW?=
 =?iso-8859-1?Q?Ag55EZc761UsJOmw7Tp/GBD9NJ88IQ512cha6x/8LTJpc7fgWWaplXSoeh?=
 =?iso-8859-1?Q?dVV5L3CUTvs5ETo86TUTATqeb8VDLqUUBX/LvbFO9ZbHfJAHb8ym3/q6V4?=
 =?iso-8859-1?Q?MDiKhK76tBrv2lnEmVOu13IV9shQqZdwTiqGfckGX2SYPPwMj99emPmYrH?=
 =?iso-8859-1?Q?gsgpOONoKL1JZ9v7gHjdAWW0FTrcG/lua/Dsb7eWRet8a6CzinjMzoS1pF?=
 =?iso-8859-1?Q?ISU5nomfYEdMZCq5aZ+jJL8WHlavCIC1Wa21JsY6JjdwNDV9VaDSV5nip1?=
 =?iso-8859-1?Q?8vMiUuksEi66PhBVn5ngc531rLJLOhk4P0Nqc6rwgicHcmVqCrU0cs9zIc?=
 =?iso-8859-1?Q?LlDmEu66A2h3xyjMLES5D2JB9/mle26DEiDmMtjZnrIavRY5Ow9YjSKahW?=
 =?iso-8859-1?Q?KayJQjFWcPN/uPpQGn7AgD/Mte7qS9JpkWiMhWoxs4BivScD9ygwzqRUHj?=
 =?iso-8859-1?Q?uiUCwN8I2iafLPsQFJh/SEO4xn6+77Wsft1uqLnUUDmHYvbxm1mbJro13S?=
 =?iso-8859-1?Q?3tRCbauvPP5jo75klbEGWmnGmkFsEE1jOSs5UIVSid0YePZKBXvfeqo2wV?=
 =?iso-8859-1?Q?JBulPCQtiZlt+UYv40rCDTLNeav74CdN4ZT+xdpBoYoWYo/LL4wvBv12jA?=
 =?iso-8859-1?Q?nrk1X+bry7RCMiVXUblrL6Y9ZMIPwbMpTjZ/i/v+Og89fm2OWWtlFDR98I?=
 =?iso-8859-1?Q?WAqM647az4vnVkstoAN2ofufDCXMqXheqOWhtWxlQx2cFJc6fSImfYWdlP?=
 =?iso-8859-1?Q?3UGnypZRvc+syE1exW0m7ml3INBDSsvMPaiD0S7wGfCgzGcvbBm0te8iNB?=
 =?iso-8859-1?Q?C9cqVmB/Y59JNMA2cPfZUot1W1k9DtpULy8Zb9OYuCQnx6nfFw5Of54q0F?=
 =?iso-8859-1?Q?0vzA2bhOVwLWf+lie2eeTjRoQi+swUdhxAo42JbjoKW7b1pneEhiGgpQci?=
 =?iso-8859-1?Q?iu8vUnqAjj40aoB98+fUvN3kzsyzEX+wY673IoMOQkxQK1mpfvYdT+tV7n?=
 =?iso-8859-1?Q?bnyp2TTtLZrdk3y6ogX5438Bez+diCspYlSkGO5hjblsyPrcLNVXEdj2x8?=
 =?iso-8859-1?Q?eQmrlHCzIY6QgilYwlPcF6gduMpzXN5yVrBh1GJ8nLWszNw39y6tBNz5EH?=
 =?iso-8859-1?Q?lL2nvkxkSitwxS96e2ZAfExh3NJGW/fsCu10JyE0mK+sC1MZISh4aSLmhA?=
 =?iso-8859-1?Q?ZkUhGwRaDAepcGvqD4uxn9sUVkbxN4p3pu64Usn5hxUM8j0Epfjc7+8Yfb?=
 =?iso-8859-1?Q?+72eiBcang=3D=3D?=
X-Exchange-RoutingPolicyChecked: FKeAttbqgNtOWUhy25MBr8XCeoDoQm0FMb+1mpWMvlfYdZCJs5z42zburXb5iFe/6XKQsjyaPpiYN2qIXVCQobFx1wvom9yf0BbYrq6Bz0HHPkobFMTNsVVIwR4ozURWsCS63mrWgEZ2DwgvMK3nON/MyzVMXKFDOutLNi9xFnSuhIhf/2xS+H9m+A/p9e1uDFcxqLKWEyX8IJ5enXmOO3s4xg3qWLGrM7dzTItQYLVGOJl53BYcs1a+e4Jy7wRYbXDJYK5i3D8I0urahFjPi7k9ZvG/nfuw0YN3BkC9Go0yzyNxWnyB11thlF05Dv9z9NJLzQKne+OeSI1LpVEa5g==
X-MS-Exchange-CrossTenant-Network-Message-Id: b26367eb-4be7-40f4-726c-08df5723c56e
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 01:12:05.8877 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YFhFpBhRjJSRw5vWfqABJPnNSkS3pmNpzsnkiqEolWkF1iRXS8iD1Hhtm/idtRFleLxLvQuHCcYgoxOzXMNa1w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAAPR11MB845451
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 05:09:56PM -0800, Matthew Brost wrote:
> On Tue, Dec 08, 2026 at 07:00:25PM +0100, Natalie Vock wrote:
> 

Sorry one this is bit unclear upon re-read.

> For some reason, your replies aren't landing in my inbox, so I've had to
> download the mbox from the list. Not sure what's going on here or
> whether this issue is specific to Intel or just me.
> 
> Anyways reply below. 
> 
> > On Thursday, 3 December 2026 21:23 Matthew Brost wrote:
> > > A defragmentation move relocates a populated tt into a freshly allocated
> > > one so that sub-beneficial-order chunks can be upgraded to the device's
> > > beneficial order. Previously, if allocation could not complete entirely
> > > at beneficial order, the move failed and all progress was discarded.
> > > 
> > > Instead, once allocation has successfully upgraded part of the object,
> > > the remainder of the old tt is harvested to complete the new tt. Thread
> > > the BO's old, still-populated tt into the page allocator via a new
> > > ttm_operation_ctx::defrag_old_tt. While allocation is still proceeding,
> > > any existing chunk already at (or above) the beneficial order is reused
> > > directly instead of being reallocated. If allocation later has to fall
> > > back below beneficial_order after making partial progress, the remainder
> > > of the old tt is harvested instead of failing the move. This preserves
> > > the beneficial-order upgrades already made while leaving the rest of the
> > > object unchanged, allowing subsequent defragmentation attempts to make
> > > additional forward progress.
> > > 
> > > Harvesting only borrows the pages; they remain owned by the old tt until
> > > the move commits. This keeps every unwind path non-destructive: if the
> > > (re)allocation or the move later fails, the new tt is torn down without
> > > freeing the borrowed pages and the old tt is restored fully intact.
> > > Ownership of the shared pages is transferred to the new tt only once the
> > > move has committed. ttm_tt_defrag_disown_borrowed() implements both
> > > directions of the transfer by clearing a tt's slots for every page it
> > > shares with the other tt (same struct page at the same index), so that
> > > tt's teardown leaves the shared pages alone and each page is freed
> > > exactly once by its owner:
> > > 
> > > - on the alloc unwind and the failed-move paths, the new tt disowns the
> > >   borrowed pages, leaving the old tt as the sole owner;
> > > - on the successful-move paths (synchronous teardown and the pipelined
> > >   ghost-object teardown), the old tt disowns the now-transferred pages,
> > >   leaving the new tt as the sole owner.
> > > 
> > > Detecting shared pages by same-index struct page identity needs no extra
> > > per-tt bookkeeping, since two distinct allocations never alias. This is
> > > safe with drivers, such as Xe, that build their own per-tt sg table and
> > > DMA-map it independently: each tt maps and unmaps its own sg, so sharing
> > > the underlying pages between tts is DMA-clean.
> > > 
> > > This is a no-op unless ctx->defrag_old_tt is set, which only happens on a
> > > defragmentation move.
> > 
> > I've tried sort of wrapping my head around this, though it seems the
> > patchset gets incredibly finnicky from here (needlessly so, IMHO).
> >
> 
> Yes, thanks for providing some perspective here. I agree with everything
> you're saying.
> 
> > Conceptually, what it looks like we're trying to do here is take a
> > ttm_tt, find parts that are backed by suboptimal-order pages and
> > replace them with optimal-order pages. But the patchset goes about it
> > backwards, where it starts off with the logic responsible for
> > allocating an entirely new backing, and tries to modify it so that it
> > also looks at an existing backing.
> > 
> > Then in later patches we realize "oh wait, actually we don't want to
> > allocate anything at all!" and we start passing some pages that drivers
> > (somehow) conjured up beforehand and if we hit any of allocation logic
> > that used to be implemented here we go out of our way to fail.
> > 
> 
> Yes. The whole option to allocate under dma-resv via ttm_bo_validate

s/to allocate/to defrag and allocate/

Matt

> should be ripped out. This doesn't even work, as you'd still enter
> reclaim and stall page flips due to cross-thread locking.
> 
> 
> > I'm all for code reuse where appropriate, but I think it's worth taking
> > a step back here and thinking about how much of the existing TTM logic
> > we actually want to reuse (and thus burden with the knowledge of
> > defragmentation).
> > 
> > I don't have an extremely detailed proposal drafted up, but what I'm
> > thinking about for the TTM side is that we'll probably want to have
> > some form of interface that tells TTM "hey please defragment this BO
> > (or: this backing)" and most of the complexity then stays in TTM.
> > 
> 
> I think we'll eventually land on a mid-layer solution in TTM when
> another driver picks this up, but at least for this series, I'd like to
> just provide the hooks for a driver-side defragmenter. I have a PoC of a
> mid-layer solution in TTM, along with a defragmenter added to AMDGPU, in
> this branch [1]. The TTM mid-layer patch is here [2]. This is still a
> WIP, so take it with a grain of salt.
> 
> [1] https://gitlab.freedesktop.org/mbrost/xe-kernel-driver-svn-perf-6-15-2025/-/commits/defrag-rebase.12.3.26.feedback.amdgpu
> [2] https://gitlab.freedesktop.org/mbrost/xe-kernel-driver-svn-perf-6-15-2025/-/commit/f8326e9c4f821f50c82c9a949e7e9f2ecc65d763
> 
> > Something inside that TTM implementation would then still "move" the
> > buffer in some way, but I think the current idea of treating
> > defragmentations as special-sauce moves doesn't quite work out.
> > 
> 
> I'm landing on defrag vfunc in ttm_device_funcs:
> 
>         /**
>          * @defrag: Switch a buffer object over to a defragmented tt.
>          *
>          * @bo: The buffer object. @bo->ttm already points at the new,
>          * populated tt.
>          * @old_tt: The tt @bo was backed by. Chunks shared between @old_tt and
>          * @bo->ttm (the same struct page at the same index) already hold the
>          * right content and need no copy.
>          * @ctx: The operation context.
>          *
>          * Called by ttm_bo_defrag() with @bo's dma-resv lock held. The driver
>          * must copy the content of every chunk of @old_tt that is not shared
>          * into @bo->ttm, ordered after all existing accesses to @bo, add a
>          * DMA_RESV_USAGE_KERNEL fence covering the copy to @bo's dma-resv, and
>          * point all device mappings of @bo at @bo->ttm. @old_tt is kept
>          * populated until @bo's kernel fences signal.
>          *
>          * On error the driver must leave no device mapping referencing, and
>          * nothing in flight writing to, @bo->ttm; TTM then restores @old_tt.
>          *
>          * Optional. Without it ttm_bo_defrag() returns -EOPNOTSUPP.
>          */
>         int (*defrag)(struct ttm_buffer_object *bo, struct ttm_tt *old_tt,
>                       struct ttm_operation_ctx *ctx);
> 
> 
> > As for page allocation from pools, I think it would also be better to
> > invert the abstractions, i.e. make it possible for defragmentation to
> > call into existing allocation helpers for a specific subset of a ttm_tt
> > and then implement bespoke defragmentation routines using that helper.
> >
> 
> I'm leaning toward keeping the pre-alloc functions in the series and
> adding a new defrag function that wraps the defrag vfunc:
> 
> int ttm_bo_defrag(struct ttm_buffer_object *bo, struct ttm_operation_ctx *ctx,
>                   struct ttm_pool_prealloc *pp);
> 
> This looks much better than jamming defrag into ttm_bo_validate.
> 
> > Does that idea make sense/is that feedback actionable enough?
> >
> 
> Yes, thanks for the input. I have the branch coded and tested, and I'm
> putting the finishing touches on all the changes now. Hopefully, I'll
> get something posted shortly.
> 
> Matt
> 
> > Natalie
> > 
> > > 
> > > v4:
> > >  - Check for backup handle in ttm_pool_harvest_remaining (Niranjana)
> > > v5:
> > >  - Harden harvest code around index / order assumptions (Sashiko)
> > > 
> > > Cc: Carlos Santa <carlos.santa@intel.com>
> > > Cc: Ryan Neph <ryanneph@google.com>
> > > Cc: Natalie Vock <nat@pixelcluster.dev>
> > > Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
> > > Cc: Matthew Auld <matthew.auld@intel.com>
> > > Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
> > > Cc: Maxime Ripard <mripard@kernel.org>
> > > Cc: Thomas Zimmermann <tzimmermann@suse.de>
> > > Cc: David Airlie <airlied@gmail.com>
> > > Cc: Simona Vetter <simona@ffwll.ch>
> > > Cc: dri-devel@lists.freedesktop.org
> > > Cc: linux-kernel@vger.kernel.org
> > > Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> > > Signed-off-by: Matthew Brost <matthew.brost@intel.com>
> > > ---
> > >  drivers/gpu/drm/ttm/ttm_bo.c      |  20 ++-
> > >  drivers/gpu/drm/ttm/ttm_bo_util.c |   5 +
> > >  drivers/gpu/drm/ttm/ttm_pool.c    | 259 ++++++++++++++++++++++++++++--
> > >  drivers/gpu/drm/ttm/ttm_tt.c      |  67 ++++++++
> > >  include/drm/ttm/ttm_bo.h          |  12 ++
> > >  include/drm/ttm/ttm_tt.h          |   2 +
> > >  6 files changed, 348 insertions(+), 17 deletions(-)
> > > 
> > > diff --git a/drivers/gpu/drm/ttm/ttm_bo.c b/drivers/gpu/drm/ttm/ttm_bo.c
> > > index a32b78c80989..67a97a5e0dfb 100644
> > > --- a/drivers/gpu/drm/ttm/ttm_bo.c
> > > +++ b/drivers/gpu/drm/ttm/ttm_bo.c
> > > @@ -171,7 +171,14 @@ static int ttm_bo_handle_move_mem(struct ttm_buffer_object *bo,
> > >  		}
> > >  
> > >  		if (defrag_old_tt || mem->mem_type != TTM_PL_SYSTEM) {
> > > +			/*
> > > +			 * Let the page allocator harvest already
> > > +			 * beneficial-order chunks out of the old tt to back
> > > +			 * the new one, rather than reallocating them.
> > > +			 */
> > > +			ctx->defrag_old_tt = defrag_old_tt;
> > >  			ret = ttm_bo_populate(bo, ctx);
> > > +			ctx->defrag_old_tt = NULL;
> > >  			if (ret) {
> > >  				/*
> > >  				 * Discharge the freshly allocated backing and
> > > @@ -221,6 +228,12 @@ static int ttm_bo_handle_move_mem(struct ttm_buffer_object *bo,
> > >  	}
> > >  
> > >  	if (bo->defrag_old_tt) {
> > > +		/*
> > > +		 * Successful defrag move: any pages the new tt borrowed from the
> > > +		 * old tt are now owned by the new tt. Disown them from the old
> > > +		 * tt before it is torn down so they are not freed.
> > > +		 */
> > > +		ttm_tt_defrag_disown_borrowed(bo->defrag_old_tt, bo->ttm);
> > >  		ttm_tt_unpopulate(bo->bdev, bo->defrag_old_tt);
> > >  		ttm_tt_destroy(bo->bdev, bo->defrag_old_tt);
> > >  		bo->defrag_old_tt = NULL;
> > > @@ -231,7 +244,12 @@ static int ttm_bo_handle_move_mem(struct ttm_buffer_object *bo,
> > >  
> > >  out_err:
> > >  	if (bo->defrag_old_tt) {
> > > -		/* Failed defrag move: restore the original backing. */
> > > +		/*
> > > +		 * Failed defrag move: drop any pages the new tt borrowed from
> > > +		 * the old tt (still owned by the old tt) before destroying the
> > > +		 * new tt, then restore the original backing.
> > > +		 */
> > > +		ttm_tt_defrag_disown_borrowed(bo->ttm, bo->defrag_old_tt);
> > >  		ttm_bo_tt_destroy(bo);
> > >  		bo->ttm = bo->defrag_old_tt;
> > >  		bo->defrag_old_tt = NULL;
> > > diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_bo_util.c
> > > index 21a25048d64d..4799b06fbb1a 100644
> > > --- a/drivers/gpu/drm/ttm/ttm_bo_util.c
> > > +++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
> > > @@ -660,7 +660,12 @@ static int ttm_bo_move_to_ghost(struct ttm_buffer_object *bo,
> > >  		 * tt (the move's source) to the ghost so it is kept populated
> > >  		 * until @fence signals and then unbound and destroyed, instead
> > >  		 * of being torn down synchronously. @bo keeps its new tt.
> > > +		 *
> > > +		 * Any pages the new tt borrowed from the old tt are now owned by
> > > +		 * the new tt; disown them from the old tt so the ghost teardown
> > > +		 * leaves them alone.
> > >  		 */
> > > +		ttm_tt_defrag_disown_borrowed(bo->defrag_old_tt, bo->ttm);
> > >  		ghost_obj->ttm = bo->defrag_old_tt;
> > >  		ghost_obj->defrag_old_tt = NULL;
> > >  		bo->defrag_old_tt = NULL;
> > > diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
> > > index 5c7fec62aa30..facff745cc7d 100644
> > > --- a/drivers/gpu/drm/ttm/ttm_pool.c
> > > +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> > > @@ -808,6 +808,160 @@ static unsigned int ttm_pool_alloc_find_order(unsigned int highest,
> > >  	return min_t(unsigned int, highest, __fls(alloc->remaining_pages));
> > >  }
> > >  
> > > +/*
> > > + * Defragmentation page harvesting.
> > > + *
> > > + * A defrag move relocates a populated tt into a freshly allocated one in order
> > > + * to upgrade sub-beneficial-order chunks to the device's beneficial order.
> > > + * Chunks in the old tt (ctx->defrag_old_tt) that are ALREADY at the beneficial
> > > + * order do not need to be reallocated: their physical pages can simply be
> > > + * transferred ("harvested") into the new tt at the same offset, avoiding the
> > > + * alloc/free churn that is significant for large buffers.
> > > + *
> > > + * Harvesting only borrows the pages: the new tt simply references the old tt's
> > > + * pages, which remain owned by the old tt. This keeps the unwind paths simple -
> > > + * if the (re)allocation or the move later fails, the new tt is torn down without
> > > + * freeing the borrowed pages and the old tt is restored fully intact. Ownership
> > > + * of the shared pages is transferred to the new tt only once the move has
> > > + * committed, via ttm_tt_defrag_disown_borrowed() (see ttm_tt.c).
> > > + */
> > > +
> > > +/*
> > > + * Return the allocation order of the old tt chunk whose head sits at @off, or 0
> > > + * if the slot is empty / backed up. @cursor monotonically tracks the old chunk
> > > + * boundary and must be advanced past every offset that has already been
> > > + * queried; a page order may only be read from a chunk head page, hence the lazy
> > > + * walk.
> > > + *
> > > + * Old tt chunks are self-aligned (see __ttm_pool_alloc()) and defrag only ever
> > > + * advances @off by whole old chunks or by fresh chunks at least as large as the
> > > + * old chunks they replace, so @off is always an old chunk boundary. Should that
> > > + * invariant ever break, borrowing from @off would split an old chunk (treating
> > > + * its tail pages as order-0 chunks) and corrupt page ownership between the old
> > > + * and new tt, so fail the move instead.
> > > + *
> > > + * Returns: the old chunk order, or -EINVAL if @off is not an old chunk head.
> > > + */
> > > +static int ttm_pool_defrag_old_order(struct ttm_pool *pool,
> > > +				     struct ttm_tt *old_tt,
> > > +				     pgoff_t off, pgoff_t *cursor)
> > > +{
> > > +	struct page *p;
> > > +
> > > +	while (*cursor < off) {
> > > +		p = old_tt->pages[*cursor];
> > > +		*cursor += (!p || ttm_backup_page_ptr_is_handle(p)) ? 1 :
> > > +			   1UL << ttm_pool_page_order(pool, p);
> > > +	}
> > > +
> > > +	if (WARN_ON_ONCE(*cursor != off))
> > > +		return -EINVAL;
> > > +
> > > +	p = old_tt->pages[off];
> > > +	if (!p || ttm_backup_page_ptr_is_handle(p))
> > > +		return 0;
> > > +
> > > +	return ttm_pool_page_order(pool, p);
> > > +}
> > > +
> > > +/*
> > > + * Borrow an already beneficial-order chunk from the old tt into @alloc. The
> > > + * pages stay owned by the old tt until the move commits.
> > > + */
> > > +static int ttm_pool_harvest_page(struct ttm_tt *old_tt, unsigned int order,
> > > +				 pgoff_t off, struct ttm_pool_alloc_state *alloc)
> > > +{
> > > +	pgoff_t nr = 1UL << order;
> > > +	int r;
> > > +
> > > +	/*
> > > +	 * A harvested chunk keeps the (same) bo's caching, so the deferred
> > > +	 * caching range is consistent here; flush it before committing, exactly
> > > +	 * like the caching-consistent path in ttm_pool_page_allocated().
> > > +	 */
> > > +	r = ttm_pool_apply_caching(alloc);
> > > +	if (r)
> > > +		return r;
> > > +
> > > +	/*
> > > +	 * The borrowed chunk's page pointers (consecutive struct pages of one
> > > +	 * compound allocation) and dma addresses already sit contiguously in
> > > +	 * the old tt at @off. Copy the whole run with memcpy() instead of the
> > > +	 * per-page increment loop in ttm_pool_allocated_page_commit(): for a
> > > +	 * large defrag the borrowed pages dominate the new tt, so this turns
> > > +	 * the populate fill from O(num_pages) individual stores into a handful
> > > +	 * of bulk copies.
> > > +	 */
> > > +	memcpy(alloc->pages, &old_tt->pages[off], nr * sizeof(*alloc->pages));
> > > +	alloc->pages += nr;
> > > +	alloc->remaining_pages -= nr;
> > > +
> > > +	if (alloc->dma_addr) {
> > > +		memcpy(alloc->dma_addr, &old_tt->dma_address[off],
> > > +		       nr * sizeof(*alloc->dma_addr));
> > > +		alloc->dma_addr += nr;
> > > +	}
> > > +
> > > +	alloc->caching_divide = alloc->pages;
> > > +
> > > +	return 0;
> > > +}
> > > +
> > > +static int ttm_pool_harvest_remaining(struct ttm_pool *pool,
> > > +				      struct ttm_tt *old_tt, pgoff_t off,
> > > +				      pgoff_t *cursor,
> > > +				      struct ttm_pool_alloc_state *alloc)
> > > +{
> > > +	/*
> > > +	 * @off is always an old-tt chunk head here, never a tail page. This
> > > +	 * holds because:
> > > +	 *  - Old chunks are self-aligned: the order walk in __ttm_pool_alloc()
> > > +	 *    is non-increasing and starts at an order the current offset is
> > > +	 *    aligned to, so an order-k chunk sits at a 2^k-aligned offset.
> > > +	 *  - Fresh defrag allocations are only made where the old chunk is
> > > +	 *    below the beneficial order, at an order >= the beneficial order
> > > +	 *    and aligned to it, so they cover whole old chunks and never stop
> > > +	 *    in the middle of one; old chunks at or above the beneficial order
> > > +	 *    are always harvested whole by ttm_pool_iter_reuse_old().
> > > +	 * ttm_pool_defrag_old_order() verifies this against @cursor and fails
> > > +	 * the move rather than ever borrowing a tail page.
> > > +	 */
> > > +	while (alloc->remaining_pages) {
> > > +		int order = ttm_pool_defrag_old_order(pool, old_tt, off,
> > > +						      cursor);
> > > +		pgoff_t nr;
> > > +		int r;
> > > +
> > > +		if (order < 0)
> > > +			return order;
> > > +		nr = 1UL << order;
> > > +
> > > +		r = ttm_pool_harvest_page(old_tt, order, off, alloc);
> > > +		if (r)
> > > +			return r;
> > > +
> > > +		off += nr;
> > > +	}
> > > +
> > > +	return 0;
> > > +}
> > > +
> > > +/**
> > > + * enum ttm_pool_iter_action - Outcome of a per-order allocation phase
> > > + * @TTM_POOL_ITER_FILL: A page (@it->p) was acquired; proceed to fill it in.
> > > + * @TTM_POOL_ITER_RETRY: Loop state was adjusted (e.g. order lowered or a chunk
> > > + *	harvested); re-enter the loop body for the next order.
> > > + * @TTM_POOL_ITER_STOP: The allocation is complete; stop the loop.
> > > + *
> > > + * Phase helpers return one of these (>= 0) on success, or a negative errno on
> > > + * failure (the caller then unwinds via error_free_all).
> > > + */
> > > +enum ttm_pool_iter_action {
> > > +	TTM_POOL_ITER_FILL,
> > > +	TTM_POOL_ITER_RETRY,
> > > +	TTM_POOL_ITER_STOP,
> > > +};
> > > +
> > >  /*
> > >   * struct ttm_pool_alloc_iter - Working state for the __ttm_pool_alloc() loop
> > >   *
> > > @@ -821,6 +975,7 @@ struct ttm_pool_alloc_iter {
> > >  	struct ttm_tt *tt;
> > >  	const struct ttm_operation_ctx *ctx;
> > >  	struct ttm_pool_alloc_state *alloc;
> > > +	struct ttm_tt *defrag_old_tt;
> > >  	unsigned int beneficial_order;
> > >  	gfp_t gfp_flags;
> > >  
> > > @@ -829,9 +984,52 @@ struct ttm_pool_alloc_iter {
> > >  	enum ttm_caching page_caching;
> > >  	bool allow_pools;
> > >  	bool fail_beneficial;
> > > +	unsigned int alloc_count;
> > > +	pgoff_t old_cursor;
> > >  	struct page *p;
> > >  };
> > >  
> > > +/*
> > > + * Defrag move: reuse an already beneficial-order chunk from the old tt at this
> > > + * offset rather than reallocating it. Harvest whatever order the old chunk has
> > > + * (>= beneficial order), which may exceed the order the new tt would otherwise
> > > + * pick. An order below beneficial_order is only reused for the unaligned tail
> > > + * (where there is no benefit to reallocating). Only borrows the pages; the alloc
> > > + * unwind path can drop them again.
> > > + *
> > > + * Returns TTM_POOL_ITER_RETRY when a chunk was harvested, TTM_POOL_ITER_FILL to
> > > + * fall back to a fresh allocation, or a negative errno.
> > > + */
> > > +static int ttm_pool_iter_reuse_old(struct ttm_pool_alloc_iter *it)
> > > +{
> > > +	int harvest_order;
> > > +	pgoff_t off;
> > > +	int r;
> > > +
> > > +	if (!it->defrag_old_tt || !it->beneficial_order)
> > > +		return TTM_POOL_ITER_FILL;
> > > +
> > > +	off = it->tt->num_pages - it->alloc->remaining_pages;
> > > +	harvest_order = ttm_pool_defrag_old_order(it->pool, it->defrag_old_tt,
> > > +						  off, &it->old_cursor);
> > > +	if (harvest_order < 0)
> > > +		return harvest_order;
> > > +
> > > +	if (harvest_order < it->beneficial_order &&
> > > +	    it->order >= it->beneficial_order)
> > > +		return TTM_POOL_ITER_FILL;
> > > +
> > > +	it->order = harvest_order;
> > > +	r = ttm_pool_harvest_page(it->defrag_old_tt, it->order, off, it->alloc);
> > > +	if (r)
> > > +		return r;
> > > +
> > > +	it->page_caching = it->tt->caching;
> > > +	it->allow_pools = true;
> > > +
> > > +	return TTM_POOL_ITER_RETRY;
> > > +}
> > > +
> > >  /*
> > >   * Acquire a single page for the current order, leaving it in @it->p (NULL on
> > >   * failure). Tries a same-order pool page, then a fresh system allocation. Fault
> > > @@ -874,9 +1072,10 @@ static void ttm_pool_iter_acquire_page(struct ttm_pool_alloc_iter *it)
> > >  /*
> > >   * The current order could not be satisfied. Lower it and retry, recording a
> > >   * sub-optimal backing (so the driver can later re-defrag) when we drop below
> > > - * the beneficial order.
> > > + * the beneficial order. For a defrag move that has already made partial
> > > + * progress, harvest the remaining old pages and stop instead.
> > >   *
> > > - * Returns 0 to retry the (lowered) order, or a negative errno.
> > > + * Returns TTM_POOL_ITER_RETRY, TTM_POOL_ITER_STOP, or a negative errno.
> > >   */
> > >  static int ttm_pool_iter_lower_order(struct ttm_pool_alloc_iter *it)
> > >  {
> > > @@ -886,21 +1085,30 @@ static int ttm_pool_iter_lower_order(struct ttm_pool_alloc_iter *it)
> > >  	if (!it->order)
> > >  		return -ENOMEM;
> > >  
> > > -	/*
> > > -	 * Failing to allocate at the device's beneficial order means we are
> > > -	 * about to back this object with a sub-optimal (smaller order) set of
> > > -	 * pages. Record it so the driver can later try to defragment the object
> > > -	 * back to beneficial order.
> > > -	 */
> > >  	if (it->fail_beneficial || at_beneficial) {
> > >  		it->tt->page_flags |= TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
> > >  
> > > -		/*
> > > -		 * If we are defragmenting, we only want beneficial_order, so
> > > -		 * any failure is treated as -ENOMEM.
> > > -		 */
> > > -		if (it->ctx->defrag)
> > > +		if (it->alloc_count && it->defrag_old_tt) {
> > > +			pgoff_t off = it->tt->num_pages -
> > > +				      it->alloc->remaining_pages;
> > > +			int r;
> > > +
> > > +			r = ttm_pool_harvest_remaining(it->pool,
> > > +						       it->defrag_old_tt, off,
> > > +						       &it->old_cursor,
> > > +						       it->alloc);
> > > +			if (r)
> > > +				return r;
> > > +
> > > +			return TTM_POOL_ITER_STOP;
> > > +		} else if (it->defrag_old_tt) {
> > > +			/*
> > > +			 * If we are defragmenting, we only want
> > > +			 * beneficial_order, so any failure is treated as
> > > +			 * -ENOMEM.
> > > +			 */
> > >  			return -ENOMEM;
> > > +		}
> > >  	}
> > >  
> > >  	if (it->fail_beneficial)
> > > @@ -910,7 +1118,7 @@ static int ttm_pool_iter_lower_order(struct ttm_pool_alloc_iter *it)
> > >  	it->page_caching = it->tt->caching;
> > >  	it->allow_pools = true;
> > >  
> > > -	return 0;
> > > +	return TTM_POOL_ITER_RETRY;
> > >  }
> > >  
> > >  static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> > > @@ -923,6 +1131,7 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> > >  		.tt = tt,
> > >  		.ctx = ctx,
> > >  		.alloc = alloc,
> > > +		.defrag_old_tt = restore ? NULL : ctx->defrag_old_tt,
> > >  		.beneficial_order = ttm_pool_beneficial_order(pool),
> > >  		.page_caching = tt->caching,
> > >  		.allow_pools = true,
> > > @@ -955,6 +1164,7 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> > >  	 * starts at an order @off is aligned to. @off is only non-zero when
> > >  	 * resuming an interrupted restore, which would otherwise restart at
> > >  	 * MAX_PAGE_ORDER and could place a large chunk at an unaligned offset.
> > > +	 * Defrag relies on this to borrow whole old chunks.
> > >  	 */
> > >  	if (off)
> > >  		start_order = min_t(unsigned int, start_order, __ffs(off));
> > > @@ -962,13 +1172,22 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> > >  	for (it.order = ttm_pool_alloc_find_order(start_order, alloc);
> > >  	     alloc->remaining_pages;
> > >  	     it.order = ttm_pool_alloc_find_order(it.order, alloc)) {
> > > +		/* Reuse an already beneficial-order chunk from the old tt. */
> > > +		r = ttm_pool_iter_reuse_old(&it);
> > > +		if (r < 0)
> > > +			goto error_free_all;
> > > +		if (r == TTM_POOL_ITER_RETRY)
> > > +			continue;
> > > +
> > >  		/* Acquire a page (pool / system) for this order. */
> > >  		ttm_pool_iter_acquire_page(&it);
> > >  		if (!it.p) {
> > >  			r = ttm_pool_iter_lower_order(&it);
> > > -			if (r)
> > > +			if (r < 0)
> > >  				goto error_free_all;
> > > -			continue;
> > > +			if (r == TTM_POOL_ITER_RETRY)
> > > +				continue;
> > > +			break;	/* TTM_POOL_ITER_STOP */
> > >  		}
> > >  
> > >  		r = ttm_pool_page_allocated(pool, it.order, it.p,
> > > @@ -982,6 +1201,8 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> > >  			if (r)
> > >  				goto error_free_all;
> > >  		}
> > > +
> > > +		it.alloc_count++;
> > >  	}
> > >  
> > >  	r = ttm_pool_apply_caching(alloc);
> > > @@ -1000,6 +1221,12 @@ static int __ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> > >  	if (tt->restore)
> > >  		return r;
> > >  
> > > +	/*
> > > +	 * Drop any pages borrowed from the old tt during a defrag move: they are
> > > +	 * still owned by the old tt and must not be freed here.
> > > +	 */
> > > +	ttm_tt_defrag_disown_borrowed(tt, it.defrag_old_tt);
> > > +
> > >  	caching_divide = alloc->caching_divide - tt->pages;
> > >  	ttm_pool_free_range(pool, tt, tt->caching, 0, caching_divide);
> > >  	ttm_pool_free_range(pool, tt, ttm_cached, caching_divide,
> > > diff --git a/drivers/gpu/drm/ttm/ttm_tt.c b/drivers/gpu/drm/ttm/ttm_tt.c
> > > index b645a1818184..2388ff794a59 100644
> > > --- a/drivers/gpu/drm/ttm/ttm_tt.c
> > > +++ b/drivers/gpu/drm/ttm/ttm_tt.c
> > > @@ -450,6 +450,73 @@ void ttm_tt_unpopulate(struct ttm_device *bdev, struct ttm_tt *ttm)
> > >  }
> > >  EXPORT_SYMBOL_FOR_TESTS_ONLY(ttm_tt_unpopulate);
> > >  
> > > +/**
> > > + * ttm_tt_defrag_disown_borrowed() - Drop borrowed defrag pages from a tt
> > > + * @tt: The tt to drop the borrowed page references from.
> > > + * @src: The tt the pages may have been harvested from, or NULL.
> > > + *
> > > + * During a defragmentation move the freshly (re)allocated tt may harvest
> > > + * already beneficial-order chunks from the BO's old tt, sharing the underlying
> > > + * pages instead of reallocating them. Until the move commits these pages stay
> > > + * owned by the old tt. Clearing a tt's slots for every page it shares with
> > > + * @src (the same struct page at the same index) makes that tt's teardown leave
> > > + * the shared pages alone, so they are freed exactly once by their owner.
> > > + *
> > > + * This is used both to unwind a failed defrag move (disown the borrowed pages
> > > + * from the new tt, leaving the old tt intact) and to commit a successful one
> > > + * (disown the now-transferred pages from the old tt, leaving them owned by the
> > > + * new tt).
> > > + */
> > > +void ttm_tt_defrag_disown_borrowed(struct ttm_tt *tt, const struct ttm_tt *src)
> > > +{
> > > +	pgoff_t i = 0, run_start = 0;
> > > +	bool in_run = false;
> > > +
> > > +	if (!tt || !src)
> > > +		return;
> > > +
> > > +	/*
> > > +	 * Borrowing happens at chunk granularity: a borrowed chunk shares the
> > > +	 * same struct page on both tts across its whole allocation order, while
> > > +	 * a non-borrowed chunk differs across its whole order. Stride by @src's
> > > +	 * chunk order instead of walking every page, coalescing the borrowed
> > > +	 * (matching) chunks into runs and clearing each run with a single
> > > +	 * memset rather than a per-page store. @src is a fully populated,
> > > +	 * non-dma_alloc tt (the defrag path), so its page order is recorded in
> > > +	 * page->private and read via ttm_pool_page_order_nodma().
> > > +	 */
> > > +	while (i < tt->num_pages) {
> > > +		struct page *sp = src->pages[i];
> > > +		unsigned int order = sp ? ttm_pool_page_order_nodma(sp) : 0;
> > > +		pgoff_t nr = 1UL << order;
> > > +
> > > +		if (sp && tt->pages[i] == sp) {
> > > +			if (!in_run) {
> > > +				run_start = i;
> > > +				in_run = true;
> > > +			}
> > > +		} else if (in_run) {
> > > +			memset(&tt->pages[run_start], 0,
> > > +			       (i - run_start) * sizeof(*tt->pages));
> > > +			if (tt->dma_address)
> > > +				memset(&tt->dma_address[run_start], 0,
> > > +				       (i - run_start) *
> > > +				       sizeof(*tt->dma_address));
> > > +			in_run = false;
> > > +		}
> > > +
> > > +		i += nr;
> > > +	}
> > > +
> > > +	if (in_run) {
> > > +		memset(&tt->pages[run_start], 0,
> > > +		       (i - run_start) * sizeof(*tt->pages));
> > > +		if (tt->dma_address)
> > > +			memset(&tt->dma_address[run_start], 0,
> > > +			       (i - run_start) * sizeof(*tt->dma_address));
> > > +	}
> > > +}
> > > +
> > >  #ifdef CONFIG_DEBUG_FS
> > >  
> > >  /* Test the shrinker functions and dump the result */
> > > diff --git a/include/drm/ttm/ttm_bo.h b/include/drm/ttm/ttm_bo.h
> > > index c5205b8e8f10..22d12fea6f3c 100644
> > > --- a/include/drm/ttm/ttm_bo.h
> > > +++ b/include/drm/ttm/ttm_bo.h
> > > @@ -211,6 +211,18 @@ struct ttm_operation_ctx {
> > >  	 * order.
> > >  	 */
> > >  	bool defrag;
> > > +	/**
> > > +	 * @defrag_old_tt: During a defragmentation move, the bo's existing
> > > +	 * (populated) tt that is being relocated. The page allocator may
> > > +	 * harvest already beneficial-order chunks from this tt to back the new
> > > +	 * tt instead of reallocating them, avoiding alloc/free churn for large
> > > +	 * buffers. Harvested pages are only borrowed: they stay owned by
> > > +	 * @defrag_old_tt until the move commits, at which point
> > > +	 * ttm_tt_defrag_disown_borrowed() clears the old tt's slots for the
> > > +	 * transferred pages so they are not freed when the old tt is torn down.
> > > +	 * NULL for non-defrag operations.
> > > +	 */
> > > +	struct ttm_tt *defrag_old_tt;
> > >  	/**
> > >  	 * @resv: Reservation object to be used together with
> > >  	 * @allow_res_evict.
> > > diff --git a/include/drm/ttm/ttm_tt.h b/include/drm/ttm/ttm_tt.h
> > > index ce7533677d77..55c35bcf134d 100644
> > > --- a/include/drm/ttm/ttm_tt.h
> > > +++ b/include/drm/ttm/ttm_tt.h
> > > @@ -284,6 +284,8 @@ int ttm_tt_populate(struct ttm_device *bdev, struct ttm_tt *ttm,
> > >   */
> > >  void ttm_tt_unpopulate(struct ttm_device *bdev, struct ttm_tt *ttm);
> > >  
> > > +void ttm_tt_defrag_disown_borrowed(struct ttm_tt *tt, const struct ttm_tt *src);
> > > +
> > >  /**
> > >   * ttm_tt_mark_for_clear - Mark pages for clearing on populate.
> > >   *
> > > 
> > 
> > 
> > 
> > 
