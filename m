Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4210606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b11wO0C9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0045510E94B;
	Fri, 11 Dec 2026 12:09:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8682010E94B
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 12:09:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 09D7660D25;
 Fri, 11 Dec 2026 12:09:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 279721F00A04;
 Fri, 11 Dec 2026 12:09:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796990972;
 bh=Jb3eQwHREWuKyAlsk8dV6SEGsQqf/IHaADwMAhUlklM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=b11wO0C9Oonj5dwpiwJTEiDlW0JORZT7K3AmBzIXBcRnPwHdqjQSklBUEBuvtMF9P
 1LnDD/fVsIMMe4Mh02zMdinPstjeMLCxF/NzE7BxNv2clNN85GqMC4Ki/+68FELkBh
 pyhePVb+OlCKSFHfD4BlWDC5uP5/UNBHt6O2FKcPyYgoA7v4A4//i5jqJjR3e2MSHT
 qSFeixkih+prnySOrjNiLcd4f6uflz7E1b+SKXDsVfhaU3vc8TSSp071T60dh5Rb74
 YP/ZW/SNSLFzefGO92NzQq51gavrpH1hwG7EWcO+gApUaH6Jika5k8TkwwyAw8aLj6
 Lb6jxTEi9SZqQ==
From: Andreas Hindborg <a.hindborg@kernel.org>
Date: Fri, 11 Dec 2026 13:09:11 +0100
Subject: [PATCH v5 2/2] rust: impl_flags: add bitwise operations with the
 underlying type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-impl-flags-additions-v5-2-a03683a98cd1@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4151; i=a.hindborg@kernel.org; 
 h=from:subject:message-id;
 bh=Ik8hHX6WGO95rjzQBpAXVftKUhW140Z1IIdXPF7t/yg=; 
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrG+fp2UeNROfhmqYzMw1ojP7hFG+50MqMhDlP3
 WlibsHLUmSJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCaxvn6QAKCRD6UCkIqsW9
 0NQbEACvEePBHOlprGGxpSVjHB8hseXn7E5NZdF6l56V6WzNVoYvWEi+4nxc0RH/LhuxJ/chE0I
 DuHf66mnwQTou0hxGSjqp8Dhz3dJJvwkWY1TKsl3W3xR7vvTe3yIB+sYomN1pJ78cUrbDhl6mU6
 RSUX9d9I8v0Kf75Gd5L70aQHLG8+cHOIOlCoadDbwEw4Ngm2OYVgk4HBoj8ZOY0+mGqCXeuPMA+
 86hIPcZthsWWT0IqBnhKJaPZPj8Nop/+WtYL3R57/5lXE0Mh6REUyXoTlS2gIW4zhSOukxiJ8JG
 bGjd3ygCkg+aIVXHqRGfUKbLoARabre2lkc1g9sjTVzd3p554fV9ewJLEXxJzFT9EHHCcQpuGf8
 twExVFMNmRJKi6DH3+J6GiO4HjtQDwpK8WEJtBmAPtuG5+BsiDi3ezJ27nsF7du38Nqt08dKT1p
 ZLfWzUQ0Q+NWRD+m6aZCRd1NK1eld9DRlk0hZwCdZvcJckt+9Mu2LI6Rl8eTRiciz9446wmih7j
 q2sittqTkJp1AStArxEtJXdf9ZcQOpJ6yQgfvpyQQoRPZ/q9QcYnWFxj+neEtpnQB3vUJQ8leQu
 /qxesVMwmKYj65G2dFODp8xyDjYrK8ERfK5wBeOnf4SlwmXtTG1qVECGkoTDGCqPkuFYNg9qwV5
 Kpybb/wt+5QzqSw==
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

Add bitwise OR operations between the flag value enum and the underlying
type, so a flag value can be combined directly into an integer field of a C
struct.

