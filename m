Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E73606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cxV75/QL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B21110FFB8;
	Tue, 15 Dec 2026 14:56:47 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 716C110FFB8
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:56:40 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4a358881793so555455f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797346599; x=1797951399; darn=lists.freedesktop.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=VBFvLtCs8m965taztFh5yvPoJKBsDlnUO/rqxzjHI9w=;
 b=cxV75/QL2WdcJrwZ6prDXqlckfFa5DNv6CFruss7nP6vRhPJ4N2JYLSQH1pNzt3NGv
 VgavrXocbaLNvjo+K1K/qJwEm2KDy0yL6BOiylJs6bfPwaf728b63GB2LeQ2PT+kXNMu
 l+PAyqIBbaOBlWL4XQuuhtwucYJ5x21u/6jcJCYhAxJjpOfltbo0zJtn7zaScpyECeeS
 pKbAf7b55unVuXspoyiehZcwpoNY+j4fa7FDoTVJthkAgA7Wi/1EbQKCZljh3nkLLEgG
 AftWv4TMjhgLl/KbuSChi59txfMqoYfzK2p7xcPUNOhzWUtWM2MeT7XD0Jv/tGL5l93I
 oThQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797346599; x=1797951399;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VBFvLtCs8m965taztFh5yvPoJKBsDlnUO/rqxzjHI9w=;
 b=bxOkUjvzzoBb+GjAlI51AuYoXCccXAkn5sttDbZj41KQIyvRIH0XwCDNQhw++1QPpz
 Z195RjitVTn/yAfxhCjdZiOoaGIdl1Sv+1nTKDnO6sDiqI4vl9+JgnJgnU/gWjIGzem7
 FbOYef03fTAtpmsBS557PRO+zLTaztnR548tZtDGByf/6CSHE8pvoDUOKdHrJspCwBy8
 Xp/BkdVroe+zqzYvL0urOLb+DG3VFLtjfSRAXF+QliIpqAgW75bcDATJ2BqNGn73Ukn8
 Var2jbdR0H8s9OvpmvHty47Qx4KQOcxSrLSsHvZ4w9qV7+wctg1aYd2rR92yDfjMGT4t
 McVw==
X-Forwarded-Encrypted: i=1;
 AL+hErEC02+963D6L6cmvGRLPCAag8WIa7BLD3oO7i2De5vYQ8YeTYI/Ry/lNQEJworSsyziigJsNLGTUeU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGaxNiqBFB0wk4xhSdywBuxq74DvJQ7Ltoo6p5E7jIb8bFHy74p
 m/CqcofiEupUamrrHXXx4EHkyp5cLqiWuRfTuCp9hTw0yqE09sZWw0WE
X-Gm-Gg: AZFdTZfIVhlYG8yAyoSu/uoX3SalBf1eAAiRlgjFsMj9NZSpZtckSo0MbyYtTztvmES
 v/TZS7GSJ67vNN7yAUlDbTupnAaS41yCskR4+UTCtnioD+URQ2qRP1dY5AwbEJbnLK06JhWnKVz
 ud88ztw1sXGCoQYT/2HmFj1QR3jJ8DUz4Rl4TRaAiT4drze5oQ9uhdNFu10yrkQKBEDbzmAGpLJ
 JXZJEUNMAY9+ATm1/b0yt0/c55/T1+pEBkKy5GOvLp7/Z7klB218Ba2/wwEX+SEBkd+DH4JNVXm
 71huMhOa+KSg1xZ1VQcISkI/+UB08cBT+JSY9GsoKMU0leJCvpLJMt7HqzN1VwLIg8wBXKAF3zg
 x8puWnubovsAsVOWpXCVVhGaZTX29SuPkQAMmQJdRxYM0eenqj4E07S/IsvjXc77bzZM4vkpuIb
 goDA+RcPAMrTbLSUt8p3aXTSfjJ2ielHmzBd71u2dy49oyApsw5vARYW9PlbPx5KIMW760z9NIE
 PYprzma0FO2xZz5EWvBkgLyP5ZbDZ7U346WoyGHNcYx/a/QQXjYQUz3D/my9iPKv8iW2GV9scKj
 5sakxkA2gfS87M2hIl8gcf1mcZnzYZZOQf8D14oVg1tZbBgsD5DyzsoToC0w5kv8dL88L428ofK
 XBmBXKljbrO2wJ9+44uMzzgR4/Uv+nzVQittt
X-Received: by 2002:a05:6000:184e:b0:4e9:c152:4235 with SMTP id
 ffacd0b85a97d-4e9c152452cmr2260770f8f.54.1797346598426; 
 Tue, 15 Dec 2026 06:56:38 -0800 (PST)
Received: from smtpclient.apple ([87.201.31.233])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm4054529f8f.15.2026.12.15.06.56.36
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 15 Dec 2026 06:56:38 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 4/4] drm/nouveau: make open/ioctl not always wake card up.
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
In-Reply-To: <20261215-nouveau-no-wake-v1-4-f498cc90a688@redhat.com>
Date: Tue, 15 Dec 2026 18:56:24 +0400
Cc: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>,
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <44D326BE-6918-4BFA-8E41-33C8B36AED9F@gmail.com>
References: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
 <20261215-nouveau-no-wake-v1-4-f498cc90a688@redhat.com>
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

Amazing work, I really like the idea here. It goes even harder
than I thought we could. As with anything touching nouveau=E2=80=99s
vmm code though there are landmines. I was looking into a
subset of this months ago, so here=E2=80=99s stuff I noticed
from/compared with my notes:

