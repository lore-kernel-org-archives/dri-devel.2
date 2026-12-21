Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE5A606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XG0FCEPo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FD7410F5C7;
	Mon, 21 Dec 2026 12:36:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 507C310F5C7
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:36:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 901F960D96;
 Mon, 21 Dec 2026 12:36:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 315B71F000D9;
 Mon, 21 Dec 2026 12:36:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797856605;
 bh=recKEcjj4inPTytb+plX3yIKd4H7Gb3hO929bNwfT3c=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=XG0FCEPocmNf+KjP2atqGuQZKXPMdbYe821s4j2AMmovpllKWHwE/W2y9n2He7agh
 60rLNcE40tB/rOoGX6+/iUvAGuz271MMFDTbE+7ROdyb/9OjObK2pxJO9QvkjihcPa
 Hia6iIRi/KcqcNjsAIiRcSvFrrCqfUfTf6/wrqo8szCywDdidXqQTdEgnrdYAqo+Vy
 Z72OUCMYvzUl1TdvOe/Q+kBFqh/PxGNWpttJY4ie72y/cQ1nasQ68i3WhuDYBdjO1M
 g7lnI5KuKajoMKnNG4sfRk0HHgVdIKLvxmBmV8Uho77WfsXCKsgt0E4E/aAN886L2V
 UF0SbaR5fi0qw==
Message-ID: <sashiko-outbox-281630@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 08/09] accel: rocket: Return the error when a job of
 a submit fails
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221115702.99742-9-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
 <20261221115702.99742-9-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 12:36:44 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] accel/rocket: non-atomic multi-job submit replays jobs on
  -EINTR retry
- [Low] accel/rocket: commit log misstates -ERESTARTSYS instead of
  -EINTR
--

commit 219d9e07284fa0f69f249768a437c11db6618031
Author: Jiaxing Hu <gahing@gahingwoo.com>

accel: rocket: Return the error when a job of a submit fails

This commit checks the return value of rocket_ioctl_submit_job() in
rocket_ioctl_submit(), stopping the loop and returning the error on the
first failed job instead of ignoring it.

> Jobs before it have been queued already, as before.  Note that if the
> returned error is -ERESTARTSYS (drm_gem_lock_reservations() inside
> rocket_job_push() can return it on a pending signal), the syscall
> layer restarts the ioctl with unchanged parameters and the queued jobs
> are replayed;

[Severity: Low]
Can drm_gem_lock_reservations() actually return -ERESTARTSYS?

It acquires reservations through dma_resv_lock_interruptible(), which calls
ww_mutex_lock_interruptible() and returns -EINTR on a pending signal.

Because drm_ioctl() does not translate -EINTR to -ERESTARTSYS, the syscall
layer does not restart the ioctl; userspace receives -EINTR and wrappers
such as libdrm's drmIoctl() retry the call instead.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 851166af41842..3b66bd1a24b90 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c
> @@ -732,8 +732,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void=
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
Can breaking out of the loop here replay already-submitted jobs when a later
job in the batch fails with -EINTR?

Each rocket_ioctl_submit_job() call immediately pushes the job and attaches
fences to its BOs.  If a later job fails with -EINTR in
drm_gem_lock_reservations(), earlier jobs remain queued while the write-only
DRM_IOCTL_ROCKET_SUBMIT ioctl returns an error without a progress count.

When userspace retries the ioctl on -EINTR with the unchanged arguments,
those earlier jobs execute a second time, which can corrupt in-place or
chained output buffers.  Preparing and locking the whole batch before pushi=
ng
any job would keep multi-job submission atomic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221115702.9974=
2-1-midgy971@gmail.com?part=3D8
