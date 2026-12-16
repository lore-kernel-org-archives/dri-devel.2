Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EB3606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=evXmTYwV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2E6311257F;
	Wed, 16 Dec 2026 08:37:43 +0000 (UTC)
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com
 [209.85.215.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34C0B10E1D6
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:27:39 +0000 (UTC)
Received: by mail-pg1-f170.google.com with SMTP id
 41be03b00d2f7-ce1d4b727daso918935a12.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 21:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797398859; x=1798003659; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VLnUbzQPI6x4fv0JuwMXQwNN60EKYbXh9SGWQCwkJP0=;
 b=evXmTYwVs/mJnFO9FKC4s/GTqYqGK6uOuE+Vfd3Zfa6wo1vNHtY5azu2pCE7fqHtgw
 nLKLFHJI1l3vfb41x/UarcN7YN49jJqZ/ehLArx+G83ZfCihySm7WhfelGdVMtxko0wY
 1NpcIoEVMm6K1RBpsnN7+N2DRNq4CdghKTUeJbRFGx5kXbRoWKr0/QcJxBAAf8HkZ55r
 jhitYmbbrG5OAIhiwvthETzzz9Sc6+f6UmdConzDRBIQfFo5IV6Fy5Y5KQf/PLz8XYQZ
 a9E5neGkD8YIlEns8pxQ0MN8ObaS4vn/9fSGYK5xASWtVI/oq/wZEP4Few+VyXJoKllJ
 MjDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797398859; x=1798003659;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VLnUbzQPI6x4fv0JuwMXQwNN60EKYbXh9SGWQCwkJP0=;
 b=gKSqcrobVIQVWYuVABgYSl9kkFjrxon2DEUIVUAE0RV+k9mIHBoCP9xuPSFRvC+N/a
 znFqxG6hE1k5Cb7OeBOUyHnFP21Humj8xp7qHqnXpq3JUzXjLzXCi62cvoYLr0c0V+vH
 Syvy9hPfEvhQe+6wQWESqbgwxbnzAf5HpQUhsuSxUlwPwT/CClVv5T5h4dAZr5YmMknt
 mZ4CZ2OhNe4u8IxBoaYTtxIWVZkNAI4GH1xd1PWFcq9L9UfJo+ag8zIpFK+5CzaesZFL
 09ZsiON9t9PJeFFnT+OSQxAaXL6hecdxSSzOYGFCFX8xLcSJt3KyljP1rbTuDASR33Qr
 x+4A==
X-Gm-Message-State: AB4q+uE2IVFgHqs2KapwyslPMxGFr668zGkqTpgDN5JiriAnuwN8oJv/
 ODiM7BeXh9oJ53FJ88kc3XyBxrRXtOG9LiQkUos0i4Re8eysGAQ2NB0L
X-Gm-Gg: AZFdTZcRugXzJmIZzukS/XOV3eXYIIL/nDQjfz/c4H3/66rpKLSj9zutg6RS/XM3JES
 IDZgCSthniOkvQ6hiQvn5PwDlyaTvltlkaAIJruxzRdeO4YHxn8QUmcZpbMd21HA9AiVOOrtxYC
 URY+VkYCsGXYDG38vn65tp8IK/fLWxyRIGYT3lTQINvX2KupfOSUT3sDuCM5Hzu8JeS2lGDjXYi
 v0abxHeN9brw5K4vyLT6XARHlygcurP9+CLXM6pViYr5RPfCo7jdBYNVqTvGVb4I+44zsye/V7B
 GFi0vr6IHTD9EBq5Xx3arC9DSdAALfJ9m+gFrHUgZ6vU7wVKAlL6YHM1CevkUYNxV+l4Alzocva
 F0e7560GkKkMrm9hZOz0OPWeCo4motunPDZ5jjFf6Z16zoojX4OJXjvjQW5WgQGPBT1kxmoBPCG
 mtQzngFf1gOW/1MA0hplxvV7VqYlQ3bS8GwJVXZFb2+GHOGqH9vpKC4bHLbjy34Nz/gGHcGVJ+x
 iNWnHCOOa0jrI60bfaKV2Xf+FhMorSaTRXTiIB0teKEoYrhQVAOiUKRtSn/n5Z8SlpynHy0zUIR
 mgQpTHKrGAIs4ExRbejZRVbtqqL0Q8BwA43U0838Uv35k6VfiLj70w/Xi724XBB6mDZjKAivl2m
 U5tBKZqhAGoA3w3f2
X-Received: by 2002:a05:6a21:2c03:b0:41d:4d16:5760 with SMTP id
 adf61e73a8af0-4286538f9a4mr837896637.42.1797398858611; 
 Tue, 15 Dec 2026 21:27:38 -0800 (PST)
Received: from localhost.localdomain
 ([2402:1980:c2e1:5b12:1c5c:aa80:12b8:7870])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3daf8fdd5sm1159236a12.26.2026.12.15.21.27.35
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 21:27:38 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>,
 =?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
 Rob Herring <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Dracen W <dracen1111@gmail.com>
Subject: [RFC PATCH 1/2] drm/panfrost: factor out BO lookup and job creation
 helpers
Date: Wed, 16 Dec 2026 13:27:01 +0800
Message-ID: <20261216052702.79263-2-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216052702.79263-1-dracen1111@gmail.com>
References: <20261216052702.79263-1-dracen1111@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

Decouple panfrost_lookup_bos() from struct drm_panfrost_submit by
passing the userspace BO handle array pointer and count explicitly,
dropping the unused drm_device parameter and switching to
u64_to_user_ptr().

Also extract JM context lookup, panfrost_job allocation, and
drm_sched_job_init() from panfrost_ioctl_submit() into a reusable
panfrost_job_create() helper so a new timeline-capable SUBMIT2 ioctl
can share the exact same job setup path without duplicating code.

No functional change to DRM_IOCTL_PANFROST_SUBMIT.

Prepared with AI assistance and reviewed against Linux 7.4 panfrost
internals.

Signed-off-by: Dracen W <dracen1111@gmail.com>
---
 drivers/gpu/drm/panfrost/panfrost_drv.c | 112 +++++++++++++++---------
 1 file changed, 69 insertions(+), 43 deletions(-)

diff --git a/drivers/gpu/drm/panfrost/panfrost_drv.c b/drivers/gpu/drm/panfrost/panfrost_drv.c
index 91acfa1..8ea0e6a 100644
--- a/drivers/gpu/drm/panfrost/panfrost_drv.c
+++ b/drivers/gpu/drm/panfrost/panfrost_drv.c
@@ -12,6 +12,7 @@
 #include <linux/pagemap.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/uaccess.h>
 #include <drm/panfrost_drm.h>
 #include <drm/drm_debugfs.h>
 #include <drm/drm_drv.h>
@@ -178,9 +179,9 @@ out:
 /**
  * panfrost_lookup_bos() - Sets up job->bo[] with the GEM objects
  * referenced by the job.
- * @dev: DRM device
  * @file_priv: DRM file for this fd
- * @args: IOCTL args
+ * @bo_handles: Userspace pointer to array of GEM BO handles
+ * @bo_handle_count: Number of BO handles in @bo_handles
  * @job: job being set up
  *
  * Resolve handles from userspace to BOs and attach them to job.
@@ -189,23 +190,22 @@ out:
  * failure, because that will happen at panfrost_job_cleanup() time.
  */
 static int
-panfrost_lookup_bos(struct drm_device *dev,
-		  struct drm_file *file_priv,
-		  struct drm_panfrost_submit *args,
-		  struct panfrost_job *job)
+panfrost_lookup_bos(struct drm_file *file_priv,
+		    u64 bo_handles, u32 bo_handle_count,
+		    struct panfrost_job *job)
 {
 	struct panfrost_file_priv *priv = file_priv->driver_priv;
 	struct panfrost_gem_object *bo;
 	unsigned int i;
 	int ret;
 
-	job->bo_count = args->bo_handle_count;
+	job->bo_count = bo_handle_count;
 
 	if (!job->bo_count)
 		return 0;
 
 	ret = drm_gem_objects_lookup(file_priv,
-				     (void __user *)(uintptr_t)args->bo_handles,
+				     u64_to_user_ptr(bo_handles),
 				     job->bo_count, &job->bos);
 	if (ret)
 		return ret;
@@ -287,16 +287,67 @@ fail:
 	return ret;
 }
 
-static int panfrost_ioctl_submit(struct drm_device *dev, void *data,
-		struct drm_file *file)
+/**
+ * panfrost_job_create() - Allocate and initialize a panfrost job.
+ * @dev: DRM device
+ * @file: DRM file for this fd
+ * @jc: GPU virtual address of the job chain head
+ * @requirements: Validated PANFROST_JD_REQ_* flags
+ * @jm_ctx_handle: JM context handle (0 for the default context)
+ *
+ * Return: Initialized job on success, or an ERR_PTR() on failure.
+ */
+static struct panfrost_job *
+panfrost_job_create(struct drm_device *dev, struct drm_file *file,
+		    u64 jc, u32 requirements, u32 jm_ctx_handle)
 {
 	struct panfrost_device *pfdev = to_panfrost_device(dev);
 	struct panfrost_file_priv *file_priv = file->driver_priv;
+	struct panfrost_jm_ctx *jm_ctx;
+	struct panfrost_job *job;
+	int ret, slot;
+
+	jm_ctx = panfrost_jm_ctx_from_handle(file, jm_ctx_handle);
+	if (!jm_ctx)
+		return ERR_PTR(-EINVAL);
+
+	job = kzalloc_obj(*job);
+	if (!job) {
+		panfrost_jm_ctx_put(jm_ctx);
+		return ERR_PTR(-ENOMEM);
+	}
+
+	kref_init(&job->refcount);
+
+	job->pfdev = pfdev;
+	job->jc = jc;
+	job->requirements = requirements;
+	job->flush_id = panfrost_gpu_get_latest_flush_id(pfdev);
+	job->mmu = file_priv->mmu;
+	/* Ownership of the JM context reference transfers to job->ctx. */
+	job->ctx = jm_ctx;
+	job->engine_usage = &file_priv->engine_usage;
+
+	slot = panfrost_job_get_slot(job);
+
+	ret = drm_sched_job_init(&job->base,
+				 &jm_ctx->slot_entity[slot],
+				 1, NULL, file->client_id);
+	if (ret) {
+		panfrost_job_put(job);
+		return ERR_PTR(ret);
+	}
+
+	return job;
+}
+
+static int panfrost_ioctl_submit(struct drm_device *dev, void *data,
+				 struct drm_file *file)
+{
 	struct drm_panfrost_submit *args = data;
 	struct drm_syncobj *sync_out = NULL;
-	struct panfrost_jm_ctx *jm_ctx;
 	struct panfrost_job *job;
-	int ret = 0, slot;
+	int ret = 0;
 
 	if (args->pad)
 		return -EINVAL;
@@ -313,41 +364,19 @@ static int panfrost_ioctl_submit(struct drm_device *dev, void *data,
 			return -ENODEV;
 	}
 
-	jm_ctx = panfrost_jm_ctx_from_handle(file, args->jm_ctx_handle);
-	if (!jm_ctx) {
-		ret = -EINVAL;
+	job = panfrost_job_create(dev, file, args->jc, args->requirements,
+				  args->jm_ctx_handle);
+	if (IS_ERR(job)) {
+		ret = PTR_ERR(job);
 		goto out_put_syncout;
 	}
 
-	job = kzalloc_obj(*job);
-	if (!job) {
-		ret = -ENOMEM;
-		goto out_put_jm_ctx;
-	}
-
-	kref_init(&job->refcount);
-
-	job->pfdev = pfdev;
-	job->jc = args->jc;
-	job->requirements = args->requirements;
-	job->flush_id = panfrost_gpu_get_latest_flush_id(pfdev);
-	job->mmu = file_priv->mmu;
-	job->ctx = panfrost_jm_ctx_get(jm_ctx);
-	job->engine_usage = &file_priv->engine_usage;
-
-	slot = panfrost_job_get_slot(job);
-
-	ret = drm_sched_job_init(&job->base,
-				 &jm_ctx->slot_entity[slot],
-				 1, NULL, file->client_id);
-	if (ret)
-		goto out_put_job;
-
 	ret = panfrost_copy_in_sync(dev, file, args, job);
 	if (ret)
 		goto out_cleanup_job;
 
-	ret = panfrost_lookup_bos(dev, file, args, job);
+	ret = panfrost_lookup_bos(file, args->bo_handles,
+				  args->bo_handle_count, job);
 	if (ret)
 		goto out_cleanup_job;
 
@@ -362,10 +391,7 @@ static int panfrost_ioctl_submit(struct drm_device *dev, void *data,
 out_cleanup_job:
 	if (ret)
 		drm_sched_job_cleanup(&job->base);
-out_put_job:
 	panfrost_job_put(job);
-out_put_jm_ctx:
-	panfrost_jm_ctx_put(jm_ctx);
 out_put_syncout:
 	if (sync_out)
 		drm_syncobj_put(sync_out);
-- 
2.54.0 (Apple Git-157)

