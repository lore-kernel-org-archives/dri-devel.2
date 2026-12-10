Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9288606A686
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:08:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SUTNbELM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3298C10E223;
	Thu, 10 Dec 2026 10:08:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A054810E223
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:08:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BF3AA60D8E;
 Thu, 10 Dec 2026 10:08:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6463E1F0092B;
 Thu, 10 Dec 2026 10:08:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796897303;
 bh=44kV3LwnytDWPwj0eOenf1+WXi5BATmHmpoyrzAjXFE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SUTNbELMxtzkhi/N1FBIkGURhag2c7D5dUl48a9hxK3WCk7ifBbObLJkqHtiXWsOX
 9c3RE4pnPaZ+/xR5tuei+VgLXq9rpJ7R+7IWNc1fFXLoyzneTwLfmTPDsYc29fhUDj
 Nqx897NGIkzSYoUB1rcdIDbtdRw27RYeKE0yqj+EZBdf0FvsX3UTRJrfhGfGQrVhhT
 /fVqn3WrIUDPzbS44O10AWjGrlyR6ieIb7vlPrYmOKoaCSNATGjJ9b8ltyd1aQVGu1
 98H5/H89X7jSgigVBKe7AT0J1NVd15sXS/Duc+Kqu82r/Nm8fsRcdn9fKjzM5DUaT4
 do0RCTzbTGVNA==
Message-ID: <sashiko-outbox-260744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/panthor: Serialize VM operations with MMU suspend
To: "Guangliu Ding" <guangliu.ding@nxp.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-master-v1-1-64ce344db99b@nxp.com>
References: <20261210-master-v1-1-64ce344db99b@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 10:08:22 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/panthor: unconditional op_sem in panthor_vm_exec_op()
  stalls suspend/bind
- [Medium] drm/panthor: redundant op_sem stalls suspend and VM_BIND
  behind PT walks
- [Low] drm/panthor: missing Fixes trailer on MMU suspend race fix
  commit
--

commit 71d292ccdb0d5d233c90b896e6294c86a4d3f71e
Author: Guangliu Ding <guangliu.ding@nxp.com>

> drm/panthor: Serialize VM operations with MMU suspend
>
> VM_BIND operations can execute while runtime suspend tears down the MMU
> address spaces. Stopping VM_BIND schedulers across suspend is unsuitable:
> bind requests do not acquire a runtime PM reference, so queued operations
> can remain blocked until another user resumes the GPU. Scheduler control
> also does not cover synchronous VM_BIND operations.
>
> Add an MMU-wide read/write semaphore to serialize VM operations against
> AS teardown. Take the read side around map/unmap execution, before the
> per-VM operation mutex, and the write side during MMU suspend, before
> the AS slots mutex.
>
> Release the write side after the AS slots have been disabled and
> released. This allows VM_BIND operations to continue updating software
> page tables while the GPU is suspended, without requiring a resume.
> Leave GPU reset scheduler handling unchanged.
>
> Assisted-by: Github-Copilot:gpt-6.1-sol
> Signed-off-by: Guangliu Ding <guangliu.ding@nxp.com>
> Signed-off-by: Xianzhong Li <xianzhong.li@nxp.com>

[Severity: Low]
This looks like a bug fix for the race between VM_BIND and MMU suspend.
Should this include a Fixes tag, such as:

  Fixes: 647810ec2476 ("drm/panthor: Add the MMU/VM logical block")

