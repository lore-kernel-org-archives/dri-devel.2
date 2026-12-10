Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E77606A325
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K5rVWsSr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WSib5w07
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C3BD11304A;
	Thu, 10 Dec 2026 23:43:04 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD780113046
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:38 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAI8cXK2509646
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=+CWInvRHDFb
 JILsGwwDcUZJTuEu6K5wDCkNf40LmXiE=; b=K5rVWsSrJ+eTrxKADLUgGGoms/O
 9J1US10C1wZytiaEaeUcM6rwibisGrjFXOIVNPnWjPeWHT7b+jmPW8qFP1wNX3HN
 9umR+X6csiLPOBerFyg6fK9cgHLYxGg71TgUgF56icE2eAMa4MbAnLz7pvjLZd48
 swu3MBsvdZaE0x588KTL8ui4uSqhszRv9QOPt+Fm00wcYSptSaGnXXXG0JZ3woPO
 PKLKuteXKH97gIR8EPSR0Vvj+pucmhwwjfNuKspgTVfwRfu1iclbhZAj1FfpChhY
 TQ7shR2sLGQBRbfdeygnryQkftAt9t7mhcMiNkL1VVe4hXTO0CP17qdHCAg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1ejsa5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:42:37 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b421417c3cso291468a91.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796946157; x=1797550957;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+CWInvRHDFbJILsGwwDcUZJTuEu6K5wDCkNf40LmXiE=;
 b=WSib5w07R4QbrBdidD1WtyJ818ikr9QNg6IuC65mQICI++UdjF2xESyYExXqmXUYMz
 c3v+v17+QffckiKLMGW+Vk90HBp5aRFAptxu/t0v/JPykoW4HlqXqi3SX1/nLJi5MChE
 gJ5MOIAXeTjGz18FhbZ0VBdPBIM93bsDDZLBHDH9rqJBooWGKNOT3yQcCRDOGrNJoKWt
 0cbAARC3hxFwI1EuSxGPSMgqug754s7RxWcrEorevueHdx7YRQtjTI0Sws/an0X21GqJ
 JtIi0R6fdVJ2zbyw8Gu+6b2AlrD9E5Zb+ltleyMFUkQjuEh9Tzu6mSDqqEsizNR4suZn
 goVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796946157; x=1797550957;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+CWInvRHDFbJILsGwwDcUZJTuEu6K5wDCkNf40LmXiE=;
 b=L6Lj1mEKUatbphgXBr5sOMLHpPnTeKk8yjdpN9IiwmqOLDVDiwNaXFGWDyV/RHIt6o
 V7qbvis1eu68mbgATZeTSBc4q/vhQ7Tai6TPxIA7yzl21LvUZx4FMPhZA2az2bjz6P0q
 AIbZw53djzetrMgATMK5r8xmymd06uaCcS4h+tEeqXPyXXAYLmJUubB47t5uNhbTEAnW
 PorwLMyptB7GcwGhDEh8N1P8aayth/qfM5AAYjrIcVIIknFLVnP5kqpFAvRQogNmwnr8
 C/1aJizQrc9Z+ybfP5KDtxKKs4odKyQILgYtecMEtkUOh15PVDwbachrrz0zHMFr035g
 bNPA==
X-Gm-Message-State: AB4q+uHFTIr0+dq7/b0p1Aem6ZMAAaDLTIf+t7/PXPceTEsRD9641k1t
 vRcYUH18Nu2Sqh5Ad2poXVr5Jn4iDgEeQ1HPjERSjMDa/drFFEPfL0XNmMQRds/Emm/N8tvhygj
 y47IpY5JdyJwBMe1dLoJ0LFhG3DdFaufVXa0gp6dZ7B7d+Gn18LKESxCVaCRrr3yljXZRbG+XEU
 4In+c=
X-Gm-Gg: AZFdTZddQNKUILR1HP4SEDWE9JdoWdrezlu1QcqVPInRpMxbDbCUfBryYA8q1OUaR0r
 0zuSPnQytko8lUWzwOD2yAgmVZJrZ7oJ5SRp5/irzQPifo8my8Ti3uTG6VGxBjCuHFQ4KZMJI+z
 5LiOwCNCb1Z3wbu4wUbEX+AngY3UelnCEwIyeY1zTbAbAre/u1F/k9uDfSL0fwsxaepXqeA3iel
 cO4Hg/90g8YvI92uMRm8NylpVnLbqSiUVYKSrXJRXpcEdcyuIgBwQ37MufJdHXxy3nmIvCBSYyK
 F3Du3sTaK5rQ+aR+19lpcsbXgK1fpHn+Snq76XwibZr7Zwp3sqm42fQJBQgQJ4HcNZWFpz43EqI
 5RAYij6hRrVrupVWUF47R4Llq2+7lJYZCbmqGM//We6ZVr42YyKcZ6/XvYgSa79f1Nj36cJFnwu
 aJ+Kvl/SKJUH9n4TKcw7YgYyLYFrBoFYTMtbNvp61iToMb9bkLSPn6KIHLDsjT
