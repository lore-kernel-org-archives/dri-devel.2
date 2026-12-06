Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FAD9606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SaM74Ea3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8F00D10FC2D;
	Tue,  8 Dec 2026 15:44:18 +0000 (UTC)
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com
 [209.85.167.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BFF010E082
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 04:42:47 +0000 (UTC)
Received: by mail-oi1-f176.google.com with SMTP id
 5614622812f47-4d198f1a591so2550961b6e.2
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 20:42:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796532166; cv=none;
 d=google.com; s=arc-20260327;
 b=Bt+gRbIqPp/FrzR9xylVSmTBumavk0IdiJdMBZN+k03i1ZCorL3VlJl+/8UggwKEmS
 hre9Iw2ZtXahXNukkOnq3scGcwCTVHogIQ6jFgOTQGDhX2pJa55Ke5r0wgKv5zyOsUT4
 5yFlnv9Z6frZ8mqTgWlDJ8ETHiVZrJ12q0nchEaZIwslwwxT0HgkzIZ4mLzsZY0NQ1pW
 eSrhyG0MFBMoATPzA3HOCNOiHlRNE02sxn9cnYsJv52f/rIJJtJODrOkAoQc3osgLLe3
 AJX8+hNDzYWfVPf8H+TpEXy6q0rMJz7uoMhz7MZoGCruyoJQ0bf/gAzgEpnaYMl7iY+J
 EYBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=+f/1ykLLaUtVeK+ArcAtOcz+BDCFi2A5nWRPplAn7Rg=;
 fh=YzrLpWozguhcd1tQgssyu8y0ryP4TwmvGjbw9hxlDdU=;
 b=TzAbIDGrYWY0OGKQXkfWPaF4W3nx1CrBA7m7b4F57M5cw23gDHxuRRi9I4mBJLwC7F
 2xBDhW/PNtaYBMOpNlemk/ibmDjBxEf3uWxBqrZroM7J0h85MPnWGpB4aOGCmoq8Z04k
 BIiQ8ouEq00MLg5GMReSqmdrHucNBgtHKCxTUuueMiZCDaQR4xC+7xHgrcvoMwOs06r/
 HJHw1LIDmkLm0V0dttPc2YOO0mkZHGdvGm68xHSdKRhkenrMjievWTlSHVnuETZkN2L9
 wdo3JY0pzxiWEL/STRadsvSr2Y1qEe7SoTcAVv8BRvT775byvrT6vKIqqOHKDRU11Pmf
 xI6A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796532166; x=1797136966; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+f/1ykLLaUtVeK+ArcAtOcz+BDCFi2A5nWRPplAn7Rg=;
 b=SaM74Ea3JTAMYRKKbdg55cqKt8szeIW7C8PzwE3K40EritkyYlLIrVtuUEcl1LhfMB
 FKHcAdGheUbr0lgornsTRe5jnqb+JkyoNQFXhkbDg0HuYGJYw3pQYplmHc/eL9DPPFXQ
 HsrMkOh4CMWirdfeth/KATredpfc0vmeNzczQTJ+nWy5FMTDnrvWLXvU6kWoaihOmB81
 pn/LZmS2MfP0OU7BhljVKc2seu21UsWPO/ivZlSU4gSPNAwx1PqMDxuMcmEO0hynS80w
 k9KBsypEUWjSVmjFKIIYuZM950fODXHmCIJltMAvwi9JejBTSXP2AltBFfdZC6xcphNc
 GBVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796532166; x=1797136966;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+f/1ykLLaUtVeK+ArcAtOcz+BDCFi2A5nWRPplAn7Rg=;
 b=OCSPP48mltRyhdaAUj+WbljtrYiH5Pc3xlBOsKOed7ouJfggrHSP3qG469B2SCwF8J
 0pORu3RYuNlEvNpyXcNLzFpmQ21mN5EeRn7yAFVj5QJ3CNBu9n5VExuSRS2tfTUWWen6
 0E5qN7kK3Txr4YQC+0IgnhCq+IYKTAPFFVngdfYV5fNo7RdITC7PR2pbnc4aLcW6f8n/
 qKzLoy3+hZXl6xOvoc07Sup5qtDGPhAISBxfJ+doaMoXfwvj3Ibq9+TLsPsamMuUVu+J
 GDiEoZflxQziKKzGDd3vd32sFdZezrCgn0S2ZSBMsPZxJhNjxTgktha+2+dhIUfqQFmT
 IeQw==
X-Forwarded-Encrypted: i=1;
 AL+hErFJGkW7Y4OLHuoEENAD5L2uyieGu1qnDmDrLZOHmpgKlLHXJMZQFRXliG27YNu8Yv2OYc0MBurWBTM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+WMRITHDbgN+HKcNwIk5mOIylb1Iqbrt20Po+c1B9Ebjd0oJNG
 kRKqykBvbK67cYtPEyYiO38dM9j08ikjnyK2/MgYmJZUs+qFtUH8ePShG5iSIpFiZ9aBURQBJz1
 UzRfeKNkSeIVJIRbZQTuGU2ECJv1j1pk=
X-Gm-Gg: AZFdTZc8SeQ+SzjAAXy7m6ujlu0+kMCcqXNfqw/60rzwm4OBZodAFx8YqPckELPBAZt
 4QKxVRWUJuRsNqZQOp99Vxi5ax98VNYmbyu64KrGVzEFJMy9gMmL1NrrLAXPiiZQdberR9YUXcs
 dtfjRLkb6w4eZ+nTf/RiCjzU8NFT3EUXIYHgVaV1eBwJVkJuE7Go3AThQYxBp0jg54NuPWp8dxV
 tLTr9jr4haZGqtSmrFd5PD/eABVAtdmwYSweWEJAZURH6YNEwjuWu5ZGLRrjs23tPdkjtUdt+zU
 OYZQgfnjcgTZr8hqHF+pp+mkYn2woD1IHuoT15AFh2e3JnvMBL/mUjtZL4iEibrQtKgWN/XYbZL
 g2JFHvUjaNOynnbUDkf8ab3Gin3RLL3jXYAqYLCEZ2hR5cIyWtVZPnyErS7a6joHU3/yhvNi4tq
 cDKEVPVOWwJm3/vq0=
X-Received: by 2002:a05:6808:4fe1:b0:572:48fd:bdb7 with SMTP id
 5614622812f47-57f203ec67amr7637519b6e.2.1796532166475; Sat, 05 Dec 2026
 20:42:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204034830.117532-1-michaelkongboming@gmail.com>
 <axQVXbwbR-U8aMIp@yury>
In-Reply-To: <axQVXbwbR-U8aMIp@yury>
From: Boming Kong <michaelkongboming@gmail.com>
Date: Sat, 5 Dec 2026 23:42:35 -0500
X-Gm-Features: Aa3M54ph6JcGOc6F5NnHvyb_jAbpg60k_peUokzkJdGQhjIdrE0PW3whyhuURl8
Message-ID: <CAPmuOwBgk9Nkvxw=oHfr9zXwzS3NWSNvSM6_5G-Q9Ji6w6D2uQ@mail.gmail.com>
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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

(Resend due to html message)
> Unfortunately you ignored my comment in v1. Repeating it here.
>
> This is not overlap, this is embedding, and it should not require any
> annotation. If it's overlapping like
>
>           53:8    table_frame_sys =3D> Pfn;
>           32:0    table_frame_vid =3D> Pfn;
>
> then yes, it may need stricter rules.

Sorry for not addressing your comment from the v1 thread. I agree that
it is more reasonable to exempt embedding from the check, and will do
so in v3.

Regarding the choice between #[overlapping] and the #[overlaps: foo,
bar, baz] syntax you suggested in v1 thread, I'd prefer to keep the
simpler `#[overlapping]` for now. There's no place in the current
kernel tree that has real overlapping fields(the one in
mm/pagetable/ver2.rs is embedding), so I would keep the syntax simple
and extend it when a real need for it appears in future.

