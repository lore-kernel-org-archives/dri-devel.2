Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F70606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:58:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcQWDo44
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28FD810EA3B;
	Fri, 11 Dec 2026 18:58:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE1FE10EA3B
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:58:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ABDFB43A22;
 Fri, 11 Dec 2026 18:58:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CA8E1F01562;
 Fri, 11 Dec 2026 18:58:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797015499;
 bh=jpLnSCYSXJRlKze33zYytwXEbkRwtk+tiImhxgOMk4o=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=IcQWDo444OMCgibPAo6b4IYxa21ibj6r7xd27Vdt55TQ7S2qn1bK64EmPqgH36Vzh
 9uCZQnqB/IFChQQmLo+A7F0HTKymfyMSuExUOoA1kS+ivf2DmH5oRXboOwvjEKJMuZ
 qLAB5hgDklUyIoVTEb+PLx2ocCEkCRiShX3C3cZJp0PRTJcLUzHtvQ2HEytnkye67c
 Xaf153h9eQ1FIC6wrWpZuFzpIY5ka7f2FZI0/bEqoP+Gm4tZJ8SEaiNchLiGPeKzGE
 FR38ZCy3EOu92Mw3X3FJJS1HAC1BTd9Gslb9/VukB1OEQMjb0/eachjGrr8dh1bZyn
 qKStDcXNNLzUw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v8 2/3] drm/tyr: add TyrIrq threaded IRQ wrapper
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Laura Nao <laura.nao@collabora.com>
Cc: Daniel Almeida <daniel.almeida@collabora.com>, 
 Alice Ryhl <aliceryhl@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 rust-for-linux@vger.kernel.org, kernel@collabora.com, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
In-Reply-To: <20261211-tyr-irq-v2-v8-2-ceb70490314b@collabora.com>
References: <20261211-tyr-irq-v2-v8-0-ceb70490314b@collabora.com>
 <20261211-tyr-irq-v2-v8-2-ceb70490314b@collabora.com>
Date: Fri, 11 Dec 2026 15:58:04 -0300
Message-Id: <179701548426.529733.18019921942214685111.b4-review@b4>
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 15:18:13 +0100, Laura Nao <laura.nao@collabora.com> wrote:
> diff --git a/drivers/gpu/drm/tyr/irq.rs b/drivers/gpu/drm/tyr/irq.rs
> new file mode 100644
> index 0000000000000..28fbdafd31f1a
> --- /dev/null
> +++ b/drivers/gpu/drm/tyr/irq.rs
> @@ -0,0 +1,240 @@
> [ ... skip 205 lines ... ]
> +        // deregistered. `free_irq()` itself waits for any handler already in
> +        // flight to complete, and having already flagged `Unregistering`, such a
> +        // handler will not re-enable the mask (see `TyrIrq::handle_threaded`).
> +        let handler = self.registration.handler();
> +        let hw_guard = handler.hw.access();
> +        *handler.lock.lock() = IrqState::Unregistering;

This lock needs to still be taken when the statement below runs:

> +        handler.irq.clear_mask(hw_guard.iomem());

But since there is no let binding, it is immediately unlocked instead.

Could you please reintroduce it? i.e.:

let mut state = handler.lock.lock();
*state = IrqState::Unregistering;
handler.irq.clear_mask(hw_guard.iomem());

With that fixed,

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

