Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99AC8606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 03:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=iQE9U/9l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B98A410E29C;
	Wed,  2 Dec 2026 03:01:13 +0000 (UTC)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com
 [209.85.218.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A8EC10E29C
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 03:01:07 +0000 (UTC)
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c516a194350so49890466b.3
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 19:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796180466; x=1796785266;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TzSV7LNaPQ0p9DaXZMTXkYGWecfyfye0kB700RgTeLo=;
 b=iQE9U/9l7rwxju7rxPJgP6bQ0LTCppcFexyodzri5iDNkD/mlHb7n5GI+LEivWTWTk
 IITf+cBLkRH8QI9utG1J3mxKCfFdPGp7B5Am6EeicajNPUv795pg4QRQd9oBUm2/tc2r
 TkcxVSwGUeWpAm/fVGO7a+zQpDOcBA4k/Gvrk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796180466; x=1796785266;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TzSV7LNaPQ0p9DaXZMTXkYGWecfyfye0kB700RgTeLo=;
 b=iz6nEqbhtrnO4yffDvEIjeYmZH7kz75EOoQzbQEQl938fm0yIBIed5CFf2SC7In6JJ
 M6MrreS6KIYJjDcz6asefln4Qp1gsTKMr5U8RFGSGg4SR41flDymZBSQuPiPcHIpjq8O
 hlfuBRTRl2Gc5YpE/Z4o5CtJyPHidcuRSz7SCY8+2WdpD2a0cdZkd/TfVuvRDJMxpHFf
 /qOvpjKnbNXxkttWwNpGkkgxpJy+L+tXLhT53vqmfOnNIwtxSvsIruo6EY/ZO6pZHwSx
 k1UC/4P6I9LofNZjyQGK3y76TW7nCzJ5ijlQ8Uvl30ML2uKZirCV5kSGMSHfAIowlXA4
 /Viw==
X-Forwarded-Encrypted: i=1;
 AL+hErEX4KFxrzBbc11zgJt1KL0eGBb49pH323Imr3eHoLc6HvXX3TZDPMMo98cHgk08H2jadibanFEp+FQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9FGdAOQfc2vH/mVr4TMcvicwYQjoQTs8xWLw0y01KvlcJFK4pc
 3SuKxHnTbLKVPYEWhXOQN2JLbrADTzTjPd5OYCAPU0jZ+HK5Tn8RpyuAMbfeOYJJnT77T/jkvn/
 HDav4VA==
X-Gm-Gg: AZFdTZf9p5V8Y2o/RrzWOK9a0cjf+xpR8zGzE7kWOsAa8FzLAA3+QjjzUkQx3Id86AQ
 R8u08rNNoU7ZszSZuBqYQ3ur+qk4Kjxd4+uytFWKgoJcvBWiStRVQdM98t/71vfc0Fb9H57RQq9
 0pAQXQjgqjXxfdDvFX9nxOtfLRmUEVJnHlIQm6deoCahxy/JTrLIkHMDYG7u2CWnjk9yyPqGZzq
 ozKU1b8yyZDYoPan9MGLbNt+Ro5yFxkb3nP6sYzX0v4KEalgbCqqIF1pvjFxR+KMr99Gdmpfwpo
 iWGaOCUyKVdiNaCEQ9bAY8zD05YsJJTPnlTADf0btKQckLdJXlfx162eSyFwoCU5D237pSa9GaK
 xeDWHZkoUlYWIdSqYkwoyL0ITOkQ2uQgEWYUu7gQqiC+7V/jmH8twhsvI1mSIzPR5dbE0o67nvK
 4Dy49cE8BNrOmc8J8u1KWBPKfc0rPSD5ysDkdvpeNhh2iIVHPVvp2hBU+Vs7R1ZDaUM5YQ6CDmI
 UFxeflBDXTzLW6pq6XoYe8e1DDarVPIed3eIDbO/KDbKZrL8htdmpXyMJbqtd5r9Vjqs4CPe8e1
 jx59UuY/9x5Sikzzleiyj9IZ8E0ohXdtATFBoM1xYGhP6plnp9BsnpJYJIiL6W4dqTM=
X-Received: by 2002:a17:906:b7d2:b0:c2e:52d6:1fb7 with SMTP id
 a640c23a62f3a-c513a82d478mr2270363066b.22.1796180465690; 
 Tue, 01 Dec 2026 19:01:05 -0800 (PST)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com.
 [209.85.221.45]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513afc2455sm1291906466b.57.2026.12.01.19.01.03
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 19:01:03 -0800 (PST)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so7941184f8f.2
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 19:01:03 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErFbLFOlzUFdZDVr7sBAcWNM4Yky8jZFmxpVCJiUmIKaH+dZRi+8695od1daWygCuJkNCFJpgLvheuQ=@lists.freedesktop.org
X-Received: by 2002:a05:6000:2605:b0:4c1:62a7:175d with SMTP id
 ffacd0b85a97d-4c162a7180cmr24876380f8f.40.1796180462680; Tue, 01 Dec 2026
 19:01:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201043357.2064027-1-hungen3108@gmail.com>
 <20261201043357.2064027-2-hungen3108@gmail.com>
In-Reply-To: <20261201043357.2064027-2-hungen3108@gmail.com>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 1 Dec 2026 19:00:51 -0800
X-Gmail-Original-Message-ID: <CAD=FV=Xyac+ZVznMehg3L0ZsHpMbHGquT-yC6aZM0F2vFPQ+Ew@mail.gmail.com>
X-Gm-Features: Aa3M54qW68ASmvg2uutZu5VL4AG80sZWksh2-PxSjHwK5mr7p1lXXFsIVXpSOhQ
Message-ID: <CAD=FV=Xyac+ZVznMehg3L0ZsHpMbHGquT-yC6aZM0F2vFPQ+Ew@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/panel: samsung-s6e3ha2: Ignore DCS errors in
 disable()
To: Hsieh Hung-En <hungen3108@gmail.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, 
 airlied@gmail.com, simona@ffwll.ch, hoegeun.kwon@samsung.com, 
 human.hwang@samsung.com, dh09.lee@samsung.com, treding@nvidia.com, 
 andrzej.hajda@intel.com, dri-devel@lists.freedesktop.org, 
 linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, Nov 30, 2026 at 8:34=E2=80=AFPM Hsieh Hung-En <hungen3108@gmail.com=
> wrote:
>
> If s6e3ha2_disable() returns an error from mipi_dsi_dcs_enter_sleep_mode(=
)
> or mipi_dsi_dcs_set_display_off(), drm_panel_disable() skips clearing
> panel->enabled and s6e3ha2_disable() also skips updating
> bl_dev->props.power. unprepare() still powers the panel off, but the next
> drm_panel_enable() sees the panel as already enabled and does nothing,
> leaving the panel dark.
>
> Log any DCS command failure, continue with the remaining disable sequence=
,
> and always return 0 from s6e3ha2_disable().
>
> Fixes: ed29f9426d9b ("drm/panel: Add support for S6E3HA2 panel driver on =
TM2 board")
> Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
> ---
>  drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)

Reviewed-by: Douglas Anderson <dianders@chromium.org>
