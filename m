Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE68F606A32C
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVGKLdVE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3046610E945;
	Wed, 16 Dec 2026 10:12:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FC7210E945
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:12:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 225204500B;
 Wed, 16 Dec 2026 10:12:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA7761F01567;
 Wed, 16 Dec 2026 10:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797415961;
 bh=wAiuM+sOZumX7j6cWDOpEH+TQJWp3sQohqcToT5J4LA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JVGKLdVErytx2zXYCrBDa1m9M1pZ2afJEfzF+A47mI/Vg04Xis5NhxMIKNAkASeDv
 Gv1qG4xQ21gertxj1rADr/bx6OApDxCZUyrMEZ7qFNvl0BjIvYjis15P2/gYBc0q99
 rpokAHQi478EPcZYmsk211YZg3p54Jxpscz3BYhfBIvujsHYBijuOceKbuOIZmGdDc
 hMdJTVAvC2w4J7mga1KOX4Nko1I67NOuL47ca3ksNpxiIwojFhCmLy0ABEsv1caAqn
 FjRvqKEOXmHj33iBiXrKl4QFsEYOorC+YrNTwwS4nNQdOFI3IpH3dGb+jPQSliDQS7
 W0XztAD+9Afzg==
Message-ID: <sashiko-outbox-272716@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/13] accel: rocket: Return the error when a job of a
 submit fails
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216095343.2504526-13-midgy971@gmail.com>
References: <20261216095343.2504526-13-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:12:40 +0000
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
- [Medium] accel/rocket: -EAGAIN remap in rocket_ioctl_submit() still
  replays jobs
--

commit c9299cb06e92821e3633e0c0291f9ae173ec4c87
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Return the error when a job of a submit fails

This commit checks the return value of rocket_ioctl_submit_job() in
rocket_ioctl_submit(), stops the submission loop on the first error, and
remaps -EINTR and -ERESTARTSYS to -EAGAIN before returning.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index d37a235e6a8d2..a594d50d44886 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c
> @@ -725,8 +725,21 @@ int rocket_ioctl_submit(struct drm_device *dev, void=
 *data, struct drm_file *fil
>  	}
> =20
> =20
> -	for (i =3D 0; i < args->job_count; i++)
> -		rocket_ioctl_submit_job(dev, file, &jobs[i]);
> +	for (i =3D 0; i < args->job_count; i++) {
> +		ret =3D rocket_ioctl_submit_job(dev, file, &jobs[i]);
> +		if (ret)
> +			break;
> +	}
> +
> +	/*
> +	 * drm_gem_lock_reservations() inside rocket_job_push() can fail with
> +	 * -EINTR/-ERESTARTSYS on a pending signal.  The DRM core restarts
> +	 * ioctls returning those with unchanged parameters, which would
> +	 * replay the jobs already queued in this batch; report -EAGAIN
> +	 * instead so userspace does not restart the ioctl.
> +	 */
> +	if (ret =3D=3D -EINTR || ret =3D=3D -ERESTARTSYS)
> +		ret =3D -EAGAIN;

[Severity: Medium]
Does remapping -EINTR and -ERESTARTSYS to -EAGAIN actually stop userspace
from restarting the ioctl and replaying already-queued jobs?

libdrm's drmIoctl() retries ioctls with unchanged parameters on both EINTR
and EAGAIN, which rocket_ioctl_create_bo() itself relies on.  If a signal
interrupts drm_gem_lock_reservations() mid-batch, returning -EAGAIN still
replays earlier jobs on the NPU and can corrupt in-place buffers.

This remapping also runs when i =3D=3D 0 (including single-job submissions)
before any job has been queued, altering the standard DRM UAPI EINTR
restartability contract in Documentation/gpu/drm-uapi.rst.

The new comment and commit message are also inaccurate in stating that the
DRM core restarts ioctls returning -EINTR/-ERESTARTSYS; drm_ioctl() returns
the driver's error code directly, while syscall exit restarts -ERESTARTSYS
and userspace drmIoctl() retries both EINTR and EAGAIN.

Because DRM_IOCTL_ROCKET_SUBMIT is input-only (DRM_IOW), fixing this
properly requires completing all fallible job preparation and reservation
locking for the whole batch before arming and pushing any job, as in
panthor_ioctl_group_submit().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216095343.2504=
526-1-midgy971@gmail.com?part=3D12
