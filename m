Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82D7606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mztyziyb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 338E510E268;
	Mon, 14 Dec 2026 21:28:04 +0000 (UTC)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com
 [209.85.218.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB39510E268
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 21:27:57 +0000 (UTC)
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c55d67e5a29so14808666b.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:27:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1797283675; x=1797888475;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=83s1P3ZgbMUCi657fSHQXpNnu3yd6yHBmUiZPFeI2jE=;
 b=mztyziyb1+adUAnrKrKCViyTHjlxD599nFU9xnfPwqV+cZ17EZL1W6QrHBq2SjUyT6
 CE4T9Fi/DFPKRoNW9+JA8hmWN7VEb1g5J3sqSTXUUZd7vYF0GpdbZtz+6BVvV8E0vb5O
 wQQLnLMQLqZ88xArxEKAv+sio5cFIlBKDOO6s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797283675; x=1797888475;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=83s1P3ZgbMUCi657fSHQXpNnu3yd6yHBmUiZPFeI2jE=;
 b=o816vrpKSCIk7kHN8L1js7qMqUrTY5Qp3J6DrGz//at47pngkSXnAvOBE49GCac8WB
 s9L5SPZadopSX9iJRuVQcVVPO7ZrPb5IXpzqGdFlwLgyihTeSdcPJnoHzGeQorXxQJtf
 kZPf6l3xa905UutDlBG0/JqiXRwLEFJNtQYePhOfuBYo1QOH74GTuCLIduQfQhXtImud
 SU6277BF8bHaOgq3Ji4svL+pOU6S+QnYalUXj00UXzb2PjgHOcNIezYSazR4BveCtVKC
 jkqqI6m0SVnFdXnGwbBGx86aCnubbJrABukl0Oo/ORdeqE3qpb5nmJc1AZMAvEYWdU5B
 cPcg==
X-Forwarded-Encrypted: i=1;
 AL+hErH8LRdZPQDV24JivfQAKqjCoyF0l6Qkm/EBZ33N7vCtwV6gX2It3X8K/ZD8wRnnQFiC3GESaAqBofE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+giCfneL+Lwsas79/Zn6bX6iy2Q0g7HPMJQlxGScKT6gkdleKd
 /KbxaQ6Rg8/qLD/otKeKb8xyPwydFMuaXjwYs3R/MYUzfRMvjYmlQfcn0MEH5yJhHiS7uPPv6m2
 4zoaC/hX1
X-Gm-Gg: AZFdTZcRhM1l3L5u2x/2pIR655fllVOoUH8gKuaj1DZ6yonqaF3qup7UGYWvQCK/yzp
 aeYcePK+VhyPxa+jBTBVAoiXg90KFgVAUh6a4ywhA2KnKAiwdgxSrPAlW5aAzg2+aAWy5aeo9aO
 /h5kGXNnBbRqxP82j4b6N0FH7MSNo8HHffj8RWSBYi6OBsh254lmcmtPobLTTA0caYBWRq+EmeP
 IwlfRtiiRCtvWk6gff+ItRJxourCYTcx04NZ9OfjAvmyKfz8T5yKpPYxJ37FZvUa91mFmhQmYvx
 vI5sKadH8LwP2NEBVgJ4XQXfriYB44mzjB2UgN6sMUsc0Ru+4vO18ksUvHgiAY9yeJftMX08hDE
 aT/jSkfx+tDtkBbxc/LwGDDFkA5/epTaTNNd1su5xsKHs+vk7IKDsWHBLrmImqJxLkDarZGQKBg
 p7Z8Co/PHTf5BOfZKNAZ0BAZu41X2dZ8PFosbvLTs6nkMIXn8j++JEN28smj9VCoT3OhPmzUkwI
 nMGFpfnYPTetNAaEIycGFcmMzF9k4YxR9AiApzjio1yoDadPurwf3EWyxzLztFddI7oP+E+rz0+
 khM/VPbBiIY7QNsnL9lRNRUMBLvOYIugsm5SqJhD4zgWxjZwXNUMHuO27QgwnFv1M7KbDmhr93D
 XIePJ7FJvzwlhpA==
X-Received: by 2002:a17:907:cd07:b0:c50:a7c8:9541 with SMTP id
 a640c23a62f3a-c564b009671mr26233666b.2.1797283675358; 
 Mon, 14 Dec 2026 13:27:55 -0800 (PST)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com.
 [209.85.221.41]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017a407fsm230252966b.36.2026.12.14.13.27.53
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 13:27:54 -0800 (PST)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so38171f8f.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:27:53 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErH25JYTEm5prDK0s46xiNOFb30tfxaip/z3o16rQTvSmMA6ALNMCccNkdgGNoArnzvK9u7MVqk2ZS8=@lists.freedesktop.org
X-Received: by 2002:a05:600c:468a:b0:4bd:81b8:d7dd with SMTP id
 5b1f17b1804b1-4bd81b8d85emr90595505e9.21.1797283672509; Mon, 14 Dec 2026
 13:27:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206052355.259501-1-hungen3108@gmail.com>
In-Reply-To: <20261206052355.259501-1-hungen3108@gmail.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 13:27:41 -0800
X-Gmail-Original-Message-ID: <CAD=FV=Xbs6apujOediXGkYEbJwoycc+pZOYu9PGGgDYia+5XHg@mail.gmail.com>
X-Gm-Features: Aa3M54oiXJvhIReUBIR-3PL5GTRs9i5K7Ece1dhpAE00dmUVYCd24yN1_AaC14Q
Message-ID: <CAD=FV=Xbs6apujOediXGkYEbJwoycc+pZOYu9PGGgDYia+5XHg@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] drm/panel: Convert nt37705 and rm69220 prepare()
 to _multi()
