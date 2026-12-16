Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E28606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QL/kn9gl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BHsE5mRE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C05510EA84;
	Wed, 16 Dec 2026 23:19:32 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8BB4D10EF5A
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:18 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6a7O854774
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=gijrLjBheCA
 UbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=; b=QL/kn9glWg877WG171w6ntKURQH
 ky+n1A0l0LocrZUtkTDBuY7oINN5n7c+QLAkug7flAIYBNCFPsaxOvNx1Go1Ulyx
 OVLIBfN/X0KhpGsZzUDOBC5G7xWfY9qpdzbZEduWYBf8Dn5B0sG73oNPFyvupXjl
 yifmqCsDfDLQX2reLOK0zvvU3v5yOtsjoQimh17UrdX5EyqgRHsQ2nPfxkC6mo0b
 urf2oW4yN3onOuYBZj9J+TjbAsDXl+EgXKfB+VyNABU1kGU9h9fcCeDlp8OxvuNo
 EFe23Uh21YrmklBqqfWrX/k8eG277HlNRQrn+5pkSkGnoS65Lv1m+1yF9+w==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxhehr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:18 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8e0558afebeso135560b3a.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797463157; x=1798067957;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gijrLjBheCAUbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=;
 b=BHsE5mRE8FABCUrPXqJ4vq3EJalsRjiEZUo2+FNe7iy3JW0P5j7AqTxi66xhTD719y
 b6tiyzpvYcG/gcPqyA1Fm7WJPP2rKGUOcO0OP7qkkU3ZTAp3wnEh3klN2lZ8kHElfxGC
 nkyHLmZpB8bkSzLTiv8NaoAK1OGoINdX+OAOlRwOgsCOMnGp52gSK6Q+P92R7ejcoxgI
 4y4qRKOAv6+0SlEasLDclPj1A9RSi9a+LIc/DFjFo6Nb2gE4gmpWbvpgIdNIZa0KvNpr
 o9gGn2jcZjsHxPL6oG309U1swLdJNEdzfhvz4XYDOpb9FteAlP0MRgmLvSh20rmvL5hE
 +htw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463157; x=1798067957;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gijrLjBheCAUbYcMmDzs8djsNcMMzU/aFBekaQrrnnI=;
 b=QBJQ8SoiSVd4J3Uiz/wuaFFYqG5wl+2+ULI8WmVushzXZQZ/sTBCc+8q4RlQM9UDed
 U2QsLSRXZFQXh8XM7vaMjXgpA7PgC0xBewktCxiAuW5NAmmIdJOl3hP3yVjsrPeBNfqJ
 8+UjJTlGqA5ozMlB7u7P4aFrYfteCZ7n1KPUG9ljmcoOhnF+XWzufPsBHNO2rypRNnaB
 +1P9MlApEHOxdYl9S/2RI8eY9/oYXD1SvnpOrh8oXdflTAgr0k90VGe3bn2uaudBSLDJ
 pTjUIHWfbms8XQioo57eAuSEmm5jSoMtVJQbscgP+b6/F14/fBfjs3W12eAAKUBeyATk
 5LXg==
X-Gm-Message-State: AB4q+uEs79GNBQFqHSpzqMnfi9k/qYz5UFgPn7qpIEO4cH/UPVgnDGR9
 ym8Tjz8KG4FkCZ3u5X0M14HWiYFLcCqVr1/hAc0tedQfpzHwClBfwEWOWVAQrtZosEsxlYGRnwL
 IeumOSrfTykITaNr0RwNq+txBHHFZ7ta3UWAAYlUL0PYDpkaSyLUsYgi7w9tBdH3FRELoNH7gJE
 ti7aU=
X-Gm-Gg: AZFdTZcn2tmecvq/8j28nkusY8BhjVseILYWtUEz/Okn3kpcwv4JUS3A9GhnkBtSfJR
 WsLm2S+Otv8C5Jga/8jxOquck1Hj0xvdj/bTxyhTLjGBmPjFPquKQeYmqHaKLSrCJFJfUjD/Ykq
 sYpk7kXr/1pF2BXTOFiB1ALdrrbdKwV/Ge85j1uskEEJupg7rZHzZJW8QAGile1LccCTziqGd1C
 SYSUxskoOE2Ic0/Imfkbnu9ez7epSzp3I7V6d+aE06hoIxr2ugd1AxN4EflPXZ+ZTHJ14oJ7Lic
 gzW+dgkI0z/O7Doq7q5R6dkNEBtZ6DU7ebrEZfzUcMFFUKr+zuxaDClXaVDrJkGKt9HZNDkDh58
 4DLRm3VjAoxIbUFbzlQUC0ikShg1ELhuuMIg8Q3lD8xueZsamcz+npRCmaL8Jnu6TAwRjUDOIkF
 YQHMM/md6ah2AxPWMCnzef/K7qhmozgn99tpzD9xtx1wAhhGyQnpb+O1cMggwg/Z5qMMAlinse
X-Received: by 2002:a05:6a00:438a:b0:8c9:1024:457b with SMTP id
 d2e1a72fcca58-8f0a3902500mr3581111b3a.57.1797463157437; 
 Wed, 16 Dec 2026 15:19:17 -0800 (PST)
X-Received: by 2002:a05:6a00:438a:b0:8c9:1024:457b with SMTP id
 d2e1a72fcca58-8f0a3902500mr3581084b3a.57.1797463156987; 
 Wed, 16 Dec 2026 15:19:16 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef799f8337sm6467396b3a.21.2026.12.16.15.19.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:19:16 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 Jiwoo Kim <arpe1618@gmail.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 5/7] drm/msm/gem: Fix leaked obj in error path cleanup
Date: Wed, 16 Dec 2026 15:18:50 -0800
Message-ID: <20261216231856.42175-6-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
References: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: uCILbgINh6AiCLHidYvbuRzQpI8A44mR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX2rbN4P3wYC/o
 hnMMmgXZhokgIrT0y5giXUhBdQJpxdnbl8OTdmMust5YmDMXODdXI0A+Zz7t503RgdtEWKmWPKh
 dFRVzNoSQhOAAlWQJXcmqe+WDa5vA2M=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b231c76 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=7sR3_NN6DYzHs1Jt7EUA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX/lh+to5M4wff
 tOyErhv6dCkfSojq1J9vL3TDCc6rDdvZFxdZwWhw+Pbzkj0Hxdc3nBZ8a3jHnz7PYww4njP1i8y
 0OKN1x2qnW0Hs6zfDQN1BYEbKm8P4O/YxYZ6SdkbyQRdTmE1XHgIXZBRoi/5VvTidfXkXMVhUKX
 mgtWCDZ6aCf4zdwvIFefp1nKi+rdZW+ZftT3pJbJh7vCOIXO3ybzNR2EWRwtVSIFXjvoH5sq/9y
 mZNk+EOfnLux9A5wwqvpWN5mjjGmQAcNln0je7UtyHA+HiQfNVI/asyuZEhzgEB/Pr9RdQ3znGj
 qNVzmviqltPAO4X2b9/YEt2mStYBRZMXiX8Yd4XvzUK2S/5suRTMbZ7EKEZyZ44BpwQQwIOm0Fs
 bxIQbWMhYuEB2PMNU/0ig333SgC//wxYG7U6cJjPjJGAbt7mQ3qEaxyy7aoIHbUshLCPek922Uo
 pr4lPSBDUYUQ7EeiP2w==
X-Proofpoint-ORIG-GUID: uCILbgINh6AiCLHidYvbuRzQpI8A44mR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092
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

