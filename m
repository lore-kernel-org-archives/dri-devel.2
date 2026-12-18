Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A730F606A32C
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 03:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=jhvc.com header.i=@jhvc.com header.a=rsa-sha256 header.s=key1 header.b=NAMhcHG8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1727E10E10E;
	Fri, 18 Dec 2026 03:56:55 +0000 (UTC)
Received: from io.pong.be (io.pong.be [5.161.177.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35D9410E2C6;
 Fri, 18 Dec 2026 03:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=jhvc.com;
 s=key1; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:
 To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=Pe5Z5U0OGibb5z+KEiWTBvThHUIA1zMX64ND8IudtB4=; b=NAMhcHG8mm/R9Zl8Igib8naZW9
 EJihewVeRAYNfOtAkUO6Hz9YdsfFLq6j5TB70slgIcLhj2GtGVupZiLYbE1ZProSVn0/rXmeOu/9x
 v+9jMLRVm/QCtka/DTAKGLUStqht0kjyOXDNmklo4BBnW34fw3rje2dFl6hjCvaM54W95lBD/5wzw
 u2lGPHE5CMJ8HUOQGouX1gHbHm0cGsH6PuJt/N9QpUEt75X5S0+Gcdnpdh80DpnEsmAGuiSCUR6eh
 RJFnSEXGmq8ZTAT/7vwGO1uEOkMqLg8+UP+T6lTrG0PY0zZ3Qt0mKplMe5/JrsZolOpqyCcYCx/B3
 LpjdjDTQ==;
Received: (helo=countzero) by io.pong.be with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.98.2) (envelope-from <ward@jhvc.com>)
 id 1xeP5L-00000000loF-0lll; Fri, 18 Dec 2026 03:56:47 +0000
From: Ward Vandewege <ward@jhvc.com>
To: intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, daniele.ceraolospurio@intel.com,
 julia.filipchuk@intel.com, matthew.brost@intel.com,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 Ward Vandewege <ward@jhvc.com>
Subject: [PATCH v3] drm/xe/gsc: reload GSC FW after S3 when proxy init failed
Date: Thu, 17 Dec 2026 22:56:31 -0500
Message-ID: <20261218035631.6263-1-ward@jhvc.com>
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

Track proxy initialization failure separately in gsc->proxy.init_failed
(protected by gsc->lock). When gsc->fw is in error solely due to a
prior proxy failure and HECI1 FWSTS1 reports that the GSC hardware is
back in reset, allow xe_gsc_load_start() to reload GSC firmware while
skipping proxy initialization on subsequent reloads and updating the
stale comment in xe_gsc_load_start().

Keep &gsc->fw in XE_UC_FIRMWARE_LOAD_FAIL across proxy-failed reloads so
PXP readiness queries continue returning -EIO and concurrent GT resets
cannot overwrite the error state, track in-flight reloads with
gsc->proxy.reload_in_progress / reload_done so xe_gsc_stop_prepare()
and xe_gt_sanitize_freq() wait or defer appropriately, and clear
gsc->proxy.init_failed if a subsequent gsc_upload() fails.

Fixes: 2160f6f6e3cf ("drm/xe/gsc: Do not attempt to load the GSC multiple times")
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9965
Signed-off-by: Ward Vandewege <ward@jhvc.com>
---
v3:
- Keep &gsc->fw in XE_UC_FIRMWARE_LOAD_FAIL during proxy-failed post-S3
  reloads (returning early from the error-state branch in
  xe_gsc_load_start()) so PXP readiness queries continue returning -EIO
  and concurrent GT resets cannot overwrite LOAD_FAIL (Sashiko).
- Track in-flight proxy-failed reloads with gsc->proxy.reload_in_progress
  and reload_done under gsc->lock so xe_gsc_stop_prepare() waits cleanly
  and xe_gt_sanitize_freq() does not lift WA_22019338487 prematurely
  (Sashiko).
- Clear gsc->proxy.init_failed on gsc_upload() failure (and return -ENODEV
  on -EEXIST when proxy failed), and reset proxy reload state in
  xe_gsc_reinit() (Sashiko).
- Avoid redundant unlocked XE_UC_FIRMWARE_LOAD_FAIL write when gsc->fw is
  already in error state (Sashiko).

v2:
- Drop xe_gsc_proxy_component_bound() and never re-attempt proxy init
  after a prior proxy init failure (Daniele).
- Drop redundant gsc->proxy.init_failed = false reset (Daniele).

Tested v3 on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles: GT1
gt-c6 ~100% and CPU PC8 ~69-78% after both resumes, with clean HuC
re-authentication and GSC reload without proxy.

Note: My address is not yet on the CI allowlist, so Patchwork will not
auto-trigger CI; a manual retest from a Patchwork project owner would be
appreciated once v3 looks good.

Note: An AI coding assistant was used to assist with source analysis and
drafting; all drm-tip builds, S3 cycles, and hardware measurements were
run and verified on physical hardware by the author.

 drivers/gpu/drm/xe/xe_gsc.c       | 132 +++++++++++++++++++++++++++---
 drivers/gpu/drm/xe/xe_gsc.h       |   1 +
 drivers/gpu/drm/xe/xe_gsc_types.h |  10 +++
 drivers/gpu/drm/xe/xe_gt.c        |   3 +-
 4 files changed, 132 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
index 8edb8cee3cbd..567a7fc94063 100644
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
@@ -265,8 +273,13 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
 	struct xe_gt *gt = gsc_to_gt(gsc);
 	struct xe_tile *tile = gt_to_tile(gt);
 	unsigned int fw_ref;
+	bool proxy_failed;
 	int ret;
 
+	spin_lock_irq(&gsc->lock);
+	proxy_failed = gsc->proxy.init_failed;
+	spin_unlock_irq(&gsc->lock);
+
 	if (tile->primary_gt && XE_GT_WA(tile->primary_gt, 14018094691)) {
 		fw_ref = xe_force_wake_get(gt_to_fw(tile->primary_gt), XE_FORCEWAKE_ALL);
 
@@ -285,10 +298,20 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
 	if (tile->primary_gt && XE_GT_WA(tile->primary_gt, 14018094691))
 		xe_force_wake_put(gt_to_fw(tile->primary_gt), fw_ref);
 
-	if (ret)
+	if (ret) {
+		if (ret == -EEXIST)
+			return proxy_failed ? -ENODEV : -EEXIST;
+
+		if (proxy_failed) {
+			spin_lock_irq(&gsc->lock);
+			gsc->proxy.init_failed = false;
+			spin_unlock_irq(&gsc->lock);
+		}
 		return ret;
+	}
 
-	xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_TRANSFERRED);
+	if (!proxy_failed)
+		xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_TRANSFERRED);
 
 	/* GSC load is done, restore expected GT frequencies */
 	xe_gt_sanitize_freq(gt);
