Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74986606A32E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TfzqwSm5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RwWv5RKr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4597A10EF57;
	Wed, 16 Dec 2026 22:07:44 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46AA710EF35
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:22 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6uWW2040060
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=ouE33FdKj2d
 R1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=; b=TfzqwSm5uX6i1usJ5Pg7mUxmkB5
 sjR7rPcpeMRvLkcl35/xM4HIabPR1+ynmjI63XF6bjHd2PJr6EVuVvaB2Pld0Dgi
 XNa/H4TlptibxtdK8fRnV5m3gggNsTblbVKYm+nyexCQngJDLfQURXAgWtQnuzSl
 nLB0JDeSqKG7IuM2xpFKDkjq7uEGCniUO2TDum/L9j2D29O/Spc3qhoXlAw8/iwU
 a65VTWH//BC7KQJYrJG5xGuatFmpCSaQQtMDxORSVRfGwOIX1GqnfKhEwpH12c4C
 psHmp/sEnq7oD/rN8LtIt8jC1Mv8ktoI4WMKOqtTwux50/arB1ZnnhqkmMQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c8u89-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:21 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f022026e60so1043525ad.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797458840; x=1798063640;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
 b=RwWv5RKr/Zc34EPA3LICRq+vNh7J1YGjIL3r01LQJRCACs4AdHrJFAWtMPPufbvWOv
 KvcotLgg6ddd+0VQKXkGv45TT+OPrFvp8Aa1dtavm3Wa2Uv0n6BOMbcnD5B5T3v/TAZE
 h/H8Fgqbv/VSp4ur/b8tCT8QVZjxa76bZS1FnTqwyJsnhvZsYzRIMCilsbS8ulTM5GDc
 VeZMSPzkftd130kUEqIWmJLzPftFs9hn/uzrtOxeQgiE0+wk9Q29YDBpqkk4ksVKK1X2
 Xmbbq3drLPwVUKzY8dkAc/2btBRnIsBOGLYjR0A8UJPwPXiY62sD3WL1Gh+OMx7nk0TL
 aKRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797458840; x=1798063640;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
 b=yqMSeAoLLF5pKDlBOCwhnZTkxnJgpwaZflR8FqfSWFJURw5hBa0B3B+Cda4cjkhPAM
 vfBzNBF0KLmrb3kUX7odlfPX6C/NrZtgFYewG/V9Xf8bDK/mL3/D4GjL1J85SDJAH+I3
 6Ap7UqDOC9FhUwhkM9S26TsJI+jwhv2wiZ3q+jmqCG/BTpqgFOOjDzyU/Dbx2p/Tzt/h
 FN/sV1XB9IgJMYecDIf4dB8oyHAY2X4eh+YQrDwlFXcxcJCuc3MoSOK8XsZdUQ6bxo6p
 Q4cz96RdFtY4/mGLXimNBfoQUPNNaa4gcuiCS9ZacW0gWUo8QcSxKH5CVM32CnTbaJBJ
 yl+A==
X-Gm-Message-State: AB4q+uEJmWs6SPWRumz9kxnXghtnMUcr9iMQ/FFPwHvXMhSWfLAEcnHi
 5Dae9awqYE2hx/JsCCGyvkYDkyuu97w+yiifMXYy09OntZYv0jBPysQ4ldQd4Z/4/HBFIOfitY/
 36etiMU/halBIKK7RQbUCSdp2fStmwib5mix8bmWIAxCuQsxXA9/OxK38y6MaHcOUEwsS4Qrhzz
 AQEfE=
X-Gm-Gg: AZFdTZcwQROuSnxtolGIgo2f98IYTX4T+7cnfCOE7eTQ7lMsywjua8iPkhPGAnMBmtF
 2Gd4aTWdm8JDEXjIDV2ovp6MhJi34hyyglcsv/etfgtEK1nGwhF0dI+1cSqD7YPRZSS4ffAQEgM
 Hroc3ooDIdfodZdy81mMGCQThfrdAhp1u4yKsVeVAL3RmEN9YLBMeienMy5+2n6GdLFhgagQgkF
 XJMsyIxrvH09oBQWm/Ces6Iack5X9rMAUcejGTXrmnAHN487AqhFX7euUUJCsvepzZvXCYOCSxs
 TKfPhNW1+mn4Z4pO3mgkZ2bGu6Mg8Nv7zsZejaOndkT2QEl3VL684dIeT39d9KbVD2wdeDR8nhO
 5DV7A+V6T42eF1XH0f9eimcg5ce9hIMlwthBkLfRPDUgA8Zh2fo7PdL2qxxcXoeq30Ne172d6NM
 fJhv7zI5lIMo5slac0YH8topzvhqKCgQSOQzjliQBFfIo3pDp5es7uZgEJMnsQp/Qo4OB/aJNs
X-Received: by 2002:a17:902:c941:b0:2f1:3c0f:bafc with SMTP id
 d9443c01a7336-2f53b455437mr10472935ad.18.1797458840042; 
 Wed, 16 Dec 2026 14:07:20 -0800 (PST)
X-Received: by 2002:a17:902:c941:b0:2f1:3c0f:bafc with SMTP id
 d9443c01a7336-2f53b455437mr10472575ad.18.1797458839510; 
 Wed, 16 Dec 2026 14:07:19 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f52901d8b6sm26305175ad.22.2026.12.16.14.07.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 14:07:19 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Daniel Almeida <daniel.almeida@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 3/7] drm/gem: Use cleanup helpers
Date: Wed, 16 Dec 2026 14:06:53 -0800
Message-ID: <20261216220702.836602-4-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
References: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: SMKkBs2PqPGaPiMdut9GmL-aMbERcnS_
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b230b99 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=qxi4uacqZDPDcFH9ni8A:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX3o/h4CtJqeUu
 SFGoUaCf3CDM0WVYslJYhSWQIpVJ/GLt6K868yuefso24BFwlpOu4cQ0a2Zx6IzaxwBxFtZIeuH
 BkpYpi21ynY2HSFOifXLOVzmta5LMw4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX1vFruqHovjB5
 gJ0qrNxMZFnN4kMpS8yWeznkz3wkoJBkCpkqt4vz/DwqspPkLjmCPuD7NwFkjReZMNAks5ttEBn
 3VAbsC5ETiAuQ2mR/TBLmnIJ1mX4iZNx2HvadzVa3i2qDZ45+Y80Fgz5mpbULLYnAb811JeIirk
 ol8YTVbJiy5xvNunO8E1gVs8OsA3wYDuleDCoy/EwU+CVruMvCYpzGREP/pnEpjwVee/gN6WI+t
 ORT7IwfDU+sl1/Ur3GcWko/jBrHTaQrEHOjLSJh6FLfCITEpIjGvNKVJNZUrpZ51LD69mdOCgQ1
 RX7M+OljZsphdnnItTOCz0bEGNd/R1VMswOIJlumd0KQomzueDRSm0fwqsS2/0ZEILQ2Q+aZfrU
 H5mdE7ojCTXk+ybVqs1AnAheiU6j3Qwod6F7icIcKe3nZm0pWF0XyVO2u4EBKE7Iz5oDFtu+f8c
 hroQh/z9wtz9WdgAOEA==
X-Proofpoint-ORIG-GUID: SMKkBs2PqPGaPiMdut9GmL-aMbERcnS_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088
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

