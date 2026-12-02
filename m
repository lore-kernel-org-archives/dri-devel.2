Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8897B606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 03:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=NqMy3G6Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C775310ECF7;
	Wed,  2 Dec 2026 03:01:20 +0000 (UTC)
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com
 [209.85.208.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C063410E3F4
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 03:01:14 +0000 (UTC)
Received: by mail-ed1-f44.google.com with SMTP id
 4fb4d7f45d1cf-6b87408c797so8844055a12.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 19:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796180473; x=1796785273;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7wbDhYLNpraz4db873+KKFVE6i2DKlTf2ipKHZM/yNw=;
 b=NqMy3G6QBROXMTPirm51TWeMD+CRdGNpJILA4J3zP6AIa+XEjxTxYNOrWlqT+AwiGR
 ZprP465zpudcPy1gfA1t1s5p8ErwOERauwmIzfBHhnbRzKEZKOTr1ajA2ITuGFx1+kNQ
 M6v9O1gtgkV22rst6oOfkyglHl7w5l5SQq4NA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796180473; x=1796785273;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7wbDhYLNpraz4db873+KKFVE6i2DKlTf2ipKHZM/yNw=;
 b=frFdQ3EHGwjLH6P3Tl10g+OXafMCuvO4yGfk71BGrGwZLNMOcBK1Zp7XVVwhKAFIjW
 oPRVBAV9tSiCN9dQshSbJrmfoNbZc8I+KDR+oRLcwnqKqsk/NtybE/X4Y3dG4s3tnX+z
 HrLG0zLasXFbvR8qA0tAUi7FCe8wPMZj4C73BGVdWwPKp/bq7wvw/1f2nAPNmejINdqB
 FJ01ZjVQvrNQBPNp4LSvYrUFL6EMabDX/QyEkQ6SbsSYAVY/Vn0idZyJ4QNZ1aLApOeh
 YSiDE4b+fzA6o/ha7l1zwHHpve8RkA9LtKq1Qv7/S0+9I0b6ss7gtnkduCpm/IVLKtjy
 Fdhg==
X-Forwarded-Encrypted: i=1;
 AL+hErGjbYehJE0Hr6+g5riq86BzWsxN3tFJcZNjPdgnjIO19I4Y3uDw5QfhMuVf6dBhV/xOvGilBuQ3oo4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+5rlWqMpm56VvK5jYwclFGvUlcjldjZMHWEdLam8o4C6QFozG5
 QE3sMYzZ8y2MBGcul2GL7kEAkPiFVhqY8qmKwA9yuM2hnprgDnlhRJoCT6lp5l0FivypkGkAYos
 cDufMFA==
X-Gm-Gg: AZFdTZepaCr35Egx2ye5ND2aOgIHuEsYu/lMJwUt1aijuGTdtcv5KvDtyGdUgbIufEc
 rPffC/iiwsYOfyqXSG9CjvkyzFljbee/DrrjvjE3e90FSoSm4f16+tendx/KSj9NrwB14vCpJ1v
 Qnkq8spenqo+X0B4ybAvOgRlXtjdYauz3jsBWChLc9e+7K2nhwtfWwOr6CmxYnjA6twuX4lIXJU
 e8k18UG1k98a7i4xvcRsuMGuwl8XR/Mfiud44k/Gv2jOXrW10ZnWu7y24NJbg3m7T1fL+ESLEIz
 t2kDJgle6/H05iwl6NxtRbMHqsL6u6FIP2SGBuo589Cot69gwVwmOIhveKV4x06Q7kJtiB3Ze7V
 41IFX2Ii5ebKdtUEH1ihlc60cQgMhGOASNoodQriqpch+JAAtaboj/as1GgWbw9vP2zOYHGiNrS
 4wUtcJaw9arVDjguQNlJYL6DPUsgg25UcT37bt7VpcehmLMdi1bng1sxLe08OzXhqNwd8YpyMKJ
 aIBUdXq9PKwE/cssvwLs2lRkdrBfqDvzccDvZ1fIIhbX0M15o6S77rDjMiFWfWX979xBMMVNvSJ
 NP9iVuf3ScvLtc+IMFyY7E+v3lqAyEpOUHhhG+dgZVzlXDmwX57aZZOiP17seH6zpEwc2EW0sZg
 c/OHl6OPc89v5
X-Received: by 2002:aa7:d351:0:b0:6bb:d63d:e313 with SMTP id
 4fb4d7f45d1cf-6bbd63de48cmr5889600a12.13.1796180473021; 
 Tue, 01 Dec 2026 19:01:13 -0800 (PST)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com.
 [209.85.128.50]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513ae9f705sm1300729566b.42.2026.12.01.19.01.11
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 19:01:12 -0800 (PST)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so63506165e9.3
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 19:01:11 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErGadszeNGjMa86mic5GJ+rZIGDwApe3OQyAhl1RPrivwLtR1ETIqJgCmcqWh8Cq0Ei2qV+nPaqzM7k=@lists.freedesktop.org
X-Received: by 2002:a05:600c:3b8a:b0:4bb:76d9:f81a with SMTP id
 5b1f17b1804b1-4bb88824fc8mr801091535e9.34.1796180470841; Tue, 01 Dec 2026
 19:01:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201043357.2064027-1-hungen3108@gmail.com>
 <20261201043357.2064027-3-hungen3108@gmail.com>
In-Reply-To: <20261201043357.2064027-3-hungen3108@gmail.com>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 1 Dec 2026 19:00:59 -0800
X-Gmail-Original-Message-ID: <CAD=FV=XM04NJa=W1r8j_Uz0MSKWDoF-tHckiPsq9c73K7A7V3g@mail.gmail.com>
X-Gm-Features: Aa3M54pPHc2pkwL4xoecx3zI3zGwZUcFV0RNftK9qwSiXCwOCtC7AYZY5HzrWk4
Message-ID: <CAD=FV=XM04NJa=W1r8j_Uz0MSKWDoF-tHckiPsq9c73K7A7V3g@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/panel: samsung-s6e3ha2: Use mipi_dsi_*_multi()
 functions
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
> Replace the deprecated MIPI DSI DCS helpers and the custom
> s6e3ha2_dcs_write(), s6e3ha2_dcs_write_seq_static(), and
> s6e3ha2_call_write_func() wrappers with the mipi_dsi_*_multi() helpers,
> as suggested in Documentation/gpu/todo.rst.
>
> Convert the static command helpers to void functions taking a
> struct mipi_dsi_multi_context pointer, keeping their original names and
> command sequences intact. Use mipi_dsi_usleep_range() in
> s6e3ha2_panel_init(), while keeping plain msleep(40) in
> s6e3ha2_disable() and clearing accum_err between commands so
> SET_DISPLAY_OFF is still attempted if ENTER_SLEEP_MODE fails.
>
> Split the DSI brightness write sequence out of s6e3ha2_set_brightness()
> into s6e3ha2_apply_brightness() so that s6e3ha2_enable() can share its
> own mipi_dsi_multi_context. This skips brightness writes if any earlier
> command in s6e3ha2_enable() failed and propagates the first error. The
> range and bl_dev->props.power checks remain in s6e3ha2_set_brightness()
> for backlight core callers; when called from s6e3ha2_enable(),
> brightness is already bounded by backlight core and props.power is set
> to BACKLIGHT_POWER_REDUCED in prepare() and disable(), so behavior is
> unchanged. Removing bl_dev from s6e3ha2_update_gamma() also drops the
> redundant self-assignment of bl_dev->props.brightness.
>
> The _multi() helpers now log failed DCS transfers automatically;
> s6e3ha2_panel_init(), s6e3ha2_enable(), and s6e3ha2_set_brightness()
> previously did not log errors, and s6e3ha2_disable() no longer needs
> manual dev_err() calls.
>
> Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
> ---
>
> Notes:
>     - Mechanically extracted all 29 static DCS command byte sequences
>       from s6e3ha2_dcs_write_seq_static() before and
>       mipi_dsi_dcs_write_seq_multi() after, verifying that every
>       sequence and byte value matches identically.
>     - Mechanically verified the call order in s6e3ha2_panel_init(),
>       s6e3ha2_disable(), and s6e3ha2_enable(), and that
>       s6e3ha2_apply_brightness() issues the exact same command
>       sequence previously in s6e3ha2_set_brightness().
>     - For the two non-static writes, s6e3ha2_update_gamma() and
>       s6e3ha2_set_vint() keep the same payload computation and only
>       switch to mipi_dsi_dcs_write_buffer_multi() and
>       mipi_dsi_dcs_write_var_seq_multi().
>
>  drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c | 289 ++++++++----------
>  1 file changed, 123 insertions(+), 166 deletions(-)

Reviewed-by: Douglas Anderson <dianders@chromium.org>