@@ -299,9 +322,19 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
 	if (xe_huc_is_authenticated(&gt->uc.huc, XE_HUC_AUTH_VIA_GUC))
 		xe_huc_auth(&gt->uc.huc, XE_HUC_AUTH_VIA_GSC);
 
+	if (proxy_failed) {
+		xe_gt_info(gt,
+			   "GSC FW reloaded without proxy (previous proxy init failed)\n");
+		return -ENODEV;
+	}
+
 	ret = xe_gsc_proxy_start(gsc);
-	if (ret)
+	if (ret) {
+		spin_lock_irq(&gsc->lock);
+		gsc->proxy.init_failed = true;
+		spin_unlock_irq(&gsc->lock);
 		return ret;
+	}
 
 	xe_gt_dbg(gt, "GSC proxy init completed\n");
 
@@ -372,10 +405,27 @@ static void gsc_work(struct work_struct *work)
 
 	if (actions & GSC_ACTION_FW_LOAD) {
 		ret = gsc_upload_and_init(gsc);
-		if (ret && ret != -EEXIST)
-			xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_LOAD_FAIL);
-		else
+		if (ret && ret != -EEXIST) {
+			if (!xe_uc_fw_is_in_error_state(&gsc->fw))
+				xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_LOAD_FAIL);
+		} else {
 			xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_RUNNING);
