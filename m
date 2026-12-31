Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CFC4606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q3Kq0CgW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC31210EC32;
	Sat,  2 Jan 2027 10:51:32 +0000 (UTC)
X-Greylist: delayed 18717 seconds by postgrey-1.36 at gabe;
 Thu, 31 Dec 2026 20:08:27 UTC
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CE3510E733
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
 MIME-Version; bh=EP/GMXGkGqPqXrd2wn7ZEB+eVM6NloQKF5SDNQaPRcY=;
 b=Q3Kq0CgWWWENDhYfdrgW0flnGq964UDFiIrrItoVw0GfnQ6PWz8uvAoFq+m7K9
 2VINH0e6E7NF4jhBBHkHuAu4JdgkF05/EB2frS2D+6khQ1lTfekzz2Rcal02epFa
 Flg13Ou1FtMiAHh+j/2g93K8WCWaenKY5tkuJdPmbpA60=
From: Hao Liu <15515732093@163.com>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
Subject: [PATCH v4] accel/qaic: bound attach-slice entry processing
Date: Thu, 31 Dec 2026 20:08:17 +0000
Message-ID: <d1f717f4337f41808bcfb22e82d99d05.v4.15515732093@163.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PCgvCgCXHuYztjZrgHAKNg--.1338S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3GrWUZr1DCF43CFW5GFWfKrg_yoWfCFWrpF
 WrAayjqr4rJrW0gFWqq39rA3WYkwn293yxKry8Ga4ayw1Yvr1Fga4YyFyYkF4rJ34DCFy3
 tFnFqa4Y9r4UCaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U-FxUUUUUU=
X-CM-SenderInfo: zprvkiavxtjimztbiqqrwthudrp/xtbDAhYjG2s2tjYe+AAA3X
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

The attach-slice ioctl accepts an entry count without an upper bound, then
copies the entries under SRCU read locks. It maps every slice before
checking total DBC capacity, so a request that cannot fit still incurs
the copy and all mappings, extending the SRCU read-side critical section.

After validating the device, DBC ID, and GEM handle, reject count > nelem
with -EINVAL before copying. Copy entries with vmemdup_array_user(). Before
mapping each slice, precheck its SG range against the remaining capacity,
then pass that range to the clone helper to avoid a second traversal. Free
the copied entries with kvfree() after releasing the SRCU read locks.

Valid requests still copy entries inside the SRCU read-side critical
section. This avoids copy and mapping work only for requests that cannot
fit. The SG walker change is required because the precheck and clone use
the same range, keeping the capacity count consistent with the clone.

Fixes: ff13be830333 ("accel/qaic: Add datapath")
Signed-off-by: Hao Liu <15515732093@163.com>

---
v2 to v3: Share SG range traversal between the capacity precheck and
cloning, and add overflow-safe range validation.
v3 to v4: Remove the unrelated 4096-entry ceiling, reject counts larger
than dbc->nelem before copying entries, reuse the prechecked SG range,
and move kvfree() after SRCU unlocks.

diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_data.c
index 9ae0a82..cc1b5e9 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -171,48 +171,66 @@ static void free_slice(struct kref *kref)
 	kfree(slice);
 }
 
