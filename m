Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8CD606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 09:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnpXIF9L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E390510E3FF;
	Tue, 22 Dec 2026 09:54:06 +0000 (UTC)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8BD8B10E3FF
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 09:54:01 +0000 (UTC)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8f058e2520fso13028b3a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 01:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797933241; x=1798538041; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Jjd5T/WTDUQu/V3JXUDG50FVd+DmR4zdK9/VPuD/RXg=;
 b=SnpXIF9L4IjjpEFUKeR7TAtvXh7i1NSoQzBrHoi0wSHCoDjPe8WY09w2o7lfQyXBpj
 dABxelTf4L6QMTPsIChCDAveql5mXI8yKOV0zRavAbBZeezhwH01kyAi8af/bRX0+1wN
 ADKS+FXFcwgZro+WUtla4vSpDvgt1H9FSpWWiAWwGdP94s7Mv4x4BbBUYloVG2ODEpmt
 nRFYMFh7oTyJ92eY+nSDNmE6B07ApOgpCaGpXcGrIdEr5n0OwrJ4Dlu3sFWiEoZrb7Ba
 Q5qcuh3/CIOiDj8CDNYD4a4B0q6f0mPw7s3FrVtVCo4Nfggya0wjckRsHMUwvOtu211i
 4w5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797933241; x=1798538041;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Jjd5T/WTDUQu/V3JXUDG50FVd+DmR4zdK9/VPuD/RXg=;
 b=uD0xB/Ar9I0Ayd7Pg15cgMOWdU70i4RrO8Q/Qd5OKJC/s+H0htEeYHy4wZSpR1nPRT
 RrmcfnFWKJ3lu3sa47FvKw0mvNeKnLjFkYG+EI1Oh4VG+96cauHZZCo3aq+8JICKFdCJ
 Qiv+eEVG/zXm6JNnfyhkZpzB8r5quHSVdipuVCq/qtq7j5Iq9EEeVKpxMXq9RoABmN18
 /siWipEzPJlJyYSaJGikZCdC8eFl8ykA9xX/eykmuLelql1zDvo3UgbKQmISQVxKnyZa
 qc5k95nKg5x3FodIIxfJyeXwhh+ZPZZE3COql6cBvGjpXMoAnvzg0oPhpX555In1HREa
 Y/pA==
X-Forwarded-Encrypted: i=1;
 AL+hErEgCm8n6b8i2q/yp48SComW9TJ/QHXJQlIMnaT6H1gL4LwUsGg+krsdbq+K+RymdANMwPX63hv+9YU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGiNvzB6CWNFC3nYUsmCrngrmeAKX46ZRPd+XB9uIbrrG18DvYA
 81OuExikzcNla774TgsoxzIp82336IOpEuPqH148BzFdbFVvkbbmVnjQ
X-Gm-Gg: AZFdTZe4DyR9STpJaGuWfSiHk1vbrirdkAdieuoW7tc9RVeh4FVVqKoFSBR5ZF3rx1k
 vB3AZIM+qUdlXXwMhJu0+NUehQDCqbJVeJLI5ejGueu7LexQH0U7+PfajoPF7T/fGVzQTgpzk8j
 fhr/y0LAarEGcKXtafNOaK2WBW3ToBbbSdfLg1g1g/tJa3lLnpvgei6XbYNMOZK2SuZr/w40o71
 QW3h0cwf78v9GgGfrwC5ZVLwq1XeZlGxzNjfLfEvVUYOmqxg4xWThYd5RK1u3Jmcujvng8Oe+xk
 xG/APCjJvyWNg3a/ykZbrOv2Q/juTE6aUSEvIqKd2x5s9WrkhXlxvymTHtykIIM76WhJUoooEyF
 gvLTyAnn58mOiovtfs8iIY9d2qSW2Avkv5L2yQ+5DD1tF3iNbAx8Xv/5fBrUQqCeiWk4DBPAEbH
 1clRqT8DSueJykuFAR88V2soKM+wZ/Hyy1sAByLT6s6U6AwO/RQLxx8tdIYNF7WdYwflbzs+Zn6
 zKPejRoeosnXFXbJZWaK57SlhAw7K2j1lxGeLtId3xDFBpOa6+ATBNnt78APDrf6+FX975Fgb3x
 DtwDHIt+qkyNc4qRseB57REy/x2+ebm9HtRc0kkM+P5h9A==
X-Received: by 2002:a05:6a00:c085:b0:8f2:3db0:29f4 with SMTP id
 d2e1a72fcca58-8f274db1063mr1419067b3a.2.1797933240900; 
 Tue, 22 Dec 2026 01:54:00 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626801bsm7909043b3a.31.2026.12.22.01.53.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 01:54:00 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>,
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/xe/svm: Wait for unbind fence before unmapping pages
Date: Tue, 22 Dec 2026 17:53:49 +0800
Message-ID: <20261222095349.2614445-1-wirsbf@gmail.com>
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

Wait for the unbind fence before calling drm_gpusvm_unmap_pages() when
the range still has active DMA mappings. On the MMU_NOTIFY_UNMAP path,
xe_svm_invalidate() has already cleared has_dma_mapping, so skipping
the wait avoids serializing pipelined garbage collection unbinds.
Because range->lock is held, has_dma_mapping cannot transition from
false to true here; a concurrent invalidation can only clear it via
WRITE_ONCE() after completing TLB invalidation.

Fixes: 6ad887f378c8 ("drm/xe: Allow CPU address mirror VMA unbind with gpu bindings for madvise")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
v1 -> v2:
- Only wait on the unbind fence when range->pages.flags.has_dma_mapping
  is set so MMU_NOTIFY_UNMAP garbage collection stays pipelined
  (Sashiko AI review).

v1: https://lore.kernel.org/dri-devel/20261222092808.2602344-1-wirsbf@gmail.com/

Compile-tested drivers/gpu/drm/xe/xe_svm.o (x86_64 gcc, W=1); not
tested on Intel Xe hardware.

 drivers/gpu/drm/xe/xe_svm.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
index 0a2e2f847..cd73ca603 100644
--- a/drivers/gpu/drm/xe/xe_svm.c
+++ b/drivers/gpu/drm/xe/xe_svm.c
@@ -310,6 +310,7 @@ static int __xe_svm_garbage_collector(struct xe_vm *vm,
 				      struct xe_svm_range *range)
 {
 	struct drm_gpusvm_ctx ctx = { .in_notifier = false, };
+	struct drm_gpusvm_pages_flags flags;
 	struct dma_fence *fence;
 
 	range_debug(range, "GARBAGE COLLECTOR");
@@ -327,6 +328,10 @@ static int __xe_svm_garbage_collector(struct xe_vm *vm,
 			drm_gpusvm_range_put(&range->base);
 			return PTR_ERR(fence);
 		}
+		/* Pairs with WRITE_ONCE in drm_gpusvm.c */
+		flags.__flags = READ_ONCE(range->pages.flags.__flags);
+		if (flags.has_dma_mapping)
+			dma_fence_wait(fence, false);
 		dma_fence_put(fence);
 
 		drm_gpusvm_unmap_pages(&vm->svm.gpusvm, &range->pages,

base-commit: 4c07419defdb41806bfb8d0d94264ac6e7ac76b9
-- 
2.56.1
