Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C1C6071C18
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ukl79Jb0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B698F10E7BA;
	Mon, 21 Dec 2026 07:52:51 +0000 (UTC)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96C4C10E7BA
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 07:52:44 +0000 (UTC)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-38aa3c6e5fcso1999023eec.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:52:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797839564; cv=none;
 d=google.com; s=arc-20260327;
 b=qcBeeeFbUAfpIGzxOjaWtCdbz9JGh+MuVPLwSFimls0m6NrkjSQ+kprRr4aYvqf6IQ
 i9rP132c9qZipufG8RuRCIuNEaGWcdZLxBJ3WvYMVw3ILM4odaquEqtw2euRcFAS1O3H
 duw1Su7gGYp+nosuNgHXJ7aAW8QkoqdQx+KQps2+3QT9kSgas/nB8YhLxap7WMWrlbgz
 uBIru+59+8b977kJlKtQpY4Ipg/vqj5xJC+DvnxCiovNwJX0edRSfOfAQ8WtRsb7zyPM
 JAfl1l3eroWDQQEDuiMVVsOY848desg1xGnlpQWoxRIILtPSyos6Rb0R3gw/WQ7yP6N2
 lLGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ub5qtezqIVdNcU87B/dEVZoxn7spYyGb9pd/N+8shKI=;
 fh=cA3XZEfs5fDAJHG2tsexhwlNB2v7LtkMsd70gwP5nCk=;
 b=qOc7GjGTo0kC+K4ahXuXqxT3k4w+gdfKX4ubv4uePm6PhY0F/uPXCNFR9s/aArRlmj
 Fw08Gp7eyR1ZpAsa3CCEs4nkFbpuCQjjPOxtZlOg+Vv2D8vf4YLbZu7LwoY3f+cpEzZI
 gO4gAxeA3CbOBcUiNNd90YVh62N2ZXBU9pqdr6BkhMf8JGBMZyE2e3tzqxHD6gEu3Jvl
 EqmXPdRX+sEX3TQfS3zPBDcmeJeP49l9O1xPzomv8ArvkIFYce7lwriWCT8rZWR98psI
 EeonN10aYPhpppdmbqEEjLwmYJ2hOtC4c2azd8Dv4aAIwYb6jqYJd8jhiVz7oeBBTglj
 3/2g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797839564; x=1798444364; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ub5qtezqIVdNcU87B/dEVZoxn7spYyGb9pd/N+8shKI=;
 b=ukl79Jb0FEaVjacDexjYQvpJflCmuluxhYOBoeufHOMZymDuXHKkcSOFqhJEwv5c5m
 CTqG8nzeflzpvsQ8aWwKuQ6vVs9ffsU9Ktq+aHqEzv1AmhM1oTW9bgZ3q/lerrjlKjRY
 NOjF8+EYH6SzUig5aDOkCb6EX4eSaBgWeRtohaWSfGLxAU6AGBy5iCb0aL9PwJnx1JnP
 T+th8G57JF7JdAL8piIK1NlLJpj6ZGkdE/h9cKKGpRFgVZ10WPV+Y1yAEbhi4JS4LTnI
 PUcqqzEJT+F0m3RONV2YxHLBkcPJTP92CfW0+58VuzUhW3V+jzo86mOJITOcyWV7xRF3
 S2VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797839564; x=1798444364;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ub5qtezqIVdNcU87B/dEVZoxn7spYyGb9pd/N+8shKI=;
 b=FQdmTYEwBtXQGg1NYeVRHhTtxAiMbMT1/4YZHw0LkaSSXyCipAa8EMBQNngYnk/gL9
 WsVZeB+eudIDBpX5gqzAOeO8ZOad56YAmgWyBTTD3kbzvjbLoUHnxvfv6UY3mxqbJebV
 WntjcYzP9YnGQ7yJLkED3ko4ICG7TaxDmXsjviITlvtkbhx0eo4aFJ+MeJhAxflNevER
 7N0+FGs14eqHXuHtenpNYsnljeAI2UxuGk+ZgvmMlqxxqG11z/gFKh9+cxIpRiKF+mOQ
 oHkXHBKDNczHMISZ64zFanOWjdJVhWl0hdpRJAMrgheUGE6a2YXxbylFpYChigx58D+o
 kRYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEVU3cuJf//OVX8iQIneYupMfvnfjjjJvJShVEAbSIGYaP1fRGMFjX8YdGg5XMnJ2jwyYH5PJD0Y7M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE6T9oCEMoavCSWgLaE1GbPkU27ILNnyZO7+72lD0NLW/Y7LELZ
 bGqMnHKK5WZJqzp8Ysy7EOo4dghPjBtjLYV421HMsm9fS9T6xM32eMbO9q48/kfyIsea8IEwCSc
 dqmYC07iCXQUzFL4jtHJwUbJacV7GV94=
