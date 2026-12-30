Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB16F606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 04:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGYjpdja
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A62710E0F1;
	Wed, 30 Dec 2026 04:55:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4776410E0F1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 04:54:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 42B456010A;
 Wed, 30 Dec 2026 04:54:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D30E21F000D9;
 Wed, 30 Dec 2026 04:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798606496;
 bh=IujhIbS3Xe8Cm2OoqfktQuyMB4J001nETnRPxc5CqQQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VGYjpdjavtM4dliXMswdmit6oCC5P9S37wjsnL7CfIFrVms4bnsJfSG/+v90zZ6nV
 FLPWXxYX3VYhbI/5fuuf5jcoGbMRDFU8lCnxKN3MdKptIXymOPHloPlxozfBW0U+dx
 rOLKEeNCJkZjRGrFHTFDWqieCxfP53z5vP/yCV2LBFm2yxFz0hJuXUjQnZFYL/3lqy
 gQs/bsmYSYsnHwtdyKzZurJ9+bPqqAHwOzPA03f9YblL7/PHDy/4ImWqLVRHtheyr5
 NSCAg5BtwDIwld4H/cqFVPMYKOMz+UX0/OucT4kDmDQ4hzXexEGfFcb8D221st5t6c
 yud52rrbe6JKw==
Message-ID: <sashiko-outbox-292304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] accel/qaic: Read usr->qddev inside the SRCU section
To: "Ginger Li" <ginger.jzllee@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261230044045.444714-1-ginger.jzllee@gmail.com>
References: <20261230044045.444714-1-ginger.jzllee@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 04:54:55 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] accel/qaic: unmarked concurrent access to usr->qddev in
  qaic_postclose()
- [Low] accel/qaic: commit message misstates race failure mode and SRCU
  guarantee
--

commit 92bf04305049b2208b41395bb32a21321c25ab14
Author: Ginger Li <ginger.jzllee@gmail.com>

accel/qaic: Read usr->qddev inside the SRCU section

This commit moves the read of usr->qddev in qaic_postclose() inside the
usr->qddev_lock SRCU read-side critical section.

>   srcu_read_lock(&usr->qddev_lock)
>   qdev =3D qddev->qdev
>   <null pointer dereference>
>
> Enter the SRCU read section first so that the reads of usr->qddev are
> consistent throughout the srcu read section.

[Severity: Low]
Is this description of the failure mode and SRCU guarantee accurate?

In qaic_postclose(), qddev is a local copy guarded by if (qddev) and
qddev->qdev is never cleared to NULL, so CPU1 cannot cause a NULL pointer
dereference here.  Instead, synchronize_srcu() returns early and devres
can free qdev, causing a use-after-free on qdev->dev_lock and dev_state.

Also, qaic_postclose() reads usr->qddev only once, and srcu_read_lock()
does not prevent qaic_destroy_drm_device() from clearing it concurrently.
Moving the read inside the SRCU section instead ensures synchronize_srcu()
waits for qaic_postclose() whenever it observes a non-NULL usr->qddev.

> diff --git a/drivers/accel/qaic/qaic_drv.c b/drivers/accel/qaic/qaic_drv.c
> index 6d185151a0a69..9d91bd6d8f84c 100644
> --- a/drivers/accel/qaic/qaic_drv.c
> +++ b/drivers/accel/qaic/qaic_drv.c
> @@ -210,8 +210,8 @@ static void qaic_postclose(struct drm_device *dev, st=
ruct drm_file *file)
>  	int usr_rcu_id;
>  	int i;
> =20
> -	qddev =3D usr->qddev;
>  	usr_rcu_id =3D srcu_read_lock(&usr->qddev_lock);
> +	qddev =3D usr->qddev;
>  	if (qddev) {
>  		qdev =3D qddev->qdev;
>  		qdev_rcu_id =3D srcu_read_lock(&qdev->dev_lock);

[Severity: Medium]
Does this unmarked load of usr->qddev leave a data race and allow a
compiler reload between the NULL check and qddev->qdev?

qaic_destroy_drm_device() clears usr->qddev under qddev->users_mutex
before calling synchronize_srcu(&usr->qddev_lock), while qaic_postclose()
does not hold qddev->users_mutex:

CPU0                              CPU1
qaic_postclose()                  qaic_destroy_drm_device()
  srcu_read_lock(&usr->qddev_lock)
  qddev =3D usr->qddev
  if (qddev)                        mutex_lock(&qddev->users_mutex)
                                    usr->qddev =3D NULL
                                    mutex_unlock(&qddev->users_mutex)
    qdev =3D usr->qddev->qdev  <-- compiler reload, NULL pointer dereference

Because both accesses are plain unmarked C accesses, KCSAN flags a data
race.  Moving the load after srcu_read_lock() also removes the call that
previously stopped the compiler from reloading usr->qddev across
if (qddev).

Using READ_ONCE()/WRITE_ONCE() or __rcu with
srcu_dereference()/rcu_assign_pointer() would prevent both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230044045.4447=
14-1-ginger.jzllee@gmail.com?part=3D1
