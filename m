Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238F6606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TwnHdHI2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CIs49v4F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F43C113041;
	Thu, 10 Dec 2026 23:42:58 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F494113032
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:37 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAKtT1E1376164
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=DeCCw0xc/oN
 8Xv9UlGgtM3q+gErt+Sqsn861Sll8zjs=; b=TwnHdHI2l8cKi34oFIvG6LmzKsl
 2FxI3I9DHo0riXC2jX/M+bec0b5XIeiRhHuo/HPNiwZU5iJPGOCsZZAvopN10USw
 3fOkSWyFGAQN5vV1b63F6/O18pnhHpA5U6ZLKTUy+s8dkbwRDnhU4cjwJC8KRSvz
 Ff5oFhyH3qFO93m9CnP/scqOEKrf6EjPlgWaPxedeJco/WbFa3vJN9Q5IR1zKKRW
 MHE62OHWgKpujAIdo1v5zhWaq+6osM3vGQEwLwnM4+8hT17wrNqeTPbliN6Q+M7h
 tDq4rP6FfUdL2kduYIZIWWSufkwkymbgDo1t2VHUDXW6gM4TWeIGUjVmBmg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw0gfb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:36 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8e1b177df04so51631b3a.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796946155; x=1797550955;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DeCCw0xc/oN8Xv9UlGgtM3q+gErt+Sqsn861Sll8zjs=;
 b=CIs49v4FE8tZS2lk/rZ6K4HUCWRFLfTVtNc6ACcO4RaJsHZUTY32kvUWFgWreYSftH
 Y0/GMfkT+Ha6c8y3vM29TN5jvfUaoZZ/f/gXTnx6bZxSJnaglelwIPYQ9l7ADGKbPrli
 qfcfrjS91fw4HPmZLjqYgx5IuoO7P0cU7eElXl3lcRE2PQhsP6fWit+3Smk5nlnCOduE
 C9W8xmv+qMO3KsA7MnpmfkO/HUroGR0WfOMXkj27SKoVgUcJPN9IVSg8qpahuIhbE28m
 4UA6FxGzMhU5lFrShh1bh7EO7+DIU0JUWunCapCK9ey0Onz82Y8HwTEtmmenZFdaHb5T
 RSVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796946155; x=1797550955;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DeCCw0xc/oN8Xv9UlGgtM3q+gErt+Sqsn861Sll8zjs=;
 b=fnJZ32dtgMhUAHX6LGdD1iXfIPSBZELkZFL1Y8+Bchyv6J+NjCWg20opclB3ugVmPN
 iT77rsaxh24LA7QzMWvXrxoptObPAzV+0W+XL/Pum7RncUuYmRT+t+tq5b9I4pahsXFb
 gF/ql4grv/prFw6X3RhnJoz6siuHWlZSQWmS51CjloTYrBX3HVCzK9mxSP9Hp2DPftS0
 901PCVlmVTDfdCv+6a2y6GtRYeP6BTLMBTSmWJIWWm/hjK5i+8gg1Fp05xqCfjXq0mbV
 ihJQ5IgwsPRf6rUW7v44pGYS0A5hO8UjxZa+FLNzFdy8PfkqvR+GbvKYSnwsZd6AA1gc
 X/jA==
X-Gm-Message-State: AB4q+uHniTJSXHipt+7cbCWjO/TK17UG/7z8GWp+AxgiEe2TRsaqokZf
 ZoQQqH+jAQ9VXoI1I1M0DZ51DBguXSq3vneRkyyaTzvaVaNrpDXQP4/2UWyEqrxYQUXxfGRk6d+
 wEk5W2AWW1ka9Lyx4ph29sFVeyW4br+MybadeSO6BLMQ3i/itIMugUASdoRELJY64aZTu8li74L
 /CcNE=
X-Gm-Gg: AZFdTZef20ohgoEjs0Mm63aIkivB6CDBUtouw8y+gMxMePWLdYEsIXTuofeGFLTO03g
 1+4CE1ip0pPSqwy8GSlal9BObyso5co3YKiBsJJmh0cqqAqan+BzkM7gTLWqpsws0zg0HtOw39X
 8hCwhsqCfJXv/QtQa1fzGuOQnuGkVENlvF4KqO2ZNQtcrsDRcavJgGjK6gbv/LWyhV0CJDfdpqk
 +3v+U9aF+ndk6MqkvG03YqLhAygLMN0GCdI0N6X/2ByhA18o4ZdwLu/lgpcQLpl1cKTLKcTDUJn
 0neBPxq9vteoMpd3urGVz85jmSf/2oHdD50rQvrz89LFgbkShhIt5S44KrFQs7BbH4KJwg5mG0C
 fdouiHggml8BZ8X+wbplKjap2nVtKPIqGL/J4dzj0FpTkIZ4loQjNvaUIFMAx6UhoB/2qDzw/Bf
 o/SaPynsptMxlmUEHWU/2wAN0kAmonlAJLOwvyK5lpEhlJ8Dc2hudD32rZWmD6
