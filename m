Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD835606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 09:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JC984rwD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13CDD10E8A5;
	Tue, 22 Dec 2026 09:28:27 +0000 (UTC)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2564C10E8A5
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 09:28:21 +0000 (UTC)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-38a4f95370bso64089eec.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 01:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797931700; x=1798536500; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=V7Ag/QLTrcPjOyx92+9GvWu9kvnX/ixfx8hZMWISDuA=;
 b=JC984rwDMmrQKJ35HcMD2nZV0AIg9mD8M46JgVB4Cqx1iBoB/jm/iTbmMgq1hELUAd
 EAaWZQ+bLTuGoZYMLdwSHJYIeqL7yrlAyBzBC0utMQeyVtSqlEREicX54lczHDH1m1GP
 z94iauoq6fIyBAJ2BhGgdBrUN9caU0+Ub9PAA9r4gftnkdQOr68lEaMDKStWb+N003tN
 4jkLFRo+VllmmtUcFJfBT+5pXi8KwttFDHdAz9jRBTY3Z/vUFjzeP9/AhjsV1mlIOFYh
 oiWilJ0zlD6ycKQUpY6Znn/jJL0/QTJ2roA3sjBkXy/JsgeuHP18HjJ35MIlimHl6IbL
 tGRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797931700; x=1798536500;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=V7Ag/QLTrcPjOyx92+9GvWu9kvnX/ixfx8hZMWISDuA=;
 b=21rpcYrceRSkNyH/0FW80HZxSEwHO42k43fvX79A2igTPonfbBr36yRlvD6I8eyLSU
 r9rusDVzDyA8L6iBWxSRNqYZgSU0YBcAihzv6nOuAScM1u3Ty8peMlz/wW4Tf9ZeN4W0
 mAmDWEKDdmGUeXamvHAD1sIxPv+Ore5O9QeI9sPDfw65YQwFTcI1HhIV6IoY//jCYKnt
 iHkk55vdPe5xk2IUqKrc+7Dm2SBg0bGOAqcSL1/I3TIJam3xhnFxLZiCPCtD4lLek6OC
 sO/WzkpqlwvVnXx/7PymjaExNyLNITDFbsyciibD4WSzultnPLoXqLE38Q4PqXjDz1CS
 6/HQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGUVfRVI1FG3xvnDmUj6UQZxrCqwf6E7Kt99Jv6JiRV2/bPqyiatoUpIzARR22XzJXS/s7lyQxt50k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEngkUyYRfGPx0XbVhGHykiAM3OB6Wi1MkcLwvitxWnXTSKWGks
 4TY4MMjSvX0VaRsfnYO/AGpEQR4E+IGogD8mHMpS+oyAzCJJb9TGIoDn
X-Gm-Gg: AZFdTZdRJISX2eo55EJye4bx0/H1bDlsdyLZC3aD1R6vRgJ8eMO9ZU6AgwXpRHPPfkC
 PzCdAkzAYrGpIoHxTszcrFmnFUlyeOLn18lNoVwYC6fYQIaHTMybGsnHeQt5rCg3f5Z9g2Rh45r
 ebFOvIZUW35urqnrFjvUNWSfTVIdQyumkqDYIDJE6B+/dplRlRXPV7pV71nucVCnl3xYCQVW9QD
 YjfH5j+ks2mfipLTrgYuRJ5e3Nz3k7ZzcZXCS4Gz5o299YeW6Nl19VvOMGYnEEIGMKLxqOI+Kj6
 TXkdgHsz7uDdkrLBH5rT5b/2vG6XAfN1rt4UQzfcD4E3u4QHb5mrm05CYCk+vOQQB2InGuEvOQG
 fF5ysIqcMmDGRZ28kr3OZhm34Du+vDKRhN/uvUIJbiTtOxlgV2/fWfnpQO9+q1uT0Af88UC+uX3
 xhBWFPh+fGSvFIPMRlY/Q2T7ztBdzFvZvScOitzBWk1+duwdeoQWUtP39MQTQzj1SQW+SA8Zc5s
 phqKVAec5Xki2U2jk4y/Gk8APZ2LsOY6B+thj0VBuatC0zgFHgpfZx37kxIqbAKiRHH4LsaXmt9
 r7RcJF5AHs102wVtJzZ61TrRfO4G//cxy7SKLi1bXRlv5w==
X-Received: by 2002:a05:7023:c9d9:10b0:1c6:e976:edb0 with SMTP id
 a92af1059eb24-1c9b590f6f7mr1907297c88.2.1797931700202; 
 Tue, 22 Dec 2026 01:28:20 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15e18c351sm31008672c88.3.2026.12.22.01.28.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 01:28:19 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>,
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/xe/svm: Wait for unbind fence before unmapping pages
Date: Tue, 22 Dec 2026 17:28:08 +0800
Message-ID: <20261222092808.2602344-1-wirsbf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__xe_svm_garbage_collector() calls xe_vm_range_unbind() and immediately
drops the returned dma_fence without waiting for it to signal before
calling drm_gpusvm_unmap_pages().

When __xe_svm_garbage_collector() was only invoked after
MMU_NOTIFY_UNMAP, xe_svm_invalidate() had already invalidated the GPU
TLBs and unmapped the pages. However, xe_svm_unmap_address_range() now
invokes __xe_svm_garbage_collector() directly from the madvise path on
ranges that still have valid GPU mappings. In that case
xe_vm_range_unbind() queues asynchronous page table unbind and TLB
invalidation fences, so dropping the fence allows
drm_gpusvm_unmap_pages() to tear down and free the IOMMU DMA mappings
while in-flight GPU accesses may still use them.

Wait for the unbind fence before calling drm_gpusvm_unmap_pages(). If
the range is not present on any tile, xe_vm_range_unbind() returns a
signaled stub fence, so the wait is a no-op.

Fixes: 6ad887f378c8 ("drm/xe: Allow CPU address mirror VMA unbind with gpu bindings for madvise")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Compile-tested drivers/gpu/drm/xe/xe_svm.o (x86_64 gcc, W=1); not
tested on Intel Xe hardware.

 drivers/gpu/drm/xe/xe_svm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index 0a2e2f847..34c84e9e2 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -327,6 +327,7 @@ static int __xe_svm_garbage_collector(struct xe_vm *vm,
 			drm_gpusvm_range_put(&range->base);
 			return PTR_ERR(fence);
 		}
+		dma_fence_wait(fence, false);
 		dma_fence_put(fence);
 
 		drm_gpusvm_unmap_pages(&vm->svm.gpusvm, &range->pages,

base-commit: 4c07419defdb41806bfb8d0d94264ac6e7ac76b9
-- 
2.56.1
