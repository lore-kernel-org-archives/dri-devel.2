Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FC9606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E95vlfno
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1D8510E0EF;
	Tue, 15 Dec 2026 13:37:25 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1627D10E8CB
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:37:19 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so5310065e9.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797341837; x=1797946637; darn=lists.freedesktop.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=a2zs7RtWM6AiNdtdAa0hCz4AebaUxfunToBc7EkYkbU=;
 b=E95vlfnokmjHIMpZJIb0G2REoylDPqlxXkVPNSQRfvryJOatVOuaZFBmQhAFC/LbfR
 FuVE+yb07ebzBu+lHD2EF2N8JmJLuBg8Zo13r9LmL8E7f4oq4pjs27t+vIzDL8CYU6h4
 CLaFxSnk9eo585LiCSk9f0lBMvayjsyjU6IpAp5F+PBF+JPODSWE9ZYuk+h+ksrhHv09
 DDUn1oc++m4YKfpjIMO8tBQUisaE1JbeU6h8uuSGe5xc5mfevhIS0S7f7EDqx+lw6m7D
 z6QJel/clTfdVQpqAFJzU5b/E/5Jc5oBqz/hxvXq7u+hG26sFWAF3Wy1QAsnrivr4Tvm
 +xuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341837; x=1797946637;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a2zs7RtWM6AiNdtdAa0hCz4AebaUxfunToBc7EkYkbU=;
 b=E7mPwijJeMI+ZQHJaoNQ88YpwTlTVVDazmKwS/s9UJ0ugx3TPBeq1H94NlkXzmMqOs
 qOaAY8lvK25TRlx0yQuGdHLQLpOf9/p2vqfnGeTNTbJI/1Aqg5GkZ6U5+ejoLfB0eteW
 MyClGy5NvD9hWY1Aa7NSmqfR5adTIbG5hSYXrHm9U+6KxRESYK+9ChqSFusyZAQ5RUSs
 aTxajnB3JMsa8Iz1qL3hXAzl/+6onxzqYP8fDi9aIWHw6fQqdHP07xe2Yj7Y2jmRyX31
 1thFhm5seG7EOAV/UXMUJ1JRf0sAasJvObNJSR7rKGYRQ29DXSOqAPriv0EQBE6f4dE8
 yGEw==
X-Forwarded-Encrypted: i=1;
 AL+hErEs37EmbmoSFhHOQuz3HqB+Y4cMuNgbZsZCre8zLVD4vXwarg3HskbAvirYoWJfH0lVpyQjt8V54Ac=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHX+acPqiLaWkxBJ/SgFiecsmssuO++NGGfV6EtNGSVSDuJRkLd
 8EOJ0o0JMN43/mG042dU+CBnTLe13LFVIaOdd1nt//rOiTzxCqhs615p
X-Gm-Gg: AZFdTZeMnZQEgj/wpXfg3nO17+dvF4RI6Av/xE9ogUvRqJvPHP3jNaZ6VnaZCLe55hy
 o67LDvDCU0ACzojUvLWWYr926Gr7I9gAJDRw9Nv05icJZeLYXDzghitvIJnC5WooevQGtc3VO2R
 8C0t/4HlqTQoEGpahbAsGa+wJb/cqcKxesHQuT2b3M/NZPZgRrudVbfTiC97qF/PupAP6w7Sozj
 HXt+YDZXSkzlcXaoSdzntflvCXmORzUk2NZ5WDmtj/NKvV95H0kvL8b30hKpjBXBHqaVskQsTn8
 rZ5GIQnxK+SLgUPUC5VoNcss35H92Vm/lRN79raTkZk1+apOAGvHPQjR6WWhLaxqnoD5gh2+Fsb
 NV1JjpxsTKrx3zG51KTZcdPHbzcXQ1hFqXCMT7T6EuzSeM7MIv7bA9E5xbcaSclE5z+LHo4kSXI
 jdY8WG++ozQ+XHTebr8sbCZCnG2AzfF3+E3aVCt0PeUEWOfpbOtWeAQp/mXNl44OJ2HjDs98trQ
 MLSPRfPP7gxIH8w9ScIVcVeqBs3354aS6wDdMI186dXuNdAewrG/A9OwO5NN4KwAr+qO3ljB9NA
 Pg9oQjfl/rhjjBaRciQH/qUk9HmZTt3/oAHGxzFVNFyi0++1xNH+mpPstQdnTPIz+2UDKaJInbT
 D11zJ3qEvwBBq
