Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C606606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 18:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6KQ/NPK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3DBF10E764;
	Sun, 13 Dec 2026 18:17:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 115F210E791
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 18:17:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 72E9544924
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 18:17:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BB061F0156F
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 18:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797185839;
 bh=pTcUzVUabxHF1baf1WC9SPewouWpvFe/4cM3AXIHHOI=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc;
 b=L6KQ/NPKWKBy1WNg5IDpC/7AOFBQz7crv3Yh7TtAXJJoFjU6AZHz2DQGA67yqpnGZ
 of2HSMEptCVlmZDqzg2HvGIqi++eiX0HSPkE077KHA7Z24fp3NoLpnJpUbq4tgZmaD
 LZt1+QNqvvPBEHYoMugNTI5MSBoYGiDMUnfV9bGMCnWnmNlNyuQlvILK9htfIwfQpr
 bYczZlSry4MgQ9/s+z4IjwmHj8IBiuN6D2ktrzSF8ynKNjPMCsVU+7PO8bB86X19Aa
 +yTYiU0LNVeCJnWAG9Y24XbPVj9pkwLPipC9r7Vzfn9egY4ms1tS0PehdubULN7o7z
 BDD1zRe1HatJg==
Received: by mail-lf1-f50.google.com with SMTP id
 2adb3069b0e04-5c3b24a1eafso1825489e87.2
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:17:19 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErGanbj+7VbX2uGqrAUqPX0br2NQk8zya97jIOCI3mQp8CLPsGpjlduoP63Zm/Mod5xaHc+ZIPIBk6E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH01MLD/D2gqzdT7oeVBasVOb8TQ4aaAcZTPDSmXxZjTFHrspWX
 tjFiYNRP/yh9Tq8TynU/UriXGsiG8JJZAsozAVPJj7E4C3ffOdR5/OvGckcaZBz3dkEYpmpAdo6
 1mTCb+cLOm673tC3Q2lDPt8Nm8fTnue0=
X-Received: by 2002:a05:6512:31c7:b0:5c3:a38e:cb12 with SMTP id
 2adb3069b0e04-5c51891eba5mr892813e87.21.1797185838083; Sun, 13 Dec 2026
 10:17:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
 <20261211135659.1610084-2-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261211135659.1610084-2-dario.binacchi@amarulasolutions.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 13 Dec 2026 19:17:06 +0100
X-Gmail-Original-Message-ID: <CAD++jLkg2bea7dO05erVET+ex4toj21d1NTog8miMfPS4JL0Bg@mail.gmail.com>
X-Gm-Features: Aa3M54pW_o0Bj4YHSh0HxpqhgWPcmpADbJUS3NqD-9ZHPN_B8_0WZoya7Rg8-zU
Message-ID: <CAD++jLkg2bea7dO05erVET+ex4toj21d1NTog8miMfPS4JL0Bg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] drm/panel: synaptics-r63353: Fix the reset GPIO
 polarity
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Maxime Ripard <mripard@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, 
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
 simon.holesch@bshg.com, Bartosz Golaszewski <brgl@kernel.org>,
 David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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

On Fri, Dec 11, 2026 at 2:57=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:

> The reset line of the panel is active low, but the driver sets the
> GPIO to 0 to hold the panel in reset and to 1 to release it, so it
> only works with a device tree that declares the line as active high.
>
> Invert the values, so that 1 asserts the reset, and add a polarity
> quirk to gpiolib-of for the existing device trees.
>
> Fixes: 2e87bad7cd33 ("drm/panel: Add Synaptics R63353 panel driver")
> Reported-by: Maxime Ripard <mripard@kernel.org>
> Closes: https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Patch applied.

It didn't apply to drm-misc-fixes so I applied it to drm-misc-next
which I guess was intended, since that is where it applies.

Yours,
Linus Walleij
