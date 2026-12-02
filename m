Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BE7606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 22:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NlsLiI5x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BCAED10E644;
	Wed,  2 Dec 2026 22:53:45 +0000 (UTC)
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9784610E644
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 22:53:39 +0000 (UTC)
Received: by mail-pj2-f0.google.com with SMTP id
 98e67ed59e1d1-3b5aabaaf5cso509518a91.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 14:53:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796252019; x=1796856819; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KAIcgJzIaafuvKFnyiacFY0CuyMIr77NuVinkaGHd9w=;
 b=NlsLiI5xwu+3zGZqqoaS2Qf5bxRm6vOhNBBES+CBUmGlFkL/ZMYo4MTdjoic0m3G1J
 oISuHx9SdLfzS3URZcOv2EwQajq5saAoNlrOL8HlrJYJ61lBD1eaqQuLodAUzAvf6tGk
 WcLi3QDX39m0a2G8omLwq4Sr3ibH0GAK55b6ofiNsNnXf1Nv3dmNvvuRmTh2TAU7PsMV
 X97dIQe0dt9HdmatuwK8oW2i7bvXuAJqwnLM5QIQZHK8/xe/dEZWlNX1MbKGLqxfKCBw
 O9A6Bb2Me4UrV0Nrz1CXbWi96H8eZVBvLGbMDCuSsShgKIGBG+vlphHRw8vbEs4A/zvt
 mWOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796252019; x=1796856819;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KAIcgJzIaafuvKFnyiacFY0CuyMIr77NuVinkaGHd9w=;
 b=xXll1Z7cdIJWe0KEX0GUSActpEuuh11SOTySe916cXr1lP2qQgrEkAMsFbLEXGzMI4
 k6uCdVZqogV4BxVtprr1idhk8xUynkvOlorUCn4M7xSwjCCjOTEe8U2fuJ+sRXBv+BmT
 aGrlH3k0VCuQbXMRr/mgrdxNMvOHwW5HNZZkhpNq0xMsQktuApoL/sn94ajdhfbSFPst
 rJMu/o6J4nOkkur97lsfni46FyNZC5NfySEJhQ/CSb5XqaNp3uZzBbVig3aYTkLNEjxG
 27Tf4Q7kPYQ/L9zvFU3zpWLguw/K9sB9hEHphpUb9i/coRLDgZ/t6mtNuuOvF53Gb3P5
 fXYA==
X-Gm-Message-State: APuU4Z+IiGarhhyt4zYlcTTFs5C3n07/ntLTDFVZUzkBkEfTyxt+miBD
 DOcI8m1BVdLoJaV3uKYZvD0h4RekRpW4L6fEb/2qrKhYUwdAIXHtmrxX
X-Gm-Gg: AZFdTZeKVWhAjBQMEuJRBN8J/6pojbQQB1QXULvY+57q0Gn5LJ04/Z/HdaO3Aa6wDYP
 PE2FBwdIA/G7pINjHLyb4LzNJYzeJ35beY1Sz/2UQJPXqlMv7rc21HsjI3Lqh3mQyLTTSV+SjMo
 5jpDGvrjo5LKNrU0rSybLL6xnrmTyzYkKrzvmBGeIg0GZZ+6wR8IxGdqeBPZDZWcfrFgUbFtQI4
 JR9xZAOjRyCLS9GYsQR/Hbyipr93B2sdh36PYHs9RqTVpTMLiR2gTnot2la7r1SoZo6TlD5yI8s
 swqMgEleKoelcfMPMQsrXXR44pF4mj+DBTh442JnqpiAOmsk0Nr+oKxvExdeghwQoR5dD86BytF
 pKWSO3k/UzH0YSWjH1x6qNtYcVvEJo0JlJKmifbD+eQdY9crjZ6MOxEQpKiRtzSZmgCIRfDLO3H
 EP/gnip/DLhE/bHnmvcT3vCPKoLBwm+ZVOqiYK9rWRwQEUrN4KbNYGmNpDH7lLtkk88O6vXCuha
 n2hvmpX0a8uByo6c7rLiFvApawNnYYlGlo5XJlYJDyIArp3dNKotXN+tbFrWEtqI5AZMuQ89Bwm
 gsaReJrQ+cMXD+l/20yKkDhIB+K99kH5Vog=
X-Received: by 2002:a17:90a:c106:b0:3b5:728d:2d22 with SMTP id
 98e67ed59e1d1-3b5728d2f1amr12451554a91.31.1796252019076; 
 Wed, 02 Dec 2026 14:53:39 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7996864sm1163158a91.14.2026.12.02.14.53.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:53:38 -0800 (PST)
Date: Thu, 03 Dec 2026 06:53:35 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 08/16] drm/spacemit: add Saturn DPU hardware backend
Message-ID: <71cab97c-36c9-436d-9de3-7d4c39b611e5@gmail.com>
In-Reply-To: <sashiko-outbox-239607@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-8-ce6cf7988202@gmail.com>
 <sashiko-outbox-239607@kernel.org>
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

On Sun, 29 Nov 2026 12:49:11 +0000, sashiko-bot@kernel.org wrote:
[...]
> > +	irq_bit = saturn_hee_get_irq_bit(INT_CFG_RDY);
> > +	if (irq_raw & irq_bit) {
> > +		saturn_hee_clr_int_sts(a_crtc, irq_bit);
> > +		timer_delete(&a_crtc->cfg_rdy_timer);
> > +		a_crtc->ur_reported = false;
> > +		saturn_hee_enable_irq(a_crtc, INT_CFG_RDY, false);
> > +		handled |= irq_bit;
> > +
> > +		/* The lists are taken: the next vblank completes the commit. */

Will fix this comment in v5. CFG_RDY and VSYNC normally come in the
same interrupt, so the event is sent in this pass, not at the next
vblank.

[...]
> [Severity: High]
> Can spacemit_dpu_online_isr() complete a_crtc->event one frame early and
> dispatch masked interrupts?

Not a bug: the status register shows only unmasked sources, and the
frame that starts at that vsync already shows the new buffer (both
checked on the board).

[...]
> [Severity: Medium]
> Can an in-flight spacemit_cfg_rdy_timer_handler() or a late INT_CFG_RDY
> from a timed-out commit race with spacemit_dpu_run()?

Will fix in v5.

[...]
> [Severity: Medium]
> Does saturn_hee_cfg_ready() immediately fire on a stale underrun bit and
> race on a_crtc->ur_mask_armed?

Will fix in v5.

Cody
