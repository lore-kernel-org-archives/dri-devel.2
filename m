Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FBE606A6A7
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=cZdtiFwj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAF17112B74;
	Wed, 16 Dec 2026 18:10:06 +0000 (UTC)
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com
 [165.173.182.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F40C112B74
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 18:09:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797444596; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=MfdGMmGbjAvFOMxP50BCBunVOkMZP2TFvFWuHlnzi+RdL0K8BLHElW5W+5xr93S10qqleiJf8sG8TquTPPd7nqY1/clKCwBJmYXe0Z4O/CcaMhAUd9UYmBivwJa71dSmdarov4ERfozX75c4NPsZ5mJr7McL/BFe5aK1Tpkooeg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797444596;
 h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=Kcu1h3XXntPFE5zZNZoehZamDEGv1UxZ4EJJW8SeT8M=; 
 b=kVVcb0aq+8uyVPnxH8YDgQcNuubZjAGCD+ut0ard3aPVOTsQ2azMV6N+Fah7ZIOX0BC4b5tZ7qsERJWLATgkTffKNDobEh4GGjQqJPgCAWyc75USqrBAtcIAbpQtqWP/qfW/ShcrGYCB5Qu99gfJg9EtYpKkau8vZktv9jgNYhc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
 dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=cZdtiFwjcqSvwa+H2PzhAwRUNBA4KYeDDKg2rfrSH1UXSDAY5QDmNrSlBD9O3ZzqGjxaODp6XX99ecXLCi8DCrQXncBsL+6gnZrd+pU1w3v6OyWvig58Y40A/KMvsDsRF0iPFPra0L1zljrPBlLfrkqVHsoG9NiKIO9/B2U1DHs=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=Kcu1h3XXntPFE5zZNZoehZamDEGv1UxZ4EJJW8SeT8M=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179744459511491.0521180602866;
 Wed, 16 Dec 2026 10:09:55 -0800 (PST)
Date: Wed, 16 Dec 2026 11:09:54 -0700
From: Deborah Brouwer <deborah.brouwer@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, Alvin Sun <alvin.sun@linux.dev>,
 Alvin Sun <sunke@kylinos.cn>
Subject: Re: [PATCH] drm/tyr: mark vm unusable for pgtable failures
Message-ID: <ayLT8u2bOLCQy4TF@um790>
References: <20261215-b4-mark_unusable-v1-1-703dc8bc8c6b@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-b4-mark_unusable-v1-1-703dc8bc8c6b@collabora.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.431.5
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 05:11:15PM -0700, Deborah Brouwer wrote:
> Currently the gpuvm_unique lock is released before a vm is marked as
> unusable due to map_bo_range() or unmap_range() returning an error.
> This could allow a race between threads with conflicting vm_bind
> commands.
> 
> Furthermore, when a vm is marked as unusable, it is marked
> indiscriminately for all errors, even errors that are unrelated to
> the page table or the state of the vm.
> 
> Solve both of these issues by calling mark_unusable() within the
> existing mark_failed() function. Since mark_failed() is called while
> holding the gpuvm_unique lock, the race is eliminated. Since we no
> longer call mark_unusable for all VM_BIND errors, unrelated
> errors will no longer cause the vm to become unusable.
> 
> Link: https://sashiko.dev/#/patchset/20261215-tyr-ioctls-v8-0-d37cfdea70e6%40linux.dev?part=8
> Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> ---
> This patch applies on top of v8 of Alvin Sun's VM and BO
> ioctl series[1] and addresses the VM failure handling issue
> identified by Sashiko[2].
> 
> [1] https://lore.kernel.org/rust-for-linux/20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev/
> [2] https://sashiko.dev/#/patchset/20261215-tyr-ioctls-v8-0-d37cfdea70e6%40linux.dev?part=8
> ---
>  drivers/gpu/drm/tyr/file.rs |  2 --
>  drivers/gpu/drm/tyr/vm.rs   | 33 ++++++++++++++++++---------------
>  2 files changed, 18 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/gpu/drm/tyr/file.rs b/drivers/gpu/drm/tyr/file.rs
> index fc2e811e332a..6fcb96f43724 100644
> --- a/drivers/gpu/drm/tyr/file.rs
> +++ b/drivers/gpu/drm/tyr/file.rs
> @@ -429,7 +429,6 @@ fn vm_bind_exec_op(vm: &Vm<'_, '_>, file: &TyrDrmFile, op: &VmBindOp) -> Result
>                  return Err(EINVAL);
>              }
>              vm.map_bo_range(&bo, op.bo_offset, op.size, op.va, map_flags)
> -                .inspect_err(|_| vm.mark_unusable())
>          }

