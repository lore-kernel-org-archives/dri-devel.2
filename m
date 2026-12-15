Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1369F606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZcmK1yE+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eOyFaUUM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78AE711237B;
	Tue, 15 Dec 2026 22:38:20 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96C4C112390
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:38:00 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGPHU3683727
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:38:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=gijrLjBheCA
 UbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=; b=ZcmK1yE+9byGM7eRyeAolf3dlcF
 8dL4Yl0EvXb8q58D63kcFvLat8ujIQVG5/wBSm8x9tRODbghsPF7V1FUqN06qdkE
 wOFYM2WfrXp+mfyCcXU8GrEkgLkYmmgM2HPdeRB8jDpRPtVTdYJeUGPwJcYIh8RO
 as7HHgtv432RRHKq2/IRDQOt3ITQQGCY7+qD8t0HmyfsZrAh1N3e6vQ7P0tcYmpU
 nQVeSjJ/5dfUQBX20Ly1w2HiYA7nzbTTbKOJKMGWf1UPtDHXt0cF6ZycVErm3r8Q
 di9239VpXZkSz9AvsBMlnb0VbiQZnhwaP/uat5jV0K8ky1NoqVjM6ttXaLg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp58kwt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:37:59 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f03a137f6aso14197445ad.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374279; x=1797979079;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gijrLjBheCAUbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=;
 b=eOyFaUUMALAEAnRVak4dLKmfkGVPimKHdBdBQdWeuH2IaPcbneRAugE+bqs3395qGv
 LJ3ld9vmWie9w5xjMxoXV/9sUESqNBMdvdQ6VmDcGRMqZPGNdUrec420VdkWNOaqnEu1
 UvKj+PhOBlL/Rr3LRrGIOcN6PTBZaaafMPgoJZWX339hIaXd3M1j6UQ91YY/MVmgf/Tm
 VzmqRiR16WYXYpxa53XB/uXuw33vRWQKJWxmB58oj5GNFM+Glu8nKwOQ5UsbeWDrSnjH
 F1G3NhXwfGZ9GhEk4YMILiEzjh94S3CuS/vRD0iqB9gEDcU9rwBf+b95jtBvZxC3ILCP
 Um5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374279; x=1797979079;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gijrLjBheCAUbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=;
 b=g3PtFmS6M/DZX5/cg8deuopFfz/s1pUIgq2E21jsydL1TOUnooPNO7HXTNhQddibAa
 P7C8Un1uUKzKbhPjqtPBoidEcnErS8TQlk5h4FjZtTFvY/QumipnQ3Ha0i/LqkQiRZoJ
 ylipezR+JZ0ZzyIhuVruwomXcIib6cfA08koLiIubea3zH0g5Ko5xfZZJxIkPElu3wMq
 EOELu9pAzfdwQ+ck/ek98+kQoYogbIAYMtAIhW78xJyZrljNaylH75Gn2derSYkbgujM
 GpH/z3gdzrxl5Gub2bsW9P56irrHC1Oahrj8qoDCJDUeMdYwRr61l9D9OiqAuQ0E+SxM
 s1DA==
X-Gm-Message-State: AB4q+uFcvSdP9Jjw1OchJpjzCKV8+eIPQXEFV6Ijvou9bAHTlrHXH4JZ
 uV1hYHAiVSvCCZvRTvZbgGUQOEKziAl3LEiYBlwmhfk1bhUhmM3s0LVOEFsQ5Y8x0Y70IXuOqXV
 VKgP1/kUECNpF2NFldm0QGmAqrROdCneV6HzfeImuqUFcWcARkPH7GVVk23MFkpasNf3/nTW81c
 lPt+4=
X-Gm-Gg: AZFdTZd8PxKQBRZ5IbNzEckVVy7oRVaqKJhWDTGnJFRNjlcomwFRXkIlITWCDwviXHo
 4hLFEgjCUW+A3ao4o51jdMR4k1YsP9Kp1uI+cGIcoakZ8DcQu8/Bp7x4KlMpmRQdeZ+ul8ZA+KF
 DKN0Kdqj8xYS8wKMBwT10I3iBHbX0k4WJlJxaHf9H/atFBoqIJwjUKVCjnHyhQ8A1llnt4237NG
 GAK+nrlQiczeTSePBVeYpzhuGpmxPqcmNbpDEWHgCDt7BgTUXIeI8M6GMC0Kt4sdKEffwvxQK+K
 gesuT4VEAY1ZpEwcRFJEtPfC2V+CLiYagwdY+yLnUNhbze/zlKswZJwSdDe6ao0bxaWZAK3G+HM
 F3RxMB287ZLaHd5UoTDyfGOxlQ4vhEeT9UDQUofKPhEeblZ6DnkjK2/wby9SgClfj/yi4866WW2
 SKM6wm9cizhXzd/4DdDTij8WpllYMldhTUO7n1bY7B99q8mg2Qa/YVdYohIL0XNA==