or, if specifically targeting the split lock/unlock region window:

  Fixes: 6e2d3b3e8589 ("drm/panthor: Add support for atomic page table upda=
tes")

> diff --git a/drivers/gpu/drm/panthor/panthor_mmu.c b/drivers/gpu/drm/pant=
hor/panthor_mmu.c
> index 0e2ba526e57ae..6485920aa5464 100644
> --- a/drivers/gpu/drm/panthor/panthor_mmu.c
> +++ b/drivers/gpu/drm/panthor/panthor_mmu.c

[ ... ]

> @@ -1930,10 +1938,15 @@ static irqreturn_t panthor_mmu_irq_threaded_handl=
er(int irq, void *data)
>   * get flushed to the main memory, and no further access to these VMs are
>   * possible.
>   *
> + * Serialize AS teardown with both synchronous and asynchronous VM_BIND
> + * operations. Once the slots are released, VM_BIND can update software =
page
> + * tables without waking the GPU.
> + *
>   * We also suspend the MMU IRQ.
>   */
>  void panthor_mmu_suspend(struct panthor_device *ptdev)
>  {
> +	down_write(&ptdev->mmu->vm.op_sem);
>  	mutex_lock(&ptdev->mmu->as.slots_lock);
>  	for (u32 i =3D 0; i < ARRAY_SIZE(ptdev->mmu->as.slots); i++) {
>  		struct panthor_vm *vm =3D ptdev->mmu->as.slots[i].vm;
> @@ -1945,6 +1958,7 @@ void panthor_mmu_suspend(struct panthor_device *ptd=
ev)
>  		}
>  	}
>  	mutex_unlock(&ptdev->mmu->as.slots_lock);
> +	up_write(&ptdev->mmu->vm.op_sem);
> =20
>  	panthor_irq_suspend(&ptdev->mmu->irq);
>  }

[Severity: Medium]
Is ptdev->mmu->vm.op_sem needed here, or does it duplicate existing
synchronization while stalling suspend behind software page-table walks?

Every MMIO access reachable from panthor_vm_exec_op()
(panthor_vm_lock_region(), panthor_vm_unlock_region(), and
panthor_vm_declare_unusable()) already takes as.slots_lock and checks
vm->as.id >=3D 0, while the page-table walk in between only updates host
memory.

Mid-operation AS teardown under as.slots_lock is already handled by
commit 276e411604b3 ("drm/panthor: Unlock the locked region before
disabling an AS"), which unlocks any pending locked region in
panthor_mmu_as_disable().  panthor_vm_active() also evicts idle LRU VMs
under as.slots_lock without holding op_lock or op_sem, and takes
vm->op_lock before re-binding a VM on resume.

Waiting on op_sem here forces runtime suspend, concurrent
panthor_device_resume_and_get() callers, and unrelated VMs' VM_BIND
operations to stall behind in-flight software page-table walks.

[ ... ]

> @@ -2759,6 +2773,7 @@ panthor_vm_exec_op(struct panthor_vm *vm, struct pa=
nthor_vm_op_ctx *op,
>  	if (op_type =3D=3D DRM_PANTHOR_VM_BIND_OP_TYPE_SYNC_ONLY)
>  		return 0;
> =20
> +	down_read(&vm->ptdev->mmu->vm.op_sem);
>  	mutex_lock(&vm->op_lock);
>  	vm->op_ctx =3D op;

[Severity: Medium]
If op_sem is kept, does taking it unconditionally before vm->op_lock
cause avoidable runtime PM and cross-VM VM_BIND stalls?

A reader sleeping on vm->op_lock (for instance behind debugfs
show_vm_gpuvas()) or walking page tables for an unbound VM (vm->as.id < 0)
holds op_sem across the entire wait and walk.  When the 50 ms runtime
autosuspend triggers panthor_mmu_suspend(), down_write() blocks until
those readers drain, rwsem writer fairness blocks newly arriving VM_BIND
calls on all other VMs, and GPU job submissions calling
panthor_device_resume_and_get() in queue_run_job() stall behind
RPM_SUSPENDING.  Concurrent binds across VMs also pay two extra atomic
updates on the shared op_sem cacheline even for unbound VMs.

Acquiring vm->op_lock first (matching panthor_vm_active()) and skipping
op_sem when vm->as.id < 0 would avoid holding op_sem across vm->op_lock
waits and eliminate suspend stalls and cacheline contention for unbound
VMs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-master-v1-=
1-64ce344db99b@nxp.com?part=3D1
