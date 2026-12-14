Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FD2606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjAKAIFu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90F7710F903;
	Mon, 14 Dec 2026 17:40:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2BB1210F903
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 17:39:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3F72860D6E;
 Mon, 14 Dec 2026 17:39:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D75FF1F00936;
 Mon, 14 Dec 2026 17:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797269996;
 bh=Hf6mxk0qQ9MSv4v2V9AVi2DJA9JQgRqgLEq8KH6alAM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZjAKAIFuqlf3+0yUkKkqDhRYCUB2pTT5OWWoc3DOMhgAAagsNivygsZXGUY0zNdj5
 8mHfBl7qTkKDNoOS8PvbJUNEcc9Rww9qQTOq0Z+6KfCOhPjQDsz4qIoPx7zFHYbSk3
 ZkS/oIbrw1gwr1uChrS+8ijeL87k7yyFcNRbuvYeTr6qmdV3sgjBAt363xWzElWZrg
 1N87hv30hRqg7dOXGgdu9b8IJsK7BpJ/JS6m9i18CrZiABHuhMFzSKXj/bP/xeU8wl
 rgNFYqgYkQmw3+qOuvFouip6ZEFloH8ONUuDRxHi0nuxmibFmCjb6i2JaFkshoqNFl
 sacag1ER1bqMw==
Message-ID: <sashiko-outbox-269180@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/2] drm/nouveau/gr: Unwind partial firmware loads
 before retrying
To: jedace07 <jedacev07@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <179726111635.85809.13003716510702649061@gmail.com>
References: <179726111635.85809.18138761194638772466@gmail.com>
 <179726111635.85809.13003716510702649061@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 17:39:55 +0000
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] drm/nouveau: nvkm_acr_lsfw_remove() signature inconsistent with
  sibling APIs
- [Low] drm/nouveau: missing Fixes trailers for pre-existing bugs fixed
  by commit
- [Low] drm/nouveau: nvkm_acr_lsfw_remove() breaks NvAcrWprCompare
  ordering
--

commit 2bd189f5f49ae67cd25055a3b244cbc3b7758d8a
Author: jedace07 <jedacev07@gmail.com>

> drm/nouveau/gr: Unwind partial firmware loads before retrying
>
> Before gm200_gr_load() can try a second firmware set, it needs to
> undo any work from the first attempt. If GPCCS is missing after
> FECS loads, ACR rejects the second FECS registration with -EEXIST.
> A missing initialization table can leave both Falcons registered
> and earlier tables allocated.
>
> Remove each successful registration on the way out and release the
> tables loaded by the failed attempt. Propagate conversion errors so
> a rejected method table also triggers cleanup. Set gr->firmware only
> after the whole set loads.
>
> A host test with two firmware sets and a stubbed ACR registry
> reproduced the duplicate when the first set lacked a GPCCS
> bootloader. With this change, removing any one of the twelve files
> from the first set lets the second set load.
>
> OpenAI Codex identified the retry issue while adding GV100 firmware
> selection and generated the patch, test harness and commit message.
>
> Signed-off-by: jedace07 <jedacev07@gmail.com>

[Severity: Low]
This fixes two pre-existing bugs (missing unwind in gm200_gr_load() and
discarding the load() return value in gk20a_gr_load_net()).  Should it
include:

  Fixes: ef16dc278ec2 ("drm/nouveau/gr/gf100-: select implementation based =
on available FW")
  Fixes: de8be616b6ea ("drm/nouveau/gr/gk20a,gm20b,gp10b: split out netlist=
 parsing from fw loading")

> diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h b/drivers/=
gpu/drm/nouveau/include/nvkm/subdev/acr.h
> index 73d2a6ae9ab22..5f06b3e599e04 100644
> --- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h
> +++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h
> @@ -141,6 +141,8 @@ nvkm_acr_lsfw_load_sig_image_desc_v2(struct nvkm_subd=
ev *, struct nvkm_falcon *,
>  				     enum nvkm_acr_lsf_id, const char *path,
>  				     int ver, const struct nvkm_acr_lsf_func *);
> =20
> +void nvkm_acr_lsfw_remove(struct nvkm_acr *acr, enum nvkm_acr_lsf_id id);
> +
>  int
>  nvkm_acr_lsfw_load_bl_inst_data_sig(struct nvkm_subdev *, struct nvkm_fa=
lcon *,
>  				    enum nvkm_acr_lsf_id, const char *path,

[Severity: Low]
Should nvkm_acr_lsfw_remove() take struct nvkm_subdev * instead of
struct nvkm_acr *?  Every other public nvkm_acr_lsfw_* helper takes
struct nvkm_subdev * and resolves subdev->device->acr internally, so
gm200_gr_load() would not need to reach into subdev->device->acr.

Unlike nvkm_acr_lsfw_add(), nvkm_acr_lsfw_remove() also passes acr
straight to nvkm_acr_lsfw_get() without checking for !acr.  Grouping the
prototype outside the nvkm_acr_lsfw_load_* block would also keep acr.h
consistent.

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/lsfw.c b/drivers/gpu=
/drm/nouveau/nvkm/subdev/acr/lsfw.c
> index acb5e1dd4744c..2008b3de2e24f 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/lsfw.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/lsfw.c
> @@ -55,6 +55,15 @@ nvkm_acr_lsfw_get(struct nvkm_acr *acr, enum nvkm_acr_=
lsf_id id)
>  	return NULL;
>  }
> =20
> +void
> +nvkm_acr_lsfw_remove(struct nvkm_acr *acr, enum nvkm_acr_lsf_id id)
> +{
> +	struct nvkm_acr_lsfw *lsfw =3D nvkm_acr_lsfw_get(acr, id);
> +
> +	if (lsfw)
> +		nvkm_acr_lsfw_del(lsfw);
> +}
> +
>  struct nvkm_acr_lsfw *
>  nvkm_acr_lsfw_add(const struct nvkm_acr_lsf_func *func, struct nvkm_acr =
*acr,
>  		 struct nvkm_falcon *falcon, enum nvkm_acr_lsf_id id)

[Severity: Low]
Does unconditionally calling nvkm_acr_lsfw_del() break NvAcrWprCompare=3D1
ordering across a firmware retry?

When NvAcrWpr >=3D 0, nvkm_acr_ctor_wpr() pre-populates acr->lsfw with
placeholder entries in WPR order so nvkm_acr_lsfw_add() can reuse them
in place for binary comparison.  Unlinking and freeing the node here
causes the retry to append FECS and GPCCS to the tail of acr->lsfw,
triggering spurious WPR diff mismatches.

When acr->wpr_fw is set, releasing the loaded image/signature data and
resetting the entry in place would preserve the list order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179726111635.85809.=
18138761194638772466@gmail.com?part=3D1
