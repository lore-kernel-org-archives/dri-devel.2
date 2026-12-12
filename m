Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B96606A325
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 10:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LL3RGew/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DBDF10E1DE;
	Sat, 12 Dec 2026 10:36:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E54210E1DE
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 10:36:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0E3F0600EC;
 Sat, 12 Dec 2026 10:36:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23F01F00936;
 Sat, 12 Dec 2026 10:36:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797071766;
 bh=J+DY5cU0UR2BPzH8FIU1qrXrg0UoR9UuMbnOVmvLWSw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=LL3RGew/In78mc1altCSrfE3VXqalnW8W/rWdy0nQC1xjo5jl8GkHw4NtaPtc3mL0
 SRQdPaGDBb2Urgxy7cECoikkPyKgBiSR1gyaTRVG+iZqb32friE/coBwsvIAru/1s5
 RO0rl3IFaOmGHxfv9BO+XptyBW6GVJCiJJwGZHxUQjvEJMB/MI26onv9YkHBWaMXX1
 9nQaKehnAITeZNliaLhg/vpU0F/jVkHivQokcmtCaexuX2b82HxpfOXoAyaEodZA5J
 ZEcU927j7SoiOan/wKrcewVtI10XI7imrlo/OLxVUYPS2Q2xDodBr7EqniLmd8diKE
 pS44lWRiHIuhw==
Message-ID: <sashiko-outbox-265397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Documentation: accel/amdxdna: document tracepoints
To: "K Frank" <og_kbot@proton.me>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261212095841.719085-1-og_kbot@proton.me>
References: <20261212095841.719085-1-og_kbot@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 10:36:06 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Low] Documentation: accel/amdxdna: inverted job run and sent to
  device order
- [Low] Documentation: accel/amdxdna: inverted job free/release order
  and op field
- [Low] Documentation: accel/amdxdna: false even/odd parity claim for
  fence contexts
- [Low] Documentation: accel/amdxdna: wrong seqno wraparound and context
  disambiguation
- [Low] Documentation: accel/amdxdna: wrong debug_point keys, cmd_wait,
  and example
- [Low] Documentation: accel/amdxdna: signaling fence targets hw fence,
  not finished
--

commit f24133b9ea06757ca47ace861eddd2beab41cdeb
Author: K Frank <og_kbot@proton.me>

Documentation: accel/amdxdna: document tracepoints

This commit adds Documentation/accel/amdxdna/tracepoints.rst and links it
from Documentation/accel/amdxdna/index.rst to document the amdxdna
driver's ftrace events, hardware-context naming, job lifecycle, fence
pairing contract, and mailbox tracepoints.

> diff --git a/Documentation/accel/amdxdna/tracepoints.rst b/Documentation/=
accel/amdxdna/tracepoints.rst
> new file mode 100644
> index 0000000000000..5c0b82ee2544a
> --- /dev/null
> +++ b/Documentation/accel/amdxdna/tracepoints.rst
> @@ -0,0 +1,133 @@

[ ... ]

> +A single job passes through the following phases, emitted in order:
> +
> +- ``job received`` - ioctl entry (``amdxdna_debug_point``;
> +  ``amdxdna_ctx.c``). The event *name* is the submitting task's
> +  ``comm``.
> +- ``job pushed`` - sequence number assigned, job submitted to the
> +  DRM scheduler (``amdxdna_debug_point``; ``amdxdna_ctx.c``).
> +- ``sent to device`` - scheduler run callback, command submitted to
> +  firmware (``xdna_job``; ``aie2_ctx.c``).
> +- ``job run`` - start of the driver's ``run_job`` callback
> +  (``xdna_job``; ``aie2_ctx.c``).

[Severity: Low]
Are the "sent to device" and "job run" phases inverted here?

In aie2_sched_job_run(), "job run" is emitted at function entry, before
submitting the command to firmware, and "sent to device" is emitted near
function exit.  Early error returns in aie2_sched_job_run() also emit
"job run" without emitting "sent to device".

The same reversed order appears in the "Job pairing contract" section
("sent to device" through "job free") and in the synthetic example.  In
addition, amdxdna_cmd_submit() invokes ops->cmd_submit() (which pushes
the job to the DRM scheduler) before emitting "job pushed", so "job run"
on the scheduler worker thread can be traced ahead of "job pushed".

> +- ``signaling fence`` - job completion, immediately before the
> +  scheduler finished fence is signaled (``xdna_job``; ``aie2_ctx.c``).

[Severity: Low]
Does "signaling fence" directly precede signaling the DRM scheduler's
finished fence, or the driver's own hardware fence?

