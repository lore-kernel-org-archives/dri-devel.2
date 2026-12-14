Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF5EE606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 19:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsMnfdKt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D77E10EA56;
	Mon, 14 Dec 2026 19:03:28 +0000 (UTC)
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com
 [209.85.208.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C01E10EC2B
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 19:03:22 +0000 (UTC)
Received: by mail-lj1-f180.google.com with SMTP id
 38308e7fff4ca-3b04277e6f6so33758631fa.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 11:03:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275000; cv=none;
 d=google.com; s=arc-20260327;
 b=kbgjH40xDwYE36ZY/o1mKbluKpzSMR4WxcENOrLGYYxfrQ3IjqhCiwzgykTEYRelKq
 OYjpRDBjtFLk36LQqFC0AJohprtpjQy92hiQjBRY1waLUQHO5ro9lDbsKNNcqJYI/azP
 ntKeOBadMUGz+rqwBggTZFAqx12K9Y+I5DQiefWk/97s0rXnC7jsZLzAmMSEgGhntrVw
 t+CR0IM1tsTVQuhYVNVfN2RAGpt2sOK+c5QMQMq88/EqAxSCKBv54uNxTAi/4/kjQDt3
 3J/O22PciZZcTXmcm2KZN3UbbGuB5/zDf1j03n756DFGXc4quIzjtIjgy8fdXlrBednh
 5umA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=2Ft2eIaxZJzurDxRhS/amruH9XUcYFsq2/F7GPhNPDM=;
 fh=Jk2UXRwBPopaqvmjauXopafzbnPiV+QoVTrtLtcfDcM=;
 b=e9K3Na8eLkYx6NkBHkPA0Nx1wiMEmSdDJs/ElnDZt/LxrgdyWx7WmCTKBRNGANFI//
 CfUPAreyCk/FW3i2qkWxAWEv3Hdq5PzYKx93GM3o1dsRhrxLQtNNpgpN/CCm3UlwicUO
 i+0x2fA++TTmO/1m5GbVtzZ+em/iVHVgioT7izu2Ud/VebW0OXyyu033VQG147o2s6+L
 ufyad+pMJmvGKQ6FsdQif9I/M/bekiJMbs145w5YiZHG7tKxcFQ7mI6KfR01LYYLQnqS
 qODbI1lzweesmdzmtoio7ko8AIU31O2w9ZcJWmMu6UZFxDkVj0bsf1DiBbKsUH6y9m7g
 mEXQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797275000; x=1797879800; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2Ft2eIaxZJzurDxRhS/amruH9XUcYFsq2/F7GPhNPDM=;
 b=bsMnfdKtIyfLTE9pVwKEKscQAL2OxshXpTJOhPRpaMQlikxse+tNDm3vODlBGkjC6N
 GwLvsZVtoBZZVGY71aN2ox7veJ46KmDlC2oz18fht9iC7q6q/S+2ijdzaev8xQxLu2PJ
 WvVXA/cMy4q12/LFqaQVSWIio7+2wobxZv/AcGQiCKiYmew6S/xPHPzALlibSuj6wLzB
 x4cqc6vqwFKMFcPnpMyWzHneJTtgDr9dVHEyOCJF+Y60uB+dl7IHL5CdDBvYyLWXSEKH
 VdHgqeE6JhJovZEbNbloZb3XzjCPVm3VPzNxFm3s/NOVEEuAi8rWOKHr16xWtH/cmkNc
 EXdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797275000; x=1797879800;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2Ft2eIaxZJzurDxRhS/amruH9XUcYFsq2/F7GPhNPDM=;
 b=LSDyvHO3WaXxSkwFz3JvzHLrmCtH44frR09Iz5sujMynDykBdgCImOBa5QbR+VpGxG
 8zh53NwLPh/+K9yoK4wszdHOUIfeq+Siy/RK0kLjElEa/FtmRZa/INPFq9MSE3nno7mN
 ms4MOlIi/ct9S4sq2MKUjTrZ/sYs56r59zQ9qcDIo/2rFEomSkJtbFzL/tRmOw6Nw7PY
 nfvX0qotbuSzlyFfzf0LicwQg28AEIN/0mYZOC+NANH04Ey88XO9Hei1sNEMOUN19JYw
 VZKj4/1cWPe/w5XfcOIW6JC+4WIF/ZP/ZO9TGCyCD1aXhdkTUb6epat3Tf5jldoFTTC0
 hj0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHAItyjcVYNm9+HRClL5s0Ai+AOu8KxBLq0PRxx/ltnBWKOi6MBJVum87n++EFlIIvYxhiQa3AnniY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH6nb/Jwv2Lw3k8s5kgS5V+5yY0iSmTkQi+vVxJqEdPCkIr+AjV
 swbLx+0QqYOybF2dHYHbrjFAC7C9hQauqi7kPzva/OdNYB4vASXrW+BAmnOuKYOzBzvL4PARpvZ
 A/eMT41O10hbwedDhlJ97qu1DvIYb7+0=
X-Gm-Gg: AZFdTZdv3gc+MJ5Ihzj09t7Q48TdV3/mHPYnue15v+spNWckgAe4XI7uK7xQYN1iPM/
 quSfPn403cMaLo+sMYBLjArIclWUCj+71iAAfyoaOR4vAy0dOjZKcCvfZ9GclTCpIdil89Xma3c
 cH7EDexZdJDMl6qP8bI8ltNdJvc98vNNYEoCpDzSNx0QXqCtDumhpZ2judVm42lxEca1SlyV0uS
 x9ht7WV8WGCY83DJf3D/NzZkxllvNInR4vnbJYdje5wCAVuavgjYnEYI7Udf3jgN/fGqy+Nv3vG
 6we6ePcWHxtcxLX7e/fVbhP4ixzrsTI3itBTF/gOa/8cYz3PPS8rS0CTJPx6E4nOp8RxTMcvoyo
 nS0QyKUSK5IgHNownGMbqr66rBBLvNEfNkpTnWDBWbXFylvYmJPpXYcREqWUy3rDWueadHGoQUN
 2bGbf/zM3KzH7TwEVFwlKNM844b9UMnAqb9DudM73Po81TVw==
X-Received: by 2002:a05:6512:10d2:b0:5bf:b144:fcbd with SMTP id
 2adb3069b0e04-5c518968a4cmr2231353e87.42.1797274999974; Mon, 14 Dec 2026
 11:03:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206004740.25246-1-mikatammi@gmail.com>
 <d89121f4-b9cf-486c-bdf8-10d64ef5f03b@baylibre.com>
In-Reply-To: <d89121f4-b9cf-486c-bdf8-10d64ef5f03b@baylibre.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 14 Dec 2026 16:03:08 -0300
X-Gm-Features: Aa3M54oiqRBA5MxOVX-6TWOL2BohVFy7FmQU1gw2s2mSLMAhDWtbN6elAKHZoUc
Message-ID: <CAOMZO5CZLAWB0GO=44ivfyigaMTjHLcm1E9u1GYkiZOC3LF8eQ@mail.gmail.com>
Subject: Re: [PATCH] drm/etnaviv: Run the PPU flop reset on the i.MX 8M Plus
 NPU
To: Daniel Drake <ddrake@baylibre.com>
Cc: Mika Tammi <mikatammi@gmail.com>, Lucas Stach <l.stach@pengutronix.de>, 
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 Gert Wollny <gert.wollny@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org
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

On Mon, Dec 14, 2026 at 3:51=E2=80=AFPM Daniel Drake <ddrake@baylibre.com> =
wrote:

> > Tested on an i.MX 8M Plus with v7.4-rc5: jobs that hung the NPU as its
> > first job after a power-up, about once in a hundred power-ups, did not
> > in several thousand power-ups with the patch, and Mesa's Teflon tests
> > run through. Reproducers are available on request.
>
> I found this issue to be more severe. My understanding is that the NPU
> always comes up in some kind of random state, even on cold boot, and
> this procedure is used to hopefully bring it into some kind of
> consistent state. On my i.MX 8M Plus I found the best reproducer to be
> test_teflon's deeplabv3/0013.tflite test.
>
> Running this test on cold boot 90% of the time causes a NPU hang. And,
> critically, this gets the NPU into such a confused state that the next
> job run will actually corrupt random memory.
>
> With this patch applied, the deeplabv3/0013 NPU hang is eliminated, the
> job runs fine, and even when I caused NPU hangs in other contexts by
> sending random field values to the NPU, no memory corruption was seen on
> subsequent jobs.

It seems that adding a Fixes: tag is worth it here.
