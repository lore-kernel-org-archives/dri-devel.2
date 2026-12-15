Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1071C606A321
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZpxh8VU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IvSfITjg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 766B9112377;
	Tue, 15 Dec 2026 22:38:16 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5877311236E
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:37:57 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGShG3684005
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:37:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=rlUcDrmQMyG
 zh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=; b=pZpxh8VUcZqnzZF3uaIOtwhum/l
 bPkWR81PPI3YS/PXWff8L5smqSI7AHlJBYnlpaeAT32D/as1wuxTgeLNM5a8E0dW
 ste4AqDuYI6FOt+kMwoKCKBOrlvbpFL5HNurmlNPUsheJYV43Yb2XUZT1Yqy158D
 S9aujglOqYW1FDh7gAodsV8tO8/DxS9dAO+qL/qMsRuLIkHrWXR6zlZBJZverbHj
 k7G8kuofou34yR8fWXKf7v4O+LVxCKK5dGBTbn3tMgqbNtf80CcIM/2MLVDG2of1
 t1knluqxBjLSL0c7FzjXtGHl9++JC410EH5A5suxo9DcbZiPfe12a5WOvSA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp58kw9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:37:56 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8e0e9e61bc9so1007523b3a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374276; x=1797979076;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rlUcDrmQMyGzh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=;
 b=IvSfITjgvifrFaXHoSnqzHQhxjVmEPT+Q8ek5It7qJWt0CCvX2iQUFM6l6QmCzY+jg
 zdFGHoS2EivfAGDOgS63gWlEQsMYzOOKli8yTx/7NXmf+hpUmVDnZm7M8kzmK9TlxwEX
 55ybu6rUkBJQQj8zcAiME4Q7TocB2yMDbzuyOEyHSQKVQLNHdMztcOdtWiXwBTH2d+RU
 M2/wKUkbZe4IgviaGIBjfc+kI/zs7Ifkn4uz4nyk+NZTQ61fVsrTc9UbC15tJHnZbn3Z
 ki+pakKBEjJ+S1Qrz2DAlgO4NktbwqEywK8y9FY9NlIQDEBr1mAYR9IP4h8gUSZK4M7r
 Bl7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374276; x=1797979076;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rlUcDrmQMyGzh6R3xI/cO7zNfdA02Sj8pp2+6rZMNmc=;
 b=KjOPCXba3e3GnDqtNXIRwfBfEcEGGbzXCKViFfPeoBBupwwXzWfLr0YAduQ/aVvFar
 KhozO+xKsKFXLtOPBRoIcF0s4Uby7z1B0Y+mOEG5uilBm/romYoL7pIHLUDbA1MCBWAW
 +Bzkr2r1UbypCLz2IZHUHP5tm219KhxcxLHRTr4Nh8Ij2j4WBtEGoZQZUTcj3azUkYgf
 HJ82u1A4jkPLoUOaQ3nyDGKAe3wBl6rypJr8rvhRsEi3XMknYBUMoyjgRHv32iG9HSdM
 nEGaOG973V6yAQ6acKhPjnOcFWwjxShhYzld4lnuCyym2KLyqWTDdU9BkldTXA0cH7j9
 VB+g==
X-Gm-Message-State: AB4q+uFIb+bLvYqPClEdcn+PG6lsuaoQ/bIomzYqCohYyJwZa8sZbGbi
 F6MdJHPv0u2ZPFtWn9S53X7bkWvaIUlXxUDuG3Zy/tTVce+lhVjZaXGSkk1QAt90cJGdIcD4C5C
 nU26TOlZ9ebnt/J+q+jVVCbUJ3Sqr4VVfQU1NRKZwNWaD5z1//rXaSizC2XqbxAj4IWM2cGhM5Z
 5tmDE=
X-Gm-Gg: AZFdTZeOElXYwOEWKgJa0JUBWzVVkK6nD7SvCjv0cCrzGkT+MhWpO1HF9d0pnYNeUZ1
 hFkRobcPbduhhoK5wWETKn0/M5hxUSHBKU4m8amxvG9Rfx1WjHPx9sJzVU7KrV9sAwtCrC7ZlwN
 edxM+evUB/JGpEqY6e6Zai36o7GX682YncV33Weq+Fj3dpF9QTUz5JPEQSXUJhvDT2nh8Pgs3h4
 sFlhaPOda2B8R+ihJZYgw4tqnmFOD5r8xjzYG1lU0ICgjHl7b/3lUvyJs7olIK5PWr9HOcG40xL
 PnLRW1f53fbCg7IB0Qgsk1NyPEV2MnMHGBM0fRXKQuv+HAc+zPt/uSvws0LWtM8rGVeS+YzpUTl
 WpAQNyTN3Fw9Cp2lLkFRs2L3R4AcTR2igl/bJZ/L1riuHbet93w/nifw8jJKTMg3uAScTt/n3W3
 wqGZBxbaFK3IYFshGLnfUWuac238TdUrzyX+Sc/tHs1NNtcJ24WP3463klT3KlZA==
