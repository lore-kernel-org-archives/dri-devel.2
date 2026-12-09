Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA62606A325
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Iaxsx0lo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 900BB10E89F;
	Wed,  9 Dec 2026 22:57:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B0A810ECED;
 Wed,  9 Dec 2026 22:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796857067; x=1828393067;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=uS79TphncuRNHUvI7oD4GZpdZjNzBZaOu6x7BmJneNs=;
 b=Iaxsx0louNtEWrIfUo/mqfn268q+11kq9eKb8GKOgLNHmY7s+ZnNd8M2
 Aj+/+MElv1J4fLWkXYxZNrOICwhlPiGUZLR/RNOGnTPuTC0E4EPUZRC9w
 tXsKMDTUo5CMGF1b54LR1UHRDpoNwF7/hEQyqPNIEw4ZnT8j74GdG8e8J
 8bJcQ8HG7Pif5zJi/tPigRy0eYdEzF8TlOo6Ari87DI4vzRn8ptnXL99c
 JjNNG0Ti0V3UnURJ4kDY24HXPyWpBdAlP3vBLuHeODxEN3NyfX1OqyOfK
 7TSj0X2sqf/DiXyW29eqwbDVrS8zdxCs/CYtqZq8nEzyg5YIoaTz5EaCp A==;
X-CSE-ConnectionGUID: 0ZLDKrsaSGK05+yIUbSzhA==
X-CSE-MsgGUID: 4V8JkZILT/Cvt1omIT2Rdw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5850598"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5850598"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:57:47 -0800
X-CSE-ConnectionGUID: FmoeC5HSQe6wC6pwapL9Jg==
X-CSE-MsgGUID: ItDTzZpFSN6A65ijJTwltQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15204148"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:57:47 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:57:46 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:57:46 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.60) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:57:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P+BlaNuje8p5x4lmLFYHX1CdsceYFXXCX0vy/PsoMLn4uTd+nlys13GzshyRQpI1u0APtF/LBjn9CFJNhgBPNnr3kxUeq6Rh+Tz6+GyD1CIPKnmZxSyOPt69HP03cTEHRctjL6kgg449zq9VCR0eWFdOrTSyYotladAq826FXOIaHUsNoo+MvU9sRe8uZDLDcYkyyJO50VzYa6OsPr8ZbKeMm6T8xUtu91f4NCVBBxP5ZrtixCTix+zDMkDKD5b0pPQ9RtbrmKGEn1+2eJq2mrQG1K9wrgVkGjkteKd/kfgvBK03cvcKperpEG6j5WVs/mvgyxmerBJSIJL68Lbx6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SiwpSmMspS7SMR+Ar1xrjsRzQ08rxQq531iWY24q05k=;
 b=bECtM7esR2TJFTAgBzAXSHpBRpus0E8FfXCygVR1kxAv+OeKw7Ctapt/gH3WndoLqIUDS3BUdtTNnnfqfxgh3M3gRlfwqQJ5WdzDmn+AsmZOsxC9u5teDQUdY/zWNA4HLfx0viVn0QG+Nptwg+PRpD8O7rjsUy3H3bGd+KiBBLEt3Fh1bmybqzWGwubpUck4i1UsE30CpzskSSbVKVklAx0+HSLJZ/9pBS/S1TAF7ODMgG5cI9RVHI/MbS3TUIZysIaYZKgXlC1aGg5iANaH/RyRHfa7BRKLTU9LcDUdAy8+936wh4NozmPgLFlieaLUq8JkcHYD+IblrbUwpD00tQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by EA8PPF4ABF0DEFA.namprd11.prod.outlook.com
 (2603:10b6:30f:fff5::792) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 22:57:38 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 22:57:38 +0000
Date: Wed, 9 Dec 2026 14:57:35 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
CC: Arvind Yadav <arvind.yadav@intel.com>, <intel-xe@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, <himal.prasad.ghimiray@intel.com>,
 <rodrigo.vivi@intel.com>, <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v2 0/3] drm/xe/svm: Fix VMA lifetime during AUTORESET
Message-ID: <axnc3xcRApMeBAjx@gsse-cloud1.jf.intel.com>
References: <20261209083755.3298600-1-arvind.yadav@intel.com>
 <b061dd184948a562c85eddb86eaf6dcdbc8e702b.camel@linux.intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b061dd184948a562c85eddb86eaf6dcdbc8e702b.camel@linux.intel.com>
X-ClientProxiedBy: MW4PR04CA0228.namprd04.prod.outlook.com
 (2603:10b6:303:87::23) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|EA8PPF4ABF0DEFA:EE_
