Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15604606A33A
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 12:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7paH0v3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74DFB10E684;
	Sun, 13 Dec 2026 12:32:01 +0000 (UTC)
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com
 [209.85.210.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9CB710E684
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 12:31:53 +0000 (UTC)
Received: by mail-pf1-f174.google.com with SMTP id
 d2e1a72fcca58-8e14d772538so125470b3a.1
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 04:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797165113; x=1797769913; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ABxCVEfRKjlnCfnm8jydsVNTK72cC+nXqeLw4pVvaC8=;
 b=h7paH0v3uwiRZgnbyIzXnFGknT/KJYp1pC8mQ7f2PJtJfL46R4PMkOMNFzkeTh35wC
 y2BHLiDkpnSJYpyaret4YESgX+Ot5dqAY0IHoNennFWC5xp6F16miAklvQ1dJzXyK7QD
 vZ238O6c9SrlXOKnWccFbp1isH0+oQDcFiBff0yJ/LvdxfnmzbUQeLAOki0ZSYN4x4nP
 hAhugeexg47mIcobCSkxZpf6cXIKJ0Ea/2eLqNqwABOyUd5h+gGtqfHM25FGNXA7kkLs
 jCjghMjymAxvIfS9s8Y1LnLx5YJS/aBYYO+F3QKQkIVhWOIehVaQRpyMxA8FaybrSiK3
 bBuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797165113; x=1797769913;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ABxCVEfRKjlnCfnm8jydsVNTK72cC+nXqeLw4pVvaC8=;
 b=h8AANlfh59jiBjWnFcFJ6EJ8AA33GeIld+K1F0nicXalTsE+NJq/72ZjyxCtHJ7rqm
 YvwHFXtpSL1IRjE7Bv9m4KpRizXzcFWzTdZxlj/tqwQSVmVcImiLF/dPcLYTODLFu4Sd
 TNjiDNiUrkwFhrHeoRJoTw3Kykk555YvBqzzq74uHRzs2xbPK0H/GpOpFcSwiSDmWpxx
 OaD6FSjsvyi81RIG/oiMwG1DOj3h7FIAsx4Vp4lBuS2T/Ca22aFABK/sP0lSawQnrqsB
 5zgZWxRrMBOZgwu4pDtfDl2d9rcsUvdfqrj3nSDvNFYvA3l26/d6gst0/Ta4UACgXLNu
 0Qyg==
X-Forwarded-Encrypted: i=1;
 AL+hErHan87c1V4x0jN8rii9FiLITF/aW6ymO2mGuGh9yrTcqNzpGbsekXf/5TjTjLVLwPm7fIaysCa1upk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHdzrKpbgtm6xJVk5kyKUO/+TO9eX8bF6xRBINy7lXE6PHHLIYG
 1htVZ/aOUgGl7nTkmEZdL0gErv1zE6Ea5T4dP2Spdh9FibLlcjoxzjEI
X-Gm-Gg: AZFdTZdQK+3CIG2YMf/bQGRNhY/Av3UvmBaR0UDa7EF7cQIjVl6jUba17wP2rdkFKSa
 E0blmCh31l8Qpc9VAWpRB/7xTZROvl3fRmqxVDzJg0pZ2plrFHgOHW3yQZSn4qSSginL99Xdc7L
 SkTz/9QDPEtBZ+9cMcv9xEp8//i9f4zD+iyXjKSqfcfGCfRh307rFMy1tsQOld89eugtyMe7PcQ
 Mcgomkf3RaNA4zSpbaknhishtLO4SPBS3YzfNuQXkdp908Y0Bf4RDYo83mv4Ev/7fxQFxhh3y/p
 kPh31LP9mIVfx5fGj2JmunBAwY9rt02V6IRcKKKd+yyxfLsgnSGfY/8Ct0VZCFw0qz7wltKiqTV
 h9/5wk4fCXh5Pu/LTUTIxC33zd5ggFthdyozQbqpcikLihYjWnmD7MzVTH1/OIrELKmnk2lqNkO
 uJNHRfQODqeEWejUPjB1K4QFNuIcgAmFAiRZLAQlhnngB/+CtPpOOeGaRf3W375gQphBlDKsXd0
 bFV/SW6LuiR2gL0DbLR7pVLvgH990n7zf2yN5CTwWkGlw/Nm4hNNF2PlMSBBK/GXSsUj86RX2h2
 7QstLVevzY7b50dUkHqC3WBescrwSnHILa9nSFU8Ouh7E3W9RKTnHy5kxZiPHfbUXB/90a0FwqQ
 LqkQ=
X-Received: by 2002:a05:6a00:6b91:20b0:8a0:4f14:8a4d with SMTP id
 d2e1a72fcca58-8e89261a650mr6541544b3a.2.1797165113196; 
 Sun, 13 Dec 2026 04:31:53 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ea4536098esm1385671b3a.43.2026.12.13.04.31.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 04:31:52 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Anna Maniscalco <anna.maniscalco2000@gmail.com>,
 Julius Bairaktaris <julius@bairaktaris.de>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v9 3/7] drm/msm: Reject VM_BIND maps of _NO_SHARE objects of
 other VMs early
Date: Sun, 13 Dec 2026 21:31:26 +0900
Message-ID: <20261213123131.1149-4-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213123131.1149-1-arpe1618@gmail.com>
References: <20261213123131.1149-1-arpe1618@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A _NO_SHARE object shares the resv of the VM that it was created for,
and must not be mapped into another VM. It cannot be exported as a
dma-buf, but another file can still open it through a flink name. For
VM_BIND, the only check is the GEM_WARN_ON() in msm_gem_vma_new(), when
vm_bind_job_prepare() creates the VMA of the map. By then, the VMAs
that the map replaces have already been removed from the VM and their
unmaps queued on the job, so the ioctl fails with the pages of those
VMAs still mapped, and frees the job without applying the unmaps or
dropping the references to the unmapped objects. If the map was the
first op, the VM also stays usable.

Check this in vm_bind_job_lookup_ops(), along with the other checks of
the handles, before anything is changed.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-264827@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
New in v8, for the first issue in Sashiko's review of v7 patch 3.

v9: the error message only gives the index of the op, as op->obj has
overwritten op->handle by then, which Sashiko pointed out in its review
of v8.

msm_gem_vma_new() keeps its GEM_WARN_ON(), which no VM_BIND map should
reach anymore. Outside of VM_BIND, get_and_pin_iova_range_locked()
rejects _NO_SHARE objects altogether.

With this and the next patch, msm_ioctl_vm_bind() only fails after
vm_bind_job_prepare() has queued unmaps when a memory allocation in
vm_bind_job_prepare() fails: in msm_gem_vma_new(),
drm_gpuvm_bo_obtain_locked() or vm_op_enqueue().

 drivers/gpu/drm/msm/msm_gem_vma.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 27aaabf8bb83..c1f8a112d479 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1227,6 +1227,17 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
 				   op->range, op->obj_offset, obj->size);
 			goto out_unlock;
 		}
+
+		/*
+		 * Check this before anything is changed, see msm_gem_vma_new().
+		 * Another file can open a _NO_SHARE object through its flink
+		 * name.
+		 */
+		if ((to_msm_bo(obj)->flags & MSM_BO_NO_SHARE) &&
+		    obj->resv != drm_gpuvm_resv(job->vm)) {
+			ret = UERR(EINVAL, dev, "_NO_SHARE object of another VM at index %u\n", i);
+			goto out_unlock;
+		}
 	}
 
 	*nr_bos = cnt;
-- 
2.43.0

