Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C7B606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaUzx4Ii
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5BA0710E597;
	Sat, 12 Dec 2026 15:03:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 69FB910E597
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:03:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 258DE454EC;
 Sat, 12 Dec 2026 15:03:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68051F01562;
 Sat, 12 Dec 2026 15:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797087813;
 bh=jFx/koM9Ze5IBYJrBuzAc3sg2R060XJn50m5/c80do0=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=YaUzx4IiSONpNwJen/bzdUaCXcOqcg2qR+RqKUUOc1buzeLVOUjRA0zHDp8q6lbMw
 QcM1B/kU7aRpjlV+DaZ+KBD4JFYJTbccTM08zOERWFmqKaR5OjaMTNShmxIResFfIr
 rRr4JBDz5Lq+Fbp+yXBNkUZvFpBG4xv4eDvzY1uWzLD8oBjkXNFgJa9/li1zJa1Y4e
 6i4S+C7rxrR+SN4z+iM4lBBfp/mWpxMbS/sSeRk4lH4OFBbahaPubskyixyHU7ekiQ
 aZOuHIV87raydLpnGnGXI3cgw7U5ClWKcmvbDH5nA8ipwArsnFX2aHV4jnTEEMbj7A
 YsLKzttLK3vmA==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
 by mailfauth.ams.internal (Postfix) with ESMTP id 37AAF198003A;
 Sat, 12 Dec 2026 10:03:30 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
 by ams-compute-01.internal (MEProxy); Sat, 12 Dec 2026 10:03:30 -0500
X-ME-Sender: <xms:QWIda3lLlUrBxwodjP6jQjRLA8E3ijuf-Xqbj3fwKjKY-MO1H_YLtQ>
 <xme:QWIdawY4nxgNrTXZnCS9mIvgBltOmJ1gpW_Ojxy7j7JwhB5taMqCYTcf-r2Z3iuEd
 hlRniSMazWOe4cE-3fspgczYBmN1D1fi3HhyNjT-qbLAmb4tg8TXSHD>
X-ME-Received: <xmr:QWIda3PG-XVeF-ig1gX4n488kFb1WfKpT7NyQvzfJJzDoIYfBuAdhLTximUfa-tXTrSC>
X-ME-Proxy-Cause: dmFkZTGi307j0hxaaLOBAQNP60MdPCE8T8WIO3YmJuDgfEWMtNbABF1F480h+Lm2jJKVu3
 HuMu8jKHfPdHAAWxXvSt406kOfxxWiULgLDBXSDhVyZANo4wuWKBFKmzk2KZbRSeOXZUUu
 dR9hoSNDlLq+gwI6wWL96acEYTkOZfvxdC8XDh7OLQTBh7NFlr2DrHCUHB5/UqrBGj8xV+
 /snorZZ66yZhSBC8vBar2xRRwLPHxrgIDQKtgXRh+Qk8A9gnrMvkMwgTw3KBaHVwSnDM55
 1lBm3d201LTbEQlH9NJIxf5jC6bVQMyKvxPjLwWBXoAR7h42bvMjFdaPPSTryoop0GDrS6
 lrjdChfG/gjE1nVquMSojXtdD3n8OpFhqJOqcUb/zdTlWvWYI1qtTe45/U+QSMLt13yO8u
 Qu+Eu3tbZInHPckANBt3ZL1wyBGvuUj+zvtjpItrys88820EkO6ss+AfnkJX3SMtJ1mTLO
 DLS+DoXZdGPG5NgycenXoeK8L6i+SRTYy9ZVlgLFZ5Nd7YyFimSos8TId4bwfNNVvqcJMf
 vWiOWeTZd+2l8G+lh3CioLOktFvtPu8Rj6FP5xCf2cWd611cR5PbaMuIs7WB60w+bkKWTm
 NMgxpxhBHH5OaLMkipjomLpzv6zPzYuiGR/KVo4oOCflOuOKnGgol5xHuOAQ
X-ME-Proxy: <xmx:QmIdawcPLy9hJ6apDEkTUqurLemuvnso4eYqmT1asBDhw3T8JU4JnA>
 <xmx:QmIda9HL-cAXGPE5DFF30ZmvCzcbI0oYEYY2nrbpXQ_qBsJWIJA4rw>
 <xmx:QmIda7vZi4u3Vo277ic8NppMGcEvInTIbBLwtCYolKRG_LPSxRssvA>
 <xmx:QmIda3r0jMKR28GK4LmdTjiA1Gy5heClCiBYZ4BLuMWgSITMYOHQpQ>
 <xmx:QmIdaykyWuJCOy4fn7BjnjQC-hG2EYIg5K8hpOnWDAoKsWapIIl7BSYo>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 12 Dec 2026 10:03:26 -0500 (EST)
Message-ID: <7b006d3b-29eb-4bf3-8bd5-f86fae07a79f@kernel.org>
Date: Sat, 12 Dec 2026 16:03:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 1/2] drm/tyr: add GPU reset infrastructure
To: =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
 dri-devel@lists.freedesktop.org, aliceryhl@google.com,
 daniel.almeida@collabora.com, airlied@gmail.com, simona@ffwll.ch,
 ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net,
 bjorn3_gh@protonmail.com, lossin@kernel.org, a.hindborg@kernel.org,
 tmgross@umich.edu, boris.brezillon@collabora.com
References: <cover.1797054767.git.work@onurozkan.dev>
 <10208302f3dc352f4132bcf040d1c0d7c637412d.1797054767.git.work@onurozkan.dev>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <10208302f3dc352f4132bcf040d1c0d7c637412d.1797054767.git.work@onurozkan.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 7:33 AM, Onur Özkan wrote:
>  pub(crate) type IoMem<'a> = kernel::io::mem::IoMem<'a, SZ_2M>;
> @@ -70,6 +65,12 @@ pub(crate) struct TyrDrmRegistrationData<'drm> {
>      /// Parent platform device.
>      pub(crate) pdev: &'drm platform::Device<Bound>,
>  
> +    // `ResetHandle::drop()` drains queued/running works and this must happen
> +    // before clocks/regulators are dropped. So keep this field before them to
> +    // ensure the correct drop order.
> +    #[pin]
> +    pub(crate) reset: reset::ResetHandle<'drm>,
> +
>      /// Firmware sections.
>      #[pin]
>      #[uses('mmu: invariant)]
> @@ -87,29 +88,12 @@ pub(crate) struct TyrDrmRegistrationData<'drm> {
>      regulators: Mutex<Regulators>,
>  
>      /// GPU MMIO register mapping.
> -    pub(crate) iomem: IoMem<'drm>,
> +    pub(crate) iomem: Arc<IoMem<'drm>>,

Why? ResetHandle is pinned in the same struct, please use a borrow instead.
