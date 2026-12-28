Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E818F606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 07:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1oKLtDu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5575810E033;
	Mon, 28 Dec 2026 07:24:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C3D710E033
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 07:24:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0D78640319;
 Mon, 28 Dec 2026 07:24:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86B0A1F000D9;
 Mon, 28 Dec 2026 07:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798442645;
 bh=hurywepDfeAt+Tp1jdzkdAhJVwTSxSvfswpRBByJnJc=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=m1oKLtDujourZzbfjyBo1In7I4wGT1DNUajXTTsVsXBGqkouMrZy9XcejunxqsKyX
 r/KqgDnumZAAostXeb7Wvxgm5MiVVfqC8MZn/FiEJOXCvic5VVHWRaAO/5O8WXVJE3
 m0O8xX4jHmihBmsj/Rh4FnU3EemnGhN4t9NweRq+f6Hntgeb5Xeow69L3QpYNUPvuD
 2nQaW/rxZ4EnJ0crtlEXKTCbC86vtqqRnbdF39a5tP0YLUKOHp00VA0h3UvV0Bu2F3
 RQGLxy+RoRwmDIXbdNZR1xD5P/VDMX0RkVI514NSmzLAcIoTMfnDYKxCI0spZ1S740
 Jz1Sfnr4Jzx5g==
Date: Mon, 28 Dec 2026 08:24:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Nizat Mikayilli <nacht@dxdmail.cc>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: display: panel: anapass,ana38407:
 Drop vddio-supply
Message-ID: <20261228-international-airborne-oarfish-a45e87@quoll>
References: <20261225-gts9wifi-enable-display-v2-0-9753842637b4@dxdmail.cc>
 <20261225-gts9wifi-enable-display-v2-1-9753842637b4@dxdmail.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261225-gts9wifi-enable-display-v2-1-9753842637b4@dxdmail.cc>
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
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 01:26:42PM +0100, Nizat Mikayilli wrote:
> The panel node in the vendor device tree of the Galaxy Tab S9 Wi-Fi lists
> only one supply, which the binding describes as vci. The panel also works
> with L12B, the vddio-supply in the example, turned off.

Vendor sources are usually incorrect and incomplete. You need to provide
reasons in terms of hardware.

Best regards,
Krzysztof

