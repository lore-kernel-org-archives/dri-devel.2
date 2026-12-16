Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C13E606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fjs8XVFQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDC6310E9E9;
	Wed, 16 Dec 2026 19:20:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DAC3112BD0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 19:20:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C5CD2418FD;
 Wed, 16 Dec 2026 19:20:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 973531F00936;
 Wed, 16 Dec 2026 19:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797448849;
 bh=AtFulmOqss/w5WH9IU+JeVh8jfp4x7N1c/lzpYDVX80=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Fjs8XVFQ/p8Ize0losazN8RYqAM4tpMjqx6hRTlN/79q1+Wp8rzlO5eSLwKOMEnaz
 lf0oeIRrKi10LGdfs2g6i32NGUeIKqqzyFWZdWRVthFz0/zKes6YTlj3FWAoK8WGy+
 /xQEJN8IYZ/dBUAtF7RWqF2crX3DaqxvWTUwWto/ZXdS274BL5WbtQNfBfon/g97ZC
 sh44xta2Cw7Y4i3wzwvUG1SSp3d+/ynL8V5hbrN/OoD7jysT3CPzXMhb1rUv4t9v3e
 MMvxq4ZCbK7B24Ka0NKtGKsqxKqvN0gg4FtBLiQR+s+CYI3uYUI0c4WH9IRgEDmWvl
 3D/H5b32Eo+rQ==
Message-ID: <sashiko-outbox-273738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] Documentation: accel/amdxdna: document tracepoints
To: "K Frank" <og_kbot@proton.me>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216191044.1439104-1-og_kbot@proton.me>
References: <20261216071254.1221368-1-og_kbot@proton.me>
 <20261216191044.1439104-1-og_kbot@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 19:20:49 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] docs/amdxdna: tracepoints.rst misstates job lifecycle contexts
  and ordering
--

commit 7a44e70c300bf04ebb78e9b2b5b9a4d8c9b53c64
Author: K Frank <og_kbot@proton.me>

Documentation: accel/amdxdna: document tracepoints

This patch adds tracepoint documentation for the amdxdna driver under
Documentation/accel/amdxdna/tracepoints.rst and links it from the
amdxdna documentation index.

> diff --git a/Documentation/accel/amdxdna/tracepoints.rst b/Documentation/=
accel/amdxdna/tracepoints.rst
> new file mode 100644
> index 0000000000000..6ef59de5519c1
> --- /dev/null
> +++ b/Documentation/accel/amdxdna/tracepoints.rst
> @@ -0,0 +1,211 @@

[ ... ]

> +- The phases run in different execution contexts: the submit-side
> +  phases (``job received``, ``job pushed``, ``job run``, ``sent to
> +  device``) on the submitting task and the scheduler worker, and
> +  the completion phases (``signaling fence``, ``job free``, ``job
> +  release``) in the mailbox receive and scheduler free-job
> +  workqueues. Events from
> +  different CPUs are not globally ordered against each other; a
> +  fast completion can trace ``signaling fence`` before ``sent to
> +  device`` of the same job.

[ ... ]

> +- ``job pushed`` - emitted after the job has been handed to the DRM
> +  scheduler, at the end of the submit ioctl
> +  (``amdxdna_debug_point``; ``amdxdna_ctx.c``). Because the
> +  scheduler worker can start the job before the submit ioctl
> +  returns, ``job run`` may be traced before ``job pushed``.

[Severity: Low]
Does this accurately describe the execution contexts and ordering of the
job lifecycle phases?

aie2_cmd_submit() calls aie2_job_put() before returning to
amdxdna_cmd_submit(), which only emits "job pushed" afterwards.  If
aie2_sched_notify() and aie2_sched_job_free() drop their references
first, aie2_job_release() runs synchronously on the submitting task.

That puts "job release" outside the completion workqueues and lets every
phase up through "job release" be traced before "job pushed".

"job pushed" is also emitted outside the submit ioctl when
aie2_hwctx_cfg_debug_bo() or aie2_hwctx_sync_debug_bo() calls
amdxdna_cmd_submit() directly, without emitting "job received".

On timeout, suspend, or context teardown, xdna_mailbox_stop_channel()
drains in-flight messages via mailbox_msg_done(), emitting "signaling
fence" on that thread instead of the mailbox receive workqueue.

Finally, drm_sched_entity_kill_jobs_work() calls free_job directly for
killed queued jobs, emitting "job free" and "job release" without "job
run", "sent to device", or "signaling fence".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216191044.1439=
104-1-og_kbot@proton.me?part=3D1
