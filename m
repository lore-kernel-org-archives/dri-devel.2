Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3645B606A32C
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jM57OHNO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AF8911251B;
	Wed,  2 Dec 2026 21:01:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61CB01124E1;
 Wed,  2 Dec 2026 21:01:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796245311; x=1827781311;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=DtiG4CI7zyV9PYXZfv7eXRp6d1twxcN7eD6v3JI+8jw=;
 b=jM57OHNOa5H0Bz/gTo6iliuS1n41QzSCRVkXzV1RnF70DiDZkgStl35A
 WvLkWvQuTcHy+maO0Um0Wam7R6zeAbQJGtE0eGC/FG3jalWM1gZ8ku4tF
 rROaRAanvUvUjcXGVQYHUhJodQjrHbbidekGM3t3/+0VssoAPvOf99tTC
 UGMsy2qP/O5SXuovOmTG0jB8Tb6Q677IY7Car4R/A/9UO9U/IqOAbdlQC
 T/piwQHNArvgTyiq82ZvLdmh2DIVZ8nBI6j5wHY8q/IZcN/pS1MpTqwKI
 O5polVILtuoT7oLeN7phZ25edrec6BfkAmcdmfZWAMPVRHGVEmCqppEyO w==;
X-CSE-ConnectionGUID: MCc/YGy4TpOY/R+FJIlQKg==
X-CSE-MsgGUID: 6sJTOd86SDWz4nGnLM7u5A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5064850"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5064850"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 13:01:48 -0800
X-CSE-ConnectionGUID: biI0XumbQI2kxRv0z+1ykg==
X-CSE-MsgGUID: miSZmU6nQrOm4vKD95HM+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13443282"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 13:01:47 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:01:46 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 13:01:46 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.9) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:01:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FebPZ4ZAeOJ0NTBpKM4N7nsxPf4lbL/MRzxZonN0zV29OurN9tdaNEekTGaownFAoRxyfTce/Fxdml2a2mCM2Hzhrc298lUWQ8EXXgvTL6qC4UXular25YeJXsxSNDUtq2VLZ/LIDQz8B0n0lmrDk7gh+dmsBBfuucmigY3jENQOVAxMccBhcOomjs4BzKOcHoyBI3w4mOi8F6B3v1IqmrI/GOXHWVSF2K2wG82lkKMM6MMWBTWTHoalS1EYzx+GOlM+wfP986e+VgMI/BcmXjf+P+LRk+X6bzSOdVvvdmMD9k5UKfRQFejF5sEMjijmD6ZvkAV/uUx3Od5LkVJumg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1EbeTFb0ZuwqOQc4qua5RWaGZmGGZr1Gzvg6M+YbR8s=;
 b=spcbvC7d4phmTYfQXWlUAF65E+Af9MbWaI6N+Fg+iypV6CcDpTzOq4hxc81oqA6C4lgIF1AWDcaLTozUvmMBQU1vdlfosHHngf8PoyG1T0xhdx1HzRIRVlv5vifkhO2oCPC2+fGkeDd4ZfskjFTlMBkIQmY95lsW6IKj9/isHEVFJHDAJX3H630+iSdA+4TiVixHilSBb3mHb3z+9uVInh6VVvxAH9nQpSE9jVFy7oSfNirmeAvVV08+wKANP+qDprFzxyxXzWcWWhkoAqrNK8LHuVFPN5E+pX2nLglI33UPc3KMQgTeGzEYojs/Zf9iCRuhAng/heKskNzGRKL/9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MW3PR11MB4684.namprd11.prod.outlook.com (2603:10b6:303:5d::14)
 by PH3PPF8B755DBFD.namprd11.prod.outlook.com (2603:10b6:518:1::d36)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 21:01:36 +0000
