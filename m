Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D9B606A698
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T8JwqF5F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9538D112E50;
	Thu, 10 Dec 2026 19:59:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A17BE10EDBC;
 Thu, 10 Dec 2026 19:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796932786; x=1828468786;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=GthYSbCCh0tGN0V66ame9v1a4eLnoWVz67sR2+G5yok=;
 b=T8JwqF5F1s027fqiVDlLq+eD/Sp5CMez5lXKnGPFk8oRq1+YG8TumYtQ
 n6MsqybkuHgOBCGCMicqjvYenTgJqOM4zBx2laHCim5W5f1g/5rXcU9kP
 v9ydvSth2WSbubk1FofbQ40mJX/3TbCIaDg107cIaX2T5QJVw6etxhlV6
 0RuPDsXs0zoQs3zCU78gpsyR40NDKvqVTFKbb4J/a6wVhd21SLaUoPNSV
 Q15cmbRiOTfcH8qUzjxAXEw++0waub9Rst8v3Jb/HOfHxBZqh6X6gdNbG
 +t2xObvnMmpiBvugSNVN1X1Y65zqUkOv0IJFqVhcH7j+XPsnb3xUwWyqs w==;
X-CSE-ConnectionGUID: HgZtCaE/R1aqTbnWSfR50Q==
X-CSE-MsgGUID: DKb67GhoTFG5fadxnq57pw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="399185"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="399185"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 11:59:45 -0800
X-CSE-ConnectionGUID: sY3Nh4VbQQO9BVV4zP5CSg==
X-CSE-MsgGUID: wn+LikgcSSeR4BQKkrWkYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15479633"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 11:59:46 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 11:59:44 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 11:59:44 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.37) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 11:59:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d9dmm6SvbDJtRd5OZ2/78ocq9BXPx/TK3gHh/6RCVpa/bWMP/bV09w+2kYEfevR6EzC4Eh8MFwF5KzAXbrV+jDAcMsSvE8cOaT3zTPcW7yuVG7rY5uIXqaPueo7mlac+sPE27uzt/oN0NRqvU4Lo/dipJ4sDK8SKgk3tFIwSKNCcp33LblVCjXekHlP5bcpd1jDZ/ZysQmJRdHsIwDwelNAGlxzte1AuBX/k9OcRXlqh+uKrhs1tvtvkJGQjcITxZ4i3SuyVGzqZAFr4N6ER9dqKnwPFPVyfVAXJ9L0KN62p/OzpoURh6r2bUdZDoTYeyE1TxaKxI3KWiwiMv8XLDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+tJzVuziShz0pO+1eB0cVMzjU+sRTj6mX6fk8lGJ9g0=;
 b=MLTN8kd40IxErgCvUpltimrEXUxQUR/W5mqpVc1oS6HLWr/ne8uj2gory8oV4SdZbm55ICyDOXxza5QWXTDWOXSsdI7+k5C58R2mWt7f3evwLT1c1xy54A+7ogBxC3CigbvoT99QGeDYQ0WL7yYJXty3MKWh7msiU2xAX4ddl8yFUlOgkHpW3nrIpOIXZwHtdoyDujUnRIuhXLHz6sXhcanE0gzreQ83+Nrie17CtPj3JwKI50z3mgrK1v2bOq8UdaeZB+YJXi1l8091TH6EtwDlpneLyqUtneIbExHUZu60ReahmnEG/27Jlr3rqXollqFiyhJHDfR8wBEva9DDTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CY5PR11MB6211.namprd11.prod.outlook.com (2603:10b6:930:25::6) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Thu, 10 Dec 2026 19:59:41 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 19:59:41 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, Tvrtko Ursulin <tursulin@ursulin.net>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, Matthew Brost
 <matthew.brost@intel.com>, Daniele Ceraolo Spurio
 <daniele.ceraolospurio@intel.com>, Andi Shyti <andi.shyti@kernel.org>, "Ian
 Romanick" <ian.d.romanick@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 0/3] drm/i915: Fix silent request watchdog cancellation
Date: Thu, 10 Dec 2026 14:59:37 -0500
Message-ID: <20261210195937.1486041-5-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0218.namprd03.prod.outlook.com
 (2603:10b6:a03:39f::13) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CY5PR11MB6211:EE_
