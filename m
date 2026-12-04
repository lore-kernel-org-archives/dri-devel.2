Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA47606A6A0
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 04:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g7rr+FlH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E35B10E80D;
	Fri,  4 Dec 2026 04:20:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A4BD10E80D;
 Fri,  4 Dec 2026 04:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796358027; x=1827894027;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=SCidETLIueJSmxBeRHnm9A19Nw9m9jhA+26nzDzuZdg=;
 b=g7rr+FlH0NFIqBMOAoSOcQlZCKZ2d/NoMmnQ/LtrLLQ9mREzre2ho2jF
 SNbLYMJbiGc5aB5oeW5Ji0gmGNhi8eNkK+ZpbN5+/7ZY6wxfuK3PDWcLy
 utlMja8zN3HfS6tjFtT3hJpOzsaVNqF2ZMiA3q/ZgnYkzVJ0gQ3cDdqu3
 941NPHitpuHmEHmLSeKnRI7B1pz63soCXJODW9Wx1g2E0PuATYVFL8vWd
 qNBLa3GVJWlnVV6JoSeOG5ji/TgdmplqpsQoojbQL43THe8oHtkFTWxil
 8f5NmRlTGGYdqMJDHA+XyII/b9XluCWce0FU6WVzfm+BNDql9N0ZjD4O3 A==;
X-CSE-ConnectionGUID: Gb3PD9BTTQmdhsbjkw2rTQ==
X-CSE-MsgGUID: LuMKknUeQNK2ywDVpq5cOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5351504"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5351504"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 20:20:26 -0800
X-CSE-ConnectionGUID: M8B15CSvQKCTzCyg4J/Iow==
X-CSE-MsgGUID: kjSWW1jWR0GQhwI10wt9vA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14148896"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 20:20:26 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 20:20:25 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 20:20:25 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.28) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 20:20:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L6X5CLCpGcdGeH2+QZmIN90mMORVyOOaKwdgg5c6y+SfrrEvRM3ELWY9rm7uXx7/s7PGvbc/Q2rjU9KLvAPGAfjmi88b30ccV+/2DTbOKeRnQAfOZq4emPwQSYBxRiRTfEUlPAAscOt9OmP+AafVaZn/y5qO1NfOpKQdxLVS5+d0zNeQ/OKD+4usOOmPED7UuokbsHmL+ceU0nq9SY8jfbJ/mzV1fEshwtuMW8fNiDfaIAKOWlqFwlGEiGkrdD2W3F4p8ALPthqoOIS53SgKpnK+zCYWJ2rqTJNL4vgjSUjJmsUIFfz8kb5iOfXa/dy8UzlIqJ85WJ+ZNj5QS2q3WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vgiN3HFPwVOuTeiBSa7flckKoQR08YSelDNTrCT79Nk=;
 b=elIn7cC/dkxEo1IapsGr5PW56nlOwseFBzi4/oREwFyDT4UNkUHhxqJ8IYlPuoC8myNhMlSO9T2Rmf+Jurs4e1fW7h/HUQhp8RpEwN4gKO2hYtjLGMqMMdSO71Ns6/nngp8zp8CX8gNDrU9mIwR3n16G+5joS1HNHyqThwUi8NckuMC0BDA3U8icRcuzFzsAKoGqqVvlcuWYzzgyS5FWx81BkESxTSkdBVqR80E1ylbVI941loRzWWVdqPI8hZZnF4hh7LWFNXUvNmvGFDPEMcoD22swvky6EJxDL6mkNxPTl7xhNzLubcIaK4wmzXIpAgEIYwMvlPHesnb9N0o5sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by DM3PPFEF920636F.namprd11.prod.outlook.com (2603:10b6:f:fc00::f5d)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 04:20:18 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 04:20:17 +0000
Date: Thu, 3 Dec 2026 20:20:13 -0800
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
Subject: Re: [PATCH v6 11/35] drm/ttm: Add full out-of-lock preallocation for
 ttm_pool_alloc()
Message-ID: <axI/fV777J2ZFY25@gsse-cloud1.jf.intel.com>
References: <20261203202352.4153159-1-matthew.brost@intel.com>
 <20261203202352.4153159-12-matthew.brost@intel.com>
 <axI17TS1sjfLGVi7@nvishwa1-desk>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axI17TS1sjfLGVi7@nvishwa1-desk>
