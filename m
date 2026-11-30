Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A8B606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 19:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T/9eWBlr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AEAEA10F420;
	Mon, 30 Nov 2026 19:57:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 504C510F417;
 Mon, 30 Nov 2026 19:57:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796068651; x=1827604651;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=9yPvxx3KPAgkvEYKYY0IAR8rs9L6+k1J5v1qgmmF4FA=;
 b=T/9eWBlrMtUaBQkq24EzfY/Ric6MDrxvCpbsSmxtR6kimYJm8n0NV1je
 v0WAts7E+XIbnvX5aPzTJdz9mAbGiD2+rlb1SJYOiL/OGY2OgFf92uPd3
 CLNRRlMJFWiOA/+YG5z8iXxYmW77ZjDvcO+JGTot7HO7HaFkJcu91vh0O
 sKKaqKa2FmkdhFTo6m/cbucdRf1vNVSCPASU7OKGOmo+IEE9L4XsBji7N
 qToG9mkEL2/t5zf2NHypANrpAThtA6jctk2c0XLuwIkhIsk+7rEbp9Ft8
 owKouEmAh3h9FLS+PCqyriEHiKOm6h8zsp1va4de2Ni2KDIfl1kNGkZSM Q==;
X-CSE-ConnectionGUID: qWdUc97STUqhHfx+d+lkdg==
X-CSE-MsgGUID: h2FDDKSWRHWbmQEmmgHXMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4770066"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4770066"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 11:57:30 -0800
X-CSE-ConnectionGUID: YFGCesxST+uf0tpfP/W91Q==
X-CSE-MsgGUID: r1NLiK4IRl2ASWt1aDNlVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13009642"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 11:57:31 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 11:57:29 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 11:57:29 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.30) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 11:57:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M28/Szy8KZPT5Ia7cbSCYTPVVms/5lnlEtAD8Hnt6fHoMEbB/orZT1jiOyj2egpx3qWUCXuLOhpwNlzgrtW+tKjPtSUM5WNysa+jF43XddCKI/5nTMixJzC5o1OfV550oHvN0YMLpEt6US78Uq3pgfrgZMq4UA/cGkWSkYVe6+o6zw6BXRbva/XGbjnpo80spprP4S3859+dQtQfSG1EPZ6F9W/tBr/BdsETBjuu5K/t0Eva636peHn5GWqjwLbIZ5KXPidWRx0+nUbe/hZcsVnhDZ7rUjHudDl4ifZFVWby2IvNSWJ6rZZTRUfGxClYw2kz+5msu2mFCBoqFB7cvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DC8JIbhmmOB3he92KSwiP6MnMY6100YZvF600gu4nM0=;
 b=WG46CBTB/0pP6p+efWBbSy99XvfSYkaeIgAA3KuuwiDtZrzIPdB2ef5+S+e5tWmdcgztRjHiTlSAAWvOX6DBzNmofvxCSJTq2CN1CKYp/DIpGuOTEYaPPUpVd8yhVLQGL+aiGqKhgZC/qlJLmIkvrXFTX2DmZhn7SvTusl9jFqneyEGfsKppwCJW3vjsXMpC4wKqaUddmx8lRODeCEVeiigOQM/anEYUYpThAc3I6k8Bhz49vnc9xRXc7JMBLoTosPTCzY4qzrZbJbpS2KliKUxMnbAtXvKdNkJjC+8j9vdjQgFUQ7Gz19NvIglT6qaQztWiD7pdRDCHkiaPOaRE5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MW3PR11MB4684.namprd11.prod.outlook.com (2603:10b6:303:5d::14)
 by BY1PR11MB8053.namprd11.prod.outlook.com (2603:10b6:a03:525::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 19:57:17 +0000
Received: from MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315]) by MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315%7]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 19:57:17 +0000
Date: Mon, 30 Nov 2026 11:57:14 -0800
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
Subject: Re: [PATCH v3 30/33] drm/xe: Add packed copy-step IOVA mapping for
 defrag
Message-ID: <aw3VGlK1zlTMk00y@nvishwa1-desk>
References: <20260711025619.2540575-1-matthew.brost@intel.com>
 <20260711025619.2540575-31-matthew.brost@intel.com>
 <ave-9FuepY6oCWzW@nvishwa1-desk>
 <awX60/7VXfIXRgUV@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <awX60/7VXfIXRgUV@gsse-cloud1.jf.intel.com>
