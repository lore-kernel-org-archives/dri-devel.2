Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93174606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 21:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYVkAXna
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0109A10E64F;
	Wed, 30 Dec 2026 21:41:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA17E10E838
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:41:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8124443550
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:41:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 516121F000DA;
 Wed, 30 Dec 2026 21:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798666887;
 bh=HxC1v+wRQtRbUlNnYHQPnNsGRHivTM3RvjUlC8CmXhE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nYVkAXnaMox0uJP5JmSk1tTl3M32BNTcH+pNTqSfaqx8a/iy6la+f32kPVvt5ymfW
 hDtHCtEbueguT2e9g4nbLS6+kg/ngqgjQ1UE7fPOle8W9ATB9vP7I+7pO0YIGDU5/C
 jzd0W0j/50DyofJGxaFIsYVUfQPzPpu3fSu3tl1FstByLbq7XgsjcWNJ4BYZC7tnZB
 NX9dspW/UMZoliF38fColEvkAQ7+k8jfXBxsr8MS7w/IZbBvX2Azc/55Dc+j2D6GXk
 sVdsWO0YdoO0aVPtDkvv2DrJHLwQabf+hft/ztL0NNhSoOQgieMKdgoG8nIDBS8vkD
 JVicxJxWRf5Eg==
Message-ID: <sashiko-outbox-293336@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 16/20] accel: ethosu: Ensure cmd stream is multiple
 of 4 bytes
To: =?utf-8?b?Um9iIEhlcnJpbmcgKEFybSk=?= <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261230-ethosu-fixes-v6-16-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
 <20261230-ethosu-fixes-v6-16-3251e7b58fc2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 21:41:26 +0000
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
- [Low] accel: ethosu: unaligned cmdstream size checked after DMA/slab
  allocations
--

commit 1ae8d36fbcabe889fb7d61afa4a6d47d81a17b95
Author: Rob Herring (Arm) <robh@kernel.org>

accel: ethosu: Ensure cmd stream is multiple of 4 bytes

This commit rejects empty or non-4-byte-aligned command streams in
ethosu_gem_cmdstream_copy_and_validate() and checks that the second word
of a two-word command fits within the stream before calling get_user().

> diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/eth=
osu_gem.c
> index 7b9eee4de6cff..1946c97244572 100644
> --- a/drivers/accel/ethosu/ethosu_gem.c
> +++ b/drivers/accel/ethosu/ethosu_gem.c
> @@ -985,6 +985,8 @@ static int ethosu_gem_cmdstream_copy_and_validate(str=
uct drm_device *ddev,
> =20
>  	if (!info)
>  		return -ENOMEM;
> +	if (!size || size & 3)
> +		return -EINVAL;

[Severity: Low]
Should the alignment check happen before allocating the DMA buffer and
info?

ethosu_ioctl_cmdstream_bo_create() rejects !args->size up front, but an
unaligned size still allocates a DMA buffer in
ethosu_gem_cmdstream_create() and info via kzalloc_obj() first.  A large
unaligned size can also fail with -ENOMEM instead of -EINVAL.

Checking args->size & 3 alongside !args->size in
ethosu_ioctl_cmdstream_bo_create() avoids the wasted allocations and
returns -EINVAL consistently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-ethosu-fix=
es-v6-0-3251e7b58fc2@kernel.org?part=3D16
