Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1812A606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=UHnKjrif
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68D2010EB34;
	Fri,  4 Dec 2026 15:58:24 +0000 (UTC)
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com
 [209.85.222.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A60110EB34
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 15:58:18 +0000 (UTC)
Received: by mail-qk1-f169.google.com with SMTP id
 af79cd13be357-94999a08973so91536985a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 07:58:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796399897; cv=none;
 d=google.com; s=arc-20260327;
 b=JQTz1HnD1tr0yetuJXzjWF4nGHJ8kIoknBlwLAoIFlu5PLLerX5YJfluitG2nG8id/
 eRHk/xj29cMBUuFB9c+JHCfcalKiEnY2eUa9pzRjNaMEDuaqxzYJ2b1saZfGTsnN4Vsp
 tur3ht6r+7PKpzkS8271o6QpNtjMz3a7e6Oa2aZn9pb7zLr/tH4E/SI8kQC2jC2FVElP
 jS1XaxEfQ8YrS68VQEOFf1ynKh3ai2mxQHquSUhXpX1AFyj54D6ESL+ytBhdLGPhzPvI
 ffa/FUXNnW7BnklkoHLfojcPUBD9c4Ab5p+itsZynppbpcCt2hoJCtK/vEYqQ8xhOxlg
 MBGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=h73f9aEw+lLquwUtAZ2q9x/SMIeJ6lNhk+S3JtxMcSw=;
 fh=OK8s2I8d/mUb31t3Yd2qop5DORBtZ22N+Rhd6MKUtxI=;
 b=ILOWLUT+X+lqsJ6ndJJQmbbCaNBw34/ZjwhuNa5HPF6mollu4Cylb3cjLZi+6kFb7E
 irVOgoXO88JU7L1bbrMV734HG0VzzKgbjMFo/Ky24Ly0NRDWAyP3gMhHNsRubmI34De4
 miw6+pws83pA3tWixBIjxJaV2OLXfO1y5x7t6cHZIVXbe2chxoZ85tD3sLB1SxuB95Yx
 PmFHIfcGUfmjj8L/pznNRdMPpZHMa58w5QKbUqktxpH25HBucKjZ9iigabHym33zNH95
 cHNT4nhdhAjZ/Iy8gBkieNCdHJ6u2v4zXUyIYF9nXJbFY/SktqDJSt+f68ZMIf9tQo4Q
 1xHA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso.net; s=google; t=1796399897; x=1797004697;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=h73f9aEw+lLquwUtAZ2q9x/SMIeJ6lNhk+S3JtxMcSw=;
 b=UHnKjrifqwpJmrTMHtAmmqopzvEEP3/lySibun16lkjU0/HRqZn2rgSNf5EkZmc1pr
 WYaydYS51a46wh1uo6/xKAIWsuq6OofEEV00XWxsuhCo1Gd8XJOuBZKllbQ1AtxCrEmI
 UUaJ8YLtKVrXEHh0JWPFjv0pWShc3102y43bnqKco4ipl71T6pcVeuuB+XgciiK3np5X
 IKmZJGHtr2/tlt59BvO+VoEsuiKqo47gQHZWU61qtwv75MViT1pyZlOvwbHCJvGeO8RR
 Coq9spVyQso14zwIam27+6WmWCBlDRQSjErIb3WO6bd9c3fOGwltObLb32BO/YT2Ha/+
 utdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796399897; x=1797004697;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=h73f9aEw+lLquwUtAZ2q9x/SMIeJ6lNhk+S3JtxMcSw=;
 b=OClkiSjRrRi51VVDwxB7t4LdpO+hOt0G21SM40N/MBkDYpBRxTPuUk2fvLBqt+h91R
 BDQO/A2vKOi9GZySWfsiCOBPdhQDs3qmcGcajxM/1lLQDGy0iKwMVhW4Pq11ijIMB37M
 7MvtqLcnHIeNajf7AOGGimkvdwDtaoJ6D8L8mbvOXWptZv0f3UetM1bk2H0iIEzsNpC0
 iKLZFNKR84IeoZtlAvTsQQv8XNqR8uyMnk9/9VuOwkgo6wy0YARX8Go+NPnRZlKwwvYm
 GjhjV17TCNVCYu8dCNtzvLoYQvdOhYmn3A06OqelJJGBmN2xf8wRvGT0nEtrEwyXhJa0
 PqrA==
X-Forwarded-Encrypted: i=1;
 AL+hErFEJWAK8u6NVAZ4yorkzub//PW80ZAwBB2PRLXUQVXS3sdIFAJqVLNx19jwCCrEXwGltF1xStZN3+Q=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/VqK2mP+yLPKhG66EaKsRwtnqKuFglibC6J8MRy7GidIZY7Ro0
 E/BCxQzcak8KGNVA2EdBDADxqxiJryR8r3/B7tpJwE7jU0OSSj+G18nl/uSxlfKF5Ntyh+SFKCo
 XcG66HWKCocXlfD2DX1tSeNNNGu5JfxRYGym32LZY/A==
X-Gm-Gg: AZFdTZck8ayP5G7992ll6C/wHr11arcK2NWz/t2DpT7/hSYPgmdlgq5SDl/L06D9Iq/
 BzZOHjm8MgSSc8XJFhafuHNaF9xXCdGmX1qe28PSeJaey8mzf+xDff0sNBpMcd8Is7W9GAszXGC
 FhuURF6ecsNGUQO0xG2Jfq7MurhDzuc5Ui6C3m5ohFo02iTzD6fqcJON90J3vwYtLZqnFMfsqKF
 jfbF6Hzq0bm3yRk21K8m+AgQLzfmcBP13qd6bztRLNxwRnBplr/RIRhZXEOANO+KfGV4nHr7OYq
 OKQloxoRTLq7paqYfS7j9/WMCzJTbWUsdngdyt4a/LXjV9rIxOIfUCP5O1oPbCp0Pbt9KfSl3FX
 rXWWWAn9MwcBefEY9NxXIAeiOU/dPREPXix3ssLQ8oPXXj7ASMysD6TQFbnk+kceRtjgCNc40u2
 1B341x/AaqPvi357Y6PfA=
X-Received: by 2002:a05:620a:2b8f:b0:93f:365b:42bc with SMTP id
 af79cd13be357-94a82809139mr350989885a.52.1796399897218; Fri, 04 Dec 2026
 07:58:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204133116.22874-1-tanaselorena3@gmail.com>
In-Reply-To: <20261204133116.22874-1-tanaselorena3@gmail.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Fri, 4 Dec 2026 16:58:05 +0100
X-Gm-Features: Aa3M54o1fTYB8sTwoUSkHsnZWyWatqCl0JZA3jlPmtjr-Xc3J7nOfS8MPqEp8xs
Message-ID: <CAPsqS2SmDa4Ps5AqkMyJUZi8HYn-vrxUA93M50cYb3REq-1j=w@mail.gmail.com>
Subject: Re: [RFC PATCH] arm64: defconfig: Enable Arm Ethos-U NPU driver
To: Lorena Tanase <tanaselorena3@gmail.com>
Cc: bjorn.andersson@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com, 
 konrad.dybcio@oss.qualcomm.com, linusw@kernel.org, arnd@arndb.de, 
 luca.weiss@fairphone.com, ebiggers@kernel.org, michal.simek@amd.com, 
 sven@kernel.org, linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 Frank.li@nxp.com, daniel.baluta@nxp.com, linux-arm-kernel@lists.infradead.org, 
 Rob Herring <robh@kernel.org>, dri-devel <dri-devel@lists.freedesktop.org>, 
 s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorena,

[added i.MX and Ethos-U maintainers to CC]

On Fri, Dec 4, 2026 at 2:31=E2=80=AFPM Lorena Tanase <tanaselorena3@gmail.c=
om> wrote:
>
> Enable the DRM accel framework and the Arm Ethos-U65/U85 NPU driver
> as a module, used on the NXP i.MX93 board.

Guess you mean the FRDM i.MX 93 board? Please name it in the commit
message when you resend.

> Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>

Thank you. I think you can drop the RFC tag.

This will make it easier to test the driver, especially in DRM CI and
Mesa CI, which use this defconfig.

Acked-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

Regards,

Tomeu

> ---
>  arch/arm64/configs/defconfig | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> index 331ff5827dd6..0565af5624e4 100644
> --- a/arch/arm64/configs/defconfig
> +++ b/arch/arm64/configs/defconfig
> @@ -1089,6 +1089,8 @@ CONFIG_BACKLIGHT_GPIO=3Dm
>  CONFIG_LOGO=3Dy
>  # CONFIG_LOGO_LINUX_MONO is not set
>  # CONFIG_LOGO_LINUX_VGA16 is not set
> +CONFIG_DRM_ACCEL=3Dy
> +CONFIG_DRM_ACCEL_ARM_ETHOSU=3Dm
>  CONFIG_SOUND=3Dm
>  CONFIG_SND=3Dm
>  CONFIG_SND_ALOOP=3Dm
> --
> 2.43.0
>
