Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9BC2606A33B
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=cWdmII+s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29A7510E057;
	Mon, 30 Nov 2026 17:17:38 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9316310E057
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 17:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1796059050;
 bh=iFVIfutW7wI5Bqtd0zm+Az/7j8J9bpRRiLe+kl9RXvk=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=cWdmII+savXYCqZA4LJNKIVv9cdmbLiBAmZVc6mH0L9ezxzCKCBqMdx6BIyS/j0rY
 nmkhGriVJj6UKfxrTR+xEJJzTjQiQpn1Si38PsIn+Hm7VKrUJAbW431NAMMp/exPBV
 BIsDOPcsmfJ54HpswulgT3aVGpF1S3qH4omGwN4s1wygd6ZB2a1LKs06M+6/3TenPz
 bnu/NLoSFkfVPg3WaidlGvVc0/Ne7hfmMsjNBAWJdW7NL8UD8Maq93rnZzgijVq3gw
 F490+jsGy+Vd1DSy7RNMHHpjMZoera2eVezd7toBE34flmQ4Z7EN3bvrO3ht+W+lfV
 xTK7wIsHLVW/g==
Received: from fedora1.home (unknown [100.64.0.11])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: bbrezillon)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 4754417E04DD;
 Mon, 30 Nov 2026 18:17:29 +0100 (CET)
Date: Mon, 30 Nov 2026 18:17:20 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Ketil Johnsen <ketil.johnsen@arm.com>
Cc: Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>, Chris Diamand
 <chris.diamand@arm.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Daniel Almeida
 <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org, Florent Tomasin <florent.tomasin@arm.com>,
 Paul Toadere <paul.toadere@arm.com>, Samuel Percival
 <samuel.percival@arm.com>
Subject: Re: [PATCH v5 05/13] drm/panthor: Add support for entering and
 exiting protected mode
Message-ID: <20261130181720.62e9b252@fedora1.home>
In-Reply-To: <20261116112601.3483649-6-ketil.johnsen@arm.com>
References: <20261116112601.3483649-1-ketil.johnsen@arm.com>
 <20261116112601.3483649-6-ketil.johnsen@arm.com>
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ketil,

Just a few drive-by comments to start with. I'll try to do a more
extensive review of this patch tomorrow.

On Mon, 16 Nov 2026 12:25:53 +0100
Ketil Johnsen <ketil.johnsen@arm.com> wrote:

> +
> +static bool protm_block_timeout(struct panthor_vm *vm)
> +{
> +	/* Blocking of protected mode needs some explanation.
> +	 *
> +	 * GPU behavior we try to handle:
> +	 * - Issuing MMU/AS commands during protm will have no effect.
> +	 * - Exit of protm will resume normal work execution automatically.
> +	 *
> +	 * We do not want to block VM operations just because we are in protm.
> +	 * Process N being blocked from mapping memory just because process P
> +	 * is running in protm is seemingly unfair, so we want to avoid that.
> +	 *
> +	 * We also do not want to unschedule normal groups each time we enter
> +	 * protm. This would just add latency before these groups can resume
> +	 * execution after protm exit. We want GPU to resume this automatically.
> +	 *
> +	 * Combining our desires with the GPU protm limitations is challenging,
> +	 * but this is how we are doing it:
> +	 *
> +	 * - Before every affected MMU/AS operations, we block the scheduler/GPU
> +	 *   from entering protm.
> +	 * - If the GPU is not in protm, then we proceed as normal.
> +	 * - If the GPU is in protm (or about to enter, or have just exited),
> +	 *   then we proceed with additional logic. This is what we try to
> +	 *   handle right here in this function.
> +	 *   - Processes which execute work in protm will preempt protm (itself).
> +	 *     Preemption is not ideal, but it mainly affects itself.
> +	 *   - Processes which do not execute work in protm, but have an active
> +	 *     AS, will insert an empty page table (TRANSTAB) before continuing.
> +	 *     - Continuing will potentially issue AS commands which will be
> +	 *       ignored, but that is fine in this case.
> +	 *     - We use the page fault handler to restore the correct page
> +	 *       table. We should only see this once GPU have exited protm and
> +	 *       resumed execution of normal work.
> +	 *   - Processes with no active AS will need no further consideration,
> +	 *     since VM ops to these will never touch the GPU HW anyway.

I wonder if this could be documented in a more central place, so we can
refer to this explanation in other places (like in the fault handler
where we test against the empty page table, with no further explanation
on why this is done).

> +	 */
> +
> +	enum protm_block_result res;
> +
> +	res = panthor_sched_protm_block_timeout(vm->ptdev, vm);
> +	if (res == PROTM_BLOCK_ERROR)
> +		return false;
> +
> +	if (res == PROTM_BLOCK_DORMANT)
> +		panthor_mmu_set_empty_pt(vm);
> +
> +	return true;
> +}
> +

[...]

