Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD89606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBL4ISGV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97EEF10E23B;
	Wed, 16 Dec 2026 02:49:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9044710E23B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:49:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7E32D6261E;
 Wed, 16 Dec 2026 02:49:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ED121F01565;
 Wed, 16 Dec 2026 02:49:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797389373;
 bh=+L/7Q0qECRqRU2CGgkc1JoCHXUhjcuEHO8e0F9AbAmc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HBL4ISGVKj4iLueETSsLNECvjFuzafQ2IQXEWfXk6Y2t6x3+ziODki5/SM5vdxw3z
 r3hHUWFY5GcUXC/48d4ohecyMV7p7h5E4z0TEjYHImzCa4cxMO9VB+Gr0PuxfS49ON
 +da63SNR1vV0CpBBOKA5RdqHgynjwxQGj9l27rGxbsRf2LfQDB1255GyB4DXoXEVSN
 3klUDnNkgEjGuEB0KMCtYCmxsCbBIrz011Yl0cwLuWNN9lbf3sMcrNB6yL/mDGRgBF
 TJAUgfTEDWDNOTY98p3ILtAuE7zHfV8JGkV67bAgJbl3UX7kIpwBSfKyxoEyy0qlDF
 UYDjXB5M3XV6g==
Message-ID: <sashiko-outbox-271912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 15/18] gpu: nova-core: switch to the r000 GSP firmware
To: "Alexandre Courbot" <acourbot@nvidia.com>,
 "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Miguel Ojeda" <ojeda@kernel.org>,
 "Boqun Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>,
 "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida" <daniel.almeida@collabora.com>,
 "Tamir Duberstein" <tamird@kernel.org>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>
Cc: "John Hubbard" <jhubbard@nvidia.com>,
 "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi
 Wang" <zhiw@nvidia.com>, "Alok Kumar" <alkumar@nvidia.com>,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216-b4-r000-switch-v3-15-613f7bf5ec08@nvidia.com>
References: <20261216-b4-r000-switch-v3-0-613f7bf5ec08@nvidia.com>
 <20261216-b4-r000-switch-v3-15-613f7bf5ec08@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 02:49:31 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] gpu: nova-core: non-monotonic BAR0 queue pointers break GSP
  reset recovery
- [Medium] gpu: nova-core: double gsp_read_ptr() read in
  allocate_command() risks panic
- [Medium] gpu: nova-core: DMA TOCTOU on QueueElementHeader can panic or
  livelock cmdq
- [Medium] gpu: nova-core: 1us BAR0 MMIO busy-wait polling in cmdq spins
  CPU
--

commit 799327c1c7e55de5bc84674b64ff554f1e149848
Author: John Hubbard <jhubbard@nvidia.com>

gpu: nova-core: switch to the r000 GSP firmware

This commit switches nova-core from the r570 to the r000 GSP firmware ABI,
moving the command queue pointers to BAR0 registers, replacing the queue
element framing with QueueElementHeader, and booting and shutting down GSP
via GMC commands.

> diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gs=
p/cmdq.rs
> index a2358f7224afc..9c5efd591062f 100644
> --- a/drivers/gpu/nova-core/gsp/cmdq.rs
> +++ b/drivers/gpu/nova-core/gsp/cmdq.rs

[ ... ]

