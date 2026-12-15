Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3EF606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eer/Jdi2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 65F8910E125;
	Tue, 15 Dec 2026 06:26:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02B6210E4AE
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:26:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E7BB461812;
 Tue, 15 Dec 2026 06:26:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B92E1F01564;
 Tue, 15 Dec 2026 06:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797316008;
 bh=e6no+juM8u6MIX75hv4jx0EtoI1+aR29EdDmbMDQTlc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Eer/Jdi2hKfd047Xg3lgM4+WVPyNpkyREnNn7Ldd/448WllfOOg1v79GVx7IizcEU
 dkxgk3yMqWy/xOiPZ2V3Yj4PNAG+vMySD+ujGqo22SRMKEkitEp3/nOs8eOfUEnHep
 ZNrPkvrLihbQ88uQ88rUvZMNI1C6Wj+I1xXC77t7vCFKMZDxT60ehGGMopVbipiV2o
 jo9DlsiN2QD9r88vqeV/9Rq2nAaSIEMVbL3lo5OqkdwlhoC9VmEFQNVJ6SYvC7U/WT
 A0PNhejzs4WuT43StQVfN8Ei2Cotf4ovNp3jI5a5yDrJQdSDgWRUm592mfsDQ3aKb6
 h2QVwRZnKcsWQ==
Message-ID: <sashiko-outbox-270052@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] drm/nouveau/abi16: return engine classes from the
 device sclass query
To: "Dave Airlie" <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-nouveau-no-wake-v1-2-f498cc90a688@redhat.com>
References: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
 <20261215-nouveau-no-wake-v1-2-f498cc90a688@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 06:26:48 +0000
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
- [High] drm/nouveau: OOB read past nvkm_sec2.sclass[] in
  nvkm_fifo_engine_sclass_get()
--

commit a312fbd4a7daa88fc0d19e4dc05b259bbf038b7a
Author: Dave Airlie <airlied@redhat.com>

drm/nouveau/abi16: return engine classes from the device sclass query

This commit adds NVIF_IOCTL_V0_SCLASS_TOKEN_DEVICE to the NVIF sclass
ioctl so userspace can query device-wide and runlist engine classes
without an active channel.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_abi16.c b/drivers/gpu/drm/no=
uveau/nouveau_abi16.c
> index edf867c1fdcb0..e56ffcf9878aa 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_abi16.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_abi16.c

[ ... ]

> @@ -855,22 +858,46 @@ nouveau_abi16_ioctl_sclass(struct nouveau_abi16 *ab=
i16, struct nvif_ioctl_v0 *io
>  	if (argc !=3D args->count * sizeof(args->oclass[0]))
>  		return -EINVAL;
> =20
> -	chan =3D nouveau_abi16_chan(abi16, ioctl->token);
> -	if (!chan)
> -		return -EINVAL;
> +	if (ioctl->token !=3D NVIF_IOCTL_V0_SCLASS_TOKEN_DEVICE) {
> +		chan =3D nouveau_abi16_chan(abi16, ioctl->token);
> +		if (!chan)
> +			return -EINVAL;
> =20
> -	ret =3D nvif_object_sclass_get(&chan->chan->user, &sclass);
> -	if (ret < 0)
> -		return ret;
> +		ret =3D nvif_object_sclass_get(&chan->chan->user, &sclass);
> +		if (ret < 0)
> +			return ret;
> +	} else {
> +		ret =3D nvif_object_sclass_get(&drm->client.device.object, &sclass);
> +		if (ret < 0)
> +			return ret;
> +
> +		/* The engine classes are served from static kernel data
> +		 * (also on RM), so this is safe while suspended and with
> +		 * an uninitialised client.
> +		 */
> +		eret =3D nvkm_fifo_engine_sclass_get(nvxx_device(drm), &esclass);
> +		if (eret < 0) {
> +			nvif_object_sclass_put(&sclass);
> +			return eret;
> +		}
> +	}

[Severity: High]
Can nvkm_fifo_engine_sclass_get() read out of bounds past nvkm_sec2 in
.rodata?

When func->fifo.sclass is NULL, nvkm_fifo_engine_sclass_get() walks the
flexible array member func->sclass[] until it sees a zero oclass entry.
In nvkm/engine/sec2/base.c, nvkm_sec2 omits both .fifo.sclass and a
sentinel .sclass =3D { {} }, leaving zero storage for sclass[].

On GP102-GP108, GV100, and non-GSP-RM TU10x GPUs, gk104_fifo_runl_ctor()
attaches NVKM_ENGINE_SEC2 to fifo->runls.  Because userspace could not
open a SEC2 channel before, nvkm_sec2.sclass[] was never walked, but
NVIF_IOCTL_V0_SCLASS with NVIF_IOCTL_V0_SCLASS_TOKEN_DEVICE now hits it.

Under KASAN this triggers a global-out-of-bounds splat; without KASAN it
walks adjacent .rodata until a zero oclass word is hit and copies those
bytes to userspace in args->oclass[].  Adding .sclass =3D { {} } to
nvkm_sec2 (and r535_sec2, which also omits it) provides the terminator.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-nouveau-no=
-wake-v1-0-f498cc90a688@redhat.com?part=3D2
