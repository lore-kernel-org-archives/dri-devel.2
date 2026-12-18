Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0BB606A332
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLEoiojl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA88F1139F1;
	Fri, 18 Dec 2026 18:44:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96B6C1139E5
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:44:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7BBCC40AFF;
 Fri, 18 Dec 2026 18:44:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41A3E1F000D9;
 Fri, 18 Dec 2026 18:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797619481;
 bh=xMobrSjLYCopeEfva/4mHS0NddLBE5Vc0ls2uih/PEE=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=RLEoiojl6QuKaf8w9/glsGUV14kmwdEg4Ujf+m1gcAfGWW8/EhF2LG50zUY4DTq2B
 g0fVl7N/IlAJAZC5FG7KutYLYZr9sTyh49t2cE6KLUEerFrC8XPKhT/uIDYAcDr3vF
 KPPV+zH/9amp5HujQCLxScUFrDjnhTG9hxycEeG27Vgqb1wi7eSiwQxO0aCWnEzscV
 brBSLDT413F4sdxxPN8m/HsVEofcEum+Q9KOCUrokn+a/unApd0wv9H0mkPeLc1rSH
 kCeiAYZcsDDy8B1sprPJfaggyEUiFi91YEIgm955aTVXJWXNFvbphbRviOufVpW4xz
 gKdGWiKPvt9bw==
Date: Fri, 18 Dec 2026 18:44:36 +0000
From: Conor Dooley <conor@kernel.org>
To: ao.xu@amlogic.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/5] dt-bindings: display: meson-vpu: allow RDMA interrupt
Message-ID: <20261218-untimed-program-83de1e814a4e@spud>
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
 <20261218-meson-rdma-v1-1-274311e2dcf7@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="TobaypPxrBR3Lg7b"
Content-Disposition: inline
In-Reply-To: <20261218-meson-rdma-v1-1-274311e2dcf7@amlogic.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--TobaypPxrBR3Lg7b
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--TobaypPxrBR3Lg7b
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV/FAAKCRB4tDGHoIJi
0vaAAQCF4dJ/NSyDNzFg6DQa77Hef4Dybi3p0cok6m69j81aQwD/QGtDdv8pwBIQ
X4LtmGYD5D3DAhvL2OazSv7rsB5jQg8=
=oWMs
-----END PGP SIGNATURE-----

--TobaypPxrBR3Lg7b--
