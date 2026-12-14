Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE6C606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCdOuIml
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF4EA10E7F4;
	Mon, 14 Dec 2026 13:50:04 +0000 (UTC)
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com
 [209.85.167.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE57B10E7F4
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:49:57 +0000 (UTC)
Received: by mail-lf1-f41.google.com with SMTP id
 2adb3069b0e04-5c397630d1fso190851e87.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 05:49:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797256196; cv=none;
 d=google.com; s=arc-20260327;
 b=ZFSc+bzgZARMg2R6C+NRzxHubvOU0a4vBEXiSU5BYc+PhudBRb1zgd5HtrWCIlR+80
 PynIBpIyCIAfcUOxoZrAnSSKK9Dv6s//tZoES+i/fuQWHhYKs5IiSE4h2Q0JkeYz4yp8
 tb9aho6ejhbFcg6tjs+PqTxs4PDkUW1AR1wUmJUn5MItDsx+/eEL/BPLir8jkEvCMipq
 V9XsXmhg1kLhY5L+Ta/svuT9AyiYPiMKXebGjotFaH0dMg893ET7l0fZ/p3b3PI0Jb01
 19TH0IzUZBty3aCZDC365IZm1fC3IYOt1KPJXixN8MlEVu/Lhe2sFvmqhwhZn5NFKRso
 E+iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=yLF/fXZrkcJwG3CevWWX5rQVhrCEfF4KqrFqESPqQeY=;
 fh=KB/AiXWcJyg/ON7cXHZKj3iLMa/D5o8872LRtbtdSy4=;
 b=HpMeilSL2wVJl+EXJsC3uXw6Av0z6RlI2Nj9QsNvt9NaqXgvY4l8GD1ffN+uESx8Wn
 1FVA84H7kW48E7R3ZzCvsZ9ib9MBBfJFTsqidtLZEXJSKLDtWmDSZLFjb6GSt7m6hJXK
 mB+Dvqs42G7AePFs6pIoWJ8mkvv/N5xugCK+WxlwNi3n3DB/qRFhTSnEJd3Jq7S/+Yws
 D259pzubgDfzMkQeC9l2mg6/IzYYA1PkwFsJWz/fyMLiOo6KWqVnS+UTscxaKGI2gyd0
 G0DGle9nJowiJ7fV2neSy7ns5uCSxTGWdX2tGnZOxUgPuLJ8xF5VBc0irWdAjkjcKuFg
 cILw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797256196; x=1797860996; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yLF/fXZrkcJwG3CevWWX5rQVhrCEfF4KqrFqESPqQeY=;
 b=eCdOuIml+bNRF9hc76xnI8F3buMPYOGgDV3kY2MX8hZfGMjCP6OZr6SblU/86+/Ymu
 jShZOEJtqNo33PBmLEniwBVxucg4OcsIC0cnmT5yRf8c3t30AT0pPPTh03YWTvbVJCUQ
 fSxAVI4ylO8vES2XXdo2UAPkh5UbzHXk8l18F7z3U7dcVPmFDAsWyoA3aDIlzlQsqvXX
 bRJNwZqvV5ZxyBZPGfI7nWz5YqnfDxEw0/WTzP3wayuF5yg5EbRcHYAbcdwg1fMwaYYv
 1oC84B0LoMYDJoTZhrMPriMQiURykpR4O0RuImmjktuJDcbUu5BNpbKatmrQf1ao+RCP
 4s6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797256196; x=1797860996;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yLF/fXZrkcJwG3CevWWX5rQVhrCEfF4KqrFqESPqQeY=;
 b=gqsLwSbX+J8rHZD7RS+WxOMpzSTV8wwLIHoPkjHvh4KLUuY8d587qeQQN05TIF8xfS
 OMQ0I8/Qo0k1ZzZY5+MIdyojWOZuEDQqe9sXgLmE6CCzofxDF7CQsnnivrG6JTuMDmrf
 D2NtWTZ0EdS8h7Dok52Xll1/7zt1AdRKDjHT2oIoqbl8sqi2m5qt0c2YGGD3sK/WctPS
 T1rhMoxHwtvWMzcLg/szqPya6oBIpHcHPMr/AmQ+ZfKYXWyUCVUOowWCEA+7GEYM94xa
 ikM1XclQjE+a0LyQmFE8/phCSLsPr3DJBRkBAOwfuAYDMFVTepQLKuCzc8kakdCYm4Uv
 +8Pw==
X-Forwarded-Encrypted: i=1;
 AL+hErHefqn8datD+R9FyosoKPhgIBDns+I6c1AQFrDCiO800EG7OdeONgnAEnIHwIg7dOwEqHAPEbZ24k0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEs1MxSgn4uPkVCK67L2Cqd2JFBRwPhHs57RrtC4MmstXA+ev9C
 xwVH5FJn0PkDcXj0/cGuCLFLcboqYxwMOmJqiQw6M5+yzBTNVl1qf8gAz/fKjaNh2ptTCPM95Pi
 R0uqYQfGG4rIUf8+vF5COlhooNO/DKco=
X-Gm-Gg: AZFdTZfyxSGz1wIjJ2WfoSwWb7KCkvp7EYIGAdpiVhjslm3QascH1Iub0Ayvc8E3MJS
 B5RKTWqWmi1KxcHQvP58ZDm5QQ9FJGwzh/dgxFAymnYJ2LvrTPuEdDuCPU0lAhAsCH20boEJPXo
 PcrQrwq8R1dctW1/VAxHMHcVOxUVcZCcNyNc2hKOQ1yOr6HjqHMbu1/0vP0DZQVW9FcMZxIQsSK
 IUs61l9L/PbHmeeTZu0ma1AphJJsjHSMtssl5VjIonFTYpIRpYCibsH4bomGAtVWN2BBI1qrwCN
 tVISUFSLw1Stc8/PAget7UolBtiEd6fBKblHt+YapXbS9/iHW0WoEfb4LsIlFhP1CHIP8TzjfDM
 ApiMXsdCfjN7t5yKqxZ3X/B0W+ljmfkxYYYJJjcBSWUNwPiVVDbTwuxTR1+thWZ6B/qY8dCQw7K
 vFctEcax+LF+zbl+7CZiyQeKXvfT5xDFdZtSH5yWdjQ3+9V/dzBUshPx+5NgIx/VpdoFq9bTI97
 lmwOBPlwB3Tw/duQZlNzqy8ewnURhhhK+FSXaM+jZdzmwJYNEl57tcVY+4SWFOdl+B/rszML5jZ
 EHr2Qn+Q5//W9U/6
X-Received: by 2002:a05:6512:2528:b0:5c3:a201:eff4 with SMTP id
 2adb3069b0e04-5c50df0e8cbmr2459775e87.6.1797256195856; Mon, 14 Dec 2026
 05:49:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
In-Reply-To: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 14 Dec 2026 14:49:44 +0100
X-Gm-Features: Aa3M54r_vDwXuyjj1ueDzF47e2OLNUrqSi02dhvSCVMzqNa1FGpVYEoHqouSH64
Message-ID: <CANiq72nY67-QtPn-L9d=BLaVYvg+dS6fyV0btCjiad3LznukzQ@mail.gmail.com>
Subject: Re: [PATCH v5 0/2] rust: impl_flags: add convenience functions
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, 
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 1:09=E2=80=AFPM Andreas Hindborg <a.hindborg@kernel=
.org> wrote:
>
> Add a few convenience functions that make it easier to work with the
> `impl_flags` module and C APIs.
>
> These conversion functions are useful when assigning flags to C structs i=
n
> Rust abstractions:
>
>   let mut lim: bindings::queue_limits =3D pin_init::zeroed();
>
>   if self.rotational {
>       lim.features =3D Feature::Rotational.into();
>   }
>
>   if self.write_cache {
>       lim.features |=3D Feature::WriteCache;
>   }
>
> Or when providing flags from C to Rust:
>
>   impl<T: Operations> RequestInner<T> {
>       pub fn flags(&self) -> Flags {
>           // SAFETY: By C API contract and type invariant, `cmd_flags` is=
 valid for read.
>           let flags =3D unsafe { (*self.0.get()).cmd_flags & !((1 << bind=
ings::REQ_OP_BITS) - 1) };
>           Flags::try_from(flags).expect("Request should have valid flags"=
)
>       }
>   }
>
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>

Applied to `rust-next` -- thanks everyone!

    [ Used `?` instead of `unwrap()` in the example. - Miguel ]

By the way, while reviewing this, an LLM pointed out that `all_bits()`
(and thus other methods too) didn't behave as one may expect with
`cfg`s in variants. My first impression would be to expect the macro
to behave as if the line was manually removed from the `enum`.

Cheers,
Miguel
