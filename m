Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C644606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 23:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZRTToxo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L5+KUXfn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44C7710EF5A;
	Wed, 16 Dec 2026 23:19:38 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C486112949
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:21 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGK6k231411219
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=3iX9WKoPHND
 I8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=; b=VZRTToxoW5dQrGnYdz/742VDi1q
 3Mm4wczOlNSCB45WQcAqOQYYCD3KSxLZxTMGk9ciLcJUxnZ89zaD6d/4qsvU8ly0
 kdm6rvOQj+Sp71D6Atm0QGAbz5sYHliOeDfUPlBkJ4J4WDS4UkatdF0HgE3q6/O8
 ZfpawmmabCIrmQYkaBJLA9VgFRMmProOoDnTNvi4uRVx8BfJPUtbpCW0gK9bgbGK
 5UzncaQ6JgWaELWqWo1yiXfzojG8zH1c3ZCTkEU4GZfCC6MeCEOpGIDohOqQR+mf
 H+X47wFI2bnWDkwZwE3Kg3DtLfeWJxnr0KShCvbq873ZxI8a4kh97lerZrQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0kafu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 23:19:20 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b9618804bdso74434a91.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797463159; x=1798067959;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3iX9WKoPHNDI8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=;
 b=L5+KUXfn3nl4xkUp4uRmSxkNEjj6y/jtGLYMKwFgsqMdlN7MKY/IilK6bSx3vyyjE4
 lCLY3mtbiOOnDQDtE+VJRr1xO/0lkJojBLj9Gz0MN77Wg/ZUM1GHC0porX1Ns+Yc7rrc
 qhd3Y6nzDDIOJ5OUlpPJauz0/rJcAuBmkl9L6snstMnZJyu78af4T09PhG4CQUzj3S5d
 x1rEUNRCLtHPafeOyKov7OrTqBKdx6KgjFGVC0kg21tYTgsQkG+uAbaT+GEmBRK/Ow6n
 SC6JGwoUt53Jfy4Hli8HPdxL9fPU0+G4EesSMMXxthfiQ3KRzUyvZg8URHLUq2qbh8Ad
 e2Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463159; x=1798067959;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3iX9WKoPHNDI8k/49rAqvFBBd8XHp9gEEy/qn5yQym8=;
 b=oxr+gyQz102Ir3iozl2lI5o/ovUsuT2PkJQ9ILUuKjQrl77+cQPfsloKCsApopdoDL
 jhZaqw7nyrqRE+u6yKCvwle+4jgsDMj72k3c2K556eW2mT400q2LfUl0Lvzc4JWZyoBo
 qDSZ5FEwfxss+gP2+aDK/g63IT80QsxNKRUn6NC8zez+D/JCRyORbG3dllvVuUMP31/D
 26YESzeFQH06o1qfcUWrOeGoGjGT+oOg5qk8XEZc0e0ZDZ50SIOZaye8CCIp4I/34VNi
 BEV6y/XK9dlJYQ5uLz+KGwUiP9B3pDUdzZKr/T4Xk4yu5o8SQEou3v9TP2QJETApT0iv
 NgWA==
X-Gm-Message-State: AB4q+uGOGTsVQQHRQjJrRWmIB5PpOKlN5O86Wq4VPgbvkGboMRFmcdlK
 kdByMZjwkWQliHw+lZpNZdvLL53gPe1z3qgEUUL7IPSqqk3AJEYTvSXbfACl45l6a4vZlXChsvb
 1ixaFgCNZvcPBVRZ8g0NVGG1ssRwe1Is/X6PklNle+5hpOzHG0ZXT/DY51xBrp2Q0IGffwwMmJG
 Sji70=
X-Gm-Gg: AZFdTZfl9f/ucKI/u0/pey5VmPkp9scwtBxGi51K0VgiI0HJ9xU08AimbaB10bQngo7
 B4RnOS2uLGOBtR4DVbruRv+Ie3ceagjRsCuE8ZRDsA2O63uaCHDQsFL+ojswqPN3mNjnEoJdGQR
 zq0A6bbqWReRo6ol/aylwY4W/PLekoegVnSE5HVrtK8O/6bx2TBTa+yV9vTJgcEIYtVYYT21lhs
 7r4vmEPDC/vvwsY6FQPfyk+sdbjaqxIRd7G0RoUo2vldNBe3FQDSQVKJcoWpYviDKko5eB1hxRQ
 HO4cF/xjlp5PJFpgl3uUtlpKhnlEnVBnlWs88e5gJQduS2jDJiVbHub1QjxEL6TCRVfjRlUkY+X
 4af9/V+899dfG/95wT1VIPaIlxIKWNBv7SOemTByX4uYfXP50Wq6uE7wtNGwMr0gsvk+YdpWJiX
 11gBNpKNSc6/ArnCYXFT1o/u//gUVsTZSsv6r0k+wruxwiw8VYsisBkm/kHltkVJGUctRxULC+
X-Received: by 2002:a17:90b:398f:b0:3b1:832b:bb3d with SMTP id
 98e67ed59e1d1-3b94c9e408cmr3294193a91.57.1797463159167; 
 Wed, 16 Dec 2026 15:19:19 -0800 (PST)
X-Received: by 2002:a17:90b:398f:b0:3b1:832b:bb3d with SMTP id
 98e67ed59e1d1-3b94c9e408cmr3294177a91.57.1797463158714; 
 Wed, 16 Dec 2026 15:19:18 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b94aefd74asm3892424a91.4.2026.12.16.15.19.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:19:18 -0800 (PST)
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
Subject: [PATCH v2 6/7] drm/msm/gem: Move unusable status under the VM's lock
Date: Wed, 16 Dec 2026 15:18:51 -0800
Message-ID: <20261216231856.42175-7-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
References: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: sdaYOrhKFo_i9RQ6pgvsGA4ekK-VPE2h
X-Proofpoint-GUID: sdaYOrhKFo_i9RQ6pgvsGA4ekK-VPE2h
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b231c78 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=dZ3gFDjn4unBlKfT2pUA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX9LJoDRiVzI80
 +itnjQWKnXy5mkpF1wAnFSll49b9cnScFNVnqKlBhXmM0ZhvmRAJ4sD+q77ZZ3YWWfkVLkrOCHK
 DGcUqkJ2NnAvS9zClPzKmENjIGrgTR8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX5zAl821mVrZj
 dn88Lo0bm64PYdlf/HHJ18b4hPKefK94A70XKvZZ2v8Oc+NciZV01TSiBCRgV0LiwDMRW/nwx8f
 MvfJTAsW4ktYXSTbKOleOYc1uiUHyNih6w7GyUDMZZJBOS6zBC/VWAXdtPsXP2XTGLggC6odP3N
 K0yD1v4FLalv0YP5J3HxMmoQjfeFMC/dRq6bupMTP36nv4rrGjWsXHoPvqzB8MBe1MCHF3hvwrP
 npoiWyXdRJENX3AIdYvw9p97BuPVdYXkf06BllEA80YqsGKo7K/W69gyoexkMIMhbOYXee9PZ/Z
 /Sjo/oPXEOwWmu40rOoatMOrRCK/uyH+xAV4hbqiJafJ6YapXIbJioHc3amciNucWaviFessB0f
 50ZW+WuqcuwJ8nl3UYWNZa8God4e3MdglVLn39l39e8OPixjZl9lfQdDjA91wBPOQxGNaYKkCP3
 eZYR22B0r94bOKcd9WA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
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

