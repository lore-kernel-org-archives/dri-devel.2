Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941AB606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q22YqObX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lkq0XSKv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6AA210FA08;
	Mon, 14 Dec 2026 20:16:17 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DC3110FA26
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:16:02 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEK9N8k314245
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:16:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=G+/VT3sM5Fw
 8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=; b=Q22YqObXYYCHeST+W4Kk0CXI/zb
 t+XVRUzP4cUIZ9y+/gjA2xVRneJZDzuG2gJEHWSDe8vhJkIvJgJ7s3zxZ3GOrSWE
 5w5EeVQRkfIsgtAy99e5kOuXJKirRMGSnlmgCNYDB/kcqSbXzL8U1z8MANj0G+QR
 GA7Zg7c3zX5AUWP1EJKiiP3KTyyXyZP0jKvCVQkJmwTLFTcuzaA59gtt4myYhYSo
 Veza8j4/+gI886YWX/dX+9BiZZCfjlghLPQfBuMdws/XVgnP0SqHfnXMnG/+Dqeo
 2F5lfE4Ozr28DJGGXauhs36rlahcjilfV9c8wMBNNnfZL/IiabimbfWTKqg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd9ardj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:16:01 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b92ffca1d0so129041a91.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797279361; x=1797884161;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
 b=Lkq0XSKvWiCxuaD8oEoziZjsp+StnpopA8FomAy+BaDp4k9XQE5cvXiDerknlp/L6+
 MyvRlUp8euF47bUs7bSGtN9usJEjpoFl2Tz3vRhfff9nZPtMpJecAHjyOpYGM5eLd5Rw
 g7td+9ARq13l+gSl+/ECs+2l12XfhlCiVkKdUz2JBfs9bxHmQJM15WQI7/tLJzv3FhCD
 hIQn3+XvST9nYCcOPzCrcPjuS1yjjzoFxCKb5OZlPXu16D4sX1dw+eho+K7wln1JyjNT
 R8QwIwLavlxdZtUxV2BwSvg7gYywnsSRF30m9zOIQHv7BEJLZlsfvbA648uh3Qb2KolN
 BRXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797279361; x=1797884161;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=G+/VT3sM5Fw8TTyiGXWa5/jEkcHt0L9+YT8IHIfbP+c=;
 b=IYWEsgIb6/XZLbXbndygWDNP0cKUC+2DkhCRTT3lWDni8nTtbJDdxeY4AmULoD3vMY
 ZeKEqeLJOpn7KGbh8fD9SVfybw+6bsr9qm9kSoHi5Cw7jWndACHpcxFkKRAwZE4/DJOu
 sI0rxgSs+OldJ8SAqxtirHhEPYQr4mgcAk7dYbi1tfOvyueotGpUKCnsDbMVCOkmUk4U
 YyjYOmJ1ZbB6vCLevP47he0ZxWzD2fOxvK82svp6Gz+lOS+e0FCeN9bDJ5N/M9gxMGWI
 u/CjS8ZnkGiNCZ9iJedaY98OnOZdMhIjAgnl8YKo+xzar37cF0JeZh+RG7MzaHZlyPZb
 3+Eg==
X-Gm-Message-State: AB4q+uHscEFsHTTuyERyVDUISr7F4guId2RzDCX92azU/cRRhcsqh1+B
 Lnp4II+vfrysrqr16+Ah1cN0ek+Dq3WhmcfTZiCLbLmyIbGsEPHVOSXU/IpMjjLB7wRyk2BxA0O
 a5WmoU+pkjc5qMvN4XLki0t+tOPBnY26pQ70JrSITS8X+OfXRsc22MavHbeqUv+/XuaovL8G/QW
 h9WdE=
X-Gm-Gg: AZFdTZeGfUdyHs7JqPQvgdUGF0xIvfFcRChjOWo5OaksuRhL9DFd72DyERrldsPP3nt
 mm0uHWQ2LY215eGqAJ8YFMsWPE+VQ01Kw44z07qSYfC0FYlBjrT/04MWNghZ233VYJq/1ckblI0
 alwhSc9XrTexaFdQTlDFYl4YmKmxeEzoEbOJWg28LobnLzxVDU3dyTCda2Fo4SCzC+ToipQrmkH
 4HSmei1lTq8Qykw/rmw1Trk06TeNbImqhvI/RktVgz2fuxfI56pb7kvcd8BGBd3S1jFKPU6Dw4s
 h9ceo7ld6qTLUWo7vqLCHehleBAIh6cuufjoACr4aGg7UP/PkT/UXAlAeB5Nu8oXPRgjCCPpwxc
 cmOOkhbcsFMm91Q20c4wey9lC6eGq6ZtjqqpVlZVAsu2PHqPhc/pretkW/5S4/PzoTWCuHuurR+
 InXBfWtsS0ID0rXeaVCGTkNkI8Ypn5HENhjnfgdX1K0U++wpCWAdUes48cqnYn3w==
X-Received: by 2002:a17:90b:3f44:b0:3b7:e5d2:6378 with SMTP id
 98e67ed59e1d1-3b931b14ef2mr45011a91.29.1797279361136; 
 Mon, 14 Dec 2026 12:16:01 -0800 (PST)
X-Received: by 2002:a17:90b:3f44:b0:3b7:e5d2:6378 with SMTP id
 98e67ed59e1d1-3b931b14ef2mr44978a91.29.1797279360524; 
 Mon, 14 Dec 2026 12:16:00 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b92b5582a5sm1442335a91.2.2026.12.14.12.15.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 12:16:00 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Daniel Almeida <daniel.almeida@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v4 4/7] drm/client: Use cleanup helpers
Date: Mon, 14 Dec 2026 12:15:39 -0800
Message-ID: <20261214201546.1569466-5-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b204e81 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=lSCLCdfv0xeo2TrFV9QA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: uX6svhGFoBH5L7MDYgO12DioE9Qf0XRm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfXytclwB2VWCk2
 dGNm3OiAhsYIgKrHOkBSaTV89IVUI8M+U2D6AfS+AIqqNkAfIVYlEEHPNCUsdtNiFRF/pXefHSm
 /qnlT+dr6jSQcqqnp31IAt5gMf6vzkIj7aG/l5nRQYIOdjI7ZCqI5QpSWUA0H7iUAmAgj3eiJOr
 4OmLvKpiUGe6NFa7kBD7pwMC/xtnM1ZDD9yhNahxow+lrT7EVgNVp9vKbKEUGCOmasrxFbZv5nO
 n6VGTwHAkuitBkCvYELLrhLtN2U2d1ccSOlUVSRMZojl4WsyJuwsvUvFo3hA1GbL9tUHsdMkj4Q
 cAVv29nnc8knJqkeUGqJOAe2zK4r2pj57s/m7hUpPpQeUelelpXFepBzsMYR73ThrugcAf2zPXk
 W2ZQaZ6Oz8lCFqsfY3FIiWCaoB+JcLWQFCouyGg2pUAb68/3jKzPnkPqsGMwJ9jwgYlY2bFkPXd
 SBNHeDp1bKiPUhP1qXg==
X-Proofpoint-ORIG-GUID: uX6svhGFoBH5L7MDYgO12DioE9Qf0XRm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX9oKDpeaBUR9g
 QBD2mMdzOhVU0jeN40VwRFpQzJ1gWNH9Y6MTdLBXv/xWNXoLoDI8G5SHqFPXTwOKoz+B+pDTkr6
 YDCyGMwYT+4Qz983Bp0HzmzvS0RYn5Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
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