To: Hsieh Hung-En <hungen3108@gmail.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, akoskovich@pm.me, 
 luca.weiss@fairphone.com, dmitry.baryshkov@oss.qualcomm.com, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, 
 airlied@gmail.com, simona@ffwll.ch, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sat, Dec 5, 2026 at 9:24=E2=80=AFPM Hsieh Hung-En <hungen3108@gmail.com>=
 wrote:
>
> Both the Novatek NT37705 and Raydium RM69220 panel drivers already use
> the mipi_dsi_*_multi() helpers in their *_on() and *_off() routines,
> but still use the non-_multi DSC helpers in prepare(). This series
> fixes a prepare() error cleanup bug in NT37705 and finishes converting
> the remaining prepare() DSC setup sequence in both drivers:
>
> - Patch 1 fixes nt37705_prepare() so that failures in
>   mipi_dsi_picture_parameter_set() or mipi_dsi_compression_mode()
>   assert reset_gpio and disable the regulators instead of leaking
>   their enable counts.
> - Patch 2 converts the DSC setup sequence in nt37705_prepare() to
>   mipi_dsi_picture_parameter_set_multi(),
>   mipi_dsi_compression_mode_multi(), and mipi_dsi_msleep().
> - Patch 3 applies the same conversion to raydium_rm69220_prepare().
>
> The existing *_on() helpers already use their own
> mipi_dsi_multi_context and are left untouched to keep the diffs
> minimal.
>
> Compile-tested on arm64 with W=3D1, building each patch individually;
> not tested on hardware.
>
> Changes in v2:
> - Patch 1: Collect Reviewed-by from Neil Armstrong.
> - Patches 2-3: Return early when dsi_ctx.accum_err is clear and fall
>   through to the err label on failure, as suggested by Neil Armstrong.
> - Link to v1: https://lore.kernel.org/r/20261203051011.447841-1-hungen310=
8@gmail.com
>
> Hsieh Hung-En (3):
>   drm/panel: novatek-nt37705: Fix prepare error cleanup
>   drm/panel: novatek-nt37705: Use mipi_dsi_*_multi() in prepare()
>   drm/panel: raydium-rm69220: Use mipi_dsi_*_multi() in prepare()
>
>  drivers/gpu/drm/panel/panel-novatek-nt37705.c | 28 ++++++++-----------
>  drivers/gpu/drm/panel/panel-raydium-rm69220.c | 21 +++++---------
>  2 files changed, 19 insertions(+), 30 deletions(-)

For the series:

Reviewed-by: Douglas Anderson <dianders@chromium.org>

Pushed to drm-misc-next:

[1/3] drm/panel: novatek-nt37705: Fix prepare error cleanup
      commit: ea27dabc93b709e13c4bbf8092ad1b29db9062e2
[2/3] drm/panel: novatek-nt37705: Use mipi_dsi_*_multi() in prepare()
      commit: 7f1f87bfe343c0e5be4916781297a5432ba9262d
[3/3] drm/panel: raydium-rm69220: Use mipi_dsi_*_multi() in prepare()
      commit: df982f14a83fa54d6e0a92099689e8e03296ab95
