Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B81606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fz3brWL7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1544310EACF;
	Mon, 14 Dec 2026 13:51:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D078310E859;
 Mon, 14 Dec 2026 13:51:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9F6DD43A7F;
 Mon, 14 Dec 2026 13:51:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797256285;
 b=AbWFUEDyBuSUg4978bEYJ7LDZeGoBA2zwbONXvHs/Zy+KuXisja0xIK9F09jncSUinF/
 9SIOjdKXAXyZJtRSSyJCEP+lV/ng5/tvEf4RY3n9yXQuhWJ1IlkdU5GffG41dqnDXnAca
 fP4p0atSaWTZ/v+n2sweCZ3Z7bpQrNvMp7U3iAAZ6VKpydT5DQaZizvHOnsA4Emsbmgon
 bg8w50ZtJvd72DVHKmYTTGkT6hGEluTaxR3ljIGEStsvW8VURRIeOpHc6oLmFmWJWLVB+
 r3Is3qnyy7vUllfwl89O8JA6B2Bbpge9YBFjqX6itxKo/J5kcnUi6EJ9MTqGI17iznw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797256285;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=6oBQW9iUhOmVcl0PHiFD1WKsoxLT5bra0M1PGi5OY9k=;
 b=cscrLTDJzAw3pdJ4abVVJ20y2KJnHT9GeA8w7u5/wCjzwZ2oj7KYQBYfttoa0dpn94mx
 tgi0mlHnVKAnKEnY1peO/c5g3SumGTto5n2AUUdMY0bzMPX6m/pTqFEcD9/JNnU1Kc88C
 /MYvX8SyFgt8bPFKJX8R6sOHwqZ+1akIu04o6dapQNg1B2TTicNwwoGEYDnU4qNkAk7Si
 di17Fly43QN6FTbydLco6CnNd1CVLqYTroUw6kSWVwHtAUIrBqB6t0UqFlpEZxJqXYqop
 H2SY3kRCU3f1+tbyrWa+EpGkzjFIUuz7wHcKxjWa8FAA8QVwKl3jZO4j6Fs4H3cKvtg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id EED391F0156B;
 Mon, 14 Dec 2026 13:51:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797256285;
 bh=6oBQW9iUhOmVcl0PHiFD1WKsoxLT5bra0M1PGi5OY9k=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=Fz3brWL7+5UPWsYMhaKK+/xNX5wMuBth0S2VE1cSp0tfdsKuaGyq22lJTmfNq8zDv
 ccS89AXiGayP9+s13595ZVnuSioBdUse7xWjkuspF0IURMz33X+LbLdtWNyyfkm2tC
 nHpPwjYow8hwqnaMA5lFuJ5qpppsq0t0nWGPuUgwDW7jOKQS0VgyrDNueufuEyCnEq
 j4D7tjfeVYZ1ZslBXd6pOymxN/fLXBr/6XbnxmfChTqrnKXDSyF8gkR4Y+E6ZIWCi4
 JAHMUgPvX6jLBe80T1sQB8zdn4i5fTvDdiotM6+dQyw9TZVWKvRgM4J2t1+98BDa6f
 woWF50/Yf/lHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4E56D53B99;
 Mon, 14 Dec 2026 13:51:24 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Mon, 14 Dec 2026 14:51:24 +0100
Subject: [PATCH v2] drm/msm/mdp5: clear stale CTL staging on disable and
 flush before enable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-mdp5-ctl-clear-v2-1-315aafa80a13@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Oyw6CMBBFf4V07RBailVX/odh0ccoNdCStjYaw
 r9Lce/y3LlzZhYSMViM5FItJGC20Xq3ATtURA/SPRCs2Ziwhh0poxwUh8nMHeg0gh5RBpBN2xl
 DNWVMkW1vDni37915638cX+qJOhVRaSgZEVSQTg8lyqLmELSAkpf5YGPy4bM/lWnx/LufKVAwV
 LRMnJtTx9V1Dj55V09I+nVdv2NAIxjkAAAA
X-Change-ID: 20261214-b4-mdp5-ctl-clear-a035dd1c122b
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797256283; l=4202;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=23NnND6O4y4jxf5e3bceZJdE7cVdX4acaJ3qzleStVM=;
 b=Jch4PIw5hLxmiq7ip7RgtLd4eiD4AUSc3hx4hpUMQEyln5a43ZmWAQUuRbD05EZnyJyIRgDN8
 jwXR2QwfXejCj5fobLdAXhZK0MA1J6hz4DVOV4PlWYZ0M/qdC2xrIP+
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Content-Transfer-Encoding: 7bit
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
Reply-To: devopenm@proton.me
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Devon Openheim <devopenm@proton.me>

