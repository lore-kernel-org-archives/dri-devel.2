Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2EE606A681
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8UwqBGy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A4A610E5EB;
	Fri, 18 Dec 2026 12:51:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C976910F17B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:51:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 05F1860A05;
 Fri, 18 Dec 2026 12:51:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 258731F000D9;
 Fri, 18 Dec 2026 12:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797598268;
 bh=tk37xcawd8FZgI6d4lXsfL6p4TLLxlk90fEUg+Opo+k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=R8UwqBGyW4AQ7f8+OvamNT29znJ7Tb9Lh6UGh4bAl1flcD8eLWsQd37AEYUEG/dEo
 Qrxgb9U1Bq3yMg/XogKQexS+9L1AkMxRsKdNxGc7Wy6m1FV1/6dyioJA3xf/LimsOa
 3hj5nrUIuKsNLyf4fKbFSrZMkJiaFZmAUJlnBHP3qGtzgjiDa+PkImlF3ruWvV/m3s
 zAFe9J+fnKq29SAaPvSGSUNORJdE17WVL3hs8Z0OOkkz9wstIqb8wWUAntFUa1bE+0
 JXfwvZr1lEfe7SIkBVLAgBBGh1dP9+hlMFNUeMavYHakj+VqYc9adavjcWIPsLpP/0
 vw7bTKaXz1lXw==
Message-ID: <sashiko-outbox-277675@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/8] gpu: nova-core: gsp: cmdq: add a timeout to drain()
To: "Alexandre Courbot" <acourbot@nvidia.com>,
 "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Benno Lossin" <lossin@kernel.org>,
 "Gary Guo" <gary@garyguo.net>
Cc: "John Hubbard" <jhubbard@nvidia.com>,
 "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi
 Wang" <zhiw@nvidia.com>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, ojeda@kernel.org
In-Reply-To: <20261218-r000-followups-v2-1-208594460e07@nvidia.com>
References: <20261218-r000-followups-v2-0-208594460e07@nvidia.com>
 <20261218-r000-followups-v2-1-208594460e07@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:51:07 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] gpu: nova-core: drain() ETIMEDOUT permanently disables GSP
  IRQ vector
- [Medium] gpu: nova-core: drain() ETIMEDOUT races with Gpu::new() and
  IRQ thread
- [Low] gpu: nova-core: missing Fixes tag for CmdqInner::drain() hang
  fix
--

commit 84d5dea50c51c6e80f866a7094adb95c42162951
Author: Alexandre Courbot <acourbot@nvidia.com>

> gpu: nova-core: gsp: cmdq: add a timeout to drain()
>
> CmdqInner::drain() currently loops until the message queue is empty with
> no deadline. If malfunctioning GSP firmware continuously posts messages,
> drain() never returns, hanging callers such as shutdown_gsp() or the GSP
> event IRQ thread.
>
> Bound drain() with a 1-second timeout and return ETIMEDOUT if messages
> are still arriving past the deadline.
>
> Suggested-by: Eliot Courtney <ecourtney@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>

[Severity: Low]
This fixes an unbounded-loop hang in CmdqInner::drain().  Should this
include:

  Fixes: 476abf9f669d ("gpu: nova-core: service GSP events from the SWGEN0 =
interrupt")

> diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gs=
p/cmdq.rs
> index 8d2b29f0e2c0f..83c842f00d51b 100644
> --- a/drivers/gpu/nova-core/gsp/cmdq.rs
> +++ b/drivers/gpu/nova-core/gsp/cmdq.rs

[ ... ]

> @@ -741,10 +745,20 @@ fn await_msg_with<R>(
>      ///
>      /// # Errors
>      ///
> -    /// `EIO` if a message fails framing validation.
> +    /// - `EIO` if a message fails framing validation.
> +    /// - `ETIMEDOUT` if messages remain on the queue after [`Self::DRAI=
N_TIMEOUT`].
>      fn drain(&mut self) -> Result {
> +        let start =3D Instant::<Monotonic>::now();
> +
>          loop {
>              match self.consume_element(Delta::ZERO, |message| message.lo=
g(self.dev)) {
> +                Ok(()) if start.elapsed() > Self::DRAIN_TIMEOUT =3D> {
> +                    if self.gsp_mem.gspq_readable_slots() =3D=3D 0 {
> +                        return Ok(());
> +                    }
> +                    dev_err!(self.dev, "GSP receive: drain timed out\n");
> +                    return Err(ETIMEDOUT);
> +                }
>                  Ok(()) =3D> (),
>                  // No more message pending on the queue, drain is comple=
te.
>                  Err(ETIMEDOUT) =3D> return Ok(()),

[Severity: Medium]
Can returning ETIMEDOUT here permanently disable GSP interrupts even when
the message queue is healthy?

GspInterrupt::handle_threaded() in drivers/gpu/nova-core/irq/gsp.rs treats
any error from self.cmdq.drain() as a malformed message stuck at the queue
head and disables GSP_INTR_0_VECTOR via self.tree.disable_leaf().  Because
drain() checks wall-clock time while handle_threaded() is preemptible and
logs each message, a transient scheduling or printk stall over one second
with another message queued returns ETIMEDOUT and silences both SWGEN0 and
falcon fault interrupts until device reset.

In Gsp::shutdown_gsp() (drivers/gpu/nova-core/gsp/boot.rs), latching the
first drain() error likewise stops draining for the rest of the 5-second
suspend poll and fails shutdown_gsp() with ETIMEDOUT even if the GSP
suspends cleanly.  Documentation/gpu/nova/core/interrupts.rst (referenced
by Cmdq::drain()) also still states that a drain only fails on bad framing
leaving the message at the queue head.

[Severity: Medium]
Does advancing cpu_read_ptr before returning ETIMEDOUT introduce a
probe-time race with GspInterrupt::handle_threaded()?

CPU0                              CPU1
Gpu::new()
  GspSubtree::new()  (IRQ enabled)
                                  GspInterrupt::handle_threaded()
                                    cmdq.drain()
                                      consumes messages, hits >1s
                                      returns Err(ETIMEDOUT)
                                    tree.disable_leaf(GSP_INTR_0_VECTOR)
  gsp.cmdq.drain()
    drains remaining messages
    returns Ok(())                <-- probe succeeds, IRQ disabled

Gpu::new() enables the GSP interrupt subtree before calling the initial
cmdq.drain()?.  Previously, an EIO error left the bad element at the queue
head so Gpu::new() also failed, whereas ETIMEDOUT advances cpu_read_ptr and
lets probe succeed with GSP_INTR_0_VECTOR already disabled.

Separately, GspIrq::new() registers the threaded handler without
IRQF_ONESHOT, so top-half GspInterrupt::handle() can keep setting
IRQTF_RUNTHREAD during the 1-second drain().  After handle_threaded() calls
disable_leaf(), irq_wait_for_interrupt() immediately re-enters it, and with
no disabled guard it spins in drain() for another full second while holding
Cmdq::inner.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-r000-follo=
wups-v2-0-208594460e07@nvidia.com?part=3D1
