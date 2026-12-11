Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD26606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ISvYeQSH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7091710E16D;
	Fri, 11 Dec 2026 12:09:31 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC5B110E16D
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 12:09:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6D71145B07;
 Fri, 11 Dec 2026 12:09:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B47011F0092B;
 Fri, 11 Dec 2026 12:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796990964;
 bh=9G/TAqQwbQ4Eoja9joL3DVgTGHNeSfz896XHMEzQ5mE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=ISvYeQSHQH8lCAmH9Np1O1DOaYH0afOA8c9YQKe+Wj+5UITunq16B1CaV4Vd1TL3f
 2AlS8tv63A6SKOW5vyHOoqNowUDqP8NtLZ7NAYYkFsqbFT0BZsXKKNDJV0Xa2qSu1Y
 6EpmseFELiYnFP6PTVUMEVinl6voR86GXsme9t1tJbHlE0jg+dzkImY9O0DH2qySQ/
 RZ9GEP0er8/evvaTFWZcA71quGyNbzwro4lKhTfnOf0wqY2oSrqInsh3IbJA2H2Gx2
 qYYnJ7mjcLgu+xdChmDYYdYz8PZUFu9Z1LtfzHgOAwFflrEdpEdnA2SER0EnyUeqcD
 sFYMhkGqmZQwA==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Fri, 11 Dec 2026 13:09:10 +0100
Subject: [PATCH v5 1/2] rust: impl_flags: add conversion functions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-impl-flags-additions-v5-1-a03683a98cd1@kernel.org>
References: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
In-Reply-To: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, Andreas Hindborg <a.hindborg@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5867; i=a.hindborg@kernel.org; 
 h=from:subject:message-id;
 bh=OehSE+jRTOWqFV8dejkj95VXaHpbaFqoD7OIHQfAlls=; 
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrG+fpwcZOi2ngGhghWZiD8iVf68vAHBFk9BAdf
 yHPpGcujAuJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxvn6QAKCRD6UCkIqsW9
 0LqOD/9fA660BkS/K+ipgwYNsL8PwMC9SxihUSOyYknV9DvJHmsDO8wHN4VVBcA1VPsrH7BKVus
 Ac/rdwQsGYXGdRIPHW0Hh6jNRCVmeWuCNcDG4JwrY/VRhJHjNEYbNkiHy0Fui5odEdUAiyzILzG
 ZT2R1lMdDD35LbYhTEzjq9v10VjboH4DOv+xv8bM+I4OGTtlhseGxw3hKgjYcrxhZykHB+k5JKw
 2mK8pMNGx9Rx1Z8hC6nkuuBeJEJ88sVujudslKnU3tG8lPfEKvyNhmPyRSRByc4LRS9bIhTm5CH
 Yp/MulxjpkbVlGYYwZ1+3z6JdAG0VtaaVS6RJm3VkphUfx8p2vUJxqbqIBwTLQKMF2HeOuTzHXn
 G/GbeFDSbJQojqPOucS0htzmheXg2fSXFepFQ39KETHesyxxaI5u7GRUD0C1+bPQcG1EBpnMrWd
 UbzDe63/w4P5t16GPe935QgKvdFiXbaCiawYeZKJeSUGBwUttK6QEfHth8m0sebpUM+r/FjxfXm
 EsSpRbh5RdFdkhG/bTamx7fzXJSmLbIE4zJeg5awADFmXpQbg2yXMBUHdxGnbK21HCRKDP+yf3F
 9DBPwVebKcLl6i7JqZqWKnQx1NmLfEQkPjgkbXG89yN0y09+AW/3Q7ZxwR5gIet6CLL+HaupP8p
 /VouLQqzmKmvNtw==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add two conversion functions to the `impl_flags!` macro:

 - A `From<_>` implementation to convert from the flag value enum to the
   underlying type.

 - A `TryFrom<_>` implementation to convert from the underlying
   representation to the flag container type. The conversion fails with the
   new `UnknownFlags` error type when the value has bits set that are not
   declared flags. `UnknownFlags` converts to `EINVAL`.

The `impl_flags` module is no longer `#[doc(hidden)]`, so that
`UnknownFlags` is documented.

Drop the hand-written `TryFrom<u32> for VmMapFlags` in tyr, which now
conflicts with the implementation generated by `impl_flags!`. The
generated implementation accepts the same values. It fails with
`UnknownFlags` where the hand-written one failed with `EINVAL`, which
affects no code, because the hand-written implementation has no callers.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 drivers/gpu/drm/tyr/vm.rs | 13 ---------
 rust/kernel/impl_flags.rs | 68 ++++++++++++++++++++++++++++++++++++++++++++++-
 rust/kernel/lib.rs        |  1 -
 3 files changed, 67 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/tyr/vm.rs b/drivers/gpu/drm/tyr/vm.rs
index 1dd11b2b1253..0d6e841a31ed 100644
--- a/drivers/gpu/drm/tyr/vm.rs
+++ b/drivers/gpu/drm/tyr/vm.rs
@@ -141,19 +141,6 @@ fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
     }
 }
 