Sashiko raised the question [1] of whether I have gone too far here because
now a vm is marked as unusable (during mapping/unmapping) only when
the gpuvm bookkeeping is potentially out of sync. However, Sashiko
points out that there could be a scenario where gpuvm bookkeeping remains in
sync and yet we still have a mapping failure (e.g. sg_table() fails)
after unmapping and/or remapping parts of the vm. So Sashiko is
suggesting that we mark the vm as unusable for any sm_map()/sm_unmap() failure.
E.g.
  gpuvm_unique.sm_map(OpMapRequest {
    addr: pt_upd.region.start,
    range: pt_upd.region.end - pt_upd.region.start,
    gem_offset: args.bo_offset,
    vm_bo: &args.vm_bo,
    context: &mut pt_upd,
  })
  .inspect_err(|_| self.mark_unusable())

The question is should the vm be marked as unusable in every sm_map
or sm_unmap  failure?

For synchronous vm_binds, userspace will receive an error indicating
that the vm_bind ioctl failed. This is different from the async
vm_binds where we would have already queued the operation so we must
disable the vm. Panthor and downstream tyr-dev mark the vm unusable
on an sm_map() failure, automatically, only for the async vm_bind path.

Furthermore, Sashiko's solution is too broad since we would be
marking a vm as unusable even where there were no previous remap/unmap
calls that changed the vm or page tables.

Currently Alvin's series calls sg_table() as soon as the bo is created
so that particular failure path is unlikely to occur.

So, i don't think we should accept Sashiko's suggestion in this case.

[1] https://sashiko.dev/#/patchset/20261215-b4-mark_unusable-v1-1-703dc8bc8c6b%40collabora.com?part=1

