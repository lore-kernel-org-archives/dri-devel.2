Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806A9606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:04:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V4hPRlAW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C626112D63;
	Thu, 17 Dec 2026 08:04:29 +0000 (UTC)
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4547A11290A
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:49:30 +0000 (UTC)
Received: by mail-dy2-f7.google.com with SMTP id
 5a478bee46e88-387362aa672so436253eec.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797428969; x=1798033769; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=H6vkYjUTaRZn/9PpwYDq7xDmiZ3bMwU/VloRGAW9xCg=;
 b=V4hPRlAWC2HzhArzbe31tyWYO0ZN0rBAf9AZKFkQQTz3aBMSDBYlbn3A5EWTjcq/Fa
 nnV2wg4BF/J2jJRCWewC80/D4Tez0NLxgBG6v8Tswbk4vE7XgzZHuJWRC/1nxGbna8I3
 C11Oc4PXaqPw/Wg/FnlYBznOgLaIbfdQL+Is00XWd0M7B7ZUS8igd61UdHxvB0t/5d2U
 1zbuXJRSE9c9Eq5CsfLAhRetVaAI5Du04qIMm/4fBOF8wzQ52ybwdXzhjmMrCxWhr5es
 MP3mZr92qe9tv4Dv3PAHHgYDxmxP8mfBZ+Y3PkWIGNfewKKSz2BfSw1jzeepbnpV0lAz
 nc7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797428969; x=1798033769;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=H6vkYjUTaRZn/9PpwYDq7xDmiZ3bMwU/VloRGAW9xCg=;
 b=qGRwKJ3AqIIThsnH8NtrSQbbzH3Xvn5mhxc8Rzz1UiiWgb8cTq8yfzutV+9IIjzS1U
 GPMsbVs7oHGYe/cqqiMyS/MEszsWNK3eEST0eSxdmOdqvMt2zbWmSa25T30pCetGtQNH
 tg0SSXhFgzs6IcTXUnRAG55szE7nGwnOg48u3wPfi43dxBss+Z2rmz5IksvlxLyMMKhk
 /5ZfXNSYkqb3/4vZg7glPDC+LYOPWLMhVz3MQJ7SICrxRMnrgxMMDm65/d2y0m6NazyS
 NPYc34/1lKw09EKEz8IrTQENhwKFDto6UWY+fyHXapwW1nqkm0iEN1Joa3Peu8QQlDgW
 pEvA==
X-Gm-Message-State: AB4q+uE1DGgEu+aT60JvCIWj/ZYlz/yiFN1ZDOoGnSKg7KY0wlKzY7W9
 AIZ+WyAFx0QpvZKCPTZEetctrFL2dDuHCDk7TChgC47iYd3L422L+AbDRmz/30pPzjo=
X-Gm-Gg: AZFdTZfrMYmByWlnkmGUkzdUfXPBcn7TI5RT7cjGRgNxwP/NJqBwpsBRbxdBk/Ewsc+
 Tm2ZoPMYtw27Spaxc0ctYBaFmGhle6jVEs20XaIqYXny8kzbT9oBp7/Gnf03/zLIgNR10z97j60
 5WvjDcgUYQiQO78TsFptcF9Be99A0DejJnAKp0FMhmYa7DWm5vHgulNk7lYd7iWi8FeQdydsExK
 69+eNbEEp/H6VbdfP7Zsnst50zT3cC7Jm0MlqpNVUxAwC4OBevVRuqyiGu4+WG+z5WX+uvBYpLC
 fJb9YIey8LB6lumnMu9QMzKz6rlEE9lnMJqUyKTwZqAW5Qm13zoGgxvqJgxCA/U3G9l5E8BXC9g
 GSgzZRHL4rBPVh7R1QvtxKSKTW/h1Nd6yI1MYeM4HKC/L7JnqcNDc7bk4ST9GSIwwu8QxxzeQ2X
 GK4aQqG9REv3YhHa071CZCjEOQOr8h49rJa4QAh6fHHvL4aEnMKuaeB+vGbEdUzHS6FY2rEVwrv
 xIE4UsEc85TZmSxFiDBEsbjciAwLdMHya7CVEp/R6pT//R7iGO01WkQW1GtvJUQjatVZromMWOy
 NQwwClf7f6RZggcU6/NXw5vPr7hOrTSHGTick+cOqN9FG5ZYaNya1A==
X-Received: by 2002:a05:693c:228a:b0:36f:4981:da16 with SMTP id
 5a478bee46e88-38a577dc502mr2595275eec.25.1797428969380; 
 Wed, 16 Dec 2026 05:49:29 -0800 (PST)
