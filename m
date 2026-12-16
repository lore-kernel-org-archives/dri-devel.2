Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7073606A337
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrh9UUA4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 545D31125A6;
	Wed, 16 Dec 2026 08:46:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52F8E1125AB
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:46:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2278D4023A;
 Wed, 16 Dec 2026 08:46:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C99F01F00936;
 Wed, 16 Dec 2026 08:46:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797410779;
 bh=zC6VUDsTIg1MEdVWnWoLaMCUw2ocY9cuamh+bWQNVZg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nrh9UUA4JywShMvBHMIO+2JJhbguqdOnW7VlwW2ATeA2Se6fRxJnUchJ8JcCjBb/x
 d9OWxsABTBNi8SZlV34CR/Sgg0XZUuxxrzPzlAiO9iolzZ01EyphjjSldC7fIjkbnJ
 nBGKWl63CrWe6aq3kXoHo0uGmhwwY3d6cUhR79xoKc8uOVpRt5ydnzRu1FermVbMWZ
 F+NNsq11ZvMeS/lBhOhC7LwIcfKCN58CUSMaEgpL/VMzAjrN02xQANqhMcA9teb1/G
 Gu569wlq4o3l9zwetoe5oUMp47bjsIp9Z0+GpyDqxwNMXph3xldvomzarVySCRRVGF
 SNvRRFS8/EVtw==
Message-ID: <sashiko-outbox-272559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/13] accel: rocket: Return the error when a job of a
 submit fails
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216081143.2332759-14-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
 <20261216081143.2332759-14-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:46:18 +0000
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
- [Medium] accel/rocket: returning -EINTR mid-batch replays jobs in
  rocket_ioctl_submit()
--

commit 382ffc4f752ad5b9b4de11f953c1435203e4dbe3
Author: Jiaxing Hu <gahing@gahingwoo.com>

accel: rocket: Return the error when a job of a submit fails

This commit checks the return value of rocket_ioctl_submit_job() in
rocket_ioctl_submit(), stopping the loop at the first failing job and
returning its error to userspace.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 464c5768f935c..8e2fd94529c2a 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c
> @@ -728,8 +728,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void=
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
Can returning -EINTR mid-batch here cause userspace to replay already-queued
jobs?

Each successful rocket_ioctl_submit_job() pushes its job to the scheduler v=
ia
rocket_job_push() -> drm_sched_entity_push_job().  On a later job in the sa=
me
batch, rocket_job_push() -> drm_gem_lock_reservations() calls
dma_resv_lock_interruptible(), returning -EINTR on a pending signal.

Per Documentation/gpu/drm-uapi.rst, DRM userspace restarts ioctls returning
-EINTR with unchanged parameters, contradicting the commit message.  Since
DRM_IOCTL_ROCKET_SUBMIT has no output field for partial progress, restarting
replays earlier jobs on the NPU and can corrupt in-place buffers.

For other errors too, earlier jobs remain queued without reporting partial
progress.  Preparing and locking all jobs in the batch before arming and
pushing any of them would avoid partial submission.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216081143.2332=
759-1-midgy971@gmail.com?part=3D12
