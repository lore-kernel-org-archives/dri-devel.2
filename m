Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14976606A691
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fjGOQQya
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7920910E566;
	Mon, 30 Nov 2026 10:18:06 +0000 (UTC)
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 030ED10EE5D
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 10:17:58 +0000 (UTC)
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4a68703d177so4941398f8f.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 02:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796033876; x=1796638676;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=h0OiR11dYFQOB/WpsN0w7IvYSqdSwf8KJHuB5UZ5IxY=;
 b=fjGOQQyahlRkYbLm6hgJPfC5P90P7d6aewt2pi74Ao1f+rHSppV7g8Fhp3CZgOM4sD
 k1/oM6HYm/446nd20EVH8euI9bvbffRfOL4btkZJYhFvXsnsGkqo+nUa2gDdMyM9ii9w
 AeJv4UnygBkWGrPAiwzFeVfmvyEljrKGjYn6skKWGyhL7mW3TsPC5NjLKqxt2MYj6t92
 aNtqSOYgsRvH9nRQdN7x7LupAFxvKbi3y/gek4BUSnFBiVB1u/BxhiebZgrZ7ax+KtvK
 GhD/Co0BV2Cyq7K0cxh+pAv2nKLQ7LdryyRBhv9XnKemPwkYlEDbrsgLa95IsNf/gzYl
 xk5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796033876; x=1796638676;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=h0OiR11dYFQOB/WpsN0w7IvYSqdSwf8KJHuB5UZ5IxY=;
 b=Yubzwfd3DbS+WRjP3pglMK1luM9eiEomjnHtDnRdhWM6eDoAtjReykzYpfeJY/+OdM
 RHgo2SzkyvUUKk5rUBweFdFPG18MN1JQrMDQofnljbOEPUL9oGvTMMdDlXedkcYJYbTW
 FswdXJp6Ib55oq1yhKKjnmPCZWb9rhivgGKxlCI7uQz+YMa2MBr3tuaTG0S6YneF34Or
 H8JxUCc7djY3VqMzi3HWvwGu76Qicb9ELDK0Ic3ZsyBv282CDsdZVEH5WugNb+3aJ+Zx
 ZkDMqucNzYoGJlYadrDEpJaNKODwyUEP6XteDTXpk4v/Qd0yaNnxdYrscmult5NWhrc4
 hc3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEsJFUOUvp/TAjLVaEFKJBbn216gY+v1EAPWMtBRQ9caj8cPFM2F9GJ5JYxynhe1KJTxfrdUGzK6YU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8n7mb/E8ZoAiQOjKrfoQety5xDEbaHBwgtUswzdG0uUsgdfvUy
 EcBREVATnbNVjUw8bhi4BLhmqX+3LFIM3keETlfRJjnT41ooGl/ijs0fl6WdQSHOGPOnxdjuQsL
 3EIyXjY5e5LgEmEgtng==
X-Received: from wrup12.prod.google.com ([2002:a5d:638c:0:b0:4b8:ac9c:7ce7])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:adf:e00f:0:20b0:48e:932:aefa with SMTP id
 ffacd0b85a97d-4abb27268e7mr45609103f8f.26.1796033875788; 
 Mon, 30 Nov 2026 02:17:55 -0800 (PST)
Date: Mon, 30 Nov 2026 10:17:43 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAEhNDWsC/x3MTQ5AQAxA4atI15qYIYqriIWfoglDOohE3N3E8
 lu894BnFfZQRQ8oX+JlcwEmjqCfWzcxyhAMNrG5MZZw0BVl648FlY9THUpqMaOioC4lyssRQro
 rj3L/27p53w+2aa5pZgAAAA==
X-Change-Id: 20261127-drm-ioctl-return-i32-47887b37769f
X-Developer-Key: i=aliceryhl@google.com; a=openpgp;
 fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=732; i=aliceryhl@google.com;
 h=from:subject:message-id; bh=5YO3Hmn7yp44keQzosdPN9wwDPvLioxy7aEJaJF5sUQ=;
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrDU1OaP2QTx2P+EpReErd3K2NMr/XqbC5XlRSQ
 SDOQsZle9KJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaw1NTgAKCRAEWL7uWMY5
 Rue8D/9DlK8EyFjCtBXZ5yhhhKqbXxtXfVL7ZtEt6zDM6y643lsTssJyRgvgLKyFdBn5eusmxrH
 hsWWu7oLonC16826xTC7YJgd3Tz0Li/wJLVcJpN26Yc99wMpslsKUUlS7pz58uzy4REfdqSpaw4
 M16jXuxRKIpZ26EBSWk1tBkJWYx5eo/55WREDVYXFgG7l24/DyPBTO2CUgcCsZuwhMPlXCFBwnh
 /2IdUEph3gWoR5mUtDxZ2ckZo0jthnEk7P2iDxaAkwMDwu0Z4y06rZH7BH+2H8mh0ldQk+IURl/
 nJJZq9grlJQ0fThtwIEv5PEmWt3ANVpPhohkY3Hjqgsv2jb7n5HSi/46DEmYIMPQwiTHtCVSFcy
 Vv39bD5DAZ38B7yRVTEqddFoolTQ+OF3/T9+DXb7fel2vz+Wihb6lo4W2re2HewTH6RVUWnG2Ng
 shc/4DF4kIOB1iRs9sJSl7fH14kNRQhBDspHxmlnDY1RdGfGDlef01ZBJJhtElQhKJd9qZww6TF
 tou6CPsKq2Li1C6gu/hjYbnx0XC2KU87FHISRw8VvpKqcxBKd2mkTRxew7NATqvKddOa92SvuDX
 AzvpPxwhsi+hWaUoKO/M8RCn+WKQ0pCQgk6h6rnuqikwNlighmwpy7KMmuvbWRZCAMwazDeEFpm
 bNqk9zRKrrH/bEw==
X-Mailer: b4 0.14.3
Message-ID: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
Subject: [PATCH 0/2] rust: drm: ioctl: make DRM ioctls easier to understand
From: Alice Ryhl <aliceryhl@google.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: Daniel Almeida <daniel.almeida@collabora.com>,
 Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 "=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
 "=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, Alice Ryhl <aliceryhl@google.com>
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two small improvements to `declare_drm_ioctls!` motivated by questions
and feedback from teaching my Rust for Linux course.

Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
Alice Ryhl (2):
      rust: drm: ioctl: return Result<i32> from ioctl handlers
      rust: drm: ioctl: document declare_drm_ioctls! arguments and assertions

 drivers/gpu/drm/nova/file.rs |  6 ++---
 drivers/gpu/drm/tyr/file.rs  |  2 +-
 rust/kernel/drm/ioctl.rs     | 57 ++++++++++++++++++++++++++++++++++----------
 3 files changed, 48 insertions(+), 17 deletions(-)
---
base-commit: abfb640b2374e26de8ff81d488c39d8254db538e
change-id: 20261127-drm-ioctl-return-i32-47887b37769f

Best regards,
-- 
Alice Ryhl <aliceryhl@google.com>