Received: from DESKTOP-6D59KGG ([2605:52c0:2:6740:be24:11ff:fed5:81ea])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a619ea61esm1990437eec.2.2026.12.16.05.49.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:49:28 -0800 (PST)
From: Zhou Qiuyue <n0ps1edzz@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Dave Airlie <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Willy Tarreau <w@1wt.eu>,
 virtualization@lists.linux.dev, spice-devel@lists.freedesktop.org
Subject: [PATCH v4] drm/qxl: validate relocation destination offsets
Date: Wed, 16 Dec 2026 21:49:23 +0800
Message-ID: <20261216134923.1030-1-n0ps1edzz@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <179240154188.24976.18308245375219473922@gmail.com>
References: <179240154188.24976.18308245375219473922@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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

The QXL execbuffer ioctl lets userspace request relocations into a
destination buffer object at an arbitrary offset.  The offset is not
validated against the size of that object, and it is truncated before
being used, so the relocation write can escape the object.

Keep the destination offset wide and validate the complete 4- or 8-byte
write against the destination object.  QXL protocol structures are
packed, so permit unaligned fields while rejecting writes that cross the
single mapped page.  Use put_unaligned() when applying valid relocations.

For relocations targeting the command BO, validate the relative offset
against the current command before adding the release offset, and use
check_add_overflow() for that addition.  This prevents writes into the
release header or adjacent commands sharing the BO.

Finally, make the fallback mapping path treat page_offset as a byte
offset, consistently with its callers and the io-mapping path, and
propagate mapping failures.

Rejected commands free their release before a dma_fence is initialized.
Zero-initialize the release allocation as required by
dma_fence_was_initialized(), which tests a flag in the embedded fence.
Otherwise stale kmalloc contents can make the error path signal an
uninitialized fence and spin on a stale lock pointer.

OpenAI Codex was used to review the public v3 feedback and prepare the
code and changelog.  Its inputs were the v3 patch, the public review,
and the affected QXL sources.  Boundary-model tests covered object and
command ends, packed fields, and page crossings.  The patch was also
reconstructed against the downloaded base sources.

The patch passes checkpatch.pl --strict with the sign-off check excluded
and builds in a W=1 kernel.  QEMU Q35/TCG tests with one and four CPUs
bound the QXL driver and rejected four invalid relocations at object,
page, wide, and command-header boundaries without a kernel fault.  Full
details are recorded in the accompanying validation report.

Fixes: f64122c1f6ad ("drm: add new QXL driver. (v1.4)")
Cc: stable@vger.kernel.org
Signed-off-by: Zhou Qiuyue <n0ps1edzz@gmail.com>
---
v4:
 - treat page_offset as bytes in the fallback mapping path
 - preserve valid packed, unaligned fields and reject page-straddling writes
 - validate command-relative offsets before checked offset addition
 - propagate mapping failures and unwind reserved buffer objects
 - zero-initialize releases so rejected commands cannot signal a stale fence

v3:
 - require dst_offset alignment to prevent a page-straddling write

v2:
 - use a real-name Signed-off-by
 - note that the reproducer and full report were sent on 2026-10-06

 drivers/gpu/drm/qxl/qxl_ioctl.c   | 67 ++++++++++++++++++++++++++-----
 drivers/gpu/drm/qxl/qxl_object.c  |  6 +--
 drivers/gpu/drm/qxl/qxl_object.h  |  3 +-
 drivers/gpu/drm/qxl/qxl_release.c |  2 +-
 4 files changed, 63 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/qxl/qxl_ioctl.c b/drivers/gpu/drm/qxl/qxl_ioctl.c
index 591b026..6ded25d 100644
--- a/drivers/gpu/drm/qxl/qxl_ioctl.c
+++ b/drivers/gpu/drm/qxl/qxl_ioctl.c
@@ -23,8 +23,10 @@
  *          Alon Levy
  */
 
+#include <linux/overflow.h>
 #include <linux/pci.h>
 #include <linux/uaccess.h>
+#include <linux/unaligned.h>
 
 #include <drm/drm_print.h>
 
