Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95ED606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3IG0mSX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57C7A113606;
	Fri, 18 Dec 2026 11:42:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19B81113606
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:42:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 48241605C3;
 Fri, 18 Dec 2026 11:42:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCB4F1F000DA;
 Fri, 18 Dec 2026 11:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797594159;
 bh=46Y3E4umyZL4f1az5URvEHM/PKiQDfJJVnNb+AwlEk0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=m3IG0mSXgZeQyhf8Y1I4e2YDFF++8Uli7mEwZnlvg8Z7psh1rqz0LzGPtcjDeQUxo
 9hIK/Nu1UqYBSyiL8+K20P8BjVkkAAzz8PSjnI4dcPAjNZMqKQs+E7JPWbNxaQ4mtI
 fWowgorM/yhJ3gjcT/sNXfFgDgaHZeewnu8WlCtluWuj4TQ1RWRgsa+60DsuYAn74W
 DT16cnfZe00Q9dN2jTnGCRMgAXGlrEmvtYAtNZEoQZ6MZFa2IFCe01p+T5g8ldY/nq
 YAi9h9igILoWVZmQl6iJeN6CrJ9V9mqrlqBUMY04L1Bbt6qsrBIiq54h21QhZxng/V
 AzgQcNhX11icQ==
Message-ID: <sashiko-outbox-277482@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 01/13] drm: renesas: rz-du: Count all registered
 encoders for the possible clones
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <ca0bdf17f0a92b10e1a1bf5dabeacfd630c7f56e.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
 <ca0bdf17f0a92b10e1a1bf5dabeacfd630c7f56e.1797591758.git.tommaso.merciai.xr@bp.renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:42:38 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

commit d0777090ef1b5cf5e16e9660011fdac7436a7b52
Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

drm: renesas: rz-du: Count all registered encoders for the possible clones

This patch changes rzg2l_du_modeset_init() to compute the encoder
possible_clones bitmask from dev->mode_config.num_encoder instead of the
return value of rzg2l_du_encoders_init().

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
Does using dev->mode_config.num_encoder here mask missing cleanup of failed
encoders in rzg2l_du_encoder_init()?

When drm_bridge_attach() or drm_bridge_connector_init() fails on one output,
drmm_encoder_alloc() leaves the encoder on encoder_list.  Widening
possible_clones silences drm_mode_config_validate(), but still exposes the
connector-less encoder to userspace and advertises it as cloneable.

If drm_bridge_connector_init() fails, the attached bridge chain also stays
pinned to that orphaned encoder until DRM device release.  Using
drm_encoder_init() and calling drm_encoder_cleanup() on the error path in
rzg2l_du_encoder_init() would remove the encoder and detach its bridges.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797591758.gi=
t.tommaso.merciai.xr@bp.renesas.com?part=3D1
