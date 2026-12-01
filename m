Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662F7606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwYUOpFJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA27C10F6C3;
	Tue,  1 Dec 2026 09:21:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C7AE10F6C1
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 09:21:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D36A760EE8;
 Tue,  1 Dec 2026 09:20:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D79CD1F00893;
 Tue,  1 Dec 2026 09:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796116859;
 bh=SXyc+BNzzAoS/0ZrckRZlMtg1Jabj5uXc7Pgl4QyWSk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=lwYUOpFJaerQhw9ls3zVcr8G/ct9p5t0qqDS7nXJ2xhhgrikFoJ3I47Fvbe40xVqJ
 mCBnenHEb570syPkA2WyzMrpWUVJBsJAkaqvuZLOaF4SLY7qZEGqW5y7/Drj0g56Kp
 EIgporHe+YR77RL5tEbaIpTM3rudkEsqOAFwHASSY/xkkCwIa6tJmhKTLY5HVB9xwT
 wJBkOwX1aHPVhJGISZQAoG6r0McpIvLC5G4ANT5EsLgWGiCHAMt5b5t9GPa0fLIE/e
 /mVQGtSc7+QFNx+fSpNpmcqxSZGs81k+4v0DB7nNSEm7XYojZRwGGXZNIdDSP7k7on
 kCmslpOVzsuYg==
Date: Tue, 1 Dec 2026 10:20:55 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Melissa Wen <melissa.srw@gmail.com>, Daniel Stone <daniels@collabora.com>, 
 Harry Wentland <harry.wentland@amd.com>, Jocelyn Falempe <jfalempe@redhat.com>,
 Jonas =?utf-8?B?w4VkYWhs?= <jadahl@redhat.com>,
 Michel =?utf-8?Q?D=C3=A4nzer?= <mdaenzer@redhat.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>,
 Sebastian Wick <sebastian.wick@redhat.com>, 
 Simon Ser <contact@emersion.fr>, Victoria Brekenfeld <victoria@system76.com>, 
 Xaver Hugl <xaver.hugl@kde.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 2/9] drm/atomic: Add
 drm_atomic_implements_create_state() helper
Message-ID: <aw6Q_1SF3g-4RUW7@houat>
References: <20261120-drm-reset-state-flag-v12-0-42d63d7417fc@kernel.org>
 <20261120-drm-reset-state-flag-v12-2-42d63d7417fc@kernel.org>
 <557272d8-5e3d-4fef-b9f6-51ee54307841@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
 protocol="application/pgp-signature"; boundary="gfrwvjjsnzz3fywc"
Content-Disposition: inline
In-Reply-To: <557272d8-5e3d-4fef-b9f6-51ee54307841@suse.de>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--gfrwvjjsnzz3fywc
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v12 2/9] drm/atomic: Add
 drm_atomic_implements_create_state() helper
MIME-Version: 1.0

Hi Thomas,

Thanks for reviewing this

