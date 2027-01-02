Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044BA606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GubT8wPb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 679E510ECC6;
	Sat,  2 Jan 2027 10:57:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BB4B10ECC6
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 10:57:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 946546014D;
 Sat,  2 Jan 2027 10:57:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 368531F000C4;
 Sat,  2 Jan 2027 10:57:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798887446;
 bh=K8RU7jFYFdfWlHnd40llvALa6w0TgdT2dDp4RKYvDY0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GubT8wPbXyUysIVjKn/Omo1JzZQi3uThvYAN9uuzNGiRAqq1kJ92GEULUQ0q2rPDH
 VgPK/zUvFGx0SL8ng1SwLhkNMMbL9nsmtR3/anQls2OUxHNgyixsVqfEzS8dE//T0Z
 8M4K8Bja+Xop4uR8/67aC6MTmDhp0ClFvF4XMzVRR4y8lIFQA+Eyowir679SZ2Xj2R
 l+LM6b24RqgIPMlNkQk9zphox24sktGoTfPcNvnV2oX+PCINofOoBJ/UUt2mFkdO7G
 y8KqWnqOJT4ILpIQ/hMlxYyJ1sA4xdMTRPxbFaUkS0+4pUzASm4MKbZCg7pe3QDVhT
 aWpFaPQDbblYA==
Message-ID: <sashiko-outbox-295336@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] staging: fbtft: fb_upd161704: use usleep_range()
 instead of udelay()
To: "Aditya Dhruva Bhaskara" <adityadhruva2003@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270101185705.34878-4-adityadhruva2003@gmail.com>
References: <20270101185705.34878-1-adityadhruva2003@gmail.com>
 <20270101185705.34878-4-adityadhruva2003@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 10:57:25 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] staging: fbtft: missing mandatory Signed-off-by trailer in
  commit message
- [Low] staging: fbtft: fb_upd161704: usleep_range(10, 20) violates 10
  us cutoff
--

commit ddd871b8119118fed30ab576b2e6ec77d529a05b
Author: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>

> staging: fbtft: fb_upd161704: use usleep_range() instead of udelay()

[Severity: High]
This commit is missing a Signed-off-by: trailer, which is required by
Documentation/process/submitting-patches.rst before a patch can be
merged.

> diff --git a/drivers/staging/fbtft/fb_upd161704.c b/drivers/staging/fbtft=
/fb_upd161704.c
> index 7288140e7c3e1..94ae5bbf05477 100644
> --- a/drivers/staging/fbtft/fb_upd161704.c
> +++ b/drivers/staging/fbtft/fb_upd161704.c
> @@ -32,27 +32,27 @@ static int init_display(struct fbtft_par *par)
> =20
>  	/* oscillator start */
>  	write_reg(par, 0x003A, 0x0001);	/*Oscillator 0: stop, 1: operation */
> -	udelay(100);
> +	usleep_range(100, 150);
> =20
>  	/* y-setting */
>  	write_reg(par, 0x0024, 0x007B);	/* amplitude setting */
> -	udelay(10);
> +	usleep_range(10, 20);
>  	write_reg(par, 0x0025, 0x003B);	/* amplitude setting */
>  	write_reg(par, 0x0026, 0x0034);	/* amplitude setting */
> -	udelay(10);
> +	usleep_range(10, 20);
>  	write_reg(par, 0x0027, 0x0004);	/* amplitude setting */
>  	write_reg(par, 0x0052, 0x0025);	/* circuit setting 1 */
> -	udelay(10);
> +	usleep_range(10, 20);
>  	write_reg(par, 0x0053, 0x0033);	/* circuit setting 2 */
>  	write_reg(par, 0x0061, 0x001C);	/* adjustment V10 positive polarity */
> -	udelay(10);
> +	usleep_range(10, 20);
>  	write_reg(par, 0x0062, 0x002C);	/* adjustment V9 negative polarity */
>  	write_reg(par, 0x0063, 0x0022);	/* adjustment V34 positive polarity */
> -	udelay(10);
> +	usleep_range(10, 20);
>  	write_reg(par, 0x0064, 0x0027);	/* adjustment V31 negative polarity */
> -	udelay(10);
> +	usleep_range(10, 20);
>  	write_reg(par, 0x0065, 0x0014);	/* adjustment V61 negative polarity */
> -	udelay(10);
> +	usleep_range(10, 20);

[Severity: Low]
Should these seven 10 us delays stay as udelay(10) rather than
usleep_range(10, 20)?

Delays up to 10 us are below the hrtimer threshold documented in
include/asm-generic/delay.h and enforced by fsleep().  Calling
usleep_range(10, 20) unconditionally arms an hrtimer and enters the
scheduler, adding unnecessary overhead and falling back to
jiffy-granularity sleeps when high-resolution timers are disabled.

Keeping udelay(10) here, or using fsleep() throughout init_display(),
avoids this overhead while still sleeping for the 100 us and 200 us
waits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101185705.3487=
8-2-adityadhruva2003@gmail.com?part=3D3
