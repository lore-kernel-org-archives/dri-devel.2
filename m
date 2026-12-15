Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FB8606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UqCGuT1f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VGS5OC+S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CE1E11235F;
	Tue, 15 Dec 2026 22:38:15 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E670011237E
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:38:03 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGQh83683890
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:38:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=qkngkjGlLC+
 widqW2Ke5U/t+GmBbzjFZZ5I1f7XoNRY=; b=UqCGuT1fJlV1mgorq8otUGl5XLI
 ljYs8uU4mghRg1TXT+Br2aCPHdBngjUtPyWiYGVHmKPjeeepIPRUmzbEHwMsgleg
 J3dt8mxSV2QIKqhS45mmm5Terq4L9vByLr1ClbPafvl/oLnurNADztdEH3Y1/DeI
 U1qUdC4PlJwliOHAQqUr2AIrk2K5xDbA7xF2kB37NLOLRoflPCY/n/soSuiq5bxQ
 0QzsSKsR3FV7z/ZZw2bLeHF7ikzCmYj1HR+BKlrsiRIpk0ugPLsJtVzd8SUd2YLn
 vJaz5w9LYT679hjdtHZeJq2RqMcB0GqCxS/wAb22nHXEE8zhTWBptv2RxIQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp58kx7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:38:03 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f053f9631cso18322945ad.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374282; x=1797979082;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qkngkjGlLC+widqW2Ke5U/t+GmBbzjFZZ5I1f7XoNRY=;
 b=VGS5OC+SlPCGCDxgvxoW1YevdKvwVnsc1BKGG5KGnPkWM1PbNJF8pB0ql61QWLKg7Y
 zVGCeg+u5POTSz5gAwJdMT/r2OpPWf6JKm3hWCrd9HvepEtmgy5xc23+i9PNM/Bk4U50
 E0VWxROcVos5SISGBl2QGxCxvb8yY9Ki71laeT/qUY0HMVskr5BeD3+f5FjoTCiMvVs8
 n0k6ngmhHCeseVhz0993yKkdY3DeQHiTI5Ch1L1RwWTn70iTcmOISZI97914uvWU0slq
 a3CX75A4xzi65auVzif/G293tDY2IX1OUoy2LF8pwFYuZ8Gw3pmfQeYl0H+iCQdZsjjV
 faWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374282; x=1797979082;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qkngkjGlLC+widqW2Ke5U/t+GmBbzjFZZ5I1f7XoNRY=;
 b=AHTla8CKHF9n3av0yMWQfssTbr4FffPpyl2AlMwkNxy3mgr6nIOsKhxiBVdYHMSUOf
 6b2r4U+3+60IWVPD7W+RuDlN8aCAdZDXUCrPirg0z5IDzYb5EJVoB0SrKXIMoUgN6s3/
 2Hb0M1UM3v+rN4XrKXZ7stKs4N99we4yktnm9Ie2kDymarGyBoiVhAR7X0V0uwXswd3K
 41kAAEprWhUusRrYqL9ekUUS7fi9qyuJ0HQqA0ppHSBfwf4EGHQuogcNYhvDlH7Uag59
 zMkvEXuZLwffhAgJjoTjY+/hMymloQTqRdw3Li7ce8r+KCMfgqGLpbmjiiqVZM6B03FI
 31wA==
X-Gm-Message-State: AB4q+uHLB1WIFr5bx/x3h2wPjg52P+QjqWvwW3+riw6Ha2CGVb70BGvx
 Jg1ITwSey4uOf4VkGhqfpV+3zQN+FI5/aJGPS1CfF4sXmdaQhjdLywhQ6pUxzuypNhGW4b83sSD
 Tv2YJlKX++3Ggjp/oER0oQUzdngtPGwWDicXJE/JzHaaJsdqH+GUN4Vzb9BG1DYhyE/VwgRLKvM
 utwu0=
X-Gm-Gg: AZFdTZd8+s7kiZPyoxhs0Z8E5RCaHQ7GsXm/0feMcVn2h7kpSyv+731S7Vtp8no54mv
 zVKXs/7tWw0GZnvTmamkVYlmekVy/JMGuHyxRQwI3+sXM7S+/RP7/6+xbFDcZmwjHMK5yMUmqBP
 9ZYpTFutqO6G5pe4sEUaOm0e2rdHr/aJrzMQs5ZyDdeTUGxxZKQAfumdPYSAYI6QBnW64RZhq4Y
 J07Dd7bc6fNfFzl+9hXwyoRKUgwz4geYf9KK9A1wDqb/30C2nrGq5O4EcepH0cFdxvbZTmcdKWE
 lkLEj/yg5KM1H9R1lfGRTgNSzBbtSL7nUXBZXhzVaFK1hy65g8ivTOrH+5Lo7HrNiTTervZfrhx
 6LQLT6NsulqlXWch00KJDjJ/EwwL78jyM6lIpC8QXDVBPPZwVV+5ZnisU8WGGPo+f6M0KG0yoUT
 c2PFbZTYq2Ug36iiZmkIcmtkV03mYPBAGMV7uLbuBxZWzjrKBxU80JxVuXGnJ+tg==