X-ClientProxiedBy: SJ2P221CA0010.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:a03:5db::19) To MW3PR11MB4684.namprd11.prod.outlook.com
 (2603:10b6:303:5d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PR11MB4684:EE_|BY1PR11MB8053:EE_
X-MS-Office365-Filtering-Correlation-Id: 4962d25d-d1e8-4501-4a3b-08df4f1c22a0
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|7416014|376014|366016|1800799024|4143699003|6133799003|261009223027099003|18002099003|22082099003|3023799007|10067099003|5023799004|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|11063799006;
X-Microsoft-Antispam-Message-Info: rEJ5FQWmHN04Yq0wzJLP9eHF/fIkmQQ2Zd6lCBIBiTt9NNXSfGFjrhxBRAY7rpA4pTooV+k4OyVmM+MvybBUXLX4Kz2se3ehNUb43fY8O7J8369+nsTxUP7P06vDp3tyJa5Mg7vcyo8Fmj9MwirTKr8GEL4wQtV9234kMFTyhAcaVvuULcH0cKLjTTfyiyTCJjGymeOodEKfsPfcjD1NrZmMYYcQujSPbC4L87P4opw8/NwcbDAtCZzHu6OLpSVLWwz+x0CgufAVoBmhrRk9FiRxGLHcCJrKyisJz3Gi0+JwzgqMb2ozIVdTFUYeSVj7DJxe0RpM6Sr/x4r9uiq5QbNj+kpBz1P3ndD0zYLUjZ1FZRabP7m8Iabnkjfp+EoV3CKeXY6nGF18db2tGYgd/50XSOu1gRUYv7TRyQnxQdac6/sQG6+d+s20GUxeYNTRBjbhKbIcs9xshcWcVTFOuNLQtfzNxLqAsDdVePVZzEpmXmv6VJ8mv82I7HT/qBvRnoYoBo0cGlKKnsYPD6tiTohfKu6uSXjqdyzXNcfw4AuAvUMELNbjfL16LkA8IeayAej2zYx92+tLBUSgr2zHbdzMKOWPYrTVmzWvpd0jymyZznvyLFK5BUdxQNNRae7gcGEZ7zYC6L2FRFDOJq/D1dbun+ED6D2yjm25H8LSqRE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW3PR11MB4684.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(7416014)(376014)(366016)(1800799024)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(5023799004)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?stCjTfuyQAkS8eEZVZeOXq9UIaeHUm6n34oaLOJ+UsN6Viq8B3bXv8oL9t?=
 =?iso-8859-1?Q?k92kOpoWixDrw6UgmkDzb5/F+xLC/CV1CP8nm4CFWKo4Xkh7srYigIZ38G?=
 =?iso-8859-1?Q?JC/Hdv08hKlcXp2LEjrqeP+jqcLY9c4L9ghZW/4+uZ82QD9VWVj5rpSYJY?=
 =?iso-8859-1?Q?B05FwUUFNSakhHFuDaEEuIIM9R02pm3MerYOf/tMhkHtyoldtHOMBw/Un0?=
 =?iso-8859-1?Q?g5Z1JQSn5qkZXes7TPFAT3tfPFJpfLWRcR12b5782wQ10yykdWWLnbHCT2?=
 =?iso-8859-1?Q?9PO82Dlc2ADgvH1JBEEiARNkITq3H0Y/Wpp4nTY1MKlpfrXgRbr1aEQVgv?=
 =?iso-8859-1?Q?y973hELjAUBrtwbVeZn+vQx5j25EQVkTKcDVwj8OjcdgqpI066nXXL8yxc?=
 =?iso-8859-1?Q?RMS0mAVAGJeIX38ln5SJfb3udlzRV06p+nO5j6N3aY1kBgg4RtU9g9M104?=
 =?iso-8859-1?Q?c/OYJg+92zAMTMNSt1tQkI/8CVi1ZGdSg1bAeAtvk3ca5VMh2GZe3uaWyO?=
 =?iso-8859-1?Q?ntWt4Gu8GPFPAoi7UKdbTauWiRlSmfpyAb9dK8GnjvHed6ge1pxOilDUDs?=
 =?iso-8859-1?Q?Gypjd3SKGq4qdlvUypZ4l69je7POZuyZpSLk8ZcK7F6aWEHvuiNmxt+FMR?=
 =?iso-8859-1?Q?heUDv/PjJIXQBvRW1Fx8wyMXB3Gn6miCLBIly1k2XmDHgtC2YnJaiPy9gW?=
 =?iso-8859-1?Q?MOCKtnkoT6gILRMjkqOMbxh2rqgLc/UgMgSjLdAFF8YqcHh7ywIpeKWf0L?=
 =?iso-8859-1?Q?Ig7mKj4Wys0elHM5tbN5hCyQhxVKeJoBkcsizsXmc9cT0EyV8EfVUHzIkc?=
 =?iso-8859-1?Q?TB3eMEKaW5weMdGje6fHDKYXPNpl257bYRC2+uoNqQP/+xG+jJGZDHpBbR?=
 =?iso-8859-1?Q?93QhXn+rXJq4sCoOyr9ZDjqkIGGXMRRE/sCaJDIxZeg3b7X/wgbGY9MSen?=
 =?iso-8859-1?Q?gcOXvgkoACnakTU76q/4Lei4Qp2BYuw1VfUiSG5FuURyMLS+B8VZjJJHCr?=
 =?iso-8859-1?Q?iD8L05Gyahbbddav61rtBqb4xTYRFy0Y0SGnNl+mTMwhIbXOmJMGR0XVYI?=
 =?iso-8859-1?Q?TSVnjLd3cSQYMLm0WiJm4sNtZemaWU3r3snZNpbS032ynUn28fwQkfVEvd?=
 =?iso-8859-1?Q?es2P0W3+osaE0AJDPFPP4IhQP6ooeYhBJ5pzNoY6x5O4ljP30Rmi41vLhX?=
 =?iso-8859-1?Q?pmvTXcZZy10aKbFgX9N+EmkRsPwHwGJXB12jV7s2fAA7nGC8X4Ca+Y6JHf?=
 =?iso-8859-1?Q?PEf+xyQBYkB6zGMGkPKBjCWj5d0eLvHaZHLpYBlNHG/YTeXk0eyLRaPRjX?=
 =?iso-8859-1?Q?jCzfLGj2HQVL1aypP9CZhPf9KqLCsn6PtggtwWWN9hItUUAcNsnn5DAxB7?=
 =?iso-8859-1?Q?3UawxSQAhoR44ZPvUlMzqv6QQac7fg+HzdKlnSqEhwAoVpAVfC3Nj/e0qa?=
 =?iso-8859-1?Q?ePgc3ZeDbGOVW60L7L0bTnsHPC/PDztM/B9j324DjhddrI1tFNz5IPjrfr?=
 =?iso-8859-1?Q?z0Dqk/2Y9wat1oUEO8P1ON10OCQJ1bzHhxFBbvPTC5uLfnb+Bf7kg6nDC6?=
 =?iso-8859-1?Q?Bt2hZyhCPq6x/LZdRem257hPz6zKlKsChae0vJYH5mqzuffquTi3SK0DIm?=
 =?iso-8859-1?Q?3/AVHSgL3fuLAWYFT+BAMCEldFaFNHR3XI9qP3BA4qWPZXdMnvijexbNdd?=
 =?iso-8859-1?Q?USOSSb89lih735H5D0N2FeFQ+3AjdCTaqg3pgUpLRoXtbqRxQ+6LUQ7uPf?=
 =?iso-8859-1?Q?/JSvebC6AxeVWztUxEdZpK88rjyT5MCAAmloWoanH4On3cyZ4RWh+Yj73p?=
 =?iso-8859-1?Q?SoYJ7O2xWK9fN447Q6Wdt7ha2hy8MfRS2fYaThi0g1p/qfJZlWDI?=
X-Exchange-RoutingPolicyChecked: G8Jz2pSx4Nb8DOmx+Pw2pwmIVP5t/TalZ1V1T2duSncBhq640A++erunuHM8DnlY2QCWfP2vWvMR5ZP9Y576+7fxB0SiVQOaE9Gm1Ul87IIswgRi0UQzQzqAupKUqKhEgw27zECDRaPZvpLq/1kT++S9sGkhUOCapcu5fNdJzK8WRMI+IDE1jCNOqyqLVOIoCQG6+Of93Vx21FfLWpwtyuJcoT4iPdE3ux1SQShrilzeTrs2m9cRDYXKBijpwfR4o/CJss5NpqBCoZR4Hy12ABeYU3ryXdcWQl7/pmp29oCddhXdj7gciZI0a7yagnyvTeKYqwoxn44rItSpVvGcgw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4962d25d-d1e8-4501-4a3b-08df4f1c22a0
X-MS-Exchange-CrossTenant-AuthSource: MW3PR11MB4684.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:57:17.1152 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4hNWU3pnOn2aFFxNsrW65UTL1Hn+Rh8VafCSmvlTeIGnIc6LAA8QnlwG5HGz9nAH0PVZYd8HhxTx44pghVjNZ1MdrIBkACmIo762JMYeWrZvHKNjTLNzmxQ1OMokrs9T
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR11MB8053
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

On Tue, Nov 24, 2026 at 01:00:03PM -0800, Matthew Brost wrote:
>On Fri, Nov 13, 2026 at 05:52:52PM -0800, Niranjana Vishwanathapura wrote:
>> On Fri, Jul 10, 2026 at 07:56:16PM -0700, Matthew Brost wrote:
>> > Add machinery to map only changed pages during defrag when the
>> > destination TT is IOVA-mapped. Only the non-borrowed (freshly
>> > allocated) pages need copying; borrowed pages are aliases from
>> > the old TT.
>> >
>> > Add xe_tt_iova_copy_init() to diff new vs old TT folios and
>> > record changed-page runs. Add xe_tt_map_iova_copy() to link
>> > those changed pages packed contiguously at the front of the
>> > new TT's IOVA reservation, synced and ready for GPU blits.
>> >
>> > No users yet; wired up in later patches.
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
>> > drivers/gpu/drm/xe/xe_bo.c | 364 +++++++++++++++++++++++++++++++++++++
>> > 1 file changed, 364 insertions(+)
>> >
>> > diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
>> > index c5022c16411f..c087f17ad6db 100644
>> > --- a/drivers/gpu/drm/xe/xe_bo.c
>> > +++ b/drivers/gpu/drm/xe/xe_bo.c
>> > @@ -531,6 +531,31 @@ static void xe_tt_unaccount_iova(struct xe_device *xe,
>> > 		}
>> > 	}
>> > }
>> > +
>> > +/*
>> > + * xe_tt_account_iova_pages - account a tt's pages from a full folio walk
>> > + * @xe: the xe device
>> > + * @xe_tt: the xe_ttm_tt to account (its @iova_dma_pages must start zeroed)
>> > + *
>> > + * Walk @xe_tt's pages one folio at a time (the same head-page order walk used
>> > + * by xe_tt_map_iova()) and account each into xe->mem.dma_mapped_pages[] and
>> > + * @xe_tt->iova_dma_pages[]. Used to (re)derive accounting that exactly matches
>> > + * the pages a tt is actually mapped with.
>> > + */
>> > +__maybe_unused
>>
>> Assisted-by: LLM
>>
>> NIT..I see may __maybe_unused added here and removed in patch 32.
>> Maybe we can avoid adding them here to minimize the changes.
>>
>
>It won't compile without __maybe_unused without patch 32.
>
>Generally you want every single patch in a series to compile, thus
>__maybe_unused is used here.
>