X-Gm-Gg: AZFdTZeZtpcqTwot+hNl84Ff76v5fu/25J/U3+5tC9HxmaIWlu1W+jC5ZCU9D1GzIeJ
 B0CQX26dzgg05K0kzbapm5DdC321xZyzRluVEuudvzIEIy406QGz86123iTDNUaBTrwEeP01FB/
 iDF0yCPtDDyzv13rWndc3uurUlvgywkPo6lJQ6Qc2pGtUmPRH6ResSJ39EtzSzs6wwO7tGw+4Tj
 yQ3jcfEH7x7rhCVWscL3FjOAuq3BqOGlh4jQOwcRKxx/ZBUuvUav772KGbyNgLttjJPe8N2rlXE
 0ZOndyAHe7RkuHvKXOp5LGBpc3X+bSZEFjXgMymlzbKMgSbzRv1bfYm+ZEkjG6lbGGNkFVd78Fd
 x+TNwdPiL14GFdwp8WRYC4AwbNOsyuZtib6HfYXkSYa4Ha43CsS9J1cU2YtZ5JqnNc5Inzb+g/x
 yAPTQeK1y9cym8WfnK1OhwXM1nhma2PFh2Welp45SRBNNr9l9Ovfvv
X-Received: by 2002:a05:693c:41d4:10b0:38a:ac63:84a with SMTP id
 5a478bee46e88-38aac630ac2mr3835630eec.30.1797839563805; Sun, 20 Dec 2026
 23:52:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com>
 <20261220-lg-lh500wx1-panel-v1-3-e4a5719727f0@gmail.com>
In-Reply-To: <20261220-lg-lh500wx1-panel-v1-3-e4a5719727f0@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 21 Dec 2026 09:52:32 +0200
X-Gm-Features: Aa3M54o7MPD_ZdNTbEH5Ab_ObrDcj175WzEIPplYvCwlH-G2nNpGJoxzuMJDUW0
Message-ID: <CAPVz0n2_mRLg5b_kTLm+o5+2z_vbF+YLXHqq4REcqn7X=_WDOw@mail.gmail.com>
Subject: Re: [PATCH 3/4] ARM: tegra: roth: Add the panel reset GPIO
To: azkali.limited@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, 
 Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=D0=BD=D0=B4, 20 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 06:5=
5 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> The LH500WX1-SD03 reset line is wired to PH3, as in the NVIDIA
> downstream board file. Describe it so the panel driver can reset the
> panel before running its init sequence.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  arch/arm/boot/dts/nvidia/tegra114-roth.dts | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/d=
ts/nvidia/tegra114-roth.dts
> index f48d5c37e848..c73894b3e830 100644
> --- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> +++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
> @@ -45,6 +45,7 @@ panel@0 {
>
>                                 power-supply =3D <&vdd_lcd>;
>                                 backlight =3D <&backlight>;
> +                               reset-gpios =3D <&gpio TEGRA_GPIO(H, 3) G=
PIO_ACTIVE_LOW>;
>                         };
>                 };
>         };
>
> --
> 2.56.1
>

You should squash this patch with patch 4 since you are making
adjustments to the new layout in the same node, changing it gradually
will cause problems with application and bisectability.
