Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F46606A339
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDhCMCfi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 557BC10FC29;
	Tue,  8 Dec 2026 15:44:17 +0000 (UTC)
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com
 [209.85.215.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A718010EA11
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 20:16:59 +0000 (UTC)
Received: by mail-pg1-f169.google.com with SMTP id
 41be03b00d2f7-ce14d974ca7so389262a12.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 12:16:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796674619; cv=none;
 d=google.com; s=arc-20260327;
 b=peawe3gMGDilLvxJlNmOj+2ck6bGpHd9vy1MatiS0Z2/7FLfyIUEcuVt04LX5nSmll
 Ia5yg0Wst45yb2qXrs0ehFmolZsraQRu5yD5vnvxJkIZ6+U97w4vRaf05PU7WkZEnFrz
 DHcpvuLN9aEsOIhgFSFn4+3e1T/9MK7UUFMycBWcMZ5bz7PGWc+pUxFF+zZChgoV5pz0
 jkydTD2+CcCvSp2i8yHW3jItN7TI8UTuuDkb3h79OIEVkVkpPSbqRrNM2drstUNTdYTB
 HVcQsafwv7LeqMXE6kFKQyMP8PwTISG9wu3qf2owfD6BU9Ti/KKQPwGbf0NFUziF11lx
 ne0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=U47XMXqvntfg0Y40d070K4EWItB3u3M+/Gw5bMaD4eg=;
 fh=57dY9Rl4MRklbYOmvvJMNPXxGbCKO2XCpBEza/lrwCI=;
 b=BbQHAKtUNSQpS9JTTkXO4Mkeezl6PfMgLeZC0grJfFbnGGVw4jUS4by57sntNaKtgH
 Nx2oyqgnXnirA7CNZziPKUMbv0Q9K86IW0kB/C4v8z8QNKtxFVlmVfC3SEUBY4EF1CVP
 LoBSIHR+0Lj6V/nEqjp7en6Ba1h2NtjzOmXBPVQUa8rAWT6H+Yp33XK7AFWOuU0g5XOV
 Fnz0RfOFx3ySannT1+8QB/YQFcfaLAWioxsFqcaugwdEYQfsO2WVV5P58i2iSeTTo9R8
 VSYDCsIHXWQQiPEVDNFWz3OSW5Qi4PYs4mReLZckXORT0o6OVw5sMruneBR4PipTRH0v
 17+w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796674619; x=1797279419; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=U47XMXqvntfg0Y40d070K4EWItB3u3M+/Gw5bMaD4eg=;
 b=LDhCMCfiRUyybBHpE/KBQC4iysE8FNnvpGystOctQbawpnj+6aniiGhN+ss4XujJkX
 jJI3yc5iDrk/kKLO5pQPqZNWFlsqxEP6liLnp55DLGYV2DLXO5Pm9IsR5kb/pK7dSM0r
 c1qZey2GHUEs54POcVOSi3c47rzgYL9XxBtHOpOY0ps4s/9iauh6z0PnKqLMqbH8n2mv
 DRA+cvB5g13xQvjW6AbdYZbM5oT4I01YlR/q8eQ47Z996OYlnG9xfIeW9PGIk8bt4PUN
 VT9Wws+WkkFYP18KMJoXz1Qm0jQPiYShfEBIoIKe1Q1z45KrQ/UbqWeKScr3os3MXik6
 MtXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796674619; x=1797279419;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=U47XMXqvntfg0Y40d070K4EWItB3u3M+/Gw5bMaD4eg=;
 b=FJZ09iNGxm8ZGnMYpK6iY9UyNivbORB0gfifHJz4JW/F4mCfBFfoGR9mLFE4kQ/2Wi
 uJ5MsiIwwIzm4ZaHOD2mydPKdYYUxx8XB1rVHSmd4wsW/9RXQ/PEGr1Iv7ZCoFnmWJbS
 BhWSbB+5yzTpIScXdMC9ioksJZJULgnFfJGOik0dCWa8zHw7ElmT3hBEUiGtiCqbHZZX
 dQQpXIfeAgglgvzYvMADsWUyiIYEBJAoNRxsAtPuNUP0L+df6DV2b0VL2SvLw5NR2iTq
 uSWPQhMSr5VGyCNIRu6YhW1BmrALvt057i8NmpXwtoFLLXuxSaDGYwghQIAaz5bLp56m
 Gtqg==
X-Forwarded-Encrypted: i=1;
 AL+hErFHB7XNgdWi5oh5p+mM6ackYqr1dIqlaFJ+AdpJM6UKWlgz+WJt4j85gKDtpmPh1ApGQBqCsmTU7Bg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8RFJ70G7IEb1AL+vZBt3W1hQ333flLUa5bsNW4Kp4Fcf0NoQJ6
 yI4yWFGC3iVAuM1JoohrSYJ0gUmH/8yeegWh+4lZRQ+lt9HSwzpOoHfx5Ubnvb65VM+/F2Yiugr
 UOVNabO/A7w+2tZTy7yhzttMgN7d9GL4=
X-Gm-Gg: AZFdTZdsth6032Ll7Y3b8YCZ9uUWUG99OtLUDHRpKyp/HgF3TFcLNzhmMqI6Zg+z2Sl
 GQAvjYDlEivkcjYXgMWjDUkHwJ91w8BvtsLlBaFP37NfWXly+Qzn+4pB7ZRRB3i1g92wrU1UUjL
 eb7eiefK7ZeP98wtNb/gUixTH7iOz6VaCJ3jPr9XLhDivM33Hj+B7h2G42pnfXvA5OQIqYsTqCi
 11E2CQk7Go2jXVTxf1yMN+Ywi8oS8CErok9Sk9PgczGIkyZpmDlbKF91qkG3+RPnlDiWBiwr3VY
 ACzKFShT8GGZeEYYKEt2dIMXNIRkVSbkmlJmUzpVVgUo7gStY23n43GJh7vc43R7BFPH1i+ISWb
 NOM6ETIZRYwaM11crq+BzSePPuuzBdeJTnauFU5KbLLc5NSGbYGzKzyqc7mdKgJ8glQ2sj+9L0k
 FOvNhx5hMHDMHV5yq6NhjApQjZHbtz0suH+vCAUIafRSKtRImN7Yf9AETSFaMdDgiEKsFAzvjv2
 GprhaZ070t6IyRK0oyOAz8jmFASdCb30QZMfe8=
X-Received: by 2002:a05:6a20:6a0c:b0:3eb:5240:b62 with SMTP id
 adf61e73a8af0-41562f108b6mr11349255637.78.1796674619036; Mon, 07 Dec 2026
 12:16:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
 <20261204111712.14198-1-imselfish@stek29.rocks>
In-Reply-To: <20261204111712.14198-1-imselfish@stek29.rocks>
From: Joachim Eastwood <joachim.eastwood@gmail.com>
Date: Mon, 7 Dec 2026 21:16:47 +0100
X-Gm-Features: Aa3M54o14ZBhqD4wCgIPmtB-cmueEWfLPeofZBYm3xJzJN8M35w6vulvAj1e5J4
Message-ID: <CAPSPb=ss=ztGPg+cROFA=7k9a-tDoE5PLUxgHH9dj7oYgyToRw@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] drm/bridge: dw-hdmi-qp: Fix HDMI output on H96 MAX
 V58 board
