Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B64606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rxi8IrtI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F03C10E4A4;
	Thu,  3 Dec 2026 14:33:03 +0000 (UTC)
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com
 [209.85.208.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 573D410E4A4
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 14:32:57 +0000 (UTC)
Received: by mail-lj1-f169.google.com with SMTP id
 38308e7fff4ca-3aff9070f0dso374001fa.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 06:32:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796308375; cv=none;
 d=google.com; s=arc-20260327;
 b=mExZq898VSD/Gpct2BCnftZ1Tzm4H97WU/6raAVuz0W7M9G1lUQK+Xx+4PlCHu0l3Z
 ovbKqCzVhigp+ZoG6BdohL9WxTWwyylqLQ27v67PQHJVWHcdJx7CVf1lFfFjjMK/1pGS
 RxO0JizKyvNpUHc3bTZ3nVeXNb/tjm59aCDO1jAl0DjMZ9IAVZYZLDj8ToeLFrJPBpzh
 M+i5rMGlhlBiERwJ/56gbLU2UPRL++ES1iNuX+DfZMiYhFBInayK0eeWESF8UgR7pGU2
 gMoW2k38t/k+W6tM1Di+RaKIdfF/yxDKc/KeQUdw5ecMfufXWuzPB4W4bWICBQv6UEmC
 XGJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
 fh=ngWwxD2/FhtyKkpXkv+nqtOBfuZZygvPutP08t8mMCw=;
 b=p+Tm3rvETvNvo5mb7eDb80op2JHlXqaZ1m831ojPe0GMWWxO7oDQBKnn+Y8WW7Cqza
 R7ThwEbNjGqNxtgNRC57NBFPar6pFqF1sXISB6jbnUI98IOnTgusi9mR+NJ4/XZaaUGW
 xBF3p3H4X3ZwuHV9tCS+0CzeOo/VSrf46Xbw6bNh2rhqaCyhbNUGgIxXrt3G5Oj7rLyp
 s8AH2Nd0oO9if5i1fy1b9MLtxpvSkK1l1GCK1X4Nb5fZ7sH9h0NFyLdNwzYGBE6k9IET
 b0Owy1craTQ/4M6XHrlFLLA1WuWNcdf1g4XDXTClsHxVTyszdcBBlww3W4Mwi9Xtjssv
 /fKQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796308375; x=1796913175; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
 b=rxi8IrtIq39NM/bPSLTT9AqCcfnuxVBbNTbgamhMjSk3l4lOX8W4hHfvRWLLbyP3Ed
 sDaOfAq0Hi33i9T0+cNGWf9w25hszZW2Ob1UHVBmdXY+GgasZnK68S2ZuCWLcSI0Cg5c
 +NHH8840VfjBRG72QohlHfjD/TeKVLAJTprLDhG6sLV05JgecOfuaLxbTGisDAVAxrg0
 KD45QoDQIQKolSP+pgCtAjNJOn9sLyVPrCaB0MqjQzwEzZg+hA+aIE6rV9RCgI8ZBr0k
 v4yRuoMXL2lJV5gn+CZvqKxtRADZBxwVgJXaDP6U1ZB9MRiyIPRFMvKF8XJ00rRClOMl
 s4Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796308375; x=1796913175;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
 b=T8/ArqNVOs4lrEyeKGQW82wQ4vOnhpZ4PYVxwMXII8L/I6r2fKeHRfCHr3TJq16a45
 D0tUuCSWUJGCQZnuL+vG2Jf2Y2wkSBrKh9hqIuKNVRIIMUAqTHjmqIGAa3obmwv9jvZ7
 IR/GSdQITK97Fr97im/6ILeTy3iVPhCcVZTukjvoZR0M4dIxyFIajpUs/q6LZRx+Lko7
 WWSDPYpcObedDwzRzmGmfapxJ3IIei9adXlKcEhebwZnJWio7+TgZoBxjXUqL0etdym/
 7G8DJBhDGbc7y65zY+amB9bhWmzubAa2NCvqP23StG2znrLqeZPMjwMVZl4938txK0xK
 Yj7w==
X-Forwarded-Encrypted: i=1;
 AL+hErE/tg4EnS78GLAZkwB4cHPDIIWG5r6LZwaOkwJaQ2OqZjjQVo2aHlrqmc5lYTel/fpeKlr+X1HZ87A=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9bHovL+UijTRJMr8yRvUhO/qXQK2V2o1du3a9J5cEDPDv7X3Au
 W6ZYQezAXnD8b4lQVn3qS0JfkWNKYCzB+9QHVTVPCjU0EARdgf2M9ZNCO8iQV7wFfETYOF8TBb2
 pgnul3t+6a50L1FfEwbyTqAc1ykQIOj0=
X-Gm-Gg: AZFdTZdo6daBj2R8ZOlqWLHQb++Mc6nIrSmjSBYniOI5+6gVt6jgBb8EcDUQUjXRaFm
 P0iynmK5rEjS6gNlm3p52lKZSAsrItyW8i3Dkq4pufhJ9izx5VvKx8Hom72Day6rBunDAzYER1W
 h+hO8eWQTpKrMJoMj+KhX+D+Flh9/WpNNMsIoDicmRxMWyHO0Yf9vgJbXRnbd/zpyEJsin9VtKv
 gV4VLjrnA8141FAFpcs/m/wDk3eDVcN09Zd3dUdAjB/iizncLVNhh3V1IrsCXQucYUsKOPgEmH0
 cwUsU3tAPOyFaNXu7mYoXZ4zIZ0GnVSmfC92hlUiA0shvZGC/PCVsWhAHR+QCBlDk8bi/GJeEvx
 D1CMG79Cy6B5T8p0PBol8VNVLIuRWafYDLcxSI8ikXItLMj3k7u8Bqrdpyng4BqIyNxqj6eNtsd
 tNySEu5iT+yxV0Vxj/oysaCxV1ByFFouiIZg0GPDmUwve0zfNODi+l2Mqu1xwKhlHFa9MvlS/S/
 9+Rt9sozU/jxLKPHaUyDpbSrlF/Wzcn9p0Bb94T8GMa3SLMpPNZEoWVZFS4AEbaFaEvfmNM
X-Received: by 2002:a05:6512:3e0e:b0:5c1:5703:46ed with SMTP id
 2adb3069b0e04-5c37b2cdca0mr680891e87.6.1796308373971; Thu, 03 Dec 2026
 06:32:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-3-b1463ec6dae2@nvidia.com>
 <axF2hLqWs-uJhuDb@houat>
In-Reply-To: <axF2hLqWs-uJhuDb@houat>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 15:32:42 +0100
X-Gm-Features: Aa3M54pL8v8CjYEAmB5Y5xDEnUD4pbJZ35eYZfHQpIC6gdrtTb_jxcsN4thwm-M
Message-ID: <CANiq72kOPv-e7JBEg1=LSBzNu6vseofsbeRnLtsojCE5uws92g@mail.gmail.com>
Subject: Re: [PATCH 03/15] gpu: nova-core: gsp: populate VF information in
 GSP_INIT
To: Maxime Ripard <mripard@kernel.org>
Cc: Alexandre Courbot <acourbot@nvidia.com>, Danilo Krummrich <dakr@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>,
 Alok Kumar <alkumar@nvidia.com>, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 rust-for-linux@vger.kernel.org, linux-doc@vger.kernel.org, 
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 3:03=E2=80=AFPM Maxime Ripard <mripard@kernel.org> w=
rote:
>
> It looks like you have a spurious comment here?

It is a workaround to get `rustfmt` to do what we want, which avoids
merge conflicts; please see:

  https://docs.kernel.org/rust/coding-guidelines.html#imports

(We are trying to get that feature stabilized in `rustfmt`; we may get
it for the next Debian Stable; otherwise, the next one)

I hope that helps!

Cheers,
Miguel
