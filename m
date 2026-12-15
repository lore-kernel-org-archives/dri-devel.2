Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08577606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6cxlCiv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56D1410EC27;
	Tue, 15 Dec 2026 19:30:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 631A110EC27
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 19:30:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3A00A625DB;
 Tue, 15 Dec 2026 19:30:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5100A1F00936;
 Tue, 15 Dec 2026 19:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797363032;
 bh=iYJ+SsiNRNP1bjicsfx0Hlo7SZj+NQtKWfYufAvO6AU=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Y6cxlCivZbELKCPD7gLGVxwDFtlKNAAJNSz9UR5aQDV9ZwKnsMumJtjsPq5dA6R69
 2Sms3QSPeeLsAaFWTvfOgS6h/UyHERhQaHvVr3fBslOJJpBMFKzvdZAM1zH5lTqn4l
 Yul4EvY7GZpbJVpkrWTdgF4uggrmhaT5W8DYs+iK57alIfUxFlOQ/hFHmH0VxYp5oc
 ZLfH7CCT2S5SJLD5Djsm0Vl+DcSb+IJLkoIl0veKVd3oQu0ELKYmSiPHzGjGqzLsnC
 BpUrYYY4Uw8y+LDeKGdajTjs6iUmTlmXLiftO7H0P4se+RcO9rXtPKOs9Ml32nnB10
 UkkPfaRgTR7uw==
Date: Tue, 15 Dec 2026 19:30:27 +0000
From: Conor Dooley <conor@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>,
 =?iso-8859-1?Q?Adri=E1n?= Larumbe <adrian.larumbe@collabora.com>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org
Subject: Re: [PATCH 1/3] dt-bindings: gpu: mali-bifrost: add the Amlogic T7
 compatible
Message-ID: <20261215-posting-tray-d0c018ca0a4e@spud>
References: <20261215103611.49320-1-tanure@linux.com>
 <20261215103611.49320-2-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="XOI8E3CL5PLKL9Vw"
Content-Disposition: inline
In-Reply-To: <20261215103611.49320-2-tanure@linux.com>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--XOI8E3CL5PLKL9Vw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--XOI8E3CL5PLKL9Vw
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGVUwAKCRB4tDGHoIJi
0maLAQDyRZspGqGv40aJTToYrHZsdx4/++pMyUBSNhZPwNgLkAD/cVLs3m4iS9We
aE47Hss1S7s3zbfYNCwDh6NFT5mEPwA=
=hvSu
-----END PGP SIGNATURE-----

--XOI8E3CL5PLKL9Vw--
