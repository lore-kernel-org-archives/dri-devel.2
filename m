Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B56606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 17:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNTXW43E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4008210E1B9;
	Sat,  5 Dec 2026 17:25:46 +0000 (UTC)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com
 [74.125.82.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A51710E225
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 17:25:39 +0000 (UTC)
Received: by mail-dy1-f178.google.com with SMTP id
 5a478bee46e88-3874cf7625cso2477106eec.0
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 09:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796491539; x=1797096339; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tG/rNVqNUIDbJXpj7K5Kj3HT4RZq7GGQ4IYw9D+6f3k=;
 b=sNTXW43EStkQPrZmSp0Mn7PkUZIja6Y86DbxIB8YZbdSjM9glXj3rSlNX1v9Zhv8L/
 cJAsl7nn09Dgpl9WNfT7HRruXj75JXvvNzUClHHceMDLlEGqDTL8qfkqYGrBmi4XueqZ
 nAk7JrsuIBCugtP92K5N0fytJQVNNqoY1r2KGgFL9bY4G8ecmES7wG703thsk5l2U28n
 eBlWLmC6mGqYLIHY1pcpEjZE1jlRlWBzrSQR8boNY5utCADDS2NSrwe2mkp/VogZv7nH
 9WLHbsO5Hce6JTC4nHHGiu9ehjumU2cnXHu31D+R/yigzaFEfJbVMBIShaJ/Y+OSrpcf
 mYHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796491539; x=1797096339;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tG/rNVqNUIDbJXpj7K5Kj3HT4RZq7GGQ4IYw9D+6f3k=;
 b=m1+wrV8FgoI8MJtMhxfUikbEpP1nvgkgnMFE5C0dr+p4EASXrcJwZhlo9whgWfOdVW
 /fYlKEbrfhyTHKxJSPYzMJeXDqOoml/bClU5RTL3FG+WYzHHAc9UvD8Idhu3bpScf1Vw
 WxIdMRBLxf4cuOaMmsZV6Nf/K1CmSUm1/U1XplInxNpo+P00N0AEGNxzRjVbCVFcH6ih
 qiQy59ScmwarmaiKZAuqLp1L41ovCCBmu3JOITvwpCFhX75JRI2GpdEa8ZfpBe+43Bg0
 gZ0w/XWMBDMbwGPelY3gOu5tZ5bgoVj+R8+jHT5s0yVHXRFNFkWbQhzxVnf04fUYvR8y
 Fa2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFrxnvZ5wsfzbvVqTx9lCP4xHE0/to4HyJX+2bqWhH7ON1z8U9KIBKMOFRLQkHDHZeS1lo/kWV5VnI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHaEyvDpLaVEVr+4BTyQnZaGsBMDuif3Vqd/KlZ6QEoPqhdqJnH
 bgIrY7jAYUqJQotQLyQMPTF08kAtT7JIhEuMYU59UEeNjq85MpAIn5Ic
X-Gm-Gg: AZFdTZcNBjz0YpKPgdDzmkGaUw50b9dJ7eGC25XtybDGNEpX5LK859wSzpBWPRweWiQ
 vOOTjMxofn6fdAsl45tChRYFKo/Wfu6HAHO7TOKMFx5h8AUSpuj+/3vauRpXVpSHaHO4Radw94a
 6nSkilyHil7tDMIE8jfp/V6NNbbzR8ct0tti91tnsgMbznmkgJpTBCxSpd5e65PPa3JXb5lVPNU
 5n3ZuRU+ED6r5mDuJSwTkwsIMizfiDjzRiRVoFsmJnkPt0IpvUgBi8TNMMFdjyrouIgiR/4fW9Y
 wXJmQnZrNXoOI8Ac4vzzLjRmtOtqaHh1sYvldrfojCYM6Bah2l3pWzOoe+mAECncbFHicvRon2t
 SukQD5Wr1SKRcUSLNhxMIM+7KCx6UCU+CI8K6pDQ2er3mu1/hGorh1Mh1GX+cfQDHbOrNOgFQj6
 RVdkudei3ev9uPYbDlBWDrl5G/NeBlXlQ0GzcpJYvE6uMQXZhsmWFaUl/6cfO8cvsq6rxqrNXOi
 35SqjPzxryq6QJtdBqXvyCwQF+LKelRDCU3AewVX1n5ytgnWts9EQD2ykzM0OPbK/UK6CNe4031
 Fo/hKeIeoMp7uj2aYURQCTG3BnFe8O0SiIaGQt7+UYDpsMHwaNigA4TFeaA=
X-Received: by 2002:a05:7300:4628:b0:385:e4d9:e0e7 with SMTP id
 5a478bee46e88-38751fbefd9mr6230075eec.5.1796491538751; 
 Sat, 05 Dec 2026 09:25:38 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521c102esm21700283eec.13.2026.12.05.09.25.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 09:25:38 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH] drm/nouveau/dispnv50: skip vblank and timestamp constants
 when dotclock is 0
