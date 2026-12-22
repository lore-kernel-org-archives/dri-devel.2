Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 155C2606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 06:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UlDiSgQS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A65310E413;
	Tue, 22 Dec 2026 06:10:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5364510E30A;
 Tue, 22 Dec 2026 06:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797919794; x=1829455794;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=8crAWSs3UIsFDV/4QovUhZboAocEQBo64GAisJ/1o2U=;
 b=UlDiSgQSDJjiMwJVaZAB8X0/WLcPr4PCZyWOP7bQ54GiOcqWkQ6Zno5z
 prumx8BM8uCCSMh2NavOSwCciP5K8JY+4kpO7nVABhc4q3c59HnBdPOyN
 U2SlP+b6/jE48kK/eXgOD6eHJOcrPIswh2voc5krOvSrV1g97MkxtzSMX
 Iob6zIRS0RV89MI22Q5xrWFhDtyKaPkmvphY2yaF2oUlVc1wpbJMYtwX0
 NUGyJt650/0oBFgx52fdNOxRI8TlwfASO2VTTQMkjdLGk5Oqs0YupBajr
 Jq3zaVc0W7z+TLWt9/vLDROAlnkAiyqjtKf5y0fQqClpuW6uyfZB2CsQ3 Q==;
X-CSE-ConnectionGUID: z959DPxtThuwvYSVgfyV8Q==
X-CSE-MsgGUID: iQ7Hr520RVuG11gslRJ7gg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6905825"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6905825"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:09:53 -0800
X-CSE-ConnectionGUID: CkDx+Q9dQLqwsdh8g0JqYQ==
X-CSE-MsgGUID: po7O2oeGR2KeaSRGhXNc3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="15598956"
Received: from aalteres-desk1.fm.intel.com ([10.121.64.173])
 by fmviesa002.fm.intel.com with ESMTP; 21 Dec 2026 22:09:52 -0800
From: Alan Previn <alan.previn.teres.alexis@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Alan Previn <alan.previn.teres.alexis@intel.com>,
 dri-devel@lists.freedesktop.org, Matt Roper <matthew.d.roper@intel.com>,
 Michal Mrozek <michal.mrozek@intel.com>
Subject: [PATCH 1/1] drm/xe/engine: Use WB MOCS-index on reads for
 UMD-accessible COPY engines
Date: Mon, 21 Dec 2026 22:09:49 -0800
Message-ID: <20261222060951.380911-1-alan.previn.teres.alexis@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In compute workloads, it's common that UMDs use the COPY engines to
wait for semaphores on work happening on the compute engine.
However when the in-order counter being waited on is in device memory
and the idle ULLS ring has SEMA_WAIT_POLL == 0, the COPY engine
sends new uncached reads very frequently. When the MOCS mode for
this transaction is uncached for device memory reads, it comes
a high latency cost. A cost that can be avoided specifically for
discrete GPU devices.

Change the default read MOCS-entry-index to WB (just like compute)
for discreate devices starting with CRI onwards.

In baseline code, reserved engines are not yet known when setting
up CMD_CCTL MOCS-entry-index, so refactor xe_hw_engines_init_early()
to call hw_engine_setup_logical_and_paging_mapping() instead.

Signed-off-by: Alan Previn <alan.previn.teres.alexis@intel.com>
---
 drivers/gpu/drm/xe/xe_hw_engine.c | 40 ++++++++++++++++++++++++-------
 1 file changed, 32 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
index 959661ecb1a2..6d1a77d63d75 100644
--- a/drivers/gpu/drm/xe/xe_hw_engine.c
+++ b/drivers/gpu/drm/xe/xe_hw_engine.c
@@ -413,9 +413,21 @@ static u32 ring_cmd_cctl_val(struct xe_gt *gt, struct xe_hw_engine *hwe)
 	struct xe_device *xe = gt_to_xe(gt);
 	u8 mocs_read_idx = gt->mocs.uc_index;
 
-	if (hwe->class == XE_ENGINE_CLASS_COMPUTE && IS_DGFX(xe) &&
-	    (GRAPHICS_VER(xe) >= 20 || xe->info.platform == XE_PVC))
-		mocs_read_idx = gt->mocs.wb_index;
+	if (IS_DGFX(xe)) {
+		if (hwe->class == XE_ENGINE_CLASS_COMPUTE &&
+		    (GRAPHICS_VER(xe) >= 20 || xe->info.platform == XE_PVC))
+			mocs_read_idx = gt->mocs.wb_index;
+
+		/*
+		 * For CRI copy engines, apply the same MOCS entry, but only on
+		 * the engine instances not reserved for kernel paging, i.e. the
+		 * ones accessible by UMDs.
+		 */
+		if (hwe->class == XE_ENGINE_CLASS_COPY &&
+		    xe->info.platform >= XE_CRESCENTISLAND &&
+		    !xe_gt_is_usm_hwe(gt, hwe))
+			mocs_read_idx = gt->mocs.wb_index;
+	}
 
 	return REG_FIELD_PREP(CMD_CCTL_WRITE_OVERRIDE_MASK, gt->mocs.uc_index) |
 		REG_FIELD_PREP(CMD_CCTL_READ_OVERRIDE_MASK, mocs_read_idx);
@@ -591,7 +603,14 @@ static void hw_engine_init_early(struct xe_gt *gt, struct xe_hw_engine *hwe,
 		/* Record default props */
 		hwe->eclass->defaults = hwe->eclass->sched_props;
 	}
+}
 
+/*
+ * Must run after hw_engine_setup_logical_and_paging_mapping(), as the default
+ * state can depend on the logical instance and the paging engine mask.
+ */
+static void hw_engine_init_sr(struct xe_gt *gt, struct xe_hw_engine *hwe)
+{
 	xe_reg_sr_init(&hwe->reg_sr, hwe->name, gt_to_xe(gt));
 	xe_tuning_process_engine(hwe);
 	xe_wa_process_engine(hwe);
@@ -1024,7 +1043,9 @@ static void check_sw_disable(struct xe_gt *gt)
 
 int xe_hw_engines_init_early(struct xe_gt *gt)
 {
-	int i;
+	struct xe_hw_engine *hwe;
+	enum xe_hw_engine_id id;
+	int err, i;
 
 	read_media_fuses(gt);
 	read_copy_fuses(gt);
@@ -1038,6 +1059,13 @@ int xe_hw_engines_init_early(struct xe_gt *gt)
 	for (i = 0; i < ARRAY_SIZE(gt->hw_engines); i++)
 		hw_engine_init_early(gt, &gt->hw_engines[i], i);
 
+	err = hw_engine_setup_logical_and_paging_mapping(gt);
+	if (err)
+		return err;
+
+	for_each_hw_engine(hwe, gt, id)
+		hw_engine_init_sr(gt, hwe);
+
 	return 0;
 }
 
@@ -1053,10 +1081,6 @@ int xe_hw_engines_init(struct xe_gt *gt)
 			return err;
 	}
 
-	err = hw_engine_setup_logical_and_paging_mapping(gt);
-	if (err)
-		return err;
-
 	err = xe_hw_engine_setup_groups(gt);
 	if (err)
 		return err;

base-commit: 5225e9c039454a90a54581bbf9964542b4e8423a
-- 
2.43.0

