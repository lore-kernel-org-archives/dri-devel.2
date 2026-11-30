Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CB4606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=inZ4e7zO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A02C10EF38;
	Mon, 30 Nov 2026 12:34:04 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2EBD910EF2F
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 12:33:58 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so101122995e9.3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 04:33:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796042036; cv=none;
 d=google.com; s=arc-20260327;
 b=gZ3ivai6YAHiv8m7D0EIa6HXMy9AWAUJcj4Jxe4DD+jkW+E1XwgU5aRV6alORODZuy
 07AjN6UxLwy+Otff+vQKdFwJIWtwzSQ/IYnK59G93MYDhSmu/fWZk9Hwk1ecEFhQpPh9
 jidTYcOjCrYMMBuQ+Afn2nwaPCHTfHTKI0qM6KPeiYLJJTgCn+KsbHRKM1NdUebKVcPp
 sIfd92PV+7FY54uPnw2llt/mADRVXOJ7L5v/w/Otm1ypd2MZf5HqjfnLm9h0HYw2W9G+
 /naPTnHH5vz9oPJ5Yi/x9KpimUQhmJ+hmEpUyUTPLDWJHWcXZ3TsYMrjv1jyf+brRmA1
 5pCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=KxoKZwcjK1llSp3j4h8AGmwnjvh8sqh2koWA9F7RHWk=;
 fh=RYdrflK0uuR4DFOvM59ZZr7wclVT2WjEtxiBu8lBT/I=;
 b=kNFMxu+tkRWqKBVsYnhI9ZRfwvz6GeoOWl3PI4CbxKI8VCFZdW5ZNsBh1Xa99UQHW2
 1e6yVEJCS6jFSIAdFtZUVd/YuyqLlrQxrwZkygsp5JUFkUrQNl0j65+REG7N2puRHCbA
 DLRrVTpLoEJXwTJHjfGIB/UvsXB0CFgj1C3Qv+EsjlCX2ZWBEIAfb/hI1l/9TpJZgyTq
 6yI8TKQV+FxVtkS8/pEExwnaa1A9Fk1TQEYkSDftTS44hq8phXpjOSOb57SS6DBZt7mE
 kwGyz8MXERgwJolEkDlDrZvZgRywkK4cerlvZ51KCcFVu2CExFPYFYiS4f929rE+jA9L
 MdcA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796042036; x=1796646836;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KxoKZwcjK1llSp3j4h8AGmwnjvh8sqh2koWA9F7RHWk=;
 b=inZ4e7zOjez1fbjYA4t7OqujLD0yEZw4yty3hV/CE6wd3uHOJmMwfa7Ggz0zHxdA5t
 17TCn/UA1WkODwBmL3uaGXZcuPXrRAeiyXn6jImq6hKUcX1CxFUSea7s90mU6KdFOiGl
 1XM03KoAc96Hhp3FXPiI34P6c8yZHQhBoVriiLorpkM+TiXg5ecdc4FUJl+WcNN1qIjw
 7SVXMPsILva8LaEKTXzDaCLeCQoQnhS4KVJlyM94E9e+blQN14xRzAfwOydE7THhOD3D
 G+MWyezZjkNFJmdMQwPpo/npMhMV1Hbn4eXdjcHW9GaaLMn3EAannqXwgobNZbus/5w5
 UDzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796042036; x=1796646836;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KxoKZwcjK1llSp3j4h8AGmwnjvh8sqh2koWA9F7RHWk=;
 b=gbxxmLpBPUrim0ejdDNSsCSPcs1pssFy1Xh7LbIR0CJLLdN/KJzCi+lis3sVUmRZg/
 138UB8CG2XhJ1s0VueSzQpCR93RdsQeOiIsgS8tDRdRl+hKrsqloj2fLPaG4t7VzJApC
 uC06z+6408nSo0LTAiWnniuerapp8qRAYlAvzgGDyA8OBfMMRLe6pn9NKyzz11JegtUR
 w1AMYYNzjJRy0OtftHR6Y4+ZTZnVkqJ4qV3T1LigCaQFIyvR5Kf0ETl5rlkg/OMaVLSs
 5Eg+HON1FdC19JF/QwujQSdV9cqaxLsI5feIAEaQ7d4GH0OdWdENsqrLANmQvyj8D12g
 2hzg==
