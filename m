Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FE5606A327
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=EqJ9REOT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57421112BC6;
	Wed, 16 Dec 2026 19:11:11 +0000 (UTC)
X-Greylist: delayed 43066 seconds by postgrey-1.36 at gabe;
 Wed, 16 Dec 2026 19:11:04 UTC
Received: from mail-24418.protonmail.ch (mail-24418.protonmail.ch
 [109.224.244.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A7CA5112BBD
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 19:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1797448262; x=1797707462;
 bh=3UEcIBUxOpRN8SkcGealLKMzLxWAlaTqPZhfdk59SRE=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=EqJ9REOTIjovgT4OVeMpb8xuzhS5mOdwNFnEgi6TgVNg79GLlz/EpchjllB2Tzyn6
 g8giCzNWCAk8Ae9vP/3/DDne5d7T45thD7/1tG58ZyCfyTosTsGAS04wFpRmN+iLv3
 egxdDJyGD9th0ilF9/xgBFi5Y/kN9cxCX1WJDID66+O/beAxzFVSWje42Z6mAmqGu6
 0CRsn9pUJl6EIACxBaVJha8MlZGoPvn1X+FOSzi0yqEriDSPfSJrJWLigvmVHlcy5L
 zpfTW9nb1HfQ5u5B3GFYC7jQVtKBa5TcUaiaQT9Wuyh/py680MLBw58H5jfGlnGMaq
 VUXS5+Ct0AqLw==
Date: Wed, 16 Dec 2026 19:10:58 +0000
To: dri-devel@lists.freedesktop.org
From: K Frank <og_kbot@proton.me>
Cc: Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>,
 sashiko-reviews@lists.linux.dev
Subject: [PATCH v4] Documentation: accel/amdxdna: document tracepoints
Message-ID: <20261216191044.1439104-1-og_kbot@proton.me>
In-Reply-To: <20261216071254.1221368-1-og_kbot@proton.me>
References: <20261216071254.1221368-1-og_kbot@proton.me>
Feedback-ID: 163388990:user:proton
X-Pm-Message-ID: 078de6c152bbd85e1b46ce198c7d7481270f9a82
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I wrote a tracing tool for the amdxdna driver (ftrace/tracefs
capture of the amdxdna event set, rendered into Perfetto UI) and
found that the six tracepoints it exports are documented nowhere:
include/trace/events/amdxdna.h carries no comments and
Documentation/accel/amdxdna/ does not mention tracing. Using them
required reading the semantics out of the driver and the DRM GPU
scheduler: the hardware-context naming scheme, the job lifecycle
phase order, and the fact that the fence=3D(context, seqno) pair in
xdna_job events is the job's fence identity and the intended key
for pairing a job's events.

This patch documents all three in Documentation/accel/amdxdna/:

- the hardware-context naming scheme (hwctx.<pid>.<fw_ctx_id>),
  which provides process attribution in shared-NPU use;
- the job lifecycle phases, with the emitting source location for
  each, including phases that do not occur on AIE2 hardware and
  the error-path asymmetries;
- the pairing contract: xdna_job events carry the fence identity
  of the DRM scheduler's finished fence (s_fence->finished, per
  include/trace/events/amdxdna.h); the driver's hardware fence
  (job->fence) is signaled underneath it and is not traced.
  Grouping xdna_job events on the pair reconstructs the
  device-side lifecycle; the amdxdna_debug_point phases carry no
  fence identity and are joined via the hwctx name and job
  sequence number (join keys documented per event);
- the mailbox tracepoints (IRQ, rx worker, ring-buffer head/tail).

Every statement is derived from the source at the base commit;
nothing is based on observed behavior that the source does not
show. Tooling I built against these tracepoints was used to
validate the documented behavior on real hardware, but no claim
in the document rests on it.

No functional changes: no TP_printk format changes, no new
tracepoints, no driver code changes. Documentation only.

Based on v7.4-rc6.

Signed-off-by: K Frank <og_kbot@proton.me>
---

Changes in v4 (addressing the sashiko review of v3):

- separate the lifecycle-phase bullet list from the preceding
  notes list with a lead-in line; reStructuredText merged the two
  same-marker lists into one;
- correct the sentence the other way around: what does not occur
  on AIE2 is "job returned to user", not xdna_job events (all
  xdna_job call sites are on AIE2 paths);
- joining debug_point numbers against the fence seqno silently
  mis-joins each job to its predecessor's events (off-by-one),
  not empty results; wording corrected;
- example: do not imply fw_ctx_id 0 is the "first" hardware
  context of a client (it is firmware-assigned); completion
  phases run in the mailbox receive and scheduler free-job
  workqueues (job free is not on an IRQ path).
---
 Documentation/accel/amdxdna/index.rst       |   1 +
 Documentation/accel/amdxdna/tracepoints.rst | 211 ++++++++++++++++++++
 2 files changed, 212 insertions(+)
 create mode 100644 Documentation/accel/amdxdna/tracepoints.rst

diff --git a/Documentation/accel/amdxdna/index.rst b/Documentation/accel/am=
dxdna/index.rst
index 38c16939f..b1922b71e 100644
--- a/Documentation/accel/amdxdna/index.rst
+++ b/Documentation/accel/amdxdna/index.rst
@@ -9,3 +9,4 @@ The accel/amdxdna driver supports the AMD NPU (Neural Proce=
ssing Unit).
 .. toctree::
=20
    amdnpu
+   tracepoints
diff --git a/Documentation/accel/amdxdna/tracepoints.rst b/Documentation/ac=
cel/amdxdna/tracepoints.rst
new file mode 100644
index 000000000..6ef59de55
--- /dev/null
+++ b/Documentation/accel/amdxdna/tracepoints.rst
@@ -0,0 +1,211 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
+ amdxdna Tracepoints
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D
+
+The amdxdna driver exports tracepoints via the common ftrace
+infrastructure. They are the driver's instrumentation for the NPU
+command path: hardware-context (hwctx) job lifecycle and firmware
+mailbox traffic. The events appear under
+``/sys/kernel/tracing/events/amdxdna/`` and can be consumed with the
+standard ftrace tooling (tracing_on, perf, trace-cmd).
+
+Three families of events exist:
+
+- ``amdxdna_debug_point`` - a generic string-valued marker
+  (name, number, message).
+- ``xdna_job`` - a structured per-job event carrying the DRM
+  scheduler's ``finished``-fence identity of the job.
+- ``mbox_irq_handle``, ``mbox_rx_worker``, ``mbox_set_head``,
+  ``mbox_set_tail`` - firmware mailbox activity.
+
+Hardware context naming
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+The driver names each hardware context ``hwctx.<pid>.<fw_ctx_id>``,
+where ``<pid>`` is the client process's PID and ``<fw_ctx_id>`` is
+the firmware-assigned context id
+(``amdxdna_ctx.c``, hwctx->name allocation). Job events therefore
+carry process attribution in the event name itself, which allows
+per-process analysis when several clients share the NPU.
+
+Job lifecycle
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+The phases are emitted in the following order under normal
+operation. Note three non-obvious details:
+
+- ``job run`` is emitted at the entry of the scheduler run
+  callback, before the command is submitted to firmware.
+- The phases run in different execution contexts: the submit-side
+  phases (``job received``, ``job pushed``, ``job run``, ``sent to
+  device``) on the submitting task and the scheduler worker, and
+  the completion phases (``signaling fence``, ``job free``, ``job
+  release``) in the mailbox receive and scheduler free-job
+  workqueues. Events from
+  different CPUs are not globally ordered against each other; a
+  fast completion can trace ``signaling fence`` before ``sent to
+  device`` of the same job.
+- Early error returns at the top of the run callback emit ``job
+  run`` without ``sent to device``; a failed submission emits
+  ``sent to device`` but never ``signaling fence``.
+
+The phases themselves:
+
+- ``job received`` - ioctl entry (``amdxdna_debug_point``;
+  ``amdxdna_ctx.c``). The event *name* is the submitting task's
+  ``comm`` and the number is the ioctl request type
+  (``args->type``; e.g. 0 for AMDXDNA_CMD_SUBMIT_EXEC_BUF).
+- ``job pushed`` - emitted after the job has been handed to the DRM
+  scheduler, at the end of the submit ioctl
+  (``amdxdna_debug_point``; ``amdxdna_ctx.c``). Because the
+  scheduler worker can start the job before the submit ioctl
+  returns, ``job run`` may be traced before ``job pushed``.
+- ``job run`` - entry of the driver's ``run_job`` callback
+  (``xdna_job``; ``aie2_ctx.c``).
+- ``sent to device`` - at the end of the run callback, after the
+  submission attempt (``xdna_job``; ``aie2_ctx.c``). The event is
+  emitted even when the submission failed; only the two early
+  error returns at the top of the callback (no mailbox channel,
+  dead ``mm``) skip it.
+- ``signaling fence`` - job completion, immediately before the
+  driver's hardware fence is signaled (``xdna_job``;
+  ``aie2_ctx.c``). Note the distinction: the fence that gets
+  signaled here is the driver's own ``job->fence``; the fence
+  identity carried by ``xdna_job`` events is the DRM scheduler's
+  ``finished`` fence (see "Job pairing contract" below). The
+  scheduler signals its ``finished`` fence separately via its own
+  completion path.
+- ``job free`` - start of the scheduler ``free_job`` callback
+  (``xdna_job``; ``aie2_ctx.c``).
+- ``job release`` - final release of the job object, when its last
+  reference drops (``amdxdna_debug_point``; ``amdxdna_ctx.c``).
+
+One phase does not occur on AIE2 hardware and is listed for
+completeness:
+
+- ``job returned to user`` - emitted only in the wait-command ioctl
+  path, and only when ``ops->cmd_wait`` is implemented
+  (``amdxdna_ctx.c``). ``aie2_ops`` implements ``cmd_submit`` but
+  leaves ``cmd_wait`` unset, so ``job returned to user`` events do
+  not occur on AIE2 devices. On AIE4 VF devices (``aie4_vf_ops``, which
+  implements ``cmd_wait`` without ``cmd_submit``), both ``job
+  received`` (traced at submit-ioctl entry, before the command
+  type check) and ``job returned to user`` fire, but no ``xdna_job``
+  events do; submission fails with ``-EOPNOTSUPP``.
+
+In ``xdna_job`` events, ``op`` is ``DEFAULT_IO`` for normal
+userspace execbuf jobs (their ``drv_cmd`` is NULL); it carries a
+driver command opcode only for driver-internal commands such as
+debug-BO sync. ``job free`` always records ``DEFAULT_IO`` because
+the command object may already have been freed at that point
+(``aie2_ctx.c``). Specific opcode values are driver-private and
+not documented here.
+
+Job pairing contract
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+``xdna_job`` events carry ``fence=3D(context:%llu, seqno:%llu)``. This
+pair is the identity of the job and is the intended key for
+reconstructing a job's lifecycle from a trace. The traced fence is
+the DRM scheduler's ``finished`` fence for the job
+(``s_fence->finished``; ``include/trace/events/amdxdna.h``). The
+driver's hardware fence (``job->fence``) is signaled underneath it
+by ``aie2_sched_notify`` and is not traced.
+
+For reference, the DRM GPU scheduler allocates a context pair per
+entity via ``dma_fence_context_alloc(2)`` and guarantees only that
+``finished.context =3D=3D scheduled.context + 1``
+(``drivers/gpu/drm/scheduler/sched_fence.c``). No even/odd parity
+is guaranteed by the allocator, and other kernel callers allocate
+single contexts from the same global counter, so tools must not
+classify events by context parity.
+
+Consequently:
+
+- ``(fence_context, fence_seqno)`` identifies a job among the jobs
+  of its hardware context. Contexts are globally unique and never
+  reused, but they do not disambiguate seqno reuse: all jobs of one
+  entity share the entity's context, so a wrapped seqno collides
+  with an old job of the same context (the scheduler's own live-
+  fence comparison uses the signed half of the seqno space, which
+  is a different mechanism from what a passive tracer sees).
+- The seqno is an unsigned 32-bit counter scoped to one scheduler
+  entity; exact reuse requires 2^32 jobs on a single hardware
+  context. This is theoretical - it requires an extraordinary job
+  volume on one context.
+- Distinguish the two sequence numbers in ``xdna_job`` lines:
+  ``seq#`` is the job's sequence (``job->seq``), ``seqno`` is the
+  finished-fence seqno of the same job. They advance together
+  under the hardware context's I/O lock with an offset of one
+  (``fence_seqno =3D=3D job->seq + 1``); joining ``job pushed`` or
+  ``job release`` numbers against ``seqno`` silently mis-joins
+  each job to its predecessor's events.
+- Grouping ``xdna_job`` events on the pair and ordering by
+  timestamp reconstructs the device-side lifecycle (``job run``
+  through ``job free``). The ``amdxdna_debug_point`` phases carry
+  no fence identity; their keys are:
+
+  - ``job received``: name =3D submitting task's ``comm``, number =3D
+    ioctl request type. Not joinable to a job by itself.
+  - ``job pushed``: name =3D hwctx name, number =3D job sequence
+    (``job->seq``, printed as ``seq#`` in ``xdna_job`` lines).
+    Joinable.
+  - ``job release``: name =3D hwctx name, number =3D job sequence.
+    Joinable.
+  - ``job returned to user``: name =3D the *waiting* task's ``comm``
+    (the caller of the wait-command ioctl, not necessarily the
+    submitter), number =3D the 64-bit command index passed by
+    userspace, which is not a fence seqno. The event is emitted
+    after ``cmd_wait`` returns, whether or not the wait succeeded
+    (it is skipped only when the hardware-context handle is
+    invalid).
+
+  The ``signaling fence`` event marks completion; its trace
+  timestamp is the job's completion time.
+
+Mailbox tracepoints
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+Firmware commands travel a mailbox channel managed by the driver:
+
+- ``mbox_irq_handle`` - mailbox IRQ received.
+- ``mbox_rx_worker`` - receive worker processing messages.
+- ``mbox_set_head`` / ``mbox_set_tail`` - ring-buffer head/tail
+  updates on a channel.
+
+The mailbox events all carry the constant mailbox name
+``xdna_mailbox``. ``mbox_set_head``/``mbox_set_tail`` render as
+``xdna_mailbox.<irq> id 0x... opcode 0x...`` where ``<irq>`` is
+the MSI-X IRQ number of the channel passed as an 8-bit field, so
+IRQ numbers >=3D 256 wrap modulo 256 in these two events (the IRQ
+number itself is not truncated in ``mbox_irq_handle`` and
+``mbox_rx_worker``, which carry it as a full integer). These
+events are useful for correlating command submission with firmware
+activity, e.g. when a job stays unusually long between ``job run``
+and ``signaling fence``.
+
+Example
+=3D=3D=3D=3D=3D=3D=3D
+
+The following is a synthetic, abbreviated example - a job of a
+client with PID 1234 (one of that client's hardware contexts),
+request type 0
+(AMDXDNA_CMD_SUBMIT_EXEC_BUF). ``job returned to user`` never
+occurs on AIE2 hardware and is omitted::
+
+        amdxdna_debug_point:    lemond:0 job received
+        amdxdna_debug_point:    hwctx.1234.0:42 job pushed
+        xdna_job: fence=3D(context:101, seqno:43), hwctx.1234.0 seq#:42 jo=
b run, op=3D0
+        xdna_job: fence=3D(context:101, seqno:43), hwctx.1234.0 seq#:42 se=
nt to device, op=3D0
+        xdna_job: fence=3D(context:101, seqno:43), hwctx.1234.0 seq#:42 si=
gnaling fence, op=3D0
+        xdna_job: fence=3D(context:101, seqno:43), hwctx.1234.0 seq#:42 jo=
b free, op=3D0
+        amdxdna_debug_point:    hwctx.1234.0:42 job release
+
+Note the ``job received`` marker is attributed to the submitting
+task's ``comm`` (here ``lemond``) and carries the ioctl request
+type, while all later events carry the hardware-context name. The
+traced context is the scheduler's ``finished`` fence context for
+the job; the driver's hardware fence and the scheduler's
+``scheduled`` fence are not traced.
--=20
2.56.1


