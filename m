Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64AE8606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4NEcjH0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C93EC112EA2;
	Thu, 10 Dec 2026 21:31:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 282D8112EFA
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 21:30:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BA0A144DA0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 21:30:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BBBB1F00A1E
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 21:30:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796938258;
 bh=DqkbFO5/M2OVIh5UFh8jIzVDGQ7eH3UeuPiD+OOpcZw=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc;
 b=e4NEcjH0njFRVfrdPUc+egMiuCeEHnCRCC09YlJjWIfi8igYpocQ1gI7oBloLk6xL
 ZAyESxbau3E784MzkYkvDzVeM0hSVOM+gGGKe0UAaQ3+wd6iveaCZ3f8nOdMVbRN4U
 KIYnN//4yCcN9Dxk8VgsZVYQpWA/lbmtI9E2muFQgg6dKdgutkg6Y5KUfQgi1fVRD3
 qi4VbxrdRW1ZYzaBkHCi4S/PSIQeAz2nUeTdpRN+c1YXTmX5+xVKi1oKZJUXNEH7/Y
 6oe5/KqkOE+37zNBDWa6QDaGGEQfl77PF4tI4Ux6ayiXADa3PS9QP7/6pF02SLwKeN
 8RB9ElolmJUKA==
Received: by mail-lj1-f182.google.com with SMTP id
 38308e7fff4ca-3b03815c0f9so2581661fa.2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:30:58 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErFamMwA3+B1gafq/4yB9CXWv2Mfm3jaDFAIsdRDVEnaHYQLdXR6vhU1c31n2m3eaXsCY12kCX6CxUs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uENkjiiiwCRybzcXo2Vgof8gS80M7AKS9dIg5VCgyW0D0BSKtME
 lhGFGeXJ9bPjciTNuZmsxIO3GFo625fxp7PXIFcRt/Xw5s9JrRZVoZzPpbOb4vRr3rJYfFoyiNq
 yzgY9G6N6bwGdEQS+pnTApwNfmp1vf8U=
X-Received: by 2002:a05:6512:1093:b0:5bf:b74b:3fb8 with SMTP id
 2adb3069b0e04-5c505571ae5mr105775e87.22.1796938257414; Thu, 10 Dec 2026
 13:30:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126134508.320700-1-vz@kernel.org>
 <20261126134508.320700-4-vz@kernel.org>
In-Reply-To: <20261126134508.320700-4-vz@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:30:44 +0100
X-Gmail-Original-Message-ID: <CAD++jL=rP3hMoq5VqJRm4270_KD9HB89dQdVuw=uF-+Rt-0oiw@mail.gmail.com>
X-Gm-Features: Aa3M54qUAMflZ-fMbSVlV5THGiv3-pPXsuT8x9knlurrgsu55k-L-Yb7qpLt4l8
Message-ID: <CAD++jL=rP3hMoq5VqJRm4270_KD9HB89dQdVuw=uF-+Rt-0oiw@mail.gmail.com>
Subject: Re: [PATCH v2 03/10] drm/panel: novatek-nt36672e: Fix the reset GPIO
 polarity
To: Vladimir Zapolskiy <vz@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Ritesh Kumar <quic_riteshk@quicinc.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, Conor Dooley <conor+dt@kernel.org>, 
 devicetree@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org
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

On Thu, Nov 26, 2026 at 2:45=E2=80=AFPM Vladimir Zapolskiy <vz@kernel.org> =
wrote:

> The RESET_N pin of NT36672E panels is an active low signal, however
> the driver drives the reset GPIO with inverted logical values, thus
> the reset GPIO has to be described as active high in device trees,
> which contradicts the panel hardware as well as the panel-common.yaml
> convention.
>
> Fix the driver to assert the reset GPIO to put the panel into reset,
> and to deassert it to release the panel from reset along with adding
> a gpiolib-of quirk, which enforces the active low polarity of the
> NT36672E panel reset GPIO. With the quirk the reset signal levels
> remain unchanged for dtbs, which describe the reset GPIO as active
> high, and device trees, which describe it as active low, start to work.
>
> To: Linus Walleij <linusw@kernel.org>
> To: Bartosz Golaszewski <brgl@kernel.org>
> Cc: linux-gpio@vger.kernel.org
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
