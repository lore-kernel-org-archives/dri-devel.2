Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30897606A33A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 05:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZORuBJck
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90E6210EE25;
	Thu, 24 Dec 2026 05:59:12 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3923A10EDB4
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:59:06 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so23593025e9.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 21:59:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798091944; x=1798696744; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Qdh0BbvSFJdnZuUZWqutaTn4/NG43H+V2Ys8cbLL18M=;
 b=ZORuBJckuin6El6/G0D8uzLbtXVqqY4u772S4v3XyxPrQflWDfoycdJuMD7Ku41Beg
 zsQxcJbnjV8WCh7EME1JPgXkW2OLj52V+eIgva6v77crLCkGDXwb3acum1fq5S2ibI3B
 +CH0ezoMHTi0XqOvSpOdgF9yQ9BM68TLVLpnakOm1/PJ7vk40jq1F0DAjpcT1/aeJ2ys
 WZtZn3jYc6kBgurvmvaANGgVJtdeB2Rbv4CuwzkKoFRd9IHVcxrqCUrTKDT2/98JTRKC
 zLqWV1Hm0rJVIsOm26ClsLlGV/NSNlIPjT66LaOjsYmns//sSZNjft4kZBDKgIbAGQRc
 7iuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798091944; x=1798696744;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Qdh0BbvSFJdnZuUZWqutaTn4/NG43H+V2Ys8cbLL18M=;
 b=ogCUPMwFMJP7cS0/qG9xNINSNjp6gLfkuRuZwU/VMH7RD1RHNm5V4YRnkJ9XE1CKuJ
 QKSemR/jVreg5xZ77SxYiO911dqfxcpsVg63a07hVXw2/AaghrEC4UI9f+8FJ6WMx8/h
 434DDWtw3M1dHqqSAPTr9aGN8co8Atzshja2jLl3GaRnLo/EYtScxpNAu109Rm6B10Ek
 YVqSpi67r3c1KhkN1nwEieVSx5ls50N0iaq/kb1mZOMHoB+G1F/Zz2V6PuGKdaae1Wcv
 ZtlYbYzIncq3J8HGJSYzpDGJ42neF7cpXlde6F3seE6r/cDWZfefHioECnX0zHnWiM/u
 h8Hg==
X-Gm-Message-State: AB4q+uEBSgSA1uBMce/8uxZIYT6SlC0K/Kpk4QCo854JP9268bolRPEg
 yRZrDYKNL08DndcOePOQwOomxPpfzXeK64/ByrLg9HzrGGYZc5x5kkso
X-Gm-Gg: AZFdTZemKAMHpj4sDg4esWHmebNfxlAJMCuz71m5eAHF9O4ayY51wXN9kd1XV+bHBQW
 eR+l8jSqodTd542RUGI4mGU7pFl6uB2sKipcJQ2HbV0kjq0iEck9Gk+Vy0oGu0Ux0C0jV9qUhkQ
 Zvrc//AOcxxYInaJAQBqFjiTBz/DHcXrdjeh8qtnDI9vm6RzePeLGVea0Flr2CJ2erx6Zy+S+1n
 JK1DgCyOJTGzgrGmSjHAP2HE/WZ5vTSdAWRbU26vttYFXs01aBadNMomtuMixCK7J0mUku29Blm
 hANYqAzkmDWCVKTvxbKqIKstCFLW7X9IhXycYnobduloY8WSK0OUjBoTHeuBjxPk0mcgctVO1j0
 siHXTnFa+VM4z0PnsG4Od/D5T2L3DfC6zvjsYyngy7D+vP69yCxqslpby3dNVdKdyuHWmREPmcU
 VWdvfofcI+yiA04M5TfwD6EhZnrDstQQW9r6ejLnM7Crd1ypesLk1fwpBPLOWiRKo5BcuVNmNO/
 cYZRCRBNIfOrHwv9+6VBea8hZxLuYSdRe/Htb5h7jpboFEYwzeQD4TZJZeGFIbNT25+PfhIOEIi
 ++PGKCm8iu2OxJmzBK0gmdXjLtPPD7+N+97A3QMeSW8lVzBfWEeq+40zu+UXNTXzE2BEZpZtphB
 f6g+c
X-Received: by 2002:a05:600c:6387:b0:4bd:ca55:718c with SMTP id
 5b1f17b1804b1-4bdcf8b637bmr123915375e9.25.1798091944282; 
 Wed, 23 Dec 2026 21:59:04 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb0dd40a5sm362329345e9.1.2026.12.23.21.58.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 21:59:03 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH 0/2] rust: drm: Move DmaResvGuard to gem and use it in
 gpuvm
Date: Thu, 24 Dec 2026 06:58:54 +0100
Message-Id: <20261224-drm-dma-resv-guard-v1-0-6daba87ad557@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAxA0atI1g1olJnSq5QuRpPaCNqSqAji3
 Z22y7f4fwcXU3G4FTuYrOr6njKqSwHdK029oHI2UEmhImqQbUQeE5r4iv2SjDFSZA7NNcQ6Qg4
 /Jk/dftP7429f2kG6+XuC4zgBCapMonYAAAA=
X-Change-ID: 20261224-drm-dma-resv-guard-727dd6486737
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
Oarora Etimis (2):
      rust: drm: gem: Move DmaResvGuard to gem/mod.rs
      rust: drm: gpuvm: Use DmaResvGuard in GpuVmBoAlloc::obtain()

 rust/kernel/drm/gem/mod.rs     | 29 +++++++++++++++++++++++++++-
 rust/kernel/drm/gem/shmem.rs   | 43 ++++--------------------------------------
 rust/kernel/drm/gpuvm/mod.rs   |  7 ++++---
 rust/kernel/drm/gpuvm/vm_bo.rs |  9 +++------
 4 files changed, 39 insertions(+), 49 deletions(-)
---
base-commit: 4c6c8016103647fb3e65f99e79c089ada317940a
change-id: 20261224-drm-dma-resv-guard-727dd6486737

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

