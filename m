Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF5B4606A31F
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 16:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=jhvc.com header.i=@jhvc.com header.a=rsa-sha256 header.s=key1 header.b=GKbjprHi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8DE810E94A;
	Sun, 27 Dec 2026 16:32:10 +0000 (UTC)
Received: from io.pong.be (io.pong.be [5.161.177.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89CC710E93E;
 Sun, 27 Dec 2026 16:32:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=jhvc.com;
 s=key1; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:
 To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=Clb7hzTGUnFC6ivnMP90NV3wHBYOJBbk+5OwJwjYbs4=; b=GKbjprHifgF+Tcm61KZn9Clrec
 ra7jnAqJAf7vqL4yAQmv7sCQWIfTL7+2e9jg7ZHx0cKg2iwKt8nJg+BLfPWpb1BKwH6G9ePTRYptX
 pqBBdVQHici8rClX7OUnqwBy5XD36aq0ra8NW8si8LomuM9Pae1atoICoE2MlctBlqFxV6ZMelchx
 AqRoVv3CRgTRm7F2CaL7v+x6MK8/wS8WMe+e8ONO2nkvIMMXuh7zipgR1e1pvY8SoYehhiDtXhu8e
 tELOWxD0MzbgjJIfical3e5FaE85iF5xfZWol3dObnJ21u8YPfvBtTVf9wc9cNjc2uAlnN8tUjG+r
 O0c66BSQ==;
Received: (helo=countzero) by io.pong.be with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.98.2) (envelope-from <ward@jhvc.com>)
 id 1xhrA9-000000073z9-1Aa4; Sun, 27 Dec 2026 16:32:01 +0000
From: Ward Vandewege <ward@jhvc.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, daniele.ceraolospurio@intel.com,
 jonathan.cavitt@intel.com, alan.previn.teres.alexis@intel.com,
 rodrigo.vivi@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, uma.shankar@intel.com, Ward Vandewege <ward@jhvc.com>
Subject: [PATCH v3] drm/i915/gsc: reload GSC FW after S3 when proxy init failed
Date: Sun, 27 Dec 2026 11:31:51 -0500
Message-ID: <20261227163151.7581-1-ward@jhvc.com>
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
for MC6/RC6 entry. When GSC proxy initialization fails on boot (e.g.,
missing mei_gsc_proxy, unbound MEI, passthrough, or firmware-disabled
Intel ME), gsc_work() marks &gsc->fw as INTEL_UC_FIRMWARE_LOAD_FAIL.

Unlike lighter GT resets or D3hot, ACPI S3 (deep) powers down the media
tile and resets GSC hardware (HECI1 FWSTS1 returns to 0). On resume,
intel_gsc_uc_load_start() currently returns early on
intel_uc_fw_is_in_error(&gsc->fw) and skips reloading GSC firmware,
leaving media GT1 pinned at 0% RC6 and preventing CPU package C-states
deeper than PC2.

Track proxy initialization failure separately in gsc->proxy.init_failed.
When gsc->fw is in error solely due to a prior proxy failure and HECI1
FWSTS1 reports that the GSC hardware is back in reset, transition
&gsc->fw back to INTEL_UC_FIRMWARE_LOADABLE in intel_gsc_uc_load_start()
so GSC firmware is reloaded without re-attempting proxy initialization,
then restore INTEL_UC_FIRMWARE_LOAD_FAIL once done (and skip
GSC_ACTION_SW_PROXY if a late proxy IRQ arrives).

Update intel_gsc_uc_fw_proxy_get_status() to also return -ENOLINK when
gsc->proxy.init_failed is set, and switch pxp_required_fw_failed() to
use it so PXP readiness stays consistent during the reload window. Clear
gsc->proxy.init_failed on a subsequent firmware upload failure so upload
failures are not misclassified as proxy-only and retried repeatedly.

Fixes: 59d3cfdd7f96 ("drm/i915: Do not attempt to load the GSC multiple times")
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18084
Signed-off-by: Ward Vandewege <ward@jhvc.com>
---
v3:
- Transition &gsc->fw back to INTEL_UC_FIRMWARE_LOADABLE on proxy-failed
  S3 reload instead of reloading while INTEL_UC_FIRMWARE_LOAD_FAIL is
  still set, and leave intel_gsc_uc_fw_upload() untouched (Daniele).
- Update intel_gsc_uc_fw_proxy_get_status() to check gsc->proxy.init_failed
  and switch pxp_required_fw_failed() to call it (Daniele).
- Drop the unnecessary gt->irq_lock spinlock around gsc->proxy.init_failed
  and add a comment explaining why it is cleared on upload failure
  (Daniele).
- Gate GSC_ACTION_SW_PROXY in gsc_work() on !gsc->proxy.init_failed so a
  late proxy IRQ cannot desynchronize gsc->fw and proxy.init_failed
  (Sashiko).

v2:
- Drop intel_gsc_proxy_component_bound() and never re-attempt proxy init
  after a prior proxy init failure (following Daniele's xe review and
  Sashiko's MEI async rebind race report).
- Clear gsc->proxy.init_failed when a subsequent firmware upload fails so
  upload failures are not retried repeatedly (Sashiko).

Tested v3 on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles: GT1
RC6 ~100% (100.8%) after both resumes, with clean HuC re-authentication,
GSC reload without proxy, and gsc_info status returning to LOAD FAIL.

Note: My address is not yet on the CI allowlist, so Patchwork will not
auto-trigger CI; a manual retest from a Patchwork project owner would be
appreciated once v3 looks good.

Note: An AI coding assistant was used to assist with source analysis and
drafting; all drm-tip builds, S3 cycles, and hardware measurements were
run and verified on physical hardware by the author.

Dependency note: On MTL i915, full post-S3 HuC re-authentication and GT1
RC6 recovery also depend on two companion i915 patches submitted
separately ("drm/i915/gsc: re-enable GSCCS idle messaging on reset and
S3 resume", which has Reviewed-by and passed i915.CI.BAT, and
"drm/i915/gsc: zero MTL HECI header before emitting command", which has
Reviewed-by and passed i915.CI.BAT / i915.CI.Full).

 drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c |  8 ++++-
 drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.h |  1 +
 drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c | 36 ++++++++++++++++++-----
 drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.h |  1 +
 drivers/gpu/drm/i915/pxp/intel_pxp.c      | 10 +++++--
 5 files changed, 45 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c
index d550eb6edfb8..b0d7d426425c 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c
@@ -51,7 +51,8 @@ int intel_gsc_uc_fw_proxy_get_status(struct intel_gsc_uc *gsc)
 		return -ENODEV;
 	if (!intel_uc_fw_is_loadable(&gsc->fw))
 		return -ENODEV;
-	if (__intel_uc_fw_status(&gsc->fw) == INTEL_UC_FIRMWARE_LOAD_FAIL)
+	if (__intel_uc_fw_status(&gsc->fw) == INTEL_UC_FIRMWARE_LOAD_FAIL ||
+	    gsc->proxy.init_failed)
 		return -ENOLINK;
 	if (!intel_gsc_uc_fw_proxy_init_done(gsc, true))
 		return -EAGAIN;
@@ -65,6 +66,11 @@ bool intel_gsc_uc_fw_init_done(struct intel_gsc_uc *gsc)
 	       HECI1_FWSTS1_INIT_COMPLETE;
 }
 
+bool intel_gsc_uc_fw_is_in_reset(struct intel_gsc_uc *gsc)
+{
+	return gsc_is_in_reset(gsc_uc_to_gt(gsc)->uncore);
+}
+
 static inline u32 cpd_entry_offset(const struct intel_gsc_cpd_entry *entry)
 {
 	return entry->offset & INTEL_GSC_CPD_ENTRY_OFFSET_MASK;
diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.h b/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.h
index bc9dd0de8aaf..fd6125c47285 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.h
+++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.h
@@ -15,6 +15,7 @@ struct intel_uncore;
 int intel_gsc_fw_get_binary_info(struct intel_uc_fw *gsc_fw, const void *data, size_t size);
 int intel_gsc_uc_fw_upload(struct intel_gsc_uc *gsc);
 bool intel_gsc_uc_fw_init_done(struct intel_gsc_uc *gsc);
+bool intel_gsc_uc_fw_is_in_reset(struct intel_gsc_uc *gsc);
 bool intel_gsc_uc_fw_proxy_init_done(struct intel_gsc_uc *gsc, bool needs_wakeref);
 int intel_gsc_uc_fw_proxy_get_status(struct intel_gsc_uc *gsc);
 
diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c
index 3d3191deb0ab..f196e1505a87 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c
@@ -30,11 +30,18 @@ static void gsc_work(struct work_struct *work)
 
 	if (actions & GSC_ACTION_FW_LOAD) {
 		ret = intel_gsc_uc_fw_upload(gsc);
-		if (!ret)
-			/* setup proxy on a new load */
-			actions |= GSC_ACTION_SW_PROXY;
-		else if (ret != -EEXIST)
+		if (!ret) {
+			/* setup proxy on a new load unless proxy init previously failed */
+			if (!gsc->proxy.init_failed)
+				actions |= GSC_ACTION_SW_PROXY;
+		} else if (ret != -EEXIST) {
+			/*
+			 * Clear proxy.init_failed on an upload failure so the error is not
+			 * misclassified as proxy-only and retried on subsequent resumes.
+			 */
+			gsc->proxy.init_failed = false;
 			goto out_put;
+		}
 
 		/*
 		 * The HuC auth can be done both before or after the proxy init;
@@ -53,9 +60,16 @@ static void gsc_work(struct work_struct *work)
 		if (intel_uc_uses_huc(&gt->uc) &&
 		    intel_huc_is_authenticated(&gt->uc.huc, INTEL_HUC_AUTH_BY_GUC))
 			intel_huc_auth(&gt->uc.huc, INTEL_HUC_AUTH_BY_GSC);
+
+		if (gsc->proxy.init_failed) {
+			intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_LOAD_FAIL);
+			if (!ret)
+				gt_info(gt,
+					"GSC FW reloaded without proxy (previous proxy init failed)\n");
+		}
 	}
 
-	if (actions & GSC_ACTION_SW_PROXY) {
+	if ((actions & GSC_ACTION_SW_PROXY) && !gsc->proxy.init_failed) {
 		if (!intel_gsc_uc_fw_init_done(gsc)) {
 			gt_err(gt, "Proxy request received with GSC not loaded!\n");
 			goto out_put;
@@ -69,6 +83,7 @@ static void gsc_work(struct work_struct *work)
 				 * step has failed so mark GSC as not usable after this
 				 */
 				gt_err(gt, "GSC proxy handler failed to init\n");
+				gsc->proxy.init_failed = true;
 				intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_LOAD_FAIL);
 			}
 			goto out_put;
@@ -86,6 +101,7 @@ static void gsc_work(struct work_struct *work)
 				intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_RUNNING);
 			} else {
 				gt_err(gt, "GSC status reports proxy init not complete\n");
+				gsc->proxy.init_failed = true;
 				intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_LOAD_FAIL);
 			}
 		}
