Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1695606A337
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCUUwdEv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1717910EFC4;
	Tue, 22 Dec 2026 14:05:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 55BFB10EFC4
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:04:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A8E2D605F5;
 Tue, 22 Dec 2026 14:04:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C85B1F000D9;
 Tue, 22 Dec 2026 14:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797948298;
 bh=kOrcOSOq8GM1suYefpGLRpxzRBhwZJhxCGTrb7L7mkw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=eCUUwdEvur8S1RTPjgjnKFd5/Fy7ESOvO7kkvXJKvrEKHu5gAiH6rTFFeBxN2AiuC
 +2PyYWPO5GD99tlSG4fUcYinJJVxc3fAnDhFZwW1pVyJrzsvHR9DiBCQXubK/0sfkW
 V8O/JQ6FPappZ1fxo7x7iSAf1nDkpdiLZioSfcILp8B9Qob58ME767F7DvvSW232be
 9mZxYDLzCWA1Kw5Rq12aF43Ip2DY8uE8urRc3/vpOPJmz7TeXoiC2sWWZJhXiM84YR
 +MIdXffOKQFmTgsUZC1lPldhY29Mbk6awk8NJL2Y3zDWpxpa1Ndw3G1RnLjZrjsB+S
 3HzvP+hAMEFww==
Message-ID: <sashiko-outbox-284440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 07/08] accel: rocket: Return the error when a job of
 a submit fails
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222134433.120031-8-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
 <20261222134433.120031-8-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 14:04:57 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/rocket: mid-batch error and -EINTR retry bug in
  rocket_ioctl_submit()
--

commit 8d0d3c519e1906d0ea2bb4e2d43250245e43367e
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Return the error when a job of a submit fails

This commit checks the return value of rocket_ioctl_submit_job() inside
rocket_ioctl_submit(), breaking out of the loop on the first failure and
returning that error instead of ignoring it.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 8fa7f844cceab..2729ea09c0314 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c
> @@ -746,8 +746,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void=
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

[Severity: Medium]
Can returning an error mid-batch leave earlier jobs queued on the
scheduler without reporting partial progress to userspace?

Each rocket_ioctl_submit_job() call immediately pushes the job in
rocket_job_push() and attaches fences to its BOs.  Since
DRM_IOCTL_ROCKET_SUBMIT is DRM_IOW with no output field in struct
drm_rocket_submit, userspace cannot tell how many jobs were queued.

In particular, rocket_job_push() -> drm_gem_lock_reservations() calls
dma_resv_lock_interruptible(), which returns -EINTR on a pending signal.
Wrappers such as libdrm drmIoctl() retry -EINTR with the same arguments,
executing the already-queued jobs a second time.

On other errors, userspace sees a failed ioctl while the earlier jobs
continue running and mutating output BOs.  Preparing all jobs and locking
their BO reservations before pushing any job would avoid partial
submission and keep the ioctl restartable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222134433.1200=
31-1-midgy971@gmail.com?part=3D7
