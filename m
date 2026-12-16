Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D99606A324
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCrBarLm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BACFB112568;
	Wed, 16 Dec 2026 08:34:50 +0000 (UTC)
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com
 [209.85.215.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 899A210E24B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:27:42 +0000 (UTC)
Received: by mail-pg1-f170.google.com with SMTP id
 41be03b00d2f7-ce1b6a65227so653964a12.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 21:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797398862; x=1798003662; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j2AuBETJJ4MsFBIu1ioj4L86Ri6zSnRcNPi7cFa+1u8=;
 b=rCrBarLm41R3FuwYrzeA43T2rtyeDMtfWQPzFfX8t6ApC7mfC+JahpcxhfkVCrkL52
 1s5/NdYywl6CCvd1guOFzko2Fi150TXKEaWF1UTg9WrmiXnA+NO7uu4ccXScmqHuCsCd
 Sw7ZRfk9Tt5NeXZdXVOhvXmp8UazMOjZ7+hXRotIHXG8+SGcvtf7+rRPM9Ml4EbTXOy0
 Xa8rYX2SAXlWqEa48HrpTtKq9M0CbYMuqiUhuaa2aMxlws0TsqnRMTvHXioPEZpWfgkN
 WFMETkJojNBaI7qLkTlewvsANSKBJGEFplscw8NMTfY+UBVIydt3rP0FArULFCI9fkye
 qCjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797398862; x=1798003662;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=j2AuBETJJ4MsFBIu1ioj4L86Ri6zSnRcNPi7cFa+1u8=;
 b=XzmIEzMgDcb7oS/fEBWRDCrT1unAoEdcwpDPJDJftIfiBCZV89En6hThzkdu832JvY
 w2zJ6I2QWWdcHuEavDDa4sGghECOHWh8O8vldosrr6i0dg8t56RkozvxlnMhvz0M+R7L
 4JcgXfzhaorSEAhnkTcTb7T7xsVo5pv46edOAcYf2yMIZXuQRM+5Bca06l65vfaHELHl
 U/95FFRTuuPq2IybcvzBtH73+9LFRmVPk7HnXDoJwTr9KMltb4fY2Bj52t3eS0pcx08A
 dm+JR3dfHN/haBRbz8az18xWOrfJyLupFDdv4raa1YryVyx64WN092J+1e8qk5aAaXsf
 9adw==
X-Gm-Message-State: AB4q+uHRoiW88LHTv4gpeIdDGx2TQ/eZDtTXKOKU97qg27xWJ7XJZEZ0
 nVOWjB5EmMc3uhQfEmsakuSjYzUnkc6DPCb25nwT6eZfqBnrzrvfHvMC
X-Gm-Gg: AZFdTZcPdbtqkEFh9bWMhqGWwlZRKIMTvUZNL2jCqU8RvtyeOwSjE/Pk9XqkUcX2rum
 w9tbO8gF8ChQMz4I7eBH2NeB4qpeLPohUWJmv06H4mokpDVYosyrdzcRpqYZu2JBEbDibc6WAI3
 HWPclabPGpPItrAWxe2SzjMfe/g8B6KqE8wdTB5Mbzzk5cqN79skwTXNwrCZY20wqcYu+PuThDA
 S09n2Y1f05VslNVO/ISBdBwG54BRQIquL6IhU2QbcqHaZMrti6sAzloB5I1RncmilMiNIjAAfDG
 hmrEYXdYIkUfPNTbi2aBQF2ZHQJ0iPB06YcMYrJyFjfDfLZp90bCbGFpta870vZLLNzwwfz/eRT
 MLf2bRieP0tfxGJxW0R2tuwIHJLZeovN3FF3lvBslhoW/kq6eOoDREPTZKE/zrHqJexRblBZW33
 LgKh8Fp7ag5yS7bWmFxUzulyAEDCFfpHwf2VRGO+0eopLoFhRQ44taMuZ9aDUcdrKC8vx3/bPXB
 zGlkxUrlQXrRS7s7rGr8CrVy28hiXSiPy4dkgeyN09t/DAgRPrv3SyeTrPzZe6k+jT8IEUYldPv
 X+xH8820jKas8AWRC53cWG2fFLd8HiLmWgksfo9c7DCrfp1H+EXSKR16g0SOqEfgogzqmJt2Yf9
 w1vFag4O3SC3Pg2pn
X-Received: by 2002:a17:90b:2791:b0:3b3:b621:4026 with SMTP id
 98e67ed59e1d1-3b94c27ff2emr913965a91.0.1797398861870; 
 Tue, 15 Dec 2026 21:27:41 -0800 (PST)
Received: from localhost.localdomain
 ([2402:1980:c2e1:5b12:1c5c:aa80:12b8:7870])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3daf8fdd5sm1159236a12.26.2026.12.15.21.27.39
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 21:27:41 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>,
 =?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
 Rob Herring <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Dracen W <dracen1111@gmail.com>
Subject: [RFC PATCH 2/2] drm/panfrost: add SUBMIT2 ioctl and advertise
 DRIVER_SYNCOBJ_TIMELINE
Date: Wed, 16 Dec 2026 13:27:02 +0800
Message-ID: <20261216052702.79263-3-dracen1111@gmail.com>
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

Panfrost's legacy DRM_IOCTL_PANFROST_SUBMIT interface only accepts an
array of binary wait syncobj handles and a single binary out_sync
handle, so it cannot pass 64-bit timeline points for waits or signals.
Simply setting DRIVER_SYNCOBJ_TIMELINE without a timeline-capable
submission ioctl would leave userspace unable to submit against
timeline syncobj points directly.

Add DRM_IOCTL_PANFROST_SUBMIT2 with an extensible drm_panfrost_sync_op
array modeled after drm/panthor's sync_op UAPI, supporting arbitrary
combinations of binary and 64-bit timeline wait/signal syncobj
operations per job:

- Strictly validate flags, handle types, timeline values (zero for
  binary syncobjs, non-zero for timeline syncobjs), stride bounds, and
  user pointer arithmetic before allocation.
- Resolve and deduplicate signal targets and pre-allocate
  dma_fence_chain nodes before panfrost_job_push(), ensuring publishing
  completion fences cannot fail once the job is armed.
- Unwrap container wait fences (dma_fence_chain / dma_fence_array) via
  dma_fence_unwrap_for_each() so drm_sched preserves dependency
  deduplication and same-scheduler pipelining.
- Keep legacy DRM_IOCTL_PANFROST_SUBMIT intact for backward
  compatibility.
- Bump driver minor version from 1.7 to 1.8 and advertise
  DRIVER_SYNCOBJ_TIMELINE so userspace (e.g. Mesa panvk) can safely
  gate native timeline syncobj support on driver version >= 1.8.

Modeled after drm/panthor's sync_op UAPI and handling.
Prepared with AI assistance and reviewed against Linux 7.4 DRM/panfrost
internals.

Signed-off-by: Dracen W <dracen1111@gmail.com>
---
 drivers/gpu/drm/panfrost/panfrost_drv.c | 349 +++++++++++++++++++++++-
 include/uapi/drm/panfrost_drm.h         |  98 +++++++
 2 files changed, 445 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panfrost/panfrost_drv.c b/drivers/gpu/drm/panfrost/panfrost_drv.c
index 8ea0e6a..406ba2d 100644
--- a/drivers/gpu/drm/panfrost/panfrost_drv.c
+++ b/drivers/gpu/drm/panfrost/panfrost_drv.c
@@ -7,11 +7,15 @@
 #include <asm/arch_timer.h>
 #endif
 
+#include <linux/dma-fence-unwrap.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 #include <linux/pagemap.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/sizes.h>
+#include <linux/sort.h>
 #include <linux/uaccess.h>
 #include <drm/panfrost_drm.h>
 #include <drm/drm_debugfs.h>
@@ -30,6 +34,16 @@
 
 #define JOB_REQUIREMENTS (PANFROST_JD_REQ_FS | PANFROST_JD_REQ_CYCLE_COUNT)
 
+#define PANFROST_SYNC_OP_FLAGS_MASK \
+	((u32)DRM_PANFROST_SYNC_OP_HANDLE_TYPE_MASK | \
+	 (u32)DRM_PANFROST_SYNC_OP_SIGNAL)
+
+struct panfrost_sync_signal {
+	struct drm_syncobj *syncobj;
+	struct dma_fence_chain *chain;
+	u64 point;
+};
+
 static bool unstable_ioctls;
 module_param_unsafe(unstable_ioctls, bool, 0600);
 
@@ -399,6 +413,334 @@ out_put_syncout:
 	return ret;
 }
 