X-Received: by 2002:a17:902:ffcb:b0:2ed:3ca1:848d with SMTP id
 d9443c01a7336-2f521278f0amr3340605ad.25.1797374282464; 
 Tue, 15 Dec 2026 14:38:02 -0800 (PST)
X-Received: by 2002:a17:902:ffcb:b0:2ed:3ca1:848d with SMTP id
 d9443c01a7336-2f521278f0amr3340405ad.25.1797374281888; 
 Tue, 15 Dec 2026 14:38:01 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509a28e5bsm29399535ad.15.2026.12.15.14.38.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 14:38:01 -0800 (PST)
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
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 linux-kernel@vger.kernel.org (open list),
 linux-media@vger.kernel.org (open list:DMA BUFFER SHARING
 FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b), 
 linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING
 FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH 7/7] drm/msm/gem: Add VMA map_fence
Date: Tue, 15 Dec 2026 14:37:38 -0800
Message-ID: <20261215223743.233144-8-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX3NveaqQjyitC
 Z+z1GZDee99GtmzUAxsAvywJMqS3u7jmH/zEuBTvgACUol/kp6IwsUOtUiGOmnP7o/9VCpab49a
 E1ufowDLBR7x2XSr+d6A6OFuzSZokyY=
X-Proofpoint-GUID: zdQ4AVwBZLiRaTeRlgqkhyQBhiZ8UTQf
X-Proofpoint-ORIG-GUID: zdQ4AVwBZLiRaTeRlgqkhyQBhiZ8UTQf
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21c14b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=LWG0dx5XpHXsQSBOVywA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX8ZleVtRErLlN
 FWipO1W8wimMbQIprDd/94ijCNcjmW6lP6l8ngkiqCsf9YH365eQt0bBo1989XU3vUl3mCPgqSt
 fHr/tI1NJyxXxE5/pWYyql4c/AZA/gbkUqFVJRUM02o1ahmVQzkvvPCT5Yy+fz1DxeDUmS+Gv1E
 l3cOidM4zTMm6Ixp+pjVzglE50McgpGHTtB0VmK7EPcHPIGRTbCWfB6GIW0jVVUJPo10bHNk/Sf
 JkxT2D/z3C16rqq53X9NJR2SYxX2jz0uZm8BFTlYUt6jtQ6wQrE8A9m6wgY58gvz/HTll77307j
 hD2J1XrPTqJqLP0pzE/ZH5Vglzi2OFn6HQCZrty/7+4CybDujykfPj02eJEROa+aBj1RaWt/pd1
 VpFJxx6RZ0N/UYM7NPGTYivMnEvQVX6aQV3OtZq+vQ/QJpnFCzeDC3brjKa1wTOBxLM20HVWI+V
 6uJYwKOAEgLi8lUDtSw==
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

Use the existing job fence to detect if an unmap on a different queue
races ahead of a map job.  This way, any failed unmap is legitimately
a kernel bug.

Reported-by: Jiwoo Kim <arpe1618@gmail.com>
Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_gem.h     | 46 +++++++++++++++++++---
 drivers/gpu/drm/msm/msm_gem_vma.c | 64 +++++++++++++++++++++++++++++--
 2 files changed, 100 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.h b/drivers/gpu/drm/msm/msm_gem.h
index 3825e8f07a14..3865953117f8 100644
--- a/drivers/gpu/drm/msm/msm_gem.h
+++ b/drivers/gpu/drm/msm/msm_gem.h
@@ -176,12 +176,46 @@ struct msm_gem_vma {
 	/** @base: inherit from drm_gpuva */
 	struct drm_gpuva base;
 
-	/**
-	 * @node: mm node for VA allocation
-	 *
-	 * Only used by kernel managed VMs
-	 */
-	struct drm_mm_node node;
+	union {
+		struct {
+			/**
+			 * @vm_bind_link: temporary link for newly created VMAs
+			 *
+			 * Link for newly created VMAs in a VM_BIND which need to
+			 * have their map_fence populated.  New VMAs are created
+			 * before drm_sched_job_arm(), which is when the map_fence
+			 * becomes available.  Note that a VMA can be created and
+			 * deleted in the same VM_BIND ioctl, in which case the
+			 * VMA removes itself from the list.  In this case, no
+			 * map_fence is needed, as no other ioctl sees the VMA,
+			 * so this is fine.
+			 *
+			 * Only used by userspace managed VMs (!vm->managed).
+			 *
+			 * Protected by the VM's drm_gpuvm_resv_obj() lock.
+			 */
+			struct list_head vm_bind_link;
+
+			/**
+			 * @map_fence: Fence signaled when async map completes
+			 *
+			 * If not NULL, the fence indicates the status of an async map
+			 * job.
+			 *
+			 * Only used by userspace managed VMs (!vm->managed).
+			 *
+			 * Protected by the VM's drm_gpuvm_resv_obj() lock.
+			 */
+			struct dma_fence *map_fence;
+		};
+
+		/**
+		 * @node: mm node for VA allocation
+		 *
+		 * Only used by kernel managed VMs (vm->managed).
+		 */
+		struct drm_mm_node node;
+	};
 
 	/** @mapped: Is this VMA mapped? */
 	bool mapped;
diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 563eb36735ba..46137a677322 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -57,6 +57,9 @@ struct msm_vm_unmap_op {
 	/** @reason: The reason for the unmap */
 	const char *reason;
 
+	/** @map_fence: Should be signaled before unmap runs */
+	struct dma_fence *map_fence;
+
 	/**
 	 * @queue_id: The id of the submitqueue the operation is performed
 	 * on, or zero for (in particular) UNMAP ops triggered outside of
@@ -119,6 +122,8 @@ struct msm_vm_bind_job {
 	struct msm_mmu_prealloc prealloc;
 	/** @vm_ops: a list of struct msm_vm_op */
 	struct list_head vm_ops;
+	/** @vma_list: a list of newly created VMAs */
+	struct list_head vma_list;
 	/** @bos_pinned: are the GEM objects being bound pinned? */
 	bool bos_pinned;
 	/** @nr_ops: the number of userspace requested ops */
@@ -360,8 +365,13 @@ void msm_gem_vma_close(struct drm_gpuva *vma)
 	if (vma->gem.obj)
 		msm_gem_assert_locked(vma->gem.obj);
 
-	if (vma->va.addr && vm->managed)
-		drm_mm_remove_node(&msm_vma->node);
+	if (vm->managed) {
+		if (vma->va.addr)
+			drm_mm_remove_node(&msm_vma->node);
+	} else {
+		list_del(&msm_vma->vm_bind_link);
+		dma_fence_put(msm_vma->map_fence);
+	}
 
 	drm_gpuva_remove(vma);
 	drm_gpuva_unlink(vma);
@@ -403,6 +413,8 @@ msm_gem_vma_new(struct drm_gpuvm *gpuvm, struct drm_gem_object *obj,
 
 		range_start = vma->node.start;
 		range_end   = range_start + obj->size;
+	} else {
+		INIT_LIST_HEAD(&vma->vm_bind_link);
 	}
 
 	if (obj)
@@ -484,6 +496,10 @@ vm_op_enqueue(struct op_arg *arg, struct msm_vm_op _op)
 		return -ENOMEM;
 
 	*op = _op;
+
+	if (op->op == MSM_VM_OP_UNMAP)
+		dma_fence_get(op->unmap.map_fence);
+
 	list_add_tail(&op->node, &arg->job->vm_ops);
 
 	if (op->obj)
@@ -495,6 +511,8 @@ vm_op_enqueue(struct op_arg *arg, struct msm_vm_op _op)
 static void
 vm_op_free(struct msm_vm_op *op)
 {
+	if (op->op == MSM_VM_OP_UNMAP)
+		dma_fence_put(op->unmap.map_fence);
 	drm_gem_object_put(op->obj);
 	list_del(&op->node);
 	kfree(op);
@@ -503,8 +521,12 @@ vm_op_free(struct msm_vm_op *op)
 static struct drm_gpuva *
 vma_from_op(struct op_arg *arg, struct drm_gpuva_op_map *op)
 {
-	return msm_gem_vma_new(arg->job->vm, op->gem.obj, op->gem.offset,
-			       op->va.addr, op->va.addr + op->va.range);
+	struct drm_gpuva *vma =
+		msm_gem_vma_new(arg->job->vm, op->gem.obj, op->gem.offset,
+				op->va.addr, op->va.addr + op->va.range);
+	if (!IS_ERR(vma))
+		list_add_tail(&to_msm_vma(vma)->vm_bind_link, &arg->job->vma_list);
+	return vma;
 }
 
 static int
@@ -573,6 +595,9 @@ msm_gem_vm_sm_step_remap(struct drm_gpuva_op *op, void *arg)
 	vm_dbg("orig_vma: %p:%p:%p: %016llx %016llx", vm, orig_vma,
 	       orig_vma->gem.obj, orig_vma->va.addr, orig_vma->va.range);
 
+	struct dma_fence *map_fence __free(dma_fence) =
+		dma_fence_get(to_msm_vma(orig_vma)->map_fence);
+
 	if (mapped) {
 		uint64_t unmap_start, unmap_range;
 
@@ -583,6 +608,7 @@ msm_gem_vm_sm_step_remap(struct drm_gpuva_op *op, void *arg)
 			.unmap = {
 				.iova = unmap_start,
 				.range = unmap_range,
+				.map_fence = map_fence,
 				.queue_id = job->queue->id,
 			},
 			.obj = orig_vma->gem.obj,
@@ -623,6 +649,7 @@ msm_gem_vm_sm_step_remap(struct drm_gpuva_op *op, void *arg)
 
 		vm_dbg("prev_vma: %p:%p: %016llx %016llx", vm, prev_vma, prev_vma->va.addr, prev_vma->va.range);
 		to_msm_vma(prev_vma)->mapped = mapped;
+		to_msm_vma(prev_vma)->map_fence = dma_fence_get(map_fence);
 		prev_vma->flags = flags;
 	}
 
@@ -633,6 +660,7 @@ msm_gem_vm_sm_step_remap(struct drm_gpuva_op *op, void *arg)
 
 		vm_dbg("next_vma: %p:%p: %016llx %016llx", vm, next_vma, next_vma->va.addr, next_vma->va.range);
 		to_msm_vma(next_vma)->mapped = mapped;
+		to_msm_vma(next_vma)->map_fence = dma_fence_get(map_fence);
 		next_vma->flags = flags;
 	}
 
@@ -690,6 +718,7 @@ msm_gem_vm_sm_step_unmap(struct drm_gpuva_op *op, void *_arg)
 		.unmap = {
 			.iova = vma->va.addr,
 			.range = vma->va.range,
+			.map_fence = msm_vma->map_fence,
 			.queue_id = job->queue->id,
 		},
 		.obj = vma->gem.obj,
@@ -745,6 +774,9 @@ msm_vma_job_run(struct drm_sched_job *_job)
 				ret = vm_map_op(vm, &op->map);
 			break;
 		case MSM_VM_OP_UNMAP:
+			if (op->unmap.map_fence && !ret &&
+			    !dma_fence_is_signaled(op->unmap.map_fence))
+				ret = UERR(EINVAL, dev, "out of order unmap!");
 			vm_unmap_op(vm, &op->unmap);
 			break;
 		}
@@ -812,6 +844,17 @@ msm_vma_job_free(struct drm_sched_job *_job)
 		vm_op_free(op);
 	}
 
