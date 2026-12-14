Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E451606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZmyNWuZ3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bGNEQGb3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E69D610EC7C;
	Mon, 14 Dec 2026 20:16:18 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 011A910FA20
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:16:00 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEK9JpO3194121
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:16:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=ouE33FdKj2d
 R1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=; b=ZmyNWuZ3e9EV6Qvm5j2RSuKV1tg
 6gebGkCvtYjQy5ar+oldrTuuzuzZYLNV7SwYsSYrY0cn3cNs9G9W1lAMqoLIBxBA
 wfQHu6p5ZxW+mAeWP9G32Ol1AKaTH/lTBT+cf5FgQP/kPv0Vb8xjNcmduj9Mh+e7
 Gw5vmX0lo9aYlQQt17Q+CLw4h7gfd+tiEHvuyMPhHHDNDKyUlpN1F3J+0ILkGO1j
 HAWBNt9WEluwrcJXATGjYeemBh5CtO8e/0/Q1EE9IhvnCJHIXOcBt/8aFYys5Rdb
 jx5rvF39hBP5Cvn26mZPHZJHLB5qfoPyzyoDI2LYvfUxvrYHGDHgmCPYChg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw2xu9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:16:00 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f400b34631so326245ad.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797279360; x=1797884160;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
 b=bGNEQGb3jVBcDyjNx5sIDFPZZ45eiOhd/T7UkDGa2b6V7e/SDD0i6FuAZ1yd9jF0w0
 TTeSkGHmD5Bp/P24OyXQjXa0YCGoz85Y1B6394YNt74lX5lCsrG/r5AaMtx+l8kxbUH1
 mNq+DalArsX7Uxwp7rFL87XxxH4JVmqIHN8k608sAVHxf+JFoZQgqR06NblA5krhFdp4
 CwFBf3TLjgRVQ++hX0ZmWfv1Vh+7NRkm30q2U88EGUsLEg1h+NcN0/YT+MiVaKfBSPn+
 k1trTN6ue3HbS6paLbiwYPn+o6u/7MtV0PRv38/kueCW97Ao86yzRfpLURg2DIVgat9p
 2MvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797279360; x=1797884160;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
 b=p1IhcVGb2Rg1G08mKHGwKVj67OvO9k/RmM7xlC1f5c2/gPXM2fh21wO4OKu7/ZTUM7
 dpy1DQkXqdHJ1DrDgWXlaiJndoSyGyVK4ETLKvPTrv3fdy+7RiRyUOZhBdxGT+QoE0FN
 mACLe8pLz3hfFIfCez8cELCQi2cfFi1De9iiVYB2Ief3PWPpo/CmGok3Wz3oCsDeapI9
 BIqoNNGgLJhJ7bS8evinOyB2lOFXhSrxMyiYWAFJ3jgDGC88dZ77N67SsxL4IIHVM4Cr
 FyzlfkXFJ+DqV7UsgJRSf6D5o87JR/J6Z/Rt88UVTx0K+GpmbVpKzmJUZp2+L3Q+FO1q
 ctDQ==
X-Gm-Message-State: AB4q+uFtvRyi+wjEUAnUXXf1lO/1sOzeuIzT8DnN4Bk95UNWkWWgzjds
 yCTjgESMg5oR80TdAPGbXaYM9KXF5wuQZTuu7dZd6Km5hvVWki/Pg+5vagqPtrksevrp8yVgRkd
 Zrd9J1BSQOLHCcWwgxEhhu/BJuq8mF2uvCtM1YF9wRtMqadeRSOXmXH1vDxT7CVzDFNSSasfc/0
 x0dHA=
X-Gm-Gg: AZFdTZcvmyrrkGkHpSag6YRNj7OKFHKhwf2VF4yWxPEcbNgrQ0GxBVxByhfzbe3QyCG
 RCHjHzkoWOBh49KPyDEBBdtZTgfn2LUVF+VPcCSbHTNUss/TcE9OtCAbt4wiD/qrFGvwHNRfhQZ
 CrjKUqhme9T9rrMFxLRVwRNu61MJC9h0+mV6Cwp7BXkWCtDvrmsG5Y4YTgvW0nKzhAsVyWZIQPo
 SPkvL01laj8kerpK7OuSS527+/3/ZaxGlX9rKzX4yWWh+T3OniNLZF/tpgZ9vD0UU8q8DcVacny
 2e72RwGZGTNI5nlM5/ymBiw90R8RBTjoQANb5nPgJVd4jX9mxq3fZDgsl0iubsmPseajm+8j1LJ
 Z7cYj+QrEfsp59wS+/T8G+2UT3Ck/naC+YOxTjobF3XPtYa32NuLxf75Kk9j2by41H6kDnKggJS
 aGhY1WkJ5F7NQuMiZvd2yQrjx0P6Mgn/pVcqmFXbfz/HJcKt+ES5+pV6HmwNOs
