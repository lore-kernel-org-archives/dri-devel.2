Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3ED606A698
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=jhvc.com header.i=@jhvc.com header.a=rsa-sha256 header.s=key1 header.b=ZmPXJmUo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 700E010F8D3;
	Mon, 14 Dec 2026 17:26:04 +0000 (UTC)
Received: from io.pong.be (io.pong.be [5.161.177.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5BEF510E0D6;
 Mon, 14 Dec 2026 00:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=jhvc.com;
 s=key1; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:
 To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=cPH2P+UJjJX2Z74pBaHj7ZuD1Vn2IXkl4Fsi7Innq0c=; b=ZmPXJmUoOo05XVW9HKO4ThbOLf
 SRIMxexsjGADYPPMWuQPTuQ0utV1jA3PRD1CmVahsmeyfRP2OG+i/GxOT4/+APpdUuMCVBO0c7HjK
 IqWMeE2hvJGrDgg/pkHHvfOydagVSpitjnYbfdVa4v0gCfaCQwrvRfgLaizawWp0FCR761aziSTlO
 COPpu5HX+DpC38uyDcClOzn0Mi03iDF8aJ4MPRufY7LN2TGkAEUkAVycJf5WGgyrH+ZUpWTY8k8xs
 tYV2TarcLVVXbE1EZSrGD0en9yfr+rX7/XavtN/Z1yAqpPVVO+ySOM1hlvRJkleJbdvinryXsqdK2
 i80KRR4g==;
Received: (helo=countzero) by io.pong.be with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.98.2) (envelope-from <ward@jhvc.com>)
 id 1xctji-00000004hij-0TDw; Mon, 14 Dec 2026 00:16:14 +0000
From: Ward Vandewege <ward@jhvc.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, daniele.ceraolospurio@intel.com,
 jonathan.cavitt@intel.com, alan.previn.teres.alexis@intel.com,
 rodrigo.vivi@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, uma.shankar@intel.com, Ward Vandewege <ward@jhvc.com>
Subject: [PATCH] drm/i915/gsc: reload GSC FW after S3 when proxy init failed
Date: Sun, 13 Dec 2026 19:16:03 -0500
Message-ID: <20261214001603.9839-1-ward@jhvc.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-kernel: by mail.pong.be: No match
X-Clacks-Overhead: GNU Terry Pratchett
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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

Track proxy initialization failure separately in gsc->proxy.init_failed
(checking gsc->proxy.component under gsc->proxy.mutex via
intel_gsc_proxy_component_bound()). When gsc->fw is in error solely due
to a prior proxy failure and HECI1 FWSTS1 reports that the GSC hardware
is back in reset, allow intel_gsc_uc_load_start() to reload GSC firmware
while skipping another 20s proxy bind timeout unless the MEI proxy
component has bound.

Fixes: 59d3cfdd7f96 ("drm/i915: Do not attempt to load the GSC multiple times")
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18084
Signed-off-by: Ward Vandewege <ward@jhvc.com>
---
Tested on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles, restoring
GT1 RC6 (~100%) and PC8 (~75-79%).

Note: An AI coding assistant was used to assist with source analysis and
drafting; all drm-tip builds, S3 cycles, and hardware measurements were
run and verified on physical hardware by the author.

Dependency note: On MTL i915, full post-S3 HuC re-authentication and GT1
RC6 recovery also depend on two companion i915 patches submitted
separately ("drm/i915/gsc: re-enable GSCCS idle messaging on reset and
S3 resume" and "drm/i915/gsc: zero MTL HECI header before emitting
command").

 drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c    |  5 ++++
 drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.h    |  1 +
 drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c | 11 ++++++++
 drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.h |  1 +
 drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c    | 29 ++++++++++++++++----
 drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.h    |  1 +
 6 files changed, 43 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c
index d550eb6edfb8..8611b4bfabc4 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_fw.c
@@ -65,6 +65,11 @@ bool intel_gsc_uc_fw_init_done(struct intel_gsc_uc *gsc)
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
 
diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c
index e7444ebc373e..275614e1769d 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.c
@@ -254,6 +254,17 @@ static int proxy_query(struct intel_gsc_uc *gsc)
 	return ret < 0 ? ret : 0;
 }
 
+bool intel_gsc_proxy_component_bound(struct intel_gsc_uc *gsc)
+{
+	bool bound;
+
+	mutex_lock(&gsc->proxy.mutex);
+	bound = !!gsc->proxy.component;
+	mutex_unlock(&gsc->proxy.mutex);
+
+	return bound;
+}
+
 int intel_gsc_proxy_request_handler(struct intel_gsc_uc *gsc)
 {
 	struct intel_gt *gt = gsc_uc_to_gt(gsc);
diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.h b/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.h
index fc5aef10bfb4..eb6f5555b7df 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.h
+++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_proxy.h
@@ -12,6 +12,7 @@ struct intel_gsc_uc;
 
 int intel_gsc_proxy_init(struct intel_gsc_uc *gsc);
 void intel_gsc_proxy_fini(struct intel_gsc_uc *gsc);
+bool intel_gsc_proxy_component_bound(struct intel_gsc_uc *gsc);
 int intel_gsc_proxy_request_handler(struct intel_gsc_uc *gsc);
 void intel_gsc_proxy_irq_handler(struct intel_gsc_uc *gsc, u32 iir);
 
diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c
index 3d3191deb0ab..e1c9d4c72591 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc.c
@@ -30,11 +30,14 @@ static void gsc_work(struct work_struct *work)
 
 	if (actions & GSC_ACTION_FW_LOAD) {
 		ret = intel_gsc_uc_fw_upload(gsc);
-		if (!ret)
-			/* setup proxy on a new load */
-			actions |= GSC_ACTION_SW_PROXY;
-		else if (ret != -EEXIST)
+		if (!ret) {
+			/* setup proxy on a new load unless proxy init previously failed */
+			if (!gsc->proxy.init_failed ||
+			    intel_gsc_proxy_component_bound(gsc))
+				actions |= GSC_ACTION_SW_PROXY;
+		} else if (ret != -EEXIST) {
 			goto out_put;
+		}
 
 		/*
 		 * The HuC auth can be done both before or after the proxy init;
@@ -53,6 +56,12 @@ static void gsc_work(struct work_struct *work)
 		if (intel_uc_uses_huc(&gt->uc) &&
 		    intel_huc_is_authenticated(&gt->uc.huc, INTEL_HUC_AUTH_BY_GUC))
 			intel_huc_auth(&gt->uc.huc, INTEL_HUC_AUTH_BY_GSC);
+
+		if (!ret && !(actions & GSC_ACTION_SW_PROXY)) {
+			gt_info(gt,
+				"GSC FW reloaded without proxy (previous proxy init failed)\n");
+			intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_LOAD_FAIL);
+		}
 	}
 
 	if (actions & GSC_ACTION_SW_PROXY) {
@@ -69,6 +78,7 @@ static void gsc_work(struct work_struct *work)
 				 * step has failed so mark GSC as not usable after this
 				 */
 				gt_err(gt, "GSC proxy handler failed to init\n");
+				gsc->proxy.init_failed = true;
 				intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_LOAD_FAIL);
 			}
 			goto out_put;
@@ -83,9 +93,11 @@ static void gsc_work(struct work_struct *work)
 			 */
 			if (intel_gsc_uc_fw_proxy_init_done(gsc, false)) {
 				gt_dbg(gt, "GSC Proxy initialized\n");
+				gsc->proxy.init_failed = false;
 				intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_RUNNING);
 			} else {
 				gt_err(gt, "GSC status reports proxy init not complete\n");
+				gsc->proxy.init_failed = true;
 				intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_LOAD_FAIL);
 			}
 		}
@@ -302,9 +314,16 @@ void intel_gsc_uc_load_start(struct intel_gsc_uc *gsc)
 {
 	struct intel_gt *gt = gsc_uc_to_gt(gsc);
 
-	if (!intel_uc_fw_is_loadable(&gsc->fw) || intel_uc_fw_is_in_error(&gsc->fw))
+	if (!intel_uc_fw_is_loadable(&gsc->fw))
 		return;
 
+	if (intel_uc_fw_is_in_error(&gsc->fw)) {
+		if (!gsc->proxy.init_failed || !intel_gsc_uc_fw_is_in_reset(gsc))
+			return;
+
+		intel_uc_fw_change_status(&gsc->fw, INTEL_UC_FIRMWARE_LOADABLE);
+	}
+
 	if (intel_gsc_uc_fw_init_done(gsc))
 		return;
 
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
-- 
2.47.3