> @@ -1847,6 +1927,79 @@ static void panthor_vm_unlock_region(struct panthor_vm *vm)
>  	mutex_unlock(&ptdev->mmu->as.slots_lock);
>  }
>  
> +static bool handle_as_fault_locked(struct panthor_device *ptdev, u32 as)
> +{
> +	struct panthor_mmu *mmu = ptdev->mmu;
> +	struct panthor_vm *vm = mmu->as.slots[as].vm;
> +	struct io_pgtable_cfg *cfg;
> +	u64 actual_transtab;
> +	u32 empty_transtab_low;
> +	u32 cur_transtab_low;
> +	int ret;
> +
> +	lockdep_assert_held(&ptdev->mmu->as.slots_lock);
> +
> +	if (!vm)
> +		return false;
> +
> +	cfg = &io_pgtable_ops_to_pgtable(vm->pgtbl_ops)->cfg;
> +	actual_transtab = cfg->arm_lpae_s1_cfg.ttbr;
> +	empty_transtab_low = (u32)(actual_transtab + vm->empty_transtab_offset);
> +	cur_transtab_low = gpu_read(mmu->iomem, AS_TRANSTAB(as));
> +
> +	if (cur_transtab_low != empty_transtab_low)
> +		return false;

We probably need a comment pointing the reader to the detailed
explanation of how it works (which you wrote already, it just needs to
refer to it).

> +
> +	gpu_write(mmu->iomem, AS_TRANSTAB(as), (u32)actual_transtab);
> +	ret = as_send_cmd_and_wait(ptdev, as, AS_COMMAND_UPDATE);

Is there something preventing a LOCK/UNLOCK AS sequence from crossing a
PROTM mode transition? If not, I think we should re-apply any pending
lock here before updating the AS.

> +
> +	return ret ? false : true;
> +}
> +

[...]

> +enum protm_block_result
> +panthor_sched_protm_block_timeout(struct panthor_device *ptdev,
> +				  struct panthor_vm *vm)
> +{
> +	struct panthor_scheduler *sched = ptdev->scheduler;
> +	int ret;
> +
> +	if (!sched)
> +		return PROTM_BLOCK_NORMAL;
> +
> +	down_read(&sched->protm.lock);
> +
> +	if (!sched->protm.active_group)
> +		return PROTM_BLOCK_NORMAL; /* All good, we are in normal mode */
> +
> +	/* We will only exit protected mode for the passed vm and the MCU VM.
> +	 * Other VMs have no active CSG work, so MMU updates can proceed,
> +	 * although with special caution (delayed updates)!
> +	 */
> +	if (sched->protm.active_group->vm != vm && !panthor_vm_for_mcu(vm))
> +		return PROTM_BLOCK_DORMANT; /* Specified VM can proceed, with caution. */

You can drop the comment next to `return PROTM_BLOCK_DORMANT;` since
it's all explained detailed in the comment before the if (). In
general, I'm not a huge fan of this "mix code and comment on the same
line" pattern.

> +
> +	/* Give GPU a chance to finish ongoing protm work by itself */
> +	ret = panthor_fw_protm_exit_wait(ptdev, 5);
> +	if (!ret)
> +		return PROTM_BLOCK_NORMAL; /* All good, we are back to normal mode */
> +
> +	/* We do not want this function to fail, because that can lead to
> +	 * innocent processes failing. That is why we wait up to 2x the job
> +	 * timeout for GPU to exit protm here. This shall cover the worst case
> +	 * where protm work hangs and we must rely on job timeout to recover.
> +	 */
> +	ret = panthor_fw_protm_exit(ptdev, JOB_TIMEOUT_MS << 1);
> +	if (ret)
> +		up_read(&sched->protm.lock);

We've been discussing a synchronization mechanism relying on dma_fences,
which will hopefully address some of the concerns I have with this
rwsem-based approach:

- the fact the timeout exists in two places instead of just one (I'd
  expect us to re-use the timer we have in panthor_sched.c to force
  re-evaluation more often than we would normally do when groups operate
  in normal mode)
- the fact the timeout itself is quite huge (10s) to cover for the case
  where the PROTM section takes too long to execute (there should really
  be a smaller tick period in that case, so we can exit early)
- the fact a timeout/fault scheduling a RESET might cause some
  stalls because the PROTM lock might be held in read mode for a huge
  amount of time (timeout of 10s, again), before the RESET logic can
  acquire it to re-initialize the PROTM state (currently not an issue
  because we don't acquire the PROTM lock in the reset path, but still 
- the fact we might block a VM bind queue in its run_job() function,
  waiting for a PROTM exit, when ::run_job() is expected to not block
  for too long

and probably other things I don't remember of. With a fence-based
serialization approach, not only we can integrate gracefully with the
drm_sched dependency model for our VM_BIND queue (::prepare_job() can
return the PROTM fence to wait on before the job is considered for
execution), but it also solves the potential deadlock in the
recovery path by allowing us to signal the PROTM fence with an error
right after we've issued a RESET, which will naturally unblock things
and properly model the fact a RESET (slow RESET) is effectively a PROTM
exit.


> +
> +	return ret ? PROTM_BLOCK_ERROR : PROTM_BLOCK_NORMAL;
> +}


Regards,

Boris
