Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54B7606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ax8f/4+0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24C7910E29B;
	Tue, 15 Dec 2026 10:24:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D9DE10E149
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:24:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3A5EC61EE2;
 Tue, 15 Dec 2026 10:24:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD7561F00936;
 Tue, 15 Dec 2026 10:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797330245;
 bh=GlHzct4bbPrrdF2N3WTQElsALM63+0HlLyOFinVXRGA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Ax8f/4+00XAZhGLBlQrNaXn955c7WNlsAIrFd3mstvgFLQo1Z+R0rwLxKM5VHkC05
 xBSjrbhrMlOgndM5mpHg5IF0C4V4p1ZxIuJfdMwWSAh/oiYKOdcaq66b7AHzKbEyiC
 +oO6D4isy/NboHYXR7wrnZLQXVxL+DbiiR36jqBIlLelH7vZzITk0eXvzQ2Iz3zzWy
 LWMBQ2/3luUlpxOQ+irbbs7V91y5IQcG9HEkbIsNRcQr3uZgkfElBWKEttqrQeGipd
 Ipd0pBD+IDcqn0lE4XUSWHC6riE+XsYW+aUZSlapdWLIGMlUFgWhZftSM6LV8fZoTV
 w2D8VmLUWX23g==
Message-ID: <sashiko-outbox-270372@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/imagination: Relax padding expectation for FW
 info query IOCTL
To: "Brajesh Gupta" <brajesh.gupta@imgtec.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-output_only_ioctl-v1-2-dfcbee9db8cc@imgtec.com>
References: <20261215-output_only_ioctl-v1-0-dfcbee9db8cc@imgtec.com>
 <20261215-output_only_ioctl-v1-2-dfcbee9db8cc@imgtec.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:24:05 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/imagination: stale kernel-doc comment on pvr_fw_info_get()
--

commit 431e32b2322adfda965a2c6719d62217ebbe88ec
Author: Brajesh Gupta <brajesh.gupta@imgtec.com>

drm/imagination: Relax padding expectation for FW info query IOCTL

This commit removes the input copy and zero-padding check from
pvr_fw_info_get(), lowers the minimum UOBJ size of
struct drm_pvr_dev_query_fw_info to minor_version, and updates the UAPI
documentation for _padding_4.

> diff --git a/drivers/gpu/drm/imagination/pvr_fw.c b/drivers/gpu/drm/imagi=
nation/pvr_fw.c
> index d620141b5df03..2516ba0d0ad71 100644
> --- a/drivers/gpu/drm/imagination/pvr_fw.c
> +++ b/drivers/gpu/drm/imagination/pvr_fw.c
> @@ -1542,12 +1542,6 @@ pvr_fw_info_get(const struct pvr_device *pvr_dev,
>  		return 0;
>  	}
> =20
> -	err =3D PVR_UOBJ_GET(fw_info, args->size, args->pointer);
> -	if (err < 0)
> -		return err;
> -	if (fw_info._padding_4)
> -		return -EINVAL;
> -
>  	fw_info.major_version =3D pvr_dev->fw_version.major;
>  	fw_info.minor_version =3D pvr_dev->fw_version.minor;

[Severity: Low]
Should the kernel-doc comment above pvr_fw_info_get() also be updated?

drivers/gpu/drm/imagination/pvr_fw.c:pvr_fw_info_get() {
    ...
 *  * -%EINVAL if args contained non-zero reserved fields or
 *    if the input object is smaller than the minimum required, or
    ...
}

With PVR_UOBJ_GET() and the _padding_4 check removed, pvr_fw_info_get() no
longer reads userspace input or validates reserved fields; it only returns
-EINVAL when args->size is smaller than the minimum output size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-output_onl=
y_ioctl-v1-0-dfcbee9db8cc@imgtec.com?part=3D2
