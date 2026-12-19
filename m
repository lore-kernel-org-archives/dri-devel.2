Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECA7606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 17:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DR/KIZE9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCA8210E23E;
	Sat, 19 Dec 2026 17:42:35 +0000 (UTC)
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com
 [209.85.214.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BBA810E49B
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 17:42:29 +0000 (UTC)
Received: by mail-pl1-f172.google.com with SMTP id
 d9443c01a7336-2f56acfa9beso12049655ad.0
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 09:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797702149; x=1798306949; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=b1G/cArOSxyrq+fIxViXwLWA1Yo6KXdTrAIg8FA6YX0=;
 b=DR/KIZE9j0NI9UgEw7kvdnLP52oGYmf4rIKlhBO3eJT76fYLM3+4kLuUSI4zfWM/cq
 u+2UfDpTpkR2pO5WZ4gYLSI8dm8OodrC3BvkXGAtLs69wr8OcPr1w45z1r4FL+zH95I8
 m+tCRdTNFx4+XiTNj/cbAIuV0SROLRXa6bqma2t7PyPHS0dcttHYp419iW3XBvL+sMAF
 KC4QpClNeevLk+940di0z5wQ8H3cvwmtGDbgrcMjn8avI/kbeLXl/eRcPB+dtm8Tu/eT
 aF7ZUcYQnRdh2s68Sx6vqJ0TBUNw5Qm7LIBctJBl3rFZIYj/JhZQhECvN48nrFxULZSH
 dKxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797702149; x=1798306949;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b1G/cArOSxyrq+fIxViXwLWA1Yo6KXdTrAIg8FA6YX0=;
 b=q8zz8xdamsqhjv1JZ+S4DeIQRB9l7l0jfnFtBs4kiAX5rN9RDcT9oI5yyBca89Xzo1
 0gzg2GPC/o5ZNy6ySycMG/Vhy33Hx8ZazNE6zqYdqzc1ov9lKAuGPZKwE7Zn0S6Bnvfp
 W1O0zvwl3SrJtBZLInuD02zO6L1gAdMXZQ+A2kUGRDMHCcBPOmAfUs3nZzVIsT6YJzF5
 AogZeZioZGe49BJwckw0noBwvyToF0jDsqdCcy23eB2+cM1hwkF0aV42HBwfl8XNUngo
 bRBqryiCDFqUlQZN16Q0QNNRRjP6T+9cwVdOetwXaWTTq/Fd5GO83+bvf7pEvVABTFbU
 3Q3w==
X-Forwarded-Encrypted: i=1;
 AL+hErEvBMg1O775vpHpeFds0AFHnK/SIYtya0vzZSLhdnY4OaPnZMJXGFqlWOQ54cwz9S0p3MJZhyt+KgU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHbNOts1SkY+lIWx1Fic7Hi4w9I+fWGArR0Mt0uwI5fwxxEfBf4
 3jtW/W+dGmiBFrMe1qyARFeIDZkPcfP5uU/ntm5b3POIcNvvYWndfCyJ
X-Gm-Gg: AZFdTZc34I3/pIMlg33s4G3xY7KyC5L4Gaj4Gul2R+xTlPbaIr80lcBLp375/SfHeVP
 s69+RfGO9ujly77tqueBAlsER0+boKM86S6ZqTAHpMWi1dLTVT8xQmpp6C1cIt9wuGssDjQgaEH
 /MO6/l5QzQJHnGhEDQh38l2h2qg6O83MC9vxCJnar7X4Ybl/LNSo6lNbozcM5Jte42hfGb9IKsw
 UMyi/Q0xGBNTFl0UjytsfnjmhdXms/E1XL2jORHUP3BVp7oLznQYbUtKeE3AaUYu8hLw3PIG+UE
 uP5ZEtRa1sBr+QII7lHWoV7+TFU2YnS8YoVUQXP74ipimjQNEHJXb1YTw6UQtRbJgGmeQoNC1OP
 ojAypkhuy02pP2FyJ0vXM+8F2ZPZoVpof8quNoZ9fJNRSNjJCc2fgIeBj0Kf7+pvTzBxD6EfUVV
 ae7pNsvx/+fYZyqOCzG6lqkhF3MSYMfxPf9rxvokR2hRtrxUYsBz/oP38Mt44+zjcqmRo6ILyKR
 gFtKwpJ7i7spwCmcRFozKgOhSXBuX5fLDLPz1mF+1Ex+Ovg02gwFrHxKXRFzK7E2SNqfEyn48IR
 /iwnjVAoq4k6guCSZUIpnS6uAV/aYvdsgcjckeqSZA/K/7m8bivUHFUxHX6Wn62gUUizlIqJAN8
 =
X-Received: by 2002:a17:90b:5107:b0:3b9:9dff:b5e8 with SMTP id
 98e67ed59e1d1-3b9b3c23eecmr1658845a91.48.1797702148576; 
 Sat, 19 Dec 2026 09:42:28 -0800 (PST)
Received: from IdeaPad.tailceb3a3.ts.net
 ([2401:4900:1c52:7e2d:ae38:cc9:dee9:6aea])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9b2125730sm1667752a91.1.2026.12.19.09.42.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 09:42:28 -0800 (PST)
From: Daksh Sahni <swizzguy76@gmail.com>
To: karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 ogabbay@kernel.org
Cc: lizhi.hou@amd.com, dri-devel@lists.freedesktop.org,
 linux-api@vger.kernel.org, Daksh Sahni <swizzguy76@gmail.com>
Subject: [PATCH] accel/ivpu: Enforce DRM_IVPU_BO_MAPPABLE on mmap and
 preemption buffers
Date: Sat, 19 Dec 2026 23:10:47 +0530
Message-ID: <20261219174047.135371-1-swizzguy76@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The uapi documents DRM_IVPU_BO_MAPPABLE as "Buffer object can be mapped
using mmap()", but ivpu_gem_funcs.mmap is drm_gem_shmem_object_mmap(),
which never looks at the flag. Any BO can be mmapped through the offset
returned by DRM_IOCTL_IVPU_BO_INFO, or through a dma-buf exported from
it.

Commit 0bf37f45d5c4 ("accel/ivpu: Add support for user-managed
preemption buffer") relies on the flag to keep user-supplied preemption
buffers out of CPU reach: ivpu_job_prepare_bos_for_submit() rejects a
preemption buffer that has DRM_IVPU_BO_MAPPABLE set. Because mmap
ignores the flag, the check is bypassed by creating the BO without
DRM_IVPU_BO_MAPPABLE and mmapping it anyway. Userptr BOs bypass it too:
DRM_IOCTL_IVPU_BO_CREATE_FROM_USERPTR does not accept the flag, yet the
backing pages are the caller's own memory. In both cases user space can
modify the state the firmware saves to and restores from the preemption
buffer while the job is preempted.

Make mmap of a native ivpu BO fail with -EINVAL unless the BO was
created with DRM_IVPU_BO_MAPPABLE. Imported BOs keep going through the
exporter's mmap, which owns their CPU access policy. Also reject
imported BOs, which include userptr BOs, as preemption buffers.

User space that mmaps a BO created without DRM_IVPU_BO_MAPPABLE now
gets -EINVAL. The Level Zero NPU driver only mmaps BOs it created with
the flag, and allocates its preemption buffers without it.

Fixes: 0bf37f45d5c4 ("accel/ivpu: Add support for user-managed preemption buffer")
Signed-off-by: Daksh Sahni <swizzguy76@gmail.com>
---

Notes:
    Tested on a Meteor Lake NPU (8086:7d1d, firmware vpu_37xx_v1.bin
    20261028) with the patch applied to the v7.0 driver: a BO created
    without DRM_IVPU_BO_MAPPABLE could be mmapped and written before the
    patch, and mmap fails with -EINVAL after it. BOs created with the flag
    still map. The preemption buffer check in the submit path is not
    runtime tested.

 drivers/accel/ivpu/ivpu_gem.c | 15 ++++++++++++++-
 drivers/accel/ivpu/ivpu_job.c |  5 +++++
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/ivpu/ivpu_gem.c b/drivers/accel/ivpu/ivpu_gem.c
index c521a53f89bb..bdba23c3cc6b 100644
--- a/drivers/accel/ivpu/ivpu_gem.c
+++ b/drivers/accel/ivpu/ivpu_gem.c
@@ -344,6 +344,19 @@ static enum drm_gem_object_status ivpu_gem_status(struct drm_gem_object *obj)
 	return status;
 }
 
+static int ivpu_gem_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
+{
+	struct ivpu_bo *bo = to_ivpu_bo(obj);
+
+	/* Imported BOs are mapped through the exporter, which owns CPU access policy */
+	if (!drm_gem_is_imported(obj) && !ivpu_bo_is_mappable(bo)) {
+		ivpu_dbg(ivpu_bo_to_vdev(bo), IOCTL, "BO %pe is not mappable\n", bo);
+		return -EINVAL;
+	}
+
+	return drm_gem_shmem_object_mmap(obj, vma);
+}
+
 static const struct drm_gem_object_funcs ivpu_gem_funcs = {
 	.free = ivpu_gem_bo_free,
 	.open = ivpu_gem_bo_open,
@@ -353,7 +366,7 @@ static const struct drm_gem_object_funcs ivpu_gem_funcs = {
 	.get_sg_table = drm_gem_shmem_object_get_sg_table,
 	.vmap = drm_gem_shmem_object_vmap,
 	.vunmap = drm_gem_shmem_object_vunmap,
-	.mmap = drm_gem_shmem_object_mmap,
+	.mmap = ivpu_gem_mmap,
 	.status = ivpu_gem_status,
 	.vm_ops = &drm_gem_shmem_vm_ops,
 };
diff --git a/drivers/accel/ivpu/ivpu_job.c b/drivers/accel/ivpu/ivpu_job.c
index 3d1ba1aa7eea..8a866a5b9860 100644
--- a/drivers/accel/ivpu/ivpu_job.c
+++ b/drivers/accel/ivpu/ivpu_job.c
@@ -874,6 +874,11 @@ ivpu_job_prepare_bos_for_submit(struct drm_file *file, struct ivpu_job *job, u32
 			ivpu_dbg(vdev, IOCTL, "Preemption buffer cannot be mappable\n");
 			return -EINVAL;
 		}
+		/* Imported and userptr BOs stay CPU accessible regardless of BO flags */
+		if (drm_gem_is_imported(&preempt_bo->base.base)) {
+			ivpu_dbg(vdev, IOCTL, "Preemption buffer cannot be imported\n");
+			return -EINVAL;
+		}
 		job->primary_preempt_buf = preempt_bo;
 	}
 

base-commit: b8aedefa151e1ed1e9bfae116f751307173fa179
-- 
2.53.0

