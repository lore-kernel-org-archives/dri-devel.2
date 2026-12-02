Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7088F606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba16xGwb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D39FD112671;
	Wed,  2 Dec 2026 23:37:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2FB88112670
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:37:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2D50761F4D
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:37:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA85B1F00893
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796254623;
 bh=0uiTnwm8B1nkluo+nHVNzD4nC3pRTfwRJl/zxPuvM/Q=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc;
 b=Ba16xGwbhGe9vnXjJGenz1wV/fe+ELmED7S2l3Q0MkO4qtADPvrDkQk2ghEJ9A7YJ
 vR8pEzXHEHCUBFTbRhpFcmPPzFoPfqWAcVtfMsRyX+PPdqJkaMaJPONIE8qoxJTKuU
 Gc3skmPNzl+iCGbRiWdtGzALAh1W1PXT+oJe0CIMVx3h1gumhkyh29LKBNeX2tvxka
 e9He8RX7RNflnpOdVxmoiCsBHG6dlVVt1jNo+/CD/gLLoB1ENEoUI5ycYlJKq9volo
 GJt5DpYeA1htDJnj7IIdeqr204V7TA4fdS2PzT6OGMzSQHvYjFXwCkeJFxWb5/LeDP
 IeG4KHchpaclQ==
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-38431138772so18615151eec.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 15:37:03 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErF/dFzISkTUZv0wIUIJdVkdNeIk/HiNxCDGifIg9Bw31kFCxyDo2Vs6m08HLF/uy+VL6RJZC01Bc5w=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/ang3uOyorbE/ZUvJUoC1iF6M66+qH4f2+kXeqmvWKFwRG0ANb
 evSbTTPOgo2cJ6cFFaaEo0u+69vWAMpBtippw9pVIQIhaDL5gNTiEcazHED92uNZXfC2/J+ZHWp
 4ysg0hL14fcbKLxRWrJosXhFhMTVa9A==
X-Received: by 2002:a05:7300:6782:b0:387:2e08:8085 with SMTP id
 5a478bee46e88-3872e0883dfmr5705905eec.31.1796254623326; Wed, 02 Dec 2026
 15:37:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118-mtk-dsi-irq-wait-v2-1-8bda52993c6f@mediatek.com>
In-Reply-To: <20261118-mtk-dsi-irq-wait-v2-1-8bda52993c6f@mediatek.com>
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Date: Wed, 2 Dec 2026 23:36:50 +0000
X-Gmail-Original-Message-ID: <CAAOTY__hqW-dynUV06wrAhR5iW8fjmj4B6zCBoftd7qhc6Kaqw@mail.gmail.com>
X-Gm-Features: Aa3M54qHaUVu3rc7VeltDcyEE7jHLbnIvV5hzSbX77b-Or5-hlfKONvqIdpSvTQ
Message-ID: <CAAOTY__hqW-dynUV06wrAhR5iW8fjmj4B6zCBoftd7qhc6Kaqw@mail.gmail.com>
Subject: Re: [PATCH v2] drm/mediatek: dsi: Don't let a signal cut the IRQ wait
 short
To: zi-hao.huang@mediatek.com
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 shaoming chen <shaoming.chen@mediatek.com>, dri-devel@lists.freedesktop.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, CK Hu <ck.hu@mediatek.com>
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

Zi-Hao Huang via B4 Relay
<devnull+zi-hao.huang.mediatek.com@kernel.org> =E6=96=BC 2026=E5=B9=B411=E6=
=9C=8818=E6=97=A5=E9=80=B1=E4=B8=89
=E4=B8=8A=E5=8D=889:33=E5=AF=AB=E9=81=93=EF=BC=9A
>
> From: Zi-Hao Huang <zi-hao.huang@mediatek.com>
>
> mtk_dsi_wait_for_irq_done() waits for the DSI IRQ with
> wait_event_interruptible_timeout(). If it returns early, for example
> with -ERESTARTSYS when a signal is pending, both callers still treat the
> command as done, because they only handle a return value of 0 as a
> failure.
>
> On an MT8196 board this led to a hard lockup during shutdown. The wait
> returned before the IRQ arrived, the panel disable sequence went on and
> restarted video mode, and the late CMD_DONE interrupt was then handled
> by mtk_dsi_irq(). The handler writes RACK and loops until DSI_BUSY
> clears, but DSI_BUSY stays set while video mode is running, so the CPU
> never leaves the handler until the watchdog fires. Forcing the wait to
> return early reproduces the lockup every time, and it no longer
> happens once the wait cannot return early.
>
> The wait synchronises the driver with the hardware, and it is bounded by
> its timeout. Use wait_event_timeout() so that it only ends on the IRQ or
> the timeout.
>
> wake_up_interruptible() cannot wake a task in uninterruptible sleep, so
> switch mtk_dsi_irq() to wake_up(). Without it every wait would last
> until its timeout.

Applied to mediatek-drm-fixes [1], thanks.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git/=
log/?h=3Dmediatek-drm-fixes

Regards,
Chun-Kuang.

>
> Fixes: dd5080a54df8 ("drm/mediatek: add dsi interrupt control")
> Signed-off-by: Zi-Hao Huang <zi-hao.huang@mediatek.com>
> Reviewed-by: CK Hu <ck.hu@mediatek.com>
> ---
> Changes in v2:
> - Drop the remark that the wait is not made on behalf of userspace, since
>   a userspace backlight change can reach it (CK)
> - Collect Reviewed-by
> - Link to v1: https://lore.kernel.org/r/20261118-mtk-dsi-irq-wait-v1-1-20=
5f25fac8b2@mediatek.com
> ---
