Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81D8606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gK9v+r+T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1943D113519;
	Fri, 11 Dec 2026 16:14:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B24F8113519
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:14:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F0F9D601C3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:14:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 966C01F01563;
 Fri, 11 Dec 2026 16:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797005687;
 bh=N21HafqLadkexP/zRU9129HV1a42SPc71P44XsptlfE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gK9v+r+TcmYBlIc6MIKxKDJcjMkV3duWj22akVT5iowz4upeq36mAgtSskIY3J8vn
 13Nfh5b+BaJCtoebFsyZ6mTOhbjWQwdf3Qx+H6fM6ovKn4wJeVzDucZ7dTVvshtcDg
 CpzyORS13T2sdz8GubaTWSu8eSKQhFtBgCQHhRfSc458uqUI3Q+7HBIHA9bx/c5nDR
 WtML5iK8AFohvXC5yzKrP2Ut4HyIruJcl3yJUcr89/aLr7EaSgExPCDkl+mlnXCEjt
 +3CRy8dXYukK++17PG/KIncfa1h0/X0zBK4rDfuH3ysB3XC6mIfjjKCq72K3sRjr8r
 3kogeWF9vD3bQ==
Message-ID: <sashiko-outbox-263931@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 03/30] drm/atomic_sro: Add atomic state readout
 infrastructure
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-3-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-3-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 16:14:47 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm: missing trailing newlines in drm_dbg_atomic() calls
--

commit 4d65a3442ee22ada842cada21acff0b50e0231f7
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic_sro: Add atomic state readout infrastructure

This commit introduces the atomic state readout and installation hooks
across the KMS object vtables and wires drm_atomic_sro_can_readout() into
drm_atomic_sro_device_can_readout().

> diff --git a/drivers/gpu/drm/drm_atomic_state_readout.c b/drivers/gpu/drm=
/drm_atomic_state_readout.c
> index dab47fef6672e..a9c4e383397a6 100644
> --- a/drivers/gpu/drm/drm_atomic_state_readout.c
> +++ b/drivers/gpu/drm/drm_atomic_state_readout.c

[ ... ]

> @@ -21,6 +23,63 @@ module_param_named_unsafe(atomic_readout, drm_atomic_s=
ro_status, uint, 0400);
>  MODULE_PARM_DESC(atomic_readout,
>  		 "Enable Hardware State Readout (0 =3D disabled, 1 =3D enabled, 2 =3D =
ignore missing compares, 3 =3D ignore missing readouts and compares, defaul=
t =3D 1)");
> =20
> +static bool drm_atomic_sro_can_readout(struct drm_device *dev)
> +{

[ ... ]

> +	drm_for_each_privobj(privobj, dev) {
> +		if (!privobj->funcs->atomic_sro_readout_state) {
> +			drm_dbg_atomic(dev,
> +				       "Private object %s missing readout callback",
> +				       privobj->name);
> +			return false;
> +		}
> +	}
> +
> +	drm_for_each_plane(plane, dev) {
> +		if (!plane->funcs->atomic_sro_readout_state) {
> +			drm_dbg_atomic(dev, "Plane %s missing readout callback",
> +				       plane->name);
> +			return false;
> +		}
> +	}
> +
> +	drm_for_each_crtc(crtc, dev) {
> +		if (!crtc->funcs->atomic_sro_readout_state) {
> +			drm_dbg_atomic(dev, "CRTC %s missing readout callback",
> +				       crtc->name);
> +			return false;
> +		}
> +	}
> +
> +	drm_connector_list_iter_begin(dev, &conn_iter);
> +	drm_for_each_connector_iter(connector, &conn_iter) {
> +		if (!connector->funcs->atomic_sro_readout_state) {
> +			drm_dbg_atomic(dev, "Connector %s missing readout callback",
> +				       connector->name);
> +			drm_connector_list_iter_end(&conn_iter);
> +			return false;
> +		}
> +	}

[Severity: Low]
Should these four drm_dbg_atomic() format strings end with a trailing
newline?  __drm_dev_vprintk() forwards the format string without appending
one, so subsequent continuation messages in dmesg can be concatenated onto
these lines.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D3
