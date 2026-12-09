Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C149606A6A4
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=djWoZI1v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5CC0112370;
	Wed,  9 Dec 2026 15:24:17 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D19711236C
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 15:24:10 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796829849; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:VjMNs5/1z2KSuSF8+qbxCsLMEzl0
 MuJyZ/WZfkq72ylXCGawQCxDmPX30nkmpnypGgkox3U7hIE2Q9Hjf/cK06JGW4Ueg9iPIw+aqJd
 8R7kx6VdJ/9UIaezx+6Iodd2aqF9v8dcfid5vm9+ToQzawKCWkxO9RM7qZrd0ZNYKnKiDCr0uTA
 JJm0G2RiRXNrVJPvJ78euwWHdegPRi75pNWxSlIyUbJ3cFeb99FXHy4POkWQNMHLDUXjkdcbwA4
 D7V3e5Y7nbZygSR5iCd9Q/gcEFHcL85K4X+gt6x5cflsWa+q+G39suqE5DqnyYFAJaactgAWxQX
 0VI9U5ZGpjGMmA==;
Message-Instance: m=1; h=sha256: JiPAG7WEBL9kPdq0WyRr3ggYNakdOeQh/q7UrI2/TOc=:
 1mMiTsvFFx47rb9G1bbLmJspIGnltJfk3VUhule1t04=, sha512:
 1JjxHsbyMoGpf6hjxscgdMiY9Gz+nNGZAgijcUSh9/fPRp7E4kMJIIrsHRpjf9BUmz38a2E1g+J21TrvDD6vAw==:
 iJHw0UVhUvhOeOpAcw8anqZEyYlQUyGH30Uw+a8PgSapvlYZIxWDUDxxNQTJf6qNFgUr0FWy8CJ28Mx4Mtl5Gg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1796829848; x=1797434648; i=deller@gmx.de;
 bh=RWNyDLATYYwJveaXb0/fd9RlM8LHMsNs17jPQjBz4zQ=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=djWoZI1vcS62Wr1Kf1rPfgsPEx62vjeFngZyglefFYFRw4Owh8GDKYtqFiPJK/v/
 S17ojMuIfwG4dGvYDZPentyAldN8kkWOf0fqWACQ/T51U5vQWRNgBZa7M9f0N0fbE
 lYbA2G8DVhvGfEwPbhUoCr2mM57Kk6cPNp/txWCNxsO4qWGBbJqxgIV1oxlbwApME
 jEW29mMYZw7bVL8xkq1wYySWR10XUuu/h26ihcj9LUUcL6Y8Nc5Qc0MH4/4gCkEIR
 plQ1y5FRhg90q3z3FFLV/TtDgVBUqnvbTCvdBMZXazGwx1nls0GkhoolhC8Qr+lj0
 G7Qt+gx7qfzqBaOExw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mlf4S-1yJxgL3l8E-00dU15; Wed, 09
 Dec 2026 16:24:08 +0100
Message-ID: <4d41e23c-64ec-43de-9b9a-0fb5e3035a4a@gmx.de>
Date: Wed, 9 Dec 2026 16:24:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: ssd1307fb: release PWM if panel initialization
 fails
To: Yige Jiang <yigejiang86@gmail.com>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <rc-b1-20261110-vc-112-b07bbe936b75@gmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <rc-b1-20261110-vc-112-b07bbe936b75@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Fw9haZECHC3H+3Ko6WLsPfGMnX3JTIJ0I7gNC36hG5xhU0ygtEV
 PVfEgH1dEQnvxJQW1iDWRgmWt4hlQMgRy98X04wwH0uIOLHlaXkOooQVahb/CdOy/O/UQh8
 ZSt9s+ZsEVDCD34LWKaAkT1xWdBYcFMPf61e1UHsAFaCrZD+lnBoz3hBPPfTjWzqLCD0IWc
 aNsSyq6/4tZ//9wUH4Usg==
UI-OutboundReport: notjunk:1;M01:P0:5jV7ZA4LeYs=;tpaKFSoW+9lPh4NkqcNWYy79tZr
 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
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 14:35, Yige Jiang wrote:
> On the SSD1307 variant, ssd1307fb_init() gets and enables the PWM
> before it sends the panel init commands over I2C. If one of those
> writes fails, ssd1307fb_probe() jumps to regulator_enable_error, below
> the pwm_disable()/pwm_put() at panel_init_error. The PWM is left
> enabled and requested, and its references on the PWM chip device and
> module are never dropped. As the PWM stays marked as requested, a later
> probe of the display can no longer get it (pwm_device_request() returns
> -EBUSY).
>=20
> The sashiko AI review bot pointed this out on 2026-09-26, while
> reviewing an unrelated ssd1307fb error-handling patch.
>=20
> Jump to panel_init_error instead and drop the now unused
> regulator_enable_error label. pwm_disable() and pwm_put() accept NULL,
> which covers variants without a PWM, so clear par->pwm when pwm_get()
> fails instead of leaving an ERR_PTR() for the error path.
>=20
> Fixes: bbc79089ae2b ("video: ssd1307fb: Add support for SSD1306 OLED con=
troller")
> Cc: stable@vger.kernel.org
> Link: https://sashiko.dev/#/patchset/20260926-fix-fbdefio-error-handling=
-v1-0-a94810b6e263%40kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
> Based on linux-next next-20261109 (630059a5a632).
> Compile-tested: arm64, GCC 14.2.0, W=3D1, CONFIG_FB_SSD1307=3Dm, CONFIG_=
PWM=3Dy, CONFIG_COMPILE_TEST=3Dy; baseline and patched ssd1307fb.o, no new=
 warnings.
> No hardware or runtime test was performed.
> The path needs an I2C write error during panel init on a solomon,ssd1307=
fb-i2c device.
>=20
>   drivers/video/fbdev/ssd1307fb.c | 7 ++++---
>   1 file changed, 4 insertions(+), 3 deletions(-)
applied.

Thanks!
Helge
