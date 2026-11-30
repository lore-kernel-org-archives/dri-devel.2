Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D0C606A327
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PbZnsKaG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFF3710EE67;
	Mon, 30 Nov 2026 10:18:35 +0000 (UTC)
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC72410E566
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 10:18:00 +0000 (UTC)
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4a20e41008cso55451945e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 02:18:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796033879; x=1796638679;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=krUXzY4APFeIV7lt6MdrSTpuLFm4dQN6E4IIILYBSnY=;
 b=PbZnsKaGPOd1VbfWAs/pfuv/7voMFEOnipn4k8ln48rTyU4zP964MXFj/VFdqj/gGU
 PV1M0/2GXnHMvYmmpzUFXgwQrW3Tv80iUXNPclOnd3ShTmOw5UNmrQOuw9urebs0ubSq
 0Gd5Vs3xYs//TTCHZ2ZUbegTzmxiKEomwOKQ516vXYKSELBD4mDJmZjKyLdkNFerYUVH
 XwtA+yoXMd+RuYnCiyi6j+4qTSdMs/3BXoAnXzDUGR2bqHNnhEESGuwewJTzBeUatjHL
 FKIJo1wEGEAaVDowal3W+KhZMIpg9Y3R2+X9pJfk5nre6kGfr9V7WmeGf9E0tUOBvwGY
 dQaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796033879; x=1796638679;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=krUXzY4APFeIV7lt6MdrSTpuLFm4dQN6E4IIILYBSnY=;
 b=QrvNtGPJzVErtnbrOhPJHXEpeZ1jwcVtPpp5vC0fkd7IlG02IwMzIZvxJK8614BhFV
 t9CNE8ph0Ifn1e8qXhpYYwhAIX4mLq/3zJn3fFQ+40nj8b921UXUVMq2OJdRD5mtnEZ8
 tFmrgVDJuah51PuH67LObpW2qlmjz2XGG7B8JyNdSvuQR3Lf9fOuaxQ5JvPbYJ2pdYfz
 Hyva927cXXMvlS9dErUhLapP6nuiMXixvguNZVSoMNWvyjcmIWvjGlVwjfuGYAPnH2PG
 aA0kUS5dyAUvufQTVHlXPxf9GP3yF90jt7actaeBX1OV1TwFcdd6Pu7svm/PqPqAUsTx
 XIqw==
X-Forwarded-Encrypted: i=1;
 AL+hErHKthBtgnoFhQZB3MyGMTrmEcfnCmYIJ4Nzg8RKGfQRfCub3IcJH4LKwe2yBEDsp/sj5qt4gYuZI9w=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8kr8O4KCuTRWtQFcWaDqWgtvIeY4qUYnQWT0CGdQv6KMfT+MJa
 WQe+GIpy3isFVDvgAEeDRkbge+ouP6pVKuibzkfZcfr8qemoQcjRiGyuu7spOhpQ6f1XU2xnFsV
 t09yVNSp8xOsr1T86oA==
X-Received: from wmbgx14.prod.google.com
 ([2002:a05:600c:858e:b0:4bb:52ec:7054])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:3113:b0:4bb:5f45:c97f with SMTP id
 5b1f17b1804b1-4bb88816b2bmr706820665e9.27.1796033878966; 
 Mon, 30 Nov 2026 02:17:58 -0800 (PST)
Date: Mon, 30 Nov 2026 10:17:45 +0000
In-Reply-To: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
X-Developer-Key: i=aliceryhl@google.com; a=openpgp;
 fpr=49F6C1FAA74960F43A5B86A1EE7A392FDE96209F
X-Developer-Signature: v=1; a=openpgp-sha256; l=4536; i=aliceryhl@google.com; 
 h=from:subject:message-id;
 bh=TVVMsq8QT8wh+kwTM2OE5GBCixlrZJgijuZUjiakCyE=; 
 b=owEBbQKS/ZANAwAKAQRYvu5YxjlGAcsmYgBrDU1Sr7s9m926fgf2lZIs4wlHLcRJ0nHNvFBT5
 8wAZKxOz/mJAjMEAAEKAB0WIQSDkqKUTWQHCvFIvbIEWL7uWMY5RgUCaw1NUgAKCRAEWL7uWMY5
 RgH+EACtvtxn1B4MaqyNojk4Y9SDKwo5kNmeM3xRwxBM9vn8cC4ry75ltOQvWgvyui7B5QiaGX+
 GUwTTN74l1H07ndzQKcKnQiw/u+U7yOPLDzoMLhACjp+8NGD4ECHeQi7qbUd20ifNe4Z0bWZxok
 OKy4lGHgtLA+1rjwyg5n15HBCOjlc/iTIPYiJ3tW53Tej1XlvQ6zJvBcb9Fqzc1kz6fS9wM2vr0
 5OaGGH+1qDaZW3L6L7SG5Z/5M+K5sG53jAD+S85cKi8SX/yc5wwVGC8eFwr0J0BziUhgteZ4Sfe
 8lVYRhPUOYu/WoiaBUDyYwsKZ5jctTxrB4fVkzaaWF7y0e8LqdoMjfx4b8Aw6SJmNpk4xJ3a1Vk
 EfIzqs6ccJd2gfywsgymf+aRxMpS2vRf2TJVZ4KSisjXaJ5t014e8OYg0rPImv1Kc96xOuNCoPC
 IPNnuhzxo/WvrRacKvuIGeX6e1oy9bsifVbNB4hk4dxjPX/XohheU1IzqzIfuDdg7LPT2jdvAfw
 Qi1ig4nXsm/D5opwMHSUe74pOgZtSD/ohpncUyz7TCeFZwyovjYyTna8UWp+hlgaeh/8hKjJayw
 qZMx4NtKRUo2ii2Hmk6qL6a3NBoOA2A6kSEwKbPnbbl9NEVW8dkzT9VfXkNEF11g08KP+DjFYTC
 O2cJm20KB3+WS1Q==
