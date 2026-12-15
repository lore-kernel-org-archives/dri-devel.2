Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3DF606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXHtYpQX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 113B710FDB0;
	Tue, 15 Dec 2026 11:10:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5630B10FDB0;
 Tue, 15 Dec 2026 11:09:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1718B423C1;
 Tue, 15 Dec 2026 11:09:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797332999;
 b=elz6gEw2box460dvw/A4q9VQVNEn8pskSV2PycWqOFiae9Lj2Y7ZE9fXNTmfPsp4ZUyT
 CWPcJZ8P2X34By4ujuyUApKCvmxiAeq8qjd8/0FLnYXWaZTPPEzRg7uRYavfXN6s3KRN9
 ox7kQQb0OsAPoeC7vdEdVpLgmGDznBBOoJSXsDR41q6btuoxJBd7/CIepM7Bf+vTxJ8Tq
 9APqh6HLm1d3Otmahz9VgW8gP1m5RXtLcn5i2+VoiqBZDX6kJDNVgOHroLbqP+ZACMP8i
 OsuxrRCEABK/NhfQrERQEwGERNGjEFt8m8vruWjP82PhTq//2Q8xQnP8/rpERY/LfKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797332999;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=KYyoRjsm8e2Qs9XXihf5qJVpvcn7+c2yBeZVedbCHdQ=;
 b=g8eoRRjMFUh4IKUCvnwVrX+qunMclfyf0Ub4oz14MSA3YrbsOc25LKJUFdHp3hmghjGU
 xPwRN0eUpUJlVmashmAPtzlcV7f74ZPxgTEcVIMrsMCXsbuhdvBYKJ41Z/rF8/Qf7AN71
 ImenqYgEUFkzoCxH5IEKstTiiFDLNXOSK68HMkrOQTDStdmG4rTnU40CoujF5b8yGHRvI
 p8i1hGuQdQw2DyBm5sdBVE+mBHSJTLqXpmFN112fjyUOyZZR85WXRQGtN+OEQLMl16rLn
 fj1ZWe3vdWzSYfypChIAn84dR0joiCNYEgBKDwgmx/lFvRsZRh12RXqbCd7IYQmY2ag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 329641F01565;
 Tue, 15 Dec 2026 11:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797332998;
 bh=KYyoRjsm8e2Qs9XXihf5qJVpvcn7+c2yBeZVedbCHdQ=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=DXHtYpQX8ISEn/qCqAu1nl7DyLrMSSXRE99KyiqqG4dHeEJex0GCry6ys5FZ1RkJ1
 F+ZtZQBn5f1fOibmpoY4ToWdeOj9Ct1SEdJftQ2A5D3vP7osxCVqJvruWa+2c0d9J1
 BRN5sL0i8XisG19+PY5S/kX6X4kLWAllduH7hqc1qJq49dUys7GumNOIJAjZHTW/L4
 BbtRveYPdnQX98Z0ltPCD9W1jxv8TAp6bHx1UqrMLC3JfCN3pTdPO3ZRqXinE7gKQm
 Pw737Xj/lgTH8VubqtyMeGpR0hZGAD2wAyvVakxy25OCC4nXPhqb69v+GkUyZ8myBH
 0EvRbuYUba5UQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B7840540B3;
 Tue, 15 Dec 2026 11:09:57 +0000 (UTC)
From: =?utf-8?q?Andr=C3=A9_Jerleke_via_B4_Relay?=
 <devnull+andre.nadox.se@kernel.org>
Date: Tue, 15 Dec 2026 12:09:55 +0100
Subject: [PATCH] drm/i915: Avoid a modeset at boot if only the SSC of the
 eDP PLL differs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-i915-edp-ssc-v1-1-24763ef7a783@nadox.se>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz7VURyENXKXqAMEUMwCK2wopy
 t0JdHzD/wmUo7BCWyWI/BOVdSmgWwVh6pY3owzFYO7GkSGL0lCNPGyoGtCRsw/ve+pGgpJskUf
 Zr93z9bd++5nD53xAzgdBAHF3cAAAAA==
X-Change-ID: 20261214-i915-edp-ssc-6164788b1af1
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Uma Shankar <uma.shankar@intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Jerleke?= <andre@nadox.se>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797332996; l=11275;
 i=andre@nadox.se; s=20261214; h=from:subject:message-id;
 bh=qdutbiW80cabhqg1AFTqS7vWxxZOLfZ0iSE4dg9UrBE=;
 b=tjO7uCpMrxLWtE4gm4nOJjH6ynM8dbdCNXvfXg13war7vfU6ZCbvXBHy0JrkUzTBebEPfBhy4
 +mcrlJ15YImBhpEwUTapNT1CEg25dfeerZQ96f8M+cWOs2FeJzi5ixv