+		}
+
+		spin_lock_irq(&gsc->lock);
+		if (gsc->proxy.reload_in_progress) {
+			gsc->proxy.reload_in_progress = false;
+			complete_all(&gsc->proxy.reload_done);
+			spin_unlock_irq(&gsc->lock);
+
+			/*
+			 * Restore WA_22019338487 freq cap once the post-S3
+			 * reload has finished (whether it succeeded or failed).
+			 */
+			xe_gt_sanitize_freq(gt);
+		} else {
+			spin_unlock_irq(&gsc->lock);
+		}
 	}
 
 	if (actions & GSC_ACTION_SW_PROXY)
@@ -408,6 +458,7 @@ int xe_gsc_init(struct xe_gsc *gsc)
 	gsc->fw.type = XE_UC_FW_TYPE_GSC;
 	INIT_WORK(&gsc->work, gsc_work);
 	spin_lock_init(&gsc->lock);
+	init_completion(&gsc->proxy.reload_done);
 
 	/* The GSC uC is only available on the media GT */
 	if (tile->media_gt && (gt != tile->media_gt)) {
@@ -509,6 +560,17 @@ int xe_gsc_init_post_hwconfig(struct xe_gsc *gsc)
 	return err;
 }
 
+bool xe_gsc_reload_in_progress(struct xe_gsc *gsc)
+{
+	bool reloading;
+
+	spin_lock_irq(&gsc->lock);
+	reloading = gsc->proxy.reload_in_progress;
+	spin_unlock_irq(&gsc->lock);
+
+	return reloading;
+}
+
 void xe_gsc_load_start(struct xe_gsc *gsc)
 {
 	struct xe_gt *gt = gsc_to_gt(gsc);
@@ -518,15 +580,37 @@ void xe_gsc_load_start(struct xe_gsc *gsc)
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
+	if (xe_uc_fw_is_in_error_state(&gsc->fw)) {
+		bool proxy_failed;
+
+		spin_lock_irq(&gsc->lock);
+		proxy_failed = gsc->proxy.init_failed &&
+			       !gsc->proxy.reload_in_progress;
+		spin_unlock_irq(&gsc->lock);
+
+		if (!proxy_failed || !gsc_fw_is_in_reset(gt))
+			return;
+
+		spin_lock_irq(&gsc->lock);
+		if (!gsc->proxy.init_failed || gsc->proxy.reload_in_progress) {
+			spin_unlock_irq(&gsc->lock);
+			return;
+		}
+		gsc->proxy.reload_in_progress = true;
+		reinit_completion(&gsc->proxy.reload_done);
+		gsc->work_actions |= GSC_ACTION_FW_LOAD;
+		spin_unlock_irq(&gsc->lock);
+
+		queue_work(gsc->wq, &gsc->work);
 		return;
+	}
 
 	/* GSC FW survives GT reset and D3Hot */
 	if (gsc_fw_is_loaded(gt)) {
@@ -561,6 +645,12 @@ int xe_gsc_reinit(struct xe_gsc *gsc)
 	if (!xe_uc_fw_is_loadable(&gsc->fw))
 		return 0;
 
+	spin_lock_irq(&gsc->lock);
+	gsc->proxy.init_failed = false;
+	gsc->proxy.reload_in_progress = false;
+	complete_all(&gsc->proxy.reload_done);
+	spin_unlock_irq(&gsc->lock);
+
 	return xe_uc_fw_reinit(&gsc->fw);
 }
 
@@ -569,8 +659,24 @@ void xe_gsc_stop_prepare(struct xe_gsc *gsc)
 	struct xe_gt *gt = gsc_to_gt(gsc);
 	int ret;
 
-	if (!xe_uc_fw_is_loadable(&gsc->fw) || xe_uc_fw_is_in_error_state(&gsc->fw))
+	if (!xe_uc_fw_is_loadable(&gsc->fw))
+		return;
+
+	if (xe_uc_fw_is_in_error_state(&gsc->fw)) {
+		if (!xe_gsc_reload_in_progress(gsc))
+			return;
+
+		/*
+		 * Wait for an in-flight proxy-failed post-S3 reload (FW upload
+		 * and HuC auth) before stopping the GT so we neither reset
+		 * mid-load nor stall waiting for proxy init that is skipped.
+		 */
+		if (!wait_for_completion_timeout(&gsc->proxy.reload_done,
+						 msecs_to_jiffies(1000)))
+			xe_gt_err(gt,
+				  "failed to wait for GSC FW reload before uc stop\n");
 		return;
+	}
 
 	xe_force_wake_assert_held(gt_to_fw(gt), XE_FW_GSC);
 
diff --git a/drivers/gpu/drm/xe/xe_gsc.h b/drivers/gpu/drm/xe/xe_gsc.h
index ce390bffb163..52eab401f673 100644
--- a/drivers/gpu/drm/xe/xe_gsc.h
+++ b/drivers/gpu/drm/xe/xe_gsc.h
@@ -17,6 +17,7 @@ int xe_gsc_init(struct xe_gsc *gsc);
 int xe_gsc_init_post_hwconfig(struct xe_gsc *gsc);
 int xe_gsc_reinit(struct xe_gsc *gsc);
 void xe_gsc_wait_for_worker_completion(struct xe_gsc *gsc);
+bool xe_gsc_reload_in_progress(struct xe_gsc *gsc);
 void xe_gsc_stop_prepare(struct xe_gsc *gsc);
 void xe_gsc_load_start(struct xe_gsc *gsc);
 void xe_gsc_hwe_irq_handler(struct xe_hw_engine *hwe, u16 intr_vec);
diff --git a/drivers/gpu/drm/xe/xe_gsc_types.h b/drivers/gpu/drm/xe/xe_gsc_types.h
index 5aaa2a75861f..b7fb6cd1c123 100644
--- a/drivers/gpu/drm/xe/xe_gsc_types.h
+++ b/drivers/gpu/drm/xe/xe_gsc_types.h
@@ -6,6 +6,7 @@
 #ifndef _XE_GSC_TYPES_H_
 #define _XE_GSC_TYPES_H_
 
+#include <linux/completion.h>
 #include <linux/iosys-map.h>
 #include <linux/mutex.h>
 #include <linux/spinlock.h>
@@ -60,6 +61,15 @@ struct xe_gsc {
 		bool component_added;
 		/** @proxy.started: whether the proxy has been started */
 		bool started;
+		/** @proxy.init_failed: whether proxy init previously failed (protected by @lock) */
+		bool init_failed;
+		/**
+		 * @proxy.reload_in_progress: whether a proxy-failed post-S3
+		 * reload is active (protected by @lock)
+		 */
+		bool reload_in_progress;
+		/** @proxy.reload_done: signaled when a proxy-failed post-S3 reload completes */
+		struct completion reload_done;
 		/** @proxy.bo: object to store message to and from the GSC */
 		struct xe_bo *bo;
 		/** @proxy.to_gsc: map of the memory used to send messages to the GSC */
diff --git a/drivers/gpu/drm/xe/xe_gt.c b/drivers/gpu/drm/xe/xe_gt.c
index d52a4a330661..6e8ea8b5a333 100644
--- a/drivers/gpu/drm/xe/xe_gt.c
+++ b/drivers/gpu/drm/xe/xe_gt.c
@@ -1101,7 +1101,8 @@ int xe_gt_sanitize_freq(struct xe_gt *gt)
 
 	if ((!xe_uc_fw_is_available(&gt->uc.gsc.fw) ||
 	     xe_uc_fw_is_loaded(&gt->uc.gsc.fw) ||
-	     xe_uc_fw_is_in_error_state(&gt->uc.gsc.fw)) &&
+	     (xe_uc_fw_is_in_error_state(&gt->uc.gsc.fw) &&
+	      !xe_gsc_reload_in_progress(&gt->uc.gsc))) &&
 	    XE_GT_WA(gt, 22019338487))
 		ret = xe_guc_pc_restore_stashed_freq(&gt->uc.guc.pc);
 
-- 
2.47.3