@@ -302,11 +318,17 @@ void intel_gsc_uc_load_start(struct intel_gsc_uc *gsc)
 {
 	struct intel_gt *gt = gsc_uc_to_gt(gsc);
 
-	if (!intel_uc_fw_is_loadable(&gsc->fw) || intel_uc_fw_is_in_error(&gsc->fw))
+	if (!intel_uc_fw_is_loadable(&gsc->fw))
 		return;
 
-	if (intel_gsc_uc_fw_init_done(gsc))
+	if (intel_uc_fw_is_in_error(&gsc->fw)) {
+		if (!gsc->proxy.init_failed || !intel_gsc_uc_fw_is_in_reset(gsc))
+			return;
+
+		intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_LOADABLE);
+	} else if (intel_gsc_uc_fw_init_done(gsc)) {
 		return;
+	}
 
 	spin_lock_irq(gt->irq_lock);
 	gsc->gsc_work_actions |= GSC_ACTION_FW_LOAD;
diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.h b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.h
index c8082cf200fc..17bd48114fa2 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.h
+++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.h
@@ -50,6 +50,7 @@ struct intel_gsc_uc {
 	struct {
 		struct i915_gsc_proxy_component *component;
 		bool component_added;
+		bool init_failed;
 		struct i915_vma *vma;
 		void *to_gsc;
 		void *to_csme;
diff --git a/drivers/gpu/drm/i915/pxp/intel_pxp.c b/drivers/gpu/drm/i915/pxp/intel_pxp.c
index 3d7f045f662d..c9a040b3914a 100644
--- a/drivers/gpu/drm/i915/pxp/intel_pxp.c
+++ b/drivers/gpu/drm/i915/pxp/intel_pxp.c
@@ -10,6 +10,7 @@
 #include "gem/i915_gem_context.h"
 #include "gt/intel_context.h"
 #include "gt/intel_gt.h"
+#include "gt/uc/intel_gsc_fw.h"
 
 #include "i915_drv.h"
 #include "i915_wait_util.h"
@@ -375,9 +376,12 @@ static bool pxp_required_fw_failed(struct intel_pxp *pxp)
 {
 	if (__intel_uc_fw_status(&pxp->ctrl_gt->uc.huc.fw) == INTEL_UC_FIRMWARE_LOAD_FAIL)
 		return true;
-	if (HAS_ENGINE(pxp->ctrl_gt, GSC0) &&
-	    __intel_uc_fw_status(&pxp->ctrl_gt->uc.gsc.fw) == INTEL_UC_FIRMWARE_LOAD_FAIL)
-		return true;
+	if (HAS_ENGINE(pxp->ctrl_gt, GSC0)) {
+		int ret = intel_gsc_uc_fw_proxy_get_status(&pxp->ctrl_gt->uc.gsc);
+
+		if (ret < 0 && ret != -EAGAIN)
+			return true;
+	}
 
 	return false;
 }
-- 
2.47.3

