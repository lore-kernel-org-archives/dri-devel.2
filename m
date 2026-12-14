Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C841606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UbaNG3jN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dj5DU/8c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8FE7810FA33;
	Mon, 14 Dec 2026 20:16:42 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6AF2210E603
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:16:07 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEK92QP349151
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:16:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=ZI3SSpL2ztN
 UvWhgb4rAZEgOlBoOsLewkCeJHqG8Sus=; b=UbaNG3jNYf73JwSRMZu6PGxkAic
 +03isvMAOPLg/KNHctzAWDmRheUWQwNtHyRyNLHZttKy8ErXAudDttQen23EE1Ny
 tua/+zlKOhcfNCYpotTJI7atrF811SM4qUEL6OhNT1Tor0Il30ZyViJVu3O5aAoG
 EJttYEPl0oJof3mDxaSuO8GV3IDf2zqk3lEKucJM9iBT4QPh5TiFnLTLd4SIeSeZ
 eQdXALQcKpWzTXAxiOY++NpPunRIrXSmt5AyAIpjQPk+73v6eyy38DTmx/qQXMKy
 NZFQ/2m4KW+PFRUwEIQFTM7Jo6n3Jr+WPS7BT+XcRmQVCoKRoPJt7qMz0VQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com
 [209.85.215.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kt9ut-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:16:06 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id
 41be03b00d2f7-ce1ba3fb3d7so937027a12.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797279365; x=1797884165;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZI3SSpL2ztNUvWhgb4rAZEgOlBoOsLewkCeJHqG8Sus=;
 b=Dj5DU/8cirn+yO6ongdVS2et9XvTlOl2UiFGyTU2z0CN0neqGqRO0+E1xZkI6O9o3+
 Aq4a1frPbGh9RNNWHcOCbmyKwKZ3nJJ0xpDUq3oyG7NvXQwER29Av4eHJ3AVUHc4SBjO
 Djojnmkl2Yp5njawEZzFjOg2XaZMGPv9tVcMg2wY/Gr7cbA32uTAaDhIBOTMb/OIxD1P
 F+3sGSzMXlzYL5dKegF4NfvOKg6iDxZdffM51sXh+smQF+OTKZj92Mx/zR3ocyJ3QpOo
 fufR1Wp63XP71XFbDnqcHXJD2H9D+eAeMcRADgiJL/XZjo5CAjJ4cIxILO6eWpXi1nDH
 WbhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797279365; x=1797884165;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZI3SSpL2ztNUvWhgb4rAZEgOlBoOsLewkCeJHqG8Sus=;
 b=HKYITFDcTR3AJ84oEAdvbDTl785D2Tg2sJtPEhHpb1L1CVvMc0uDnKrHha4qLvpI+/
 8r24AvYOgXZWRNJYISkoethGlpTVFjjgssj4muFMRbQcZSjer8LR7VVFErtUR/uLrFta
 B5uGiEWA1uK7GFw7RpVJL0iNiXYmKVtJieNYXPCIHtTfLf07BtNm8ljVFkUvFBVirEWd
 HpbmJJhBetUlqU7iFH703r1TwSCKl8/TdvOauToja9GHfIl2WoGqJrnH0ShFe+3nNyWc
 cBSipx7YEeXaB4sxRlbCLmdsJ3j7Vrhgt6TGdZbSJ3yQ22eiQ08creYlbje070hfr9PF
 h51w==
X-Gm-Message-State: APuU4Z+yApBvdq6tRFEs79EtD3bt9t7JkY6zgjAGLmU5mho1Z6Xoi8U2
 JH7LnZjDrJbMKCkGXShI8ANWjEFYjV7g9G8aD7Ttc77IKnAzs/nZEYDiSsuJd9JIvElZuQw8/Ee
 N+b99jN7d0KKeSnI8vsc40yL+vJxBWAhfJG8Zoa3mIDuykOq2jwLCRCB6UNA3tpJqbo/NRmR8k2
 QeKO4=
X-Gm-Gg: AZFdTZdCn4vW1npBS07RUFXXjpf6OYHzSgIj4rhQIIkzNeSNjWwDJpscU/xLEukGihV
 h3R4T0+Yl98duPZQFb4W4UMGxvjQFahBdIhDvhgfcsoFnAeDDQ4GuuGy78g1KVikq4DEucnNc/L
 QPgjNhNU1BwjRVPLIgXEUI3uAG8Fu0kMjjQwPWt53JKEjc0H53eOM9gHElboq/eBg3erqnXDmcf
 c9CJ9vtB3/5Ub93b360GNabeIwV3x6C2mSHu5TJgS+xmxPtqdwaJ3pyOvRZi6TAnn5vstyItFj2
 WP3FJ5JAaMe9s4J37t70Vd84i29+Mea+qICDH8nySJTSk+ZwEA26AC85oKCpFR7Bf159dLnn66t
 rQ0DHjVXznZ+68Rv9Z3VKqIXZuM5/R7vbIuLGTGS8aZ1WObabgVoV9/vBmToCUc0ui63sKqWUr0
 17a4i/HlOs3Y2eEDUnP7nHCINKhrNJ2oL1EuBlK1Y3DX7Be0um++XI8W3Yp3D+Kg==
X-Received: by 2002:a05:6a20:94c8:b0:423:25d:dc3e with SMTP id
 adf61e73a8af0-423428fbdd8mr6340158637.71.1797279365329; 
 Mon, 14 Dec 2026 12:16:05 -0800 (PST)
X-Received: by 2002:a05:6a20:94c8:b0:423:25d:dc3e with SMTP id
 adf61e73a8af0-423428fbdd8mr6340122637.71.1797279364639; 
 Mon, 14 Dec 2026 12:16:04 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1bbbcda97sm4519604a12.10.2026.12.14.12.16.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 12:16:04 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 linux-kernel@vger.kernel.org (open list),
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING
 FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b), 
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING
 FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH v4 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
