Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDA4606A33F
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 21:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHmXU3fq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49DD310F283;
	Sun, 13 Dec 2026 21:40:55 +0000 (UTC)
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com
 [209.85.214.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A31E10F27E
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 21:40:45 +0000 (UTC)
Received: by mail-pl1-f169.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso22208885ad.2
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 13:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797198045; x=1797802845; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cGBWqgPT0YenFz0XY8d7HcE3C+fYQBAhbRbqDGzQN50=;
 b=lHmXU3fqLv9LK//0TkV5A1jRwXFKDb9M3XCbE5rr7lr/NWBytYsJEFyHQLo58p1vSA
 Jt6nLybrhNSbwzjLKGCbhjpp7TOBja/y4evCv94yTGemSewfM2Akce3FGtriQUEIT+NS
 DkgbSI0E4+udGusbrV9obAXht5k2DKdQA3Btu8CoUUS86Lodvt6kLVwndiGcpI0qief3
 WVHyHzOSYNDazvAGmhpIaUfaQ3m3GrXScchYWs5AVEDw2U3i8eD1jpKRoIGejO0XHTat
 RugUQIyikGzoQ43o5b1hPntDrisd1UXV91AqxBiiF3JrioAldkStn2OfliJm7TPz0eqF
 JK9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797198045; x=1797802845;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cGBWqgPT0YenFz0XY8d7HcE3C+fYQBAhbRbqDGzQN50=;
 b=anOkJ7ulB8Gg5UBKo88LAeN7NxKjwXrZ3gwkGFYEC+Kw9XHQAubUndQkJlwYdb/A8c
 NMK5Cc1KOqAzPYwmJ9mI94OaveyDofZInv9Wdk/5UOvGRFNpsdyLy8skjduFWrKYJlRt
 cgCd7cnl/yLeubfbwPHGKBDaQAsms0znZXng1Qc6g8110jgF62T3aT2GgavTNFwf9DcA
 ZRvoN2lmLK6AqBTH2JIilvDym4kziYDWbeBoPT1sYDsHRRwmX2ZifEMqZGrhOXQ+l05R
 WUhI/aOMmqCOtBqI/JBsRCw2Wf3eyEg722/CJFh8JIfdR+fA11UTec4b4Dki0wKz9wG3
 AdNw==
X-Forwarded-Encrypted: i=1;
 AL+hErEpecok7uplcZPSEzFKjgSG4qytfaDx8brXC253mLIeivlxLFgg3fVkTIK3rwxt2XOypngioct6fyw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGxDU0MamvNEVUtoVxEvrr+TIG3g/pjK8JCSHCxfHdriKi11VBM
 RC7Wh9NBdc0tKcAuKfSTMdrabH8VKiEGElsauuPUedhe7yDbeOb71KE=
X-Gm-Gg: AZFdTZfSSgORuo8QSU+fpQ1YKEYJSvh/xGUEoP/W6vhGMlj6uJLgxXT5TIkEIKbvAv9
 92wfJpsqlhUCRqO0hds5mObD8sO4Xi10oo1mIflrjV8ya2Tb67R0nWtANQ5D8SR+vpkWltVd/Z4
 xLKxthh0THPii5lCwFdchhknTFQ9nd+jVi/6s40mVtIayKOK7q5ZKV/inoGWe9l4LWzldho4da6
 dsmuQnHgLBlYO3vgpuYU1Qc7+0/9m8YWoAn6AEHknNX8gr1w/eKS7RwoPJl/dghI/CkgWWS6Vof
 bQaBHfva+mR6RMJz+hl23V3+0M+f4JGT3JClMkrdd0aFDzVLp02xLYUUnd9sQ6AvjfnP2nFew2I
 yps7O8jiuQ7LV8OTtIGAiCLQ4mhgAE09jBhgcYkk2FWGPyyZ0kcsWbudXWOwnhO4CinhSt6LcFO
 R7BP6HjwgwGDDv0VUMq4XKWjWsFYfSenXBeRHKktyJakDbu55PsZpevj2rHwXGBm/NszrA1hIt3
 ohvBzcaWvtMr+i4KleTZoAhMzAWqko6GlBgI9bHwYDKIzvvVoe4h9ccoiHgnW16b+4FTR2o636G
 rcgAF04RGG/EZWaw93XgrSAz1tp+AaIvVtFm/6JWYSmzR8hG+x/MVpGGQfKCtM5hJ3x3
X-Received: by 2002:a17:902:d510:b0:2ef:ee74:792 with SMTP id
 d9443c01a7336-2f4a973bd5amr33368455ad.41.1797198044728; 
 Sun, 13 Dec 2026 13:40:44 -0800 (PST)
Received: from freddie-kane.lan ([71.212.222.246])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b307aa49sm23245255ad.25.2026.12.13.13.40.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 13:40:43 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: robin.clark@oss.qualcomm.com,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Nabige Aala <nabige.aala@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] drm/msm/dpu: handle SSPPs handed over within one commit
Date: Sun, 13 Dec 2026 13:40:33 -0800
Message-ID: <20261213214033.1491655-3-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261213214033.1491655-1-burke.cates@gmail.com>
References: <20261213214033.1491655-1-burke.cates@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An atomic commit that updates two CRTCs can move an SSPP from one to the
other. The CRTCs are checked in index order. Each one releases all its
SSPPs and reserves them again, and dpu_rm_try_sspp() takes the first free
one, which can be one that an earlier CRTC has just given up. The commit
then programs it for the new CRTC and flushes both, while the old one
scans it out until its next vblank, so that both use it at once. There is
no earlier commit to wait for here.

