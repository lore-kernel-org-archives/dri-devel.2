Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F04E606A325
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 21:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OeZZfZFP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F4FA10E040;
	Sun, 29 Nov 2026 21:05:59 +0000 (UTC)
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com
 [209.85.160.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B1B210E040
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 21:05:53 +0000 (UTC)
Received: by mail-oa1-f48.google.com with SMTP id
 586e51a60fabf-4b563403c7eso2304973fac.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 13:05:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795986352; x=1796591152; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zrTvKCW3cYxQZq9g3kgf8QjaOKjbaLJA8UYrhrmPDAs=;
 b=OeZZfZFPumkX2fkrA5X7O3k0EtlglfnNqGofqTRf7fa7XtPIbB8YVqUIQ8iSE2Zlq4
 jBpFVJQe58qSeVgpM4DpZSKmiu9K+9uALR6jYMhLyIiFDxXeWMqqpRiEiTiLcEonhmcN
 8f4tm/Vav+t2FGId5yWC7bFfdm1aShp5nD1tJZ3OV30UTXk/2iZYziy9zXVCogjXwu5k
 uy+Wtnl2Hba2RRuJBNMOJAKSTBiDz1c6JzaYrLA5Qy9fXMaEPESo8T2tIFeKY49HsTYe
 +T+NKLI3Xgyiv742bTrj5IAoDBl1BVWduEkWjzxPP95Bj/xzNkG5nPn3iRqm7HpDhtEC
 5lMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795986352; x=1796591152;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zrTvKCW3cYxQZq9g3kgf8QjaOKjbaLJA8UYrhrmPDAs=;
 b=xscXLHr6wY3Jdl+v+nhHA2FgX5LbBm3QcxXfbIfNXJ+HVCW3OUx3S+ApwCb6a+IHRZ
 j3MIkphPlnuMNo2BryincBZJtkyTF/SQdWVEiQhzGuh2YDGb2AfsIo1R+SfK0zXLsouC
 XXTQeB8Za6RsRzyuvd+/2LSGlnM6ynpg0VoJ3QGO0Z+x9zE90M96myhaP43EwON8Nzx8
 AT6eETAs/7RLb+I+Vx/9TYGS0dhYfaU9tAwb+ikQsWs+CujL3y1hFvln9wX8H/djAc9/
 60DrHjg13nvdRLCedNd1KR1nkgA71ZWjyONktmygNboGnIoKU53qQJjom1jQCvT3vq83
 0H6w==
X-Gm-Message-State: APuU4Z8DWBdI9EAUznbsY9S4Vt3XNHHFp8LfLqBlL+uZ/8o9nuoe4tQ0
 /TnOlVd1AFcbUqFjY8PKmFCskZ3Gplq/2NwWT76V41BZAgZ1m1tcRokb
X-Gm-Gg: AZFdTZedjFFc73QMb5qSirGesynbBjQz1SbEAeU8oCuw/oKPkElRVnJsu2WSb/H2nNS
 JsMKWvD453N0N4v6DDQH5nbNp60YvnObub/2i0FDNQUmnkfkXeticccon9NaopSFSwMkbll83GS
 SdJ1ZBAXO+Pplohv+vZAWUB3FhbkDY0XNV7yl3HF3XnfWBXPCN8Gf9dgs2mZaCJanM/KTXXqvz0
 pUX6UfCnBWE83b0ZMU4uAKLm+I5gj/NkuOO5gi5J5X1lvQxv/vw0Oo2aS+qnmnNWi09THzXX8nQ
 s3SFFg9mBk5J6LKAIKMQeyaqscVqPuGVsjo1h3wFr+ygiKKmkjvxTjf2y5ypCjGtQKArPPOsLkp
 Lm4ASnKNtajyLvCwzH5dNAfFowQGEewEXl7el3lnU054SPxgSNyply6tEjH9j9XTPv9ralsoELg
 YbttpmTEYHNiPMQ1PsRzdZj5iXSK/Cy7pgTx8CpPxzhZtf268mIPS4yluf8tJsxkvRo7K1lExja
 AuWqFEX3WV8xWgcWjuYQDklQXwoMNgrwd+AlOvYrQJGRo/wHOEACfYZ+Jj6L5mpWgVhv0ax7o58
 WdXuhEfd6WyaEenlCDuG5tecvgEtfdn374y6YVCZEUYjQciOX8GopeO8Z0TBEXiVmfwkpLnJJ/L
 IkPErfb5thcwLIjps5n/SrkQ5UP32jfo=
X-Received: by 2002:a05:6870:b155:b0:4bf:1877:9efc with SMTP id
 586e51a60fabf-4bf1877c3b8mr26583952fac.41.1795986351803; 
 Sun, 29 Nov 2026 13:05:51 -0800 (PST)
Received: from localhost.localdomain ([72.12.197.23])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5f7ae7dcsm25988993fac.8.2026.11.29.13.05.50
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 29 Nov 2026 13:05:51 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org, oaroraetimis@gmail.com,
 hamohammed.sa@gmail.com, simona@ffwll.ch, melissa.srw@gmail.com,
 corbet@lwn.net, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 tipreaditya@gmail.com
Subject: [PATCH v2] drm/vkms: Keep composition enabled for concurrent users
Date: Sun, 29 Nov 2026 16:05:42 -0500
Message-ID: <20261129210542.53757-1-tipreaditya@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CRC capture and writeback share composer_enabled. Cleaning up a writeback
clears this flag even when CRC capture is still active. The composer then
stops producing CRC samples while the CRC data file remains open. Cleanup
of a prepared but uncommitted writeback can also disable composition for
another user.

Replace the shared boolean with a user count protected by the output lock.
Hold one vblank reference for the combined lifetime of all composer users,
refunding redundant references when concurrent first users race. Track
whether each writeback job acquired a composer reference so its cleanup
only releases a reference it owns. Read the user count under the output
lock in the vblank callback and remove the resolved documentation TODO.

The atomic helpers enable the CRTC before issuing writeback, so warn if
acquiring the writeback reference unexpectedly fails. Opening the CRC
data file can race with a CRTC disable, so return any error from
acquiring its composer reference.

The IGT kms_writeback@writeback-preserves-crc regression times out reading
CRCs on unmodified mainline and passes with this change on ARM64 QEMU
with one and two CPUs. Four existing writeback subtests pass on both
kernels. IGT skips the two XRGB2101010 subtests because the format is
unsupported.

Fixes: dbd9d80c1b2e ("drm/vkms: Add support for writeback")
Signed-off-by: Aditya Tipre <tipreaditya@gmail.com>
---
Changes in v2:
- Remove the manual fence-error and job-cleanup branch from the writeback
  commit hook. DRM enables the CRTC and makes vblank available before
  dispatching writeback. Record a successful get for job cleanup and warn
  if this invariant fails. Keep CRC-open error propagation (Oarora Etimis).
- Retest the IGT v4 standalone regression and writeback suite with one and
  two CPUs on ARM64 QEMU/HVF, with lockdep and atomic-sleep checks enabled.
  Baseline and v2 use mainline ca20d5a011d3 and the same configuration.
  The focused VKMS W=1 build is clean.

Original submission:
https://lore.kernel.org/r/20261025194727.89093-1-tipreaditya@gmail.com/
Review:
https://lore.kernel.org/r/9cd4ada9-00e1-4032-84a4-7ccd12b54f35@gmail.com/
IGT regression:
https://lore.kernel.org/r/20261129180700.89278-1-tipreaditya@gmail.com/

 Documentation/gpu/vkms.rst            |  5 ---
 drivers/gpu/drm/vkms/vkms_composer.c  | 47 ++++++++++++++++++++++-----
 drivers/gpu/drm/vkms/vkms_crtc.c      |  5 +--
 drivers/gpu/drm/vkms/vkms_drv.h       |  9 ++---
 drivers/gpu/drm/vkms/vkms_writeback.c |  9 +++--
 5 files changed, 52 insertions(+), 23 deletions(-)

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
index 0fc915a954badb04792b0ce180ec95a5242a71e9..5860e86e66b69dcddc54a870a7f84ead9dfce418 100644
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
index fe17f49305a9e30ba1229fefb1d3d26ebea95d2d..69ec6b14a864382566a15a47c6b7037b30e21f12 100644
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
index 381483aa4fb05c240b2a2fc5f328241ed23f6648..4919d8036668256e38423a081a651702304904a8 100644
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
index ecf29a2c0c8e0b3348df43296c1453307f308b11..ea02675be635823dd29a86727097d1b89c1e9d80 100644
--- a/drivers/gpu/drm/vkms/vkms_writeback.c
+++ b/drivers/gpu/drm/vkms/vkms_writeback.c
@@ -118,7 +118,9 @@ static void vkms_wb_cleanup_job(struct drm_writeback_connector *connector,
 
 	drm_framebuffer_put(vkmsjob->wb_frame_info.fb);
 
-	vkms_set_composer(vkms_output, false);
+	/* Prepared jobs can be cleaned up without ever being committed. */
+	if (vkmsjob->composer_ref)
+		vkms_composer_put(vkms_output);
 	kfree(vkmsjob);
 }
 
@@ -141,9 +143,10 @@ static void vkms_wb_atomic_commit(struct drm_connector *conn,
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

base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a

-- 
2.50.1 (Apple Git-155)

