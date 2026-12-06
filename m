Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E8C606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRMVt08y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B122710FC30;
	Tue,  8 Dec 2026 15:44:18 +0000 (UTC)
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com
 [209.85.167.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA30210E082
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 04:40:18 +0000 (UTC)
Received: by mail-oi1-f179.google.com with SMTP id
 5614622812f47-563a0462094so1356323b6e.1
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 20:40:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796532018; cv=none;
 d=google.com; s=arc-20260327;
 b=WASaktI4x2EB+8A1pp+/KhxTYv9kxXdpCH4QL+1xKp611OpKMeKTRePwnB0nuv5Ay5
 dXFzPhb5//uJ/w7YEhv2kIpZJpJrugRbThDTVI0lmR+Ku4WMxPjlmBdXhXSuW3g5VQ//
 RJAcWNkeSHi7aezOipOXNR1msRMzm2Av0iB6mu88+l+tDJWd298OYJm4wwfU8Xz23JEH
 Q3zOOXXcmmfIYuWPwjo88+KPSUOw2NCF8EOVvoDToJA300KkfvRKMVttPheJx/eYBsiK
 M4kMDK0JDcpBLHF507k+OWzMbq2Yao+ltxYLoX0hsUvXX2ba0H2hdoSL4PZVV1lbQT6e
 /59g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=0OLYZ+UTpJ9Svqq369npXPz5bv9oGS6BcBcJA8mJGsU=;
 fh=EMGm91uPP8QG4E7hEWanLC+gvM1ajTVzC9AqxuvncFI=;
 b=H4LE/vdC8DPc5GrCDu2TOfwX+cggWdMg//00gCLHoceO6h6pIwZGGH/KUbb5TjJ6wP
 9+Dy7XNY3KBaX3Wijl2TtmwLS6R5wNoGQ98exmvac9M/f6XbKHd8U29OQpfn7njDTqmA
 VNz9KtzfCyyAOAkclhufNIdHPybXu+YpKTIESG84Y0pXCNMmqHOsxg7zQHSopR/QVtAD
 We23x7AQcW6L1mqz2+ohvJi/su8EjDmHDJ3vdCKCDInUt04GqyXXnvWIFLgRSkuEhpdI
 KGrSM/lColm8OFuR9zlq/v1QtP0Iy4YSqQFSum7Ac9cFHMGziwggg3rYjuH42TH7olzq
 BfLQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796532018; x=1797136818; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0OLYZ+UTpJ9Svqq369npXPz5bv9oGS6BcBcJA8mJGsU=;
 b=MRMVt08y3/sUpQ4Fz5hvDHbVS5LWiDn4NrCP3m7rTXnsaye7gZEeqMKUax4Su6R3iw
 oXkphpDICnbJlgf4hSC0f9bvc8JUsDcS8v6P9yBVjtE3XzD6ugf30Gb7RornTJfH577j
 FNsujuCKKZoXdKePDhOSL6M1W4L3dkA8Y9BY6eBUbqPm4L2KGfvUkc9sq/AgBI7wLC5K
 Y+4gF9/ih5cLi25cwyt7o7k7PCPFcTJek9DORAtrVg40WbAeu5uTWO70L3NtS0fx3PKG
 XjUu9A+BH7MuDnqQZSeL0foXd/F2FWbnrX/YOcRXL84+Qlz6QwoV8xv+c4MGhirDj5dc
 Om6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796532018; x=1797136818;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0OLYZ+UTpJ9Svqq369npXPz5bv9oGS6BcBcJA8mJGsU=;
 b=ZgxtggMTa4i/+wF0xBJH4wIdgqKQYRzDipP4kP9FSc37shB0WEuFXGWkGZoDBVza4u
 EMYQvUpXSwvv0wDdpD4l9ZpSDxiCfKin6v4iwB/UD8Q9+XyOJ96zGNEDA0yatLj0zaff
 ECYByRQXZJAyfUb0N8VCHQAOK63UfloUQqUckPJ2KblMzzAfdBZp8XRyo/PR6UZvrY2Y
 QdrSfFhypWpNX17JGOrdeaj6Z6r5qIq0ido9SKvFZlNjd8PAboCKZSKnWg8cQVBLjazt
 btzZzbwNdVXO8CXk4hp4iyncBsKgT4eWkxNFKWB/MQaN+iGYw+BIXih9O+IpGle+VG2d
 nmqA==
X-Forwarded-Encrypted: i=1;
 AL+hErGaTQtrkuCk0O++qqKYQ3iZfpwvAYAgPM66fBBv3xXemfTAk6JpftgLmF6WJCoWfBPeb6aBQDFPfNY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEdNRcCGoy6S/++cOTykiovqVAlSFoq7XKZnw94rs9WpCC+C2Ez
 UPj1vVif6HzF4NM6jdu8moycxjAQJ7hRg7vbwNuRNGFZhWkxMLgqQhLp1rsgy41fyc6PuPWzMlM
 eEha5CP0rtJJz8WnGyIELW9GLPDz0ahY=
X-Gm-Gg: AZFdTZfcIpEsJVbycYRRfpeg/n5rDvJw+L8oSxqs/bjY+2HL0kL6j3/eP8dRQxIbaZl
 4au1ft92bIY/HKxs10Sa7b0X7uReTomz5ct8FrB+NSNkfdlYzNRJXb7efFjkCInHP8E1ma52O1v
 +MRCZyQVvHw0JkO5H/boTjnk6UPFjgqjzu+27u7O9R7zyyUAnVaKojVCl9KOOp8JDxm/wsvxiCj
 dRrbMNQG98FnZk/huPG8DdemA7Z0wSPliHAregEYdjpgYlFJ954tsa+jOJ/+ipnXV5vJ5GJFuVv
 VZ/j4Fc+tKzBfBOmgydNSOBxyXbo+uuqTeirpSmtt/DrRx3g+Inyq3PQYfEG03b1AAVsnc7mZne
 IvLILHhja2NHpWov75me3Ctu2u9KQMumUY4f1LXpTHPITGWWavrK1UgryWanqAg9xczL6
X-Received: by 2002:a05:6808:4f28:b0:572:3644:95cf with SMTP id
 5614622812f47-57f207bbfd4mr6713663b6e.26.1796532017679; Sat, 05 Dec 2026
 20:40:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204034830.117532-1-michaelkongboming@gmail.com>
 <axQVXbwbR-U8aMIp@yury>
In-Reply-To: <axQVXbwbR-U8aMIp@yury>
From: Boming Kong <michaelkongboming@gmail.com>
Date: Sat, 5 Dec 2026 23:40:06 -0500
X-Gm-Features: Aa3M54ptgSJZ9sM9evq17vnkoj0Ok2taUyiLwO1dNFbsi7hvMV4HTZN2Q1s2jLE
Message-ID: <CAPmuOwAVNvWodTjg74d_TjTOC41juxTXqbzn+hhNFOYt=TyU5A@mail.gmail.com>
Subject: Re: [PATCH v2] rust: bitfield: implement compile-time bitfield!
 overlap check
To: Yury Norov <ynorov@nvidia.com>
Cc: rust-for-linux@vger.kernel.org, ojeda@kernel.org, acourbot@nvidia.com, 
 gary@garyguo.net, Danilo Krummrich <dakr@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Yury Norov <yury.norov@gmail.com>, Boqun Feng <boqun@kernel.org>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jakub Kicinski <kuba@kernel.org>, 
 Alex Deucher <alexander.deucher@amd.com>,
 Andrew Morton <akpm@linux-foundation.org>, 
 Jens Axboe <axboe@kernel.dk>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="000000000000bdd1750661efb4d9"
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000bdd1750661efb4d9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Unfortunately you ignored my comment in v1. Repeating it here.
>
> This is not overlap, this is embedding, and it should not require any
> annotation. If it's overlapping like
>
>           53:8    table_frame_sys =3D> Pfn;
>           32:0    table_frame_vid =3D> Pfn;
>
> then yes, it may need stricter rules.

Sorry for not addressing your comment from the v1 thread. I agree that it
is more reasonable to exempt embedding from the check, and will do so in
v3.

Regarding the choice between #[overlapping] and the #[overlaps: foo, bar,
baz] syntax you suggested in v1 thread, I'd prefer to keep the simpler
`#[overlapping]` for now. There's no place in the current kernel tree that
has real overlapping fields(the one in mm/pagetable/ver2.rs is embedding),
so I would keep the syntax simple and extend it when a real need for it
appears in future.

