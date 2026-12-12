Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B580606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 10:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=WVbNYw0l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 940F010E4AD;
	Sat, 12 Dec 2026 10:10:12 +0000 (UTC)
Received: from mail-4321.protonmail.ch (mail-4321.protonmail.ch [185.70.43.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 255D810E197
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 10:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1797069552; x=1797328752;
 bh=OlFZiEKrWnG5dOxL4yWNcnkD7J/11ZQq9WGKMRM8P0Q=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=WVbNYw0lYMhr27WmNlwPmjIAnhOYTcc9LDomdMD1w58tq86BllMBETHzhq9LdCEUT
 1K5AovlTBLOTTTgBpVxP21u96Lcr+IzjCLfrCjjaM7SAHpdmWg30x2KBVDL5rcxuTf
 p10cYLzg0U5rxH/8KGP87W+Wndn8vsP0vdBP3ZE2041aUKB2a5nhDHex3ahJJdJbFq
 ifYvPoQHZ0R7yIJafCm8y+8V4Z2yQKk7fnG5Jq8oYqtilp2HIvTIbhyWFbKypPDiBh
 jakmsb5ibizsuWQsH0E5t/QiiO+iIgE1PQVIY/kUqxEOz5Te1l1BTa4jr3OLPrPlmV
 3CMLC7Ma/KhKQ==
Date: Sat, 12 Dec 2026 09:59:05 +0000
To: dri-devel@lists.freedesktop.org
From: K Frank <og_kbot@proton.me>
Cc: Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>
Subject: [PATCH] Documentation: accel/amdxdna: document tracepoints
Message-ID: <20261212095841.719085-1-og_kbot@proton.me>
Feedback-ID: 163388990:user:proton
X-Pm-Message-ID: c9c3026ce481d8e80d8b40521e46164e1be18721
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sat, 12 Dec 2026 10:10:11 +0000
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I wrote a tracing tool for the amdxdna driver (ftrace/tracefs
capture of the amdxdna event set, rendered into Perfetto UI) and
found that the six tracepoints it exports are documented nowhere:
include/trace/events/amdxdna.h carries no comments and
Documentation/accel/amdxdna/ does not mention tracing. Using them
required reading the semantics out of the driver and the DRM GPU
scheduler: the hardware-context naming scheme, the job lifecycle
phase order, and =E2=80=94 least obvious =E2=80=94 the fact that the
fence=3D(context, seqno) pair in xdna_job events is the DRM
scheduler's finished-fence identity and the intended key for
pairing a job's events.

This patch documents all three in Documentation/accel/amdxdna/:

- the hardware-context naming scheme (hwctx.<pid>.<fw_ctx_id>),
  which provides process attribution in shared-NPU use;
- the job lifecycle phases in emission order, with the emitting
  source location for each;
- the pairing contract: xdna_job events carry the DRM scheduler's
  finished-fence identity (fence_context, fence_seqno). Entities
  allocate a globally unique context pair via
  dma_fence_context_alloc(2) =E2=80=94 scheduled is even, finished is
  odd; both share the job's seqno. Grouping xdna_job events on
  the pair reconstructs the device-side lifecycle; the
  amdxdna_debug_point phases carry no fence identity and are
  joined via the hwctx name and job sequence number. The 32-bit
  per-entity seqno becomes a practical concern only around ~2^31
  jobs on a single entity, with the context disambiguating.
- the mailbox tracepoints (IRQ, rx worker, ring-buffer head/tail).

Every statement is derived from the source at the base commit;
nothing is based on observed behavior that the source does not
show. Tooling I built against these tracepoints was used to
validate the documented pairing behavior on real hardware, but no
claim in the document rests on it.

No functional changes: no TP_printk format changes, no new
tracepoints, no driver code changes. Documentation only.

Based on v7.4-rc6.

Signed-off-by: K Frank <og_kbot@proton.me>
---
 Documentation/accel/amdxdna/index.rst       |   1 +
 Documentation/accel/amdxdna/tracepoints.rst | 133 ++++++++++++++++++++
 2 files changed, 134 insertions(+)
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
index 000000000..5c0b82ee2
--- /dev/null
+++ b/Documentation/accel/amdxdna/tracepoints.rst
@@ -0,0 +1,133 @@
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
+  scheduler fence identity of the job.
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
+A single job passes through the following phases, emitted in order:
+
+- ``job received`` - ioctl entry (``amdxdna_debug_point``;
+  ``amdxdna_ctx.c``). The event *name* is the submitting task's
+  ``comm``.
+- ``job pushed`` - sequence number assigned, job submitted to the
+  DRM scheduler (``amdxdna_debug_point``; ``amdxdna_ctx.c``).
+- ``sent to device`` - scheduler run callback, command submitted to
+  firmware (``xdna_job``; ``aie2_ctx.c``).
+- ``job run`` - start of the driver's ``run_job`` callback
+  (``xdna_job``; ``aie2_ctx.c``).
+- ``signaling fence`` - job completion, immediately before the
+  scheduler finished fence is signaled (``xdna_job``; ``aie2_ctx.c``).
+- ``job returned to user`` - ioctl completion path
+  (``amdxdna_debug_point``; ``amdxdna_ctx.c``).
+- ``job release`` - job object release (``amdxdna_debug_point``;
+  ``amdxdna_ctx.c``).
+- ``job free`` - final free of the job (``xdna_job``; ``aie2_ctx.c``).
+
+In ``xdna_job`` events, ``op`` is the driver command opcode for the
+job (``job->drv_cmd->opcode``, or ``DEFAULT_IO`` when the job carries
+no command; ``aie2_ctx.c``); specific values are
+driver-private and not documented here.
+
+Job pairing contract
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
+
+``xdna_job`` events carry ``fence=3D(context:%llu, seqno:%llu)``. This
+pair is the identity of the job and is the intended key for
+reconstructing a job's lifecycle from a trace.
+
+The pair comes from the DRM GPU scheduler. When the scheduler entity
+for a hardware context is initialized, it allocates a globally unique
+pair of fence contexts via ``dma_fence_context_alloc(2)``
+(``drivers/gpu/drm/scheduler/sched_entity.c``); the allocator
+advances a global atomic counter, so contexts are never reused and
+the ``scheduled`` fence of a job always carries the even context
+while the ``finished`` fence carries the odd one. When a job is
+armed, one sequence number is assigned per entity
+(``drivers/gpu/drm/scheduler/sched_fence.c``) and written to both
+fences; the ``scheduled`` fence uses the entity's even context and
+the ``finished`` fence - the one amdxdna traces - uses the odd
+context with the same seqno.
+
+Consequently:
+
+- ``(fence_context, fence_seqno)`` uniquely identifies a job for the
+  lifetime of its scheduler entity; contexts are globally unique and
+  never reused, subject to the seqno caveat below.
+- Grouping ``xdna_job`` events on the pair and ordering by timestamp
+  reconstructs the device-side lifecycle (``sent to device`` through
+  ``job free``). The ``amdxdna_debug_point`` phases carry no fence
+  identity; they are joined to the job via the hardware-context
+  name and job sequence number. The ``signaling fence`` event marks
+  completion: it is emitted immediately before the scheduler's
+  finished fence is signaled, and its trace timestamp is the job's
+  completion time.
+- The seqno is a 32-bit counter scoped to one scheduler entity.
+  With roughly two billion jobs on a single entity, seqno reuse
+  becomes a practical concern; the fence context disambiguates.
+  This is theoretical - it requires an extraordinary job volume on
+  one hardware context.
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
+The ``mbox_set_head``/``mbox_set_tail`` events carry the channel
+name/id, message id, and firmware opcode. These events are useful
+for correlating command submission with firmware activity, e.g.
+when a job stays in the ``sent to device`` phase unusually long.
+
+Example
+=3D=3D=3D=3D=3D=3D=3D
+
+The following is a synthetic, abbreviated example - a job of a
+client with PID 1234 (first hwctx of that client); the
+``job returned to user`` and ``job release`` debug_point events are
+omitted::
+
+        amdxdna_debug_point:    lemond:6 job received
+        amdxdna_debug_point:    hwctx.1234.0:42 job pushed
+        xdna_job: fence=3D(context:101, seqno:1), hwctx.1234.0 seq#:42 sen=
t to device, op=3D0
+        xdna_job: fence=3D(context:101, seqno:1), hwctx.1234.0 seq#:42 job=
 run, op=3D0
+        xdna_job: fence=3D(context:101, seqno:1), hwctx.1234.0 seq#:42 sig=
naling fence, op=3D0
+        xdna_job: fence=3D(context:101, seqno:1), hwctx.1234.0 seq#:42 job=
 free, op=3D0
+
+Note the ``job received`` marker is attributed to the submitting
+task's ``comm`` (here ``lemond``), while all later events carry the
+hardware-context name. The traced context is the finished fence's
+(odd); the corresponding scheduled fence of the same job lives on
+even context 100 and is not traced.
--=20
2.56.1


