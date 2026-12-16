Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB7A606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GON6II4h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93EC6112609;
	Wed, 16 Dec 2026 09:23:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 662BA112609
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:23:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2829445538;
 Wed, 16 Dec 2026 09:23:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 295BC1F0156A;
 Wed, 16 Dec 2026 09:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797413033;
 bh=LGbQ9zMFdsXQJMk84YIt4lIXXJnKqGvyeJ5ZUw7r4wA=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=GON6II4hBKNNbusO3cqRuE0tiUtmqCxuEhuBcGxlxpN+PFAL5dL9BA5MSWsHpzGz3
 j5GUGvLu2FcC2JYwd28vFvg7/1ZDgZ+F3F4FpktRG1mFuJU0vI8oq+wKgXdkeXRnmp
 RkHWNA4poCb9yYZiWLeUGrVkX1OxmSiLr0qrlUjWtQZWZbpLeg0LAFYBlvkvwA8CTf
 74ZEkDpZh5SncEstQjZklX/kPdxQAWlVtjF0e3N22jWi92NzXn23MqwV/OyTeO90i9
 Ku3RsLcHEAaI5vx3FBkOWtaG/znKNIlADLT18Lf1zsH1LklSLN9ybtAQ7rvxr0dqy9
 PKu3iq0XxtD8g==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/2] dt-bindings: display: simple: Mention the reset GPIO
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alessandro Zini <alessandro.zini@siemens.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, 
 airlied@gmail.com, simona@ffwll.ch, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, thierry.reding@gmail.com, sam@ravnborg.org, 
 victor.liu@nxp.com, miquel.raynal@bootlin.com, maudspierings@gocontroll.com, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261215153840.352578-2-alessandro.zini@siemens.com>
References: <20261215153840.352578-1-alessandro.zini@siemens.com>
 <20261215153840.352578-2-alessandro.zini@siemens.com>
Date: Wed, 16 Dec 2026 10:23:49 +0100
Message-Id: <179741302938.18224.11374664349926997644.b4-reply@b4>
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
> The three panel-simple bindings accept reset-gpios (panel-simple.yaml
> and panel-simple-lvds-dual-ports.yaml through panel-common.yaml), and
> panel-simple is about to use it, but their descriptions still list only
> the backlight and the enable GPIO. Add the reset GPIO there.
> 
> Signed-off-by: Alessandro Zini <alessandro.zini@siemens.com>
> ---
>  .../devicetree/bindings/display/panel/panel-simple-dsi.yaml     | 2 +-
>  .../bindings/display/panel/panel-simple-lvds-dual-ports.yaml    | 2 +-
>  .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 +-
>  3 files changed, 3 insertions(+), 3 deletions(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
