Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959E6606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SnP2KZon
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 830C910EADA;
	Sat,  2 Jan 2027 10:50:09 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D535910E03A
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 13:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:Date:Message-ID:To:Subject:MIME-Version:
 Content-Type; bh=9jwNEdB6+qsVGvPCMEG5IT84GsuHfmltYpybJwSff5w=;
 b=SnP2KZon/9C2mmtJ9hrFcviAhWBM/4W6SlN3Q+XlI1M8zHe9p+bbDNbMvPvqLn
 z/7c7GZiMASZFhWnxdn9IOWbjmhCFucWS7dym63mLPruzrmrWckZOer0HqeQfDCe
 tNc1lyH4BuckOBVQtC26VXrz6i97xwnEK7QhocmbUTn7k=
From: Hao Liu <15515732093@163.com>
Date: Thu, 31 Dec 2026 13:31:37 +0000
Message-ID: <b0e0e066c57645f191f63cff4d3738f3.v2.15515732093@163.com>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
Subject: [PATCH v2] accel/qaic: cap the number of entries in count-based ioctls
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CM-TRANSID: _____wD3Hz48WTZrs3qfSw--.21453S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtw13Gry7Ar17AF4UAr43ZFb_yoWxXr18pF
 Z5ZFyYqrZ8JrWxWry2va4DZ34Fgw48u3yUJryxK34rAF12grnYg3WYkryDJr1rA34xCFWa
 qF9F9FZY9F1UAaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UNtxDUUUUU=
X-CM-SenderInfo: zprvkiavxtjimztbiqqrwthudrp/xtbC5gDOxms2WUBuYQAA3l
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The attach-slice, execute/partial-execute and perf-stats ioctls take a
user-controlled hdr.count and use it, unbounded, to size a
memdup_user()/memdup_array_user() allocation and to drive loops over
the copied array. memdup_*() is kmalloc-backed, so a count that asks
for more than KMALLOC_MAX_SIZE triggers the allocator's WARN and a
huge-allocation failure path instead of a clean error; the loops also
iterate with a signed int against the unsigned count. A local user
with access to the accel device can trigger the WARN at will, e.g.
QAIC_EXECUTE with count = 0xffffffff.

Cap the count at 1M entries, the same bound drm/syncobj adopted for
its handle arrays, and switch the three allocations to kvmalloc so
the largest legitimate request (1M attach-slice entries) does not
need physically contiguous memory. Counts above the cap are rejected
with -EINVAL before any allocation. No legitimate workload attaches,
executes or queries anywhere near 1M BOs/slices in one ioctl; the
device FIFO depth bounds useful execute batches far below that.

Signed-off-by: Hao Liu <15515732093@163.com>
---
v2: split from series (the two patches are unrelated); resend with fixed mail formatting (v1 was corrupted by quoted-printable encoding)

 drivers/accel/qaic/qaic_data.c | 64 ++++++++++++++++++++++++++--------
 1 file changed, 49 insertions(+), 15 deletions(-)

diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_data.c
index 9ae0a82..3a751b7 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -17,11 +17,13 @@
 #include <linux/moduleparam.h>
 #include <linux/overflow.h>
 #include <linux/scatterlist.h>
+#include <linux/sizes.h>
 #include <linux/spinlock.h>
 #include <linux/srcu.h>
 #include <linux/string.h>
 #include <linux/types.h>
 #include <linux/uaccess.h>
+#include <linux/vmalloc.h>
 #include <linux/wait.h>
 #include <drm/drm_file.h>
 #include <drm/drm_gem.h>
@@ -990,6 +992,14 @@ static int qaic_attach_slicing_bo(struct qaic_device *qdev, struct qaic_bo *bo,
 	return 0;
 }
 
