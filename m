Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04255606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 04:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QU3Z+3u8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67B8E10E89B;
	Thu, 10 Dec 2026 04:27:04 +0000 (UTC)
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com
 [209.85.167.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D76A010EC68
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 04:26:58 +0000 (UTC)
Received: by mail-lf1-f52.google.com with SMTP id
 2adb3069b0e04-5be53e5fce1so193290e87.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 20:26:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796876817; cv=none;
 d=google.com; s=arc-20260327;
 b=JOCfiSHEzplCVaZv6f9qMgCmHkTy/LUS02Pkar5wWCMpkwiSskUtmxYmNhbLYMwarJ
 4WKbdDwXmpqkoZGkGLONnjWHMh/La+3adCZlNhxlM0y6PDHj8ShF84dCWUIzW4403y1E
 Xm9DCj+/7CPp09P+e3p3n1wn2bVt7yerl3+zgELv3BOe2urHXxjdzNbVxe+mpOdtNtMq
 29bwMmRp9bA/c5u7cZEsisaTpSlIPV2umzcLsCOT6xNgG+kyLt2Rm8RtTpC5FyP3sfO4
 5R1lNeOjM54NiQWycoCr9uZmXXTRDW+ZPOdrNLCDJ8GRaPtE+yn2Xk8hoMb9QXOPjFam
 IBpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=0HIyqBNupSELjYdql1A6duBWH7eKie+Cel1GHHnXX2Y=;
 fh=yre6up4Mn47W6/1V3dGS9vyfNjBTAKjdFFI1Rp869xw=;
 b=LMXRixQ3QIPOkC7IWsmP56Qr7OsPsN3C9cazRVncU7llBUVinUiV0pTxj0E9uidyHG
 Bd3Jo6tRcmgUB0H88EKvhZSUjIqa0iRddICdtLjFvvaF/hPOi7OgOOyAgIB5G6gXRmTL
 onlFfyTgOZdhR1Al+4Bl5bhIvFWNrVfiBp8G/3f93fGsSCrwLGXA4abCBuoFF722wOfw
 69qaqKZpzut70g/j0+h7J/tIeMF/AKMX4eOU9iL5/wVkr7nvZW2S3obZFGDFWo1kuCAB
 jTX7eqCg1v+WGYpf1LJboX8fzBR+6baZP0URIVoy9VqiNG2GXyoqCDr/5tcEW+BEYuiJ
 RoXA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796876817; x=1797481617; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0HIyqBNupSELjYdql1A6duBWH7eKie+Cel1GHHnXX2Y=;
 b=QU3Z+3u8R58/4pYoE4Cst38ydB7wlfb3LGwnWus1nWEtfOf9L88h9pJepPD7t2j9IR
 bLXOxtg/FUV03ooxS02X1kdSE15QrTP21soYGtlsTtwbs6sPawChpttbz1DZR+lyoT1Q
 3wUR7dqBbhhBcoAUpv06S0E/RBEeecc57jY1zrPxQ+BPi9CHKBWHfnLFi/kkalnIVySR
 NTO9iZPIvRAi3Yeg7ShTtXqNEt/v0LqXTnW0sqQF5moTCC38umrQYskXNukxSL3SB6AJ
 GXBlUZrJP1Qq1LCrP84z9W9vp5l3QnIsKDHiNHqOqXRcwEQNuQLSor6VOActWp/QnrVW
 ZHVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796876817; x=1797481617;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0HIyqBNupSELjYdql1A6duBWH7eKie+Cel1GHHnXX2Y=;
 b=myCViJG//Fe7KCKU1ArusRnTOp+n/Kc/hB4CUyAxjLCNh0/eAoCKgzXERSytijTp8p
 aKHZv0peuXqBopaBkpu9iHctpVihsFr/MjONIIWrjTekvFOJAERwG1LIa4w3V/WNrVpC
 qhhPjfleNF8lOXeDurntkP/vhJnCPJ2x/1405z/WfU1eG1Wk+LxJmoMWIUSX2QvZO11j
 FubND3OCKU9wPWUC/5XoADPYX3DMSSKSJeHUsnjNEMczYvAEvBPcAhm3TbhdQa0jibnd
 odvqtu/y57eADahbbqcS91JQ3SAUO6g/dhPi8I1cRiiYxflFSlL8+P3A6N4DgQz43KnZ
 9taQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHmKuu6K9MfMc44lDffOUGc6qxBf4pZNy6o2muKfNArYkCDuQsNKLFI4cjrZMbb5sQ5jXg6YZRR3VY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFnUqAUEv3DCPWTUsAvnEKuMJU5tD/40BoIgTm1kQchgdnjVJtB
 cAJ6dEB/mKKKO+G3fy4L5oTqthLhtFdAbacxqmX6z27Uq0haHNKqXrlFF73vyMe+lLOKDUlzvXp
 xLORy+hW273MSQgCcC5Epq1Z9ExrPhSY=
X-Gm-Gg: AZFdTZchfMISPCKGrdBToxYTCtH9sBSqGo48OJTh/uYvSZhZf9wusyf6i6jQwSop+UP
 35pBeYoVQjZGeDYHipPHA3ZRyctUFbsUpbKD0ehduu8ND650FnpS5n/ydMlOOnyQ6d0UEXDfzu7
 mCHjwY6tdJj6FE4bgV5P7pSbV5DKWZUJFGm3x0Uuz8o8ovogB1+kLNb5ZTNMSh0+QAFFMLdsr+r
 /3Hna+6F633EWxDhBakBeJFztEY0ahUdSXnsFcpQ+WpP27PzneNvGIeU1x0K+VlrVymksRhG5jZ
 MhTehr+kBKL7tujvcoViRERn5ovNKkYaZK5Qe5Vmv4CWX7VGLpS0ZjCCJV7XK1YGu8WPqbiX8YD
 GbNjK+y/A9Koy6heJZ3AAumib98e8uMgmSFcO/k9m1qfbPtDe4hjlfNbKHGzrfqXQDUTgZT7HJb
 5NmBGmX7jkaweOw25kXjck/10=
X-Received: by 2002:a05:6512:3b26:b0:5c1:4fda:9a09 with SMTP id
 2adb3069b0e04-5c3b4c22fffmr1175133e87.63.1796876816603; Wed, 09 Dec 2026
 20:26:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-ch13726a-drop-120-v1-0-955aa0fdfef5@gmail.com>
 <20261209-ch13726a-drop-120-v1-2-955aa0fdfef5@gmail.com>
In-Reply-To: <20261209-ch13726a-drop-120-v1-2-955aa0fdfef5@gmail.com>
From: Aaron Kling <webgeek1234@gmail.com>
Date: Wed, 9 Dec 2026 22:26:44 -0600
X-Gm-Features: Aa3M54oJbxO9JuuwvxR3QmB8_1Y_FWZHATTEuMH5XrBYqMKKMKyFRtbSrIWLubQ
Message-ID: <CALHNRZ8eMfyyyen1bt4SVeYN5kOwo3+754VvOSEVpBgsLLwcpw@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/panel: chipwealth-ch13726a: Switch to command mode
To: webgeek1234@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 6:28=E2=80=AFPM Aaron Kling via B4 Relay
<devnull+webgeek1234.gmail.com@kernel.org> wrote:
>
> From: Aaron Kling <webgeek1234@gmail.com>
>
> Video mode was used to support the 120 hz mode. Since that doesn't work
> properly and has been dropped, switch to command mode which works as
> expected on the 60 hz mode. Also enable gram in the init sequence, which
> is necessary for cmd mode.
>
> Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
> ---
>  drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c b/drivers/=
gpu/drm/panel/panel-chipwealth-ch13726a.c
> index 3d13f257c4456..4adda1904bda1 100644
> --- a/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c
> +++ b/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c
> @@ -65,7 +65,7 @@ static int ch13726a_on(struct ch13726a_panel *ctx)
>         ctx->dsi->mode_flags |=3D MIPI_DSI_MODE_LPM;
>
>         mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xf0, 0x50);
> -       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xb9, 0x00);
> +       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xb9, 0x11);
>
>         mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
>
> @@ -268,8 +268,7 @@ static int ch13726a_probe(struct mipi_dsi_device *dsi=
)
>
>         dsi->lanes =3D 4;
>         dsi->format =3D MIPI_DSI_FMT_RGB888;
> -       dsi->mode_flags =3D MIPI_DSI_MODE_VIDEO |
> -                         MIPI_DSI_CLOCK_NON_CONTINUOUS;
> +       dsi->mode_flags =3D MIPI_DSI_CLOCK_NON_CONTINUOUS;
>
>         ctx->panel.prepare_prev_first =3D true;
>
>
> --
> 2.56.0

Sashiko is suggesting that this change should also call
mipi_dsi_dcs_set_tear_on_multi. However, I do not see the downstream
init sequence sending 0x35, and downstream does use cmd mode. I will
look into this and see if the finding is correct.

Aaron