> @@ -291,12 +296,12 @@ fn gspq_readable_slots(&self) -> u32 {
>      /// - `ETIMEDOUT` if space does not become available within the time=
out.
>      /// - `EIO` if the command header is not properly aligned.
>      fn allocate_command(&mut self, size: usize, timeout: Delta) -> Resul=
t<GspCommand<'_>> {
> -        if size_of::<GspMsgElement>() + size > GSP_MSG_QUEUE_ELEMENT_SIZ=
E_MAX {
> +        if size_of::<QueueElementHeader>() + size > GSP_MSG_QUEUE_ELEMEN=
T_SIZE_MAX {
>              return Err(EMSGSIZE);
>          }
>          read_poll_timeout(
>              || Ok(self.driver_write_area_size()),
> -            |available_bytes| *available_bytes >=3D size_of::<GspMsgElem=
ent>() + size,
> +            |available_bytes| *available_bytes >=3D size_of::<QueueEleme=
ntHeader>() + size,
>              Delta::from_micros(1),
>              timeout,
>          )?;

[Severity: Medium]
Now that gsp_write_ptr() and gsp_read_ptr() read BAR0 registers instead of
coherent system memory, can the 1-microsecond poll interval in
allocate_command() and wait_for_msg() busy-spin the CPU for seconds?

read_poll_timeout() passes Delta::from_micros(1) to fsleep(), which calls
udelay(1) for intervals up to 10 us without sleeping or yielding.  During
probe, Gsp::boot() now waits on GspInit with a 15-second COMPLETION_TIMEOUT,
so wait_for_msg() continuously issues non-posted BAR0 reads of
NV_PGSP_MSGQ_HEAD in a tight loop.

On non-preemptible or voluntary-preempt kernels this pins the CPU at 100%,
risks RCU or soft-lockup stalls, and floods PCIe while GSP-RM is booting.
Using a sleeping poll interval above 10 us (or backoff) would avoid the
busy-wait.

> @@ -308,8 +313,8 @@ fn allocate_command(&mut self, size: usize, timeout: =
Delta) -> Result<GspCommand
>              (slice_1.as_flattened_mut(), slice_2.as_flattened_mut())
>          };
> =20
> -        // Extract area for the `GspMsgElement`.
> -        let (header, slice_1) =3D GspMsgElement::from_bytes_mut_prefix(s=
lice_1).ok_or(EIO)?;
> +        // Extract area for the `QueueElementHeader`.
> +        let (header, slice_1) =3D QueueElementHeader::mut_from_prefix(sl=
ice_1).map_err(|_| EIO)?;
> =20
>          // Create the contents area.
>          let (slice_1, slice_2) =3D if slice_1.len() > size {

[Severity: Medium]
Can calling gsp_read_ptr() twice in allocate_command() panic on multi-slot
commands if the second BAR0 read regresses?

read_poll_timeout() validates space through driver_write_area_size(), and
driver_write_area() immediately calls gsp_read_ptr() a second time.  Because
gsp_read_ptr() does not enforce monotonicity, a second read returning
0xffffffff on PCI link loss (when cpu_write_ptr < 64) or 0 on a reset can
shrink the writable area below size, causing the unchecked
&mut slice_2[..slice_2_len] indexing to panic.

The second call also performs a redundant non-posted BAR0 read and mb(Full)
on every command submission.  Deriving the writable slices from the single
validated slot count and using fallible slicing avoids both.

> @@ -327,76 +332,73 @@ fn allocate_command(&mut self, size: usize, timeout=
: Delta) -> Result<GspCommand
>          })
>      }
> =20
> -    // Returns the index of the memory page the GSP will write the next =
message to.
> -    //
> -    // # Invariants
> -    //
> -    // - The returned value is within `0..MSGQ_NUM_PAGES`.
> +    /// Returns the GSP's count of posted messages.
>      fn gsp_write_ptr(&self) -> u32 {
> -        let ptr =3D MsgqTxHeader::write_ptr(io_project!(self.mem, .gspq.=
tx)) % MSGQ_NUM_PAGES;
> +        // ORDERING: `readl` ends in a read barrier, which orders this r=
ead before the data reads
> +        // that follow it.
> +        let ptr =3D u32::from(self.bar.read(regs::NV_PGSP_MSGQ_HEAD::at(=
0)).val());
> =20
> -        // ORDERING: LOAD->LOAD ordering needed to order `gsp_write_ptr`=
 read before data read.
> -        dma_mb(Read);
> +        // Ignore out-of-range reads (e.g. a register zeroed while GSP-R=
M is suspended).
> +        if ptr.wrapping_sub(self.cpu_read_ptr) > MSGQ_NUM_PAGES {
> +            return self.last_gsp_write_ptr.get();
> +        }
> =20
> +        self.last_gsp_write_ptr.set(ptr);
>          ptr
>      }
> =20
> -    // Returns the index of the memory page the GSP will read the next c=
ommand from.
> -    //
> -    // # Invariants
> -    //
> -    // - The returned value is within `0..MSGQ_NUM_PAGES`.
> +    /// Returns the GSP's count of consumed commands.
>      fn gsp_read_ptr(&self) -> u32 {
> -        let ptr =3D MsgqRxHeader::read_ptr(io_project!(self.mem, .gspq.r=
x)) % MSGQ_NUM_PAGES;
> +        let ptr =3D u32::from(self.bar.read(regs::NV_PGSP_QUEUE_TAIL::at=
(0)).address());
> +
> +        // ORDERING: the data writes that follow must not pass this read=
. `readl` orders only the
> +        // reads that follow it, so the writes need a full barrier.
> +        mb(Full);
> +
> +        // Ignore out-of-range reads (e.g. a register zeroed while GSP-R=
M is suspended). If `last`
> +        // made `cpuq` look full when the register reset to 0, GSP-RM ha=
s already drained `cpuq`
> +        // before suspending, so advance to `cpu_write_ptr` to avoid dea=
dlocking the next send.
> +        if self.cpu_write_ptr.wrapping_sub(ptr) > MSGQ_NUM_PAGES {
> +            let last =3D self.last_gsp_read_ptr.get();
> +            let ptr =3D if ptr =3D=3D 0 && self.cpu_write_ptr.wrapping_s=
ub(last) =3D=3D MSGQ_NUM_PAGES {
> +                self.cpu_write_ptr
> +            } else {
> +                last
> +            };
> +            self.last_gsp_read_ptr.set(ptr);
> =20
> -        // ORDERING: LOAD->STORE ordering needed to order `gsp_read_ptr`=
 read before data write.
> -        dma_mb(Full);
> +            return ptr;
> +        }
> =20
> +        self.last_gsp_read_ptr.set(ptr);
>          ptr
>      }

