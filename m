Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0403606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QvF5Ds1a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EtouJ64c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26AB51132E1;
	Thu, 17 Dec 2026 18:00:20 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D77211132DA
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:08 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHH8hHK4074215
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=G+/VT3sM5Fw
 8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=; b=QvF5Ds1aD2FKRz+1996pCKfmS+4
 W8MT0eQJ1etXOB2UHUhHFz4DNS9WTg4rzrUTEC/O2hklr6x/rIw5gtIajsecrNlM
 1tDCqwblK57+RxOl90lNkP+/u5ZooarcUarCtjMZy88yBPNPGQuEer4cB2mQ7KAO
 XzWM9XBemBp8ixz2rW5Wh5EG9P9Cw4dV+pw7pC8fhwisDMaCmYpOfDCiap9Ureyb
 24bZ463zB/85b9f0yzJVh0Fi/xHFLv0c5JNk01lJCHku1gTd021ZiKbTT/J9QsR8
 /vTNylczwpZfY9wqBQupE+/B+o8NlUxR57N+jMxMy9fTtx0cG+ixqPGrZ2g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq68v7y-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:00:07 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b93133b79cso764140a91.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797530407; x=1798135207;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
 b=EtouJ64ckGKPzRPLHZ3Up8n3uIa2JMXb1W8GOFzf8sYAfvppvqvNptmaTEIa6ziAzL
 Me631fxt3Qjz7pI24T711XtTync9JYwSaQ716qzBdADQGWhUCQutveh+2MCBATMLGNxr
 Qr62QDL5gCqYRzCBSHaFP1xGRfhTO+3J9p41a6tKfZqQ1IVWTnrXKklQbfQGjd2spjYy
 Zqear5UvCgxnWX6VuwSGqij4CECl6Iz5LYiGIe4UfipzbpVBfcrpyynLCp4cn4ZqI9tt
 5suMs2YltvG5guvH+m89y4iO4m1P/8uHtHhHyyaxk8HKrCFfSH7E/uglMH/OGYJvKbPx
 Pe1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797530407; x=1798135207;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
 b=yU4LXNMwtGlsG0gIHMruddqp49GFfFLqWXz4L9ednm+g4Qg4wtFeLTNdpV7RrD5yUO
 p/VzY/plPcIiHgifQNK3Qnbaw7lr8yUfSelL9ym+PdM7CoQAowyvxtDUd8RXwGX4i9B7
 BT0auL8+Rr36MSHvh6jnJRz7adiTohwTHtMPXN8cy0YQMhbVDmSjjxNwNipimvI9JgE0
 BIP8zFFDGkIh7JN6BVgDgT1QDGnzensCgXf9MJjO30VBeCzEtNBr2SXLzDG/qunL8dcy
 YpvSN34SHJHhK0QyXbrgvYQaSnpakrPl3aZWAlJn9DX2VeI/t95UgimO8/jCW2xfXh90
 1GmA==
X-Gm-Message-State: AB4q+uGFXHt78FitfygbRBo7ggd7GqhPYb+kbdtfxh3M5PNa1g4TwtH+
 v+HV0cxAQkGBApOXgTf8+jqqi/qMVtXVZAJ/Lej2yJ3KxUeaWYF09q/slDk85YmBpdrzXlHtstW
 qdlR5ok5vlrMDD4KPNmFhlShU1Mw6ZTKFtbPYM1eMDBKWVQiTCsVHFfh9dGrcZPCPEN0iJrmybD
 cbs0s=
X-Gm-Gg: AZFdTZcHd1tTQLeT/pyICBrcmMkOfE7u9xLkhDUoBN0xvFSTIOK3OqCBPgvsgOPzTvp
 FfEp+SXCnyiX5soMm+Gu88rXx14zBUru5gmh9ah/dKyvCD9MHrmME1u7uFDRW5oAwA46EQeQQCs
 AjsdObGy8ULlcKVIitTTy+ofd84g2sPxJiyhmvMhvBHnSmJrQJkomLhb75M9UsscJTwU2/saWVF
 B88+IN1ceCpKBM6lLlefSc2ylA8ousAPl6uhPlI7YHuN98tiL8rv6sDxnsb6rivinF/kA7AP5Ov
 /6R0l5SLXar1/uZillTG6RdosfX0/0knLaJwvsrjwVH/L7C7JyODa5NbVCLSBdDZtBtnsIA5IEr
 Wcb5BneOcgCelZ3WYxmsAIW+0ReIZVZ/c2rL+xIvtNi2VktBKGN6V4FIaAxaCqLlFZMV1HpTsFu
 06xc9s2n80GSSyTTDJDwtXQdkI9XBmALVHNe2ipXO9aid9Og1hGJ2iETEcrCeuBZNhXTpkXujC
X-Received: by 2002:a17:90b:3b8a:b0:3b3:be94:8ddc with SMTP id
 98e67ed59e1d1-3b96fe5ea41mr2300772a91.12.1797530406854; 
 Thu, 17 Dec 2026 10:00:06 -0800 (PST)
