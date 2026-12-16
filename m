Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB108606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TO1Fzhzl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E17E112616;
	Wed, 16 Dec 2026 09:26:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD0D7112638
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:26:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 13DDF626A3;
 Wed, 16 Dec 2026 09:26:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E27691F00936;
 Wed, 16 Dec 2026 09:26:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797413188;
 bh=1NygfiN2eNqr2ZLx7iuf6ehGGSX0DjweW2c8WOkvK+g=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=TO1FzhzlSi9vUmJOmnmwqRgGEJrKqO22NehZA4OXjUJYg/avUyJawMM/MWhEs9JOg
 hVOmCz7zEg3frC5dMtJeVtsR39qPGqCtYFdXXrZggbJCjHPSQ2jWygRSstIeGraevY
 rS2xCePVhCTumTl39ZPOkvW7gfWudT6BHrSGea4KLX380AD4PxLRVt/QqeE2bIhDup
 s6cSOyMlM/rjdMsng4t+NQLHvsTTLf5XmCBwc+YsDUbS83VHbwfNldEm5yEZSBKzL2
 mhGwr5I4vrcp8V/lBQNetmcXcHfcP1blhFGpOX5buUeudHFCgzy7zxYCOs2sl0qiqG
 QT0msLA3wCmyg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] drm/panel: simple: Add optional reset GPIO
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alessandro Zini <alessandro.zini@siemens.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, 
 airlied@gmail.com, simona@ffwll.ch, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, thierry.reding@gmail.com, sam@ravnborg.org, 
 victor.liu@nxp.com, miquel.raynal@bootlin.com, maudspierings@gocontroll.com, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261215153840.352578-3-alessandro.zini@siemens.com>
References: <20261215153840.352578-1-alessandro.zini@siemens.com>
 <20261215153840.352578-3-alessandro.zini@siemens.com>
Date: Wed, 16 Dec 2026 10:26:25 +0100
Message-Id: <179741318543.18224.6642096144346637009.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-15 16:38 +0100, Alessandro Zini wrote:
> Some panels have a reset input. panel-common.yaml documents reset-gpios
> and the panel-simple bindings accept it, but the driver ignores it, so
> the pin stays wherever the bootloader left it. In-tree, the GOcontroll
> Moduline Display with the BOE AV101HDT-A10 already describes one; the
> Goworld TFM19048B and the Techshine TS-P0700031A, whose support is
> under review separately, need it too.
> 
> Request the GPIO asserted and assert it again before power is removed.
> Do it in the runtime PM callbacks, next to the enable GPIO, so the
> reset state follows the panel power state. On power-up, keep reset
> asserted for 10 ms after the supply and the enable GPIO are on, then

why 10 ms?

You explain code, not reasons. If you use LLM to prodce it, then don't,
Describing code is often result of LLM slop tools.

> release it before the prepare delay: this gives the supply time to
> settle and the panel a defined minimum reset pulse. No panel
> description has reset timing yet; a panel_desc field can replace the
> constant once a panel needs another value.
> 
> Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
> ---
>  drivers/gpu/drm/panel/panel-simple.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
> index fe93f59c1d8ee..02ec1fbf40ed0 100644
> --- a/drivers/gpu/drm/panel/panel-simple.c
> +++ b/drivers/gpu/drm/panel/panel-simple.c
> @@ -43,6 +43,9 @@
>  #include <drm/drm_panel.h>
>  #include <drm/drm_of.h>
>  
> +/* Reset hold time after power-up, while no panel describes its own */
> +#define PANEL_SIMPLE_RESET_MS	10

That's awfully long. Are you sure it fits most of the devices? I would
expect something around 1 ms by default.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
