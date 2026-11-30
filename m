Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F72606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 19:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tmyjbi4z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C9B9E10F3ED;
	Mon, 30 Nov 2026 19:15:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0CD210F3C7;
 Mon, 30 Nov 2026 19:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796066154; x=1827602154;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=0dm47D7qCkXbanMNoMSkRIZLknR6DbzmpeZt1LkDmeM=;
 b=Tmyjbi4z+SjLooE5MK428XSpIpU+s+QKUiHdlW6WfofG1VI5finerOfQ
 51/ImS80nLoXDFLI7Se8adSd5b7+roNYvHnyb/thebhhr0R5CCzKn4CoI
 0+mdL/KyCheOFGB7NBUVRPCVkjYVG/cSpa1u12lD4pqSboFIagFgG1SB7
 sSi0M+ATeo6YSN0Xj0siuEuyAqGUgCqsKWmPod5TeewcRQsTKrSbM5pWE
 fnd7l3W/XPkeSG7gMa/J8XOAgKiw7j9uY1c1YswrsEypkAnQc4gwW8Ocs
 XY51shSdszj4Gx2cK8o40dXvD1gSKLcaiYb8DcFI0LRreGZfTpNpG5KQ5 w==;
X-CSE-ConnectionGUID: 5642neAWTPuPxtbjqS5xHw==
X-CSE-MsgGUID: 7aLAEtNjRZWuFb3H0eu1mQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4919834"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4919834"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 11:15:53 -0800
X-CSE-ConnectionGUID: bBo/FYj5RJO7ZVaOf6Slkw==
X-CSE-MsgGUID: tAPWsjoARO+ebvAaFwI6Iw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13318639"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 11:15:54 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 11:15:52 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 11:15:52 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.50) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 11:15:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bwoWU40GiG0R+dg0a8trDgtUqdWmeJGpHbyr3jYBJ4YkMxbeeEK1z90AyxH6osWBVj6L4uTkENLCFWxsjNj5Y2MOmpOMrhQu24uxAnfue96flhsU4MiI/g1CzpVIGymKZwfYm2lG8f86n43IdLmdEcQNlrlmLqIHdmKfMwsd54VwToPANQNZHBrHYx3xm4yqOr9QBaxz0SONQyiYyY0QyNw4JFQE3BuOhwXWDKoODXNUT9XgF0VsTKhoLh/NXOOVpZJY2Mi1NC/X/vvBZP3YZrgpah4IrTcUkxlb2tGa8Q/RXZGm6EOXyMvqrXM2F0+TxmEBrkpZzJ4vh4Mmq70LyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f3mJqq1MhlWYvJQsskz7XKfQM+p3QfdvGkUAEoncRgM=;
 b=rLcmUflrPsMq4OOBJiBeJOl93yHoGDcXJd/rHa7wDHyHgWByjuk6prUSNvSRs1nmrBfACpE50jaEbWhJARU2CPl2l4q+ARlzsX2c8UUQUdAlt96p+pSRUklGF0VU6NQWT7brljTY1ClmzwtzS479lDWHjPvXUpFsS4InwM4T6jr+yG3yQmXFdqbEUTDy62OiVbEBZNgnzf+LBdgLB/A6pbCXIYWT0/adT+yCV4XFhS/uu+9NRIERMY9S61P5TXLcneM/fYpvow3fzeYR1q5xW/1nJsu2+Cw3tHVyzGPZ/x2k150El+WN4kAM1RO/zPd1pM8oFv1584kP0ZSY9MqaSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MW3PR11MB4684.namprd11.prod.outlook.com (2603:10b6:303:5d::14)
 by DS2PR11MB419170.namprd11.prod.outlook.com (2603:10b6:8:3c4::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 19:15:47 +0000
Received: from MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315]) by MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315%7]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 19:15:47 +0000
Date: Mon, 30 Nov 2026 11:15:44 -0800
From: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
 Christian Koenig <christian.koenig@amd.com>, Huang Rui <ray.huang@amd.com>,
 Matthew Auld <matthew.auld@intel.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, <linux-kernel@vger.kernel.org>, Thomas
 =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v3 29/33] drm/xe: Add per-device dependency scheduler for
 IOVA defrag finalize