X-Received: by 2002:a17:902:fd8d:b0:2ef:e32d:f476 with SMTP id
 d9443c01a7336-2f4a93e8da4mr61861595ad.10.1797279359539; 
 Mon, 14 Dec 2026 12:15:59 -0800 (PST)
X-Received: by 2002:a17:902:fd8d:b0:2ef:e32d:f476 with SMTP id
 d9443c01a7336-2f4a93e8da4mr61861225ad.10.1797279358877; 
 Mon, 14 Dec 2026 12:15:58 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b3b9c058sm50876975ad.63.2026.12.14.12.15.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 12:15:57 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Daniel Almeida <daniel.almeida@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v4 3/7] drm/gem: Use cleanup helpers
Date: Mon, 14 Dec 2026 12:15:38 -0800
Message-ID: <20261214201546.1569466-4-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: GtKUj7omqeADyV9rGf9_t3Td4kXQHaJP
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b204e80 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=qxi4uacqZDPDcFH9ni8A:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: GtKUj7omqeADyV9rGf9_t3Td4kXQHaJP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX3hkgSd8YGrL3
 kvJVRg2hFirpHKzsHuFPjXJQeysvebs5yWzPpBM4irlW9gy/0/xTNFZukPOn3PT1HvXZApqA3zV
 FzK3ep8KOD2rlibyeiD5VvC4oI/tJ6PM2ijS1KnS9j9DNeUQXM30fZITZUX2xBT/6SZ1QE3GA2a
 Y0C6WB+1RxZYJKY8HSnS5ig/nR/66DzIBQxpqwbVt90MKzBvGqn+v/JzzdBEFdi7w3yxZ04zpfj
 TIYZKkGJM9spxNTSCQlwio3mckmS7wyTs7IYJ3ZSyKro7OmO+08vFHkXM/h5UtGTawAMCqTHuhV
 5Vg2BNVo9Nh7RRknT5uHnOHLextWjiGkW+1JU26/ApveiINUIq8nH3W3saOG3JhvsoKQ2QD77JC
 rbzJ8FIM6DZiVdqxQrpeo3VO3B3SevIkCnxfMtMiWvYyPF1vAx6IbvaI/P8diwB56uO0UYoj61j
 hek+sTXdT8KVCeT6V5g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfXzgMyZB/gWHUp
 kuJfazIxldl19wbqK1xjFazaoZ/Cd8lTdL3KBh2KpzHKx2slqSpKpiVMCH+LkGcfzpjUAs7S6Yc
 f068tkd/qsgiP9S1H3gJX5vLYnJ5qFQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140080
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use gem and other existing cleanup helpers to simplify the core
gem code.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_gem.c | 122 +++++++++++++-------------------------
 1 file changed, 40 insertions(+), 82 deletions(-)

diff --git a/drivers/gpu/drm/drm_gem.c b/drivers/gpu/drm/drm_gem.c
index 3ce38df7b8b8..67037143b4be 100644
--- a/drivers/gpu/drm/drm_gem.c
+++ b/drivers/gpu/drm/drm_gem.c
@@ -376,11 +376,8 @@ drm_gem_object_release_handle(int id, void *ptr, void *data)
 	if (obj->funcs->close)
 		obj->funcs->close(obj, file_priv);
 
-	mutex_lock(&file_priv->prime.lock);
-
-	drm_prime_remove_buf_handle(&file_priv->prime, id);
-
-	mutex_unlock(&file_priv->prime.lock);
+	scoped_guard(mutex, &file_priv->prime.lock)
+		drm_prime_remove_buf_handle(&file_priv->prime, id);
 
 	drm_vma_node_revoke(&obj->vma_node, file_priv);
 
@@ -403,11 +400,9 @@ drm_gem_handle_delete(struct drm_file *filp, u32 handle)
 {
 	struct drm_gem_object *obj;
 
-	spin_lock(&filp->table_lock);
-
 	/* Check if we currently have a reference on the object */
-	obj = idr_replace(&filp->object_idr, NULL, handle);
-	spin_unlock(&filp->table_lock);
+	scoped_guard(spinlock, &filp->table_lock)
+		obj = idr_replace(&filp->object_idr, NULL, handle);
 	if (IS_ERR_OR_NULL(obj))
 		return -EINVAL;
 
@@ -415,9 +410,8 @@ drm_gem_handle_delete(struct drm_file *filp, u32 handle)
 	drm_gem_object_release_handle(handle, obj, filp);
 
 	/* And finally make the handle available for future allocations. */
-	spin_lock(&filp->table_lock);
-	idr_remove(&filp->object_idr, handle);
-	spin_unlock(&filp->table_lock);
+	scoped_guard(spinlock, &filp->table_lock)
+		idr_remove(&filp->object_idr, handle);
 
 	return 0;
 }
