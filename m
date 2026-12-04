Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F00606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mzS/SHPw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A98AF112F04;
	Fri,  4 Dec 2026 11:43:32 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2C7A112F04
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 11:43:26 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4a2d6d01ecbso4610435e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 03:43:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796384605; cv=none;
 d=google.com; s=arc-20260327;
 b=jId2RXH4x+6s1VzIIHmdHG+hSmVsfShZDe3r+THgDj9XdN+aXIe5ap8wOJpMl0zUuE
 e/UyKHgBzzKWgSg4RN0at9WP2jv5MkQOtBW6gDSPQ51Piw7I3z0RsAceouaZkFcTO/MW
 z5IaGvV1zkKivKnZToP5FiQZaqoT2jfMe+7oNXN0rQTEUIcWlRuBATftg5ZOjjjhNDhl
 2J4Rt7vKbdVyGc15vp2zc8J5YfXhAl/K6k94mwpvVS/k5e2DXrrheHzqGWxihrQhls1x
 7fmVp8bNxrjTxpLA7Bb1+R+12g9U9vXic6wckCSGL3JdJMsKSodm+L3CyTd+kNsrdZNg
 6Ygw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=QWtCkcfeR3gFV+s5MatZEQqrscH1+YsOQamzjb9yn+E=;
 fh=s69qHLBrrHxSR9zVYhZ1QyLitpnq1dwcB+hBd/3I7yk=;
 b=IjU6mmcodwmsR9qTWrSxcAah7FAhlraTS2Fm64PKr8DkQ+kMm+mfYTXHULy2DaE50P
 dWEUeWSA47MoyegLrl1Aw/4eZ1QCKm1a2wLHS94tn/v4vDG6ZJDKR/3ND9V+QW67zo/s
 w9JZk0FFoejlZDaXGT3PKf9gmlRTQ19iqIEho8O/dHGg4dtd0A9leH8K4/s9TyT9MDSE
 SvTRvWa5/Pc2NPHsYwKjrUAcy6SE2EE2QFZGKcEV6kTB8hElns7hTQQ1hy5NFS6zt/9d
 IqSs68Ui5CPz1dqxM/M4U83Ao1jvTPymEJOqnR/cYzXUfFDN6E7bJvvKxCUFSbc/roXh
 IYhg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796384605; x=1796989405;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QWtCkcfeR3gFV+s5MatZEQqrscH1+YsOQamzjb9yn+E=;
 b=mzS/SHPwUlWofy+eP4dQt6LuITY368zPxduyJGrynVCsroelqSdqEtUWPAKpDOlR9d
 GXJVHYtjvj2aRmifFzAEBpadWppoX9jaoWos4H+9aCC8CaSY1vzJiHg2kks9jXVBKmAt
 o5+Gmnmor3Pob5otfjseTU3N8kzSV0LYmaszT02y/WGrbfo9pu6FDR9EyTXr+VeKMmVe
 AUNwtjQSJhEoCH1WHvYxG0fLLFZtECparg9BLhXOQN1F25MCFcemdZC5v1moLzJiTDza
 U3+REyZNvQtnUHQQyTb9DST/fg4zn2MUvxM7VL/SG49b3uZMvlWuXsD9tj2qU+sa10YG
 mUvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796384605; x=1796989405;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QWtCkcfeR3gFV+s5MatZEQqrscH1+YsOQamzjb9yn+E=;
 b=1xZfaK8l8rbYRIc+n5U+BJcW4jiQTxnVzNfl995lzycGo6GRuZZ7B0FhpA+sqSwLjM
 sRfzL0BEnNBhLjMgSL2sZVgJaPGADzKTDbEZM40IjOQ4h8/AXV0lFYZxRYXZ350jQVxV
 aTXusZIB094mLTS48J6wb1Jo4kROfrkx0ktq8pstLJLwA8P+TlVfD4hCwUmKU9rWnSZH
 Vuv/PlwulGuNi9Smr1rK4OxvaeuOjbieetqocwm2C8LhxlZAPUEv7f2MBCrK5cTRVsgT
 +IoSINJMvOxyZoRmdwJ3f5iu10gEG21XGesDRp7u1V9U4arMar/1NiIOzhk+jowZ0S0E
 ythA==
