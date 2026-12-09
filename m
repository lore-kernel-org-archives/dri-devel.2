Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F30606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I2dXLhuL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLI1X6yc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46E3710E7EE;
	Wed,  9 Dec 2026 20:43:14 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BE7A10E7EE
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 20:43:02 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9If9EY008505
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 20:43:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=FbKEvqlE30w9zqaRtPypWaxkjlAf+IssaZn
 mChGssFA=; b=I2dXLhuLVynUzG3JR197oDMqcUAxLvjlx4D9xYRAn6sVs2Yrr4L
 9edNx16mhSnPj9fmrx3EZXvNArDHC0YFCA3V6b4yCtXLIvKZhadKpL8uTDzaDzyo
 g39JUtawJuD9KA/bn0aX856t/hx+WJQbb3QNa9aCxhTN2LW6U6gnoZOX+FX9wxqy
 bODnMS/KsfpZHnAf+35POr74ltNUdQ/rrSIGkFgF+jUEE2Jy3EKfbnrY1IjUgOUG
 HBqwxticG5q+zS+r11GmTc5BEef4GHozYPX0DIeQ2jZNnukgMbfsrWXZOJVlaTWj
 Ry/9P+pWs1pBmSabxN0f1cr1SZRrQCCjUWg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg00dtv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 20:43:01 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b58410c467so1327719a91.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 12:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796848980; x=1797453780;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FbKEvqlE30w9zqaRtPypWaxkjlAf+IssaZnmChGssFA=;
 b=BLI1X6yccfPZ0q88dfk4I4gZ+Aa3VYlhGm23IeeKS6n37PjnXRocCPO5drkhD//ckt
 3T/ej6l02mZAeN728J21Est/RpO6pYxgdYHmnMxwYsSAi/7Pmh6Adjlgvw9DnWFkwFbj
 adikv270ML0RuSsSWaitn5q+rD4oJtIY3AKuBCU6PhbmkCiLCD4qHXVMXRazNDbTLwvg
 DF7LN1EY4MSQDghLM0gg7RUma7EUvQ2zkPn+7It0MY85tBmbm/mm+5SjvGSiHU8xuyAr
 9543oulQN5bcgu6zqRhC0twaGagNuyk6eLmT2NeBlB0hBVZmwXhrhdMAPTZ4LQU50+yH
 pF6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796848980; x=1797453780;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FbKEvqlE30w9zqaRtPypWaxkjlAf+IssaZnmChGssFA=;
 b=z1F6O5gvuhMUJckUoG86QsU2E9Tb6UMF46iloYNP0zw77yOI5PWwLmxtonMWl6TyLg
 yhQdgtrLV8E1E17WksViru4AtFeDOnL9/a9jRDkpKWKjmOz9RxuBNWSPs0yBdMHfoSjC
 WQU3S11VSGYrgfa6YGO9EeHb0IzpHfMG6yFyYyKmvkXwrsbVOKqW3KptvXIsuUzEbJf7
 /kthdQrffHHARZ0dQfG6YAO244xd93VhrFfqO5Lo35uX9GuPEtE8fOeAQ3c49HLFf4Pp
 tfzWUnSDMLjDUW/Ccnb3ZS2l/OSYcMxoITDHZZouSJK+SFBeoV7j3UiDVuZeEYR8Nzxw
 KA9Q==
X-Gm-Message-State: AB4q+uG5DcNQGNmMAxGf79oXWH2xoxeQ/4SH812atPXtJSJ6BFHtayjL
 N5zFx0XO1Dy96lZ1TMoinTZOdLIJz0i6la3QUxs/slE+JMx5u5xGhnsI8ilTWH09b707fJ6l8W8
 LQIwdk7cBKLsP6lbUm1J7/nvzkdngUY0h60VjGrF6nf3GeEibEgNK7Mxn3uSnk4bB7LLx7UX+uO
 c80T0=
X-Gm-Gg: AZFdTZcxfIjimRtSboxkG6go22SsW+qsmoO/ywfsmHhizKdxfzR9UiA31w0vof1FORS
 ogxK31thUQbvDSrZOeE+HHQHl7UpR6wdXY+FFvtTJniNPoypVoz0ubuSwPNTwhAAkkTAa35moaL
 /OThGMIP5XhvpiUkGd+tlze+WNbm7p9ey8IZJui7PJdl/3PV4xovOORDZE6pW1AGY9TXvd1zEEO
 A0GykVtvDg63tOBDzABdoOxQp6pA9yZgDIeT+kaoOAsx8i1DQMqWulmgiuHU21pAm8yN8NDNkiB
 n4plE1pphauTu28i4ehx04WXz1YPnPYV5sZiJdeNgU7tydoa8J2cpn+peEHVo5mhLNrjSE+gbGC
 xIWvbPVdoCb9WwjsgaDU1KQwuvUYoav9VnaBTUvWi1oGusdVjg712XXIDavj+qKgsDYfx1pHgc7
 nKkeOMxmJKaav0MS20xNER1XH2Kw34o9C4lmT1geWQisW/NFEH30rf8fXfBgt3BQ==
X-Received: by 2002:a17:90b:180b:b0:3b3:ec88:72a6 with SMTP id
 98e67ed59e1d1-3b86f101fb7mr4534639a91.3.1796848980188; 
 Wed, 09 Dec 2026 12:43:00 -0800 (PST)
X-Received: by 2002:a17:90b:180b:b0:3b3:ec88:72a6 with SMTP id
 98e67ed59e1d1-3b86f101fb7mr4534624a91.3.1796848979726; 
 Wed, 09 Dec 2026 12:42:59 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8a05273b4sm115577a91.6.2026.12.09.12.42.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:42:59 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Philipp Stanner <phasta@kernel.org>,
 linux-kernel@vger.kernel.org (open list),
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING
 FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b), 
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING
 FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH RFC] drm/msm: Add MSM_INFO_SET_CACHED_COHERENT
