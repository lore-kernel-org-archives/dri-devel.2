Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 978A5606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 04:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=smail.nju.edu.cn header.i=@smail.nju.edu.cn header.a=rsa-sha256 header.s=iohv2404 header.b=elgujMV8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F2FF810E202;
	Fri, 11 Dec 2026 04:58:34 +0000 (UTC)
X-Greylist: delayed 338 seconds by postgrey-1.36 at gabe;
 Fri, 11 Dec 2026 04:58:28 UTC
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.209.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B692A10E202;
 Fri, 11 Dec 2026 04:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=smail.nju.edu.cn;
 s=iohv2404; t=1796965098;
 bh=QUQTFYZnc9o0PKVmcytr1F4R6zrTSlTj2dMJhFRgXqw=;
 h=From:To:Subject:Date:Message-ID:MIME-Version;
 b=elgujMV89ehfV6flHSw1gP8yn5I/B1ID1m6vx4oqrUEDmwMvfZy1iT3ZN8C5djb+Y
 mIGVl6kvKf42meMgBvWI445GRX+5xWP0WoWVb1ISf8C19JaWxSMcJZf04nkvKYXGAR
 ug2rh49eNa7fyjSlQTWPIC1RhpcouJDucDvCHm48=
X-QQ-mid: esmtpsz18t1796964729t8fd577d5
X-QQ-Originating-IP: fTqulPf5pxTcQqLYZJDUC/y3x/9SC5QCLb/s2KgG+4I=
Received: from hepeiyang-vm.wu.lxd ( [114.212.83.113])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Fri, 11 Dec 2026 12:52:07 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 11983653415504330521
EX-QQ-RecipientCnt: 12
From: Peiyang He <peiyang_he@smail.nju.edu.cn>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 stable@vger.kernel.org, Simona Vetter <simona@ffwll.ch>,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Peiyang He <peiyang_he@smail.nju.edu.cn>
Subject: [PATCH] drm/nouveau/uvmm: reject OP_MAP_SPARSE overlapping same-job
 OP_UNMAP
Date: Fri, 11 Dec 2026 12:51:37 +0800
Message-ID: <9AFF213AF8BB1CEC+20261211045137.2865420-1-peiyang_he@smail.nju.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:smail.nju.edu.cn:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: MMsP1bRL/869uMnDrViAL1a4O27ZSKC2FmAoUWMlQedXUmtovuADkQ6a
 UrGFkfRUe4iSlLEr9rnFjW8aI3Lb9VBGbDzVL0u/yzeSl2ZI6f7TCV//phn8de/VSXTBngn
 DlYifqtOCOWXPsgEgONzM5d/OorKQMGbbjPZ9FWIGUC2JOq3tZ4PViuNUqZjh5W2+DwHv0h
 YjNf8M8pqzitq8rm7495iF4v+h2jgYNZOBjbiKuUy+DKIHjZb5gkZhD7LI4C7varlegqrPK
 KitoyqroD5XtlrmVOhudYT7nmCOna55OcxhW3kWct0JYDLdiaqoMJOPDyILccqPHJJsrB6Q
 Q7Ko+PwpWZG2CBF8Z3OATrnverPNZg9mK8UJ0mG3FX3eQW/MVB7730gZMNa8waWLHJhjpC7
 uw6AvDZApwXOpqeWX50nAljGy4Q+dwmNYAEgR70Z75c4bL4l06LNsukvNR7PziMtmH/sKXg
 kSqYbV6tGXeukYnCi7eUcGIbhS8Eswoj716bJHYbzuqFr8kKj8ibZyQT2jxbpJOQbpJdHKi
 d7Sub9OoVfCqgHnrn++Or4X4d83Bme7V6JgSW+rQ32b+iYFoNI7eLosGoGJGmIQPV9cXx/8
 3pnXCSv0YvLYJgujeD00WCXkX4nnGThY1MmN9WRXCtyWSYzo7HoI2FSUCRuO3SL65uuL/qM
 Z+zkM+bnUFrthrFjISfR74q4zxCS2Jqf6ihVZPaiBbmNo0u7E7GEC6j4iZGAaXapkBrXY92
 RAwf79xv6awZE/wq6XXzQ/xFDDPoFt3PAbq7UHh9/JAcfLEC9hQtCGjij6ZnsBLWJOJPO8L
 gqDvwOKI0xIIf2edE4eCf1/H+caxv4MOg0UgpKKExQxBhHteLwO9I7hwCGlGkKbgxlNjSWv
 vrPzwOjcZ2YgUYuL2KRQqGEgxOX82QnGAHVlANSEH/hkapdNm8VxSyAm8uBBZvfRYnxSzP4
 pPkNSewoJ/Wwp632075D+DyVAtDpX8DfjlEACpXeVbhyPW9eKU3bcyx/HJRLxHqexBZAvPm
 MuyKbNndSQpmfSJXfA
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0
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

