Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A9E1606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLKjcKBl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6980410E9DD;
	Sun, 27 Dec 2026 17:19:52 +0000 (UTC)
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com
 [74.125.82.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C178C10E3F2
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 16:47:38 +0000 (UTC)
Received: by mail-dy1-f179.google.com with SMTP id
 5a478bee46e88-38aa42d64daso5921391eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 08:47:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798217258; cv=none;
 d=google.com; s=arc-20260327;
 b=GqOar6Qiuk1Qn/MaBYjAGhSSzS/kdd/45m5XSDplwmF9b22dBr3Hear8g7EkngWEcj
 BLvPU41aeC0z7d5KjaKDw/QCwMEDDVBUgfT40UWhryTv+4Fmea3Cvx9WtkYAoxOBtuxn
 fC/bUoJX3/tolm3uu8MxTa+1ZKx+t0i00mgklTCyOHs8nkC246Vwak5tAjm4ccHxfuhB
 lvCUUAu19nTUXs9aIvMaARPvLxvttqho8pdLzR/9tw/P9sjOyl9kWaxPmxDGKBW9unIa
 b9cx/nzmix1Wyfzn2nq6reE+Dggli4CDcziRdsEWldMKRoKMZgKd/oCjqepeOoSj+0Ci
 as+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=gjAhgTtSYVHYlOovkOJ6Ywy1eNqQETwZ7vZ/pmxuP2c=;
 fh=NY4BZ6yo+cbPrj2nh+1oNnyeJlOO6ndRY4BeRgy6xRc=;
 b=HXHAiftIig5zVBBCRR+d1mLNphlL9jsgj/YPlILm55Q0VWtdTdjvOEXO4aC2bKFgmq
 w66bg4gZUdkE6/LrE0hzfDwxFD6/GsstM4tuVX9GHvn/20DvdeMpsVPbJnuOpG2CJFaS
 l/EV/4mYbyqLTITvZSR0fEeHwBhjjK3qCQemfKnBjEkxZnig9FhkChAiBv7SwPE7CUgq
 Tzz1hyiUOh9xNygiWmkTbMSRHELUg/53mdYTrOytFA25vfuO6kcmjMqzEgq2AOUQvDZ2
 I8n6ImDMo1atCH003Mutrlfw14pAuu4EMsIC1olubVZoUVlozDaDsfV0d6XFHExnJwFm
 6oXw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798217258; x=1798822058; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gjAhgTtSYVHYlOovkOJ6Ywy1eNqQETwZ7vZ/pmxuP2c=;
 b=CLKjcKBl6hhFadB3xlV7Fjsv4Fyu4bno68DK7oSzdIk6UB+GKFA3sObeAnGs3y+9jG
 WWDUqp9Wbc/Y6b0MhuJTGgOIrMY+mcn4UV3dClV5zvfrVStyQ+m01Xxj8tGLAYyTh7kz
 aQ3YXoQlI+9MReL7S3nDWCajR9eUykovg8nkYbDalMghxDmEbngHPXv/lMlHbdRIpqco
 atglVoqmE8UVUzS1MyB5WugaZNFWHVFNuTPmdNZ3exgT5ZljVnXNVWC2tUhlQz0Famnv
 QidAwlBPYZIgxgXCNfz91SM1dDCEZym1ZTZGZHt0rTnV4BJMff3HiaFLPQ0CGCQ5YNEd
 iuPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798217258; x=1798822058;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=gjAhgTtSYVHYlOovkOJ6Ywy1eNqQETwZ7vZ/pmxuP2c=;
 b=uxLyOcIxARAdkeQkE05X8LKAeRG2tofUu089lTpGGk455RxFrU0CmqJ4FhAQzH9RLZ
 PqZaNs44xF9c5Ub6DnxFVXPb99/qxVX+kcz/PM6eETO55aZJxV32SQDBr5ZEh1LDGvVm
 kmzo/XgOh5Cgx6lQ26dnBv1zdlarVZOfdNPWGIC4PhS7Q8yowtSTH0TiOsY/ngQkkqwg
 Qk2JNktYsfgdEsPKihupqqT665oQ7ZT6X2w+xc7567qr1914xoXkTPDB3zmTAwZ/TLNp
 wTYhON763m9p3pR4fTBKa0dAWHZpDODoVqrlpYM0vZp39umD2/oPlUpcZcxVaWT64XR9
 QpPg==
X-Forwarded-Encrypted: i=1;
 AL+hErFLczIvDJQClgDh7Py3ZXOKcX/FRn4IMvkcDYFFTQNRt66UTLjO4AsVMkmkqCxnXD3HOCvhGl+rXzA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGhUriK/E/KDrQkuaDMSjhayQq5l832rUNPO09klyWml0vZuQQk
 +H29j4xBDB2/8P9FrFllD0bF6MkrfdrRoR0qfW9J/tvvnuFGb2tucVdqqxGXZgccXGXiri1JMRq
 b+wMxJFxUMP3Iz4mEsgaFM+PWiITtJL8=
X-Gm-Gg: AZFdTZfYmj/z54gBcKRfkxFdQjPCNALaAsTx9kduLrWH9Y/Tx8boyoA6Y3XHXLJnJ6l
 BAfMy/1647Fu83eDMsPeaeJ3KQ+rLGL9nnKHffkT+naLXbN8G36GnSci/RjxIk0blv7WdIbgUW6
 WmoXeNZzeotzMoLjxfCmzzVsM3WqwoXVVQazFNYXGUy2ZQV4Rx4C5whVgEFq57p08VAI7jdfsJn
 0kDHUnCZIwnXBU1mHgWwfpqIISWdFtX1uNZTuJk/Atee7BUqXlstjDGqSpXn8+tAC7SuId+IJYx
 5ObKpXwS5KfAw3/1iqEbN+FMeOVJsglHc5b/+z8B5HXlmbpXGt/J7IWA7arhcck0awAIhwV3VaV
 MJLB5UkugFLmklR+h6WVZqNGEVS1CLurPJj4UbzoMwuLQyElJElXF+OAUOJcQUqa+56Lh4gkFhQ
 fs+gIaft24MH0=
X-Received: by 2002:a05:7300:2306:b0:36e:aa5c:7851 with SMTP id
 5a478bee46e88-38b27837dc3mr19106093eec.27.1798217257784; Fri, 25 Dec 2026
 08:47:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
Date: Fri, 25 Dec 2026 21:47:25 +0500
X-Gm-Features: Aa3M54o6OZ-ZS9IheJV9BiMnm8b-YIpbKFNOW_w3BCFtZgoafH9nlmUXtvHMucs
Message-ID: <CACU=E9ytr0AZfH1s=W9QyUWD=sZ7i6ufK0Fu-2N9Bv8Ozd2-xw@mail.gmail.com>
Subject: [PATCH 1/2] rust: docs: remove consecutive empty rustdoc lines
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
Content-Type: multipart/alternative; boundary="000000000000e118dd06637814a3"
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

--000000000000e118dd06637814a3
Content-Type: text/plain; charset="UTF-8"

Remove duplicate empty `///` lines in Rust kernel documentation.

Suggested-by: Miguel Ojeda <ojeda@kernel.org>
Link: https://github.com/Rust-for-Linux/linux/issues/1109
Signed-off-by: Mubashir Ahmed <mubashirrindbaloch@gmail.com>
---
 rust/kernel/block/mq/request.rs  | 1 -
 rust/kernel/debugfs.rs           | 1 -
 rust/kernel/dma.rs               | 1 -
 rust/kernel/dma_buf/dma_fence.rs | 1 -
 rust/kernel/rbtree.rs            | 1 -
 5 files changed, 5 deletions(-)

diff --git a/rust/kernel/block/mq/request.rs
b/rust/kernel/block/mq/request.rs
index 6115f9a..3d5c528 100644
--- a/rust/kernel/block/mq/request.rs
+++ b/rust/kernel/block/mq/request.rs
@@ -37,7 +37,6 @@ use core::{
 /// 4. Request is owned by driver with more than one [`ARef`] in existence
 ///    (refcount > 2).
 ///
-///
 /// We need to track 1 and 2 to ensure we fail tag to request conversions
for
 /// requests that are not owned by the driver.
 ///
diff --git a/rust/kernel/debugfs.rs b/rust/kernel/debugfs.rs
index 2beb55d..8cf4833 100644
--- a/rust/kernel/debugfs.rs
+++ b/rust/kernel/debugfs.rs
@@ -568,7 +568,6 @@ impl<'data, 'dir> ScopedDir<'data, 'dir> {
     ///
     /// The file contents are generated by calling `f` with `data`.
     ///
-    ///
     /// `f` must be a function item or a non-capturing closure.
     /// This is statically asserted and not a safety requirement.
     ///
diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
index 580e1c3..3cd8982 100644
--- a/rust/kernel/dma.rs
+++ b/rust/kernel/dma.rs
@@ -398,7 +398,6 @@ impl From<DataDirection> for
bindings::dma_data_direction {
 ///
 /// `CoherentBox<[T]>`:
 ///
-///
 /// ```
 /// # use kernel::device::{
 /// #     Bound,
diff --git a/rust/kernel/dma_buf/dma_fence.rs
b/rust/kernel/dma_buf/dma_fence.rs
index 40be89d..d396355 100644
--- a/rust/kernel/dma_buf/dma_fence.rs
+++ b/rust/kernel/dma_buf/dma_fence.rs
@@ -683,7 +683,6 @@ struct DriverFenceData<'a, T: Send + Sync +
FenceContextOps> {
 ///
 /// let fctx_data = FenceContextData::new();
 ///
-///
 /// let mut fctx = KBox::pin_init(
 ///     FenceContext::new(0, c"dummy_driver", c"dummy_timeline",
fctx_data),
 ///     GFP_KERNEL
diff --git a/rust/kernel/rbtree.rs b/rust/kernel/rbtree.rs
index 938c1ae..75f1fc5 100644
--- a/rust/kernel/rbtree.rs
+++ b/rust/kernel/rbtree.rs
@@ -1176,7 +1176,6 @@ impl<K, V> Iterator for IterRaw<K, V> {

 /// A memory reservation for a red-black tree node.
 ///
-///
 /// It contains the memory needed to hold a node that can be inserted into
a red-black tree. One
 /// can be obtained by directly allocating it
([`RBTreeNodeReservation::new`]).
 pub struct RBTreeNodeReservation<K, V> {
-- 
2.98.0

--000000000000e118dd06637814a3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Remove duplicate empty `///` lines in Rust kernel document=
ation.<br><br>Suggested-by: Miguel Ojeda &lt;<a href=3D"mailto:ojeda@kernel=
.org">ojeda@kernel.org</a>&gt;<br>Link: <a href=3D"https://github.com/Rust-=
for-Linux/linux/issues/1109">https://github.com/Rust-for-Linux/linux/issues=
/1109</a><br>Signed-off-by: Mubashir Ahmed &lt;<a href=3D"mailto:mubashirri=
ndbaloch@gmail.com">mubashirrindbaloch@gmail.com</a>&gt;<br>---<br>=C2=A0ru=
st/kernel/block/mq/request.rs =C2=A0| 1 -<br>=C2=A0rust/kernel/debugfs.rs =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 1 -<br>=C2=A0rust/kernel/dma.rs =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 1 -<br>=C2=A0rust/kernel/dma_b=
uf/dma_fence.rs | 1 -<br>=C2=A0rust/kernel/rbtree.rs =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0| 1 -<br>=C2=A05 files changed, 5 deletions(-)<br><br>d=
iff --git a/rust/kernel/block/mq/request.rs b/rust/kernel/block/mq/request.=
rs<br>index 6115f9a..3d5c528 100644<br>--- a/rust/kernel/block/mq/request.r=
s<br>+++ b/rust/kernel/block/mq/request.rs<br>@@ -37,7 +37,6 @@ use core::{=
<br>=C2=A0/// 4. Request is owned by driver with more than one [`ARef`] in =
existence<br>=C2=A0/// =C2=A0 =C2=A0(refcount &gt; 2).<br>=C2=A0///<br>-///=
<br>=C2=A0/// We need to track 1 and 2 to ensure we fail tag to request con=
versions for<br>=C2=A0/// requests that are not owned by the driver.<br>=C2=
=A0///<br>diff --git a/rust/kernel/debugfs.rs b/rust/kernel/debugfs.rs<br>i=
ndex 2beb55d..8cf4833 100644<br>--- a/rust/kernel/debugfs.rs<br>+++ b/rust/=
kernel/debugfs.rs<br>@@ -568,7 +568,6 @@ impl&lt;&#39;data, &#39;dir&gt; Sc=
opedDir&lt;&#39;data, &#39;dir&gt; {<br>=C2=A0 =C2=A0 =C2=A0///<br>=C2=A0 =
=C2=A0 =C2=A0/// The file contents are generated by calling `f` with `data`=
.<br>=C2=A0 =C2=A0 =C2=A0///<br>- =C2=A0 =C2=A0///<br>=C2=A0 =C2=A0 =C2=A0/=
// `f` must be a function item or a non-capturing closure.<br>=C2=A0 =C2=A0=
 =C2=A0/// This is statically asserted and not a safety requirement.<br>=C2=
=A0 =C2=A0 =C2=A0///<br>diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.r=
s<br>index 580e1c3..3cd8982 100644<br>--- a/rust/kernel/dma.rs<br>+++ b/rus=
t/kernel/dma.rs<br>@@ -398,7 +398,6 @@ impl From&lt;DataDirection&gt; for b=
indings::dma_data_direction {<br>=C2=A0///<br>=C2=A0/// `CoherentBox&lt;[T]=
&gt;`:<br>=C2=A0///<br>-///<br>=C2=A0/// ```<br>=C2=A0/// # use kernel::dev=
ice::{<br>=C2=A0/// # =C2=A0 =C2=A0 Bound,<br>diff --git a/rust/kernel/dma_=
buf/dma_fence.rs b/rust/kernel/dma_buf/dma_fence.rs<br>index 40be89d..d3963=
55 100644<br>--- a/rust/kernel/dma_buf/dma_fence.rs<br>+++ b/rust/kernel/dm=
a_buf/dma_fence.rs<br>@@ -683,7 +683,6 @@ struct DriverFenceData&lt;&#39;a,=
 T: Send + Sync + FenceContextOps&gt; {<br>=C2=A0///<br>=C2=A0/// let fctx_=
data =3D FenceContextData::new();<br>=C2=A0///<br>-///<br>=C2=A0/// let mut=
 fctx =3D KBox::pin_init(<br>=C2=A0/// =C2=A0 =C2=A0 FenceContext::new(0, c=
&quot;dummy_driver&quot;, c&quot;dummy_timeline&quot;, fctx_data),<br>=C2=
=A0/// =C2=A0 =C2=A0 GFP_KERNEL<br>diff --git a/rust/kernel/rbtree.rs b/rus=
t/kernel/rbtree.rs<br>index 938c1ae..75f1fc5 100644<br>--- a/rust/kernel/rb=
tree.rs<br>+++ b/rust/kernel/rbtree.rs<br>@@ -1176,7 +1176,6 @@ impl&lt;K, =
V&gt; Iterator for IterRaw&lt;K, V&gt; {<br>=C2=A0<br>=C2=A0/// A memory re=
servation for a red-black tree node.<br>=C2=A0///<br>-///<br>=C2=A0/// It c=
ontains the memory needed to hold a node that can be inserted into a red-bl=
ack tree. One<br>=C2=A0/// can be obtained by directly allocating it ([`RBT=
reeNodeReservation::new`]).<br>=C2=A0pub struct RBTreeNodeReservation&lt;K,=
 V&gt; {<br>-- <br>2.98.0<br><br></div>

--000000000000e118dd06637814a3--
