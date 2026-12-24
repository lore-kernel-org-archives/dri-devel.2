Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C9A606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 18:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=softbase.tech header.i=@softbase.tech header.a=rsa-sha256 header.s=protonmail header.b=T4EbmmRL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC77110F360;
	Thu, 24 Dec 2026 18:28:41 +0000 (UTC)
Received: from mail-43170.protonmail.ch (mail-43170.protonmail.ch
 [185.70.43.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7DB810F35B
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 18:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=softbase.tech;
 s=protonmail; t=1798136904; x=1798396104;
 bh=1qoCZ6/3rr/K1zspEORMuh1A1WR/8r0tAY2/p9GchYE=;
 h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=T4EbmmRLWhZZn0cLY4hspvdMz/wy3HzvghMrxDmM5mUXUL8yDa/pRI4Ushy35g5m4
 NM7phmXh6jQHHGNDxJZn/fdsQIaRi6FQuaOxS2Yw9WZqJyikPi5fKU/bs0LmOqZ/ec
 VFPeAcbL00jouXF8x4UB+fx7zSlD71o7EZoJZroP7RASUqoAa2LV9sQAhbsckBvuJ/
 34+paAf0ZGjltRGwjBLyjhVZjg5N65QSPmhZK+O/6SLXgYbxpFqOlBWWmgBHvmst3y
 Y8bILo4skpC1VIrHtk4lwg2aVWQDURgmwBnie9lF4bZ6/ddsZk+T9tdAznKyMfzr4W
 tcHaLo+fjUbrA==
X-Pm-Submission-Id: 4jwHRp6Ym6z1DF7h
From: "Beat M. Liechti" <beat@softbase.tech>
Date: Thu, 24 Dec 2026 19:28:16 +0100
Subject: [PATCH v5 3/4] drm/msm/dpu: don't reassign resources on color
 management changes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-dpu-no-resource-swap-v3-v5-3-986dfb46f037@softbase.tech>
References: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
In-Reply-To: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Federico Amedeo Izzo <federico@izzo.pro>, 
 Zhongyuan Zhang <zhongyuan026@gmail.com>, 
 Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>, 
 Tyler Baker <tyler.baker@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, "Beat M. Liechti" <beat@softbase.tech>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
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

Color management affects the topology in only one way: every mixer
needs a DSPP when either CTM or GAMMA_LUT is set. As the DSPPs are
always reserved together with their mixers, stop reallocating resources
on a bare color_mgmt_changed, and instead require a full modeset in
dpu_crtc_check_mode_changed() when CTM or GAMMA_LUT is set on a CRTC
that has a mixer without a DSPP. This relies on mixers[].hw_dspp being
cleared for such mixers, see the previous patch.

Don't set allow_modeset here: if userspace did not allow a modeset, the
atomic core rejects the commit instead of the CRTC being silently moved
to other blocks.

The legacy gamma ioctl and the fbdev color map always allow a modeset.
If they are used on a CRTC that has a mixer without a DSPP, the first
update now causes one visible modeset.

Fixes: 39a750ff5fc9 ("drm/msm/dpu: Add DSPP GC driver to provide GAMMA_LUT DRM property")
Cc: stable@vger.kernel.org
Suggested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # DSPP check on all mixers
Assisted-by: LLM
Signed-off-by: Beat M. Liechti <beat@softbase.tech>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 0860f7bd8..7dd39472d 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -1490,6 +1490,18 @@ static int dpu_crtc_assign_resources(struct drm_crtc *crtc,
 	return 0;
 }
 
+static bool dpu_crtc_has_dspps(const struct dpu_crtc_state *cstate)
+{
+	int i;
+
+	for (i = 0; i < cstate->num_mixers; i++) {
+		if (!cstate->mixers[i].hw_dspp)
+			return false;
+	}
+
+	return cstate->num_mixers > 0;
+}
+
 /**
  * dpu_crtc_check_mode_changed: check if full modeset is required
  * @old_crtc_state:	Previous CRTC state
@@ -1517,6 +1529,12 @@ int dpu_crtc_check_mode_changed(struct drm_crtc_state *old_crtc_state,
 	    (!clone_mode_requested && clone_mode_enabled))
 		new_crtc_state->mode_changed = true;
 
+	/* CTM and GAMMA_LUT need a DSPP on every mixer, or other mixers */
+	if (new_crtc_state->enable &&
+	    (new_crtc_state->ctm || new_crtc_state->gamma_lut) &&
+	    !dpu_crtc_has_dspps(to_dpu_crtc_state(old_crtc_state)))
+		new_crtc_state->mode_changed = true;
+
 	return 0;
 }
 
@@ -1536,8 +1554,7 @@ static int dpu_crtc_atomic_check(struct drm_crtc *crtc,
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