@@ -439,26 +433,22 @@ EXPORT_SYMBOL(drm_gem_handle_delete);
 int drm_gem_dumb_map_offset(struct drm_file *file, struct drm_device *dev,
 			    u32 handle, u64 *offset)
 {
-	struct drm_gem_object *obj;
 	int ret;
 
-	obj = drm_gem_object_lookup(file, handle);
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		drm_gem_object_lookup(file, handle);
 	if (!obj)
 		return -ENOENT;
 
 	/* Don't allow imported objects to be mapped */
-	if (drm_gem_is_imported(obj)) {
-		ret = -EINVAL;
-		goto out;
-	}
+	if (drm_gem_is_imported(obj))
+		return -EINVAL;
 
 	ret = drm_gem_create_mmap_offset(obj);
 	if (ret)
-		goto out;
+		return ret;
 
 	*offset = drm_vma_node_offset_addr(&obj->vma_node);
-out:
-	drm_gem_object_put(obj);
 
 	return ret;
 }
@@ -835,8 +825,6 @@ static int objects_lookup(struct drm_file *filp, u32 *handle, int count,
 int drm_gem_objects_lookup(struct drm_file *filp, void __user *bo_handles,
 			   int count, struct drm_gem_object ***objs_out)
 {
-	struct drm_gem_object **objs;
-	u32 *handles;
 	int ret;
 
 	*objs_out = NULL;
@@ -844,29 +832,20 @@ int drm_gem_objects_lookup(struct drm_file *filp, void __user *bo_handles,
 	if (!count)
 		return 0;
 
-	objs = kvmalloc_objs(*objs, count);
+	struct drm_gem_object **objs __free(kvfree) = kvmalloc_objs(*objs, count);
 	if (!objs)
 		return -ENOMEM;
 
-	handles = vmemdup_array_user(bo_handles, count, sizeof(u32));
-	if (IS_ERR(handles)) {
-		ret = PTR_ERR(handles);
-		goto err_free_objs;
-	}
+	u32 *handles __free(kvfree) = vmemdup_array_user(bo_handles, count, sizeof(u32));
+	if (IS_ERR(handles))
+		return PTR_ERR(handles);
 
 	ret = objects_lookup(filp, handles, count, objs);
 	if (ret)
-		goto err_free_handles;
+		return ret;
 
-	kvfree(handles);
-	*objs_out = objs;
+	*objs_out = no_free_ptr(objs);
 	return 0;
-
-err_free_handles:
-	kvfree(handles);
-err_free_objs:
-	kvfree(objs);
-	return ret;
 }
 EXPORT_SYMBOL(drm_gem_objects_lookup);
 
@@ -907,10 +886,10 @@ long drm_gem_dma_resv_wait(struct drm_file *filep, u32 handle,
 				    bool wait_all, unsigned long timeout)
 {
 	struct drm_device *dev = filep->minor->dev;
-	struct drm_gem_object *obj;
 	long ret;
 
-	obj = drm_gem_object_lookup(filep, handle);
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		drm_gem_object_lookup(filep, handle);
 	if (!obj) {
 		drm_dbg_core(dev, "Failed to look up GEM BO %d\n", handle);
 		return -EINVAL;
@@ -923,8 +902,6 @@ long drm_gem_dma_resv_wait(struct drm_file *filep, u32 handle,
 	else if (ret > 0)
 		ret = 0;
 
-	drm_gem_object_put(obj);
-
 	return ret;
 }
 EXPORT_SYMBOL(drm_gem_dma_resv_wait);
@@ -949,38 +926,32 @@ drm_gem_flink_ioctl(struct drm_device *dev, void *data,
 		    struct drm_file *file_priv)
 {
 	struct drm_gem_flink *args = data;
-	struct drm_gem_object *obj;
 	int ret;
 
 	if (!drm_core_check_feature(dev, DRIVER_GEM))
 		return -EOPNOTSUPP;
 
-	obj = drm_gem_object_lookup(file_priv, args->handle);
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		drm_gem_object_lookup(file_priv, args->handle);
 	if (obj == NULL)
 		return -ENOENT;
 
-	mutex_lock(&dev->object_name_lock);
+	guard(mutex)(&dev->object_name_lock);
 	/* prevent races with concurrent gem_close. */
-	if (obj->handle_count == 0) {
-		ret = -ENOENT;
-		goto err;
-	}
+	if (obj->handle_count == 0)
+		return -ENOENT;
 
 	if (!obj->name) {
 		ret = idr_alloc(&dev->object_name_idr, obj, 1, 0, GFP_KERNEL);
 		if (ret < 0)
-			goto err;
+			return ret;
 
 		obj->name = ret;
 	}
 
 	args->name = (uint64_t) obj->name;
-	ret = 0;
 
-err:
-	mutex_unlock(&dev->object_name_lock);
-	drm_gem_object_put(obj);
-	return ret;
+	return 0;
 }
 
 int
@@ -988,7 +959,6 @@ drm_gem_open_ioctl(struct drm_device *dev, void *data,
 		   struct drm_file *file_priv)
 {
 	struct drm_gem_open *args = data;
-	struct drm_gem_object *obj;
 	int ret;
 	u32 handle;
 
@@ -996,7 +966,8 @@ drm_gem_open_ioctl(struct drm_device *dev, void *data,
 		return -EOPNOTSUPP;
 
 	mutex_lock(&dev->object_name_lock);
-	obj = idr_find(&dev->object_name_idr, (int) args->name);
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		idr_find(&dev->object_name_idr, (int) args->name);
 	if (obj) {
 		drm_gem_object_get(obj);
 	} else {
@@ -1007,14 +978,12 @@ drm_gem_open_ioctl(struct drm_device *dev, void *data,
 	/* drm_gem_handle_create_tail unlocks dev->object_name_lock. */
 	ret = drm_gem_handle_create_tail(file_priv, obj, &handle);
 	if (ret)
-		goto err;
+		return ret;
 
 	args->handle = handle;
 	args->size = obj->size;
 
-err:
-	drm_gem_object_put(obj);
-	return ret;
+	return 0;
 }
 
 /*
@@ -1278,7 +1247,7 @@ drm_gem_object_lookup_at_offset(struct file *filp, unsigned long start,
 {
 	struct drm_file *priv = filp->private_data;
 	struct drm_device *dev = priv->minor->dev;
-	struct drm_gem_object *obj = NULL;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	struct drm_vma_offset_node *node;
 
 	if (drm_dev_is_unplugged(dev))
@@ -1307,12 +1276,10 @@ drm_gem_object_lookup_at_offset(struct file *filp, unsigned long start,
 	if (!obj)
 		return ERR_PTR(-EINVAL);
 
-	if (!drm_vma_node_is_allowed(node, priv)) {
-		drm_gem_object_put(obj);
+	if (!drm_vma_node_is_allowed(node, priv))
 		return ERR_PTR(-EACCES);
-	}
 
-	return obj;
+	return no_free_ptr(obj);
 }
 
 #ifdef CONFIG_MMU
@@ -1342,10 +1309,10 @@ unsigned long drm_gem_get_unmapped_area(struct file *filp, unsigned long uaddr,
 					unsigned long len, unsigned long pgoff,
 					unsigned long flags)
 {
-	struct drm_gem_object *obj;
 	unsigned long ret;
 
-	obj = drm_gem_object_lookup_at_offset(filp, pgoff, len >> PAGE_SHIFT);
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		drm_gem_object_lookup_at_offset(filp, pgoff, len >> PAGE_SHIFT);
 	if (IS_ERR(obj))
 		obj = NULL;
 
@@ -1354,8 +1321,6 @@ unsigned long drm_gem_get_unmapped_area(struct file *filp, unsigned long uaddr,
 	else
 		ret = obj->filp->f_op->get_unmapped_area(obj->filp, uaddr, len, 0, flags);
 
-	drm_gem_object_put(obj);
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(drm_gem_get_unmapped_area);
@@ -1378,21 +1343,14 @@ EXPORT_SYMBOL_GPL(drm_gem_get_unmapped_area);
  */
 int drm_gem_mmap(struct file *filp, struct vm_area_struct *vma)
 {
-	struct drm_gem_object *obj;
-	int ret;
-
-	obj = drm_gem_object_lookup_at_offset(filp, vma->vm_pgoff,
-					      vma_pages(vma));
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		drm_gem_object_lookup_at_offset(filp, vma->vm_pgoff, vma_pages(vma));
 	if (IS_ERR(obj))
 		return PTR_ERR(obj);
 
-	ret = drm_gem_mmap_obj(obj,
-			       drm_vma_node_size(&obj->vma_node) << PAGE_SHIFT,
-			       vma);
-
-	drm_gem_object_put(obj);
-
-	return ret;
+	return drm_gem_mmap_obj(obj,
+				drm_vma_node_size(&obj->vma_node) << PAGE_SHIFT,
+				vma);
 }
 EXPORT_SYMBOL(drm_gem_mmap);
 
-- 
2.56.1