In nouveau_uvmm_bind_job_submit(), OP_UNMAP removes the target GPUVA
from drm_gpuvm immediately, while deferring the raw hardware unmap
nvif_vmm_raw_unmap() to run() and page table teardown
nvif_vmm_raw_put() to cleanup(). In contrast, OP_MAP_SPARSE
synchronously marks the range sparse via nouveau_uvmm_vmm_sparse_ref()
during submit().

When a single VM_BIND job contains an OP_UNMAP followed by an
overlapping OP_MAP_SPARSE, drm_gpuvm_interval_empty() already sees an
empty range, allowing OP_MAP_SPARSE to overwrite a covering PDE with
NVKM_VMM_PDE_SPARSE (ERR_PTR(-EBUSY)). When run() subsequently executes
the deferred OP_UNMAP, nvkm_vmm_iter() dereferences that sentinel PDE
as a struct nvkm_vmm_pt and causes a general protection fault.

Across separate jobs, bind_validate_map_sparse() already prevents this
by waiting for any in-flight job with an overlapping OP_UNMAP to
complete. However, it does not check preceding ops in the *current* job,
which is not yet on sched->job.list.head and cannot wait on itself.

Check preceding ops in the same job inside bind_validate_map_sparse()
and return -EINVAL if an OP_MAP_SPARSE overlaps an earlier OP_UNMAP.
This mirrors both the VA-range overlap check already used for cross-job
OP_UNMAP in bind_validate_map_sparse() and the existing handling of
dirty sparse regions, which waits across jobs in
bind_validate_map_common() and returns -EINVAL within the same job in
nouveau_uvmm_bind_job_submit().

Fixes: b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI")
Cc: stable@vger.kernel.org
Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>
---
Found during fuzzing with a tool built on top of Syzkaller.
We mannually wrote PoC and tested the bug is still present
in the latest nouveau code and confirmed the fix is valid.

