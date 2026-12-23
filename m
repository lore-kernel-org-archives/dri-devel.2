Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C481F606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1leZw+5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 326D989EFF;
	Wed, 23 Dec 2026 12:13:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0269410E41A
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:13:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0739B61952;
 Wed, 23 Dec 2026 12:13:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 779A41F000D9;
 Wed, 23 Dec 2026 12:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798028010;
 bh=QlJGC09nVf9UcqmWH7LJcUsMwwuhpPEBS4hm3AyeyDk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=l1leZw+5mqEa0xEjZoGa7cAjynxRvCBUcfMmxU2SYTYj56fDzim7HL6U3oGxsvwBQ
 CJKPS0X0g/f4Wh1PWi3WxmVpWOH7C9nc/ndgO7EqhXpXIddNvG3QTv2U/NIoJFyimv
 lntwno5qQukbZa2U/hrdAjLIFqPwRZOp48I0wukEjlw8AOyX0GngBXaD9szWQDzfQ3
 /oCiIKYHOSn/yfJny6GCOw+JuzqCaLnh4V4YYaa6vNf8+SVRl6RFR1WWK2kTpJO4y2
 faG/p77WYcQeBXKdshSLViBRTLLWWsIvA1551pjd/8sq6RfJxqelPfljhKcFLX5dUl
 lP2Y24fBtPW/Q==
Message-ID: <sashiko-outbox-286066@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 01/13] drm: renesas: rz-du: Count all registered
 encoders for the possible clones
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <9f80389217d5b644a27fe27a11190220c06e4d9d.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <9f80389217d5b644a27fe27a11190220c06e4d9d.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:13:30 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/renesas: rz-du: possible_clones masks missing
  failed-encoder cleanup
--

commit 00686d0a266ddfb2587a1829750801e93ca182a4
Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

drm: renesas: rz-du: Count all registered encoders for the possible clones

This commit changes rzg2l_du_modeset_init() to compute the possible_clones
mask from dev->mode_config.num_encoder rather than the encoder count
returned by rzg2l_du_encoders_init().

> diff --git a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c b/drivers/gpu/d=
rm/renesas/rz-du/rzg2l_du_kms.c
> index 07171f2f3052f..7d2a8b2cd739e 100644
> --- a/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> +++ b/drivers/gpu/drm/renesas/rz-du/rzg2l_du_kms.c
> @@ -455,7 +455,7 @@ int rzg2l_du_modeset_init(struct rzg2l_du_device *rcd=
u)
>  		return -EINVAL;
>  	}
> =20
> -	num_encoders =3D ret;
> +	num_encoders =3D dev->mode_config.num_encoder;
> =20
>  	/*
>  	 * Set the possible CRTCs and possible clones. There's always at least

[Severity: Medium]
Does using dev->mode_config.num_encoder mask missing cleanup of failed
encoders in rzg2l_du_encoder_init()?

When drm_bridge_attach() or drm_bridge_connector_init() fails with a
non-EPROBE_DEFER error, rzg2l_du_encoders_init() skips the output while
the encoder allocated by drmm_encoder_alloc() stays on
dev->mode_config.encoder_list.

Widening possible_clones silences drm_mode_config_validate(), but leaves
that orphaned connector-less encoder exposed to userspace and advertised
as cloneable with working encoders.  If drm_bridge_connector_init() was
what failed, the attached bridge chain also stays pinned until release.

Because drmm_encoder_alloc_release() warns if drm_encoder_cleanup() has
already run, would it be better to use an unwindable registration in
rzg2l_du_encoder_init() and call drm_encoder_cleanup() on error instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798024270.gi=
t.tommaso.merciai.xr@bp.renesas.com?part=3D1
