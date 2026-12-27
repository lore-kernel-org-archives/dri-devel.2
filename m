Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886F0606A31F
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 16:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=jhvc.com header.i=@jhvc.com header.a=rsa-sha256 header.s=key1 header.b=qVHFWASb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE99D10E9D0;
	Sun, 27 Dec 2026 16:32:28 +0000 (UTC)
Received: from io.pong.be (io.pong.be [5.161.177.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF5A910E9D2;
 Sun, 27 Dec 2026 16:32:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=jhvc.com;
 s=key1; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:
 To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=XswBXSceM41+czBKN0tpsMWtkjGrV56bEyVm90ezPzE=; b=qVHFWASbQMsxMRCGB79Njy37SZ
 ztyrKnjmGRE/kW4AIWGDkhCCEmKI8M1hmYwxWE6dX0st0R1zLrxx9ieb6+GqTfDyvlEmJu6C7DAuO
 EYWnag6BoBUvEWkizh53iQyGONCP/j8Lxxfgd+ZCW8b7L74f/5pASiB6Khr6UW5tLRDQv1f6ZP7Qw
 K9NO6fzkkGcWeJW2+98XxnVd/EZX5xZCjxzFJFEW5U0wh0N2UFkZcxq7e84gOoUkxHs4M3p6zN55z
 a0Qz7j0soPRhGaA7Htmgg4kFWOCG4g9YXtVYyHOCbMcIvNER+hSPhmBu8U2LmVUA2UmaGXnOd5ghW
 mfDPvQAQ==;
Received: (helo=countzero) by io.pong.be with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.98.2) (envelope-from <ward@jhvc.com>)
 id 1xhrAS-0000000740c-3KHo; Sun, 27 Dec 2026 16:32:20 +0000
From: Ward Vandewege <ward@jhvc.com>
To: intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, daniele.ceraolospurio@intel.com,
 julia.filipchuk@intel.com, matthew.brost@intel.com,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 Ward Vandewege <ward@jhvc.com>
Subject: [PATCH v4] drm/xe/gsc: reload GSC FW after S3 when proxy init failed
Date: Sun, 27 Dec 2026 11:32:17 -0500
Message-ID: <20261227163217.7624-1-ward@jhvc.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-kernel: by mail.pong.be: No match
X-Clacks-Overhead: GNU Terry Pratchett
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Meteor Lake, media GT1 requires GSC firmware to be loaded in hardware
for MC6 (gt-c6) entry. When GSC proxy initialization fails on boot (e.g.,
missing mei_gsc_proxy, unbound MEI, passthrough, or firmware-disabled
Intel ME), gsc_work() marks &gsc->fw as XE_UC_FIRMWARE_LOAD_FAIL.

Unlike lighter GT resets or D3hot, ACPI S3 (deep) powers down the media
tile on iGPUs and resets GSC hardware (HECI1 FWSTS1 returns to 0). On
resume, xe_gsc_load_start() currently returns early on
xe_uc_fw_is_in_error_state(&gsc->fw), leaving media GT1 pinned in gt-c0
(0% gt-c6) and preventing CPU package C-states deeper than PC2.

Track proxy initialization failure separately in gsc->proxy.init_failed.
When gsc->fw is in error solely due to a prior proxy failure and HECI1
FWSTS1 reports that the GSC hardware is back in reset, sanitize &gsc->fw
back to XE_UC_FIRMWARE_LOADABLE in xe_gsc_load_start() so GSC firmware
is reloaded without re-attempting proxy initialization, then restore
XE_UC_FIRMWARE_LOAD_FAIL by returning -ENODEV from gsc_upload_and_init().
Update the stale comment in xe_gsc_load_start() accordingly.

Flush the GSC worker in xe_gsc_stop_prepare() via
xe_gsc_wait_for_worker_completion() instead of polling
HECI1_FWSTS1_PROXY_STATE_NORMAL (removing the now-unused
xe_gsc_wait_for_proxy_init_done()), which avoids stalling on proxy init
when proxy failed and serializes gsc_work() against GT resets. Add
xe_gsc_is_in_error() and use it in xe_pxp_get_readiness_status() so PXP
keeps returning -EIO during the reload window, clear
gsc->proxy.init_failed on a subsequent gsc_upload() failure so upload
failures are not retried repeatedly, and reset it in xe_gsc_reinit().

Fixes: 2160f6f6e3cf ("drm/xe/gsc: Do not attempt to load the GSC multiple times")
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9965
Signed-off-by: Ward Vandewege <ward@jhvc.com>
---
v4:
- Sanitize &gsc->fw back to XE_UC_FIRMWARE_LOADABLE on proxy-failed S3
  reload instead of keeping it in LOAD_FAIL, drop reload_in_progress,
  reload_done, xe_gsc_reload_in_progress(), and the xe_gt.c / gsc_work()
  changes (Daniele).
- Add xe_gsc_is_in_error() and use it in xe_pxp_get_readiness_status()
  so PXP keeps returning -EIO during the reload window (Daniele).
- Replace the wait in xe_gsc_stop_prepare() with
  xe_gsc_wait_for_worker_completion() and drop the now-unused
  xe_gsc_wait_for_proxy_init_done() (Daniele).
- Drop the unnecessary gsc->lock spinlock around gsc->proxy.init_failed
  and add a comment explaining why it is cleared on gsc_upload() failure
  (Daniele).

v3:
- Clear gsc->proxy.init_failed on gsc_upload() failure (and return -ENODEV
  on -EEXIST when proxy failed), and reset it in xe_gsc_reinit()
  (Sashiko).

v2:
- Drop xe_gsc_proxy_component_bound() and never re-attempt proxy init
  after a prior proxy init failure (Daniele).
- Drop redundant gsc->proxy.init_failed = false reset (Daniele).

Tested v4 on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles: GT1
gt-c6 ~100% and CPU PC8 ~71% after both resumes, with clean HuC
re-authentication and GSC reload without proxy.

Note: My address is not yet on the CI allowlist, so Patchwork will not
auto-trigger CI; a manual retest from a Patchwork project owner would be
appreciated once v4 looks good.

Note: An AI coding assistant was used to assist with source analysis and
drafting; all drm-tip builds, S3 cycles, and hardware measurements were
run and verified on physical hardware by the author.

 drivers/gpu/drm/xe/xe_gsc.c       | 70 +++++++++++++++++++++----------
 drivers/gpu/drm/xe/xe_gsc.h       |  1 +
 drivers/gpu/drm/xe/xe_gsc_proxy.c | 11 -----
 drivers/gpu/drm/xe/xe_gsc_proxy.h |  1 -
 drivers/gpu/drm/xe/xe_gsc_types.h |  2 +
 drivers/gpu/drm/xe/xe_pxp.c       |  5 ++-
 6 files changed, 55 insertions(+), 35 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
index 8edb8cee3cbd..00cbda60e0ae 100644
--- a/drivers/gpu/drm/xe/xe_gsc.c
+++ b/drivers/gpu/drm/xe/xe_gsc.c
@@ -187,6 +187,14 @@ static int gsc_fw_is_loaded(struct xe_gt *gt)
 			      HECI1_FWSTS1_INIT_COMPLETE;
 }
 
