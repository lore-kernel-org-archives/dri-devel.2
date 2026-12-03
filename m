Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4AC606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bajazHsn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD672112798;
	Thu,  3 Dec 2026 10:42:15 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0ECC1112799
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:42:09 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so99595775e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:42:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796294527; cv=none;
 d=google.com; s=arc-20260327;
 b=g9LYyHm9wacVkOlKVQlU5bbz8sk3D7DnZZlgOnQd8Ag2OYDxMJZmQ772LzBeHwPFy7
 laPOJyMDJRc6yS5EdPDr74+3i+l7BbGqPlZiRO58R52qO+rjxlufq2BV0e3pWXYRaNf/
 BdkY1ou9RMRqYlVd6goCKGaBIkHlolb4slgHPvaKrlj17VKzRQP6Vax/YFZgLKvs+V7j
 d5bpt4pHQG+1EODtv7mL3LQpUV3uOnFa5a2salw9RQEPBXBvpHOEyuE4FQIP5huyLCE9
 hvTwgnhaMAASN9SoDG6xdpjHfwLWNALu91qDiG9xnLHWwUBPbXuXC5vOXVKqp9W+hdM4
 dDiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=8E+hiAfU8Aoob4Rvv01+0Vo+NXG6d22mxPtUAbM0NGs=;
 fh=tM5IBt9FTg7JRgqNj0sMaSxP8w/ErzDCoEKZhulzGAQ=;
 b=pEX1emdYqbz80F9xMLwo7kIqgA7OJ/0AjX1VxWzx21Q5bGSzCpcv1y9LdYI1XyKBUS
 ujXTQhgHnuwzSt7u3ppVE0560K70gySAUwrxsZ7hzJSuhkYhLUcUQmHMKU27t3u4lJV5
 AF79V8AepAyarQscEWO+l+xa6s5mTFmpKmmQl+WeH3nRHEmFuuC/PMVL1/yKL+jL62sQ
 IDLgY1d0VCFFBzn/8oDFrSHhRsAGv7lc3kg/FpdBmGMzp+4uHrFLxl2Ofj1PbPzM6e53
 ktpp05aheISv8OvQLrPaphBvTLiBq7xVb4QbjkkiqIeAbKw37EKBu1FRE8Kt058642Cd
 DlHg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796294527; x=1796899327;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8E+hiAfU8Aoob4Rvv01+0Vo+NXG6d22mxPtUAbM0NGs=;
 b=bajazHsnv45NCD4dqwIDQzS0P5cWRYaFBXvS36947c3hhyXrkE5g4UQtxZU0w6JTJS
 Zn1WKy9mk7y8WPzPFfj2OSyoEoiAGHsEWUaEYT8YslQCvG27EDb0qS/MHJQ6Fn8bZjdP
 HVJ0LMVuE5vX25dzPWnW3W2OXYHYhosw9FtGttrWRTFKe98I5w/+9O5T+FNsnX9Y1uZm
 GQkqTQs0vAr4sr75D10E6RSmzuDJDUWc+pbJuC4pYMEKZJJQW7BmqO6Havav8izme/Ab
 +J7PYnDeXBjS+19CkMCva4ZtfcD7uMRZuqX97nMBQHVMvLIHGzf+wBRk0/joEeB4QSct
 LclA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294527; x=1796899327;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8E+hiAfU8Aoob4Rvv01+0Vo+NXG6d22mxPtUAbM0NGs=;
 b=pUZQzDEs4vtBdPnwUA0HmqrtSNm9ixEaoEKS6noqrOOtlWmQpvPsamMR37lVFbe1kR
 S5tyrjB9CeRoro4JJePHt51A5JsBA9EtXfSBI9YqLI5zbo/iXIythyDywtznUoz7Jzmk
 TbyPoHyVtmaWRBwWNugyqtsnBIavU26jtGLfsiTyW2dppIXXLWZ7FAOSREBRQqQq6/NH
 lDdS+CQgC6dM9iBghMtQvjWeur5TKXYkOHL2HJa2F4FrpZ4+SOZ7ytTVQX9+yQETE31F
 3yvVA/xn7RBenrBnnIrXJgWgU81PiArmTs0BQIKqvJRd7258m9WRrLdMKmYyvNSshPBG
 8A5A==
X-Forwarded-Encrypted: i=1;
 AL+hErGnQZ7r0+sPnr+DG1sxdCiCcckD4swWHDkooBKt8GrBM5EJJ46w/rXosNwZ4dZaajThoflLB9EJHWc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8DdEqg6rqN+i4QOL4Sc2ZJwHNcYIvZFFSEHw7d4Y5xxO+/1fdc
 i4ZmuoBRZ4sKhii4t9KHJ21zMr3Eps1dQFQO41VfjdBvqHMipTwvV8+oo7qTGakLlWyKUItiF86
 8rapfcmVjrt5mNfBb4n++o/lYm7sgquBlfmMHvN8x
X-Gm-Gg: AZFdTZdGjwgeeJPyorVyVO0CJka80TDOq6zdic9wwPppcPFXwJbypKEyczQFcHIgEdP
 9C2KjcJaO2zGR6cIm6stB1ZpB2bKUPZfrHzw8Z6FaI3D97nDT6IPv5AWYMSaxsy2HRkGZuauxAw
 viove4vFwLRl+InMltNeTxra8sRqazoSN95Z0Vfog7AO41cJFP9Bi2XdD5onHjRVrh8Uo/vZKeC
 ix+viaMHIQpaMDYSakXEeD9YMEzqlrafCBhvIpgBGdDIODWgWLIXoycNWYG/eixaBeBJzHjXhnh
 NfK1ZraAu1dYwBfsbRGpPEscrib454c54tbj2k25H+B/huqTHL5zT0SxUfI0EWEUnZLn3UZ3rEt
 s8OVjOQTfqsV4yokmki72zTdFzPA+B7HvJvs/aQe4OsCwFq9ixXYJr9fcnCn5r2eCpb/R29p3Ao
 1nEK4rpiEcO0BT
X-Received: by 2002:a05:600c:3ba9:b0:4a2:1050:aff with SMTP id
 5b1f17b1804b1-4bb8881c741mr1009602525e9.6.1796294526977; Thu, 03 Dec 2026
 02:42:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130231950.955224-1-dakr@kernel.org>
 <20261130231950.955224-3-dakr@kernel.org>
In-Reply-To: <20261130231950.955224-3-dakr@kernel.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 3 Dec 2026 11:41:53 +0100
X-Gm-Features: Aa3M54raIfxqcCS0A-9Zle7-O2J5Hq-FaaA0Z5yZlGKHZVq6Rcwvcq6Fp7aXd7o
Message-ID: <CAH5fLgiTEonvwcAw_jb6X1CaHPJz4E9w8zdD5NOVt1br8P7rAg@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] drm/tyr: use pin-init self-referential support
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
> Now that pin-init supports self-referential structs, Arc is no longer
> needed just to share resources whose lifetimes are bounded by their
> owners.
>
> Use pin-init's self-referential support to share the MMIO mapping, MMU
> and firmware VM through borrows instead of Arc, avoiding their separate
> allocations and reference counts.
>
> Hide the invariant resource lifetime shared by the VM and its sections
> behind an existential lifetime that outlives 'mmu, so Firmware only needs
> a single lifetime parameter.
>
> Cc: Gary Guo <gary@garyguo.net>
> Signed-off-by: Danilo Krummrich <dakr@kernel.org>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
