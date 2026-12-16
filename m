Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0C060A260D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jruor2pT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BFud6eyP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F1EB10EF50;
	Wed, 16 Dec 2026 22:07:43 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7775210EF0E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:26 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6itn2540306
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=AtygbpRJymQ
 v83FviAA0Jv01GMXi046gLArfNeZE9/E=; b=Jruor2pTRt3A5jYIqrfHFJ6EeKz
 +R/yEEASSpfs7J3fyl7dVTOCRRbTaPfCstSJaMeiCLdIxhtx8rla+a25gTk/ijge
 iiy99OA7Dhwh5Udn74Z4/XQ133EtaYGQ+XyyvLWJyl9Dr6O1CXCljMMjgRnNfCkt
 bKg0udg5mBwo0IsZ+jsAQ9jOj2/Vri+flcnQOY25aKFKLsbLfg+LGwdQjFXrhi58
 RYVxUXJS2wzcgFthIB/yEureypDjSxZ3G+v72Jkqa3xWErQCk9cx3FZbYtQjxFpG
 fJ74SrTgTc9fZZ+MrHivGu1y8GlMKsKLojixDU1umz51kcR3OpJ5OaSHg1g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h1y38-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:25 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b41aa2b9a8so14068a91.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797458845; x=1798063645;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
 b=BFud6eyPQlWkz0+m/6X5+W429htbWIh7o7Z/wvvTF+FK0Ojjt5dHDNEYpS2tj7bYJU
 zSb7CR01bUk4lOruKVmziTTgn8FbqTPo97v2f6Ww310JvUIPC+XS1QEixtfAX5xIt0+V
 c22xWdNgAzB2R8j0kKogKyX+uiGGvLImr9ErofbzPSrRXfOqZv4YuvCyYyTFwxv/c502
 4awrNtXFwBbn7tS5nUt2qKxe7p/AzoBZAqzw3KK210WsICxs+8wVj126U0lY0kl7fHax
 37BWGp+abGhzweejPQsGoGY1Fhy+K1zdiFw0TmR5TwApSvZcXwl23NPKrvyHoq6qfljM
 7uew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797458845; x=1798063645;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
 b=SbLvIZZ7yWRq741c9qR61ocO0i496TLXl5ObGTwx0ZJBmqULV+3L3icBboiMTdLSJT
 KEknibT/BGsEiNVTjl2jwRJ0Ub4E8VfbsVRxzYkuo6I034Lgohj4pOqq222VCrl5fmWa
 DizckGjZ56+8hqFA5hysuziFmEY5Xlkp/KfIzzKQhT4AA1wqvz581zmk9axTx5r/62L+
 3VftWNkYqmsJ045ji3Zkycq/2FOnSWvEhCXPwDG9ZecWtzPjtSNzGaSJHLifqVfgGvDm
 2wus8LIo51XWhxmniwjKqJCcfshwSd5wmSc2IePuwQq2hEit5IQC+rMWPkt43PA1C1J8
 ibJg==
X-Gm-Message-State: AB4q+uGQeRceY7jWgOrImRIlFYfjxBiRfcT+Xff1qc1bSd4sVH31Ahf7
 sjNmKSpwflcbKkCLxSG0JELmLsXzWjA8NyFK6QneF9c96P9UEWPdHZvAfwJgO8seeJB3gKALfTB
 CBR84U6X6H2NJHHCRqVvOTK7ChS/dPXYA/VphTEO2SYkKYa0Bn1JvwoSQ///Poz0BvmnAR/vai0
 CZzTo=
X-Gm-Gg: AZFdTZdBe6yv+JNYL3qUt0iCmAM6wokaKla08x5LgQJrvhSdtvCGMNXVPPTCrA9tbPm
 X23z9rhwz+xuxruPbF6ZiQB6LyYKsY8P2EyygvQOF0Dk38Kp9QsiNK1qgCnhjh5gv9Kk5ZdNVkb
 GwZ+pn8QElqcbR9JEwf2u85a8Pf/ZiTCChHHwO/IAK3r880N/FzG0BtDaVYID6Kr2qjKEzeAnh+
 epceSdMxXS7mLq9ymy36Ew62++J98skuukllgDwW1eXmtL91f4Rlv5IyoTih9hunzgC6ooCfA7c
 OcTPavYJ1cLp+R21rVmKODJExDkyg9Mbd+y6cjMo50T9/UTM0QWDTbCqOoiVkUtIoeRx73QmHUY
 C6H38OxBiTaxq9pOTRTRhGxDAZWki2tn8fEKiw5kRUcN7YM8XcD+KX7cbsUDzMVPyVWFb6mcoqw
 hbQI1NDRuLUVMn0o4HDQ1fBWCut7SIHwX8eCBGdeu35hnYdjzQqj7U2+dy1YwMMMo1shTvrH8=
X-Received: by 2002:a17:90b:2552:b0:3ac:4e18:238c with SMTP id
 98e67ed59e1d1-3b946047394mr3640427a91.49.1797458845126; 
 Wed, 16 Dec 2026 14:07:25 -0800 (PST)
