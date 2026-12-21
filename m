Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B06606A334
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=liuxiaozhen.dev header.i=@liuxiaozhen.dev header.a=rsa-sha256 header.s=feishu2602171341 header.b=m61Jlzfm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D19F510F5CA;
	Tue, 22 Dec 2026 08:35:21 +0000 (UTC)
X-Greylist: delayed 841 seconds by postgrey-1.36 at gabe;
 Mon, 21 Dec 2026 16:22:10 UTC
Received: from sg-2-5.ptr.blmpb.com (sg-2-5.ptr.blmpb.com [71.18.227.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6AC2A10E9CA
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 16:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2602171341; d=liuxiaozhen.dev; t=1797870124;
 h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=/cv+NDqQP1vvJQsi7OoiM2ryBj6OjqU9kc9nFrnkcZs=;
 b=m61JlzfmKh89nlfEqXdfz8FiVa/Xh3KJkTEHn4xd5FEhyUgoyPZgzlEeQ/XhOdmytr+BcI
 R6RrhpdrcXbm2gNLngo73bOyAW9kybhuJuhpoBEBZ+XBaAv8Xmgc1MHh5WQrnYMf/54R2M
 Ii+QibrOPr6gMLCLSUP5GrRTHB96jfWuaVt1adRILo0iZAt0fHlMEC1x1XI0N/BM7yB+/e
 ZuySHohoj6nfXRCL/dylkiIBA68MmjfOb3l0P46+mOKkkhbiYkdSRdUazQejr6RYTJ0904
 HPddOHM67O97SuTLQ1VmgCXL+KEb+z1RLXkeTzg2IKdxwMsvs+ICI5yBTVoI9g==
From: "Oliver Lin" <oliver@liuxiaozhen.dev>
Subject: [PATCH] drm/i915/quirks: Disable PSR on Lenovo ThinkPad P15 Gen 1
Date: Tue, 22 Dec 2026 00:21:46 +0800
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.53.0
X-Lms-Return-Path: <lba+26b29522a+dc19a6+lists.freedesktop.org+oliver@liuxiaozhen.dev>
Content-Type: text/plain; charset=UTF-8
To: <intel-gfx@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>
Message-Id: <20261221162146.167940-1-oliver@liuxiaozhen.dev>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Original-From: Oliver Lin <oliver@liuxiaozhen.dev>
Cc: "Oliver Lin" <oliver@liuxiaozhen.dev>
Received: from ThinkPadP15-Gen1 ([223.74.108.219]) by smtp.feishu.cn with
 ESMTPS; Tue, 22 Dec 2026 00:22:02 +0800
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:16 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MSGID_FROM_MTA_HEADER,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The internal 4K@60Hz eDP panel (CSOT MNF601EA1-1, Sink OUI 38-ec-11)
on the Lenovo ThinkPad P15 Gen 1 exhibits horizontal black-bar
flickering when PSR1 is enabled.
The panel only advertises PSR1 support (DPCD DP_PSR_SUPPORT = 0x01)
and does not support PSR2. Testing confirms that i915.enable_psr=1
still reproduces the flickering, while disabling PSR completely with
i915.enable_psr=0 eliminates it.
Add a DPCD quirk matching this system and panel Sink OUI to disable
PSR.
Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/16636
Signed-off-by: Oliver Lin <oliver@liuxiaozhen.dev>
---
 drivers/gpu/drm/i915/display/intel_psr.c    |  3 ++-
 drivers/gpu/drm/i915/display/intel_quirks.c | 16 ++++++++++++++++
 drivers/gpu/drm/i915/display/intel_quirks.h |  1 +
 3 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index e138982dc91f..bfcba177378c 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -679,7 +679,8 @@ static void _psr_init_dpcd(struct intel_dp *intel_dp, struct intel_connector *co
 	drm_dbg_kms(display->drm, "eDP panel supports PSR version %x\n",
 		    connector->dp.psr_caps.dpcd[0]);
 
-	if (drm_dp_has_quirk(&intel_dp->desc, DP_DPCD_QUIRK_NO_PSR)) {
+	if (drm_dp_has_quirk(&intel_dp->desc, DP_DPCD_QUIRK_NO_PSR) ||
+	    intel_has_dpcd_quirk(intel_dp, QUIRK_DISABLE_PSR)) {
 		drm_dbg_kms(display->drm,
 			    "PSR support not currently available for this panel\n");
 		return;
diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c b/drivers/gpu/drm/i915/display/intel_quirks.c
index 1e24692f4e43..299c96ada2b6 100644
--- a/drivers/gpu/drm/i915/display/intel_quirks.c
+++ b/drivers/gpu/drm/i915/display/intel_quirks.c
@@ -100,6 +100,14 @@ static void quirk_disable_psr2(struct intel_display *display)
 	drm_info(display->drm, "PSR2 support not currently available for this setup, applying disable PSR2 quirk\n");
 }
 
+static void quirk_disable_psr(struct intel_dp *intel_dp)
+{
+	struct intel_display *display = to_intel_display(intel_dp);
+
+	intel_set_dpcd_quirk(intel_dp, QUIRK_DISABLE_PSR);
+	drm_info(display->drm, "Applying disable PSR quirk\n");
+}
+
 struct intel_quirk {
 	int device;
 	int subsystem_vendor;
@@ -289,6 +297,14 @@ static const struct intel_dpcd_quirk intel_dpcd_quirks[] = {
 		.sink_oui = SINK_OUI(0x00, 0x22, 0xb9),
 		.hook = quirk_disable_edp_panel_replay,
 	},
+	/* Lenovo ThinkPad P15 Gen 1 */
+	{
+		.device = 0x9bc4,
+		.subsystem_vendor = 0x17aa,
+		.subsystem_device = 0x22b8,
+		.sink_oui = SINK_OUI(0x38, 0xec, 0x11),
+		.hook = quirk_disable_psr,
+	},
 };
 
 void intel_init_quirks(struct intel_display *display)
diff --git a/drivers/gpu/drm/i915/display/intel_quirks.h b/drivers/gpu/drm/i915/display/intel_quirks.h
index 970a4fe52faf..09e2331480dc 100644
--- a/drivers/gpu/drm/i915/display/intel_quirks.h
+++ b/drivers/gpu/drm/i915/display/intel_quirks.h
@@ -23,6 +23,7 @@ enum intel_quirk_id {
 	QUIRK_EDP_LIMIT_RATE_HBR2,
 	QUIRK_DISABLE_EDP_PANEL_REPLAY,
 	QUIRK_DISABLE_PSR2,
+	QUIRK_DISABLE_PSR,
 };
 
 void intel_init_quirks(struct intel_display *display);
-- 
2.53.0
