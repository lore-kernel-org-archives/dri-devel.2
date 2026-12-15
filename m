Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D21606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 16:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoL3daKq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A00AF1120D6;
	Tue, 15 Dec 2026 16:54:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5387B10E8F5;
 Tue, 15 Dec 2026 16:54:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7B5D661F66;
 Tue, 15 Dec 2026 16:54:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AD821F01564;
 Tue, 15 Dec 2026 16:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797353658;
 bh=uvBHz4Scpa7NJ9gqYCfZP6SaqJ4WJiXNULPDy7sQc58=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=aoL3daKqvWkBr8qh0R38J/LYUdbWaCO6h/TKvsr4figak4xMH1WATJ3qlkfXHr2og
 o1GhqlwPxr+SA7qZQopKNoolgVGLIWyw0OEzWye+L22O/IjasgRJalJz336IKiiNm3
 2Kp+RZyRw/z14+pycC9O15WdKjGIRmZ4cUiL6SfOP5wR58WJEyL2F6vvTOLIJoKDc0
 aq6QxvqYwFCVHxf2hifBmrcaDlYg3dVXYYI4AIn0mCr/JH/IE7nIkTdXBVlLoOHAWU
 7/zeGoRLnZuivTCnsh/AjOxuZ4NZuGD/JSMglEF2MDgR6Y3sQfOaxd66fQtb1PRAkM
 IFEMRujBSZExQ==
Date: Tue, 15 Dec 2026 17:54:15 +0100
From: Maxime Ripard <mripard@kernel.org>
To: andre@nadox.se
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
Message-ID: <ayFwANyYfKsZjL6X@houat>
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
 protocol="application/pgp-signature"; boundary="t2ojvzvr4xnb34lc"
Content-Disposition: inline
In-Reply-To: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--t2ojvzvr4xnb34lc
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
MIME-Version: 1.0

On Tue, Dec 15, 2026 at 12:09:50PM +0100, Andr=E9 Jerleke via B4 Relay wrot=
e:
> From: Andr=E9 Jerleke <andre@nadox.se>
>=20
> If "max bpc" changes, connectors_changed gets set, and that always
> causes a full modeset. i915 and amdgpu compare the old and the new state
> and skip modesets that aren't needed, but they only clear mode_changed,
> so it doesn't help in this case.

Then it might be what we need to fix.

> KWin changes "max bpc" from 12 to 10 when it starts. The internal panel
> of my ThinkPad X1 Carbon Gen 6 (i915) only supports 8 bits per color, so
> the output stays the same. Still, the panel turns off for about a
> second, right before the login screen shows up.
>=20
> Set mode_changed instead, like drm_atomic_helper_connector_hdmi_check()
> already does if the output bpc changes.

That's not the same thing though. max_bpc is the upper limit userspace
sets. output_bpc is the actual value used.

As far as I'm concerned, the connector did change but the mode didn't
necessarily. So it's not really where it should be fixed imo, if it even
needs to be fixed.

Maxime

--t2ojvzvr4xnb34lc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCayFwsgAKCRAnX84Zoj2+
dv7pAYDLBuYIRiSIuZfpNtNvJdS44SpUu2QyXD4WgEBYYhReVJy6EgGUD9gtcU/1
LtKn1/8BgItVh7aASx8UPaPRMN/d+AQIgKqLZDhAUxtWp0CDxzBp//fk8aFHLI4B
5zsQAQsUmQ==
=+16X
-----END PGP SIGNATURE-----

--t2ojvzvr4xnb34lc--
