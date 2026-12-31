Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA91E606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bqN3dHNb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E3B7710E987;
	Sat,  2 Jan 2027 10:48:03 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD88810E049
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 14:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
 MIME-Version; bh=pGOF8EZLIlJZn3MT3mkLYjjvdGV72g0tx2V7o2ohI5c=;
 b=bqN3dHNbXEeYD6L8VMKRBG7OG4nFpNVsRCjwjk6IraseOmV0zC9ykE8ML/VfRx
 +RntUfwsEdk79Gk/LYJkafXlN3ekH4CMSDrVeZUI8ai4uivn6MRY/CM3jVcly/ej
 2C8JX6jagS2Y1nGX424ZIWtcK2nkS4DCrOKgB1pEQkYxc=
From: Hao Liu <15515732093@163.com>
To: jeff.hugo@oss.qualcomm.com, carl.vanderlip@oss.qualcomm.com
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
Subject: [PATCH v3] accel/qaic: bound attach-slice entry processing
Date: Thu, 31 Dec 2026 14:54:56 +0000
Message-ID: <590cb0382c2a4c2bbcab2c46f9c66b0a.v3.15515732093@163.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wDnPxLCbDZrZJyGSg--.15265S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JF1UZryrZw1fCryUWFW8Xrb_yoW3ur45pF
 WrAas0qr45trWIgrWjq39rA3WYkwn293y8Kry8G3sayw1YywnYga4YyFyYkF1rJ34kCF13
 tFnFq3WY9r4UAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U6wZxUUUUU=
X-CM-SenderInfo: zprvkiavxtjimztbiqqrwthudrp/xtbDAQa0rGs2bMbceAAA3M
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

 drivers/accel/qaic/qaic_data.c |  155 ++++++++++++++++++++++++----------------
 1 file changed, 92 insertions(+), 63 deletions(-)

v3: Narrow the patch to attach-slice bounds after Sashiko review. Share
SG range traversal between precheck and cloning, add overflow-safe range
validation and capacity early-stop, and document the 4096-entry budget as
an intentional per-ioctl processing limit rather than a hardware bound.
The clone change is limited to using the shared locator and skipping
zero-length SG entries while copying the selected range.
v2 to v3: The SG locator skips zero-length SG entries consistently in
precheck and cloning, with capacity early-stop at remaining DBC entries.

diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_data.c
index 9ae0a82..f3aadef 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -53,6 +53,7 @@
 		})
 #define NUM_EVENTS	128
 #define NUM_DELAYS	10
+#define QAIC_MAX_ATTACH_SLICE_ENTRIES	4096
 #define fifo_at(base, offset) ((base) + (offset) * get_dbc_req_elem_size())
 
 static unsigned int wait_exec_default_timeout_ms = 5000; /* 5 sec default */
@@ -171,48 +172,71 @@ static void free_slice(struct kref *kref)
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
+	return range->first && range->last ? 0 : -EINVAL;
+}
+
+static int clone_range_of_sgt_for_slice(struct qaic_device *qdev, struct sg_table **sgt_out,
+					struct sg_table *sgt_in, u64 size, u64 offset)
+{
+	struct scatterlist *sg, *sgn;
+	struct qaic_sg_range range;
+	struct sg_table *sgt;
+	unsigned int offf;
+	int ret, j;
+
+	ret = qaic_walk_sg_range(sgt_in, size, offset, UINT_MAX, &range);
+	if (ret)
 		goto out;
-	}
 
 	sgt = kzalloc_obj(*sgt);
 	if (!sgt) {
@@ -220,24 +244,27 @@ static int clone_range_of_sgt_for_slice(struct qaic_device *qdev, struct sg_tabl
 		goto out;
 	}
 
-	ret = sg_alloc_table(sgt, nents, GFP_KERNEL);
+	ret = sg_alloc_table(sgt, range.nents, GFP_KERNEL);
 	if (ret)
 		goto free_sgt;
 
 	/* copy relevant sg node and fix page and length */
-	sgn = sgf;
+	sgn = range.first;
 	for_each_sgtable_dma_sg(sgt, sg, j) {
+		while (!sg_dma_len(sgn))
+			sgn = sg_next(sgn);
 		memcpy(sg, sgn, sizeof(*sg));
-		if (sgn == sgf) {
+		if (sgn == range.first) {
+			offf = range.first_offset;
 			sg_dma_address(sg) += offf;
 			sg_dma_len(sg) -= offf;
 			sg_set_page(sg, sg_page(sgn), sg_dma_len(sg), offf);
 		} else {
 			offf = 0;
 		}
-		if (sgn == sgl) {
-			sg_dma_len(sg) = offl - offf;
-			sg_set_page(sg, sg_page(sgn), offl - offf, offf);
+		if (sgn == range.last) {
+			sg_dma_len(sg) = range.last_offset - offf;
+			sg_set_page(sg, sg_page(sgn), range.last_offset - offf, offf);
 			sg_mark_end(sg);
 			break;
 		}
@@ -972,22 +999,37 @@ static int qaic_attach_slicing_bo(struct qaic_device *qdev, struct qaic_bo *bo,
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
+		ret = qaic_map_one_slice(qdev, bo, &slice_ent[i]);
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
@@ -998,18 +1040,11 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
 	struct dma_bridge_chan	*dbc;
 	struct drm_gem_object *obj;
 	struct qaic_device *qdev;
-	unsigned long arg_size;
 	struct qaic_user *usr;
-	u8 __user *user_data;
 	struct qaic_bo *bo;
 	int ret;
 
-	if (args->hdr.count == 0)
-		return -EINVAL;
-
-	if (check_mul_overflow((unsigned long)args->hdr.count,
-			       (unsigned long)sizeof(*slice_ent),
-			       &arg_size))
+	if (args->hdr.count == 0 || args->hdr.count > QAIC_MAX_ATTACH_SLICE_ENTRIES)
 		return -EINVAL;
 
 	if (!(args->hdr.dir == DMA_TO_DEVICE || args->hdr.dir == DMA_FROM_DEVICE))
@@ -1018,6 +1053,11 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
 	if (args->data == 0)
 		return -EINVAL;
 
+	slice_ent = vmemdup_array_user(u64_to_user_ptr(args->data), args->hdr.count,
+				       sizeof(*slice_ent));
+	if (IS_ERR(slice_ent))
+		return PTR_ERR(slice_ent);
+
 	usr = file_priv->driver_priv;
 	usr_rcu_id = srcu_read_lock(&usr->qddev_lock);
 	if (!usr->qddev) {
@@ -1037,18 +1077,10 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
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
 	}
 
 	ret = qaic_validate_req(qdev, slice_ent, args->hdr.count, obj->size);
@@ -1092,11 +1124,8 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
 	list_add_tail(&bo->bo_list, &bo->dbc->bo_lists);
 	srcu_read_unlock(&dbc->ch_lock, rcu_id);
 	mutex_unlock(&bo->lock);
-	kfree(slice_ent);
-	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
-	srcu_read_unlock(&usr->qddev_lock, usr_rcu_id);
-
-	return 0;
+	ret = 0;
+	goto free_slice_ent;
 
 unprepare_bo:
 	qaic_unprepare_bo(qdev, bo);
@@ -1107,7 +1136,7 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
 put_bo:
 	drm_gem_object_put(obj);
 free_slice_ent:
-	kfree(slice_ent);
+	kvfree(slice_ent);
 unlock_dev_srcu:
 	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
 unlock_usr_srcu:

