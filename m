Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21644606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dx7yQr2H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1D2QrD7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6AB8C11237F;
	Tue, 15 Dec 2026 22:38:27 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 435E210EDDD
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:38:02 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLGF1v412701
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:38:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=3iX9WKoPHND
 I8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=; b=Dx7yQr2H387mCFTXEXdPODokYES
 +lI9iE4cX+2dTGQVcvXQChirVp2426vXm+J95DrM2lHqT4g3et9AEhjsghZ90bOH
 Y21YFpSIjFXDIJLE1IvY2TzsyRKr33T18vQqOy5o9UAlrVkWLTZcPSKAvXRGT3lU
 PGZQqvuqdoP1RtM5LU9r5VkkNsu20+xZ/Phxb6Pqv2KOMnN9A7RlwCYskc10CpNN
 kIMvPTh9iBHyavy85VQ60QT6TqIjB6XbFHUcfSukgc4Jubx+ns/O96BbWoPAZoT8
 yGVp+8f/qIqIo0+4f+fZiy19qC1M0o+uRouT9B4EPXzKpPBu6pABLEvxmBA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn50mac-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:38:01 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b421417c3cso1471257a91.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797374281; x=1797979081;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3iX9WKoPHNDI8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=;
 b=R1D2QrD77jJWof4DicoQxGQZ3LcdrTO2ZBWFvHyQpzfzKMAny2IIF9rTHEBB4izK/a
 ShxxHc1O0waVwFf673h036CCwfST3zFhKHZCalRQAFINpz8bz/ysNmvH/tQftww8ZDzp
 qj5NynMDaGFUpaGKSYhdDYY7Nh2sQyYp5b7u0arPPmlCg2h0nPYA0URRs/VBfGYKMkDu
 cYJxPq/uyUjgyE6jM69Zm1Nj0dxMzJiuqbPf56cbFu2OXDzwo+g3xgVu/pAEikWYLeOg
 4THMEiKVeXOmMR6WeUziG+hl1+mSZ4Vii8i5n46nFTDMUsOr7lRy5qsecDGe1Kl8rsW9
 bdiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797374281; x=1797979081;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3iX9WKoPHNDI8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=;
 b=FWQudZc1O8hQiaej1MH0uTl5JQWD1xjRlBh80MxE+HEh49kBXfl3+EjcwK6nI9zctI
 nf/3lRKTbmT5sUbnc9js+VAGjBPoyRM2Aiixf3O+pVRLdWRXcN6Xnc0CEqEewStN9uT9
 GGUNcgSs9KPCL6CLpJh2caQeN6f7RMMN0A+Pj6teLKtY3NYCPLdIBGr1R8tWJsHN5Wuz
 q6lz+kOKNDaF6xyF11QA34gxZ6jewoBFOY/5l94hjJ8SQAuzx9En1aF/BHKq2BZcvsm5
 n60iAiu9FN4isyK+XkZHCAL2pxWfUiJJoXJznuWYD8+yQ2gEqYNhFloDxN215QSZfpZT
 jJHA==
X-Gm-Message-State: AB4q+uGEZKpgji5rtyE7nIalqw0jgrL4b2AKbFDF/lxUhD2uaSAbXOFd
 K75eeSJ4qukdKUS3SL4+3bw1v/BU6EsTCDvbppZsrhKVELrGYwnOimaceFZYo7B9FPaXjS+4RBk
 NJe7G9TCljaYtKU39S1XnLT7FvoWMejmxlW3h19TKpjCXgtCU9HjMdl7vxRi1Zg/JXNi3eqW6Sp
 nPhwM=
X-Gm-Gg: AZFdTZfoQdUcxQdL4lEhMViWaiNAvMJNK1Jm6sL0kqyE8PIRdY/5c1PdOc3glgQlGp+
 mH1sgDnLsGvbrmM9vQeZQ1WiWiQQU+bcIs5e8daVcuVN9mxHfAQs3bW2/hm5tpB7aFEAov+uywH
 C065vxFTr54DcOUUC7AIjnWq/WAdtOZAolD3Plfw5rRbKvsFX+PateqQOObW6RdEcIYYD2+E2N4
 NB8wlG14dUWa+0mwid5SuCO3kOZ68aa81M2XCoiUBr+eDh1V0oaTrVvFl7ajTxSPxZ5NsN/lqK6
 O3Sr0y7JdmGhRj6JHS0F6ZHWe6SgOMflGNA6zc7nKUZywEsycRXMuwjO/DyiTuCNCh4cT7E3r+4
 QeDryl2JOLiHXRYxcqTMcupi4wGgS98G6NvwFPuCoyyT9ws5a3V//YHWEnf8VIshwP8Kyx3RCpl
 vTKi/EGIsopvKxotxXK3yR5jA6YlspAHDlAF0hgN965PnJyWURfQEOphY9zO3v4Q==
X-Received: by 2002:a17:90b:3c8b:b0:3b4:ca86:8bc4 with SMTP id
 98e67ed59e1d1-3b94c973cfbmr58914a91.46.1797374280912; 
 Tue, 15 Dec 2026 14:38:00 -0800 (PST)
X-Received: by 2002:a17:90b:3c8b:b0:3b4:ca86:8bc4 with SMTP id
 98e67ed59e1d1-3b94c973cfbmr58898a91.46.1797374280420; 
 Tue, 15 Dec 2026 14:38:00 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7ab763bdsm3252454b3a.56.2026.12.15.14.37.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 14:37:59 -0800 (PST)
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
Subject: [PATCH 6/7] drm/msm/gem: Move unusable status under the VM's lock
Date: Tue, 15 Dec 2026 14:37:37 -0800
Message-ID: <20261215223743.233144-7-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: bYzuRfZkMu10kSJ5O4paF0Y4PK_vyqek
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX6bxG30Pu8E9B
 WBAslnAsHIGce76VNJLzDtnv14IvRckNdPbHPf2w2CV4Q1Dh28SCuYPNTjEiL8O8KsDsHJ2diV7
 4EWV265Ueb5Pf7UwwMG0xqqD0D+QMjM=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b21c149 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=dZ3gFDjn4unBlKfT2pUA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXxFQagejrjsVE
 vun7mMkOEmHNnXMAeWGYvX8AtOLxxLdjVdynwE6c08oAH21BHaxW6x9R+Uk+xoE+SmAjXgRQAcp
 TV8osGIhhC3Gs/vnI5Y2UEWkBUbJAA+pN9S5vlijnCjMtZMK8eXw0v8amQyqVrXpTI5Cz3moPxw
 j7HMAf+dXFUiyPZmVmTHLftvAr84xQ2Eh2yTi4sKzVMEvqmx10QCNhjpxBLlKBEq0BBRDVhi/zx
 kT4QmRWfiwzIwbJ6XwFMZlUApMJI4Li6md679F0hyZcjs+cLxwEkYximvXlLYDLRuaK/+XrJY6B
 wjAw3gyPSj5csyGv0yiFRMBA7vHNQ6LVVhQVDZ/yJ+Sw8BNat06r4cKidMFrgoOe6/NP7DO7vfk
 MSmbXHIBFwLPcSrmgMYuE+aJA6oPmdwutsEWvRFb35oMsQPDfTkbavnaTtN7BwG0Q9lt9tvffJb
 NTj3iwHOceSZVPtd1aA==
X-Proofpoint-ORIG-GUID: bYzuRfZkMu10kSJ5O4paF0Y4PK_vyqek
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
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

This avoid dropping and re-aquiring the lock.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 34 +++++++++++++++++++------------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 585556442577..563eb36735ba 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -170,27 +170,22 @@ msm_gem_vm_free(struct drm_gpuvm *gpuvm)
 	kfree_rcu(vm, rcu);
 }
 
-/**
- * msm_gem_vm_unusable() - Mark a VM as unusable
- * @gpuvm: the VM to mark unusable
- */
-void
-msm_gem_vm_unusable(struct drm_gpuvm *gpuvm)
+static void
+msm_gem_vm_unusable_locked(struct msm_gem_vm *vm)
 {
-	struct msm_gem_vm *vm = to_msm_vm(gpuvm);
 	uint32_t vm_log_len = (1 << vm->log_shift);
 	uint32_t vm_log_mask = vm_log_len - 1;
 	uint32_t nr_vm_logs;
 	int first;
 
+	lockdep_assert_held(&vm->mmu_lock);
+
 	vm->unusable = true;
 
 	/* Bail if no log, or empty log: */
 	if (!vm->log || !vm->log[0].op)
 		return;
 
-	mutex_lock(&vm->mmu_lock);
-
 	/*
 	 * log_idx is the next entry to overwrite, meaning it is the oldest, or
 	 * first, entry (other than the special case handled below where the
@@ -218,8 +213,18 @@ msm_gem_vm_unusable(struct drm_gpuvm *gpuvm)
 		       e->op, e->queue_id, e->iova,
 		       e->iova + e->range);
 	}
+}
 
-	mutex_unlock(&vm->mmu_lock);
+/**
+ * msm_gem_vm_unusable() - Mark a VM as unusable
+ * @gpuvm: the VM to mark unusable
+ */
+void
+msm_gem_vm_unusable(struct drm_gpuvm *gpuvm)
+{
+	struct msm_gem_vm *vm = to_msm_vm(gpuvm);
+	guard(mutex)(&vm->mmu_lock);
+	msm_gem_vm_unusable_locked(vm);
 }
 
 static void
@@ -716,13 +721,15 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	struct drm_device *dev = job->vm->drm;
 	struct msm_gem_vm *vm = to_msm_vm(job->vm);
 	struct drm_gem_object *obj;
-	int ret = vm->unusable ? -EINVAL : 0;
+	int ret;
 
 	vm_dbg("");
 
 	mutex_lock(&vm->mmu_lock);
 	vm->mmu->prealloc = &job->prealloc;
 
+	ret = vm->unusable ? -EINVAL : 0;
+
 	while (!list_empty(&job->vm_ops)) {
 		struct msm_vm_op *op =
 			list_first_entry(&job->vm_ops, struct msm_vm_op, node);
@@ -745,14 +752,15 @@ msm_vma_job_run(struct drm_sched_job *_job)
 	}
 
 	vm->mmu->prealloc = NULL;
-	mutex_unlock(&vm->mmu_lock);
 
 	/*
 	 * We failed to perform at least _some_ of the pgtable updates, so
 	 * now the VM is in an undefined state.  Game over!
 	 */
 	if (ret)
-		msm_gem_vm_unusable(job->vm);
+		msm_gem_vm_unusable_locked(vm);
+
+	mutex_unlock(&vm->mmu_lock);
 
 	mutex_lock(&dev->gem_lru_mutex);
 
-- 
2.56.1

