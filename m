Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21768606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJc2jo+i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CF1910E2E6;
	Mon, 28 Dec 2026 12:50:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AFE1510E2E6
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 12:50:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D63AD61265;
 Mon, 28 Dec 2026 12:50:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 613731F000D9;
 Mon, 28 Dec 2026 12:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798462211;
 bh=XvaBZWXMFm8GZ5YNVxxlovimFEEUIwgN0Y1xfPf0NaI=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=SJc2jo+i4LzfoQUSnniZfkzSqACJsmbxVfXGCdTxQljcNRJKhC4tRcre3fbsU/fyn
 poLug4vci2sPVfIuMBhlrFjO99hjH2qICx9YhtrOSbCjqJdtFw7eWfVxD5JKwS7PQJ
 3dYVUe/y8dT1vM4XN7vC4Lc6EDzrWCshYKWfvMhaprQF0KgsX16onFOQeluSuQd9UP
 QAWjA7WaYQkZXs7xU6ChNqiPU0cmSxkLfqy38oUflx/4t+dO64nODeuNy8fX5wJlth
 WzVkKkxFy8gnrlSDzWYRyCtNHWHXGYBYE//O89jqabt0tBvDeWwUMlB1Aufl6CSB5J
 N1GpWNJmB5wRw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add Aislpc
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Chris Jean <gaarai@gaarai.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Purism Kernel Team <kernel@puri.sm>, Ondrej Jirman <megi@xff.cz>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Heiko Stuebner <heiko@sntech.de>, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261226-r36max-st7703-v1-1-cf923fe4b369@gaarai.com>
References: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
 <20261226-r36max-st7703-v1-1-cf923fe4b369@gaarai.com>
Date: Mon, 28 Dec 2026 13:50:06 +0100
Message-Id: <179846220666.103090.17846600133109144060.b4-reply@b4>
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
X-Spam-Status: No, score=-9.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-26 11:33 -0600, Chris Jean wrote:
> Add a vendor prefix for Aislpc. The R36Max handheld game console is
> sold under this name ("AISLPC R36MAX" in its sales listings); the
> device itself and its box name no manufacturer.
> 
> This patch was prepared with an AI coding assistant (Claude Code,
> Claude Opus 5.5); see the cover letter.

This does not belong to commit msg, but changelog.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