+static bool panfrost_sync_op_is_signal(const struct drm_panfrost_sync_op *op)
+{
+	return !!(op->flags & DRM_PANFROST_SYNC_OP_SIGNAL);
+}
+
+static int panfrost_check_sync_op(const struct drm_panfrost_sync_op *op)
+{
+	u32 handle_type;
+
+	if (op->flags & ~PANFROST_SYNC_OP_FLAGS_MASK)
+		return -EINVAL;
+
+	handle_type = op->flags & DRM_PANFROST_SYNC_OP_HANDLE_TYPE_MASK;
+	switch (handle_type) {
+	case DRM_PANFROST_SYNC_OP_HANDLE_TYPE_SYNCOBJ:
+		if (op->timeline_value != 0)
+			return -EINVAL;
+		break;
+	case DRM_PANFROST_SYNC_OP_HANDLE_TYPE_TIMELINE_SYNCOBJ:
+		if (op->timeline_value == 0)
+			return -EINVAL;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static struct drm_panfrost_sync_op *
+panfrost_copy_sync_ops(u64 user_ptr, u32 count, u32 stride)
+{
+	struct drm_panfrost_sync_op *ops;
+	u8 __user *in_ptr;
+	size_t total_user_bytes;
+	int ret = 0;
+
+	if (!count)
+		return NULL;
+
+	if (stride < sizeof(*ops) || stride > SZ_4K)
+		return ERR_PTR(-EINVAL);
+
+	if (check_mul_overflow((size_t)count, (size_t)stride,
+			       &total_user_bytes))
+		return ERR_PTR(-EFAULT);
+
+	if (stride != sizeof(*ops)) {
+		uintptr_t end;
+
+		if (check_add_overflow((uintptr_t)user_ptr, total_user_bytes,
+				       &end))
+			return ERR_PTR(-EFAULT);
+	}
+
+	ops = kvmalloc_objs(*ops, count);
+	if (!ops)
+		return ERR_PTR(-ENOMEM);
+
+	in_ptr = u64_to_user_ptr(user_ptr);
+
+	if (stride == sizeof(*ops)) {
+		if (copy_from_user(ops, in_ptr, total_user_bytes))
+			ret = -EFAULT;
+	} else {
+		u32 i;
+
+		for (i = 0; i < count; i++) {
+			ret = copy_struct_from_user(&ops[i], sizeof(*ops),
+						    in_ptr, stride);
+			if (ret)
+				break;
+			in_ptr += stride;
+		}
+	}
+
+	if (ret) {
+		kvfree(ops);
+		return ERR_PTR(ret);
+	}
+
+	return ops;
+}
+
+static int panfrost_sync_signal_cmp(const void *a, const void *b)
+{
+	const struct panfrost_sync_signal *sa = a;
+	const struct panfrost_sync_signal *sb = b;
+
+	if (sa->syncobj < sb->syncobj)
+		return -1;
+	if (sa->syncobj > sb->syncobj)
+		return 1;
+	if (sa->point < sb->point)
+		return -1;
+	if (sa->point > sb->point)
+		return 1;
+	return 0;
+}
+
+static void panfrost_free_sync_signals(struct panfrost_sync_signal *signals,
+				       u32 count)
+{
+	u32 i;
+
+	for (i = 0; i < count; i++) {
+		dma_fence_chain_free(signals[i].chain);
+		if (signals[i].syncobj)
+			drm_syncobj_put(signals[i].syncobj);
+	}
+
+	kvfree(signals);
+}
+
+static int
+panfrost_prepare_sync_signals(struct drm_file *file,
+			      const struct drm_panfrost_sync_op *ops,
+			      u32 op_count,
+			      struct panfrost_sync_signal **out_signals,
+			      u32 *out_count)
+{
+	struct panfrost_sync_signal *signals;
+	u32 i, idx = 0, sig_count = 0;
+	int ret;
+
+	for (i = 0; i < op_count; i++) {
+		ret = panfrost_check_sync_op(&ops[i]);
+		if (ret)
+			return ret;
+
+		if (panfrost_sync_op_is_signal(&ops[i]))
+			sig_count++;
+	}
+
+	if (!sig_count) {
+		*out_signals = NULL;
+		*out_count = 0;
+		return 0;
+	}
+
+	signals = kvmalloc_objs(*signals, sig_count, GFP_KERNEL | __GFP_ZERO);
+	if (!signals)
+		return -ENOMEM;
+
+	for (i = 0; i < op_count; i++) {
+		if (!panfrost_sync_op_is_signal(&ops[i]))
+			continue;
+
+		signals[idx].syncobj = drm_syncobj_find(file, ops[i].handle);
+		if (!signals[idx].syncobj) {
+			ret = -ENOENT;
+			goto err_free;
+		}
+		signals[idx].point = ops[i].timeline_value;
+		idx++;
+	}
+
+	/*
+	 * Sort by (syncobj, point) so duplicate signal targets are collapsed
+	 * in O(n log n) time and multiple points on the same timeline are
+	 * added in ascending order.
+	 */
+	if (sig_count > 1) {
+		u32 unique = 1;
+
+		sort(signals, sig_count, sizeof(*signals),
+		     panfrost_sync_signal_cmp, NULL);
+
+		for (i = 1; i < sig_count; i++) {
+			if (signals[i].syncobj == signals[unique - 1].syncobj &&
+			    signals[i].point == signals[unique - 1].point) {
+				drm_syncobj_put(signals[i].syncobj);
+				signals[i].syncobj = NULL;
+				continue;
+			}
+			if (unique != i) {
+				signals[unique] = signals[i];
+				signals[i].syncobj = NULL;
+			}
+			unique++;
+		}
+		sig_count = unique;
+	}
+
+	/*
+	 * Pre-allocate timeline chain nodes before panfrost_job_push() so
+	 * publishing completion fences cannot fail once the job is armed.
+	 */
+	for (i = 0; i < sig_count; i++) {
+		if (!signals[i].point)
+			continue;
+
+		signals[i].chain = dma_fence_chain_alloc();
+		if (!signals[i].chain) {
+			ret = -ENOMEM;
+			goto err_free;
+		}
+	}
+
+	*out_signals = signals;
+	*out_count = sig_count;
+	return 0;
+
+err_free:
+	panfrost_free_sync_signals(signals, sig_count);
+	return ret;
+}
+
+static int panfrost_add_sync_deps(struct drm_file *file,
+				  struct panfrost_job *job,
+				  const struct drm_panfrost_sync_op *ops,
+				  u32 op_count)
+{
+	u32 i;
+
+	for (i = 0; i < op_count; i++) {
+		struct dma_fence_unwrap iter;
+		struct dma_fence *fence, *f;
+		int ret;
+
+		if (panfrost_sync_op_is_signal(&ops[i]))
+			continue;
+
+		ret = drm_syncobj_find_fence(file, ops[i].handle,
+					     ops[i].timeline_value, 0, &fence);
+		if (ret)
+			return ret;
+
+		/*
+		 * Unwrap container fences (chains/arrays) so drm_sched sees
+		 * the underlying scheduler fences for deduplication and
+		 * pipelining.
+		 */
+		dma_fence_unwrap_for_each(f, &iter, fence) {
+			if (dma_fence_is_signaled(f))
+				continue;
+
+			ret = drm_sched_job_add_dependency(&job->base,
+							   dma_fence_get(f));
+			if (ret) {
+				dma_fence_put(fence);
+				return ret;
+			}
+		}
+
+		dma_fence_put(fence);
+	}
+
+	return 0;
+}
+
+static void panfrost_push_sync_signals(struct panfrost_sync_signal *signals,
+				       u32 count, struct dma_fence *fence)
+{
+	u32 i;
+
+	for (i = 0; i < count; i++) {
+		if (signals[i].chain) {
+			drm_syncobj_add_point(signals[i].syncobj,
+					      signals[i].chain,
+					      fence, signals[i].point);
+			/* Chain ownership transferred to syncobj. */
+			signals[i].chain = NULL;
+		} else {
+			drm_syncobj_replace_fence(signals[i].syncobj, fence);
+		}
+	}
+}
+
+static int panfrost_ioctl_submit2(struct drm_device *dev, void *data,
+				  struct drm_file *file)
+{
+	struct drm_panfrost_submit2 *args = data;
+	struct panfrost_sync_signal *signals = NULL;
+	struct drm_panfrost_sync_op *ops;
+	struct panfrost_job *job;
+	u32 signal_count = 0;
+	int ret;
+
+	if (args->flags || !args->jc ||
+	    (args->requirements & ~JOB_REQUIREMENTS))
+		return -EINVAL;
+
+	ops = panfrost_copy_sync_ops(args->sync_ops, args->sync_op_count,
+				     args->sync_op_stride);
+	if (IS_ERR(ops))
+		return PTR_ERR(ops);
+
+	ret = panfrost_prepare_sync_signals(file, ops, args->sync_op_count,
+					    &signals, &signal_count);
+	if (ret)
+		goto out_free_ops;
+
+	job = panfrost_job_create(dev, file, args->jc, args->requirements,
+				  args->jm_ctx_handle);
+	if (IS_ERR(job)) {
+		ret = PTR_ERR(job);
+		goto out_free_signals;
+	}
+
+	ret = panfrost_add_sync_deps(file, job, ops, args->sync_op_count);
+	if (ret)
+		goto out_cleanup_job;
+
+	ret = panfrost_lookup_bos(file, args->bo_handles,
+				  args->bo_handle_count, job);
+	if (ret)
+		goto out_cleanup_job;
+
+	ret = panfrost_job_push(job);
+	if (ret)
+		goto out_cleanup_job;
+
+	panfrost_push_sync_signals(signals, signal_count,
+				   job->render_done_fence);
+
+out_cleanup_job:
+	if (ret)
+		drm_sched_job_cleanup(&job->base);
+	panfrost_job_put(job);
+out_free_signals:
+	panfrost_free_sync_signals(signals, signal_count);
+out_free_ops:
+	kvfree(ops);
+
+	return ret;
+}
+
 static int
 panfrost_ioctl_wait_bo(struct drm_device *dev, void *data,
 		       struct drm_file *file_priv)
@@ -769,6 +1111,7 @@ static const struct drm_ioctl_desc panfrost_drm_driver_ioctls[] = {
 	PANFROST_IOCTL(JM_CTX_DESTROY,	jm_ctx_destroy,	DRM_RENDER_ALLOW),
 	PANFROST_IOCTL(SYNC_BO,		sync_bo,	DRM_RENDER_ALLOW),
 	PANFROST_IOCTL(QUERY_BO_INFO,	query_bo_info,	DRM_RENDER_ALLOW),
+	PANFROST_IOCTL(SUBMIT2,		submit2,	DRM_RENDER_ALLOW),
 };
 
 static void panfrost_gpu_show_fdinfo(struct panfrost_device *pfdev,
@@ -835,9 +1178,11 @@ static const struct file_operations panfrost_drm_driver_fops = {
  *	   PANFROST_IOCTL_QUERY_BO_INFO and
  *	   DRM_PANFROST_PARAM_SELECTED_COHERENCY
  * - 1.7 - adds PERFCNT_DUMP state field
+ * - 1.8 - adds SUBMIT2 ioctl with timeline syncobj support
  */
 static const struct drm_driver panfrost_drm_driver = {
-	.driver_features	= DRIVER_RENDER | DRIVER_GEM | DRIVER_SYNCOBJ,
+	.driver_features	= DRIVER_RENDER | DRIVER_GEM | DRIVER_SYNCOBJ |
+				  DRIVER_SYNCOBJ_TIMELINE,
 	.open			= panfrost_open,
 	.postclose		= panfrost_postclose,
 	.show_fdinfo		= panfrost_show_fdinfo,
@@ -847,7 +1192,7 @@ static const struct drm_driver panfrost_drm_driver = {
 	.name			= "panfrost",
 	.desc			= "panfrost DRM",
 	.major			= 1,
-	.minor			= 7,
+	.minor			= 8,
 
 	.gem_create_object	= panfrost_gem_create_object,
 	.gem_prime_import	= panfrost_gem_prime_import,
diff --git a/include/uapi/drm/panfrost_drm.h b/include/uapi/drm/panfrost_drm.h
index 7831c48..9d15e75 100644
--- a/include/uapi/drm/panfrost_drm.h
+++ b/include/uapi/drm/panfrost_drm.h
@@ -26,6 +26,7 @@ extern "C" {
 #define DRM_PANFROST_JM_CTX_DESTROY		0x0b
 #define DRM_PANFROST_SYNC_BO			0x0c
 #define DRM_PANFROST_QUERY_BO_INFO		0x0d
+#define DRM_PANFROST_SUBMIT2			0x0e
 
 #define DRM_IOCTL_PANFROST_SUBMIT		DRM_IOW(DRM_COMMAND_BASE + DRM_PANFROST_SUBMIT, struct drm_panfrost_submit)
 #define DRM_IOCTL_PANFROST_WAIT_BO		DRM_IOW(DRM_COMMAND_BASE + DRM_PANFROST_WAIT_BO, struct drm_panfrost_wait_bo)
@@ -39,6 +40,7 @@ extern "C" {
 #define DRM_IOCTL_PANFROST_JM_CTX_DESTROY	DRM_IOWR(DRM_COMMAND_BASE + DRM_PANFROST_JM_CTX_DESTROY, struct drm_panfrost_jm_ctx_destroy)
 #define DRM_IOCTL_PANFROST_SYNC_BO		DRM_IOWR(DRM_COMMAND_BASE + DRM_PANFROST_SYNC_BO, struct drm_panfrost_sync_bo)
 #define DRM_IOCTL_PANFROST_QUERY_BO_INFO	DRM_IOWR(DRM_COMMAND_BASE + DRM_PANFROST_QUERY_BO_INFO, struct drm_panfrost_query_bo_info)
+#define DRM_IOCTL_PANFROST_SUBMIT2		DRM_IOW(DRM_COMMAND_BASE + DRM_PANFROST_SUBMIT2, struct drm_panfrost_submit2)
 
 /*
  * Unstable ioctl(s): only exposed when the unsafe unstable_ioctls module
@@ -496,6 +498,102 @@ struct drm_panfrost_jm_ctx_destroy {
 	__u32 pad;
 };
 
+/**
+ * enum drm_panfrost_sync_op_flags - Synchronization operation flags.
+ */
+enum drm_panfrost_sync_op_flags {
+	/** @DRM_PANFROST_SYNC_OP_HANDLE_TYPE_MASK: Sync handle type mask. */
+	DRM_PANFROST_SYNC_OP_HANDLE_TYPE_MASK = 0xff,
+
+	/** @DRM_PANFROST_SYNC_OP_HANDLE_TYPE_SYNCOBJ: Binary syncobj handle. */
+	DRM_PANFROST_SYNC_OP_HANDLE_TYPE_SYNCOBJ = 0,
+
+	/**
+	 * @DRM_PANFROST_SYNC_OP_HANDLE_TYPE_TIMELINE_SYNCOBJ: Timeline syncobj
+	 * handle.
+	 */
+	DRM_PANFROST_SYNC_OP_HANDLE_TYPE_TIMELINE_SYNCOBJ = 1,
+
+	/** @DRM_PANFROST_SYNC_OP_WAIT: Wait operation. */
+	DRM_PANFROST_SYNC_OP_WAIT = 0 << 31,
+
+	/** @DRM_PANFROST_SYNC_OP_SIGNAL: Signal operation. */
+	DRM_PANFROST_SYNC_OP_SIGNAL = (int)(1u << 31),
+};
+
+/**
+ * struct drm_panfrost_sync_op - Synchronization operation.
+ *
+ * Modeled after struct drm_panthor_sync_op.
+ */
+struct drm_panfrost_sync_op {
+	/**
+	 * @flags: Combination of enum drm_panfrost_sync_op_flags values.
+	 * Unknown bits must be zero.
+	 */
+	__u32 flags;
+
+	/** @handle: Syncobj handle. */
+	__u32 handle;
+
+	/**
+	 * @timeline_value: Timeline point value.
+	 *
+	 * Must be zero when the handle type is
+	 * %DRM_PANFROST_SYNC_OP_HANDLE_TYPE_SYNCOBJ, and non-zero when the
+	 * handle type is %DRM_PANFROST_SYNC_OP_HANDLE_TYPE_TIMELINE_SYNCOBJ.
+	 */
+	__u64 timeline_value;
+};
+
+/**
+ * struct drm_panfrost_submit2 - ioctl argument for submitting a GPU job
+ * with binary and timeline syncobj operations.
+ */
+struct drm_panfrost_submit2 {
+	/** @jc: GPU virtual address of the job descriptor chain head. */
+	__u64 jc;
+
+	/**
+	 * @bo_handles: Optional user pointer to a __u32 array of GEM BO
+	 * handles referenced by the job.
+	 */
+	__u64 bo_handles;
+
+	/**
+	 * @sync_ops: Optional user pointer to an array of
+	 * struct drm_panfrost_sync_op entries describing wait and signal
+	 * operations for this job.
+	 */
+	__u64 sync_ops;
+
+	/** @bo_handle_count: Number of GEM BO handles in @bo_handles. */
+	__u32 bo_handle_count;
+
+	/** @sync_op_count: Number of sync operations in @sync_ops. */
+	__u32 sync_op_count;
+
+	/**
+	 * @sync_op_stride: Size in bytes of each entry in @sync_ops.
+	 *
+	 * Must be at least sizeof(struct drm_panfrost_sync_op) when
+	 * @sync_op_count is non-zero; ignored when @sync_op_count is zero.
+	 */
+	__u32 sync_op_stride;
+
+	/** @requirements: Combination of PANFROST_JD_REQ_* flags. */
+	__u32 requirements;
+
+	/**
+	 * @jm_ctx_handle: JM context handle, or zero to use the default
+	 * context.
+	 */
+	__u32 jm_ctx_handle;
+
+	/** @flags: Reserved for future extensions; must be zero. */
+	__u32 flags;
+};
+
 #if defined(__cplusplus)
 }
 #endif
-- 
2.54.0 (Apple Git-157)

