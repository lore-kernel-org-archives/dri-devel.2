Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5A0606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKYhE4bK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 38BCC10E5FA;
	Wed,  2 Dec 2026 22:57:59 +0000 (UTC)
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 439DB10E5C5
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 22:57:53 +0000 (UTC)
Received: by mail-pi2-f9.google.com with SMTP id
 41be03b00d2f7-cdd9d0d40a4so3702300a12.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 14:57:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796252273; x=1796857073; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ep5P9+mJqb7GDrZ2UnbEtuGWqJ63fmlfkVF3YS/Ps54=;
 b=GKYhE4bKork6COjpNwO2rvHTSQXNfnUTif5D/QXgq0hOakMp4hjWtGk3+xcghgixY7
 tKdmS1gS7siKF0AMZRrMK8oXcbekNnNH7npyKEMfvvG9k0EY+c6dJTtjbcK5cYUW7lkp
 f48rNsVRO0RhIcIrlRWdqFq0KQsOhbnYQVszLEWFFQxrV3NQka3PJTUCKaKFS+UoCmbs
 e6ETBRpsNTULb65/B2gUUrZXBy2vUax0O2idbyrhlH6Cm9f4b84T7qq7O7FqkSfw9TAs
 08GMg34sgAlGakw425OYdpI7kmfUvBgY8ryO7tgJGVydfPo5HXjp7RvwvCvViJwPeJIk
 zh5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796252273; x=1796857073;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ep5P9+mJqb7GDrZ2UnbEtuGWqJ63fmlfkVF3YS/Ps54=;
 b=0SwFS+jA1f9bJrpLz48dz0BQirvTaK5B012ocwp7DxXmFZgwSrnjGh8Y5ZSl/E6P1U
 5nopeY5rpbP1mj5NzwklHvzlCBafV2GalL5WxKkGwShQEw6nqZm3XgS5z80KTJRlBe+d
 1pJ6U1pzk9V5cpqY/9F06QnhDAFfFXJl2nfbIlZwfE+0W/wDkPMmbfT6aHW6TLO/Ka3G
 aOHyBLywdvQIvjwKq2fRJfTqYS6kxpNPW0PfanqGQXno3yWbtPKKaGSHhvAQexGl2TVr
 TN13EEgsQC+69BLujroy2RuBUP+VfVGs59+1zlze6C+JaKXPR6mNXSfupgyoSAnzNAEm
 /AuA==
X-Gm-Message-State: APuU4Z/eijPDsKpOsWjUzJnowwjSMLiBYjjhCGvl8Ae2WSQDdjBg9bKr
 /Snu4CMHysREt1U1idv2RMeZAp+7T9VSTMFCAoQfu+PrN1/hSRpb2fjJ
X-Gm-Gg: AZFdTZc+59+8dTXnRmo2AzFvDW4R8FE97HwKX2GUJF6B2SJ+//q2L1gI116mVDNX71A
 xWPR70nbcUHxkXA+Wzyu88wYLxM96eZl/X1Gqqyd4k0pfCcy1fMGSO5/FMKVVTj+tk0kGmapwiY
 BeJHCYrhtqU0cNj48B/uD5o51PtMDzp/AIjsAXnu6y/0ML5Kh6KRHDY2SakJ5JMim7iUJW5SJwX
 zM2yjwBR1O1RdsOVyAmbzANnwAUw0XadO8+vkLsLqYSXAB03q2S25qYDUAF1CI6YnFaE/vChnm2
 VYbdciXC5lsGje0mTNc4MTfdw0ogX2StQyyeToSM4xukF+Vj8044TKRAsp7hd3dkY1bpua/a1+o
 lSI0EppAMRKzFDXYPObuQCuvbxBvgBYAHIQuZtHlnl5pcciEPwu/reBpORaEukQRZA62gIfg/cl
 FCcbA61zsKI4DtyhBnRwWesfYC6M7C8B9bFhfv9/KXNa5tvRVWmjCRGUVnB80c4UjsCp3XNHIcM
 d8Poxz6WQFTlpt6y3ppkN8QOQCpW3Mj+sjn9KXKV+1qgqFbyHs9enbfT3MLCOpG5icm+zUgVFES
 OFVdteB3cFMXoO54w8Swgc5R5aLHbINP+tE=
X-Received: by 2002:a05:6a00:1820:b0:8b1:1b86:71d2 with SMTP id
 d2e1a72fcca58-8c87bfa766cmr41579848b3a.22.1796252272712; 
 Wed, 02 Dec 2026 14:57:52 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873b27900sm22874159b3a.47.2026.12.02.14.57.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:57:52 -0800 (PST)
Date: Thu, 03 Dec 2026 06:57:48 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 09/16] drm/spacemit: add Saturn DPU KMS pipeline
Message-ID: <bc44c8f5-f864-4ec3-ae5c-d6ae3fa40335@gmail.com>
In-Reply-To: <sashiko-outbox-239612@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-9-ce6cf7988202@gmail.com>
 <sashiko-outbox-239612@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 12:54:45 +0000, sashiko-bot@kernel.org wrote:
[...]
> > +	/*
> > +	 * The event releases the next commit, which rewrites the other
> > +	 * command list and points the engine at it. Hold the event until
> > +	 * CFG_RDY says the engine has taken this commit's lists; the
> > +	 * interrupt then arms it for the following vblank.
> > +	 */

Will fix this comment in v5. CFG_RDY and VSYNC normally come in the
same interrupt, so the event is sent in that pass, not at the
following vblank.

[...]
> [Severity: High]
> Can spacemit_dpu_online_isr() arm and complete a_crtc->event before the
> DPU has taken and scanned out the new command lists?

Not a bug: a leftover CFG_RDY cannot show there. CFG_RDY is masked when
a flush starts, or, right after an enable, already acked with the
timing generator not running yet. CFG_RDY and VSYNC in one pass is the
case from patch 8, see my answer there.

[...]
> [Severity: High]
> Does calling drm_mode_config_create_initial_state() before
> drm_vblank_init() leave vblank enabled on the initially disabled CRTC and
> allow spacemit_crtc_enable_vblank() to race with runtime PM?

See my mail to Thomas in this thread [1]. I plan to swap the two calls
in v5.

[1] https://lore.kernel.org/r/e2c0b2c3-ee2a-44d6-ae2d-7e41beaee6d4@gmail.com/

[...]
> [Severity: High]
> What completes priv->a_crtc->event and stops DPU DMA when
> spacemit_drm_master_unbind() runs?

Will fix in v5, except the runtime PM reference: unbind cannot tell
whether the CRTC still holds it.

[...]
> [Severity: High]
> Can sdrm->priv be dereferenced after it is freed if an open DRM file
> outlives spacemit_dpu_remove()?

Not a bug: spacemit_dpu_remove() cannot run while a DRM file is open.
The DPU driver sets suppress_bind_attrs, and an open file pins the
module.

Cody