Date: Mon, 14 Dec 2026 12:15:42 -0800
Message-ID: <20261214201546.1569466-8-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX5X1FtOB9e2hg
 NnUY3M2Gkkx6QHAxktbCwdnKdEYl6pNifxAx94WUcLV68Dl+h+ZI/ggVaHnSXaApIDRKvIfZ6U6
 mX4c+xGSRWajBnGZCrFS26Cge/l8anCKbbwOjoX+x6h2SewNbhbExvoijJ3K9narAf0t14qQAkr
 7GjV8QVL1Zy9alSNIK2iCXnqE2VEbJOh4S7nUPen21SwoUHOlvTMwkqh5boi4tTmUaIsE4fk2DA
 03WmcIjLUyJhZ1XirArFdCFl5IkkoAQbQgpjCLGcVZf58HI9GyoCrG1G8sH1ZLDWdlI+Rh43Asl
 6D3sqM50MhOvgIlKdT6byZ9/640Dj2JbTm3ou9sfzBWr6lMikYVdWii8wWSERtLtBk1HPjV7hg+
 JwZw+4WYErUrt1qh4IksjHcVJX/mrBRsmJeQnShlvxMaGOmrKRiF1kzqIZS2jZ2U2RFR8v8ORBT
 a0mBbZ/oEYGtq5qq39Q==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b204e86 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=KtM-uv2R25YzZJn933kA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: 8-rKepShMYjDvDJN3scLz1uilcWKjb5H
X-Proofpoint-ORIG-GUID: 8-rKepShMYjDvDJN3scLz1uilcWKjb5H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfXzpEr6tihNu2k
 MhX1E6MzNPcuMDve71uMbD13hvU9LjAmZGYsMdj2283lxTOCVemKOgMnlEr4hGXDYl2N27sfkPH
 wKjXwpwifVcRwp0MUCgpELmACS+on5M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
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

Re-work drm_gem_prime_fd_to_handle() to utilize cleanup helpers.  Part
of the function is split out into a helper called under scoped_guard of
the prime.lock to keep things tidy.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_prime.c | 95 +++++++++++++++++--------------------
 1 file changed, 44 insertions(+), 51 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index aee587c78ce2..2ef041129337 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -275,6 +275,34 @@ void drm_gem_dmabuf_release(struct dma_buf *dma_buf)
 }
 EXPORT_SYMBOL(drm_gem_dmabuf_release);
 