+static bool gsc_fw_is_in_reset(struct xe_gt *gt)
+{
+	u32 fwsts1 = xe_mmio_read32(&gt->mmio, HECI_FWSTS1(MTL_GSC_HECI1_BASE));
+
+	return REG_FIELD_GET(HECI1_FWSTS1_CURRENT_STATE, fwsts1) ==
+	       HECI1_FWSTS1_CURRENT_STATE_RESET;
+}
+
 static int gsc_fw_wait(struct xe_gt *gt)
 {
 	/*
@@ -285,8 +293,17 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
 	if (tile->primary_gt && XE_GT_WA(tile->primary_gt, 14018094691))
 		xe_force_wake_put(gt_to_fw(tile->primary_gt), fw_ref);
 
-	if (ret)
+	if (ret) {
+		if (ret == -EEXIST)
+			return gsc->proxy.init_failed ? -ENODEV : -EEXIST;
+
+		/*
+		 * Clear proxy.init_failed on an upload failure so the error is not
+		 * misclassified as proxy-only and retried on subsequent resumes.
+		 */
+		gsc->proxy.init_failed = false;
 		return ret;
+	}
 
 	xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_TRANSFERRED);
 
@@ -299,9 +316,17 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
 	if (xe_huc_is_authenticated(&gt->uc.huc, XE_HUC_AUTH_VIA_GUC))
 		xe_huc_auth(&gt->uc.huc, XE_HUC_AUTH_VIA_GSC);
 
+	if (gsc->proxy.init_failed) {
+		xe_gt_info(gt,
+			   "GSC FW reloaded without proxy (previous proxy init failed)\n");
+		return -ENODEV;
+	}
+
 	ret = xe_gsc_proxy_start(gsc);