X-ClientProxiedBy: PH7P221CA0039.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:33c::18) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|DM3PPFEF920636F:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e207246-a5d9-4ca2-a7b8-08df51bde6cb
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|5023799004|11063799006|4143699003|6133799003|261009221227099003|261009223027099003|261009223327099003|261009220027099003|261009221727099003|18002099003|56012099006|10067099003|261102123227099003|261102130727099003|261022105027099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261021123027099003|261021121427099003|22082099003;
X-Microsoft-Antispam-Message-Info: Jhx9DQR9LerIZP4oNdWZeU8vASoa3T86MM16frrG1bfHyUXmEn3QQ1U/uad7J2bwLbCf+GBEbPLZhiiogDwRK04VsXDz/x9r87VRC4CVT4BrSrtuQ5IkK4meqIh8/wagyNembkdiFtCV/ViwYsqVTSgHB31Ht+uA1euD3zhpJWW+sbp9xgsslvf0p1Ca/5imPErYkmM3vUEkOK/u6vgSwau8NDq9DERiQv6SFiCGE3j23apJkuSp8Gm7+fD9KrCDFjCGgsWh7+8iCNKloAWfq6u5PgyJGXPxAmvDQmqpcGx3WNVuo5seBgdHUW84Q24kFMtUsyzRdS2ypVCMYbbN6YdV0Cgc5YmkqvtGbXpB3F5B+hxy8+nsfLgmuPaY1j5qypl6wdUcmJmfXFIaxezBl67N6YySlXNb5Vpw4w2/H5gfyZQa85OEOpDok0j3Uv+m9U8lZp3+rU+jpDNQ6FuW7I9eqp3D77xJRrKw7u6Pk3ZDUylFCw4YOX++8hVlSXqg+UtzPmO8YcfDrhOFXWEg9cuRGEfxhLppqg1UqSALpM5WIpjWAw6hjqShNCj0FthzabUx5smxGVdg0BuWoGm5VMPKis42R5cmJbz4kVwfkZai0kUbiqj2HRTEMdcAUT3uSurj1TCrCrF/nj0QvniC5dXsnSmZ9shLWDSnCBn8MTs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(5023799004)(11063799006)(4143699003)(6133799003)(261009221227099003)(261009223027099003)(261009223327099003)(261009220027099003)(261009221727099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261102130727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261021121427099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?53lAO+gW+TZFW60Am3J4RgtD8D1qS3ZTLUJj/tkJeAN/BZFNzs+VzTwa4X?=
 =?iso-8859-1?Q?uOfZbNUAewfc/dcpA4CEu09PdLxsISd6hBpNExEur8d2FEDXSB6sE8xJad?=
 =?iso-8859-1?Q?1FZ690jbitIshswnWRrkfkCnjWKcKOzPmD3hAO9+GwW1CPWVBBe2VmCKaf?=
 =?iso-8859-1?Q?grKfugWDS+75L6yZ7X7nWdrElFoGba9YN4/8mCByW53bEOWK6Fsvr+qX9u?=
 =?iso-8859-1?Q?XAUn5fZbliP9XogVf++yTS9Mq5Hp0aQ+TUEtb698c7Plg6tEsi1IVv8BIR?=
 =?iso-8859-1?Q?vjsRUkTdPLb+OelIgvNhpmdcMNKO/g+hcRtpW1ox0JxKZ1vLFnIeJ7MoHA?=
 =?iso-8859-1?Q?PP4B6D9Y8G7P/aF4RiIvMXCW2KDFXuHVNDb6wSG4CAL4+tiGkInAKIH2k7?=
 =?iso-8859-1?Q?vof8kePQ5CsRHxf7C7EprusGUJqTj4AiQH8+zFOMa4e4S93vBoXn4c3WRi?=
 =?iso-8859-1?Q?qLO8gNKvMB+VNXCvuz9w/5jFGYs8HbNoytiM2JrQ5ivOc1Itd/8CYKASnY?=
 =?iso-8859-1?Q?zcRDZ5w3NRTKISMG0lwvf+djg3hBz9PjfEmQZr8ktNcydWBvXLJGDbu4Zx?=
 =?iso-8859-1?Q?Fq/w2Tcy4fi1BZzFx4zT8hkdJ9jgsEfgaeP/Gh4NMOt8UaFclSDQCu6jdN?=
 =?iso-8859-1?Q?nVxDgGD8xkahIPQZ9InSFKVU5Cz8TW+KBxSFbvqoQRCrF8r451xk2w9dlX?=
 =?iso-8859-1?Q?+yc3G3hMJH/+19bgq5JPztK5ccWgsACt/PHE1881cyP26YhaquKwQs6upT?=
 =?iso-8859-1?Q?8Ltgqwhlu8CVkOLPtADXaYVPCLDrkwWkR4884T/AIOZ0tAG2CHpXeYemfY?=
 =?iso-8859-1?Q?VY3H+hCue/FxwVMn2rwQ7Mf43YJQOm8wcr2Orxkr+E3kbCKZdCyfVdDJZw?=
 =?iso-8859-1?Q?7/pfuHABmkM6p9OFVymW4Zbor/fex2ZpOTtqAIc7u3b51N/1IuWLL1C7k+?=
 =?iso-8859-1?Q?H/dpBLWjDs8lrk6TktjuG4unwai8pwuxQVvjmA1fUum7aAeNIhnGU8Ulv5?=
 =?iso-8859-1?Q?CO0Kq1JmMNX8eQgfVaa1syIGWlDNKfE+a/lTYCI5IiIAt5Vx5QIpgXC9/l?=
 =?iso-8859-1?Q?grLv46m2PBXjP9fO8fSkgWX4M9JPDmL0Mx6C6JNvjFtCzWpm7WQxOtGgEN?=
 =?iso-8859-1?Q?ZS6pIKMs0fb56vIphZdRN0slQClrW2RSB+DT5wKD9YPNSyAtzxi2Pma5VT?=
 =?iso-8859-1?Q?gFVRuMpzf+NF/XuYz+qtgoPpsNhEfemo+eAohyMH5AkFVNCabfvW7U3Phd?=
 =?iso-8859-1?Q?3fw5nw/+QfW0+83lmtJi3D12aKfKzjE8ww+eeilvDAHLga7fnJ0xB5CfI9?=
 =?iso-8859-1?Q?Al0LoeHJ/C/7z1xP7OFHyh0P+v6xCXK6IzXLGF9dMTXmzaEmzV0G7Wa+vj?=
 =?iso-8859-1?Q?9dTFYav8/27WZBu6FuFebHYsFK/ldFKqrtd75wjIQN6yVzYYLyA5/mGV31?=
 =?iso-8859-1?Q?NZDfwFCa4zbtrRQdmzur17euI2bVxhZa2O6JAYx8JSwu02KUNAjNMcaWd7?=
 =?iso-8859-1?Q?1fpJt3i77/vClnCvFrWacEbnPBC50zRYQD29HubJqU3tOcfhTkw7TE+0iS?=
 =?iso-8859-1?Q?6TWCwm4rsf3oERFClcmcZ36IuxmqJeqTCyQYM74fTmDjlejaujhTQmnh1x?=
 =?iso-8859-1?Q?gSc4gJyDRlVigelfebZIPO6gojQPzV38L4S9Cxu5AgeLWo1Izb4NrZW85D?=
 =?iso-8859-1?Q?amZFFOfQtBpE2/9iy9mq9bRarfiANBnJHcEONqfLj7laskbT3aJToSP032?=
 =?iso-8859-1?Q?4NbBjXT4eLBu4AngwHw/IlZPF4vN2Y8wPwceM1KEkHXZzO4iMBDmyMyL4V?=
 =?iso-8859-1?Q?cI7l1Kqkgg=3D=3D?=
X-Exchange-RoutingPolicyChecked: RCIXQ22ZFYoAeIWQq3lX1SbSyQcY1rhIqVjOOTxqntNyHQuOsDeix4Cf6cZdOnSGYzYPBqKVqK6CnXecx0YohuV5pk7pO+Iuxe3RiPhOKMuLeymdq+6vpnDYx/QOmzghxtGe7xgldldrxrFCufPoxCI0IW2fn7L7wEojM9k0OD5DpaXpuSQJOmDFsAidz2R/Gpn07fN38pMwY5o6kmC25hsxrLYtF6J1GcQFE+z+cgLBR9s/xCT/FBeKctybvIhqCXPaJcUjH2JJI9Gg0h/KM+BBl86eeNxQk8fiz6fpyRL+8tJ1rkTeBjJWWBMCKB9oaSPyildtwQf3Ac/dEz5TAQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e207246-a5d9-4ca2-a7b8-08df51bde6cb
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 04:20:17.4918 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CGAVewNPUxP9kcKzztHwrzwiDGTYzkbW9YY60thCsNNUIVCs+BZ2MeGCACDm1xkKSRRgeNTvtacBd/wLLGnwKg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFEF920636F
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 07:39:25PM -0800, Niranjana Vishwanathapura wrote:
> On Thu, Dec 03, 2026 at 12:23:28PM -0800, Matthew Brost wrote:
> > ttm_pool_prealloc_fill() lets a driver preallocate beneficial-order pages
> > outside the dma-resv lock for a defragmentation move, so the high-order
> > allocations that may stall in reclaim/compaction happen off the critical
> > section.  That bag is deliberately partial: it holds only interchangeable
> > beneficial-order chunks and the allocator consumes it opportunistically,
> > falling back to in-line allocation for everything else.
> > 
> > An ordinary populate of a system-memory buffer object has the same
> > problem - the whole backing is allocated under the dma-resv lock - but no
> > way to move it out of the critical section, because the existing bag does
> > not cover sub-beneficial orders and does not describe a full tt.
> > 
> > Add a "full" flavour of the same preallocation mechanism:
> > 
> >  - struct ttm_pool_prealloc gains a @full flag.  In full mode the bag is
> >    an ordered tiling of an entire tt at mixed orders (pool pages
> >    included), rather than a set of interchangeable beneficial-order
> >    chunks.  The per-chunk order is recorded on the page itself and read
> >    back at consume time, so no parallel order array is needed.
> > 
> >  - ttm_pool_prealloc_fill_full() allocates the whole backing for a tt of
> >    @num_pages pages up front, mirroring the in-line allocator's order
> >    walk (highest order first, capped by the remaining page count).  It
> >    reuses the existing unlocked helpers (ttm_pool_prealloc_gfp(),
> >    ttm_pool_set_caching()) via a new ttm_pool_take_page() helper that
> >    tries a same-order pool page before a fresh system allocation.
> > 
> >  - ttm_pool_prealloc_fini() frees any unconsumed tail at each chunk's own
> >    order when @full.
> > 
> >  - ttm_pool_prealloc_fill_full() takes a @beneficial_reclaim_backoff
> >    argument, plumbed to ttm_pool_alloc_page(), that lets the caller
> >    allocate higher-order chunks without aggressive reclaim/compaction.
> >    This suits a driver that upgrades suboptimal pages to beneficial order
> >    in place later (e.g. via a background defragmenter) and so has no need
> >    to stall the user context reclaiming for contiguity up front.
> > 
> >  - __ttm_pool_alloc() consumes a full bag with a single early branch in
> >    ttm_pool_iter_acquire_page(): install the next chunk as-is (order
> >    taken from the page) and return; once the best-effort bag is drained
> >    the loop falls through to normal in-line allocation.  The defrag
> >    harvest and reuse-old phases are inert here as there is no
> >    defrag_old_tt.
> > 
> > Like the defrag bag, this is best-effort: a short fill is fine (the pool
> > allocates the shortfall in-line) and DMA-alloc pools are unsupported
> > (caching is applied on the kernel mapping).  No functional change for
> > existing users; the new fill routine has no in-tree caller yet.
> > 
> > v4:
> > - Reject prealloc / TT caching mismatches (Niranjana)
> > v5:
> > - Fix kernel doc (Sashiko)
> > v6:
> > - Skip pool probes at orders already found empty during fill (Sashiko)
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
> > Signed-off-by: Matthew Brost <matthew.brost@intel.com>
> > ---
> > drivers/gpu/drm/ttm/ttm_pool.c | 247 ++++++++++++++++++++++++++++++++-
> > include/drm/ttm/ttm_bo.h       |  23 +--
> > include/drm/ttm/ttm_pool.h     |  27 +++-
> > 3 files changed, 274 insertions(+), 23 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/ttm/ttm_pool.c b/drivers/gpu/drm/ttm/ttm_pool.c
> > index bac4d45cc330..3600c2ea56af 100644
> > --- a/drivers/gpu/drm/ttm/ttm_pool.c
> > +++ b/drivers/gpu/drm/ttm/ttm_pool.c
> > @@ -1107,6 +1107,7 @@ int ttm_pool_prealloc_fill(struct ttm_pool *pool, enum ttm_caching tt_caching,
> > 	pp->caching = tt_caching;
> > 	pp->count = 0;
> > 	pp->used = 0;
> > +	pp->full = false;
> > 
> > 	/* Nothing to gain without a beneficial order or for DMA-alloc pools. */
> > 	if (!order || !count || ttm_pool_uses_dma_alloc(pool))
> > @@ -1163,6 +1164,199 @@ int ttm_pool_prealloc_fill(struct ttm_pool *pool, enum ttm_caching tt_caching,
> > }
> > EXPORT_SYMBOL(ttm_pool_prealloc_fill);
> > 
> > +/*
> > + * Acquire a single *@order chunk, trying a same-order pool page first (already
> > + * carries @caching) then a fresh system allocation (write-back). Runs unlocked.
> > + * When @beneficial_reclaim_backoff is set, higher-order system allocations skip
> > + * aggressive reclaim/compaction (see ttm_pool_alloc_page()).
> > + *
> > + * A fresh system page is write-back and needs the tt's caching applied later in
> > + * bulk; *@need_caching is set true for it and false for a (pre-cached) pool
> > + * page.
> > + *
> > + * On a genuine failure *@order is left untouched (the caller lowers it by one
> > + * and retries). Fault injection instead pretends allocation at (or above) the
> > + * beneficial order failed and lowers *@order to the beneficial order, so the
> > + * caller's next attempt lands below it - mirroring the in-line acquire path's
> > + * fail_beneficial jump and exercising the beneficial_order_failed tracking
> > + * without driving the system into real fragmentation.
> > + *
> > + * @pool_miss is a bitmask of orders whose pool type was found empty earlier in
> > + * this fill; those orders skip the pool probe, as ttm_pool_type_take() takes
> > + * the list_lru lock even on an empty list (mirrors the in-line acquire path's
> > + * allow_pools). A miss here sets the order's bit.
> > + *
> > + * Returns NULL if no page of *@order could be obtained.
> > + */
> > +static struct page *ttm_pool_take_page(struct ttm_pool *pool,
> > +				       enum ttm_caching caching,
> > +				       unsigned int *order, gfp_t gfp,
> > +				       bool *need_caching,
> > +				       unsigned long *pool_miss,
> > +				       bool beneficial_reclaim_backoff)
> > +{
> > +	unsigned int beneficial = ttm_pool_beneficial_order(pool);
> > +	struct ttm_pool_type *pt;
> > +	struct page *p;
> > +
> > +	*need_caching = false;
> > +
> > +	if (IS_ENABLED(CONFIG_FAULT_INJECTION) && beneficial &&
> > +	    *order >= beneficial &&
> > +	    should_fail(&beneficial_order_fault_inject, 1)) {
> > +		*order = beneficial;
> > +		return NULL;
> > +	}
> > +
> > +	pt = ttm_pool_select_type(pool, caching, *order);
> > +	if (pt && !(*pool_miss & BIT(*order))) {
> > +		p = ttm_pool_type_take(pt, ttm_pool_nid(pool));
> > +		if (p)
> > +			return p;	/* pool page already carries @caching */
> > +		*pool_miss |= BIT(*order);
> > +	}
> > +
> > +	p = ttm_pool_alloc_page(pool, gfp, *order, beneficial_reclaim_backoff);
> > +	if (!p)
> > +		return NULL;
> > +
> > +	/* Fresh system page is write-back; caller applies @caching in bulk. */
> > +	*need_caching = true;
> > +	return p;
> > +}
> > +
> > +/**
> > + * ttm_pool_prealloc_fill_full() - Preallocate a whole tt's backing outside any
> > + * lock
> > + * @pool: The pool to allocate from.
> > + * @tt_caching: The requested cpu-caching for the pages allocated.
> > + * @pp: Prealloc bag to fill; marked @full and tiled with mixed-order chunks.
> > + * @num_pages: Number of 4K pages the tt needs backed.
> > + * @beneficial_reclaim_backoff: Do not perform aggressive reclaim at the
> > + * beneficial order.
> > + *
> > + * Unlike ttm_pool_prealloc_fill() (which parks a bag of interchangeable
> > + * beneficial-order defrag chunks), this allocates the ENTIRE backing for a tt
> > + * of @num_pages pages up front, at whatever mix of orders is available (pool
> > + * pages included), so that the subsequent __ttm_pool_alloc() under the dma-resv
> > + * lock merely installs the pages without stalling in reclaim/compaction. The
> > + * chunk orders mirror the in-line allocator's order walk; each chunk's order is
> > + * recorded on the page itself and read back at consume time.
> > + *
> > + * May sleep/reclaim freely as it runs unlocked. When
> > + * @beneficial_reclaim_backoff is set, higher-order chunks are taken without
> > + * aggressive reclaim/compaction: the caller relies on a background
> > + * defragmenter to upgrade to beneficial-order pages in place later, so there
> > + * is no need to stall the user context reclaiming for contiguity here. A short
> > + * fill is fine: the pool falls back to in-line allocation for the shortfall.
> > + * DMA-alloc pools are not supported (the bag stays empty). Returns 0 (release
> > + * with ttm_pool_prealloc_fini()).
> > + */
> > +int ttm_pool_prealloc_fill_full(struct ttm_pool *pool,
> > +				enum ttm_caching tt_caching,
> > +				struct ttm_pool_prealloc *pp,
> > +				unsigned int num_pages,
> > +				bool beneficial_reclaim_backoff)
> > +{
> > +	gfp_t gfp = ttm_pool_prealloc_gfp(pool) | __GFP_ZERO |
> > +		__GFP_RETRY_MAYFAIL | __GFP_NOWARN;
> > +	unsigned int highest = MAX_PAGE_ORDER;
> > +	unsigned int remaining = num_pages;
> > +	struct page **cpages = NULL;
> > +	unsigned int ncpages = 0;
> > +	unsigned long pool_miss = 0;
> > +	int r;
> > +
> > +	BUILD_BUG_ON(MAX_PAGE_ORDER >= BITS_PER_LONG);
> > +
> > +	pp->pages = NULL;
> > +	pp->order = 0;
> > +	pp->caching = tt_caching;
> > +	pp->count = 0;
> > +	pp->used = 0;
> > +	pp->full = true;
> > +
> > +	/* Caching is applied on the kernel mapping, so DMA-alloc is unsupported. */
> > +	if (!num_pages || ttm_pool_uses_dma_alloc(pool))
> > +		return 0;
> > +
> > +	/* Worst case is one order-0 chunk per page. */
> > +	pp->pages = kvzalloc_objs(*pp->pages, num_pages);
> > +	if (!pp->pages)
> > +		return 0;
> > +
> > +	/*
> > +	 * Fresh write-back chunks get their caching changed in a single
> > +	 * set_pages_array_*() after the fill; collect their constituent pages
> > +	 * into an unpacked scratch array (one entry per 4K page) since the
> > +	 * packed bag holds mixed-order chunks. Cached tts and pool pages need
> > +	 * no change (and non-x86 handles caching at map time).
> > +	 */
> > +	if (IS_ENABLED(CONFIG_X86) && tt_caching != ttm_cached) {
> > +		cpages = kvzalloc_objs(*cpages, num_pages);
> > +		if (!cpages) {
> > +			kvfree(pp->pages);
> > +			pp->pages = NULL;
> > +			return 0;
> > +		}
> > +	}
> > +
> > +	while (remaining) {
> > +		unsigned int order = min_t(unsigned int, highest,
> > +					   __fls(remaining));
> > +		bool need_caching;
> > +		struct page *p;
> > +
> > +		for (;;) {
> > +			p = ttm_pool_take_page(pool, tt_caching, &order, gfp,
> > +					       &need_caching, &pool_miss,
> > +					       beneficial_reclaim_backoff);
> > +			if (p)
> > +				break;
> > +			if (!order)
> > +				goto apply_caching;	/* short fill */
> > +			/*
> > +			 * Genuine failure: retry one order down. A fault
> > +			 * injection lowered @order to the beneficial order
> > +			 * above, so this drops it below - landing on a
> > +			 * sub-optimal (defrag-worthy) chunk.
> > +			 */
> > +			order--;
> > +		}
> > +
> > +		pp->pages[pp->count++] = p;
> > +		if (cpages && need_caching)
> > +			ttm_pool_prealloc_stage_caching(cpages, &ncpages, p,
> > +							order);
> > +		remaining -= 1u << order;
> > +		highest = order;
> > +	}
> > +
> > +apply_caching:
> > +	/*
> > +	 * Apply the requested caching to every collected page in one shot. On
> > +	 * failure the pages' caching is indeterminate, so drop the whole bag
> > +	 * (freeing restores write-back) and let the consumer allocate in-line.
> > +	 */
> > +	r = ttm_pool_prealloc_apply_caching(tt_caching, cpages, ncpages);
> > +	kvfree(cpages);
> > +	if (r) {
> > +		unsigned int i;
> > +
> > +		for (i = 0; i < pp->count; i++) {
> > +			struct page *p = pp->pages[i];
> > +
> > +			ttm_pool_free_page(pool, tt_caching,
> > +					   ttm_pool_page_order_nodma(p), p,
> > +					   false);
> > +		}
> > +		pp->count = 0;
> > +	}
> > +
> > +	return 0;
> > +}
> > +EXPORT_SYMBOL(ttm_pool_prealloc_fill_full);
> > +
> > /**
> >  * ttm_pool_prealloc_fini() - Release unconsumed preallocated pages
> >  * @pool: The pool the pages came from.
> > @@ -1172,9 +1366,13 @@ void ttm_pool_prealloc_fini(struct ttm_pool *pool, struct ttm_pool_prealloc *pp)
> > {
> > 	unsigned int i;
> > 
> > -	for (i = pp->used; i < pp->count; ++i)
> > -		ttm_pool_free_page(pool, pp->caching, pp->order, pp->pages[i],
> > -				   false);
> > +	for (i = pp->used; i < pp->count; ++i) {
> > +		struct page *p = pp->pages[i];
> > +		unsigned int order = pp->full ?
> > +			ttm_pool_page_order_nodma(p) : pp->order;
> > +
> > +		ttm_pool_free_page(pool, pp->caching, order, p, false);
> > +	}
> 
> NIT..I totally agree that fixing the shashiko issue reported here about
> returning unconsumed WC/UC chunks to the TTM pool is not critical as
> that should rarely happen, it is not on critical path and it is just a
> minor perf win.
> 
> But the fix seems simple (as per LLM)...
> 
>         struct ttm_pool_type *pt = ttm_pool_select_type(pool, pp->caching, order);
> 
>         if (pt)
>             ttm_pool_type_give(pt, p);
>         else
>             ttm_pool_free_page(pool, pp->caching, order, p, false);
> 
> Not sure if it is worth addressing it while we are here.
> 

I replied to Sashiko. While this is a simple code fix, my thinking is
that when this happens, the core MM buddy allocator no longer has any
order-9 or order-10 pages available. At that point, it is time to
trigger heavy reclaim activity (shrinking, compaction, etc.) to restore
the health of those page orders system-wide.

Even if a GPU page happens to free a page back to the pool between the
initial allocation failure and the defragmenter firing, those pages
would be reclaimed in the worst case, found again through the buddy
allocator, and could require bouncing the caching mode twice. That's not
ideal, but other stale caches would be cleaned up at the same time, and
compaction would also run, helping restore the health of the buddy
allocator.

Overall, I think this approach benefits the system as a whole.

Matt 

> But in anycase, the patch LGTM.
> Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
> 
> > 	kvfree(pp->pages);
> > 	pp->pages = NULL;
> > 	pp->count = 0;
> > @@ -1313,9 +1511,10 @@ static int ttm_pool_iter_reuse_old(struct ttm_pool_alloc_iter *it)
> > 
> > /*
> >  * Acquire a single page for the current order, leaving it in @it->p (NULL on
> > - * failure). Tries, in order: a beneficial-order page preallocated outside the
> > - * dma-resv lock (defrag), a same-order pool page, then a fresh system
> > - * allocation. Fault injection can force the beneficial-order paths to "fail".
> > + * failure). Tries, in order: a chunk from a full out-of-lock prealloc (populate
> > + * of the whole tt), a beneficial-order page preallocated outside the dma-resv
> > + * lock (defrag), a same-order pool page, then a fresh system allocation. Fault
> > + * injection can force the beneficial-order paths to "fail".
> >  */
> > static void ttm_pool_iter_acquire_page(struct ttm_pool_alloc_iter *it)
> > {
> > @@ -1324,6 +1523,39 @@ static void ttm_pool_iter_acquire_page(struct ttm_pool_alloc_iter *it)
> > 
> > 	it->p = NULL;
> > 
> > +	/*
> > +	 * Full prealloc: the entire backing was allocated (pool + system, at
> > +	 * mixed orders) outside the dma-resv lock. Install the next chunk as-is,
> > +	 * taking its order from the page. Allocates in-line once the
> > +	 * best-effort bag is drained.
> > +	 */
> > +	if (pp && pp->full && pp->used < pp->count) {
> > +		it->fail_beneficial = false;
> > +		it->p = pp->pages[pp->used++];
> > +		it->order = ttm_pool_page_order_nodma(it->p);
> > +		it->page_caching = it->tt->caching;
> > +
> > +		/*
> > +		 * The full prealloc tiles at whatever orders were available
> > +		 * without stalling in reclaim. A sub-beneficial chunk only
> > +		 * means a sub-optimal backing (defrag-worthy) when it sits in a
> > +		 * beneficial-order aligned region that fully fits in the tt -
> > +		 * that region could have been a beneficial-order page. A low
> > +		 * order in the unaligned trailing tail is expected and must not
> > +		 * flag the tt (mirrors ttm_pool_harvest_remaining()).
> > +		 */
> > +		if (it->beneficial_order && it->order < it->beneficial_order) {
> > +			pgoff_t bnr = 1UL << it->beneficial_order;
> > +			pgoff_t off = it->tt->num_pages -
> > +				      it->alloc->remaining_pages;
> > +
> > +			if (round_down(off, bnr) + bnr <= it->tt->num_pages)
> > +				it->tt->page_flags |=
> > +					TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
> > +		}
> > +		return;
> > +	}
> > +
> > 	/*
> > 	 * Fault injection: pretend allocation at (or above) the device's
> > 	 * beneficial order failed, forcing a sub-optimal backing. Exercises the
> > @@ -1582,7 +1814,8 @@ int ttm_pool_alloc(struct ttm_pool *pool, struct ttm_tt *tt,
> > 	int ret;
> > 
> > 	if (WARN_ON(ttm_tt_is_backed_up(tt)) ||
> > -	    WARN_ON(ctx->defrag_bytes_remaining < 0))
> > +	    WARN_ON(ctx->defrag_bytes_remaining < 0) ||
> > +	    WARN_ON(ctx->prealloc && ctx->prealloc->caching != tt->caching))
> > 		return -EINVAL;
> > 
> > 	tt->page_flags &= ~TTM_TT_FLAG_BENEFICIAL_ORDER_FAILED;
> > diff --git a/include/drm/ttm/ttm_bo.h b/include/drm/ttm/ttm_bo.h
> > index 3055cc411d73..51c4ebd477b3 100644
> > --- a/include/drm/ttm/ttm_bo.h
> > +++ b/include/drm/ttm/ttm_bo.h
> > @@ -238,16 +238,19 @@ struct ttm_operation_ctx {
> > 	 */
> > 	s64 defrag_bytes_remaining;
> > 	/**
> > -	 * @prealloc: Pages preallocated outside the dma-resv lock for a defrag
> > -	 * move. The pool allocator consumes these instead of allocating fresh
> > -	 * beneficial-order pages under the lock, moving the (potentially
> > -	 * reclaim/compaction stalling) high-order allocations out of the
> > -	 * critical section. NULL means allocate in-line as usual. The pool
> > -	 * never allocates in-line once the bag is drained: the remainder is
> > -	 * harvested from the old tt as-is, and a defrag move that allocates no
> > -	 * chunk fails with -ENOMEM. The allocator consumes it for
> > -	 * beneficial-order chunks of any populate; drivers only set it for a
> > -	 * defrag move.
> > +	 * @prealloc: Pages preallocated outside the dma-resv lock. The pool
> > +	 * allocator consumes these instead of allocating under the lock, moving
> > +	 * the (potentially reclaim/compaction stalling) allocations out of the
> > +	 * critical section. NULL means allocate in-line as usual. Two flavours,
> > +	 * distinguished by ttm_pool_prealloc::full:
> > +	 *   - defrag bag (full=false): a bag of interchangeable beneficial-order
> > +	 *     chunks consumed only for beneficial-order chunks of a defrag move.
> > +	 *   - full tiling (full=true): the entire backing of the tt, at mixed
> > +	 *     orders, consumed for every chunk of an ordinary populate.
> > +	 * For a full tiling the allocator falls back to in-line allocation
> > +	 * for any shortfall. For a defrag bag it never allocates in-line:
> > +	 * once the bag is drained the remainder is harvested from the old tt
> > +	 * as-is, and a defrag move that allocates no chunk fails with -ENOMEM.
> > 	 */
> > 	struct ttm_pool_prealloc *prealloc;
> > 	/**
> > diff --git a/include/drm/ttm/ttm_pool.h b/include/drm/ttm/ttm_pool.h
> > index 3f2e51151af9..dc2fc4e855b2 100644
> > --- a/include/drm/ttm/ttm_pool.h
> > +++ b/include/drm/ttm/ttm_pool.h
> > @@ -83,18 +83,27 @@ void ttm_pool_free(struct ttm_pool *pool, struct ttm_tt *tt);
> > 
> > /**
> >  * struct ttm_pool_prealloc - Pages preallocated outside the dma-resv lock
> > - * @pages: Array of @count beneficial-order pages (or fewer if a fill fell
> > - *         short); each entry is the head page of a 1 << @order chunk.
> > - * @order: Page order of every preallocated chunk.
> > + * @pages: Array of @count preallocated chunks; each entry is the head page of a
> > + *         chunk. In defrag mode every chunk is @order pages; in @full mode the
> > + *         chunks tile a whole tt at mixed orders and the per-chunk order is read
> > + *         back from the page itself.
> > + * @order: Page order of every preallocated chunk (defrag mode only; 0 in @full
> > + *         mode where each chunk carries its own order).
> >  * @caching: CPU caching applied to the pages, so leftovers can be restored
> >  *           to write-back before being freed.
> >  * @count: Number of valid entries in @pages.
> >  * @used: Number of entries already consumed by the pool allocator.
> > + * @full: When set the bag holds a full, mixed-order tiling of an entire tt
> > + *        (produced by ttm_pool_prealloc_fill_full()) rather than a bag of
> > + *        interchangeable beneficial-order defrag chunks. The pool allocator
> > + *        then drains the bag in order for every populate, taking each chunk's
> > + *        order from the page, and falls back to in-line allocation only for any
> > + *        shortfall.
> >  *
> >  * Defrag pages are interchangeable, so only a count of beneficial-order chunks
> > - * is needed. ttm_pool_prealloc_fill() populates this outside the lock and
> > - * __ttm_pool_alloc() drains it; any unused tail is released by
> > - * ttm_pool_prealloc_fini().
> > + * is needed. ttm_pool_prealloc_fill() / ttm_pool_prealloc_fill_full() populate
> > + * this outside the lock and __ttm_pool_alloc() drains it; any unused tail is
> > + * released by ttm_pool_prealloc_fini().
> >  */
> > struct ttm_pool_prealloc {
> > 	struct page **pages;
> > @@ -102,10 +111,16 @@ struct ttm_pool_prealloc {
> > 	enum ttm_caching caching;
> > 	unsigned int count;
> > 	unsigned int used;
> > +	bool full;
> > };
> > 
> > int ttm_pool_prealloc_fill(struct ttm_pool *pool, enum ttm_caching tt_caching,
> > 			   struct ttm_pool_prealloc *pp, unsigned int count);
> > +int ttm_pool_prealloc_fill_full(struct ttm_pool *pool,
> > +				enum ttm_caching tt_caching,
> > +				struct ttm_pool_prealloc *pp,
> > +				unsigned int num_pages,
> > +				bool beneficial_reclaim_backoff);
> > void ttm_pool_prealloc_fini(struct ttm_pool *pool,
> > 			    struct ttm_pool_prealloc *pp);
> > unsigned int ttm_pool_prealloc_order(struct ttm_pool *pool);
> > -- 
> > 2.34.1
> > 