I will also add documentation in v3 documenting the difference between
embedding and overlapping.

Alexandre, Gary: please let me know if you disagree with exempting
embedding, otherwise I'll send v3 in a few days.

Regards,
Boming Kong

On Sat, Dec 5, 2026 at 12:59=E2=80=AFPM Yury Norov <ynorov@nvidia.com> wrot=
e:
>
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
> > Previous discussion: https://lore.kernel.org/rust-for-linux/20261130081=
359.158313-1-michaelkongboming@gmail.com/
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
> > diff --git a/drivers/gpu/nova-core/mm/pagetable/ver2.rs b/drivers/gpu/n=
ova-core/mm/pagetable/ver2.rs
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
> >      // Definitions requiring knowledge of individual fields: private a=
nd public field accessors,
> >      // and `Debug` implementation.
> >      (@fields $vis:vis $name:ident $storage:ty {
> > -        $($(#[doc =3D $doc:expr])* $hi:literal:$lo:literal $field:iden=
t
> > +        $($(#[$attr:ident $(=3D $doc:expr)?])* $hi:literal:$lo:literal=
 $field:ident
> >              $(?=3D> $try_into_type:ty)?
> >              $(=3D> $into_type:ty)?
> >          ;
> > @@ -371,7 +371,7 @@ impl $name {
> >          $(
> >          $crate::bitfield!(@private_field_accessors $vis $name $storage=
 : $hi:$lo $field);
> >          $crate::bitfield!(
> > -            @public_field_accessors $(#[doc =3D $doc])* $vis $name $st=
orage : $hi:$lo $field
> > +            @public_field_accessors $($(#[doc =3D $doc])?)* $vis $name=
 $storage : $hi:$lo $field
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
> >      // Private field accessors working with the exact `Bounded` type f=
or the field.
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
> > +                $(if false $(|| $crate::bitfield!(@allow_overlap $attr=
 $(=3D $doc)?))* {
> > +                    0
> > +                } else {
> > +                    $name::[<$field:upper _MASK>]
> > +                }),*
> > +            ];
> > +            let err_msg: &[&str] =3D &[
> > +                $(concat!(stringify!($field), " overlaps a previous fi=
eld")),*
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
