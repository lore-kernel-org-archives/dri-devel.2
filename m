Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE65606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 00:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=ISXRkMiJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC53B10E6BE;
	Sun, 13 Dec 2026 00:11:07 +0000 (UTC)
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com
 [209.85.128.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC85A10E095
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 00:11:01 +0000 (UTC)
Received: by mail-yw1-f182.google.com with SMTP id
 00721157ae682-8b0dba37a7fso17492847b3.0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 16:11:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797120661; cv=none;
 d=google.com; s=arc-20260327;
 b=Tq78xeALet8h9QWNlw244pkEheagHxV5h7bWDFZziyDqiRUgngoQNNGvG0p5K4yx5f
 CsHVd0sGrc+78E7YWfqDDTzCqGRN7I9S9+m75pCTNg0xOKdaxETanRmubloRt8TfjpQH
 Tgo/CrRGEt0w3dwsiEHiAQk4Q4OLQqHV5QznIdA0kRNg6w9QGCOHTGQildJntYR16KQC
 530ebbKAnHT3KyMYZ/J5oeVm6okYkhYs4paDe17BooegWRywss5+KuIckdkfAFC1og3T
 faMPxwEa774xKN5Tp28ET6nt9Dsutvxnw4WswI6boNT37zlznVc9nGs7krR0H4tRVGeF
 FuBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
 fh=13JqJhA7Bq2ebMLTTOdZm4hX5lTG/TAcvbY4eoB0204=;
 b=mHL/GxRf2TyZUnqeY5Yy4YVvqM4SPp524h8v8ZM1oMvoIXThvqTNzO8aGU6HuWfhaH
 ZSE2tBgOSojZaN/E5z/HntIOQLcXBWvUWIQpLvkdtMi/fpOACvyM2+zliWLHJKuw0it+
 EMrXsqJvbLZ/ZNf3oYdztW/6SvIncqEEKWDQUzbtiOxxr6XM8/rpSFdyMkEqf0h71GaD
 A3cUpnKevL6Wd8JJaKMdwUWYFyfgCMadTZYufZ6z2ZVgNLA6ulrT9kByjZZRdVqcMZk3
 XfUIAK5sBRrXpQbI7BdfSzb2g67iDA7wg1XH8ZrLcCYxQSvbftxbAjSmmpYy89nbzUSV
 /LNg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1797120661; x=1797725461;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
 b=ISXRkMiJsTQMF38i5VqUwzamMTQEZh6+7glpU0fVTdkQJyClNlM1kBGrgjGjkvRYT3
 wZd+VsW/V+laVS3IaXRiEpqdmDyrHYaYTONcOxcVLdn7eKLOtHNlhXFMm+b95WJKF9yX
 mWpk6PoHGTbJzhcAfy3NxZgESRiQdSOaDmouD39FrJZGqk5W2Sav/99mKfhVG/I30rVf
 lF3aL570We8qcFmK63COfSVfuzyJw2zGREnPvR7bAfZcsdzD+CqHQ5MVplxu92TeC/sl
 27jRs4Z5OQE75gzYbV+ao1wk63z8cBoPH3iKMnL2vcVp62ZxCWLdSmWXeuANrg1pGx2Y
 XbaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797120661; x=1797725461;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=I7OpKlg2KEjizT33XRCqMYtbTEbDZJ+7RTD9pEPm3gc=;
 b=lHgmYwVBPLFDmqyZZtUxWE+m2cDOHQrnHuybB5OiduTPA6WfMaH5Eg7+PH42c96BL+
 n2H8vzlsMkrhMG08/DUtngyfEWQhd9MRBtsa3G4LymEs3pmlJM9oQ0Yr59xpBCvnYIMa
 qmUtTGN1leTq7Ky9SZ/4ROJ+EedaMXDsBKpTplAfz2I59zZgRWkX3cocFF/qWFJ0YRxk
 iXNoA2Q0/ea15N8yKl3cvY6LjV22HOTDHEI115fJ9IsRlrre5pwC62HkW0JzDoWOqHON
 OYuXjB7VL9ttPhTY3eHvXJb7Wq/wPCrXI2FTLHl5uVrAHuIuSptfHXkRQLTTnuLfzF6h
 9qjg==
X-Forwarded-Encrypted: i=1;
 AL+hErE57QesW2KAqvjqCKiguaGnklyVcXd3MtlBY3VrnPHgsGhewlGqQHyQSgX6Um0FGdxnPQJwUFMe+QI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFAy5MckEBiLAO5vkqxswWfh6L+2PsshW4bWHQxVljzDkGsk4YC
 JV4zQqa/2HSWiS15P7Ndqgjf3sFx+nGA45sNP6Rpg4clJ6+Ccu9hJ6EJcoJRWw+8f4AKAsvNThk
 Uj2Kl9IVfv/1TZ8X6pj8RiE9KwfijQVw=
X-Gm-Gg: AZFdTZcOQPMySWSGLchVuoTq5/JBDDrChmHIwEM4OJ6aISPh1or4gfgKIoScttYwDpe
 IMNGs1Cee0I8jCw2y+/SUgyEH8FIyOejs1dSBIHgyUc9gMFRL9R4XTsXKoCJi7cltH9Ux90BTOY
 L1Z235esZ/66nTqfIfKJHpmQz/CbE+j6TdC3xMhBseGNOK+n1TkE2ySHbCJvVlXL9+XJ+fircuN
 mFX0GFYtE/j4cx8NVJe4MDUGI2L5Y1Y5PEl1oACj5uZbJ7dOBufxjBPriEWwevcQ15GHmZk34G3
 rc7XvS3fPX69PFvPkSjgZNwCTTa7/ExoWjOrHONXDvKLgBMXGecopmeINkEHyvMfQCNsH227LlI
 8yP8WVvfRrUSMMtJbpSsbC32Z//CJqJM/SurUQ3pdJQxj68WnDRCqcQrHMfjf4xt6HWcCjQ==
X-Received: by 2002:a05:690c:6d81:b0:8b1:368b:391f with SMTP id
 00721157ae682-8b772760955mr11136917b3.61.1797120660667; Sat, 12 Dec 2026
 16:11:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 01:10:50 +0100
X-Gm-Features: Aa3M54pH6cKjaepHrXYnZrWUbFekFUpT-h89r_ytCVZsFn7RqKchrjKqAjqiEbQ
Message-ID: <CAFBinCD0DrA_pb8gGDSdNKDHDbXfUYG1eo0Si70pdFY7tfbaoQ@mail.gmail.com>
Subject: Re: [PATCH v6 05/13] phy: amlogic: meson-hdmi-tx: Add GXBB, GXL, GXM
 and G12A support
To: linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ronald,

thanks for your great work!

On Tue, Dec 1, 2026 at 9:13=E2=80=AFPM Ronald Claveau via B4 Relay
<devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>
> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>
> Extend the Meson8 HDMI TX PHY driver for the HDMI TX PHY found on
> Amlogic GXBB, GXL, GXM and G12A SoCs. The PHY is controlled through
> the HHI_HDMI_PHY_CNTL0..5 registers of the same HHI system controller,
> but differs in the analog settings, in the CNTL1 enable bits
> (FIFO enable and FIFO write enable on GXBB and newer) and in the
> presence of CNTL3 to CNTL5. On Meson8, the PHY node is a child of the
> HHI syscon, so the regmap is still obtained from the parent syscon.
> GXBB, GXL, GXM and G12A are instead probed as auxiliary devices
> created by the meson-gx-hhi-sysctrl driver.
>
> To support this, move the Meson8 hardcoded values into per-SoC match
> data (register init values, rate table and maximum TMDS character
> rate). The TMDS clock is now only requested on Meson8, the only SoC
> where it is needed.
A while back Neil has shared a diagram with me which explains the
whole video clock hierarchy. I'm not sure if I can share it, but in my
words:
- HDMI PLL is the root of all clocks relevant for video signals
- the HDMI pixel clock is derived from it (via OD1, OD2, OD3, VID_PLL,
VCLK, ...)
- ENCP HDMI feeds video data to the HDMI controller
- HDMI controller creates TMDS packets
- at the same time HDMI PLL OD2 is the TMDS clock which feeds the HDMI PHY
- HDMI PHY receives the TMDS packets from the HDMI controller and
sends it out over the wire

So my understanding is that HDMI PHY's TMDS input is still present on
the newer SoCs.
That doesn't mean that we have to use it at all: even on Meson8/8b/8m2
we can omit requesting/enabling it since it's implicitly requested and
enabled through the HDMI pixel clock tree.


Best regards,
Martin