On Tue, Dec 01, 2026 at 09:54:25AM +0100, Thomas Zimmermann wrote:
> Am 20.11.26 um 14:10 schrieb Maxime Ripard:
> > The atomic reset path will need to create pristine default states from
> > scratch for every plane, CRTC, and connector. This requires all of them
> > to implement the atomic_create_state hook.
> >=20
> > Introduce a drm_atomic_implements_create_state() helper that iterates
> > over all planes, CRTCs, and connectors and returns whether they all
> > provide the hook. Color operations are excluded since they always use
> > drm_atomic_helper_colorop_create_state() directly.
> >=20
> > This will be used both as a precondition before filling a commit with
> > default states, and to report the device capability to userspace.
> >=20
> > Reviewed-by: Daniel Stone <daniels@collabora.com>
> > Signed-off-by: Maxime Ripard <mripard@kernel.org>
>=20
> Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
>=20
> But I have a question below.
>=20
> > ---
> >   drivers/gpu/drm/drm_atomic.c | 49 +++++++++++++++++++++++++++++++++++=
+++++++++
> >   include/drm/drm_atomic.h     |  2 ++
> >   2 files changed, 51 insertions(+)
> >=20
> > diff --git a/drivers/gpu/drm/drm_atomic.c b/drivers/gpu/drm/drm_atomic.c
> > index 81591173265d..7a77051096c9 100644
> > --- a/drivers/gpu/drm/drm_atomic.c
> > +++ b/drivers/gpu/drm/drm_atomic.c
> > @@ -1598,10 +1598,59 @@ drm_atomic_get_new_bridge_state(const struct dr=
m_atomic_commit *state,
> >   	return drm_priv_to_bridge_state(obj_state);
> >   }
> >   EXPORT_SYMBOL(drm_atomic_get_new_bridge_state);
> > +/**
> > + * drm_atomic_implements_create_state - check if a device supports cre=
ating pristine states
> > + * @dev: DRM device
> > + *
> > + * Check whether every plane, CRTC, and connector in @dev implements t=
he
> > + * &drm_plane_funcs.atomic_create_state, &drm_crtc_funcs.atomic_create=
_state,
> > + * and &drm_connector_funcs.atomic_create_state hooks respectively. Th=
ese hooks
> > + * are required to create default states from scratch rather than dupl=
icating
> > + * the current state.
> > + *
> > + * Color operations are not checked because they always use
> > + * drm_atomic_helper_colorop_create_state() and do not have a per-driv=
er hook.
> > + *
> > + * Returns:
> > + * True if all objects implement atomic_create_state, false otherwise.
> > + */
> > +bool drm_atomic_implements_create_state(struct drm_device *dev)
> > +{
> > +	struct drm_connector_list_iter conn_iter;
> > +	struct drm_connector *connector;
> > +	struct drm_plane *plane;
> > +	struct drm_crtc *crtc;
> > +
> > +	/*
> > +	 * colorops don't have an atomic_create_state hook but
> > +	 * drm_atomic_helper_colorop_create_state()
> > +	 */
> > +
> > +	drm_for_each_plane(plane, dev)
> > +		if (!plane->funcs->atomic_create_state)
> > +			return false;
> > +
> > +	drm_for_each_crtc(crtc, dev)
> > +		if (!crtc->funcs->atomic_create_state)
> > +			return false;
> > +
> > +	drm_connector_list_iter_begin(dev, &conn_iter);
> > +	drm_for_each_connector_iter(connector, &conn_iter) {
> > +		if (!connector->funcs->atomic_create_state) {
> > +			drm_connector_list_iter_end(&conn_iter);
> > +			return false;
> > +		}
> > +	}
> > +	drm_connector_list_iter_end(&conn_iter);
> > +
> > +	return true;
> > +}
> > +EXPORT_SYMBOL(drm_atomic_implements_create_state);
>=20
> After all the work you've done to convert driver, is this helper really
> necessary?=A0 I'd think that almost all drivers now use create_state.=A0 =
Then
> ATOMIC_RESET would only test for atomic modesetting being supported.

i915 doesn't use create_state yet (see [1]), and we might have other
drivers I missed in the same situation. We'll still need it for some
time I think :/

Maxime

1: https://lore.kernel.org/r/20261124-drm-i915-conversion-state-readout-v1-=
0-b7132f72644d@kernel.org

--gfrwvjjsnzz3fywc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCaw6RYgAKCRAnX84Zoj2+
diDZAX9Uxz+K375/lBTTpmWH2YMeTloKI9CE0/zkz1lpiv/1DmREae5jMlauw/p4
y+Uxso4BfjF/A/l3pCaxyqXAex87h16DCDwkkvKZRXDXJcZ85HBN/L2YCc02F3aa
4tsng8B4ig==
=6wHs
-----END PGP SIGNATURE-----

--gfrwvjjsnzz3fywc--
