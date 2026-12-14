Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDE1606A329
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONCvdEMW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2221910E853;
	Mon, 14 Dec 2026 14:18:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F53D10E853
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:18:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C0291419EC;
 Mon, 14 Dec 2026 14:18:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81A491F00936;
 Mon, 14 Dec 2026 14:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797257894;
 bh=LCU7+JqkE+2D6aUWqbeejASZaJx+qkwzC/G5Bb4lnpc=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=ONCvdEMW/vrjrgnoosUKmcYXEDHbuON1ZIv5FvAzmtikVq9/JoZ51HZkhPnBvVxLv
 0OTexB3aHk4CDBeo36qSd0g2lBJ4Aad2xh2BjZ5KzNjPqwaHTNNkWoZHzP0xhuHjNQ
 UeJxRiShH+mBqQXAomO1Jqa5YAN6D9LJcLh0NIHYASlqW5RUd6eRGdSKAvd7hPl5CH
 lGB6fyarooS6GaY9P3D4+q6O5LvtUAuZkfmXlzdM1yPg6eKA7ULl5TDU1ZGQ5P+CRu
 pNbkH4d9DfbEQUbkvykAx2qY8bKHWPqqRjq9LWlE0jA/F3Q4/KdfuJefkVEaXpL2fF
 FyUtWUqNVShJg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 15:18:08 +0100
Message-Id: <DNKIQZXU3CJH.13QA6G63FM6K4@kernel.org>
Subject: Re: [PATCH v8 2/3] drm/tyr: add TyrIrq threaded IRQ wrapper
Cc: "Laura Nao" <laura.nao@collabora.com>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Alice Ryhl" <aliceryhl@google.com>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Miguel
 Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary Guo"
 <gary@garyguo.net>, =?utf-8?q?Bj=C3=B6rn_Roy_Baron?=
 <bjorn3_gh@protonmail.com>, "Benno Lossin" <lossin@kernel.org>, "Andreas
 Hindborg" <a.hindborg@kernel.org>, "Trevor Gross" <tmgross@umich.edu>,
 "Tamir Duberstein" <tamird@kernel.org>, "Alexandre Courbot"
 <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 <linux-kernel@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <rust-for-linux@vger.kernel.org>, <kernel@collabora.com>, "Deborah Brouwer"
 <deborah.brouwer@collabora.com>
To: "Daniel Almeida" <daniel.almeida@kernel.org>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261211-tyr-irq-v2-v8-0-ceb70490314b@collabora.com>
 <20261211-tyr-irq-v2-v8-2-ceb70490314b@collabora.com>
 <179701548426.529733.18019921942214685111.b4-review@b4>
In-Reply-To: <179701548426.529733.18019921942214685111.b4-review@b4>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 11, 2026 at 7:58 PM CET, Daniel Almeida wrote:
> On Fri, 11 Dec 2026 15:18:13 +0100, Laura Nao <laura.nao@collabora.com> w=
rote:
>> diff --git a/drivers/gpu/drm/tyr/irq.rs b/drivers/gpu/drm/tyr/irq.rs
>> new file mode 100644
>> index 0000000000000..28fbdafd31f1a
>> --- /dev/null
>> +++ b/drivers/gpu/drm/tyr/irq.rs
>> @@ -0,0 +1,240 @@
>> [ ... skip 205 lines ... ]
>> +        // deregistered. `free_irq()` itself waits for any handler alre=
ady in
>> +        // flight to complete, and having already flagged `Unregisterin=
g`, such a
>> +        // handler will not re-enable the mask (see `TyrIrq::handle_thr=
eaded`).
>> +        let handler =3D self.registration.handler();
>> +        let hw_guard =3D handler.hw.access();
>> +        *handler.lock.lock() =3D IrqState::Unregistering;
>
> This lock needs to still be taken when the statement below runs:
>
>> +        handler.irq.clear_mask(hw_guard.iomem());
>
> But since there is no let binding, it is immediately unlocked instead.
>
> Could you please reintroduce it? i.e.:
>
> let mut state =3D handler.lock.lock();
> *state =3D IrqState::Unregistering;
> handler.irq.clear_mask(hw_guard.iomem());

That seems very error prone (as this patch kind of proves). Your synchroniz=
ation
primitive should ideally own the data it synchronizes against, alternativel=
y you
may also use LockedBy.

Isn't this possible in this case? If not, what's the issue?