When waking a video-mode CRTC from DPMS off, mdp5_vid_encoder_enable()
starts the interface timing engine before drm_atomic_helper_commit_planes()
updates the SSPP source address and flushes the new framebuffer. If the
CTL layer staging registers still reference the previous SSPP whose
framebuffer IOVA was unpinned while blanked, Frame 0 triggers a burst of
SMMU context faults followed by an interface underrun (0x04000000).

Clear CTL layer staging to border-out in mdp5_crtc_atomic_disable()
before pm_runtime_put_sync() so stale SSPP references are cleared when
disabling the CRTC rather than overwriting freshly staged planes in
mdp5_crtc_atomic_enable(). Also call mdp5_ctl_commit(..., true) before
enabling REG_MDP5_INTF_TIMING_ENGINE_EN in mdp5_vid_encoder_enable() so
the flushed pipeline state takes effect before Frame 0 scanout begins.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
Changes in v2:
- Move CTL border-out staging clear and flush from mdp5_crtc_atomic_enable()
  to mdp5_crtc_atomic_disable() before pm_runtime_put_sync() so modeset+plane
  commits do not have freshly staged planes overwritten.
- Flush mdp5_ctl_commit(..., true) in mdp5_vid_encoder_enable() before
  enabling REG_MDP5_INTF_TIMING_ENGINE_EN so Frame 0 sees the flushed
  pipeline state.
- Link to v1: https://patch.msgid.link/20261214-b4-mdp5-ctl-clear-v1-1-d1732790854b@proton.me

To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org
---
 drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c    | 18 ++++++++++++++++++
 drivers/gpu/drm/msm/disp/mdp5/mdp5_encoder.c |  2 +-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c b/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c
index 1e1fff373..a5c6b7547 100644
--- a/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c
+++ b/drivers/gpu/drm/msm/disp/mdp5/mdp5_crtc.c
@@ -505,6 +505,24 @@ static void mdp5_crtc_atomic_disable(struct drm_crtc *crtc,
 		mdp_irq_unregister(&mdp5_kms->base, &mdp5_crtc->pp_done);
 
 	mdp_irq_unregister(&mdp5_kms->base, &mdp5_crtc->err);
+
+	/*
+	 * Clear CTL layer staging to border-out while the CRTC is disabled
+	 * so a subsequent DPMS wake cannot fetch from a previously unpinned
+	 * framebuffer IOVA before new planes are staged.
+	 */
+	if (mdp5_cstate->ctl && mdp5_cstate->pipeline.mixer) {
+		u32 flush_mask = mdp_ctl_flush_mask_lm(mdp5_cstate->pipeline.mixer->lm);
+
+		if (mdp5_cstate->pipeline.r_mixer)
+			flush_mask |= mdp_ctl_flush_mask_lm(mdp5_cstate->pipeline.r_mixer->lm);
+
+		mdp5_ctl_blend(mdp5_cstate->ctl, &mdp5_cstate->pipeline,
+			       NULL, NULL, 0, MDP5_CTL_BLEND_OP_FLAG_BORDER_OUT);
+		mdp5_ctl_commit(mdp5_cstate->ctl, &mdp5_cstate->pipeline,
+				flush_mask, true);
+	}
+
 	pm_runtime_put_sync(dev);
 
 	if (crtc->state->event && !crtc->state->active) {
diff --git a/drivers/gpu/drm/msm/disp/mdp5/mdp5_encoder.c b/drivers/gpu/drm/msm/disp/mdp5/mdp5_encoder.c
index eaba3b2d7..1a93c5400 100644
--- a/drivers/gpu/drm/msm/disp/mdp5/mdp5_encoder.c
+++ b/drivers/gpu/drm/msm/disp/mdp5/mdp5_encoder.c
@@ -164,10 +164,10 @@ static void mdp5_vid_encoder_enable(struct drm_encoder *encoder)
 	if (WARN_ON(mdp5_encoder->enabled))
 		return;
 
+	mdp5_ctl_commit(ctl, pipeline, mdp_ctl_flush_mask_encoder(intf), true);
 	spin_lock_irqsave(&mdp5_encoder->intf_lock, flags);
 	mdp5_write(mdp5_kms, REG_MDP5_INTF_TIMING_ENGINE_EN(intfn), 1);
 	spin_unlock_irqrestore(&mdp5_encoder->intf_lock, flags);
-	mdp5_ctl_commit(ctl, pipeline, mdp_ctl_flush_mask_encoder(intf), true);
 
 	mdp5_ctl_set_encoder_state(ctl, pipeline, true);
 

---
base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
change-id: 20261214-b4-mdp5-ctl-clear-a035dd1c122b

Best regards,
--  
Devon Openheim <devopenm@proton.me>


