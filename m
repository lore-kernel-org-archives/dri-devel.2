Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9E1606A325
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnrXRCib;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CPFUzoNI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CACE113047;
	Thu, 10 Dec 2026 23:43:03 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37F4311305E
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:41 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAIDKSe1717254
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=ZI6Mtr4jfPn
 Yj8y+7vxyDiHArHqZFvKhIL0pq6WIqlw=; b=lnrXRCibD8aVDgLVFfBr1tyMOfz
 kvT7r1m87l7850nX00RwWnaH0ALrFDam8YJrvi92SBadaXp/yrg7D9zJezBgc6hw
 rWyb+E9YPruVt+FAIkFHM66PhVcdfDzXFiLALfBZEfmEUqJWcBpw1JfWyqjwDeqN
 HOPo07C9b92608QqzTyrrrfzwgYYAoJrtKhueae/fV+MmBmxTgdkJO638l5n2Nl8
 wKGC/ljednizkbqI/ikWvKGX5Trlh3eimNb8/Dq1Z7Uo2brLQohE1b+ua7XiA2kD
 lV2/+f42wUDjL2TUNrq/DiNsd6+/IoVwjq2K7NF7JLPPEY/8ZdtutHrxkew==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcdarh4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:40 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8bfe396acb4so178413b3a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796946159; x=1797550959;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZI6Mtr4jfPnYj8y+7vxyDiHArHqZFvKhIL0pq6WIqlw=;
 b=CPFUzoNIOLVANiXtS4M2mShaOQAKvydB6ZLictFs/gR62gdYvW1M3MelseOKepDzbI
 jMrqih1kZrjCXqCuVjCtaD4/AAkXM+N2hSaYwquwnizEISiYU4JSoIilsFIFfRq6I2yw
 RPrISo9dqOji9WLlNWrAfsZdTZkojMAn8962V2OPOGupLJPLnvtoGVN8Xa1/avaNOWvX
 G0IxK0UMsWOy2DH/mduT0RHN0GGUS1FaPV9skyRWewRJkNGeFYoZ+gDb3cK/kl+4BQMi
 MSkjzSnVL4sEFQhF17dpeTorkhgKPBm6hvCbYnUvpJ5f6wZr2wTtop53OqY6rpjaCej3
 dskQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796946159; x=1797550959;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZI6Mtr4jfPnYj8y+7vxyDiHArHqZFvKhIL0pq6WIqlw=;
 b=cKd5z1JJkT4yolC3mDRCTTdNZUP6LPlD6UtjuD+bQr4J9unbryafZQfyQRtejeKmCE
 3DtekZA51VzZoLuUAbEm1pxijIzHY/BfQq5vwI/fQA59QjKWONsW82b/+mTRZlTkSDU7
 wKy0zo3Y42488Fo/zAp1ninAXyf6tBsFOK7fbUCbRM+ucwBj5gVBsa4lp/0KkNhJGxud
 74a49K2lQwAb0kRoQt++xV2JRP0RnQyGc2PGMgshVsDgZHwGPQF0hd95qFBurAYRQNcv
 TCS/oWM6NkSs6op1JJGq46S5qPlyf4ZiToBwve551WZsI0FKguWWh7DSju+xgflsz0r0
 k6fQ==
X-Gm-Message-State: AB4q+uGp0ZS8BNVJERl/Igvql4jHj+QSK7RUzM98B/zyyKVqm5sMJUFE
 y8DX5ffAfrQJu+g+KFLHphFjJbjDAFWN0AzzKZmXAsalDpu4ZZwnIwSDVJpKwyAPOwj8SLl95os
 jMdjuUrxc6uhhlKIoq6nzmdtxyBSymqmVNzhsm188jZ9Vezz8DftevpZBs4hV4GEi/+UCcLA4gQ
 aq7/8=
X-Gm-Gg: AZFdTZcbYgRlgIoMjMrF2q1ERtwyNJmC5BlgrWvi7pgg23WsrqYlDnD4Z7teu94CPrT
 DiMDNpkUpu9ExnDOxMn/bmD9tlskZqoTSWLZG+cOon04pIeBQgrkv5OQwY0Bg3Pp9LeItkvGBn3
 3UnRTNIHi/dTDTYdQm8urbpAWPMjLssumKftmEHpfM1eTk0WPwnfQhoa/nAOJvTUG2/LnkdB2Vr
 fIkT2uXsgP9kk6SJ7+Hq1Xr5a3pzEBYn8vqLl2Bk1Au1uQppbG95UmNB7hYridGsPu9wcWlfbBv
 DcbW9nhAJIMWwVhNIlx6fYCgxlDhEwGBjSS4biI0KysV2f7SJwrS4gDH4t+uD3K/x/boNPEPhpt
 bDQPZ15Qw7QblAomn6tN8JuEMcxmgyj7908tEG0rgVY5XwTlYjhmTUGnVsBQxV2mUYokprDtcnC
 wzL12mZcA9ogeHKVPZXyGFgtPGDZh8yPr+SkzuZCjOPpodb+GdLz5vUEv7kEsS
