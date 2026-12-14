Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EEA606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tnPuJfoM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B776010E87B;
	Mon, 14 Dec 2026 15:06:48 +0000 (UTC)
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com
 [209.85.167.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 13FBE10F6F8
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:06:43 +0000 (UTC)
Received: by mail-lf1-f46.google.com with SMTP id
 2adb3069b0e04-5c39f13dde3so2816215e87.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797260801; x=1797865601; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HjLOiwk0ie6M8+w2un3xIPklJSrSY1hfHtamDhfUqQk=;
 b=tnPuJfoMPXwORi+PACRVymoTweR14bj+QGXba4OHKuDnnf1C609mCbZr1cRSwjsZQQ
 dxIZkkfmZ4Pnp4zic15r/gTAVRsZ6dD46dGyuGwe+Q/9CjautUJuUoWRKIxJgrKauxpW
 EBynjBOTBSNcIY2N4LgpfpmxbCemE32iJ8LJRw3Qrct4yzkXybFjAiTjsT0qHLJkB+Hp
 2t3AHhrNXbe2oBj1HBtwbdjlx34fW9JZi7R6PhoADCQSC/evtbNmn1xHdyigoxHpQ/6E
 h+LcaipKYkLtcrTmmB+mxyFu2v0o1KaSi0wNzWaHFQas1jsHkB1bQ8VSuTAnrrwuhQHD
 l8Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797260801; x=1797865601;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HjLOiwk0ie6M8+w2un3xIPklJSrSY1hfHtamDhfUqQk=;
 b=Cn9GiYI2Nt4D12LEAHSXRc0XPiG5qlZd+Do2Dn9JBx0NLozC4VZlwIW+H/833Dy133
 aR2kZa4ex3n45n2VbyHrsMzdRzLv9IgLQJt7wHpkO7TrJOckT7T9QxuqLNkm+TBxUhDM
 1c06bjA2yf17SSEkyinc82rDcOy1hz++rXTcfF5w3JShQZNHbLR2albWu0PJ1hwpN9Uz
 ABdYiSTR16huJZI0kK5NgduNHf9DrJaW6Xpx3ZE01+y8JQP6KOOrbmDLzbXVaUVUMFmG
 tAErz1gHfcZpZjTAJ39q6cTGALNvILBbAM79DjchAwh/Lm70HUC+W1LSeV8n5Nxz1hG6
 jJ6g==
X-Forwarded-Encrypted: i=1;
 AL+hErH1G2t1+zyYzInyaTHb07IhTMAw2q6HqM0UOtRjJ9p8jWXnjX4ZjiiLPfGe0HEVRruk9YE3ZWtfs0A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGEfjxIqkbHPgC86tRM2+bIOhxlkY81Or/wIAXpwUDpjJelR0Kk
 AKRsr5N+TGWs+huLaR7hE6N9yqMsMEqgXi0yW6EE0IoVNfdDEp2m9fxd
X-Gm-Gg: AZFdTZf4q4hiAr/g4uc185LJEuwsvccdOUNshHYQ0COzFpmGvBAbxoTfjt3qjScxdZB
 CoBZSm/7jLwB7MJPZNJo6nDx6qNRxe3RoHnA1zXY/WdApokOCt48htqQJJi7l/M7QIRKs7mBoK+
 QyzHACuhQEYConh6anYMpu4QuHahg4dNBM5Hyxh56zn/3OtvlOQcYt/mijwTpM1d86U+YgqTtOH
 Ir/fVQir/ZabE1i84m3IYMd6Rbt1rSCmNG3RzbwsWiltVL73WEvMfDImjQRrkYCRtzO3hQLsOJh
 d51f/27Y0CV+5/P78fQ5A+Hu+xzsfsh+x3+NnAVSjzkqCwVHKvSlZmIEruXGP4HDuQo4SnbOu+d
 dukF14q6x9Zsoz8sfMjnMAWhj07evSOgEFn5+br6aYYF5Og3YeNtMx70UcbWdqtizAQIKPKSBmT
 cSi6aJNosJT8A5Zy/rWHuxfnK7a5gpaHPP5xM4RVEoEkRuGOn4A0OLy20ejmzzPIunjTl1ETyyt
 B50SU7H7o5zUCyYMv6rEIXpG7pxtF+mToegquDm7v2LwLk0zxa3QvTTVTTelybksxg5ivXHShA5
 iF1edOZmble+htPPYzIub3mOn2VvgbKSKtGSsREXqt3yO/9+s1Arr0WwpmmUOqeBSRreUryOXM+
 PX/2IBVyFGmXHeXurSZsjV7TqQggKJuz9mfzI8OT31S1j+zH52dB4OHJ5+nW4hR9Dt+IzcrxN8r
 Fc0mqqkrz16xibjPqtWwetwI4Iy0KeqTZyMKBrohK9G9nb5du6uW9N
X-Received: by 2002:ac2:5691:0:b0:5c1:4beb:c7df with SMTP id
 2adb3069b0e04-5c5160fbc05mr1736980e87.62.1797260800693; 
 Mon, 14 Dec 2026 07:06:40 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51af8a2efsm1429174e87.20.2026.12.14.07.06.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:06:40 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, Rob Herring <robh@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/panel: novatek-nt36672a: Add Tianma panel for
 Lenovo S5 Pro
Date: Mon, 14 Dec 2026 17:06:20 +0200
Message-ID: <20261214150620.107790-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-268735@kernel.org>
References: <20261214143351.94173-1-gabin278@gmail.com>
 <20261214143351.94173-3-gabin278@gmail.com>
 <sashiko-outbox-268735@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 14:42:02 +0000, sashiko-bot@kernel.org wrote:
> Should mipi_dsi_dcs_exit_sleep_mode_multi() and the 70 ms delay come
> before mipi_dsi_dcs_set_display_on_multi()?

No, this order is the vendor's. The stock on-command for this panel
(qcom,mdss_dsi_nt36672a_tianma_fhd_video) ends with display on (0x29,
no delay) and then exit sleep (0x11, 70 ms), and the driver sends the
same. The panel works with it: it comes up on every boot, and the
picture was right after three screen off/on cycles.
panel-jdi-fhd-r63452.c uses the same order.

If there is a v2, I will add a comment saying the order comes from the
vendor sequence.
