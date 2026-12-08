Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806B1606A681
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=MtoaoG30
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD1F310E06B;
	Tue,  8 Dec 2026 13:54:00 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C88A110E06B
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 13:53:54 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so35423225e9.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 05:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796738033; x=1797342833;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sxf9rnI3VN2HwuCRdvuUyeqcI3UCCHgMq4IX3rNC1JI=;
 b=MtoaoG30jkrpjCYnZ9vSqMOa6d0zjaQKxMY4FGLxXE82KGfDxfbnrfKWpAmrIA+pSY
 CisipXF5QYg30mNoErce4ZCOWOoyKwxEU6BosFrwdzabK3sA074yjOMPO+eKnTmDTZHr
 xUJJ4cRXXlSMOeAen48BzfSl/6C9QnZqmb4jIU3gu6PGUFP6EsDf83kNZYTgrOl9AdNo
 L+qRHt/ACg/+dr+QAV8HFvOEH0ddkIqhyZeG/FPyzHl9iX9aWQL7FiHtwKo981U/pHPA
 Y3EhFzfmJ/lTncknHO+Qac0rYIuDw7pTcqnaxs4/QDuGKmA28F0v0qaJOkOmvCmsz8kJ
 fXCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796738033; x=1797342833;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sxf9rnI3VN2HwuCRdvuUyeqcI3UCCHgMq4IX3rNC1JI=;
 b=YiZmGuS67jDhkPHsxesQwHz2gpZRVfKqsioGtJCZEEVLX/1+qe4ODsnYV3hL0iA/Uw
 MIBFwTNOA8FPZ8WibQXqqGgccmT/4vhWZ+dSQk/3FgjtJDQ7GlAzRzchh7vCoRgiM/d1
 ro7oQmoBKs5QbDfV8lAaTEI8+I/4R6QY3ip+Z2PmD/HNz1Lm+rAiSv1xThj5arhWoJAQ
 tFc7XumtcKLfwMOReEjfbJWXfhYqA3LYnyuTU6762E4P59vqv+P6UVdbyhQoFQMACLbJ
 WaMPmc8zmYJ6CG33yv7S/8U8Z8QThO40Weg2yTGbyAXhtT+nnRYSV+G9Ac6KOrokFKUQ
 p4Yw==
X-Forwarded-Encrypted: i=1;
 AL+hErHyW3h66aQEZAJJ69khETt6Thy7P3qYjWSzePVwx4kS+BJ+PuWX8ctW3Ekwzg83Nw4FVf03EdAyqyo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/uO8B48D3H7IAY8ubw0gM8htJCswXEoiIAG7t04Nb0tLyGDIiW
 Bm/COtYO3aEi7N4+ITP5o8sSQibXpnCTU7e2OCJfDHov3otCWmTkdjdV12x7L7HDotc=
X-Gm-Gg: AZFdTZexCXkzuP5O5rRb4Y0idhAfhmZ/BsvPIc/BtLwbYn+hiCkMGcIT2eHf72Mhh4L
 5B0q1d3HF589lbFWgx9PQFGo2NqcJJqzVEJ4SdbNw3OqNHPBU4FSTM2poepyQmxHoR4VBInrmP8
 XEO/4ocmetntS/Eag4QLVX2ldvngkYEo9r5M+9GoCClaCQ9YQqif/uhmxRVLeURYPKOyMaLKCrM
 KZiFa/ghWPsfabpVvrmEeI4fUpicv+w+9NhmAKiQI1A3L5/Ytz3yLF/umb259T+IMYzVyS2PzCF
 //f2s1+HX1S6wbR2/B1L5RICqyJFIdAx/hwoTCaTlVdarhhqemU0rDCWPwJ0mAMbzDB9OgxukO+
 CAG7sFV2/3J0EwP7FIK8gvzRpnSUAKX0LanhK5spTrn6bXZFQuRBgyDyqt7DZ8Z75pi4QYiXnaZ
 DI9+Ex5pUmIJhpSfkTQ7vlVjbouBYlfOknsFVR/+T56tVO4UWlyR6rWuaGxj7T4W5Jq/iKm2q90
 tspDOMphePEV73R8QxSsO4G3yWo4erQnM4vlJ5S+WMVnksVZeYEIrv8RtK8/Tp76TRp3qzOI7RZ
 el30x5WCnSLHhL5OEP+fvlRwBraKErpQnZTbE5ijZ7eUhgYKkljnk6kmKqOTlPAR9J4IftJ5wqA
 =
