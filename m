Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FF7606A33D
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EuwvGSIg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB47010F9EC;
	Tue,  1 Dec 2026 15:19:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBFDC10F9EC
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 15:19:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EFDBD60054;
 Tue,  1 Dec 2026 15:19:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CD611F000C1;
 Tue,  1 Dec 2026 15:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796138392;
 bh=F1bvk5d5aHU5UcjEjuMeVq+cIed2GCl6ulVZtbaYHyA=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=EuwvGSIgaqwgP67OqRYtreq1PBKiZXWVl44GbNnFlerD8xH6TlXCTXp5Ru+8QknOi
 a7qpPy47Vph7Er1tXmX05z2CLAcrpbFQNIANxtrNJSmPkrx3Si50HFDSuwRZdRnb/h
 cnkAt6YTuGqVC/+oA7Wn4DWLdOU5IbK2yYYMIX9k32D6v13yWOrtMmeibNndRg2aWr
 en7GA2AmO9/IW9fwyYgKpheR1WOsvC+3cd4jfJsk5f8nUWJmTWsq5XioDA2cmZ4uSi
 2euam1q3pwVssbkzQ4EcYfEfZgJ3Ld1E947z0EsvGc1TP/hq6W5pim+idvi6/oEn29
 J1TezNbb/dbkA==
Date: Tue, 1 Dec 2026 16:19:49 +0100
From: Maxime Ripard <mripard@kernel.org>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, Inki Dae <inki.dae@samsung.com>, 
 Jagan Teki <jagan@amarulasolutions.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>,
 Douglas Anderson <dianders@chromium.org>, 
 Marek Vasut <marex@denx.de>, Stefan Agner <stefan@agner.ch>,
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>,
 Javier Martinez Canillas <javierm@redhat.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Hui Pu <Hui.Pu@gehealthcare.com>, Ian Ray <ian.ray@gehealthcare.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 27/32] drm/atomic: add drm_atomic_shutdown_encoder()
Message-ID: <aw7kBGM8u2XJX_qg@houat>
References: <20261125-drm-bridge-hotplug-v4-0-822722850492@bootlin.com>
 <20261125-drm-bridge-hotplug-v4-27-822722850492@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha384;
 protocol="application/pgp-signature"; boundary="6hr3j24bno7jixcw"
Content-Disposition: inline
In-Reply-To: <20261125-drm-bridge-hotplug-v4-27-822722850492@bootlin.com>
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


--6hr3j24bno7jixcw
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 27/32] drm/atomic: add drm_atomic_shutdown_encoder()
MIME-Version: 1.0

On Wed, Nov 25, 2026 at 06:50:40PM +0100, Luca Ceresoli wrote:
> To support bridge hotplug we need to stop the components of a card that a=
re
> affected by the removal of a bridge: the connector, the encoder and
> possibly the CRTC (unless it is still in use after the removal due to
> cloning).
>=20
> drm_atomic_helper_shutdown() does it, but it disables the entire card,
> including unrelated CRTCs for multi-CRTC cards. Moreover it is in the
> drm_kms_helper module, which makes it unaccessible from the core code whe=
re
> we need this.
>=20
> Add drm_atomic_shutdown_encoder() to drm_atomic code, doing what we need.
>=20
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
>=20
> ---
>=20
> New patch in v3
> ---
>  drivers/gpu/drm/drm_atomic.c | 145 +++++++++++++++++++++++++++++++++++++=
++++++
>  include/drm/drm_atomic.h     |   1 +
>  2 files changed, 146 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/drm_atomic.c b/drivers/gpu/drm/drm_atomic.c
> index 096f85419b36..536813562f6f 100644
> --- a/drivers/gpu/drm/drm_atomic.c
> +++ b/drivers/gpu/drm/drm_atomic.c
> @@ -2207,6 +2207,151 @@ int __drm_atomic_helper_set_config(struct drm_mod=
e_set *set,
>  }
>  EXPORT_SYMBOL(__drm_atomic_helper_set_config);
> =20
> +static int drm_atomic_disable_encoder(struct drm_device *drm,
> +				      struct drm_encoder *encoder,
> +				      struct drm_modeset_acquire_ctx *ctx)
> +{
> +	struct drm_connector_list_iter conn_iter;
> +	struct drm_connector *connector;
> +	struct drm_crtc *crtc =3D NULL;
> +	struct drm_atomic_commit *commit;
> +	struct drm_crtc_state *crtc_state;
> +	bool crtc_still_used =3D false;
> +	int ret;
> +
> +	drm_connector_list_iter_begin(drm, &conn_iter);
> +	drm_for_each_connector_iter(connector, &conn_iter) {
> +		if (!connector->state ||
> +		    connector->state->best_encoder !=3D encoder ||
> +		    !connector->state->crtc)
> +			continue;
> +
> +		crtc =3D connector->state->crtc;
> +		break;
> +	}
> +	drm_connector_list_iter_end(&conn_iter);

You should use drm_atomic_get_connector_for_encoder.

> +	if (!crtc)
> +		return 0;
> +
> +	commit =3D drm_atomic_commit_alloc(drm);
> +	if (!commit)
> +		return -ENOMEM;
> +
> +	commit->acquire_ctx =3D ctx;
> +
> +	crtc_state =3D drm_atomic_get_crtc_state(commit, crtc);
> +	if (IS_ERR(crtc_state)) {
> +		ret =3D PTR_ERR(crtc_state);
> +		goto free;
> +	}
> +
> +	drm_connector_list_iter_begin(drm, &conn_iter);
> +	drm_for_each_connector_iter(connector, &conn_iter) {
> +		struct drm_connector_state *conn_state;
> +
> +		if (!connector->state || connector->state->crtc !=3D crtc)
> +			continue;
> +
> +		if (connector->state->best_encoder !=3D encoder) {
> +			crtc_still_used =3D true;
> +			continue;
> +		}

To access connector->state, you need to hold
drm_mode_config.connection_mutex, how is it enforced here?

> +
> +		conn_state =3D drm_atomic_get_connector_state(commit, connector);
> +		if (IS_ERR(conn_state)) {
> +			ret =3D PTR_ERR(conn_state);
> +			drm_connector_list_iter_end(&conn_iter);
> +			goto free;
> +		}
> +	}
> +	drm_connector_list_iter_end(&conn_iter);
> +
> +	if (crtc_still_used) {
> +		struct drm_connector_state *conn_state;
> +		int i;
> +
> +		/* Some connector still uses @crtc, keep it and its planes enabled */
> +		for_each_new_connector_in_state(commit, connector, conn_state, i) {
> +			ret =3D drm_atomic_set_crtc_for_connector(conn_state, NULL);
> +			if (ret < 0)
> +				goto free;
> +		}
> +	} else {
> +		struct drm_connector_state *conn_state;
> +		struct drm_plane_state *plane_state;
> +		struct drm_plane *plane;
> +		int i;
> +
> +		crtc_state->active =3D false;

Same story here.

Maxime

--6hr3j24bno7jixcw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJUEABMJAB0WIQTkHFbLp4ejekA/qfgnX84Zoj2+dgUCaw7ljgAKCRAnX84Zoj2+
dpOUAYDtx+UADiKLRhhAhBDuivmhs9XWUm+nFaBineu5F5LyF41fL56K9kYu7/qU
FPsez1gBgJHPDxnDMw9Jm8P9sMd2+HirLsBwwTEy/i5LeJbkY4/5ECm39u3JJSg/
VKqyWhYPWQ==
=S3TG
-----END PGP SIGNATURE-----

--6hr3j24bno7jixcw--