@@ -73,7 +75,7 @@ int qxl_map_ioctl(struct drm_device *dev, void *data, struct drm_file *file_priv
 struct qxl_reloc_info {
 	int type;
 	struct qxl_bo *dst_bo;
-	uint32_t dst_offset;
+	u64 dst_offset;
 	struct qxl_bo *src_bo;
 	int src_offset;
 };
@@ -83,19 +85,24 @@ struct qxl_reloc_info {
  * are on vram).
  * *(dst + dst_off) = qxl_bo_physical_address(src, src_off)
  */
-static void
+static int
 apply_reloc(struct qxl_device *qdev, struct qxl_reloc_info *info)
 {
 	void *reloc_page;
 
 	reloc_page = qxl_bo_kmap_atomic_page(qdev, info->dst_bo, info->dst_offset & PAGE_MASK);
-	*(uint64_t *)(reloc_page + (info->dst_offset & ~PAGE_MASK)) = qxl_bo_physical_address(qdev,
-											      info->src_bo,
-											      info->src_offset);
+	if (!reloc_page)
+		return -ENOMEM;
+
+	put_unaligned(qxl_bo_physical_address(qdev, info->src_bo,
+					      info->src_offset),
+		      (u64 *)(reloc_page +
+			      (info->dst_offset & ~PAGE_MASK)));
 	qxl_bo_kunmap_atomic_page(qdev, info->dst_bo, reloc_page);
+	return 0;
 }
 
-static void
+static int
 apply_surf_reloc(struct qxl_device *qdev, struct qxl_reloc_info *info)
 {
 	uint32_t id = 0;
@@ -105,8 +112,13 @@ apply_surf_reloc(struct qxl_device *qdev, struct qxl_reloc_info *info)
 		id = info->src_bo->surface_id;
 
 	reloc_page = qxl_bo_kmap_atomic_page(qdev, info->dst_bo, info->dst_offset & PAGE_MASK);
-	*(uint32_t *)(reloc_page + (info->dst_offset & ~PAGE_MASK)) = id;
+	if (!reloc_page)
+		return -ENOMEM;
+
+	put_unaligned(id, (u32 *)(reloc_page +
+				  (info->dst_offset & ~PAGE_MASK)));
 	qxl_bo_kunmap_atomic_page(qdev, info->dst_bo, reloc_page);
+	return 0;
 }
 
 /* return holding the reference to this object */
@@ -183,6 +195,11 @@ static int qxl_process_single_command(struct qxl_device *qdev,
 
 	/* TODO copy slow path code from i915 */
 	fb_cmd = qxl_bo_kmap_atomic_page(qdev, cmd_bo, (release->release_offset & PAGE_MASK));
+	if (!fb_cmd) {
+		ret = -ENOMEM;
+		goto out_free_release;
+	}
+
 	unwritten = copy_from_user_inatomic_nontemporal
 		(fb_cmd + sizeof(union qxl_release_info) + (release->release_offset & ~PAGE_MASK),
 		 u64_to_user_ptr(cmd->command), cmd->command_size);
@@ -204,6 +221,9 @@ static int qxl_process_single_command(struct qxl_device *qdev,
 	for (i = 0; i < cmd->relocs_num; ++i) {
 		struct drm_qxl_reloc reloc;
 		struct drm_qxl_reloc __user *u = u64_to_user_ptr(cmd->relocs);
+		u32 reloc_size;
+		u64 cmd_size = sizeof(union qxl_release_info) +
+			       (u64)cmd->command_size;
 
 		if (copy_from_user(&reloc, u + i, sizeof(reloc))) {
 			ret = -EFAULT;
@@ -219,6 +239,8 @@ static int qxl_process_single_command(struct qxl_device *qdev,
 			goto out_free_bos;
 		}
 		reloc_info[i].type = reloc.reloc_type;
+		reloc_size = reloc.reloc_type == QXL_RELOC_TYPE_BO ?
+			     sizeof(u64) : sizeof(u32);
 
 		if (reloc.dst_handle) {
 			ret = qxlhw_handle_to_bo(file_priv, reloc.dst_handle, release,
@@ -228,7 +250,27 @@ static int qxl_process_single_command(struct qxl_device *qdev,
 			reloc_info[i].dst_offset = reloc.dst_offset;
 		} else {
 			reloc_info[i].dst_bo = cmd_bo;
-			reloc_info[i].dst_offset = reloc.dst_offset + release->release_offset;
+			if (reloc.dst_offset < sizeof(union qxl_release_info) ||
+			    reloc.dst_offset > cmd_size ||
+			    reloc_size > cmd_size - reloc.dst_offset ||
+			    check_add_overflow(reloc.dst_offset,
+					       (u64)release->release_offset,
+					       &reloc_info[i].dst_offset)) {
+				DRM_DEBUG("reloc dst offset out of bounds\n");
+				ret = -EINVAL;
+				goto out_free_bos;
+			}
+		}
+
+		if (reloc_info[i].dst_offset >
+			    reloc_info[i].dst_bo->tbo.base.size ||
+		    reloc_size > reloc_info[i].dst_bo->tbo.base.size -
+				 reloc_info[i].dst_offset ||
+		    offset_in_page(reloc_info[i].dst_offset) >
+			    PAGE_SIZE - reloc_size) {
+			DRM_DEBUG("reloc dst offset out of bounds\n");
+			ret = -EINVAL;
+			goto out_free_bos;
 		}
 
 		/* reserve and validate the reloc dst bo */
@@ -251,14 +293,19 @@ static int qxl_process_single_command(struct qxl_device *qdev,
 
 	for (i = 0; i < cmd->relocs_num; ++i) {
 		if (reloc_info[i].type == QXL_RELOC_TYPE_BO)
-			apply_reloc(qdev, &reloc_info[i]);
+			ret = apply_reloc(qdev, &reloc_info[i]);
 		else if (reloc_info[i].type == QXL_RELOC_TYPE_SURF)
-			apply_surf_reloc(qdev, &reloc_info[i]);
+			ret = apply_surf_reloc(qdev, &reloc_info[i]);
+		if (ret)
+			goto out_backoff;
 	}
 
 	qxl_release_fence_buffer_objects(release);
 	ret = qxl_push_command_ring_release(qdev, release, cmd->type, true);
+	goto out_free_bos;
 
+out_backoff:
+	qxl_release_backoff_reserve_list(release);
 out_free_bos:
 out_free_release:
 	if (ret)
diff --git a/drivers/gpu/drm/qxl/qxl_object.c b/drivers/gpu/drm/qxl/qxl_object.c
index 313f6c3..c796295 100644
--- a/drivers/gpu/drm/qxl/qxl_object.c
+++ b/drivers/gpu/drm/qxl/qxl_object.c
@@ -204,7 +204,7 @@ int qxl_bo_pin_and_vmap(struct qxl_bo *bo, struct iosys_map *map)
 }
 
 void *qxl_bo_kmap_atomic_page(struct qxl_device *qdev,
-			      struct qxl_bo *bo, int page_offset)
+			      struct qxl_bo *bo, unsigned long page_offset)
 {
 	unsigned long offset;
 	void *rptr;
@@ -223,7 +223,7 @@ void *qxl_bo_kmap_atomic_page(struct qxl_device *qdev,
 	return io_mapping_map_atomic_wc(map, offset + page_offset);
 fallback:
 	if (bo->kptr) {
-		rptr = bo->kptr + (page_offset * PAGE_SIZE);
+		rptr = bo->kptr + page_offset;
 		return rptr;
 	}
 
@@ -232,7 +232,7 @@ fallback:
 		return NULL;
 	rptr = bo_map.vaddr; /* TODO: Use mapping abstraction properly */
 
-	rptr += page_offset * PAGE_SIZE;
+	rptr += page_offset;
 	return rptr;
 }
 
diff --git a/drivers/gpu/drm/qxl/qxl_object.h b/drivers/gpu/drm/qxl/qxl_object.h
index 875f632..8f935f1 100644
--- a/drivers/gpu/drm/qxl/qxl_object.h
+++ b/drivers/gpu/drm/qxl/qxl_object.h
@@ -63,7 +63,8 @@ int qxl_bo_pin_and_vmap(struct qxl_bo *bo, struct iosys_map *map);
 int qxl_bo_vmap_locked(struct qxl_bo *bo, struct iosys_map *map);
 int qxl_bo_vunmap_and_unpin(struct qxl_bo *bo);
 void qxl_bo_vunmap_locked(struct qxl_bo *bo);
-void *qxl_bo_kmap_atomic_page(struct qxl_device *qdev, struct qxl_bo *bo, int page_offset);
+void *qxl_bo_kmap_atomic_page(struct qxl_device *qdev, struct qxl_bo *bo,
+			      unsigned long page_offset);
 void qxl_bo_kunmap_atomic_page(struct qxl_device *qdev, struct qxl_bo *bo, void *map);
 extern struct qxl_bo *qxl_bo_ref(struct qxl_bo *bo);
 extern void qxl_bo_unref(struct qxl_bo **bo);
diff --git a/drivers/gpu/drm/qxl/qxl_release.c b/drivers/gpu/drm/qxl/qxl_release.c
index 06979d0..ffc9e8f 100644
--- a/drivers/gpu/drm/qxl/qxl_release.c
+++ b/drivers/gpu/drm/qxl/qxl_release.c
@@ -91,7 +91,7 @@ qxl_release_alloc(struct qxl_device *qdev, int type,
 	int handle;
 	size_t size = sizeof(*release);
 
-	release = kmalloc(size, GFP_KERNEL);
+	release = kzalloc(size, GFP_KERNEL);
 	if (!release) {
 		DRM_ERROR("Out of memory\n");
 		return -ENOMEM;

base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.56.1.windows.1

