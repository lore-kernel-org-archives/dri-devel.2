Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04722606A683
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 10:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+FHUcpt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B1D610E34F;
	Fri,  1 Jan 2027 10:26:51 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 685F610E36C
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 10:26:45 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so58212865e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 02:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798799203; x=1799404003; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=m4E5ldSWq2iPjOt9e7Q4vH1OCMmyng6v+C+CupuUByU=;
 b=Q+FHUcpt4EEWddqxD/oNgWwZmuU1otoX4VEqG/0ZYlPIooYIdIdndLAMqCTGVrUxnb
 QKUy+JCO6pbCgU0OeISj6dL7GEJ7FLducBnkABP3tRubKVPXGnjGbWhBHdxtN7ijGotP
 KTZPKU/a408r73KIYAmemJlc8tt61nJR0DqKGnrrmMR6qse1lTKy3+u1yMPC69aPIvJp
 Tdwfv0TV7LfSS0vpuXMxVlV3IY0Gs2h4XssTKA0yDO6zDzff0zaNSR7X8c4XtyxVygDc
 f/qsmTXe1+QftaSg8YncCFVEQr9RG/TprbnCvVDACKxCDSIUCSOWJB/afJOFDSwiGoeA
 wSOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798799203; x=1799404003;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=m4E5ldSWq2iPjOt9e7Q4vH1OCMmyng6v+C+CupuUByU=;
 b=0EgIK1S1QhKsmAOEBHnxcXKzQTj2pCiFVzvSQYrlbKC50qtmDaJnBTTsSmS9tzaKZk
 JP3IER9HXAayCdak3/kK2M3QpHm2JV+9LRTs5fx+I5hwi9mT/ghth1qWU3zFxw8y8C74
 Z047qvjHDz7+/jiTOP1lk5Xwc2NfM4HwBXmOWvoYGBP5WDIxLs69D6P980395pZvoVVG
 GgEdlQ7X3tRlk+iQ4aCdBgMRwBl1VfZRgnBqKfxnaNVKuxDBzBTslL7r9h3+qeGDuHz1
 PudRVvEMcRXJwOFOrZJLwwKDs0In+E53PZmFzLTp1xLI8OUsCnp10mSNMJYX4oXN5zLP
 53Dg==
X-Gm-Message-State: AB4q+uE7jeUtaKotZ9Zdj/19QTyel9AHVsFvPjE2y8cCQn2/HsnTeYIu
 CHQ85WHXBRzUiluSOK1vWXIBlE0n5L8gXvK5Ilvi6m6yxVB3hOGTCHHJ
X-Gm-Gg: AZFdTZfH/d3WRtT//DB8CGR96D7R6HWApReIJX2cnweT5WftHePjLv2ubovWNS0VWoC
 faV+a1Mf9pSPOLQM14NlHTLYC8xTK4XPi4Q16YMqJJNEQ/j74+Amh8TKusKsyyhc1/d1XxccSim
 qDkAKNV9fQ2nItXoiRTp2FdSuogtxs14sm5ySmO50FEPDsUDmqyNPQVuxPiE59tbuEWPTTF4tco
 Emm2Q628k06ZzAp3bsuzqaFBtfL7kmujnn2XsoFGG8l7HruY/+zGGdZesCEnbPXqg2wu1h0zXgC
 1WRvy9SoDGEJHopqdPto6BgKSficdgzQBJncPk+4nKQKH0yCSEIOYRTRboiIU2JieJTcCyz+nGz
 G9M+aAkPPu3Ysj0s3QsaglFSPVg4nwum/aixT9sPDriCFmkGYl/kQW3cm1fxkOVwucRYan2NclS
 vF7YJoaKkx7nsQ9Kn5aZMxdCcUcplgYc8LUfRbKRQnskFj93pku2XxS6bjF8kKGKlXeLw+glC/W
 CFVYpeNgenjDg0X4Av0X+mgs3catADf/637sImreydqbtBDlZm2l/iJUw/ErK6MwnBMeCIlBCiK
 trFLJXKmxT4RZsmnIA1UXQNr8Z0IIBVVTBl9+EBjYnXwhav6QDADQ3EsUwD753HRWmWbuNR7/dh
 iy5kHvqTgaHexwwN3GRK0Jw7kGRLvgZnICW0iMW6aeA==
X-Received: by 2002:a05:600d:11:b0:4bd:8192:6e4c with SMTP id
 5b1f17b1804b1-4bdcf8976abmr388246405e9.13.1798799203330; 
 Fri, 01 Jan 2027 02:26:43 -0800 (PST)
Received: from [127.0.1.1]
 (2a01cb0007c59900b62e99fffe1db0d5.ipv6.abo.wanadoo.fr.
 [2a01:cb00:7c5:9900:b62e:99ff:fe1d:b0d5])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f134464036sm61804601f8f.10.2027.01.01.02.26.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 02:26:42 -0800 (PST)
From: Amin GATTOUT <amin.gattout@gmail.com>
Date: Fri, 01 Jan 2027 11:26:32 +0100
Subject: [PATCH] rust: drm: gem: shmem: fix SAFETY comment referencing
 from_gem_obj()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270101-shmem-safety-comment-v1-1-231bebb64469@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDI3MDQwND3eKM3NRc3eLEtNSSSt3k/Nzc1LwS3bRUYxNLC0NzE3MjCyWg1oK
 i1LTMCrCx0bG1tQB3FCAkZgAAAA==
X-Change-ID: 20270101-shmem-safety-comment-fe3498174728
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
 Janne Grunau <j@jananu.net>, Asahi Lina <lina+kernel@asahilina.net>, 
 Lyude Paul <lyude.paul@maintainer.cc>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 Amin GATTOUT <amin.gattout@gmail.com>
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SAFETY comment in shmem::Object::from_raw() refers to the safety
contract of from_gem_obj(), but there is no function with that name.

IntoGEMObject::from_gem_obj() became as_ref() in commit 36b1ccbfa0c2
("rust: drm: gem: Refactor IntoGEMObject::from_gem_obj() to as_ref()"),
which was then renamed in commit 917b10d90990 ("drm: rust: rename
as_ref() to from_raw() for drm constructors").

Use the current name, from_raw(), in the comment.

Fixes: 80df573af9ef ("rust: drm: gem: shmem: Add DRM shmem helper abstraction")
Signed-off-by: Amin GATTOUT <amin.gattout@gmail.com>
---
 rust/kernel/drm/gem/shmem.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
index 2a07990ef366..97416d87a9a1 100644
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -370,7 +370,7 @@ fn as_raw(&self) -> *mut bindings::drm_gem_object {
     }
 
     unsafe fn from_raw<'a>(obj: *mut bindings::drm_gem_object) -> &'a Self {
-        // SAFETY: The safety contract of from_gem_obj() guarantees that `obj` is contained within
+        // SAFETY: The safety contract of from_raw() guarantees that `obj` is contained within
         // `Self`
         unsafe {
             let obj = Opaque::cast_from(container_of!(obj, bindings::drm_gem_shmem_object, base));

---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20270101-shmem-safety-comment-fe3498174728

Best regards,
-- 
Amin GATTOUT <amin.gattout@gmail.com>

