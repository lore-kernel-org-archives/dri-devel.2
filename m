Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87019606A687
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b+dnGKP8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LA36x99H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0879A10EF53;
	Wed, 16 Dec 2026 22:07:44 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96CD210EF45
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:24 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6YL91242306
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=4k9Pp+AVf8a
 NPNHcDqAWysA7QV6becgFNZQRl1+NGhc=; b=b+dnGKP8/x9m6EBvghFpPj5oP+z
 Wo9bD0pRRm4+/bq2oHHwy+1emBpzZbFpDOSJ0ZqaTJJLtb0ggKWYlADfHfoeAkGh
 qaVnBlPdPSTD54ikiQXEy7UrIVScsMH4YNk68sY6EYXDCiliZGrFCDRF5W1bJJ6z
 s4COrisOiJFQR8oeXSunF8G5PQwybJrzjTFGU1g/HyCd8MGM9rn8N2p2rl+SSjg/
 2QAo4J73UxShh59z4eL72bfbRzViYTtflUHxir2fJ3DPSlQzcttBy3UDdlnwMvLD
 NgdOp/8qmGAS0ABJq4e6/EJ9Hg2RcCflQsYVs8WNogqKlymF1222vwpLlTg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscstrky-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:24 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f02c63901aso743725ad.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797458843; x=1798063643;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
 b=LA36x99HAdPhmQD67cWudv3GJlEfxHPY1sQe2N5j/d2eKji5JnEYOsTGAZZJsdqnxE
 CLJNlDUQCjXoTb6hceOzgzidaLy+oZb49bIGq2/iUzXKkMHe0YI2jEjOc6jzsfWdgnv/
 jn1dWnIOsSgBPRSATH3Q2QfFdSQ23wQmZ98F/oI1EMbMzJuLB7JfERPe9fhNM17g12n4
 6h7SwjskRhEUvJs9tgDdu1Kry03dFpizWUCBofoGDyir2B8xnjTqJNdMicTfUTDXsTHj
 532+MQqWXwa8YUZlKRcL8V8r+PEORssrlPu/VuW8XKCn7lkvrMY1n51TP+5zx0XssVpu
 SJYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797458843; x=1798063643;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4k9Pp+AVf8aNPNHcDqAWysA7QV6becgFNZQRl1+NGhc=;
 b=0iQYc0c6A+amZS3t8uuinbENGvo9Wm2AXbw9EzniaBsrjHijGo/+holBsFLcz3RTZl
 PFHK7QPPYIX/PvcDN+2Na69dL2tTrmYhOJo7x/QjalGUwWL8kMrI8yL0H1/BFb3d+j1z
 Vp8sawmn32MLpUaL2T+sz+ll/AfBoMZKNa0xUYZx7hZI334GmdzXf1RL4XKSFcGsuXhR
 rdsW9G48gt7jfxMkSMCgwWBbF2PHbDzPpMN//2UBwm/lOczQojiNACUsDLZE3HRJHxHn
 nkCGLvnTmefLfdX5YyebMM/UHdtpt5FRw/DBw+bmNrlTavVXzbXGeA+s4IXDls/8+T4y
 W6HA==
X-Gm-Message-State: AB4q+uGE0fk7vMwg5MU8bt2L3L/WL8WdwgiRx+W2Kw32Ck6qkUsGYWV8
 1Rag4Bwdk5zhJW6HtdINH8Q/7dRrTWi+5H+6BY81v5Y8sXPUcIFlSGrzrKAV7ufC3HjgSQ+MOwg
 NQoWn06WjWoBhzRgC89CUMtjmuvt2X7M1G1q6h2LlPCgWxXYjrmr40gDVlObFaabm6N8zo7zL6y
 31REI=
X-Gm-Gg: AZFdTZdym2XvYYrzntdKf/YYo9o4DBk1z4slvxK8Mo4fhzptdG7StDdcHxc67Mjdmhe
 Ea4c2RJAWOJRRBbHHlk0u1pvM3Uc0JppVCDJdIK8p0X7uWMmP8YrCvzqCoVVzZx56G+XgG+U7CF
 6E453+D5SRQOygJtv4jjAiR0JmLcMRbrEayuAy9NfAejWaHlzuFx+62qTnMWVGn6XiG7c9RIDA8
 eESmM1ibR1aDm5QyQAWqKYpGbYb7qdJvm4kuC7kyAw1q7Ay6Ya9+rKTCLozxuzHZWAdqXVjODp0
 zOEzoFgFcvmwhFg/DqSIR/ob1pG8Gyo/kGBLiz9jTSDqrwiq/qVvPDeaPLYF7ide+AmyLpU5Iql
 qZE9S/Kgbpd3MhlsFkBpoi4frqK5131NFZesDlX+HWffwfyylIZSQQIC8OMiU7IEg0RYHcb9Gho
 u47W0jo68sHYniu4ISPGrxDKymCpdIAlyDKXXrgt/2WzlHsTZjkuZxJ9gMc7zAfXa+nxTD/bg=