X-Received: by 2002:a05:600c:b99:b0:4bb:a602:6c8b with SMTP id
 5b1f17b1804b1-4bbeb8c93e4mr295295075e9.14.1796738033092; 
 Tue, 08 Dec 2026 05:53:53 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de.
 [5.146.85.79]) by smtp.gmail.com with UTF8SMTPSA id
 5b1f17b1804b1-4bc06ba19desm61754905e9.3.2026.12.08.05.53.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 05:53:52 -0800 (PST)
Date: Tue, 8 Dec 2026 14:53:51 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Maaz Mombasawala <maaz.mombasawala@broadcom.com>, 
 Zack Rusin <zack.rusin@broadcom.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Markus Schneider-Pargmann <msp@baylibre.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/vmwgfx: Don't use UTS_RELEASE directly
Message-ID: <axgLg4dDJ5zLSfl0@monoceros>
References: <20260504073422.1130008-2-u.kleine-koenig@baylibre.com>
 <de7acf2e-e07c-4a94-92c7-ae0c9311c8a5@broadcom.com>
 <al0N1wqMD-_z8Uf1@monoceros> <avQufBv3rTXt6Qvj@monoceros>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="yjm3rqmhoupwnkx7"
Content-Disposition: inline
In-Reply-To: <avQufBv3rTXt6Qvj@monoceros>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--yjm3rqmhoupwnkx7
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] drm/vmwgfx: Don't use UTS_RELEASE directly
MIME-Version: 1.0

On Wed, Nov 11, 2026 at 10:00:46AM +0100, Uwe Kleine-K=C3=B6nig (The Capabl=
e Hub) wrote:
> Hello Maaz,
>=20
> On Sun, Jul 19, 2026 at 07:49:26PM +0200, Uwe Kleine-K=C3=B6nig (The Capa=
ble Hub) wrote:
> > On Wed, Jun 10, 2026 at 03:04:07PM -0700, Maaz Mombasawala wrote:
> > > Reviewed-by: Maaz Mombasawala <maaz.mombasawala@broadcom.com>
> > >=20
> > > Sorry for missing this patch earlier. Unfortunately our maintainer Za=
ck
> > > is out for two weeks so we'll merge this patch at that time.
> >=20
> > You're saying I can expect this patch to land in next around end of
> > June?
>=20
> It seems I could not. This patch is still unapplied =F0=9F=A5=B2

Another four weeks went by for this trivial(?) patch without feedback
:-\

Does Zack still feel responsible here and has this patch on their radar?

Best regards
Uwe

--yjm3rqmhoupwnkx7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsYC+0ACgkQj4D7WH0S
/k4tdwgAqVSOkyZSVlQ/KAH+z1fkVUUMlWKF/d7lsI+t6IDwPt52u8Z0Dg6hx2DH
Qm4vsuX9zhaG43so4pFk3Ii8POz7CZmv8u0vK1jD63yRZAVsenO+hh9S1xIP8HBU
jxWMceSySLOxsAium7c9TrMqnkOwwwm5HsNjF78vSw6q8JLWoegZ08CXN49dd1Yq
xnnBWwraRNsndEQrOCyeHxT2S2l1VwlcxYev8Rx5qItoWB1Iok0w7ArHICHBjFg2
8cjB0giu6MCTM4vWKK/gd4n05o76pOdvXzAgcEemfq130TdpKEMMYgpsByt454eE
E5wbarjLsdGyqbFPRxIxwAZAW0tKig==
=j+qK
-----END PGP SIGNATURE-----

--yjm3rqmhoupwnkx7--