-static int clone_range_of_sgt_for_slice(struct qaic_device *qdev, struct sg_table **sgt_out,
-					struct sg_table *sgt_in, u64 size, u64 offset)
+struct qaic_sg_range {
+	struct scatterlist *first;
+	struct scatterlist *last;
+	unsigned int first_offset;
+	unsigned int last_offset;
+	unsigned int nents;
+};
+
+/* Locate the non-empty SG entries covering the half-open range [offset, end). */
+static int qaic_walk_sg_range(struct sg_table *sgt_in, u64 size, u64 offset,
+			      unsigned int limit, struct qaic_sg_range *range)
 {
-	struct scatterlist *sg, *sgn, *sgf, *sgl;
-	unsigned int len, nents, offf, offl;
-	struct sg_table *sgt;
+	struct scatterlist *sg;
+	u64 end;
+	size_t next_len;
 	size_t total_len;
-	int ret, j;
-
-	/* find out number of relevant nents needed for this mem */
-	total_len = 0;
-	sgf = NULL;
-	sgl = NULL;
-	nents = 0;
-	offf = 0;
-	offl = 0;
+	unsigned int len;
+	int j;
 
 	size = size ? size : PAGE_SIZE;
+	if (check_add_overflow(offset, size, &end) || end > SIZE_MAX)
+		return -EINVAL;
+
+	memset(range, 0, sizeof(*range));
+	total_len = 0;
 	for_each_sgtable_dma_sg(sgt_in, sg, j) {
 		len = sg_dma_len(sg);
-
 		if (!len)
 			continue;
-		if (offset >= total_len && offset < total_len + len) {
-			sgf = sg;
-			offf = offset - total_len;
+		if (check_add_overflow(total_len, (size_t)len, &next_len))
+			return -EINVAL;
+		if (!range->first && offset >= total_len && offset < next_len) {
+			range->first = sg;
+			range->first_offset = offset - total_len;
 		}
-		if (sgf)
-			nents++;
-		if (offset + size >= total_len &&
-		    offset + size <= total_len + len) {
-			sgl = sg;
-			offl = offset + size - total_len;
+		if (range->first && end > total_len && end <= next_len) {
+			range->last = sg;
+			range->last_offset = end - total_len;
+			range->nents++;
+			if (range->nents > limit)
+				return -ENOSPC;
 			break;
 		}
-		total_len += len;
+		if (range->first)
+			range->nents++;
+		if (range->first && range->nents > limit)
+			return -ENOSPC;
+		total_len = next_len;
 	}
 
-	if (!sgf || !sgl) {
-		ret = -EINVAL;
-		goto out;
-	}
+	return range->first && range->last ? 0 : -EINVAL;
+}
+
+static int clone_range_of_sgt_for_slice(struct qaic_device *qdev, struct sg_table **sgt_out,
+					const struct qaic_sg_range *range)
+{
+	struct scatterlist *sg, *sgn;
+	struct sg_table *sgt;
+	unsigned int offf;
+	int ret, j;
 
 	sgt = kzalloc_obj(*sgt);
 	if (!sgt) {
@@ -220,33 +238,42 @@ static int clone_range_of_sgt_for_slice(struct qaic_device *qdev, struct sg_tabl
 		goto out;
 	}
 
-	ret = sg_alloc_table(sgt, nents, GFP_KERNEL);
+	ret = sg_alloc_table(sgt, range->nents, GFP_KERNEL);
 	if (ret)
 		goto free_sgt;
 
 	/* copy relevant sg node and fix page and length */
-	sgn = sgf;
+	sgn = range->first;
 	for_each_sgtable_dma_sg(sgt, sg, j) {
 		memcpy(sg, sgn, sizeof(*sg));
-		if (sgn == sgf) {
+		if (sgn == range->first) {
+			offf = range->first_offset;
 			sg_dma_address(sg) += offf;
 			sg_dma_len(sg) -= offf;
 			sg_set_page(sg, sg_page(sgn), sg_dma_len(sg), offf);
 		} else {
 			offf = 0;
 		}
-		if (sgn == sgl) {
-			sg_dma_len(sg) = offl - offf;
-			sg_set_page(sg, sg_page(sgn), offl - offf, offf);
+		if (sgn == range->last) {
+			sg_dma_len(sg) = range->last_offset - offf;
+			sg_set_page(sg, sg_page(sgn), range->last_offset - offf, offf);
 			sg_mark_end(sg);
 			break;
 		}
-		sgn = sg_next(sgn);
+		do {
+			sgn = sg_next(sgn);
+		} while (sgn && !sg_dma_len(sgn));
+		if (WARN_ON_ONCE(!sgn)) {
+			ret = -EINVAL;
+			goto free_table;
+		}
 	}
 
 	*sgt_out = sgt;
-	return ret;
+	return 0;
 
+free_table:
+	sg_free_table(sgt);
 free_sgt:
 	kfree(sgt);
 out:
@@ -390,13 +417,14 @@ static int encode_reqs(struct qaic_device *qdev, struct bo_slice *slice,
 }
 
 static int qaic_map_one_slice(struct qaic_device *qdev, struct qaic_bo *bo,
-			      struct qaic_attach_slice_entry *slice_ent)
+			      struct qaic_attach_slice_entry *slice_ent,
+			      const struct qaic_sg_range *range)
 {
 	struct sg_table *sgt = NULL;
 	struct bo_slice *slice;
 	int ret;
 
-	ret = clone_range_of_sgt_for_slice(qdev, &sgt, bo->sgt, slice_ent->size, slice_ent->offset);
+	ret = clone_range_of_sgt_for_slice(qdev, &sgt, range);
 	if (ret)
 		goto out;
 
@@ -972,46 +1000,54 @@ static int qaic_attach_slicing_bo(struct qaic_device *qdev, struct qaic_bo *bo,
 				  struct qaic_attach_slice_hdr *hdr,
 				  struct qaic_attach_slice_entry *slice_ent)
 {
+	struct qaic_sg_range range;
 	int ret, i;
 
 	for (i = 0; i < hdr->count; i++) {
-		ret = qaic_map_one_slice(qdev, bo, &slice_ent[i]);
-		if (ret) {
-			qaic_free_slices_bo(bo);
-			return ret;
+		if (bo->total_slice_nents > bo->dbc->nelem) {
+			ret = -ENOSPC;
+			goto free_slices;
 		}
+
+		ret = qaic_walk_sg_range(bo->sgt, slice_ent[i].size,
+					 slice_ent[i].offset,
+					 bo->dbc->nelem - bo->total_slice_nents,
+					 &range);
+		if (ret)
+			goto free_slices;
+
+		ret = qaic_map_one_slice(qdev, bo, &slice_ent[i], &range);
+		if (ret)
+			goto free_slices;
 	}
 
 	if (bo->total_slice_nents > bo->dbc->nelem) {
-		qaic_free_slices_bo(bo);
-		return -ENOSPC;
+		ret = -ENOSPC;
+		goto free_slices;
 	}
 
 	return 0;
+
+free_slices:
+	qaic_free_slices_bo(bo);
+	return ret;
 }
 
 int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_file *file_priv)
 {
-	struct qaic_attach_slice_entry *slice_ent;
+	struct qaic_attach_slice_entry *slice_ent = NULL;
 	struct qaic_attach_slice *args = data;
 	int rcu_id, usr_rcu_id, qdev_rcu_id;
 	struct dma_bridge_chan	*dbc;
 	struct drm_gem_object *obj;
 	struct qaic_device *qdev;
-	unsigned long arg_size;
 	struct qaic_user *usr;
-	u8 __user *user_data;
 	struct qaic_bo *bo;
 	int ret;
 
 	if (args->hdr.count == 0)
 		return -EINVAL;
 
-	if (check_mul_overflow((unsigned long)args->hdr.count,
-			       (unsigned long)sizeof(*slice_ent),
-			       &arg_size))
-		return -EINVAL;
-
 	if (!(args->hdr.dir == DMA_TO_DEVICE || args->hdr.dir == DMA_FROM_DEVICE))
 		return -EINVAL;
 
@@ -1037,18 +1073,23 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
 		goto unlock_dev_srcu;
 	}
 
-	user_data = u64_to_user_ptr(args->data);
-
-	slice_ent = memdup_user(user_data, arg_size);
-	if (IS_ERR(slice_ent)) {
-		ret = PTR_ERR(slice_ent);
-		goto unlock_dev_srcu;
-	}
-
 	obj = drm_gem_object_lookup(file_priv, args->hdr.handle);
 	if (!obj) {
 		ret = -ENOENT;
-		goto free_slice_ent;
+		goto unlock_dev_srcu;
+	}
+
+	if (args->hdr.count > qdev->dbc[args->hdr.dbc_id].nelem) {
+		ret = -EINVAL;
+		goto put_bo;
+	}
+
+	slice_ent = vmemdup_array_user(u64_to_user_ptr(args->data), args->hdr.count,
+				       sizeof(*slice_ent));
+	if (IS_ERR(slice_ent)) {
+		ret = PTR_ERR(slice_ent);
+		slice_ent = NULL;
+		goto put_bo;
 	}
 
 	ret = qaic_validate_req(qdev, slice_ent, args->hdr.count, obj->size);
@@ -1092,11 +1133,8 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
 	list_add_tail(&bo->bo_list, &bo->dbc->bo_lists);
 	srcu_read_unlock(&dbc->ch_lock, rcu_id);
 	mutex_unlock(&bo->lock);
-	kfree(slice_ent);
-	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
-	srcu_read_unlock(&usr->qddev_lock, usr_rcu_id);
-
-	return 0;
+	ret = 0;
+	goto unlock_dev_srcu;
 
 unprepare_bo:
 	qaic_unprepare_bo(qdev, bo);
@@ -1106,12 +1144,11 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
 	mutex_unlock(&bo->lock);
 put_bo:
 	drm_gem_object_put(obj);
-free_slice_ent:
-	kfree(slice_ent);
 unlock_dev_srcu:
 	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
 unlock_usr_srcu:
 	srcu_read_unlock(&usr->qddev_lock, usr_rcu_id);
+	kvfree(slice_ent);
 	return ret;
 }
 

