Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053B4606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=qRjQdqLV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CF4B112F2D;
	Thu, 17 Dec 2026 10:59:57 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9240C10EE58
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:59:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797505190;
 bh=2NtORBgzIr46OqseYjVeNhkDKja7PHRvL97czRC5s20=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=qRjQdqLVD1oWqGRDwlOiLt+ttiew6/XAo7IgxAMEAz8Zk2EjdrYm9uNEdU2Tau10y
 6lFpy0SlsN6EdHkS4sz9QuDwYsizVYP+DQvojQ1z14DgURtVZkCWCU1AZOi5VEcjSz
 Y34qByRY1pfmNdCp73n1exCdURi/ZkGclPfqpSDJ6jHxDihCsgHeU9SFmNdpZXfypR
 KPctpw2FtHiC0a7wTdx/dNjkjJ5maX4k3pQk5bN5UJd+ekAl9+5X0kHrc9sYDaECxK
 rUAIxrx7zTdaNoTO4krv3/Hy7HTwJHGdZ9PzPWqRXnbCNMRoZwr1VeVGd3e5y5Ii2s
 8Gpc6J7+IgN0A==
Received: from laura.lan (unknown [100.64.0.215])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: laura.nao)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 67C4A17E0183;
 Thu, 17 Dec 2026 11:59:49 +0100 (CET)
From: Laura Nao <laura.nao@collabora.com>
To: liviu.dudau@arm.com
Cc: akash.goel@arm.com, aliceryhl@google.com, boris.brezillon@collabora.com,
 chris.diamand@arm.com, daniel.almeida@collabora.com,
 dri-devel@lists.freedesktop.org, florent.tomasin@arm.com,
 karunika.choo@arm.com, laura.nao@collabora.com,
 linux-kernel@vger.kernel.org, lukas.zapolskas@arm.com,
 rust-for-linux@vger.kernel.org, steven.price@arm.com
