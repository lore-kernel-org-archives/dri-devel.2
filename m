Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F53C606A335
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9iytQxx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0AEBC10E852;
	Thu, 10 Dec 2026 14:35:15 +0000 (UTC)
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com
 [209.85.167.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4349D10E852
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:35:09 +0000 (UTC)
Received: by mail-lf1-f52.google.com with SMTP id
 2adb3069b0e04-5c335ff4666so105326e87.2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 06:35:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796913307; cv=none;
 d=google.com; s=arc-20260327;
 b=Go2w2C8JL/lkjBPRxRwRQv1+tY/7nrk0NypUiTDPGKHmrURzTxceQ6tFu5gzmnNm4H
 h8igqkngS4aCJOiLmlfM0gg+tjl0RwVudbbNNLDFXaFQU0oxYmMITvzuH9Yn9QDJLwVS
 Wc61O/clMER8Hc0NQrmLXe0VijrkFL+zKxXtbBGx38DS1ly+HkBnk3xZNKmWe1IgIPMe
 xxHjqq5YG5F5h3Tp3q3g0bztxSVRoiijnrXQMNB9LCiP2lyVA2FdhFNyB/4RUSe6MEJj
 kact12PoiLSMeRW3uVkJQEX8en97Uxz55k+7DB97GpZJ+6x5nEWvhTIaSlfOeYg4Lhxk
 KZZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
 fh=bYk/qgrMFBPvvI/3LQLcj6v4JMev06/VYEL4q9EDFIM=;
 b=rPMVWJJCAXbWxW6TMW4c9EyWlbC1DJQYvfJUUeP434lfbVI21hID11Sts+4BO1eekb
 YlYnELs/zNES5S0Xc/YJ6KenXSGuO1PL8AarSR32f6cTrgHFmlg/Xlvd5Ng5wHrSRPh8
 yPaNl542jKygzp+PoZedg0H9YL2kVzTV5MeYMaLkbJCEnmxEtkrO7P0/AozaSWewLI6o
 Txt+uR1lJ5462OPEJ/zYo7r/Jgl3lOyKSSvKWoeBaPNoPdr+e3IDUZ6kzhKKtdtN9ID2
 tx07GXHROhEakDhpYBf8w5lM6eEN99sDaokbblxo9YxHIjHl53DUqjtXShary55muXFS
 YqnA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796913307; x=1797518107; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
 b=f9iytQxxrmttNy/zO5JRr4f6uhyqcUh2C9YpcjUeFc0JFct+1vBmHDMO+mCPOHz3vq
 vq8P/q8XlvJpFVw1HoBXYfOBcQkwRg+9Z4c/xyfViDJRyl55KBe6pGE2kYHeIqtieU1V
 wTXp7RbkYyvhpJk/jfWTFElP5ZrIIebgAAv2B3aZXpTzG3AvyoI0vuilEmqGMxsiN+o5
 SK7j3tJMqBCSplM5GgFQWvrk/h3Ysxkh9XZ1GBBA9vZ/1Ehcwa55hfGwNO0UPY/1Y6CK
 O2xTxStVVE8eOSvdaikz7CE/HhqNV73V/J2nsy1UT8TekRdX7arIt9Nq03dn+kjZfzjX
 oQfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796913307; x=1797518107;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ckrknXhpgodZWmQ73fzh0jZvsB6Hm4AvEqE5vYfvgao=;
 b=ezukIJea0CCxB8DPLjVbuYXHnkIbLxbzBDZrz3K54C66CsOjy2vw7dxq5H2fNT/h03
 bfCzJlNxf2+MNc4XWaG4Bq++8+eDvZXs+x9MlBkODyJOZC2JSLjl24Tdn3quT0oJohSc
 LQMhzwJ9uqqttJjcM+NZOunyeIkXCmnJbkXiO7fKEWFooxRWflMXMpvzOBUHfwkNeVZ6
 +F5b0XruB3OmrskURtzIc13jNc86OCT+IF2asSFEE+qOUNoXfLp/Bfcn1XFhqsdQAP1L
 7RxIYDcN3y5KH8qnzRCDK64yvCPv8n5H+9iO9DJnELJWEKE5Lt4GPd/5dLdYh3xoYKi1
 3zzA==
X-Forwarded-Encrypted: i=1;
 AL+hErHy8REZflP2xAmOT1fvO0eVZ0/QlQBtK2ND2UmqETN3S9ySYRtHkr9CLwEcB6gCdzeby13qKnWmTwY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGzaxTR0rzHx+xA2ITpRLmn1HVBwMAGcVrqPNTbuj0gZ7z6miXL
 jzh6bXzVTnFA+QF/Rr2xAQC4AqDA5ticR6/lUJDZqkVqtLRwMXKU5Bu/XwgBC1hM/Aes2xsAto7
 zVzV/utf4POMoCs1daV34QFOqOn2xWc4=
X-Gm-Gg: AZFdTZeTFf5QEeUpAS4i2SOZ0JhmHvbtR1K+6zjPhWH3sx2/LrGt3WOdg9TVOWmPvQZ
 bGtwFI1GqageRtJkYcsC4wMm6kc+yKbBTj3a+bcWPiIdWcKI6S5U6Qdfs8bqUH7NjzUnlbvtMVd
 03V3QiZRPFGxID/yRTIlZgUt1YbeRy5Lajdc/p5804y+ReMVNgDlx00EczOhzSNTPlFV5lgeSJN
 48BFXvv9/NbsZ/hBPKRLo3KBeV/c5rHXdE6nVhLaX16maw3GnQMq3z/ONGIFiJlQc+QRZWdvH6I
 9yWPQJqO9Q6AsKSpODApmzHlkeIS8rr9hVWdqU21tb2GP9padcepagKC3nDWJ8FG8cP4uiz290Q
 G/F2YHhhU2SP+psZv/VsRdsb4g+r0Os33tK3C+UlMq3XmGtEiN5iXBkAaGHhhI5xW3RVDXICBaP
 7aYG766vdRwoyjkBPCTs6LjxTCBOSlcvGepSr+AI9+aYb5Fy/F9d60xhDsR6Ao5KvrNQ7GHXJG+
 1Vb3T3CMygeXwl47dw3QijYi/rMxLL+enj3b2hwHv+JUvkMvUL+AzI43H25fSY6rjDcDPIYhA==
X-Received: by 2002:a05:6512:12c3:b0:5c1:4e17:1ed6 with SMTP id
 2adb3069b0e04-5c3b85e9158mr1415699e87.6.1796913307189; Thu, 10 Dec 2026
 06:35:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
In-Reply-To: <20261210-tyr-arm32-build-fix-v1-1-57079e795c45@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 15:34:55 +0100
X-Gm-Features: Aa3M54pvPRfovM44scXWA36Dn-9cp894R5eX247cFNNPJXkjE9NvhSFmhO7NDAc
Message-ID: <CANiq72=Yn=owcyTGm9bZtW1ZMW_fggsRu2dGH8oRZRAdzyiukw@mail.gmail.com>
Subject: Re: [PATCH] rust: io: register: assert RegisterArrayLoc index bound
 in offset()
To: Alice Ryhl <aliceryhl@google.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 llvm@lists.linux.dev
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 3:30=E2=80=AFPM Alice Ryhl <aliceryhl@google.com> w=
rote:
>
> However, a much more direct fix is to add the bounds information that
> the compiler needs to optimize this out as an unchecked assertion. Thus,
> add a call to assert_unchecked() to RegisterArrayLoc::offset().

Sounds good to me, thanks!

Cheers,
Miguel
