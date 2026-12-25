Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E83606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOXehWSc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A269310E5AD;
	Sun, 27 Dec 2026 17:19:54 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 487A210E0B4
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 16:48:44 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-38acbc73b74so3617234eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 08:48:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798217323; cv=none;
 d=google.com; s=arc-20260327;
 b=AjzJDMU8SA58A1zLcTzvEYAivp9h12yJCiY4uQSPtTx87k3+1hhCSFZvnljPAvf0pQ
 Nd7kUv7/7UKVKAr/bAuHdLG1uGTyVqaSTFMGKhj293JXFooyvzWvFUEOtuRHc4H6oJgE
 ngIkZIQ2Na+OccjLNTUPmPZOQGP/FzzzIiLF9T95Q2GQCTYBZOIZEN3zoyx73K42CVxS
 a3ODaBRmBuLwd5rfxtvhtQaaLonQNPT39D+HLeKIss/iaDgK6v/XD1qrtm6RYDoqeCfi
 e51lVEVfNycbdIpMCRCT4dc2YCHA1bDGFGqkRyfswOIpuENJ5fW/CIyHE+LkVAOwdIs7
 0nCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=sPaZ/OY4D4gL0+LBS6sElFg9fyRCp+8h1ykNzBjkRdg=;
 fh=YU8wRKtdTu2tNCncKouvNnJE3JVGDLUMRLVZ12n1Odg=;
 b=sCnYA0t+Odw9u+fnofGryKx6N+IdlvnZG8l0aRp0XsFRZle9gi6B7GTgw6jRm9wY2E
 2nvyTdK4gxF3CLjcSmaYQJ0nA7M9r1hsBSzBzl06ZLQC+cCJ5EoJxCE678WKgw5/tNyA
 5cNzkiUIGJ9lqAqHQEmrid/Ais62LnnFrHbUwIxmcpf0weXfCexv3ygzKh+aRNkCbjqU
 Af/fmiCINoNj4E1cZnN0A3JvOinsWEa6dQVK/mTyyJIIkWp1ypQshQtU5ojKkMGpMJFF
 7Dre8mv11BCTMZQzPc0AGeazK1wryBqxyrkZqpjYpHGpMKUlAX1eh/O1GpmATXWsZvWr
 AWWg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798217323; x=1798822123; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sPaZ/OY4D4gL0+LBS6sElFg9fyRCp+8h1ykNzBjkRdg=;
 b=JOXehWSc+NUh310fs/7YchU+SsymHqPzPziOZdSE9GzWGR5WFSJ9WdAe7LDzhgLu+P
 pA+KS05jrpfDqXDFxZEz2G6+RGOlspeOMITahcYBhbAZCf+jsH8FwAba17GwFaSXxjmv
 Demx76sretT2Fl8yC6FJfOiQdcKiGKshFoX3ymZh4F/AA4WccuwKCssxNqirA+3voH7f
 q3ixznABF0ANzQsyAiaVfUUqyFOP3x50OAeSGQhXo/k/6gqJUI3e4mqM/8DlleWjnKe+
 hjhKmO9zkgqoY+tteieM7V0NzBCPUVQTIWfcc0Pp7L3Q+JkviN118TNV37ME5yaysYsH
 z9mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798217323; x=1798822123;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=sPaZ/OY4D4gL0+LBS6sElFg9fyRCp+8h1ykNzBjkRdg=;
 b=rycadR80q/wIpUBpAr/Hsd5/fMQSpxzAittkqbGe0A90CEzhPl05EfMojuMa0sWMSI
 dZSlljSz6xAlNMymYoOegQiLnKmq3jcYjADl64ExGcNlCozPxUQxcKeL8iGkVg5nUUtF
 TtvBWZxM7C3RAfbA9aB8ogh28rR6s1QUoALq/hF+dwAciZwqC5PE8+H0Xi1/2CXMBi44
 u8r43ayvtXrsK/q/FjbjFQE+NFZeFCFEgC/iv6OmAeTP9gKfZ9Is7W/C3W2zvaqwr2Ej
 p2PCuXES6UAjn4LFXvBWC8Tnw7RucCIyHXvLHGtgAeeyUgSFOmIO8OHEWqkoNUEfl6xv
 jVFw==
