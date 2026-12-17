Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DFE2606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 00:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxkCdvGo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 80BAF10EA32;
	Thu, 17 Dec 2026 00:57:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF5D010EA32
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 00:57:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2F9D3614A9;
 Thu, 17 Dec 2026 00:57:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A83EA1F01566;
 Thu, 17 Dec 2026 00:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797469065;
 bh=7HVKmr4Fxkw9dK9etY04Gz8Tw2dJup4Rif0AocFpBGE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WxkCdvGokINbB6zOyxCRvW0ZZfZGXReMt7BNrXGhjqgdqqBRO+NI2BsTet86z0iJk
 dyJ9kTI0ZFh6M5hxu9qOiC5eTvrFnE0ei0L7mVbQvFxbfdsFvpyLgHi8N0BMBauXtE
 7UI1jLjZKnF7+d3Fr++X+ENW0z8Pqte9vbriQBws00ZTMI0Vs7Tpb3L42Y/w2Qx7V0
 t0JrZQKVAhbd9dvBRX/AKdyZE1JrOk9Q0UIgOIW2mKz4ssOBIDZzAh8DQem+CNkcHA
 Ml1LZ/W+aj/Ti29EHllgNeYEZLC+VcI2uCBEuHhhbLYazBGLEVpQgneHrNLrlFBorJ
 C0tJC2QvtwGjQ==
Message-ID: <sashiko-outbox-274291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 12/13] accel: rocket: Return the error when a job of
 a submit fails
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217001735.3242899-13-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
 <20261217001735.3242899-13-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 00:57:45 +0000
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
- [Medium] accel/rocket: dead -ERESTARTSYS check and replay in
  rocket_ioctl_submit()
--

commit b34e0ce0e419732023ba04991eeb9e716e09b419
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Return the error when a job of a submit fails

This commit checks the return value of rocket_ioctl_submit_job() in
rocket_ioctl_submit(), stops the submission loop on the first error, and
remaps -ERESTARTSYS to -EAGAIN before returning.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 570e536f80c99..5128efe9ab7f7 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c
> @@ -733,8 +733,22 @@ int rocket_ioctl_submit(struct drm_device *dev, void=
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
> +	 * -ERESTARTSYS on a pending signal; the syscall layer then restarts
> +	 * the ioctl with unchanged parameters, which would replay the jobs
> +	 * already queued in this batch.  Report -EAGAIN instead so the error
> +	 * reaches userspace.  -EINTR is left as-is: it is the standard
> +	 * "retry me" contract and is not auto-restarted by the kernel.
> +	 */
> +	if (ret =3D=3D -ERESTARTSYS)
> +		ret =3D -EAGAIN;

[Severity: Medium]
Can drm_gem_lock_reservations() actually return -ERESTARTSYS here, and does
leaving -EINTR unchanged still replay already-queued jobs?

drm_gem_lock_reservations() calls dma_resv_lock_interruptible() ->
ww_mutex_lock_interruptible(), which returns -EINTR on a pending signal, not
-ERESTARTSYS.  Nothing else in rocket_ioctl_submit_job() returns -ERESTARTS=
YS
either, making the remapping dead code and the comment inaccurate.

When a signal interrupts locking for a later job in a multi-job batch,
earlier jobs are already queued, yet rocket_ioctl_submit() returns -EINTR
with no partial-progress output (DRM_IOCTL_ROCKET_SUBMIT is DRM_IOW).

Under the DRM UAPI contract (and libdrm's drmIoctl(), which retries on both
-EINTR and -EAGAIN), userspace restarts the ioctl with unchanged parameters
and replays those jobs on the NPU, which can corrupt in-place buffers.

Avoiding partial-batch replay requires preparing and locking all jobs in the
batch before pushing any of them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217001735.3242=
899-1-midgy971@gmail.com?part=3D12
