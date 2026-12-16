Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25783606A6B9
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CXSHQ7AA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DFNY0232
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AA5710EF2E;
	Wed, 16 Dec 2026 22:07:42 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83A7010EF38
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:22 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6Z4o1242315
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=G+/VT3sM5Fw
 8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=; b=CXSHQ7AA5KG4ssNIYBQ9Jssb0cE
 ronjSJwpfjdwcJjbLerz4sZWYH7kTkNuSFuUNf0Tm2DM8028AkwKo5C7tam7VWeH
 Vrltk0E+GaDUGRqzKyPK40SyenHU0eukUmAIoQpyWUBDUx4eGseOXsLJP2teVL87
 3q3NEDCPI4hy/CF/g6K5dooFxAvzz5V8J6bCULh7K4aYFQLzs0WOeQ33URBh+NcK
 ocFXHz1onSkTFJ9virhtnSd9f2swOVEa3xdbo77MpwigNkSsQUtJ7Krw3JhnQjU/
 vW4WuO9YNOS+7ot0VgY8X5XbVgf1m7gw+MUsTDhWnUPGlaPTki+O4qEMEvg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscstrku-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:07:21 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f0578f1d51so1118095ad.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797458841; x=1798063641;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
 b=DFNY0232S5vpIUFjgS+EutBVVb959ivgPy+rA44PGcfg3auFVF4JMi39Y7d3NPKmR7
 /3aT9isyDiyDlelvnJgkRInbilSMXaSP8MDPvVbqt8i2xRsRsmg0foz227/DtgQd7MJt
 wyQ89no8pn3LhOgUUQUWDL5P6UXsIKaN01OuA6kUaf+dtJT7ukQiQ4k8SA1drseMTrR4
 wd81Y2hw41j+jBh4GIa6NNQa0q8fXW0yan9A4noQ3wddgkzJfM/IvdDs6hxqXeRqjsFa
 OsUGw8ODjyDiiEqRbhRRN/jaq2iZZ9gd+pyW2qomENi/GeYLDB20BLTZkYejP0HUBhIo
 6KlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797458841; x=1798063641;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
 b=EEbdcNhULDJZMA6XrVchj85YVM5wbTud8Iwaj2QPH1zBcqOBMzTldU8nAD43z+cFY2
 Blhyxx/kK/mjcK0DV1ciCdclxbsAeB7n1zTbFmEOJeTW8SsX8V9HAAfkVISjLSK2dLRQ
 IzBsmuuMGEh526sb7aDRG6CFAJjK+y/yTpJlxHfpudatBIg6iGNc/LxZEkeqnbSTz0MQ
 T5dFM7XGEiSSi0ouCwmjL1x+e2LvhI/qujoiltXIsm8aIaOd9mFpho3bmUpYKohdxjG6
 OdN/799lHnEfsMD01jcwTFYoEFblcUo9X3BTuyn/bxZgkvKC9rUG1djCRMDoK8be64sP
 QQHw==
X-Gm-Message-State: AB4q+uExK/s5tNDjz83w2F4/By3HJeVPwInVfqktAR+r0PFBaEQc9Zzq
 mgT4g2ErLGTglAvIGW7YFHJgVy8kz/npef6dGf7tP1Vq3M/aO90K92TNg1ZO1d0+l3DpM8Ndt6N
 Bc/vkDIed1gMT/G+ALYyRwY30ec1bHHOfbNnQ3g60xqZTvuUSDKbLG1OC0P0Mv6kQNA1J19NYk8
 Ov3Jo=
X-Gm-Gg: AZFdTZepGYncmiR0eiSwI9GB71i5sZ8uqr2wpyhXJHHsXhg+nzFY3Jd36GgMg2Po5c/
 GMwihalibgvo90a856KSrpJqKXW4gGad+xoyMPAHlLHDGBPPPwcNRSZtWGb5qO3d/sGbVjl5v0Q
 Qsgj53GQqp9yu7vaLerXV21ZjvLpYY2FlQbny21dBbl2jM+F7vSHNkegm9tewViLZBZ4Ulg1v4s
 w6I1pa7YcObm9nPa6ISfxi/nNiFYWlDvOS2EQIB+o9q/0PUajsPh4BoEObXsr1TL/AV9LqpFTsn
 921e1Zu26PoB72I61IAApE4BTnj6TbXqU7mhrfx7VgiiTYmN1XVU9UKos6TITnXLtSDAZkFe788
 ldLQK1Xcva8QqyCL6Vv/DAvdLJx2eT4yvTaCGRQoCFbP12mQUC1nNG+/yq+jLuX4t7Qt1PZK5my
 2V5VleeCVOYkvnrCEu+9pCbRINJ9noldk1P4i8o75j8u7NoV3NKQrf8tgFcWgdR5WRYI4mFvw=
X-Received: by 2002:a17:903:1905:b0:2f4:98f6:1e69 with SMTP id
 d9443c01a7336-2f521263cdcmr38070485ad.37.1797458841293; 
 Wed, 16 Dec 2026 14:07:21 -0800 (PST)
X-Received: by 2002:a17:903:1905:b0:2f4:98f6:1e69 with SMTP id
 d9443c01a7336-2f521263cdcmr38070175ad.37.1797458840801; 
 Wed, 16 Dec 2026 14:07:20 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5339e13e1sm18909555ad.25.2026.12.16.14.07.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 14:07:20 -0800 (PST)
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
Subject: [PATCH v5 4/7] drm/client: Use cleanup helpers
Date: Wed, 16 Dec 2026 14:06:54 -0800
Message-ID: <20261216220702.836602-5-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
References: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b230b9a cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=lSCLCdfv0xeo2TrFV9QA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: 3LxPlkJokwi8_CurJuY4ARzjPOuZEU9U
X-Proofpoint-ORIG-GUID: 3LxPlkJokwi8_CurJuY4ARzjPOuZEU9U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX9WhehibLUGFj
 4LP4r4E4l7qAF2kiJMHPYZ3V52fUX0O0zMxPWWPE/S98bsrm0VvOxkzHFPevM7v5tcx5tBB09wo
 PImFwAn2fIwxYC9nV8zEJhA0SjPrhTUI7wPywSGtnxu1F1ogclCEeFOnxu0xGXow8kXA2tDq8jI
 902KFpmVtwQDfIZGSGMqJjCf8O0KDwZ83tQtPYe9egJEr1KJ5J0qdnmFdwZ0DYKdT5kY0yV4RRP
 BGa8LksIeF45Np/qYrBVcosDRLwXnPxufAn8qw02E7owI8bKfwThKijPdehZUcIdWk4y/sKTtOV
 IEWuaYs2aCOotDA7vPHn/TLgVIa2r/T7u9nCVT3oKBIzEMF7oQuQnReU3GRQbA6QveZhhlRuwh2
 fpGf2Q6yf60I7rmFpVys+xOpgvrgwqOf4rQ038f2kk+EOrpfAEbJzkdrNJ73oNQGMIQs5VMcLNZ
 tFp2lKU3CQfbl8fvDtg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX/D68VcrZz6lD
 U86lSo7ttZKaiRj0fao2KqYm0PJyhxlzgLeKmqVFPbv5ZCnWLj/3KdrHKqwmfhPxb7jYKXvSJ9q
 M98WNoJxSn2okkoGAY1KAkSxD5LynCQ=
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