X-Forwarded-Encrypted: i=1;
 AL+hErFb3K8xCIIMcotYKJv1jCw/jDIaW/XMnL/xb1hRQyautfBSeDIKtSiRNx9CwLDoBOemA1UGUWFTtmg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGQSzlcGQ7LZQUjbrf3MKiyoQt7Kv444ASPfNuE5AALVE7gwqE4
 mbFsf38j86zHEaNcV72dogcvl6DdxMVuIMX45fhi82InQtb6UAudrlf/c86ktkdN3avU+cQIYbn
 mw+MhWNAn7997VSe7V8gLAc9dsljVTfI=
X-Gm-Gg: AZFdTZehcm9peOKEmCKV85wNviZRi2tJrH81Eos+b30w9r3RURRrAzum6SV49cegbue
 ATJgnjbMyZ6+3YhmfSQhKbusntLm1fq4dCjTS1sxPm/BrXTbUEGXHuIcfmrw8UQ3BR2h9UsqR40
 zzbUvt9KBtkBjv+JSYjGf9eVhChQK7iTRQUOaBd7O+S6MEPELNqgbYr3EVk4LTcR5rysnwGGvq2
 JdxjbKkP7i2W2uMiOeNcj6udd3tZUMGX5Q8fs4MPL6RQSNVuv6H6EPdf7UaJz7EfSCM/eLHKxsr
 AUPmtV4SFHOob2fxkw+aRysbo49fDkxuo6jswd8udOX4LVayCdZs60vCkdwT/jQBAM1jvp+EkZs
 dXAQE6Dy94iJ6F1oEcMEqrM8HvcKdPyVf1rwBYLR/sr+QhgwpjFUp53QUQQxeXcEfcBLJlDkHFw
 wNNre1prr3Cws=
X-Received: by 2002:a05:7300:b597:b0:38a:adc5:4053 with SMTP id
 5a478bee46e88-38b27a7cd2dmr18938817eec.12.1798217323473; Fri, 25 Dec 2026
 08:48:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
Date: Fri, 25 Dec 2026 21:48:30 +0500
X-Gm-Features: Aa3M54qp9QLIIZcEf7UnQwFSw7ZsxukbEcf1qa0RxvjaXHnaRq-UGZ4sebB72D4
Message-ID: <CACU=E9zjJa-6XoPV+pP9J+ZeeHJ===Jg6L-yYbCGEA-zewHUOg@mail.gmail.com>
Subject: [PATCH 2/2] rust: docs: pluralize rustdoc section headers
To: ojeda@kernel.org
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 gregkh@linuxfoundation.org, boqun@kernel.org, gary@garyguo.net, 
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org, 
 aliceryhl@google.com, tmgross@umich.edu, dakr@kernel.org, 
 daniel.almeida@collabora.com, tamird@kernel.org, acourbot@nvidia.com, 
 work@onurozkan.dev, lyude.paul@maintainer.cc, abdiel.janulgue@gmail.com, 
 christian.koenig@amd.com, igor.korotin@linux.dev, johan@kernel.org, 
 liam@infradead.org, phasta@kernel.org, rafael@kernel.org, 
 robin.murphy@arm.com, sumits@kernel.org, dri-devel@lists.freedesktop.org, 
 driver-core@lists.linux.dev, linaro-mm-sig@lists.linaro.org, 
 linux-block@vger.kernel.org, linux-media@vger.kernel.org, linux-mm@kvack.org
Content-Type: multipart/alternative; boundary="000000000000cb6e6506637818e8"
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000cb6e6506637818e8
Content-Type: text/plain; charset="UTF-8"