Date: Sat,  5 Dec 2026 14:25:32 -0300
Message-ID: <20261205172532.6461-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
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

During probe, nv50_display_read_hw_or_state() marks firmware-inherited
active heads as active and enabled without populating mode timings,
leaving adjusted_mode.crtc_clock at 0 until the first modeset.

If a non-modeset atomic commit such as drm_mode_gamma_set_ioctl() from
plymouthd runs before the first modeset, nv50_disp_atomic_commit_tail()
calls drm_atomic_helper_calc_timestamping_constants() and vblank helpers
with crtc_clock == 0, triggering:

  [drm] *ERROR* crtc 62: Can't calculate constants, dotclock = 0!
  WARNING: drivers/gpu/drm/drm_vblank.c:756

Guard drm_calc_timestamping_constants() and the symmetric vblank
on/get/accurate_count/put calls in nv50_disp_atomic_commit_tail() on
adjusted_mode.crtc_clock != 0.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/dispnv50/disp.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index e91130f93db670..9d73a31ba21a44 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
@@ -2187,7 +2187,11 @@ nv50_disp_atomic_commit_tail(struct drm_atomic_commit *state)
 	drm_atomic_helper_wait_for_dependencies(state);
 	drm_dp_mst_atomic_wait_for_dependencies(state);
 	drm_atomic_helper_update_legacy_modeset_state(dev, state);
-	drm_atomic_helper_calc_timestamping_constants(state);
+	for_each_new_crtc_in_state(state, crtc, new_crtc_state, i) {
+		if (new_crtc_state->enable && new_crtc_state->adjusted_mode.crtc_clock)
+			drm_calc_timestamping_constants(crtc,
+							&new_crtc_state->adjusted_mode);
+	}
 
 	if (atom->lock_core)
 		mutex_lock(&disp->mutex);
@@ -2290,10 +2294,11 @@ nv50_disp_atomic_commit_tail(struct drm_atomic_commit *state)
 
 		if (new_crtc_state->active) {
 			if (!old_crtc_state->active) {
-				drm_crtc_vblank_on(crtc);
+				if (new_crtc_state->adjusted_mode.crtc_clock)
+					drm_crtc_vblank_on(crtc);
 				pm_runtime_get_noresume(dev->dev);
 			}
-			if (new_crtc_state->event)
+			if (new_crtc_state->event && new_crtc_state->adjusted_mode.crtc_clock)
 				drm_crtc_vblank_get(crtc);
 		}
 	}
@@ -2388,14 +2393,14 @@ nv50_disp_atomic_commit_tail(struct drm_atomic_commit *state)
 		if (new_crtc_state->event) {
 			unsigned long flags;
 			/* Get correct count/ts if racing with vblank irq */
-			if (new_crtc_state->active)
+			if (new_crtc_state->active && new_crtc_state->adjusted_mode.crtc_clock)
 				drm_crtc_accurate_vblank_count(crtc);
 			spin_lock_irqsave(&crtc->dev->event_lock, flags);
 			drm_crtc_send_vblank_event(crtc, new_crtc_state->event);
 			spin_unlock_irqrestore(&crtc->dev->event_lock, flags);
 
 			new_crtc_state->event = NULL;
-			if (new_crtc_state->active)
+			if (new_crtc_state->active && new_crtc_state->adjusted_mode.crtc_clock)
 				drm_crtc_vblank_put(crtc);
 		}
 	}
-- 
2.56.1

