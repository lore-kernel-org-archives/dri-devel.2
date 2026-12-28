Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D51606A682
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEaRTqgy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0A6110EDB6;
	Mon, 28 Dec 2026 10:33:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4150A10EDB6
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 10:33:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B1C8A4169F;
 Mon, 28 Dec 2026 10:33:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0201F000DD;
 Mon, 28 Dec 2026 10:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798453995;
 bh=3dSRGTQajk5QANHXIAVNV/Z4XZ9COQiX5U3nLm3qwaA=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=MEaRTqgyOf6YJ1D1w1B91aduWMCF1wRKDI/Zjc6ayoWz1Wan4vuyKZg68jbxNBcxn
 3vKXeZAZIZw6hXuxiyYeL0OjHd4DLDwlKbOMeoZgJh6posUvespr41PLevurtpVEVK
 Xa97mSpXiM3lkGf6Oi70+BpMFS8JCEmCcOWjAG1LXncnGdPwu6+OwLkCWCCHWonTUn
 +tJUgYnJ7Q4NL1eB35n7Z4CmmDVJ+9M83qN9WxNCr89G5DJ+SEr+mfIQ1qnrP/7Mq7
 UmiG1KN7RvXkha1OcMjxuY7qlp/KeULMDdfwcfd/hO34pTxNS+sHFtKvdJzpJrFUyQ
 +5aaU2AOcp80Q==
Date: Mon, 28 Dec 2026 11:33:11 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Brad Fitzpatrick <brad@danga.com>
Cc: David Airlie <airlied@gmail.com>, linux-rockchip@lists.infradead.org, 
 Sandy Huang <hjc@rock-chips.com>, Conor Dooley <conor+dt@kernel.org>, 
 Rob Herring <robh@kernel.org>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Simona Vetter <simona@ffwll.ch>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>,
 linux-arm-kernel@lists.infradead.org, 
 Andy Yan <andyshrk@163.com>, Maxime Ripard <mripard@kernel.org>, 
 Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, 
 Damon Ding <damon.ding@rock-chips.com>, Thomas Zimmermann <tzimmermann@suse.de>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Subject: Re: [PATCH v2 2/3] dt-bindings: arm: rockchip: add NanoPi R3S-LTS
 board
Message-ID: <20261228-innocent-defiant-hippo-63cbbc@quoll>
References: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
 <20261227-bradfitz-vop2-endpoint-interface-id-v2-2-5b0e8bfa7c11@danga.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261227-bradfitz-vop2-endpoint-interface-id-v2-2-5b0e8bfa7c11@danga.com>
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 27 Dec 2026 16:14:11 +0000, Brad Fitzpatrick wrote:
> The LTS revision of the NanoPi R3S is distinct hardware from the original
> (FriendlyELEC's comparison shows it gained an HDMI output, a speaker
> interface, and a third button), so it gets its own board compatible
> for the upcoming board dts.
> 
> Signed-off-by: Brad Fitzpatrick <brad@danga.com>
> ---
>  Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