X-MS-Office365-Filtering-Correlation-Id: a2593426-5f0a-496b-e64a-08df5647d228
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|6133799003|18002099003|22082099003|10067099003|261028144727099003|261022105027099003|56012099006|261026121527099003|261022075727099003|261026140227099003|261021123027099003|261102123227099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: FXZRBBKCY/52K/yKLFQJBGCm/hb0zK361qVSt+2qzfmnNdwRh+5sX/HwpcySGIxb0vDoTbc2YXB6KB5qOn3qfjkqCXwx3D4S5USc3AZexNMQK3IhU5AcwJuEH5rN9vWHjIvU0mEFdxXIB5TOklpBDwX5NWrfCxwtk+JaH8y9pu0vwlVVTUxfCXkm4u6aURpKA0EwgjXTXs5x82ZB7OxNJed32vWkguLKgZihkP1n+eNwcvTwPW6FCgfTzk/ZI/jbN8mqZADlTkXs7mlw9pxTdBaVtlH6zYwNFnsIY6/IBZ22chrFZYE7+lWTvaYRCmbgStxT2iL5lVGdwBOKrAk8jetDjulVEDfqbvMhMWjdQGJHSbYL8CdOPCSHQ7eZuZ/V28MGEobWYYDoCP/hlwXVAyf34Qxs8ZFsfJc/tq3xJ4no39EheSgnr6bKgXe8SGtQHrMTjA6noxBiYOLmKfb4BZgOVwQEmQ4ZdYcYNqbvuUfp5w7gcIjW+DZLfN+qCl1/s79LASqyP5Gmm2y5XsnLpuaPJ4XbzPKGgVjkXvmPUvPHbHk7gcdNZgIhcxYI9LYBWhCVWtTtqwAUQrkipChPVnDv5/JdwdzQC3XnUhhic9OPT6S4xR1ZHlpQnhF3GxEva92wOgeFSDcQIgZeDX0zuefrYUzl/aPhzp7onXK9XBY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(56012099006)(261026121527099003)(261022075727099003)(261026140227099003)(261021123027099003)(261102123227099003)(261009223027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?TFS77BEePX6xxD5fKG5xRXfSh+lupPILKWMc51YMKJJR6bTygUnMihaZuK?=
 =?iso-8859-1?Q?F3cWPjP5UaF5E9ZSP4/rlXURYuU6+g8oVv0C60KXGazN+qz/ZunIOmWbHQ?=
 =?iso-8859-1?Q?65egtQv/ScOOUepWr6rPbwd5HguFSXAJ1WvDQ19LEKaxL+T3a74QwtCr0V?=
 =?iso-8859-1?Q?Ju2eUSXpZjKI6e+kxbxSX5z02pT+SC81EjyPXnkttViSs2eelMAnwm7PwE?=
 =?iso-8859-1?Q?BUjTxHAdVHHvW7tJ+uPKfkoo7heb7ahBuQh5Oc6IBkhCRN3U0dJpl3EjeE?=
 =?iso-8859-1?Q?M/INQh3uDFjSUKLJV9DGL7NiX30nm7LoNfeEvS4xERVrl+wozLnXjJmp2i?=
 =?iso-8859-1?Q?d6/RTkXyx7QSfw5V1IIDacRs3WI7KAkKDTJVCAmrcQ8ZnbDAJkpVCRCNH+?=
 =?iso-8859-1?Q?vhYfbONidpi4ryioR7jvqWhs6AvT28nKGmLkYpi1NbjInPX7deU4TIIrBJ?=
 =?iso-8859-1?Q?NnxW1AnQPDFZtzcuE7ZU0RQgG+WU9k0NJivMJB78wCvvBwQAR7xuF90E6G?=
 =?iso-8859-1?Q?UyxHkgBRweWLE1n1JEMDQWWZCjr1D2QwUHva9TYR/OXdBlxeethagMtLCB?=
 =?iso-8859-1?Q?Ah0/R8c8COcLKW+EBWW+eQTfx+NxLcH6Nu7CLUjjmXi6U4ZIsclksrPnfM?=
 =?iso-8859-1?Q?ipE5oexks99rv+y1al80SZvWOgPbIV8u9DKewX3Mci+ylCi4af27DR1945?=
 =?iso-8859-1?Q?L0eZpxK6AcE2OGP3stfvCKLLgSZ8rrxBt1XCUl3NqgYwyONtVZWju3LCen?=
 =?iso-8859-1?Q?H/rX7fIALL4pqDN0L2IoRbGOP50fa3iahdBeUJ9mEqNrtaEd0Yh2j8eJrE?=
 =?iso-8859-1?Q?DXhNh/GtSsM7x0PfQXhP0pUYQMScJWNrUHwHc/xJ+vaNg09kSuiJue4yF2?=
 =?iso-8859-1?Q?/T4IQs8Enb8q5QMssu4tP3ZQHHF1plK9P/0Qo9G2IrSM1jsw6AzklWV5+o?=
 =?iso-8859-1?Q?ene6BZKMlvSa4/iwpLHvm4sEhOq3CcvmF2zxk8B1IqNgyTPrn6+THKTgpL?=
 =?iso-8859-1?Q?S5OPDZ2RICqB/O7+xc5RRdFlZbUdZak73sTaN6cXr4QTDZo/xtFTQz3uyA?=
 =?iso-8859-1?Q?CFloWvWQSxcSwK2qpO+7wF1vYqF3zfuRhqlMqoHu00IflBd22w/5Z0jCn0?=
 =?iso-8859-1?Q?3O8TdM2WKHniXZ8ldtjJ9wBw1zWbvWVDhEiwvgYPP506jEVH+xqfeVi6xK?=
 =?iso-8859-1?Q?1VvmaHXHwqOBvV+pIaEc/6xYLjvSg/5MeMgM3FwJToT3B7UBa4UYAYlOFW?=
 =?iso-8859-1?Q?Gv2PSKoWA4EFzErSM34BzovJzpL4N6gBHGB7fLX2DGyKshfh4gUQccw2uF?=
 =?iso-8859-1?Q?gfy/oNSdKjt2MR/txu5ei4+3yjvXmkC0gPv/8HSn3h0cLgRoc8uoPMjBlx?=
 =?iso-8859-1?Q?3KtoID5GBd3CNQfp0jUTyw45l34Tsqxhwt8y/tJR8B5cKOM9qxrPdhqOJu?=
 =?iso-8859-1?Q?254sl+29L5GNpG8XRxJ+A2QAWUrohr7l/xmd29D+EP7JJcatLqQb/CGRpn?=
 =?iso-8859-1?Q?1mPY9NQMW3/vIjaDd1S+u7CX/dQsoyATwA+UY8dwsnnWVcUWDxlZb5y5QX?=
 =?iso-8859-1?Q?Wc2lIxJegtgpLebW2/8bL1flHIktA02cq5GA67RcGIMUNewplWgCxWcUuG?=
 =?iso-8859-1?Q?57y2F7SFkI9scPmED9fP2sFnapppt9pVM3c0Mz6qbOB6qK8L1T6GhHpY5E?=
 =?iso-8859-1?Q?D4SbU1gIF9awL3ZgA7fLd786p8pIPqqb0l8fuUkybNHeSskBnNTsqQ/cs5?=
 =?iso-8859-1?Q?fqxyiXM0Im01MOB+qXNeze9NIz/M0+o6KTaQy36q43m8kVEQt4D0BQ8nZH?=
 =?iso-8859-1?Q?Nh56x63oKxnC4PjMvo5q5PN3RF9i++o=3D?=
X-Exchange-RoutingPolicyChecked: NzDEjrXs4sDgE6g6vcgAxqdxjrRbBJF/j4Oj2ZnTzPYonoz2/CYCEQCbUORtK9lLKpuRZAXI4+Pry6dXOOLrDfaSN3uyQH6eoJB9yb2keNm5HW/QAHY/mXT0UlwewUMGoDMZXQcap3hnDBb0MrfoWZJdvdVjZ5XqOn15VQQ7MKaFRVS0bxvF1gzn+5yNvBk3wqxIq4D5Q+pT3llL7k7ifYV3yjgHjAdQUQ6/F2IltgUgHIKzKpIW2IEcnodoQny5MSyZAk+/TpIukcH3ZgejgRBU3j2S1aQeCGRN7f/AdZV0wJ8v5j/jMdaorewDSWhAkMUTZUNlyHPhJEmPQlxP/w==
X-MS-Exchange-CrossTenant-Network-Message-Id: a2593426-5f0a-496b-e64a-08df5647d228
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:57:38.0499 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YLSx5nmcZtHipGueIIzHe+PkVjf4z4VYlEAQUIMlt67i76KKMXHVSslykufNzgNNFp0dBfOhWQ80eS00dhAfFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA8PPF4ABF0DEFA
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:35:42AM +0100, Thomas Hellström wrote:
> On Wed, 2026-12-09 at 14:07 +0530, Arvind Yadav wrote:
> > Fault service and SVM garbage collection both take vm->lock for read.
> > AUTORESET can therefore replace and free a VMA while a fault worker
> > still uses it. This caused a KASAN use-after-free in
> > __xe_svm_handle_pagefault().
> 
> Wait, we shouldn't be modifying VMAs under a read VM lock and then
> patch over that with a refcount?
> 

The locking scheme is that the garbage collector lock + VM lock in read
mode is enough to get exclusive access to the VMAs for modification.
However, if you destroy a VMA that another fault thread holds, this
becomes an issue.

> Wouldn't a VM lock in write mode fix this?

My suggestion was to avoid taking the VM lock in write mode at all costs
in the fault handler, as I didn't want to mess with the locking.

> 
> Refcounts in the VM is generally bad because IIRC vma refcounts vm


We certainly have a VM ref in the page fault handler, so I'm not sure
what the downside of holding a VMA ref would be. Both are transient refs
held only for the duration of the fault handler.

If we really don't want to refcount the VMA, another option is to copy
it (or a subset of the information we need to resolve a fault) under the
VMA lookup lock. I think this works, as AFAIK the VMA is a read-only
piece of memory in the fault handler.

The general idea behind why all of this is safe is that if the VMA
changes, e.g., the garbage collector runs in parallel with a fault, an
MMU notifier will have fired, and the fault will restart + we should
look up a new VMA. The only thing we need to ensure is that our local
VMA memory doesn't disappear out from under us.

Matt

> which refcounts xef, which the drm core typically expects to be freed
> after close completes because then the drm core drops the module
> refcount. Extending the refcount chain further will make this hard to
> follow and fragile.
> 
> Thanks,
> Thomas
> 
> 
> 
> > 
> > Following Matt's suggestion, add VMA references for fault service and
> > SVM prefetch. Replace VMAs during AUTORESET instead of changing
> > attributes that readers may still use. If a fault finds that its VMA
> > was replaced, look it up again and retry with the new attributes.
> > 
> > Also flush pending SVM garbage collection before querying VMA
> > attributes, so queries see resets from completed CPU unmaps
> > 
> >  ==================================================================
> >  BUG: KASAN: slab-use-after-free in
> > __xe_svm_handle_pagefault+0x297/0x1460 [xe]
> >  Read of size 8 at addr ffff88813f879b70 by task kworker/u65:3/3115
> > 
> >  CPU: 0 UID: 0 PID: 3115 Comm: kworker/u65:3 Kdump: loaded Tainted: G
> > S      W  O        7.3.0-lgci-xe-svm-22oct #16 PREEMPT(full)
> >  Tainted: [S]=CPU_OUT_OF_SPEC, [W]=WARN, [O]=OOT_MODULE
> >  Hardware name: ASUS System Product Name/PRIME Z790-P WIFI, BIOS 1002
> > 03/31/2023
> >  Workqueue: xe_page_fault_work_queue xe_pagefault_queue_work [xe]
> >  Call Trace:
> >   <TASK>
> >   dump_stack_lvl+0x91/0xf0
> >   print_report+0xd1/0x610
> >   ? __xe_svm_handle_pagefault+0x297/0x1460 [xe]
> >   ? __virt_addr_valid+0x1b2/0x350
> >   ? kasan_complete_mode_report_info+0x6a/0x210
> >   ? __xe_svm_handle_pagefault+0x297/0x1460 [xe]
> >   kasan_report+0xa3/0xe0
> >   ? __xe_svm_handle_pagefault+0x297/0x1460 [xe]
> >   __asan_load8+0x8b/0xe0
> >   __xe_svm_handle_pagefault+0x297/0x1460 [xe]
> >   ? lock_acquire+0x1b0/0x320
> >   ? xe_vm_find_overlapping_vma+0x88/0x310 [xe]
> >   ? __pfx___xe_svm_handle_pagefault+0x10/0x10 [xe]
> >   ? rcu_is_watching+0x21/0x60
> >   ? __mutex_lock+0x1172/0x18b0
> >   ? find_held_lock+0x31/0x90
> >   ? xe_vm_find_overlapping_vma+0xa1/0x310 [xe]
> >   ? __kasan_check_write+0x14/0x30
> >   ? __mutex_unlock_slowpath+0x10f/0x660
> >   ? __pfx___mutex_unlock_slowpath+0x10/0x10
> >   ? mutex_unlock+0x12/0x20
> >   ? xe_vm_find_overlapping_vma+0xa1/0x310 [xe]
> >   xe_svm_handle_pagefault+0x5c/0x140 [xe]
> >   xe_pagefault_queue_work+0x19ad/0x2450 [xe]
> >   process_one_work+0x5ae/0xdd0
> >   ? __lock_acquire+0x58a/0x2820
> >   ? __schedule+0x22a6/0x3670
> >   ? __pfx_process_one_work+0x10/0x10
> >   ? __pfx_xe_pagefault_queue_work+0x10/0x10 [xe]
> >   ? assign_work+0xe4/0x1d0
> >   worker_thread+0x3b4/0x6a0
> >   ? __pfx_worker_thread+0x10/0x10
> >   kthread+0x204/0x250
> >   ? kthread+0xf1/0x250
> >   ? __pfx_kthread+0x10/0x10
> >   ret_from_fork+0x465/0x6a0
> >   ? __pfx_ret_from_fork+0x10/0x10
> >   ? __switch_to+0x26f/0x740
> >   ? __pfx_kthread+0x10/0x10
> >   ret_from_fork_asm+0x1a/0x30
> >   </TASK>
> > 
> >  Allocated by task 522570:
> >   kasan_save_stack+0x26/0x60
> >   kasan_save_track+0x14/0x40
> >   kasan_save_alloc_info+0x37/0x60
> >   __kasan_kmalloc+0xc3/0xd0
> >   __kmalloc_cache_noprof+0x2b4/0x6c0
> >   xe_vma_create+0xe3/0xe60 [xe]
> >   new_vma+0x416/0x540 [xe]
> >   vm_bind_ioctl_ops_parse+0xc3e/0x1110 [xe]
> >   xe_vm_alloc_vma+0x243/0xd60 [xe]
> >   xe_vm_alloc_madvise_vma+0x92/0xd0 [xe]
> >   xe_vm_madvise_ioctl+0x783/0x14f0 [xe]
> >   drm_ioctl_kernel+0x143/0x200
> >   drm_ioctl+0x419/0x790
> >   xe_drm_ioctl+0x9e/0xf0 [xe]
> >   __x64_sys_ioctl+0xd5/0x130
> >   x64_sys_call+0x2b5/0x27e0
> >   do_syscall_64+0xef/0x6c0
> >   entry_SYSCALL_64_after_hwframe+0x76/0x7e
> > 
> >  Freed by task 17929:
> >   kasan_save_stack+0x26/0x60
> >   kasan_save_track+0x14/0x40
> >   kasan_save_free_info+0x3b/0x60
> >   __kasan_slab_free+0x6f/0xa0
> >   kfree+0x2bb/0x600
> >   xe_vma_free+0x5a/0x70 [xe]
> >   xe_vma_destroy_late+0xae/0xf0 [xe]
> >   xe_vma_destroy+0xda/0xf20 [xe]
> >   xe_vm_alloc_vma+0x304/0xd60 [xe]
> >   xe_vm_alloc_cpu_addr_mirror_vma+0x8f/0xd0 [xe]
> >   xe_svm_garbage_collector+0x388/0x5d0 [xe]
> >   xe_svm_garbage_collector_work_func+0x2a/0x40 [xe]
> >   process_one_work+0x5ae/0xdd0
> >   worker_thread+0x3b4/0x6a0
> >   kthread+0x204/0x250
> >   ret_from_fork+0x465/0x6a0
> >   ret_from_fork_asm+0x1a/0x30
> > 
> > Changes in v2:
> > - Use VMA references instead of taking vm->lock for write. (Matt)
> > - Replace AUTORESET VMAs and preserve old attributes for readers.
> > - Recheck the VMA before acquiring an SVM range.
> > - Hold VMA references for SVM prefetch.
> > - Avoid the GC mutex for BO and userptr lookup hits.
> > - Flush pending GC before querying VMA attributes.
> > - Split the changes into three patches.
> > 
> > Arvind Yadav (3):
> >   drm/xe: Add reference counting to VMAs
> >   drm/xe/svm: Fix VMA use-after-free during AUTORESET
> >   drm/xe/svm: Flush AUTORESET work before querying VMA attributes
> > 
> >  drivers/gpu/drm/xe/xe_pagefault.c |   5 +-
> >  drivers/gpu/drm/xe/xe_svm.c       |  94 +++++++++++++++------------
> >  drivers/gpu/drm/xe/xe_svm.h       |   4 +-
> >  drivers/gpu/drm/xe/xe_vm.c        | 103 +++++++++++++++++++++++++++-
> > --
> >  drivers/gpu/drm/xe/xe_vm.h        |  20 ++++++
> >  drivers/gpu/drm/xe/xe_vm_types.h  |  17 ++++-
> >  6 files changed, 186 insertions(+), 57 deletions(-)
