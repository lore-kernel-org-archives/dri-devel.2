Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948E1606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOP02cXP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03BC611224E;
	Fri, 11 Dec 2026 06:36:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9AF4810E6FE
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:36:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7707D42336;
 Fri, 11 Dec 2026 06:36:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EAFE1F00A04;
 Fri, 11 Dec 2026 06:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796970972;
 bh=GOAhdXUJW/YM6Y5YBPkmLPt5CuQK80FhxJn+ZwRyIAg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GOP02cXPYyAVYgOdMFXFu1FR+4mGFwlujlP+gZIdxaS2B1aAuGZUDGgUp1Ewh/Vx4
 nW+98vwRDkBlZ11VaDPxe0e7rWqYcLWfTv4D21VCW/DfmxO8V0kyySKGX3bmadJ7SP
 zTuCCfu1H5/n+J5Y78Uog9cilxA5gbfe/XrmYX60QUkD0/FJIa/K0j73lA7qTVah/s
 ls+G6O0cNRA9/p3G9zZ8vRLAjS6R74g89Rc+r6PTTIxOJFNUQyLhgRw2g+0i4JOcEp
 vg1G1b1M/GE14dM40GP3bBL5DC6ONnHtzA0Wx5XUCwnLLnclxlK6U5k0GG9hyjyi4S
 OuYCh/XaaVTBg==
Message-ID: <sashiko-outbox-262711@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 14/17] gpu: nova-core: switch to the r000 GSP firmware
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
In-Reply-To: <20261211-b4-r000-switch-v2-14-0b869dcbefec@nvidia.com>
References: <20261211-b4-r000-switch-v2-0-0b869dcbefec@nvidia.com>
 <20261211-b4-r000-switch-v2-14-0b869dcbefec@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 06:36:10 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] nova-core: missing element_len check in wait_for_msg() causes
  panic
- [Medium] gpu: nova-core: 1us BAR0 MMIO busy-wait polling in cmdq
- [Medium] gpu: nova-core: unchecked element_len() in wait_for_msg()
  panics cmdq
- [Medium] gpu: nova-core: non-monotonic gsp_read_ptr() breaks reset
  recovery
--

commit 06b45e6fefc4184040c94a4ebae02090b84cfe9a
Author: John Hubbard <jhubbard@nvidia.com>

gpu: nova-core: switch to the r000 GSP firmware

This commit switches nova-core's GSP bindings, message queue transport, and
boot and shutdown sequences from the r570 firmware to the r000 firmware.
Queue pointers move from shared memory to BAR0 registers, and queue elements
now use QueueElementHeader with GMC and RPC framing.

> diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gs=
p/cmdq.rs
> index a2358f7224afc..b4b36db3c21d7 100644
> --- a/drivers/gpu/nova-core/gsp/cmdq.rs
> +++ b/drivers/gpu/nova-core/gsp/cmdq.rs

[ ... ]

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
Does moving gsp_write_ptr() and gsp_read_ptr() to BAR0 MMIO reads turn
wait_for_msg() and allocate_command() into multi-second non-sleeping MMIO
busy-spin loops?

Both wait_for_msg() and allocate_command() pass Delta::from_micros(1) to
read_poll_timeout().  Because fsleep() uses udelay() for intervals up to
10 microseconds, the polling CPU never sleeps or yields while issuing
continuous non-posted BAR0 readl() transactions (and mb(Full) in
gsp_read_ptr()).

With Gsp::boot() now sending GspInit, whose COMPLETION_TIMEOUT is 15
seconds, a probing CPU on PREEMPT_NONE or PREEMPT_VOLUNTARY kernels can
spin at 100% for seconds and flood PCIe while GSP-RM is initializing.
allocate_command() also calls driver_write_area() immediately after
read_poll_timeout() succeeds on driver_write_area_size(), performing a
redundant second BAR0 read and mb(Full) on every command send.

[Severity: Medium]
Can missing monotonicity checks in gsp_read_ptr() and gsp_write_ptr() break
GSP falcon reset recovery and cause deadlocks or an out-of-bounds panic?

gsp_read_ptr() only rejects ptr when cpu_write_ptr.wrapping_sub(ptr) >
MSGQ_NUM_PAGES instead of verifying that ptr has not moved behind
last_gsp_read_ptr.  If cpu_write_ptr and last_gsp_read_ptr are both 64 and
a GSP falcon reset zeroes NV_PGSP_QUEUE_TAIL to 0, 64u32.wrapping_sub(0) =
=3D=3D
64 bypasses the fallback branch, overwrites last_gsp_read_ptr with 0, and
leaves cpuq_free_slots() at 0 so the next allocate_command() deadlocks
until ETIMEDOUT.  When cpu_write_ptr < 64, a 0xffff_ffff read on PCI link
loss is also accepted into last_gsp_read_ptr.