Subject: Re: [RFC PATCH 5/5] drm/panthor: Add support for FW2.0
Date: Thu, 17 Dec 2026 11:59:37 +0100
Message-Id: <20261217105937.37473-1-laura.nao@collabora.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <ayMYBmVjxaKoVVBN@e142607>
References: <ayMYBmVjxaKoVVBN@e142607>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 00:00, Liviu Dudau wrote:
> On Wed, Dec 16, 2026 at 04:48:00PM +0100, Laura Nao wrote:
>> Hi Liviu,
>
> Hi Laura,
>
>>
>> On 12/11/26 18:35, Liviu Dudau wrote:
>>> ...
>>> diff --git a/drivers/gpu/drm/panthor/panthor_fw.c b/drivers/gpu/drm/panthor/panthor_fw.c
>>> index 1528488f7a669..a94e1bb254e79 100644
>>> --- a/drivers/gpu/drm/panthor/panthor_fw.c
>>> +++ b/drivers/gpu/drm/panthor/panthor_fw.c
>>> ...
>>> +/**
>>> + * panthor_fw_alloc_ctx_syncbuf() - Allocate a context-specific sync buffer.
>>> + * @ptdev: Device
>>> + * @vm: VM for which the sync buffer is allocated.
>>> + * @size: size of the buffer.
>>> + *
>>> + * Newer GPU firmware uses a pool of sync blocks from where sync objects
>>> + * can be allocated. The blocks are of fixed sizes: each new block is
>>> + * double the size of the previous block, with block zero being the
>>> + * size of the FW page size.
>>> + *
>>> + * We use the drm_mm code to allocate addresses for sync buffers.
>>> + *
>>> + * Return: A valid pointer in case of success, an ERR_PTR() otherwise.
>>> + */
>>> +struct panthor_kernel_bo *
>>> +panthor_fw_alloc_ctx_syncbuf(struct panthor_device *ptdev,
>>> +			     struct panthor_vm *vm,
>>> +			     size_t size)
>>> +{
>>> +	struct panthor_fw_context *ctx;
>>> +	struct panthor_vm *fw_vm = panthor_fw_vm(ptdev);
>>> +	u32 block_size = panthor_fw_page_size(ptdev);
>>> +	u8 fw_type = panthor_fw_get_type(ptdev);
>>> +	struct panthor_kernel_bo *kbo = NULL;
>>> +	u32 ctx_id = panthor_vm_ctxid(vm);
>>> +	struct panthor_kernel_bo *buf;
>>> +	int ret, idx;
>>> +
>>> +	if (fw_type == 1) {
>>> +		buf = panthor_kernel_bo_create(ptdev, vm, size,
>>> +					       DRM_PANTHOR_BO_NO_MMAP,
>>> +					       DRM_PANTHOR_VM_BIND_OP_MAP_NOEXEC |
>>> +					       DRM_PANTHOR_VM_BIND_OP_MAP_UNCACHED,
>>> +					       false, PANTHOR_VM_KERNEL_AUTO_VA,
>>> +					       "Group sync objects");
>>> +		if (IS_ERR(buf))
>>> +			return buf;
>>> +
>>> +		ret = panthor_kernel_bo_vmap(buf);
>>> +		if (ret) {
>>> +			panthor_kernel_bo_destroy(buf);
>>> +			return ERR_PTR(ret);
>>> +		}
>>> +
>>> +		memset(buf->kmap, 0, size);
>>> +
>>> +		return buf;
>>> +	} else if (fw_type != 2)
>>> +		return ERR_PTR(-EINVAL);
>>> +
>>> +	ctx = panthor_fw_get_ctx_iface(ptdev, ctx_id);
>>> +	if (!ctx)
>>> +		return ERR_PTR(-EINVAL);
>>> +
>>> +	buf = kzalloc_obj(*buf);
>>> +	if (!buf)
>>> +		return ERR_PTR(-ENOMEM);
>>> +
>>> +	/* generate an offset for the sync buffer */
>>> +	mutex_lock(&ctx->sync_buf_lock);
>>> +	ret = drm_mm_insert_node_in_range(&ctx->sync_mm, &buf->va_node, size, 0, 0,
>>> +					  0, SZ_4G, DRM_MM_INSERT_LOW);
>>> +	mutex_unlock(&ctx->sync_buf_lock);
>>> +
>>> +	if (ret) {
>>> +		kfree(buf);
>>> +		drm_err(&ptdev->base, "Failed to alloc %lu address space: %d", size, ret);
>>> +		return ERR_PTR(ret);
>>> +	}
>>> +
>>> +	/* find in which bucket of sync buffers this node belongs */
>>> +	idx = get_syncbuf_idx(buf->va_node.start, block_size);
>>> +	if (idx < 0) {
>>> +		ret = idx;
>>> +		goto err_syncbuf_idx;
>>> +	}
>>> +
>>> +	kbo = ctx->sync_buffers[idx];
>>> +
>>> +	if (!kbo) {
>>> +		u32 buf_size = (1 << idx) * block_size;
>>> +		struct panthor_gem_object *bo;
>>> +
>>> +		kbo = panthor_kernel_bo_create(ptdev, fw_vm, buf_size,
>>> +					       DRM_PANTHOR_BO_NO_MMAP,
>>> +					       DRM_PANTHOR_VM_BIND_OP_MAP_NOEXEC |
>>> +					       DRM_PANTHOR_VM_BIND_OP_MAP_UNCACHED,
>>> +					       false, PANTHOR_VM_KERNEL_AUTO_VA,
>>> +					       "VM sync buffers");
>>> +		if (IS_ERR(kbo)) {
>>> +			panthor_fw_free_ctx_syncbuf(ptdev, vm, buf);
>>> +			return ERR_CAST(kbo);
>>> +		}
>>> +
>>> +		ret = panthor_kernel_bo_vmap(kbo);
>>> +		if (ret) {
>>> +			panthor_kernel_bo_destroy(kbo);
>>> +			goto err_syncbuf_idx;
>>> +		}
>>> +
>>> +		memset(kbo->kmap, 0, buf_size);
>>> +		bo = to_panthor_bo(kbo->obj);
>>> +		dma_sync_sgtable_for_device(ptdev->base.dev, bo->dmap.sgt, DMA_TO_DEVICE);
>>> +		ctx->sync_buffers[idx] = kbo;
>>> +
>>> +		if (fw_type == 2) {
>>> +			/* Update FW2.0 about the new blocks */
>>> +			struct panthor_fw_ctx_input_iface *ctx_input = ctx->bo->kmap;
>>> +
>>> +			ctx_input->sync_buf_n[idx] = panthor_kernel_bo_gpuva(kbo);
>>> +			ctx_input->sync_blk_count += (1 << idx);
>>> +		}
>>> +	}
>>> +
>>> +	buf->kmap = kbo->kmap + (buf->va_node.start - ((1UL << idx) - 1) * block_size);
>>> +	return buf;
>>> +
>>> +err_syncbuf_idx:
>>> +	panthor_fw_free_ctx_syncbuf(ptdev, vm, buf);
>>> +	return ERR_PTR(ret);
>>> +}
>>> +
>>
>> On FWv2, panthor_fw_alloc_ctx_syncbuf() reserves a va_node from         
>> ctx->sync_mm. That range is backed by context sync buffers created in   
>> the FW VM and cached in ctx->sync_buffers[idx] (nothing is mapped on the 
>> group's VM). However, panthor_queue_get_syncwait_obj()  still looks the 
>> address up in the group's VM (panthor_vm_get_bo_for_va(group->vm,...)) 
>> so it doesn't return a BO. As a consequence,
>> panthor_queue_eval_syncwait() returns -EINVAL. sync_upd_work() will     
>> print a warning but it will still unblock the queue.                    
>>                                                                         
>> Running panthor_group is probably not enough to trigger this, as        
>> group_submit doesn't block on a SYNC_WAIT.
>
> You are right! During the development I've mostly focused on the kernel
> side where I've made sure that syncobjs are used correctly and missed
> the problem with the syncwait call. I guess I need to special case
> that one as well.
>
> I agree group_submit is not enough for testing, I'm adding a panthor_sync
> igt test as well for my development environment.
>
>>                                                                         
>> We probably need a way to look the address up in ctx->sync_buffers for  
>> FWv2, keeping the user VM lookup for ordinary user BOs.
>
> Yes, in FWv2 all sync objects are now in the firmware address space (well,
> they are offsets, but still).
>
>>
>>> ...
>>> diff --git a/drivers/gpu/drm/panthor/panthor_sched.c b/drivers/gpu/drm/panthor/panthor_sched.c
>>> index aa32820f97819..0d7abf33efbdf 100644
>>> --- a/drivers/gpu/drm/panthor/panthor_sched.c
>>> +++ b/drivers/gpu/drm/panthor/panthor_sched.c
>>> ...
>>> @@ -1979,8 +2192,28 @@ group_unbind_locked(struct panthor_group *group)
>>>  	if (cancel_work(&group->tiler_oom_work))
>>>  		group_put(group);
>>>  
>>> -	for (u32 i = 0; i < group->queue_count; i++)
>>> +	for (u32 i = 0; i < group->queue_count; i++) {
>>> +		struct panthor_queue *queue = group->queues[i];
>>> +
>>> +		if (fw_type == 2) {
>>> +			queue->insert = queue->iface.input->insert;
>>> +			queue->extract = queue->iface.output->extract;
>>> +			queue->iface.input = NULL;
>>> +			queue->iface.output = NULL;
>>> +		}
>>>  		group->queues[i]->doorbell_id = -1;
>>> +	}
>>> +
>>> +	if (fw_type == 2) {
>>> +		panthor_kernel_bo_destroy(group->protm_suspend_hw_buf);
>>> +		group->protm_suspend_hw_buf = NULL;
>>> +		panthor_kernel_bo_destroy(group->suspend_hw_buf);
>>> +		group->suspend_hw_buf = NULL;
>>> +	}
>>> +	panthor_kernel_bo_destroy(group->protm_suspend_buf);
>>> +	group->protm_suspend_buf = NULL;
>>> +	panthor_kernel_bo_destroy(group->suspend_buf);
>>> +	group->suspend_buf = NULL;
>>
>> suspend_buf/protm_suspend_buf are now created on group bind and 
>> destroyed on group unbind, regardless of the FW version. I wonder if we 
>> should keep the previous behavior for FWv1 (allocate at group creation, 
>> destroy on group release). Otherwise, when the group is suspended and 
>> unbound, the group's state saved in the buffer is destroyed and on 
>> resume the FW restores from a newly allocated buffer. Am I missing 
>> something?
>
> No, you're not missing much. TBH, I've moved the code there during development
> as it was easier to manage the CTX_INPUT allocations, but I think I can move
> it back to group creation/destruction.
>

Yeah, if I understand correctly on resume we only need to remap the same
memory at the new slot's VA. So I think we can create/destroy the buffer 
at group creation/release (as it was on FWv1), unmap on suspend and 
remap at the new slot's address on resume.

>>
>>> ...  
>>>  int panthor_sched_init(struct panthor_device *ptdev)
>>>  {
>>> -	struct panthor_fw_global_iface *glb_iface = panthor_fw_get_glb_iface(ptdev);
>>> -	struct panthor_fw_csg_iface *csg_iface = panthor_fw_get_csg_iface(ptdev, 0);
>>> -	struct panthor_fw_cs_iface *cs_iface = panthor_fw_get_cs_iface(ptdev, 0, 0);
>>>  	struct panthor_scheduler *sched;
>>>  	u32 gpu_as_count, num_groups;
>>>  	int prio, ret;
>>> @@ -4102,10 +4375,11 @@ int panthor_sched_init(struct panthor_device *ptdev)
>>>  	if (!sched)
>>>  		return -ENOMEM;
>>>  
>>> -	/* The highest bit in JOB_INT_* is reserved for globabl IRQs. That
>>> -	 * leaves 31 bits for CSG IRQs, hence the MAX_CSGS clamp here.
>>> +	/* For now we clamp the maximum number of groups to MAX_CSGS, even
>>> +	 * if the firmware supports more groups, to keep backwards
>>> +	 * compatibility with user space.
>>>  	 */
>>> -	num_groups = min_t(u32, MAX_CSGS, glb_iface->control->group_num);
>>> +	num_groups = min_t(u32, MAX_CSGS, panthor_fw_get_num_groups(ptdev));
>>>
>>
>> Wrt scheduling on FWv2, I wonder whether we could simplify things a bit.
>> If I understand correctly, FWv2 can handle many more groups at a time 
>> than FWv1 so it doesn't require the same tick logic. The implementation
>> here still limits the scheduler to 16 CSG slots/31 CSG interfaces and 
>> keeps the tick. Given FWv2's higher limit, would it make sense to raise 
>> these limits and simply fail group creation when slots run out? and 
>> reintroduce the tick logic later if more groups are needed.
>> Groups could then stay bound to a CSG for their whole lifetime (programmed
>> on creation/freed on destruction), and submission would just be writing 
>> the ring buffer and ringing the doorbell.
>
> Yes, once the dust settles we should increase the limits (or, my preference,
> remove them and just fail when we can't allocate slots on FWv1). It was
> easier for me to test with user space that had baked-in limits I did not
> violate, that's why I've kept it for now.
>
>>
>> Other parts would need adjusting (e.g. suspend/resume, AS ID limit) and 
>> I may be missing other constraints, but this could give a simpler 
>> implementation that delegates scheduling to the FW.
>
> AS ID is still limited to 8.
>
>> [...]  Would this be 
>> feasible as a simpler first iteration?
>
> I'm not sure what you're referring to here.
>

I just meant I don't know how easy it would be to rework the current
implementation and achieve that on v1 (after this rfc), as I haven't 
looked into all the implications of raising the slot limit yet. But 
since the goal is to delegate scheduling to the FW, I think it's worth
exploring.

Best,

Laura
