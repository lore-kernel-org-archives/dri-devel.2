Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7834606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEPZJInB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C84C10E4E2;
	Wed, 30 Dec 2026 06:39:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB15710E4E2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:39:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CAED040683;
 Wed, 30 Dec 2026 06:39:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47B5B1F000D9;
 Wed, 30 Dec 2026 06:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798612789;
 bh=OzSW0P9slRTDLmUDOfADhEEgMoRQsTNmvDL/utvSBzU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JEPZJInB90ZhbgOr7oxxPGOTeHGjEx3myoyzQPpGFgp9dPag37uTO4pS4pBsT63oR
 0MHyvQHA7j4NhtjviZHQ98petRnygK9N2b/PTmBwekgthG5abylNiINNwvJeZgohag
 7BrxN4IhFAdi9GlOWbNm4W1UiSvwT7Yi33y/sTscfmS6i6gkzimvG/3SSsMdu87Wkn
 SBlUWogzqb/NdbxYHe5DSKmMInAcasNFf5BbSRK4ThqhEHSHK61k4lSm9gXUBKdGjf
 RhDLysLc5FOLpMs2b/1kaxpxBUwxyQ1JDnTEwhyNIREUUbefPPw1wUJKjIyzLZAyf0
 JKulKH944jwTA==
Message-ID: <sashiko-outbox-292371@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 23/25] drm/msm: Support KMS backends without a
 display IRQ
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-23-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-23-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:39:48 +0000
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
- [Medium] drm/msm/dcp: duplicate msm_kms_init() leaks workqueue and
  kthreads
--

commit a408558085016a6b9b8e0b46e4b537cdac34990e
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm: Support KMS backends without a display IRQ

This commit changes msm_irq_install() to return 0 instead of -ENOTCONN
when irq is IRQ_NOTCONNECTED, allowing KMS backends without a host
display interrupt to initialize through the MSM DRM framework.

> diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
> index 9fa770db7a480..5b57f2ec77a8c 100644
> --- a/drivers/gpu/drm/msm/msm_kms.c
> +++ b/drivers/gpu/drm/msm/msm_kms.c
> @@ -72,7 +72,7 @@ static int msm_irq_install(struct drm_device *dev, unsi=
gned int irq)
>  	int ret;
> =20
>  	if (irq =3D=3D IRQ_NOTCONNECTED)
> -		return -ENOTCONN;
> +		return 0;
> =20
>  	msm_irq_preinstall(dev);

[Severity: Medium]
Does the duplicate msm_kms_init() call in the DCP driver leak a workqueue
and pending-timer kthread workers?

In commit "drm/msm/dcp: Add DCP VirtIO driver", dcp_virtio_probe() calls
msm_kms_init() before registering the component master.  On component
bind, msm_drm_init() -> msm_drm_kms_init() -> dcp_kms_init() (commit
"drm/msm/dcp: Register DCP display pipeline") calls it a second time:

drivers/gpu/drm/msm/dcp/dcp_virtio.c:dcp_virtio_probe() {
    ...
	ret =3D msm_kms_init(&dcp_kms->base, &dcp_dpu_kms_funcs);
	if (ret) {
		dev_err(&vdev->dev, "msm_kms_init failed: %d\n", ret);
		goto err_hfi_deinit;
	}
    ...
}

drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c:dcp_kms_init() {
    ...
	ret =3D msm_kms_init(&dcp_kms->base, &dcp_dpu_kms_funcs);
	if (ret)
		return ret;
    ...
}

Because msm_kms_init() allocates kms->wq and MAX_CRTCS kthread workers in
kms->pending_timers[] without checking for prior initialization, the
second call overwrites those pointers and permanently leaks the first
workqueue and kthread workers on every DCP probe/bind.

Separately, if msm_drm_alloc_priv() or dcp_component_register() fails in
dcp_virtio_probe(), err_hfi_deinit does not call msm_kms_destroy(),
leaking the same resources on probe failure.  Removing the msm_kms_init()
call from dcp_virtio_probe() would avoid both leaks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D23
