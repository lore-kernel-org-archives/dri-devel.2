Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE39F606A334
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RCTHvd5Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21F0D10EA9F;
	Tue, 22 Dec 2026 17:59:44 +0000 (UTC)
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com
 [209.85.222.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B58ED10EA9F
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 17:59:37 +0000 (UTC)
Received: by mail-qk1-f174.google.com with SMTP id
 af79cd13be357-94c95320a9fso114078185a.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 09:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797962376; x=1798567176; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PfxmD4P9dRMuoxpYfZnPKFJgVOhPkh7ndfUG/7Z0PHc=;
 b=RCTHvd5Zek8JrmEkZrKl9bKhdsuvWAMtIJzKT8VJIM7T2cTKDFviUSRae+FgYfYZoq
 MuF5YoKF3W13Bqu2Xh6iU1timHJ2SV1lvvPXvYtjyKl8N04LCYKPLTIl2dQKiFEavDMi
 CufXhZQyH+BaJ3/PZV38kDJm4Fs9/bRzmpaUwI6Te2u/XLsJX7kpS57gLYI5GnNOMAmw
 P0XV7J98cfPQdRlTOHSOmMW/plzBG5efORCaQGs+AeN44scv8FkrKxJMVWlF/9xc9TcW
 7a12e1vnnH06b3l4DSMomUhRR+TPOPmAdo8r8npE7tE+SdVL7F5YrvOFqG+HXYg6Jf0x
 QHRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797962376; x=1798567176;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PfxmD4P9dRMuoxpYfZnPKFJgVOhPkh7ndfUG/7Z0PHc=;
 b=OpezT8MJcQYZZ+7Vx/3gU1tG1kkzGjQX+v4q96CZYcQASb1kZUVK+qX5isgtCezgLM
 JdcABCbouwXPzdE5HoCgW73IeNYfmy9PkqIpWceN+9NUICzp5ZC7y75/NP2+oEzAHzNk
 I0Q/FSxuQESmeFcs7GiTwT1/+aEfdMcYCrwKB063es6V1gMcM1UobT6lPKhiKkvNfJg6
 /WaYs3GklBr6E/QQow58nbSeLvUZMddWxsqGdQ76NG0n6H2V00ALPICGZO2PL9PPUuEk
 AfUDH/qqG+3++757ZC1EAS7uBOkaG5vYUfOlkNcK/ZSgDqlcfJfBV5GfICiCxflSmAbx
 /aIw==
X-Gm-Message-State: AB4q+uEIlmwDZ7XFvKzSEXQ3pmWduYS1bcgU4jI41q3S73qAUJEt7cWq
 539OHPHiYlYmapOvVTYEUgSp57ZX6HlrW0tByf9gb068MsF9qRQvPXjX
X-Gm-Gg: AZFdTZdiBtYZdUpLDzoFlU6aJgzWJe6GAonvNHi9HdzFVPyEDr9LLLajOkiqQitNPT/
 gcqh7vBEowwUnX+tJdnVrUSww1h+uHXpQZS5AUDuI4Th5oIoIo3HnNZqp8hznsmZFH4/LnNjyiS
 WGztAafAYVyOKAtnNf1mzzBtmkp+SRB7sSzE2i/ypPVsoEsDUtv62hfUFcmgS+vShvH+Pfhl3po
 UhunSWKTVkafsTuOkpWIF/j6EynTjtd6/GxuKM3udJOVIypOxeo2Z8TvJTr4iReku2eqz4Gwbvh
 nfum93LFlAehO4YaJLS3Hlg4MlBvL4O9fTZSs7jvWXNW8144Ud+OrCQnEPnRGczTWMlyKCI2Ded
 Cs5/Xiu2rCz9du43EfD6iQCt9qFo9BR4pwp0uGy5lXkFvkBBpuBH3izNw9cCy9ixNbkQ2Dlz2Kf
 tacBX2D67Oz2HNdH6p1UXTAcBIdum3GadSy5jr5Xw/HcocoTu5vE9qgzFDXtdj85RyWVgbcRCcp
 OojprRD8zIF9+5r0WOOLpuPA1xNRskHdrdf5cKRHwPGK2N6+GkkV/5bMQUqEqv+gDRpz+fmrc8t
 miUZ6v/YrYQ9ilOy34qTD/2VTwPGoX2pTCafQ21glYpg3gAGRHepTXi3Pc5FCaBniQ37nCVAi1i
 IG3gfgnygU+L9FU4m6QQn6ZRp9XDHZ2TFeG3atpD2VOpUYsL6A8g2eqilCxluc2ic+l4=
X-Received: by 2002:a05:620a:290d:b0:94c:9b36:73db with SMTP id
 af79cd13be357-9562a7bdda8mr517967885a.29.1797962376455; 
 Tue, 22 Dec 2026 09:59:36 -0800 (PST)
Received: from localhost.localdomain (c-69-141-67-19.hsd1.nj.comcast.net.
 [69.141.67.19]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm848433185a.6.2026.12.22.09.59.35
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 22 Dec 2026 09:59:35 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org, ssaha2000@gmail.com,
 oaroraetimis@gmail.com, hamohammed.sa@gmail.com, simona@ffwll.ch,
 melissa.srw@gmail.com, corbet@lwn.net, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, tipreaditya@gmail.com
Subject: [PATCH v3] drm/vkms: Keep composition enabled for concurrent users
Date: Tue, 22 Dec 2026 12:59:26 -0500
Message-ID: <20261222175926.99863-1-tipreaditya@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
the same lock in the vblank callback. Hold one vblank reference from
the first user until the last user leaves. If two users race to start
composition, drop the extra vblank reference.

Track whether each writeback job acquired a composer reference so
cleanup of a prepared but uncommitted job cannot drop another user's
reference. Propagate errors when starting CRC capture, which can race
with CRTC disable. Warn if acquiring the reference for writeback fails
since the atomic helpers enable the CRTC before issuing writeback.

Fixes: dbd9d80c1b2e ("drm/vkms: Add support for writeback")
Link: https://lore.kernel.org/r/c5957e58-802d-4a4a-9808-7f043e36ebda@gmail.com/
Tested-by: Sidharth Saha <ssaha2000@gmail.com>
Signed-off-by: Aditya Tipre <tipreaditya@gmail.com>
---
Changes in v3
- Rebase onto drm-misc-next at 0e00e8557a1b. Only the surrounding
  context changed, including the gamma LUT comments in vkms_drv.h.
- Describe the writeback-only failure reported by Sidharth Saha
  and carry forward his Tested-by for v2.

Validation on ARM64 QEMU with one and two CPUs, KASAN and lockdep

With the IGT v4 series [1], writeback-preserves-crc timed out on the
unpatched kernel and passed with this change on both CPU counts.

Running writeback-fb-id followed by writeback-check-output in the
same process hit a fence timeout in one of three two-CPU runs on the
unpatched kernel. All six runs passed with this change, as did all
six with the proposed VKMS initialization changes [2] also applied.

With unmodified IGT at 45b7aef25, the one-CPU runs showed framebuffer
checksum mismatches both with and without this change. The first
patch in [1] waits for writeback before reusing the framebuffer.

VKMS unloaded successfully after writeback-fb-id in 20 cycles with
this change and 20 more with [2] applied. No KASAN or lockdep reports
were observed.

v2 https://lore.kernel.org/r/20261129210542.53757-1-tipreaditya@gmail.com/
[1] https://lore.kernel.org/r/20261129180700.89278-1-tipreaditya@gmail.com/
[2] https://lore.kernel.org/r/20261215-vkms-init-decouple-v1-0-bc7eec579815@gmail.com/

 Documentation/gpu/vkms.rst            |  5 ---
 drivers/gpu/drm/vkms/vkms_composer.c  | 47 ++++++++++++++++++++++-----
 drivers/gpu/drm/vkms/vkms_crtc.c      |  5 +--
 drivers/gpu/drm/vkms/vkms_drv.h       |  9 ++---
 drivers/gpu/drm/vkms/vkms_writeback.c |  9 +++--
 5 files changed, 52 insertions(+), 23 deletions(-)

diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
index 1e79e62a6bc4..fe7dc8def44a 100644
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
index 6ef98984183d..37fd435abe4a 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -827,19 +827,44 @@ int vkms_verify_crc_source(struct drm_crtc *crtc, const char *src_name,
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
+	spin_lock_irq(&out->lock);
+	if (out->composer_users) {
+		out->composer_users++;
+		spin_unlock_irq(&out->lock);
+		return 0;
+	}
+	spin_unlock_irq(&out->lock);
+
+	ret = drm_crtc_vblank_get(&out->crtc);
+	if (ret)
+		return ret;
+
+	spin_lock_irq(&out->lock);
+	already_enabled = out->composer_users != 0;
+	out->composer_users++;
+	spin_unlock_irq(&out->lock);
+
+	/* Another user may have enabled composition while we got vblank. */
+	if (already_enabled)
+		drm_crtc_vblank_put(&out->crtc);
+
+	return 0;
+}
+
+void vkms_composer_put(struct vkms_output *out)
+{
+	bool last_user;
 
 	spin_lock_irq(&out->lock);
-	old_enabled = out->composer_enabled;
-	out->composer_enabled = enabled;
+	last_user = --out->composer_users == 0;
 	spin_unlock_irq(&out->lock);
 
-	if (old_enabled)
+	if (last_user)
 		drm_crtc_vblank_put(&out->crtc);
 }
 
@@ -850,8 +875,12 @@ int vkms_set_crc_source(struct drm_crtc *crtc, const char *src_name)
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
index ab8ef23d93c4..10f954eef499 100644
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
index 2df905159abd..643f352a5bdc 100644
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
index 8e0218ac9cce..d99506fc817a 100644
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
