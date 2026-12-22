Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAB1606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w5u1hhii
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F63410F0C9;
	Wed, 23 Dec 2026 08:47:05 +0000 (UTC)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AACC810FB0E
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:10:11 +0000 (UTC)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b931543721so463147a91.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:10:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797948611; cv=none;
 d=google.com; s=arc-20260327;
 b=ONyg+mkbL3HR/UW6omos+IgDpiP92GLC6pHEcRg6eWcAScq0jYVXCknPME0nfbAvvn
 SCkp9FHiXwewCTxdTaItq6o77Ec9emsn7iBTy117/XudCY+2XHjXX1m/WlxNWS8r+gbG
 c4FzZDTepdVhxyNFwvYsZhE7Af/Fibq2XLt+Oef960fzOdHV0NxNyoILQvR5DTMkCKLY
 ZFTqCTJXGWVKU3OUmSPKMJ0PxlJO5GJM2cFAUUoaW6O+bExlJnoo7fZsqscDuLryqBPY
 o7gIfkZrQsSB+banE3y9pesEUKpd3LMz0IJU2hRD7qSU1siYMetE/Lx046gU1KD7be2U
 nQMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=6p1WEiyFo6lu/ufbueWcFggtNkyK3rCqA0YG0EzuAhc=;
 fh=h0uPQDrUcALsfVpKeZ8BWOFSn3LClOPhe0AW6i9UIE0=;
 b=SuBfo0Hb9IzHA8EAaS3F9iByXP0lua4gAJHLVxyw8UdbDxX+tGA7LTRCcN3sheTRJH
 1ILSztS1FGXgAqj85iBBP4AfndvlwZDNMx6pyjIFinBULHIZZAY8aJsRyrzy5+2zO4Oq
 X2/X4Zc6VAIqOP8Y2MJMtpWxCT52Qm4nXPRRBRYtSawg8DhJj+Y1PNt2xEjsdcuXCEQm
 WwAWb3nOSxtvIOYz2XHpxV6Kg9VJ8vZE9OLvpzRGS3B6bxY48fW1U9xhzoyEaHHEXl5Y
 R7R+MKShXDSiAejIFZabFcLWaCCWWRRPgNL2oaX72iKnDZEZNeCnRCSPnpolz0YGuXfR
 CS5w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797948611; x=1798553411; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6p1WEiyFo6lu/ufbueWcFggtNkyK3rCqA0YG0EzuAhc=;
 b=w5u1hhiiyW+QuSAl1O7AlNhTZLNsg1yV6aZJ1h4slO67aMEul8FDay5+3KC373Nr1T
 ewoVQWqCPaNG/9aIQWSa97D2xODXhjdSBmTGqJubuNaEOyZZJ3L0sJY2Ab2r1cuFNzu0
 0FPMQRD2PBsxzgzWu/pu7bUaQrTg4xDv+NxswozT66F49XuRbhdN8PsvKh1fcm6CmOGw
 rNWoE4Wa6CQQNDkLZyT5IStBqtcIfKMgRshu8kAYqJb209VPaVobhKIxeFx6+/iSKRP5
 QqFgF0Cm7EWskJV4qDwqaVgqpTRWZKeClWXutUTD3wTDu2gIPUH3mkAIsweznF86gRCe
 hbLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797948611; x=1798553411;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=6p1WEiyFo6lu/ufbueWcFggtNkyK3rCqA0YG0EzuAhc=;
 b=d4QWindoLDPSib95a/1+awVVep1NtW6sXvbWURSMJ1TUNMKngsnyEZrzMtNJyYTSk5
 rh3cSIlTrb3OBYU3XuO98Fl9r7N3btngTtDvhb5bvNGeUbhD7DTYBgM/ReoAo9+rv2ld
 BzF+cvi8HFdaKajQvvXvXXaObUGir0WZ8kcq5+HIi80pyA58M17BAwM/l2XCicws+hMJ
 QDmWXJRZjAddCbQNq3w8JV8qUdS+Tbps0p7kXJVZxHJ4P7OUiRndGaT3MqUgHRgPl6A5
 XI0BJvRZ+vEqCtilPhFz/q+3hp/Or9qTB3km1US5b4z9m4OIY6tkpqIxi3KqfNYslrHi
 KZzA==
