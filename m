Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40281606A330
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 13:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Sqaxy0aV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A47AF10E852;
	Sat,  5 Dec 2026 13:36:45 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2269B10E852
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 13:36:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796477797; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=UEakCmUTYkPOhtRzvWOgBT2SIqiQNrNYru+H6pefKEOE++OYzyzQl2ktq5YNZV3kv6a506Yo9D1wOOWowur2Qh/OLlm5XM7j7pPi1gSmfYJgJ9+T38H+jmvo72a37b1QydeqwAHxc3R0bZ2wcIl/ENX5CZKF/fy1vCvbWEb5ovo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796477797;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=/juCD88uYeZjA9uHikXxovG3ss6XvhvG/zgcEJsIoEU=; 
 b=eaeQwgyB1JRYUOF5xzAukdJAuWyyPZk1qLmmA2KcW8SF4Zw6HMSC6uydHhFLyZFLueodZpMOY1M7bIYJPPJoF6HLNRI2IfCuKI4tf4EGMms91iiu/w4ULLt7rBbCKg857nxhT46+3r74rZbSi+xcAcXFyVAZObTFgtgR1Bsejrg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
 dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=Sqaxy0aVDDCB6vlOqb0hpHJ0J4HVTbb8II1VGNoKo6tn7w/zdC+3FndGvIUq6NytyjRfcKTEIka8b8BxbHi3Tu3cseCptnTshQRW7qUgbTpwXOWjaq+goKUPbVB28fCoBf5clf8od7a7/IrgqxufI/OCS8nVrtlwA37ZF51bSvw=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=/juCD88uYeZjA9uHikXxovG3ss6XvhvG/zgcEJsIoEU=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796477794387661.3615025590476;
 Sat, 5 Dec 2026 05:36:34 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 3/5] rust: drm: gem: shmem: Implement
 prime_import_sg_table callback
From: Daniel Almeida <daniel.almeida@collabora.com>
In-Reply-To: <20261205133515.GA551683@robin.jannau.net>
Date: Sat, 5 Dec 2026 10:36:12 -0300
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>, Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nova-gpu@lists.linux.dev, stable+noautosel@kernel.org,
 Deborah Brouwer <deborah.brouwer@collabora.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <793B21E1-F015-4E61-99DF-EA1005F7B5E6@collabora.com>
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-3-8ca393e83e20@jannau.net>
 <0FBD4F41-517B-4108-AC90-9D89F960AA5F@collabora.com>
 <20261205133515.GA551683@robin.jannau.net>
To: Janne Grunau <j@jannau.net>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-ZohoMailClient: External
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>=20
>>>    /// The type used to manage memory for this driver.
>>> -    type Object: AllocImpl;
>>> +    type Object: AllocImpl<Driver =3D Self>;
>>=20
>> I think this should be its own, preceding patch, IMHO.
>>=20
>> This change is needed regardless. The problem only became apparent =
now with
>> imported buffers, but it is otherwise a pre-existing issue.
>=20
> I don't disagree but I forgot to split this off before I sent v4 out.
> I don't think it justifies a respin. We're very close to -rc6 and I'd
> like to see this in the pull request for v7.5.
>=20
> Janne

No concerns from my side

Cheers,
=E2=80=94 Daniel=
