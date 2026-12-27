Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88881606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RxyQJ2JJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A465710E992;
	Sun, 27 Dec 2026 17:53:29 +0000 (UTC)
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com
 [209.85.167.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0121910E183
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 14:15:10 +0000 (UTC)
Received: by mail-lf1-f47.google.com with SMTP id
 2adb3069b0e04-5c568ad69ddso3233813e87.3
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 06:15:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798380909; cv=none;
 d=google.com; s=arc-20260327;
 b=WoicNd68TkWi5rhw7VDbgYnkJz5TFE5BzPMPhOFq3Lm+Ipf7ZHMmNKHaiuRMnhUsLo
 O147zoWBZga0IgET5VxcBIT3GUTNyEG6Zh74ZAipXet9NrhlK2GC8v+Vcp2bnNLcckkm
 aOgaYkAOfM3no4G4XLj7TGO2yVxv5HYj0j1FZpBBhvmyEuCFSMMRfaJB/kPa21SEpZ6Y
 EwpgqxLxB1H6z0jEU4vug5BqZEccxegtuvYpAMIEeISAI1x4E8eQSEVihX1AKCCupTAy
 Bt68SsZvVn6lMYYM+wR72Zr2+yz7LlK1gGX7rvZprvv7ZwfgQOgtdp5dI/2FBqvSRx2R
 0z2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=4gBYDXiFh82/2Rj/Q/pR6RVT0JqDRAbiyr9E/VjLJcA=;
 fh=VzNj7Y5CYkvYIGV5wTWg45nSy7+2iauaKHRgdoWSAy4=;
 b=bbCIxFQV5nIF6MjOmKCntkJ2y+efLEr6AnF5DVt/4T9VznTePhxuKIbvXeVoqNDo8F
 H9Xe+5NT5Qm4L+tTiJ6bPNir3ftvJ4BA0+IUXc1byMNwgieqv/Pzcm0xxdSXqegY7iun
 il8Tm+moOXItuWqrTpdGNZ4yST8goarS4XvR0An1LTH0irrg1uAcA+QV4CJX+7CE3IKD
 L6AvcW1YpvimExQb16MdHtvRyIChFJy4wAq10uanv2X9GXjM4/edO2YOq3x7gCXy4bYA
 XlWYtW4X/pxGZe9zxajr2mYt120Wlqn/XjR06w5qY9A5cWHdFrmeixnj2ZGRm5sPkZGp
 CHiA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798380909; x=1798985709; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4gBYDXiFh82/2Rj/Q/pR6RVT0JqDRAbiyr9E/VjLJcA=;
 b=RxyQJ2JJ743KuJxL277eYYDuiOBUENbg3fMs7FfE3KRmICEKkkiUFMC4gqucPBHmc/
 WlcXtdWq56HvH3y+mrtouQHBmXqPmB1Y5EQhEn29At3EwbGHtawCNjfVLvqhel4UmElO
 ocUYnqzJ0tkpi3URnTho+Ulm9c+74zn1kCH5Z64MFRBgcFZ3lZ5qsCxCcg9cbBwTeHKG
 am6Ay7joeiwWDYqXF7fw3W8+6UCXB7//nxF6d/oWSKxPn3WTVSAut2KtAAv5gR9sx8jS
 XPCoAkhsL2Kq8CQX90h7ROu3BuPKg+fbkMtgzO7jP/fG5YprKpJH/gAdHkvh4D5h+dJ9
 oleg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380909; x=1798985709;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4gBYDXiFh82/2Rj/Q/pR6RVT0JqDRAbiyr9E/VjLJcA=;
 b=nyAAESjKDcGLs4mCtUsVzmyAJVfc0QQ64QImq/pU5yw1NkfAknanyABDiict15jRD8
 VzYvh2fJVxFy0GM2e+cTvxWrUx0Wr/fLjjYJ2+AC1yJmUFqY8avPKmmBZLJ57WGQVPbS
 a0amPlxSyQx9PfD+2nFDi258M/2pNjrEQCcUkdHcB1/2xOKv84dNReec1BiuUhEDFscA
 53KE3WhjecBo6WMWMIGpWOB6NjSEtASiBQWfluNxeN2tVakBHlnnLQ/N3NrXmtUXPngJ
 X3KdZe2edMKR5xRpnX38pyEzix5zruTYcIRhKOlDQQerxVzlexTn/6HLlBRAHLMHuvx+
 Xwmg==
X-Forwarded-Encrypted: i=1;
 AL+hErGQQz8EZF7POkqHAteICELIUV3ny7T4Hyic8+ln4gACqbFuZtYs458uZp0ztV8W/KC76GQ/MZdCzI8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFKbfFzEVkZtKz1NAMwuDGRV8EQfmAUgGfqajpZK6tilq6lqGDo
 zUdhbZCXpu8kOuKlPoyqqT1xAwAHQOquuUEtM+792KWsyKsquNEDkgZiCW0da6N6vEpKKZFNsu1
 Ptf/wZEkCrX5rACka4IwJjTjGWkInkpA=
X-Gm-Gg: AZFdTZdqdC96JF05amUiStHvkSdU+evChkqPqxkQzediqqCQvK8znnJjIxs7r/HJ4l5
 JodVpZMrrr1PjN/xR1Q/DHDWpm+FsdjlXICFHKvHftJEO1zoH9AXgFv5mX9nSC/SB1xmHVc38Ie
 NkqsbesoAEpuwQ5BFECBSVIdYGmFPVcLNiTkKxjkCd5gmH11RKtag2+p/Fhp9U5ey9HXqp/oh5Z
 qKbP+DuOQdGEjTGNL9C8vKLJaqUioZ8xXSATMh6Y7DYyyovqjR1amaPrxynI100PU1m2sxDsGU5
 evYleh0KwHGEYrK9nCWgbwhNC7sz+X5XJnw/BXCyrLCfFTn7JPiY7+pqGSUOH/Hz47Tx8vFXqsZ
 qMuRXGGtVQSrD5HeuRANYvuRfqY5mEt1k6xUbSCFPvzfjAhWG1k+FNIkdUEykORSGUGVY44cM
X-Received: by 2002:ac2:51c5:0:b0:5c5:cc52:c4b6 with SMTP id
 2adb3069b0e04-5c5cc52c5e0mr2515034e87.46.1798380908678; Sun, 27 Dec 2026
 06:15:08 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 27 Dec 2026 08:15:07 -0600
From: yashdodia.work@gmail.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 08:15:07 -0600
X-Gm-Features: Aa3M54o9nzMruPvSLRvttIXNGG-w74ft3pkle1RvqiJXtZCE1_gT8849aKgNvFE
Message-ID: <CAMB3tSm2hG5t0Jk+ZJjOoBV0Eb8bALbgA8y7MkAVRO1+V5iAkA@mail.gmail.com>
Subject: [PATCH] staging: fbtft: zero-init init sequence sentinel
To: andy@kernel.org, gregkh@linuxfoundation.org
Cc: linux-staging@lists.linux.dev, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="0000000000003b902c06639e2f37"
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000003b902c06639e2f37
Content-Type: text/plain; charset="UTF-8"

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

--0000000000003b902c06639e2f37
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">fbtft_init_display_from_property() allocates count + 1 el=
ements so<br>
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

--0000000000003b902c06639e2f37--
