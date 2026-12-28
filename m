Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511A5606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 07:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bfY4TVBZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4E2C10E503;
	Mon, 28 Dec 2026 07:48:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A93C710E0C4
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 07:48:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A9E7660AA2;
 Mon, 28 Dec 2026 07:48:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 338601F000D9;
 Mon, 28 Dec 2026 07:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798444099;
 bh=ZvA3TVY7gYS3m0/0MuX2Ky0rdJVuEb5W5trqz3f5q1Y=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=bfY4TVBZG1U2hMqGsVrwsuenHGQzVAO+j1PC9ivFsPikAJdlRXHrTHHpPcm5SjaWz
 q3NYL+1YncQfKJ1iFs2qv9V+y29u92yZKYjxiBJyFd1X2KQ3g0+t4yoNB+imTzLffC
 uGrfJjawhbMwV1FV1QlB3Fi+WkrxyshUB2KlIfyQil4iq5KV30duRJXFt+pnOQJFSJ
 EtFWMdqiKy/GtlR1gKePksbTeiDgLlPaDOgtH9R/jPy73fuNC/8B0M1ntmYzuaGYmO
 4qIh30rHYhagnKv5PjQNeq5ZV+tOrlnTFnEzk12wdq3KVjBY8KGjWa5ezdQWvlzIJK
 0XoT1uWNMjdUA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/4] dt-bindings: arm: qcom: Add HP OmniBook 5 16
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
In-Reply-To: <20261227125433.396-2-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
 <20261227125433.396-2-theflyingrahul@gmail.com>
Date: Mon, 28 Dec 2026 08:48:14 +0100
Message-Id: <179844409440.57310.959652345955903905.b4-reply@b4>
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-27 18:24 +0530, Rahul Pon wrote:
> Document the HP OmniBook 5 Laptop 16-bf1xxx, a laptop with the
> Snapdragon X2 Elite X2E84100 (Mahua) SoC.
> 
> Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
>  1 file changed, 1 insertion(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
