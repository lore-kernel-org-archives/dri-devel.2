Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B06606A688
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=jhvc.com header.i=@jhvc.com header.a=rsa-sha256 header.s=key1 header.b=nP594SdP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CF2910F8DB;
	Mon, 14 Dec 2026 17:26:06 +0000 (UTC)
X-Greylist: delayed 1551 seconds by postgrey-1.36 at gabe;
 Sun, 13 Dec 2026 23:33:10 UTC
Received: from io.pong.be (io.pong.be [5.161.177.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9EA3A10E617;
 Sun, 13 Dec 2026 23:33:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=jhvc.com;
 s=key1; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:
 To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=tS29LQoWb/xm4DQ3HXqx8Ir9eqayg4tQZOKt3Jis0HY=; b=nP594SdPsrWHJZuj2mKS90AP2F
 /deAg0txLxLgJzqG7tI90+VlCBRrZtm81WYvRt3vxCJxBkTdm7s0vRp1IWRbCNS1Q8hfi1W86juUe
 AghVFroSfJe0M+6xiilM//1U8ln5Ov6XALjHhbi9uY+xDZNGlAMaz4sBLo0NYkAqv48pMyaGZwS2z
 iDFTmAEWG86Yxzeuy9RaCzUafrOD7Vf+clv9TPitemqEITUHHniXjoqoHazBLNAjB3CK3yrrCVnwV
 ybSRUdrXMcUs4LESv2b0WeIH2NfRH5UKMzD2jqeF+xAqaz4IQK9Ukd4fmBJkEIOH0ocaw++PUrGRE
 BkW0tSyg==;
Received: (helo=countzero) by io.pong.be with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.98.2) (envelope-from <ward@jhvc.com>)
 id 1xcseg-00000004fgz-0auA; Sun, 13 Dec 2026 23:06:58 +0000
From: Ward Vandewege <ward@jhvc.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, badal.nilawar@intel.com,
 vinay.belgaumkar@intel.com, daniele.ceraolospurio@intel.com,
 rodrigo.vivi@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, uma.shankar@intel.com, Ward Vandewege <ward@jhvc.com>
Subject: [PATCH] drm/i915/gsc: re-enable GSCCS idle messaging on reset and S3
 resume
Date: Sun, 13 Dec 2026 18:06:50 -0500
Message-ID: <20261213230650.8363-1-ward@jhvc.com>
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

On platforms with MEDIA_VER >= 13 (e.g., Meteor Lake), GSCCS idle
messaging must be enabled (clearing IDLE_MSG_DISABLE in
RC_PSMI_CTRL_GSCCS) and the hysteresis programmed (PWRCTX_MAXCNT_GSCCS =
0xA, 5 us per spec) so the GSC command streamer can signal idle and allow
the media GT to enter RC6/MC6.

Previously intel_gsc_idle_msg_enable() wrote these two registers only
once from intel_engine_init__pm() during driver probe. Across any GSCCS
engine reset or ACPI S3 resume, the registers revert to their hardware
reset defaults (IDLE_MSG_DISABLE=1), leaving the media GT stuck at 0%
RC6 and blocking deep CPU package C-states (regardless of whether Intel
ME is enabled or disabled).

Move this programming into engine_fake_wa_init() using wa_masked_dis()
and wa_write_clr_set(..., IDLE_TIME_MASK, 0xA) so
intel_engine_apply_workarounds() restores both registers on probe,
engine reset, and S3 resume, matching xe's "MTL GSCCS IDLE MSG enable"
RTP entry in engine_sr (which preserves reserved upper bits via
IDLE_TIME_MASK).

Fixes: 67b5655b2e71 ("drm/i915/mtl: Enable Idle Messaging for GSC CS")
Cc: stable@vger.kernel.org
Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18084
Signed-off-by: Ward Vandewege <ward@jhvc.com>
---
Tested on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles, restoring
GT1 RC6 (~100%) and PC8 (~75-79%).

Note: An AI coding assistant was used to assist with source analysis and
drafting; all drm-tip builds, S3 cycles, and hardware measurements were
run and verified on physical hardware by the author.

 drivers/gpu/drm/i915/gt/intel_engine_pm.c   | 18 ------------------
 drivers/gpu/drm/i915/gt/intel_workarounds.c | 11 +++++++++++
 2 files changed, 11 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_engine_pm.c b/drivers/gpu/drm/i915/gt/intel_engine_pm.c
index 26196a57041e..6fc66224241b 100644
--- a/drivers/gpu/drm/i915/gt/intel_engine_pm.c
+++ b/drivers/gpu/drm/i915/gt/intel_engine_pm.c
@@ -15,22 +15,6 @@
 #include "intel_rc6.h"
 #include "intel_ring.h"
 #include "shmem_utils.h"
-#include "intel_gt_regs.h"
-
-static void intel_gsc_idle_msg_enable(struct intel_engine_cs *engine)
-{
-	struct drm_i915_private *i915 = engine->i915;
-
-	if (MEDIA_VER(i915) >= 13 && engine->id == GSC0) {
-		intel_uncore_write(engine->gt->uncore,
-				   RC_PSMI_CTRL_GSCCS,
-				   REG_MASKED_FIELD_DISABLE(IDLE_MSG_DISABLE));
-		/* hysteresis 0xA=5us as recommended in spec*/
-		intel_uncore_write(engine->gt->uncore,
-				   PWRCTX_MAXCNT_GSCCS,
-				   0xA);
-	}
-}
 
 static void dbg_poison_ce(struct intel_context *ce)
 {
@@ -296,8 +280,6 @@ void intel_engine_init__pm(struct intel_engine_cs *engine)
 {
 	intel_wakeref_init(&engine->wakeref, engine->i915, &wf_ops, engine->name);
 	intel_engine_init_heartbeat(engine);
-
-	intel_gsc_idle_msg_enable(engine);
 }
 
 /**
diff --git a/drivers/gpu/drm/i915/gt/intel_workarounds.c b/drivers/gpu/drm/i915/gt/intel_workarounds.c
index a2f00fc8589d..86b4df3ec725 100644
--- a/drivers/gpu/drm/i915/gt/intel_workarounds.c
+++ b/drivers/gpu/drm/i915/gt/intel_workarounds.c
@@ -2227,6 +2227,17 @@ engine_fake_wa_init(struct intel_engine_cs *engine, struct i915_wa_list *wal)
 				    CMD_CCTL_MOCS_MASK,
 				    CMD_CCTL_MOCS_OVERRIDE(mocs_w, mocs_r));
 	}
+
+	/*
+	 * To allow the GSC engine to go idle on MTL we need to enable
+	 * idle messaging and set the hysteresis value (0xA = 5us as
+	 * recommended in spec). Program these via the engine WA list so
+	 * they are re-applied across engine resets and S3 resume.
+	 */
+	if (MEDIA_VER(engine->i915) >= 13 && engine->id == GSC0) {
+		wa_masked_dis(wal, RC_PSMI_CTRL_GSCCS, IDLE_MSG_DISABLE);
+		wa_write_clr_set(wal, PWRCTX_MAXCNT_GSCCS, IDLE_TIME_MASK, 0xA);
+	}
 }
 
 static void
-- 
2.47.3

