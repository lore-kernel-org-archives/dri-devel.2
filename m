Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F1B606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HDIDaOBq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF9B510E935;
	Wed, 16 Dec 2026 15:43:47 +0000 (UTC)
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com
 [209.85.167.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 628BE10E9CE
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:43:41 +0000 (UTC)
Received: by mail-lf1-f54.google.com with SMTP id
 2adb3069b0e04-5c53f7f5334so206076e87.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:43:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435819; cv=none;
 d=google.com; s=arc-20260327;
 b=pVj7vAroAAG4L5vY03ulGYYng5YLKnMJ9TFce6+Ga9Jb/Uvqc3PqPZan7fa8AuQlSi
 0Hdhf9+kOJT4/luaXfLCzEXMqpOJiUtb01VUj3pWpSwxJGdvvWythQZ6drbj9yAzNnhk
 keZe36+SOKHUuF4bpxgwMFg0APNKK6eTu3gqGLt+GLZ2SUuDULG8XASBoIBifV6oNSGy
 MOh2ehSnGu82X8w/nyyT8+3XmM4UCshxtek9kZ2ieg4V62k5bR/83yxMlfB9pJ3K+6St
 xz8BTC3VDA1NP5Q2DBTwO3kBdcLXOtqNI0PLtEE/i8OJfqkk2vGeA3NRoTpK5OCzrr68
 0/YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=XADt+IaFT/ef+5XnYiM4gHHeboRBP9Ku3RB5N81x3PI=;
 fh=RxvrkLBcGAzr0W0KgbmiwhEuYs1eFYgo3N2yk3X5ES0=;
 b=TKfuT3H33KPpltysQd9hfkD2fnTQipSzaVOSf6erYqLq5e+SSlFafwba2JGkFjoGkv
 43D0XtJz8EHZooNr74ctKLOYBIRSDTVv5EALTi4ijHg2HLT7Q3doLZYEFBqOZUyrfREM
 GbqDaTJQk5my9nr6CwuVOiRw3SLf+vOofxyZg3inGYzJylNS3cMB/hTLKEMcEmmn8fya
 6MrMbeL8Fjtf9nxshNpQMc+lgBCFoAV7tbEyXkxhGMjkP6EJn6W2qnnVgnKFNzkycm1z
 AXB+HzsSgYId08yMXkOhoTQqsaoO7s3xv9IHWNWOvtRfwqbZFluU61HyOoh8I4YHml6O
 f0RA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797435819; x=1798040619; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XADt+IaFT/ef+5XnYiM4gHHeboRBP9Ku3RB5N81x3PI=;
 b=HDIDaOBq+zW5p4n9MZARVzJyeHy4ZGjTQasOWakQDlD6zGpTXTum/57OvUaagzu8xS
 KgBDydDQ6o9fRLER4mXppF+1/KhB+mkVnrAhlatUmd3gW+UNje2ZgTosH2/MpiRN6p3Q
 1CQIDx/PkgviSGt5u06mys8LMm4mn3ghECBxutJSS/qXujCLBaAu/Vt0bOnDFHiD+MNn
 33iyL6qEdiKTGsXUT2qh2sZPyCo1brXo9EzYS0C+UZTm0rdgmo+uEzmK9l0BvvKBzQBV
 llEs8Mg7O+ZC2+OJY0mZpqQZWnCXPUwS+zJF9WOhklHwdmqfOIBSfOdHuWgs2ZbEN4hT
 Xh7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797435819; x=1798040619;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XADt+IaFT/ef+5XnYiM4gHHeboRBP9Ku3RB5N81x3PI=;
 b=ovUuuPJ97N4XRB4JfLcJW7adiDfTIZ2ZLqsREdhprdM0Es7zJ4CnXo03u5b9p04hda
 PtNZ2VIdrusQDxYMyE3bNF2T648rpKznj/rjl3esxZOSXKlCPWgK7wbMwWYK363jvd8v
 ERtcUDKLipz9XnnUPJVebONLrOp5hgu+fHqldkijvs852RQZ5HPduRn7hK9SI4XGRlRT
 zJ0X9jo5Z2pz9F1kWfzsXuJYGk8vBLMYrh4/oxf6M8p+2JfOcK3XteaSyncrOc/v7n1u
 kcNZVUyTJGBafoMZmAZ1ebvXoIWXcBtA6NDYDLp2OQie280DZF5ao+/a5X3b/uerHt+8
 w4KA==
X-Forwarded-Encrypted: i=1;
 AL+hErG+vINBFn30Zx3A5ivhi2GoALDjrFE8VFWN8KQFurEBomJ+BSfihzPYOr5bKph/B2fRazzT9Muxqb0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEokbVPx4QDXN2+LquxhkVNesNujY9ySbHppXUJCZUgXVTRKzcm
 r3X/ZlpHs7jHUJ56cN7sefqyOtkYRYE1nXWaPZYiSfsPVltQUbcFUloMQt1B5orBO5Cslc8nCoV
 JXgzsP2i9EyMsLlI4p1U67K1IEO3r9p4=
X-Gm-Gg: AZFdTZdB0ai4VDhgu04PWwkXCdRpFU/19g9fcNzI03fV2s2/DuuW3MCza3wkoD961en
 3augMEBgvZaJ9/ufD+DgKbeR4Z9pGSwTgiiOXILLrTlMCZ1yenJVGNbSgtqGYlduKjEgeCLwGo/
 Z8svOObiqoxNqB4+bhSvuaLXKBHgyFD8hZPsXIA685Vd3DyLv7eV+7jtf2psHL37g/yHdd2AD7Q
 UiIolzG9Um4a2K8AmdHf+msgSfcJFYZ9mkrHC27XgxyTfLRbMocDHW3ylwD/wyvsSBz7vK4F4i9
 5SaB4Is3LtX6PKqs0npg6Y3q0Pi4t1pNA16oIBnupvj8ezxbH2z4bx+z4PC44pdg4Y4Sv+6H7WD
 LynfckThoVj/cQ7WyG3wsBMzRWBL6WWDJqg94df1+5Oi7VdlpInIfz44w3KBrrhDJQvAQXbZ0f0
 L4XdbSBhH/lF5xYmVX6JT8hjztQSo9G9UYWYVBsBfDLJjBNSYlB3CsaSoa59JYpfPlze80RsjC4
 DkTFFSYDgV3a+9l1LNO4tHWB4h552nbjf2rm/6L+Z4Fy+umNT+0FM9ibE+/l2Vj0+koanGD/f+O
 YXEyYimHN2Q3vDhIUw==
X-Received: by 2002:a05:6512:10cf:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c54bee148amr1121892e87.3.1797435819122; Wed, 16 Dec 2026
 07:43:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
 <20261216-drm_bridge_bindings-v1-2-6d6239c260c0@redhat.com>
 <ayJVeOpTX4WHNHdR@houat>
In-Reply-To: <ayJVeOpTX4WHNHdR@houat>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 16 Dec 2026 16:43:25 +0100
X-Gm-Features: Aa3M54rFxdyWy5RrlbM3HSHqwoBC8Fg8fEVSjXz61lKPjqlFLrBYGymz9Gq9Buk
Message-ID: <CANiq72nAY5z=SJTVr3YQo_kxkV+Okrj7JVNE0hidBrjn9hENaA@mail.gmail.com>
Subject: Re: [PATCH 2/7] rust: drm: add connector abstraction
To: Maxime Ripard <mripard@kernel.org>
Cc: Albert Esteve <aesteve@redhat.com>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Igor Korotin <igor.korotin@linux.dev>,
 rust-for-linux@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, luca.ceresoli@bootlin.com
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 10:17=E2=80=AFAM Maxime Ripard <mripard@kernel.org>=
 wrote:
>
> I'm a bit uneasy with duplicating these two enums. It's not a big deal
> because both are uapis and won't change, but they might be extended in
> the C code, and we forget to update them in Rust.
>
> Is it something bindgen can deal with?

The duplication is bad, yeah. We have been thinking about this for a
while (and better Rust <-> C `enum`s in general, including
auto-generating the fallible/panicking/unchecked conversions):

  https://rust-for-linux.zulipchat.com/#narrow/channel/288089-General/topic=
/Enum.20handling/near/392620696
  https://github.com/rust-lang/rust-bindgen/issues/2646

It will still take time, since it even it if lands, we need to wait
for the minimum version to get into Debian Stable.

Meanwhile, I had a workaround on the kernel side that catches new
variants at build time which we could revive, but it requires a second
`bindgen` pass which isn't great:

  https://lore.kernel.org/rust-for-linux/CANiq72mgeVrcGcHXo1xjaRL1ix3vUsGbt=
k179kpyJ6GAe9MMVg@mail.gmail.com/

We would need an actual C `enum` for that, though, i.e. not `#define`s.

In any case, I would use the constants from `bindings` here instead of
the literals.

Cheers,
Miguel
