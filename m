Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D1F3606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BqzXiLed
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0439910F08A;
	Mon, 28 Dec 2026 17:31:38 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E592010F08A
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:31:31 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4ef523ef9aeso5080044f8f.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 09:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798479090; x=1799083890; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T8MNmiTBMiS/TyFB2+OAAYB/nd4JFj9hp92f/8CxuHk=;
 b=BqzXiLed2H9WO3UlzrmXPzvnw3LD7d51PS+czB1Axbs1nIoBYIDpRiBCaHqapXjr2Y
 354X0Bs0AUh2Mqes5PKa5wXtIsXdMnU8PJ6yGvysKgDOj8QDeANBG4jViHrE4GrB6aT9
 HaysZPUaSOCsTLXxopjKSb+QYiXIYk57jYgH6PYLZjp1hVLoFCZc+8pJkNODs+oAbTDT
 /bba02dBKFj4hBpgUNvSDRBStMnpEdx4x8Xm9zXgaVGNQrEz+9GyWzvfOPabD39OanFF
 jhXSuzk5Rl59Bq520F8jtuYEWsrC8XbhzEDZGNm64YM8KLflohnzL00wI/9NnhcPrGwV
 XRDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798479090; x=1799083890;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=T8MNmiTBMiS/TyFB2+OAAYB/nd4JFj9hp92f/8CxuHk=;
 b=tPJTWd/F9OSML8WUmXJ9ifv0yK1mHaSKx3+wsif3DeWOf2aBwRZYlgmwivQZHP8G2J
 LNdIab3CjLGxHvuC78plmj5oz78Wwxf3o4yhmVSK++DBD0S0IBtvzetwoOtSKlIhCpQv
 7uly6dCa/w5T6wk3awrze76JRq7sLcIi3qDSqWc8i0v0kslef6/CwHKL+cX5uz15JhpE
 kqe9lhmm+rP+G77V87zruYcwuv0Pv9qOYOV9DHTWDEA8z+8tqKUxcp2odZkM7+VFBGQQ
 UVsSKxVnqim2Vn4pZ7MSKSvI4ASuYNSxmPuXWlnETw7y+DPP7/n+auad9b0a/8uAr3ci
 51vw==
X-Forwarded-Encrypted: i=1;
 AL+hErGqpm5E+EXaIx/RNCeh8sWCrb//XqMpG6+5ohF9q0k2tqd5eSXsLkZUR29gNFEsSP9em5zgVha1c70=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uECEnXXZs1/oKcsW5Y9uDNgFpkIejj16V9DXGamht01pGuYSk16
 9FDmKJqxzdC+UU0SEmcd6wBPHEJOaESvwx3lM+rGAAuxdT3As+fMkuok
X-Gm-Gg: AZFdTZctVU5g32hvisW6ajRZpHMTOVv74jPhQJiZBcMsZwxIA8eOhkBybjRA7x1SzV1
 VndGTUD5P8xGqCw2WMX/6JQ9AjedDhwG6JZfSvcpvkjDbBJu5MuyjXuK7mwc9bUjV5hMZoHcXpd
 V4yGrMU/UFIxI3eSqxeytoNGgbC0Y8FLWiyJND7k9vDKLPfM1OGoZyzwm+/LFm94guZ+9/W7C7E
 4mtdqVmDVund30I0wF0femSIq13DUfku1tEc3ElW2iUDo6rcBV6X/AFinbvnCmXcVgmW48+3Q+9
 EBXCW9pIVV2zbR3ml4pzZAHLulKU0XB5OcnIFTJR8bMztJNUXzJYK1ivQ65tD7pxb2PwECOwAE8
 C9f9GeUgwCUkh2b8DEnhdd4VOWnTiJGJaUscrDn+7HkVq75fvzvHPeY5z+7Nsdzk2JLSOoHfLAU
 alZwOuqpSzJgmHSiXPqVh6xMxU/jmhxfZ+INbrH7yVe80UPiOaDdgitKKA4I/KiSb8r4e9jX9Wo
 NmhTlyHt8yEftzHIrRb+e2VV809h96TlJq+GEU/35UrB7o8Z3rkBNpPutXzFNsWIjjdXfXN5M/H
 4BEeOp3MwgJLP1CxwDiX0ciF8TfLK3bbY97QTnfuzGCGQcormY364IzKo/BJ8iRiEe+s6mWt7TP
 XlmpOQQkX+ceiIqe64e79/HbDcXda1pGAbpPr+s2v6idkr877S+nD17K22VdgILUhoLyT/Om1qJ
 mikA6eQygeLZ/7Pr+25MvDNZCL
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id
 ffacd0b85a97d-4f157681581mr19643931f8f.57.1798479089598; 
 Mon, 28 Dec 2026 09:31:29 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef9d2c7288sm59282957f8f.58.2026.12.28.09.31.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 09:31:29 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: krzk@kernel.org
Cc: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, deller@gmx.de,
 griffin@kroah.com, junjie.cao@linux.dev, mitltlatltl@gmail.com,
 andreas@kemnade.info, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/6] dt-bindings: leds: backlight: aw99706: Use
 standard led-max-microamp
Date: Mon, 28 Dec 2026 18:31:25 +0100
Message-ID: <20261228173125.55896-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209-stalwart-flashy-rottweiler-11be2c@quoll>
References: <20261209-stalwart-flashy-rottweiler-11be2c@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:30:07AM +0100, Krzysztof Kozlowski wrote:
> On Sat, Dec 05, 2026 at 01:51:13AM +0100, Luka Panio wrote:
>> Replace awinic,iled-max-microamp with generic led-max-microamp.
>> awinic,iled-max-microamp is kep as deprecated for existing device trees.
>
> typo: kept
>
> Also, please explain why, e.g. you unify it with other bindings or
> future bindings.

Will fix both in v3. The reason is the one you gave on v1: the vendor
property duplicates the standard led-max-microamp from leds/common.yaml.

Thanks,
Luka