-	if (ret)
+	if (ret) {
+		gsc->proxy.init_failed = true;
 		return ret;
+	}
 
 	xe_gt_dbg(gt, "GSC proxy init completed\n");
 
@@ -509,6 +534,11 @@ int xe_gsc_init_post_hwconfig(struct xe_gsc *gsc)
 	return err;
 }
 
+bool xe_gsc_is_in_error(struct xe_gsc *gsc)
+{
+	return xe_uc_fw_is_in_error_state(&gsc->fw) || gsc->proxy.init_failed;
+}
+
 void xe_gsc_load_start(struct xe_gsc *gsc)
 {
 	struct xe_gt *gt = gsc_to_gt(gsc);
@@ -518,15 +548,19 @@ void xe_gsc_load_start(struct xe_gsc *gsc)
 		return;
 
 	/*
-	 * The GSC HW is only reset by driver FLR or D3cold entry. We don't
-	 * support the former at runtime, while the latter is only supported on
-	 * DGFX, for which we don't support GSC. Therefore, if GSC failed to
-	 * load previously there is no need to try again because the HW is
-	 * stuck in the error state.
+	 * On iGPUs, the GSC HW survives GT resets and D3hot, and at runtime is
+	 * only reset by driver FLR or ACPI S3 (D3cold is only supported on DGFX,
+	 * for which we don't support GSC). If GSC failed to load previously,
+	 * only retry when it failed solely at proxy init and the HW is back in
+	 * reset (e.g., after S3 resume) so media GT can re-enter MC6.
 	 */
 	xe_assert(xe, !IS_DGFX(xe));
-	if (xe_uc_fw_is_in_error_state(&gsc->fw))
-		return;
+	if (xe_uc_fw_is_in_error_state(&gsc->fw)) {
+		if (!gsc->proxy.init_failed || !gsc_fw_is_in_reset(gt))
+			return;
+
+		xe_uc_fw_sanitize(&gsc->fw);
+	}
 
 	/* GSC FW survives GT reset and D3Hot */
 	if (gsc_fw_is_loaded(gt)) {
@@ -561,29 +595,23 @@ int xe_gsc_reinit(struct xe_gsc *gsc)
 	if (!xe_uc_fw_is_loadable(&gsc->fw))
 		return 0;
 
+	gsc->proxy.init_failed = false;
+
 	return xe_uc_fw_reinit(&gsc->fw);
 }
 
 void xe_gsc_stop_prepare(struct xe_gsc *gsc)
 {
-	struct xe_gt *gt = gsc_to_gt(gsc);
-	int ret;
-
-	if (!xe_uc_fw_is_loadable(&gsc->fw) || xe_uc_fw_is_in_error_state(&gsc->fw))
+	if (!xe_uc_fw_is_loadable(&gsc->fw))
 		return;
 
-	xe_force_wake_assert_held(gt_to_fw(gt), XE_FW_GSC);
-
 	/*
 	 * If the GSC FW load or the proxy init are interrupted, the only way
 	 * to recover it is to do an FLR and reload the GSC from scratch.
-	 * Therefore, let's wait for the init to complete before stopping
-	 * operations. The proxy init is the last step, so we can just wait on
-	 * that
+	 * Flush the GSC worker so any in-flight load, proxy init, or post-S3
+	 * reload without proxy completes before stopping operations.
 	 */
-	ret = xe_gsc_wait_for_proxy_init_done(gsc);
-	if (ret)
-		xe_gt_err(gt, "failed to wait for GSC init completion before uc stop\n");
+	xe_gsc_wait_for_worker_completion(gsc);
 }
 
 /*
diff --git a/drivers/gpu/drm/xe/xe_gsc.h b/drivers/gpu/drm/xe/xe_gsc.h
index ce390bffb163..31f6f9db4f8e 100644
--- a/drivers/gpu/drm/xe/xe_gsc.h
+++ b/drivers/gpu/drm/xe/xe_gsc.h
@@ -17,6 +17,7 @@ int xe_gsc_init(struct xe_gsc *gsc);
 int xe_gsc_init_post_hwconfig(struct xe_gsc *gsc);
 int xe_gsc_reinit(struct xe_gsc *gsc);
 void xe_gsc_wait_for_worker_completion(struct xe_gsc *gsc);
+bool xe_gsc_is_in_error(struct xe_gsc *gsc);
 void xe_gsc_stop_prepare(struct xe_gsc *gsc);
 void xe_gsc_load_start(struct xe_gsc *gsc);
 void xe_gsc_hwe_irq_handler(struct xe_hw_engine *hwe, u16 intr_vec);
diff --git a/drivers/gpu/drm/xe/xe_gsc_proxy.c b/drivers/gpu/drm/xe/xe_gsc_proxy.c
index 707db650a2ae..4ed0e662f7bd 100644
--- a/drivers/gpu/drm/xe/xe_gsc_proxy.c
+++ b/drivers/gpu/drm/xe/xe_gsc_proxy.c
@@ -72,17 +72,6 @@ bool xe_gsc_proxy_init_done(struct xe_gsc *gsc)
 	       HECI1_FWSTS1_PROXY_STATE_NORMAL;
 }
 
-int xe_gsc_wait_for_proxy_init_done(struct xe_gsc *gsc)
-{
-	struct xe_gt *gt = gsc_to_gt(gsc);
-
-	/* Proxy init can take up to 500ms, so wait double that for safety */
-	return xe_mmio_wait32(&gt->mmio, HECI_FWSTS1(MTL_GSC_HECI1_BASE),
-			      HECI1_FWSTS1_CURRENT_STATE,
-			      HECI1_FWSTS1_PROXY_STATE_NORMAL,
-			      USEC_PER_SEC, NULL, false);
-}
-
 static void __gsc_proxy_irq_rmw(struct xe_gsc *gsc, u32 clr, u32 set)
 {
 	struct xe_gt *gt = gsc_to_gt(gsc);
diff --git a/drivers/gpu/drm/xe/xe_gsc_proxy.h b/drivers/gpu/drm/xe/xe_gsc_proxy.h
index 765602221dbc..fdef56995cd4 100644
--- a/drivers/gpu/drm/xe/xe_gsc_proxy.h
+++ b/drivers/gpu/drm/xe/xe_gsc_proxy.h
@@ -12,7 +12,6 @@ struct xe_gsc;
 
 int xe_gsc_proxy_init(struct xe_gsc *gsc);
 bool xe_gsc_proxy_init_done(struct xe_gsc *gsc);
-int xe_gsc_wait_for_proxy_init_done(struct xe_gsc *gsc);
 int xe_gsc_proxy_start(struct xe_gsc *gsc);
 
 int xe_gsc_proxy_request_handler(struct xe_gsc *gsc);
diff --git a/drivers/gpu/drm/xe/xe_gsc_types.h b/drivers/gpu/drm/xe/xe_gsc_types.h
index 5aaa2a75861f..8cde8ad17712 100644
--- a/drivers/gpu/drm/xe/xe_gsc_types.h
+++ b/drivers/gpu/drm/xe/xe_gsc_types.h
@@ -60,6 +60,8 @@ struct xe_gsc {
 		bool component_added;
 		/** @proxy.started: whether the proxy has been started */
 		bool started;
+		/** @proxy.init_failed: whether proxy init previously failed */
+		bool init_failed;
 		/** @proxy.bo: object to store message to and from the GSC */
 		struct xe_bo *bo;
 		/** @proxy.to_gsc: map of the memory used to send messages to the GSC */
diff --git a/drivers/gpu/drm/xe/xe_pxp.c b/drivers/gpu/drm/xe/xe_pxp.c
index 2f3632ac201a..5fbd6a741b7c 100644
--- a/drivers/gpu/drm/xe/xe_pxp.c
+++ b/drivers/gpu/drm/xe/xe_pxp.c
@@ -19,6 +19,7 @@
 #include "xe_force_wake.h"
 #include "xe_guc_exec_queue_types.h"
 #include "xe_guc_submit.h"
+#include "xe_gsc.h"
 #include "xe_gsc_proxy.h"
 #include "xe_gt_types.h"
 #include "xe_huc.h"
@@ -107,8 +108,8 @@ int xe_pxp_get_readiness_status(struct xe_pxp *pxp)
 	if (!xe_pxp_is_enabled(pxp))
 		return -ENODEV;
 
-	/* If the GSC FW is in an error state, PXP will never work */
-	if (xe_uc_fw_status_to_error(pxp->gt->uc.gsc.fw.status))
+	/* If the GSC FW or proxy init failed, PXP will never work */
+	if (xe_gsc_is_in_error(&pxp->gt->uc.gsc))
 		return -EIO;
 
 	/* Same for HuC FW, but only if the kernel owns HuC-loading (i.e. pre-NVL) */
-- 
2.47.3

