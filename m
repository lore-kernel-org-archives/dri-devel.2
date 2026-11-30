Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C124B606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KULqSezA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE3AC10E26B;
	Mon, 30 Nov 2026 11:48:37 +0000 (UTC)
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com
 [209.85.167.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 09A3C10E26B
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 11:48:32 +0000 (UTC)
Received: by mail-lf1-f53.google.com with SMTP id
 2adb3069b0e04-5be4716d76fso1031205e87.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 03:48:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796039310; cv=none;
 d=google.com; s=arc-20260327;
 b=HLsampg09v4ho/10wzrnXMOPdX1vqMmCAAY1uA6i6syhUAdemngI45UzMJO8fvc+TZ
 y0XzYVNpAIXDB/BlZ1uidcx85qZJYgOvRnpGkdXGnTMt3SiF31PllZNfhPpji+jsSQPD
 yBvb9sFu6Ra/rAROufqdrcZO1b1HMaP4lHpM1GUIrdYk/29GW+GPl8psvz/oiy5rbBi1
 nxuGoOpgrw1erCgBvQqgfM48yZLzsueU9jLwOIIslf5ZycU63Yd8DOPqRCJiXCU8Xke7
 I4p8NqSLx7yz1Ztkw3lpPgh3227b64MeHa0p/Ps3ae8M2Yqvpc73fsdswnPZprA0CkEK
 DOUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=7podY3xAHvw6edleLaiO6tXrUSa/n6SRCXYgsF4DIWA=;
 fh=SrxEILMyDI4L5MtpJdY6Aea9soZEC3t33Yh9F3YZXso=;
 b=D9KzCxTQnmaJdqZB+uIa0Saln1vMedNUlme6QJwhBh0mez+5qQdh0C3LxW/TsRmsE5
 vV9mqiR+keIKbOZ92frprI7UpCWzhS03W3IaaagxkwnmJWqb2HiLk1URgJILWNeHFkYB
 s2w7zag1leTCAfxmLiTVRVk5IvvqakGgebq5EsUoJhO71UMkBs0XuiAPFk6iZ+emEIXs
 GiKmPv4XDP6VDx3E976278g6H+9EjxpdAnrZpryemIUvHtthDwkqHS+KNZugYLL8iP3w
 6e1zxpFjImHbMgbkCHAkpJ2BelKl8mpIUdzPt9ifuztw7OQTHOx83Ggvcgi6YbYQTD+a
 ORIw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796039310; x=1796644110; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7podY3xAHvw6edleLaiO6tXrUSa/n6SRCXYgsF4DIWA=;
 b=KULqSezADhBOfPpjNmf7bTMM5wfgcXDQjAj2risOzZDku8L1aeKgh3dIK0rcBzxWmB
 QQP2XLkfWe9OudYJG7byXulkectLQ6cTK25KhNb0tiY9roHRukRCfIqU1bBMeNbr9W2I
 h0xYY1pYH/3QNfwpHm6ibFcNqKdLaroBOepIYqdxaDXGL0rE3E+6QcM2DEIFqpXnmpNy
 sFWf442C40s2M4tewyb1oXAWecn7zxLmjl8NGPCfhJAHzU9h4lwpi0qfmuom407byTy1
 sV5ziQ6Bu7SZ/O6rhDSXSq93XDU6+JjZpwYrWXEuD82XNodCuiG5QMYPghLKgMCpebRS
 e2gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796039310; x=1796644110;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7podY3xAHvw6edleLaiO6tXrUSa/n6SRCXYgsF4DIWA=;
 b=sxjQ25WgoTjAEpys/G0S4I8KiaJEoBCnllJY72Waxk9XRWWcAMPNVJf8oe68EpY+nI
 q0GsUpWiWpiuhHUx50c4ZVCJh1BMlAEn9r3Tgn3OYlry4UY7N7ucrjun24Oyibp3E1Ds
 cnEnWVXF+tqnO00ZLJdD9qjz9MaUtyToqIBJZ1XmQL17sx6N8w2wf/zWxtOfRmK/leHl
 wst+SAEkgEN9jyT46VLxe3UlNzp76A35ihdX2ZXInh5IKVTWY0DnsMP8SkcA0bWaI+56
 tkmwZuIy2ArLWw6RU8uaFAW1dl8Xnrq1GsISTD1opW5iA/+GldqrssNziwnJxpn6Ic1m
 y+pg==
X-Forwarded-Encrypted: i=1;
 AL+hErFhwynKNGThezCsCv2P/rIrn/5dECgooCg/fiOhqmzS9rlNiqpizJSLrN32KDydljU0E3X9TUTZ3B8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+UWPktLz9vyb0zNIyH618mIBoeC6fa7hA59f8F2Jucv943ovuU
 BJsJlrLyeDC1TkVqwFOHkjAEpne3F9/vO/N5ePeXhwiN0QPPwSwOa6UmdJQAjlct2dx5MdFKeVV
 xVTSeGn6wNlIYSSMmtwGiGKZNJfo9RSY=
X-Gm-Gg: AZFdTZeGegRRH6NwVpQZV/9VJRfIeTOAsnATjZtoT9XPrnYCr619oYyHgbXW+TpZbLx
 6g3/6daOtnYegAYBCY6wFRz3bfEJ3eTVzWfnkRhjNDX73droRuS3hYvmt39RtZH5l0cbxnWeMUm
 EJVEWsKYLG3IQMblnOao2jca/iF3BW7KH7Fj+Sivfh2erIcRylioLjp9QBwd70zYCJQhlHLYWgF
 kEZd4U2ujjmPi/dCmk6gmAhkVASzIY6SIByGvTNYbWjpWyxAfVWfKQsqfL1K4RA+s7GXh/ADZAd
 1A0EANFGEfxxbWOIcz/0f/3BhPW5Zh2kTikYuIby/ehX9ooUAc0JDCQryx7WakgT2PY2VxmPkdL
 QOvBrEKvPAE/815bGQVA1ry8uaberID2qmejdbduNLpAlbOHOGixpUeyYEHDujVHHeJQYSk/uGT
 kuTXl7Wic80X7mVX2iO+h7M7L9b0yZM1TMttQFY6DR6P8caZ1v04VYO6B/7QwcQxi/7rHzBI+6E
 xtC3PR+CCOiTRH8TDH4Dhg0M5x455b1g3bza5S2NSnaK0fiSrfgdADrWvLX4zfcQiYz0Zyrvtlc
 1QwiHy+Sh8YDDiPvUw==
X-Received: by 2002:a05:6512:1394:b0:5c0:da9:407b with SMTP id
 2adb3069b0e04-5c1bc8722ffmr11832180e87.5.1796039309393; Mon, 30 Nov 2026
 03:48:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
 <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com>
In-Reply-To: <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 30 Nov 2026 12:48:17 +0100
X-Gm-Features: Aa3M54o_04P1HL7ochbPYVpMsqTmcuFR3q59XmrYMV23jp-Sk3rNt0RznUX1BLk
Message-ID: <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
Subject: Re: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl
 handlers
To: Alice Ryhl <aliceryhl@google.com>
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:18=E2=80=AFAM Alice Ryhl <aliceryhl@google.com> =
wrote:
>
> While teaching the Rust for Linux course,

Without context, people will not know what course it means. Maybe add
the company name?

> integer, so it's not clear what values about i32::MAX would mean.

"above"

> This means that there are two ways of returning a
> negative value to userspace (either Err(err) or Ok(-x)), and that
> userspace cannot distinguish whether the driver did one or the other.

Yeah, I am not thrilled about having two ways that look different but
do the same.

Cheers,
Miguel
