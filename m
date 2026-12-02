Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67974606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 19:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIhEPkFG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8A4C10E43A;
	Wed,  2 Dec 2026 19:20:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 588E710E43A
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 19:20:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E5DB5456F9;
 Wed,  2 Dec 2026 19:20:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D81261F00893;
 Wed,  2 Dec 2026 19:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796239236;
 bh=fnzPREwRNBLhvQFsjyliBY1NA1xtnpuhUDUPSqm0LCU=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=cIhEPkFGgLgGzhkGpKDRtvpbIAImoFQ0c96F2+j635tutbuFujFcDahH4xX5jD90t
 IFjFYXhmX+jS0XVJOwnLgQWYx28zBUjcsjxQV66l2RleY/YznDkdPlXeSkWSHpC4ct
 KhE97xdlkdqjhDR8IXhAaHaAnae3MMF9ovhWK12kYRxfS8zYR4UB9W5zRzyn5QUVEw
 +OP15nRi73hRraVkiHKiAA/UJbJdK2JMVoo//loN/aw9rK5RUr+F9qNaQ9yQvF/qoH
 knbk/825sxBvphDxwRVA9BtjLmsYzxPSETA4qyoFdmb9qQnKBl6WIbSw4vavblrqH/
 VNuRfNf4WGq0A==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 20:20:26 +0100
Message-Id: <DNAHNWO9L664.W4Y7XWZAVPOS@kernel.org>
Subject: Re: [PATCH v4 1/5] rust: vfio: add common VFIO device handling
Cc: "Simon Song" <xinmengs@nvidia.com>, <acourbot@nvidia.com>,
 <kvm@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <linux-pci@vger.kernel.org>, "Zhi Wang"
 <zhiw@nvidia.com>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>, "Liam R. Howlett"
 <liam@infradead.org>, <linux-mm@kvack.org>, "Lorenzo Stoakes"
 <ljs@kernel.org>
To: "Gary Guo" <gary@garyguo.net>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261127224928.1511382-1-xinmengs@nvidia.com>
 <20261127224928.1511382-2-xinmengs@nvidia.com>
 <DNADDE14I0HB.3TQR1MAEOW81T@garyguo.net>
In-Reply-To: <DNADDE14I0HB.3TQR1MAEOW81T@garyguo.net>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 2, 2026 at 4:58 PM CET, Gary Guo wrote:
>> +/// The context in which a VFIO device reference is valid.
>> +///
>> +/// Callback views can only be borrowed from the corresponding VFIO tra=
mpoline.
>> +/// They cannot be refcounted or shared across threads.
>> +pub trait DeviceContext: private::Sealed {}
>> +
>> +/// A callback context in which VFIO keeps the device open.
>> +///
>> +/// Registration data and open data are available throughout such a cal=
lback.
>> +pub trait IoContext: DeviceContext {}
>> +
>> +/// An ordinary device reference, without callback-specific operations.
>> +pub struct Normal;
>> +
>> +/// The device is undergoing its exclusive first-open callback.
>> +pub struct Open;
>> +
>> +/// The device is borrowed for a VFIO ioctl callback on the current thr=
ead.
>> +pub struct Ioctl;
>> +
>> +/// The device is borrowed for a VFIO read callback on the current thre=
ad.
>> +pub struct Read;
>> +
>> +/// The device is borrowed for a VFIO write callback on the current thr=
ead.
>> +pub struct Write;
>> +
>> +/// The device is borrowed for a VFIO mmap callback on the current thre=
ad.
>> +pub struct Mmap;
>> +
>> +/// The device is borrowed for a VFIO region-info callback on the curre=
nt thread.
>> +pub struct GetRegionInfo;
>
> That's a lot of type states. It looks like all of these are only used to =
ensure
> only corresponding vfio_pci_core callbacks can be delegated to. Are these=
 really
> needed for soundness? I can understand that the `Open` one might be neede=
d, but
> the rest might be mergeable?

I think Read / Write and Ioctl / GetRegionInfo are technically mergeable wi=
thout
introducing soundness holes.

However, core_write() makes no sense as delegation from read() and vice ver=
sa.
It also makes no sense to call core_ioctl() from get_region_info(), so I'd =
keep
them separate.
