Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D942606A325
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 12:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1e0+WHK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D48710E1D1;
	Sun, 20 Dec 2026 12:40:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2720C10E08B;
 Sun, 20 Dec 2026 12:40:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 857D840515;
 Sun, 20 Dec 2026 12:40:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3885C1F000DE;
 Sun, 20 Dec 2026 12:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797770409;
 bh=9Vyu+u7iP8KH+nUdoyI/aiJ0JPKYpVcYNs1kD7wh47w=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=U1e0+WHKQIaWECUunfjHzO3ip+tB5K1BRBjR8a00w2jXYAUR4o2Ygw3ptbWAuj5Af
 TItYLLzql0i3UbxmzEAKUCgvgtk7rWo+G1Rtoqy/nsLgPDfYQAqUkYBEsxxjfiZDrP
 pRxzKsP5fgcP7ykEXDjc7tKIVx105MI1fOXGvahcPqi8YPSU8VRK2PdkOKR5J0WxxR
 1TvP40Nn+QW6CrUfimiU8/753UUXqdYMF50Q8mXWsjTprx9CoHdfVTTghxlDR+G6ng
 zX0KDPAzF8Pwr50tBB5jApq4wsCRL5tPIxyQvse61Y/umtO4+w/gUuww7jBWy9M7f9
 ca4ywQg9hUHLg==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
 id 31AF539951AE; Sun, 20 Dec 2026 12:40:07 +0000 (GMT)
Date: Sun, 20 Dec 2026 12:40:07 +0000
From: Mark Brown <broonie@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>,
 Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v16 00/70] Qualcomm CPR3/CPR4/CPRh support for MSM8996,
 MSM8998 and SDM630/660
Message-ID: <ed9c16c1-57eb-4e52-9226-91524575b4fb@sirena.org.uk>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="iUZkZJhgmaUsmEHh"
Content-Disposition: inline
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
X-Cookie: Phasers locked on target, Captain.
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--iUZkZJhgmaUsmEHh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 19, 2026 at 01:04:44AM +0200, Dmitry Baryshkov wrote:
> The CPU and GPU rails of MSM8996, MSM8998 and SDM630/660 are factory
> characterised, but upstream ignores those fuses. The rails run at
> board-fixed voltages chosen to be safe for the worst part, or, on
> MSM8998 and SDM630/660, the CPUs never leave the frequency the

This series is absurdly large and covers many different subsystems,
please split it up somehow (eg, by subsystem) rather than submitting it
all in one go, that's too much to digest and the cross tree issues alone
are really going to slow everything down.

--iUZkZJhgmaUsmEHh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCayfMpwAKCRAv73Ows9A4
iT8mAQCKtJkw24aOXLTIybWxmokpkCVXWxvkXm6KWy9vEhMIqgEA2kJRiSnzwSlj
xswkHgJ3WT82qR2E4CuAVSFimo8Hcwo=
=tiSv
-----END PGP SIGNATURE-----

--iUZkZJhgmaUsmEHh--
