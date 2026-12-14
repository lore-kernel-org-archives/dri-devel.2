Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B02606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iXV25mmH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IXKbJGSd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6F4710FA3E;
	Mon, 14 Dec 2026 20:16:31 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1B7E10FA37
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:16:04 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEK9F2o2792881
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:16:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=jTa0gfJk5vb
 la0rUnS+nwPbxpfWMjNGCUNuFtSLx7u0=; b=iXV25mmH1olRN0PkQGfymLM7c0X
 cJtQkuiWyvYUMU4i15p1pDQDSR69nRuY6/0wdeIoz2p8TgWDVwAsfvFI7ELu4M8x
 pQBvV5NGiGwKD8TwTiau8I5393RjGH1wubQQ9vVcC63XnFhrtmp6NkU6rSyo6cv3
 DZI4xbg1KawKEnoC54A4+Q+JCe7thbcQMi1lb5c3fFKCzAG3uKDOpr6N50ELTT6+
 Qa/t/eWZoy3ILVCE+7Da/Wbp7RsdwmflWPFiqCYQ5FQkjVNVV30BAdDJz/Uwrroe
 2QN9dLKlT7Zb6jg2htKDIIixZZ9408KND2nVOgZESGmNxKdmQlFL4MWJcXw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje98ag9x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:16:04 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b57ee0749fso2341419a91.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797279364; x=1797884164;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jTa0gfJk5vbla0rUnS+nwPbxpfWMjNGCUNuFtSLx7u0=;
 b=IXKbJGSdut/dmMw6WLdjokJ7AkAcfdumAH2OU3S+0py7oxIY9pkEgMhJaFVRJ+I9hj
 Riny3C332+Z4jPjka0BoEQDLvmA7DTF/7WUx+WJf2NeoJjJifrZCK5QQRsyX3qRnwMWi
 EVGdmOAg2t5GEqRRQASi1qYWS1Te5ZiKyZdLw5CBJqMoFywY5EL+yUewxUO/WKYKXoWm
 0XziuZIwVaA9Dt9s8F8sJRSe5lq2aKbuHyKfL1AQB18qGCn0xm/i2ae/iReyO+zDylE5
 AC7cZrRbGJ/IUW/JZUYMh4Uwj7EWJ+J4E63WojuiWvLPgxUkLDy8tsA+ao5sLEcxtJga
 O7/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797279364; x=1797884164;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jTa0gfJk5vbla0rUnS+nwPbxpfWMjNGCUNuFtSLx7u0=;
 b=vJjchUl6swEF6ttmFWZGcbZ5YGhgnS6w/W5Fs4K8kdngxZn2LyKBIkDIyijvfMJtbb
 TxmO7RHcMxEUwddN1UcX+VmgTT+bH0dzBEVhJzNRGPjDMWfoiU/OuPREKW6DvfiWjuL/
 j4qX2/pqBdpciSYv3e9VfgULYfkW2dRBXmFcYeFjw7MnXF3jmKMXC982CQZOoLvkl4Kn
 GAXCvf1FYem1hOejafe3Ud24xbZts+zbRxcF9ZD1lgJS3ec6vwXq2lRcYAmSdTeT6glh
 6TE1qsrrcYSsSGfLuNFBaG242w74sAiKvBA1eVQKRhmpFlTo8mJBAdSx4I9w8jHshSNs
 O8Ew==
X-Gm-Message-State: AB4q+uEVRAHn2Yo7Oi6oK1iz3+4KgA6pL1drRUkbUTPmm7av0Hy5Ja/h
 K1zKcRmPu4KgcTFa3D8HL1OH7omdKRFvWspCm60nwj3akC2LHqJU5thOWESYiay+wjsALQoxRNt
 5eSc4+GemyhURMvtARJmtD3yjINvZBmUSen8SGmuims/KM9bumVe7Yp+9IB4PMAfA1p0qSYZHZ0
 cxRdM=