X-Developer-Key: i=andre@nadox.se; a=ed25519;
 pk=zdBmHvbvz6IHNfuYxvu6VS/9FTpJ+Am188Habh4YLsQ=
X-Endpoint-Received: by B4 Relay for andre@nadox.se/20261214 with auth_id=1879
X-Original-From: =?utf-8?q?Andr=C3=A9_Jerleke?= <andre@nadox.se>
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
Reply-To: andre@nadox.se
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: André Jerleke <andre@nadox.se>

On gen9, the GOP may enable the spread spectrum clock (SSC) on the DPLL
of the eDP panel. It then scales the M/N values up by 0.25% to make up
for the lower average link clock. i915 never enables SSC with these
PLLs, so dpll_hw_state and dp_m_n don't match, and the first commit
needs a full modeset. The panel turns off and on again, even though it
already gets the right mode.

On my ThinkPad X1 Carbon Gen 6 (Kaby Lake-R) that takes about a second:

  ctrl1:  0x13 (GOP), 0x3 (i915)
  link_m: 477905 (GOP), 476713 (i915), 476713 * 1.0025 = 477905

If that's the only difference, keep the PLL and the M/N values from the
GOP.

If the same commit needs a full modeset anyway because of a CDCLK
change, release the DPLL, so that the panel gets a new one without SSC
like before.

A later modeset that doesn't compute a new state for the pipe, for
example if a dock gets plugged in, enables the PLL with SSC again. Set
DP_SPREAD_AMP_0_5 in the panel in that case.

Tested on that laptop with 7.3.8: boot with and without a dock with two
MST displays, plugging the dock in and out, closing the lid, and
suspend. There were no state mismatches. I don't have any other gen9
hardware to test with.

I worked this out together with an AI assistant, Claude Code. It was
used for debugging, for reading the logs, and for writing the patch and
this text. I made the decisions, reviewed the code myself, and tested it
on my laptop.

Signed-off-by: André Jerleke <andre@nadox.se>
---
 drivers/gpu/drm/i915/display/intel_display.c       | 78 +++++++++++++++++++++-
 .../gpu/drm/i915/display/intel_dp_link_training.c  | 19 +++++-
 .../gpu/drm/i915/display/intel_dp_link_training.h  |  3 +-
 drivers/gpu/drm/i915/display/intel_dp_mst.c        |  2 +-
 4 files changed, 95 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 19caae633..e24df22a8 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -5060,6 +5060,64 @@ intel_compare_link_m_n(const struct intel_link_m_n *m_n,
 		m_n->link_n == m2_n2->link_n;
 }
 
+/*
+ * The GOP may enable the spread spectrum clock on eDP, and then scales M/N up
+ * to make up for the lower average link clock (0.5% downspread, so 0.25% on
+ * average). We never enable SSC with these PLLs. If that is the only
+ * difference, the panel already gets the dotclock we want and there's no need
+ * to turn it off and on again.
+ */
+static bool skl_edp_ssc_matches(const struct intel_crtc_state *old_crtc_state,
+				const struct intel_crtc_state *new_crtc_state)
+{
+	struct intel_display *display = to_intel_display(new_crtc_state);
+	const struct skl_dpll_hw_state *old_pll = &old_crtc_state->dpll_hw_state.skl;
+	const struct skl_dpll_hw_state *new_pll = &new_crtc_state->dpll_hw_state.skl;
+	const struct intel_link_m_n *old_m_n = &old_crtc_state->dp_m_n;
+	const struct intel_link_m_n *new_m_n = &new_crtc_state->dp_m_n;
+	u32 link_m, data_m;
+
+	if (DISPLAY_VER(display) != 9 || display->platform.broxton)
+		return false;
+
+	if (!old_crtc_state->hw.active || !new_crtc_state->hw.active ||
+	    !intel_crtc_has_type(old_crtc_state, INTEL_OUTPUT_EDP) ||
+	    !intel_crtc_has_type(new_crtc_state, INTEL_OUTPUT_EDP))
+		return false;
+
+	if (old_pll->ctrl1 != (new_pll->ctrl1 | DPLL_CTRL1_SSC(0)) ||
+	    new_pll->ctrl1 & (DPLL_CTRL1_SSC(0) | DPLL_CTRL1_HDMI_MODE(0)))
+		return false;
+
+	if (old_m_n->tu != new_m_n->tu ||
+	    old_m_n->data_n != new_m_n->data_n ||
+	    old_m_n->link_n != new_m_n->link_n)
+		return false;
+
+	/* + 0.25% */
+	link_m = new_m_n->link_m + new_m_n->link_m / 400;
+	data_m = new_m_n->data_m + new_m_n->data_m / 400;
+
+	/* allow for rounding differences */
+	return abs_diff(old_m_n->link_m, link_m) <= 16 &&
+		abs_diff(old_m_n->data_m, data_m) <= 256;
+}
+
+/* Keep the parts of the state that were ignored because of skl_edp_ssc_matches() */
+static void skl_edp_ssc_copy_state(const struct intel_crtc_state *old_crtc_state,
+				   struct intel_crtc_state *new_crtc_state)
+{
+	new_crtc_state->dpll_hw_state = old_crtc_state->dpll_hw_state;
+	new_crtc_state->dp_m_n = old_crtc_state->dp_m_n;
+	new_crtc_state->hw.pipe_mode.crtc_clock =
+		old_crtc_state->hw.pipe_mode.crtc_clock;
+	new_crtc_state->hw.adjusted_mode.crtc_clock =
+		old_crtc_state->hw.adjusted_mode.crtc_clock;
+
+	/* derived from crtc_clock, but the panel fitter may have changed */
+	intel_crtc_compute_pixel_rate(new_crtc_state);
+}
+
 static bool
 intel_compare_infoframe(const union hdmi_infoframe *a,
 			const union hdmi_infoframe *b)
