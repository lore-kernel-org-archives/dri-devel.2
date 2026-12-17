Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46BA1606A320
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 03:39:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=jhvc.com header.i=@jhvc.com header.a=rsa-sha256 header.s=key1 header.b=lCaOAE0l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2A3E10E090;
	Thu, 17 Dec 2026 03:39:35 +0000 (UTC)
Received: from io.pong.be (io.pong.be [5.161.177.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E833C10E07D;
 Thu, 17 Dec 2026 03:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=jhvc.com;
 s=key1; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:
 To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=SetLvgoOmxvM6Lp+g9ZAOLf1A98PEPFagBL6DUGkcvI=; b=lCaOAE0lxbTGivYyGvorAC1Ttx
 MSAfMaOTSHaJLyO5/7iuYm5NjfvVKWyQ56vOd9BtVE+g+Utx8USUbwDAWCeCcxLyMA2IUOXNvs6Dg
 4XsexpsS7oQniif08gksJ8Nv4ztgqRgoq79m4kpKmMmOg0fFM4EWGZApe03OTqHNt6Z+HmFK6KGfA
 5segMCo8J+KDjIDVLBl7haKqsOEoHmKYZz22CtVPcMj0Ev6r/FD/gK8X5/MYPWBmYN92uWFktLaeP
 a4VIfJQP9CUmPt9RBUKn2I9qFWMenEimNh+82Wbb0KwO+xbVIjjRNB0XgkeYmT7/0o0CTInAv+E8d
 zWfTTohg==;
Received: (helo=countzero) by io.pong.be with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.98.2) (envelope-from <ward@jhvc.com>)
 id 1xe2L1-000000002nI-2MNV; Thu, 17 Dec 2026 03:39:27 +0000
From: Ward Vandewege <ward@jhvc.com>
To: intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, daniele.ceraolospurio@intel.com,
 julia.filipchuk@intel.com, matthew.brost@intel.com,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 Ward Vandewege <ward@jhvc.com>
Subject: [PATCH v2] drm/xe/gsc: reload GSC FW after S3 when proxy init failed
Date: Wed, 16 Dec 2026 22:39:18 -0500
Message-ID: <20261217033918.7234-1-ward@jhvc.com>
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
FWSTS1 reports that the GSC hardware is back in reset, allow
xe_gsc_load_start() to reload GSC firmware while skipping proxy
initialization on subsequent reloads. Update the stale comment in
xe_gsc_load_start() accordingly.

Fixes: 2160f6f6e3cf ("drm/xe/gsc: Do not attempt to load the GSC multiple times")
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9965
Signed-off-by: Ward Vandewege <ward@jhvc.com>
---
v2:
- Drop xe_gsc_proxy_component_bound() and never re-attempt proxy init
  after a prior proxy init failure (Daniele).
- Drop redundant gsc->proxy.init_failed = false reset (Daniele).

Tested v2 on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles,
restoring GT1 gt-c6 (~100%) and PC8 (~74%).

Note: My address is not yet on the CI allowlist, so Patchwork will not
auto-trigger CI; a manual retest from a Patchwork project owner would be
appreciated once v2 looks good.

Note: An AI coding assistant was used to assist with source analysis and
drafting; all drm-tip builds, S3 cycles, and hardware measurements were
run and verified on physical hardware by the author.

 drivers/gpu/drm/xe/xe_gsc.c       | 36 ++++++++++++++++++++++++-------
 drivers/gpu/drm/xe/xe_gsc_types.h |  2 ++
 2 files changed, 30 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
index 8edb8cee3cbd..a59a672aba79 100644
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
@@ -299,9 +307,17 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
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
 
@@ -518,15 +534,19 @@ void xe_gsc_load_start(struct xe_gsc *gsc)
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
-- 
2.47.3