X-Received: by 2002:a17:90b:52cd:b0:3b4:d00b:d0b3 with SMTP id
 98e67ed59e1d1-3b8ba8582c0mr518316a91.51.1796946159284; 
 Thu, 10 Dec 2026 15:42:39 -0800 (PST)
X-Received: by 2002:a17:90b:52cd:b0:3b4:d00b:d0b3 with SMTP id
 98e67ed59e1d1-3b8ba8582c0mr518291a91.51.1796946158779; 
 Thu, 10 Dec 2026 15:42:38 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f25501d9sm310940b3a.40.2026.12.10.15.42.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:42:38 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Philipp Stanner <phasta@kernel.org>,
 linux-kernel@vger.kernel.org (open list),
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING
 FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b), 
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING
 FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH v3 6/7] drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
Date: Thu, 10 Dec 2026 15:42:13 -0800
Message-ID: <20261210234218.19900-7-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: KO1cq-yOc5Lz9J38vnr3DaA40EI0YLUG
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1b38f0 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=matxIgQB8OF0wr1UTGIA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX7FsgvEfaSaZD
 UCt1Na34PVCmYgaoaGHREoepusLxTMbSI1XQn0p+I5DVlZf+3jSTtxENFebKn2TMrlzv8iHJwJ2
 Bo/9bXZe3uc8Wkoo2joPSHciW6u4biQ=
X-Proofpoint-ORIG-GUID: KO1cq-yOc5Lz9J38vnr3DaA40EI0YLUG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX1PbUoirpDSLs
 mWIdVVacdd+dhg6wWbIuDmMTuAAwAPfcM/QDVV21PtIZrEJ0usHewdoCNoMcg1Hqcoe/ZXRqf3v
 1vxKwIhq7lVqofDzWoUlSlyKSeXFWcdZJyRnocmnJerJ+WF/GBWDgK+kf7ZKUzIa6e6jstbawzr
 NIuxELkUJoHUQ1tJtVh89sc0GLe5wk7W417nItn3Ngu5KX4XwA2iAdD0c475MaAvRo/aI9QJZ92
 irK3CKpdzfmM1uSepogxmykwxEcfUT+ky6DVDoCunjz0zxJayPIuwp4xY08A7f7ux5u4U0xgzPt
 bsiDyk9f6sr76fLEpRKhjmSaIBpILn7YXNKLZnuvIAHkde0Ohd8cME1LVqZWj5fyr3JwRj1P2pB
 1tQvd9l1865aKucHREaxRQTpPpKhtgoWy0JqXpn5PbHoaC5pwOesRQVT4DhnOES2dtlxGQ7p67V
 8oc12EvFU3ThgKk6Cvw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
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

Use cleanup helpers to simplify error paths.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_prime.c | 29 +++++++++++------------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index 63bd62be3fa1..30b0c7a5f727 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -432,21 +432,19 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 			       struct drm_file *file_priv, uint32_t handle,
 			       uint32_t flags)
 {
-	struct drm_gem_object *obj;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
+	struct dma_buf *dmabuf __free(dma_buf) = NULL;
 	int ret = 0;
-	struct dma_buf *dmabuf;
 
-	mutex_lock(&file_priv->prime.lock);
+	guard(mutex)(&file_priv->prime.lock);
 	obj = drm_gem_object_lookup(file_priv, handle);
-	if (!obj)  {
-		dmabuf = ERR_PTR(-ENOENT);
-		goto out_unlock;
-	}
+	if (!obj)
+		return ERR_PTR(-ENOENT);
 
 	dmabuf = drm_prime_lookup_buf_by_handle(&file_priv->prime, handle);
 	if (dmabuf) {
 		get_dma_buf(dmabuf);
-		goto out;
+		return no_free_ptr(dmabuf);
 	}
 
 	mutex_lock(&dev->object_name_lock);
@@ -469,7 +467,7 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 		 * but if that fails then drop the ref
 		 */
 		mutex_unlock(&dev->object_name_lock);
-		goto out;
+		return dmabuf;
 	}
 
 out_have_obj:
@@ -482,15 +480,10 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 	ret = drm_prime_add_buf_handle(&file_priv->prime,
 				       dmabuf, handle);
 	mutex_unlock(&dev->object_name_lock);
-	if (ret) {
-		dma_buf_put(dmabuf);
-		dmabuf = ERR_PTR(ret);
-	}
-out:
-	drm_gem_object_put(obj);
-out_unlock:
-	mutex_unlock(&file_priv->prime.lock);
-	return dmabuf;
+	if (ret)
+		return ERR_PTR(ret);
+
+	return no_free_ptr(dmabuf);
 }
 EXPORT_SYMBOL(drm_gem_prime_handle_to_dmabuf);
 
-- 
2.56.1