X-MS-Office365-Filtering-Correlation-Id: 00213801-ebbc-4cb5-0ced-08df56f820d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|11063799006|18002099003|3023799007|10067099003|56012099006|261021123027099003|261022115727099003|261026121527099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 4NH6jqg8tf2611KfA+paTMpuba+SZLNIAVChqqAURyWS46UclODxb2JioQ1yQWXNug/w5l6BrNGHdj7Uc15EZkPbq2vWy58Rylx9Yuk2IjfCCK9X3Ilo/3KlvJnYY0jyXEaxc4ungkXjiFC3jaB+DrR4DAeRWHcNPyL/LIRP2QBlkcgCwi1663V7JE7RPIYQz1LCdfwlUj/EBDTEqLfZ/djM2kgy3h+h+V4v8g7fuANQgLDICzwlB2HVdneahdp4f7AXd8Ys1n4GpmstGm62CKjS0hkFT2A7gxQx80b605CnyPQ7B4p9oaHTIEvgkcKZERtqJWjZYZ6uDNnoZ3N0nhC+3pCDc0Pe4cOLJTeHG9+E/bL0lsVMzS2edK8Y9Eo8C+RFACUSAnao0rca3hTM4SBkQtGhZMFkGqunG5b9QNrQe23zPsI/11zXNZpA4QMNB7n4g1qgJyO3uwgul6Kdq8///hwnrxtGJgX5v0IIXEhP7Odv3JfrmEhX5IKwGyzG8zxBP+dVFfLlugTtIs126LXkrCcXvKYpvNtJasoSiR2KJhZFiBUxZiNtJ5U2p2bsRDt0AsUbcxw3p5oondEpIGLXN86gL8u59UUO3oFh2KM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(18002099003)(3023799007)(10067099003)(56012099006)(261021123027099003)(261022115727099003)(261026121527099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Eg1xTIcjEW1x8FzhSENeIgW6aZaSNT0VTacFrtUna14pgdyOqR6XU2eN8qOQ?=
 =?us-ascii?Q?SGC1keYLEiN9QQFFwlLMsAuqYGKwkXD1jqecIH8GOPryQ2XyhOP0vahPl3B5?=
 =?us-ascii?Q?VJkIqCQMSAM1nywpM/m9QC9p79dwh1PnV20iYnwd8bhs0++Camm2f0HkI+k9?=
 =?us-ascii?Q?GMMNQbgIqGmXcgJ4rRNcvD+sEFF3NvSMRc7hF5CqwcnGpE8MneggoIU6vBbF?=
 =?us-ascii?Q?q+aKlRYyolSAjtHsAmjERY+lgexKBgeUJIsAM1skvFw2IHwMgHGMn+sogdrD?=
 =?us-ascii?Q?fwvcgjT2aRAayXvPcpF3RBMaM3VzC0oUmNT9whtS00h20JrOX+R+gGo6AVPy?=
 =?us-ascii?Q?Vz5PSLCSFaRXyQ0QO+FNINzi/XbmUikvQoN6dRPiq5xh1L7HyqNZBv7cAg9K?=
 =?us-ascii?Q?v0qjtScTPmycqYwf2IWMYxyQ/TzKEvJylRl4uPoLz968FKG5cMceUO3rIbXS?=
 =?us-ascii?Q?4fB0oARNt0hMcEvyQXlu7yNXUvGBENHFpyUELPdyizh7ngIPN3ZbgieMQ6YV?=
 =?us-ascii?Q?sKQQs/M/mHYVkBs392UyVME6ECTJ1xFCTSv96WhjLtB14pPX7SC79x3Fazc1?=
 =?us-ascii?Q?In38LIdPgK1gCTE8Y6TfhHgH9rItzMwxeywPpXzo8TZuuseC8WYvN4HEfRY5?=
 =?us-ascii?Q?y0vyyY6hU+XLXsqcAWww/70dTnAyPM3AexjqzW0gl9PvPKRnkCs0MZKXZEAJ?=
 =?us-ascii?Q?BMgyDrSQt1T7u1rhnfpd5quhlMxYW99yKtHKP6Y9MWpM/AKZPGU6koqgn3bv?=
 =?us-ascii?Q?NEZzz1L73vjFiP4pAhPxVpjdmMXweMC15BQiIm1zGvyDu/h7w9VtvmpVyDf3?=
 =?us-ascii?Q?GFWg2A/9+KT4pKhuYwkkrPc0vFoj5eksT7neN+e2jmZDVq8ll49cMEnHEHiL?=
 =?us-ascii?Q?2Rp8ZPD7dnb1D6cdnTR+WgXRa8Ld5bsWAyU6LBeXZG8O7c2olLn8EOcX8GFF?=
 =?us-ascii?Q?iWpDcuI60PxO+XdokV12P+CZAohfEtOYsR2kf54AMvZOU4RLWkSvsoP9hicF?=
 =?us-ascii?Q?qd6nDM10334CDXfg1yp6jMGRVcgoWrVKzSuZXjyaMuOWbgB3p8bKjwfyJxzI?=
 =?us-ascii?Q?qo4B8cxlHpIoN/8JEaAeA0L8iGhM+1SVgczpuIBD5agnwhr0I78hB2Ppf0rx?=
 =?us-ascii?Q?3Rg+JBiaiDIrR41DBi9l/aKZhsL/pgLNiLDNxAZvfTVjj0YcWe+YhTvUfOOC?=
 =?us-ascii?Q?hvNCi7YYOePEgbRMSBncz8Vhi6mTEZhq6KIeB1/uTm7DLuCUnRPqYuuFFvNO?=
 =?us-ascii?Q?3Nt4lXx0XBZu5K1qRb7Mmm0VRDjtkQlXodMSqkvQSLvK23eUOyPn+gCF5BGl?=
 =?us-ascii?Q?Ln5mUFVSFHhdGn7Ny5yGgi6tk4urJNMMMkymuG6BHwlUu5xcG0PJUjjL8RAJ?=
 =?us-ascii?Q?OOaIX86vmI/pHcXsxXFWy55FR2jvHAsKStgkwFI7auB90YJfQ/N/Fs2c70Up?=
 =?us-ascii?Q?vI+wgewP3yC2Mnds+Gkjnm+T6VoIi2+7/V7YDk2dsprwSZGY9SHvjucM4aVp?=
 =?us-ascii?Q?ge49Cf98cgCrvCRYLlDaBlADSbTiKBNKD4pbp5mRVrRnXhQYYpp2YF4/kjWe?=
 =?us-ascii?Q?EUq0pinW9851D5iO6vS5hGB2KKnLeCqraPc3eEJ1MYiG620JDzaZ/+nt7Cry?=
 =?us-ascii?Q?jYX47e5VN3Jp+lbTQXiEx0SVXbsOpei35Wqc6CqB3oKharXjk+E5+5Ud99wp?=
 =?us-ascii?Q?izQMqOqe1hz4Gxd+XNgD7ERpfc+KHxQsLknVf/tQ6eZYa3nzq+ffqk1ZlVVj?=
 =?us-ascii?Q?kLSSFjz2uw=3D=3D?=