Userspace does not have to move a plane for this, and could not: the core
rejects a plane that switches CRTCs directly. It is enough that the first
CRTC needs fewer SSPPs than before.

Avoid an SSPP that the old state assigns to another CRTC if there is
another free one of the same type. Do not go on to the next type for it.
That could use up the VIG SSPPs and fail the check for a plane that needs
one. SSPPs of one type only differ in features that the allocation does
not look at, so a commit that passed the check still does. The avoided
SSPP is now released by this commit, and later commits wait for that.

If only such SSPPs are left, order the flushes: let the old CRTC latch
its new configuration before flushing the new one. An SSPP only ever goes
to a CRTC with a higher index, and the CRTCs are flushed in index order,
so no CRTC waits for one that has not been flushed. The new CRTC gets its
update up to one frame of the old one later. Commits without such a
handover do not wait. A CRTC that is off is not waited for, its SSPPs are
idle by then.

In that last case the SSPP is programmed while the old CRTC still uses
it. That relies on the new settings taking effect with the flush. Those
that do not, like the VBIF limits, change up to one frame early.

Without virtual planes SSPPs are not assigned here and nothing changes.

On an ASUS Zenbook A16 (Glymur, 120 Hz eDP panel on the first CRTC, 60 Hz
DP monitor on the second), a test program turned off a cursor plane on
eDP and turned on another one on DP in one commit, 300 times. With only
the previous patch that gave 26 underruns on eDP. With enough planes in
use that no other DMA SSPP was free, it gave 34 on eDP and 11 on DP. With
this patch there were none in either case.

Link: https://lore.kernel.org/all/sashiko-outbox-243176@kernel.org/
Fixes: 774bcfb73176 ("drm/msm/dpu: add support for virtual planes")
Signed-off-by: Burke Cates <burke.cates@gmail.com>
---

This patch was written, changelog included, with an AI coding assistant
(Claude Code, Claude Opus 5.5).

Tested on v7.4-rc5 with out-of-tree Glymur patches, on one laptop and in
one boot.

 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c |  2 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h |  3 ++
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c  | 59 +++++++++++++++---------
 drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c   | 30 ++++++++++--
 4 files changed, 67 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 845b9472917..d5d35495352 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -1181,6 +1181,8 @@ static struct drm_crtc_state *dpu_crtc_duplicate_state(struct drm_crtc *crtc)
 	/* duplicate base helper */
 	__drm_atomic_helper_crtc_duplicate_state(crtc, &cstate->base);
 
