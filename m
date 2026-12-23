Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AC5606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DqveoCdI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8FACD10F0D5;
	Wed, 23 Dec 2026 08:47:08 +0000 (UTC)
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com
 [74.125.82.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C510710E083
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 06:29:36 +0000 (UTC)
Received: by mail-dy1-f169.google.com with SMTP id
 5a478bee46e88-38ac3fbf066so183848eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 22:29:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798007376; x=1798612176; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=l2shKqtDAaf8L/ZzTvirtYzIPedAe061BWGCcFx4p0I=;
 b=DqveoCdIVDBBdX6+3bytN3CYc0NST5LXisfuSI8ob/gPlJ2i5xjBzHW7F7oR7QM1as
 s95VxgCtmoh3p7slcqD7a/NSnjfnp36JteDGQOVVv0kPZNtypSNJtUNUkGBLbrjpBvLf
 3qFuIRmaNaIOy0Fs4A9IvJ+BO0yS/V3FX7S2wSVREtW4KBPm+LVLmzuYLf+Civ0XHf/J
 Z8SOFpUczEfDLKfEghlqYjNOq5BXtv2JDdCgkb81wnvMMAitCWWdIU6rhMZFnDe6gepW
 Lp8UKtz78IC6AGoPuQlN02gOGMRzu7f1i+C12m3f6+u+om6g+siJ0GCQzMZ8ie1tlAL4
 cNkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798007376; x=1798612176;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=l2shKqtDAaf8L/ZzTvirtYzIPedAe061BWGCcFx4p0I=;
 b=m2eWzkwKdZOGT5H8ewungl88jIXf1AhHVOZmh3dqI1T8Mygp8kN4oP5w5Z8+PRt0yD
 Yo4PcCsvsNYVIt7lyJ60tPv95kEw43+tj9EJv3NKJVJnqcDIJ3AuKhYoVBU9x9koV+i7
 Ye6LQbjd8WWYhI8Eksgu8zyyQkXanoVkvwmhT7aBiLH91qSnGSFeJrBVkiCLaArtF0Ne
 3zcsJnK7xArqLA2fGYdMcPvxXLAQlGJ7RrAAMorFL6Vo4KdAlTbyH6FiaRw4monfahMS
 Y1Dl/jX0mQOEHW1rqG6aAJ8j1/y8Rw0ybZh4hApjPr/lqY4INLgeA7kJ0VWUxwl+ZAdQ
 VeaA==
X-Forwarded-Encrypted: i=1;
 AL+hErGYIulvXZbDd2dhzbf5jtrf/2cUrfLvBAzWLbkgnafGpOdkREUF7ZXosovxCABsPAWVG76GVFKDAzQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG8Atk8W04GgW8fp40mt4VcbIB+y7ZC8XW8KAo5E5RUPxlc/XCa
 n+Q2t48c0wj4sOrlLK9EvxmaThCm+S3yQUZ0Kdsj9CejUYdeoP5cPENT
X-Gm-Gg: AZFdTZfTA71nOXCmKiItTps8czwXabdc2MJitra1Kj2xQ3QnFpNFjebSFdGA186Lye/
 iLXawd49/X+7ISWVTfDylCRBxmhvqL+sdpF+m04xHJl32k3PT/MZtDeVckvDBpL8szejCwZKKrW
 6VlnXvh5VZb+voegNEKhoNdOQRZ4PtSKUzYHLdLDwHF5k+eCLhZnCUZVe0dMxAcuil/RD7s/yrn
 w453a4Q7xbL5UKo/AJcdwjKRsODJ5gJQzMS/tXI+hjffKLs8o2eeKG4byr/SNjd8reHVxL3piTE
 Ibd2enpT8m4t1lWt07aS6nxQR8lxowACX8fLemmeE0WYqoPN4eru44hCLoStyojTmusalk32ksM
 1CYIrEh1pCj5nybW4eUQSmXQKwW0IZ3x6AdA8Z1ebDevv+d3cGl+Yx3Sp0GeDM23KSzIoKb+0UD
 oVrWJklyd16pP42fnRl8LSLLcxxzHdFucGiriv1LNGe2Y9n5+lOnyfpDXc8TDvEmrZHUXczVgi4
 N7QsBRDnOAyRi32jtFTki12N8ZG7n/sEqetkxPTdssIUISASH0AuBW7u093+rp24RpToTpYfTSO
 nCSqLjPq44Pw/Fl2WToDUiWALqHR2TQsCt/wdZJYmoJz5/nFVxTyvbp0WscXX66sFxxWo/kBIcm
 w/f95294mXx9Alg==
X-Received: by 2002:a05:7022:b185:20b0:1b7:721e:ec1d with SMTP id
 a92af1059eb24-1c9adca511amr5893399c88.0.1798007375748; 
 Tue, 22 Dec 2026 22:29:35 -0800 (PST)
Received: from [127.0.1.1] ([49.36.209.147]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c158ade5bfsm38783016c88.1.2026.12.22.22.29.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 22:29:35 -0800 (PST)
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Date: Wed, 23 Dec 2026 11:56:42 +0530
Subject: [PATCH] drm/xe/userptr: Wait for the deferred TLB invalidation
 before unmapping
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-userptr-tlb-wait-v1-1-57cd101144d6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ5AMBBA4avIrE3SFl24ili0DEYEaesnEXdXL
 L/Fexd4ckweyuQCRzt7XuYImSbQDGbuCbmNBiWUlkpluMVgDQ7DZPEwHFBoWwihcyN1BzFbHXV
 8fsuq/u03O1IT3g/c9wMIXfqUdAAAAA==
X-Change-ID: 20261223-userptr-tlb-wait-06b50064a16f
To: Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Rahul Kumar Rai <learn.rahul.rai@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798007372; l=4530;
 i=learn.rahul.rai@gmail.com; s=20260822; h=from:subject:message-id;
 bh=v4FznM/qRhmipZ3ZxV51kknL54a7v7mJkk3c7BSZjz8=;
 b=RkUNnZZz8g5r+vjqBsO0MTqA6wxGlTopDGkxi8WMK4+lXtMPfsl+HW5205n0rdlhN9lhLmotp
 jD6Z07lbh4jBmfkBbQ0mGhAooZCJ924/88p/YRRxeRz+Q7naS2MwmSX
X-Developer-Key: i=learn.rahul.rai@gmail.com; a=ed25519;
 pk=FKMDyIZj21KmruJbeSaCjxqun1AusvFUl0dM21tRMF4=
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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

In fault mode, xe_vma_userptr_do_inval() lets an invalidation that finds
userptr->finish free defer its TLB wait: it zaps the PTEs, submits the
TLB invalidation into userptr->inval_batch, marks the finish in use and
returns it, and xe_vma_userptr_invalidate_finish() waits for the batch
before unmapping the pages. A concurrent invalidation of the same
userptr that finds the finish in use falls back to
xe_vm_invalidate_vma(), which is meant to be the synchronous path.

That fallback waits for nothing when the finish owner deferred its TLB
wait. xe_vm_invalidate_vma_submit() already set vma->tile_invalidated
for the owner, so xe_pt_zap_ptes() returns false for every tile,
tile_mask stays 0, no TLB invalidation is submitted and the batch wait
returns at once. The fallback then unmaps the pages and invalidate_start
returns without a finish pass, so the notifier core lets its caller free
or migrate the pages while the owner's TLB invalidation may still be in
flight and the GPU may still reach the pages through stale TLB entries:

  invalidation A                    invalidation B, same userptr
  invalidate_start
    finish free: zap PTEs,
    submit TLB inval into
    inval_batch, return &finish
                                    invalidate_start
                                      finish in use: fallback,
                                      xe_vm_invalidate_vma():
                                      nothing to zap, no wait
                                      unmap pages, return NULL
                                    caller frees the pages
  (TLB invalidation in flight)
  invalidate_finish
    wait inval_batch, unmap pages

The interval notifier covers the whole userptr VMA, so two threads
unmapping or discarding different pages of one userptr at the same time
are enough for both invalidations to reach it.

In the fallback, wait for userptr->inval_batch when tlb_inval_submitted
is set, before invalidating and unmapping. The fallback,
xe_vma_userptr_invalidate_finish() and
xe_vma_userptr_complete_tlb_inval() all run with the notifier lock held
for write, so the batch cannot change under the waiter.
xe_tlb_inval_batch_wait() leaves the batch empty, so the owner's later
wait returns at once, and the owner still clears tlb_inval_submitted and
finish_inuse in its finish pass.

The problem was found by reading the code. It has not been reproduced:
no hardware running fault mode VMs was available. A TLA+ model of the
notifier passes for one userptr hit by concurrent invalidations, checked
with the TLC model checker, reaches a state where an invalidation has
returned while the TLB invalidation covering the pages is still in
flight. With this change no such state is reachable for two or three
concurrent invalidations, every invalidation returns, and the
xe_assert()s on finish_inuse and tlb_inval_submitted hold. The change
was built with W=1 and DRM_XE_DEBUG=y on x86_64 and passes
checkpatch.pl --strict. It has not been run.

The issue was found, and the model, this change and this message were
drafted, with the help of AI coding assistants (including Claude Code,
Anthropic).

Fixes: f7093ebf612f ("drm/xe/userptr: Defer Waiting for TLB invalidation to the second pass if possible")
Signed-off-by: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
---
 drivers/gpu/drm/xe/xe_userptr.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_userptr.c b/drivers/gpu/drm/xe/xe_userptr.c
index 39806ca9f54a..f99e90a98578 100644
--- a/drivers/gpu/drm/xe/xe_userptr.c
+++ b/drivers/gpu/drm/xe/xe_userptr.c
@@ -166,6 +166,16 @@ xe_vma_userptr_do_inval(struct xe_vm *vm, struct xe_userptr_vma *uvma, bool is_d
 			XE_WARN_ON(err);
 			return &userptr->finish;
 		}
+		/*
+		 * A concurrent invalidation owns userptr->finish. If it
+		 * deferred its TLB wait, its PTE zap already marked the
+		 * tiles invalidated, so xe_vm_invalidate_vma() below zaps
+		 * nothing and submits no TLB invalidation. Wait for the
+		 * deferred one here, or the pages would be unmapped while
+		 * the GPU may still reach them through stale TLB entries.
+		 */
+		if (userptr->tlb_inval_submitted)
+			xe_tlb_inval_batch_wait(&userptr->inval_batch);
 		err = xe_vm_invalidate_vma(vma);
 		XE_WARN_ON(err);
 	}

---
base-commit: 98209c0af1b6728dbf0f9092b0c970016ad9faaf
change-id: 20261223-userptr-tlb-wait-06b50064a16f

Best regards,
--  
Rahul Kumar Rai <learn.rahul.rai@gmail.com>

