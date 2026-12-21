Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C41AC606A33D
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 19:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxqx5WKY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2938210E667;
	Mon, 21 Dec 2026 19:30:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DF5D10E667
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 19:30:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D758444470;
 Mon, 21 Dec 2026 19:30:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE7431F000D9;
 Mon, 21 Dec 2026 19:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797881411;
 bh=rblQtYV59rXqG44KDGGbemJr4JzTfEhXxgvUvrhys3o=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Pxqx5WKYGxRrY0PSQWg+1RCJXV9sWKgHWV6sqUds349Ho37kEp0U/90/U2kXSrVhl
 7yZoZKdqaahgeOZwWEwMqnMiKusGBqXu/UrmKY0w2JdS2r1HJch1E3u0TVyjvlIvo0
 b9MvPLOEU91jR4YPoeJfyqKTFX5EkNS3raFMqlcsgFA1VuQ+0YQbYFJPXXL8ACIgIa
 YQRDVi5mV2Y8H/uWZqOHkjXf7EMVnlnQ1E7CMjfEO4Dl5OaDPJpFLGQyLC7V4i7R/r
 rj5maqioDYADnQC1oXolBlfbVC40eooFeA1SuKL8nPa7kZsQMSo0SOo1Di3kWdlV+y
 A7qiReF0bD2Bw==
Date: Mon, 21 Dec 2026 19:30:05 +0000
From: Conor Dooley <conor@kernel.org>
To: azkali.limited@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Svyatoslav Ryhel <clamor95@gmail.com>,
 Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: display: panel: Document LG
 LH500WX1-SD03 properly
Message-ID: <20261221-wrongdoer-header-478cbc762f06@spud>
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com>
 <20261222-lg-lh500wx1-panel-v2-1-6d3c57df97a5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="Q0LlveYNQmwPmY43"
Content-Disposition: inline
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-1-6d3c57df97a5@gmail.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--Q0LlveYNQmwPmY43
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Q0LlveYNQmwPmY43
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayl+PQAKCRB4tDGHoIJi
0pY2AP0cjeWIAnDwH1JIf1mpAttSUGRoiwFvtjTGYSvJEHDm/AEAxvaERN7xLUVp
wIyCpWtHRUKfECAnRwsQDTIXGPR7Vgw=
=Bk4R
-----END PGP SIGNATURE-----

--Q0LlveYNQmwPmY43--
