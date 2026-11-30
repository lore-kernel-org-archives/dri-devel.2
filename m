Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC42A606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjVhrSw2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F17A010E90C;
	Mon, 30 Nov 2026 16:01:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD73A10E90C
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 16:01:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7BA5841385;
 Mon, 30 Nov 2026 16:01:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F28851F0089C;
 Mon, 30 Nov 2026 16:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796054501;
 bh=Y23G1/RdMw4AjNREAGRIXbO+HEYvr7Hv/7mTHscElFY=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=VjVhrSw2LHgaMmzzLHx37gVDzrM6TGNCxJxWQp4AJYKu0sLy0Mn+GESqMX85HorAR
 Y4w8WlSvGAYKbSqBoXmYKyrgpfp0Q7ruTb9U3lPKGOWBmehNAaMAUNOvDPohi69lMu
 WZjtkunHXqEEO5UNWrVOgefiKFV48NAVItZgybVzNXsZ4F9yqG1bJxx7hoxjLicvKq
 eOvYYhr9pGOTk0npUwgPN7O9X4a+uO2l6/rl/TZOD+E3db9kC1f0J/UNs8ZgRBds2/
 KVq3mYHFi93b70KRb2P3ucTuv3zF0K4ZxL3cbaE7prrPfGmKLtYb++oq3Uj3qELYU0
 bS0gfoWJuHzTw==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
 by mailfauth.ams.internal (Postfix) with ESMTP id 7B7BC198003A;
 Mon, 30 Nov 2026 11:01:37 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
 by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 11:01:37 -0500
X-ME-Sender: <xms:4J0Na3n93u61s1J8oZVP4uweZkzz4hLkNgBQbmlr2BVqAabNLWjnEg>
 <xme:4J0Na8ULCvAov2wdSV3aNaA-UQoyVNtgJ8SuYn16V1gQX6qqGefETze_ssoeESKDP
 ADfG4k7tnjkz63_RmY2Yc13gehoy5ZRrvA_snrjMRmD5PM4yfYraXU>
X-ME-Received: <xmr:4J0NayNghS5pqRkAN02EMfEuLBqIv4XGDpExxSbkJ4J2XjNQplgrjOfgC5SE83hvFWnA>
X-ME-Proxy-Cause: dmFkZTEUCFZhnuNVtlXYWR4kIDVgUnKNmT+rvB0Ada0KSZLdnDDLnZD5ZvK5kkyL3ARWhi
 VpbW82r4iyrotGW+CMBicqyR+/6JF02Wt5u7LxK4vuvxLQcfso9wAfey9j3u7UMGbgJpdB
 oapUGRsSevy9w8Qhr/xyWz9/ya7WuW20B8P0MEwer3G/IoD2+2FI321w5lRcmIZ+3p5+9Z
 6oSsi71Y1t02wJxUIkx0rER+6YHY6xo7XvGrk3VBoxRq8dz24zgJrfJ0P0IjkDYdSjHgcw
 N6ezSzdj+h3ux6pPFzodoEskfweRgeAvev++JteVE3Hp/N7Rgz9W370wC7xYMtJYsg5MQQ
 Sd4KxLH8w3rEWZbGOLF3+SJgaPHpEVyVmsW+zPepPzRaYAYRCliF3FGfuJljF/Huidjm0y
 W3kCQIpjkBiadjlT3UVf8Abz0z8AraiJLEDaTo1R5G/8MrXH5lrN813PQaM4alb9gb7Vvq
 aNAdoI1AkpKTA12EpPnULSZSTn94zXnG+BaE90UCAMUknCvBC+//ZhgIyUjhlnlGysnGSG
 p601SSM3x/k5KrVZEhjOWtUv6hz0Ibi5KsjqEo29GpCnzBO6aLccuElafjZdhnwJLFmBiu
 gCFqjI/jq+miCaTAsxSiBJyliezwT8S5bPvq094wPMuG0hxA7B4WRN3GTiSw
X-ME-Proxy: <xmx:4Z0Na_EKX0Et2s-snqN2yRBWWrBKcKk3_k9ryBzG5mHYiE1ACfpgIg>
 <xmx:4Z0Naz2GbwWHXVsa6i6NE7QpuJgU3J1E2SQwOv5C8MTbqIXajCZNoQ>
 <xmx:4Z0Na3MM97LJaRdlW7ROlb7eBMytkPzD99JOBW05WNGZou5R3-nk5g>
 <xmx:4Z0Na7KoFKwyUIY_xCeCGBzoJsNPZKV1MD7VcA7Plxt0Eagfp0O3Gg>
 <xmx:4Z0NawahIbKcpKAbpRDpf2-fh_hxjai0ybSo8CL-l2AqNhwY58fYVVuW>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 11:01:31 -0500 (EST)
Message-ID: <fddd036f-d65e-468e-8092-07cc5c74d606@kernel.org>
Date: Mon, 30 Nov 2026 17:01:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] gpu: nova-core: gsp: fix the PCI location sent to
 GSP-RM
To: Alexandre Courbot <acourbot@nvidia.com>
Cc: Yury Norov <yury.norov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Bjorn Helgaas <bhelgaas@google.com>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Alistair Popple <apopple@nvidia.com>, John Hubbard <jhubbard@nvidia.com>,
 Timur Tabi <ttabi@nvidia.com>, Eliot Courtney <ecourtney@nvidia.com>,
 Zhi Wang <zhiw@nvidia.com>, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, linux-pci@vger.kernel.org
References: <20261130-nova-gsp-dbd-v2-0-63473d4c2bce@nvidia.com>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <20261130-nova-gsp-dbd-v2-0-63473d4c2bce@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 2:59 PM, Alexandre Courbot wrote:
>       rust: bitfield: add missing doccomments for associated constants
>       rust: pci: return a bitfield type for dev_id
>       gpu: nova-core: gsp: send the PCI domain, bus and device to GSP-RM

Reviewed-by: Danilo Krummrich <dakr@kernel.org>
