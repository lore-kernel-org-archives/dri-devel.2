Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62DC606A332
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 13:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vXpNPFu9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FADB10E561;
	Sat, 19 Dec 2026 13:38:23 +0000 (UTC)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C768A10E561
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 13:38:17 +0000 (UTC)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso7048585eec.0
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 05:38:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797687497; cv=none;
 d=google.com; s=arc-20260327;
 b=hHBlPguy3xAeN5KCzX4xrFiD3EtHvwUObV2Kq4RYbwBJrPf1IRPvp76D3FmQZWRh1j
 2t6LyWLQnXESRmfhJAiG54dUiExAYhvwT+3UcvbqMUAuHfypfdvKDVS2keuBd5ClMGka
 q5IgShJwITa5o3PXIk0jUS8zBhvuJ6AmKcvX8PaoyIUJqb1YK3RM+qk4PoR1THnZ9qtH
 2j4/J4U1PnEAxh3iMc6PR3f9b3ZMfvwuZfFcdG3DWKzfAmi7l+twxhv35LHzQzehoW1B
 ngEphfrQhs9T0XpuSgidjLN9XhkcRGh0IFzKP1/k/VawMTkzuzk2URVX7RH6MRNrM3Jt
 3zZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=v1VY3h8R/SQnAxwy1jUD7ehmWuOqeLnssRwA6zHIQuk=;
 fh=3NDd4cXcmWMZyV2QGyTgYPa0fTiJ0xcXpopffcuPgdU=;
 b=BVxsRMqEY9zo/BGi9UplcynnjORTLi8iXln9G09pwnLCTRUz0uQ9FFLDcrB3KOY1XA
 hSA39Pwue/+oTwSazKmRLJbHM0/7RveLvaRTLlxqraO6xr8/37xIXu06meQy0LZ1M/NN
 mkB3u9V7UqEKA/LbbEewHtLcANsFZgRQ/rOZXIFUNB5MLWwGNrr+Qo4NvyA9rTnqsNxw
 748nYK+grx3t5cVNtvV+uE0FjGW5umYGnaTxi7puivTNItDnzw7T6xngLRrwNIpd6fqi
 suKam/cWaLQDLA91T7msqEfdzIAK3bWy3AMwGGYLg4PK9kwGmlJEIQrg/4f1IpMhCoMe
 bUKQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797687497; x=1798292297; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=v1VY3h8R/SQnAxwy1jUD7ehmWuOqeLnssRwA6zHIQuk=;
 b=vXpNPFu9Bevth0cfQiLcXnKN6+bQChFhrOv9WMeh/EHDNIeim+MW0jt5grbrYMN15V
 +X+0210f89g9j/hBoLggnIuVqDTOtNAn2V+aldRC5UutPeoetgF4uOJtj+/sXXc6if3q
 cDrUPY48MyPFeuy0UTV7ThMyrQt8K+9Qx9XgN7HfHvRLQTZTMOk4NR0kOT/DeZSSSpXm
 JqAjyU1yDfTPDvPsEulkfze6TxnIprgQN5YwdDCMjMK7DuJXNauV6jJ68H/ktTGyNrod
 qVFp46yS0lqErfcxQxRczG5mDmC7GlXIhow4/AQUsl0Foy9YvjVM0rm2+uN1Z2uoyJNm
 7osg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797687497; x=1798292297;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=v1VY3h8R/SQnAxwy1jUD7ehmWuOqeLnssRwA6zHIQuk=;
 b=IW7QXJZycFvLKiQsb+ScVDHRzVTqmvXLb9rp87osBg5CatmzrMg4MqIKcuBNyZ6sHQ
 Ojq40xbDnvPhxM2IM+HHLN+xI72h/Kw3XINJOj9LgrZ6IToGa7/un9eUbmg1U3VD8p4q
 3VbaXTRSfX64rZID9X/KfcUE+m8zc+fgZLjVty0TFXf+0XxJPok4plM6VlgCmBKdyVR2
 gYsw90AmyrwwOYMxSOUfXttUHWpZTKcMD1gKtxJTcg0TgIWktleRG/aZdhQf9ggE950L
 jKgD++OIFO5CZZrNY6PXROIi/678LKyUdoPow7aYIlAH4ptSckYT4GZvjsfjsk9DC5xN
 O+rw==
X-Forwarded-Encrypted: i=1;
 AL+hErGQ51uC5Gsb9QsvKrClywqVH6acntdupqEMnEN3vOHLoeyqnAniRpul8H+rVQQMor3qinoFFfCQ1Nk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGiboXlZFd83eSFIYE32K2+GygTvPhMtIfjX8uZfI02fBYUlQI+
 PLR/HQehYt6r3ccuSZq4jB8UnJaTjyvc81zDImHcpdauhENcuHQDoxFrRTilMoWQmrcTXjjj30j
 uVhstYNHIiHZCU5X6Fqh6R8CYjd+EuJw=