> On 15 Dec 2026, at 10:13=E2=80=AFAM, Dave Airlie via B4 Relay =
<devnull+airlied.redhat.com@kernel.org> wrote:
>=20
> From: Dave Airlie <airlied@redhat.com>
>=20
> This reworks the device open and ioctl sequences so nvk
> can (with some userspace patches) probe the device without
> having to wake it up at all.
>=20
> This will allows gtk application startup on laptops with sleeping
> GPUs to not take seconds.
>=20
> This makes instantiation of:
> 1. nouveau_cli
> 2. uvmm
> lazy.
>=20
> open just creates the nouveau_cli object, but doesn't initialise
> the internal nvif client. Later paths that touch the cli object
> will instantiate the client if needed after the GPU has been
> woken up.
>=20
> the vm_init ioctl, just stores the parameters now, but doesn't
> instantiate the underlying nvif vmm object. This is done on the
> first channel allocate or VM_BIND instead.
>=20
> With these lazy, and the close path checking, we can do the
> probing sequences without a channel and vm.
>=20
> Signed-off-by: Dave Airlie <airlied@redhat.com>
> ---
> drivers/gpu/drm/nouveau/nouveau_abi16.c |  69 +++++++++++++++------
> drivers/gpu/drm/nouveau/nouveau_abi16.h |   2 +-
> drivers/gpu/drm/nouveau/nouveau_drm.c   | 106 =
++++++++++++++++++++------------
> drivers/gpu/drm/nouveau/nouveau_drv.h   |  72 +++++++++++++++++-----
> drivers/gpu/drm/nouveau/nouveau_exec.c  |   4 +-
> drivers/gpu/drm/nouveau/nouveau_gem.c   |   6 +-
> drivers/gpu/drm/nouveau/nouveau_sched.c |   2 +-
> drivers/gpu/drm/nouveau/nouveau_uvmm.c  |  55 +++++++++++------
> drivers/gpu/drm/nouveau/nouveau_uvmm.h  |  10 +++
> 9 files changed, 226 insertions(+), 100 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nouveau_abi16.c =
b/drivers/gpu/drm/nouveau/nouveau_abi16.c
> index e56ffcf9878a..5a5fd0c8b5e1 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_abi16.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_abi16.c
> @@ -41,9 +41,8 @@
> #include "nouveau_sched.h"
>=20
> static struct nouveau_abi16 *
> -nouveau_abi16(struct drm_file *file_priv)
> +nouveau_abi16_locked(struct nouveau_cli *cli)
> {
> - struct nouveau_cli *cli =3D nouveau_cli(file_priv);
> if (!cli->abi16) {
> struct nouveau_abi16 *abi16;
> cli->abi16 =3D abi16 =3D kzalloc_obj(*abi16);
> @@ -61,7 +60,18 @@ nouveau_abi16_get(struct drm_file *file_priv)
> {
> struct nouveau_cli *cli =3D nouveau_cli(file_priv);
> mutex_lock(&cli->mutex);

nouveau_cli() can now return NULL if nouveau_cli_init_locked() fails,
which will dereference NULL here (and in other unchecked callers like
nouveau_gem_ioctl_new(), nouveau_display_dumb_create(), and
nouveau_svmm_init()).

> - if (nouveau_abi16(file_priv))
> + if (nouveau_abi16_locked(cli))
> + return cli->abi16;
> + mutex_unlock(&cli->mutex);
> + return NULL;
> +}
> +
> +static struct nouveau_abi16 *
> +nouveau_abi16_get_lazy(struct drm_file *file_priv)
> +{
> + struct nouveau_cli *cli =3D nouveau_cli_ptr(file_priv);
> + mutex_lock(&cli->mutex);
> + if (nouveau_abi16_locked(cli))
> return cli->abi16;
> mutex_unlock(&cli->mutex);
> return NULL;
> @@ -248,7 +258,6 @@ getparam_dma_ib_max(struct nvif_device *device)
> int
> nouveau_abi16_ioctl_getparam(ABI16_IOCTL_ARGS)
> {
> - struct nouveau_cli *cli =3D nouveau_cli(file_priv);
> struct nouveau_drm *drm =3D nouveau_drm(dev);
> struct nvif_device *device =3D &drm->client.device;
> struct nvkm_device *nvkm_device =3D nvxx_device(drm);
> @@ -256,6 +265,10 @@ nouveau_abi16_ioctl_getparam(ABI16_IOCTL_ARGS)
> struct drm_nouveau_getparam *getparam =3D data;
> struct pci_dev *pdev =3D to_pci_dev(dev->dev);
>=20
> + if (getparam->param =3D=3D NOUVEAU_GETPARAM_PTIMER_TIME &&
> +    pm_runtime_suspended(dev->dev))
> + return -EDEADLK;
> +

Checking pm_runtime_suspended() without a PM reference races with
autosuspend (since the GPU can transition to D3cold before =
nvif_device_time()
does its MMIO read, and pm_runtime_suspended() is also false during
RPM_SUSPENDING / RPM_RESUMING). Active PTIMER_TIME callers also skip
pm_runtime_mark_last_busy() on this early return. Returning -EDEADLK
unconditionally on the unawake pass (or using
pm_runtime_get_if_active()) avoids both.

Also, NOUVEAU_GETPARAM_GRAPH_UNITS calls nvkm_gr_units(), which does
live BAR0 MMIO reads (0x1540) on NV40/NV50 (nv40_gr_units /
nv50_gr_units), so pre-Fermi needs the GPU awake there too I think.

> switch (getparam->param) {
> case NOUVEAU_GETPARAM_CHIPSET_ID:
> getparam->value =3D device->info.chipset;
> @@ -328,7 +341,7 @@ nouveau_abi16_ioctl_getparam(ABI16_IOCTL_ARGS)
> getparam->value =3D 1;
> break;
> default:
> - NV_PRINTK(dbg, cli, "unknown parameter %lld\n", getparam->param);
> + NV_PRINTK(dbg, nouveau_cli_ptr(file_priv), "unknown parameter =
%lld\n", getparam->param);
> return -EINVAL;
> }
>=20
> @@ -368,9 +381,9 @@ int
> nouveau_abi16_ioctl_channel_alloc(ABI16_IOCTL_ARGS)
> {
> struct drm_nouveau_channel_alloc *init =3D data;
> - struct nouveau_cli *cli =3D nouveau_cli(file_priv);
> struct nouveau_drm *drm =3D nouveau_drm(dev);
> struct nouveau_abi16 *abi16 =3D nouveau_abi16_get(file_priv);
> + struct nouveau_cli *cli =3D abi16->cli;

This dereferences abi16 before the `if (unlikely(!abi16))` check right
below (same in nouveau_exec_ioctl_exec() and =
nouveau_gem_ioctl_pushbuf()).

> struct nouveau_abi16_chan *chan;
> struct nvif_device *device =3D &cli->device;
> u64 engine, runm;
> @@ -430,6 +443,10 @@ =
nouveau_abi16_ioctl_channel_alloc(ABI16_IOCTL_ARGS)
> if (!runm || init->fb_ctxdma_handle =3D=3D ~0 || =
init->tt_ctxdma_handle =3D=3D ~0)
> return nouveau_abi16_put(abi16, -EINVAL);
>=20
> + ret =3D uvmm_check_and_init(cli);
> + if (ret)
> + return nouveau_abi16_put(abi16, ret);
> +
> /* allocate "abi16 channel" data and make up a handle for it */
> chan =3D kzalloc_obj(*chan);
> if (!chan)
> @@ -751,7 +768,7 @@ nouveau_abi16_ioctl_gpuobj_free(ABI16_IOCTL_ARGS)
> }
>=20
> static int
> -nouveau_abi16_ioctl_mthd(struct nouveau_abi16 *abi16, struct =
nvif_ioctl_v0 *ioctl, u32 argc)
> +nouveau_abi16_ioctl_mthd(struct nouveau_abi16 *abi16, struct =
nvif_ioctl_v0 *ioctl, u32 argc, bool awake)
> {
> struct nouveau_cli *cli =3D abi16->cli;
> struct nvif_ioctl_mthd_v0 *args;
> @@ -775,13 +792,16 @@ nouveau_abi16_ioctl_mthd(struct nouveau_abi16 =
*abi16, struct nvif_ioctl_v0 *ioct
> if (info->version !=3D 0x00)
> return -EINVAL;
>=20
> - info =3D &cli->device.info;
> + if (!cli->cli_inited)
> + info =3D &cli->drm->client.device.info;
> + else
> + info =3D &cli->device.info;
> memcpy(args->data, info, sizeof(*info));
> return 0;
> }
>=20
> static int
> -nouveau_abi16_ioctl_del(struct nouveau_abi16 *abi16, struct =
nvif_ioctl_v0 *ioctl, u32 argc)
> +nouveau_abi16_ioctl_del(struct nouveau_abi16 *abi16, struct =
nvif_ioctl_v0 *ioctl, u32 argc, bool awake)
> {
> struct nouveau_abi16_obj *obj;
>=20
> @@ -790,8 +810,11 @@ nouveau_abi16_ioctl_del(struct nouveau_abi16 =
*abi16, struct nvif_ioctl_v0 *ioctl
>=20
> obj =3D nouveau_abi16_obj_find(abi16, ioctl->object);
> if (obj) {
> - if (obj->type =3D=3D ENGOBJ)
> + if (obj->type =3D=3D ENGOBJ) {
> + if (!awake)
> + return -EDEADLK;
> nvif_object_dtor(&obj->engobj);
> + }
> nouveau_abi16_obj_del(obj);
> }
>=20
> @@ -799,7 +822,7 @@ nouveau_abi16_ioctl_del(struct nouveau_abi16 =
*abi16, struct nvif_ioctl_v0 *ioctl
> }
>=20
> static int
> -nouveau_abi16_ioctl_new(struct nouveau_abi16 *abi16, struct =
nvif_ioctl_v0 *ioctl, u32 argc)
> +nouveau_abi16_ioctl_new(struct nouveau_abi16 *abi16, struct =
nvif_ioctl_v0 *ioctl, u32 argc, bool awake)
> {
> struct nvif_ioctl_new_v0 *args;
> struct nouveau_abi16_chan *chan;
> @@ -825,6 +848,9 @@ nouveau_abi16_ioctl_new(struct nouveau_abi16 =
*abi16, struct nvif_ioctl_v0 *ioctl
> return 0;
> }
>=20
> + if (!awake)
> + return -EDEADLK;
> +
> chan =3D nouveau_abi16_chan(abi16, ioctl->token);
> if (!chan)
> return -EINVAL;
> @@ -842,7 +868,7 @@ nouveau_abi16_ioctl_new(struct nouveau_abi16 =
*abi16, struct nvif_ioctl_v0 *ioctl
> }
>=20
> static int
> -nouveau_abi16_ioctl_sclass(struct nouveau_abi16 *abi16, struct =
nvif_ioctl_v0 *ioctl, u32 argc)
> +nouveau_abi16_ioctl_sclass(struct nouveau_abi16 *abi16, struct =
nvif_ioctl_v0 *ioctl, u32 argc, bool awake)
> {
> struct nvif_ioctl_sclass_v0 *args;
> struct nouveau_abi16_chan *chan =3D NULL;
> @@ -859,6 +885,10 @@ nouveau_abi16_ioctl_sclass(struct nouveau_abi16 =
*abi16, struct nvif_ioctl_v0 *io
> return -EINVAL;
>=20
> if (ioctl->token !=3D NVIF_IOCTL_V0_SCLASS_TOKEN_DEVICE) {
> +
> + if (!awake)
> + return -EDEADLK;
> +
> chan =3D nouveau_abi16_chan(abi16, ioctl->token);
> if (!chan)
> return -EINVAL;
> @@ -902,7 +932,7 @@ nouveau_abi16_ioctl_sclass(struct nouveau_abi16 =
*abi16, struct nvif_ioctl_v0 *io
> }
>=20
> int
> -nouveau_abi16_ioctl(struct drm_file *filp, void __user *user, u32 =
size)
> +nouveau_abi16_ioctl(struct drm_file *filp, void __user *user, u32 =
size, bool awake)
> {
> struct nvif_ioctl_v0 *ioctl;
> struct nouveau_abi16 *abi16;
> @@ -927,17 +957,20 @@ nouveau_abi16_ioctl(struct drm_file *filp, void =
__user *user, u32 size)
> goto done_free;
> }
>=20
> - abi16 =3D nouveau_abi16_get(filp);
> + if (!awake)
> + abi16 =3D nouveau_abi16_get_lazy(filp);
> + else
> + abi16 =3D nouveau_abi16_get(filp);
> if (unlikely(!abi16)) {
> ret =3D -ENOMEM;
> goto done_free;
> }
>=20
> switch (ioctl->type) {
> - case NVIF_IOCTL_V0_SCLASS: ret =3D nouveau_abi16_ioctl_sclass(abi16, =
ioctl, argc); break;
> - case NVIF_IOCTL_V0_NEW   : ret =3D nouveau_abi16_ioctl_new   (abi16, =
ioctl, argc); break;
> - case NVIF_IOCTL_V0_DEL   : ret =3D nouveau_abi16_ioctl_del   (abi16, =
ioctl, argc); break;
> - case NVIF_IOCTL_V0_MTHD  : ret =3D nouveau_abi16_ioctl_mthd  (abi16, =
ioctl, argc); break;
> + case NVIF_IOCTL_V0_SCLASS: ret =3D nouveau_abi16_ioctl_sclass(abi16, =
ioctl, argc, awake); break;
> + case NVIF_IOCTL_V0_NEW   : ret =3D nouveau_abi16_ioctl_new   (abi16, =
ioctl, argc, awake); break;
> + case NVIF_IOCTL_V0_DEL   : ret =3D nouveau_abi16_ioctl_del   (abi16, =
ioctl, argc, awake); break;
> + case NVIF_IOCTL_V0_MTHD  : ret =3D nouveau_abi16_ioctl_mthd  (abi16, =
ioctl, argc, awake); break;
> default:
> ret =3D -EINVAL;
> break;
> diff --git a/drivers/gpu/drm/nouveau/nouveau_abi16.h =
b/drivers/gpu/drm/nouveau/nouveau_abi16.h
> index 134b3ab58719..57c320dc96e9 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_abi16.h
> +++ b/drivers/gpu/drm/nouveau/nouveau_abi16.h
> @@ -40,7 +40,7 @@ struct nouveau_abi16 *nouveau_abi16_get(struct =
drm_file *);
> int  nouveau_abi16_put(struct nouveau_abi16 *, int);
> void nouveau_abi16_fini(struct nouveau_abi16 *);
> s32  nouveau_abi16_swclass(struct nouveau_drm *);
> -int nouveau_abi16_ioctl(struct drm_file *, void __user *user, u32 =
size);
> +int nouveau_abi16_ioctl(struct drm_file *, void __user *user, u32 =
size, bool awake);
>=20
> #define NOUVEAU_GEM_DOMAIN_VRAM      (1 << 1)
> #define NOUVEAU_GEM_DOMAIN_GART      (1 << 2)
> diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c =
b/drivers/gpu/drm/nouveau/nouveau_drm.c
> index 8580964c95cf..cb752b9db76e 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_drm.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
> @@ -207,7 +207,7 @@ nouveau_cli_work_queue(struct nouveau_cli *cli, =
struct dma_fence *fence,
> static void
> nouveau_cli_fini(struct nouveau_cli *cli)
> {
> - struct nouveau_uvmm *uvmm =3D nouveau_cli_uvmm_locked(cli);
> + struct nouveau_uvmm *uvmm =3D nouveau_cli_uvmm(cli);
>=20
> /* All our channels are dead now, which means all the fences they
> * own are signalled, and all callback functions have been called.
> @@ -231,10 +231,24 @@ nouveau_cli_fini(struct nouveau_cli *cli)
> mutex_unlock(&cli->drm->client_mutex);
> }
>=20
> -static int
> -nouveau_cli_init(struct nouveau_drm *drm, const char *sname,
> - struct nouveau_cli *cli)
> +static void
> +nouveau_cli_lazy_only(struct nouveau_drm *drm,
> +      const char *sname,
> +      struct nouveau_cli *cli)
> {
> + snprintf(cli->name, sizeof(cli->name), "%s", sname);
> + cli->drm =3D drm;
> + mutex_init(&cli->mutex);
> +
> + INIT_WORK(&cli->work, nouveau_cli_work);
> + INIT_LIST_HEAD(&cli->worker);
> + mutex_init(&cli->lock);
> +}
> +
> +int
> +nouveau_cli_init_locked(struct nouveau_cli *cli)
> +{
> + struct nouveau_drm *drm =3D cli->drm;
> static const struct nvif_mclass
> mems[] =3D {
> { NVIF_CLASS_MEM_GF100, -1 },
> @@ -252,15 +266,6 @@ nouveau_cli_init(struct nouveau_drm *drm, const =
char *sname,
> {}
> };
> int ret;
> -
> - snprintf(cli->name, sizeof(cli->name), "%s", sname);
> - cli->drm =3D drm;
> - mutex_init(&cli->mutex);
> -
> - INIT_WORK(&cli->work, nouveau_cli_work);
> - INIT_LIST_HEAD(&cli->worker);
> - mutex_init(&cli->lock);
> -
> mutex_lock(&drm->client_mutex);
> ret =3D nvif_client_ctor(&drm->_client, cli->name, &cli->base);
> mutex_unlock(&drm->client_mutex);
> @@ -318,6 +323,8 @@ nouveau_cli_init(struct nouveau_drm *drm, const =
char *sname,
> if (ret)
> goto done;
>=20
> + /* Pairs with the lockless fast path in nouveau_cli(). */
> + smp_store_release(&cli->cli_inited, true);
> return 0;
> done:
> if (ret)

A few things on nouveau_cli_init_locked():

On error, `done:` calls nouveau_cli_fini() while cli->mutex is already
held by nouveau_cli(). If DRM_NOUVEAU_VM_INIT already ran before lazy
init, nouveau_cli_fini() -> nouveau_uvmm_fini() re-locks cli->mutex
and self-deadlocks (and drops the uvmm ref without clearing
cli->uvmm.ptr while cli is still attached to fpriv->driver_priv).

Even once awake, nouveau_cli_init_locked() still eagerly constructs
the unused legacy cli->vmm (this costs 5 GSP RPCs on first use + 5
on close for every VM_BIND client). If we store the probed vmm_oclass
on nouveau_cli and read BO page sizes from drm->client.vmm.vmm (see
below), we can also defer legacy cli->vmm until actual legacy use so
VM_BIND clients never pay for it at all.

> @@ -645,7 +652,11 @@ nouveau_drm_device_init(struct nouveau_drm *drm)
> if (!drm->sched_wq)
> return -ENOMEM;
>=20
> - ret =3D nouveau_cli_init(drm, "DRM", &drm->client);
> + nouveau_cli_lazy_only(drm, "DRM", &drm->client);
> +
> + mutex_lock(&drm->client.mutex);
> + ret =3D nouveau_cli_init_locked(&drm->client);
> + mutex_unlock(&drm->client.mutex);
> if (ret)
> goto fail_wq;
> /*
> @@ -1259,13 +1270,9 @@ nouveau_drm_open(struct drm_device *dev, struct =
drm_file *fpriv)
> struct nouveau_drm *drm =3D nouveau_drm(dev);
> struct nouveau_cli *cli;
> char name[32];
> - int ret;
>=20
> - /* need to bring up power immediately if opening device */
> - ret =3D pm_runtime_get_sync(dev->dev);
> - if (ret < 0 && ret !=3D -EACCES) {
> - pm_runtime_put_autosuspend(dev->dev);
> - return ret;
> + if (!(cli =3D kzalloc_obj(*cli))) {
> + return -ENOMEM;
> }
>=20
> rcu_read_lock();
> @@ -1273,14 +1280,7 @@ nouveau_drm_open(struct drm_device *dev, struct =
drm_file *fpriv)
> current->comm, pid_nr(rcu_dereference(fpriv->pid)));
> rcu_read_unlock();
>=20
> - if (!(cli =3D kzalloc_obj(*cli))) {
> - ret =3D -ENOMEM;
> - goto done;
> - }
> -
> - ret =3D nouveau_cli_init(drm, name, cli);
> - if (ret)
> - goto done;
> + nouveau_cli_lazy_only(drm, name, cli);
>=20
> fpriv->driver_priv =3D cli;
>=20
> @@ -1288,20 +1288,14 @@ nouveau_drm_open(struct drm_device *dev, =
struct drm_file *fpriv)
> list_add(&cli->head, &drm->clients);
> mutex_unlock(&drm->clients_lock);
>=20
> -done:
> - if (ret && cli)
> - kfree(cli);
> -
> - pm_runtime_mark_last_busy(dev->dev);
> - pm_runtime_put_autosuspend(dev->dev);
> - return ret;
> + return 0;
> }
>=20
> static void
> nouveau_drm_postclose(struct drm_device *dev, struct drm_file *fpriv)
> {
> - struct nouveau_cli *cli =3D nouveau_cli(fpriv);
> struct nouveau_drm *drm =3D nouveau_drm(dev);
> + struct nouveau_cli *cli =3D nouveau_cli_ptr(fpriv);
> int dev_index;
>=20
> /*
> @@ -1313,7 +1307,10 @@ nouveau_drm_postclose(struct drm_device *dev, =
struct drm_file *fpriv)
> if (!drm_dev_enter(dev, &dev_index))
> return;
>=20
> - pm_runtime_get_sync(dev->dev);
> + bool do_pm =3D cli->cli_inited;
> +
> + if (do_pm)
> + pm_runtime_get_sync(dev->dev);
>=20
> mutex_lock(&cli->mutex);
> if (cli->abi16)
> @@ -1326,8 +1323,10 @@ nouveau_drm_postclose(struct drm_device *dev, =
struct drm_file *fpriv)
>=20
> nouveau_cli_fini(cli);
> kfree(cli);
> - pm_runtime_mark_last_busy(dev->dev);
> - pm_runtime_put_autosuspend(dev->dev);
> + if (do_pm) {
> + pm_runtime_mark_last_busy(dev->dev);
> + pm_runtime_put_autosuspend(dev->dev);
> + }
> drm_dev_exit(dev_index);
> }
>=20
> @@ -1359,6 +1358,31 @@ nouveau_drm_ioctl(struct file *file, unsigned =
int cmd, unsigned long arg)
> struct drm_file *filp =3D file->private_data;
> struct drm_device *dev =3D filp->minor->dev;
> long ret;
> + int nv_cmd =3D _IOC_NR(cmd) - DRM_COMMAND_BASE;
> +
> + /*
> + * Some ioctls can be called without powering up the GPU.
> + *
> + * NVIF figures this out internally, other ioctls,
> + * just list the few that are made safe.
> + */
> + switch (nv_cmd) {
> + case DRM_NOUVEAU_NVIF:
> + ret =3D nouveau_abi16_ioctl(filp, (void __user *)arg, =
_IOC_SIZE(cmd), false);
> + if (ret !=3D -EDEADLK)
> + return ret;
> + break;
> + default:
> + if (nv_cmd =3D=3D DRM_NOUVEAU_GETPARAM ||
> +    nv_cmd =3D=3D DRM_NOUVEAU_VM_INIT ||
> +    nv_cmd =3D=3D DRM_NOUVEAU_GET_ZCULL_INFO ||
> +    cmd =3D=3D DRM_IOCTL_VERSION ||
> +    cmd =3D=3D DRM_IOCTL_GET_CAP) {
> + ret =3D drm_ioctl(file, cmd, arg);
> + if (ret !=3D -EDEADLK)
> + return ret;
> + }
> + }
>=20
> ret =3D pm_runtime_get_sync(dev->dev);
> if (ret < 0 && ret !=3D -EACCES) {
> @@ -1366,9 +1390,9 @@ nouveau_drm_ioctl(struct file *file, unsigned =
int cmd, unsigned long arg)
> return ret;
> }
>=20
> - switch (_IOC_NR(cmd) - DRM_COMMAND_BASE) {
> + switch (nv_cmd) {
> case DRM_NOUVEAU_NVIF:
> - ret =3D nouveau_abi16_ioctl(filp, (void __user *)arg, =
_IOC_SIZE(cmd));
> + ret =3D nouveau_abi16_ioctl(filp, (void __user *)arg, =
_IOC_SIZE(cmd), true);
> break;
> default:
> ret =3D drm_ioctl(file, cmd, arg);
> diff --git a/drivers/gpu/drm/nouveau/nouveau_drv.h =
b/drivers/gpu/drm/nouveau/nouveau_drv.h
> index 5fc75dc750ed..4ea52acfaa4c 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_drv.h
> +++ b/drivers/gpu/drm/nouveau/nouveau_drv.h
> @@ -104,6 +104,7 @@ struct nouveau_cli {
> bool disabled;
> } uvmm;
>=20
> + bool cli_inited;
> struct nouveau_sched *sched;
>=20
> const struct nvif_mclass *mem;
> @@ -130,19 +131,8 @@ struct nouveau_cli_work {
> static inline struct nouveau_uvmm *
> nouveau_cli_uvmm(struct nouveau_cli *cli)
> {
> - return cli ? cli->uvmm.ptr : NULL;
> -}
> -
> -static inline struct nouveau_uvmm *
> -nouveau_cli_uvmm_locked(struct nouveau_cli *cli)
> -{
> - struct nouveau_uvmm *uvmm;
> -
> - mutex_lock(&cli->mutex);
> - uvmm =3D nouveau_cli_uvmm(cli);
> - mutex_unlock(&cli->mutex);
> -
> - return uvmm;
> + /* pairs with release in nouveau_uvmm_ioctl_vm_init */
> + return cli ? smp_load_acquire(&cli->uvmm.ptr) : NULL;
> }
>=20
> static inline struct nouveau_vmm *
> @@ -160,6 +150,33 @@ nouveau_cli_vmm(struct nouveau_cli *cli)
> return &cli->vmm;
> }
>=20
> +int nouveau_uvmm_init_nvif_vmm(struct nouveau_cli *cli);
> +
> +static inline int uvmm_check_and_init(struct nouveau_cli *cli)
> +{
> + struct nouveau_uvmm *uvmm =3D nouveau_cli_uvmm(cli);
> + int ret;
> +
> + /* pairs with release in this function */
> + if (!uvmm || smp_load_acquire(&uvmm->vmm_init_done))
> + return 0;
> +
> + /* Locking order is cli->mutex -> uvmm->mutex; CHANNEL_ALLOC
> + * arrives holding cli->mutex from nouveau_abi16_get().
> + */
> + mutex_lock(&uvmm->mutex);
> + ret =3D 0;
> + if (!READ_ONCE(uvmm->vmm_init_done)) {
> + ret =3D nouveau_uvmm_init_nvif_vmm(cli);
> + if (!ret)
> + smp_store_release(&uvmm->vmm_init_done, true); /* pairs with acquire =
in this function */
> +
> + }
> + mutex_unlock(&uvmm->mutex);
> +
> + return ret;
> +}
> +
> static inline void
> __nouveau_cli_disable_uvmm_noinit(struct nouveau_cli *cli)
> {
> @@ -180,12 +197,39 @@ nouveau_cli_disable_uvmm_noinit(struct =
nouveau_cli *cli)
> void nouveau_cli_work_queue(struct nouveau_cli *, struct dma_fence *,
>    struct nouveau_cli_work *);
>=20
> +int nouveau_cli_init_locked(struct nouveau_cli *cli);
> +
> static inline struct nouveau_cli *
> -nouveau_cli(struct drm_file *fpriv)
> +nouveau_cli_ptr(struct drm_file *fpriv)
> {
> return fpriv ? fpriv->driver_priv : NULL;
> }
>=20
> +static inline struct nouveau_cli *
> +nouveau_cli(struct drm_file *fpriv)
> +{
> + struct nouveau_cli *cli =3D nouveau_cli_ptr(fpriv);
> +
> + if (cli) {
> + WARN_ON(pm_runtime_suspended(fpriv->minor->dev->dev));
> +

nouveau_gem_object_close() still calls nouveau_cli(file_priv) before its
own pm_runtime_get_sync(). On normal close(fd) after autosuspend
(drm_file_free() -> drm_gem_release()) and on
DRM_IOCTL_GEM_CLOSE (which bypasses nouveau_drm_ioctl() via
nouveau_compat_ioctl()), this triggers WARN_ON(pm_runtime_suspended())
(and can run nouveau_cli_init_locked() while suspended).

> + /* Pairs with the lockless fast path in nouveau_cli_init_locked(). =
*/
> + if (smp_load_acquire(&cli->cli_inited))
> + return cli;
> +
> + mutex_lock(&cli->mutex);
> + if (!READ_ONCE(cli->cli_inited)) {
> + int ret =3D nouveau_cli_init_locked(cli);
> + if (ret !=3D 0) {
> + mutex_unlock(&cli->mutex);
> + return NULL;
> + }
> + }
> + mutex_unlock(&cli->mutex);
> + }
> + return cli;
> +}
> +
> static inline void
> u_free(void *addr)
> {
> diff --git a/drivers/gpu/drm/nouveau/nouveau_exec.c =
b/drivers/gpu/drm/nouveau/nouveau_exec.c
> index eea6619cffaa..4c71122268c2 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_exec.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_exec.c
> @@ -212,7 +212,7 @@ nouveau_exec_job_init(struct nouveau_exec_job =
**pjob,
> struct drm_nouveau_exec_push *p =3D &__args->push.s[i];
>=20
> if (unlikely(p->va_len > NV50_DMA_PUSH_MAX_LENGTH)) {
> - NV_PRINTK(err, nouveau_cli(__args->file_priv),
> + NV_PRINTK(err, __args->chan->cli,
>  "pushbuf size exceeds limit: 0x%x max 0x%x\n",
>  p->va_len, NV50_DMA_PUSH_MAX_LENGTH);
> return -EINVAL;
> @@ -352,7 +352,7 @@ nouveau_exec_ioctl_exec(struct drm_device *dev,
> struct drm_file *file_priv)
> {
> struct nouveau_abi16 *abi16 =3D nouveau_abi16_get(file_priv);
> - struct nouveau_cli *cli =3D nouveau_cli(file_priv);
> + struct nouveau_cli *cli =3D abi16->cli;
> struct nouveau_abi16_chan *chan16;
> struct nouveau_channel *chan =3D NULL;
> struct nouveau_exec_job_args args =3D {};
> diff --git a/drivers/gpu/drm/nouveau/nouveau_gem.c =
b/drivers/gpu/drm/nouveau/nouveau_gem.c
> index 51188be57221..b9c94a1faed5 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_gem.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_gem.c
> @@ -96,7 +96,7 @@ nouveau_gem_object_del(struct drm_gem_object *gem)
> int
> nouveau_gem_object_open(struct drm_gem_object *gem, struct drm_file =
*file_priv)
> {
> - struct nouveau_cli *cli =3D nouveau_cli(file_priv);
> + struct nouveau_cli *cli =3D nouveau_cli_ptr(file_priv);

Right below this, nouveau_gem_object_open() checks:

if (vmm->vmm.object.oclass < NVIF_CLASS_VMM_NV50)
return 0;

Before lazy init, object.oclass is 0, so PRIME_FD_TO_HANDLE on a fresh
fd returns 0 early, skipping nouveau_vma_new() for legacy clients (so
later GEM_INFO / GEM_PUSHBUF fail with -EINVAL) and bypassing the
no_share -EPERM check for VM_BIND clients. Storing vmm_oclass on
nouveau_cli (copied from drm->client's already probed oclass without
touching hardware) fixes this cleanly.

> struct nouveau_bo *nvbo =3D nouveau_gem_object(gem);
> struct nouveau_drm *drm =3D nouveau_bdev(nvbo->bo.bdev);
> struct device *dev =3D drm->dev->dev;
> @@ -466,7 +466,7 @@ validate_init(struct nouveau_channel *chan, struct =
drm_file *file_priv,
>      struct drm_nouveau_gem_pushbuf_bo *pbbo,
>      int nr_buffers, struct validate_op *op)
> {
> - struct nouveau_cli *cli =3D nouveau_cli(file_priv);
> + struct nouveau_cli *cli =3D nouveau_cli_ptr(file_priv);
> int trycnt =3D 0;
> int ret =3D -EINVAL, i;
> struct nouveau_bo *res_bo =3D NULL;
> @@ -756,7 +756,7 @@ nouveau_gem_ioctl_pushbuf(struct drm_device *dev, =
void *data,
>  struct drm_file *file_priv)
> {
> struct nouveau_abi16 *abi16 =3D nouveau_abi16_get(file_priv);
> - struct nouveau_cli *cli =3D nouveau_cli(file_priv);
> + struct nouveau_cli *cli =3D abi16->cli;
> struct nouveau_abi16_chan *temp;
> struct nouveau_drm *drm =3D nouveau_drm(dev);
> struct drm_nouveau_gem_pushbuf *req =3D data;
> diff --git a/drivers/gpu/drm/nouveau/nouveau_sched.c =
b/drivers/gpu/drm/nouveau/nouveau_sched.c
> index 680ddffefca1..1b94076c5834 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_sched.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_sched.c
> @@ -32,7 +32,7 @@ nouveau_job_init(struct nouveau_job *job,
> INIT_LIST_HEAD(&job->entry);
>=20
> job->file_priv =3D args->file_priv;
> - job->cli =3D nouveau_cli(args->file_priv);
> + job->cli =3D nouveau_cli_ptr(args->file_priv);
> job->sched =3D sched;
>=20
> job->sync =3D args->sync;
> diff --git a/drivers/gpu/drm/nouveau/nouveau_uvmm.c =
b/drivers/gpu/drm/nouveau/nouveau_uvmm.c
> index 2026fe6b48c6..3d486379ffe3 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_uvmm.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_uvmm.c
> @@ -91,7 +91,7 @@ static int
> nouveau_uvmm_vmm_sparse_ref(struct nouveau_uvmm *uvmm,
>    u64 addr, u64 range)
> {
> - struct nvif_vmm *vmm =3D &uvmm->vmm.vmm;
> + struct nvif_vmm *vmm =3D uvmm_nvif_vmm(uvmm);
>=20
> return nvif_vmm_raw_sparse(vmm, addr, range, true);
> }
> @@ -100,7 +100,7 @@ static int
> nouveau_uvmm_vmm_sparse_unref(struct nouveau_uvmm *uvmm,
>      u64 addr, u64 range)
> {
> - struct nvif_vmm *vmm =3D &uvmm->vmm.vmm;
> + struct nvif_vmm *vmm =3D uvmm_nvif_vmm(uvmm);
>=20
> return nvif_vmm_raw_sparse(vmm, addr, range, false);
> }
> @@ -109,7 +109,7 @@ static int
> nouveau_uvmm_vmm_get(struct nouveau_uvmm *uvmm,
>     u64 addr, u64 range, u8 page_shift)
> {
> - struct nvif_vmm *vmm =3D &uvmm->vmm.vmm;
> + struct nvif_vmm *vmm =3D uvmm_nvif_vmm(uvmm);
>=20
> return nvif_vmm_raw_get(vmm, addr, range, page_shift);
> }
> @@ -118,7 +118,7 @@ static int
> nouveau_uvmm_vmm_put(struct nouveau_uvmm *uvmm,
>     u64 addr, u64 range, u8 page_shift)
> {
> - struct nvif_vmm *vmm =3D &uvmm->vmm.vmm;
> + struct nvif_vmm *vmm =3D uvmm_nvif_vmm(uvmm);
>=20
> return nvif_vmm_raw_put(vmm, addr, range, page_shift);
> }
> @@ -127,7 +127,7 @@ static int
> nouveau_uvmm_vmm_unmap(struct nouveau_uvmm *uvmm,
>       u64 addr, u64 range, u8 page_shift, bool sparse)
> {
> - struct nvif_vmm *vmm =3D &uvmm->vmm.vmm;
> + struct nvif_vmm *vmm =3D uvmm_nvif_vmm(uvmm);
>=20
> return nvif_vmm_raw_unmap(vmm, addr, range, page_shift, sparse);
> }
> @@ -138,7 +138,7 @@ nouveau_uvmm_vmm_map(struct nouveau_uvmm *uvmm,
>     u64 bo_offset, u8 kind,
>     struct nouveau_mem *mem)
> {
> - struct nvif_vmm *vmm =3D &uvmm->vmm.vmm;
> + struct nvif_vmm *vmm =3D uvmm_nvif_vmm(uvmm);
> union {
> struct gf100_vmm_map_v0 gf100;
> } args;
> @@ -481,7 +481,7 @@ select_page_shift(struct nouveau_uvmm *uvmm, =
struct drm_gpuva_op_map *op)
> return nvbo->page;
>=20
> struct nouveau_mem *mem =3D nouveau_mem(nvbo->bo.resource);
> - struct nvif_vmm *vmm =3D &uvmm->vmm.vmm;
> + struct nvif_vmm *vmm =3D uvmm_nvif_vmm(uvmm);
> int i;
>=20
> /* If the given granularity doesn't fit, let's find one that will fit. =
*/
> @@ -1807,6 +1807,23 @@ nouveau_uvmm_vm_bind_ufree(struct =
nouveau_uvmm_bind_job_args *args)
> u_free(args->out_sync.s);
> }
>=20
> +int
> +nouveau_uvmm_init_nvif_vmm(struct nouveau_cli *cli)
> +{
> + int ret;
> + struct nouveau_uvmm *uvmm =3D nouveau_cli_uvmm(cli);
> +
> + ret =3D nvif_vmm_ctor(&cli->mmu, "uvmm",
> +    cli->vmm.vmm.object.oclass, RAW,
> +    uvmm->kernel_managed_addr,
> +    uvmm->kernel_managed_size,
> +    NULL, 0, &uvmm->vmm.vmm);
> + if (ret)
> + return ret;
> + uvmm->vmm_init_done =3D true;
> + return 0;
> +}
> +

The store to uvmm->vmm_init_done looks like a leftover? It runs before =
the
caller's smp_store_release(&uvmm->vmm_init_done, true), defeating the
release barrier against lockless smp_load_acquire() readers.

> int
> nouveau_uvmm_ioctl_vm_bind(struct drm_device *dev,
>   void *data,
> @@ -1817,9 +1834,13 @@ nouveau_uvmm_ioctl_vm_bind(struct drm_device =
*dev,
> struct drm_nouveau_vm_bind *req =3D data;
> int ret =3D 0;
>=20
> - if (unlikely(!nouveau_cli_uvmm_locked(cli)))
> + if (unlikely(!nouveau_cli_uvmm(cli)))
> return -ENOSYS;
>=20
> + ret =3D uvmm_check_and_init(cli);
> + if (ret)
> + return ret;
> +
> ret =3D nouveau_uvmm_vm_bind_ucopy(&args, req);
> if (ret)
> return ret;
> @@ -1902,7 +1923,7 @@ nouveau_uvmm_ioctl_vm_init(struct drm_device =
*dev,
>   struct drm_file *file_priv)
> {
> struct nouveau_uvmm *uvmm;
> - struct nouveau_cli *cli =3D nouveau_cli(file_priv);
> + struct nouveau_cli *cli =3D nouveau_cli_ptr(file_priv);
> struct drm_device *drm =3D cli->drm->dev;
> struct drm_gem_object *r_obj;
> struct drm_nouveau_vm_init *init =3D data;
> @@ -1950,22 +1971,16 @@ nouveau_uvmm_ioctl_vm_init(struct drm_device =
*dev,
> /* GPUVM takes care from here on. */
> drm_gem_object_put(r_obj);
>=20
> - ret =3D nvif_vmm_ctor(&cli->mmu, "uvmm",
> -    cli->vmm.vmm.object.oclass, RAW,
> -    init->kernel_managed_addr,
> -    init->kernel_managed_size,
> -    NULL, 0, &uvmm->vmm.vmm);
> - if (ret)
> - goto out_gpuvm_fini;
> -
> + uvmm->kernel_managed_addr =3D init->kernel_managed_addr;
> + uvmm->kernel_managed_size =3D init->kernel_managed_size;
> + uvmm->vmm_init_done =3D false;

There are some issues with deferring nvif_vmm_ctor() here:

1. Neither nouveau_gem_ioctl_new() nor nouveau_display_dumb_create()
call uvmm_check_and_init(). Calling GEM_NEW after VM_INIT and before
CHANNEL_ALLOC/VM_BIND makes nouveau_bo_alloc() read &uvmm->vmm.vmm
while page_nr is 0, hitting WARN_ON(pi < 0) and returning -EINVAL.
NVK hits this immediately during vkCreateDevice (allocating
dev->zero_page before creating queues). Reading the static page[]
table from &drm->client.vmm.vmm in nouveau_bo_alloc() fixes this
cleanly without needing uvmm initialized at BO allocation time.

2. Skipping nvif_vmm_ctor() makes DRM_NOUVEAU_VM_INIT succeed even on
pre-NV50 GPUs and nouveau.noaccel=3D1 (where userspace relies on
VM_INIT failing to detect !has_vm_bind), and defers hardware VA-limit
validation (e.g. 40-bit vs 47-bit on Fermi/Kepler/Maxwell) until
later CHANNEL_ALLOC/VM_BIND. Checking drm->client.vmm's oclass/limit
and !drm->channel here preserves the old uAPI contract without waking =
the
GPU.

> uvmm->vmm.cli =3D cli;
> - cli->uvmm.ptr =3D uvmm;
> + /* pairs with acquire in nouveau_cli_uvmm */
> + smp_store_release(&cli->uvmm.ptr, uvmm);
> mutex_unlock(&cli->mutex);
>=20
> return 0;
>=20
> -out_gpuvm_fini:
> - drm_gpuvm_put(&uvmm->base);
> out_unlock:
> mutex_unlock(&cli->mutex);
> return ret;
> diff --git a/drivers/gpu/drm/nouveau/nouveau_uvmm.h =
b/drivers/gpu/drm/nouveau/nouveau_uvmm.h
> index 51925711ae90..9b183813f51d 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_uvmm.h
> +++ b/drivers/gpu/drm/nouveau/nouveau_uvmm.h
> @@ -12,6 +12,9 @@ struct nouveau_uvmm {
> struct nouveau_vmm vmm;
> struct maple_tree region_mt;
> struct mutex mutex;
> + bool vmm_init_done;
> + u64 kernel_managed_addr;
> + u64 kernel_managed_size;
> };
>=20
> struct nouveau_uvma_region {
> @@ -41,6 +44,13 @@ struct nouveau_uvma {
>=20
> #define to_uvmm(x) uvmm_from_gpuvm((x)->va.vm)
>=20
> +static inline struct nvif_vmm *
> +uvmm_nvif_vmm(struct nouveau_uvmm *uvmm)
> +{
> + WARN_ON(!uvmm->vmm_init_done);
> + return &uvmm->vmm.vmm;
> +}
> +
> struct nouveau_uvmm_bind_job {
> struct nouveau_job base;
>=20
>=20
> --=20
> 2.56.1
>=20
>=20
>=20

