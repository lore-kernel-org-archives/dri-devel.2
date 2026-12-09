Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BF4606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhrKdlrg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46804112061;
	Wed,  9 Dec 2026 09:39:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71C1E112061
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 09:39:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 835966214F;
 Wed,  9 Dec 2026 09:39:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 703031F00A04;
 Wed,  9 Dec 2026 09:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796809165;
 bh=ioLf6vtk5AKS+krGhK0ebb4GmtLh8KK4RFmjn8mW+tc=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=XhrKdlrgtbkH0tcxUKWWeEUrvWZdVgXO7jLWeXufcYddWTdcalMXFtF1o0XJOcp5+
 Jb10UfSYMimHw1uPdgHQrKDk22bS3LtgCrEREzjOGEc3g1KMHwBpp0Et6JuYNbNWzP
 MBiWMxIzRgusMmoS3t1CUUmQp0i7h/jRVxwn4ZwObcA+DH6ppVZzyPjKwtKz2Njkum
 voskNPF98v3rKOcv7JlH81XIM1DiKGqhNZej3PxLAY1dupI9hmW77S+6DQKLQxHHP+
 oMttLLaPIOyUu7vnzD1AtwEih093R++mtCeJzHF3nhmjO8YsRQbp0EHK869TTT6Xsd
 4+3XkUUPHl5UQ==
Date: Wed, 9 Dec 2026 10:39:21 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
Cc: Sandy Huang <hjc@rock-chips.com>, 
 Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Yuanpai Zhang <ssp97@sakurapi.org>
Subject: Re: [PATCH v2 1/3] dt-bindings: display: rockchip-vop: Add RK3308
 support
Message-ID: <20261209-dark-nippy-ara-3f867c@quoll>
References: <20261208-b4-rk3308-vop-v2-0-7697e1ae05c0@sakurapi.org>
 <20261208-b4-rk3308-vop-v2-1-7697e1ae05c0@sakurapi.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261208-b4-rk3308-vop-v2-1-7697e1ae05c0@sakurapi.org>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 11:55:32AM +0800, Chiyuki Akatsuki wrote:
> Add the compatible string for the Rockchip RK3308 Video Output
> Processor (VOP).
> 
> Co-developed-by: Yuanpai Zhang <ssp97@sakurapi.org>
> Signed-off-by: Yuanpai Zhang <ssp97@sakurapi.org>
> Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

