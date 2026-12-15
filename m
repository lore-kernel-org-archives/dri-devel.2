Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C6C606A332
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nO253/YZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CC7B10E70D;
	Tue, 15 Dec 2026 04:54:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4936610E3E2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 04:54:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 17A7340267;
 Tue, 15 Dec 2026 04:54:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA6D11F00936;
 Tue, 15 Dec 2026 04:54:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797310463;
 bh=DwhKcWu96YlURp99D1KoOgUM9r9zl+2eUwUX6b0aQqY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nO253/YZTL/n9SPgbE3QnwPzsr9nExSW0EfHfAp3qANb20Bh4c5/QFKcgBIGmrb3D
 P/DOPDHwqfsAQpBI+GOpzRz3SF4HGxK5xjM2fAI3sHmQWnFhh0VsWlHpebDK922hoK
 R5gLnG/dmBrUe/VyNX8DQFABXnZV3P9LDId//mVg6U7ojifAvytKpZsheFtgPwMyPx
 Mp0GzzAekEjI9k5FAy6zNUTF5Kt+MPVx7VN5VO4mJioqVmd4hgNJUxZtUs1F9Bp2w7
 jdKo7OcZ/C8F2vqg/RwlK39QK1Qfl8XL7oOYj1wJliHbPpFnM5wbDJVO3KOGpPUfli
 dDiWd7sBIeKtQ==
Message-ID: <sashiko-outbox-269996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] Documentation: accel/amdxdna: document tracepoints
To: "K Frank" <og_kbot@proton.me>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261215043624.704575-1-og_kbot@proton.me>
References: <20261212095841.719085-1-og_kbot@proton.me>
 <20261215043624.704575-1-og_kbot@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 04:54:22 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Low] Documentation: accel/amdxdna: wrong fence in xdna_job summary
  and commit log
- [Low] Documentation: accel/amdxdna: cmd_wait event occurs on AIE4 VF
  devices
- [Low] Documentation: accel/amdxdna: mailbox events log xdna_mailbox
  and msix_irq
- [Low] Documentation: accel/amdxdna: conflated seqno/seq# and
  impossible example
- [Low] Documentation: accel/amdxdna: incomplete run_job and signaling
  fence order
- [Low] Documentation: accel/amdxdna: wrong fields and error path for
  cmd_wait event
--

commit a1fba053b03dc89bdd36abb371494a38673b3c55
Author: K Frank <og_kbot@proton.me>

Documentation: accel/amdxdna: document tracepoints

This patch adds tracepoints.rst under Documentation/accel/amdxdna/ and
links it from index.rst to document the amdxdna driver's hardware-context
naming, job lifecycle, fence pairing contract, and mailbox tracepoints.

> diff --git a/Documentation/accel/amdxdna/tracepoints.rst b/Documentation/=
accel/amdxdna/tracepoints.rst
> new file mode 100644
> index 0000000000000..2321a48bec911
> --- /dev/null
> +++ b/Documentation/accel/amdxdna/tracepoints.rst
> @@ -0,0 +1,174 @@

[ ... ]

> +Three families of events exist:
> +
> +- ``amdxdna_debug_point`` - a generic string-valued marker
> +  (name, number, message).
> +- ``xdna_job`` - a structured per-job event carrying the fence
> +  identity of the job's driver hardware fence.

[Severity: Low]
Doesn't xdna_job carry the DRM scheduler's finished fence rather than the
driver's hardware fence?  In include/trace/events/amdxdna.h, xdna_job
records sched_job->s_fence->finished, which contradicts this summary and
matches the later "Job lifecycle" and "Job pairing contract" sections.

Also, the commit message contains literal HTML entities in
"hwctx.&lt;pid&gt;.&lt;fw_ctx_id&gt;" instead of angle brackets.

[ ... ]

> +Job lifecycle
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +The phases are emitted in the following order under normal
> +operation. Note two non-obvious details: ``job run`` is emitted at
> +the entry of the scheduler run callback, before the command is
> +submitted to firmware, and early error returns in that callback
> +emit ``job run`` without ever emitting ``sent to device``.

