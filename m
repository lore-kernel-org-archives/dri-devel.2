Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C56C606A31C
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 20:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jXGBDiIJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 866E810F662;
	Mon,  7 Dec 2026 20:05:49 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC2AD10F662
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 20:05:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 006E462441;
 Mon,  7 Dec 2026 20:05:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93CB41F00936;
 Mon,  7 Dec 2026 20:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796673942;
 bh=r4CeZO+sgFEKr+kPYYOGydBICFapfL16zcrO+12tXdQ=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=jXGBDiIJob+CljEq8gMQF6iRXIkYGSOSnIZnsyJF9sDIkZ+kiUg9UUEnFG/Q3NJZ2
 6c6XX33mkW9o1r9S2ZZJkDOQPtCAzkl9ZDQHUJs2oOlg+0BL49Zm/e9IQxN+dJw+CW
 QuMwtl2V/20jWQdLEHG3Y/Ylb0DKNDtuV4wRv+1JQzxUQ7jhNseytFCfXiDrtPiqns
 vGJVrXPlwOV7bBH4byp+VElPfVPdT9bbvP/3EQitsGwWsOkXLb56HNE3/Rp9Io7UwC
 i37Z6RCttE09AaDf3cdf1TFwmEgD/zblxm2KoqkFh5mM4yESRFGLGhT/jIjOxNjxDG
 cXiZMd+6qiVzw==
Date: Mon, 7 Dec 2026 20:05:37 +0000
From: Conor Dooley <conor@kernel.org>
To: Arpit Saini <arpit.saini@oss.qualcomm.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 devicetree@vger.kernel.org, rajeevny@qti.qualcomm.com,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: display: panel: add optional
 wled-supply
Message-ID: <20261207-proofs-gab-7566a7175472@spud>
References: <20261207-wled-supply-series-v2-0-8bec8c11c578@oss.qualcomm.com>
 <20261207-wled-supply-series-v2-1-8bec8c11c578@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="QtkausCPB+KRKUGQ"
Content-Disposition: inline
In-Reply-To: <20261207-wled-supply-series-v2-1-8bec8c11c578@oss.qualcomm.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--QtkausCPB+KRKUGQ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--QtkausCPB+KRKUGQ
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcRkQAKCRB4tDGHoIJi
0qS5AQC4dzZABg5/LK/5iDOFu2Wmli4uGjPElxAjLAXYEmCGXQEA0lfjr+ngYqiL
Y6X72NculVhRaiXLpEUDDwiKYW33PAY=
=8xdH
-----END PGP SIGNATURE-----

--QtkausCPB+KRKUGQ--
