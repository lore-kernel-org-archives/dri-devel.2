Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C153A606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N34qwniP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3281510E4CF;
	Mon, 28 Dec 2026 12:50:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D17610E4CF
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 12:50:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4837261265;
 Mon, 28 Dec 2026 12:50:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C73031F000D9;
 Mon, 28 Dec 2026 12:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798462238;
 bh=bZSaXkjxKPT8zYAn0D83riQS3FsfRY/4bNdIPyqHDfk=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=N34qwniPYPIyJmd0rvHigbd4UlXfbUUMAuJpNAb0kuvC5wx2arm3IHLf5WeVn8O3k
 dJAn73XahgUjL3/qxaJRmOYSuZqdHs8hHclcyU50nfhvH+vMNkNMdm9sHgKEhajSyq
 hFHG1BVgLkU5LeTv7Ze+gRA6FSen2fxqrV6geTcJgyuODvw3217AmXN6dbdTs4+6sV
 MybxX05I2q/ll8RghIIGMct9cUpregiiB3FbhqB52ZCwE3KXACuQZiwdpSH10xi0xi
 LBZSNR+AZVknj2PyhOPqhpvUZ/Xk0BlidKUD1I9NApWeaNqKtITBmhIwHzB8XmMVdL
 rBRSxn+wKx+yg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/3] dt-bindings: display: panel: rocktech,jh057n00900:
 Add Aislpc R36Max panel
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
In-Reply-To: <20261226-r36max-st7703-v1-2-cf923fe4b369@gaarai.com>
References: <20261226-r36max-st7703-v1-0-cf923fe4b369@gaarai.com>
 <20261226-r36max-st7703-v1-2-cf923fe4b369@gaarai.com>
Date: Mon, 28 Dec 2026 13:50:33 +0100
Message-Id: <179846223331.103090.6686467249933278709.b4-reply@b4>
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
> Add the compatible for the 4.0" 720x720 Sitronix ST7703 based panel of
> the Aislpc R36Max handheld game console.
> 
> This patch was prepared with an AI coding assistant (Claude Code,
> Claude Opus 5.5); see the cover letter.

You should not trust your LLM in such case.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