X-Received: by 2002:a17:902:e951:b0:2ef:f392:38b7 with SMTP id
 d9443c01a7336-2f5212ed4b0mr37192735ad.24.1797458843357; 
 Wed, 16 Dec 2026 14:07:23 -0800 (PST)
X-Received: by 2002:a17:902:e951:b0:2ef:f392:38b7 with SMTP id
 d9443c01a7336-2f5212ed4b0mr37192605ad.24.1797458842873; 
 Wed, 16 Dec 2026 14:07:22 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f52901d8b6sm26305755ad.22.2026.12.16.14.07.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 14:07:21 -0800 (PST)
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
Subject: [PATCH v5 5/7] drm/prime: drm_gem_prime_mmap() cleanup
Date: Wed, 16 Dec 2026 14:06:55 -0800
Message-ID: <20261216220702.836602-6-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
References: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b230b9c cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KZq0gC5dHK7hmnFIGKQA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: -KxmMl7sWWls5EcS_ImtZ8GngY2-oHJk
X-Proofpoint-ORIG-GUID: -KxmMl7sWWls5EcS_ImtZ8GngY2-oHJk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXwJpmFWmvzrnM
 xmWkEtQ3aNKa4/R+r58hfc3T904/VAUVJBYdSdbSxkLMzz5wqBZuq6ZEXKLLxlDuRDuivybl024
 yS5bvP49sV2pGE7OXxcxfhc0C9vh+UdQR6umaz3m1rpi8GYoXJneD3FHtXOjNdvodb6mmMFQZqz
 YRJgbJffZg1J04mdA85L6xw8P8h3oGSZk4ARvU55zAk/UewvY2rmRFx7fKdoJ2ZMJt/mbtfAC0z
 eL0i39qLWYBgnvaLubish2C9luHbPUyPOK3+CLGvfpm9TKpqhB/LzjwIdB4AFe+v+FYCialr6Vj
 GlIUZwF89X7kD9SFNpqRekVkNdzMa+PikdKrELKL9xoMWkFvFrjXVmyaAo4p439KYd7t/whxxjL
 nDd7fDZjD+vwlqsRBGjV4hASE8wACctHwZeU5j3cSZDbgyyXvkCIejzn1dSKn+pZfDWFXDQM1TA
 WCXU5skU43aZNQZ3xEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXyaxD8WTkj9TO
 dJPMGMXzp2l27Om7EQMk7zOIyhGZkBszg5BhSXGXmGsXE/nmCCSL7vBwZ3KiE4Rh92FGdOD+6Wf
 uIhYzmTLJZTBzzikeuDmi3pbR5MNdYg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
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

Use __free(kfree) to simplify error paths.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_prime.c | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index fe3436d1235d..c1b7b0621807 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -760,8 +760,6 @@ EXPORT_SYMBOL(drm_gem_dmabuf_vunmap);
  */
 int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 {
-	struct drm_file *priv;
-	struct file *fil;
 	int ret;
 
 	/* Add the fake offset */
@@ -780,12 +778,10 @@ int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 		return 0;
 	}
 
-	priv = kzalloc_obj(*priv);
-	fil = kzalloc_obj(*fil);
-	if (!priv || !fil) {
-		ret = -ENOMEM;
-		goto out;
-	}
+	struct drm_file *priv __free(kfree) = kzalloc_obj(*priv);
+	struct file *fil __free(kfree) = kzalloc_obj(*fil);
+	if (!priv || !fil)
+		return -ENOMEM;
 
 	/* Used by drm_gem_mmap() to lookup the GEM object */
 	priv->minor = obj->dev->primary;
@@ -793,14 +789,11 @@ int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
 
 	ret = drm_vma_node_allow(&obj->vma_node, priv);
 	if (ret)
-		goto out;
+		return ret;
 
 	ret = obj->dev->driver->fops->mmap(fil, vma);
 
 	drm_vma_node_revoke(&obj->vma_node, priv);
-out:
-	kfree(priv);
-	kfree(fil);
 
 	return ret;
 }
-- 
2.56.1