X-Received: by 2002:a17:90b:37c5:b0:3ac:9c37:942e with SMTP id
 98e67ed59e1d1-3b8ba83887emr554716a91.49.1796946156612; 
 Thu, 10 Dec 2026 15:42:36 -0800 (PST)
X-Received: by 2002:a17:90b:37c5:b0:3ac:9c37:942e with SMTP id
 98e67ed59e1d1-3b8ba83887emr554690a91.49.1796946156006; 
 Thu, 10 Dec 2026 15:42:36 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf0c58d9sm249507a91.15.2026.12.10.15.42.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 15:42:35 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v3 4/7] drm/client: Use cleanup helpers
Date: Thu, 10 Dec 2026 15:42:11 -0800
Message-ID: <20261210234218.19900-5-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1b38ed cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=wSc1eUmyZM4tkEfhCooA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX4MTHe8EWrbW5
 tLvspS9aAmM1jzOBzTsC85Z5YPEFV9qjgW3B6M2BmYAGzmRUuHuKzCJTSlruam/OG8xsHw8Fmfg
 LJzZ3iiROY6TRHrCuFDGGBOVYnhR2Qg=
X-Proofpoint-ORIG-GUID: vzUrtZwEYdsNXizfXhHlD1mBOxt3xuEE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX1QILQYr+Hdci
 5WjjbT0kcuTC12tSZKVL1B5/rOHyKAErZL4R5NRKXcRsMmecITYA3pgrlzUMHYAGgV9s9lcStfE
 +NdR2o3FHVNORMVuBIBkUoIJaTfbhZPA/mPYCft0HTHt8P95/qt7MHWe7EOdFSLQinp5Fq41jix
 Lu60/zklwX7hMyVRuDG8/e1ka+4vdNW3bBjG96XEBnm8L92OcfNbwcJC1F9D9iYxd+gPmvkY2ma
 RGU7Isz/bIQYia2ab/BYXdNKW9f6YrRnAjsWpi8u2AoD7tQMH4mIDlpVFRsbV9OYaKLBG9QQzNA
 5UL1IUXHmv4RR/rJxm7F5UrEB1kPMhOLYWBo3Zp7gNf6D9Kfr2xf3R6WMVjJrABsWZfGw8XKfeC
 cuyz7GPZQGB8kiA7L/Ch3PzH6vAPrV2cauHYEODksYb63YL2M+DtDC+7/wpqA3srLSicjwa0t63
 S41j+SMJvVaZQVWxTug==
X-Proofpoint-GUID: vzUrtZwEYdsNXizfXhHlD1mBOxt3xuEE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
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

Use cleanup helpers to simplify the error paths in
drm_client_buffer_create()

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/drm_client.c | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/drm_client.c b/drivers/gpu/drm/drm_client.c
index 46c465bce98c..268566ee339d 100644
--- a/drivers/gpu/drm/drm_client.c
+++ b/drivers/gpu/drm/drm_client.c
@@ -220,8 +220,8 @@ drm_client_buffer_create(struct drm_client_dev *client, u32 width, u32 height,
 		},
 	};
 	struct drm_device *dev = client->dev;
-	struct drm_client_buffer *buffer;
-	struct drm_gem_object *obj;
+	struct drm_client_buffer *buffer __free(kfree) = NULL;
+	struct drm_gem_object *obj __free(drm_gem_put) = NULL;
 	struct drm_framebuffer *fb;
 	int ret;
 
@@ -232,14 +232,12 @@ drm_client_buffer_create(struct drm_client_dev *client, u32 width, u32 height,
 	buffer->client = client;
 
 	obj = drm_gem_object_lookup(client->file, handle);
-	if (!obj)  {
-		ret = -ENOENT;
-		goto err_delete;
-	}
+	if (!obj)
+		return ERR_PTR(-ENOENT);
 
 	ret = drm_mode_addfb2(dev, &fb_req, client->file);
 	if (ret)
-		goto err_drm_gem_object_put;
+		return ERR_PTR(ret);
 
 	fb = drm_framebuffer_lookup(dev, client->file, fb_req.fb_id);
 	if (drm_WARN_ON(dev, !fb)) {
@@ -252,17 +250,13 @@ drm_client_buffer_create(struct drm_client_dev *client, u32 width, u32 height,
 
 	strscpy(fb->comm, client->name, TASK_COMM_LEN);
 
-	buffer->gem = obj;
+	buffer->gem = no_free_ptr(obj);
 	buffer->fb = fb;
 
-	return buffer;
+	return no_free_ptr(buffer);
 
 err_drm_mode_rmfb:
 	drm_mode_rmfb(dev, fb_req.fb_id, client->file);
-err_drm_gem_object_put:
-	drm_gem_object_put(obj);
-err_delete:
-	kfree(buffer);
 	return ERR_PTR(ret);
 }
 EXPORT_SYMBOL(drm_client_buffer_create);
-- 
2.56.1

