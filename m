Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501BD606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 03:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6ZTYKYF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 94FBA10E096;
	Mon,  7 Dec 2026 03:44:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E179C10E096
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 03:44:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7F9BA40864;
 Mon,  7 Dec 2026 03:44:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FEE01F0093B;
 Mon,  7 Dec 2026 03:44:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796615052;
 bh=p4+bA/U9lCASEVTl30i6RBD8RuxVhhsr/0RkIU9uEDE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=L6ZTYKYF5F2oaGGoCXJZEho27Wy0egP4tw9ug7hFZ05xsZVCPGUtYKWkwwhdImJCI
 4gTdIvoCalOQOXUJbOIszZIC0XD+R3f0pAoA9OrlBiWCGLUBil0kx29V1oFLsLiu3B
 0twPZ/RV/9ZO63J1m/L0E59970F5ryCqLo6TSDmdT13YWjCbL4kaarC3Alrpm/3NCr
 S69+3+z72nOiAksxMo6wBsdT1wo8aI0l7fdFy4vch2pr1dTscHyNeaTMvcRJ9eZZtY
 /TkLZPoD9ITNRWR4hUMzd7T+GmdwuqBHXvg5fmG0CCPGN40Spk+U1DHoPBFcc1O6CU
 MXipwJejhBnFw==
Message-ID: <sashiko-outbox-253231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/8] nouveau/gsp: make libos init per-gsp version.
To: "Dave Airlie" <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207-nouveau-cleanups-v1-2-8f214108993f@redhat.com>
References: <20261207-nouveau-cleanups-v1-0-8f214108993f@redhat.com>
 <20261207-nouveau-cleanups-v1-2-8f214108993f@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 03:44:11 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nouveau/gsp: stale create_pte_array() name in kernel-doc comment
--

commit 77931da534f7f6e3a9fb91af066764d1cbabab84
Author: Dave Airlie <airlied@redhat.com>

nouveau/gsp: make libos init per-gsp version.

This commit adds a libos_init callback to struct nvkm_rm_api_gsp and wires =
up
an initial r570 implementation alongside r535, exporting shared r535 helpers
for use by r570.

> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c b/driv=
ers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c
> index 56f8e25dcaa5b..2986011063e2a 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/gsp.c

[ ... ]

>  /**
>   * create_pte_array() - creates a PTE array of a physically contiguous b=
uffer
>   * @ptes: pointer to the array
> @@ -1463,7 +1452,8 @@ r535_gsp_libos_id8(const char *name)
>   *
>   * See memdescGetPhysAddrsForGpu()
>   */
> -static void create_pte_array(u64 *ptes, dma_addr_t addr, size_t size)
> +void
> +r535_gsp_create_pte_array(u64 *ptes, dma_addr_t addr, size_t size)

[Severity: Low]
Should the kernel-doc comment above be updated from create_pte_array() to
r535_gsp_create_pte_array()?  With the old name left in place, W=3D1
scripts/kernel-doc checks warn on the mismatched prototype (and fail the
build under CONFIG_WERROR).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nouveau-cl=
eanups-v1-0-8f214108993f@redhat.com?part=3D2