X-Forwarded-Encrypted: i=1;
 AL+hErEj//0M3b2zQSiuOujHOUuGb8hugLpojT1cmyPT08D7iKpK2S56ABLHLs22fKQdfs4OEqy4c5RVSl0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHGQ8d9EhY0LT9LRzKEhfT/PJ1ZHDENdCdiMGlx88J7yRoftCRS
 1SH99ps9MdMmpYA/bY7NUNzGmPwvD3cBcWjDxbRZX/yWULBfVA01H5IDZwHN0pgZt6Vpfi82qT5
 mPEXay8QP4oO4O3x49MXDu7D5AxtaidQ=
X-Gm-Gg: AZFdTZd8OocmIysHCmo274cC/mhBdcZjrncN4W8k1HxHmP3oztUVzycjtscIhH5xI/P
 88WehTtNxBT0gfGAS5Ml8VuwtuQeeqlDGi4Svfh+/muK3T5JakR0XrP2usIPe0oTjD3Gy6slLFc
 SH8iIMvSKa/tlQ9fiZbHiyq4asGpDad1iG/s9lenW/DCqCGH/NYI35x9IR8BGrOqENL/dfL3O9P
 BzUutJ6PL7BTYmmWFp+r3nTNT7MviVYYiHSthBv7SC4H0juBlwwBHbPcQBMV+6sjGMwoNidkhu3
 TJUzfgNbGyHusWQ5HR1gC1ZflaQdH6demFWSmw3hixJ0tAkaMK0cT0u3gmQ+QzMH5Ao2U8qgko4
 3JPNM6p57lxiJWIe59poOXNQxUw7Jn4zqKMs2NUkXW1wL4spThvK3/PxXgHIIf3MawW/7hQx/+d
 UoVj04+A==
X-Received: by 2002:a17:90b:39af:b0:3bb:7669:2256 with SMTP id
 98e67ed59e1d1-3bbbb7dc1eemr1803357a91.52.1797948610958; Tue, 22 Dec 2026
 06:10:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222120516.21812-1-lorenz.b.barta@gmail.com>
 <2026122243-talcum-violin-dc65@gregkh>
In-Reply-To: <2026122243-talcum-violin-dc65@gregkh>
From: Lorenz Barta <lorenz.b.barta@gmail.com>
Date: Tue, 22 Dec 2026 15:10:00 +0100
X-Gm-Features: Aa3M54pAQlGrgur42IsV2avuaea9ivAtdENI78oicEmpryGoypkDCGzweC-L8FA
Message-ID: <CAJMm==d-=sru3ZPO4KPyAy_YRq_6HkCojnhbyCnk=M6TUpkGyg@mail.gmail.com>
Subject: Re: [PATCH] staging: fbtft: align arguments with open parenthesis
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andy Shevchenko <andy@kernel.org>, dri-devel@lists.freedesktop.org, 
 linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: multipart/alternative; boundary="00000000000047d83a066339882c"
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000047d83a066339882c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

My apologies for the noise =E2=80=94 I found the previous threads in the
archives now and will make sure to search lore.kernel.org before
sending patches in the future.

Best regards,
Lorenz

Am Di., 22. Dez. 2026 um 14:39 Uhr schrieb Greg Kroah-Hartman <
gregkh@linuxfoundation.org>:

> On Tue, Dec 22, 2026 at 01:05:16PM +0100, Lorenz Barta wrote:
> > Fix alignment of arguments on the second line of write_reg() in
> > init_display() to match the open parenthesis and clear checkpatch.pl
> > warning.
> >
> > Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
> > ---
> >  drivers/staging/fbtft/fb_tinylcd.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/staging/fbtft/fb_tinylcd.c
> b/drivers/staging/fbtft/fb_tinylcd.c
> > index afa8f1c74..d58b12472 100644
> > --- a/drivers/staging/fbtft/fb_tinylcd.c
> > +++ b/drivers/staging/fbtft/fb_tinylcd.c
> > @@ -38,7 +38,7 @@ static int init_display(struct fbtft_par *par)
> >       write_reg(par, 0xE5, 0x00);
> >       write_reg(par, 0xF0, 0x36, 0xA5, 0x53);
> >       write_reg(par, 0xE0, 0x00, 0x35, 0x33, 0x00, 0x00, 0x00,
> > -                    0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
> > +               0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
> >       write_reg(par, MIPI_DCS_SET_PIXEL_FORMAT, 0x55);
> >       write_reg(par, MIPI_DCS_EXIT_SLEEP_MODE);
> >       fsleep(250);
> > --
> > 2.53.0
> >
> >
>
> Please look in the archives for where this keeps getting rejected :)
>

--00000000000047d83a066339882c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Greg,<br><br>My apologies for the noise =E2=80=94 I fou=
nd the previous threads in the<br>archives now and will make sure to search=
 <a href=3D"http://lore.kernel.org">lore.kernel.org</a> before<br>sending p=
atches in the future.<br><br>Best regards,<br>Lorenz<br></div><br><div clas=
s=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_att=
r">Am Di., 22. Dez. 2026 um 14:39=C2=A0Uhr schrieb Greg Kroah-Hartman &lt;<=
a href=3D"mailto:gregkh@linuxfoundation.org">gregkh@linuxfoundation.org</a>=
&gt;:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0p=
x 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Tue, De=
c 22, 2026 at 01:05:16PM +0100, Lorenz Barta wrote:<br>
&gt; Fix alignment of arguments on the second line of write_reg() in<br>
&gt; init_display() to match the open parenthesis and clear <a href=3D"http=
://checkpatch.pl" rel=3D"noreferrer" target=3D"_blank">checkpatch.pl</a><br=
>
&gt; warning.<br>
&gt; <br>
&gt; Signed-off-by: Lorenz Barta &lt;<a href=3D"mailto:lorenz.b.barta@gmail=
.com" target=3D"_blank">lorenz.b.barta@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 drivers/staging/fbtft/fb_tinylcd.c | 2 +-<br>
&gt;=C2=A0 1 file changed, 1 insertion(+), 1 deletion(-)<br>
&gt; <br>
&gt; diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtf=
t/fb_tinylcd.c<br>
&gt; index afa8f1c74..d58b12472 100644<br>
&gt; --- a/drivers/staging/fbtft/fb_tinylcd.c<br>
&gt; +++ b/drivers/staging/fbtft/fb_tinylcd.c<br>
&gt; @@ -38,7 +38,7 @@ static int init_display(struct fbtft_par *par)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0write_reg(par, 0xE5, 0x00);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0write_reg(par, 0xF0, 0x36, 0xA5, 0x53);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0write_reg(par, 0xE0, 0x00, 0x35, 0x33, 0x00,=
 0x00, 0x00,<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 0x00, 0x35, 0x33, 0x00, 0x00, 0x00);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x00, 0x35, 0x=
33, 0x00, 0x00, 0x00);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0write_reg(par, MIPI_DCS_SET_PIXEL_FORMAT, 0x=
55);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0write_reg(par, MIPI_DCS_EXIT_SLEEP_MODE);<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0fsleep(250);<br>
&gt; -- <br>
&gt; 2.53.0<br>
&gt; <br>
&gt; <br>
<br>
Please look in the archives for where this keeps getting rejected :)<br>
</blockquote></div>

--00000000000047d83a066339882c--