Use the preferred plural section names `# Examples` and `# Invariants` in
Rust kernel documentation.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1110
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/debugfs/file_ops.rs  | 2 +-
 rust/kernel/dma_buf/dma_fence.rs | 2 +-
 rust/kernel/i2c.rs               | 2 +-
 rust/kernel/io.rs                | 2 +-
 rust/kernel/page.rs              | 2 +-
 rust/kernel/sync/set_once.rs     | 2 +-
 rust/kernel/uaccess.rs           | 2 +-
 7 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/rust/kernel/debugfs/file_ops.rs
b/rust/kernel/debugfs/file_ops.rs
index 47acc48..7a863aa 100644
--- a/rust/kernel/debugfs/file_ops.rs
+++ b/rust/kernel/debugfs/file_ops.rs
@@ -20,7 +20,7 @@ use crate::{

 use core::marker::PhantomData;

-/// # Invariant
+/// # Invariants
 ///
 /// `FileOps<T>` will always contain an `operations` which is safe to use
for a file backed
 /// off an inode which has a pointer to a `T` in its private data that is
safe to convert
diff --git a/rust/kernel/dma_buf/dma_fence.rs
b/rust/kernel/dma_buf/dma_fence.rs
index d396355..9c1b6b2 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -275,7 +275,7 @@ impl<T> From<AllocError> for CallbackError<T> {
 ///
 /// When the fence signals, the callback will be invoked.
 ///
-/// # Example
+/// # Examples
 ///
 /// ```rust
 /// use kernel::dma_buf::FenceCallback;
diff --git a/rust/kernel/i2c.rs b/rust/kernel/i2c.rs
index b15e73b..047a98b 100644
--- a/rust/kernel/i2c.rs
+++ b/rust/kernel/i2c.rs
@@ -237,7 +237,7 @@ macro_rules! module_i2c_driver {
 ///
 /// Drivers must implement this trait in order to get a i2c driver
registered.
 ///
-/// # Example
+/// # Examples
 ///
 ///```
 /// # use kernel::{acpi, bindings, device::Core, i2c, of};
diff --git a/rust/kernel/io.rs b/rust/kernel/io.rs
index 1dae2dc..fbf17e8 100644
--- a/rust/kernel/io.rs
+++ b/rust/kernel/io.rs
@@ -1232,7 +1232,7 @@ impl<'a, T: IoBase<'a>> Io<'a> for T {}

 /// A view of memory-mapped I/O region.
 ///
-/// # Invariant
+/// # Invariants
 ///
 /// `ptr` points to a valid and aligned memory-mapped I/O region for the
duration lifetime `'a`.
 pub struct Mmio<'a, T: ?Sized> {
diff --git a/rust/kernel/page.rs b/rust/kernel/page.rs
index 1c0796e..ab1562c 100644
--- a/rust/kernel/page.rs
+++ b/rust/kernel/page.rs
@@ -70,7 +70,7 @@ pub const fn page_align(addr: usize) -> Option<usize> {
 /// This type provides a borrowed version of a [`Page`] that is owned by
some other entity, e.g. a
 /// [`Vmalloc`] allocation such as [`VBox`].
 ///
-/// # Example
+/// # Examples
 ///
 /// ```
 /// # use kernel::{bindings, prelude::*};
diff --git a/rust/kernel/sync/set_once.rs b/rust/kernel/sync/set_once.rs
index 139cef0..7bb6796 100644
--- a/rust/kernel/sync/set_once.rs
+++ b/rust/kernel/sync/set_once.rs
@@ -23,7 +23,7 @@ use core::{cell::UnsafeCell, mem::MaybeUninit};
 /// - `init == 2` if and only if `value` is initialized and valid for
shared
 ///   access.
 ///
-/// # Example
+/// # Examples
 ///
 /// ```
 /// # use kernel::sync::SetOnce;
diff --git a/rust/kernel/uaccess.rs b/rust/kernel/uaccess.rs
index 9c79309..e4b8267 100644
--- a/rust/kernel/uaccess.rs
+++ b/rust/kernel/uaccess.rs
@@ -559,7 +559,7 @@ impl UserSliceWriter {
     /// Note: The memory may be concurrently modified by hardware (e.g.,
DMA). In such cases,
     /// the copied data may be inconsistent, but this does not cause
undefined behavior.
     ///
-    /// # Example
+    /// # Examples
     ///
     /// Copy the first 256 bytes of a DMA coherent allocation into a
userspace buffer:
     ///
-- 
2.98.0

--000000000000cb6e6506637818e8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Use the preferred plural section names `# Examples` and `#=
 Invariants` in<br>Rust kernel documentation.<br><br>Suggested-by: Miguel O=
jeda &lt;<a href=3D"mailto:ojeda@kernel.org">ojeda@kernel.org</a>&gt;<br>Li=
nk: <a href=3D"https://github.com/Rust-for-Linux/linux/issues/1110">https:/=
/github.com/Rust-for-Linux/linux/issues/1110</a><br>Signed-off-by: Mubashir=
 Ahmed &lt;<a href=3D"mailto:mubashirrindbaloch@gmail.com">mubashirrindbalo=
ch@gmail.com</a>&gt;<br>---<br>=C2=A0rust/kernel/debugfs/file_ops.rs =C2=A0=
| 2 +-<br>=C2=A0rust/kernel/dma_buf/dma_fence.rs | 2 +-<br>=C2=A0rust/kerne=
l/i2c.rs =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 2 +-<br>=C2=A0r=
ust/kernel/io.rs =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 2=
 +-<br>=C2=A0rust/kernel/page.rs =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0| 2 +-<br>=C2=A0rust/kernel/sync/set_once.rs =C2=A0 =C2=A0 | 2 +-<br>=
=C2=A0rust/kernel/uaccess.rs =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 2 +-<br>=
=C2=A07 files changed, 7 insertions(+), 7 deletions(-)<br><br>diff --git a/=
rust/kernel/debugfs/file_ops.rs b/rust/kernel/debugfs/file_ops.rs<br>index =
47acc48..7a863aa 100644<br>--- a/rust/kernel/debugfs/file_ops.rs<br>+++ b/r=
ust/kernel/debugfs/file_ops.rs<br>@@ -20,7 +20,7 @@ use crate::{<br>=C2=A0<=
br>=C2=A0use core::marker::PhantomData;<br>=C2=A0<br>-/// # Invariant<br>+/=
// # Invariants<br>=C2=A0///<br>=C2=A0/// `FileOps&lt;T&gt;` will always co=
ntain an `operations` which is safe to use for a file backed<br>=C2=A0/// o=
ff an inode which has a pointer to a `T` in its private data that is safe t=
o convert<br>diff --git a/rust/kernel/dma_buf/dma_fence.rs b/rust/kernel/dm=
a_buf/dma_fence.rs<br>index d396355..9c1b6b2 100644<br>--- a/rust/kernel/dm=
a_buf/dma_fence.rs<br>+++ b/rust/kernel/dma_buf/dma_fence.rs<br>@@ -275,7 +=
275,7 @@ impl&lt;T&gt; From&lt;AllocError&gt; for CallbackError&lt;T&gt; {<=
br>=C2=A0///<br>=C2=A0/// When the fence signals, the callback will be invo=
ked.<br>=C2=A0///<br>-/// # Example<br>+/// # Examples<br>=C2=A0///<br>=C2=
=A0/// ```rust<br>=C2=A0/// use kernel::dma_buf::FenceCallback;<br>diff --g=
it a/rust/kernel/i2c.rs b/rust/kernel/i2c.rs<br>index b15e73b..047a98b 1006=
44<br>--- a/rust/kernel/i2c.rs<br>+++ b/rust/kernel/i2c.rs<br>@@ -237,7 +23=
7,7 @@ macro_rules! module_i2c_driver {<br>=C2=A0///<br>=C2=A0/// Drivers m=
ust implement this trait in order to get a i2c driver registered.<br>=C2=A0=
///<br>-/// # Example<br>+/// # Examples<br>=C2=A0///<br>=C2=A0///```<br>=
=C2=A0/// # use kernel::{acpi, bindings, device::Core, i2c, of};<br>diff --=
git a/rust/kernel/io.rs b/rust/kernel/io.rs<br>index 1dae2dc..fbf17e8 10064=
4<br>--- a/rust/kernel/io.rs<br>+++ b/rust/kernel/io.rs<br>@@ -1232,7 +1232=
,7 @@ impl&lt;&#39;a, T: IoBase&lt;&#39;a&gt;&gt; Io&lt;&#39;a&gt; for T {}=
<br>=C2=A0<br>=C2=A0/// A view of memory-mapped I/O region.<br>=C2=A0///<br=
>-/// # Invariant<br>+/// # Invariants<br>=C2=A0///<br>=C2=A0/// `ptr` poin=
ts to a valid and aligned memory-mapped I/O region for the duration lifetim=
e `&#39;a`.<br>=C2=A0pub struct Mmio&lt;&#39;a, T: ?Sized&gt; {<br>diff --g=
it a/rust/kernel/page.rs b/rust/kernel/page.rs<br>index 1c0796e..ab1562c 10=
0644<br>--- a/rust/kernel/page.rs<br>+++ b/rust/kernel/page.rs<br>@@ -70,7 =
+70,7 @@ pub const fn page_align(addr: usize) -&gt; Option&lt;usize&gt; {<b=
r>=C2=A0/// This type provides a borrowed version of a [`Page`] that is own=
ed by some other entity, e.g. a<br>=C2=A0/// [`Vmalloc`] allocation such as=
 [`VBox`].<br>=C2=A0///<br>-/// # Example<br>+/// # Examples<br>=C2=A0///<b=
r>=C2=A0/// ```<br>=C2=A0/// # use kernel::{bindings, prelude::*};<br>diff =
--git a/rust/kernel/sync/set_once.rs b/rust/kernel/sync/set_once.rs<br>inde=
x 139cef0..7bb6796 100644<br>--- a/rust/kernel/sync/set_once.rs<br>+++ b/ru=
st/kernel/sync/set_once.rs<br>@@ -23,7 +23,7 @@ use core::{cell::UnsafeCell=
, mem::MaybeUninit};<br>=C2=A0/// - `init =3D=3D 2` if and only if `value` =
is initialized and valid for shared<br>=C2=A0/// =C2=A0 access.<br>=C2=A0//=
/<br>-/// # Example<br>+/// # Examples<br>=C2=A0///<br>=C2=A0/// ```<br>=C2=
=A0/// # use kernel::sync::SetOnce;<br>diff --git a/rust/kernel/uaccess.rs =
b/rust/kernel/uaccess.rs<br>index 9c79309..e4b8267 100644<br>--- a/rust/ker=
nel/uaccess.rs<br>+++ b/rust/kernel/uaccess.rs<br>@@ -559,7 +559,7 @@ impl =
UserSliceWriter {<br>=C2=A0 =C2=A0 =C2=A0/// Note: The memory may be concur=
rently modified by hardware (e.g., DMA). In such cases,<br>=C2=A0 =C2=A0 =
=C2=A0/// the copied data may be inconsistent, but this does not cause unde=
fined behavior.<br>=C2=A0 =C2=A0 =C2=A0///<br>- =C2=A0 =C2=A0/// # Example<=
br>+ =C2=A0 =C2=A0/// # Examples<br>=C2=A0 =C2=A0 =C2=A0///<br>=C2=A0 =C2=
=A0 =C2=A0/// Copy the first 256 bytes of a DMA coherent allocation into a =
userspace buffer:<br>=C2=A0 =C2=A0 =C2=A0///<br>-- <br>2.98.0<br><br></div>

--000000000000cb6e6506637818e8--
