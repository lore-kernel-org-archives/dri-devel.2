Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCEB606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oT1M3Xo2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1A4A10F4BA;
	Tue, 29 Dec 2026 10:22:18 +0000 (UTC)
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com
 [209.85.215.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBB6210F05B
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:29:42 +0000 (UTC)
Received: by mail-pg1-f181.google.com with SMTP id
 41be03b00d2f7-ce23d98e37cso2155475a12.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 23:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798529382; x=1799134182; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:date:mime-version:cc
 :references:in-reply-to:message-id:subject:to:from:sender:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=sWyZ3RizJGQkJlteTGEQDWL5mfuEQNUAYEp3seEQAv4=;
 b=oT1M3Xo2bnt4nozOfAzMOpT6A4vAIQJiIgr8LX+uoRvaew22PQ1KKCSAK9vEWTpLas
 wfD5n33U/2/kApEHkrJlnF2zoyK0AoYiXd2wKmLmS2x0eSAFrCR3DRxB3CqicnXWM6ho
 EcfrrhS90HF5mka6jybebjI68+O8cVtu1/Gk7pscDyaT5EK6SIDo8O0wwwFhAFVG5TPc
 jKnd5qFXYh2/TLqzvRrJnB7rt5bTkbrSQpZ0lnsH4AupFd80ubA+dN/ZAxhYLbjrg9LH
 dVDsTi9az7xW9u1zznqbWq9avVNz7765GxpRnrBf2TCPUjNtQ9k15GRlQKg9ktKfAP4A
 57Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798529382; x=1799134182;
 h=content-transfer-encoding:content-type:date:mime-version:cc
 :references:in-reply-to:message-id:subject:to:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sWyZ3RizJGQkJlteTGEQDWL5mfuEQNUAYEp3seEQAv4=;
 b=Iivt09UqtVV8U+whTHWVeqhUYvu62Z2wuQnr7/CU1i2m2u+kjQZgXaBvduz9jg2IHc
 ip9QRYPtpXdVp0HNYNWQky6Di8QPQD+i0A8b8wdp8Ylfz6y9IlOWIJveNjGKiF7idOEy
 bwtw81Om6ZIOzbLJ1yVhq86jhOFd+XaMeyRjjqcUOXPOTSJPb/XNumQLojljMOOxJMgG
 3ZX44Z3WwwWNtTkoCVX9SJLDDdRU1vHThBIXjK1r0d9yzymkFsDxi7wH75fR0oCCFQsz
 GOTFsTH4FKG5YwIg5FmMofJ438KhcixEWUNbH4FnYuPcrLVUczTsbmiArQRTm5RPMakX
 DWkQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHXG/EMtLp+3WuQDsOL0mozZyMVG894rnQmX5IHdU+V5jANruW7zou4z44TB4Jd6x0TnLLFJYWvKR4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEYGDoou04b/UzHyOfpk1OCqbecZD+Xt7185ih9VJpdTsoR2+rO
 LJBaj4a/SMFr+s8d8y4VFsMo8hmUzAIdfJdYscdebDnjFN9+NC8Pln+G
X-Gm-Gg: AZFdTZeV/6XV0eyqwQq0gOijHAQnHvGVgUaqzcxmhrzCfj27MGgDIBdvVGYNofxqDSz
 8kB4z/G21WreNO8nLybhd02HWtXsKmGmGQXXw7skhOTvZVjJvcpSjPguz73JfjaeP3vBRgXGz/u
 vUdLLtk5V7AT709moSxk4uVLPn+EvP00zaCftxZwRUcKX4Dc7hIhQA6luXkZ7kafYa7rqHg03nW
 /b47t8Lt202LjMhJ1bSdDzlyJI60kbYsNrpmN6VRQdfxyYvWot7kQ0RxjFQ9ksyq5VN4DGUIRME
 8xKOQkoq8NbkYRhRqCrN4c3zFPw7VP+aYswQTG2wRLDYkjgInxHNbIX8BCX4qCjx8UbcinDAyck
 a9hCWqBzsrTeFsraUe50Wm/j8LYCMVgA9YjW2yrRTpY/lzVWRoh/tL1qtJfYpa7u4g1ll+pxpBf
 KNTHijMFMKZP/NKm+AmPMbAVPvQ2kDnLYEGFGJysxPAb8ns6IZgAIUSdchOqxFBHfJq+ExXB6Wc
 03bk6qsJkSLb99z5rMg7oDTtTUS6zS34odauMnL/y7t2BtFdF/dAF8wdPQAvjogZNMwqw4fSBwN
 HE8r2fal3IaflA3kEzGyo3NAW9Aj3XEkvnAos9zZmWb6PHPlnjFG/0tq8Du+hIT++SjYfSTrS52
 Zk0Ju/hMtc5gmYRNPWy6YMYN/Uj2YOhQwy3nrfkSrWI3cr8S/EdkmkUJnWw==
X-Received: by 2002:a17:90a:e7cf:b0:3b9:bbb6:ba56 with SMTP id
 98e67ed59e1d1-3bbbb452e45mr17117062a91.27.1798529382306; 
 Mon, 28 Dec 2026 23:29:42 -0800 (PST)
Received: from [127.0.0.1] (n58-110-95-24.mas4.nsw.optusnet.com.au.
 [58.110.95.24]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3ba0f1dd4a6sm51979049a91.10.2026.12.28.23.29.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 23:29:41 -0800 (PST)
From: "James Poulos" <supernitsuasnowpee@gmail.com>
To: "Helge Deller" <deller@gmx.de>
Subject: Re: [PATCH] fbdev: omapfb: Request memory regions for DISPC, DSS
 and VENC
Message-ID: <reply-e7fad24f3c9cc939-1798529290.742245@gmail.com>
In-Reply-To: <3c1a487d-2e5f-4329-bbf3-62a7f08f28aa@gmx.de>
References: <20261228081652.222726-1-supernitsuasnowpee@gmail.com>
 <721399ae-9673-4e93-bb53-68430cefde3d@gmx.de>
 <CAL=YPnUJVaMH23dNdbd+WXk3waKwqAqos_Y+YhBOLpjssQzSaw@mail.gmail.com>
 <3c1a487d-2e5f-4329-bbf3-62a7f08f28aa@gmx.de>
Cc: "James Poulos" <jamespoulos113@gmail.com>, tzimmermann@suse.de,
 linux-fbdev@vger.kernel.org, linux-omap@vger.kernel.org,
 dri-devel@lists.freedesktop.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 07:29:24 +0000
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
X-Spam-Status: No, score=-0.7 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 00:10, Helge Deller wrote:
> QEMU is fine, but I doubt that QEMU emulates those graphic cards.

You're right for this one. QEMU used to model the OMAP2 display
hardware for the n800/n810 machines, but that was removed in 9.2.

So please don't apply this patch unless someone on linux-omap can
test it on a real board.

For the rest of the TODO item, I'll stick to drivers whose hardware
QEMU does emulate, test them there before sending, and describe the
testing in the changelog.

Thanks,
James