X-Gm-Gg: AZFdTZeuYlFKzbB0V0ZGF5O2t2EKrErNROJkzzyun4EnvH8CGxRH8BrgqeKsis+9Gte
 yD8vCdiKq9Or3H3uhh6vrXnoeaZH+sqXo1AVCzsYpApn4jVGS6fgPBybWXakERuMKsIohyA9EXn
 +nwbCGTWs+yCmByTRxM9cuFn4YpW1QwOM7VIe8415KkQ13EGqIsFPvjwl94bVLih1p5VGxBPjzx
 idwHRAL3mUw26Bf5MO1fuyJ5OCSWJ1V18T+QxIN31JnsysHjuZSkfi3Hbw4qUM0BWwyG3bdn84H
 IhCGSxGNZlCVEbbXEPR2Rnk9bmsc+U43PQWfAqzrSJXmlaqH3zwhaOVBw4WrAsK4elYYiRIlNb3
 2zIAbwsdMZJuhZDIx68pY1xR/nMDoSG5zG51eLmISa7C9FtgO2f5i/b/bW4vCDjfaaN9949Wv5s
 VdgsWc3F112YGWaNpPOqfjifDhvL3odQ5cqe42YipmmrrbSb49bac=
X-Received: by 2002:a05:7300:6d2c:b0:38a:3d57:ad5 with SMTP id
 5a478bee46e88-38a9cf41fc0mr2364171eec.11.1797687496875; Sat, 19 Dec 2026
 05:38:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-tegra-mipi-clk-leak-v1-1-92b329c6a8c2@gmail.com>
In-Reply-To: <20261219-tegra-mipi-clk-leak-v1-1-92b329c6a8c2@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sat, 19 Dec 2026 15:38:05 +0200
X-Gm-Features: Aa3M54qhVQBn8mH9MIxVlqwEugg7K3i1ZmBA6rAdReuk1VY3P8dEHvB-dNckWCo
Message-ID: <CAPVz0n0X7385BMjPerbSm8kbL7vyH+y940QK15_+D56mTxn0vA@mail.gmail.com>
Subject: Re: [PATCH] gpu: host1x: mipi: Release the clock on power down
To: azkali.limited@gmail.com
Cc: Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Thierry Reding <treding@nvidia.com>, 
 dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=D1=81=D0=B1, 19 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 13:5=
8 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> tegra114_mipi_power_down() enables the calibration clock to write the
> pad registers and never disables it again. Every power down leaks one
> enable and the clock stays on for good.
>
> Fixes: 15372d4be7f0 ("gpu: host1x: mipi: Power down regulators when unuse=
d")
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
> Found on the NVIDIA SHIELD Portable (Tegra114) by watching the enable
> count of the mipi-cal clock in clk_summary: it went up by one on every
> panel power down. With this change it is back to 0 after boot and after
> each panel off/on cycle, and the panel still comes back.
>
> Nobody noticed so far as mipi-cal sits under clk_m on Tegra114. A
> separate patch for the clock driver moves it under PLL_P_OUT3, which then
> stays on because of this leak.
>
> Tested on top of v7.4-rc7, build tested on linux-next.
>
> I wrote the change. The Claude AI assistant spotted the growing enable
> count while testing, drafted this commit message and ran the builds and
> the tests on the device.
> ---
>  drivers/gpu/host1x/tegra114-mipi.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/gpu/host1x/tegra114-mipi.c b/drivers/gpu/host1x/tegr=
a114-mipi.c
> index 49ed05d1a623..06130d453b9e 100644
> --- a/drivers/gpu/host1x/tegra114-mipi.c
> +++ b/drivers/gpu/host1x/tegra114-mipi.c
> @@ -197,6 +197,8 @@ static int tegra114_mipi_power_down(struct tegra_mipi=
 *mipi)
>         value |=3D MIPI_CAL_BIAS_PAD_PDVCLAMP;
>         tegra_mipi_writel(mipi, value, MIPI_CAL_BIAS_PAD_CFG0);
>
> +       clk_disable(mipi->clk);
> +
>         return 0;
>  }
>
>
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261219-tegra-mipi-clk-leak-069460561ad1
>
> Best regards,
> --
> Alexandre Hamamdjian <azkali.limited@gmail.com>
>
>

NAK

Existing patch sent 25th of Oct 2026:
https://lore.kernel.org/lkml/20261025-upstream-host1x-mipi-clk-v1-1-6bc6e75=
5b4cb@tsv-stahl-riesa.de/

Reviewed by me and Mikko.

Maybe you should consider checking LKML before sending your AI slop?
