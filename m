Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42153606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpJ0GYvT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0D24112614;
	Wed, 16 Dec 2026 09:24:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 07F0E112619;
 Wed, 16 Dec 2026 09:23:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E56F043D99;
 Wed, 16 Dec 2026 09:23:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CF0F1F00936;
 Wed, 16 Dec 2026 09:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797413037;
 bh=S5jWd7VRZreDf2yvU4A8Z175nRcCVQDqkUGGObnQk2c=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=YpJ0GYvT9cvWw1rYLl73TQDJ8XGpNTbjebYyldbb37k8a9zjLVvA8/hQfrtTGEfE8
 NbCOfsrjP9ppxjpiD7IWA27ATiBVXyAaSkhvUPLhSP3L8RR9rcy4wSgnBUDnOahSpV
 DZDopxshc0+OQqrSt6TjGUJaeMoleHgVUDIUIgZ2okBP+Txwf4FfS+2PcXIrF4rT8I
 mIguQUyp9qjleaT8fKz9lebpHB9H9WWo6QUx2p500JSODa4ymPhlqqvtUfQXLOkyl4
 yhjaDU3vUNPQvA9RGS6Uev4Yu51LAT3Zt2ID8p0BwwQAoao9pVSvfQAIU2F5Pqwchk
 lWB9U0UiTnJhA==
Date: Wed, 16 Dec 2026 10:23:54 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Michel =?utf-8?Q?D=C3=A4nzer?= <michel.daenzer@mailbox.org>
Cc: andre@nadox.se, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
Message-ID: <ayJXwuBhgGSQHWFi@houat>
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat>
 <a9f7a0ba-b1b4-450f-8001-205a3259751f@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
 protocol="application/pgp-signature"; boundary="6gvjggili7tdw5mm"
Content-Disposition: inline
In-Reply-To: <a9f7a0ba-b1b4-450f-8001-205a3259751f@mailbox.org>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--6gvjggili7tdw5mm
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc"
 changes
MIME-Version: 1.0

On Wed, Dec 16, 2026 at 10:10:09AM +0100, Michel D=E4nzer wrote:
> On 12/15/26 17:54, Maxime Ripard wrote:
> > On Tue, Dec 15, 2026 at 12:09:50PM +0100, Andr=E9 Jerleke via B4 Relay =
wrote:
> >> From: Andr=E9 Jerleke <andre@nadox.se>
> >>
> >> If "max bpc" changes, connectors_changed gets set, and that always
> >> causes a full modeset. i915 and amdgpu compare the old and the new sta=
te
> >> and skip modesets that aren't needed, but they only clear mode_changed,
> >> so it doesn't help in this case.
> >=20
> > Then it might be what we need to fix.
> >=20
> >> KWin changes "max bpc" from 12 to 10 when it starts. The internal panel
> >> of my ThinkPad X1 Carbon Gen 6 (i915) only supports 8 bits per color, =
so
> >> the output stays the same. Still, the panel turns off for about a
> >> second, right before the login screen shows up.
> >>
> >> Set mode_changed instead, like drm_atomic_helper_connector_hdmi_check()
> >> already does if the output bpc changes.
> >=20
> > That's not the same thing though. max_bpc is the upper limit userspace
> > sets. output_bpc is the actual value used.
>=20
> If max_bpc is larger than the current output_bpc both before and after
> the commit, as in the scenario described in the patch, can the max_bpc
> value change itself actually affect anything?

Generally speaking, it would make sense to me, but the actual output_bpc
being picked by a driver is not tracked anywhere generic so we can't
check it at the framework level. We need to call into the drivers to
tell.

drm_atomic_helper_connector_hdmi_check() would somewhat solve it, but
it's only for HDMI, and fairly recent so we have a majority of drivers
that do not use it.

Maxime

--6gvjggili7tdw5mm
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCayJYqgAKCRAnX84Zoj2+
dq0pAYDlh7h2E3T5w9PU2O3RKvFnxkARzwuH4lW+s1/I+iTW7DumxfB+PhQnJDif
G9qW0OsBgJ0SFKwCd7/qk3s2UKbQ1o9RrzTIQ422+J0zFv1UcthJ/74im7NBLjW4
CUUkM2MCZw==
=Ufgc
-----END PGP SIGNATURE-----

--6gvjggili7tdw5mm--
