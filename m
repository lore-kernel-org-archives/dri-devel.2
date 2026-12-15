Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADC1606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XzGXtegW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB1F310E2CD;
	Tue, 15 Dec 2026 14:03:48 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD40310E2CD
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:03:42 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd829e7984so7996625e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797343421; x=1797948221; darn=lists.freedesktop.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2VTARZdnojF6K2oABZys7dkZxX3wUOAGBB8ZGHRO8Yo=;
 b=XzGXtegWpQ+bx4HXQ1RY7qWvPa5hxzD31goXV8Uepp7+PWvjbI4jVka+A/MnxDV7je
 iOM5Vje87me21g9AX+v0BqqCjOuBAi/TFuSlDMO+7Gyp9xF66MIVjHhZzktuC5oD8l1R
 WBWi7RAoK6u3Vmvx/piMy+kOaB6GaTWa+i3kaXUKnzEYhFuggm3Ujqa/Jo83c+5T/RP4
 CN1NK4ga0/rMU4CxyCEa6H42eiNyZEy0bxLMdMvCsbVUO4n6hGk+jrBtrMq/pkit4bb7
 yEeUH0gTS9ECgGmtnXhGBbHuty4vtxcjMdjv27deb1H4Uw/7xKtIfFlixm2RQP+wg4R3
 W/qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797343421; x=1797948221;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2VTARZdnojF6K2oABZys7dkZxX3wUOAGBB8ZGHRO8Yo=;
 b=INdBqFZKLy1X5LDQM0JZhCWGGDXeryuT+K13fJzicdRa6BpShFa7ZcYw0RaBCnFUwq
 yWSViwKELqPfsspyjPV9Lvm5m7tucYsceo6tGvJDrdXfzVPhRLLrlTKE5zP7UXwli9Dg
 589OVYjX2R2Lk+PikKvxiUEzqW3cTA8WXdQrnH8UjQWmpJr7vSBxbPL/mt9+nyLKzN5C
 xGv9VCdK7l3B/auDpLGNCYwM8EnBstcmjOXDhqZCUdypLIvK//93QRXNLYYynf1M+cHH
 KuUb2q2y/9jzgyAj2Uq4TxuC7/SsgE+AgIIJsmcDOUtqYrWVdXdXJAYUSnetaRYozLyT
 s3IQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEfRk4/NJQHabJZIMZ5q97CDEVdTv6KK/i4w9b9XEx1X7MN4sT/NCzlZD66pMrXztKioGP3xlCXIXs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHViM/4nXpr07Gi+J7SpDnjzUEnV7FngS8l2EPt2ywmn8gFM51r
 8yFkPTBN/kjGVsbu8Rpi6U26TGfBHGBnFntQKSzrD3a59ZiBzf+8cFYm
X-Gm-Gg: AZFdTZdf9WIS7vYfAJrANFvyTlxDjncI0qI0PvfjwT5rqMAatU4hvq49bSR4DxHyxzQ
 z/7wNVPveIJofRxqnXFlJHJbnk87YCntj89pfe84MQ2zBjXA7dvEDhTdtMiP0i1gRwEvbc5S8Im
 rGQdRsFvg/JSQhhUSr+Cc8C77w03VCDiT65xM6SRepFX7YOzdMPZC/X/Tlsv1RM4ikQRVkVVRIT
 bcr0Um5VZw0FwB2GcugK0XzzAfElu74c4uc3K+9kIbhck8WPGFZPBF6C8zvOLxdV+D8OdoyMdmP
 edfvX1afsjl6U89Y/SquEOVlATvc2//LWdeToUbKR1fdOYItU+ruUJvdu8uBgRZPZe3uLllZD5r
 e4TOjLS9LpvBB6kJZX6QW5M6or9PdB7D9zNr4wiThLwEg2ri/qsZZe2XFqVhQRCNWDcMu2yJrWv
 uFZ52wcqnzTwS4TLiYv7PYyY+pDXZwKpaH0OC9u7L9R8Fmv+6DT85ufbDrVwZlVHFWMnM4m1DQi
 ++gMb67dGoJHazjhaL9VomI+iIXK+9hbEnWjJueFNZL3VVYRgaL/54jeNSOAPPE5qDXgf1qxPGL
 Dd/BzQWP5ZoR5UmmGS6/qSDzsaroJpxILsfXJuQMf0Y6iMQQS8wGhyMobRNhxkAENIH1b497f7Y
 sfNtjKEToVGBI
