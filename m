Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487E1606A329
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MGEAIV2S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aIuek2rS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 814B1113049;
	Thu, 10 Dec 2026 23:42:59 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2FE411303C
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:41 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAIxYh73177835
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=bVqptRToFR2
 iTygcAf1eDsPWsYcGguYxqkIwJQssCTA=; b=MGEAIV2S9oYefFb1wG5WBcCT0Oa
 Xmkhl1zoRPZwvrdBeJJpcfF8G9hG6U2FBkuJueotnmyIv54dYNt54euLZFSMrgmG
 HBLR3ncLr57Rh9NAGxy+bjAAWujyUxrezXJ7XrOTHkdU6hNPEFAs8F9dy0mbbHf1
 fM+ZFQUE2X/v8uuuzprfRGcYuQZHiwPeEHMfZssIkVKjbuk0rjaO55f18+BP6YFF
 hkEHbHCQo7ZE54zMtHSsUALdemT04pegBgtw5/vE0qnfhssH4n5LjIlIh0IbVG5T
 LtiNLyaWOAZluGQVNge2Og6TRpr/SBybujl6t5uYpbA13gS/PTS0/m7z29Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8m59e-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:41 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f033dc37cfso705215ad.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796946160; x=1797550960;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bVqptRToFR2iTygcAf1eDsPWsYcGguYxqkIwJQssCTA=;
 b=aIuek2rSI+eIQwPDuQB3Xst9wtuG0vKg8/bnX6lLQ2LryRt/O9NZ8uDNGfg0QZwc/C
 B9UiSISgWjUm7b/ezAjSFlSscJAriYjDhkDMjsPQ5iXCDr5Y3dNiYeacxyzFWL3XRs2t
 0KegqRad3iQgbEYhY+kBqEFnSq/zW/a904yOoSrQQljRK61j9KISLbe94G3Q5JmMNqFz
 8uyA6oZ10SZNXzNvI8HLiwWlY4pJvxEGrMzP4wg0SEX/FKNGYcDSoqF+4nFO2KxHFean
 j5aVMmiQUU1k3UaE6akZP6Zk3JdCpGYDzF43N7MkUarT3nqYHRQmEDeFnnpEOPVXNXb6
 OmLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796946160; x=1797550960;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bVqptRToFR2iTygcAf1eDsPWsYcGguYxqkIwJQssCTA=;
 b=astY92LwQNAssc94fBKJRlbprwkthFeOaNskj5yO1bGAacCe5bN/L8RcTie+NC/OmT
 HIRdqxspuQqcJN1zUq9kZXdCFzCJ7pLmN7t1tmn/Gnaae6cFIbrcdpIHNaAvQtbAD77m
 J3oGexr88d/o6JdBVfpN1lhCLPQBvEUx5szB/ZD2d3PGmCTTRqbsgzSY/Q3M7wF4MH0/
 Rl32nCvstw7oGpfmlC5m9emQQ73hIlgCM9Gap/SZfPQ8Z8pEWjAV7yIPyHA9t4Cz0NTN
 KDGOCN0CBEexBmOwFll6gtVTa7TcTfUEmfS06P0Qm6cqmHuhJ/gsXiiP9CyEyJRMu6rz
 R9Cg==
X-Gm-Message-State: AB4q+uHYtDFUsUmoK/D1LNZhZyCmgngRxCI9x04KBx7ceIXKX+6ll+Je
 qtMi8wAj1nkn34Q6ldCmCnVig6v5XN3tv0Geflh3NzJxUDDW9Z22Gj/14GklCxPglY5409oS05D
 WvgNCmbDyzwaOIowAj2zpbbkaU8P85xG5t/xIgpEAanO10Z9gHRg2j4q6fLHm6qprBf7RRvc8Y8
 wib14=
X-Gm-Gg: AZFdTZf61pApmHtYFosNPTv1PZoewb9Okivov3bfvF9yMjgq1J126f+TRldl3CBUhge
 U7EEqLLQs9ljH9H4MG9itH/UgdNhMxGUyee+VeBJOyrJo+CDIQj+6nacSpS8ikeNLQWsGCZJ4a0
 XZqfnB8WNpV9vTqI5XsqvnKqaNyCv6Kp8Bvg8pBfTktX4PIKjbNjV5swgptNuFcfC3aK2ccWu5M
 j9BxaaJXwTNF+XLy23esP7DloykfKSu3VksaN5+fT0F8IXucJSHvR7y9BvCp8NmUTHr0WyD7Iu0
 nL5ukD0pTzeATNTvXFFxJS9hhB/An/fDYwlZBRAC6RJ9uWOP9I8EKzMwbW/89xBTKof0DZvA3J6
 3eyjTPWkBi92qGx/U/PJhMW8YRFcvdyTgiF93KhsKFnL0dYd7EsCRjF+DD8IxBq+f18RWILJko9
 l8PnynFX5sgtN5wxlmxHqwWfh0sWhpfpYmPa5X6gepBrIfeBfUZp5Axm3Y2uuISw==