+static int dmabuf_to_handle_locked(struct drm_device *dev, struct drm_file *file_priv,
+				   struct dma_buf *dma_buf, uint32_t *handle)
+{
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
+
+	WARN_ON(!mutex_is_locked(&file_priv->prime.lock));
+
+	mutex_lock(&dev->object_name_lock);
+	if (dev->driver->gem_prime_import)
+		obj = dev->driver->gem_prime_import(dev, dma_buf);
+	else
+		obj = drm_gem_prime_import(dev, dma_buf);
+	if (IS_ERR(obj)) {
+		mutex_unlock(&dev->object_name_lock);
+		return PTR_ERR(obj);
+	}
+
+	if (obj->dma_buf) {
+		WARN_ON(obj->dma_buf != dma_buf);
+	} else {
+		obj->dma_buf = dma_buf;
+		get_dma_buf(dma_buf);
+	}
+
+	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
+	return drm_gem_handle_create_tail(file_priv, obj, handle);
+}
+
 /**
  * drm_gem_prime_fd_to_handle - PRIME import function for GEM drivers
  * @dev: drm_device to import into
@@ -293,68 +321,33 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 			       struct drm_file *file_priv, int prime_fd,
 			       uint32_t *handle)
 {
-	struct dma_buf *dma_buf;
-	struct drm_gem_object *obj;
 	int ret;
 
-	dma_buf = dma_buf_get(prime_fd);
+	struct dma_buf *dma_buf __free(dma_buf) = dma_buf_get(prime_fd);
 	if (IS_ERR(dma_buf))
 		return PTR_ERR(dma_buf);
 
-	mutex_lock(&file_priv->prime.lock);
+	scoped_guard(mutex, &file_priv->prime.lock) {
+		ret = drm_prime_lookup_buf_handle(&file_priv->prime,
+						  dma_buf, handle);
+		if (ret == 0)
+			return ret;
 
-	ret = drm_prime_lookup_buf_handle(&file_priv->prime,
-			dma_buf, handle);
-	if (ret == 0)
-		goto out_put;
+		/* never seen this one, need to import */
+		ret = dmabuf_to_handle_locked(dev, file_priv, dma_buf, handle);
+		if (ret)
+			return ret;
 
-	/* never seen this one, need to import */
-	mutex_lock(&dev->object_name_lock);
-	if (dev->driver->gem_prime_import)
-		obj = dev->driver->gem_prime_import(dev, dma_buf);
-	else
-		obj = drm_gem_prime_import(dev, dma_buf);
-	if (IS_ERR(obj)) {
-		ret = PTR_ERR(obj);
-		goto out_unlock;
+		ret = drm_prime_add_buf_handle(&file_priv->prime, dma_buf, *handle);
 	}
 
-	if (obj->dma_buf) {
-		WARN_ON(obj->dma_buf != dma_buf);
-	} else {
-		obj->dma_buf = dma_buf;
-		get_dma_buf(dma_buf);
+	if (ret) {
+		/* hmm, if driver attached, we are relying on the free-object path
+		 * to detach.. which seems ok..
+		 */
+		drm_gem_handle_delete(file_priv, *handle);
 	}
 
-	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
-	ret = drm_gem_handle_create_tail(file_priv, obj, handle);
-	drm_gem_object_put(obj);
-	if (ret)
-		goto out_put;
-
-	ret = drm_prime_add_buf_handle(&file_priv->prime,
-			dma_buf, *handle);
-	mutex_unlock(&file_priv->prime.lock);
-	if (ret)
-		goto fail;
-
-	dma_buf_put(dma_buf);
-
-	return 0;
-
-fail:
-	/* hmm, if driver attached, we are relying on the free-object path
-	 * to detach.. which seems ok..
-	 */
-	drm_gem_handle_delete(file_priv, *handle);
-	dma_buf_put(dma_buf);
-	return ret;
-
-out_unlock:
-	mutex_unlock(&dev->object_name_lock);
-out_put:
-	mutex_unlock(&file_priv->prime.lock);
-	dma_buf_put(dma_buf);
 	return ret;
 }
 EXPORT_SYMBOL(drm_gem_prime_fd_to_handle);
-- 
2.56.1