[Severity: Low]
Can "signaling fence" be emitted before "sent to device" under normal
operation?  aie2_sched_job_run() submits the command to firmware before
calling trace_xdna_job() for "sent to device", so a fast completion IRQ
on another CPU can race ahead:

CPU0                              CPU1
aie2_sched_job_run()
  mailbox_set_tailptr()
                                  mailbox_rx_worker()
                                    aie2_sched_notify()
                                      trace_xdna_job("signaling fence")
  trace_xdna_job("sent to device")

In addition, when aie2_sched_job_run() fails (either on an early return
or after a failed mailbox submission that still emits "sent to device"),
aie2_sched_notify() never runs, so "signaling fence" is skipped before
"job free" and "job release".

[ ... ]

> +One phase does not occur on AIE2 hardware and is listed for
> +completeness:
> +
> +- ``job returned to user`` - emitted only in the wait-command ioctl
> +  path, and only when ``ops->cmd_wait`` is implemented
> +  (``amdxdna_ctx.c``). ``aie2_ops`` implements ``cmd_submit`` but
> +  leaves ``cmd_wait`` unset, so this event does not occur on
> +  current NPU devices.

[Severity: Low]
Does "job returned to user" actually occur on supported AIE4 NPU3 VF
devices?  dev_npu3_vf_info sets ops to aie4_vf_ops, which implements
aie4_cmd_wait() and leaves cmd_submit unset.

On those devices, amdxdna_drm_wait_cmd_ioctl() emits "job returned to
user", while the DRM-scheduler xdna_job lifecycle described above applies
only to AIE2 devices.

[ ... ]

> +  - ``job pushed``: name =3D hwctx name, number =3D job seqno.
> +    Joinable.
> +  - ``job release``: name =3D hwctx name, number =3D job seqno.
> +    Joinable.

[Severity: Low]
Should this distinguish xdna_job's 64-bit seq# field (job->seq) from the
32-bit DRM scheduler fence_seqno?  Calling job->seq "job seqno" right
after using "seqno" for fence_seqno can mislead trace parsers into
joining "job pushed" and "job release" on the wrong field.

Also, in aie2_cmd_submit(), drm_sched_job_arm() and hwctx->priv->seq++
advance together under hwctx->priv->io_lock, so fence_seqno is always
(u32)(job->seq + 1).  The example below pairing seqno:1 with seq#:42
cannot occur on real hardware (seq#:42 corresponds to seqno:43).

> +  - ``job returned to user``: name =3D submitting task's ``comm``,
> +    number =3D seqno. Does not occur on AIE2 hardware.

[Severity: Low]
Are both fields of "job returned to user" described accurately here?  In
amdxdna_drm_wait_cmd_ioctl(), current->comm is the waiting task calling
AMDXDNA_WAIT_CMD (not necessarily the submitting task), and args->seq is
the 64-bit UMQ command index from userspace rather than a fence seqno.

In addition, the tracepoint runs unconditionally after ops->cmd_wait()
returns, so it is emitted even when the wait fails (e.g. -ETIME or
-ERESTARTSYS).

[ ... ]

> +The ``mbox_set_head``/``mbox_set_tail`` events carry the channel
> +name/id, message id, and firmware opcode. These events are useful
> +for correlating command submission with firmware activity, e.g.
> +when a job stays unusually long between ``job run`` and
> +``signaling fence``.

[Severity: Low]
Do mbox_set_head and mbox_set_tail actually carry a channel name and
channel ID?  In amdxdna_mailbox.c, all four mailbox tracepoints pass the
constant string "xdna_mailbox" (MAILBOX_NAME) and the Linux IRQ number
mb_chann->msix_irq from pci_irq_vector().

Also, xdna_mbox_msg declares chann_id as u8, so Linux IRQ numbers >=3D 256
are truncated modulo 256 in mbox_set_head and mbox_set_tail, unlike
mbox_irq_handle and mbox_rx_worker which take int irq.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215043624.7045=
75-1-og_kbot@proton.me?part=3D1