+/*
+ * Upper bound on the number of entries a single count-based ioctl
+ * (attach slice, execute, perf stats) may carry. Matches the 1M cap
+ * drm/syncobj applies to its user handle arrays; keeps the copied
+ * array allocation and the signed-int loops over it bounded.
+ */
+#define QAIC_MAX_IOCTL_ENTRIES	SZ_1M
+
 int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_file *file_priv)
 {
 	struct qaic_attach_slice_entry *slice_ent;
@@ -1004,7 +1014,8 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
 	struct qaic_bo *bo;
 	int ret;
 
-	if (args->hdr.count == 0)
+	if (args->hdr.count == 0 ||
+	    args->hdr.count > QAIC_MAX_IOCTL_ENTRIES)
 		return -EINVAL;
 
 	if (check_mul_overflow((unsigned long)args->hdr.count,
@@ -1039,12 +1050,17 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
 
 	user_data = u64_to_user_ptr(args->data);
 
-	slice_ent = memdup_user(user_data, arg_size);
-	if (IS_ERR(slice_ent)) {
-		ret = PTR_ERR(slice_ent);
+	slice_ent = kvmalloc(arg_size, GFP_KERNEL);
+	if (!slice_ent) {
+		ret = -ENOMEM;
 		goto unlock_dev_srcu;
 	}
 
+	if (copy_from_user(slice_ent, user_data, arg_size)) {
+		ret = -EFAULT;
+		goto free_slice_ent;
+	}
+
 	obj = drm_gem_object_lookup(file_priv, args->hdr.handle);
 	if (!obj) {
 		ret = -ENOENT;
@@ -1092,7 +1108,7 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
 	list_add_tail(&bo->bo_list, &bo->dbc->bo_lists);
 	srcu_read_unlock(&dbc->ch_lock, rcu_id);
 	mutex_unlock(&bo->lock);
-	kfree(slice_ent);
+	kvfree(slice_ent);
 	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
 	srcu_read_unlock(&usr->qddev_lock, usr_rcu_id);
 
@@ -1107,7 +1123,7 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
 put_bo:
 	drm_gem_object_put(obj);
 free_slice_ent:
-	kfree(slice_ent);
+	kvfree(slice_ent);
 unlock_dev_srcu:
 	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
 unlock_usr_srcu:
@@ -1371,12 +1387,19 @@ static int __qaic_execute_bo_ioctl(struct drm_device *dev, void *data, struct dr
 	received_ts = ktime_get_ns();
 
 	size = is_partial ? sizeof(struct qaic_partial_execute_entry) : sizeof(*exec);
-	if (args->hdr.count == 0)
+	if (args->hdr.count == 0 ||
+	    args->hdr.count > QAIC_MAX_IOCTL_ENTRIES)
 		return -EINVAL;
 
-	exec = memdup_array_user(u64_to_user_ptr(args->data), args->hdr.count, size);
-	if (IS_ERR(exec))
-		return PTR_ERR(exec);
+	exec = kvmalloc_array(args->hdr.count, size, GFP_KERNEL);
+	if (!exec)
+		return -ENOMEM;
+
+	if (copy_from_user(exec, u64_to_user_ptr(args->data),
+			   args->hdr.count * size)) {
+		kvfree(exec);
+		return -EFAULT;
+	}
 
 	usr = file_priv->driver_priv;
 	usr_rcu_id = srcu_read_lock(&usr->qddev_lock);
@@ -1450,7 +1473,7 @@ static int __qaic_execute_bo_ioctl(struct drm_device *dev, void *data, struct dr
 	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
 unlock_usr_srcu:
 	srcu_read_unlock(&usr->qddev_lock, usr_rcu_id);
-	kfree(exec);
+	kvfree(exec);
 	return ret;
 }
 
@@ -1843,12 +1866,23 @@ int qaic_perf_stats_bo_ioctl(struct drm_device *dev, void *data, struct drm_file
 		goto unlock_dev_srcu;
 	}
 
-	ent = memdup_array_user(u64_to_user_ptr(args->data), args->hdr.count, sizeof(*ent));
-	if (IS_ERR(ent)) {
-		ret = PTR_ERR(ent);
+	if (args->hdr.count > QAIC_MAX_IOCTL_ENTRIES) {
+		ret = -EINVAL;
 		goto unlock_dev_srcu;
 	}
 
+	ent = kvmalloc_objs(*ent, args->hdr.count, GFP_KERNEL);
+	if (!ent) {
+		ret = -ENOMEM;
+		goto unlock_dev_srcu;
+	}
+
+	if (copy_from_user(ent, u64_to_user_ptr(args->data),
+			   args->hdr.count * sizeof(*ent))) {
+		ret = -EFAULT;
+		goto free_ent;
+	}
+
 	for (i = 0; i < args->hdr.count; i++) {
 		obj = drm_gem_object_lookup(file_priv, ent[i].handle);
 		if (!obj) {
@@ -1893,7 +1927,7 @@ int qaic_perf_stats_bo_ioctl(struct drm_device *dev, void *data, struct drm_file
 		ret = -EFAULT;
 
 free_ent:
-	kfree(ent);
+	kvfree(ent);
 unlock_dev_srcu:
 	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
 unlock_usr_srcu:

