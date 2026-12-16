Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB56606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 07:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A5ws8vuL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7424F10E1AB;
	Wed, 16 Dec 2026 07:23:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9056510E7B0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:23:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 49866412EF;
 Wed, 16 Dec 2026 07:23:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A8321F00936;
 Wed, 16 Dec 2026 07:23:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797405790;
 bh=QUKGY3T5amjuKre2NOIPhqapubhC64Jl4la0xFP08I4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=A5ws8vuLrfspCQOwcPo11SAyFEt7UCLdeVTUG6PP3XQDFxcBFWItDLGfMP/dp9ESU
 1kyvuvcRpPts5a0u5WQhw/W288PhdtTEDXdN08EC/qWxV649bpXplgsYVjJQB4A2ML
 tbxcs7rp5qZ906stJqDgQoLYOMxFkdM1/MHSIE62S+6PUQ2HRtiwgD0PaDQ4uAeT8w
 gYcoo+jNkVkOEFKB+/DeBBiishlvYy0GWmdVhWcSqeh0eJXwY8zjrU0WxpledN6y7y
 kEYBlEHaMb8OMFslKZHYgGN/jK+N1utvomYEVVT+pNC/b1O6LBXtqjHr+MtMK1p6Aa
 xvW5X5xSAmSOQ==
Message-ID: <sashiko-outbox-272367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] Documentation: accel/amdxdna: document tracepoints
To: "K Frank" <og_kbot@proton.me>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216071254.1221368-1-og_kbot@proton.me>
References: <20261216071254.1221368-1-og_kbot@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 07:23:09 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] docs: accel/amdxdna: tracepoints.rst wrongly claims no xdna_job
  on AIE2
- [Low] docs: accel/amdxdna: merged RST bullet lists in Job lifecycle
  section
- [Low] docs: accel/amdxdna: wrong-field join mis-joins adjacent jobs,
  not empty
--

commit c6b2da1e9a5e19787c80bd95399fe9107634a6b5
Author: K Frank <og_kbot@proton.me>

Documentation: accel/amdxdna: document tracepoints

This commit adds Documentation/accel/amdxdna/tracepoints.rst to document
the amdxdna driver's ftrace events, hardware context naming, job
lifecycle, job pairing contract, and mailbox tracepoints, and links it
from Documentation/accel/amdxdna/index.rst.

> diff --git a/Documentation/accel/amdxdna/tracepoints.rst b/Documentation/=
accel/amdxdna/tracepoints.rst
> new file mode 100644
> index 0000000000000..9d0a940e65df7
> --- /dev/null
> +++ b/Documentation/accel/amdxdna/tracepoints.rst
> @@ -0,0 +1,206 @@

[ ... ]

> +The phases are emitted in the following order under normal
> +operation. Note three non-obvious details:

[ ... ]

> +- Early error returns at the top of the run callback emit ``job
> +  run`` without ``sent to device``; a failed submission emits
> +  ``sent to device`` but never ``signaling fence``.
> +
> +- ``job received`` - ioctl entry (``amdxdna_debug_point``;

[Severity: Low]
Will reStructuredText merge these two bullet lists into one?  Because
both lists use the same "-" marker with only a blank line between them,
Sphinx will render the seven job lifecycle phases as items 4 through 10
of the "Note three non-obvious details:" list.

Adding a short lead-in line or subheading before "job received" would
separate them.

[ ... ]

> +- ``job returned to user`` - emitted only in the wait-command ioctl
> +  path, and only when ``ops->cmd_wait`` is implemented
> +  (``amdxdna_ctx.c``). ``aie2_ops`` implements ``cmd_submit`` but
> +  leaves ``cmd_wait`` unset, so no ``xdna_job`` events occur on
> +  AIE2 devices. On AIE4 VF devices (``aie4_vf_ops``, which

[Severity: Low]
Should this say "no job returned to user events" instead of "no xdna_job
events"?

aie2_ops implements cmd_submit and all trace_xdna_job() call sites live
in aie2_ctx.c, so xdna_job events do occur on AIE2 devices.  Leaving
ops->cmd_wait unset only causes amdxdna_drm_wait_cmd_ioctl() to return
-EOPNOTSUPP before emitting "job returned to user".

[ ... ]

> +- Distinguish the two sequence numbers in ``xdna_job`` lines:
> +  ``seq#`` is the job's sequence (``job->seq``), ``seqno`` is the
> +  finished-fence seqno of the same job. They advance together
> +  under the hardware context's I/O lock with an offset of one
> +  (``fence_seqno =3D=3D job->seq + 1``); joining on the wrong field
> +  silently produces empty results.

[Severity: Low]
Does joining on the wrong field produce empty results, or does it
silently mis-join adjacent jobs?

Consecutive jobs on a hardware context receive job->seq =3D 0, 1, 2, ...
and fence_seqno =3D 1, 2, 3, ....  Joining job->seq against fence_seqno
only yields empty results for a single isolated job; on any multi-job
trace, each job k >=3D 1 silently matches job k - 1's xdna_job events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216071254.1221=
368-1-og_kbot@proton.me?part=3D1
