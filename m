Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BD2606A33E
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 02:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlfP9N88
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5456610E2A8;
	Thu,  3 Dec 2026 02:07:52 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08E5510E2A8
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 02:07:46 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bb6057b333so70414525e9.3
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 18:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796263664; x=1796868464; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ARBJp4ErneWvzMUB/ML3e2eK+pFcYRZESo8b8DSm1/k=;
 b=VlfP9N88aUW3X159rTC1WFpP4bu+4DMeNiji4oKlEQ0GVpw2oOudBpFXtTxXn8Nh3d
 5MiAdIUzDAdzB4xTulp0pByopBLHU2Munv8gZOY/iuLC55Xt9fHZO93Yw2F3+Xwetz4g
 J3Q5PBeBz7dSvMGl8su33bvqjCTdnuq7ajg6LgamaQvy79UusNuKLhuXDeBm/S5NBHNz
 gOMb4bPPxeG8ICUNOuFAztMZ0nCRBcUgyu4wnk7VB4ZSQNUC9AeoBFu/FCkBoCQVNvs8
 ox4CVBb5piKDTfIRCyDsQniIACOdI5PNTLCVKEpaNLaJczBUswux3PEwRqPgjLFNgClB
 lE3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796263664; x=1796868464;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ARBJp4ErneWvzMUB/ML3e2eK+pFcYRZESo8b8DSm1/k=;
 b=PJHx2Y+qLLOeg+rOCi0H9SNYZZKxuGvx4l16ANikzecWLi64yJEjediKAnm/rQ0ZrS
 WUbON7bVGB+z+NtuiRNVOl3rUNv6yM+zzPYudTta7uab/knW8+8TKBNbHmt3RDWdyCaP
 2OAuZvCvSFdAexf6Nq5ol7GPw3YLn8NOTN8ujwP4DSxIp4hZUn3MK3AWVMHVKGMNgomJ
 SEl4vJw3EM5TW1XPq/+B1v4OXqoCxR427c2ipO5gsPh23KrX+6C9ChoZgO3DVLb2TMpP
 2ZMIkAzUtDkvQIsTsOj9RgF33loTe3oecZGG75ZYvNzmxEyCxAmJqNvY5K7j1KqpBwR5
 2sAg==
X-Forwarded-Encrypted: i=1;
 AL+hErHrIxZzG3dOD1Q3iRdWQPVpESUT63mIShYqfaCcMybT/FdKpNjEiSQWSUEXJVj1wBayqrZ7bUJbusw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+whONSVH0jjd2cc7e2/n+r6wWWRmJTC9p31WMmdwaZ6aTzPhyo
 QQCgxuDuans+pLgSMi2SU+X/HCScyFjZGxQPc+Pbrjua8FA2sRH0l7I=
X-Gm-Gg: AZFdTZfkRmxkcGsEVTFs44Uik0IWm+iiAvPpyj2CnzT7QvPi2XA4OzyVWjLtAmCcMIU
 kcggQc0basYSndVMNNsFLDhJzLIMAvKJXZVaBJiPQK4xh65pxfSFNxw8GM/3UCPmjHHf+1pCBvc
 W7WtGKyjcqfaPXgs/VX5TwLrYckwKGzK3ripKPJL41J1DIbondVHdz6iWrNl6UP+8TL5HRRUfrU
 JCd/qILJtj6QwSAKzpnVGEfobPdzqC73ictj1iQ4DD0dmNYr0JQI4MU8QUCTzijArXY9uhrDytW
 CRrmAG8u8zH1EKltjRrLCM9eJIIjdPvtMDqJmm7oKVNScyXjEorJ8gmr+u6DMEUpi3LFDKOBymh
 N4B8fDKCw0ZH02imbC2y7K/dgPQqhhzGpgD56NUKHl0DglTFa0l2sb+CMSpWa9FdjMt+1g3x9ak
 Pwu554KW9aMenvoXu31zhCjObFQL9OU7iSkv715d0UQxZXvstCaON0DaaZUZ6LTx1iGbPCBLbS2
 hDptr99F9R0Wp/F4iu7POwJsBsTV2K2/7qF27iwJu9exJ/l9VQ9j4VW9gUMFOlicXVqP6ySiHV1
 +wgcnaeNmYC38AVDOIkuzsL1a/Ba09ZwUNOpOA2krbpTQ6I7+YPfiLgMncsrWV279Inrcx+U8I5
 YBPE9PWIxeA4yHig=
