Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916E0606A339
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4benA5a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0480310E038;
	Tue,  8 Dec 2026 19:08:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E490410E038
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 19:08:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 949BF43526;
 Tue,  8 Dec 2026 19:08:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 405121F00A07;
 Tue,  8 Dec 2026 19:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796756914;
 bh=zgnTL28eiiRN9or/2g56Qg+ctk9D4+zbzxKCryl8Sks=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=f4benA5aXJsMg/mDm56mShb8atN7dlcaThsA9MaGd8aVm765+bozWeMjSjUWd0ZEi
 oaAhABd4YXBQtTr7eFfICCgAJR3Wm7ehmZdAL40l8y4XdPnn2h8HjUvZJ1hwzbfq72
 6MKl/FYSR4bd1VWBQ4b+LlORLYwaQMvf4qwS9e1Gw/5DZp+TJRelPm+tmTF8OAGtI8
 PCoLMMkZOKGz8yV3LWchEAtpB6mYEMlRUzFF+/wSWn4GlBg1kUNGM5YTpsMpy/jo5h
 cG105IbQyXZH+6yghLGxA+NG6Qu+OALKUw+ViHUtxX0xZaeswQuoXGy0rk+sM7d5LX
 gtFJjKqN5mydQ==
Date: Tue, 8 Dec 2026 13:08:32 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Sam Ravnborg <sam@ravnborg.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Thierry Reding <thierry.reding@gmail.com>,
 Conor Dooley <conor+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] dt-bindings: display: Split out simple dual-link DSI
 panels
Message-ID: <179675691019.1900351.10573760467011832256.robh@kernel.org>
References: <20261202193541.499280-1-robh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202193541.499280-1-robh@kernel.org>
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


On Wed, 02 Dec 2026 13:35:32 -0600, Rob Herring (Arm) wrote:
> The Kingdisplay KD097D04 uses two DSI links on RK3399 Scarlet. Move it
> to a simple dual-link DSI panel binding that supports 2 graph input
> ports.
> 
> Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
> ---
>  .../display/panel/panel-simple-dsi-dual.yaml  | 72 +++++++++++++++++++
>  .../display/panel/panel-simple-dsi.yaml       |  2 -
>  2 files changed, 72 insertions(+), 2 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/display/panel/panel-simple-dsi-dual.yaml
> 

Applied, thanks!