X-Received: by 2002:a05:600c:540e:b0:4bb:e7b4:31f0 with SMTP id
 5b1f17b1804b1-4bd8c0566e7mr37670765e9.0.1797343420989; 
 Tue, 15 Dec 2026 06:03:40 -0800 (PST)
Received: from smtpclient.apple ([87.201.31.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8977c55dsm77187245e9.3.2026.12.15.06.03.39
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 15 Dec 2026 06:03:40 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 2/4] drm/nouveau/abi16: return engine classes from the
 device sclass query
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
In-Reply-To: <20261215-nouveau-no-wake-v1-2-f498cc90a688@redhat.com>
Date: Tue, 15 Dec 2026 18:03:27 +0400
Cc: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>,
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <0E523E7C-4494-4F4A-881D-DA66CD926C3E@gmail.com>
References: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
 <20261215-nouveau-no-wake-v1-2-f498cc90a688@redhat.com>
To: Dave Airlie <airlied@redhat.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I am sorry for top-posting but this is really more of a higher level =
reply
as I have a couple of thoughts on the ABI choice here, more specifically
I feel this isn=E2=80=99t the right approach:

1. Because nvkm_fifo_engine_sclass_get() doesn't dedup and this =
concatenates
drm->client.device.object's classes too, a multi-instance GPU (say GB202 =
with
many CEs/NVDECs/NVJPGs + per-runlist SW) returns ~50-70 entries in one
flat list. Deduping engine classes would keep the list compact. This =
probably
doesn=E2=80=99t matter too much in practice, but it=E2=80=99s just not =
very clean.

2. More importantly, if the long-term goal is to eventually kill NVIF, =
do we really
want to grow the legacy DRM_NOUVEAU_NVIF uAPI with a new magic token
that NVK will then depend on forever?

Besides keeping DRM_NOUVEAU_NVIF frozen as a compat shim, a small
dedicated DRM_IOCTL_NOUVEAU_GET_CLASSES in
include/uapi/drm/nouveau_drm.h (taking a single NOUVEAU_FIFO_ENGINE_*,
__u32 count, zero-checked flags/pad, returning deduplicated classes
straight from nvkm_fifo) gives userspace proper per-engine scoping
instead of mixing device classes (MMU, DISP, DMAOBJ, SW) with all
runlist engines in one bag, and is just as safe to call while
runtime-suspended. I had prior work in this direction that I was looking
into cleaning up these days. I could do that and you could take over =
from there:
=
https://gitlab.freedesktop.org/mohamexiety/nouveau/-/commits/nvk-faster-io=
ctl