@@ -5253,6 +5311,7 @@ intel_pipe_config_compare(const struct intel_crtc_state *current_config,
 	struct intel_crtc *crtc = to_intel_crtc(pipe_config->uapi.crtc);
 	struct drm_printer p;
 	u32 exclude_infoframes = 0;
+	bool keep_ssc = fastset && skl_edp_ssc_matches(current_config, pipe_config);
 	bool ret = true;
 
 	if (fastset)
@@ -5484,7 +5543,7 @@ intel_pipe_config_compare(const struct intel_crtc_state *current_config,
 	PIPE_CONF_CHECK_I(min_hblank);
 
 	if (HAS_DOUBLE_BUFFERED_M_N(display)) {
-		if (!fastset || !pipe_config->update_m_n)
+		if (!keep_ssc && (!fastset || !pipe_config->update_m_n))
 			PIPE_CONF_CHECK_M_N(dp_m_n);
 	} else {
 		PIPE_CONF_CHECK_M_N(dp_m_n);
@@ -5584,7 +5643,7 @@ intel_pipe_config_compare(const struct intel_crtc_state *current_config,
 		PIPE_CONF_CHECK_P(intel_dpll);
 
 	/* FIXME convert everything over the dpll_mgr */
-	if (display->dpll.mgr || HAS_GMCH(display))
+	if (!keep_ssc && (display->dpll.mgr || HAS_GMCH(display)))
 		PIPE_CONF_CHECK_PLL(dpll_hw_state);
 
 	PIPE_CONF_CHECK_X(dsi_pll.ctrl);
@@ -5593,7 +5652,7 @@ intel_pipe_config_compare(const struct intel_crtc_state *current_config,
 	if (display->platform.g4x || DISPLAY_VER(display) >= 5)
 		PIPE_CONF_CHECK_I(pipe_bpp);
 
-	if (!fastset || !pipe_config->update_m_n) {
+	if (!keep_ssc && (!fastset || !pipe_config->update_m_n)) {
 		PIPE_CONF_CHECK_I(hw.pipe_mode.crtc_clock);
 		PIPE_CONF_CHECK_I(hw.adjusted_mode.crtc_clock);
 	}
@@ -5836,6 +5895,15 @@ int intel_modeset_all_pipes_late(struct intel_atomic_state *state,
 
 		intel_crtc_flag_modeset(crtc_state);
 
+		/*
+		 * The DPLL was kept because no modeset was needed so far.
+		 * Now there's no point in keeping SSC anymore, so release it
+		 * to get one that matches the new state.
+		 */
+		if (skl_edp_ssc_matches(intel_atomic_get_old_crtc_state(state, crtc),
+					crtc_state))
+			intel_dpll_release(state, crtc);
+
 		crtc_state->update_planes |= crtc_state->active_planes;
 		crtc_state->async_flip_planes = 0;
 		crtc_state->do_async_flip = false;
@@ -6789,6 +6857,10 @@ int intel_atomic_check(struct drm_device *dev,
 		    !intel_crtc_needs_fastset(new_crtc_state))
 			continue;
 
+		if (intel_crtc_needs_fastset(new_crtc_state) &&
+		    skl_edp_ssc_matches(old_crtc_state, new_crtc_state))
+			skl_edp_ssc_copy_state(old_crtc_state, new_crtc_state);
+
 		intel_crtc_state_dump(new_crtc_state, state,
 				      intel_crtc_needs_modeset(new_crtc_state) ?
 				      "modeset" : "fastset");
diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
index 1efc78b32..6446e58d1 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
@@ -32,6 +32,7 @@
 #include "intel_display.h"
 #include "intel_display_core.h"
 #include "intel_display_jiffies.h"
+#include "intel_display_regs.h"
 #include "intel_display_types.h"
 #include "intel_display_utils.h"
 #include "intel_dp.h"
@@ -1117,12 +1118,14 @@ static bool intel_dp_link_max_vswing_reached(struct intel_dp *intel_dp,
 
 void intel_dp_link_training_set_mode(struct intel_dp *intel_dp, int link_rate,
 				     bool is_vrr,
-				     bool pr_with_as_sdp_enable)
+				     bool pr_with_as_sdp_enable,
+				     bool ssc)
 {
 	u8 link_config[2];
 
 	link_config[0] = is_vrr ? DP_MSA_TIMING_PAR_IGNORE_EN : 0;
 	link_config[0] |= pr_with_as_sdp_enable ? DP_FIXED_VTOTAL_AS_SDP_EN_IN_PR_ACTIVE : 0;
+	link_config[0] |= ssc ? DP_SPREAD_AMP_0_5 : 0;
 	link_config[1] = drm_dp_is_uhbr_rate(link_rate) ?
 			 DP_SET_ANSI_128B132B : DP_SET_ANSI_8B10B;
 	drm_dp_dpcd_write_data(&intel_dp->aux, DP_DOWNSPREAD_CTRL, link_config, 2);
@@ -1137,6 +1140,17 @@ intel_dp_pr_with_as_sdp_enabled(struct intel_dp *intel_dp,
 		 intel_hdmi_infoframe_enable(DP_SDP_ADAPTIVE_SYNC));
 }
 
+/* We never enable SSC with these PLLs, but may have kept it from the GOP */
+static bool skl_edp_has_ssc(struct intel_dp *intel_dp,
+			    const struct intel_crtc_state *crtc_state)
+{
+	struct intel_display *display = to_intel_display(intel_dp);
+
+	return DISPLAY_VER(display) == 9 && !display->platform.broxton &&
+		intel_dp_is_edp(intel_dp) &&
+		crtc_state->dpll_hw_state.skl.ctrl1 & DPLL_CTRL1_SSC(0);
+}
+
 static void intel_dp_update_downspread_ctrl(struct intel_dp *intel_dp,
 					    const struct intel_crtc_state *crtc_state)
 {
@@ -1156,7 +1170,8 @@ static void intel_dp_update_downspread_ctrl(struct intel_dp *intel_dp,
 	intel_dp_link_training_set_mode(intel_dp,
 					crtc_state->port_clock,
 					crtc_state->vrr.in_range,
-					intel_dp_pr_with_as_sdp_enabled(intel_dp, crtc_state));
+					intel_dp_pr_with_as_sdp_enabled(intel_dp, crtc_state),
+					skl_edp_has_ssc(intel_dp, crtc_state));
 }
 
 void intel_dp_link_training_set_bw(struct intel_dp *intel_dp,
diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.h b/drivers/gpu/drm/i915/display/intel_dp_link_training.h
index 2930239f3..efe29a844 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_link_training.h
+++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.h
@@ -21,7 +21,8 @@ bool intel_dp_lttpr_transparent_mode_enabled(struct intel_dp *intel_dp);
 
 void intel_dp_link_training_set_mode(struct intel_dp *intel_dp,
 				     int link_rate, bool is_vrr,
-				     bool pr_with_as_sdp_enable);
+				     bool pr_with_as_sdp_enable,
+				     bool ssc);
 void intel_dp_link_training_set_bw(struct intel_dp *intel_dp,
 				   int link_bw, int rate_select, int lane_count,
 				   bool enhanced_framing, bool post_lt_adj_req);
diff --git a/drivers/gpu/drm/i915/display/intel_dp_mst.c b/drivers/gpu/drm/i915/display/intel_dp_mst.c
index 0d9f0b653..f3645a538 100644
--- a/drivers/gpu/drm/i915/display/intel_dp_mst.c
+++ b/drivers/gpu/drm/i915/display/intel_dp_mst.c
@@ -2236,7 +2236,7 @@ void intel_dp_mst_prepare_probe(struct intel_dp *intel_dp)
 
 	intel_dp_compute_rate(intel_dp, link_rate, &link_bw, &rate_select);
 
-	intel_dp_link_training_set_mode(intel_dp, link_rate, false, false);
+	intel_dp_link_training_set_mode(intel_dp, link_rate, false, false, false);
 	intel_dp_link_training_set_bw(intel_dp, link_bw, rate_select, lane_count,
 				      drm_dp_enhanced_frame_cap(intel_dp->dpcd), false);
 

---
base-commit: 9d7671a1aa63e3b9832013016faf2d3c1d3093a4
change-id: 20261214-i915-edp-ssc-6164788b1af1

Best regards,
--  
André Jerleke <andre@nadox.se>


