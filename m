Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077BE606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvdxPb7r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4737610ED7B;
	Thu, 10 Dec 2026 18:46:12 +0000 (UTC)
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com
 [209.85.208.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E836610ED7B
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:46:05 +0000 (UTC)
Received: by mail-lj1-f182.google.com with SMTP id
 38308e7fff4ca-3b02653366bso111051fa.3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 10:46:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796928364; cv=none;
 d=google.com; s=arc-20260327;
 b=S/zpYMxFFaBWGyuDdxOvQVySMTVnlEYyUDQjpniMVlaN8i32oZvauBQNeUOXt130aG
 UYtDDlPSSNW+c6g1JUlSA5PHOP+ePcdkfY6MRJZqBbokUXiRA1wTjG82obGw2L7mn/3l
 ba2omgEqrIjxoKd9QDPSopJXW386J0bRalmobsFz/DWxNZ9CalmOCjaNcuRZVv60bga3
 f/PvYI3mvMm/3bUQSXF+S1wNo2GPl04fpvNwS6RTyPtdNxY3sVpnIXZgTuaE6rqgkq0A
 opDuCWB41iWk/z5WDUK9lc8yR0zawfsFdStzXgdO+t42WtwsDA/lVfmbVoRHJIKqSdNY
 o70w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
 fh=LbT6ZZTiYJIKEDWt/Kw6ZALe7JY66Pm3EBQTnhBmCkc=;
 b=lXp/cl+3yFiuEQLvO4cJHT1fcWTeUkdat7c9+Iqexeq8apywF2u52Wd4nETdix1LRD
 pDimmHrlRUo8ajobt4QBW1iwfesPBY3ZZACYRRO0c04UFO6QiGGOIAJzGFM3l6ywHZEN
 xcnjrzbow2Vz0X0ksYJHePb3Lr0gW0QDR3BQnzH7S2jTi6nlVImM5rftNa34pmAeptyM
 Ldg7F32W4a1rGc668AQ4a0LwuufAqRp4QV4Kz6lqJuaiX62xua+ZIxPrkrcPb++7BgNE
 +Ju/OrUzPpzCgadUF4GcOfxXIulpvR1A6r4tnqAAYs0MhQSIQOSWSb7M8xG712dSkDuD
 dbgw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796928364; x=1797533164; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
 b=PvdxPb7rFuPZ9U0AS5VI94x+Q6oDhSJfcaCzyo1DYATM2UybTe/RDtlaswIWzqgEh/
 Yzta5TBM+XXf8d3GvS9azufXhgIqJn5QzR6qSQI7vOOfTazoMNgCr0M5qYs2nFVvLK4v
 so2cQ/2jTBPeSqUuVPnIUA55dudavLE8pkNeikksKsZFFzAD1YUQjU0MlQzlzf71ojgv
 8FE9xM3S3RcDC7L5bqfwKdGJteoURKd7L1xwogbH6N4+joZr7ysAg4YQVUtGoTnSh05s
 9HIZtN4H00fgHjI/cWW8AV/CZDoOL6Hep3mfqEgZ5VmcBbN+xOYrPfJo8MTWfZTJZVxA
 sePw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796928364; x=1797533164;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ivpHEfi9T8ipSxGp2SjJ3nGGXeZ/ewvU5Igt0RnNxGk=;
 b=NvDWdB5H6xfBDC1ozYMT6YF+1LfFtE+htQMgLGBnmgOT7g4rOTrkWx5EYx3l6R10dV
 8JX1D9J0hVkIzhJm84T1vhLA9SGs5WeWS1TEGMesf0ic8uWlRUnSFPe53R46MCocQH1w
 3eMrMXeFBX0PW3zCB5U7ICQMTuqbzHRvjuz5R2VgypQZeIPOdIAAGMChdXibGG/8z6nA
 U/GBl0NGmD2ugDHvYQwG9Zd8fEwOeUyTJMf3zGd/SkP8TJgIuXI+LIuXSPsPxOsNUckf
 fe2ct3cgbWRES67MfAzIyhtvszgQVrcpqL5SazLJsGXEr0BOhAl/kd4VpyOasMnV+b0x
 ZPqw==
X-Forwarded-Encrypted: i=1;
 AL+hErFOtdIzqTi62Ic4vZ1LxzXld8ETXhU/91ZibVfatY0enh56K5317PJFopLUQ4aWAanT23yY9kEsW5M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGoEmBqU8yQLGvAcY7C/HrvCvgfUODJX2PUuiums9w66YUlKpzC
 Wx/9MVw516XcVjjziyTgUnpb3Rpnh46tcCaYOKUn43/nXdV+hhD8ud7kDLf3f+YM/X6yi4fyGog
 SboYiT87SA+7hn5gDG/OfydA3g/rj0mk=
X-Gm-Gg: AZFdTZdOREHClWwL9tADg4qPwjiI+LotTIUTCmL+pUF0ElWBDQH2NNTgGzuIW+PdSx8
 IJVNMgdzQnRG9vdsk5XyRcpnWqqVTFJCE4sUQyXTYgiaqF48P/3gMtltzs9U6OERplBNVkSNO1P
 g79WeQASo5g+gpKSPTuPlgaU3c7WpUNtz/L9r7ZmbZe4JSNcONTn84mEccvrMCVgGLa2u8xu0zq
 qXjZonpR3kUYdLRZAf9oXvgQfqkq4/7hgA/g5eH9dzNohmFlh5MV0nGkaBoI5f+4fPc4jxmOvei
 yE+tSeZj7oLLFWg+giWWvcW9/x8Fche9MZPa2lDK4sR2bV0sDFSBwDy0l+oP1UjEazWYcF9zcFf
 v7sBR1uDXKGXBDZ3joFYePnHdAHEFKtr2snUkWuAIJsTK1oGbrh3zxLBUIaNEnSJVV7L542+kC0
 Bn14xXfsVoimzFGxz4XZGxZGLxwJvNVDbmgfBmVWDO7T0/LNEBNpd2bomjc8FCkNYbR8fwB9vzI
 OgwkkMjLMNM4Yy+SOd1fxLhgtj9b7ZZmhOgTy7MS1Ur7isUM5kERz67PMuxN/YtnCfl41lNH+di
 wEzLI76kF/yvQyAXWZY=
X-Received: by 2002:a05:6512:3b8e:b0:5c1:57b6:c731 with SMTP id
 2adb3069b0e04-5c5053f26c8mr52998e87.0.1796928363753; Thu, 10 Dec 2026
 10:46:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
 <20261210154611.2648364-2-xinmengs@nvidia.com>
In-Reply-To: <20261210154611.2648364-2-xinmengs@nvidia.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 19:45:50 +0100
X-Gm-Features: Aa3M54qYQaq2gP2n-WcIzAl5VspcRjUbmP50TBPONy0ijr34lCF2lHLHply2TY4
Message-ID: <CANiq72=pQOHrTYdXFPA7DE57LJiTUL_wd=-uL9vx9_pE8ASVKw@mail.gmail.com>
Subject: Re: [PATCH v6 1/7] rust: uaccess: support bounded forward buffer
 traversal
To: Simon Song <xinmengs@nvidia.com>
Cc: dakr@kernel.org, acourbot@nvidia.com, kvm@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev, 
 linux-pci@vger.kernel.org, alex@shazbot.org, jgg@nvidia.com, 
 yishaih@nvidia.com, skolothumtho@nvidia.com, kevin.tian@intel.com, 
 airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, alex.gaynor@gmail.com, 
 boqun.feng@gmail.com, gary@garyguo.net, bjorn3_gh@protonmail.com, 
 lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, 
 tmgross@umich.edu, jhubbard@nvidia.com, ecourtney@nvidia.com, cjia@nvidia.com, 
 smitra@nvidia.com, kjaju@nvidia.com, alkumar@nvidia.com, ankita@nvidia.com, 
 aniketa@nvidia.com, kwankhede@nvidia.com, targupta@nvidia.com, 
 linux-kernel@vger.kernel.org, zhiwang@kernel.org, zhiw@nvidia.com, 
 boqun@kernel.org, daniel.almeida@collabora.com, tamird@kernel.org, 
 work@onurozkan.dev, jgg@ziepe.ca, bhelgaas@google.com, kwilczynski@kernel.org, 
 dri-devel@lists.freedesktop.org, peter@colberg.org, 
 "Liam R. Howlett" <liam@infradead.org>, linux-mm@kvack.org,
 Lorenzo Stoakes <ljs@kernel.org>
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

On Thu, Dec 10, 2026 at 4:47=E2=80=AFPM Simon Song <xinmengs@nvidia.com> wr=
ote:
>
> VFIO PCI drivers need to bound user-buffer transfers delegated to C
> and traverse device-specific fields without fetching preceding bytes.
> UserSlice should cover that use without a separate VFIO buffer type.
>
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Reviewed-by: Gary Guo <gary@garyguo.net>
> Reviewed-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>

Since they are public now, extending the documentation a bit could be
useful here, i.e. for which cases one would use them (and/or an
example) and what to look out.

But that can be added later:

Acked-by: Miguel Ojeda <ojeda@kernel.org>

Cheers,
Miguel