> On 15 Dec 2026, at 10:13=E2=80=AFAM, Dave Airlie <airlied@redhat.com> =
wrote:
>=20
> This adds a new interface to the sclass handling NVIF ioctl,
> where passing in NVIF_IOCTL_V0_SCLASS_TOKEN_DEVICE (-1) will
> not use an active channel and will probe all classes available
> on the device.
>=20
> This will enumerate all classes available (including video),
> and return them to userspace without waking up the GPU.
>=20
> Signed-off-by: Dave Airlie <airlied@redhat.com>
> ---
> drivers/gpu/drm/nouveau/include/nvif/ioctl.h |  3 ++
> drivers/gpu/drm/nouveau/nouveau_abi16.c      | 55 =
+++++++++++++++++++++-------
> 2 files changed, 44 insertions(+), 14 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/include/nvif/ioctl.h =
b/drivers/gpu/drm/nouveau/include/nvif/ioctl.h
> index 00015412cb3e..cb8191661d6c 100644
> --- a/drivers/gpu/drm/nouveau/include/nvif/ioctl.h
> +++ b/drivers/gpu/drm/nouveau/include/nvif/ioctl.h
> @@ -40,6 +40,9 @@ struct nvif_ioctl_sclass_v0 {
> } oclass[];
> };
>=20
> +/* nvif_ioctl_v0::token value for NVIF_IOCTL_V0_SCLASS */
> +#define NVIF_IOCTL_V0_SCLASS_TOKEN_DEVICE         (~0ULL)         /* =
device-wide object classes, plus all runlist engine classes */
> +
> struct nvif_ioctl_new_v0 {
> /* nvif_ioctl ... */
> __u8  version;
> diff --git a/drivers/gpu/drm/nouveau/nouveau_abi16.c =
b/drivers/gpu/drm/nouveau/nouveau_abi16.c
> index edf867c1fdcb..e56ffcf9878a 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_abi16.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_abi16.c
> @@ -29,6 +29,8 @@
> #include <nvif/cl0002.h>
> #include <nvif/unpack.h>
>=20
> +#include <engine/fifo.h>
> +
> #include "nouveau_drv.h"
> #include "nouveau_dma.h"
> #include "nouveau_exec.h"
> @@ -843,9 +845,10 @@ static int
> nouveau_abi16_ioctl_sclass(struct nouveau_abi16 *abi16, struct =
nvif_ioctl_v0 *ioctl, u32 argc)
> {
> struct nvif_ioctl_sclass_v0 *args;
> - struct nouveau_abi16_chan *chan;
> - struct nvif_sclass *sclass;
> - int ret;
> + struct nouveau_abi16_chan *chan =3D NULL;
> + struct nouveau_drm *drm =3D abi16->cli->drm;
> + struct nvif_sclass *sclass, *esclass =3D NULL;
> + int ret, eret =3D 0;
>=20
> if (!ioctl->route || argc < sizeof(*args))
> return -EINVAL;
> @@ -855,22 +858,46 @@ nouveau_abi16_ioctl_sclass(struct nouveau_abi16 =
*abi16, struct nvif_ioctl_v0 *io
> if (argc !=3D args->count * sizeof(args->oclass[0]))
> return -EINVAL;
>=20
> - chan =3D nouveau_abi16_chan(abi16, ioctl->token);
> - if (!chan)
> - return -EINVAL;
> + if (ioctl->token !=3D NVIF_IOCTL_V0_SCLASS_TOKEN_DEVICE) {
> + chan =3D nouveau_abi16_chan(abi16, ioctl->token);
> + if (!chan)
> + return -EINVAL;
>=20
> - ret =3D nvif_object_sclass_get(&chan->chan->user, &sclass);
> - if (ret < 0)
> - return ret;
> + ret =3D nvif_object_sclass_get(&chan->chan->user, &sclass);
> + if (ret < 0)
> + return ret;
> + } else {
> + ret =3D nvif_object_sclass_get(&drm->client.device.object, &sclass);
> + if (ret < 0)
> + return ret;
> +
> + /* The engine classes are served from static kernel data
> + * (also on RM), so this is safe while suspended and with
> + * an uninitialised client.
> + */
> + eret =3D nvkm_fifo_engine_sclass_get(nvxx_device(drm), &esclass);
> + if (eret < 0) {
> + nvif_object_sclass_put(&sclass);
> + return eret;
> + }
> + }
> +
> + for (int i =3D 0; i < min_t(int, args->count, ret + eret); i++) {
> + const struct nvif_sclass *sc;
> +
> + if (i < ret)
> + sc =3D &sclass[i];
> + else
> + sc =3D &esclass[i - ret];
>=20
> - for (int i =3D 0; i < min_t(u8, args->count, ret); i++) {
> - args->oclass[i].oclass =3D sclass[i].oclass;
> - args->oclass[i].minver =3D sclass[i].minver;
> - args->oclass[i].maxver =3D sclass[i].maxver;
> + args->oclass[i].oclass =3D sc->oclass;
> + args->oclass[i].minver =3D sc->minver;
> + args->oclass[i].maxver =3D sc->maxver;
> }
> - args->count =3D ret;
> + args->count =3D ret + eret;
>=20
> nvif_object_sclass_put(&sclass);
> + kfree(esclass);
> return 0;
> }
>=20
>=20
> --=20
> 2.56.1
>=20
>=20