X-Forwarded-Encrypted: i=1;
 AL+hErHNz8XzGduXdi7uSFBsscjV31Csy4y6zzt3rYYH7PGR9DHCMvycXuzxFqPhSDkFoEh75LqZoSkWeXo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+8xWmZ7JYAHrQoKShq7pRSHQbNP0zgwM7Zsq7zBsRWDkJGeCaI
 ygMiwZ8LbjsNKkibXigryKjK5LSDnulYeIJRibaKAzMUx1CQ0dCF3mm+3ByFRebsxRf/9IQ/hAN
 gz3fryY/MqYZD7CNQqjW88MDBToDpnOkL7nF1Mv2F
X-Gm-Gg: AZFdTZeg4pmIq0l5A3QJNumRAJSZF/WpXzvfE4zuchpbbO5DoVwampBuI3LvpDcaGTV
 LNUusoU5qyXW8HKF79plGllB5vt2uEAIVBRpnRkiiEHbVSZvyrgLr/B3K0zlxAnrFvtZvPEq0Yo
 //HL+YihY0tTDxRHAOgFcv9i2in4Nzr8v3lUcExmGMzAG7VuZqpCAVQRV/tPhlLSnzUOMLugfvT
 SMz3niE02nJmOnHYczbK3sjsrZYo2ojTTWSRmtaq9N4inFXtR2xPMkvbsaRH2Pzu14Ogi+Ebykt
 Hj2CdB4T8hQjpXjegGBpawYtTQoAcegHg23qcSxWMoBLUEfSASKc5uATNtM16Jy6T1CF2YbK9nD
 1UMoWx7nbEvYK38Tn0Y02wbGS1tTSs7x1WpiC7hF13NzAWnjHQOUVJG4j5lqN0jYvXVNg/q/DXx
 cWvPJm7y//VumzeQ7Kg77UEUTKodOlBWVy4YgdQjyxuEsq
X-Received: by 2002:a05:600c:c08b:b0:4bb:7033:de79 with SMTP id
 5b1f17b1804b1-4bbeb8d11b9mr21268165e9.35.1796384604636; Fri, 04 Dec 2026
 03:43:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-3-8ca393e83e20@jannau.net>
In-Reply-To: <20261203-rust-drm-gem-shmem-imported-sgt-v3-3-8ca393e83e20@jannau.net>
From: Alice Ryhl <aliceryhl@google.com>
Date: Fri, 4 Dec 2026 12:43:12 +0100
X-Gm-Features: Aa3M54oqfQdsw2ZS4sEcrCRr0IeVP3OgDpC9EKWU7CJ3Jz75yYjZS69MzhaMB9M
Message-ID: <CAH5fLgisvG2_yS5yf5msA3x3+cg7PBmNuthQ5AL7Ke7XAE58+A@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] rust: drm: gem: shmem: Implement
 prime_import_sg_table callback
To: Janne Grunau <j@jannau.net>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>, 
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 nova-gpu@lists.linux.dev, stable+noautosel@kernel.org, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 11:14=E2=80=AFAM Janne Grunau <j@jannau.net> wrote:
>
> The C drm_gem_shmem_prime_import_sg_table() helper function uses
> `__drm_gem_shmem_create()` to create shmem objects. In the absence of a
> `gem_create_object` callback this allocates just a `struct
> drm_gem_shmem_object` resulting in buffer overflows when using it as
> Rust `Object<t>`.
> Implementing the `gem_create_object` callback for RUST DRM drivers is
> not sufficient as `__drm_gem_shmem_create()` uses `kfree(obj)` in error
> paths. This is unsound if the DriverObject contains fields with
> non-trivial `Drop` implementations as noted in [1].
>
> Imported BOs have no userspace creation arguments, so extend
> `DriverObject` with a `create_imported(dev, size)` constructor and
> implement it for Tyr's `BoData`, Nova, and the in-tree KUnit driver.
>
> Tested with the asahi downstream driver.
>
> Link: https://lore.kernel.org/rust-for-linux/20261118114102.490384-1-alic=
eryhl@google.com/ [1]
> Fixes: 80df573af9ef ("rust: drm: gem: shmem: Add DRM shmem helper abstrac=
tion")
> Cc: stable+noautosel@kernel.org # no in tree users
> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Co-developed-by: Sami Tolvanen <samitolvanen@google.com>
> Signed-off-by: Sami Tolvanen <samitolvanen@google.com>
> Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> Signed-off-by: Janne Grunau <j@jannau.net>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
