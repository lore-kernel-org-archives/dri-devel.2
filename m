Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFA9606A680
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BCYNKyUi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E065C10EF7D;
	Mon, 30 Nov 2026 12:32:55 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD1B310EF8C
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 12:32:33 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so6106508f8f.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 04:32:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796041952; cv=none;
 d=google.com; s=arc-20260327;
 b=O1eTj2KVO31S9k7Fqcr5yIsxcKXGsuVI1Hk6X32uwzK8YzmKzKAt0djjcw51rq8o/y
 TDNZJGFdUCXkoV5BDthzSbaP8Sl41/QrzTIsHv0aHpBZhhoe5rZU+7BdlL39l0PB79C4
 gEMAflDQ3tu2hsxSwhH0DI7lBr59IfVE4tfIee4V/ldmc93ycEFLjPvzMSuqT8nPQP52
 w/niefAUwQpuAOIHbgo+aXVYvNdmhLVa8n1PEabaaQf4nXO0XPeDyELig7nWDOiFO4gD
 mVys376B4N5jpRCbAJ6d4bmgKqu/mjAGXxp7KlUuYV7iikAZ/kJtioW0VOgyN14OTod9
 fuuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Evp85lcbZK6S9mO1f2V3T517roJU7gLpMJ4tPOcVmJY=;
 fh=Je0lnupiHNfae90BhuyqWnOHuapzB4UJ8CHv7zh81+0=;
 b=XeWhKkpDZVXg5nuLQEfmGY6p3o/UqBD0w203OMVicNkLgPM+OeyTKdR+IwyN2MYyLf
 wkuoW5x0CGzXOUGmXLLBOUhkhbAgdHfd3Wg+0VNwE0OwFUK9HoCx7D13bDRic4h1PO5k
 J5s0PGHTV59SWD9VMo7gbPDK/usrWlcUK5j4LzaqSc3UgHPQwpGbed0Psoj9mCLpzFQf
 +dtr13MVrdeDQz1g8EmEXteNGIITPdLPeLglElApymIQbKMB2m65pvt3VuahaaAWSl3h
 vqfZTjZ8ijJzYNJWfi2pbkakmdfqrnwIsDCaphe4cA0LOn0n0SKr3ZSzrMBKcj6X6xTK
 4LDw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796041952; x=1796646752;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Evp85lcbZK6S9mO1f2V3T517roJU7gLpMJ4tPOcVmJY=;
 b=BCYNKyUiMotTtuc49PRZri2lN4qWatHGyUcioETYTBwLMNuoyNkzzz2eTxjpa1XQ7i
 2gj2smPLdpONdPNLxJ87w8YaVJJWdJ7sEnOfCk1wv5l+Vwqk12kSXLMHUm4OwljNBhLY
 ZtaXm+zfvCJykQdLRIwfWZDa7kHVkuYrdLamASNHIgsFQfK5oFf+UeoKKjZv14U482Ea
 mcI4Da3RmiSzstQjIJjWbZQfu14ARYBk+laiBoMKgranEFMn2XKqoQ/R7y7Z90EaYShH
 EfeUMSeD09sG/rOFd3AG3r2kUXfXLEbEVm5GuCYyyvWIlAfCD1S+Wb91XlnHqKNY+tSf
 vqww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796041952; x=1796646752;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Evp85lcbZK6S9mO1f2V3T517roJU7gLpMJ4tPOcVmJY=;
 b=u3DriAa8n+wu8XFzV9WkspYaMYyZHxnmdKTFM5r2TLxHoJpAMpdfs7As19637+jf8v
 0utqNMDGoqg29tA0oDuV9md33n2Smm0KmdGtMFMoZmZfwblnYcrcsAawPYV11CZGADvH
 Kos0Q94FDKLxJ+93YnAUES9WoK5ZFMmm2ZsJSv9sBmUNiZLKkrn8QX5zm8D7vq9yinSn
 lvgVqf2mlFJFMtmjmO95rMZlj7/6h7LYD3PHmUXUI4PP7XXcqeRrcgMDiFba9g/mQgvg
 M+DwBLdNotxxpOzkBpQt3rf+rswJtd6NIWWG7sfLMpjE2bLPvaxfmlQANn5fiqZVUsIQ
 O16g==
