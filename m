Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B33606A326
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 08:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnlVL6qa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9075810FBFC;
	Tue, 15 Dec 2026 08:04:45 +0000 (UTC)
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com
 [209.85.222.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5AA310FB6F
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 01:27:33 +0000 (UTC)
Received: by mail-qk1-f176.google.com with SMTP id
 af79cd13be357-94c649bfeb0so18662185a.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 17:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797298053; x=1797902853; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=acMnzeaT9x56v8147+0TdmiRo8P4Q2J/1DjqiLwZcYc=;
 b=VnlVL6qa3Esl09AG+KR5WYI+VwqaLSdePKCr3VjHgGaNzXH6fJr2Yw3g+4T31CQE3T
 92WvYCNJ7v/n0qv4ZW5h5ZpOF34WCcB+CfmrAfhloOxZsEYTFvqakITDkryofXTzSNiy
 lQc0Xao4nTYlrvYw5vHVhGkMayq/ouwfw5UMabAC1lWG9WGQWuEOgljt8589TDDMHVO1
 7biyfE6HoqaQK//5L82IFpKXztr/aUIDhjcGjwVZwY+FG6fcqmNU7ok564OVqWwQtfA7
 mNL5k6o00GnFhbGrryNZ3mD613psiofZTWk9vxiOIctnOfg+bem38DYiBQ8LHRs2Ogzi
 XXHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797298053; x=1797902853;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=acMnzeaT9x56v8147+0TdmiRo8P4Q2J/1DjqiLwZcYc=;
 b=lMpDd22Y2hgfHsYos364oLI7tvWj1OmrnKP26G1JA27zQ1LMgAWmB6exQWdovwLQIU
 BJ+hwF0zBx6EiTB0OtLY/y+DXOCZAZxRwORfWhRswDLRmAB8Re/4+Xy/H8D9wkKbW5v3
 ogLn7Gl0GpvG/H8DO4jRjAVv+6IDuki7+GZ+kljTl56oSsOTt2RVm7fgBaX8AHjLsRF9
 vUzUq7SDxBW8h8svJU9mDJ+ceJNI1ZM2bRYpBNGtlceZuA3h+p9opr1HR/YF65AnQajv
 Pw1wYgy34AIgbbjpB4ggDWjba0sqqfysyNEQDoJNcOF+rKdTsymXMDNn265jPMFAChkI
 PIoA==
X-Gm-Message-State: APuU4Z8po277KgERMOU0b7UR3AFWiHcinUYCHeajYe5utqw8hw2WvMOS
 x3Vyn4pALxt6eok2Uacz2vfr0VOhsQOiczWBDEfRFV0Yd2UJbgka5F9B
X-Gm-Gg: AZFdTZdEOHP80z1ThP9T2ot4BXMe3xPQaXsTOTGfyHFWTwgOFzWJys89McQGfXZXORV
 tSFVBKfvSr72Y42MLO4NB+3/KJKihj/67dtrDTSIBdHq7yqGhmaiQrl2K/qYPNL4KdKiz3cD8JK
 jKmLViCAhd1ZhalJzzBYj0Il++HwXwMklxM6nAP6ca/3iALcjjYjtlTrOMZQmIfLTP9uCilTxwa
 W4h+SbT8/M9KUPOj2uI8cx6Au+GIgY9sy0owEVbS58NLW7mhYLfuctxBd3lM0XWujzJ2wfLZiUC
 7tF+V3nQYWjmjwuhDRfQZnQ44VDYLMSDGTkbGFlLBhV3pTN3EnhVhqJx2Rao2dPSkpDwsx5XvZH
 CFZ8zknRUc8pNwYe0fQE1GbICZeWfBNtJuW9EhEDRUgPLLxRPd0xAbfTLt3Oj3gj5BN7Ds6S9xx
 sGjkOv9dM9LOZV/8quda8Uqj88rKPaYjEwBV4+30Kd7PcE2lcuzRVvsl1+Hm51F+oXHo6INxAO2
 7TzFKGkGXPZlmn7PknLE1I4ZHMVwsbO8sMTL0/aU0WEDQxCDUAPs9L4Hay7no94wOyfgwVIHff2
 S8cy7ZWi+x1mpIO01a72McM7ALqTERR7r2GHBOTq12bTchfvCwmUUjlGCP2MNL9E2rpDlil7M4G
 FbKffE4yltEC7RhSdEAd/MEBSNumFTV5RxTQweff5TCkOO85noWZ7izUBPU4FBi9ErivgVjpJE5
 /5L8NOng==
X-Received: by 2002:a05:620a:2945:b0:949:7bf4:3b47 with SMTP id
 af79cd13be357-94b0022847emr1627030785a.27.1797298052591; 
 Mon, 14 Dec 2026 17:27:32 -0800 (PST)
Received: from freyja.local (dynamic-acs-24-101-237-33.zoominternet.net.
 [24.101.237.33]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94cad73065fsm55183485a.21.2026.12.14.17.27.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 17:27:32 -0800 (PST)
From: Alexandre Bury <alexandre.bury@gmail.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, rodrigo.vivi@intel.com,
 uma.shankar@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, airlied@gmail.com, simona@ffwll.ch,
 ville.syrjala@linux.intel.com, jani.nikula@linux.intel.com,
 chaitanya.kumar.borah@intel.com, ankit.k.nautiyal@intel.com
Subject: [PATCH 2/3] drm/i915/hdmi: Allow fastset for AVI,
 SPD and vendor infoframe changes
Date: Mon, 14 Dec 2026 20:27:26 -0500
Message-ID: <20261215012727.785000-3-alexandre.bury@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215012727.785000-1-alexandre.bury@gmail.com>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:04:33 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On HDMI, any change in the AVI, SPD or vendor infoframe forces a full
modeset, which blanks some sinks for seconds. Two common cases:

- Setting the "content type" connector property, which only changes the
  content type and IT content fields of the AVI infoframe, as gamescope
  does when it starts.
- The first commit after boot, if the firmware sends other infoframes
  than i915 computes: e.g. AVI only, or an AVI infoframe that differs
  in scan mode, active aspect or RGB quantization range. i915 also sends
  the vendor infoframe to sinks whose EDID has an HF-VSDB or HF-SCDB, or sets
  HDMI_Video_present, even for VIC 0 without 3D.

The transcoder can send new infoframes without a modeset, so program
the change instead. On DDI platforms, let a fastset turn these
infoframes on or off and change their data, and write those that
changed in intel_hdmi_fastset_infoframes(), which now runs in the vblank
evasion critical section. Writing one turns its DIP off while the data
is loaded, as hsw_write_infoframe() always does ("Data should be loaded
before enabling the transmission through the DIP type enable bit",
VIDEO_DIP_DATA), so the sink may miss one transmission of it. The
post-commit state checker still compares all the infoframes with the
hardware.

Rewrite the HDR (DRM) infoframe the same way, only if its data changed,
so that a fastset that changes no infoframe doesn't touch the DIPs. Its
enable bit still can't change on a fastset.

This also makes fastsets of the "aspect ratio", "Colorspace" and
"Broadcast RGB" connector properties, as
intel_digital_connector_atomic_check() already intends. A new AVI
quantization range or colorimetry is then written in the same critical
section as the CSC change.

Only HDMI outputs are affected: DP and LSPCON outputs don't have the
INTEL_OUTPUT_HDMI type. Platforms without DDI keep requiring a full
modeset, as intel_hdmi_fastset_infoframes() only handles the DIP
registers of DDI platforms.

Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18095
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Alexandre Bury <alexandre.bury@gmail.com>
---
 drivers/gpu/drm/i915/display/intel_display.c |  20 +++-
 drivers/gpu/drm/i915/display/intel_hdmi.c    | 104 +++++++++++++++----
 drivers/gpu/drm/i915/display/intel_hdmi.h    |   1 +
 3 files changed, 99 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 008c593aa..c6b35c1e6 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -5253,6 +5253,7 @@ intel_pipe_config_compare(const struct intel_crtc_state *current_config,
 	struct intel_crtc *crtc = to_intel_crtc(pipe_config->uapi.crtc);
 	struct drm_printer p;
 	u32 exclude_infoframes = 0;
+	u32 fastset_infoframes = 0;
 	bool ret = true;
 
 	if (fastset)
@@ -5607,11 +5608,22 @@ intel_pipe_config_compare(const struct intel_crtc_state *current_config,
 	if (current_config->vrr.enable || pipe_config->vrr.enable)
 		exclude_infoframes |= intel_hdmi_infoframe_enable(DP_SDP_ADAPTIVE_SYNC);
 
-	PIPE_CONF_CHECK_X_WITH_MASK(infoframes.enable, ~exclude_infoframes);
+	/* rewritten on the live transcoder by intel_hdmi_fastset_infoframes() */
+	if (fastset)
+		fastset_infoframes = intel_hdmi_fastset_infoframes_mask(pipe_config);
+
+	PIPE_CONF_CHECK_X_WITH_MASK(infoframes.enable,
+				    ~(exclude_infoframes | fastset_infoframes));
 	PIPE_CONF_CHECK_X(infoframes.gcp);
-	PIPE_CONF_CHECK_INFOFRAME(avi);
-	PIPE_CONF_CHECK_INFOFRAME(spd);
-	PIPE_CONF_CHECK_INFOFRAME(hdmi);
+	if (!(fastset_infoframes &
+	      intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_AVI)))
+		PIPE_CONF_CHECK_INFOFRAME(avi);
+	if (!(fastset_infoframes &
+	      intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_SPD)))
+		PIPE_CONF_CHECK_INFOFRAME(spd);
+	if (!(fastset_infoframes &
+	      intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_VENDOR)))
+		PIPE_CONF_CHECK_INFOFRAME(hdmi);
 	if (!fastset) {
 		PIPE_CONF_CHECK_INFOFRAME(drm);
 		PIPE_CONF_CHECK_DP_AS_SDP(as_sdp);
diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.c b/drivers/gpu/drm/i915/display/intel_hdmi.c
index f98d574a9..0d60e36e6 100644
--- a/drivers/gpu/drm/i915/display/intel_hdmi.c
+++ b/drivers/gpu/drm/i915/display/intel_hdmi.c
@@ -1237,28 +1237,82 @@ static void vlv_set_infoframes(struct intel_encoder *encoder,
 			      &crtc_state->infoframes.hdmi);
 }
 
+/**
+ * intel_hdmi_fastset_infoframes_mask - infoframes that a fastset can change
+ * @crtc_state: the new CRTC state
+ *
+ * Returns: the infoframes.enable bits of the infoframes that
+ * intel_hdmi_fastset_infoframes() can turn on or off and rewrite on the live
+ * transcoder, so that a change in them doesn't need a full modeset. The data
+ * of the HDR (DRM) infoframe can change on any fastset, but not its enable bit.
+ */
+u32 intel_hdmi_fastset_infoframes_mask(const struct intel_crtc_state *crtc_state)
+{
+	struct intel_display *display = to_intel_display(crtc_state);
+
+	if (!HAS_DDI(display) ||
+	    !intel_crtc_has_type(crtc_state, INTEL_OUTPUT_HDMI))
+		return 0;
+
+	return intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_AVI) |
+		intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_SPD) |
+		intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_VENDOR);
+}
+
+static bool infoframe_is_enabled(const struct intel_crtc_state *crtc_state,
+				 unsigned int type)
+{
+	return crtc_state->infoframes.enable & intel_hdmi_infoframe_enable(type);
+}
+
+static void hsw_update_infoframe(struct intel_encoder *encoder,
+				 const struct intel_crtc_state *old_crtc_state,
+				 const struct intel_crtc_state *new_crtc_state,
+				 enum hdmi_infoframe_type type,
+				 const union hdmi_infoframe *old_frame,
+				 const union hdmi_infoframe *new_frame)
+{
+	struct intel_display *display = to_intel_display(encoder);
+	bool was_enabled = infoframe_is_enabled(old_crtc_state, type);
+	bool is_enabled = infoframe_is_enabled(new_crtc_state, type);
+	intel_reg_t reg;
+
+	if (was_enabled == is_enabled &&
+	    (!is_enabled || memcmp(old_frame, new_frame, sizeof(*new_frame)) == 0))
+		return;
+
+	if (!is_enabled) {
+		reg = HSW_TVIDEO_DIP_CTL(display, new_crtc_state->cpu_transcoder);
+		intel_de_rmw(display, reg, hsw_infoframe_enable(type), 0);
+		intel_de_posting_read(display, reg);
+		return;
+	}
+
+	/* turns the infoframe off while it writes the data, then back on */
+	intel_write_infoframe(encoder, new_crtc_state, type, new_frame);
+}
+
 static void hsw_fastset_infoframes(struct intel_encoder *encoder,
+				   const struct intel_crtc_state *old_crtc_state,
 				   const struct intel_crtc_state *crtc_state,
 				   const struct drm_connector_state *conn_state)
 {
-	struct intel_display *display = to_intel_display(encoder);
-	intel_reg_t reg = HSW_TVIDEO_DIP_CTL(display,
-					    crtc_state->cpu_transcoder);
-	u32 val = intel_de_read(display, reg);
-
-	if ((crtc_state->infoframes.enable &
-		intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_DRM)) == 0 &&
-			(val & VIDEO_DIP_ENABLE_DRM_GLK) == 0)
-		return;
-
-	val &= ~(VIDEO_DIP_ENABLE_DRM_GLK);
-
-	intel_de_write(display, reg, val);
-	intel_de_posting_read(display, reg);
-
-	intel_write_infoframe(encoder, crtc_state,
-			      HDMI_INFOFRAME_TYPE_DRM,
-			      &crtc_state->infoframes.drm);
+	hsw_update_infoframe(encoder, old_crtc_state, crtc_state,
+			     HDMI_INFOFRAME_TYPE_AVI,
+			     &old_crtc_state->infoframes.avi,
+			     &crtc_state->infoframes.avi);
+	hsw_update_infoframe(encoder, old_crtc_state, crtc_state,
+			     HDMI_INFOFRAME_TYPE_SPD,
+			     &old_crtc_state->infoframes.spd,
+			     &crtc_state->infoframes.spd);
+	hsw_update_infoframe(encoder, old_crtc_state, crtc_state,
+			     HDMI_INFOFRAME_TYPE_VENDOR,
+			     &old_crtc_state->infoframes.hdmi,
+			     &crtc_state->infoframes.hdmi);
+	hsw_update_infoframe(encoder, old_crtc_state, crtc_state,
+			     HDMI_INFOFRAME_TYPE_DRM,
+			     &old_crtc_state->infoframes.drm,
+			     &crtc_state->infoframes.drm);
 }
 
 /**
@@ -1266,14 +1320,20 @@ static void hsw_fastset_infoframes(struct intel_encoder *encoder,
  * @state: the atomic state of the fastset
  * @crtc: the CRTC
  *
- * Rewrites the HDR (DRM) infoframe of the HDMI output of @crtc. Called in the
- * vblank evasion critical section, so that no vblank falls between the
- * infoframe writes and the pipe register writes of the fastset.
+ * Turns on or off and rewrites the AVI, SPD and vendor infoframes that the
+ * fastset changes, and rewrites the HDR (DRM) infoframe if its data changed, of
+ * the HDMI output of @crtc. intel_pipe_config_compare() only lets a fastset
+ * turn on or off those in intel_hdmi_fastset_infoframes_mask(), and change
+ * their data and that of the HDR infoframe. Called in the vblank evasion
+ * critical section, so that no vblank falls between the infoframe writes and
+ * the pipe register writes of the fastset.
  */
 void intel_hdmi_fastset_infoframes(struct intel_atomic_state *state,
 				   struct intel_crtc *crtc)
 {
 	struct intel_display *display = to_intel_display(state);
+	const struct intel_crtc_state *old_crtc_state =
+		intel_atomic_get_old_crtc_state(state, crtc);
 	const struct intel_crtc_state *crtc_state =
 		intel_atomic_get_new_crtc_state(state, crtc);
 	const struct drm_connector_state *conn_state;
@@ -1289,7 +1349,7 @@ void intel_hdmi_fastset_infoframes(struct intel_atomic_state *state,
 			continue;
 
 		hsw_fastset_infoframes(to_intel_encoder(conn_state->best_encoder),
-				       crtc_state, conn_state);
+				       old_crtc_state, crtc_state, conn_state);
 	}
 }
 
diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.h b/drivers/gpu/drm/i915/display/intel_hdmi.h
index f94a1fcf0..0b1dd852b 100644
--- a/drivers/gpu/drm/i915/display/intel_hdmi.h
+++ b/drivers/gpu/drm/i915/display/intel_hdmi.h
@@ -45,6 +45,7 @@ u32 intel_hdmi_infoframes_enabled(struct intel_encoder *encoder,
 u32 intel_hdmi_infoframe_enable(unsigned int type);
 void intel_hdmi_read_gcp_infoframe(struct intel_encoder *encoder,
 				   struct intel_crtc_state *crtc_state);
+u32 intel_hdmi_fastset_infoframes_mask(const struct intel_crtc_state *crtc_state);
 void intel_hdmi_fastset_infoframes(struct intel_atomic_state *state,
 				   struct intel_crtc *crtc);
 void intel_read_infoframe(struct intel_encoder *encoder,
-- 
2.56.1