X-Forwarded-Encrypted: i=1;
 AL+hErHEfrWkoSPPWryzOVadNSIw5FMLPLe56+WiCm25Ua6XIK3P5/FnDkczqLfXYA6kFDrFo1ooPOCMjfU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z89FZGd2V7XtArIdRCWhVSJGWY8/BYKYL7jKoryDqlILI8AkAOF
 c/kpg69o2rmLn64/OtvK5AIyB8wbpWdHW+aZIvO0YGTJauTDH8FcZVFz3LSV+yiPFfuy3fQ2z0y
 043/PKPywHgDIcExZhBnOUtfj3ag5B09LY5YpEYEa
X-Gm-Gg: AZFdTZdGk/5oTpAOEh0fANC657WyBqB5FtRppdH8IYqkFmmBlaw95ZeIkOnD8a3IWx1
 tQ8+gnKbc+UEUOL3Gbm9NA2mqiSbOcdDvcN7X1jfgEr83dzEq72dLCP5gFCv3x3snWa+K+a1YyH
 VGIHewW8gXLIrG7wswg8yb7irvCy5jS8LvDxsgXCmw9bNtn/R/v5W2lbPPI02fT/9NM9pjTJ+aF
 xQWdxFw2EcxuNIblXdHCK628CMbUBT+p5cJIp4uL0K2mQYGzC4RK2vqVZrwStDd2UzUH3Y0h3Ki
 db8YYrwdV7ju34G6VTXl2VjRNNGlhAUyXy4xmj6Aes/ZOXl300X8ZhGg2bNIuwqr/teYMNLmWSV
 Q0lfIO3uui3QTK3EUNjVO9C69c4kDwEZOLkz9khKeC+AyxztrIOtsIZBReV4VBkbgFv2R67wxoA
 ExI90CwacMU1hemdZc7G1k2tjh/yLHuTWvlDv63qMzJMQv
X-Received: by 2002:a05:600c:a15:b0:4b6:267a:dd6e with SMTP id
 5b1f17b1804b1-4bb88938a62mr676919975e9.28.1796042036067; Mon, 30 Nov 2026
 04:33:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
 <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com>
 <20261130114313.GA41778@robin.jannau.net>
In-Reply-To: <20261130114313.GA41778@robin.jannau.net>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 30 Nov 2026 13:33:43 +0100
X-Gm-Features: Aa3M54p0Izt7lOhV8gqaNu8XvTZkmer9kHRxe9COyxEWLhGaKz46bHkeC1qR9tA
Message-ID: <CAH5fLgjHcJX1iOEYC4_7nnvxe=cMHhas_CpFq7D9RGTrYcqX5A@mail.gmail.com>
Subject: Re: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl
 handlers
To: Janne Grunau <j@jannau.net>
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

On Mon, Nov 30, 2026 at 12:43=E2=80=AFPM Janne Grunau <j@jannau.net> wrote:
>
> On Mon, Nov 30, 2026 at 10:17:44AM +0000, Alice Ryhl wrote:
> > Currently drm ioctl handlers return a Result<u32> where errors are
> > translated to negative numbers and values are converted to a
> > non-negative i32. The values above i32::MAX are considered erroronous
> > and mapped to -ERANGE.
> >
> > While teaching the Rust for Linux course, we ended up discussing the
> > above after a student found it confusing and asked about this return
> > value. Of course, the students knew that the C side returns a signed
> > integer, so it's not clear what values about i32::MAX would mean.
> >
> > Based on this discussion, I'm suggesting here that we change the return
> > value to Result<i32>. This means that there are two ways of returning a
> > negative value to userspace (either Err(err) or Ok(-x)), and that
> > userspace cannot distinguish whether the driver did one or the other.
>
> I'd argue that userspace is not the main problem but allowing more
> sutle variants of `Ok(EINVAL.to_errno())` in the driver may hide bugs.
> I'm not sure what happens if the the ioctl returns a random negative
> number and not a defined error. If that ends up in userspace's errno it
> is probably confusing as well.
>
> Would be using `Bounded::<u32, 31>` as return value an option? Do we
> even have DRM ioctls that return a different value than `0` on success?
> If not and we don't foresee ever adding them we could simplify the
> return value to a plain Result.

I don't think that's a good idea. Too inconvenient for the common case.

Alice
