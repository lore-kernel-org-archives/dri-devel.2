Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA097606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 09:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=nfj4q9N8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DB8810E284;
	Sat,  5 Dec 2026 09:55:48 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C327F10E284
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 09:55:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=YJfj3zFV1NaKCMGtNUiTZ8iCjGrF3al7EAfLRKhSHdA=; t=1796464542; x=1797674142; 
 b=nfj4q9N8HAUllHqdqsosgLb5aDO5d4B3Y8K1numCep+tBOfRg282ScRGWyB809s0MMH5N1rKvxD
 +mou+UmJP8gYtanVtTtAPQxcjuNah3+vwIeF9FaM2HeBbHtZTCjXZGGR7Zs9gWwE5TrWLWvmuySVY
 hn96a7F/wEIHHutAcIzhoQgqiNlCdtCbumhPLDpzfls6UdxCp96jNrNLt6B3APoL17PyjVNLEPeJg
 jZYQmo3K3s7f12iAXDr/8gFnrQ5uOVOEYBtpvxyOgD5pnoskAf9Wb9yJ9mEOlouCCZx2NQ6LlKgJg
 xc2/e1eQh+A3hIF0yCFTiKBUgw2godR7X6IA==;
Date: Sat, 5 Dec 2026 10:55:28 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Luka Panio <lukapanio@gmail.com>
Cc: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com,
 pavel@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 deller@gmx.de, griffin@kroah.com, junjie.cao@linux.dev,
 mitltlatltl@gmail.com, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
Message-ID: <20261205105528.33771db4@kemnade.info>
In-Reply-To: <20261205005118.884885-3-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
 <20261205005118.884885-3-lukapanio@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat,  5 Dec 2026 01:51:14 +0100
Luka Panio <lukapanio@gmail.com> wrote:

> The Awinic AW99703 is a 3-channel WLED driver with an integrated boost
> converter and 11-bit brightness control over I2C, optionally combined
> with a PWM input.
> 
> Signed-off-by: Luka Panio <lukapanio@gmail.com>
> ---
[...]
> +
> +  awinic,pwm-input:
> +    description:
> +      The PWM input pin is connected and its duty cycle is combined with the
> +      brightness set over I2C.
> +    type: boolean
> +
Hmm, shouln't this be a type object and a phandle for a pwm intput.
But no idea what is a sane way to translate brightness input into pwm
duty cycle and brightness register setting.
The driver can just ignore that for now.

Regards,
Andreas