[Severity: Medium]
Should gsp_read_ptr() and gsp_write_ptr() reject backward jumps relative to
last_gsp_read_ptr and last_gsp_write_ptr?

gsp_read_ptr() only rejects ptr when cpu_write_ptr.wrapping_sub(ptr) >
MSGQ_NUM_PAGES.  If a falcon reset zeroes NV_PGSP_QUEUE_TAIL while
cpu_write_ptr <=3D 64, 0 bypasses the fallback and overwrites last_gsp_read=
_ptr
backwards; at cpu_write_ptr =3D=3D 64, cpuq_free_slots() becomes 0 and
allocate_command() stalls until ETIMEDOUT.  On PCI surprise removal while
cpu_write_ptr < 64, a 0xffffffff read also passes (cpu_write_ptr + 1 <=3D 6=
4)
and corrupts last_gsp_read_ptr to 0xffffffff.

In the fallback branch, advancing to cpu_write_ptr only on exact equality
cpu_write_ptr.wrapping_sub(last) =3D=3D MSGQ_NUM_PAGES still starves multi-=
slot
commands (up to 16 pages) when last lagged 49..=3D63 slots behind
cpu_write_ptr.

Symmetrically, gsp_write_ptr() only checks against cpu_read_ptr, so a zeroed
register when cpu_read_ptr =3D=3D 0 or any backward read can regress
last_gsp_write_ptr and hide unread GSP messages.

[ ... ]

> @@ -642,23 +618,34 @@ fn wait_for_msg(&self, timeout: Delta) -> Result<Gs=
pMessage<'_>> {
>          }
>          .map(|(slice_1, slice_2)| (slice_1.as_flattened(), slice_2.as_fl=
attened()))?;
> =20
> -        // Extract the `GspMsgElement`.
> -        let (header, slice_1) =3D GspMsgElement::from_bytes_prefix(slice=
_1).ok_or(EIO)?;
> +        // Bytes the GSP has published so far.
> +        let readable_len =3D slice_1.len() + slice_2.len();
> =20
> -        // Validate checksum after truncating the message to its exact l=
ength.
> -        if Cmdq::calculate_checksum(
> -            SBufferIter::new_reader([header.as_bytes(), slice_1, slice_2=
])
> -                .take(header.msg_length()),
> -        ) !=3D 0
> -        {
> -            dev_err!(&self.dev, "GSP receive: bad checksum\n");
> +        // Extract the `QueueElementHeader`.
> +        let (header, slice_1) =3D QueueElementHeader::ref_from_prefix(sl=
ice_1).map_err(|_| EIO)?;
> +
> +        header.validate().inspect_err(|_| {
> +            dev_err!(&self.dev, "GSP receive: bad queue element header\n=
");
> +        })?;
> +
> +        if header.element_len() > readable_len {
> +            dev_err!(
> +                &self.dev,
> +                "GSP receive: element larger than the readable area\n"
> +            );
>              return Err(EIO);
>          }

[ ... ]

> @@ -682,14 +670,25 @@ fn consume_element<R>(
>          f: impl FnOnce(GspParsedMessage<'_>) -> R,
>      ) -> Result<R> {
>          let message =3D self.wait_for_msg(timeout)?;
> -        let elem_count =3D u32::try_from(message.header.msg_length().div=
_ceil(GSP_PAGE_SIZE))
> -            .map_err(|_| {
> -                dev_err!(&self.dev, "GSP receive: message length overflo=
w\n");
> -                EIO
> -            })?;
> +        let elem_count =3D message.header.element_count();

[Severity: Medium]
Can borrowing QueueElementHeader directly from coherent DMA memory allow a
concurrent DMA mutation of mctp_payload_size to panic or livelock the queue?

wait_for_msg() validates header in place via ref_from_prefix(), and
consume_element() later re-reads mctp_payload_size through
message.header.element_count().  If the device increases mctp_payload_size
between those reads, advance_cpu_read_ptr() can push cpu_read_ptr past
last_gsp_write_ptr, causing gspq_readable_slots() to wrap near u32::MAX and
panic in driver_read_area()'s unchecked io_project! slice.

Conversely, overwriting mctp_payload_size with 0 makes elem_count 0, which
livelocks drain() while holding the queue mutex.  Copying QueueElementHeader
by value once before validation and clamping gspq_readable_slots() prevents
both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-r000-sw=
itch-v3-0-613f7bf5ec08@nvidia.com?part=3D15
