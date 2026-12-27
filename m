Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D2D606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dU0uv74d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67DAD8984C;
	Sun, 27 Dec 2026 17:52:33 +0000 (UTC)
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com
 [209.85.167.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22C3410E183
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 14:21:04 +0000 (UTC)
Received: by mail-lf1-f42.google.com with SMTP id
 2adb3069b0e04-5c5c708750fso2293003e87.1
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 06:21:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798381262; cv=none;
 d=google.com; s=arc-20260327;
 b=nD7Lq3oKp0h2UUPcTHnsN1QDbkoBlksWwFM+rsoJhfX6qDJXu4MWzmQYiahywQzulC
 R4DcLwBSiOSXH673GKje+to5KcIWB7mjiD58ff3Azelm9GO5AQVCjE98biqDPVg69t/v
 anVETt8fthx+CSrwxCsKBTz8GJk5sjU0mYzywsc/2lGGEo9G/0klqDMh4QsBgxXBPnFz
 GxtGqW+atIZwffLj/pRnUAXtjpOmVSYA+fFrHlKyg6b57wccGfLR/CuV4/yivHFL1bmO
 zhGk5fpm74n5k8NEXj+dGQNPP7ZzaLY4VPuKsKfiOPQuSO/qcvbGm5NixF76Is4Ya8K7
 EVDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=F5j3/Dhht/vPzgGxX57U5+NrUTVnESpGE8FQSN+6YUI=;
 fh=QvIKtvC95qpE6dwRcHnnpC4UTJcGu6x24Mut1jQXNso=;
 b=WPDirE45NkqyhTCW1GaDTPYuqQqV05bgCQ2FDxTcbitbL8mLJV98gZUBfvRBTcWKba
 n62s9+FFt8q+gxVFr3hOXaI743bLCGUSDVu4zAdi30Bp3HW7Ilh+jJLxN7bufqIoY+S1
 YLC5ir7fASy++3hnB07jo2MlIj4uU1hqXXfd94at++AZcmNqmqIrT76mIAwyrv/P8MPb
 lL4LVke6K1VO1BNAZfEdUHgNTApcNCWzWLr3KKjZL1u7BW1sUtG5AfRnuRdOR6BAJxhH
 SzdPKPBA5DPBq1Leuh+d5G80tlzW17Cq00hT2MUiKN0jAYFnGfvtaGGYutcTN+nqV+ZZ
 6Waw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798381262; x=1798986062; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=F5j3/Dhht/vPzgGxX57U5+NrUTVnESpGE8FQSN+6YUI=;
 b=dU0uv74d4KNIIcfWD7N8P2q/JK4PN4wV69ojTCQwa0fPr7UqqcD0Q0DfafkGkBejkQ
 EYsi+NLnWxu3y6cShuV4SEbABwhLrhBDC+YKYQQ+HybhgxTXBLrgH9jNoq2+AHu9N2vg
 6tEvCOSGuCexTnqyolBBWBKxxczDEkY228iad8o3txCkBI6QBf7OhEIaeY1ioYJtLMqR
 eu+62zOvYumj8jVXJHya0MvE3tMfB0i5j5EFnO4C2XnfYyNl/PN2qbHCut2TJhXhJ9FB
 vJnikIJOofq2BaMazP65vtbU2bHVIGxYiR/UP5ffDTw35yzIvnoqES6gTP69yEkCtNFa
 XWBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798381262; x=1798986062;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=F5j3/Dhht/vPzgGxX57U5+NrUTVnESpGE8FQSN+6YUI=;
 b=GHk1gJBfI8lzBc1KoT+O3TWgR9sibDefkPBR/10RIWmXUxAa5BGb0RGsl99N+9zNAn
 wcKw5p6CCjxPXG21us4AYA5updwennKMSvbFeyOYvHSmGw+DPXUmcCsZk9ZWi+Q/StZb
 w/YXt+aY6Qqk7nw+Qe0+l2dboN+EyAqFFvMp31sopUDPOfFEmiZNpBqsxT3aVccY5jOh
 dPsjy2lB1DGLNXGY96UW+Cy6BZCyPWowbXONHY83JAXUtJLaY0GOy4N6sZyQgv4lVpDi
 YzGbSAN+cs7bGNXpHyOoJZl2Lo4sz7xL7zBpvKusMMFjfn/aKzIz1GBKLqM0O+siGSKP
 gfPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEn+a1ZfSWBYPLkpLmjgT1cPq9bNiRJl3MYcltzyijj2l7u6zsuvAR9TAXxleGli+NT8f54eTe6L/A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGhLsw71J5OeD7nmSYc44js5DsynHJ2SQeu43Hsd9RL4bJSlM5B
 lrXP3CDIGNgk7NY4WPJmBN5isdBAJb0+i4O32ATnTxF1BwnL3fL/DBZRAg6TAxilTJjYn8S+kcR
 x7pCauixSqd02kc2+5rG4Ew6xjbU9yr4=
X-Gm-Gg: AZFdTZcBVUkhkaMMESoodWEL5nDWbDAJ/nTvR2hsBk+i2/ytT7fxepzoLUH6SFMWCkc
 Ah0/Nf7+pDa29ZdhC/mUbpj66pBS8XV1TaG9XJK4z/mFEQnAA8m+PU9rEIVwIAVWVU4ZZABhiQB
 mYRn1+ZQ6Mc+3YwUyJAPpXAwSosvvPN4RkhfcLrqucjbaeH5kj742PhmiZ+mneBNY2qm1R6AL0/
 2rzBX12wnNyCRboiMTItp8OZmL2anfPDhrcRr9eG0d7RYSVOLnn8AdP16qIlWGPiHGXPnKT9h2l
 31EQvnuSiKJqBdmSyysvjz4iyoxDqUejEyuYYLkKI0YrZ01bbn7RsHVm0wD9wnNE95be/vwd5Je
 OmWWdEdqA1tgWeBEH57WpjftnHvpRwBUoywMOAXJU7ce9CLH0tTjCTvmzOuaZ8hZ9wBx1Dg==
X-Received: by 2002:a05:6512:1323:b0:5c5:e858:6bb4 with SMTP id
 2adb3069b0e04-5c5e8586d5amr1123925e87.35.1798381262017; Sun, 27 Dec 2026
 06:21:02 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 27 Dec 2026 08:21:01 -0600
From: Yash Dodia <yashdodia.work@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 08:21:01 -0600
X-Gm-Features: Aa3M54qME0dibFoHdNh2GsnptV2NuqM78Wh2q_rDiGayRrnXYm2T0R1zra2BXHI
Message-ID: <CAMB3tS=uT3ySqHFkJkLOY7YygScDthkJ5TQ=HwGst1PuObHQ2Q@mail.gmail.com>
Subject: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
To: andy@kernel.org, gregkh@linuxfoundation.org
Cc: linux-staging@lists.linux.dev, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="0000000000004b17bd06639e4414"
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:52:27 +0000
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

--0000000000004b17bd06639e4414
Content-Type: text/plain; charset="UTF-8"

Resending as plain text. The first attempt was rejected by linux-staging
and linux-fbdev for containing HTML.

fbtft_init_display_from_property() allocates count + 1 elements so
that the pre-increment reads at the end of the init sequence stay in
bounds. Only count elements are filled from the device property, so
the extra sentinel element is uninitialized when it is read into val
after the last command or delay entry.

Use kzalloc_objs() instead of kmalloc_objs() so the sentinel reads as
zero, which is neither a command nor a delay marker, and the loops
terminate on the index check without consuming uninitialized memory.

Build tested with CONFIG_FB_TFT=m on x86_64 defconfig; no hardware test.

Fixes: 4bcd9eae7310 ("fbtft: Fix the initialization from property
algorithm")
Signed-off-by: Yash Dodia <yashdodia.work@gmail.com>
---
 drivers/staging/fbtft/fbtft-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fbtft-core.c
b/drivers/staging/fbtft/fbtft-core.c
index c69ba12d4..d0281168f 100644
--- a/drivers/staging/fbtft/fbtft-core.c
+++ b/drivers/staging/fbtft/fbtft-core.c
@@ -849,7 +849,7 @@ static int fbtft_init_display_from_property(struct
fbtft_par *par)
     if (count == 0)
         return -EINVAL;

-    values = kmalloc_objs(*values, count + 1);
+    values = kzalloc_objs(*values, count + 1);
     if (!values)
         return -ENOMEM;

--0000000000004b17bd06639e4414
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Resending as plain text. The first attempt was rejected b=
y linux-staging and linux-fbdev for containing HTML.<br>
<br>
fbtft_init_display_from_property() allocates count + 1 elements so<br>
that the pre-increment reads at the end of the init sequence stay in<br>
bounds. Only count elements are filled from the device property, so<br>
the extra sentinel element is uninitialized when it is read into val<br>
after the last command or delay entry.<br>
<br>
Use kzalloc_objs() instead of kmalloc_objs() so the sentinel reads as<br>
zero, which is neither a command nor a delay marker, and the loops<br>
terminate on the index check without consuming uninitialized memory.<br>
<br>
Build tested with CONFIG_FB_TFT=3Dm on x86_64 defconfig; no hardware test.<=
br>
<br>
Fixes: 4bcd9eae7310 (&quot;fbtft: Fix the initialization from property algo=
rithm&quot;)<br>
Signed-off-by: Yash Dodia &lt;<a href=3D"mailto:yashdodia.work@gmail.com">y=
ashdodia.work@gmail.com</a>&gt;<br>
---<br>
=C2=A0drivers/staging/fbtft/fbtft-core.c | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/drivers/staging/fbtft/fbtft-core.c b/drivers/staging/fbtft/fbt=
ft-core.c<br>
index c69ba12d4..d0281168f 100644<br>
--- a/drivers/staging/fbtft/fbtft-core.c<br>
+++ b/drivers/staging/fbtft/fbtft-core.c<br>
@@ -849,7 +849,7 @@ static int fbtft_init_display_from_property(struct fbtf=
t_par *par)<br>
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0if (count =3D=3D 0)<br>
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0return -EINVAL;<br>
=C2=A0<br>
-=C2=A0=C2=A0=C2=A0=C2=A0values =3D kmalloc_objs(*values, count + 1);<br>
+=C2=A0=C2=A0=C2=A0=C2=A0values =3D kzalloc_objs(*values, count + 1);<br>
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0if (!values)<br>
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0return -ENOMEM;<br>
=C2=A0</div>

--0000000000004b17bd06639e4414--