X-Received: by 2002:a17:90b:5785:b0:3b1:3e7a:6d8e with SMTP id
 98e67ed59e1d1-3b8ba6d538dmr488457a91.10.1796946155173; 
 Thu, 10 Dec 2026 15:42:35 -0800 (PST)
X-Received: by 2002:a17:90b:5785:b0:3b1:3e7a:6d8e with SMTP id
 98e67ed59e1d1-3b8ba6d538dmr488445a91.10.1796946154706; 
 Thu, 10 Dec 2026 15:42:34 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf05b685sm266940a91.9.2026.12.10.15.42.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:42:34 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v3 3/7] drm/gem: Use cleanup helpers
Date: Thu, 10 Dec 2026 15:42:10 -0800
Message-ID: <20261210234218.19900-4-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX8vZn72aG76Il
 sGe7Y7r2DVpbvu9smxjE8OgHJav6krKxyXKwP7qIfUczf1EkebuwdKc2N1UD1VnPdR/wG+UDx55
 BRoqraEScYYPvRW8wT/M5bnEDZ4rlcOUNfBLvTdhN6txBabDTpunXgRz2sOeErBZzdJXTtrH4MK
 Gi4RQMvW3TUYUwsD+/Luh/XLfToZZR2l0YFJbdhtS0Ur5I9x/AQtRPDUVGfOO23EceiTR2Wj719
 AHAtjKCH1CvogbyUZvmLRzWQVMq73zIZ33rvKlZmZwUcfBHDpK6olkSYevw/9jclrENclXh/mJq
 HM1ilrBXtce1oxULuIna5qi624hEpjuLEieRyKNr9CYbT8l/dVjJQclewca60I3VufbPWzxEz7D
 tj/mQXWXvCAuAc7X7hnur0PgjW3rVL4Dk8FVN+l2eK4iXrKkMjXFs+6IVXruiKvyrUIIh3qeeWt
 FES3jSNLGrhCYR1KhzA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1b38ec cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=Y2SWkXgjVipSC68vCqoA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: odGkjZqU98Lt4YrAqSwOo3rCTg1VlK8x
X-Proofpoint-GUID: odGkjZqU98Lt4YrAqSwOo3rCTg1VlK8x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfXyBYjU2rSy1br
 sYsMS1Aew7sj1vFasAe5M7J2S/7OrdhJ+j7z9PTBXqXq4y369WMP5stvbQ37QcqD/2wlzy6qhzU
 ty3JA1yoLR8mMdX1I7XgWyOfmqoJHy8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094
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
---
 drivers/gpu/drm/drm_gem.c | 102 ++++++++++++--------------------------
 1 file changed, 33 insertions(+), 69 deletions(-)