+	dma_resv_lock(drm_gpuvm_resv_obj(job->vm)->resv, NULL);
+	while (!list_empty(&job->vma_list)) {
+		struct msm_gem_vma *vma =
+			list_first_entry(&job->vma_list, struct msm_gem_vma, vm_bind_link);
+		struct dma_fence *fence = vma->map_fence;
+		vma->map_fence = NULL;
+		dma_fence_put(fence);
+		list_del_init(&vma->vm_bind_link);
+	}
+	dma_resv_unlock(drm_gpuvm_resv_obj(job->vm)->resv);
+
 	wake_up(&vm->prealloc_throttle.wait);
 
 	/*
@@ -1009,6 +1052,7 @@ vm_bind_job_create(struct drm_device *dev, struct drm_file *file, struct drm_gpu
 	job->vm = vm;
 	job->queue = queue;
 	INIT_LIST_HEAD(&job->vm_ops);
+	INIT_LIST_HEAD(&job->vma_list);
 
 	return job;
 }
@@ -1462,6 +1506,8 @@ vm_bind_job_prepare(struct msm_vm_bind_job *job)
 static void
 vm_bind_job_attach_fences(struct msm_vm_bind_job *job)
 {
+	struct msm_gem_vma *vma;
+
 	for (unsigned i = 0; i < job->nr_ops; i++) {
 		struct drm_gem_object *obj = job->ops[i].obj;
 
@@ -1471,6 +1517,16 @@ vm_bind_job_attach_fences(struct msm_vm_bind_job *job)
 		dma_resv_add_fence(obj->resv, job->fence,
 				   DMA_RESV_USAGE_KERNEL);
 	}
+
+	list_for_each_entry (vma, &job->vma_list, vm_bind_link) {
+		/*
+		 * A VMA created by a remap step splitting an existing VMA
+		 * will already hold a fence from the original VMA
+		 */
+		if (vma->map_fence)
+			continue;
+		vma->map_fence = dma_fence_get(job->fence);
+	}
 }
 
 int
-- 
2.56.1