X-Received: by 2002:a05:600c:a085:b0:4bb:7bee:5496 with SMTP id
 5b1f17b1804b1-4bb8880f04dmr868937715e9.13.1796263664374; 
 Wed, 02 Dec 2026 18:07:44 -0800 (PST)
Received: from localhost.localdomain ([193.207.177.62])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00df154sm34051245e9.14.2026.12.02.18.07.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 18:07:44 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: sashiko-bot@kernel.org
Cc: conor+dt@kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, gianfranco.mariotti94@gmail.com,
 robh@kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 2/2] drm/bridge: Add Rockchip RK628 HDMI to LVDS bridge
 driver
Date: Thu,  3 Dec 2026 03:07:39 +0100
Message-Id: <20261203020739.34050-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-246905@kernel.org>
References: <20261203013324.30650-1-gianfranco.mariotti94@gmail.com>
 <20261203013324.30650-3-gianfranco.mariotti94@gmail.com>
 <sashiko-outbox-246905@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 01:47:28AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Does rk628_cru_set_cpll_rate() need to set CLK_CPLL_MODE_MASK (bit 0) in
> CRU_MODE_CON00 to switch CPLL from slow mode to normal mode?
>
> On RK628F, rk628_cru_init() returns early after setting bit 4 in
> CRU_MODE_CON00 without setting CLK_CPLL_MODE_MASK.  When
> rk628_hdmirx_enable() calls rk628_cru_set_cpll_rate(), CPLL locks but its
> mode bit in CRU_MODE_CON00 remains 0, so CPLL stays in 24 MHz reference
> clock bypass and rk628_cru_get_pll_rate() returns 24 MHz instead of the
> configured CPLL rate when rk628_cru_set_frac_clk() programs the
> CRU_CLKSEL_CON13 and CRU_CLKSEL_CON14 fractional dividers.

No, this matches the RK628F CRU hardware reset defaults and Rockchip's
reference driver (rk628_cru.c). Unlike RK628D (which resets with CPLL
and GPLL in 24 MHz slow mode and requires the software mode-switch
sequence), RK628F resets with CLK_CPLL_MODE (bit 0) and CLK_GPLL_MODE
(bit 2) already set to normal PLL mode (1), while only the newly added
APLL (bit 4) defaults to slow mode (0).

RK628_HIWORD_UPDATE(1, 4, 4) in rk628_cru_init() uses the high-word
write-enable mask (BIT(20)) to switch bit 4 (APLL) to normal mode
without clearing bits 0 and 2, so CPLL and GPLL remain in normal mode
and rk628_cru_get_pll_rate() reads back the locked PLL rate. (Note that
hardware testing for this series was done on RK628D; the RK628F paths
follow Rockchip's BSP sequence verbatim.)

I will add a comment in rk628_cru_init() in v2 to document this.

> [Severity: High]
> Should rate_khz be halved in dual-link LVDS mode?
>
> In dual-link LVDS mode, odd and even pixels are split across module A and
> module B so each link runs at dst_mode.clock / 2.  Computing rate_khz from
> the full dst_mode.clock doubles the per-link serial bit rate for modes at
> or above 71429 kHz (such as 1920x1080p60 at 148.5 MHz), selecting half the
> required rate_div in COMBTXPHY_CON5.

No, rate_khz intentionally uses the unhalved pixel clock in both single-
and dual-link LVDS modes (tested on RK628D hardware and matching
Rockchip's rk628_lvds.c / rk628_combtxphy.c reference).

In rk628_post_process_enable(), the COMBTXPHY reference clock (sclk_vop,
selected via SW_TXPHY_REFCLK_SEL(1)) is programmed to the full
dst_mode.clock, and COMBTXPHY_CON5 uses fixed SW_REF_DIV(0) (ref_div = 1)
and SW_PLL_FB_DIV(14) (fb_div = 14). Because the COMBTXPHY PLL VCO locks
against the unhalved sclk_vop input before the PHY splits odd/even
pixels across Module A and Module B (SW_LVDS_CON_CHASEL(1)), rate_div
must be selected against dst_mode.clock * 7; halving rate_khz while
sclk_vop is unhalved would double rate_div and push the VCO out of
range.

I will add a clarifying comment in rk628_lvds_enable() in v2 as well.

Best regards,
Gianfranco