Received: from MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315]) by MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 21:01:36 +0000
Date: Wed, 2 Dec 2026 13:01:33 -0800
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
Subject: Re: [PATCH v4 24/33] drm/xe: Add tracepoint for xe_gem_create_ioctl
Message-ID: <axCHLaGoPgJm-Xhu@nvishwa1-desk>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-25-matthew.brost@intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201234915.3305331-25-matthew.brost@intel.com>
X-ClientProxiedBy: BY3PR03CA0011.namprd03.prod.outlook.com
 (2603:10b6:a03:39a::16) To MW3PR11MB4684.namprd11.prod.outlook.com
 (2603:10b6:303:5d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PR11MB4684:EE_|PH3PPF8B755DBFD:EE_
X-MS-Office365-Filtering-Correlation-Id: dfd6f703-040d-4bf0-649c-08df50b77399
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|366016|1800799024|23010399003|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022105027099003|261021121427099003|261028144727099003|11063799006|261026140227099003;
X-Microsoft-Antispam-Message-Info: b6embMOaK2tJOTY+61CjlYqXXjJIsMfRF96fFOmBXWTC5syxxTzR8PUlqUChC/6i7B7F+Bqul/Fi0SPYzOKoh9moQOV2j2Im3aaWmLLmUwgPP5RyHRzQgTJa0fgxMjmoSmhKjWYjTabUqCkDWFY9FyvLmCTrg+9Q1bBQKZVH2xI7lsb1Z1K+QcSnJ2+cXUD4BhLiECPr6U1N22hQENW3IO7ik5xpwbOKmTc4faR2P6gRLG46/eW6kiVLAjiH5HJbsi1ZRDlP/5kcQNFUTec5bjjVWKrOwOSCcQpWPHmavyOLt22MkiE1M2ILzlmYTR564hSBk8iv78yuLtFfAAOAC4zDszQYnbslRUDoimzUnd26jyeNMzVmTmOQE2Jn1nTnXgg5mjyEiqaMITFDsRca8wkBj9qLSEMW0+mRSrhoXUGc1wwC9CG1BJuZL0hbOMdxjNBOPOfJtFnR+8//CWo9Ba90WHB1D1CxOg3Y7sOuCj4FxAruI51t3/OtLJBmivaXgcbmEmbKEOBo2r1AVydnIsZUVd6ZsR6vSPsL12JruIKGCEbnPY7k3H08qN8ECngmfqHHOP8jXSiK6dEZ1z+IRblrW0sWHzYzylumMQQjcg33jzDSUSDOuCWj9FcrSy1pEaQZQgcSUIQ3YuV5vVse59oEOy2Fsakerf4K79ZHMwI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW3PR11MB4684.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(366016)(1800799024)(23010399003)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(11063799006)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?qHGUO3T9xOc/N3w+1aPK6zqX9L5Fx6fbsWbUICiLAe/JGm12ijq+01frYv?=
 =?iso-8859-1?Q?NH/GyB+Zbkqn9oFJGf47quH8l4whVoRLmy8qebFPrdcj015bA/2Hk2eMLE?=
 =?iso-8859-1?Q?4BCCNX8uQFcTwgmL6OiXtmWudaJs8WtpKXDkCR9oVKGHBks4FfYQ4fdnSt?=
 =?iso-8859-1?Q?TeQjjzkTGpONCOmRntnKijPOf7mWur0RxZKuaGI5LBe9ZfTuju66H4BKWd?=
 =?iso-8859-1?Q?ZacuiXnVCGdKctAxkieBhVpvoJ9UTG7x7XUzBjXQzApCvW5VUlW5mCz8O/?=
 =?iso-8859-1?Q?DvjCnQlOw8QZdWPeCUkmsAju2bCZmtUQB/HLfHqu10ieAQGDUe90kZdlpW?=
 =?iso-8859-1?Q?tNKocZwIaULntQNo/S9jCFA06nV6HxJaj+IVdCgemqjKcwZYtcUlXUJfPZ?=
 =?iso-8859-1?Q?EVIB12KHZUKA9M3iwBgKp/Q23MrOFvQwsv7osjlP11urcW5TrPay2IIigd?=
 =?iso-8859-1?Q?XGnlZ5hlv6qc8YD+hCamGb+VTUcZ/3VsD8vRuXKum86/V8LY2/vX1D7v8s?=
 =?iso-8859-1?Q?sl1/jx7Lu+T/jZPlsOlIHlnm9ltzAOyr04hKp/7n39mzv2bjQHixEGZssI?=
 =?iso-8859-1?Q?2aSZL0512wXvHvvD4QGkr/0i9Q1JnGWBWp1/YjVTpvsAOuvkCaKXIpCLGe?=
 =?iso-8859-1?Q?fuF1VtBfmDD8kMZz8HMl/nZHMX6k4y4JPDBtjXj4cNOF1HAtMmFxBz2T3i?=
 =?iso-8859-1?Q?Y3u6VG6CrnribdtyquR8FBEHNtdK2CXydleoCrTNCdQ0V1uS2EEavgKOTG?=
 =?iso-8859-1?Q?czorW2fqFNhpWf8DehjCJywbolZVYDfGggRdgKMf+AOCmE6lo+F6ISpAym?=
 =?iso-8859-1?Q?cC/6i2G7YBh8rBIpEc2LgOcx9sHD4MXr6pfLI8+AVT4TCoTUeTQkRkz8YO?=
 =?iso-8859-1?Q?eBtZ5zyK+4F1i6Y7Z6KBRU5gLC44FxU/0WYOzy/t+elX32qK2WH0iycyqu?=
 =?iso-8859-1?Q?/dpd6nuyeG1Fj0YItsW+uxHjgfkRsab4EVl7PKcCcCRsxRS/d1KnzIF+4x?=
 =?iso-8859-1?Q?kj0rYeUEbltd+06NDZ0lWPcPebD9PIUXCQF2Qg7HBBUUlym0/CKvj3y7vF?=
 =?iso-8859-1?Q?vYjDNXXScuinQwGzD8E/y0TFEcY7X3gwDt9N1yz0evldUa4YNHakCcbuAV?=
 =?iso-8859-1?Q?1D3JVACmpvDFwBoLZGwknRY9IGEry6ZGb3DSi2BvzdC84eRqMThixp4SoJ?=
 =?iso-8859-1?Q?FVf7r1HZLW0elhZKujWgISKgMJ83hHaMdCx/Ta3Z7nbiP8AycAiNw22RZH?=
 =?iso-8859-1?Q?uQOo7jRNCvt80+9xVt8U0Pg3udzKbNpj4Zg4EqlK3JGliswlitf61nhX7f?=
 =?iso-8859-1?Q?oPwUK+XQrSMF3F2O5ikGShBJ00xq2Uk3rY75UeQLLA/vwXvssJoaaOaSFp?=
 =?iso-8859-1?Q?ZpQLj6rvlO6s2uyLQLA8izN1vm0OnXtrqNro19ula2nPYr4EzC68sOQA0P?=
 =?iso-8859-1?Q?ioAoVt4Y73BKqd93wUA3BpI60UAgJTChJEPwKzDENa5AcrM/Lj8f4/I7V7?=
 =?iso-8859-1?Q?rI7fnL1d6sdl2amk/csS2a3V8DQqxmoDWCes3WOdNEukLZhG4cHv0kOgd0?=
 =?iso-8859-1?Q?PKV10WIQkLeFFItywAHEmmerzBoTTgOa34XLM3u9N0Nz2tOITV4Zk7C16s?=
 =?iso-8859-1?Q?cBfX1m9O0Zr+YDNMr5ZmiQkhX4fEZ1Iegzh+NhE3iBhom/WgMcO2C7qzr0?=
 =?iso-8859-1?Q?VBfdfRWG/wZHGS4vGZj0kzxWyS1yDQHRqGT97mwAp7VEH1J2Lio/wA/XHG?=
 =?iso-8859-1?Q?Tvj4W8yNVDIIQco32V+Q/9NTlfQJIhq3ICrA7+mvOcKjum8bItpACu0NlF?=
 =?iso-8859-1?Q?X05mhrnGR7+whCH82yCddP0fjVoJQBysMhd6t4ueymwKphtYLOhH?=
X-Exchange-RoutingPolicyChecked: UmF48I9CUluwObbUkPS36lEkDJRlJXrO+na63itSj/5RiW9nzX/EznmtQJceSAv5m3UnNOWax04jD0JcFs7Hwy9sO8K3NDK4M9i4ISwxpcYANRed/mwWndt59oc1azjAo/tKde4FynYQMPP4foyBkYXmLiE7O8StdhJ7NfwXydcnwuVZxjJWYVK5OflNtXpBIhe4Zj4Uws0vraDdiFVb0OlQGtXRwwz4tNrtLR2IlZJMw/BfPdhDwO4dF80hFLB/B8sZg6/o21waA1ZfE6pMhQEbf7D/vm0Ev7bzplChiOgbH20liOJQ5osgqzVXf67AStzlfua4SpryIijjfzAnHA==
X-MS-Exchange-CrossTenant-Network-Message-Id: dfd6f703-040d-4bf0-649c-08df50b77399
X-MS-Exchange-CrossTenant-AuthSource: MW3PR11MB4684.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:01:36.0472 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fgCyJOJ91TvT/hmsCTVU7KTrgpik8NbE8FEB/7sg+H6s+GMA+HW8OevBX5PKVw+HlGaVZnmN2NKQPpx6w0Z+C8LyEPYSKZKrQCRTWZ3L9gVvoLMp72q1REIqa4/qLuml
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF8B755DBFD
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

On Tue, Dec 01, 2026 at 03:49:06PM -0800, Matthew Brost wrote:
>Add a xe_gem_create_ioctl tracepoint to help profile GEM creation, in
>particular the cost of populating a BO while holding the dma-resv lock
>versus the total IOCTL cost. This is useful for evaluating the
>out-of-lock preallocation path, which aims to shrink the time spent
>under the lock.
>
>The tracepoint records the BO size, the requested placement mask, the
>CPU caching mode, the VM asid (0 when no VM is bound), the total time
>spent in the IOCTL, and the time spent under the dma-resv lock (the
>xe_validation_guard region where the lock is held).
>
>The asid is captured at VM lookup time rather than at trace emission,
>since the VM reference is dropped before the tracepoint fires.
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
>---
> drivers/gpu/drm/xe/xe_bo.c       | 17 +++++++++++++++++
> drivers/gpu/drm/xe/xe_trace_bo.h | 31 +++++++++++++++++++++++++++++++
> 2 files changed, 48 insertions(+)
>
>diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
>index ed34ab5aeb1e..a3f5d204cd9d 100644
>--- a/drivers/gpu/drm/xe/xe_bo.c
>+++ b/drivers/gpu/drm/xe/xe_bo.c
>@@ -4493,6 +4493,10 @@ int xe_gem_create_ioctl(struct drm_device *dev, void *data,
> 	bool have_prealloc;
> 	unsigned int bo_flags;
> 	u32 handle;
>+	ktime_t ioctl_start = ktime_get();
>+	ktime_t lock_start = ktime_set(0, 0);
>+	u64 lock_ns = 0;
>+	u32 asid = 0;
> 	int err;
>
> 	if (XE_IOCTL_DBG(xe, args->pad[0] || args->pad[1] || args->pad[2]) ||
>@@ -4571,6 +4575,7 @@ int xe_gem_create_ioctl(struct drm_device *dev, void *data,
> 		vm = xe_vm_lookup(xef, args->vm_id);
> 		if (XE_IOCTL_DBG(xe, !vm))
> 			return -ENOENT;
>+		asid = vm->usm.asid;
> 	}
>
> 	have_prealloc = xe_gem_create_prealloc(xe, args, bo_flags, &prealloc);
>@@ -4584,6 +4589,10 @@ int xe_gem_create_ioctl(struct drm_device *dev, void *data,
> 			if (err)
> 				break;
> 		}
>+
>+		if (lock_start == ktime_set(0, 0))
>+			lock_start = ktime_get();
>+
> 		bo = xe_bo_create_user(xe, vm, args->size, args->cpu_caching,
> 				       bo_flags, have_prealloc ? &prealloc : NULL,
> 				       &exec);
>@@ -4594,6 +4603,8 @@ int xe_gem_create_ioctl(struct drm_device *dev, void *data,
> 			break;
> 		}
> 	}
>+	if (lock_start != ktime_set(0, 0))
>+		lock_ns = ktime_to_ns(ktime_sub(ktime_get(), lock_start));
> 	if (have_prealloc)
> 		ttm_pool_prealloc_fini(&xe->ttm.pool, &prealloc);
> 	if (err)
>@@ -4626,6 +4637,12 @@ int xe_gem_create_ioctl(struct drm_device *dev, void *data,
> 	if (vm)
> 		xe_vm_put(vm);
>
>+	trace_xe_gem_create_ioctl(xe, args->size, args->placement,
>+				  args->cpu_caching, asid,
>+				  div_u64(ktime_to_ns(ktime_sub(ktime_get(),
>+							ioctl_start)), 1000),
>+				  div_u64(lock_ns, 1000));
>+

NIT...as brought up previously, not sure if printing a 'prealloc time' is
helpful here.
In any case, patch LGTM.
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>

> 	return err;
> }
>
>diff --git a/drivers/gpu/drm/xe/xe_trace_bo.h b/drivers/gpu/drm/xe/xe_trace_bo.h
>index e21aa96d9d6f..1ebfd3026e5a 100644
>--- a/drivers/gpu/drm/xe/xe_trace_bo.h
>+++ b/drivers/gpu/drm/xe/xe_trace_bo.h
>@@ -146,6 +146,37 @@ TRACE_EVENT(xe_bo_defrag_one,
> 		      __entry->ret)
> );
>
>+TRACE_EVENT(xe_gem_create_ioctl,
>+	    TP_PROTO(struct xe_device *xe, u64 size, u32 placement,
>+		     u16 caching, u32 asid, u64 ioctl_us, u64 lock_us),
>+	    TP_ARGS(xe, size, placement, caching, asid, ioctl_us, lock_us),
>+
>+	    TP_STRUCT__entry(
>+		     __string(dev, dev_name(xe->drm.dev))
>+		     __field(u64, size)
>+		     __field(u32, placement)
>+		     __field(u16, caching)
>+		     __field(u32, asid)
>+		     __field(u64, ioctl_us)
>+		     __field(u64, lock_us)
>+		     ),
>+
>+	    TP_fast_assign(
>+		   __assign_str(dev);
>+		   __entry->size = size;
>+		   __entry->placement = placement;
>+		   __entry->caching = caching;
>+		   __entry->asid = asid;
>+		   __entry->ioctl_us = ioctl_us;
>+		   __entry->lock_us = lock_us;
>+		   ),
>+
>+	    TP_printk("dev=%s, size=%llu, placement=0x%x, caching=%u, asid=%u, ioctl_us=%llu, lock_us=%llu",
>+		      __get_str(dev), __entry->size, __entry->placement,
>+		      __entry->caching, __entry->asid, __entry->ioctl_us,
>+		      __entry->lock_us)
>+);
>+
> DECLARE_EVENT_CLASS(xe_vma,
> 		    TP_PROTO(struct xe_vma *vma),
> 		    TP_ARGS(vma),
>-- 
>2.34.1
>
