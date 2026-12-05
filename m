Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4907606A335
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 23:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=kM5sXf+D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EF4010E144;
	Sat,  5 Dec 2026 23:01:55 +0000 (UTC)
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5D1E10E144
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 23:01:48 +0000 (UTC)
Received: from smtp102.mailbox.org (smtp102.mailbox.org
 [IPv6:2001:67c:2050:b231:465::102])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jhkQ06ldPzKqRH;
 Sun, 06 Dec 2026 00:01:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org;
 s=mail20150812; t=1796511705;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=2dC0x1qlEVs7+haND4qOqvHSMWUXBzP/BeLoZaC/IaQ=;
 b=kM5sXf+D3dCRUQEqUNorFahJnfvQZd+qSBltfFElrt9w3b9ss3+nwDRVzInTBH1+vTyQCO
 D7JMpn2Q2bf3o1VnlgafzuVfnN7zKJNGDML7TY26HwmHmqTqRtxa+NU7JdfzUUFQklLPP0
 h+SoT7ckP/nOqdYRH9NlX9ROq8zHJGchLjWKdE1AB2MzxJEBUNERK+Bgl37oGqEyWE9fV8
 GbStuS8kjAXYIhRrMpP0uP7YtBScdl4bjmmYx6bEtI5FSIlraeef/58DlU24Xw3ZnSnAJn
 p1zBQS9eoew7ofY045ee3ojb/Uxd1Ht1jY0R+wKSqJNa/EUTKNuc0LonnHMKIw==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 06 Dec 2026 00:01:38 +0100
Message-Id: <DND68WYGTG91.3CLX14DX1QXDM@mailbox.org>
Cc: <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>
Subject: Re: [PATCH v3 7/9] rust: vfio: add PCI variant driver abstractions
From: "Maurice" <mhi@mailbox.org>
To: "Danilo Krummrich" <dakr@kernel.org>, "Simon Song" <xinmengs@nvidia.com>
X-Mailer: aerc 0.22.0
References: <20261119215046.2892839-1-xinmengs@nvidia.com>
 <20261119215046.2892839-8-xinmengs@nvidia.com>
 <DN4P1UAAVP8G.2TUW0Q8UEQVCG@kernel.org>
In-Reply-To: <DN4P1UAAVP8G.2TUW0Q8UEQVCG@kernel.org>
X-MBO-RS-META: bauqzmjwcbf6iw1mc66qngcezebk9z98
X-MBO-RS-ID: ccb4cfdbd45a0e1a604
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Nov 26, 2026 at 12:51 AM CET, Danilo Krummrich wrote:
> On Thu Nov 19, 2026 at 10:50 PM CET, Simon Song wrote:
>
>> +
>> +/// A VFIO PCI file position, encoding a region index and an offset wit=
hin that region.
>> +pub struct Position<'a> {
>> +    raw: &'a mut i64,
>
> Shouldn't this be just file::Offset?
>
> I don't remember if file::Offset is still an alias of a primitive or a ne=
w type.
>
> I remember I sent a patch to convert it to a new type in the past, but I =
don't
> remember if I ever followed up on it and if it was merged.
>
> If not, I should probably resend, or please also feel free to pick it up =
if you
> want. In any case, this can happen subsequently and doesn't need to be pa=
rt of
> this series.

It was not merged, file::Offset is still an alias of loff_t in linux-next.

Danilo, Simon: if neither of you plans to resend it, I'd be happy to pick u=
p
your "rust: fs: add new type file::Offset" patch from last year [1].

[1] https://lore.kernel.org/rust-for-linux/20251022143158.64475-2-dakr@kern=
el.org/

Best,
Maurice