X-Gm-Gg: AZFdTZe88gyDM6LlEmMYQZjJnc3ha4HW3ZRYEIqyFdCWQIpLZ5rLgMOodAetSR49LCe
 kxfuYrO4n047MNtUfvaWS1AncHsoNKSTZBqe5uFqeeq1FPUXx/bChWsFRJIL0U9I7WzsZ1NzObo
 Vq3+NSEtt+p5dUb7JElwhFZyzwoXIjlpTwbOEqWUTR72IVFuvELNPEFdOAw7WgmLsCFlQP6Tn7i
 KQ+Qtn/JKIZ4uyqjeQwwQQzIpqVPO/+m+VSCwe8aT50YUW9DWJi8qJeBtpQiKVapSZm9mBM3tvh
 Q/8Eo0WTc/cJlbE+bs3mINtvFDuNxmd0aEQ5hcqW1gvcwiWloPOcTrTxtQTjCzyQHP8YPvx/Psp
 KBq9Ifgd2XuUMyoQXKr+rx+iV5sfX+TYA4CHud7lcMOjjnitQ2M3yYoaa950zD1r4qgQNlDTX9S
 gnw95ba8k22QMmrIm8OqbqSUs/9U+EQ5HD7v241FFPwruysx6Hqvm4DiMJ7Uwo
X-Received: by 2002:a17:90b:5247:b0:3b3:cae0:2b68 with SMTP id
 98e67ed59e1d1-3b8ea02f518mr5220449a91.48.1797279363744; 
 Mon, 14 Dec 2026 12:16:03 -0800 (PST)
X-Received: by 2002:a17:90b:5247:b0:3b3:cae0:2b68 with SMTP id
 98e67ed59e1d1-3b8ea02f518mr5220429a91.48.1797279363246; 
 Mon, 14 Dec 2026 12:16:03 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b47d937sm1547173a91.0.2026.12.14.12.16.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 12:16:02 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Daniel Almeida <daniel.almeida@kernel.org>,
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
Subject: [PATCH v4 6/7] drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
Date: Mon, 14 Dec 2026 12:15:41 -0800
Message-ID: <20261214201546.1569466-7-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b204e84 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KbIsStE-7a70ekOKkbMA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: VlvS9JGoGX6ftUa4L5QMtRZSbimEGM0L
X-Proofpoint-ORIG-GUID: VlvS9JGoGX6ftUa4L5QMtRZSbimEGM0L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX32oLsRdRnZjA
 FhoaMpBRoD7z3Tc7uR4PtsPmsJuRiz1BqYIHAvT8xKSdOdzfVqTN4PNtGb9zlrMSsVJxkN8KrAA
 wISEdKmNWtWF73IlF2oPTJmh2ofTbA2MSDruzu64qkqs7QIfQf4If7uB/oUKn7XoNO8qY4nGANz
 d6gmtgDlTfVjY801/8KWEhXVNzi2pMS2VVeumij1LUKKyeadbPwFi+lALSDNKFAzkmMiSmdBfKQ
 D923Gu1XK7qVQNgcyvHNyjRKYVNLmuDNyFtpEHAsPkLhAg62UTKIOsBOapEcK/4F6uzEwNkrM3w
 JSXgmwlTWOfdfO7zIaWWtX+nIRGeJV2pu42x1dWWHgrlfs2md+yYR+X5kHuNYPDxFaROZI9Pul9
 D7uWRlCIF+CGzHVq7HLU2JxdxeqsCmboipfb018g9GWgIVXHz/e7FLlCYXTnKsQZ2asqH+zQRog
 b3V4P7icaQzXWU2Gv8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX67B3/d6a0Go/
 WOO2j1WqtHobBJ3lQjvW+kFKex0HdBFR4XwNDMUQt00VHP0POunjx7z0MiUuUSLzY7j0JOGt6yf
 OTLnpai+Sn0vjosYyywwN1snASE4zsI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140080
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
 drivers/gpu/drm/drm_prime.c | 56 +++++++++++++------------------------
 1 file changed, 20 insertions(+), 36 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index c1b7b0621807..aee587c78ce2 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -432,47 +432,37 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 			       struct drm_file *file_priv, uint32_t handle,
 			       uint32_t flags)
 {
-	struct drm_gem_object *obj;
 	int ret = 0;
-	struct dma_buf *dmabuf;
 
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

