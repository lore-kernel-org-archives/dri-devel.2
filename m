Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19CB4606A31C
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2+0HCea
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7AD1C10E276;
	Mon,  7 Dec 2026 19:55:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D774B10E276
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:55:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B3C8543289;
 Mon,  7 Dec 2026 19:55:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CEC31F00936;
 Mon,  7 Dec 2026 19:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796673301;
 bh=HStc2At7aQxLvdh4AMwHZHrIzcKeRRgwib9bQ4B0s/k=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=M2+0HCeaRUN3pOMOLTkxHRqOL2uXeNTSNJaAwZOuLqLyWEVomOkn2roivYe6vo/L6
 KSm+FxDNnFRSZXNXdwKEY7Ffp+hanMPh6hDt9dJiWSyOzGkNIMvHCBhkPfkOKtmKln
 TTBd2iOcPLmKhVJXXSg9emvS70fsawbvtDjwjiaDJuBtPq3B2sJ3KRgwg7qU6BUhmQ
 gOFf9U5jFYPg6FE3Oq18M+2wjGnHrDyHanoGHfF5MYlYt6k+Q34GfWlLG/ffUpgwZu
 ppSH7RrgQherFWcUMlfgIT+3lxDB5PoSbRSrkfdAfkj+VXkpRGXFC+FMEN3NLPnzVq
 YeMTdT71b4elg==
Date: Mon, 7 Dec 2026 19:54:57 +0000
From: Conor Dooley <conor@kernel.org>
To: Frank Obergfell <frank.obergfell@bytesatwork.ch>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: display: panel: Add youritech
 ET050WV05 5" LVDS Panel
Message-ID: <20261207-shivering-grumbling-73703234af2e@spud>
References: <Message-ID-deines-v1-0/2-Cover-Letters>
 <20261207092756.415080-1-frank.obergfell@bytesatwork.ch>
 <20261207092756.415080-2-frank.obergfell@bytesatwork.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="A/ATXL/eaY8SIvLk"
Content-Disposition: inline
In-Reply-To: <20261207092756.415080-2-frank.obergfell@bytesatwork.ch>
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

--A/ATXL/eaY8SIvLk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--A/ATXL/eaY8SIvLk
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcPEAAKCRB4tDGHoIJi
0v0TAQDwHHWPHyG5yXVFMCHWSRCmL+EcxJXpHKHKfNd4G49GhAD/brNgiKF4NVQt
Esr20NjLgutYOxN2mQbYT4vA3PyIsgk=
=8rJW
-----END PGP SIGNATURE-----

--A/ATXL/eaY8SIvLk--