To: Viktor Oreshkin <imselfish@stek29.rocks>
Cc: Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 Dmitry Baryshkov <lumag@kernel.org>, 
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Viktor,

On Fri, 4 Dec 2026 at 12:17, Viktor Oreshkin <imselfish@stek29.rocks> wrote:
>
> Hi Joachim,
>
> On Tue, Dec 1, 2026 at 16:34 UTC, Joachim Eastwood wrote:
> > This patch series is an attempt to fix the broken HDMI out on the H96
> > MAX V58 board. On this board the on-chip DDC controller doesn't manage
> > to read the EDID from the connected monitor. The root cause of this is
> > not known. I attempted enable pull-ups and lower the DDC speed but it
> > makes no difference. So the solution is to use a i2c-gpio driver on the
> > same DDC pins.
>
> I ran into the same EDID timeout while adding this board to Armbian,
> but on my unit just enabling the internal pull-ups on the DDC pins was
> enough to get the on-chip DDC controller working, and Armbian now
> carries this DT change for the H96 Max V58 [1]:
>
>         &hdmi0 {
>                 pinctrl-0 = <&hdmim0_tx0_cec &hdmim0_tx0_hpd
>                              &hdmim0_tx0_scl_pu &hdmim0_tx0_sda_pu
>                              &hdmi0_tx_on_h>;
>         };
>
>         &pinctrl {
>                 hdmi {
>                         hdmim0_tx0_scl_pu: hdmim0-tx0-scl-pu {
>                                 rockchip,pins = <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
>                         };
>
>                         hdmim0_tx0_sda_pu: hdmim0-tx0-sda-pu {
>                                 rockchip,pins = <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
>                         };
>                 };
>         };
>
> Tested on Armbian's v7.3.7 kernel, with no driver changes for this.
> With the pull-ups, EDID reads were reliable and 4K60, 1440p144, hotplug
> and audio worked just fine, while with the default no-bias config on
> the same setup every EDID read failed with -EAGAIN.
>
> To be fair, I've only tested this on one board with one monitor, and
> without a schematic I can't tell what else is on the DDC lines, so it
> may depend on the setup.

The pinctrl settings above actually works for me as well. That was
surprising. Thanks a lot for sharing this :)

> Do you remember what your pull-up attempt was exactly? It would be
> interesting to know whether the snippet above works with your setup.

I am pretty sure I tested with pull-ups, but I guess something must have
been different. But this best outcome I guess. I will respin the series,
dropping the drm changes since this board apparently can use the i2c
controller in dw-hdmi-qp.

I have tried it on two different TVs now. An old Samsung and a recent LG.
Both work with no issue.

> > Patch 3/4: Fix HDMI by using i2c-gpio for DDC and enable HDMI sound.
>
> FWIW, my earlier workaround also used i2c-gpio on these pins, but with
> the pull-ups enabled; I never tried it with pcfg_pull_none as in
> patch 3.
>
> One advantage of i2c-gpio: the internal controller can't do DDC/CI.
> dw-hdmi-qp returns -EOPNOTSUPP for address 0x37, so with only the
> pull-ups, tools like ddcutil can't control the monitor. Over i2c-gpio
> on the same pins it works: I could read and set brightness and volume.
>
> So for me the pull-ups were enough for EDID, but i2c-gpio also gives
> DDC/CI. I'm not sure which is preferred here.

My main concern is to get EDID working as the H96 as a TV box is kinda
useless without it.

Have you tested CEC, btw?
I kinda suspect it is broken. But maybe just adding a pull-up will fix it(?).

> Patch 4 is the same as what Armbian enables for audio.
>
> [1] https://github.com/armbian/build/pull/11671

I see that you have some other fixes for the H96 as well. I would
be nice to mainline these as well.


best regards,
Joachim Eastwood
