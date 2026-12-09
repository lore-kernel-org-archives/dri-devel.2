Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C26606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 23:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zv+SQGdQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7171610E040;
	Wed,  9 Dec 2026 23:02:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 85AB510E040
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 23:02:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 96A6760D99;
 Wed,  9 Dec 2026 23:02:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CA3B1F0092B;
 Wed,  9 Dec 2026 23:02:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796857363;
 bh=r91RtWgDMCj38EKS1YTnqwbNWLc4345x/wgpVeThO5w=;
 h=Subject:From:In-Reply-To:Date:Cc:References:To;
 b=Zv+SQGdQjRIYWCxh/dZNr5RVAqkq3yzPiMBjY7g8uuxAUEPeRvnPOVgySuALpvmee
 KD+jXwjq7uDul1PnlsP1d63T573qL/h8fsRrS31ZdCr8ep4DudgM5gw2G6m6IFcJPY
 Ua1pPj+3KPl8FaWWv7NTJ4QthG0C9QHP1LGcUovjAetnDftO0EX9RptxTd+zezNm2O
 wNXJX7OSqte3hh384FZ2CXwbTPZbDEpqPvyhv6niHPihO/HWmVY906Q4ExfQmc2+VU
 tcF2xXP8XwrAUwbkfmjCJnyY9w65FJZvsm1e+ev42t68AgLbvJxs4OvmxuvvvCzMsN
 IrCLeLSIssLhg==
Received: from smtpclient.apple (localhost [127.0.0.1])
 by Daniels-MacBook-Air-2.local (Postfix) with ESMTP id 248D6698996E;
 Wed,  9 Dec 2026 20:02:40 -0300 (-03)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 2/2] drm/tyr: unmap regions out-of-sync with gpuvm
From: Daniel Almeida <daniel.almeida@kernel.org>
In-Reply-To: <20261207-b4-mark_failed-v2-2-ff64d4da1553@collabora.com>
Date: Wed, 9 Dec 2026 20:02:29 -0300
Cc: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, sunke@kylinos.cn, alvin.sun@linux.dev,
 Sami Tolvanen <samitolvanen@google.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <DB2854EC-9AFF-4C34-95CB-F58E84A54E73@kernel.org>
References: <20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com>
 <20261207-b4-mark_failed-v2-2-ff64d4da1553@collabora.com>
