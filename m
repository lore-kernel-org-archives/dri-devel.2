Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DBB606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkOdeVuE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB17B10EFD7;
	Tue, 22 Dec 2026 12:52:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FD6210F92F
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:51:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 378E641A0A;
 Tue, 22 Dec 2026 12:51:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0830D1F000D9;
 Tue, 22 Dec 2026 12:51:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797943918;
 bh=LaSrw6ceJTm5zb9WCjcREfsSphsV5yqXYgw+OFJYN6M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KkOdeVuElZsGikGgvPnpUpboQpWxSi9TwTXZ7F9UIzwNxE8bdklgQBbwKYDZAvDu3
 XrbCTmwCl7wxbvFVHYlo8epCkzXIoxr7nmWuHmV1iBo/WTwWke3RCFOPKFzfHz+3Yg
 VD7sIVegbkOaT1B3Fu/9iQcvAGvg9NkFgGC9+iV47uwcreGncFWJwdaBAjTqk+LddQ
 2COka+OwL0n3P3SRYM6SSVbwliKiZvsJGygMHeve/C9iGMEyC+qhfEmDjLSvMTdEKQ
 uUZN5OjJPVXpTak/WICM6waDPHp8jkEXQ4LtEhYaXXjEJdb4YbRbMI+V2xKT3PsUIK
 LKR96O4/H8fTg==
Message-ID: <sashiko-outbox-284313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 08/09] accel: rocket: Return the error when a job of
 a submit fails
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222123341.89205-9-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
 <20261222123341.89205-9-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 12:51:57 +0000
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
- [Medium] accel/rocket: non-atomic multi-job submit replays jobs on
  -EINTR retry
--

commit 045d3d5b26edf8d2fd5abb05a7a47aab6f808092
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Return the error when a job of a submit fails

This commit checks the return value of rocket_ioctl_submit_job() in
rocket_ioctl_submit(), stopping the loop on the first failure and returning
that error to userspace.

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
Can returning a mid-batch error here cause already-queued jobs to be replay=
ed
on -EINTR?

When job i > 0 fails in rocket_ioctl_submit_job() -> rocket_job_push() ->
drm_gem_lock_reservations() with -EINTR on a pending signal, jobs 0..i-1 ha=
ve
already been armed and pushed via drm_sched_entity_push_job().

Because DRM_IOCTL_ROCKET_SUBMIT is write-only with no output progress count,
a libdrm drmIoctl() retry re-submits the same batch from index 0 and runs
jobs 0..i-1 a second time, which can corrupt user buffers.

For non-retryable mid-batch errors, jobs 0..i-1 also continue executing and
mutating output buffers even though the ioctl returns an error.  Preparing,
validating, and locking all jobs in the batch before arming and pushing any
of them would make multi-job submission atomic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222123341.8920=
5-1-midgy971@gmail.com?part=3D8
