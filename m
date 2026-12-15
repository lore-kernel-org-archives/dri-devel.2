Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F36606A326
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 11:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxZ3o0nO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3866A10E1FB;
	Tue, 15 Dec 2026 11:03:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2623C10E136
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:03:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 422A5623B4;
 Tue, 15 Dec 2026 11:03:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAC7C1F01564;
 Tue, 15 Dec 2026 11:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797332614;
 bh=qy9RWIEv50kFpscaSL4eDe3QylbYCC7lvObi1awJdq4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OxZ3o0nOc2e3Houd5V/dc9Fl80iMhsfc/eln7Nw9yL+BBH3PYIgQlPR03EVewDtNQ
 vwaTtKuFrKhxHONm/G4Pvv/TtbgF9moNtW3bPB7FoooC6lKEtFXaQJvG+y7uOlt2lC
 z1PUPUXbK0McZkgyIizFgQuN+WDBfdPsWC1Qopr/DkdxpvjDBx4LGEwIlY9UP/EA0U
 t5Sz6scW9a67dJ8BQiOLZch0VywNP1PGEWDXxAiGEyckeJhs06MpGFgdn+inGCi9Oq
 0+UN7i1kguZHuPjCRooKbqx2aDAJK2+FEh63MmSzRB7fvxvozZmNlEKgDAq6LQtbLd
 dRdpFixACY3GA==
Message-ID: <sashiko-outbox-270449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/15] accel: rocket: Return the error when a job of a
 submit fails
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-16-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-16-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 11:03:33 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] accel/rocket: mid-batch -EINTR in rocket_ioctl_submit()
  breaks ioctl restart
- [Low] accel/rocket: missing Fixes trailer for rocket_ioctl_submit()
  bug fix
--

commit 2d53881a113b251975fef8535c501bad2d8c396b
Author: Jiaxing Hu <gahing@gahingwoo.com>

> accel: rocket: Return the error when a job of a submit fails
>
> rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
> so a job that could not be set up (a bad BO handle, a BO on both the in
> and the out list, an allocation failure) was dropped while the ioctl
> reported success, and userspace read back buffers the NPU never wrote.
> Stop at the first job that fails and return its error. Jobs before it
> have been queued already, as before.
>
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> Signed-off-by: Midgy BALON <midgy971@gmail.com>

[Severity: Low]
This fixes a bug where rocket_ioctl_submit() silently dropped failed
jobs.  Should this include:

  Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 8c4d048806b01..40121f29ec60d 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c
> @@ -719,8 +719,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void=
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
> =20
>  exit:
>  	kvfree(jobs);

[Severity: Medium]
Can breaking out of the loop mid-batch return -EINTR after earlier jobs
have already been queued, breaking ioctl restart?

On a multi-job submit, jobs 0..i-1 are already pushed to the scheduler
when job i runs rocket_job_push() -> drm_gem_lock_reservations() ->
dma_resv_lock_interruptible().  If a signal arrives during lock
contention, -EINTR is now propagated to userspace.

Per Documentation/gpu/drm-uapi.rst, userspace restarts any DRM ioctl
returning -EINTR with unchanged arguments.  Because
DRM_IOCTL_ROCKET_SUBMIT is DRM_IOW with no output cursor, restarting it
queues jobs 0..i-1 again and can corrupt in-place output buffers.

Preparing and locking reservations for the whole batch before arming and
pushing any job would avoid partial submission on -EINTR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D15
