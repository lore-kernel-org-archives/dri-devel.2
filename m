Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CD8606A6B3
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZvV174QV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=awJ8GF3B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1685A10E45D;
	Wed, 16 Dec 2026 22:07:42 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8C7F10EF2E
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:27 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6fej2540269
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=+GXWSawzVyh
 hK13Yd6Ci6j8axIrBP9C3xtiTTOWHuL0=; b=ZvV174QVNjLG1SRSBaLGxTL0Y0z
 8qX5rIRecduhx9xfZ8rIxRCp54h7ioF9BfmbOKX10a9SfihdTGwZ6Vh8aPzgyDQa
 ZjmujSqVjR4Dun4S0t1XdUJ/AwvHHV9aPvCQ9/98KyNKWlVx16qX33CVi/xZiyow
 SwEkUnRYkzDdK2YYNXuJCKbuzoSECAwX65JLoXJQeeSuT9Qh5/CyRwYO+Y0qtj0T
 UdwHwlSLtnWmQZVQpfQIPAyJWN3opKha28SeVqAbnLcHoVquNCuDFtxwEAbLgoSj
 7eqVDxB3XMDnCqqT3aU2HjMt6V/TGdupfJb9nfLtSN3IH4C+XtCPx0Kx4mw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h1y3b-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:27 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b92ffca1d0so23816a91.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797458846; x=1798063646;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+GXWSawzVyhhK13Yd6Ci6j8axIrBP9C3xtiTTOWHuL0=;
 b=awJ8GF3BUd9sklkpclenpBewqIa0HfOOXPmU8hRCcZG3ZqMZwZT6SbUilC3q6PBuha
 0OYYWrZCoyHczr0vgyKrieoKDvZJKPduJ7V7pvFcWyhbkuP/Eo6MQkdSHVrjX5Y98hDX
 OxUxT+wOxG+QEOwxvAevg9AgRB28AxeXeGsKBaJ2w5570KxwM5TXRpsuM9KILt+uymJW
 gFEdClYmV86N8TwwL26tgHu5U0DLL0ZTLJIHKw+U7XC4xxO6eiDQEp1/BU2udRAdbUzG
 2H/srauYNmHsM9mvJq1TKf8cWOx1MUOuyF4lIqazWfBjY6tAS9HzcwY5ca4wVYdylbHi
 ahGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797458846; x=1798063646;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+GXWSawzVyhhK13Yd6Ci6j8axIrBP9C3xtiTTOWHuL0=;
 b=vsUvgRsEg5eahJm8LdS3gNI4+6WOgvW+VgtMYo+wB1vP2KbgoNCzfdLFhGGOgEtOht
 Cq4FKxXB+00p/1Y6W4GSJWH7wTGAa/RkzArQtolY1+shukqD2Det+whJeTLcIb9I0dPv
 nQU+kxQOZs4sBE63ckphM8okw90mJRtgOB+IajNE+sgLpXAXvz5ynrvSwVATnObWFYWt
 bnknRbNDNTldIKTvQ18NhUOcIcDhjsjtrqRNDDwwuqU40LTqP+W0BsO9iIBrYxa6jXUT
 egmRGkvS8Hxr1K0qYDFGUJ74o/FR5dQVTP3FuJJuY7yq12EuZ/7KQqnTh/GwfDzp7EYh
 DHmg==
X-Gm-Message-State: AB4q+uGk6puFNHljqxSV4X8Rze6XZpp1cP8VY4K2QS8qY+/3HbSboUCf
 5uheWLhVovLU6qIYKsXnjRHZYVTSPSeGJMsxxC6t/AyGSJ0MHI1Ei+nvo07e5fgfmYG65SD2nhu
 nrl5Dii7OC4dDANGHVw/7lo7MZ5BHYpILiAV3G4hcsWeLciFi9fkjFnY9O/WiEYyZFzki2MiiDv
 QetQE=
X-Gm-Gg: AZFdTZfd4TyprR5i5kwBhbyoV2v/RMHlvScsf8MYDJ6npmNkoQj2s1JwICz9BKcn+Ex
 oVemD/4wtkYmjDRxqAsTJNoJ8hGsbiEWtteIMD77vT0klINR41aSaCnrlZLEQZXSI0CNZC2yyk/
 +mna1SFAru0iwEHKRWFpgGahXLD4YzrTAOpKuAs475zIbSoRDJMDDHOY2Cnw8jhTMJcYQq4jSvz
 dwJ5uaB5yJNgQeMKP9CGc7M6nSzQNKTdYfTeby1ejLvPrhvcw+XJQ+YyL+tsbxWExUSb/9+h7g1
 /6aupDHzSeo0ho4FGQQDTKOf5Qm2Acq9prjLdhVc8rr3koTzCQx1vkF5ZnlVHGKO/HYGfUbUqSu
 FMBed70ibZ9zU4K8BiPBYMZvp8xX0TbE3UjJeFi67zYYP81ZrhMCmtWf/8clPdDNflCV0BxlYCB
 bU1NcmHEXABOvva4vuaxFP8aHqEcmslo7jQxh9AG5xmoMa/6m608gzgTW0rDJnm5D+qrFkuLQ=
X-Received: by 2002:a17:90b:4acc:b0:3a4:ca46:840f with SMTP id
 98e67ed59e1d1-3b969f4c598mr160930a91.8.1797458846451; 
 Wed, 16 Dec 2026 14:07:26 -0800 (PST)
