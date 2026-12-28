Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F49606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 22:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZr0O/rd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E35C10F3C7;
	Mon, 28 Dec 2026 22:59:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A38D10F3C7
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 22:59:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 258364348F;
 Mon, 28 Dec 2026 22:59:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 136D11F000D9;
 Mon, 28 Dec 2026 22:59:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798498776;
 bh=Jwk/2v1Yjnd9rzJyaZrGDwmHzwqwEzzTgGot0NDARCo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nZr0O/rdCg03n8hhT9Q+YajWZDxQf79njHqExKwdQd5+4xP2asevU/lbGOsKnpeye
 8+kaFaT2+W/l4xvg7JZsND88JblLtpWSmPTOq3D4Anx9aHW96O1BuIffrDKa0zB8p8
 +Yn3JO6bWoXw/THhje2mQoEqViDsIwSr2beyjiVqdtu7Tb61OnHuwgyLz8LSleDsqU
 iWQzqRY+ByWtNWwciVTGskcZ07ufzR6lnRua6Q9ePkD8Um0eiBZkSMlmogHpcVqV2P
 JOCmxSZfhrtX/VpIU2f5ObDVQ86ga7MJfGpdb2B9MOlV8D085BiOPhUm4YRLNYAtxE
 yEPbt0gRN4t+A==
Message-ID: <sashiko-outbox-290972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 7/7] samples: rust: add EDU PCI driver sample
To: "Maurice Hieronymus" <mhi@mailbox.org>,
 "Danilo Krummrich" <dakr@kernel.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>,
 =?utf-8?b?S3J6eXN6dG9mIFdpbGN6ecWEc2tp?= <kwilczynski@kernel.org>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>,
 "Gary Guo" <gary@garyguo.net>, 
 =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Daniel
 Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>,
 =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 "Lyude Paul" <lyude.paul@maintainer.cc>
Cc: "John Hubbard" <jhubbard@nvidia.com>,
 "Lucas Costa" <2000.costalucas@gmail.com>, linux-pci@vger.kernel.org,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
In-Reply-To: <20261228-b4-rust-pci-edu-driver-v6-7-b865661fb8b2@mailbox.org>
References: <20261228-b4-rust-pci-edu-driver-v6-0-b865661fb8b2@mailbox.org>
 <20261228-b4-rust-pci-edu-driver-v6-7-b865661fb8b2@mailbox.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 22:59:34 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] samples: rust: probe() and IrqHandler::handle() hang
  test_irq() on rebind
- [Medium] samples: rust: unbounded wait_for_completion() in test_irq()
  and test_dma()
- [Medium] samples: rust: Coherent DMA freed before bus mastering
  disabled in probe()
- [Medium] samples: rust: missing DMA start_transfer quiescing in
  probe() and test_dma()
- [Low] samples: rust: SAMPLE_RUST_DRIVER_EDU missing PCI_MSI Kconfig
  dependency
--

commit 292c44b088e21c3a36f998df5136b1310b04b28f
Author: Maurice Hieronymus <mhi@mailbox.org>

samples: rust: add EDU PCI driver sample

This commit adds a Rust PCI driver sample for QEMU's EDU device, with a
probe-time selftest that exercises PCI config space reads, BAR MMIO,
factorial computation, MSI delivery, and a coherent DMA roundtrip.

> diff --git a/samples/rust/Kconfig b/samples/rust/Kconfig
> index 095aa243206ff..3236680cfbb34 100644
> --- a/samples/rust/Kconfig
> +++ b/samples/rust/Kconfig
> @@ -107,6 +107,21 @@ config SAMPLE_RUST_I2C_CLIENT
> =20
>  	  If unsure, say N.
> =20
> +config SAMPLE_RUST_DRIVER_EDU
> +	tristate "EDU Driver"
> +	depends on PCI && 64BIT

[Severity: Low]
Should SAMPLE_RUST_DRIVER_EDU also depend on PCI_MSI?

EduDriver::probe() requests MSI-only vectors via
pdev.alloc_irq_vectors(1, 1, pci::IrqType::Msi.into()) with no INTx
fallback.  When CONFIG_PCI_MSI is disabled, the inline stub
pci_alloc_irq_vectors_affinity() returns -ENOSPC unconditionally, so
probe() always fails.

> diff --git a/samples/rust/rust_driver_edu.rs b/samples/rust/rust_driver_e=
du.rs
> new file mode 100644
> index 0000000000000..e22ae178610bb
> --- /dev/null
> +++ b/samples/rust/rust_driver_edu.rs

[ ... ]

> +#[pin_data(PinnedDrop)]
> +struct EduDriverData<'bound> {
> +    pdev: &'bound pci::Device<Bound>,
> +    #[pin]
> +    irq_handler: irq::Registration<'vectors, IrqHandler<'vectors>>,
> +    vectors: pci::IrqVectorRegistration<'bound>,
> +    // Declared last so the device stays enabled until the IRQ handler i=
s freed.
> +    _enable: pci::DeviceEnableGuard<'bound>,
> +}
> +
> +#[pin_data]
> +struct IrqHandler<'a> {
> +    pdev: &'a pci::Device,
> +    bar: Bar0<'a>,
> +    #[pin]
> +    irq_test_completion: Completion,
> +    #[pin]
> +    irq_dma_completion: Completion,
> +    dma: Coherent<'a, u64>,
> +}

[Severity: Medium]
Can EduDriverData drop the coherent DMA buffer while the device is still
performing DMA?

