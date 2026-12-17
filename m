Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB10606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 20:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTQsqJor
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C3D210E03D;
	Thu, 17 Dec 2026 20:29:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63A1B10E03D
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 20:29:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8D0A360E9E;
 Thu, 17 Dec 2026 20:29:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BF821F000DA;
 Thu, 17 Dec 2026 20:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797539365;
 bh=b8Wb934ZlwJLM4GOL8AiFrpfaFhsPFPkdtE1do1wR9A=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=BTQsqJorUi6CW/JUvWCeEehwPzZta0OyRv6B/sqVHQYsVHmJyE/EGDj1aLl3flmT3
 oassd7sfZw8o4HI5Lf+SH0H6d6nrhOON+Txt2GdDZGSCDjj7PJ4dUNyJYZX33AHDJl
 nExwCGQhhOSr4MLWuhjmxdzCsy3n46ljOdseBMaPSiGdUXx5Hb6dHARCBuxJgxlxAi
 X0kb8L8jdJxmeyDVpheOrG/I1J/ntYyKndiq8nrQNeKtyjdEWkhztr6IoBk3gb9aNE
 cd3UZzYY6NWi1sAwi5rIwKR9y2Rv/vlk5LsGiN9CPdbi9tDKzaJ1P39F9AT6jnNjUZ
 W1i9Ksq45w5DQ==
Date: Thu, 17 Dec 2026 20:29:20 +0000
From: Conor Dooley <conor@kernel.org>
To: Minase Ray <nemu1.2500.o.o@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: display: bridge: adi, adv7511: Fix DDR input
 clock value
Message-ID: <20261217-unlit-precook-0471e0afaebf@spud>
References: <20261217-adv7511-ddr-v1-1-3ba99e0a677f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="w5xGNBf9FepnwC8X"
Content-Disposition: inline
In-Reply-To: <20261217-adv7511-ddr-v1-1-3ba99e0a677f@gmail.com>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--w5xGNBf9FepnwC8X
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--w5xGNBf9FepnwC8X
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRGIAAKCRB4tDGHoIJi
0ikvAQDel/7OQhoP0cHhpQgk1MoOLOC4Bd0v1O5ET+w3LHPyLQD+M85Beae6cSdJ
szkDfGTByO/2RAwdq/BANZpc0T3oowA=
=9jmI
-----END PGP SIGNATURE-----

--w5xGNBf9FepnwC8X--
