Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2048E606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mA22GmQS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6AC5A10F78C;
	Tue, 29 Dec 2026 16:39:37 +0000 (UTC)
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com
 [209.85.160.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3D6010F78C
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:39:30 +0000 (UTC)
Received: by mail-qt1-f179.google.com with SMTP id
 d75a77b69052e-55eafee7931so91159431cf.3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798562370; x=1799167170; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=0eunDtyIWG70ZraJHsSkQrelNHhDcMj3BT2QBgyB/Cs=;
 b=mA22GmQSs7Y4vWZrbIms9wLj0iuVK9XVSWJXLuc1Y3iLAgA4B3prr39nyQDgn7wrML
 seitvW9Bu0puaK0xYYOnD4wAVvJ/nEzTIdC8807qcRIkftUMQIKYW50UV6bYcKMQTXRr
 cS1Pmta5/hDQa6UvJLh9nh7iVcv1Q5HFoc6CEsBj8yI3mPbcueAEJUsJNLRfwOFWTvme
 VtsiozBiFnXzL3eIy9ud6zkOjkm6lhavMKsXrdOZe8+JkzGTIh8rVSfi15uM2uGDyiPg
 WcBCBzuRRjWLhKr5cl7eMbLxoPEAKd6k/iGevulpHn5p4Qsul7Z5b8hcQkugVIbZb1ch
 R/ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798562370; x=1799167170;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0eunDtyIWG70ZraJHsSkQrelNHhDcMj3BT2QBgyB/Cs=;
 b=XBanw5rp1pRuk9I5xrvXINYdG1/pR43d67MyuuN1O17TfrinWny4jUz+XeV2QZ3hqr
 jFrT0ZkmKve8G91Th2xxOVFIEmqBwCinURIl4Br46TC2SQijlmvLsRGufsnXsHV4DZvp
 A52qWRVFQhlzM8yk35BtasHEMfGOY4rNWawAgDiSipwGqcnJkT/1U9s/4VBWrhVsvXy/
 81/Y33ENvHcz1bpMUHr4IVkZRcFwqUhcp64Fdr1ZMzKN9usiqnwQ1qM2lERsG+IJqcGZ
 Envx+jR6HuW0SgbiQJla+k3Iec3DYmlEF60813eWoudDjsrHLN6p8W4b9dhG8HjlA9di
 SjmA==
X-Gm-Message-State: AB4q+uFcOtCeHDaCzl6DKYQSd6JzFMU+IDd3Df3at+HE8GT5o9eRlaIi
 ofucRk2nWNQ+aMsyfzQQYvx/InEVqvgIHkz6d6jhXXBTshLZpGUNgMgo
X-Gm-Gg: AZFdTZeMYVSGLWZRLvQrk5XJoVQvAI7m1F5EduG0KiM0ww7qACPvI83sLLXAyesbnw4
 c+wRTEJZAHHXje15pr5v4SsYVc3nf4eJPTvrH/JshGQEDx9jU+75zM8oPbiVSMx+LF8CXpVs6iO
 AclDtuxON1RvcqJ6gL0ksg+19/Gy46vFXYKnY4tQLv5foZrHvwoMzxIEHb5aQ8wfgrSX21/AXvP
 84Jc40LJd1JH1Md5TG3w1G8ZYs3Gxz4qF/Sh5SD6PEot9QMYbKWUv/dF6o5gcBd0HsaTVBd6F8y
 RAn+5vl/6f6ZcJX0tRKbqR5bYMtZRLrMuADjt4J3ZvJrI6DuSK5YVUeSqmD2GzMpLCKjpIgNAtr
 ab/mDmYEfmQcq1ag/iTXki8gxxNNHnu8RAaNaBHiK1vCzcv3tdU/ob/D4vR6mOHFrkG65ypupga
 2usNwQu4DM6h+rFgcIcOB3t7KQBwSLuDhapjj3WqUeuhFIHEdrjRSWmZbg6Qt6FB8Q7zhl9z6Nw
 Lr/8ZxIFp5xIML9pXVLiv18THEUnkBfRAux+PWf+X/avHK5g384q5VcZKqYyX1VwnorQYMM/UdU
 B8gmFeaBFa9NrDAGVwHHjXF3bFAsv8/uciKE6TiFQhfTR14ugzrfxxmS15HQXbtBP4q/50o5xOK
 1F4rDDMhzWEOsrpJh1n69BPz+thJVsMXyFlcAUKeuuNU2U2KPt0N4xeNaUA2hX4MB6kM=
X-Received: by 2002:a05:622a:8d0e:b0:560:73ed:280b with SMTP id
 d75a77b69052e-5608f4c3539mr312800011cf.16.1798562369871; 
 Tue, 29 Dec 2026 08:39:29 -0800 (PST)
Received: from localhost.localdomain (c-69-141-67-19.hsd1.nj.comcast.net.
 [69.141.67.19]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef15f56sm263678126d6.10.2026.12.29.08.39.28
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 29 Dec 2026 08:39:29 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org, ssaha2000@gmail.com,
 oaroraetimis@gmail.com, hamohammed.sa@gmail.com, simona@ffwll.ch,
 melissa.srw@gmail.com, corbet@lwn.net, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, tipreaditya@gmail.com
Subject: [PATCH v4] drm/vkms: Keep composition enabled for concurrent users
Date: Tue, 29 Dec 2026 11:39:21 -0500
Message-ID: <20261229163921.55589-1-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CRC capture and writeback share a single composer_enabled flag. When
writeback cleanup clears the flag during CRC capture, the composer
stops producing samples and reads from the CRC data file stall.

Writeback alone can trigger the same bug. DRM signals a job's fence
before scheduling cleanup. Even if userspace waits for that fence,
the next job can enable composition before the first job's cleanup
disables it. Userspace can then time out waiting for the second fence.

Count composer users under the output lock and check the count under
the same lock in the vblank callback. Track whether each writeback job
acquired a reference so cleanup of a prepared but uncommitted job
cannot drop another user's reference.

Acquire a vblank reference before counting each new user. A writeback
job awaiting cleanup can still hold a composer reference after the
CRTC has been disabled. In that case, propagate the vblank error to
the CRC opener. Warn if acquisition fails for writeback, since the
atomic helpers enable the CRTC before issuing writeback.

If another user already holds a vblank reference, drop the extra
reference after updating the count. The last user releases the shared
reference.

Fixes: dbd9d80c1b2e ("drm/vkms: Add support for writeback")
Link: https://lore.kernel.org/r/c5957e58-802d-4a4a-9808-7f043e36ebda@gmail.com/
Signed-off-by: Aditya Tipre <tipreaditya@gmail.com>
---
Changes in v4
- Remove the early return in vkms_composer_get(). A nonzero user
  count does not guarantee that vblank is still enabled. Check every
  acquisition and leave the count unchanged on failure (Sashiko [1]).
- Keep one shared vblank reference. Drop a redundant reference after
  releasing the output lock, as in v3.
- Omit Sidharth Saha's Tested-by pending a retest of the changed
  acquisition path. His testing covered v2 and v3.

On ARM64 QEMU with one and two CPUs, a test-only probe held a composer
reference across CRTC disable. Starting CRC capture then succeeded on
v3. On v4 it returned -EINVAL without changing the user count. CRC
capture worked again after re-enabling the CRTC. The IGT writeback
and module unload tests also passed on v4.

Changes in v3
- Rebase onto drm-misc-next at 0e00e8557a1b and describe the
  writeback-only failure reported by Sidharth Saha.

[1] https://lore.kernel.org/r/sashiko-outbox-284786@kernel.org/
v3 https://lore.kernel.org/r/20261222175926.99863-1-tipreaditya@gmail.com/
IGT https://lore.kernel.org/r/20261129180700.89278-1-tipreaditya@gmail.com/

 Documentation/gpu/vkms.rst            |  5 ----
 drivers/gpu/drm/vkms/vkms_composer.c  | 43 +++++++++++++++++++++++++++--------
 drivers/gpu/drm/vkms/vkms_crtc.c      |  5 ++--
 drivers/gpu/drm/vkms/vkms_drv.h       |  9 ++++----
 drivers/gpu/drm/vkms/vkms_writeback.c |  9 +++++---
 5 files changed, 48 insertions(+), 23 deletions(-)

diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
index 1e79e62a6bc4c478299e38325688cdacba1850ba..fe7dc8def44a95071c033e66f9790946738c56da 100644
--- a/Documentation/gpu/vkms.rst
+++ b/Documentation/gpu/vkms.rst
@@ -246,11 +246,6 @@ module through configfs. Use/Test-cases:
 Writeback support
 -----------------
 
-- The writeback and CRC capture operations share the use of composer_enabled
-  boolean to ensure vblanks. Probably, when these operations work together,
-  composer_enabled needs to refcounting the composer state to proper work.
-  [Good to get started]
-
 - Add support for cloned writeback outputs and related test cases using a
   cloned output in the IGT kms_writeback.
 
diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/vkms_composer.c
index 6ef98984183d0669c4a3807994d8fbca1892c50a..3ff796de21506696f6e64dbd5ef6307690d900b8 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -827,19 +827,40 @@ int vkms_verify_crc_source(struct drm_crtc *crtc, const char *src_name,
 	return 0;
 }
 
-void vkms_set_composer(struct vkms_output *out, bool enabled)
+int vkms_composer_get(struct vkms_output *out)
 {
-	bool old_enabled;
+	bool already_enabled;
+	int ret;
 
-	if (enabled)
-		drm_crtc_vblank_get(&out->crtc);
+	/*
+	 * A writeback job can still hold a composer reference after the
+	 * CRTC is disabled. Check vblank availability for every new user.
+	 */
+	ret = drm_crtc_vblank_get(&out->crtc);
+	if (ret)
+		return ret;
 
 	spin_lock_irq(&out->lock);
-	old_enabled = out->composer_enabled;
-	out->composer_enabled = enabled;
+	already_enabled = out->composer_users != 0;
+	out->composer_users++;
 	spin_unlock_irq(&out->lock);
 
-	if (old_enabled)
+	/* All composer users share one vblank reference. */
+	if (already_enabled)
+		drm_crtc_vblank_put(&out->crtc);
+
+	return 0;
+}
+
+void vkms_composer_put(struct vkms_output *out)
+{
+	bool last_user;
+
+	spin_lock_irq(&out->lock);
+	last_user = --out->composer_users == 0;
+	spin_unlock_irq(&out->lock);
+
+	if (last_user)
 		drm_crtc_vblank_put(&out->crtc);
 }
 
@@ -850,8 +871,12 @@ int vkms_set_crc_source(struct drm_crtc *crtc, const char *src_name)
 	int ret = 0;
 
 	ret = vkms_crc_parse_source(src_name, &enabled);
+	if (ret)
+		return ret;
 
-	vkms_set_composer(out, enabled);
+	if (enabled)
+		return vkms_composer_get(out);
 
-	return ret;
+	vkms_composer_put(out);
+	return 0;
 }
diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index ab8ef23d93c40e20d2739c1b26ddfe98b6892f45..10f954eef49959ad541a41e6242585dd102b33e4 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -18,7 +18,7 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
 {
 	struct vkms_output *output = drm_crtc_to_vkms_output(crtc);
 	struct vkms_crtc_state *state;
-	bool ret, fence_cookie;
+	bool ret, fence_cookie, composer_enabled;
 
 	fence_cookie = dma_fence_begin_signalling();
 
@@ -28,9 +28,10 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
 		DRM_ERROR("vkms failure on handling vblank");
 
 	state = output->composer_state;
+	composer_enabled = output->composer_users != 0;
 	spin_unlock(&output->lock);
 
-	if (state && output->composer_enabled) {
+	if (state && composer_enabled) {
 		u64 frame = drm_crtc_accurate_vblank_count(crtc);
 
 		/* update frame_start only if a queued vkms_composer_worker()
diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
index 2df905159abd07c453a877b60509d8b776fab49f..643f352a5bdc1789ba6a2478bbcb3e116e7550ad 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.h
+++ b/drivers/gpu/drm/vkms/vkms_drv.h
@@ -89,6 +89,7 @@ struct vkms_writeback_job {
 	struct iosys_map data[DRM_FORMAT_MAX_PLANES];
 	struct vkms_frame_info wb_frame_info;
 	pixel_write_t pixel_write;
+	bool composer_ref;
 };
 
 /**
@@ -218,8 +219,7 @@ struct vkms_crtc_state {
  *	       vblank timestamps
  * @composer_workq: Ordered workqueue for @composer_state.composer_work.
  * @lock: Lock used to protect concurrent access to the composer
- * @composer_enabled: Protected by @lock, true when the VKMS composer is active (crc needed or
- *		      writeback)
+ * @composer_users: Protected by @lock, number of CRC capture and writeback users
  * @composer_state: Protected by @lock, current state of this VKMS output
  * @composer_lock: Lock used internally to protect @composer_state members
  * @gamma_lut_table: Precomputed gamma LUT indexed by the 16-bit channel value. Allocated
@@ -234,7 +234,7 @@ struct vkms_output {
 	struct workqueue_struct *composer_workq;
 	spinlock_t lock;
 
-	bool composer_enabled;
+	unsigned int composer_users;
 	struct vkms_crtc_state *composer_state;
 
 	spinlock_t composer_lock;
@@ -329,7 +329,8 @@ int vkms_verify_crc_source(struct drm_crtc *crtc, const char *source_name,
 
 /* Composer Support */
 void vkms_composer_worker(struct work_struct *work);
-void vkms_set_composer(struct vkms_output *out, bool enabled);
+int vkms_composer_get(struct vkms_output *out);
+void vkms_composer_put(struct vkms_output *out);
 void vkms_writeback_row(struct vkms_writeback_job *wb, const struct line_buffer *src_buffer, int y);
 
 /* Writeback */
diff --git a/drivers/gpu/drm/vkms/vkms_writeback.c b/drivers/gpu/drm/vkms/vkms_writeback.c
index 8e0218ac9cce07b22cf444071a1f4a992230afd3..d99506fc817adba4b79d5d6cbd4e3f33e11f4003 100644
--- a/drivers/gpu/drm/vkms/vkms_writeback.c
+++ b/drivers/gpu/drm/vkms/vkms_writeback.c
@@ -122,7 +122,9 @@ static void vkms_wb_cleanup_job(struct drm_connector *connector,
 
 	drm_framebuffer_put(vkmsjob->wb_frame_info.fb);
 
-	vkms_set_composer(vkms_output, false);
+	/* Prepared jobs can be cleaned up without ever being committed. */
+	if (vkmsjob->composer_ref)
+		vkms_composer_put(vkms_output);
 	kfree(vkmsjob);
 }
 
@@ -144,9 +146,10 @@ static void vkms_wb_atomic_commit(struct drm_connector *conn,
 	if (!conn_state)
 		return;
 
-	vkms_set_composer(output, true);
-
 	active_wb = conn_state->writeback_job->priv;
+	/* The commit helper enables the CRTC before issuing writeback. */
+	active_wb->composer_ref = !vkms_composer_get(output);
+	drm_WARN_ON_ONCE(conn->dev, !active_wb->composer_ref);
 	wb_frame_info = &active_wb->wb_frame_info;
 
 	spin_lock_irq(&output->composer_lock);

base-commit: 0e00e8557a1ba29cb5905808253fe1d594ab7964