X-Mailer: b4 0.14.3
Message-ID: <20261130-drm-ioctl-return-i32-v1-2-2134e8274300@google.com>
Subject: [PATCH 2/2] rust: drm: ioctl: document declare_drm_ioctls! arguments
 and assertions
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

The documentation for `declare_drm_ioctls!` is currently quite
incomplete, and the assertions do not provide a easily readable error
message. Thus update the docs and assertions to better document how to
create drm ioctls.

This came up while I was teaching my Rust for Linux course.

Signed-off-by: Alice Ryhl <aliceryhl@google.com>
---
 rust/kernel/drm/ioctl.rs | 52 ++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 42 insertions(+), 10 deletions(-)

diff --git a/rust/kernel/drm/ioctl.rs b/rust/kernel/drm/ioctl.rs
index b2e7244bd5c0..d6a5a560824a 100644
--- a/rust/kernel/drm/ioctl.rs
+++ b/rust/kernel/drm/ioctl.rs
@@ -90,17 +90,43 @@ pub const fn __dev_ctx_cast<T: crate::drm::Driver>(
 ///
 /// `(ioctl_number, argument_type, flags, user_callback),`
 ///
-/// `argument_type` is the type name within the `bindings` crate.
-/// `user_callback` should have the following prototype:
+/// where:
+///
+/// - `ioctl_number` is the ioctl name without the `DRM_IOCTL_` prefix; the macro prepends
+///   `DRM_IOCTL_` and looks up the resulting constant in the uapi header (the header must be
+///   included in `rust/uapi/uapi_helper.h`). Entries must be listed in ascending order with no
+///   gaps.
+/// - `argument_type` is the type name of the ioctl argument struct within `uapi`. Its size must
+///   match the size encoded in the ioctl number.
+/// - `flags` is a bitmask of DRM ioctl flags such as [`AUTH`](crate::drm::ioctl::AUTH),
+///   [`MASTER`](crate::drm::ioctl::MASTER), [`ROOT_ONLY`](crate::drm::ioctl::ROOT_ONLY), or
+///   [`RENDER_ALLOW`](crate::drm::ioctl::RENDER_ALLOW).
+/// - `user_callback` is the handler function, which should have the following prototype:
 ///
 /// ```ignore
-/// fn foo(device: &kernel::drm::Device<Self, kernel::drm::Registered>,
-///        reg_data: &Self::RegistrationData<'_>,
-///        data: &mut uapi::argument_type,
-///        file: &kernel::drm::File<Self>,
+/// fn foo(
+///     device: &kernel::drm::Device<Self, kernel::drm::Registered>,
+///     reg_data: &Self::RegistrationData<'_>,
+///     data: &mut uapi::argument_type,
+///     file: &kernel::drm::File<Self>,
 /// ) -> Result<i32>
 /// ```
-/// where `Self` is the drm::drv::Driver implementation these ioctls are being declared within.
+///
+/// where `Self` is the [`drm::Driver`](crate::drm::Driver) implementation these ioctls are being
+/// declared within. The callback receives four arguments:
+///
+/// - `device`: the registered [`drm::Device`](crate::drm::Device) on which the ioctl was invoked.
+/// - `reg_data`: the driver's [`RegistrationData`](crate::drm::Driver::RegistrationData) provided
+///   when the device was registered.
+/// - `data`: a mutable reference to the ioctl argument struct copied from userspace (or
+///   zero-initialized when the ioctl has no input). This parameter is always `&mut` regardless of
+///   the ioctl direction, even for write-only (`DRM_IOW`) ioctls; modifications are only copied
+///   back to userspace when the ioctl command includes `DRM_IOR` or `DRM_IOWR`.
+/// - `file`: the [`drm::File`](crate::drm::File) representing the open file descriptor on which
+///   the ioctl was called.
+///
+/// Returning `Ok(val)` returns `val` as the `ioctl(2)` return value (typically `0`), whereas
+/// `Err(err)` returns the corresponding negative errno.
 ///
 /// # Examples
 ///
@@ -121,9 +147,15 @@ macro_rules! declare_drm_ioctls {
                 // and that the size of the specified type is correct.
                 $(
                     let cmd: u32 = $crate::macros::concat_idents!(DRM_IOCTL_, $cmd);
-                    ::core::assert!(i == $crate::ioctl::_IOC_NR(cmd));
-                    ::core::assert!(core::mem::size_of::<$crate::uapi::$struct>() ==
-                                    $crate::ioctl::_IOC_SIZE(cmd));
+                    ::core::assert!(
+                        i == $crate::ioctl::_IOC_NR(cmd),
+                        "DRM ioctls must be listed in order starting from DRM_COMMAND_BASE with no gaps"
+                    );
+                    ::core::assert!(
+                        ::core::mem::size_of::<$crate::uapi::$struct>() ==
+                            $crate::ioctl::_IOC_SIZE(cmd),
+                        "DRM ioctl argument type size does not match ioctl command size"
+                    );
                     let i: u32 = i + 1;
                 )*
             };

-- 
2.56.1.839.g22a8290db9-goog