I will also add documentation in v3 documenting the difference between
embedding and overlapping.

Alexandre, Gary: please let me know if you disagree with exempting
embedding, otherwise I'll send v3 in a few days.

Regards,
Boming Kong

On Sat, Dec 5, 2026 at 12:59=E2=80=AFPM Yury Norov <ynorov@nvidia.com> wrot=
e:

> On Thu, Dec 03, 2026 at 10:48:27PM -0500, Boming Kong wrote:
> > This commit implemented compile-time bitfield! overlapping check to avo=
id
> > unintended overlaps between fields within a bitfield! and cause subtle
> > driver bug.
> >
> > This commit also introduce per-field #[allow_overlap] for user to
> > opt-out overlap checks.
> >
> > Updated nova-core's MMU ver2.rs PDE and PTE definition to adapt this ne=
w
> > function.
> >
> > As register! builds upon bitfield!, it inherits overlap checking withou=
t
> > requiring changes to it's own implementation
> >
> > Previous discussion:
> https://lore.kernel.org/rust-for-linux/20261130081359.158313-1-michaelkon=
gboming@gmail.com/
> >
> > Signed-off-by: Boming Kong <michaelkongboming@gmail.com>
> > ---
> >
> > Changes in v2:
> > - Enable overlap checking by default.
> > - Introduce per-field #[allow_overlap]
> > - Update affected nova-core mmu v2 definitions and existing tests.
> > - Drop the separate register! patch, as register! now inherits
> >   overlap checking from bitfield!.
> >
> > Note: overlapping fields without #[allow_overlap] would fail to compile
> > as intended, but KUnit cannot reveal this case so I verified it
> > manually. Is this acceptable or are there any preferred ways to test
> > this scenario?
> >
> >  drivers/gpu/nova-core/mm/pagetable/ver2.rs |  2 ++
> >  rust/kernel/bitfield.rs                    | 38 ++++++++++++++++++++--
> >  2 files changed, 38 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/gpu/nova-core/mm/pagetable/ver2.rs
> b/drivers/gpu/nova-core/mm/pagetable/ver2.rs
> > index d7169a0fcf..59f6f40c88 100644
> > --- a/drivers/gpu/nova-core/mm/pagetable/ver2.rs
> > +++ b/drivers/gpu/nova-core/mm/pagetable/ver2.rs
> > @@ -109,6 +109,7 @@ pub(in crate::mm) struct Pte(u64) {
> >          /// Atomic operations disabled.
> >          7:7     atomic_disable;
> >          /// Frame number for system memory.
> > +        #[allow_overlap]
> >          53:8    frame_number_sys =3D> Pfn;
> >          /// Frame number for video memory.
> >          32:8    frame_number_vid =3D> Pfn;
> > @@ -171,6 +172,7 @@ pub(in crate::mm) struct Pde(u64) {
> >          /// Disable Address Translation Services.
> >          5:5     no_ats;
> >          /// Table frame number for system memory.
> > +        #[allow_overlap]
> >          53:8    table_frame_sys =3D> Pfn;
> >          /// Table frame number for video memory.
> >          32:8    table_frame_vid =3D> Pfn;
>
> Unfortunately you ignored my comment in v1. Repeating it here.
>
> This is not overlap, this is embedding, and it should not require any
> annotation. If it's overlapping like
>
>            53:8    table_frame_sys =3D> Pfn;
>            32:0    table_frame_vid =3D> Pfn;
>
> then yes, it may need stricter rules.
>
> > diff --git a/rust/kernel/bitfield.rs b/rust/kernel/bitfield.rs
> > index 8d7d781753..fe67cfe9a4 100644
> > --- a/rust/kernel/bitfield.rs
> > +++ b/rust/kernel/bitfield.rs
> > @@ -359,7 +359,7 @@ unsafe impl $crate::mem::AsReprMut for $name {}
> >      // Definitions requiring knowledge of individual fields: private
> and public field accessors,
> >      // and `Debug` implementation.
> >      (@fields $vis:vis $name:ident $storage:ty {
> > -        $($(#[doc =3D $doc:expr])* $hi:literal:$lo:literal $field:iden=
t
> > +        $($(#[$attr:ident $(=3D $doc:expr)?])* $hi:literal:$lo:literal
> $field:ident
> >              $(?=3D> $try_into_type:ty)?
> >              $(=3D> $into_type:ty)?
> >          ;
> > @@ -371,7 +371,7 @@ impl $name {
> >          $(
> >          $crate::bitfield!(@private_field_accessors $vis $name $storage
> : $hi:$lo $field);
> >          $crate::bitfield!(
> > -            @public_field_accessors $(#[doc =3D $doc])* $vis $name
> $storage : $hi:$lo $field
> > +            @public_field_accessors $($(#[doc =3D $doc])?)* $vis $name
> $storage : $hi:$lo $field
> >              $(?=3D> $try_into_type)?
> >              $(=3D> $into_type)?
> >          );
> > @@ -379,6 +379,9 @@ impl $name {
> >          }
> >
> >          $crate::bitfield!(@debug $name { $($field;)* });
> > +        $crate::bitfield!(@lohi_chk $name $storage {
> > +            $($(#[$attr $(=3D $doc)?])* $field;)*
> > +        });
> >      };
> >
> >      // Private field accessors working with the exact `Bounded` type
> for the field.
> > @@ -540,6 +543,35 @@ const fn [<__with_ $field>](
> >          );
> >      };
> >
> > +    (@allow_overlap doc =3D $doc:expr) =3D> { false };
> > +    (@allow_overlap allow_overlap) =3D> { true };
> > +
> > +    (@lohi_chk $name:ident $storage:ty {
> > +        $($(#[$attr:ident $(=3D $doc:expr)?])* $field:ident;)*
> > +    }) =3D> {
> > +        ::kernel::macros::paste!(
> > +        const _: () =3D {
> > +            let masks: &[$storage] =3D &[
> > +                $(if false $(|| $crate::bitfield!(@allow_overlap $attr
> $(=3D $doc)?))* {
> > +                    0
> > +                } else {
> > +                    $name::[<$field:upper _MASK>]
> > +                }),*
> > +            ];
> > +            let err_msg: &[&str] =3D &[
> > +                $(concat!(stringify!($field), " overlaps a previous
> field")),*
> > +            ];
> > +            let mut used: $storage =3D 0;
> > +            let mut i =3D 0;
> > +            while i < masks.len() {
> > +                ::core::assert!(used & masks[i] =3D=3D 0, "{}", err_ms=
g[i]);
> > +                used |=3D masks[i];
> > +                i +=3D 1;
> > +            }
> > +        };
> > +        );
> > +    };
> > +
> >      // `Debug` implementation.
> >      (@debug $name:ident { $($field:ident;)* }) =3D> {
> >          impl ::kernel::fmt::Debug for $name {
> > @@ -637,6 +669,7 @@ struct TestU64(u64) {
> >          struct TestU16(u16) {
> >              15:8      field_15_8;
> >              7:4       field_7_4; // Partial overlap with `field_5_4`.
> > +            #[allow_overlap]
> >              5:4       field_5_4 =3D> Priority;
> >              3:1       field_3_1;
> >              0:0       field_0;
> > @@ -645,6 +678,7 @@ struct TestU16(u16) {
> >
> >      bitfield! {
> >          struct TestU8(u8) {
> > +            #[allow_overlap]
> >              7:0       field_7_0; // Full byte overlap.
> >              7:4       field_7_4;
> >              3:2       field_3_2;
> > --
> > 2.56.1
>

--000000000000bdd1750661efb4d9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">&gt; Unfortunately you ignored my comment in v1. Repeating=
 it here.<br>&gt;<br>&gt; This is not overlap, this is embedding, and it sh=
ould not require any<br>&gt; annotation. If it&#39;s overlapping like<br><s=
pan>&gt;<br>&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A053:8=C2=A0 =C2=A0 =
table_frame_sys =3D&gt; Pfn;<br></span>&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A032:0=C2=A0 =C2=A0 table_frame_vid =3D&gt; Pfn;<br>&gt;<br>&gt; th=
en yes, it may need stricter rules.<div><br></div><div>Sorry for not addres=
sing your comment from the v1 thread. I agree that it is more reasonable to=
 exempt embedding from the check, and will do so in v3.=C2=A0</div><div><br=
></div><div>Regarding the choice between #[overlapping] and the #[overlaps:=
 foo, bar, baz] syntax you suggested in v1 thread, I&#39;d prefer to keep t=
he simpler `#[overlapping]` for now. There&#39;s no place in the current ke=
rnel tree that has=C2=A0real overlapping fields(the one in mm/pagetable/ver=
2.rs is embedding), so I would keep the syntax simple and extend it when a =
real need for it appears in future.=C2=A0</div><div><br></div><div>I will a=
lso add documentation in v3 documenting the difference between embedding an=
d overlapping.</div><div><br></div><div>Alexandre, Gary: please let me know=
 if you disagree with exempting embedding, otherwise I&#39;ll send v3 in a =
few days.=C2=A0</div><div><br></div><div>Regards,=C2=A0</div><div>Boming Ko=
ng</div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmai=
l_attr">On Sat, Dec 5, 2026 at 12:59=E2=80=AFPM Yury Norov &lt;<a href=3D"m=
ailto:ynorov@nvidia.com" target=3D"_blank">ynorov@nvidia.com</a>&gt; wrote:=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8=
ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Thu, Dec 03,=
 2026 at 10:48:27PM -0500, Boming Kong wrote:<br>
&gt; This commit implemented compile-time bitfield! overlapping check to av=
oid<br>
&gt; unintended overlaps between fields within a bitfield! and cause subtle=
<br>
&gt; driver bug.<br>
&gt; <br>
&gt; This commit also introduce per-field #[allow_overlap] for user to<br>
&gt; opt-out overlap checks.<br>
&gt; <br>
&gt; Updated nova-core&#39;s MMU ver2.rs PDE and PTE definition to adapt th=
is new<br>
&gt; function.<br>
&gt; <br>
&gt; As register! builds upon bitfield!, it inherits overlap checking witho=
ut<br>
&gt; requiring changes to it&#39;s own implementation<br>
&gt; <br>
&gt; Previous discussion: <a href=3D"https://lore.kernel.org/rust-for-linux=
/20261130081359.158313-1-michaelkongboming@gmail.com/" rel=3D"noreferrer" t=
arget=3D"_blank">https://lore.kernel.org/rust-for-linux/20261130081359.1583=
13-1-michaelkongboming@gmail.com/</a><br>
&gt; <br>
&gt; Signed-off-by: Boming Kong &lt;<a href=3D"mailto:michaelkongboming@gma=
il.com" target=3D"_blank">michaelkongboming@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt; <br>
&gt; Changes in v2:<br>
&gt; - Enable overlap checking by default.<br>
&gt; - Introduce per-field #[allow_overlap]<br>
&gt; - Update affected nova-core mmu v2 definitions and existing tests.<br>
&gt; - Drop the separate register! patch, as register! now inherits<br>
&gt;=C2=A0 =C2=A0overlap checking from bitfield!.<br>
&gt; <br>
&gt; Note: overlapping fields without #[allow_overlap] would fail to compil=
e<br>
&gt; as intended, but KUnit cannot reveal this case so I verified it<br>
&gt; manually. Is this acceptable or are there any preferred ways to test<b=
r>
&gt; this scenario?<br>
&gt; <br>
&gt;=C2=A0 drivers/gpu/nova-core/mm/pagetable/ver2.rs |=C2=A0 2 ++<br>
&gt;=C2=A0 rust/kernel/bitfield.rs=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 38 ++++++++++++++++++++--<br>
&gt;=C2=A0 2 files changed, 38 insertions(+), 2 deletions(-)<br>
&gt; <br>
&gt; diff --git a/drivers/gpu/nova-core/mm/pagetable/ver2.rs b/drivers/gpu/=
nova-core/mm/pagetable/ver2.rs<br>
&gt; index d7169a0fcf..59f6f40c88 100644<br>
&gt; --- a/drivers/gpu/nova-core/mm/pagetable/ver2.rs<br>
&gt; +++ b/drivers/gpu/nova-core/mm/pagetable/ver2.rs<br>
&gt; @@ -109,6 +109,7 @@ pub(in crate::mm) struct Pte(u64) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /// Atomic operations disabled.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 7:7=C2=A0 =C2=A0 =C2=A0atomic_disabl=
e;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /// Frame number for system memory.<=
br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 #[allow_overlap]<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 53:8=C2=A0 =C2=A0 frame_number_sys =
=3D&gt; Pfn;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /// Frame number for video memory.<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 32:8=C2=A0 =C2=A0 frame_number_vid =
=3D&gt; Pfn;<br>
&gt; @@ -171,6 +172,7 @@ pub(in crate::mm) struct Pde(u64) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /// Disable Address Translation Serv=
ices.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 5:5=C2=A0 =C2=A0 =C2=A0no_ats;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /// Table frame number for system me=
mory.<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 #[allow_overlap]<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 53:8=C2=A0 =C2=A0 table_frame_sys =
=3D&gt; Pfn;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /// Table frame number for video mem=
ory.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 32:8=C2=A0 =C2=A0 table_frame_vid =
=3D&gt; Pfn;<br>
<br>
Unfortunately you ignored my comment in v1. Repeating it here.<br>
<br>
This is not overlap, this is embedding, and it should not require any<br>
annotation. If it&#39;s overlapping like <br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A053:8=C2=A0 =C2=A0 table_frame_sys =
=3D&gt; Pfn;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A032:0=C2=A0 =C2=A0 table_frame_vid =
=3D&gt; Pfn;<br>
<br>
then yes, it may need stricter rules.<br>
<br>
&gt; diff --git a/rust/kernel/bitfield.rs b/rust/kernel/bitfield.rs<br>
&gt; index 8d7d781753..fe67cfe9a4 100644<br>
&gt; --- a/rust/kernel/bitfield.rs<br>
&gt; +++ b/rust/kernel/bitfield.rs<br>
&gt; @@ -359,7 +359,7 @@ unsafe impl $crate::mem::AsReprMut for $name {}<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 // Definitions requiring knowledge of individual f=
ields: private and public field accessors,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 // and `Debug` implementation.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 (@fields $vis:vis $name:ident $storage:ty {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 $($(#[doc =3D $doc:expr])* $hi:literal:$l=
o:literal $field:ident<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 $($(#[$attr:ident $(=3D $doc:expr)?])* $h=
i:literal:$lo:literal $field:ident<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 $(?=3D&gt; $try_into_t=
ype:ty)?<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 $(=3D&gt; $into_type:t=
y)?<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ;<br>
&gt; @@ -371,7 +371,7 @@ impl $name {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 $(<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 $crate::bitfield!(@private_field_acc=
essors $vis $name $storage : $hi:$lo $field);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 $crate::bitfield!(<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 @public_field_accessors $(#=
[doc =3D $doc])* $vis $name $storage : $hi:$lo $field<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 @public_field_accessors $($=
(#[doc =3D $doc])?)* $vis $name $storage : $hi:$lo $field<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 $(?=3D&gt; $try_into_t=
ype)?<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 $(=3D&gt; $into_type)?=
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 );<br>
&gt; @@ -379,6 +379,9 @@ impl $name {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 $crate::bitfield!(@debug $name { $($=
field;)* });<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 $crate::bitfield!(@lohi_chk $name $storag=
e {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 $($(#[$attr $(=3D $doc)?])*=
 $field;)*<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 });<br>
&gt;=C2=A0 =C2=A0 =C2=A0 };<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 // Private field accessors working with the exact =
`Bounded` type for the field.<br>
&gt; @@ -540,6 +543,35 @@ const fn [&lt;__with_ $field&gt;](<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 );<br>
&gt;=C2=A0 =C2=A0 =C2=A0 };<br>
&gt;=C2=A0 <br>
&gt; +=C2=A0 =C2=A0 (@allow_overlap doc =3D $doc:expr) =3D&gt; { false };<b=
r>
&gt; +=C2=A0 =C2=A0 (@allow_overlap allow_overlap) =3D&gt; { true };<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 (@lohi_chk $name:ident $storage:ty {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 $($(#[$attr:ident $(=3D $doc:expr)?])* $f=
ield:ident;)*<br>
&gt; +=C2=A0 =C2=A0 }) =3D&gt; {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 ::kernel::macros::paste!(<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 const _: () =3D {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 let masks: &amp;[$storage] =
=3D &amp;[<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 $(if false $(=
|| $crate::bitfield!(@allow_overlap $attr $(=3D $doc)?))* {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 0<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 } else {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 $name::[&lt;$field:upper _MASK&gt;]<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }),*<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ];<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 let err_msg: &amp;[&amp;str=
] =3D &amp;[<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 $(concat!(str=
ingify!($field), &quot; overlaps a previous field&quot;)),*<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ];<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 let mut used: $storage =3D =
0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 let mut i =3D 0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 while i &lt; masks.len() {<=
br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ::core::asser=
t!(used &amp; masks[i] =3D=3D 0, &quot;{}&quot;, err_msg[i]);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 used |=3D mas=
ks[i];<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 i +=3D 1;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 };<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 );<br>
&gt; +=C2=A0 =C2=A0 };<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0 =C2=A0 // `Debug` implementation.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 (@debug $name:ident { $($field:ident;)* }) =3D&gt;=
 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 impl ::kernel::fmt::Debug for $name =
{<br>
&gt; @@ -637,6 +669,7 @@ struct TestU64(u64) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct TestU16(u16) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 15:8=C2=A0 =C2=A0 =C2=
=A0 field_15_8;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 7:4=C2=A0 =C2=A0 =C2=
=A0 =C2=A0field_7_4; // Partial overlap with `field_5_4`.<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 #[allow_overlap]<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 5:4=C2=A0 =C2=A0 =C2=
=A0 =C2=A0field_5_4 =3D&gt; Priority;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 3:1=C2=A0 =C2=A0 =C2=
=A0 =C2=A0field_3_1;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0:0=C2=A0 =C2=A0 =C2=
=A0 =C2=A0field_0;<br>
&gt; @@ -645,6 +678,7 @@ struct TestU16(u16) {<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 =C2=A0 bitfield! {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct TestU8(u8) {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 #[allow_overlap]<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 7:0=C2=A0 =C2=A0 =C2=
=A0 =C2=A0field_7_0; // Full byte overlap.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 7:4=C2=A0 =C2=A0 =C2=
=A0 =C2=A0field_7_4;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 3:2=C2=A0 =C2=A0 =C2=
=A0 =C2=A0field_3_2;<br>
&gt; -- <br>
&gt; 2.56.1<br>
</blockquote></div>

--000000000000bdd1750661efb4d9--
