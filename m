Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C6D606A333
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvXQppuH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6290C10FDBC;
	Tue,  8 Dec 2026 19:57:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3834F10FDCB
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 19:57:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 055B3409F9;
 Tue,  8 Dec 2026 19:57:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D46D1F0092B;
 Tue,  8 Dec 2026 19:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796759835;
 bh=CcKUl4FPako/ay9231lBx3k80cBHeAmUokiGO8WXoag=;
 h=Date:From:Subject:Cc:To:References:In-Reply-To;
 b=YvXQppuHM21EBipDBoPrdHs13wB1nbpy5us8BkrwL40zWZFr9akBv+skEyeaxqwCA
 FnEbAsd/IhpRRSwrQCH/DMKgSNCvJsiiTHDp+bMe6d+ovYoOePU6hcvcWcDhZFcG9A
 4ukyqvViTu9kFlaJ1a4n33PqeXZoZ3CtI7NUbs9RvLMBo1Cwtv8ZrPKqk4VE2jmBfo
 UByOx4o0EIYEZ6qs9Kh3Yg9xLL0XientgG3cRQLBK0yVUjqhXMzIBfeigdV/EOYS/J
 l7+7Db4jRF+fgkGRX/oFdVJVMMI0y+pHGKsVTyoXfMbgGHsNxmP1Z0rhNT4PxCXYEl
 D+rsVWNLAScEg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 20:57:09 +0100
Message-Id: <DNFM7AMFETGP.1MGCJG38BFAA3@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v2] rust: bitfield: implement compile-time bitfield!
 overlap check
Cc: "Alexandre Courbot" <acourbot@nvidia.com>, "Boming Kong"
 <michaelkongboming@gmail.com>, "Yury Norov" <ynorov@nvidia.com>,
 <rust-for-linux@vger.kernel.org>, <ojeda@kernel.org>, <gary@garyguo.net>,
 "Alice Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "Yury Norov" <yury.norov@gmail.com>,
 "Boqun Feng" <boqun@kernel.org>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir Duberstein"
 <tamird@kernel.org>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Jakub Kicinski"
 <kuba@kernel.org>, "Alex Deucher" <alexander.deucher@amd.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Jens Axboe" <axboe@kernel.dk>,
 <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>
To: "Miguel Ojeda" <miguel.ojeda.sandonis@gmail.com>
References: <20261204034830.117532-1-michaelkongboming@gmail.com>
 <axQVXbwbR-U8aMIp@yury>
 <CAPmuOwBgk9Nkvxw=oHfr9zXwzS3NWSNvSM6_5G-Q9Ji6w6D2uQ@mail.gmail.com>
 <DNFF0QTH8LDF.19U1486HZMO7R@nvidia.com>
 <CANiq72nu9aMzB887LM+vvnVhmtXCUn8NYA2n=TMdTD8_kji=zg@mail.gmail.com>
In-Reply-To: <CANiq72nu9aMzB887LM+vvnVhmtXCUn8NYA2n=TMdTD8_kji=zg@mail.gmail.com>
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 8, 2026 at 4:20 PM CET, Miguel Ojeda wrote:
> On Tue, Dec 8, 2026 at 3:19=E2=80=AFPM Alexandre Courbot <acourbot@nvidia=
.com> wrote:
>>
>> In practice, we currently have 2 structs with embeddings out of 234
>> bitfields/registers in the code, and zero pure overlaps.
>
> Agreed, if those are the numbers, then both should be tagged.

+1, it is good to catch those subtleties and be explicit about it when it i=
s
intentional.

If it actually turns out to be a burden, we can always drop it.

Thanks,
Danilo