Oops: general protection fault, probably for non-canonical address 0xdffffc0000000002: 0000 [#1] SMP KASAN NOPTI
KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
CPU: 0 UID: 0 PID: 9526 Comm: kworker/0:4 Not tainted 7.1.0 #47 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
Workqueue: nouveau_sched_wq_9865 drm_sched_run_job_work
RIP: 0010:nvkm_vmm_iter+0x7b5/0x21b0 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c:572
Code: df e8 3f 1e 38 fc 4c 89 3b eb 0c e8 f5 7a c9 fb eb 0d e8 ee 7a c9 fb 4c 8b b4 24 98 00 00 00 49 8d 5e 20 49 89 df 49 c1 ef 03 <43> 80 3c 2f 00 74 08 48 89 df e8 1c 1d 38 fc 48 8b 84 24 e0 00 00
RSP: 0018:ffffc9000a82f1e0 EFLAGS: 00010202
RAX: ffffffff85f8562b RBX: 0000000000000010 RCX: ffff888123d30000
RDX: 0000000000000000 RSI: 0000000000000001 RDI: 0000000000000006
RBP: ffffc9000a82f428 R08: 0000000000000000 R09: 0000000000000000
R10: dffffc0000000000 R11: fffffbfff1f7cc7f R12: ffffc9000a82f324
R13: dffffc0000000000 R14: fffffffffffffff0 R15: 0000000000000002
FS:  0000000000000000(0000) GS:ffff88826273e000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f3b78a20d58 CR3: 000000011ccb4000 CR4: 0000000000752ef0
PKRU: 55555554
Call Trace:
 <TASK>
 nvkm_vmm_ptes_unmap drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c:710 [inline]
 nvkm_vmm_raw_unmap+0x12b/0x150 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c:1878
 nvkm_uvmm_mthd_raw_unmap drivers/gpu/drm/nouveau/nvkm/subdev/mmu/uvmm.c:444 [inline]
 nvkm_uvmm_mthd_raw drivers/gpu/drm/nouveau/nvkm/subdev/mmu/uvmm.c:483 [inline]
 nvkm_uvmm_mthd+0x2fb9/0x43e0 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/uvmm.c:503
 nvkm_ioctl_path drivers/gpu/drm/nouveau/nvkm/core/ioctl.c:278 [inline]
 nvkm_ioctl+0x341/0x810 drivers/gpu/drm/nouveau/nvkm/core/ioctl.c:300
 nvif_object_ioctl drivers/gpu/drm/nouveau/nvif/object.c:46 [inline]
 nvif_object_mthd+0x2fb/0x420 drivers/gpu/drm/nouveau/nvif/object.c:127
 nvif_vmm_raw_unmap+0xf4/0x130 drivers/gpu/drm/nouveau/nvif/vmm.c:172
 nouveau_uvmm_sm+0x6a6/0x830 drivers/gpu/drm/nouveau/nouveau_uvmm.c:-1
 nouveau_uvmm_bind_job_run+0xbf/0x130 drivers/gpu/drm/nouveau/nouveau_uvmm.c:-1
 nouveau_job_run drivers/gpu/drm/nouveau/nouveau_sched.c:350 [inline]
 nouveau_sched_run_job+0x67/0xc0 drivers/gpu/drm/nouveau/nouveau_sched.c:364
 drm_sched_run_job_work+0x905/0xd00 drivers/gpu/drm/scheduler/sched_main.c:1268
 process_one_work kernel/workqueue.c:3314 [inline]
 process_scheduled_works+0xa83/0x14c0 kernel/workqueue.c:3397
 worker_thread+0x932/0xe20 kernel/workqueue.c:3478
 kthread+0x38d/0x480 kernel/kthread.c:436
 ret_from_fork+0x4f9/0xb50 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>

 drivers/gpu/drm/nouveau/nouveau_uvmm.c | 32 ++++++++++++++++++++++----
 1 file changed, 28 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_uvmm.c b/drivers/gpu/drm/nouveau/nouveau_uvmm.c
index 2026fe6b48c6..760a73bb2ee3 100644
--- a/drivers/gpu/drm/nouveau/nouveau_uvmm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_uvmm.c
@@ -1081,13 +1081,33 @@ bind_validate_op(struct nouveau_job *job,
 	return nouveau_uvmm_validate_range(uvmm, op->va.addr, op->va.range);
 }
 
-static void
-bind_validate_map_sparse(struct nouveau_job *job, u64 addr, u64 range)
+static int
+bind_validate_map_sparse(struct nouveau_job *job, struct bind_job_op *cur_op)
 {
+	struct nouveau_uvmm_bind_job *cur_job = to_uvmm_bind_job(job);
 	struct nouveau_sched *sched = job->sched;
 	struct nouveau_job *__job;
 	struct bind_job_op *op;
-	u64 end = addr + range;
+	u64 addr = cur_op->va.addr;
+	u64 end = addr + cur_op->va.range;
+
+	/* Reject creating a sparse region overlapping a preceding OP_UNMAP in
+	 * the same job: OP_UNMAP defers raw page table teardown to run() and
+	 * cleanup(), while OP_MAP_SPARSE synchronously marks PDEs/PTEs sparse
+	 * during submit().
+	 */
+	list_for_each_op(op, &cur_job->ops) {
+		if (op == cur_op)
+			break;
+
+		if (op->op == OP_UNMAP) {
+			u64 op_addr = op->va.addr;
+			u64 op_end = op_addr + op->va.range;
+
+			if (!(end <= op_addr || addr >= op_end))
+				return -EINVAL;
+		}
+	}
 
 again:
 	spin_lock(&sched->job.list.lock);
@@ -1110,6 +1130,8 @@ bind_validate_map_sparse(struct nouveau_job *job, u64 addr, u64 range)
 		}
 	}
 	spin_unlock(&sched->job.list.lock);
+
+	return 0;
 }
 
 static int
@@ -1171,7 +1193,9 @@ bind_validate_region(struct nouveau_job *job)
 		switch (op->op) {
 		case OP_MAP_SPARSE:
 			sparse = true;
-			bind_validate_map_sparse(job, op_addr, op_range);
+			ret = bind_validate_map_sparse(job, op);
+			if (ret)
+				return ret;
 			fallthrough;
 		case OP_MAP:
 			ret = bind_validate_map_common(job, op_addr, op_range,
-- 
2.43.0


