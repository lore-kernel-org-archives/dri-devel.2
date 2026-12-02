Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4634F606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QpOklHmV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACAD811262F;
	Wed,  2 Dec 2026 23:43:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DC0311261C
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:43:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A7EAB452B0
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:43:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 892001F00926
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796255015;
 bh=0hk7GYO51rrEKwUlRVsYQMxpiq8YiuTxtkeXRZ+Z4EI=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc;
 b=QpOklHmVNvbeGI76Tr8Kvz2MabV9A1S6AqLocZ3C28UYUuG+BwvY+gMqqefFIy93v
 Q7JjNTXJikcV8Wn4ZZnLZhziRdPSzwUy6B6BkB72vCAsdCnzoYV3qSE6JIUxZxgbLb
 WLrPdPY2eWdffthHQ3bs7nC/sAiTSHIFKC5frz31He3S4yY60DGqmQ/DFVqhAlfiv7
 CPJ/7UUwcHqyoYP9F7UL0VKlY1aSD6Wr+A/DzBjSoTF8j7yE7+ZaLa5E1WZd2RFX6+
 jlBz91Z6wc7kBzEbCD0f+3kLE/Tt9KlQavIdwAB3hzdIRN05OtX+NkKevPDqHSOblt
 Yf486DwOlRndw==
Received: by mail-dl1-f45.google.com with SMTP id
 a92af1059eb24-1b5adf7eacdso3564596c88.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 15:43:35 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErG6RlaXTisyb4zRMGN5X79sQcsoJvrOk6GGGcqmJlZb9333rguMDE8hHnZ6d2ry/Y8nr2hFr7kNr98=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8KevzFUrVhXdPteurpxubF1eKOiKf2Lo7Hrt5m1vgQR6HHQfkT
 NUlNm3g5N39E7PF4Agv/WVna5X7MApHIwYkaG583meuLuET98doYfPpUGdD56NoHyWNnqjoLRzt
 yUiBWI2wdUHtjFKpul132TRe5HfkDIA==
X-Received: by 2002:a05:701b:4555:20b0:1a2:2da2:b278 with SMTP id
 a92af1059eb24-1b556894b6emr45050081c88.14.1796255014976; Wed, 02 Dec 2026
 15:43:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119022523.2767735-1-haoxiang_li2024@163.com>
In-Reply-To: <20261119022523.2767735-1-haoxiang_li2024@163.com>
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Date: Wed, 2 Dec 2026 23:43:21 +0000
X-Gmail-Original-Message-ID: <CAAOTY_80=7vY9Xy_s5VKnqmmXLSqok+RJB=5Ejn2Wtq=oe7aow@mail.gmail.com>
X-Gm-Features: Aa3M54pL7pcEHPIsXjY94MFlUMWAz8Hq2qoxO3nkUHEzO1cmdWn7JO-m2Taa30s
Message-ID: <CAAOTY_80=7vY9Xy_s5VKnqmmXLSqok+RJB=5Ejn2Wtq=oe7aow@mail.gmail.com>
Subject: Re: [PATCH] drm/mediatek: dp: Unregister child devices on probe
 failure
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: chunkuang.hu@kernel.org, p.zabel@pengutronix.de, airlied@gmail.com, 
 simona@ffwll.ch, matthias.bgg@gmail.com, 
 angelogioacchino.delregno@collabora.com, granquet@baylibre.com, 
 dmitry.osipenko@collabora.com, rex-bc.chen@mediatek.com, 
 amergnat@baylibre.com, ck.hu@mediatek.com, dri-devel@lists.freedesktop.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Haoxiang Li <haoxiang_li2024@163.com> =E6=96=BC 2026=E5=B9=B411=E6=9C=8819=
=E6=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8A=E5=8D=882:25=E5=AF=AB=E9=81=93=EF=BC=
=9A
>
> If PHY initialization fails after the audio codec device has been
> registered, mtk_dp_probe() returns without unregistering the audio
> device. Later failures during eDP AUX bus setup, panel linking or
> bridge registration also leave the PHY device registered.
>
> Add error labels to unregister successfully registered child devices
> in reverse order before returning the probe error.

Applied to mediatek-drm-fixes [1], thanks.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git/=
log/?h=3Dmediatek-drm-fixes

Regards,
Chun-Kuang.

>
> Fixes: e71a8ebbe086 ("drm/mediatek: dp: Audio support for MT8195")
> Fixes: 214a0944e664 ("drm/mediatek: dp: Use devm variant of drm_bridge_ad=
d()")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---
