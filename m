Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C872606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MrAfN/IP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FpCU0CGo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0BEC1132B0;
	Thu, 17 Dec 2026 18:00:24 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 05FAF1132E0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:13 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHH8lYR674031
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=AtygbpRJymQ
 v83FviAA0Jv01GMXi046gLArfNeZE9/E=; b=MrAfN/IPlD2wabFC4ina4GCEQwX
 1TlHIwzwYmMHoGzil/Yi4St443B5Wu3/9R7yQ9Pw7nJwg5s+uHj0zn0lmAflCPpf
 xDjtWS3yB28wCjWA9S5d0FmWY7auhjaO/1p9aBFpOk7mUEfeTBXjjWhZuS74NTq3
 HcDiNl1rvOEyRQQ64csiEL/O9ZcmZcAY7Bhqq0Zb6JdfroENmvbKtqKGtKpT9a/S
 WiQ4iraDekr0+NGgAYfjXkEOOjVq+jJYyE0E63fqjBcDED3/yvLx4ZVzzuSBQIKK
 ulqreh5hC4cT06tidzu3S5MNfeWB9YuiEW/fI+mt4dG1GtfFL9i7ZTylKOw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce9yt8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:12 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f074b87307so9454775ad.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797530412; x=1798135212;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
 b=FpCU0CGoGhZByZESxsUpebbKbrZ+fPgmotuv1/ChWi9dNdTI8hUkIF1hiz9loCgZAt
 TDPpHfvKKFu4cN6N+Rky3ETH4oG4GFLPzdKV9cLo663wCsZP6+V+tFX3KhpuYH+rn2vn
 tXldxnTJ/w48ImCHBUEGMMaEAkxDuilcXU3u+4KsvFrE/37VZBg9voSWNB1elt3bJztg
 RsbiKroRK6LbdqQyqfgpI5B4sq+LrF6giZz5+on8DXLKA1VPGekmLKdYutxpbBl0j5ia
 Bq/4h5untc4S8OrKRl2FjKeSe3+hJonCAyq91RDwDf2oDIpjIO/Lzy8VuYCEHldl1BL8
 cJKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797530412; x=1798135212;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AtygbpRJymQv83FviAA0Jv01GMXi046gLArfNeZE9/E=;
 b=a9p1XZUWoVcnVYMV8x69H5W3fUVS/miUHr/kyU1fkbCmiFQhL9QE3SrbKB5z3CkkX4
 69RyqWzfjYkdVFi8tLS2sxpK/Jd3TEEZxQMRUnRXxe1h83uBrKQbt6u0GWsSuBtP6/Ez
 fxHbPp59fmh7PicPrwKVVfwECw6N5z4lY4WhS4o27g7gM00EpyOOHlLkF8/UI5aad+6x
 8rfN4y0A6FvhTV2+I1OYj/Gs7ng42SLxYmbMIy6itdR6E6jDAy00IE73Cu3oMEL3agz3
 CVRd5mUBlxZws/QCsBTyaFk2Cp2VNNpgbQsZjkMLcgmV/Hy+01yem11xA/b+2TXlWIkx
 Zdjg==
X-Gm-Message-State: AB4q+uFh+eac/27nr3q9l1l/XTcizt/5rdwZ4wjHA1RbhOWep5IbO11P
 tTgARetXhFmG3YN1DbQ7esnikC3j0/dlUNcHhB6tU/ux+qvIEFSKRFSHX+z4H4QnNUBh7yP5AMW
 ko8lgmN5nW2/DvsQN2+CPrlP2I4+aSbQq9ffzo4jxt3JKxt9pCygx+7U7zXkZdngAZFOHOP4VWa
 tje3I=
X-Gm-Gg: AZFdTZflVJJvvBADCsaj1oOURa0ec6m1TdBG6/YIYBJh8s4ym7ojjaka9ICwAVdl4cq
 7aaBeUv5ROGnLckcscNWAJOlbXKHRDBTA6cPaoBOjlyBx4AdKhuVS/U45O0b6t85/VpsE3vKAXa
 TWLiO8sSVZ0qh0hUz7L9ujY36JBz2R2h9WwcvtUMFtERiPjgCvRFqJYVa/6BNVTR2OyCUVMnCO6
 gMEHR82YfDgIlWtGrFUiT4keQGmTTibF+OnWz1uSJQAMySg9alYsFizwil7vaBwHjYXQsCckBnL
 OrOd644sNdU7dX17jxS//pJztRV6xj5TBD43TPvQ0Hp0ZDR6Bu5K4w9YHFsyRhA253ZrODZH5hp
 mAcqbpJiH3/P72BwUt4Y9+WJmVYoznbuWV7P/vlLpJAb1rdmsOQo9cdxgADO2Jg9CcU/vRxwfvc
 gfQPOtOjFVCofXrLNaoahsB3OKLVGyKxQOSducl5QcN2FTufVo32PTMXwWf2MRrodHKW2BPxE=
X-Received: by 2002:a17:903:240d:b0:2e5:4604:c375 with SMTP id
 d9443c01a7336-2f54927123cmr23359205ad.48.1797530410087; 
 Thu, 17 Dec 2026 10:00:10 -0800 (PST)
X-Received: by 2002:a17:903:240d:b0:2e5:4604:c375 with SMTP id
 d9443c01a7336-2f54927123cmr23358745ad.48.1797530409544; 
 Thu, 17 Dec 2026 10:00:09 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f511ee0c82sm76823125ad.45.2026.12.17.10.00.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:00:09 -0800 (PST)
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
Subject: [PATCH v6 6/7] drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
Date: Thu, 17 Dec 2026 09:59:52 -0800
Message-ID: <20261217175957.31567-7-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
References: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b24232c cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KbIsStE-7a70ekOKkbMA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: iwBoU_-2vvJbJwk1IGmrt1FQGv2XoEe6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfXwhZNgzERWssY
 D60OrnfD6VkVuft4lDV/c1rGE1sh4GytlfKFMmBUQCvYim2T6EjuxOVCKfQcMbKDF7krhsgj6QO
 S6XVPuVQ7nHjQQR4b+yvWrH2HwQ/rFU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfXzcwUzBwCzJEG
 IHRbVXLo8C+BLRuIMKTr/TiBBCyzatqYaJN8IJaKR6xhWoVGJn0PFj/70V2yoaFPvtGXliwhzYs
 f+fuPOI8gJ9Vm74KGL8OK2lPexsL6b4xJlJ74lGHDRzyE6rqD42WUBNP++CO1qD3iG75EVdOQF5
 7REpx+1cF7l3MQ+xLHxj0YSnSA0/vCGSx1ocvKz65aE264qkZm8lbcmvE5kZg3gvg/nFsyjKFdP
 y+QTpewzs6WWP9Oj+ZpXQlVgdC08cpyMtioJk0bmhNvhQbbrlLdj8tKfmxm5xm8dfL8v/0cj3Hb
 8ywYFAMkff86M5QT9k9ZL0cDroAIlrvpsThAOEdIoejsS8MKAw2E84K8I6MhLlN2APS89OMvZSt
 otCe1+Hro8iSq5ckQPb9g2iLK1a5zdXUPnoE7fP3vuvUsIpbJcTtie4+8QR6qZLVdGaDG1+hoeC
 WWWqV8KaOYbL36yObVQ==
X-Proofpoint-GUID: iwBoU_-2vvJbJwk1IGmrt1FQGv2XoEe6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170071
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

