Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DD0606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 07:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmYXbfcz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB6F310E0C4;
	Mon, 28 Dec 2026 07:48:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C436910E0C4
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 07:48:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 66767417B5;
 Mon, 28 Dec 2026 07:48:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 360B21F000DA;
 Mon, 28 Dec 2026 07:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798444112;
 bh=2pfwd77Z39ZW8VGXW5xi4esNEd7K+TJmf7JJgbo4o2Q=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=EmYXbfcze/L8DXjbwfniRaQt9HkIF0mzfsY8fvg4sZG/TbQv0WgX2RpvxJiTg4Kql
 aQ6vAzqnsEZd7FKEt/VUJbJL1peDeUckwlas5Rs1Dly53mLBXQR5GyDeDNtgknVWcO
 ZBcBXermreHhHM1xQV5mGN46cPwFE8Ch1wq92J5DyBbV/FDa2UrVKcgCZ9ruOfm9aI
 ZJKY/Hb53gwMKUW3Axw54HHc40trYyOMFOvAnIbL8GsL7svb9muaLFvQP6pywXHcrG
 wBei3TnS+bf9hwcqFj14SDVHlvj/hmdHQpuiPTlbIJaSX0u7IWI4bUpOEWUtRP2qzV
 mVHerM4bQmxVQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/4] dt-bindings: display: panel: samsung,atna33xc20:
 Document ATNA60KJ02
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Rahul Pon <theflyingrahul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Douglas Anderson <dianders@chromium.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261227125433.396-4-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
 <20261227125433.396-4-theflyingrahul@gmail.com>
Date: Mon, 28 Dec 2026 08:48:27 +0100
Message-Id: <179844410778.57310.12354936599817586393.b4-reply@b4>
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-27 18:24 +0530, Rahul Pon wrote:
> The Samsung ATNA60KJ02 is a 16.0" WUXGA (1920x1200 pixels) eDP AMOLED
> panel, found in the HP OmniBook 5 Laptop 16-bf1xxx. Like the other
> panels in this binding, it uses the ATNA33XC20 power sequencing.
> 
> Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
> ---

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
