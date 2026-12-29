Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB505606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqNvsv1m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60BA110E1F5;
	Tue, 29 Dec 2026 14:49:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAF1110E11B
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:49:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B60E5445F9
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:49:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B3DE1F00AE8
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 14:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798555753;
 bh=THM2luUXbVZXxgLuuNABpDHR4hmbK1SZpejWAHYfs7A=;
 h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
 b=SqNvsv1mqhz8p3NrI3uWKd+uw88ZX31RABgMTwkxwAjAujsf56s72zGSCXyWS0tp2
 aRCgmyzsPQwKyxsaCcq6JfTTmgBtSvEuFMKoScJbkVEK89yNfd7eMrwYzqqfbNuAEY
 qDkHguOQHsIj/sEAvc6Lb95N35Y9L0wjR9W4eXE0ni79L0MQLe019e2FSjJ6DmHcNm
 Qh3hvLfKYDpcZYml2xyMg5j2VJPPlGTZvHikMlVJIMqotI9iTsr3VUpxxG+ex9y99Y
 sKXulXYsmh7lmBbRk7bFK+FU+9ShgU61doXlXMP5FrLDOMxibdEdxoOfymuyOjYvUv
 z4gOLoLIzZWsQ==
Received: by mail-ua1-f46.google.com with SMTP id
 a1e0cc1a2514c-9a0f2916d29so1307581241.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 06:49:13 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErFmgMlXIJQO6+hO+Wm3VbJKZQLxmcbHjvLAtNt2vXAIpB2ptn7c+mxBptg7eWTHKv3knXP2+WiTVXQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFW2bUuE3nnKHGjOhx5Sg01/vmudtrYwec8SqIkVg7X7h6qyyFH
 aq5BuUCfiscFVV3FqxRGmsf/K0dlI2W3s47Pqv2tgQF1Y513k5bBL9lfZxqwMhusyxAzDb3F03R
 lgAWOO1tWOhA3mWHzz3r39kIV+t1Of+U=
X-Received: by 2002:a05:6102:5345:b0:7db:2cf2:cf04 with SMTP id
 ada2fe7eead31-7ddc00495d0mr4943116137.12.1798555752071; Tue, 29 Dec 2026
 06:49:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
 <20261229-clk-divider-get-val-checks-v1-11-7a2384e5ab56@amlogic.com>
In-Reply-To: <20261229-clk-divider-get-val-checks-v1-11-7a2384e5ab56@amlogic.com>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 29 Dec 2026 22:48:59 +0800
X-Gmail-Original-Message-ID: <CAGb2v67R7LDV7uv83VQrn+xTfHpTZSuBLqxqwuN1fVnujpi7ng@mail.gmail.com>
X-Gm-Features: Aa3M54oziBiTWlsOfvQ8QqfhhMpkrMiySbCq8ihHTFPPUM3lcW-jzel_od2l_dg
Message-ID: <CAGb2v67R7LDV7uv83VQrn+xTfHpTZSuBLqxqwuN1fVnujpi7ng@mail.gmail.com>
Subject: Re: [PATCH 11/12] clk: sunxi-ng: Handle divider_get_val() errors
To: jian.hu@amlogic.com
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 =?UTF-8?Q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, Biju Das <biju.das.jz@bp.renesas.com>,
 Zhangfei Gao <zhangfei.gao@linaro.org>,
 Haojian Zhuang <haojian.zhuang@linaro.org>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Bintian Wang <bintian.wang@huawei.com>, 
 Michael Turquette <mturquette@linaro.org>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, Krzysztof Kozlowski <krzk@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Vladimir Zapolskiy <vz@mleia.com>,
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Michael Turquette <mturquette@baylibre.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
 Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>,
 Maxime Ripard <mripard@kernel.org>, Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Archit Taneja <architt@codeaurora.org>,
 linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-actions@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 Inochi Amaoto <inochiama@outlook.com>, sophgo@lists.linux.dev, 
 Chen Wang <unicorn_wang@outlook.com>, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-sunxi@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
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
Reply-To: wens@kernel.org
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 7:44=E2=80=AFPM Jian Hu via B4 Relay
<devnull+jian.hu.amlogic.com@kernel.org> wrote:
>
> From: Jian Hu <jian.hu@amlogic.com>
>
> divider_get_val() returns -EINVAL when the requested rate cannot be
> represented by the divider table or flags. ccu_div_set_rate() stores the
> result in an unsigned long and writes it shifted into the register
> without checking for an error, so an invalid rate corrupts the divider
> field instead of failing.
>
> Store the result in an int and return the error before updating the
> register.
>
> Fixes: e9b93213103f ("clk: sunxi-ng: Add divider")
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
