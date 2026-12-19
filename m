Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4D9606A336
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QcXX5ijg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A98F310E275;
	Sun, 20 Dec 2026 11:04:05 +0000 (UTC)
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com
 [209.85.128.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0E6410E11B
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 10:49:19 +0000 (UTC)
Received: by mail-yw1-f177.google.com with SMTP id
 00721157ae682-8b4f4095a7aso26534317b3.0
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 02:49:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797677358; cv=none;
 d=google.com; s=arc-20260327;
 b=EqDxKj6cd0GeCLmREu0uOVvCgKNgtB5YVhqxOtB1Z34Ok2hEUz70xpBjz+KdrVCbAK
 VJuoqgB+zZdvEZJ1YJeaJwKW3ELPM/lxkOaoxbGJlYVlOQXBpVu0agMOacQEHyDb0vtm
 XxJhaUEGXQ8nFmBI7NPG3hakyHzXb5eQnexXVVcbogeUT+YjVgpnrr3b5ljYP45omzMe
 6r6uKnvmbyiDC4/gqVTAA/7jgvvS+M3VsJfZ2XrKSVtWRfhnpEoRkG5KY6v77hcMHl/t
 nh4kHkAtcW/WQ9ujzIcFYZGjmLSK6p87xVzX790khlEloGyyQdALk+7b/xioAbDcNilo
 +8zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=9a5jwnxuv1vpTH/QxZeN8dbaf+KOi6kBJjpRe+dESSs=;
 fh=ENB6bjWwHVqxnAXyOIwqLp6P7RoisO4HXPxXdrVtgS4=;
 b=eO/6EVa2B81MvnXE/AtiQsoW8z5RJCCkpoGywcoKWAqAOVCEWa9raX5WrHM+aGNgSz
 hmtgxl4tEwzjTKamYogadG8e0yS4jjMi9krDxG9xfshU2sz7/ALgyMEqSXXz5J6+2S5/
 cp1A99UdSyIUYxrAZFOsWFQg74S2lwuHjjJnQCPBW7eeoNyqeoZvKc9PUys/AuWsGDgn
 1HYs8ZpmVPIFUefgosLhJrsIjOOi18mVPKkIBhhRZCMF5ojiAdZdBf4a1dz/A3TXpCBc
 kMOeW1TwdSlLuHDdI0kfNye0z2JYgDcPeFMVa52Rcnj7gILNnKzaRpfp8DK3kScqbyTD
 DFxw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797677358; x=1798282158; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9a5jwnxuv1vpTH/QxZeN8dbaf+KOi6kBJjpRe+dESSs=;
 b=QcXX5ijg+vSXq8UlzjuAWm/cK7wRFnbHgdEQcOWSievyBfHMvOMwCFFM1UJZuPeamL
 kWmOxOOkgJDSrmqb9kPP0XnKfI9Er6gZ/Wgx7jHV4eLWfowr6pHzZDTgqqlFX2bSLN7D
 UhE5j3ZrfiAlKb1eB7lyCh9uuVDHRJhSZZZVNUxZW0dJy+TlnK41xF25jPs42oICqs8S
 9CiS/JObyrgzLOCxSGlViq5rryEZmfWvS3LXLTVlwsxGGyEZxM3qw2atGXaF/8bOZd8g
 R9N9oGNZoIW8rdSzgruIC9MvF5187rUDwP1fgcnls0hrEzlpecrN5pyH2s2Kh1iKdzl9
 v8rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797677358; x=1798282158;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9a5jwnxuv1vpTH/QxZeN8dbaf+KOi6kBJjpRe+dESSs=;
 b=dhlDQBuFq+32xqOMna7dQ0DgAyc42GuDD0XvY+UTuC2BI7/9AbLFfptTGg0pV9BY+D
 5L7t0IOd/K3pZkyq+qJvEfdlJUfdOuRzb9Q9aoJ1uKrq8NnUJlWhvbUHcyiMf4YrJM/D
 hc9njWPnB8A/Q9PFgPKi9A10ghcfsuf2KWoOvExiRpzGhFs17kjuQpsCcio6yUkXQLwr
 oYEba36UlQWKN1uNc5y7gVWXPF3VwSiPifJZh/QmeyryvXNvIZYIbXNudb/MjEksZpLC
 BsoG4aYJOmrOIUgfis7kUShn6SUHjrKJq642/mU1Ed4Agt6YyYXfbVEIInc9uycATQcR
 cpMQ==
X-Gm-Message-State: AB4q+uEC3QEzAr78WTN9rTSf7nsvIuEbE8FcYZ9XCf4kY8+46Zksqrz4
 Kg0toKc2As1KhNwZ3CDHEaf7CnRJK366xRV4MMXQXaYGID52pJn63+yVYfPw6pFIS/jg0LZI07q
 tYgc/AFULl8kCnVh7PFMX7FsCzt1lUrY=
X-Gm-Gg: AZFdTZfMGyu8XRbu7Z7RLqsx/uE5W5ghAmstYJS70ELvHAk+c48YxheJOBnkl8waqw6
 lkHRYZ13hUhGU0BgB51GxuwQWqYkuOhFPRm2PAcHILTlxDPswPj1qPB/IvhzC7v/LIqn6qzX/IL
 ggnhZ0O+uQojaZVmH10FD57CmfrgF7vLhdh42jHEZPAwi2pQtHw4LLP6rJdpV1Rx3KCZmllE6BD
 VnjjK6HbMzQsMmqOqd1GouqrMs63bckLbTcBJw+iqW+d5x8i2IGNACp+G77N/oNJmgrr73IUPm1
 RBM/hfhK1r3ZS6JbhBR1GMDLF7V3tkZVAWxP46TCgYwcxuqlL/jyh0UXNO6mGdtq9Vf8Pk7kerc
 c0cSSIqoG0GzKuCE2yzE1FlrJc/vvP5+8CDdjMdzlNmnJhban4BAAldHu
X-Received: by 2002:a05:690e:1446:b0:67d:d80e:bdd with SMTP id
 956f58d0204a3-681d9ecf9e4mr442553d50.51.1797677358048; Sat, 19 Dec 2026
 02:49:18 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST; 
 Sat, 19 Dec 2026 05:49:17 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: dongdongcao84@gmail.com
Date: Sat, 19 Dec 2026 05:49:17 -0500
X-Gm-Features: Aa3M54qV84P9wfR_Z9bYB8Q6COE61IYYYdiQo1Iq_Czpny54rw63l7x0X3VUtbU
Message-ID: <CAL-Ay8jXD=sVEBbwZF_bbZd+3vF3WS+T22PeQrUwHJBJL0=L-A@mail.gmail.com>
Subject: [PATCH] staging: fbtft: Align the continuation of the TinyLCD 0xE0
 write
To: Andy Shevchenko <andy@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
 linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Align the second line of the 0xE0 write_reg() call in init_display()
with the first argument. This resolves the checkpatch.pl --strict
parenthesis alignment check without changing any register values.

OpenAI Codex helped identify the checkpatch finding, adjust the
indentation, build fb_tinylcd.o and draft this message.

Signed-off-by: minyu_c <dongdongcao84@gmail.com>
---
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c
b/drivers/staging/fbtft/fb_tinylcd.c
index afa8f1c74..d58b12472 100644
--- a/drivers/staging/fbtft/fb_tinylcd.c
+++ b/drivers/staging/fbtft/fb_tinylcd.c
@@ -38,7 +38,7 @@ static int init_display(struct fbtft_par *par)
 	write_reg(par, 0xE5, 0x00);
 	write_reg(par, 0xF0, 0x36, 0xA5, 0x53);
 	write_reg(par, 0xE0, 0x00, 0x35, 0x33, 0x00, 0x00, 0x00,
-		       0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
+		  0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
 	write_reg(par, MIPI_DCS_SET_PIXEL_FORMAT, 0x55);
 	write_reg(par, MIPI_DCS_EXIT_SLEEP_MODE);
 	fsleep(250);
-- 
2.43.0
