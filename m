Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162BF606A683
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 19:51:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCtFvghq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6226210EE35;
	Wed, 30 Dec 2026 19:51:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CEAD10EE24
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 19:51:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2ADF360CB6;
 Wed, 30 Dec 2026 19:51:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798660280;
 b=xzveH6O6heDJCMeWo7cQh17HLUkRLQptF1ZgldcqQ6dnU0HkQ0+MP6kzDHVAEzMCAYgb
 xnS03Q88b9l8yUxEOy3TaCQSVu4xkZoUHoiRXcUtUQ2f2RrG579dFk2rxF+sZt6hWL1pX
 fhl7h3pijMJ7iDC3vGtL3vFeCz6RB0VJYnc6Chks1Z/ZoFQKJ1d3Ol2WHdbRZlBVykqjy
 Dc4P9Gpz+qMCOUnlJwdP5S4ZTXLLRD+ROU3FK8jfZVsGy8dksB0BPsL4KbaGwNjP35WjX
 22uF/hgBFSiB/LHqS7At5XPXmVozVI1/LAdx3MOkAVqif3Xbyk6U+hLS1E9Xw0AitGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798660280;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=hYNHVKw6U7uClqVOjHlwzBgNdSvNBZW2/riKdhiHUGA=;
 b=H0cAELkn52hWZImTjLn35Udc0D7wCVWVqBGxJcekj7nBRnytnHk+z5kfYDQyJF0H8ajd
 byoQrCLcw6Vu5whcDZC46T57ChX0tdyXEde+LeRcTbrpmYztM+Vk9RLsBgzNCRvYkY6X4
 9RIkj0zTZr2IRe3H8fqcBl5NB0WuuIZtBuiNQxHe5T56gvTaydrE/s/L2TttMB8Dp16gX
 llz4sK0NHTxBRIpBgpajhvZq50LhYZeNAQc8RSyfkpb4a5PipAOpadw3zVYHq1rewHn4K
 VetsfL9pE+/kBpkJpqQyjGKo/qXMNd4nIXt4fKn4x2QNYiO/dqaJeM73oKllwBU4UCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 627B71F000DB;
 Wed, 30 Dec 2026 19:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798660280;
 bh=hYNHVKw6U7uClqVOjHlwzBgNdSvNBZW2/riKdhiHUGA=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=BCtFvghqYvKQoD+MUuayqz5mqvs4QP7EItxuwIk+TWwEKKWK48+cKw9zZ4JxDajNE
 QXsRv+av4AHrb+mLA/ymsv15YGaR7LEmPf3iD2E/+6oydf1qEnlJFH+l/O93ZVXoK/
 ghc9LEDSNHvOeXI3stFn6CYnMJGz97v1b7Or6zx/BIKLXNWqCm+LXy2HE97ytfjAUL
 Bzu0dgzKGUuKWDc2MoqDdpiEhlZaMvlaNKmChMJL8Snbwd3mRge2UDMHflweslPfOG
 ZGRe/1BogkedyRq2zlQkyH3iLX3rbalVm9Okg/ESHM5wj71dUz9h+LVZKo0mzMrmVe
 v14eNmMDzm0Sw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D0A2058C46;
 Wed, 30 Dec 2026 19:51:19 +0000 (UTC)
From: Vladlen Grachev via B4 Relay <devnull+webholt.gmail.com@kernel.org>
Subject: [PATCH 0/4] Add the display panel of the OnePlus 3 and 3T
Date: Wed, 30 Dec 2026 19:50:16 +0000
Message-Id: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI2MD3fwC4xLdgsS81Bxdo+SU1CRzixTL1ERjJaCGgqLUtMwKsGHRsbW
 1ABz3EaRcAAAA
X-Change-ID: 20261230-op3t-panel-2cdeb78d9ea3
To: Vladlen Grachev <webholt@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Yassine Oudjana <y.oudjana@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798660278; l=2179;
 i=webholt@gmail.com; s=20261029; h=from:subject:message-id;
 bh=tUyiaMMBeUz6S7i+uM6ZH5QfFri3BkMDNEtHe12QNXk=;
 b=gXAey3Z+HDrH1isuAMdQNl7r8lDC6TOnMJNOSwYlFnMnRg9eAOV+PxWxGKRLtLNXSkmNOHOwh
 4B3TGbTTawED0FU+8b+PXxRvBPLY/79EtGQ6JOSzFm9NpNzHDZoKrFQ
X-Developer-Key: i=webholt@gmail.com; a=ed25519;
 pk=8kq937AiLEx3pRQ9J+BUXm28cQqT4RyMTPY5dyb04kc=
X-Endpoint-Received: by B4 Relay for webholt@gmail.com/20261029 with
 auth_id=1356
X-Original-From: Vladlen Grachev <webholt@gmail.com>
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
Reply-To: webholt@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The OnePlus 3 uses a panel with the Samsung S6E3FA3 controller. The 3T
was made with either that panel or one with the Samsung S6E3FA5. The
two panels differ only in the init sequence, so one driver handles both
and picks the sequence by the compatible. I can split it into two
drivers if you prefer, but I don't see much benefit in that. The
OnePlus 5 also uses the S6E3FA5, with the same init sequence in its
vendor device tree, but I did not test it there.

The model names of the panels are not known, so the compatibles name
the controllers.

The last patch renames msm8996-oneplus3t.dts to a dtsi and only moves
the panel compatible out of it, so the other patches for this file that
are on the list now still apply with git am -3.

Testing:
- S6E3FA5: tested on a OnePlus 3T (display, brightness, blanking and
  unblanking).
- S6E3FA3: not tested yet. An older driver for this panel in the
  msm8996 mainline fork was used on OnePlus 3 phones.

---
Vladlen Grachev (4):
      dt-bindings: display: panel: Add Samsung S6E3FA3 and S6E3FA5
      drm/panel: Add Samsung S6E3FA3/S6E3FA5 panel driver
      arm64: dts: qcom: msm8996-oneplus: Add the display panel
      arm64: dts: qcom: msm8996-oneplus3t: Add the S6E3FA3 panel variant

 .../bindings/display/panel/samsung,s6e3fa5.yaml    |  72 +++++
 MAINTAINERS                                        |   6 +
 arch/arm64/boot/dts/qcom/Makefile                  |   3 +-
 .../boot/dts/qcom/msm8996-oneplus-common.dtsi      |  23 ++
 arch/arm64/boot/dts/qcom/msm8996-oneplus3.dts      |   4 +
 .../boot/dts/qcom/msm8996-oneplus3t-s6e3fa3.dts    |  14 +
 .../boot/dts/qcom/msm8996-oneplus3t-s6e3fa5.dts    |  14 +
 ...sm8996-oneplus3t.dts => msm8996-oneplus3t.dtsi} |   0
 drivers/gpu/drm/panel/Kconfig                      |  11 +
 drivers/gpu/drm/panel/Makefile                     |   1 +
 drivers/gpu/drm/panel/panel-samsung-s6e3fa5.c      | 325 +++++++++++++++++++++
 11 files changed, 472 insertions(+), 1 deletion(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261230-op3t-panel-2cdeb78d9ea3

Best regards,
-- 
Vladlen Grachev <webholt@gmail.com>


