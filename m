Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2B2606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d9HutgHy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB035113584;
	Fri, 11 Dec 2026 20:08:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE13C10EA45;
 Fri, 11 Dec 2026 20:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797019685; x=1828555685;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=RcTedCeDEY/kq7HS9DzhbMplqNgmkjcr8ufwLTPha5I=;
 b=d9HutgHyikQRTtmFsxBEN+p4oIypBQdHHz55WGB3wP2fMVANqTIfv1QZ
 2Z2tYcoqASC8+80uA1uHjiXIXN6z/wHL4/X3fKu2u27ObPUJ3QSjjwlfL
 +7jvkmjDEzGM0IlVvPNRygQxdBzkXHlCfipg493JH6h2LdeOM7IsbcYAd
 P0G0g0q0kxSiKV5iA/GSHbYs0bxqx1ikeEP1DlVlv62aoc1Df4ZtIYUzD
 RCo6RwYNUCrH9Yyac5h38ZO5YMTirW2X0VWhlFUOlppNuBJcKTO6lArfc
 br2i8ZSXlH5ssxsUXqgirqrStnzA1WYK/X3gjo5b4FjOP48ISrYgegJly Q==;
X-CSE-ConnectionGUID: W3ajWTGWTqCSIGba186q0Q==
X-CSE-MsgGUID: r9UzWzkdQHCYNWqR233QLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6028082"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6028082"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:08:05 -0800
X-CSE-ConnectionGUID: +/Hygxe4QWGg4ncmX+RIJQ==
X-CSE-MsgGUID: /N0jojCDQu+JfwxBmOLA+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17666742"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:08:05 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:08:04 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 12:08:04 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.6) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:08:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rSVaL44VDEBKlVaSkH51ku3eg56clyS9Nv9MZfEdk4jDm7h+wHgUjotGpj7hXurSvgp9IJs9Ek7Ms6Xo5YCxp5Ex4LnTKhhPQK1cDSXD0fMo4OI4q0x8UOv3UFo47NW9czCAINdCfvu64GiFXwmhXVrmAhqwNVL/mMtMVekkMKCzPw81WuwY8ZMgvLcHkcUIzRg0xY8rr2hdwDLYvptSVKdzcvzs3O5j/WbqzJ+PYENc/EyB94yvKdLW9vw6qDImFC9cWy4mPTKn+L5GRzARiMxT+CdcJyjW/yIrYuwIfAeQEulp9x/i8MVKlFmxyPv4YVN++M2ZieLpYKyQ/849CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hRm2u0RFXR14yGploYeRzLA5EvyCZpTfY0JFQjanqBA=;
 b=UW/qlniIHk81Dyd3DBxR/hBUeUOFrUSu/IINS5BkcUj4Xfn2h6PQmmuP9J3DIIlaRoKSxLgOaCK0ipdKHKvOMXJ2Vdk4DmULRBIlKNLcyF58qVAKeBgWgMHCxyEm0SihmPtuTRY8pF9Pw07cEbpRj6aDk8jDsab4tU7Tpt2HCzCAxO/PIhIFWs6kOrI8wDajQib5Ei3ib9qKPZCB7joh6ICeUl0QGGrd0IjO+aEzpdSBQ1JZ8vxEqV17t6xLByRQvjRcFANjPrMnfD0R1qx7673aX/w2Eelm7opkylEQw4HLxTOnDokIFdgwC/jBNglC4iJ9wk5dtM+CEDNtRenpxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by FT1PR11MB683923.namprd11.prod.outlook.com (2603:10b6:170:24::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 20:08:02 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:08:01 +0000
Date: Fri, 11 Dec 2026 12:08:00 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
CC: <dri-devel@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
 Danilo Krummrich <dakr@kernel.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>, Alice Ryhl <aliceryhl@google.com>
Subject: Re: [PATCH v4 1/3] drm/gpuvm: Allow deferring the final free to a
 driver workqueue
Message-ID: <axxYIKCBsmhehiFH@gsse-cloud1.jf.intel.com>
References: <cover.1797012992.git.sanjay.kumar.yadav@intel.com>
 <7979d6ed47577ae278e6ad965ed15d0e575dcca6.1797012992.git.sanjay.kumar.yadav@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7979d6ed47577ae278e6ad965ed15d0e575dcca6.1797012992.git.sanjay.kumar.yadav@intel.com>
X-ClientProxiedBy: MW4PR03CA0085.namprd03.prod.outlook.com
 (2603:10b6:303:b6::30) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|FT1PR11MB683923:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c91a3d4-8a94-4aa6-2b27-08df57c2759b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|261022105027099003|261021123027099003|261021121427099003|261102130727099003|261009223027099003|261009221227099003|261026140227099003|261102123227099003|10067099003|261028144727099003|261026121527099003|56012099006|18002099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: juQGAtQC+eD/TliZQEdirfLmKclmP7/yZNu3CCcz3lqKjNVu2on2wFn+O0rati7/4Lb9sCmHpYJcKFc1a4uBOXzi+EbrmR3GPbzu9AiPc024wv1wE2iDIvAYnx5zLUrr7Ek1U8OJuwI0jEON2tuTnWoeK89hrUFmU8ixqCPpl2Yc8fLzWpOaFDGvhhiwP+Nd+h3es7nn9d912UL+tGhSvtw5dJv6jPpLNc2euudSIZjXyakM7VDESVRhBhGlgeyfA/THpoVSfJlu4lDHcLnjlcJw8QZ4DIyR3V5p5XoPHTGiFJBUc/7Lw74Es3pAHq0SjwiVMcTVr/F0DUuKuE0UVgedbdcu9Fm4/wLP6KlDqy7r7UlyQsjvH9C6KH3ti7/iUyppesn8EqxXdViDv/V24Qh3xSSFDByLyq6QO5hWKLsFzrIGDsyCHbp6Jf+q2QEia/1oHwI6d5tnzHRIRKjSp9fbT35qFXJfj4D5zmoSSxOlFzMRtWhlK7ujUJgerg5/DWIg7Wea0GNUJKGrgP24RUpYhY870Rjw9xJwMF1ZREWV0UHxN5qxVTFP5vOgIZyHWfmCsIZy1D8nP5eIj1/wWiMNKWGht0LVodfIvlfxwp2EX8WZjJONlYkwx/YKfDkYu4ZhW8FwuV3nySPCpYV6krzMDmv8pZHrn7gxv+CIRvM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102130727099003)(261009223027099003)(261009221227099003)(261026140227099003)(261102123227099003)(10067099003)(261028144727099003)(261026121527099003)(56012099006)(18002099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?JEpQ8FeGaSXjDXQ9KmLZTeio+ZhKbSU01aCqwN0q+y/Q5xwd7MeZFBWVDp?=
 =?iso-8859-1?Q?Uzgd3JdBKEPWAsqJvaJb/nLjBsTcdkuQ9cHt7a6FDTNiB00BrexbUqi9Ii?=
 =?iso-8859-1?Q?tuttBjJVKy2QdtQ7CHHuJx/4ntxtOeJ8BG0t2OXPsITMEwP/LpDgBmSW8K?=
 =?iso-8859-1?Q?Aqa+83+DEdeIVQaBxekQlUaBAUqBHOHkAYR5RkfSXkowycth2RVK0gZwhS?=
 =?iso-8859-1?Q?J4RVOZTb7ZlNKzRCE+gvUhGclNbFCalGaFjFxBnjq7SzFYsMIty3HsySjd?=
 =?iso-8859-1?Q?zSWuQVBsWJ0xLkkVXUFzN0um/xFwYn5yUDRdgAucWvdJeXNxDm+3bGDWsf?=
 =?iso-8859-1?Q?kRox5THgvxuc0xSdaAa01sE/SwnYUUOCU1WkE7p/0Ob4Gyc3B1c3gWoAOG?=
 =?iso-8859-1?Q?MWhD3ZKCi3hn04LnWbexh1d471oeulEEhoSe9w0oqRDAu/KMjo0EHp87mb?=
 =?iso-8859-1?Q?oMSRhs0QCrrJXL2HjyYa6Qj+azb/BRvDp+Hv/XzREp7MlkgrkCm4Evs21J?=
 =?iso-8859-1?Q?1KtnLrO0QGjQBuHIhZGm/0NRt+Tk1m2By8ZjN+D5KK2LEa6WVmqiOi4D7o?=
 =?iso-8859-1?Q?UIyHhJDEUf3YuhWsLFp4zUJTfkDJv5Jek8aEQaV7L0/BikcL65yAGhkaSA?=
 =?iso-8859-1?Q?5ytJFkTbdDoPfUf7N7/VsPgg5vrzJKR5a9Yg6jhdhdq6CzixrtlriW4sxG?=
 =?iso-8859-1?Q?q/yfSS40/WoCn2ywACoKdL8KylyvKzqSIr69CzrkG2+ZDPYORMzaelv903?=
 =?iso-8859-1?Q?nQAwbnBwT+FsUvNJ2goJ+QEXdPD0/hbJUaEqMVQLUwQdVi3rPG26gJBxmr?=
 =?iso-8859-1?Q?XBoQGqiDC9cXKnlcQYN+nnFOXE3tZaGc4LVhINXh0eYQa6liVIbruFjV0f?=
 =?iso-8859-1?Q?JssO4xRFnEUL+KtjvLE+/9oT/BLlvoSLhcJ6rCV/mwPpOXWNA6AvUx84nO?=
 =?iso-8859-1?Q?IzzcmNFKdVO02vu1PH6rwUzhdrU/wGo6x+gnqIVOpkot3eywPjCOsYSPEW?=
 =?iso-8859-1?Q?Iomjk+YEkqyOsj0uP5LB4vxGFLi8jgOp68ihQHCrEGW6bA+KkSES8VtNMj?=
 =?iso-8859-1?Q?Jx+V2w4tCiZVkK1S2JwkibbmuX1KVAgg55QeXdXOlCMlxMkxhhpX8XXvwh?=
 =?iso-8859-1?Q?4/OXHm8dFDBE9yK2o7ThwVVPygfVdZxr31YG+9PAwwDt9oqP8zuAHSFp3n?=
 =?iso-8859-1?Q?enowkuLPqDyb0vd5jNo4IN45gAPtmo8JkaqQTUcjBmMYCQZuU6N/aNfGCv?=
 =?iso-8859-1?Q?ZjWs5idm29AS9vXcqvx3OUTn2NuR7i+J4WQU5P/IstKwbnOHpgS/anUIoP?=
 =?iso-8859-1?Q?fBa4ASX17ctyDahANXRAnaXhKSouC+sb0nncfm2BzkMC6ip8Mz+a0qnEcA?=
 =?iso-8859-1?Q?URWij1ASLylHa3IbBB8aOi4+5bGSlK+Zk6v0i1MW53cKnh08csIskFWvZS?=
 =?iso-8859-1?Q?tIgmFfbR257oE9DOLDruJz7FH8ymnUyjs6wFq5te1el7YDt6XXx703snhW?=
 =?iso-8859-1?Q?s77c1TiB6KB0D32GtbXWGvME1PH7HbVlt3cm33VWNxP+PwooK85QbaHrL9?=
 =?iso-8859-1?Q?ZoUmEiUzn0TcHBpirfTBaPfU24Sztp5iTkuefW7U/3OQS2VZoUiMbhPD+6?=
 =?iso-8859-1?Q?k3NGncn5/+GtSQQqYTOFy3O/9ne7xE+iOZz2kF2oqF2BypatuQ1B0FSG/d?=
 =?iso-8859-1?Q?TNx024VGhJnXafNI+6ZVX1bAogbVfCa1XrEGIm1sNnYuUk3wXfWsv0Z4pe?=
 =?iso-8859-1?Q?7o2nUOP8dO4ww08hTnMKCqUJJTZJxHkDczRfrgbvEEgifoh6b5n6lWvINx?=
 =?iso-8859-1?Q?zi9VB7H3mdNh1YQ+ditcz6vCmOPGsQE=3D?=
X-Exchange-RoutingPolicyChecked: nkIx5o1KZGE3nOG9S6p60IEoQppY+UASCazZQpx07zgmGoAmUB2ACLglfWZMDzCJv8MqQZTZHQt2X/MSTI1rI4DQAKbwmtEmGg7c3ZZI2Agw3fFguaTqm5kVDvjQ1AAAsGv5u2xwYz1UxUvcIyngCvYd9wJHx8x15T1mXysUQXwhjTS6aRl9NlMxnbifcIGffIXzYm7Q9GokZaGl/KKbVolbqybxni80Vm7YDVCDO06QGhZE1AthbSb+vHR68fO5KFb/OZOjTijxlRrIeADp9lO2pO9OZQS3Lng4PcGG10hyEptMqtCxtSb1zgwKlHgw0G4/InE1dvHA8+9ZxjNElg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c91a3d4-8a94-4aa6-2b27-08df57c2759b
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:08:01.9522 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JGn1tVOfl9OWtxkm8wSIJ+hT75N9Z+Io3d45auLnwUOysDy3SoE6hHjMMMYEso1XpWFu2uzAh1RTDlq4X4C8fA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB683923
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

On Sat, Dec 12, 2026 at 01:11:21AM +0530, Sanjay Yadav wrote:
> drm_gpuvm_free() calls &drm_gpuvm_ops.vm_free and then drops the
> &drm_device reference taken in drm_gpuvm_init(), both in the context of
> the last drm_gpuvm_put(). That put may come from atomic context, or from
> a driver worker that the &drm_device release path waits for, in which
> case dropping the last device reference there deadlocks.
> 
> Deferring the driver's teardown from vm_free to a worker doesn't help,
> as drm_gpuvm_free() still drops the device reference in the caller right
> after vm_free returns, which is the last one if that worker completes
> first.
> 
> Add drm_gpuvm_set_free_wq(), which lets a driver opt into running the
> whole final teardown, vm_free and the device put, from a work item on a
> driver provided workqueue.
> 

I think we probably need a Fixes + stable here so this makes it into
stable along the Xe side fixes or at least into the 7.5 rc cycle(?).

Fixes: c2d72717e0a9 ("drm/gpuvm: take refcount on DRM device") 

Matt

> Cc: Danilo Krummrich <dakr@kernel.org>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Alice Ryhl <aliceryhl@google.com>
> Suggested-by: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Sanjay Yadav <sanjay.kumar.yadav@intel.com>
> ---
>  drivers/gpu/drm/drm_gpuvm.c | 55 +++++++++++++++++++++++++++++++++++--
>  include/drm/drm_gpuvm.h     | 22 ++++++++++++++-
>  2 files changed, 73 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/drm_gpuvm.c b/drivers/gpu/drm/drm_gpuvm.c
> index 027773266ed3..7762f2f54994 100644
> --- a/drivers/gpu/drm/drm_gpuvm.c
> +++ b/drivers/gpu/drm/drm_gpuvm.c
> @@ -1246,9 +1246,8 @@ drm_gpuvm_fini(struct drm_gpuvm *gpuvm)
>  }
>  
>  static void
> -drm_gpuvm_free(struct kref *kref)
> +__drm_gpuvm_free(struct drm_gpuvm *gpuvm)
>  {
> -	struct drm_gpuvm *gpuvm = container_of(kref, struct drm_gpuvm, kref);
>  	struct drm_device *drm = gpuvm->drm;
>  
>  	drm_gpuvm_fini(gpuvm);
> @@ -1260,11 +1259,61 @@ drm_gpuvm_free(struct kref *kref)
>  	drm_dev_put(drm);
>  }
>  
> +static void
> +drm_gpuvm_free_work_func(struct work_struct *work)
> +{
> +	struct drm_gpuvm *gpuvm = container_of(work, struct drm_gpuvm,
> +					       free.work);
> +
> +	__drm_gpuvm_free(gpuvm);
> +}
> +
> +static void
> +drm_gpuvm_free(struct kref *kref)
> +{
> +	struct drm_gpuvm *gpuvm = container_of(kref, struct drm_gpuvm, kref);
> +
> +	if (gpuvm->free.wq)
> +		queue_work(gpuvm->free.wq, &gpuvm->free.work);
> +	else
> +		__drm_gpuvm_free(gpuvm);
> +}
> +
> +/**
> + * drm_gpuvm_set_free_wq() - defer the final teardown of a &drm_gpuvm
> + * @gpuvm: the &drm_gpuvm
> + * @wq: the workqueue to run the final teardown on
> + *
> + * Opt-in mode in which dropping the last reference of @gpuvm does not tear
> + * it down synchronously. Instead, the teardown of @gpuvm, including the call
> + * to &drm_gpuvm_ops.vm_free and the release of the &drm_device reference
> + * taken in drm_gpuvm_init(), is executed from a work item queued on @wq.
> + *
> + * This allows &drm_gpuvm_ops.vm_free to sleep regardless of the context the
> + * last reference is dropped from, and guarantees the &drm_device outlives
> + * &drm_gpuvm_ops.vm_free.
> + *
> + * Since the final drm_dev_put() is executed from @wq, @wq must not be a
> + * workqueue that is destroyed or flushed from the &drm_device release path,
> + * and must outlive all &drm_gpuvm instances using it.
> + *
> + * Must be called after drm_gpuvm_init() and before the last reference to
> + * @gpuvm can be dropped.
> + */
> +void
> +drm_gpuvm_set_free_wq(struct drm_gpuvm *gpuvm, struct workqueue_struct *wq)
> +{
> +	INIT_WORK(&gpuvm->free.work, drm_gpuvm_free_work_func);
> +	gpuvm->free.wq = wq;
> +}
> +EXPORT_SYMBOL_GPL(drm_gpuvm_set_free_wq);
> +
>  /**
>   * drm_gpuvm_put() - drop a struct drm_gpuvm reference
>   * @gpuvm: the &drm_gpuvm to release the reference of
>   *
> - * This releases a reference to @gpuvm.
> + * This releases a reference to @gpuvm. If a free workqueue was set with
> + * drm_gpuvm_set_free_wq(), the final teardown is deferred to that workqueue.
>   *
>   * This function may be called from atomic context.
>   */
> diff --git a/include/drm/drm_gpuvm.h b/include/drm/drm_gpuvm.h
> index 33a69d771eee..a8db066f67ea 100644
> --- a/include/drm/drm_gpuvm.h
> +++ b/include/drm/drm_gpuvm.h
> @@ -30,6 +30,7 @@
>  #include <linux/llist.h>
>  #include <linux/rbtree.h>
>  #include <linux/types.h>
> +#include <linux/workqueue.h>
>  
>  #include <drm/drm_device.h>
>  #include <drm/drm_gem.h>
> @@ -348,6 +349,23 @@ struct drm_gpuvm {
>  	 * @bo_defer: structure holding vm_bos that need to be destroyed
>  	 */
>  	struct llist_head bo_defer;
> +
> +	/**
> +	 * @free: structure holding the deferred free state
> +	 */
> +	struct {
> +		/**
> +		 * @free.wq: optional driver provided workqueue the final
> +		 * teardown of the GPUVM is deferred to, see
> +		 * drm_gpuvm_set_free_wq()
> +		 */
> +		struct workqueue_struct *wq;
> +
> +		/**
> +		 * @free.work: work item used to run the deferred teardown
> +		 */
> +		struct work_struct work;
> +	} free;
>  };
>  
>  void drm_gpuvm_init(struct drm_gpuvm *gpuvm, const char *name,
> @@ -376,6 +394,8 @@ drm_gpuvm_get(struct drm_gpuvm *gpuvm)
>  }
>  
>  void drm_gpuvm_put(struct drm_gpuvm *gpuvm);
> +void drm_gpuvm_set_free_wq(struct drm_gpuvm *gpuvm,
> +			   struct workqueue_struct *wq);
>  
>  bool drm_gpuvm_range_valid(struct drm_gpuvm *gpuvm, u64 addr, u64 range);
>  bool drm_gpuvm_interval_empty(struct drm_gpuvm *gpuvm, u64 addr, u64 range);
> @@ -1274,7 +1294,7 @@ static inline void drm_gpuva_init_from_op(struct drm_gpuva *va,
>  struct drm_gpuvm_ops {
>  	/**
>  	 * @vm_free: called when the last reference of a struct drm_gpuvm is
> -	 * dropped
> +	 * dropped, or from the workqueue set with drm_gpuvm_set_free_wq()
>  	 *
>  	 * This callback is mandatory.
>  	 */
> -- 
> 2.43.0
> 