X-Exchange-RoutingPolicyChecked: JB8AvAE8oWFAYjwhNqHi2+BBcpML+bfnauYzgWYexn8Xa3nW8XA3yZwm5KCHSnMD163kbobr38lVHwl+i6aoYhL00FtSXQLSe4RMwekBWjrSP3/sBKvJe+IoqixOYHGjvAzcOOdH3iIyv0rq8baLlf3VrhjE5pZe/JOS+ibquH+2oCdPA+3d3cOkg41peb2H46Sma1Ptue0UIC/HoPH/objCmmBVCoOrtzq5ZkI9CfRMbW3Pe/wN2UmawoO2MEQHUW5aHOQkGDrRsjtSF1sm2JYibTtwQaq6CMMxqNzLPKduE8LH8OHaaZ4sF8vS3cTbBeLihUKL04C3QBFbtoe2iw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 00213801-ebbc-4cb5-0ced-08df56f820d8
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:59:41.5647 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v4AAUGQE9BQ8nhMlwGqp0lidgwdK3lbydtGIS8UEG/8ZlgH+I6bNRIJBMp3zmUv7EWAczHEgxStnWpZHRu09Hw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6211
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The i915 request watchdog (20 s default) has two problems that break
long Vulkan compute, e.g. llama.cpp on DG2, ADL and MTL:

1. A cancelled request records no reset. ANV returns VK_SUCCESS and
   apps silently get wrong results.
2. Time spent queued counts. Short requests queued behind others get
   cancelled, while xe only counts time spent running.

Patch 1 reports the cancel as a context reset, so ANV returns
VK_ERROR_DEVICE_LOST. It's the stable fix.

Patches 2-3 stop counting queued time. A single request running past
the timeout is still cancelled, now with an error.

Why not exactly like xe: xe counts the context's own runtime, using a
marker written into the context image on every restore. That is a
bigger change to every context than this needs. Here, time preempted
by other clients still counts, so it is never stricter than today.

Testing on DG2 (Arc A370M, GuC), GPU capped at 900 MHz, same kernel,
only i915.ko swapped. llama.cpp GLM-OCR on a full page, 3 runs each:
- no patches: garbage output, exit 0, watchdog cancels in dmesg
- patch 1 only: ErrorDeviceLost
- all patches: correct text, no cancels
- xe (job timeout 10 s): correct text, byte-identical to i915

A synthetic Vulkan test gives the same results. Short jobs are
unaffected and IGT BAT is identical. Not tested: execlists and
virtual engines.

Tool use: the analysis, the patches and this letter were written
with Claude Code (Claude Opus 5.5) and reviewed by me.

Link: https://gitlab.freedesktop.org/mesa/mesa/-/work_items/16166
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

Rodrigo Vivi (3):
  drm/i915/gt: Report request watchdog cancellation as a context reset
  drm/i915/gt: Record request start time in the initial breadcrumb
  drm/i915: Don't count queued time in the request watchdog

 drivers/gpu/drm/i915/gt/gen8_engine_cs.c    | 14 +++++-
 drivers/gpu/drm/i915/gt/intel_gt_requests.c | 15 +++++++
 drivers/gpu/drm/i915/gt/intel_reset.c       | 18 +++++++-
 drivers/gpu/drm/i915/gt/intel_reset.h       |  1 +
 drivers/gpu/drm/i915/i915_request.c         | 50 +++++++++++++++++++++
 drivers/gpu/drm/i915/i915_request.h         |  1 +
 6 files changed, 96 insertions(+), 3 deletions(-)


base-commit: e83cb74fcf79862fb1034af8c6584ad407f01ed4
-- 
2.56.0