X-Received: by 2002:a17:90b:2552:b0:3ac:4e18:238c with SMTP id
 98e67ed59e1d1-3b946047394mr3640406a91.49.1797458844569; 
 Wed, 16 Dec 2026 14:07:24 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351edd5csm12389234a91.8.2026.12.16.14.07.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 14:07:23 -0800 (PST)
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
 Sumit Semwal <sumit.semwal@linaro.org>,
 Philipp Stanner <phasta@kernel.org>,
 linux-kernel@vger.kernel.org (open list),
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING
 FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b), 
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING
 FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH v5 6/7] drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
Date: Wed, 16 Dec 2026 14:06:56 -0800
Message-ID: <20261216220702.836602-7-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
References: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX3uT0NZTT8IzU
 6zNr9epi9uqRkZJUb26RaJUu0Hc3QOF3k1itCsMAwD7sn8PHPF/scwgBQTFe0nH8wLwtRtyPZhj
 VS6jZ3HYeFEfBertU0hEqP7PJTBmX+8UOUiQHdYeGCulnoInFnPEH/UA3F1xeyF5uSAmZbxAYhU
 uFo4kF44iDJCf9kPH6AeJOc1tEJnbLv49KmwT06DNQZyrz49KnuPQVIQdmO9jb4TRDW5wKHjDfU
 5xDzMfFZ0EMXlNfSvZiqjR2VUxovw5oriXnFKu3Zo5fHAwpKh14CZySr9sl5gOO55zdB1l4Q4En
 VJt8FdniHiU9ot/tY0UUlblJBOz4uadWih/e9NrfW9zkSXq1Qv0Lx2ZCmjWPCg05+ymdGdkRynR
 xPyWDno2gs92RErTAvvRvy3u/rrz8uEv1pkFpOPQ1coVpL8etYBe+yLhFbFVAlyMDFgFPO57oKk
 5Qp7yAj1DLMy1OImISA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX+b2J+EmGBS3f
 JC1wAfY1IzvfGx1q66ZJhdU/RV+LGvxxkBP/zQ0D+Nx+YuCxAubNy7uWtc9rZpwkSrVBJGnA24G
 zLa2n73Oxc2YmZnXemLNKbJg7VaQw1g=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b230b9e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KbIsStE-7a70ekOKkbMA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: loq7TSU4OcTV2CowbCBr4bIEBh8aZDsU
X-Proofpoint-GUID: loq7TSU4OcTV2CowbCBr4bIEBh8aZDsU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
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

Use cleanup helpers to simplify error paths.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_prime.c | 58 ++++++++++++++-----------------------
 1 file changed, 21 insertions(+), 37 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index c1b7b0621807..260ab3accc54 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -432,47 +432,37 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 			       struct drm_file *file_priv, uint32_t handle,
 			       uint32_t flags)
 {
-	struct drm_gem_object *obj;
-	int ret = 0;
-	struct dma_buf *dmabuf;
+	int ret;
 
-	mutex_lock(&file_priv->prime.lock);
-	obj = drm_gem_object_lookup(file_priv, handle);
-	if (!obj)  {
-		dmabuf = ERR_PTR(-ENOENT);
-		goto out_unlock;
-	}
+	guard(mutex)(&file_priv->prime.lock);
+
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		 drm_gem_object_lookup(file_priv, handle);
+	if (!obj)
+		return ERR_PTR(-ENOENT);
 
-	dmabuf = drm_prime_lookup_buf_by_handle(&file_priv->prime, handle);
+	struct dma_buf *dmabuf __free(dma_buf) =
+		drm_prime_lookup_buf_by_handle(&file_priv->prime, handle);
 	if (dmabuf) {
 		get_dma_buf(dmabuf);
-		goto out;
+		return no_free_ptr(dmabuf);
 	}
 
-	mutex_lock(&dev->object_name_lock);
+	guard(mutex)(&dev->object_name_lock);
+
 	/* re-export the original imported object */
 	if (obj->import_attach) {
 		dmabuf = obj->import_attach->dmabuf;
 		get_dma_buf(dmabuf);
-		goto out_have_obj;
-	}
-
-	if (obj->dma_buf) {
+	} else if (obj->dma_buf) {
 		get_dma_buf(obj->dma_buf);
 		dmabuf = obj->dma_buf;
-		goto out_have_obj;
-	}
-
-	dmabuf = export_and_register_object(dev, obj, flags);
-	if (IS_ERR(dmabuf)) {
-		/* normally the created dma-buf takes ownership of the ref,
-		 * but if that fails then drop the ref
-		 */
-		mutex_unlock(&dev->object_name_lock);
-		goto out;
+	} else {
+		dmabuf = export_and_register_object(dev, obj, flags);
+		if (IS_ERR(dmabuf))
+			return dmabuf;
 	}
 
-out_have_obj:
 	/*
 	 * If we've exported this buffer then cheat and add it to the import list
 	 * so we get the correct handle back. We must do this under the
@@ -481,16 +471,10 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 	 */
 	ret = drm_prime_add_buf_handle(&file_priv->prime,
 				       dmabuf, handle);
-	mutex_unlock(&dev->object_name_lock);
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

