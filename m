Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D2F606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 08:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=q303yRAm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66B0510E8ED;
	Sat, 12 Dec 2026 08:27:13 +0000 (UTC)
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com
 [209.85.128.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3EC810E9A8
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 08:27:06 +0000 (UTC)
Received: by mail-yw1-f178.google.com with SMTP id
 00721157ae682-8b4d07494b0so15153287b3.0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 00:27:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797064025; cv=none;
 d=google.com; s=arc-20260327;
 b=VCHtvGxWria/1gtfrmh3jW71Spp+VExx4LSgfTTWSr06sHpIHN15hqhrLREXqoZT1C
 EZNwb9sTHvmuZD2HyEuzXUq2ecXM2Iy3mrv8KMTTc8OgCiD8DYWg1E63rTLCXa33jE8A
 qjbwkBU+/+bduKfLbu959WgsjALKllXl7TX3b+GFKNH4aH64CPdZDgotpEO1KJ7OcEzy
 OZ+ib33hXTsR76MdXqEpQed0iiQfOUwrHvGZQ2Ag2AtGRJITNKDuqsZT77BR3bjPJjje
 cAKdscKAXwrwzIzamucv15lsFqbcsRA14SDdAJlMk11a9SD5gsUgiDm+p0iBPdoBTTg3
 QngQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=a2Y/66Jh2eG+nlE+VkxRlDlVDO6C/4/0EIbj+J8Fir8=;
 fh=YKFB1mv96To+WSDRKgtp0ApmGrCuDwgqSR5FXo2mVNs=;
 b=npzhXSZAjDzvpaBGaFcZiDWyN99sH1meZFX8CCC9/2ZqvVWz9Sp35/c7UWUQNw6RrH
 OqPii2HTbg/8QiB40eRe+qvPRHyItcLHIlpiLvohcWAmZaEWNgwO8UP0hCz3QvqLY3V2
 BXTceOgd1Y8oH0DqugkrhZln2WeYxxGc723gHGQQ1Yf0jA4qKgpz2C+x+a+rM3796AJb
 J0Gm+klhVlRkk+mKI+lhPEwob7kkzdxytyIDgeuGO1kVqngdwGOQkv8Ydz1XazHvhHda
 gsQooRgyomKnQQf1rfw0hvkiJLeMz5g0+G0Atsfy1ji1uj/de8jjETWosB+eVxO8tU54
 ut8g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797064025; x=1797668825; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=a2Y/66Jh2eG+nlE+VkxRlDlVDO6C/4/0EIbj+J8Fir8=;
 b=q303yRAm30F3ynjtxzUx1IVhRwC9gBb7nJlsu6cmwO7v4uimrxX6BgAU72td7WIe3e
 aYMc/xgzU+1ylxXJDVMO4PWVqqkDwUAf6/wUtb+QGzX0MlwZ5VHE5ti8+1w0VMVCRvCw
 wVr1c7TZ0/dGKdZitiLjD/FwrnMkIMgiyNmgEYku+Sh/1Bly4UJhUfBIrpfADwiP5omX
 mY6c4Mn51T0L9avwQ+xO59rme7OXW/tpmqEvJbRC77c73Mtnfvvyi9Fb1NEKtiFdF9z4
 d04PdwowR42InMjNyXfqTrmoe9aLj6Nn6eDl1qkrxyOWPk5/ReaK9PDtRyjANAM/arT4
 o2ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797064025; x=1797668825;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=a2Y/66Jh2eG+nlE+VkxRlDlVDO6C/4/0EIbj+J8Fir8=;
 b=F5Uwv+y+o4MS22Ymvaa/vrxJibfAd8oH4LJbSmE7hJmBdOnvZtZkF1sqn9gVWhFNVU
 xshhMN13aMNypmv2XV23FZEAoZtKp4e5QQ4lYJ4folKPi8QRgt1SnJwCdribG9WVNIPm
 ufTrIBgEBpZ1qPlbA2C4J3S8J4OX/P7YVWtJk5Dq0s/r4yS2liramC4HVa6G0/h1jBwV
 K9i1WblREgQBKOa0Bnq92QrIvl6yjc0YfNYj+iVzCy8XTaYpdJR05XKFMw49Q/b21wE+
 UYIjuzsuuTqiO76H7IiLSJfMvqV60QVFdsKrIU/mwv4fNDeVqDgcomQMJpsAHo3a6bfL
 JhHA==
X-Forwarded-Encrypted: i=1;
 AL+hErHg0Wo6lp+4VqzyeilHcgwJWKhrJxcVZZphREE+BFs3jQ1r2ktnD0g+yyeU8Ihe4bmePNvEA9FbpNM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHdZ6MXHfUoT1Wlekq5PLqGqgMG0RAdjWoIfXWC+6xtuLxkBRh4
 bOCxHLXkUPhVqEGYqkKjhSh8YBu386D98JGRyYfoDd3Bbxu3nuOubZ6mXnQdVDf9IGJWLU0O6dq
 7slLcnsPy3P9Csc74JpCUvD3Qig4bl2w/MK9J9pQC1w==
X-Gm-Gg: AZFdTZd6XluP/47+gCzQ//QDe55Jrcmak9DvxX3QwSjhG6AUuQ/+ZmEWBPyIDHREBCZ
 oZTy8sY3kxM+Yhj+01/zfuYD8brkCm8Nae7QBoWHTzd0XOwygMl7d6KlGuLI0LdeNxw2lSPa99v
 Rk3XPMPyIIgbB8rbjjHR/okTVuE9KS5Wbnb+Y2baWBGB2HNQIzhgQzmN5HLd0jTb4Uf2Cq9yjiy
 BtQLvjD7ZFxaqXgMPb8+rKrIr5zO7+Imdaq3ipZ94grxMlMowVJMmcDtDf1sJXKWB3zbvi5QU0z
 IQHHM+DQICwPV831XP2yst1nudP9GRsE5cNu6MfrtUEKKqRTVRKuoAoEsdcskko/CV3XYeNbd3x
 E0QSxYEPck7hPub26l2f0syh7yAO2xqfAC7pR+JlC3A==
X-Received: by 2002:a05:690c:6989:b0:873:5c6b:a321 with SMTP id
 00721157ae682-8b76fd70ab5mr6105157b3.27.1797064025404; Sat, 12 Dec 2026
 00:27:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com>
 <20261003-dpu-quad-pipe-fixed-v1-5-6a6a00917b71@oss.qualcomm.com>
 <e98e398a-6260-48db-8755-55d1f9498d61@oss.qualcomm.com>
In-Reply-To: <e98e398a-6260-48db-8755-55d1f9498d61@oss.qualcomm.com>
From: Jun Nie <jun.nie@linaro.org>
Date: Sat, 12 Dec 2026 16:26:54 +0800
X-Gm-Features: Aa3M54oQA-jPclfEAu_VFwCNTdz1c4qFdUeVRPdGfED01a7Qlk3bsf8Z_mEbcpw
Message-ID: <CABymUCPV2BLLcpBrM=KKjZnmKhO-nbUvGhztKfq100H6ykd+kw@mail.gmail.com>
Subject: Re: [PATCH 5/5] drm/msm/dpu: enable quad-pipe for DSC and dual-DSI
 case
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Sean Paul <sean@poorly.run>, Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Vinod Polimera <quic_vpolimer@quicinc.com>, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > +     if (topology.num_intf == 2) {
> > +             if (dpu_use_virtual_planes && caps->has_3d_merge &&
> > +                 !topology.cwb_enabled &&
                          (dsc ? (caps->dsc_count > 3) : true) &&
> > +                 (mode->hdisplay > 2 * caps->max_mixer_width ||
> > +                  mode_rate > 2 * dpu_kms->perf.max_core_clk_rate))
> > +                     topology.num_lm = 4;
> > +             else
> > +                     topology.num_lm = 2;
> > +     } else {
> > +             if (dsc)
> > +                     topology.num_lm = min(2, dpu_kms->catalog->dsc_count);
> > +             else if (caps->has_3d_merge &&
> > +                      (mode->hdisplay > MAX_HDISPLAY_SPLIT ||
> > +                       mode_rate > dpu_kms->perf.max_core_clk_rate))
> > +                     topology.num_lm = 2;
> > +             else
> > +                     topology.num_lm = 1;
> > +     }
> > +
> > +     if (dsc)
> > +             topology.num_dsc = topology.num_lm;
>
>
> This may not work for Eliza, which has 4 LMs but only 3 DSCs. Should
> num_dsc be derived from the available DSC resources instead of num_lm?

num_dsc shall be aligned with mixer number. To address your case, above
condition should be added to make sure DSC resource is enough when
quad-pipe topology is decided.