diff --git a/drivers/gpu/drm/drm_gem.c b/drivers/gpu/drm/drm_gem.c
index 3ce38df7b8b8..892cfc5eae0c 100644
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
@@ -439,7 +433,7 @@ EXPORT_SYMBOL(drm_gem_handle_delete);
 int drm_gem_dumb_map_offset(struct drm_file *file, struct drm_device *dev,
 			    u32 handle, u64 *offset)
 {
-	struct drm_gem_object *obj;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	int ret;
 
 	obj = drm_gem_object_lookup(file, handle);
@@ -447,18 +441,14 @@ int drm_gem_dumb_map_offset(struct drm_file *file, struct drm_device *dev,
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
@@ -835,8 +825,8 @@ static int objects_lookup(struct drm_file *filp, u32 *handle, int count,
 int drm_gem_objects_lookup(struct drm_file *filp, void __user *bo_handles,
 			   int count, struct drm_gem_object ***objs_out)
 {
-	struct drm_gem_object **objs;
-	u32 *handles;
+	struct drm_gem_object **objs __free(kvfree) = NULL;
+	u32 *handles __free(kvfree) = NULL;
 	int ret;
 
 	*objs_out = NULL;
@@ -849,24 +839,15 @@ int drm_gem_objects_lookup(struct drm_file *filp, void __user *bo_handles,
 		return -ENOMEM;
 
 	handles = vmemdup_array_user(bo_handles, count, sizeof(u32));
-	if (IS_ERR(handles)) {
-		ret = PTR_ERR(handles);
-		goto err_free_objs;
-	}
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
 
@@ -907,7 +888,7 @@ long drm_gem_dma_resv_wait(struct drm_file *filep, u32 handle,
 				    bool wait_all, unsigned long timeout)
 {
 	struct drm_device *dev = filep->minor->dev;
-	struct drm_gem_object *obj;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	long ret;
 
 	obj = drm_gem_object_lookup(filep, handle);
@@ -923,8 +904,6 @@ long drm_gem_dma_resv_wait(struct drm_file *filep, u32 handle,
 	else if (ret > 0)
 		ret = 0;
 
-	drm_gem_object_put(obj);
-
 	return ret;
 }
 EXPORT_SYMBOL(drm_gem_dma_resv_wait);
@@ -949,7 +928,7 @@ drm_gem_flink_ioctl(struct drm_device *dev, void *data,
 		    struct drm_file *file_priv)
 {
 	struct drm_gem_flink *args = data;
-	struct drm_gem_object *obj;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	int ret;
 
 	if (!drm_core_check_feature(dev, DRIVER_GEM))
@@ -959,28 +938,22 @@ drm_gem_flink_ioctl(struct drm_device *dev, void *data,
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
@@ -988,7 +961,7 @@ drm_gem_open_ioctl(struct drm_device *dev, void *data,
 		   struct drm_file *file_priv)
 {
 	struct drm_gem_open *args = data;
-	struct drm_gem_object *obj;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	int ret;
 	u32 handle;
 
@@ -1007,14 +980,12 @@ drm_gem_open_ioctl(struct drm_device *dev, void *data,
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
@@ -1278,7 +1249,7 @@ drm_gem_object_lookup_at_offset(struct file *filp, unsigned long start,
 {
 	struct drm_file *priv = filp->private_data;
 	struct drm_device *dev = priv->minor->dev;
-	struct drm_gem_object *obj = NULL;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	struct drm_vma_offset_node *node;
 
 	if (drm_dev_is_unplugged(dev))
@@ -1308,11 +1279,10 @@ drm_gem_object_lookup_at_offset(struct file *filp, unsigned long start,
 		return ERR_PTR(-EINVAL);
 
 	if (!drm_vma_node_is_allowed(node, priv)) {
-		drm_gem_object_put(obj);
 		return ERR_PTR(-EACCES);
 	}
 
-	return obj;
+	return no_free_ptr(obj);
 }
 
 #ifdef CONFIG_MMU
@@ -1342,7 +1312,7 @@ unsigned long drm_gem_get_unmapped_area(struct file *filp, unsigned long uaddr,
 					unsigned long len, unsigned long pgoff,
 					unsigned long flags)
 {
-	struct drm_gem_object *obj;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	unsigned long ret;
 
 	obj = drm_gem_object_lookup_at_offset(filp, pgoff, len >> PAGE_SHIFT);
@@ -1354,8 +1324,6 @@ unsigned long drm_gem_get_unmapped_area(struct file *filp, unsigned long uaddr,
 	else
 		ret = obj->filp->f_op->get_unmapped_area(obj->filp, uaddr, len, 0, flags);
 
-	drm_gem_object_put(obj);
-
 	return ret;
 }
 EXPORT_SYMBOL_GPL(drm_gem_get_unmapped_area);
@@ -1378,21 +1346,17 @@ EXPORT_SYMBOL_GPL(drm_gem_get_unmapped_area);
  */
 int drm_gem_mmap(struct file *filp, struct vm_area_struct *vma)
 {
-	struct drm_gem_object *obj;
-	int ret;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 
 	obj = drm_gem_object_lookup_at_offset(filp, vma->vm_pgoff,
 					      vma_pages(vma));
 	if (IS_ERR(obj))
 		return PTR_ERR(obj);
 
-	ret = drm_gem_mmap_obj(obj,
-			       drm_vma_node_size(&obj->vma_node) << PAGE_SHIFT,
-			       vma);
+	return drm_gem_mmap_obj(obj,
+				drm_vma_node_size(&obj->vma_node) << PAGE_SHIFT,
+				vma);
 
-	drm_gem_object_put(obj);
-
-	return ret;
 }
 EXPORT_SYMBOL(drm_gem_mmap);
 
-- 
2.56.1