X-Received: by 2002:a17:902:c410:b0:2f1:73d2:801 with SMTP id
 d9443c01a7336-2f5212b083emr3699045ad.29.1797374279345; 
 Tue, 15 Dec 2026 14:37:59 -0800 (PST)
X-Received: by 2002:a17:902:c410:b0:2f1:73d2:801 with SMTP id
 d9443c01a7336-2f5212b083emr3698825ad.29.1797374278888; 
 Tue, 15 Dec 2026 14:37:58 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5095e38bfsm29670505ad.7.2026.12.15.14.37.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 14:37:58 -0800 (PST)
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
Subject: [PATCH 5/7] drm/msm/gem: Fix leaked obj in error path cleanup
Date: Tue, 15 Dec 2026 14:37:36 -0800
Message-ID: <20261215223743.233144-6-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX/yDaaTLZlfaM
 n6C/+UJtEDGXO6eWGr6V/k25/zfzp5kiCJ3ngsqXeffqijoLGd5J7OvtP8F7IRJtJcO+0JQ0VOZ
 vECF7XV8pEUukXUR6m2Yg99uRXnOluQ=
X-Proofpoint-GUID: ruvVdeCdC-3WKD9eD9MLLN3FxbgpQcDp
X-Proofpoint-ORIG-GUID: ruvVdeCdC-3WKD9eD9MLLN3FxbgpQcDp
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21c148 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=7sR3_NN6DYzHs1Jt7EUA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX3eJtPWUrwN0H
 ZpWvDioUr79b/G1VoC0t2oGGecNUxagRh0sSpqp3pPwlT7LAQWhYVNIUK/MZLKOT9on6zsmR6Ww
 5GzcQgzFoTgQ4FtctGyV+EkeXqrK23bTh08cSmnjBXySFrK5t51ltE42yJaOLyCYoeXCbfWfMcj
 tMva+aSNWBj8SQJJUNpvWzhXw2DTfGEAIP3oWTehNHlXUA4k9v7RlBHk4DM/5CKESWTRcxOLsHP
 LeXcuvcVobJvBjIEGgkfFi119s8fHMLe8qHvPFmVFDJHD+efDRGKNUSctNJ+wg4JlV8LxBzBqb5
 4UqkPjQTOw4wOakg8qVAMQjuKpKCwnfCZV9QH7fAhKbRHYkUFtNxvw+Yhwlf5h/Wt1qfiDD9HRd
 u7SDKFMoeKTLpW9cNNKGSVDhi6UQ9SGubG4HsupRki4CTd+VSTCdcREcPq3yGZHEXnwLlehQBw5
 nCSIdJxEq2VZvOAh9Dw==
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

In case the job ops are freed in an error path, rather than in
msm_vma_job_run(), we missed dropping the obj ref taken in
vm_op_enqueue().

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 7f937b37635e..585556442577 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -487,6 +487,14 @@ vm_op_enqueue(struct op_arg *arg, struct msm_vm_op _op)
 	return 0;
 }
 
+static void
+vm_op_free(struct msm_vm_op *op)
+{
+	drm_gem_object_put(op->obj);
+	list_del(&op->node);
+	kfree(op);
+}
+
 static struct drm_gpuva *
 vma_from_op(struct op_arg *arg, struct drm_gpuva_op_map *op)
 {
@@ -733,9 +741,7 @@ msm_vma_job_run(struct drm_sched_job *_job)
 			vm_unmap_op(vm, &op->unmap);
 			break;
 		}
-		drm_gem_object_put(op->obj);
-		list_del(&op->node);
-		kfree(op);
+		vm_op_free(op);
 	}
 
 	vm->mmu->prealloc = NULL;
@@ -778,12 +784,24 @@ msm_vma_job_free(struct drm_sched_job *_job)
 
 	dma_fence_put(job->fence);
 
+	/*
+	 * If we've already created vm_ops, the state of the VM has already
+	 * changed.  We'll handle any pending UNMAPS directly, but the state
+	 * of the VM is now out of sync with userspace's wishes:
+	 */
+	if (!list_empty(&job->vm_ops))
+		msm_gem_vm_unusable(job->vm);
+
 	/* In error paths, we could have unexecuted ops: */
 	while (!list_empty(&job->vm_ops)) {
 		struct msm_vm_op *op =
 			list_first_entry(&job->vm_ops, struct msm_vm_op, node);
-		list_del(&op->node);
-		kfree(op);
+		/* Handle unmaps synchronously before dropping obj ref: */
+		if (op->op == MSM_VM_OP_UNMAP) {
+			guard(mutex)(&vm->mmu_lock);
+			vm_unmap_op(vm, &op->unmap);
+		}
+		vm_op_free(op);
 	}
 
 	wake_up(&vm->prealloc_throttle.wait);
-- 
2.56.1