-impl TryFrom<u32> for VmMapFlags {
-    type Error = Error;
-
-    fn try_from(value: u32) -> Result<Self, Self::Error> {
-        let valid = VmFlag::Readonly as u32 | VmFlag::Noexec as u32 | VmFlag::Uncached as u32;
-
-        if value & !valid != 0 {
-            return Err(EINVAL);
-        }
-        Ok(Self(value))
-    }
-}
-
 /// Arguments for a virtual memory map operation.
 struct VmMapArgs<'drm> {
     /// Access permissions and caching behavior for the mapping.
diff --git a/rust/kernel/impl_flags.rs b/rust/kernel/impl_flags.rs
index 6051487f6e28..e66abc21833f 100644
--- a/rust/kernel/impl_flags.rs
+++ b/rust/kernel/impl_flags.rs
@@ -2,6 +2,31 @@
 
 //! Bitflag type generator.
 
+use crate::error::{
+    code::EINVAL,
+    Error, //
+};
+
+/// Error returned when an integer has bits set that are not declared flags.
+///
+/// This is the error type of the [`TryFrom`] implementation that
+/// [`impl_flags!`] generates for converting the underlying integer type to the
+/// bitmask type.
+///
+/// It converts to [`EINVAL`], so it can be propagated with the `?` operator in
+/// functions that return [`Result`](crate::error::Result).
+///
+/// [`impl_flags!`]: crate::impl_flags!
+#[derive(Debug, Clone, Copy, PartialEq, Eq)]
+pub struct UnknownFlags;
+
+impl From<UnknownFlags> for Error {
+    #[inline]
+    fn from(_: UnknownFlags) -> Self {
+        EINVAL
+    }
+}
+
 /// Common helper for declaring bitflag and bitmask types.
 ///
 /// This macro takes as input:
@@ -14,6 +39,8 @@
 /// - The struct and enum types with appropriate `#[repr]` attributes.
 /// - Implementations of common bitflag operators
 ///   ([`::core::ops::BitOr`], [`::core::ops::BitAnd`], etc.).
+/// - Conversions between the types and the underlying integer type
+///   ([`From`] for the enum, [`TryFrom`] for the struct).
 /// - Utility methods such as `.contains()` to check flags.
 ///
 /// # Examples
@@ -21,7 +48,8 @@
 /// ```
 /// use kernel::{
 ///     bits::bit_u32,
-///     impl_flags, //
+///     impl_flags,
+///     impl_flags::UnknownFlags, //
 /// };
 ///
 /// impl_flags!(
@@ -73,6 +101,24 @@
 /// // useful for passing the value to a C API.
 /// let raw: u32 = read_only.bits();
 /// assert_eq!(raw, Permission::Read as u32);
+///
+/// // Convert a single flag value to its underlying integer representation.
+/// let raw_read: u32 = Permission::Read.into();
+/// assert_eq!(raw_read, Permission::Read as u32);
+///
+/// // Construct a `Permissions` value from a raw integer. `TryFrom` rejects
+/// // integers whose set bits do not all correspond to declared flags.
+/// let parsed = Permissions::try_from(raw_read | Permission::Write as u32).unwrap();
+/// assert!(parsed.contains(Permission::Read));
+/// assert!(parsed.contains(Permission::Write));
+/// assert_eq!(Permissions::try_from(1 << 7), Err(UnknownFlags));
+///
+/// // `UnknownFlags` converts to `EINVAL`, so the `?` operator works in
+/// // functions that return `Result`.
+/// fn parse(raw: u32) -> Result<Permissions> {
+///     Ok(Permissions::try_from(raw)?)
+/// }
+/// assert_eq!(parse(1 << 7), Err(EINVAL));
 /// ```
 #[macro_export]
 macro_rules! impl_flags {
@@ -115,6 +161,26 @@ fn from(value: $flags) -> Self {
             }
         }
 
+        impl ::core::convert::From<$flag> for $ty {
+            #[inline]
+            fn from(value: $flag) -> Self {
+                value as Self
+            }
+        }
+
+        impl ::core::convert::TryFrom<$ty> for $flags {
+            type Error = ::kernel::impl_flags::UnknownFlags;
+
+            #[inline]
+            fn try_from(value: $ty) -> ::core::result::Result<Self, Self::Error> {
+                if value & !Self::all_bits() != 0 {
+                    return ::core::result::Result::Err(::kernel::impl_flags::UnknownFlags);
+                }
+
+                ::core::result::Result::Ok(Self(value))
+            }
+        }
+
         impl ::core::ops::BitOr for $flags {
             type Output = Self;
             #[inline]
diff --git a/rust/kernel/lib.rs b/rust/kernel/lib.rs
index d0bc584948e8..608e6d21990b 100644
--- a/rust/kernel/lib.rs
+++ b/rust/kernel/lib.rs
@@ -86,7 +86,6 @@
 #[cfg(CONFIG_I2C = "y")]
 pub mod i2c;
 pub mod id_pool;
-#[doc(hidden)]
 pub mod impl_flags;
 pub mod init;
 pub mod interop;

-- 
2.54.0


