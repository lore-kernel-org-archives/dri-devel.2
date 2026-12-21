Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0942606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=buYi/O4O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4685610ED16;
	Mon, 21 Dec 2026 08:04:42 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71C2910ED16
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:04:36 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so22063125e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 00:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797840275; x=1798445075;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=z3SonMsedInwLzEdXbwtoABQ/uq0Uwn5U7usLS77fRo=;
 b=buYi/O4OYU8T1S9K4AnwxqqohGhNZU0y91tnFVlMIoQuWfVqIi6QnBRZ0KsJkZ8j9D
 0FBS+KGqJP6Ql5B01Q8R8JQ6s50dTOx6qAmiTE4z3kKdT3NDqMs6ywcYqf8UutJ9sL4D
 SjtPnVxEu7FoTtXjxm/CWst7tDoPXZlOClQI3uF7lWMb8gddCs+5kOKwgl2Q8167b8sE
 ALrOpPNBn/laF34IFmUModp4sagtpsRkSuYXGd8M/bYe2KvLIWt/nJcd1CaxAV07WHtf
 5oYJANQ3DkBijDM5pUIVRavU4bUqlc1sgHSdqvPywzkzsflkxYcbajD1bFVlYqp5ZHmu
 INPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797840275; x=1798445075;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=z3SonMsedInwLzEdXbwtoABQ/uq0Uwn5U7usLS77fRo=;
 b=I2VRYwRPpCuCMUVGOTm0v3U6KrzBUPCZQU3ArT6cQ664PQ/mp7LGd9vsjU1/gLDwtJ
 prFZCKwAld2ljpa8H1sxNK9ga17kcCvsF1I5KyQsnIcs6a0J+/r6ILJqSR1TUWZH3w73
 laBnAEE44/tvNvgAQFyxeGoYFjgh0a5JVKXlnDKtf+2S77CYLCMdWcszerpEnbJopPvI
 ESTbt3Wg+LkQl/ou+utT5F46/thtmDPg+uy899Kc2VvC+2EOhm7JEYki3e8oUXVFtR8D
 7w35dzSsTJZ+txULwmALsH2ZLDUEeCC5dN7ZEfNUl/iqy1Vqaqe/kgI+w2crlIRKpkjp
 iIxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE3DE5c95MPvDsZaBoq9DF0c0vwA/mN4t2B7l9pvb9Vgxa4P3BgTwNiSluFjWgmizRbmf4h0rG+JMo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFfj9XevCt0kqIn95WKXFN+s993IlaI7uyt8xfPYwsb4lPs/JQO
 nV8wjcMnXwaucLzLKTVJVOzp4mGzlczhH9nZWH7Q5WISAnFcAusDMPouUgxn5Gqd1Uo=
X-Gm-Gg: AZFdTZcoTeXlCHAy46CxTyFFyHeywe8Ocl6x9DeOZUqdwujoAQ+OO959LhklMkACLnL
 0pa8ElNljawi2JlKeXblmEfqDjxCnCrN5PF/uWYloD9gl+c6v5m7fuGcr58stEC5XChurbvUnZQ
 rbeXsjljtApRdEo99NSLzSjL2bonUzEUOCaEEHkwIZ3f4r4ztv2XMl42dWOguU1kESQuaICg/I3
 hUnsWHsc2qOl4qwHeQTxulBm6viIYu/rj26UwwUC/xKO8MGc/nM5lMoNCBkx3dl5kUClYiHOsvh
 4LArfY0uiNo6O2EVX3HFNUdcQjZ3Ion2ULt3NdEChMQ9iz2P623H15475gkfherH6hNjq5jsZ2l
 DwUrVX/5GWlFxJ3YTz7vmIU05DatzxDLkXeHxlBv+0sf40nf+haAeV3xiev38SOrtEdbKJSX6iL
 v06PbxC3snIAxy0sx/9dVbYbfkzBUNqC3/s46nWTP19rsvk2mPgS762pp/HIH+n+lIZ4xwVrliS
 5e6Mqn7mZ/tyjFTPSyzVHCk2jXBip+QtBiB4xh7f2emASCXX7WeQkLZvLEbjJsENzfFNibM3lwA
 nOILDbb9q8iIusY6KBgde5XdX3Imo7dS4iKn3QJSNRrBB85T+PeR/oc0Zhjh7TggXaIvMwIImLD
 rVBJl0qkUB8ok4laEeV3FqjvCWsWIDrYn7X6FjA==
X-Received: by 2002:a05:600c:4ecc:b0:4bc:36a1:e30e with SMTP id
 5b1f17b1804b1-4bdb28b8133mr109556835e9.31.1797840270825; 
 Mon, 21 Dec 2026 00:04:30 -0800 (PST)
Received: from localhost
 (p200300f65f125a08249dda7ed5574628.dip0.t-ipconnect.de.
 [2003:f6:5f12:5a08:249d:da7e:d557:4628])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad9a82sm159001695e9.3.2026.12.21.00.04.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 00:04:28 -0800 (PST)
Date: Mon, 21 Dec 2026 09:04:26 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 41/70] pmdomain: qcom: add the SDM630 GFX CPR4 driver
Message-ID: <ayjc6_HlCSsanj_v@monoceros>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-41-34de6f321794@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="u55gmjnuyawbpbtd"
Content-Disposition: inline
In-Reply-To: <20261219-cpr3-gfx-v16-41-34de6f321794@oss.qualcomm.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--u55gmjnuyawbpbtd
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v16 41/70] pmdomain: qcom: add the SDM630 GFX CPR4 driver
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 01:12:07AM +0200, Dmitry Baryshkov wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>.
<linux/platform_device.h> already gives you of_device_id, so
<linux/mod_devicetable.h> can just be dropped.

(Background is that <linux/mod_devicetable.h> is a dependency hog
pulling in stuff from several subsystems and thus making your driver
dependant on all of these. I'm working on removing that header for this
reason, so it's great if no new users pop up.)

Best regards
Uwe

--u55gmjnuyawbpbtd
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmso3YcACgkQj4D7WH0S
/k70JwgApyHg3tqEyrmJtYi/TsVYE/BgAJLdXvSHkbXf1BWTul7nz7L7YHtnfccT
+mkMVRNQDauX/zR+Jjo4EessxwMOo1205VxodM8EUunQEFNufato7ArsNi9svm8k
CjCsla4tGswXrB2KpeVP+lQVn1TEelB9WCZ+mQVQ5Ga4BIyd6UZnpQoYmYpf8wdE
Fw8a1CQR75Om6tWoDVb4e3dpyRkJcQmVccRXZLVaPvvxQFbUVX09LW7FZ4x847++
Zuw6zlzfpkNQsZpUUKvY4uZk6mwY8RsP75ZrFJRsQclgmhiKBwnpKwDbJaM+7Ber
1tAHM3Ck0CvOhtrxWF2gDawHdeQOnQ==
=V+Ar
-----END PGP SIGNATURE-----

--u55gmjnuyawbpbtd--