X-Received: by 2002:a05:600c:5252:b0:4bd:906b:7e12 with SMTP id
 5b1f17b1804b1-4bd906b7e8bmr18531845e9.21.1797341837212; 
 Tue, 15 Dec 2026 05:37:17 -0800 (PST)
Received: from smtpclient.apple ([87.201.31.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28aef2adsm213676495e9.4.2026.12.15.05.37.15
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 15 Dec 2026 05:37:17 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/4] drm/nouveau/fifo: add nvkm_fifo_engine_sclass_get()
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
In-Reply-To: <20261215-nouveau-no-wake-v1-1-f498cc90a688@redhat.com>
Date: Tue, 15 Dec 2026 17:37:03 +0400
Cc: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>,
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <7AC11715-5DA7-4D51-8CC5-758BD9FFF917@gmail.com>
References: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
 <20261215-nouveau-no-wake-v1-1-f498cc90a688@redhat.com>
To: airlied@redhat.com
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



> On 15 Dec 2026, at 10:13=E2=80=AFAM, Dave Airlie via B4 Relay =
<devnull+airlied.redhat.com@kernel.org> wrote:
>=20
> From: Dave Airlie <airlied@redhat.com>
>=20
> This adds a helper to wake over every runlist of the device,
> and return a combined list of engine classes. This is all
> static data from engine construction so doesn't require
> waking up the GPU or having an active channel.
>=20
> This lets us build a total list of classes to give to userspace
> at probe time to avoid powering up a channel.
>=20
> Signed-off-by: Dave Airlie <airlied@redhat.com>
> ---
> drivers/gpu/drm/nouveau/include/nvkm/engine/fifo.h |  4 +
> drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c    | 86 =
++++++++++++++++++++++
> 2 files changed, 90 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/nouveau/include/nvkm/engine/fifo.h =
b/drivers/gpu/drm/nouveau/include/nvkm/engine/fifo.h
> index 96c16cfccf16..5107803367db 100644
> --- a/drivers/gpu/drm/nouveau/include/nvkm/engine/fifo.h
> +++ b/drivers/gpu/drm/nouveau/include/nvkm/engine/fifo.h
> @@ -93,6 +93,10 @@ void nvkm_fifo_pause(struct nvkm_fifo *, unsigned =
long *);
> void nvkm_fifo_start(struct nvkm_fifo *, unsigned long *);
> bool nvkm_fifo_ctxsw_in_progress(struct nvkm_engine *);
>=20
> +struct nvif_sclass;
> +
> +int nvkm_fifo_engine_sclass_get(struct nvkm_device *, struct =
nvif_sclass **);
> +
> int nv04_fifo_new(struct nvkm_device *, enum nvkm_subdev_type, int =
inst, struct nvkm_fifo **);
> int nv10_fifo_new(struct nvkm_device *, enum nvkm_subdev_type, int =
inst, struct nvkm_fifo **);
> int nv17_fifo_new(struct nvkm_device *, enum nvkm_subdev_type, int =
inst, struct nvkm_fifo **);
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c =
b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c
> index 9dd924694306..63e2913117ae 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c
> @@ -27,12 +27,15 @@
> #include "runl.h"
> #include "runq.h"
>=20
> +#include <core/device.h>
> #include <core/gpuobj.h>
> +#include <core/oclass.h>
> #include <subdev/bar.h>
> #include <subdev/mc.h>
> #include <subdev/mmu.h>
>=20
> #include <nvif/cl0080.h>
> +#include <nvif/object.h>
> #include <nvif/unpack.h>
>=20
> bool
> @@ -393,3 +396,86 @@ nvkm_fifo_new_(const struct nvkm_fifo_func *func, =
struct nvkm_device *device,
>=20
> return nvkm_engine_ctor(&nvkm_fifo, device, type, inst, true, =
&fifo->engine);
> }
> +
> +static int
> +nvkm_fifo_engine_sclass_add(struct nvif_sclass **psclass, int =
*pcount,
> +    const struct nvkm_sclass *sclass)
> +{
> + struct nvif_sclass *ret;
> +
> + ret =3D krealloc(*psclass, sizeof(**psclass) * (*pcount + 1), =
GFP_KERNEL);

Minor nit: growing the array one element at a time with krealloc() =
inside the
inner loop does tons of reallocations per query. We should probably =
count in
a first pass (or dedup into a bounded buffer) to avoid that. Minor but =
still.

> + if (!ret)
> + return -ENOMEM;
> +
> + ret[*pcount].oclass =3D sclass->oclass;
> + ret[*pcount].minver =3D sclass->minver;
> + ret[*pcount].maxver =3D sclass->maxver;
> +
> + *psclass =3D ret;
> + (*pcount)++;
> + return 0;
> +}
> +
> +/* Enumerate the object classes that can be instantiated on a =
channel,
> + * across every runlist, without requiring a channel to exist.
> + *
> + * Everything walked here is static data (engine class tables are =
built
> + * during engine construction, including on RM from static info), so =
it
> + * is safe to call with the device runtime-suspended.
> + *
> + * The returned kmalloc()ed array (owned by the caller) may contain
> + * duplicates, eg. one entry per CE instance for the copy class.
> + */
> +int
> +nvkm_fifo_engine_sclass_get(struct nvkm_device *device, struct =
nvif_sclass **psclass)
> +{
> + struct nvkm_engine *engine =3D nvkm_device_engine(device, =
NVKM_ENGINE_FIFO, 0);
> + struct nvif_sclass *sclass =3D NULL;
> + struct nvkm_fifo *fifo;
> + struct nvkm_runl *runl;
> + struct nvkm_engn *engn;
> + int ret =3D 0, count =3D 0;
> +
> + *psclass =3D NULL;
> + if (!engine)
> + return 0;
> + fifo =3D nvkm_fifo(engine);
> +
> + list_for_each_entry(runl, &fifo->runls, head) {

This should check fifo->engine.subdev.oneinit (i.e., return -ENODEV if
false). fifo->runls and the GSP engine class tables are populated in
nvkm_fifo_oneinit() not nvkm_fifo_new_(), so calling this with
nouveau.noaccel=3D1 or before fifo oneinit would silently return 0 =
classes.

> + nvkm_runl_foreach_engn(engn, runl) {
> + const struct nvkm_engine_func *func =3D engn->engine->func;
> +
> + if (func->fifo.sclass) {
> + struct nvkm_oclass oclass;
> +
> + for (int index =3D 0; ; index++) {
> + memset(&oclass, 0x00, sizeof(oclass));
> + oclass.engine =3D engn->engine;
> +
> + func->fifo.sclass(&oclass, index);
> + if (!oclass.base.oclass)
> + break;
> +
> + ret =3D nvkm_fifo_engine_sclass_add(&sclass, &count, &oclass.base);
> + if (ret)
> + break;
> + }
> + } else {
> + for (int index =3D 0; func->sclass[index].oclass; index++) {
> + ret =3D nvkm_fifo_engine_sclass_add(&sclass, &count,
> +  &func->sclass[index]);

This does a OOB read past nvkm_sec2 and r535_sec2. Neither defines
.fifo.sclass nor a sentinel .sclass =3D { {} }, so sclass[] has zero =
elements. On
non-GSP, gk104_fifo_runl_ctor() attaches NVKM_ENGINE_SEC2 to
fifo->runls, causing this loop to walk past nvkm_sec2 in .rodata. Adding
.sclass =3D { {} } to both matches nvkm_nvdec and nvkm_nvenc.

> + if (ret)
> + break;
> + }
> + }
> +
> + if (ret) {
> + kfree(sclass);
> + return ret;
> + }
> + }
> + }
> +
> + *psclass =3D sclass;
> + return count;
> +}
>=20
> --=20
> 2.56.1
>=20
>=20
>=20