>          Ok(VmBindOpType::Unmap) => {
>              // Unmap must not carry map-specific flags or BO references.
> @@ -444,7 +443,6 @@ fn vm_bind_exec_op(vm: &Vm<'_, '_>, file: &TyrDrmFile, op: &VmBindOp) -> Result
>                  return Err(EINVAL);
>              }
>              vm.unmap_range(op.va, op.size)
> -                .inspect_err(|_| vm.mark_unusable())
>          }
>          Err(_) => {
>              dev_dbg!(
> diff --git a/drivers/gpu/drm/tyr/vm.rs b/drivers/gpu/drm/tyr/vm.rs
> index b2f5c0ab5bf6..76b2a78b4978 100644
> --- a/drivers/gpu/drm/tyr/vm.rs
> +++ b/drivers/gpu/drm/tyr/vm.rs
> @@ -376,6 +376,9 @@ enum PtOpType {
>  /// Memory Management Unit (MMU) state is properly managed and Translation
>  /// Lookaside Buffer (TLB) entries are flushed.
>  pub(crate) struct PtUpdateContext<'a, 'res> {
> +    /// VM being updated.
> +    vm: &'a Vm<'a, 'res>,
> +
>      /// Device used for DMA-mapping GEM shmem SG tables.
>      dev: &'a Device<Bound>,
>  
> @@ -405,7 +408,7 @@ impl<'a, 'res> PtUpdateContext<'a, 'res> {
>      /// The context will automatically flush the TLB and
>      /// complete the update when dropped.
>      fn new(
> -        dev: &'a Device<Bound>,
> +        vm: &'a Vm<'a, 'res>,
>          pt: &'a IoPageTable<'res, ARM64LPAES1>,
>          mmu: &'a Mmu<'res>,
>          as_data: &'a VmAsData<'res>,
> @@ -416,7 +419,8 @@ fn new(
>          mmu.start_vm_update(as_data, &region)?;
>  
>          Ok(Self {
> -            dev,
> +            vm,
> +            dev: vm.dev,
>              pt,
>              mmu,
>              as_data,
> @@ -491,8 +495,8 @@ pub(crate) struct GpuVmData<'a> {
>  
>  impl<'a> GpuVmData<'a> {
>      /// Records the region potentially left out of sync with gpuvm
> -    /// after a failed page-table update.
> -    fn mark_failed(&mut self, region: &Range<u64>) {
> +    /// after a failed page-table update and marks the VM unusable.
> +    fn mark_failed(&mut self, context: &PtUpdateContext<'_, '_>, region: &Range<u64>) {
>          // Out of an abundance of caution, expand the affected region
>          // in case it was mapped as a block (i.e. a huge page).
>          let block = Alignment::new::<{ PT_MIN_BLOCK_SIZE }>();
> @@ -505,9 +509,8 @@ fn mark_failed(&mut self, region: &Range<u64>) {
>          } else {
>              span.start.min(region.start)..span.end.max(region.end)
>          };
> -        // TODO when vm bind is enabled:
> -        // 1) Turn the VM into a state where it can't be used.
> -        // 2) disable the hardware address space so that gpu can't access failed mapping
> +        context.vm.mark_unusable();
> +        // TODO: disable the hardware address space so that gpu can't access failed mapping
>      }
>  
>      /// Unmaps `region` from the page table.
> @@ -526,7 +529,7 @@ fn unmap(&mut self, context: &PtUpdateContext<'_, '_>, region: Range<u64>) -> Re
>          self.unmap_in_sync(context, region.start..to_probe.start)
>              .and_then(|()| pt_unmap_mapped(context.dev, context.pt, to_probe.clone()))
>              .and_then(|()| self.unmap_in_sync(context, to_probe.end..region.end))
> -            .inspect_err(|_| self.mark_failed(&region))
> +            .inspect_err(|_| self.mark_failed(context, &region))
>      }
>  
>      /// Unmaps `region`, which lies outside `pt_out_of_sync` and so is fully mapped.
> @@ -535,7 +538,7 @@ fn unmap_in_sync(&mut self, context: &PtUpdateContext<'_, '_>, region: Range<u64
>              return Ok(());
>          }
>  
> -        self.mark_failed(&region);
> +        self.mark_failed(context, &region);
>          pt_unmap_mapped(context.dev, context.pt, region)
>      }
>  }
> @@ -734,7 +737,7 @@ fn exec_op<'b>(
>          match req.op_type {
>              VmOpType::Map(args) => {
>                  let mut pt_upd = PtUpdateContext::new(
> -                    self.dev,
> +                    self,
>                      pt,
>                      self.mmu,
>                      &self.as_data,
> @@ -756,7 +759,7 @@ fn exec_op<'b>(
>              }
>              VmOpType::Unmap => {
>                  let mut pt_upd = PtUpdateContext::new(
> -                    self.dev,
> +                    self,
>                      pt,
>                      self.mmu,
>                      &self.as_data,
> @@ -993,7 +996,7 @@ fn sm_step_map<'op>(
>                              start_iova..(start_iova + total_mapped),
>                          );
>                      }
> -                    self.mark_failed(&(start_iova..start_iova + op.length()));
> +                    self.mark_failed(context, &(start_iova..start_iova + op.length()));
>                      return Err(e);
>                  }
>              };
> @@ -1007,7 +1010,7 @@ fn sm_step_map<'op>(
>  
>              if total_mapped > 0 {
>                  if pt_unmap(context.dev, context.pt, start_iova..iova).is_err() {
> -                    self.mark_failed(&(start_iova..iova));
> +                    self.mark_failed(context, &(start_iova..iova));
>                  }
>              }
>  
> @@ -1132,7 +1135,7 @@ fn sm_step_remap<'op>(
>                  unmap_start - aligned_start,
>                  prot,
>              )
> -            .inspect_err(|_| self.mark_failed(&(region_start..region_end)))?;
> +            .inspect_err(|_| self.mark_failed(context, &(region_start..region_end)))?;
>          }
>          if let Some(tail_paddr) = tail_paddr {
>              pt_map(
> @@ -1143,7 +1146,7 @@ fn sm_step_remap<'op>(
>                  aligned_end - unmap_end,
>                  prot,
>              )
> -            .inspect_err(|_| self.mark_failed(&(region_start..region_end)))?;
> +            .inspect_err(|_| self.mark_failed(context, &(region_start..region_end)))?;
>          }
>  
>          let (op_remapped, remap_ret) =
> 
> ---
> base-commit: a419016dfb5419993790b900be28ab9ef88b601e
> change-id: 20261215-b4-mark_unusable-f0ac0d26630c
> prerequisite-change-id: 20260901-tyr-ioctls-f10ef0dcbfa6:v8
> prerequisite-patch-id: 0216a8c640500ee20fed23d1e2d5fcd3d43b6651
> prerequisite-patch-id: 03cd46d569f47f4e2c36d853b184b23424eb9a2f
> prerequisite-patch-id: cd74805a71b0f1422a518e20c9201924700413f0
> prerequisite-patch-id: 14cfec4dce942eb954acae20dabf65f4885e4038
> prerequisite-patch-id: 172d7c6581cdd9b172d67b663d88f8a947586921
> prerequisite-patch-id: 2de2e573b3e959b1bbbbe1030eeb83d4144ff7ff
> prerequisite-patch-id: 2ce7d32e0d4cc1c656c349701c08d66fb1851a00
> prerequisite-patch-id: ce77bb3df5044a5766f2919d5e9e895ba1152f66
> prerequisite-patch-id: 277c4874d45795a3d348979e8bbfe6816a87e36d
> 
> Best regards,
> -- 
> Deborah Brouwer <deborah.brouwer@collabora.com>
> 
