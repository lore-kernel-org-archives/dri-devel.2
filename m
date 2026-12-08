Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87DD606A32F
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+N0OC5c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 61EA610E0DB;
	Tue,  8 Dec 2026 19:09:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5420810E0DB
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 19:09:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3A5E24147D;
 Tue,  8 Dec 2026 19:09:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D77B41F00936;
 Tue,  8 Dec 2026 19:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796756963;
 bh=UapNcUejj1hvWQArHQE138kOI5EnLqIiQiL37Biz8DE=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=O+N0OC5cx0nMx4iCV/pBVEkAIh1XSQ49l7Rp7KyYUKR8Hlg6uvFiVC/Ze08HuQxcz
 1RDdGd7wjbuRpiToTFg/MAtPXSy31UaR+S3wVa7FBLBcc4A9REDN1/AWj6ws/aAkdC
 kjxX/5SDRuubQShMazjhyuznugkNARENv8mUhJA5MbW+3eZILbsB8b+BSPExjXGIf9
 0ow8qdfn8/tFy8m/Dq3s+dlO+TfM+/C21E2Phmqc29EFIslCLX+dt6CFZg4E421qwZ
 4dHX70VO5gYr4j21qZlHNw6xQRjEEEJ/+E+QG3zVbZW7C9SbCetA/wxqB3FFKXoyE0
 31M1dvEwZ5j8w==
Date: Tue, 8 Dec 2026 13:09:21 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jessica Zhang <jesszhan0024@gmail.com>, Conor Dooley <conor+dt@kernel.org>,
 Icenowy Zheng <zhengxingda@iscas.ac.cn>, linux-kernel@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, Thomas Zimmermann <tzimmermann@suse.de>,
 Pierre-Hugues Husson <phh@phh.me>,
 Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Shenzhen GPD
 Technology
Message-ID: <179675696080.1904195.7758553535832726994.robh@kernel.org>
References: <20261202211233.3024959-1-romain.tisserand@gmail.com>
 <20261202211233.3024959-2-romain.tisserand@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202211233.3024959-2-romain.tisserand@gmail.com>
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 02 Dec 2026 22:12:31 +0100, Romain TISSERAND wrote:
> GPD (Shenzhen GPD Technology Co., Ltd.) makes handheld game consoles and
> small laptops, such as the RK3288-based GPD XD.
> 
> Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

