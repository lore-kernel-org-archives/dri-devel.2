Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78520606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YfXijN73
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4BE010E025;
	Thu, 31 Dec 2026 08:24:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E565B10E025
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 08:23:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 98D7D43B21;
 Thu, 31 Dec 2026 08:23:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 159261F000DB;
 Thu, 31 Dec 2026 08:23:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798705439;
 bh=51oQjAGDNCc4IQ7aJVa+Sbyffp4Cm1xkmgaz8xf9EAg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=YfXijN73Y68s0+XK3YWHtr8ernksS5E/GRib9AtSOJyoAvYk3Yu1IJgmHEaRbHMp9
 +S73fy2qRCfz1IEydS6VajdbIA0dhMuNKCHJYAJ3WpxSOe66oxpkkQ5KLqUcuy5FG9
 fQhOj4PHgY/eLC1D70V7Gy812744qktBqZgsZUx18FWYcQxwztTpMnbiGXeFpK2YiV
 zmqJJ6QG9vwrynpji7uzEwGnAbpd75EbfiyCnv1Y07KrRM794Aco/QLr3vQb147cI7
 Q/p5dUM8xpA6wrVreK0daq1D8te60UXnlSIFSMOZd/XlrCbwwp3kfszLLLy7M6JSfh
 eC8WGgF0kHWjQ==
Date: Thu, 31 Dec 2026 09:23:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Xilin Wu <sophon@radxa.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Robert Foss <rfoss@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Stephen Chen <stephen@radxa.com>, Maxime Ripard <mripard@kernel.org>,
 dragon@radxa.com, 
 dri-devel@lists.freedesktop.org, Simona Vetter <simona@ffwll.ch>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-kernel@vger.kernel.org, 
 Dmitry Baryshkov <lumag@kernel.org>, Songjun Li <lisongjun@radxa.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 David Airlie <airlied@gmail.com>, linux-arm-msm@vger.kernel.org,
 Abel Vesa <abelvesa@kernel.org>, 
 devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH v2 1/5] dt-bindings: arm: qcom: add Radxa DragonStation 6
Message-ID: <20261231-magnetic-diamond-bonobo-c1d26e@quoll>
References: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
 <20261231-b4-ps786-dts-v2-1-c78590cc480e@radxa.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261231-b4-ps786-dts-v2-1-c78590cc480e@radxa.com>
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


On Thu, 31 Dec 2026 14:44:30 +0800, Xilin Wu wrote:
> DragonStation 6 combines the rCore-Q8280 system-on-module with a carrier.
> Add the board and module compatibles for this SC8280XP system.
> 
> Signed-off-by: Xilin Wu <sophon@radxa.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




