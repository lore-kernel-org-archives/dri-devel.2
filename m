Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C9A606AF28
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D73R0s9+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 452D610F3DA;
	Mon, 14 Dec 2026 09:09:07 +0000 (UTC)
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com
 [209.85.160.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B82A10F3FB
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:09:01 +0000 (UTC)
Received: by mail-qt1-f170.google.com with SMTP id
 d75a77b69052e-5364d86f7f0so34936671cf.1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 01:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797239340; cv=none;
 d=google.com; s=arc-20260327;
 b=Z8YctMngxeD7WJSGcd12a6S+xLCXYPQWQvxV1IFIcm1eer6Sp331V7DfdBCPO6+ZRm
 R1u1DfgW4VPJP1gO0LBmEpv4aSPUNTthJ4hJwQfKeNWsz+fmEeMsJ/QeFWQWlaEs2x0+
 /8duqihFU1sQ3AthQrWw4q20lF5aH2lbBBfmJ2BOop9Xcl3j7hcswN09+af7QS37es1S
 li9Qo4uUbASHtMOvmFRYVd8ai77YjGtjXgh4qUJW9wOu5LeS33E+OU83Cxfkh9nRVCBe
 JQLaFgzTkvtJ28/FD6gJn5yaiOLY0YIA+LnwsG7dN/dHBItws5D+D54FYREVuMunsdID
 YLmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
 fh=SOHlr9nxh7u5QvNdI1ouGdW7mya3moFDbWMzRb+SJMk=;
 b=fUAlsvsRVHRg0s33GQbWqfI2uUvP2tfdzwbWwctMm4kt7uCsxSjtYJ3W1rxAsdBLNe
 wp+GJNXV1zy4YQzpwNm0aRcgb+joFJWisIjK6FrfuNMPUAbvjNy7DBpOrTSLB2JQxIm9
 cndUAP+QoUXEPXAJ8FVNvIFXgs9C1viGZRHTfz/LpYGHVrxQ8ETZp37H+vDtdwwlmrXk
 6HtVsnl6ini6Rm7Yt+VZGPabgNoJ9IUmYakpXoaM6VrTOTV7pxyNWtC1EJ0j6XjOvNYe
 c6ucSnBUBfKvlmp8vOcoTde6/j9aHSFu+CCtwBjwq3U8rYtek9IVB/15pyxwhrp42dXk
 CJ6A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797239340; x=1797844140; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
 b=D73R0s9+sPC3bYRJOws/JQn+w2W7+YBs99vhp4HY6Ev7hqKDYQWlHz9jbeTjnrRyhn
 kqWgAHYxzXgn5zwG0/jAU92G9KI0oR8mHc5KR6+H+SI+iLY2ZhzfTjApxxz4OMfdwjG1
 Y9WDkjfATFScZ6d+eeD2iFAGTO+HywdikyWs0Dts7ods2OoJhbAF6W/EWn9dY+z15L0B
 aE/bkz2zzhJkCYqR3f5yMm4Ka7MSlJb/LxkTZaW87IwRivdgP8zDLG8ToKuwzZMSAWbo
 Q48i+TG1lWMWW0KhQm3oSjVq5RGdA2n4YwtHkCtRt+UrlbDWfosfZdjsLQjvXeKMbSSV
 eOQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797239340; x=1797844140;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YJ22O2lm7qS6ce5HLirDLAdJxPFEo23/AK7hrPum1TY=;
 b=2hqDit4M6ynQZqb376i01YOyS+BaLrbKBjThD3hAXvSC1NNp2wRBX/ndpVSkvCjlWG
 /cSOGmCNW5gqD8zd+KuiXBZN4ZsTJEK+YNaCmg61wJ3Oh2eahjDHMFfx+krdtDKkJ9s1
 ifrzWDYuZUtx2s/XTnFJZeImtJMLQf3L/bCqaJl2ew4sxvYEVGBPGzrQJh7LlFDOlaDx
 7wm+W8usDUPTTCB0OQ01xhnLfwRew4KHnKpbJtO7C67mrvu/5wTRjdTxk4ZGGAxVW9OJ
 cpsbKpJTrRhIxyrrWVVqzTixjC75FFtkh2Nu2ZOW8Tf/VPodX2OxqhCZGbH1x2xvzpFz
 FiKQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFkfWE4+ScHemE/t7hWGqVE7MVaCCl7XPwDODhDp/N5do7b9IhFnn2JIvmQC1p21t8Dp5+zn4OvggU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+2RJma0O2wO6SP7fdDeQZN5xL1wPdVEczgeU14OR+1M9QF4ugv
 +USXz0OhpA8Adzt6XGd7Y6HtnRkWTL2+XIQ9UtZTjMaa4X5i++YR9pvDyuVJCrAx2w3vsR/j86p
 gZAsP46ZtIemVz3rULUne2VqOOHw71vo=
X-Gm-Gg: AZFdTZf3zZv880xoKuKgzj/sPcO5kedMgILNd3cd1ymvLVLIbDsbEebGwGZhVZXNPLS
 T30q4tz1XDJlJ+AUdEEso89xOHtPpVrDBjPa5pf6mSxIi+wR6jfLoFn1eyR455GfedlI3HAeDSr
 9/Va46YAF4CgOgu12pArZ6MuACr3rnWb+hBWY29cHtucyTY/njJawea+VjAns2/172L/wNxSYkN
 0tJbAQett/f8Ja+5FaxipzV8XBKCE9VsB3XNRSdvR31eO/3NptYUxXPgezV0pPMrG3k891BAsnb
 hxIaTgc7ACVO+QioVI22T0qgJyznm5vXDhQrdSorc5Z7ETrDqsNoLRvMNIvVpNM8bTtP7c9+wfy
 AsrShDgnyCExswgBB/hT7idd3d1DmTKRC7j1VwQFSZhDHlMx4S08wls09mFRRpbeuN5F17jmPWP
 v29KrFmKqhCswqqso=
X-Received: by 2002:ac8:5d09:0:b0:536:252a:dbf8 with SMTP id
 d75a77b69052e-55ea9d7232amr119410121cf.14.1797239340468; Mon, 14 Dec 2026
 01:09:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214082856.2496859-1-yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <20261214082856.2496859-1-yuanfuxie@stu.pku.edu.cn>
From: Alexey Charkov <alchark@gmail.com>
Date: Mon, 14 Dec 2026 13:08:51 +0400
X-Gm-Features: Aa3M54p3bqtkp2wOmTSJ8ktTcpjOg_l2VN-CLE-ilt3ryQRlEE1VckqOGH5UYsY
Message-ID: <CABjd4Ywq7D3vNeEw1P6x1hpff7KLNaUmzEfWtEn9z3o4FA3tTg@mail.gmail.com>
Subject: Re: [PATCH] fbdev: vt8500lcdfb: init waitqueue before requesting the
 IRQ
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Helge Deller <deller@gmx.de>,
 linux-fbdev@vger.kernel.org, 
 Thomas Fourier <fourier.thomas@gmail.com>, linux-arm-kernel@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 12:29=E2=80=AFPM Yuanfu Xie <yuanfuxie@stu.pku.edu.=
cn> wrote:
>
> vt8500lcd_probe() requests the LCD interrupt with request_irq() before
> init_waitqueue_head() initializes fbi->wait, and probe never masks or
> clears the LCDC interrupt status, so an interrupt left pending by the
> bootloader reaches vt8500lcd_handle_irq() while the wait queue is
> still zeroed.  wake_up_interruptible() then treats head.next =3D=3D NULL
> as a list entry and crashes in hard IRQ context even when no task is
> waiting.
>
> Initialize the wait queue before the IRQ is requested; it is embedded
> and has nothing to release, so the later error paths need no changes.
>
> Fixes: d6ff7d0fe22c ("ARM: Add support for the display controllers in VT8=
500 and WM8505")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>
> Compile-tested with the ARM cross toolchain (gcc 13,
> vt8500_v6_v7_defconfig with fbdev enabled) in default and W=3D1
> configurations; the patched object builds without warnings, and the
> patch applies cleanly to v7.4-rc6 (292ac9b693fa).  Runtime testing on
> VT8500 hardware was not possible.  checkpatch --strict is clean.
>
>  drivers/video/fbdev/vt8500lcdfb.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/video/fbdev/vt8500lcdfb.c b/drivers/video/fbdev/vt85=
00lcdfb.c
> index 85c7a99a7d64..d83f85504ef8 100644
> --- a/drivers/video/fbdev/vt8500lcdfb.c
> +++ b/drivers/video/fbdev/vt8500lcdfb.c
> @@ -378,6 +378,8 @@ static int vt8500lcd_probe(struct platform_device *pd=
ev)
>                 goto failed_free_palette;
>         }
>
> +       init_waitqueue_head(&fbi->wait);
> +
>         ret =3D request_irq(irq, vt8500lcd_handle_irq, 0, "LCD", fbi);
>         if (ret) {
>                 dev_err(&pdev->dev, "request_irq failed: %d\n", ret);
> @@ -385,8 +387,6 @@ static int vt8500lcd_probe(struct platform_device *pd=
ev)
>                 goto failed_free_palette;
>         }
>
> -       init_waitqueue_head(&fbi->wait);
> -
>         if (fb_alloc_cmap(&fbi->fb.cmap, 256, 0) < 0) {
>                 dev_err(&pdev->dev, "Failed to allocate color map\n");
>                 ret =3D -ENOMEM;

The fix looks correct to me, but it can't be triggered as described in
the commit message. At power-on reset only the bus error interrupt is
unmasked (because it always is), and the vendor's bootloader (which is
the only one this SoC ever had) never unmasks anything. So I'd rather
drop the Fixes: and Cc: stable here to reduce churn, and adjust the
commit message accordingly.

With that,

Reviewed-by: Alexey Charkov <alchark@gmail.com>

Best regards,
Alexey
