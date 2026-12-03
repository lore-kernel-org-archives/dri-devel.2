Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B51A1606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mrk6AIB9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 232F91126B2;
	Thu,  3 Dec 2026 10:31:03 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98E81112697
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:30:56 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so122563085e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:30:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796293855; cv=none;
 d=google.com; s=arc-20260327;
 b=Q/0lIgcMr1H+ckcD+cu7SzwQlCuir8p0qT5cRo4sW/RoCvnVDwVSZDv/RVxrS4TXz2
 NhfbKZkEuUhS7axAcJGTU4BitBhqUxYtel+Y6E3r789h9SvdqcKZTM23TBavEzrbPAPf
 WuUSJD08JvVH+IzD1vIwPKwUARmiVcClTQeRdFJCKY9L0chOMqObiwf/L7NTtnsRMiy4
 iGZIMCbXh9EMOR/1olBDXQZ/mJDPOakbngqnzMr9q3ltihYNvdPLDZ+hJiOMql/niXQG
 G0x0LWbbE8jIcJ6QXpQywR/R2wCuV9YV+lAuhwjS28sL/DHHvw6kPxJ0S7zJhGSXPZW7
 UMkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=SeyY/Q3mxoLbrMcsOcYoX7xjj6nJ3EzzbvWlMpLKa0g=;
 fh=cWfnRIUTq/a2KbpTrfhIpW2N0HF4WWRaBZ77zgzljGo=;
 b=cumW90nhn4dq/jgA5/AsoK1kGLat1N7UESs8vhCn835T+zO7WHiFsiB68dasWQHdZO
 Ps1NpBiunrJw50d8gmHj/h1s5hPAee7VZdiNd3n4DL2L+l4KOsHDFo3RZl6cva9UGt7b
 2j3u53FgoP1nDkQc1nUbklEi7XNGpYbS6x/aG/5Q58ZU9TYhXaCcR0P6suu/7WgtM4f6
 zFuMSOrapOqMZVmC/6SycKpUcVpgyHPCvWT2swdsDezjmk94CWmKnY4RnQCOPD4xjloz
 zXdrDSYFWiUP9l3z5Xk976yCBEIWFxGn8WB3E4JsNEoqMZumoyh9ABzQJdTyBfABFtas
 h93g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796293855; x=1796898655;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SeyY/Q3mxoLbrMcsOcYoX7xjj6nJ3EzzbvWlMpLKa0g=;
 b=Mrk6AIB9J9s40Bi2G6SyERYJo18196xw2chjpv+8k8JXI4ZJufYdixz02gyDLS5eZe
 NANfDQAaAuMHhim3TIs3dIxx/6mJOP9b7v7v32qLoACoA3ay7n3n6+euL+hMX0d1udEi
 6jDBOueD2b2DsNRXjRFFEAm7iG2ecTUuJ184Q7cl4eiTitG8ITXdAWeO8QgJhaYZcMjS
 McgcQgqjEl0n9uERC6QsJ0/XaNDySUumI3lITWpCL+kX/I4O9e2meJCntVGghZp1f9+r
 z6y8mcjb/Gq1WaLlercxTEoOBNEIxEDauwie6v43FOzakY5VYp0GesCLy3RNp+blli7r
 md4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796293855; x=1796898655;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SeyY/Q3mxoLbrMcsOcYoX7xjj6nJ3EzzbvWlMpLKa0g=;
 b=RIg1U2khN4cxLj53MjPIOzkuhdbOsIGYtGg0u+LJTvkP7n8E2ue6i+GKQbtd8Yw4vo
 +sjXLUUgm93Vkl16nHxtWQsPkfi/fHhnBtm3ZUVZMhUDijqtJo/nl3CKyEtaX1nyEXcR
 pXYkWi5WRIH1BrA9BTne4Lh/eIoo/pTwD0/t/+BYWvaXxjI5N9nVcXWx9CxAu5vXQgha
 6ZG3ZrXCrob44+cqXZN3jCKNTNtROFh4znB1K6obZ60eCWVGX2rXVA5UCrAd5/IY0kFl
 6iH2GpAd3YZbP2h+9AsVM8YwxBac5q1Mz6YPN3K2jwMa0RFpu5soLYTzW0luWKQmRKcK
 hbmw==
X-Forwarded-Encrypted: i=1;
 AL+hErFX92R5p6iMTucQ6uZ7Bx4dnJHhSJaRkLwLRRuxg4+X9cmya+1SxeR7jtYvgz/aE9HwV0mrE2ZEQV4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/z7FcQSHOYSm1CmwIjyW/nD2czXlPWD8gaYDKieqpwfxgYEEL/
 KDeM+j7yc6Az7M6rkvYDuWW8ffirYSknSS9eY9ubskJf06lcZGkvwDjddg51fMecMsq1+M91R4X
 vxNXMXPJQfK7WCI7LvMMXdfI/Y3AZ+O7XdoaE7kIS
X-Gm-Gg: AZFdTZd+49NCw4cVbSn/XGtJ6JWBYWJovlmslfa2vveIvQllTXz/LzsDkTkaoed1OjF
 uBn0Sqrb6G2u/MvafzO5Q5nLjqQq9op3aCJWhkKFlTB8GsGejZtt+yE3UPv9MsZrbjvI0pUJtth
 twKxMNHGyqqfkH1IshNxrXMmmhH1DzoX8vQp1hkOd+nawkE9X/DQUos3VwjWiRnpAK0qpig3WBk
 DTwy/UgSWo6BBHQpph6XSLjVaIzNbJ38ay0b3YbZTMvpqAODAZxE970jca/gsVXgkDPeYTQxyqy
 fl9ohpJkWeeM/pBmBjOG23/iM04A/T/2k1nn8itCD26sbJSQys0yuKapTGR3VWcWzcfYtqIgdPf
 yXuSe1eAZmeUo1cE4lkyj+oVQGCy71yK+VdWnn3fEI06efUSz4v3GVogmI1pQox3zs4UaAknXJ5
 rpm5M5A/ZPOCPB
X-Received: by 2002:a05:600c:6749:b0:4a2:d99:3171 with SMTP id
 5b1f17b1804b1-4bb8881b52dmr775854345e9.23.1796293853445; Thu, 03 Dec 2026
 02:30:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130231950.955224-1-dakr@kernel.org>
 <20261130231950.955224-2-dakr@kernel.org>
In-Reply-To: <20261130231950.955224-2-dakr@kernel.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 3 Dec 2026 11:30:40 +0100
X-Gm-Features: Aa3M54rBVNag4yV1L-YK9i44hQVENyV9O5HU-rysgUZFMUZSYS6BCQfr7JBtJ7M
Message-ID: <CAH5fLgiAVebt080kacFofoLuTWDei6crXef-3yGvYKF2GsjAiQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] drm/tyr: clarify resource lifetime names
To: Danilo Krummrich <dakr@kernel.org>
Cc: daniel.almeida@collabora.com, airlied@gmail.com, simona@ffwll.ch, 
 lossin@kernel.org, gary@garyguo.net, ojeda@kernel.org, boqun@kernel.org, 
 bjorn3_gh@protonmail.com, a.hindborg@kernel.org, tmgross@umich.edu, 
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, 
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 12:20=E2=80=AFAM Danilo Krummrich <dakr@kernel.org> =
wrote:
>
> Use generic names for covariant lifetime parameters and 'res for
> invariant device resource lifetimes throughout Tyr's firmware, buffer,
> VM and MMU code.
>
> Apply this convention consistently in preparation for introducing
> additional borrow lifetimes with self-referential pin-init.
>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
