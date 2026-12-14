Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2772606B884
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gGb0U7Ts
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42F4D10EAE2;
	Mon, 14 Dec 2026 14:47:48 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A1CC10F6DD
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:47:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EC367621CF;
 Mon, 14 Dec 2026 14:47:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 051AA1F01566;
 Mon, 14 Dec 2026 14:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797259660;
 bh=6u5FKOOWx5tYNzvWXYJNg6ikAmD8cTA2jb4nhQpzTs4=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=gGb0U7TsAS4ApecTCXi9A4R/ijm6tzCiPekbevhfSHzVmvTuzK2CbDluO4aYjMGrz
 0C6d7sASAGOTel7unSXouNtF3FM4aApi0hCDS9ULm0E41Tt2z23eZ83+AIs+jNImKJ
 6dPCNlVaBSwDoKPHHBbzjq0WoGo2/Io1P8iNeiEi+8jvTG/YvSwzKqbW7YNbFPd/OP
 VliM4GRz0SWnM4qZVNnJZMnB1+zmgPkgRid3wt6cIuBL27lmOA0eoUCbQwY+Y7Spln
 MOw5ATZbWStoulE1Pj66WlKEvNAc+XAkaxrqpBVz8enQbKzMHZZknuVPfy/eUJfeG2
 A0XrRS7qdjiuQ==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo
 <gary@garyguo.net>, =?utf-8?Q?Bj=C3=B6rn?= Roy Baron
 <bjorn3_gh@protonmail.com>, Benno
 Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, Trevor
 Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, Daniel
 Almeida <daniel.almeida@collabora.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>, Onur =?utf-8?Q?=C3=96zkan?=
 <work@onurozkan.dev>,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v5 0/2] rust: impl_flags: add convenience functions
In-Reply-To: <CANiq72nY67-QtPn-L9d=BLaVYvg+dS6fyV0btCjiad3LznukzQ@mail.gmail.com>
References: <20261211-impl-flags-additions-v5-0-a03683a98cd1@kernel.org>
 <CANiq72nY67-QtPn-L9d=BLaVYvg+dS6fyV0btCjiad3LznukzQ@mail.gmail.com>
Date: Mon, 14 Dec 2026 15:47:25 +0100
Message-ID: <87v74vor5u.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Miguel Ojeda <miguel.ojeda.sandonis@gmail.com> writes:

> On Fri, Dec 11, 2026 at 1:09=E2=80=AFPM Andreas Hindborg <a.hindborg@kern=
el.org> wrote:
>>
>> Add a few convenience functions that make it easier to work with the
>> `impl_flags` module and C APIs.
>>
>> These conversion functions are useful when assigning flags to C structs =
in
>> Rust abstractions:
>>
>>   let mut lim: bindings::queue_limits =3D pin_init::zeroed();
>>
>>   if self.rotational {
>>       lim.features =3D Feature::Rotational.into();
>>   }
>>
>>   if self.write_cache {
>>       lim.features |=3D Feature::WriteCache;
>>   }
>>
>> Or when providing flags from C to Rust:
>>
>>   impl<T: Operations> RequestInner<T> {
>>       pub fn flags(&self) -> Flags {
>>           // SAFETY: By C API contract and type invariant, `cmd_flags` i=
s valid for read.
>>           let flags =3D unsafe { (*self.0.get()).cmd_flags & !((1 << bin=
dings::REQ_OP_BITS) - 1) };
>>           Flags::try_from(flags).expect("Request should have valid flags=
")
>>       }
>>   }
>>
>> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
>
> Applied to `rust-next` -- thanks everyone!
>
>     [ Used `?` instead of `unwrap()` in the example. - Miguel ]
>
> By the way, while reviewing this, an LLM pointed out that `all_bits()`
> (and thus other methods too) didn't behave as one may expect with
> `cfg`s in variants. My first impression would be to expect the macro
> to behave as if the line was manually removed from the `enum`.

That is unfortunate. Did the robot give you a solution suggestion? I'm
not sure parsing the `cfg` attributes is viable.

Best regards,
Andreas Hindborg