+	cstate->sspp_donor_mask = 0;
+
 	return &cstate->base;
 }
 
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h
index 6eaba5696e8..6cf6e1792f5 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h
@@ -204,6 +204,7 @@ struct dpu_crtc {
  * @hw_ctls       : List of active ctl paths
  * @crc_source    : CRC source
  * @crc_frame_skip_count: Number of frames skipped before getting CRC
+ * @sspp_donor_mask: CRTCs that hand over an SSPP to this one in the same commit
  */
 struct dpu_crtc_state {
 	struct drm_crtc_state base;
@@ -225,6 +226,8 @@ struct dpu_crtc_state {
 
 	enum dpu_crtc_crc_source crc_source;
 	int crc_frame_skip_count;
+
+	u32 sspp_donor_mask;
 };
 
 #define to_dpu_crtc_state(x) \
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index ed22b0a5bd0..1cc33e72039 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -473,7 +473,10 @@ static int dpu_kms_check_mode_changed(struct msm_kms *kms, struct drm_atomic_com
 	return 0;
 }
 
-/* Record which commit releases an SSPP, for dpu_kms_prepare_commit(). */
+/*
+ * Record which commit releases an SSPP, and which CRTC hands one over to another
+ * within this commit.
+ */
 static int dpu_kms_atomic_commit_setup(struct msm_kms *kms, struct drm_atomic_commit *state)
 {
 	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
@@ -495,6 +498,7 @@ static int dpu_kms_atomic_commit_setup(struct msm_kms *kms, struct drm_atomic_co
 	for (i = 0; i < ARRAY_SIZE(new_global_state->sspp_to_crtc_id); i++) {
 		u32 old_id = old_global_state->sspp_to_crtc_id[i];
 		u32 new_id = new_global_state->sspp_to_crtc_id[i];
+		u32 donor_mask = 0;
 
 		if (old_id == new_id)
 			continue;
@@ -511,14 +515,17 @@ static int dpu_kms_atomic_commit_setup(struct msm_kms *kms, struct drm_atomic_co
 		/* Async commits signal hw_done too early, before the flush. */
 		state->legacy_cursor_update = false;
 
-		/* Handed over within this commit: no earlier one to wait for. */
-		if (new_id)
-			continue;
-
-		for_each_new_crtc_in_state(state, crtc, crtc_state, j)
-			if (crtc->base.id == old_id)
-				new_global_state->sspp_release_commit[i] =
-					drm_crtc_commit_get(crtc_state->commit);
+		/* CRTCs are checked in order, so the old owner comes first. */
+		for_each_new_crtc_in_state(state, crtc, crtc_state, j) {
+			if (crtc->base.id == old_id) {
+				donor_mask = drm_crtc_mask(crtc);
+				if (!new_id)
+					new_global_state->sspp_release_commit[i] =
+						drm_crtc_commit_get(crtc_state->commit);
+			} else if (crtc->base.id == new_id) {
+				to_dpu_crtc_state(crtc_state)->sspp_donor_mask |= donor_mask;
+			}
+		}
 	}
 
 	return 0;
@@ -571,20 +578,6 @@ static void dpu_kms_prepare_commit(struct msm_kms *kms, struct drm_atomic_commit
 	}
 }
 
-static void dpu_kms_flush_commit(struct msm_kms *kms, unsigned crtc_mask)
-{
-	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
-	struct drm_crtc *crtc;
-
-	for_each_crtc_mask(dpu_kms->dev, crtc, crtc_mask) {
-		if (!crtc->state->active)
-			continue;
-
-		trace_dpu_kms_commit(DRMID(crtc));
-		dpu_crtc_commit_kickoff(crtc);
-	}
-}
-
 static void dpu_kms_complete_commit(struct msm_kms *kms, unsigned crtc_mask)
 {
 	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
@@ -648,6 +641,26 @@ static void dpu_kms_wait_flush(struct msm_kms *kms, unsigned crtc_mask)
 		dpu_kms_wait_for_commit_done(kms, crtc);
 }
 
+static void dpu_kms_flush_commit(struct msm_kms *kms, unsigned crtc_mask)
+{
+	struct dpu_kms *dpu_kms = to_dpu_kms(kms);
+	struct drm_crtc *crtc;
+
+	for_each_crtc_mask(dpu_kms->dev, crtc, crtc_mask) {
+		if (!crtc->state->active)
+			continue;
+
+		/*
+		 * Let CRTCs that hand over an SSPP to this one latch first. They
+		 * have a lower index, so they have been flushed already.
+		 */
+		dpu_kms_wait_flush(kms, to_dpu_crtc_state(crtc->state)->sspp_donor_mask);
+
+		trace_dpu_kms_commit(DRMID(crtc));
+		dpu_crtc_commit_kickoff(crtc);
+	}
+}
+
 static const char *dpu_vsync_sources[] = {
 	[DPU_VSYNC_SOURCE_GPIO_0] = "mdp_vsync_p",
 	[DPU_VSYNC_SOURCE_GPIO_1] = "mdp_vsync_s",
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
index 7e77d88f895..07a788b2073 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
@@ -791,9 +791,16 @@ static struct dpu_hw_sspp *dpu_rm_try_sspp(struct dpu_rm *rm,
 					   struct dpu_rm_sspp_requirements *reqs,
 					   unsigned int type)
 {
+	const struct dpu_global_state *old_global_state;
+	struct drm_private_state *old_priv_state;
 	uint32_t crtc_id = crtc->base.id;
 	struct dpu_hw_sspp *hw_sspp;
-	int i;
+	u32 old_crtc_id;
+	int i, found = -1;
+
+	old_priv_state = drm_atomic_get_old_private_obj_state(global_state->base.state,
+							      global_state->base.obj);
+	old_global_state = to_dpu_global_state(old_priv_state);
 
 	for (i = 0; i < ARRAY_SIZE(rm->hw_sspp); i++) {
 		if (!rm->hw_sspp[i])
@@ -820,12 +827,27 @@ static struct dpu_hw_sspp *dpu_rm_try_sspp(struct dpu_rm *rm,
 		if (reqs->rot90 && !(hw_sspp->cap->features & DPU_SSPP_INLINE_ROTATION))
 			continue;
 
-		global_state->sspp_to_crtc_id[i] = crtc_id;
+		/*
+		 * Another CRTC gives this up in the same commit, but still scans
+		 * it out. Take it only if no other SSPP of this type is free.
+		 */
+		old_crtc_id = old_global_state->sspp_to_crtc_id[i];
+		if (old_crtc_id && old_crtc_id != crtc_id) {
+			if (found < 0)
+				found = i;
+			continue;
+		}
 
-		return rm->hw_sspp[i];
+		found = i;
+		break;
 	}
 
-	return NULL;
+	if (found < 0)
+		return NULL;
+
+	global_state->sspp_to_crtc_id[found] = crtc_id;
+
+	return rm->hw_sspp[found];
 }
 
 /**
-- 
2.56.1

