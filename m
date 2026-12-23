Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6AE0606A334
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=de29elh1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E41CD10EAF2;
	Wed, 23 Dec 2026 02:07:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B6BC10E4EE;
 Wed, 23 Dec 2026 02:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797991655; x=1829527655;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=l5F8n8SiMZRdkhrFxoipfWmiyXTQF3bka9wn3bPDbp0=;
 b=de29elh1JdRV0vdlfZbKUFKRDJ+/EPHFCxnEuu6Ki6PPqbv0RPgyHiOE
 4KznAl6gMBb4vxRR6dOJsHK/MMfLu0iZVOnvb0zax/0nlhQfQJpk7l2zo
 xcb7R6JXPanKoW46hFkDFAJ+1R7zBbCSTMmiGSw4mPc+eZxCF2hAHz2eo
 /r6iMq7xOriKDfgkPY/fDTq/kydQMQDymlhHMuI65KkYL8lACmfv/digT
 sbUAL7ER+P1ba4RVUFxtzMpac9IaiKTjjciLDQflDEdVgc9o23S3EnW/U
 fROJijLr70uEAC9pA/wnWj8R9IcuzHpKIbXlnXHMA5wo20pFb1UhoenAP A==;
X-CSE-ConnectionGUID: 7VpzCdy4SYuPWKO0392LGA==
X-CSE-MsgGUID: dlgcx8wMRcuFCTwv2Qjw1w==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7022515"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7022515"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 18:07:34 -0800
X-CSE-ConnectionGUID: 17QWIxtNR3q9VTvFBV7EQQ==
X-CSE-MsgGUID: 3rri3VtaSe+38zHwe0/Vkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19890580"
Received: from emr-371.sh.intel.com ([10.112.106.129])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 18:07:31 -0800
From: Baoli Zhang <baoli.zhang@linux.intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 matthew.brost@intel.com, thomas.hellstrom@linux.intel.com,
 rodrigo.vivi@intel.com, airlied@gmail.com, simona@ffwll.ch,
 arvind.yadav@intel.com, himal.prasad.ghimiray@intel.com,
 Baoli Zhang <baoli.zhang@linux.intel.com>
Subject: [PATCH v2 0/2] drm/xe: Fix binding a DONTNEED VMA whose BO has no
 pages
Date: Wed, 23 Dec 2026 10:07:22 +0800
Message-ID: <20261223020724.3967107-1-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When part of a DONTNEED VMA is unbound after the shrinker moved its BO
to system memory, the remaining prev and next VMAs are bound without
validating the BO, and that BO has no sg table.

Patch 1 fixes the resulting NULL sg table dereference in
xe_pt_stage_bind(), with the helper Matt suggested: a BO in XE_PL_SYSTEM
is bound like a purged one. Patch 2 fixes a page fault loop on
fault-mode VMs that shows up once patch 1 is in: the remnants were
marked valid even though they have no pages.

The IGT is "tests/intel/xe_madvise: Add tests for partial unbind of a
DONTNEED VMA", reviewed by Matt:
https://lore.kernel.org/all/20261218063317.109394-1-baoli.zhang@linux.intel.com/

Tested on NVL-H (8086:d742) with drm-xe-next 98209c0af1b6, KASAN and
swap enabled:

                                   drm-xe-next  + patch 1   + patch 1-2
  partial-unbind-dontneed-rebind          pass                     pass
  ...-rebind-scratch                      pass                     pass
  ...-shrunk                              oops                     pass
  ...-shrunk-mixed                        oops                     pass
  ...-shrunk-scratch                      oops                     pass
  fault-mode VM, unbind the middle        oops   exec stalls       pass
  of the VMA, then WILLNEED and a
  GPU write to both remnants

- oops: the WARNING at xe_res_cursor.h:219 in xe_pt_stage_bind(),
  followed by a KASAN null-ptr-deref.
- exec stalls: the GPU keeps faulting on the remnants, about 290k VMA
  page faults in 5 seconds.
- With both patches, the five IGT subtests passed 20 rounds in a row,
  all of xe_madvise passed (13 pass, 3 skip; the atomic-* tests need
  VRAM), and there was nothing in dmesg.
- The fault-mode case is a standalone test program, not in IGT.
- Not tested: a scratch fault-mode VM. NVL can't create one; only LNL,
  BMG and PTL set needs_scratch.
- Both patches build with allmodconfig and W=1, each on its own.

Changes in v2:
- Patch 1: instead of clearing the PTEs of any VMA that isn't WILLNEED,
  bind a BO in XE_PL_SYSTEM like a purged one, through a new
  xe_bo_is_no_dma() helper (Matt). It is also used in
  xelp_pte_encode_vma(), so a scratch VM gets scratch PTEs rather than
  PRESENT PTEs to address 0.
- Patch 2 is new. v1 cleared the PTEs of the remnants but left them
  marked valid, so on a fault-mode VM they were never faulted in (found
  by Sashiko).
- Rebased on drm-xe-next.

v1: https://lore.kernel.org/all/20261217013224.2207406-1-baoli.zhang@linux.intel.com/

Baoli Zhang (2):
  drm/xe: Fix NULL sg table dereference when binding a DONTNEED VMA
  drm/xe: Leave a remap remnant without pages invalidated on a
    fault-mode VM

 drivers/gpu/drm/xe/xe_bo.h | 17 +++++++++++++++++
 drivers/gpu/drm/xe/xe_pt.c | 39 ++++++++++++++++++++++++++------------
 drivers/gpu/drm/xe/xe_vm.c |  5 +++--
 3 files changed, 47 insertions(+), 14 deletions(-)


base-commit: 98209c0af1b6728dbf0f9092b0c970016ad9faaf
-- 
2.43.0