Rust abstractions that configure a C struct assign to a raw integer field,
often conditionally and from more than one place. The upcoming
`block::mq::gen_disk` conversion declares a `Feature` enum with
`impl_flags!` and folds individual flags into `queue_limits::features`.
With only the `From` implementation from the previous patch, that reads:

    let mut lim: bindings::queue_limits = pin_init::zeroed();

    if self.rotational {
        lim.features = Feature::Rotational.into();
    }

    #[cfg(CONFIG_BLK_DEV_ZONED)]
    if self.zoned {
        lim.features |= u32::from(Feature::Zoned);
    }

    if self.write_cache {
        lim.features |= u32::from(Feature::WriteCache);
    }

With this patch:

    let mut lim: bindings::queue_limits = pin_init::zeroed();

    if self.rotational {
        lim.features = Feature::Rotational.into();
    }

    #[cfg(CONFIG_BLK_DEV_ZONED)]
    if self.zoned {
        lim.features |= Feature::Zoned;
    }

    if self.write_cache {
        lim.features |= Feature::WriteCache;
    }

Note the asymmetry of the first assignment to the rest. The plain
assignment can be written `Feature::Rotational.into()`, but the compound
assignments cannot use `.into()`: `u32` implements both `BitOrAssign<u32>`
and `BitOrAssign<&u32>`, so the target type of `.into()` is ambiguous and
inference fails with E0283. Without these implementations, every compound
assignment has to name the underlying type explicitly.

An `as` cast is one way around that, but we try to avoid casts, and unlike
`u32::from` it would keep compiling silently if the field type were
widened.

The other option is a container temporary: accumulate into a `Features`
value using the operators the macro already generates, then assign
`features.bits()` to the field at the end. This requires a new temporary
per flag field we want to assign and clutters the code.

Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
---
 rust/kernel/impl_flags.rs | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/rust/kernel/impl_flags.rs b/rust/kernel/impl_flags.rs
index e66abc21833f..3cc97711bf07 100644
--- a/rust/kernel/impl_flags.rs
+++ b/rust/kernel/impl_flags.rs
@@ -41,6 +41,8 @@ fn from(_: UnknownFlags) -> Self {
 ///   ([`::core::ops::BitOr`], [`::core::ops::BitAnd`], etc.).
 /// - Conversions between the types and the underlying integer type
 ///   ([`From`] for the enum, [`TryFrom`] for the struct).
+/// - The bitwise OR operators (`|` and `|=`) between the underlying integer
+///   type and the enum.
 /// - Utility methods such as `.contains()` to check flags.
 ///
 /// # Examples
@@ -119,6 +121,13 @@ fn from(_: UnknownFlags) -> Self {
 ///     Ok(Permissions::try_from(raw)?)
 /// }
 /// assert_eq!(parse(1 << 7), Err(EINVAL));
+///
+/// // Combine flag values directly into a raw integer, such as a field of a C
+/// // struct, with the bitwise OR (`|` and `|=`) operators.
+/// let mut raw_flags: u32 = Permission::Read.into();
+/// raw_flags |= Permission::Write;
+/// assert_eq!(raw_flags, (Permission::Read | Permission::Write).bits());
+/// assert_eq!(raw_flags | Permission::Execute, 0b111);
 /// ```
 #[macro_export]
 macro_rules! impl_flags {
@@ -311,6 +320,22 @@ fn not(self) -> Self::Output {
             }
         }
 
+        impl ::core::ops::BitOr<$flag> for $ty {
+            type Output = Self;
+
+            #[inline]
+            fn bitor(self, rhs: $flag) -> Self::Output {
+                self | <$flag as ::core::convert::Into<Self>>::into(rhs)
+            }
+        }
+
+        impl ::core::ops::BitOrAssign<$flag> for $ty {
+            #[inline]
+            fn bitor_assign(&mut self, rhs: $flag) {
+                *self = *self | rhs;
+            }
+        }
+
         impl $flags {
             /// Returns an empty instance where no flags are set.
             #[inline]

-- 
2.54.0


