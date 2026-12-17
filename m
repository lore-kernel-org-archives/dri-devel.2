Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB032606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5jpuRlJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3363510E850;
	Thu, 17 Dec 2026 12:51:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA01C113001
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 12:51:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7CC6843F20;
 Thu, 17 Dec 2026 12:51:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 487B71F00936;
 Thu, 17 Dec 2026 12:51:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797511906;
 bh=QUUBc0/XVpTz40TfoI/Tn3tYmKZOwquSwvt92YSV0mY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=L5jpuRlJDxtE5Ip39xr6RozZ72NMnku47Hj272JAstRX0dj2VgvwSgdI/1hXAEJQ8
 C3WqnwJWYLw7lfxMlkqneX+GT2JMl/FGKW10h8g2R/dFstcXDUdmZ/Sux3PzEADO0A
 hoeqsTu8iG/G41rSd3QoFVKmNTMVOK9cf6ZxkiG7iB8uY9gKG3H1obU+OhyXsfQIBV
 xp/X6xiejogRFCZs9nsXW+nqoLOQiPHeZpy+Vho0svVrNDanbiB4cqImt/KijLdqzM
 elVHC1zCHvqU0LAFdIFlqx450n50thiPxTxBxKM01CmzfBX+NY+fzLvzM7YqJIwt4K
 WSsv4ltXdyxPQ==
Date: Thu, 17 Dec 2026 12:51:39 +0000
From: Mark Brown <broonie@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
 Kiran Gunda <quic_kgunda@quicinc.com>,
 Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev
Subject: Re: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit
 restarts to ten per second
Message-ID: <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="nQkUqiSuk1efJBiM"
Content-Disposition: inline
In-Reply-To: <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
X-Cookie: You are magnetic in your bearing.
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


--nQkUqiSuk1efJBiM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> The short-circuit handler is meant to restart the module up to ten
> times within a second and keep the outputs off after that. However the
> window start is moved to the time of every fault, so the handler only
> looks at the gap since the previous fault: occasional faults coming
> less than a second apart, e.g. one every 0.8s, never reset the counter
> and eventually turn the outputs off for good. On top of that the limit
> is checked with a '>' before the counter is incremented, allowing
> eleven restarts.
>=20
> Start the window at the first fault only and stop at ten restarts.

This looks like a random fix that's mixed in with this series for some
reason, is there a dependency I'm missing?

--nQkUqiSuk1efJBiM
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsj2toACgkQJNaLcl1U
h9Bczgf/RbIWqj42fc+xLCE3puhwSAq0jAVelWopoWybNS1woPvUmdyi1iA4B04J
CpCq+ADY8zSPFGmDg4JlWJbJLGXm++iDae2qDv2KiZHzU4Ozm82Ts7nJo7p3c9Aw
bQTykb9gcxFYFWlNM/hm6dWxDNd2FpC8MD3enk35cpCJlpn4CZ+LwX18tktF8PXI
ZMGrKDzqIQ02bSexKDYHfVk2F9FxIx2DIQo7BJvW88R4Cf7h+WbMqr9Ll8P88j+x
F/lbDL6de8x8y+u7o50bMguuuh5GQWBgJA0CRSyzGtqx6PHN8rdrWSuZUVw7JJAk
4+DuXgI9ryEt8M2ltJf4Ntrt4A4bDQ==
=muPf
-----END PGP SIGNATURE-----

--nQkUqiSuk1efJBiM--