aie2_sched_notify() emits "signaling fence" right before
dma_fence_signal(job->fence), which is the driver's hardware fence
rather than &job->base.s_fence->finished.

The scheduler's finished fence is signaled indirectly via
drm_sched_job_done_cb() (or in drm_sched_run_job_work() if
dma_fence_add_callback() returns -ENOENT).  The "Job pairing contract"
section repeats this same claim.

> +- ``job returned to user`` - ioctl completion path
> +  (``amdxdna_debug_point``; ``amdxdna_ctx.c``).

[Severity: Low]
Can a single job pass through both the xdna_job phases and "job returned
to user"?

"job returned to user" is emitted only in amdxdna_drm_wait_cmd_ioctl()
when ops->cmd_wait is set.  aie2_ops implements .cmd_submit but leaves
.cmd_wait NULL, whereas aie4_vf_ops implements .cmd_wait without
.cmd_submit, so no single job hits both paths.

The "Job pairing contract" section also claims amdxdna_debug_point
events join on hwctx name and job seqno.  Only "job pushed" and "job
release" log (hwctx->name, seq); "job received" logs (current->comm,
args->type) and "job returned to user" logs (current->comm, args->seq).

Finally, the synthetic example shows "lemond:6 job received", but
amdxdna_drm_submit_cmd_ioctl() only accepts AMDXDNA_CMD_SUBMIT_EXEC_BUF
(0) and rejects args->type 6 with -EINVAL.

> +- ``job release`` - job object release (``amdxdna_debug_point``;
> +  ``amdxdna_ctx.c``).
> +- ``job free`` - final free of the job (``xdna_job``; ``aie2_ctx.c``).
> +
> +In ``xdna_job`` events, ``op`` is the driver command opcode for the
> +job (``job->drv_cmd->opcode``, or ``DEFAULT_IO`` when the job carries
> +no command; ``aie2_ctx.c``); specific values are
> +driver-private and not documented here.

[Severity: Low]
Are "job release" and "job free" listed in reverse order here?

aie2_sched_job_free() emits "job free" before calling aie2_job_put(job)
to drop the scheduler's kref.  aie2_job_release() runs only when the
final reference drops to zero, calls amdxdna_sched_job_cleanup() to emit
"job release", and then calls kfree(job).

The description of "op" is also inaccurate: aie2_sched_job_free()
always emits DEFAULT_IO for "job free" regardless of job->drv_cmd, and
job->drv_cmd is NULL for normal userspace execbuf jobs (which carry a
user command BO rather than no command).

[ ... ]

> +for a hardware context is initialized, it allocates a globally unique
> +pair of fence contexts via ``dma_fence_context_alloc(2)``
> +(``drivers/gpu/drm/scheduler/sched_entity.c``); the allocator
> +advances a global atomic counter, so contexts are never reused and
> +the ``scheduled`` fence of a job always carries the even context
> +while the ``finished`` fence carries the odd one. When a job is
> +armed, one sequence number is assigned per entity
> +(``drivers/gpu/drm/scheduler/sched_fence.c``) and written to both
> +fences; the ``scheduled`` fence uses the entity's even context and
> +the ``finished`` fence - the one amdxdna traces - uses the odd
> +context with the same seqno.

[Severity: Low]
Does dma_fence_context_alloc(2) guarantee that scheduled contexts are
even and finished contexts are odd?

dma_fence_context_counter starts at 1 in drivers/dma-buf/dma-fence.c and
other callers routinely allocate single contexts via
dma_fence_context_alloc(1).  drm_sched_fence_init() only guarantees that
finished.context =3D=3D scheduled.context + 1, with no fixed parity.

Tools relying on finished contexts being odd could drop or misclassify
valid xdna_job events.  The example section and commit message repeat
this same even/odd claim.

[ ... ]

> +- The seqno is a 32-bit counter scoped to one scheduler entity.
> +  With roughly two billion jobs on a single entity, seqno reuse
> +  becomes a practical concern; the fence context disambiguates.

[Severity: Low]
Can the fence context disambiguate wrapped seqnos on the same entity?

entity->fence_context is allocated once in drm_sched_entity_init(), so
every job on that entity shares the same finished fence context; the
context only disambiguates jobs across different entities.

Also, drm_sched_fence_init() uses an unsigned 32-bit seqno, so exact
seqno reuse on a single entity happens after 2^32 (~4.29 billion) jobs
rather than ~2 billion (2^31 is only the signed half-space for comparing
live fences).  The commit message repeats both points.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212095841.7190=
85-1-og_kbot@proton.me?part=3D1
