Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EFA606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=2RidGKe7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D85E9112715;
	Fri, 11 Dec 2026 06:58:21 +0000 (UTC)
Received: from mail-4321.protonmail.ch (mail-4321.protonmail.ch [185.70.43.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DEB721126DE
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
 s=protonmail; t=1796972215; x=1797231415;
 bh=5NBtCydEy2hSxBJ/sq9zA+ADoLG4GQcu/6+Ly5iUZFw=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=2RidGKe7nCxqrpAHOGtvnK1kYh4/7xCI2Mn2jDtDZ07wC1r9PZSNKkULjobb0pmxY
 7EV28da3dRjFwPNXjcGJRU+ZpsChwGYOquK8LvWnEhaYgTZgyh0aMzW3UKbUcy3iqF
 r2/91UBOROPcC4BoZ1dfYnUUdgl658OGpJ4urG1PzuqfLYFn4xGoY6aYy2H5Mmzjtp
 CR2c61pkttVUN4UeuD1M6YnEE38cfohqrFCd+vq+M3k3T/KyRX0aDzKmzr5jyFYsiv
 n2SMMTQbrOSPqkMalAfyuMJik6iNp9jUzo3pci4PVww/Hlay4GwudUtPkmuFh9+7Yh
 //nGdo1IffLrQ==
X-Pm-Submission-Id: 4jm0jv4Jk7z1DDrM
From: "Beat M. Liechti" <beat@softbase.tech>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Federico Amedeo Izzo <federico@izzo.pro>,
 Zhongyuan Zhang <zhongyuan026@gmail.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, "Beat M. Liechti" <beat@softbase.tech>,
 stable@vger.kernel.org
Subject: [PATCH v3 1/2] drm/msm/dpu: don't reassign resources on color
 management changes
Date: Fri, 11 Dec 2026 07:56:31 +0100
Message-ID: <20261211065643.14520-2-beat@softbase.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211065643.14520-1-beat@softbase.tech>
References: <20261211065643.14520-1-beat@softbase.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 39a750ff5fc9 ("drm/msm/dpu: Add DSPP GC driver to provide
GAMMA_LUT DRM property"), dpu_crtc_atomic_check() releases and reserves
the hardware blocks of a CRTC whenever color_mgmt_changed is set, not
only on a modeset. A commit that merely replaces the GAMMA_LUT or CTM
blob of an active CRTC can therefore move that CRTC to a different
CTL/LM pair without disabling and re-enabling the pipeline, and the
hardware keeps scanning out through blocks the driver no longer
considers in use.

This is easy to hit with GNOME/mutter on a laptop driving an external
display: closing the lid disables the eDP CRTC, and in the same atomic
commit mutter sets new color blobs on the still active HDMI CRTC. With
drm.debug enabled, dpu_rm_reserve() moves the HDMI CRTC from CTL_1 to
the just released CTL_0 while its encoder is neither disabled nor
re-enabled. A few seconds later the display SMMU reports context faults
at the refresh rate and the external screen fills with garbage. Opening
the lid again leads to a stream of "vblank timeout" and "frame done
timeout" errors and the machine has to be power cycled.

Color management affects the topology in only one way: DSPP blocks are
requested when either CTM or GAMMA_LUT is set. Stop reallocating
resources on a bare color_mgmt_changed, and instead require a full
modeset in dpu_crtc_check_mode_changed() when CTM or GAMMA_LUT gets set
on a CRTC that had neither, as only then DSPPs have to be reserved.
Clearing them needs no modeset: the CRTC keeps its DSPPs until the next
modeset, which is harmless.

Don't set allow_modeset here: if userspace did not allow a modeset, the
atomic core rejects the commit instead of the CRTC being silently moved
to other blocks.

Fixes: 39a750ff5fc9 ("drm/msm/dpu: Add DSPP GC driver to provide GAMMA_LUT DRM property")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Beat M. Liechti <beat@softbase.tech>
---

Notes:
    Changes in v3:
    - Require a modeset only when CTM or GAMMA_LUT gets enabled, not when
      it gets disabled (Dmitry)
    - Drop the verbose code comments (Dmitry)
    - Link to v2: https://lore.kernel.org/r/20261101122943.8155-2-beat@softbase.tech
    
    Changes in v2:
    - Don't set allow_modeset on behalf of userspace; only set mode_changed
      and let drm_atomic_check_only() reject commits that did not allow a
      modeset (Dmitry)
    - New patch 2/2 removes the CTM-only allow_modeset hack from
      msm_atomic_check(), which is redundant with this check (Sashiko review)
    - Link to v1: https://lore.kernel.org/r/20261101095754.33840-1-beat@softbase.tech
    
    Testing: ThinkPad T14s Gen 6 (X1E78100), GNOME 50 / mutter on Wayland,
    LG 4K60 monitor on the HDMI port (DP to HDMI bridge), logind set to not
    suspend on lid close while on external power. Without this patch every
    lid close reproduces the corruption and hang described above. With v2,
    closing and opening the lid, toggling Night Light and changing the
    color profile produced no SMMU faults, vblank timeouts or frame done
    timeouts, and with drm.debug=0x16 no commit was rejected for requiring
    a modeset.
    
    v3 was retested on the same machine (7.0.0-48 Ubuntu kernel with both
    patches): lid close/open, Night Light toggled with the lid open and
    closed, and switching the color profiles of both outputs. No SMMU
    faults or timeouts, no visual problems, and with drm.debug=0x16 no
    commit was rejected for requiring a modeset. On msm-next the series
    has been compile tested (W=1, no new warnings).
    
    The root cause analysis of the drm.debug trace, the fix and the
    changelog were developed with an AI coding assistant (Claude by
    Anthropic). I reviewed the change and tested it on the hardware above.

 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 42d0a529b..db82c65b4 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -1516,6 +1516,12 @@ int dpu_crtc_check_mode_changed(struct drm_crtc_state *old_crtc_state,
 	    (!clone_mode_requested && clone_mode_enabled))
 		new_crtc_state->mode_changed = true;
 
+	/* CTM and GAMMA_LUT need DSPPs, which are only reserved on modeset */
+	if (new_crtc_state->enable &&
+	    !old_crtc_state->ctm && !old_crtc_state->gamma_lut &&
+	    (new_crtc_state->ctm || new_crtc_state->gamma_lut))
+		new_crtc_state->mode_changed = true;
+
 	return 0;
 }
 
@@ -1535,8 +1541,7 @@ static int dpu_crtc_atomic_check(struct drm_crtc *crtc,
 	bool needs_dirtyfb = dpu_crtc_needs_dirtyfb(crtc_state);
 
 	/* don't reallocate resources if only ACTIVE has beeen changed */
-	if (crtc_state->mode_changed || crtc_state->connectors_changed ||
-	    crtc_state->color_mgmt_changed) {
+	if (crtc_state->mode_changed || crtc_state->connectors_changed) {
 		rc = dpu_crtc_assign_resources(crtc, crtc_state);
 		if (rc < 0)
 			return rc;
-- 
2.53.0