X-Received: by 2002:a17:90b:3b8a:b0:3b3:be94:8ddc with SMTP id
 98e67ed59e1d1-3b96fe5ea41mr2300721a91.12.1797530406157; 
 Thu, 17 Dec 2026 10:00:06 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a0b9a42sm8691149b3a.34.2026.12.17.10.00.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:00:05 -0800 (PST)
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
Subject: [PATCH v6 4/7] drm/client: Use cleanup helpers
Date: Thu, 17 Dec 2026 09:59:50 -0800
Message-ID: <20261217175957.31567-5-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
References: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX9QuYoIVrqQgO
 YMY5pdfHLDUOQmSGEDd0vdJH/WGIaJuNXyFf0gtGq5cI+883C/MgG0x0JD3cNfQXB2huvKAKqOv
 sRM2bjWPWE6+eivg7OV8VL1O24ZaK8DqdR21uSRoKJRQpWrh+vxEjg2/5iPZJh+MNmYhHHERDvV
 kn7OStKhhJssHjCn/6O6lB2KJK3UJ5ssZB20UriipmiWUuUmqZ/MQ0SXVPHK0HIvPNt4+Fbotca
 hgHFZufHhSpUjxobQ+oSQqrNNd2ZYRwX8nGBeUMgN991J2nmFgFmJahAKbnfDatyG6AwwO1h2nC
 gEFDvGMUE3oMe7dFn1768tfG1X7x1/GVvuAxvhhqNeh9m51k1kwHp6DaOjWmAyoTxinvSPMctrv
 tswibgnUL1m9KAVi07CBCP1dSEFPw3FdaOX2dRyximZInjfTToeRAdzfN/F2pOYsvy2qTwnGYnn
 BwuaD3aVf/biFgBzeaA==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b242327 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=lSCLCdfv0xeo2TrFV9QA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX6XpjRwlT0uTU
 5YPkfLYWf5UDz3CPSPwolcW1lZfwqng1/Vu0doFmGNIeS0twRfAmcJuIjOkuDOdNTtcocJG+ExK
 1gVXDAQHegVX8uweQ6uegsnK/sgpzfA=
X-Proofpoint-ORIG-GUID: 85WSBdMWOrK59NDyvefzf2Bdp_R7j-C-
X-Proofpoint-GUID: 85WSBdMWOrK59NDyvefzf2Bdp_R7j-C-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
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

Use cleanup helpers to simplify the error paths in
drm_client_buffer_create()

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_client.c | 31 ++++++++++---------------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/drm_client.c b/drivers/gpu/drm/drm_client.c
index 46c465bce98c..8309de0b5182 100644
--- a/drivers/gpu/drm/drm_client.c
+++ b/drivers/gpu/drm/drm_client.c
@@ -220,31 +220,28 @@ drm_client_buffer_create(struct drm_client_dev *client, u32 width, u32 height,
 		},
 	};
 	struct drm_device *dev = client->dev;
-	struct drm_client_buffer *buffer;
-	struct drm_gem_object *obj;
 	struct drm_framebuffer *fb;
 	int ret;
 
-	buffer = kzalloc_obj(*buffer);
+	struct drm_client_buffer *buffer __free(kfree) = kzalloc_obj(*buffer);
 	if (!buffer)
 		return ERR_PTR(-ENOMEM);
 
 	buffer->client = client;
 
-	obj = drm_gem_object_lookup(client->file, handle);
-	if (!obj)  {
-		ret = -ENOENT;
-		goto err_delete;
-	}
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		 drm_gem_object_lookup(client->file, handle);
+	if (!obj)
+		return ERR_PTR(-ENOENT);
 
 	ret = drm_mode_addfb2(dev, &fb_req, client->file);
 	if (ret)
-		goto err_drm_gem_object_put;
+		return ERR_PTR(ret);
 
 	fb = drm_framebuffer_lookup(dev, client->file, fb_req.fb_id);
 	if (drm_WARN_ON(dev, !fb)) {
-		ret = -ENOENT;
-		goto err_drm_mode_rmfb;
+		drm_mode_rmfb(dev, fb_req.fb_id, client->file);
+		return ERR_PTR(-ENOENT);
 	}
 
 	/* drop the reference we picked up in framebuffer lookup */
@@ -252,18 +249,10 @@ drm_client_buffer_create(struct drm_client_dev *client, u32 width, u32 height,
 
 	strscpy(fb->comm, client->name, TASK_COMM_LEN);
 
-	buffer->gem = obj;
+	buffer->gem = no_free_ptr(obj);
 	buffer->fb = fb;
 
-	return buffer;
-
-err_drm_mode_rmfb:
-	drm_mode_rmfb(dev, fb_req.fb_id, client->file);
-err_drm_gem_object_put:
-	drm_gem_object_put(obj);
-err_delete:
-	kfree(buffer);
-	return ERR_PTR(ret);
+	return no_free_ptr(buffer);
 }
 EXPORT_SYMBOL(drm_client_buffer_create);
 
-- 
2.56.1

