Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C88606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 23:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=VvZWFAN/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1485110E151;
	Mon, 30 Nov 2026 23:24:10 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5854D10E151
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 23:24:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796081038; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=WM+MGjmFj8SfnOzBqd1s54F1Ospok7VO0FqUQclGBCBkcnI2UlWZPhsxFT0no52Y27QKg2t54jyaq34otZB3CCt8atNdrA92q5yGaAsWeDyjwgWsFvDAdvs+pt1sLj2zZuiNfH3nY578uwIhbwFspilrFQMOo8dLK5XWNivtKus=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796081038;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=UaV/w1/xxHkz1q2Hyvs55pjBqR3TkUpYcSbik5HQabc=; 
 b=YFl8+SH0rUruU5EQnTOo+bPmZOtnR/hUeMfzXE02RFpzyztogOyrX7KOOJUtlqp8lhioUq3HlK6YHSP7zSuVQBcRFomacr0MDUzqf2V6ChNKPbg3oIvbWI8iLZRmjtelzWpauZTVgn2fRE3UD45kbDt0W/WVCV10f6Hv2NQthwY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
 dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=VvZWFAN/awvUazaK7nl5AmBuhmgV/T+0zI96wnTgECYHxhlUii0405oHNGnSalu6SnyDwilKqIsGE+DGIQAhv0t8nAYtOxQ+7WnL8CpQzZHpoAkFt4/8asF5YHhvBWgyv+SqIgpI4OQ5xrZmoKQMDo+7b0+eA2kPOAL7SaZta0M=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=UaV/w1/xxHkz1q2Hyvs55pjBqR3TkUpYcSbik5HQabc=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796081036515937.069073806157;
 Mon, 30 Nov 2026 15:23:56 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 0/4] drm/tyr: use pin-init self-referential support
From: Daniel Almeida <daniel.almeida@collabora.com>
In-Reply-To: <DN8XEIW6QENV.2NPH2JKJNS4KY@kernel.org>
Date: Mon, 30 Nov 2026 20:23:31 -0300
Cc: aliceryhl@google.com, airlied@gmail.com, simona@ffwll.ch,
 lossin@kernel.org, gary@garyguo.net, ojeda@kernel.org, boqun@kernel.org,
 bjorn3_gh@protonmail.com, a.hindborg@kernel.org, tmgross@umich.edu,
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <05936DC8-AEA1-4DF5-ACF3-82CA0E7785C2@collabora.com>
References: <20261118233727.3147222-1-dakr@kernel.org>
 <084F476A-BD3F-4FAA-B47C-E875B542AA1B@collabora.com>
 <DN2ZFO94BZMF.2XTCCKEUDLZSB@kernel.org>
 <BF029262-22D0-41EB-884B-8C64C6BAEBB8@collabora.com>
 <DN8XEIW6QENV.2NPH2JKJNS4KY@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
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
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Danilo,

> On 30 Nov 2026, at 20:15, Danilo Krummrich <dakr@kernel.org> wrote:
>=20
> On Wed Nov 25, 2026 at 12:03 AM CET, Daniel Almeida wrote:
>> You're saying this is possible under the code you're proposing? =
Because at
>> first glance this looks like a shortening of 'iomem to 'a (from
>> DriverFile<'a>), which I assume the compiler would reject due to =
invariance?
>=20
> Yes. A user VM can borrow &'a Mmu<'iomem>. The lifetime 'a bounds the =
borrow,
> while the invariant 'iomem stays unchanged. That's why Vm has separate =
borrow
> and resource lifetime parameters. The invariant parameter can e.g. be =
hidden
> existentially in the file-private data (or an abstraction for a =
collection of
> data associated with handles created by ioctls), as it is in Firmware.


Ok, no complaints from my side :)

Thanks a lot for the patches! I=E2=80=99ll have a look this week

=E2=80=94 Daniel=