X-Forwarded-Encrypted: i=1;
 AL+hErGe6XpNIcA1YjFKfSkY6BOlAG8OwIpxmh+V0cXHboHarE0JTCg3mYXSmFk9WrdODKGWrHPnsxlntsg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/+/sNkX0R4N5mFlt7rBP/n2jFlCIQ4ELXDqTcd6P9FyEgEQnYL
 oXQ+DwOmtPWR/krOWK4JgngpZ/EOROkSBek5MnlR2upuFTA1TqH4ywUjYjuDs2o4+klbw3fZ406
 yLNh5dOd8TmLyacf0i9jd+9iAWmsbQcjP18vY1XOc
X-Gm-Gg: AZFdTZdcwMvOoQnjqhp040aHbgTNwYFUUH/Yb22xGxiEeTUriBeMB4Z9ZsyVtWyfst6
 rKgucBHN6A+IRXmAgMfVxJW38fBGSfGRz5JJiuhuteYfjQQybAiO6jDjI8RNdIq2powZ1eaRrcg
 03bY0/j0G4MA4KplwzZN+ULktG7UiflDNnzD9ZPHYy5yW/x//VjJD5ZMBEswo3CBVMnFuLuKN9m
 9nH+lX1BugGCPOWlyw1nW937xTyJmlpPNgquyQ509oCT/a4Xixfh2UqMKyqwuebKR4RkWTv2yOy
 bovgzxnZ9EpCk/Ed3VuVm3TPYG40YIhSmV1/gWaXdUN6CSojyrgsDZG9KkIEv9VDMydDbxJHbH0
 CSoA++DES2vARK+8AJn8PFxE+Wl1y1DYrgluo4I9FPdt+pUDOUqzAK3expoX3HA1+yAS2D+IaBT
 V2h5i9PaSIvuyehUo6vfwF3QV3FLdms1fLIttLEwHgaRXB
X-Received: by 2002:a05:6000:4382:b0:4ac:a772:6485 with SMTP id
 ffacd0b85a97d-4aca77265d4mr65228103f8f.31.1796041951490; Mon, 30 Nov 2026
 04:32:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
 <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com>
 <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
In-Reply-To: <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 30 Nov 2026 13:32:18 +0100
X-Gm-Features: Aa3M54pQcB538YHINrvrQm-26deiqY09De5XfAGHy-0_8gmWuxcX67qZ-JoosVk
Message-ID: <CAH5fLgjSH9nB7G-90HW97K-J0KuwSa6XpP0tVq67czNbYeCQnQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl
 handlers
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, 
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 12:48=E2=80=AFPM Miguel Ojeda
<miguel.ojeda.sandonis@gmail.com> wrote:
>
> On Mon, Nov 30, 2026 at 11:18=E2=80=AFAM Alice Ryhl <aliceryhl@google.com=
> wrote:
> >
> > While teaching the Rust for Linux course,
>
> Without context, people will not know what course it means. Maybe add
> the company name?

Yeah I worded this "my" elsewhere but forgot to do so here.

> > integer, so it's not clear what values about i32::MAX would mean.
>
> "above"
>
> > This means that there are two ways of returning a
> > negative value to userspace (either Err(err) or Ok(-x)), and that
> > userspace cannot distinguish whether the driver did one or the other.
>
> Yeah, I am not thrilled about having two ways that look different but
> do the same.

Well, I don't think the current behavior that has errornous behavior
is great either. Perhaps we can just return Result<()>, but I am not
sure if any DRM drivers actually need non-zero return value.

Alice
