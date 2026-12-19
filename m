Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680AD606A332
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 15:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=jhvc.com header.i=@jhvc.com header.a=rsa-sha256 header.s=key1 header.b=mxXquSPp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD09410EBC0;
	Sat, 19 Dec 2026 15:16:22 +0000 (UTC)
Received: from io.pong.be (io.pong.be [5.161.177.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C8CF10EBC0;
 Sat, 19 Dec 2026 15:16:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=jhvc.com;
 s=key1; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:
 To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=AKGqdRLHhD1MGmoBDnjS9/BIH/JHx7nfr/KncU4Znq8=; b=mxXquSPpXpQ2DMI/ULKhlfhOE6
 hJCi1YUcPu8DtLSJBduA33vE3YEjHUt5WYqzWUSvOz3VMdmfo/2Rvayi6ONBX8kbo7YfkqadRXL2s
 2+u2ZPXOJbVGx7S0mA9FOngd0ckyAVjKk1C0nAy9uVKaidJOkDEw4fYRwu3nocRP4O9aLUGieb7SG
 pYkD4A4o8unKy3kkB7Eqxiv88bliIuiNfIeE8EtZwF7GOvZEYe5tvq+qDT5z5llnvj+AzBCTC26s/
 9g6VqWepYI9wVg30DLDkm8kSbJISHfL1GsM4Ouz0dP+CbHYRr1Z/GtrJoqNqAUey8EcqD4DWA5oYT
 9TFXCqZA==;
Received: (helo=countzero) by io.pong.be with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.98.2) (envelope-from <ward@jhvc.com>)
 id 1xewAP-00000001kWK-1wu0; Sat, 19 Dec 2026 15:16:13 +0000
From: Ward Vandewege <ward@jhvc.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, badal.nilawar@intel.com,
 vinay.belgaumkar@intel.com, daniele.ceraolospurio@intel.com,
 rodrigo.vivi@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, uma.shankar@intel.com, Ward Vandewege <ward@jhvc.com>
Subject: [PATCH v2] drm/i915/gsc: re-enable GSCCS idle messaging on reset and
 S3 resume
Date: Sat, 19 Dec 2026 10:16:06 -0500
Message-ID: <20261219151606.6528-1-ward@jhvc.com>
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

On platforms with MEDIA_VER >= 13 (e.g., Meteor Lake), GSCCS idle
messaging must be enabled (clearing IDLE_MSG_DISABLE in
RC_PSMI_CTRL_GSCCS) and the hysteresis programmed (PWRCTX_MAXCNT_GSCCS =
0xA, 5 us per spec) so the GSC command streamer can signal idle and allow
the media GT to enter RC6/MC6.

Currently intel_gsc_idle_msg_enable() writes these two registers only
once from intel_engine_init__pm() during driver probe. Across a GT reset
or ACPI S3 resume, the registers revert to their hardware reset defaults
(IDLE_MSG_DISABLE=1), leaving the media GT stuck at 0% RC6 and blocking
deep CPU package C-states (regardless of whether Intel ME is enabled or
disabled).

Export intel_gsc_idle_msg_enable() and call it from intel_engine_resume()
as well so both registers are re-programmed on GT reset and S3 resume.

Fixes: 67b5655b2e71 ("drm/i915/mtl: Enable Idle Messaging for GSC CS")
Cc: stable@vger.kernel.org
Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18084
Signed-off-by: Ward Vandewege <ward@jhvc.com>
---
v2:
- Keep intel_gsc_idle_msg_enable() in intel_engine_pm.c instead of moving
  it to engine_fake_wa_init(), make it non-static, and call it from
  intel_engine_resume() as well (Vinay).

Tested v2 on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles: GT1
RC6 ~100% and CPU PC8 ~70-77% after both resumes.

Note: My address is not yet on the CI allowlist, so Patchwork will not
auto-trigger CI; a manual retest from a Patchwork project owner would be
appreciated once v2 looks good.

Note: An AI coding assistant was used to assist with source analysis and
drafting; all drm-tip builds, S3 cycles, and hardware measurements were
run and verified on physical hardware by the author.

 drivers/gpu/drm/i915/gt/intel_engine_cs.c | 1 +
 drivers/gpu/drm/i915/gt/intel_engine_pm.c | 2 +-
 drivers/gpu/drm/i915/gt/intel_engine_pm.h | 1 +
 3 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/gt/intel_engine_cs.c b/drivers/gpu/drm/i915/gt/intel_engine_cs.c
index 7d0bcf64165b..be9bb63879db 100644
--- a/drivers/gpu/drm/i915/gt/intel_engine_cs.c
+++ b/drivers/gpu/drm/i915/gt/intel_engine_cs.c
@@ -1574,6 +1574,7 @@ int intel_engine_resume(struct intel_engine_cs *engine)
 {
 	intel_engine_apply_workarounds(engine);
 	intel_engine_apply_whitelist(engine);
+	intel_gsc_idle_msg_enable(engine);
 
 	return engine->resume(engine);
 }
diff --git a/drivers/gpu/drm/i915/gt/intel_engine_pm.c b/drivers/gpu/drm/i915/gt/intel_engine_pm.c
index 26196a57041e..74b810f07837 100644
--- a/drivers/gpu/drm/i915/gt/intel_engine_pm.c
+++ b/drivers/gpu/drm/i915/gt/intel_engine_pm.c
@@ -17,7 +17,7 @@
 #include "shmem_utils.h"
 #include "intel_gt_regs.h"
 
-static void intel_gsc_idle_msg_enable(struct intel_engine_cs *engine)
+void intel_gsc_idle_msg_enable(struct intel_engine_cs *engine)
 {
 	struct drm_i915_private *i915 = engine->i915;
 
diff --git a/drivers/gpu/drm/i915/gt/intel_engine_pm.h b/drivers/gpu/drm/i915/gt/intel_engine_pm.h
index 1d97c435a015..492b639ea195 100644
--- a/drivers/gpu/drm/i915/gt/intel_engine_pm.h
+++ b/drivers/gpu/drm/i915/gt/intel_engine_pm.h
@@ -106,6 +106,7 @@ intel_engine_create_kernel_request(struct intel_engine_cs *engine)
 }
 
 void intel_engine_init__pm(struct intel_engine_cs *engine);
+void intel_gsc_idle_msg_enable(struct intel_engine_cs *engine);
 
 void intel_engine_reset_pinned_contexts(struct intel_engine_cs *engine);
 
-- 
2.47.3

