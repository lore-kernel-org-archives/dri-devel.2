Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1647D606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSN3RQTk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 796AB10E7D4;
	Tue,  8 Dec 2026 19:09:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A4D810E7D4
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 19:09:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 13CA843EC5;
 Tue,  8 Dec 2026 19:09:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D5AF1F00A10;
 Tue,  8 Dec 2026 19:09:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796756976;
 bh=5Gm1+JROmsv4e6lFwYmh3hfNzs45cGIZHyEBC6dNwLY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=GSN3RQTkXRSGCFkmdenPXIl6037e1GIkWyIysHLIcOgHQlCZ0A8fn+71Ow6q8eLO0
 FMMb7ZHtrGXkFZqWbYVVQoF5ujcmUII3FoymF77M8zeVdoshg6EHsjvj7dMXWUU4iE
 P0XEXViAkLb15K7VDQ0sK2rkSoUkdXsDF91BhrFQNATz3GCm4Y9EMKVHuQTuRNt+Bw
 qMVyVqgptfiM0Y5xz4511Do4afRCRRg2GRVJ4vgG8E2CAAcRmPVTsKaqJTu5A8gRyB
 1ffN9XM9BKJVSkiNFnrfuER6K/2OiuzncyDVZELab2DM+xD4wL/LgQcwOKs6rWF3JZ
 ABeeP4ddLBgwA==
Date: Tue, 8 Dec 2026 13:09:33 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Jessica Zhang <jesszhan0024@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 devicetree@vger.kernel.org, Thomas Zimmermann <tzimmermann@suse.de>,
 Conor Dooley <conor+dt@kernel.org>, sashiko-reviews@lists.linux.dev,
 linux-kernel@vger.kernel.org, Icenowy Zheng <zhengxingda@iscas.ac.cn>,
 Pierre-Hugues Husson <phh@phh.me>, David Airlie <airlied@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 dri-devel@lists.freedesktop.org, Maxime Ripard <mripard@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Subject: Re: [PATCH 2/3] dt-bindings: display: panel: ilitek,ili9881c: Add
 GPD XD panel
Message-ID: <179675697322.1905297.15109540306313883768.robh@kernel.org>
References: <20261202211233.3024959-1-romain.tisserand@gmail.com>
 <20261202211233.3024959-3-romain.tisserand@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202211233.3024959-3-romain.tisserand@gmail.com>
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


On Wed, 02 Dec 2026 22:12:32 +0100, Romain TISSERAND wrote:
> The GPD XD handheld has a 5.0" 720x1280 MIPI DSI panel driven by an
> ILI9881C. The panel module part number is not known; name it after the
> device, as other handheld panels are.
> 
> Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
> ---
>  .../devicetree/bindings/display/panel/ilitek,ili9881c.yaml       | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