ok

>> > +static void xe_tt_account_iova_pages(struct xe_device *xe,
>> > +				     struct xe_ttm_tt *xe_tt)
>> > +{
>> > +	struct ttm_tt *tt = &xe_tt->ttm;
>> > +	unsigned long i = 0;
>> > +
>> > +	while (i < tt->num_pages) {
>> > +		unsigned int order = ttm_pool_page_order_nodma(tt->pages[i]);
>> > +
>> > +		xe_tt_account_iova_add(xe, xe_tt, order);
>> > +		i += 1UL << order;
>> > +	}
>> > +}
>> > #else
>> > static void xe_tt_account_iova_add(struct xe_device *xe,
>> > 				   struct xe_ttm_tt *xe_tt, unsigned int order)
>> > @@ -541,6 +566,12 @@ static void xe_tt_unaccount_iova(struct xe_device *xe,
>> > 				 struct xe_ttm_tt *xe_tt)
>> > {
>> > }
>> > +
>> > +__maybe_unused
>> > +static void xe_tt_account_iova_pages(struct xe_device *xe,
>> > +				     struct xe_ttm_tt *xe_tt)
>> > +{
>> > +}
>> > #endif
>> >
>> > static int xe_tt_map_sg(struct xe_device *xe, struct ttm_tt *tt)
>> > @@ -714,6 +745,339 @@ void xe_res_first_tt(struct ttm_tt *tt, u64 start, u64 size,
>> > 		xe_res_first_sg(xe_tt->sg, start, size, cur);
>> > }
>> >
>> > +/**
>> > + * struct xe_tt_iova_run - A contiguous run of changed pages in a defrag move
>> > + * @start: First page offset (natural ttm_tt index) of the run.
>> > + * @count: Number of pages in the run.
>> > + *
>> > + * Runs are folio aligned: defrag borrows whole beneficial-order chunks, so a
>> > + * folio is either entirely borrowed (unchanged) or entirely freshly allocated
>> > + * (changed), never split across the boundary.
>> > + */
>> > +struct xe_tt_iova_run {
>> > +	pgoff_t start;
>> > +	pgoff_t count;
>> > +};
>> > +
>> > +/**
>> > + * struct xe_tt_iova_link - A snapshot folio link descriptor for defrag relink
>> > + * @phys: Physical address of the folio's head page.
>> > + * @offset: Natural byte offset into the reservation to link the folio at.
>> > + * @len: Byte length of the folio (PAGE_SIZE << order).
>> > + *
>> > + * Captured at copy-init time while the destination tt's page array is valid and
>> > + * stable under the BO lock. The post-copy finalize job runs asynchronously,
>> > + * after TTM may have mutated (or torn down) the destination tt page array, so
>> > + * it relinks purely from these snapshots and never dereferences that array.
>> > + */
>> > +struct xe_tt_iova_link {
>> > +	phys_addr_t phys;
>> > +	size_t offset;
>> > +	size_t len;
>> > +};
>> > +
>> > +/**
>> > + * struct xe_tt_iova_copy - Changed-page subset of an IOVA defrag move
>> > + * @runs: Array of changed-page runs, in ascending natural tt offset.
>> > + * @nr_runs: Number of entries in @runs.
>> > + * @links: Per-folio link snapshots covering the changed runs, in ascending
>> > + *         natural offset. Drives the asynchronous finalize relink so it never
>> > + *         touches the destination tt's (possibly mutated) page array.
>> > + * @nr_links: Number of entries in @links.
>> > + * @nr_changed: Total number of changed pages (sum of the run counts). This is
>> > + *              also the size, in pages, of the packed copy-step IOVA mapping
>> > + *              produced by xe_tt_map_iova_copy().
>> > + */
>> > +struct xe_tt_iova_copy {
>> > +	struct xe_tt_iova_run *runs;
>> > +	unsigned int nr_runs;
>> > +	struct xe_tt_iova_link *links;
>> > +	unsigned int nr_links;
>> > +	pgoff_t nr_changed;
>> > +};
>> > +
>> > +/*
>> > + * xe_tt_iova_walk_changed - Walk a defrag move's changed-page runs.
>> > + *
>> > + * Iterate @new_tt one folio at a time (folio order read from TTM via
>> > + * ttm_pool_page_order_nodma()) and compare each folio's head page against
>> > + * @old_tt at the same natural offset. Pages the new backing borrowed from the
>> > + * old tt alias the same struct page and are unchanged; freshly allocated pages
>> > + * differ. Coalesce contiguous changed folios into runs and, for each run,
>> > + * invoke @fn. Returns the total number of changed pages.
>> > + */
>> > +__maybe_unused
>> > +static pgoff_t xe_tt_iova_walk_changed(struct ttm_tt *new_tt,
>> > +				       struct ttm_tt *old_tt,
>> > +				       void (*fn)(pgoff_t start, pgoff_t count,
>> > +						  void *arg),
>> > +				       void *arg)
>> > +{
>> > +	pgoff_t i = 0, n = new_tt->num_pages;
>> > +	pgoff_t run_start = 0, nr_changed = 0;
>> > +	bool in_run = false;
>> > +
>> > +	while (i < n) {
>> > +		unsigned int order = ttm_pool_page_order_nodma(new_tt->pages[i]);
>> > +		pgoff_t nr = 1UL << order;
>> > +		bool changed = new_tt->pages[i] != old_tt->pages[i];
>> > +
>>
>> NIT..I am seeing here and in other places, code implies
>> "new chunk = union of whole old chunks"
>> (new chunk never replaces part of old chunk).
>> But this seems implied and I am not not sure if there is any
>> single place where we ensure that and document it.
>>
>
>I'm not really sure what you are suggesting here.
>

Sorry, to be concrete: xe_tt_iova_walk_changed() checks "changed" only
at a chunk's head page, then skips the whole chunk based on that one
result. That's only correct if a chunk is never partially borrowed and
partially fresh - which holds today, but only because the harvest-only-
whole-chunks logic in ttm_pool.c and this diff-walk in xe_bo.c happen to
agree, with nothing tying them together (no comment, no assert).

Not a live bug as far as I can tell, but wondeirng a comment or assert
that binds all these together would be helpful.

Niranjana

>Matt
>
>> Niranjana
>>
>> > +		if (changed) {
>> > +			if (!in_run) {
>> > +				run_start = i;
>> > +				in_run = true;
>> > +			}
>> > +			nr_changed += nr;
>> > +		} else if (in_run) {
>> > +			if (fn)
>> > +				fn(run_start, i - run_start, arg);
>> > +			in_run = false;
>> > +		}
>> > +
>> > +		i += nr;
>> > +	}
>> > +
>> > +	if (in_run && fn)
>> > +		fn(run_start, n - run_start, arg);
>> > +
>> > +	return nr_changed;
>> > +}
>> > +
>> > +struct xe_tt_iova_run_collect {
>> > +	struct ttm_tt *new_tt;
>> > +	struct xe_tt_iova_run *runs;
>> > +	unsigned int nr_runs;
>> > +	unsigned int runs_cap;
>> > +	struct xe_tt_iova_link *links;
>> > +	unsigned int nr_links;
>> > +	unsigned int links_cap;
>> > +	int err;
>> > +};
>> > +
>> > +/* Geometrically grow @arr (element size @elem) to hold at least @need slots. */
>> > +__maybe_unused
>> > +static int xe_tt_iova_grow(void **arr, unsigned int *cap, unsigned int need,
>> > +			   size_t elem)
>> > +{
>> > +	unsigned int new_cap;
>> > +	void *p;
>> > +
>> > +	if (need <= *cap)
>> > +		return 0;
>> > +
>> > +	new_cap = *cap ? *cap * 2 : 64;
>> > +	if (new_cap < need)
>> > +		new_cap = need;
>> > +
>> > +	p = krealloc_array(*arr, new_cap, elem, GFP_KERNEL);
>> > +	if (!p)
>> > +		return -ENOMEM;
>> > +
>> > +	*arr = p;
>> > +	*cap = new_cap;
>> > +	return 0;
>> > +}
>> > +
>> > +__maybe_unused
>> > +static void xe_tt_iova_store_run(pgoff_t start, pgoff_t count, void *arg)
>> > +{
>> > +	struct xe_tt_iova_run_collect *c = arg;
>> > +	pgoff_t i = start, end = start + count;
>> > +
>> > +	if (c->err)
>> > +		return;
>> > +
>> > +	if (xe_tt_iova_grow((void **)&c->runs, &c->runs_cap, c->nr_runs + 1,
>> > +			    sizeof(*c->runs))) {
>> > +		c->err = -ENOMEM;
>> > +		return;
>> > +	}
>> > +	c->runs[c->nr_runs].start = start;
>> > +	c->runs[c->nr_runs].count = count;
>> > +	c->nr_runs++;
>> > +
>> > +	while (i < end) {
>> > +		struct page *page = c->new_tt->pages[i];
>> > +		unsigned int order = ttm_pool_page_order_nodma(page);
>> > +
>> > +		if (xe_tt_iova_grow((void **)&c->links, &c->links_cap,
>> > +				    c->nr_links + 1, sizeof(*c->links))) {
>> > +			c->err = -ENOMEM;
>> > +			return;
>> > +		}
>> > +		c->links[c->nr_links].phys = page_to_phys(page);
>> > +		c->links[c->nr_links].offset = (size_t)i << PAGE_SHIFT;
>> > +		c->links[c->nr_links].len = PAGE_SIZE << order;
>> > +		c->nr_links++;
>> > +
>> > +		i += 1UL << order;
>> > +	}
>> > +}
>> > +
>> > +/**
>> > + * xe_tt_iova_copy_init() - Compute the changed-page subset of a defrag move
>> > + * @new_tt: The freshly (re)allocated destination tt.
>> > + * @old_tt: The stashed source tt (bo->defrag_old_tt).
>> > + * @copy: Output description of the changed pages.
>> > + *
>> > + * Diff @new_tt against @old_tt and record the runs of changed (non-borrowed)
>> > + * pages into @copy, along with a per-folio snapshot of their physical
>> > + * addresses, natural offsets and lengths. The result drives both the packed
>> > + * copy-step IOVA mapping (xe_tt_map_iova_copy()) and the post-copy finalize
>> > + * that relinks the new backing into the IOVA reservation. The finalize runs
>> > + * asynchronously, after TTM may have mutated @new_tt->pages, so it consumes the
>> > + * snapshot rather than re-reading the page array. @new_tt and @old_tt must
>> > + * describe the same BO (equal num_pages) and both be populated.
>> > + *
>> > + * The caller owns @copy and must release it with xe_tt_iova_copy_fini().
>> > + *
>> > + * Return: 0 on success, -ENOMEM on allocation failure.
>> > + */
>> > +__maybe_unused
>> > +static int xe_tt_iova_copy_init(struct ttm_tt *new_tt, struct ttm_tt *old_tt,
>> > +				struct xe_tt_iova_copy *copy)
>> > +{
>> > +	struct xe_tt_iova_run_collect c = { .new_tt = new_tt };
>> > +
>> > +	memset(copy, 0, sizeof(*copy));
>> > +
>> > +	/*
>> > +	 * Single pass: collect the changed runs and per-folio link snapshots
>> > +	 * directly, growing the arrays on demand. Changed runs are few (the
>> > +	 * borrowed majority is skipped), so the geometric reallocs are rare and
>> > +	 * this avoids a second full O(num_pages) walk just to size the arrays.
>> > +	 */
>> > +	copy->nr_changed = xe_tt_iova_walk_changed(new_tt, old_tt,
>> > +						   xe_tt_iova_store_run, &c);
>> > +	if (c.err) {
>> > +		kfree(c.runs);
>> > +		kfree(c.links);
>> > +		return c.err;
>> > +	}
>> > +	if (!c.nr_runs)
>> > +		return 0;
>> > +
>> > +	copy->runs = c.runs;
>> > +	copy->nr_runs = c.nr_runs;
>> > +	copy->links = c.links;
>> > +	copy->nr_links = c.nr_links;
>> > +
>> > +	return 0;
>> > +}
>> > +
>> > +/**
>> > + * xe_tt_iova_copy_fini() - Release a struct xe_tt_iova_copy
>> > + * @copy: The copy description to release.
>> > + */
>> > +__maybe_unused
>> > +static void xe_tt_iova_copy_fini(struct xe_tt_iova_copy *copy)
>> > +{
>> > +	kfree(copy->runs);
>> > +	kfree(copy->links);
>> > +	copy->runs = NULL;
>> > +	copy->links = NULL;
>> > +	copy->nr_runs = 0;
>> > +	copy->nr_links = 0;
>> > +	copy->nr_changed = 0;
>> > +}
>> > +
>> > +/**
>> > + * xe_tt_map_iova_copy() - DMA map the changed-page subset for a defrag copy
>> > + * @xe: The xe device.
>> > + * @new_tt: The destination tt (must be IOVA eligible, use_iova == true).
>> > + * @copy: The changed-page description from xe_tt_iova_copy_init().
>> > + *
>> > + * Link only the changed pages of @new_tt into its IOVA reservation, packed
>> > + * contiguously at the front of the range ([0, @copy->nr_changed) pages). This
>> > + * provides a compact, contiguous destination for the GPU defrag copy without
>> > + * mapping the (majority) borrowed pages, and lets the whole temporary mapping
>> > + * later be torn down with a single dma_iova_destroy().
>> > + *
>> > + * The reservation's remaining tail is left unlinked. This does not establish
>> > + * the tt's final mapping (@iova_linked stays false); the post-copy finalize is
>> > + * responsible for that.
>> > + *
>> > + * Return: 0 on success, negative error code on failure (any partial linkage is
>> > + * unwound).
>> > + */
>> > +__maybe_unused
>> > +static int xe_tt_map_iova_copy(struct xe_device *xe, struct ttm_tt *new_tt,
>> > +			       const struct xe_tt_iova_copy *copy)
>> > +{
>> > +	struct xe_ttm_tt *xe_tt = container_of(new_tt, struct xe_ttm_tt, ttm);
>> > +	struct device *dev = xe->drm.dev;
>> > +	size_t mapped = 0;
>> > +	unsigned int r;
>> > +	int ret;
>> > +
>> > +	xe_assert(xe, xe_tt->use_iova);
>> > +	xe_assert(xe, !xe_tt->iova_linked);
>> > +
>> > +	for (r = 0; r < copy->nr_runs; r++) {
>> > +		pgoff_t i = copy->runs[r].start;
>> > +		pgoff_t end = i + copy->runs[r].count;
>> > +
>> > +		while (i < end) {
>> > +			struct page *page = new_tt->pages[i];
>> > +			unsigned int order = ttm_pool_page_order_nodma(page);
>> > +			size_t len = PAGE_SIZE << order;
>> > +
>> > +			ret = dma_iova_link(dev, &xe_tt->iova,
>> > +					    page_to_phys(page), mapped, len,
>> > +					    DMA_BIDIRECTIONAL,
>> > +					    DMA_ATTR_SKIP_CPU_SYNC);
>> > +			if (ret)
>> > +				goto err_unlink;
>> > +
>> > +			mapped += len;
>> > +			i += 1UL << order;
>> > +		}
>> > +	}
>> > +
>> > +	ret = dma_iova_sync(dev, &xe_tt->iova, 0, mapped);
>> > +	if (ret)
>> > +		goto err_unlink;
>> > +
>> > +	return 0;
>> > +
>> > +err_unlink:
>> > +	if (mapped)
>> > +		dma_iova_unlink(dev, &xe_tt->iova, 0, mapped,
>> > +				DMA_BIDIRECTIONAL, DMA_ATTR_SKIP_CPU_SYNC);
>> > +	return ret;
>> > +}
>> > +
>> > +/*
>> > + * xe_tt_iova_transfer - Transfer a full IOVA reservation old_tt -> new_tt.
>> > + *
>> > + * Move the (fully linked) IOVA reservation from the old tt to the new tt,
>> > + * leaving the old tt without a reservation so its destroy path does not double
>> > + * free. The new tt keeps its existing reservation snapshotted in the finalize
>> > + * job for teardown. Called at the defrag finalize job's point of no failure.
>> > + *
>> > + * Also rebalance the per-order DMA-page accounting: drop the old tt's
>> > + * accounting and account the pages the new tt actually ends up mapped with.
>> > + * The finalize relink leaves the new tt's mapping equal to new_tt->pages
>> > + * (borrowed pages alias the old tt; changed runs use the new pages, which may
>> > + * have a different order distribution), so deriving the accounting from a full
>> > + * folio walk of the new tt keeps xe->mem.dma_mapped_pages[] exact while the new
>> > + * mapping lives, rather than carrying the old tt's stale distribution.
>> > + */
>> > +__maybe_unused
>> > +static void xe_tt_iova_transfer(struct xe_device *xe,
>> > +				struct xe_ttm_tt *new_tt,
>> > +				struct xe_ttm_tt *old_tt)
>> > +{
>> > +	new_tt->iova = old_tt->iova;
>> > +	new_tt->iova_linked = true;
>> > +
>> > +	xe_tt_unaccount_iova(xe, old_tt);
>> > +	xe_tt_account_iova_pages(xe, new_tt);
>> > +
>> > +	old_tt->iova_linked = false;
>> > +	old_tt->use_iova = false;
>> > +}
>> > +
>> > /*
>> >  * Account ttm pages against the device shrinker's shrinkable and
>> >  * purgeable counts.
>> > --
>> > 2.34.1
>> >