X-Received: by 2002:a05:6a00:4215:b0:8df:c787:506 with SMTP id
 d2e1a72fcca58-8f0a3705e3fmr204818b3a.32.1797374276098; 
 Tue, 15 Dec 2026 14:37:56 -0800 (PST)
X-Received: by 2002:a05:6a00:4215:b0:8df:c787:506 with SMTP id
 d2e1a72fcca58-8f0a3705e3fmr204799b3a.32.1797374275581; 
 Tue, 15 Dec 2026 14:37:55 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a0b9a42sm3105083b3a.34.2026.12.15.14.37.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 14:37:55 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 3/7] drm/msm/gem: Split sync_file alloc/init
Date: Tue, 15 Dec 2026 14:37:34 -0800
Message-ID: <20261215223743.233144-4-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXyqzDD9pgFNei
 XtdNOx9oNSBcQ/j6LfN3d5+wMNNJuzanE70PUz+IAk2/E3V8rVkJZSspDCdq4ZNMfT40nT0XTLf
 Yx9UoDE86IzjLJ7PN/sLGMgREPOYkg4=
X-Proofpoint-GUID: efzUQAFMHwrN2Fax53dit95ZzarBigXX
X-Proofpoint-ORIG-GUID: efzUQAFMHwrN2Fax53dit95ZzarBigXX
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21c144 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=j0mKlIp9UV_0UZumASYA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX+tE1j+1IUfaG
 fAMWBPK4m1A0j3w00tmYjXOFEiR7obNs5nNTiKNTCFgir/Qkl9w7704jRr6+39kgYXUF6lLjQ7V
 V5mMNLLi3+PQJAX/Uq+RBHM/6wdS/lc1LLw4WQNmX5Bz/f+DUrcRaINt3fp9sC9qwCikLn0U2bi
 2YhI2thgBzBlVJ39kQF1clWmCOQfQg5xbeXPSyNC56VIQKRQmqM82qeelKWTaIpKvbJiBYgfCAj
 z1Sk/2Sh39CU71QBJsxgxw5zqlWV0XP4QywLeQJaxwNaILPnCNuI2Iqr72JwYPaTqUI8quyq8/G
 RK4SA4CTQTBTgYGuEnYl1/d9dMD9PKx+IdK0vZoCqR7HxlzC4mWfIfo3Agzhcb9jkry80RIkSCE
 ROfg9fYqRPTF0dDuaAvPrII5aPBiy6W12pDVOrevnxvuh7Sl/VQK6+XFs6LH2oGi1WBuQQaL6qA
 28xNB727nLfyCl0K/vA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090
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

Use the newly exposed/added sync_file_alloc()/_init() to move the
allocation ahead of arming the job fence.  This removes the remaining
point of failure after drm_sched_job_arm().

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 69e362b8231b..289c6f34d45a 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1493,6 +1493,11 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 			ret = out_fence_fd;
 			goto out_post_unlock;
 		}
+		sync_file = sync_file_alloc();
+		if (!sync_file) {
+			ret = -ENOMEM;
+			goto out_post_unlock;
+		}
 	}
 
 	job = vm_bind_job_create(dev, file, vm, queue, args->nr_ops);
@@ -1570,17 +1575,11 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 
 	job->fence = dma_fence_get(&job->base.s_fence->finished);
 
-	if (args->flags & MSM_VM_BIND_FENCE_FD_OUT) {
-		sync_file = sync_file_create(job->fence);
-		if (!sync_file)
-			ret = -ENOMEM;
-	}
-
-	if (ret)
-		goto out;
-
 	vm_bind_job_attach_fences(job);
 
+	if (sync_file)
+		sync_file_init(sync_file, job->fence);
+
 	/*
 	 * The job can be free'd (and fence unref'd) at any point after
 	 * drm_sched_entity_push_job(), so we need to hold our own ref
-- 
2.56.1

