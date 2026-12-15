Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 081CC606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 06:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDm7VnaX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DA3110E7D6;
	Tue, 15 Dec 2026 06:25:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1AF6810E7D6
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:25:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 66BE461B22;
 Tue, 15 Dec 2026 06:25:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A4211F00936;
 Tue, 15 Dec 2026 06:25:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797315925;
 bh=3dddWOBMWbmww2wyKtgKlXHceBJ+IzK24/M+ApzeP2w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LDm7VnaXp5LkcdfXfZQbCK1C4aTdoF9QccJxBPTkgoSQj62cOJfUJ1CAGboYjlPgA
 f6zRjv51HeJ5Uj+UbFLmpr/xjRIsNUYYvbqvtkTN9T6EVyAmcqG7ErwEeFr19M5s81
 YX5/F9iZ7lUdrjVmD4sDLG4iHvW7Y+jHrD2LW16AyYBbga+EGVFxBkptEIwpPfGpNH
 YmIk1Yh/GjkqA+IbquJ8WWXwMsCdPSJzlgVL8OPgPamqaNKVtBvwj/N5ADdXds+8Yj
 +/YGbigmgTSVlkO7dFqHDgDw+cfrdXAQZv9vlJI0bNST3pp7wZxwiTlCQPbhmsQlLT
 dWbhuJTxEHXmw==
Message-ID: <sashiko-outbox-270050@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] drm/nouveau/fifo: add nvkm_fifo_engine_sclass_get()
To: "Dave Airlie" <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-nouveau-no-wake-v1-1-f498cc90a688@redhat.com>
References: <20261215-nouveau-no-wake-v1-0-f498cc90a688@redhat.com>
 <20261215-nouveau-no-wake-v1-1-f498cc90a688@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 06:25:24 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/nouveau/fifo: OOB read on nvkm_sec2 in
  nvkm_fifo_engine_sclass_get()
- [Low] drm/nouveau/fifo: nvkm_fifo_engine_sclass_get() omits oneinit
  precondition
--

commit c35cf0d7d671c49335e1f9867cc33e1ebc423cb5
Author: Dave Airlie <airlied@redhat.com>

drm/nouveau/fifo: add nvkm_fifo_engine_sclass_get()

This commit adds nvkm_fifo_engine_sclass_get() to enumerate all engine obje=
ct
classes across every FIFO runlist without requiring an active channel.

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c b/drivers/gp=
u/drm/nouveau/nvkm/engine/fifo/base.c
> index 9dd924694306d..63e2913117aea 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/fifo/base.c

[ ... ]

> +/* Enumerate the object classes that can be instantiated on a channel,
> + * across every runlist, without requiring a channel to exist.
> + *
> + * Everything walked here is static data (engine class tables are built
> + * during engine construction, including on RM from static info), so it
> + * is safe to call with the device runtime-suspended.
> + *
> + * The returned kmalloc()ed array (owned by the caller) may contain
> + * duplicates, eg. one entry per CE instance for the copy class.
> + */
> +int
> +nvkm_fifo_engine_sclass_get(struct nvkm_device *device, struct nvif_scla=
ss **psclass)
> +{

[ ... ]

> +	list_for_each_entry(runl, &fifo->runls, head) {

[Severity: Low]
Is fifo->runls guaranteed to be populated here?

nvkm_fifo_new_() leaves fifo->runls empty, and nvkm_device_init() skips
nvkm_fifo_oneinit() because nvkm_engine_ctor() initializes
subdev.use.refcount to 0.  fifo->runls and GSP-RM engine class tables are
populated lazily in nvkm_fifo_oneinit() (via r535_fifo_runl_ctor() ->
nvkm_rm_engine_new() on GSP-RM, and ga100_runl_new() reading PRI registers =
on
bare-metal Ampere+), which is why nvkm_fifo_info() calls
nvkm_subdev_oneinit() first.

Calling nvkm_fifo_engine_sclass_get() before FIFO oneinit has completed whi=
le
the GPU is awake will silently return 0 classes.  The comment and commit
message should document that precondition (or check
fifo->engine.subdev.oneinit) rather than stating the data is built during
engine construction.

[ ... ]

> +			} else {
> +				for (int index =3D 0; func->sclass[index].oclass; index++) {
> +					ret =3D nvkm_fifo_engine_sclass_add(&sclass, &count,
> +									  &func->sclass[index]);

[Severity: High]
Can this read past the end of nvkm_sec2 in .rodata?

struct nvkm_engine_func ends with a flexible array member sclass[].  Unlike
nvkm_nvdec and nvkm_nvenc, nvkm_sec2 (in nvkm/engine/sec2/base.c) omits both
.fifo.sclass and .sclass =3D { {} }, leaving its flexible array with zero
elements.  r535_sec2 (in nvkm/engine/sec2/r535.c) has the same omission.

On non-GSP Pascal, Volta, and Turing GPUs (GP102 through TU117),
gk104_fifo_runl_ctor() attaches NVKM_ENGINE_SEC2 onto fifo->runls.  When
nvkm_fifo_engine_sclass_get() walks that runlist, func->fifo.sclass is NULL
and func->sclass[0].oclass performs a global out-of-bounds read past
nvkm_sec2, triggering a KASAN crash or returning adjacent .rodata bytes as
bogus nvif_sclass entries.

Initializing .sclass =3D { {} } in nvkm_sec2 and r535_sec2 would provide the
terminating sentinel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-nouveau-no=
-wake-v1-0-f498cc90a688@redhat.com?part=3D1