Date: Wed,  9 Dec 2026 12:42:53 -0800
Message-ID: <20261209204253.1158898-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: i-fJDo6OvADNKkwa-RCaKbmmyTQPSGzL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3OCBTYWx0ZWRfX/1W+Rxgdha19
 vPwFWET5NgzKKMuFEGKduMO8TlLKaVctW3ORVfsiL/eAaZqCkN3Aw43dvDmQeEAsETs3NmpN4ne
 BO9MjQqKfb+9pbwzs8MzQGkoqAU+/0bnFvaWYrfZmf2aQsiS3RG5THMitUNMhNXIIbgHV783b2B
 JbD98ZnWziyKNMc16TVtiAUc/aBH3y6ol+ByZGFupf+rZMC5a4SfT0NkoHCX9buPSGkPY+NchIi
 /5LPAZVXmS1qpux+7JLsD5/VBGz/CqBtt6PGOq1oNcATTqzl6SsqwZlgKbHsoSPyzSi+hvguq+X
 JwU65nTztj43aUCZlIvAgXD03eq1FpTqocmaPlZyyVdKudCV6pYW7o2MqdMRVWxCLayuIGgrB/N
 rD3hVUTQmAqqHeMWbBSscUiKUq7V21ha8YgggQTdLxrWaYRq1uk/Wh/mED+1+/4bL0fD544OXhO
 N4sQF9bXygyupMw9WnA==
X-Proofpoint-ORIG-GUID: i-fJDo6OvADNKkwa-RCaKbmmyTQPSGzL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3OCBTYWx0ZWRfX7qIBU6KfWQBU
 bm6c2bpCTGvG1pPKOB5Z6tJUjtZ4++WKWEbj16/2esu/UdGJfIM/i9RQwY7id67Cm0PXBINb9h+
 EHQKPC/sUHOUIVRrdox8++9rju/1CIg=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b19bd55 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=0cSSGQJJhcA_ldMObm8A:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090078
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

Allows for mapping imported dma-bufs to the GPU as cached coherent.
Restrictions:

1) Only allowed on imported objs.  Otherwise, set the cache policy
   when the object is allocated.
2) Only allowed if the obj is not yet mapped to the GPU.  Otherwise
   it is too late.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
I don't exactly love this, but I'm also not seeing any better way.

This is to provide a way to implement cl_qcom_ext_host_ptr_iocoherent
in rusticl.  The scenario is a user/app allocates from the system
dma-heap (mmap's to CPU are cached), and wants to import it into the
GPU as coherent.  When the fd is imported into the cl driver, the
app sets CL_MEM_HOST_IOCOHERENT_QCOM for the host_cache_policy.

Ideally I'd like to know about an imported dma-buf, if it were to be
mmap'd, is it a cached mapping?  As-is, I don't see any good way to
determine this.  Ie. if it is a cached CPU mmap, use cached-coherent
gpu mapping.

Alternatively we could add something in dma_buf or dma_buf_ops.

Suggestions welcome.

 drivers/gpu/drm/msm/msm_drv.c | 18 ++++++++++++++++++
 include/uapi/drm/msm_drm.h    |  1 +
 2 files changed, 19 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index f7a0d43cd06b..e9c533b7bf16 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -662,6 +662,7 @@ static int msm_ioctl_gem_info(struct drm_device *dev, void *data,
 	case MSM_INFO_GET_IOVA:
 	case MSM_INFO_SET_IOVA:
 	case MSM_INFO_GET_FLAGS:
+	case MSM_INFO_SET_CACHED_COHERENT:
 		/* value returned as immediate, not pointer, so len==0: */
 		if (args->len)
 			return -EINVAL;
@@ -742,6 +743,23 @@ static int msm_ioctl_gem_info(struct drm_device *dev, void *data,
 		ret = msm_ioctl_gem_info_get_metadata(
 			obj, u64_to_user_ptr(args->value), &args->len);
 		break;
+	case MSM_INFO_SET_CACHED_COHERENT:
+		if (!drm_gem_is_imported(obj)) {
+			ret = UERR(EINVAL, dev, "only allowed on imported buffers");
+			break;
+		}
+		// TODO scoped_cond_guard().. but kinda need cleanup for drm_gem_object_get/put()
+		// for that to work
+		scoped_guard (gem_lock, obj) {
+			if (!list_empty(&obj->gpuva.list)) {
+				ret = UERR(EBUSY, dev, "not allowed on mapped objects");
+				break;
+			}
+			struct msm_gem_object *msm_obj = to_msm_bo(obj);
+			msm_obj->flags = (msm_obj->flags & ~MSM_BO_CACHE_MASK) |
+					 MSM_BO_CACHED_COHERENT;
+		}
+		break;
 	}
 
 	drm_gem_object_put(obj);
diff --git a/include/uapi/drm/msm_drm.h b/include/uapi/drm/msm_drm.h
index 3d363f12f66a..9de5561d051b 100644
--- a/include/uapi/drm/msm_drm.h
+++ b/include/uapi/drm/msm_drm.h
@@ -187,6 +187,7 @@ struct drm_msm_gem_new {
 #define MSM_INFO_GET_FLAGS	0x05   /* get the MSM_BO_x flags */
 #define MSM_INFO_SET_METADATA	0x06   /* set userspace metadata */
 #define MSM_INFO_GET_METADATA	0x07   /* get userspace metadata */
+#define MSM_INFO_SET_CACHED_COHERENT 0x08  /* see commit msg */
 
 struct drm_msm_gem_info {
 	__u32 handle;         /* in */
-- 
2.56.1