X-Received: by 2002:a17:90b:4acc:b0:3a4:ca46:840f with SMTP id
 98e67ed59e1d1-3b969f4c598mr160896a91.8.1797458845928; 
 Wed, 16 Dec 2026 14:07:25 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934ba4c75sm14814010a91.9.2026.12.16.14.07.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 14:07:25 -0800 (PST)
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
Subject: [PATCH v5 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
Date: Wed, 16 Dec 2026 14:06:57 -0800
Message-ID: <20261216220702.836602-8-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
References: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXzNS3jfEgidgd
 L7TJt7FFX4lhyiWG/z5cSs05mUfFwOsPPu5T+vYO7rR8+T5WqCDRmobEz5q75La/4MrbYR3bgFn
 O7TI9Mr+j+xsjY4amqHYSt30uhP/5n6ugPpEldKTuaLbLgcvSCsLuAuNZrEqAnqv0TjOXsvEwVf
 QKBuZ7OezwFHTZNAVymB0qNgJp6mEy1D64MXqMUXnpUPC6qTPEa8nVEk/k/5IRkyJvldVhRhizw
 81C4yX5wEhODkb7+YHwXSsFBnHnE6FPxBUKridgtjIgo9kEJr9qIkJJSqyoZjPGXYJqX2g3FqN7
 Nb0cUQIxEy8KJPSdPwax+YzIFyrgnZF4SPo4fqibATrWvG2RHZ13tl3XkJrXFjmBqIiQ8YK8OV9
 ojIGBxfXy4a9yMdIblYG3bMXRckyfYyffEJOcpAhpeNSFDR2J1DymXeOHqNzxU/8hZVbaYgA0Lp
 NK0IoLVZDfOaatFgVJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX+n1R0ADFokEm
 FYvxDnsaiwAba25xnouj8SxiX/4oGGS7uzVkNQNUX0YozPT8m7cX2F/aPp+wL/wd2dnxuwC0CSF
 2Wm4NgRxw3G0lfAow1tJYT3Smh3ahAM=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b230b9f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=roOb9jhiJ3nmYeW1JFAA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: 4shZSZWMYE9M17M1_4Sbbr4535zKlmn6
X-Proofpoint-GUID: 4shZSZWMYE9M17M1_4Sbbr4535zKlmn6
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

Re-work drm_gem_prime_fd_to_handle() to utilize cleanup helpers.  Part
of the function is split out into a helper called under scoped_guard of
the prime.lock to keep things tidy.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_prime.c | 85 +++++++++++++++----------------------
 1 file changed, 35 insertions(+), 50 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index 260ab3accc54..fdb846247eff 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -293,68 +293,53 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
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
-
-	ret = drm_prime_lookup_buf_handle(&file_priv->prime,
-			dma_buf, handle);
-	if (ret == 0)
-		goto out_put;
-
-	/* never seen this one, need to import */
-	mutex_lock(&dev->object_name_lock);
-	if (dev->driver->gem_prime_import)
-		obj = dev->driver->gem_prime_import(dev, dma_buf);
-	else
-		obj = drm_gem_prime_import(dev, dma_buf);
-	if (IS_ERR(obj)) {
-		ret = PTR_ERR(obj);
-		goto out_unlock;
-	}
+	scoped_guard(mutex, &file_priv->prime.lock) {
+		ret = drm_prime_lookup_buf_handle(&file_priv->prime,
+						  dma_buf, handle);
+		if (ret == 0)
+			return ret;
 
-	if (obj->dma_buf) {
-		WARN_ON(obj->dma_buf != dma_buf);
-	} else {
-		obj->dma_buf = dma_buf;
-		get_dma_buf(dma_buf);
-	}
+		/* never seen this one, need to import */
+		mutex_lock(&dev->object_name_lock);
 
-	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
-	ret = drm_gem_handle_create_tail(file_priv, obj, handle);
-	drm_gem_object_put(obj);
-	if (ret)
-		goto out_put;
+		struct drm_gem_object *obj __free(drm_gem_put) = NULL;
+		if (dev->driver->gem_prime_import)
+			obj = dev->driver->gem_prime_import(dev, dma_buf);
+		else
+			obj = drm_gem_prime_import(dev, dma_buf);
+		if (IS_ERR(obj)) {
+			mutex_unlock(&dev->object_name_lock);
+			return PTR_ERR(obj);
+		}
 
-	ret = drm_prime_add_buf_handle(&file_priv->prime,
-			dma_buf, *handle);
-	mutex_unlock(&file_priv->prime.lock);
-	if (ret)
-		goto fail;
+		if (obj->dma_buf) {
+			WARN_ON(obj->dma_buf != dma_buf);
+		} else {
+			obj->dma_buf = dma_buf;
+			get_dma_buf(dma_buf);
+		}
 
-	dma_buf_put(dma_buf);
+		/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
+		ret = drm_gem_handle_create_tail(file_priv, obj, handle);
+		if (ret)
+			return ret;
 
-	return 0;
+		ret = drm_prime_add_buf_handle(&file_priv->prime, dma_buf, *handle);
+	}
 
-fail:
-	/* hmm, if driver attached, we are relying on the free-object path
-	 * to detach.. which seems ok..
-	 */
-	drm_gem_handle_delete(file_priv, *handle);
-	dma_buf_put(dma_buf);
-	return ret;
+	if (ret) {
+		/* hmm, if driver attached, we are relying on the free-object path
+		 * to detach.. which seems ok..
+		 */
+		drm_gem_handle_delete(file_priv, *handle);
+	}
 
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

