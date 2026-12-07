Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E7360A261A
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 23:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZ0lMqo0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FE0210E12B;
	Mon,  7 Dec 2026 23:19:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E2FD10E12B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 23:19:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6B5EC612FA;
 Mon,  7 Dec 2026 23:19:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6FA21F00A17;
 Mon,  7 Dec 2026 23:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796685550;
 bh=3ehIG4Jj/dBVBCq/Tu1Quj0dDNgNL0uD2vhGnH35+d8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=NZ0lMqo0FBw87wdtg6sMA+ELRZEsI4spZGJ540Stwpef73mq230tBF2rnfFCQdkoE
 xIqO42DtUSmeVFap5j10qA80mYgk+f8d57CrM6thAASWjeuBHCAqEHWtdUfOQEBshW
 GcixUM0OJG5gCQyrYDGwCDajtj2UhM2TGpgioblmBZ4E3fxykCiT5SytFV4Lg6Lh4Y
 qiGYzupGooJ2fUzNmQNqYhLvAk1bdlsFf0XMuocLNuOEaYnOBvy0A8OGfDQlmNhSqS
 Ctg/Rp56/Yi+bABrw3RB1MIauHlyAVYYIcJrvRvrso87ovv2iRBMx8fyfjvozUX3jx
 fbx4KWC1cSDzw==
From: Bjorn Andersson <andersson@kernel.org>
To: Dzmitry Sankouski <dsankouski@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, David Heidelberg <david@ixit.cz>
Cc: Marco Mattiolo <marco.mattiolo@hotmail.it>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Petr Vorel <petr.vorel@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, phone-devel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v5 0/9] Pixel 3 XL display panel support
Date: Mon,  7 Dec 2026 17:18:44 -0600
Message-ID: <179668553359.339392.2601417347695723913.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
References: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 01 Dec 2026 11:06:57 +0100, David Heidelberg wrote:
> Introduce Samsung AMB630QY01 (Google Pixel 3 XL) panel.
> 
> Includes refactoring and improvements to the S6E3HA8 DDIC which is also
> used by Samsung S9 (Korea version).
> 
> Patches 7 and 9 switch to the new compatibles, so they must not reach
> the qcom tree before the driver patches land.
> 
> [...]

Applied, thanks!

[9/9] arm64: dts: qcom: sdm845-google-crosshatch: Add display panel
      commit: a7d4ee57906286476f45b136e247df4d2e60f071

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