X-Received: by 2002:a17:902:cf42:b0:2f0:e66c:4c3a with SMTP id
 d9443c01a7336-2f47bc4d9a3mr7619185ad.48.1796946160565; 
 Thu, 10 Dec 2026 15:42:40 -0800 (PST)
X-Received: by 2002:a17:902:cf42:b0:2f0:e66c:4c3a with SMTP id
 d9443c01a7336-2f47bc4d9a3mr7618985ad.48.1796946160147; 
 Thu, 10 Dec 2026 15:42:40 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d9a365dsm2923205ad.48.2026.12.10.15.42.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:42:39 -0800 (PST)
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
Subject: [PATCH v3 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
Date: Thu, 10 Dec 2026 15:42:14 -0800
Message-ID: <20261210234218.19900-8-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1b38f1 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=vSLPd4ArTQFHxS6BfacA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: ZNe8XqLnGVrC64I8-FMOZa8L8mQLOaqr
X-Proofpoint-ORIG-GUID: ZNe8XqLnGVrC64I8-FMOZa8L8mQLOaqr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX7GjPD6rCDrO6
 iCLEamS8EnreXUWKSJictqg/YkhTSnAHgnz2+7jlwbhEJpRI1Osoxu/7OBnj7D4BwrFIk2KfEVo
 eY4QYyn/1raTxCwnK+NSdaFuSlRmha/is11+ihdtcRb9v28ZglQ+jEWTlQ4UD3QMeyUxLT0fI53
 IN8WXVcHPVS3FMn2i3sAW4LF79jmmzprIdEwu4J1CZQ9MOSKFUKJRaRS+NgxCkUf8QbouXxDfZB
 rBlvWMdVE6AaKhr6y6gsFx+JfNDMb3lC6Gj0idtmFUr7evYYM8UGTjPiFgZae+mwm9LgOEjhXbv
 953icyeERp8oTiG7AY1Ki3hzgoqoWgjORpluHd+3dlkNq1zCap9w+3YW7TDNI5wEkky6SHgkKyF
 i14tMPX7YAe/Y17vxzlqa9i5suQ2Juu7Y7j1kjsEcWd21zkMFcN8sU2BHJ8MBXMi8YaJnI4AhDv
 jc8pNH7wBp/7mVoSreg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfXwH6A6/jTdhNE
 q8tCUBEk/7+e8ttgtcxqTm/8zosXPtoVnxTdWTkWYOUWgTl1W9YDz2reELLXfXq3duNLtv64tnu
 8Wkr5jqO+S0/z4XcPk2DBNOZgDToqvQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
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

Note that this changes slighly the scope of prime.lock, ie. in the fail
path it would still be held when drm_gem_handle_delete() is called.  But
that seems ok.

Otherwise, drm_gem_handle_create_tail() dropping object_name_lock is a
bit awkward (here and for other callers).  Which is maybe a sign that
this should be sliced differently.  But that is a bit more of a
refactor.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_prime.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index 30b0c7a5f727..aed0b3cfdb63 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -293,20 +293,20 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 			       struct drm_file *file_priv, int prime_fd,
 			       uint32_t *handle)
 {
-	struct dma_buf *dma_buf;
-	struct drm_gem_object *obj;
+	struct dma_buf *dma_buf __free(dma_buf) = NULL;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	int ret;
 
 	dma_buf = dma_buf_get(prime_fd);
 	if (IS_ERR(dma_buf))
 		return PTR_ERR(dma_buf);
 
-	mutex_lock(&file_priv->prime.lock);
+	guard(mutex)(&file_priv->prime.lock);
 
 	ret = drm_prime_lookup_buf_handle(&file_priv->prime,
 			dma_buf, handle);
 	if (ret == 0)
-		goto out_put;
+		return ret;
 
 	/* never seen this one, need to import */
 	mutex_lock(&dev->object_name_lock);
@@ -328,18 +328,14 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 
 	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
 	ret = drm_gem_handle_create_tail(file_priv, obj, handle);
-	drm_gem_object_put(obj);
 	if (ret)
-		goto out_put;
+		return ret;
 
 	ret = drm_prime_add_buf_handle(&file_priv->prime,
 			dma_buf, *handle);
-	mutex_unlock(&file_priv->prime.lock);
 	if (ret)
 		goto fail;
 
-	dma_buf_put(dma_buf);
-
 	return 0;
 
 fail:
@@ -347,14 +343,10 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 	 * to detach.. which seems ok..
 	 */
 	drm_gem_handle_delete(file_priv, *handle);
-	dma_buf_put(dma_buf);
 	return ret;
 
 out_unlock:
 	mutex_unlock(&dev->object_name_lock);
-out_put:
-	mutex_unlock(&file_priv->prime.lock);
-	dma_buf_put(dma_buf);
 	return ret;
 }
 EXPORT_SYMBOL(drm_gem_prime_fd_to_handle);
-- 
2.56.1

