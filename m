Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCBD606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0d7OQJx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A702910E841;
	Tue, 15 Dec 2026 15:08:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3287C10E841;
 Tue, 15 Dec 2026 15:08:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 01D9344274;
 Tue, 15 Dec 2026 15:08:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3371F00936;
 Tue, 15 Dec 2026 15:08:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797347327;
 bh=dx6hCcBKnoY9yqGoFIRJZWGkxMhgo6uFS8QXucC64aM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Z0d7OQJx7dWE8/FVkU4M7KV3oVLkbFTYYa9nWpXIuHkIpFWaT+OZ6JsAwhnuKdgg+
 aHiFBbDIKXulB4IlctlM9NusRVGxDMLiYKN2xb3hvo5AVrfxZYIAl+AS48VNbtmmUI
 iSjXqnAhJHB6omkaTsreFlWW9QJZqA8X3CA5FSpka5GaP7oGA3FHRlxLHPjdszSUl8
 u3KuAmljJVPp9CXBpxXgF4xKdRYKe14TylPZ7mpKjLdjxaWtAgLgs7/XjkRC1kdHWr
 y/taaNGaUFV50jg9ZuyhUp9QES9+cU+eR7cHz01mmrPpqEjFTWPfEy+TCAs/0GjMsq
 sf+9sNNA6+dfQ==
Message-ID: <sashiko-outbox-270909@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 02/11] drm/colorop: Introduce 3x3 Matrix
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261215143558.3437547-3-chaitanya.kumar.borah@intel.com>
References: <20261215143558.3437547-1-chaitanya.kumar.borah@intel.com>
 <20261215143558.3437547-3-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:08:47 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/colorop: ignored state OOM in
  drm_plane_colorop_ctm_3x3_init()
- [Medium] drm/colorop: missing unwind on error in
  drm_plane_colorop_ctm_3x3_init()
- [Low] drm/colorop: duplicate init logic in
  drm_plane_colorop_ctm_3x3_init()
- [Low] drm/colorop: missing kernel-doc for
  drm_plane_colorop_ctm_3x3_init()
--

commit ba56a4d3ef7dd847f29866e836ae3f5f28184bb3
Author: N=C3=ADcolas F. R. A. Prado <nfraprado@collabora.com>

drm/colorop: Introduce 3x3 Matrix

This commit adds the DRM_COLOROP_CTM_3X3 colorop type and its
drm_plane_colorop_ctm_3x3_init() helper, using struct drm_color_ctm
for the DATA blob property.

> diff --git a/drivers/gpu/drm/drm_colorop.c b/drivers/gpu/drm/drm_colorop.c
> index 319557d1436f4..c0389465bc848 100644
> --- a/drivers/gpu/drm/drm_colorop.c
> +++ b/drivers/gpu/drm/drm_colorop.c

[ ... ]

> @@ -384,6 +385,26 @@ int drm_plane_colorop_ctm_3x4_init(struct drm_device=
 *dev, struct drm_colorop *c
>  }
>  EXPORT_SYMBOL(drm_plane_colorop_ctm_3x4_init);
> =20
> +int drm_plane_colorop_ctm_3x3_init(struct drm_device *dev, struct drm_co=
lorop *colorop,
> +				   struct drm_plane *plane, const struct drm_colorop_funcs *funcs,
> +				   uint32_t flags)

[Severity: Low]
Should drm_plane_colorop_ctm_3x3_init() have a kernel-doc comment?
Documentation/gpu/drm-kms.rst extracts exported functions from
drm_colorop.c via kernel-doc :export:, so without one this helper is
omitted from the Colorop Functions Reference.

> +{
> +	int ret;
> +
> +	ret =3D drm_plane_colorop_init(dev, colorop, plane, funcs, DRM_COLOROP_=
CTM_3X3, flags);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D drm_colorop_create_data_prop(dev, colorop);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can this error return leave colorop registered in
dev->mode_config.object_idr and linked in dev->mode_config.colorop_list?

drm_plane_colorop_init() has already called drm_mode_object_add() and
added colorop->head to colorop_list.  If drm_colorop_create_data_prop()
fails and the caller frees colorop, drm_mode_config_cleanup() hits a
use-after-free on colorop->funcs->destroy().

Even callers that invoke drm_colorop_cleanup() on error leave a dangling
pointer in object_idr, since drm_colorop_cleanup() does not call
drm_mode_object_unregister().

> +
> +	drm_colorop_reset(colorop);
> +
> +	return 0;

[Severity: Medium]
Can drm_plane_colorop_ctm_3x3_init() return 0 with a NULL colorop->state?

drm_colorop_reset() allocates colorop->state with kzalloc_obj() and
leaves it NULL on failure.  A later property read enters
drm_atomic_get_property() -> drm_atomic_colorop_get_property() and hits a
NULL pointer dereference on state.

Using drm_atomic_helper_colorop_create_state() and unwinding on error
would propagate the -ENOMEM instead.

> +}
> +EXPORT_SYMBOL(drm_plane_colorop_ctm_3x3_init);

[Severity: Low]
Could drm_plane_colorop_ctm_3x3_init() and
drm_plane_colorop_ctm_3x4_init() share a static helper taking enum
drm_colorop_type?  Their bodies are identical apart from the type, so
sharing a helper avoids duplicating the init and error-handling logic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215143558.3437=
547-1-chaitanya.kumar.borah@intel.com?part=3D2
