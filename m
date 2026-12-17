Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA28606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLO4JB8F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jbsTXReh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A99E11132D7;
	Thu, 17 Dec 2026 18:00:19 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0B3C1132D7
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:07 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHH8UQI891127
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=ouE33FdKj2d
 R1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=; b=CLO4JB8F0jHc0+zCOv5Ej04RopH
 YudrN6xD3u1wsuSvW/748coHOeWFbuSr5GMyit65I7tC2xD4D2kDW2Yhqwd2zT69
 f2wfaK3yz7PZyAeyTsyxSsiYxb/TXgfj79KV/S8ZA0VXOCeQ2SYkpJGgx8IPJwK5
 0QA18SiTDa9xFlGD/3pYDrV63H3FkcpzcVJKX8yPSWszC2htEMSvz6sGsL77/SmK
 ApNhpMOG9ghHQVrEer+K9tgPLw7JVzEjkQSoal8zOhFkPuwiL0QTF13Y8SCGa5OB
 elCokIuLIEgRk99uEHeoxUoaMwMiK6SK5EAilNuh93yWSg/QyJXWSINF0+g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s1ry8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:06 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b4139b7abcso986445a91.3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797530405; x=1798135205;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
 b=jbsTXRehVKXvC4+NED/UTt+yoCu44BFIeLJ5DVnZWdc8QQk2kr9B6gtm2mi6sb27OI
 Ow3W5CAnUBPTib5C5RAa0a7twyhoI/sZ6TxwJhkXoIuOJM+CnFHbF265goHGANEeD6f8
 Lh4rzitVmebKYEk8mkMVzfWSw8CA3aeag7wUzfmczzxGRrt/FHIo+O+TU5dNC/yQntZW
 Rz0HMP/Ll6WvfTmwhFoBp1Ezbw7zCXLFPzSTPVeGrgwLFK6IL2tj9jrxLLdZxvSmOBoZ
 mIOns9W1rNcu3tI6n6RJOFO3AJa8/Km4/zy8blokkfsmj47W6u0smk8z3a3pe/iBXB7X
 Z40A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797530405; x=1798135205;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ouE33FdKj2dR1KFd9PMkj5Hu6HztXWMTSP8ZSu+XloI=;
 b=AImRXfyVKJ/nmkn2Spoy1QqOpJZhtcUspHPDmFlh6M6Fzx6egZ5fh3CSDGnFfUMLtk
 i++ksascShzNKupN9G2lZR9NdaL/CJm+AAfWRaK1ZTcljSAaAJNhn42E//k0D6ypPOQ3
 rhfJfdhFdXIAGrwINjMIREvS7DOIemiG8FV212CUpdY5gv393qHHJoEbeYIUuIRuBfak
 EQuwO7eA05hW0jE39Kgpif0pL528t90WvVCrg3SDS6LQ9ocmrmJg/Z9EtxvCS7d2vvw2
 D65QEk5iBxAv3nnEAKTqf8fsne1AwsCJLOZ3PoIshNx2sd8RgjHPGmSuXI12yoHmpPqj
 rPeg==
X-Gm-Message-State: AB4q+uE0xXe8esY20qjmZ9lVMWHqk8RMEPBr/+3pBZxCWJocYRIQQo9b
 EYntrQsPByDHL8Kmkzw4Utz3w9mk0xCoPH3Xcv5itCQMlXUIqJuT3XozGkthkdwc9jKsO1bBN2N
 ytIDSVZ+U8ThyPshT6KP01Go64H4jV+UIw8CUmxMJYf10pGz17njlEU0Eya3gYP9QbPNPb63+M6
 S1eUk=
X-Gm-Gg: AZFdTZdzo85p1B90ybKzhGYdTqgQChubfRVZD44X53O0mwDA7Zpr9SqiiO3I1TH3Jvh
 v1sspZkgGGCWjPAmzO3IookWr7X6R2Nau4GOK+PRc0yvCssI4UV7oeJp45nJdML0uxfF366oJ31
 Jw8+ZAvnRpqVN87g2PD4pVTeCx3BE28Ovta1z8LKvh+ZRs8INPR1UVwDH+j2aFo3hZjO1WMWJ2R
 YRh2TPFPMGnB84ZzuTTqynD6j1abOFhVbQQ6lPPKkdndO5m2R9LCYGsiqBKIhtJRG2SdHUZlSEu
 /CZivUa2rtu2F6eANS/KqEJ52bN1079UUIF6OILrXe+JVLbMbqGjPQ8oBdmUdv+J1OqZ4oT8Nm7
 H/g7Q71FBiXVObhpth4NcL5dmJjt/MXfpftPVNPJI3MXJiDrRFXDbOwajFVEMQQMAtItU2imPQ/
 apQ8h40UKDwmzpxL76bGCxIn63Yt7yRMcxd+E6Gk2TCy1fVsRwgiMMR8mDzeWT/4RdIVnltZcU
X-Received: by 2002:a17:90b:4a47:b0:3b9:58e1:d521 with SMTP id
 98e67ed59e1d1-3b9701712ccmr2172029a91.32.1797530405324; 
 Thu, 17 Dec 2026 10:00:05 -0800 (PST)
X-Received: by 2002:a17:90b:4a47:b0:3b9:58e1:d521 with SMTP id
 98e67ed59e1d1-3b9701712ccmr2171993a91.32.1797530404763; 
 Thu, 17 Dec 2026 10:00:04 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9352ef9b5sm18259760a91.11.2026.12.17.10.00.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:00:04 -0800 (PST)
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
Subject: [PATCH v6 3/7] drm/gem: Use cleanup helpers
Date: Thu, 17 Dec 2026 09:59:49 -0800
Message-ID: <20261217175957.31567-4-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
References: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: lGmhqZHEQ_fIzVPXK83TzYzEfEnO0jWB
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b242326 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=qxi4uacqZDPDcFH9ni8A:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: lGmhqZHEQ_fIzVPXK83TzYzEfEnO0jWB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX0pRLatWSpk5Y
 D7uzmtPppiN8upfjd2thceEh+ISO1KiitM7HZSkGMQ7v3axu/OUUQPvUXLUJE6GOVldhK7/x07v
 K4b7b0NnjFWVofYsXPJCnXamj6iGXg5kiJCoK8BOiPIlTMlxGTLboiIdTeuA2VwMW0QvZO9fzWG
 BBoeXgYc3k8ACk/1Ll+sPfb/FvnC7vLkeIVnRYIeb+Hoaxcvq97ApVQQks9VYJMuLz3RwKPx/kn
 gc3a9Yic4is8g7WzCeB7T4zt1rtDBS+g5crFt1E6R+3v+wRBz6bVCJ2vVjiE5uNFC/n0ySNRLy8
 sAIlwSFYyVPdifyL+uetfwAGdviV/qhGHJXqkKrkOl6m8sjhwV7BqZcL/A+AQqss2Y+x0HgDusF
 Fwz0T6mgRewtE0OYqpaufRvU9OnP7dXLH6r1bxwUXJrHeW29G6zR2fD9tRb6vHX+Xb4Lf3yFZoP
 vXQ2hd8VeiE7m1oSIeA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX8JJ+y9iQUlgH
 CmuXTPAQIccKgV6SJKZ+plprCa9nSqt2YzzKX/lTfeOprw4hvGnaTqkC0pSacTKyUDRJ+c0KhI2
 NmzYXK34b1AZZVEfGjxOM4kcUNN/qUg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170071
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