To: Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 7 Dec 2026, at 14:16, Deborah Brouwer =
<deborah.brouwer@collabora.com> wrote:
>=20
> If a mapping fails either during sm_step_map() or on sm_step_remap(), =
an
> error is returned without updating gpuvm so that a page table may be =
left
> partially mapped and out of sync with gpuvm bookkeeping.
>=20
> Keep track of the range that may be out of sync and make the unmapping
> functions aware of these potentially inconsistent regions so that they =
can
> unmap the remaining mapped pages without failing on holes in the page
> table.
>=20
> Marking the VM unusable and disabling its hardware address space =
following
> a failed page-table update will be addressed in a follow-up patch when
> the vm_bind ioctl is enabled.
>=20
> Co-developed-by: Sami Tolvanen <samitolvanen@google.com>
> Signed-off-by: Sami Tolvanen <samitolvanen@google.com>
> Signed-off-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> ---
> drivers/gpu/drm/tyr/vm.rs | 132 =
++++++++++++++++++++++++++++++++++++++++++----
> 1 file changed, 121 insertions(+), 11 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/tyr/vm.rs b/drivers/gpu/drm/tyr/vm.rs
> index 345d3e9c2b32..ed16bd4e230f 100644
> --- a/drivers/gpu/drm/tyr/vm.rs
> +++ b/drivers/gpu/drm/tyr/vm.rs
> @@ -71,6 +71,25 @@
>     regs::gpu_control::MMU_FEATURES,
> };
>=20
> +/// With a 4KiB granule, 2MiB is the smallest block mapping size
> +/// and corresponds to a 2 MiB huge page.
> +///
> +/// ARM64 LPAE stage 1 translation (4 KiB granule):
> +///
> +/// L0 (512 GiB per entry)
> +///  |
> +/// L1 (1 GiB per entry) ---- 1 GiB block
> +///  |
> +/// L2 (2 MiB per entry) ---- 2 MiB block
> +///  |
> +/// L3 (4 KiB per entry) ---- 4 KiB page
> +///
> +/// See [AArch64 Memory Management Guide - Translation granule].
> +///
> +/// [AArch64 Memory Management Guide - Translation granule]:
> +/// =
https://support.arm.com/documentation/101811/0106/Translation-granule
> +const PT_MIN_BLOCK_SIZE: usize =3D usize::SZ_2M;
> +
> impl_flags!(
>     /// Flags controlling virtual memory mapping behavior.
>     ///
> @@ -327,9 +346,64 @@ fn drop(&mut self) {
> /// Implements [`DriverGpuVm`] to provide VM operation callbacks (map, =
unmap, remap)
> /// and associated types for buffer objects, virtual addresses, and =
contexts.
> pub(crate) struct GpuVmData<'a> {
> +    /// Range that failed page-table updates may have left out of =
sync with
> +    /// the VA tree. Outside it, the page table matches the VA tree. =
It is
> +    /// empty until the first failure.
> +    pt_out_of_sync: Range<u64>,
>     _phantom: PhantomData<&'a ()>,
> }
>=20
> +impl<'drm> GpuVmData<'drm> {

This became =E2=80=98a recently.

> +    /// Records the region potentially left out of sync with gpuvm
> +    /// after a failed page-table update.
> +    fn mark_failed(&mut self, _context: &PtUpdateContext<'_, '_>, =
region: &Range<u64>) {

Can _context be introduced with the patch that uses it?

> +        // Out of an abundance of caution, expand the affected region
> +        // in case it was mapped as a block (i.e. a huge page).
> +        let block =3D Alignment::new::<{ PT_MIN_BLOCK_SIZE }>();
> +        let end =3D region.end.align_up(block).unwrap_or(u64::MAX);
> +        let region =3D region.start.align_down(block)..end;
> +
> +        let span =3D &mut self.pt_out_of_sync;
> +        *span =3D if span.is_empty() {
> +            region
> +        } else {
> +            span.start.min(region.start)..span.end.max(region.end)
> +        };
> +        // TODO when vm bind is enabled:
> +        // 1) Turn the VM into a state where it can't be used.
> +        // 2) disable the hardware address space so that gpu can't =
access failed mapping
> +    }
> +
> +    /// Unmaps `region` from the page table.
> +    ///
> +    /// A failed update can leave holes in the range it covered, so =
only the
> +    /// part of `region` inside `pt_out_of_sync` is unmapped page by =
page.
> +    fn unmap(&mut self, context: &PtUpdateContext<'_, '_>, region: =
Range<u64>) -> Result {
> +        // Determine if any part of the region may be out of sync =
with gpuvm.
> +        let span =3D &self.pt_out_of_sync;
> +        let to_probe =3D =
region.start.max(span.start)..region.end.min(span.end);
> +
> +        if to_probe.is_empty() {
> +            return self.unmap_in_sync(context, region);
> +        }
> +
> +        self.unmap_in_sync(context, region.start..to_probe.start)
> +            .and_then(|()| pt_unmap_mapped(context.dev, context.pt, =
to_probe.clone()))
> +            .and_then(|()| self.unmap_in_sync(context, =
to_probe.end..region.end))
> +            .inspect_err(|_| self.mark_failed(context, &region))
> +    }
> +
> +    /// Unmaps `region`, which lies outside `pt_out_of_sync` and so =
is fully mapped.
> +    fn unmap_in_sync(&mut self, context: &PtUpdateContext<'_, '_>, =
region: Range<u64>) -> Result {
> +        if pt_unmap(context.dev, context.pt, region.clone()).is_ok() =
{
> +            return Ok(());
> +        }
> +
> +        self.mark_failed(context, &region);
> +        pt_unmap_mapped(context.dev, context.pt, region)
> +    }
> +}
> +
> /// Per-mapping private data stored on each `GpuVa`.
> ///
> /// A remap splits an existing mapping and may have to rebuild =
page-table
> @@ -395,6 +469,7 @@ pub(crate) fn new<'b>(
>                 range.clone(),
>                 reserve_range,
>                 GpuVmData::<'res> {
> +                    pt_out_of_sync: 0..0,
>                     _phantom: PhantomData::<&()>,
>                 },
>             )
> @@ -707,6 +782,7 @@ fn sm_step_map<'op>(
>                             start_iova..(start_iova + total_mapped),
>                         );
>                     }
> +                    self.mark_failed(context, =
&(start_iova..start_iova + op.length()));
>                     return Err(e);
>                 }
>             };
> @@ -719,7 +795,9 @@ fn sm_step_map<'op>(
>             let total_mapped =3D iova - start_iova;
>=20
>             if total_mapped > 0 {
> -                let _ =3D pt_unmap(context.dev, context.pt, =
start_iova..iova);
> +                if pt_unmap(context.dev, context.pt, =
start_iova..iova).is_err() {
> +                    self.mark_failed(context, &(start_iova..iova));
> +                }
>             }
>=20
>             dev_err!(
> @@ -746,7 +824,7 @@ fn sm_step_unmap<'op>(
>         let length =3D op.va().length();
>=20
>         let region =3D start_iova..(start_iova + length);
> -        pt_unmap(context.dev, context.pt, =
region.clone()).inspect_err(|e| {
> +        self.unmap(context, region.clone()).inspect_err(|e| {
>             dev_err!(
>                 context.dev,
>                 "Failed to unmap region {:#x}..{:#x}: {:?}",
> @@ -823,7 +901,7 @@ fn sm_step_remap<'op>(
>         if region_end > region_start {
>             let region =3D region_start..region_end;
>             context.extend_lock(region.clone())?;
> -            pt_unmap(context.dev, context.pt, =
region.clone()).inspect_err(|e| {
> +            self.unmap(context, region.clone()).inspect_err(|e| {
>                 dev_err!(
>                     context.dev,
>                     "Failed to unmap remap region {:#x}..{:#x}: {:?}",
> @@ -842,7 +920,8 @@ fn sm_step_remap<'op>(
>                 head_paddr,
>                 unmap_start - aligned_start,
>                 prot,
> -            )?;
> +            )
> +            .inspect_err(|_| self.mark_failed(context, =
&(region_start..region_end)))?;
>         }
>         if let Some(tail_paddr) =3D tail_paddr {
>             pt_map(
> @@ -852,7 +931,8 @@ fn sm_step_remap<'op>(
>                 tail_paddr,
>                 aligned_end - unmap_end,
>                 prot,
> -            )?;
> +            )
> +            .inspect_err(|_| self.mark_failed(context, =
&(region_start..region_end)))?;
>         }
>=20
>         let (op_remapped, remap_ret) =3D
> @@ -948,8 +1028,8 @@ fn get_pgsize(addr: u64, size: u64) -> (usize, =
usize) {
> /// virtual address `iova`, using the protection flags specified in =
`prot`. It
> /// automatically selects optimal page sizes to minimize page table =
overhead.
> ///
> -/// If the mapping fails partway through, all successfully mapped =
pages are
> -/// unmapped before returning an error.
> +/// If the mapping fails partway through, an attempt is made to unmap
> +/// all successfully mapped pages before returning an error.
> ///
> /// Returns the number of bytes successfully mapped.
> fn pt_map(
> @@ -1054,10 +1134,10 @@ fn pt_unmap(dev: &Device, pt: &IoPageTable<'_, =
ARM64LPAES1>, range: Range<u64>)
>=20
>         // SAFETY:
>         // No other io-pgtable operation can currently access this =
range because Tyr holds
> -        // the gpuvm_unique mutex for the entire sm_unmap() =
operation.
> -        // We know that this page table has one or more consecutive =
mappings
> -        // starting at `iova` with the total size of `pgcount * =
pgsize` because
> -        // gpuvm callbacks provide exactly the range that was =
previously mapped.
> +        // the gpuvm_unique mutex for all vm update operations.
> +        // Every range passed here is fully mapped, so this page =
table has one
> +        // or more consecutive mappings starting at `iova` with the =
total size
> +        // of `pgcount * pgsize`.
>         let unmapped =3D unsafe { pt.unmap_pages(iova_usize, pgsize, =
pgcount) };
>=20
>         if unmapped =3D=3D 0 {
> @@ -1072,3 +1152,33 @@ fn pt_unmap(dev: &Device, pt: &IoPageTable<'_, =
ARM64LPAES1>, range: Range<u64>)
>=20
>     Ok(())
> }
> +
> +/// Unmaps the pages of `range` that are still mapped, skipping any =
holes.
> +fn pt_unmap_mapped(dev: &Device, pt: &IoPageTable<'_, ARM64LPAES1>, =
range: Range<u64>) -> Result {
> +    let mut run_start =3D None;
> +    let mut iova =3D range.start;
> +
> +    while iova < range.end {
> +        let iova_usize =3D usize::try_from(iova).map_err(|_| =
EOVERFLOW)?;
> +
> +        // SAFETY: The VM update holds the `gpuvm_unique` mutex, so =
no other
> +        // io-pgtable operation runs on this page table.
> +        let mapped =3D unsafe { pt.iova_to_phys(iova_usize) =
}.is_some();
> +
> +        match (mapped, run_start) {
> +            (true, None) =3D> run_start =3D Some(iova),
> +            (false, Some(start)) =3D> {
> +                pt_unmap(dev, pt, start..iova)?;
> +                run_start =3D None;
> +            }
> +            _ =3D> {}
> +        }
> +
> +        iova +=3D u64::SZ_4K;
> +    }
> +
> +    match run_start {
> +        Some(start) =3D> pt_unmap(dev, pt, start..range.end),
> +        None =3D> Ok(()),
> +    }
> +}
>=20
> --=20
> 2.56.0
>=20

I am ok with this patch, despite the preallocation that was raised =
previously.
If anything, it does not hurt to be extra cautious.

With the points above fixed,

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>=
