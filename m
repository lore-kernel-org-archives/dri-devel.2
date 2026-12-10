Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAD1606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 10:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=L0IkjBAX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB77D10E3F8;
	Thu, 10 Dec 2026 10:33:28 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 874B510FCA8
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796898800;
 bh=ZNK1QMy6qFl8OwDyuUc+DzvaJadxpHBxPQQaKj4XRRI=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=L0IkjBAXWURt9YRauWTtWLI74HF5yJGnZVocKOF8G217PIskakDzK6mIpfjEIyUp1
 UNpBQTqcFqWhYWte7qgYRFoGSdkzbjKrb+h0rwQlu9xfvt/IdkWDqJ6hGz2Mn6UMZh
 hHLMEyWH3pNJCP/RFIxZ+uTyNIR3w5MwimFBBQVb5ZyIP+NeDOfFQuGVlY21fcRkMi
 XTqg7Ig5v0okj3vep6Qz7EGoZ5+ig0jL8bhDuhbAhw08FVJH+GHI8WrSaUMtTDSllH
 HYFQcRbNNKMUbJ+zgEVRzr2gyQo4z61GhEqJ2Lcz8PUHQmzRwapXHa+3dfrAH9vM59
 ZLfrq1QfP5YVA==
Received: from fedora-25.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 849E417E0A07;
 Thu, 10 Dec 2026 11:33:20 +0100 (CET)
Date: Thu, 10 Dec 2026 11:33:16 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Guangliu Ding <guangliu.ding@nxp.com>
Cc: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, Xianzhong Li <xianzhong.li@nxp.com>
Subject: Re: [PATCH] drm/panthor: Serialize VM operations with MMU suspend
Message-ID: <20261210113316.74cb43b0@fedora-25.home>
In-Reply-To: <20261210-master-v1-1-64ce344db99b@nxp.com>
References: <20261210-master-v1-1-64ce344db99b@nxp.com>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Guangliu,

On Thu, 10 Dec 2026 17:54:15 +0800
Guangliu Ding <guangliu.ding@nxp.com> wrote:

> VM_BIND operations can execute while runtime suspend tears down the MMU
> address spaces.

Don't we have the same problem with a reset, where the reset might kick
in in the middle of a synchronous VM_BIND (async VM_BIND queues are
stopped before the reset, so we're at least good on that front).

> Stopping VM_BIND schedulers across suspend is unsuitable:
> bind requests do not acquire a runtime PM reference, so queued operations
> can remain blocked until another user resumes the GPU. Scheduler control
> also does not cover synchronous VM_BIND operations.

It's not entirely clear to me what the problem is if a VM gets evicted
in the middle of a VM_BIND. panthor_mmu_as_disable()) will force a
flush and unlock the range (the UNLOCK should probably happen after the
UPDATE, to make sure we don't let accesses go through in that short
period of time where the page table might not be entirely up-to-date).
When the map/unmap operation (sync or async) gets to
panthor_vm_unlock_region(), it should see a non-resident VM and skip
the unlock. Can you elaborate a bit on what the problem is, maybe with
a sequence showing exactly what the race is about?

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
> ---
> Runtime suspend can tear down MMU address spaces while a synchronous or
> asynchronous VM_BIND is updating page tables. This patch serializes
> VM_BIND with address-space teardown without stopping the bind queues.
> ---
>  drivers/gpu/drm/panthor/panthor_mmu.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_mmu.c b/drivers/gpu/drm/panthor/panthor_mmu.c
> index 0e2ba526e57a..6485920aa546 100644
> --- a/drivers/gpu/drm/panthor/panthor_mmu.c
> +++ b/drivers/gpu/drm/panthor/panthor_mmu.c
> @@ -102,6 +102,14 @@ struct panthor_mmu {
>  		/** @vm.list: List containing all VMs. */
>  		struct list_head list;
>  
> +		/**
> +		 * @vm.op_sem: Serialize VM_BIND operations against AS teardown.
> +		 *
> +		 * Take the read side before the per-VM op_lock and the write
> +		 * side before as.slots_lock in suspend.
> +		 */
> +		struct rw_semaphore op_sem;

I would name that one suspend_lock since that's what you're trying to
protect against.

Regards,

Boris

> +
>  		/** @vm.reset_in_progress: True if a reset is in progress. */
>  		bool reset_in_progress;
>  
> @@ -1930,10 +1938,15 @@ static irqreturn_t panthor_mmu_irq_threaded_handler(int irq, void *data)
>   * get flushed to the main memory, and no further access to these VMs are
>   * possible.
>   *
> + * Serialize AS teardown with both synchronous and asynchronous VM_BIND
> + * operations. Once the slots are released, VM_BIND can update software page
> + * tables without waking the GPU.
> + *
>   * We also suspend the MMU IRQ.
>   */
>  void panthor_mmu_suspend(struct panthor_device *ptdev)
>  {
> +	down_write(&ptdev->mmu->vm.op_sem);
>  	mutex_lock(&ptdev->mmu->as.slots_lock);
>  	for (u32 i = 0; i < ARRAY_SIZE(ptdev->mmu->as.slots); i++) {
>  		struct panthor_vm *vm = ptdev->mmu->as.slots[i].vm;
> @@ -1945,6 +1958,7 @@ void panthor_mmu_suspend(struct panthor_device *ptdev)
>  		}
>  	}
>  	mutex_unlock(&ptdev->mmu->as.slots_lock);
> +	up_write(&ptdev->mmu->vm.op_sem);
>  
>  	panthor_irq_suspend(&ptdev->mmu->irq);
>  }
> @@ -2759,6 +2773,7 @@ panthor_vm_exec_op(struct panthor_vm *vm, struct panthor_vm_op_ctx *op,
>  	if (op_type == DRM_PANTHOR_VM_BIND_OP_TYPE_SYNC_ONLY)
>  		return 0;
>  
> +	down_read(&vm->ptdev->mmu->vm.op_sem);
>  	mutex_lock(&vm->op_lock);
>  	vm->op_ctx = op;
>  
> @@ -2801,6 +2816,7 @@ panthor_vm_exec_op(struct panthor_vm *vm, struct panthor_vm_op_ctx *op,
>  
>  	vm->op_ctx = NULL;
>  	mutex_unlock(&vm->op_lock);
> +	up_read(&vm->ptdev->mmu->vm.op_sem);
>  
>  	return ret;
>  }
> @@ -3443,6 +3459,7 @@ int panthor_mmu_init(struct panthor_device *ptdev)
>  		return ret;
>  
>  	INIT_LIST_HEAD(&mmu->vm.list);
> +	init_rwsem(&mmu->vm.op_sem);
>  	ret = drmm_mutex_init(&ptdev->base, &mmu->vm.lock);
>  	if (ret)
>  		return ret;
> 
> ---
> base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
> change-id: 20261210-master-f65626eaad3f
> 
> Best regards,
> --  
> Guangliu Ding <guangliu.ding@nxp.com>
> 

