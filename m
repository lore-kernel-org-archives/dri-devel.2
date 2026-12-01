Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918AF606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 13:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=BFLnDFrW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0703510E9C0;
	Tue,  1 Dec 2026 13:59:39 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D469A10E9C0
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 13:59:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796133567; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=AAOFOelcv1N1zdI8INn4qsbThOE8YAnFVMUtecFYyMQ5ajFGBo7ZizTZnrxs49RkciPotah7orIeMZ+TiHC7G4pDgQedgem3Ict/8rBk3J2QhnxOuDpjCrtRZjCmCIr1Qol7D4EEPr8xTowhrc7kjD3x7IMaYZ8cKJHtQtJuNug=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796133567;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=hHFdw9QoZ1FbJUwytOdAyCCLuOaQRFAXZGJ6oetgeMo=; 
 b=lAzaKXNs0dZcMrURdtVmB7CausWR/XYOWRORn7y4YUBRUTsEeSCjC95uxb8CV5NmzJpYj4KrDm8Gx4Z8rVzs7upEz9/3xYN+RrKbGSx2HvzU3jpRX6OSAVJPpo91DudJsF7f9eLQNAOgVWWcKNinB9fCs+e3i6sl9izxToDyqdA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
 dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=BFLnDFrWn1dh6YPzpafeLlXPs7TGwGVj7RM3mdMIkcZ9T+jcUwaEU9D1o5065SQgWZzeq8wkIesBQhQGTrmAHoaEapGr0HVVOlwrOMRB+wA506WZwqEo65HGec2/J1qiVzD6a6Cjy+95Fnna4pPW7rz2Y6sOrcNwb1aAmwyQAfQ=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=hHFdw9QoZ1FbJUwytOdAyCCLuOaQRFAXZGJ6oetgeMo=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796133565035438.41352193134037; 
 Tue, 1 Dec 2026 05:59:25 -0800 (PST)
From: Daniel Almeida <daniel.almeida@collabora.com>
To: Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Benno Lossin <lossin@kernel.org>, Gary Guo <gary@garyguo.net>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Daniel Almeida <daniel.almeida@collabora.com>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261125-b4-tyr-as-casts-v1-0-2b2f53164d86@collabora.com>
References: <20261125-b4-tyr-as-casts-v1-0-2b2f53164d86@collabora.com>
Subject: Re: [PATCH 00/13] drm/tyr: reduce the number of `as` casts
Message-Id: <179613353199.3358781.3979454347710163526.b4-ty@b4>
Date: Tue, 01 Dec 2026 10:58:51 -0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 19:46:51 -0300, Daniel Almeida wrote:
> drm/tyr: reduce the number of `as` casts
> 
> An `as` cast silently drops the bits that do not fit the target type,
> and nothing at the cast shows whether that can happen. Tyr has 86 of
> them, as counted by `clippy::as_conversions`. This series removes 62.
> 
> Patches 1 to 4 change the type a value is kept in, so that it needs no
> cast. Patches 5 to 8 use what the kernel already provides:
> `SizeConstants`, `From`, `FromSafeCast`, `cv!` and the `all_bits()` of
> `impl_flags!`. Patches 10 and 11 move repeated casts into one place.
> 
> [...]

Applied to drm-rust-next, thanks!

[01/13] drm/tyr: convert SeatInfo::slot from u8 to usize
        commit: 2516151e6991240409286ddcce0303ef58989cf8
[02/13] drm/tyr: convert VmAsData::va_bits from u8 to u32
        commit: a81bfbb59fb8e366940745393a9f3ea9e1c1c7c1
[03/13] drm/tyr: convert the lock region exponents from u8 to u32
        commit: 276390084eb3b9a2997146b998e3a88d2d17cba7
[04/13] drm/tyr: convert EntryHeader to `bitfield!`
        commit: 3bcd68a9ae28facac7702a511c94be87d04f713d
[05/13] drm/tyr: use SizeConstants for the u32 and u64 size constants
        commit: e823dafce11aa766e5b2d66747a6499184de6975
[06/13] drm/tyr: replace lossless `as` casts with From and FromSafeCast
        commit: 63be871b54a4f7fb91eedccca9f17b7c0cf877ac
[07/13] drm/tyr: use `cv!` for constant conversions
        commit: 3452878e6c5655353c4ed786bc9b50e46e7e11aa
[08/13] drm/tyr: use VmMapFlags::all_bits() to validate map flags
        commit: 3907aa0c69d4d04ae97bb512ef6756de523a8ebe
[09/13] drm/tyr: justify the casts of enums to their integer value
        commit: c0a5f20ce4e0e92143966bb1f2e27ccba502412e
[10/13] drm/tyr: add split_u64() for the 64-bit register values
        commit: fc056d093c091c707b5df95887d0f0edbd73f398
[11/13] drm/tyr: return usize from get_pgsize()
        commit: 5be8e8a09c72d9d7c2dc74c97b56fe746f805e01
[12/13] drm/tyr: justify the physical address cast in pt_map()
        commit: 9df201bd6c85ab606060cff899591aeaf6bbcdef
[13/13] drm/tyr: deny `clippy::as_conversions`
        commit: 9ef5b2194e283d6cb52e9feca115160fd7acd416