Even when the fallback branch runs, advancing to cpu_write_ptr only
triggers on exact equality cpu_write_ptr.wrapping_sub(last) =3D=3D
MSGQ_NUM_PAGES, which can still starve multi-slot commands up to 16 pages.
Because allocate_command() reads gsp_read_ptr() twice (in
driver_write_area_size() and then in driver_write_area()), a backward jump
between the two calls can shrink the writable slices below size and panic
on &mut slice_2[..slice_2_len].  Symmetrically, gsp_write_ptr() does not
enforce monotonicity against last_gsp_write_ptr, allowing a backward read
or a zeroed register at cpu_read_ptr =3D=3D 0 to hide unread messages.

[ ... ]

> @@ -642,23 +618,23 @@ fn wait_for_msg(&self, timeout: Delta) -> Result<Gs=
pMessage<'_>> {
>          }
>          .map(|(slice_1, slice_2)| (slice_1.as_flattened(), slice_2.as_fl=
attened()))?;
> =20
> -        // Extract the `GspMsgElement`.
> -        let (header, slice_1) =3D GspMsgElement::from_bytes_prefix(slice=
_1).ok_or(EIO)?;
> -
> -        // Validate checksum after truncating the message to its exact l=
ength.
> -        if Cmdq::calculate_checksum(
> -            SBufferIter::new_reader([header.as_bytes(), slice_1, slice_2=
])
> -                .take(header.msg_length()),
> -        ) !=3D 0
> -        {
> -            dev_err!(&self.dev, "GSP receive: bad checksum\n");
> -            return Err(EIO);
> -        }
> +        // Extract the `QueueElementHeader`.
> +        let (header, slice_1) =3D QueueElementHeader::ref_from_prefix(sl=
ice_1).map_err(|_| EIO)?;
> =20
> -        Ok(GspMessage {
> -            header,
> -            contents: (slice_1, slice_2),
> -        })
> +        header.validate().inspect_err(|_| {
> +            dev_err!(&self.dev, "GSP receive: bad queue element header\n=
");
> +        })?;
> +
> +        // Cut the message slices down to the length that the queue elem=
ent header declares.
> +        let contents =3D
> +            trim_message_slice((slice_1, slice_2), header.message_len())=
.inspect_err(|_| {
> +                dev_err!(
> +                    &self.dev,
> +                    "GSP receive: read area shorter than the message\n"
> +                );
> +            })?;
> +
> +        Ok(GspMessage { header, contents })
>      }

[Severity: Medium]
Can wait_for_msg() accept a QueueElementHeader whose element_len() exceeds
the readable ring area and trigger an out-of-bounds panic in
driver_read_area()?

QueueElementHeader::validate() allows mctp_payload_size (element_len()) to
be larger than size_of::<QueueElementHeader>() + nvdm_payload_size
(message_len()), up to 16 pages, but wait_for_msg() only bounds
message_len() via trim_message_slice().  If NV_PGSP_MSGQ_HEAD is 1 and
cpu_read_ptr is 0, a malformed header with message_len() =3D 40 and
element_len() =3D 8192 passes validation and consume_element() advances
cpu_read_ptr to 2.

On the next driver_read_area() call, gsp_write_ptr() falls back to
last_gsp_write_ptr (1), gspq_readable_slots() underflows
1u32.wrapping_sub(2) to u32::MAX, and
io_project!(self.mem, .gspq.msgq.data[panic: ..before_len]) panics instead
of returning EIO.  Checking header.element_len() against the total readable
bytes in wait_for_msg() would prevent this.

[ ... ]

> @@ -682,14 +659,25 @@ fn consume_element<R>(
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
Does advancing cpu_read_ptr by header.element_count() here allow
cpu_read_ptr to overtake last_gsp_write_ptr when mctp_payload_size exceeds
the published ring slots?

Unlike the previous msg_length() calculation, element_count() is derived
from mctp_payload_size rather than the nvdm_payload_size checked by
trim_message_slice() in wait_for_msg().  Because gspq_readable_slots() no
longer reduces modulo MSGQ_NUM_PAGES, advancing cpu_read_ptr past
last_gsp_write_ptr causes the next gspq_readable_slots() call to wrap near
u32::MAX and panic in driver_read_area().

Bounding header.element_count() against the readable slots in
wait_for_msg() (and clamping gspq_readable_slots() to MSGQ_NUM_PAGES) would
ensure misframed elements fail with EIO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-r000-sw=
itch-v2-0-0b869dcbefec@nvidia.com?part=3D14
