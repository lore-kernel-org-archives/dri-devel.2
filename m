Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76ABC606A334
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jMQHTZU9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62C0B10FC55;
	Tue,  8 Dec 2026 15:44:42 +0000 (UTC)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com
 [209.85.214.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B3F210E2F6
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 09:37:52 +0000 (UTC)
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f0634667aaso3972205ad.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 01:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796722672; x=1797327472; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Jbi9ZCrqeYhKspu0xJlKP01tp8A/8L2nMceS9I65e48=;
 b=jMQHTZU9NLPMMY2yo02FPmxK2mRWUgXLjSuqa3F+UIbuII9NPOR9vRw9WWPv7c05S8
 4D7ozJHPI5dGvAnTA6HJDnjAXrvQ6kGgU7wobsfmFhfSM5pmLfw4kqeuJy6WuYout+kL
 u1zmcj9Ng7Xtd0Gxn8jnjoEz542JxmNSxcOe6uraVSSnbZefRa/kbMP1IAGKbPLIxty6
 bkg26eYzk0gpWsNVW3+z57v6FhUB+HzdW/I6LtJ8B6WQZkxMfNm3gLClgrMY3qYPKTuo
 Ci0D/BV6ZAe887Bof9TLXFNlwW4IYYYh9ryIURgTpPkW9PPtsje9t1rp38VV/19bo1ro
 PBEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796722672; x=1797327472;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Jbi9ZCrqeYhKspu0xJlKP01tp8A/8L2nMceS9I65e48=;
 b=MN7tCv2OphpagKO35GLkGVxtJXS53jYiV0HGSKitOlZKzXRUB3s0jMSWuwbxygQQzu
 drezSTwgK6f3GROS2GLQd3ADFHgehOh1CXr70oIwmVAdcXXILEvPUxfcnW0ZO31G5zwk
 XwwpkLyV/vatSJXd61w1zMS+GaeUDxR6EfoivRFBHKNwTm4oB3oRbs4pS3RKRcv2Fp6m
 9eoDQZkKjLNcekPAijSROvEvh96wn6pjYJWDLLmlQWEu56RJFpi1cP5F0GeCGJMpnegj
 st9MblGwUcYfL6Fbb0avs089N0AeOrgoXn6lHSxyRJsq4eVPwWRdUbDs+JNHCuEQLGrM
 pa5A==
X-Forwarded-Encrypted: i=1;
 AL+hErFeI4yMgo/zB/qv29xb55GvMQtZHbo60spbYz/2+BEbywF72S2fNgtl8nNyOKdLNb71HvJmH9+F4YY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEeTrA+KcqoqeWEECCx7RHvBUw7CDxvsQDd9no0QBRLx1OuQwK5
 Drqz+wCzktwtpNie/95njI7rA3jGHiQa3CUuWVrbhnVjKtRJqXFXMDAOoQxCaKQEIHVbHw==
X-Gm-Gg: AZFdTZed2Hs1jvrJSMUJY6p/kv8wXSSmwS0OoKiMorJYjQ88ZDRbMMyem6xOEtXJRXk
 leWCAZ9AhrnDUwBU7iZEVziSKnlFj3od9tfZ9eyNVIoEM78ejWV8h5IKwVe/tah5sdUJkOFY7k+
 u4or+AQO2ziM0/ywwE8yVruHu0yMXd95CXu26krX/0PsuIvhnBrnI4xwWZEh3mKlCBnsn9E9URQ
 WbDnPigd8b8eqCJsuioWHsiflBwt+ZG8rmzbIsN20waz9qUQzaSWVS0MYMYOBuz3MVrvA/dmGCd
 phmomohNN3tNEkd3qasptPcrWQ0wjcv40ex1tgoKO97iKqrikdo32Hu6liHGCM7UnfCnHqupKHO
 NyRIltfNaZqCt/4d5NhCqaR0kTshung7mBWwqcX9qCmNlSuwizRCENo2C7megc4u1oYKZ69Glhg
 /alBj/XwbEL6jzvNCRCHbeDUllNm+/jIrogTwfdX062FBgRMvBbKKRgWj8ZXCmVtuRo/1pgLPKE
 YTLScRmUzpKaMZ9AT0sxgNkQfE59SuSdjkQ3ICXpGRoay6eKWK2LT1C9JDQ2zpbo8dePZMxmaxH
 ZaQwPFEJ77meoJXYYe7t6rXwjxuDTzzFXuFq1qaTGBAV6L6eDpFQNcp/PDe4A4Yy5aGMJOrr+bs
 4ee2UT95DcJtc75ZqOkcj9QmR
X-Received: by 2002:a17:902:dac7:b0:2ef:f6dd:87f7 with SMTP id
 d9443c01a7336-2f3fe7ac937mr16117505ad.7.1796722671683; 
 Tue, 08 Dec 2026 01:37:51 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b78f9e7dsm63726775ad.26.2026.12.08.01.37.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 01:37:51 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Janne Grunau <j@jannau.net>
Cc: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Asahi Lina <lina+kernel@asahilina.net>, Lyude Paul <lyude@redhat.com>,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 llvm@lists.linux.dev
Subject: Re: [PATCH] rust: drm: gem: validate the object type when looking up
 a handle
Date: Tue,  8 Dec 2026 17:37:36 +0800
Message-ID: <20261208093736.2174156-1-poilandgginchi@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207144019.GA998229@robin.jannau.net>
References: <20261207-emailbox-review-0006-v1-1-71ac62a864d7@gmail.com>
 <20261207144019.GA998229@robin.jannau.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Janne,

Thanks for pointing me to your series. I've read it and agree with your
approach of avoiding C-helper-allocated GEM objects in the Rust shmem
abstraction. This addresses the allocation and import paths more fully
than adding a check in lookup_handle().

I'll study the design of your series to better understand how the Rust
GEM wrappers should handle object allocation and dma-buf imports.

Thanks for the explanation.

Best regards,
Shengqiang Zeng