Rust drops fields in declaration order, so irq_handler (owning dma) calls
dma_free_attrs() before _enable clears PCI_COMMAND_MASTER.  Because
handle() completes irq_dma_completion on any DMA IRQ, a stale IRQ can
unwind test_dma() while transfer 2 is still writing to dma.dma_address():

CPU0                                <hardirq> / EDU device
                                    stale DMA IRQ -> handle()
                                      irq_dma_completion.complete()
test_dma()
  start transfer 1 (RAM -> EDU)
  wait_for_completion()
  dma.write_val(0)
  start transfer 2 (EDU -> RAM)
                                    transfer 1 IRQ -> handle()
                                      irq_dma_completion.complete()
  wait_for_completion()
  dma.read_val() -> 0 !=3D 42
  return Err(ENODEV)
drop(irq_handler)
  dma_free_attrs()                  <-- use-after-free (DMA active)
drop(_enable)
  pci_disable_device()

This causes a DMA use-after-free (memory corruption or IOMMU faults) and
violates Coherent::drop()'s contract that DMA be halted before dropping.
Since IrqHandler::handle() never accesses self.dma, keeping dma outside
IrqHandler and halting DMA before freeing it would avoid this.

[ ... ]

> +    fn test_irq(&self) -> Result {
> +        let pdev =3D self.pdev;
> +        let handler =3D self.irq_handler().handler();
> +
> +        dev_dbg!(pdev, "raising irq\n");
> +
> +        handler.bar.write(
> +            regs::IRQ_RAISE,
> +            regs::IRQ_RAISE::zeroed().with_test(IRQ_MAGIC_VALUE),
> +        );
> +
> +        handler.irq_test_completion.wait_for_completion();

[Severity: Medium]
Can wait_for_completion() hang probe() permanently here and in
test_dma()?

EduDriver::probe() runs selftest() synchronously under the PCI device
lock, and Completion::wait_for_completion() sleeps uninterruptibly with
no timeout.  If an expected MSI is dropped or not matched by
IrqHandler::handle(), probe() wedges in D-state and blocks module unload,
device unbind, and shutdown.

Using a timed wait such as wait_for_completion_timeout() in test_irq()
and test_dma(), matching read_poll_timeout() in
wait_until_compute_has_finished(), would let probe() fail cleanly.

[ ... ]

> +        let dma_regs =3D io_project!(handler.bar, try: regs::DMA);
> +
> +        io_write!(dma_regs, .src, dma.dma_address());
> +        io_write!(dma_regs, .dst, QEMU_DMA_BASE);
> +        io_write!(dma_regs, .count, dma.size().into_safe_cast());
> +        io_write!(
> +            dma_regs,
> +            .command,
> +            regs::DmaCommand::zeroed()
> +                .with_start_transfer(true)
> +                .with_direction(false)
> +                .with_raise_irq(true)
> +        );
> +
> +        handler.irq_dma_completion.wait_for_completion();

[Severity: Medium]
Does test_dma() silently drop these DMA register writes if a previous
binding left a DMA transfer in flight?

QEMU's EDU device ignores writes to DMA.src, DMA.dst, DMA.count, and
DMA.command while DMA.command.start_transfer is set.  Neither probe()
(before acknowledging IRQ_STATUS) nor test_dma() polls start_transfer to
0.

If a prior binding left a transfer running without raise_irq, test_dma()'s
writes are ignored and wait_for_completion() hangs forever.  Polling
DMA.command.start_transfer =3D=3D 0 before acking IRQ_STATUS in probe() and
before programming DMA in test_dma() would quiesce any in-flight transfer.

[ ... ]

> +                        // Ack interrupts left pending by a previous bin=
ding.
> +                        _: {
> +                            let status =3D bar.read(regs::IRQ_STATUS);
> +                            bar.write(regs::IRQ_ACK, regs::IRQ_ACK::from=
_raw(status.into_raw()));
> +                        },

[ ... ]

> +        if u8::from(status.test()) =3D=3D IRQ_MAGIC_VALUE {
> +            dev_dbg!(self.pdev, "handling test completion in irq\n");
> +            self.bar.write(
> +                regs::IRQ_ACK,
> +                regs::IRQ_ACK::zeroed().with_test(IRQ_MAGIC_VALUE),
> +            );
> +            self.irq_test_completion.complete();
> +            ret =3D irq::IrqReturn::Handled;
> +        }

[Severity: Medium]
Can a prior binding with STATUS.raise_interrupt enabled hang test_irq()
on rebind?

probe() acknowledges pending IRQ_STATUS bits, but never clears
STATUS.raise_interrupt or waits for STATUS.computing =3D=3D 0 first.  When
factorial() runs before test_irq(), completing the factorial latches bit
0 (FACT_IRQ) into IRQ_STATUS.  IrqHandler::handle() ignores it because
status.test() is 0x01 !=3D IRQ_MAGIC_VALUE (0x2a), leaving bit 0 latched.

test_irq() then writes 0x2a to IRQ_RAISE, which EDU ORs into IRQ_STATUS
to produce 0x2b (43).  The exact check against IRQ_MAGIC_VALUE fails
again, so irq_test_completion is never signalled and test_irq() blocks
forever under the PCI device lock.

Clearing STATUS.raise_interrupt and waiting for STATUS.computing =3D=3D 0
before acknowledging IRQ_STATUS in probe(), and handling unexpected
IRQ_STATUS bits in IrqHandler::handle(), would prevent this hang.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b4-rust-pc=
i-edu-driver-v6-0-b865661fb8b2@mailbox.org?part=3D7