Message-ID: <aw3LYA1a2GXj_cbA@nvishwa1-desk>
References: <20260711025619.2540575-1-matthew.brost@intel.com>
 <20260711025619.2540575-30-matthew.brost@intel.com>
 <ave9z-W4iDPYeYyY@nvishwa1-desk>
 <awX6KuPsG5lFlNAx@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <awX6KuPsG5lFlNAx@gsse-cloud1.jf.intel.com>
X-ClientProxiedBy: SJ0PR05CA0069.namprd05.prod.outlook.com
 (2603:10b6:a03:332::14) To MW3PR11MB4684.namprd11.prod.outlook.com
 (2603:10b6:303:5d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PR11MB4684:EE_|DS2PR11MB419170:EE_
X-MS-Office365-Filtering-Correlation-Id: 6845b6e9-0bbb-4ab3-8fb3-08df4f1656d3
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|7416014|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: s6GnaZ5i7T3xuvTW1WU7at5/gfSKCwCByFurR4lR1XqAmZFzyrq5f2XB+7NxpNUxHgndUSSh9Aijm+4qWCNOTb792mLFSF8EV4GhCTxwuZ6oHl8OT90FUlbi/0Hh4n0jViERJES5E/VTBCMExN8YptnefWIkQLcHHGPHFEWJyl+fehLjXsuewIIjzAllcQ5zBQV0oH7J286NWqWuX6QN26y17efQ7PGdqE0AgyQDImVYH+sCYQwUdqKLM9u4SNIBSCGu1OxhOZhDjmyIPQ1gWEotB7MY+MDZbUuzqvD7KqujMb55ARS5eo31e9TSFExR+ExtPyMJWs2HHpzH8TRxRPeYqYeWkLzYfoFpbzBdn+0hWLgJ6jVDDHMZYcRDuaI93f5mmIt+/5diQBLi9PIzD7VyawkfGWQGfCFhck2moa5i1yPXlMIAGMFxXk7aMK/wJ1MMrDwdeQGMNY7cCgT8WoKV2Dzyi+mIvI+mUceebY9MP+WMIY+FbtW93PhnTxDpWoZynX+i9N2g+x6yODWpO7xB/+OmECmVYCVtiexREennMPcGkuBdGtB1mHscRJNeKRX9ZWFKUC+uPp+j1cXdCeCxIfnVbbsQ1yMof3NgwtDv5gFxog+2Ko0lAIF4Z/HNxsxuTiYHq5L5oIrx09nlY8Vz1n5kGsL9tdgyljPSy4k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW3PR11MB4684.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?++XigKtA6uuD3kS2hsaxAjuRbIu9ewANRkANkCcdBicLBqwMrXi4+o9B9t?=
 =?iso-8859-1?Q?HKSbkgAmpIQ+yRPYoybq8oql+pR5qaXncjaOzvJl1nw1Ge4rd0pZLyNXFN?=
 =?iso-8859-1?Q?Y7dS1spJZDP6UKDxvmjuhkDifR1vY+HhpHwZyQcE+bvQPqcJqnwAUTYbHd?=
 =?iso-8859-1?Q?EuhfivZ0SNhnhzsonPb971iED4oo6PhWUmKaDTZO2tdPdUq52xdopBxMWW?=
 =?iso-8859-1?Q?ZIWAzxJLnGjmsOQia2Uvwyh9LJrmRGsgKpEHnDDyMpeLy8t8CrSMKMpGOO?=
 =?iso-8859-1?Q?0iG+iV6JE/r7b6GxhrLgE2SkfoUFHtmcBXBrWuDKJvdEou63VUasMAMuEH?=
 =?iso-8859-1?Q?p0Qr4FvCaEtaWxVXukWDabXvXZ66hzIs5Jn2YPh9RLcnGaX7moBdb+kfqx?=
 =?iso-8859-1?Q?PwMds+JMprOJk1q3x5SmfgLdByZDLicJUBwprB6mBf3/2YKclpLUtKKiqe?=
 =?iso-8859-1?Q?2+FTUMzDYXdTvUkepBb1Ba0AQf21Qd/5wmuUg4B0O/D4Xg3uKM+jT3peGD?=
 =?iso-8859-1?Q?jzsEGxnH4JelqgwUnbHp1mFGZbJust3LfXC4BbZaDKmsPXw7R1UNy0whWz?=
 =?iso-8859-1?Q?GjEmCcsOhOUyo08j2Qk+ZlRKOVoc6B2Cyb2/p2iwle9pZFX+257WCmOp31?=
 =?iso-8859-1?Q?/WSXJYNzbAFtm94y+meBS60v7rtkfQhI54ar0e28AtDDH/418XCL/BvcHf?=
 =?iso-8859-1?Q?7Y6sEbnf1vorWKKrl6tRNkmSdPEci2I004wiglsIjZM9eG0a8s4UWR3SZZ?=
 =?iso-8859-1?Q?SUgQaUWI7angCMPnKU37xoODmORovhgh5CrTJ9g9YMqKx8MPT1OZJI4RP4?=
 =?iso-8859-1?Q?fT8+YcOFjHpEYuLCizgibtil9FuhKthGok4ZKKpuQB4Ssdlto9HzXJQIKJ?=
 =?iso-8859-1?Q?lGsuVAmDK5CKrmsYW+w5qjexZv5TuGEsiF7ivqGCL/QMy0tQ+HGk8eu5eS?=
 =?iso-8859-1?Q?MfiVTGuIjHPU1PtPNYlyYziHqAsomFw4H1pTSwaHM4AZzY9dQHUl6NRsVp?=
 =?iso-8859-1?Q?7FYZDcuWifUGuhn/ORQd/fW5MqAH2rQV8MLwzN2IyqGJYqrKUtexl1MOD+?=
 =?iso-8859-1?Q?N4eTV1RJoT18R+ojGbdLiEQTiHicupCg2ycXxOHCTvhmhMf7FmXyCUuFTf?=
 =?iso-8859-1?Q?BmjRambO0sbZY86n8gdWk9RY6U/Qt5N7VLDuM6NthYMxcHiiUdbFlrpavd?=
 =?iso-8859-1?Q?Dlco0CthI2gdgRe0W4wsjOIOzMnWMjhda5B4MYFe7aJ/SFi2Hqx5FVextq?=
 =?iso-8859-1?Q?pzA5waQkQutqzns/inK4+mKTcLQfu0VtYddTCOchg9AK1VAcsnnr8c15yJ?=
 =?iso-8859-1?Q?nHeWM8FKkNo2qeP4hrlHLRvZq/7/vEvf+p1/zfbT/Ng4VHH6RPdKzONmSy?=
 =?iso-8859-1?Q?PV1drUSDE1Tgqqv8KPfWGq66A89kPDzwzlDMhtQctSL2cMnoh5OSY4d7Mz?=
 =?iso-8859-1?Q?prDaiBqV3ewTojpZvMcAmvTJtxhRzKb229TDW8KZd+STt3quyPCw+Vf4Fh?=
 =?iso-8859-1?Q?6omsi/yubOWlsSorZgb9AY51IZR1BMCjpSuexSAfQ7ESE83MtW7uMoY8QE?=
 =?iso-8859-1?Q?uZxu0on0JHYAAfigw1IqgzEXv4aRqS/58bqgL820iabntsYI9iNEriRhfB?=
 =?iso-8859-1?Q?cN1NtYV3jegListqhQcJqLXcWyPVnfkHbmn/pTzhr4hTDHlfmNmS3pOK9C?=
 =?iso-8859-1?Q?Xcxu0ooVVgxGnOY4/8O5k2jTFcDvGM5Z4vGr9zadLmX3AcUejqHF2fGYxp?=
 =?iso-8859-1?Q?tvj0NWqPzD2PJaEcMmNC/qFyPW9U4eBE7loZQz7ce/i9u/PIPTVjp/yBL1?=
 =?iso-8859-1?Q?EfUqJiQunw4p1J3k08rCTp+LuKV8PeN+uMYdfX0wQJyPV9wCx07m?=
X-Exchange-RoutingPolicyChecked: ntz1OqiEYuTA/ClwX3tHMZi0SAYBjyR7SAG5cnZ/bk5b/ElmxTzYGacmxjn/i9cuocQjE9bRrwM9kkGiN43DqfeqR+m0y9V1j2zDouKlvPFOSKmHLivNNnEj1pPqK6bqcRrULurW5z3CDhv/pGMOWuL9/CnHL+fWhd2JiMwUnYCmNxb105wK4hPF2MrnjJPdRfzaK1i3defLz+04ie7YYiLgmjrN8pbB4aylAVvP3Ag+27ShhETKt9JDkhDVdo1yhkaUHGKk/0O8KuLV4LW4itmwcsUQy75LbSmXz/JZyA6BWpSndEFzHMzSayi31kHGPIHWgML3xCHO5rKMUT73Rw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6845b6e9-0bbb-4ab3-8fb3-08df4f1656d3
X-MS-Exchange-CrossTenant-AuthSource: MW3PR11MB4684.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:15:47.6542 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K8jQPnTpDm4AtdqISSo+QPkXbT6z8kNmrmKvpG8oNThLgUU9mIFTBVuB4lMMBD2mEby2jQGz521UXzJZrroor2b2dTwPlRtJ2/29mcApPE1/tsOp6kF5qu97P7nTmw/I
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR11MB419170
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

On Tue, Nov 24, 2026 at 12:57:14PM -0800, Matthew Brost wrote:
>On Fri, Nov 13, 2026 at 05:47:59PM -0800, Niranjana Vishwanathapura wrote:
>> On Fri, Jul 10, 2026 at 07:56:15PM -0700, Matthew Brost wrote:
>> > A future patch performs the destination DMA mapping of a defrag move in
>> > two stages when the BO is IOVA mapped: a temporary contiguous mapping of
>> > just tht changed pages used for the GPU copy, followed by a post-copy
>> > finalize stet that tears that mapping down and links the new backing
>> > into the (transferred) IOVA reservation. The finalize step must run only
>> > after the GPU copy it depends on has completed, so it is dispatched as
>> > an xe_dep_job,
>>
>> Assisted-by: LLM
>>
>> NIT...minor types 'tht', 'stet' and trailing comma.
>>
>> >
>> > Add a per-device xe_dep_scheduler dedicated to these finalize jobs,
>> > created in xe_bo_defrag_init() (after the migrate contexts are up) and
>> > torn down in xe_bo_defrag_fini(). No users yet; the job itself is added
>> > in a later patch.
>> >
>> > Cc: Carlos Santa <carlos.santa@intel.com>
>> > Cc: Ryan Neph <ryanneph@google.com>
>> > Cc: Christian Koenig <christian.koenig@amd.com>
>> > Cc: Huang Rui <ray.huang@amd.com>
>> > Cc: Matthew Auld <matthew.auld@intel.com>
>> > Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
>> > Cc: Maxime Ripard <mripard@kernel.org>
>> > Cc: Thomas Zimmermann <tzimmermann@suse.de>
>> > Cc: David Airlie <airlied@gmail.com>
>> > Cc: Simona Vetter <simona@ffwll.ch>
>> > Cc: dri-devel@lists.freedesktop.org
>> > Cc: linux-kernel@vger.kernel.org
>> > Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>> > Assisted-by: GitHub_Copilot:claude-opus-4.8
>> > Signed-off-by: Matthew Brost <matthew.brost@intel.com>
>> > ---
>> > drivers/gpu/drm/xe/xe_bo.c           | 15 +++++++++++++++
>> > drivers/gpu/drm/xe/xe_device_types.h | 10 ++++++++++
>> > 2 files changed, 25 insertions(+)
>> >
>> > diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
>> > index d54e69aefeba..c5022c16411f 100644
>> > --- a/drivers/gpu/drm/xe/xe_bo.c
>> > +++ b/drivers/gpu/drm/xe/xe_bo.c
>> > @@ -25,6 +25,7 @@
>> > #include <trace/events/gpu_mem.h>
>> >
>> > #include "xe_device.h"
>> > +#include "xe_dep_scheduler.h"
>> > #include "xe_dma_buf.h"
>> > #include "xe_drm_client.h"
>> > #include "xe_ggtt.h"
>> > @@ -1306,6 +1307,10 @@ static void xe_bo_defrag_fini(void *arg)
>> > 	struct xe_device *xe = arg;
>> >
>> > 	disable_delayed_work_sync(&xe->mem.defrag.worker);
>> > +	if (xe->mem.defrag.iova_sched) {
>> > +		xe_dep_scheduler_fini(xe->mem.defrag.iova_sched);
>>
>> LLM suggests adding drm_sched_entity_flush() after calling
>
>Honestly I'd rather than not call drm_sched_entity_flush as that a
>pretty scary function.
>
>We might be able to explode here if iova jobs are in flight but I'd
>really have to think one through. Even if were possible it really just
>an accidemic issue and no one in practice hotplugs a driver - if we find
>accidemic issues we can fixup later. My fix probably would be use ref
>counting from jobs -> xe->mem.defrag.iova_sched to make everything safe
>(i.e., do what we do for exec queues).
>

Ok

>> disable_delayed_work_sync() but before calling xe_dep_scheduler_fini().
>>
>> > +		xe->mem.defrag.iova_sched = NULL;
>> > +	}
>> > }
>> >
>> > /**
>> > @@ -1342,6 +1347,16 @@ void xe_bo_defrag_init_early(struct xe_device *xe)
>> >  */
>> > int xe_bo_defrag_init(struct xe_device *xe)
>> > {
>> > +#define XE_BO_MAX_IOVA_DEFRAG_JOBS	16	/* Picking a reasonable value */
>> > +	struct xe_dep_scheduler *iova_sched;
>> > +
>> > +	iova_sched = xe_dep_scheduler_create(xe, NULL, "xe_iova_defrag",
>> > +					     XE_BO_MAX_IOVA_DEFRAG_JOBS);
>>
>> Should we be creating this only if IOMMU is enabled (IOVA supported)
>> and defragmentation is enabled?
>
>This very small piece of memory and I don't think it worth do any
>special casing here.
>

ok, but the check seems simple 'if (use_dma_iommu(xe->drm.dev))'.

>>
>> > +	if (IS_ERR(iova_sched))
>> > +		return PTR_ERR(iova_sched);
>>
>> returning early here skips registering xe_bo_defrag_fini. Though it is
>> unlikely that defrag worker getting scheduled by this time, it is
>> probably still good to register xe_bo_defrag_fini to ensure worker
>> is stopped.
>
>So call:
> 	disable_delayed_work_sync(&xe->mem.defrag.worker);
>
>Probably a good idea.
>

ok.

Niranjana

>Matt
>
>>
>> Niranjana
>>
>> > +	xe->mem.defrag.iova_sched = iova_sched;
>> > +#undef XE_BO_MAX_IOVA_DEFRAG_JOBS
>> > +
>> > 	return devm_add_action_or_reset(xe->drm.dev, xe_bo_defrag_fini, xe);
>> > }
>> >
>> > diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
>> > index 6e68add4d652..b55d549d5e30 100644
>> > --- a/drivers/gpu/drm/xe/xe_device_types.h
>> > +++ b/drivers/gpu/drm/xe/xe_device_types.h
>> > @@ -38,6 +38,7 @@
>> >
>> > struct drm_pagemap_shrinker;
>> > struct intel_display;
>> > +struct xe_dep_scheduler;
>> > struct intel_dg_nvm_dev;
>> > struct xe_ggtt;
>> > struct xe_i2c;
>> > @@ -325,6 +326,15 @@ struct xe_device {
>> > 			 * @mem.defrag.worker, in milliseconds.
>> > 			 */
>> > 			unsigned int interval_ms;
>> > +			/**
>> > +			 * @mem.defrag.iova_sched: Dependency scheduler used to
>> > +			 * run the post-copy IOVA finalize job for defrag moves
>> > +			 * of IOVA-mapped BOs. The job tears down the temporary
>> > +			 * copy-step IOVA mapping and links the new backing into
>> > +			 * the (transferred) reservation once the GPU copy that
>> > +			 * its dependencies gate has completed.
>> > +			 */
>> > +			struct xe_dep_scheduler *iova_sched;
>> > 		} defrag;
>> > 	} mem;
>> >
>> > --
>> > 2.34.1
>> >
