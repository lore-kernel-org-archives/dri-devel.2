Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA2C606A32D
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 18:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cX+nna/9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8338A89D7F;
	Sun, 29 Nov 2026 18:41:54 +0000 (UTC)
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com
 [209.85.167.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3CB889D7F
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 18:41:47 +0000 (UTC)
Received: by mail-oi1-f174.google.com with SMTP id
 5614622812f47-57e45405af6so2030024b6e.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 10:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795977707; x=1796582507; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0FWnnfnaVde/Fv7mKzqndoQGLgBJmw7Qa5RO5vl4J+0=;
 b=cX+nna/9G8ofm7Sx/qXu0+fznPStnZnwdHCGTQGPcMBokX+vui3nJbM4gyTHuemPGA
 Ls6eB82nuPaFntHyhskle4QBNzjS97aH39A05d8n7JxTVLUMtMVJKE2xGBLVC14YnRTu
 /5+RDsgzAdHcb/+RwY5iOaY7g2+y0uY0KZwS4jkInqdpwuHDo8xKD4HX+Zwsl4Um5Y5l
 gn2lsBIJmyG/USNMOPCfAeZvXVZib2uEaoeSSVU1gx8un8AsztBK4RGB7a/U1hXn2/1K
 vdSDB9KfFXzP/IY7sMMF6yk28aZit+Ttv/KPx2qroNB8Ac8jALXzc7O4VykubdL2Tjsa
 FIhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795977707; x=1796582507;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0FWnnfnaVde/Fv7mKzqndoQGLgBJmw7Qa5RO5vl4J+0=;
 b=bgl2JCcFd+hJShfSMtuYcVjbEEcLNHJ7fGGzAvGUlXwSh5w5ZFLVZCvxTlnWSiAMNv
 AfFGN+rP0PjQtIx0JVdS1goK5YrIKVKRmf8FPh9Y5lnmjr1j7OV99zIpPbjd8q2lYzC8
 KI4wPd8kA0GscyNkMLNywCFFRlhVwKYk/p/whq0w4togIyMuJ5mFXNA/ykcfXrPOWsEi
 d8R/e9MAO9j5d5G8gfC5kk//D28rNcTmldI4nEEicgyO+V3c2PS+XybfL9jLE1SRrEj5
 Hd0ihPnY58+zquMIMqRuMzZkWGQk1me7ZK+HqFkmQ+WuLTPIy7xZhf34PLj9liN/dC5C
 LKKw==
X-Gm-Message-State: APuU4Z/RiAR7RynprxhgMKAaro+yPDKWrzu4fFJlipQjxIgjhM0z20GW
 quT1mWvtIq+k3UOavbxHv0nzz/lexqVOecodp6l5RBIN+FscMNh4Jq7O
X-Gm-Gg: AZFdTZdqBEVQLf+YkjyjneVlGHWmnYOFByLr87ejtJqL3FVGnJE5CZ2jD4wbTMCcnVg
 S/FZIIv7bmD9P+xbRB3Jz5NFVhZgEVTwaGGFnSjdPWTM58tAcLTDWB4OLq0Z8Q/+eZvuqhnkCSO
 VbyN7NYFYaqd4C6gLiFizJGWz6GuegjXuQ0w4jPDpdZV+EZbjELxvCTkfKfGlZGTsdIYAm7LXsV
 7x5j7dniIyS2n1jYqLQwTCEgEuMsb3c6yv2n7MOIVL1Yo2kM4DUQPlSeqO9UDIcoc+D8WVgCvqB
 hDMwY6HJ5SfKtdTEc/V/aBVdeR48i4fU6iBtBjz7h1PgubEBJmmhJphoQnzMf4MrqzM8TTI4Dke
 8NGjTseQ7WNiuI8BrK0rRdHNrz8b1Cw3LFdiQmzguBAGky+1vYpkI8Z3JFXe8IY801j/gdTKGC1
 pSjLVuGlULUcRvGabXdKn/48tMR/2xcTTdd+BhLF3TngNa2xapGc5nlf5WViyXIanLkYEEPsrTb
 oBgNggrKjxXRFG7tI0y5n0IuWXGEu+C6npRehbZYm8QGPbTvUSWLnZ+5f7eeim5q73WXu1HiPEE
 +fxbM5Fp/ZGBrC+OoJers0WWQOIARRMnrH3M1B2v5x4/LRHIoBlipQmANGEbofEreBpIsy8iXWB
 Bx72FkOOjMFA=
X-Received: by 2002:a05:6808:6d92:b0:574:93c0:5aea with SMTP id
 5614622812f47-57a0c6c050dmr28385344b6e.63.1795977706843; 
 Sun, 29 Nov 2026 10:41:46 -0800 (PST)
Received: from localhost.localdomain ([72.12.197.23])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a35e5ab03sm22929710b6e.16.2026.11.29.10.41.45
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 29 Nov 2026 10:41:46 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org, hamohammed.sa@gmail.com, simona@ffwll.ch,
 melissa.srw@gmail.com, oaroraetimis@gmail.com, corbet@lwn.net,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 tipreaditya@gmail.com
Subject: [PATCH RESEND] drm/vkms: Keep composition enabled for concurrent users
Date: Sun, 29 Nov 2026 13:41:41 -0500
Message-ID: <20261129184141.14809-1-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261025194727.89093-1-tipreaditya@gmail.com>
References: <20261025194727.89093-1-tipreaditya@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: atipre <tipreaditya@gmail.com>

CRC capture and writeback share composer_enabled. Cleaning up a writeback
clears this flag even when CRC capture is still active. The composer then
stops producing CRC samples while the CRC data file remains open. Cleanup
of a prepared but uncommitted writeback can also disable composition for
another user.

Replace the shared boolean with a user count protected by the output lock.
Hold one vblank reference for the combined lifetime of all composer users,
refunding redundant references when concurrent first users race. Track
whether each writeback job acquired a composer reference so its cleanup
only releases a reference it owns. Propagate CRC acquisition errors and
signal a failed writeback's own fence before cleaning up the unqueued job.
Read the user count under the output lock in the vblank callback and remove
the resolved documentation TODO.

A local IGT kms_writeback@writeback-preserves-crc regression times out
reading CRCs on the unmodified kernel and passes with this change on ARM64
QEMU with one and two CPUs. All four existing applicable writeback subtests
also pass; two unsupported XRGB2101010 subtests skip on both kernels.

Fixes: dbd9d80c1b2e ("drm/vkms: Add support for writeback")
Signed-off-by: atipre <tipreaditya@gmail.com>
---
Resending the October 25 submission; no changes to the code or commit
message.

Retested on November 29 against mainline
ca20d5a011d35fc25e328fe31ac47f7aae557c5a (7.4-rc4), using the
posted IGT v4 series based on c9e2cc3119d9. Fresh baseline and patched
ARM64 kernels used the same configuration, with lockdep and atomic-sleep
checks enabled. With one and two CPUs in QEMU/HVF:
- The standalone regression times out reading CRCs on baseline and passes
  with the fix.
- The full writeback suite reproduces the same distinction; all four
  existing applicable subtests pass on both kernels. The two unsupported
  XRGB2101010 subtests skip on both.
- No kernel WARN, Oops, panic, or hung-task diagnostics were detected.

Both normal kernel builds and a focused W=1 VKMS build pass without
compiler warnings. An initial full-tree W=1 attempt stopped on existing
ARM64 syscall-table override-init diagnostics before applying the patch.

Original submission:
https://lore.kernel.org/dri-devel/20261025194727.89093-1-tipreaditya@gmail.com/

The accompanying IGT regression is now available as v4:
https://lore.kernel.org/dri-devel/20261129180700.89278-1-tipreaditya@gmail.com/

There is also an overlapping composer-user series:
https://lore.kernel.org/dri-devel/20261119-composer-v4-0-5973fc9296ee@gmail.com/
Please advise which implementation should move forward and how best to
coordinate.

 Documentation/gpu/vkms.rst            |  5 ---
 drivers/gpu/drm/vkms/vkms_composer.c  | 47 ++++++++++++++++++++++-----
 drivers/gpu/drm/vkms/vkms_crtc.c      |  5 +--
 drivers/gpu/drm/vkms/vkms_drv.h       |  9 ++---
 drivers/gpu/drm/vkms/vkms_writeback.c | 21 ++++++++++--
 5 files changed, 64 insertions(+), 23 deletions(-)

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
index 0fc915a954ba..5860e86e66b6 100644
--- a/drivers/gpu/drm/vkms/vkms_composer.c
+++ b/drivers/gpu/drm/vkms/vkms_composer.c
@@ -711,19 +711,44 @@ int vkms_verify_crc_source(struct drm_crtc *crtc, const char *src_name,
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
 
 	spin_lock_irq(&out->lock);
-	old_enabled = out->composer_enabled;
-	out->composer_enabled = enabled;
+	already_enabled = out->composer_users != 0;
+	out->composer_users++;
 	spin_unlock_irq(&out->lock);
 
-	if (old_enabled)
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
+
+	spin_lock_irq(&out->lock);
+	last_user = --out->composer_users == 0;
+	spin_unlock_irq(&out->lock);
+
+	if (last_user)
 		drm_crtc_vblank_put(&out->crtc);
 }
 
@@ -734,8 +759,12 @@ int vkms_set_crc_source(struct drm_crtc *crtc, const char *src_name)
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
index fe17f49305a9..69ec6b14a864 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -17,7 +17,7 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
 {
 	struct vkms_output *output = drm_crtc_to_vkms_output(crtc);
 	struct vkms_crtc_state *state;
-	bool ret, fence_cookie;
+	bool ret, fence_cookie, composer_enabled;
 
 	fence_cookie = dma_fence_begin_signalling();
 
@@ -27,9 +27,10 @@ static bool vkms_crtc_handle_vblank_timeout(struct drm_crtc *crtc)
 		DRM_ERROR("vkms failure on handling vblank");
 
 	state = output->composer_state;
+	composer_enabled = output->composer_users != 0;
 	spin_unlock(&output->lock);
 
-	if (state && output->composer_enabled) {
+	if (state && composer_enabled) {
 		u64 frame = drm_crtc_accurate_vblank_count(crtc);
 
 		/* update frame_start only if a queued vkms_composer_worker()
diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
index 381483aa4fb0..4919d8036668 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.h
+++ b/drivers/gpu/drm/vkms/vkms_drv.h
@@ -89,6 +89,7 @@ struct vkms_writeback_job {
 	struct iosys_map data[DRM_FORMAT_MAX_PLANES];
 	struct vkms_frame_info wb_frame_info;
 	pixel_write_t pixel_write;
+	bool composer_ref;
 };
 
 /**
@@ -210,8 +211,7 @@ struct vkms_crtc_state {
  *	       vblank timestamps
  * @composer_workq: Ordered workqueue for @composer_state.composer_work.
  * @lock: Lock used to protect concurrent access to the composer
- * @composer_enabled: Protected by @lock, true when the VKMS composer is active (crc needed or
- *		      writeback)
+ * @composer_users: Protected by @lock, number of CRC capture and writeback users
  * @composer_state: Protected by @lock, current state of this VKMS output
  * @composer_lock: Lock used internally to protect @composer_state members
  */
@@ -222,7 +222,7 @@ struct vkms_output {
 	struct workqueue_struct *composer_workq;
 	spinlock_t lock;
 
-	bool composer_enabled;
+	unsigned int composer_users;
 	struct vkms_crtc_state *composer_state;
 
 	spinlock_t composer_lock;
@@ -317,7 +317,8 @@ int vkms_verify_crc_source(struct drm_crtc *crtc, const char *source_name,
 
 /* Composer Support */
 void vkms_composer_worker(struct work_struct *work);
-void vkms_set_composer(struct vkms_output *out, bool enabled);
+int vkms_composer_get(struct vkms_output *out);
+void vkms_composer_put(struct vkms_output *out);
 void vkms_writeback_row(struct vkms_writeback_job *wb, const struct line_buffer *src_buffer, int y);
 
 /* Writeback */
diff --git a/drivers/gpu/drm/vkms/vkms_writeback.c b/drivers/gpu/drm/vkms/vkms_writeback.c
index ecf29a2c0c8e..584a71862aaf 100644
--- a/drivers/gpu/drm/vkms/vkms_writeback.c
+++ b/drivers/gpu/drm/vkms/vkms_writeback.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0+
 
+#include <linux/dma-fence.h>
 #include <linux/iosys-map.h>
 
 #include <drm/drm_atomic.h>
@@ -118,7 +119,9 @@ static void vkms_wb_cleanup_job(struct drm_writeback_connector *connector,
 
 	drm_framebuffer_put(vkmsjob->wb_frame_info.fb);
 
-	vkms_set_composer(vkms_output, false);
+	/* Prepared jobs can be cleaned up without ever being committed. */
+	if (vkmsjob->composer_ref)
+		vkms_composer_put(vkms_output);
 	kfree(vkmsjob);
 }
 
@@ -137,13 +140,25 @@ static void vkms_wb_atomic_commit(struct drm_connector *conn,
 	struct vkms_writeback_job *active_wb;
 	struct vkms_frame_info *wb_frame_info;
 	u32 wb_format = fb->format->format;
+	int ret;
 
 	if (!conn_state)
 		return;
 
-	vkms_set_composer(output, true);
-
 	active_wb = conn_state->writeback_job->priv;
+	ret = vkms_composer_get(output);
+	if (ret) {
+		struct drm_writeback_job *job = conn_state->writeback_job;
+
+		conn_state->writeback_job = NULL;
+		if (job->out_fence) {
+			dma_fence_set_error(job->out_fence, ret);
+			dma_fence_signal(job->out_fence);
+		}
+		drm_writeback_cleanup_job(job);
+		return;
+	}
+	active_wb->composer_ref = true;
 	wb_frame_info = &active_wb->wb_frame_info;
 
 	spin_lock_irq(&output->composer_lock);
-- 
2.50.1 (Apple Git-155)

