Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4A6606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDdw+9FP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2EEA189A60;
	Sun, 27 Dec 2026 17:52:28 +0000 (UTC)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9104510E00E
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 12:54:41 +0000 (UTC)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-38abd922fc3so6998781eec.0
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 04:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798376081; x=1798980881; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ld5WiVgUbpEOLTHRAyWt8/gjqN97oAEj8s9DTk2AHdA=;
 b=vDdw+9FPQt0GTrwHp9BloNPeefzogQWWtbol1ZxnnCK0Lg8fYgpDLNVGKC5bzcQgt/
 FCg1VGLpq6Fz/o+I6crOwPCNe4kKpO7oihgO5C1kZ0dzi8/AN7mstV/iIhP3DV8VH9K6
 59M0jxyyGxz1ocaFordE81raknSE090T18z3RLZw+Qk03f/qxNRhr9KjnUferfNeivz4
 TTQAyb6kAInfUm4VlMG7GMgkRnx6jEXmjN76p+ljMegb6LsrVUYBh3Qr6qNxJdd2sVYD
 GqAjyVyI4/eQcRaDs3E/rx1lhp8xVbe2oJyS5rW9/T7vpfuF0tIY9658CItGC54SM0HP
 olaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798376081; x=1798980881;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ld5WiVgUbpEOLTHRAyWt8/gjqN97oAEj8s9DTk2AHdA=;
 b=afVElCd1nyJYE3SaOfu9yBR/j34ovBKYXSV+fHyh4Ucw3QgUjDnfuVHNW/XIc0ZoBg
 lwCUk9II1usYOMQPW3fCXU/wiuljw7ztIHpvp0DH1iNlkiYS5MBRU80tG6/cB2CMCKDY
 JlpeiqxP8HtNi6MH02A/ICbxzTpNxjKl5m3VYrLz6m9dB+Rqc6bHlIehjPJevsQ6XVGy
 2xRK0kQZ9joKAmgpkE0tlljGB1fggvObZpcpDWTdVkMJqzaSt0ppslsp9HIqI/+Ex0F6
 h2iz1qv+Yj1t7n0HlmJ7qXPRlb+oxOZc05mupKLvQd3IOp+aM/ahog/5jekXP3qThSN3
 ngeA==
X-Forwarded-Encrypted: i=1;
 AL+hErFTlw6sx26cCOSyL0KMyMRdhgRl/u3WUZ7jAWjXn8nd0PCApIBSIf5EZzmzrXBS6c/1bMfAPieoWqs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEdUlKE0baTpL80y+Pszx17s7Ky3IYF0kR5SnKB4YJZttUS5dpP
 rfn2EiPGwt9gfTtbJfrzgjnjA8hfG0S7lIHVMbqfbnF2HR8OWEzyx1d+
X-Gm-Gg: AZFdTZdsw5uwdxZEgJoIU5hYZwq/iTsDuwX1v5B96aexpwCnAJl78lPuCsyzE6zSsUs
 sit0Bctrj0jlHiJuVy/5u8lhLT5U2PI6sV9CPNND7RJrQzliz3mVDr3ufaSutXkfWTE/ZAqcmGJ
 GarvTg9euO4xt6mDq3FXqF/UgK1cuFvz+kKU3WYUjOswlXO+yUnGvQzahsYXxxuH+XOKKbHjUh2
 VCPTIZj5VvYoaTFqApwx2KJdQSzkL77KzzEULIXmGtX5Iv3t2plMceR9O3ubKjzuVhkZgTEDvvw
 trVeYJBBNSBLLrCsmDZZqarJ/aVHJHloSoP4Pe35kjPnXiJe2MmU3I518Y83tomWOKaEzbQvsEm
 QO9j3kxumhRed4tBR9vX0IsYiW0F9kSnuaM5uXuDSeiPc9upnvN82/ft4IUalFVxqdZLqt7SNuz
 w3/46MBbkI7D5zHfKz9tFUFbfmvTdV2sC7JqB2ul8FuE/dOHgZZpClLe47jnKO6MSxTqTYxT3mq
 h6TWrsvo8VOfdl95oZuPdZ4c1f9no03MPULWBXLPVIGr8PuWWNftdM39s7B/4Mdwsis7aV1iFa5
 gnBM/BB9+LkHcu7x2jabJ2kT+WgpD+xV3VOAaaNNY9I7/GSkggR/lzBV6zgKOSozUrsA+Je0X3P
 0SbKruB2IQ3wLDyrGHGZIh4xf21BbzDuBGl5RbC8VD8gNe1ZQO4qc5y8PfPRD42MAk65P/0+qn1
 scEqj+RpN6XzYxeimudezJsSFg+XaFnfA=
X-Received: by 2002:a05:693c:41cb:20b0:38d:2963:b845 with SMTP id
 5a478bee46e88-38d2963bdafmr8295158eec.31.1798376080535; 
 Sun, 27 Dec 2026 04:54:40 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2c04302asm26284273eec.13.2026.12.27.04.54.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 04:54:40 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Douglas Anderson <dianders@chromium.org>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] arm64: dts: qcom: Add HP OmniBook 5 16
Date: Sun, 27 Dec 2026 18:24:28 +0530
Message-ID: <20261227125433.396-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:52:27 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This adds the HP OmniBook 5 Laptop 16-bf1xxx, a 16" laptop with the
Snapdragon X2 Elite X2E84100 (Mahua).

Tested on next-20261221 with [1] and [2]: it boots to the desktop with
the panel, GPU, keyboard, touchpad, lid switch, battery, Wi-Fi, NVMe,
camera, speakers and microphones, and with USB storage on the USB-A
port and behind a hub on both USB-C ports. Touch input, plugging the
charger and suspend (s2idle) were tested on a 7.4-based Qualcomm
integration kernel with the same nodes for these parts, not on linux-next.
The version that ran on linux-next still had wakeup-event-action on the
lid switch and qcom,uefi-rtc-info on the RTC; both are gone since.

Runtime dependencies, none of them needed to build:
- The panel runs at 2 lanes and 2.7 Gb/s and stays dark without the eDP
  PHY update [1].
- Lid events need the PDC mapping fix [2].
- DisplayPort over USB-C needs the DP PHY series [3]. Without it the link
  trains, but the monitor shows no picture. I have not tested linux-next
  with it.

Known problem: on linux-next, a full-speed USB device plugged directly
into a port does not enumerate. It works behind a hub, and directly on the
integration kernel, so this looks like the PHY or repeater drivers and
not the device tree.

Not described yet: the embedded controller (driver under review [4]),
Bluetooth, the headset jack and the video codec. The RTC is described, but
HP's firmware provides no variable for its offset, so it does not keep the
time.

The panel binding in patch 3 is for the display maintainers.

This series was written with the help of an AI coding assistant,
from the laptop's ACPI tables and Windows drivers. I reviewed it and
tested it on the laptop.

[1] https://lore.kernel.org/r/20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com
[2] https://lore.kernel.org/r/20261215-glymur-espi-fix-v1-1-a2681f511ba4@gmail.com
[3] https://lore.kernel.org/r/20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com
[4] https://lore.kernel.org/r/20261216215233.1962-1-theflyingrahul@gmail.com

Rahul Pon (4):
  dt-bindings: arm: qcom: Add HP OmniBook 5 16
  firmware: qcom: scm: Allow QSEECOM on HP OmniBook 5 16
  dt-bindings: display: panel: samsung,atna33xc20: Document ATNA60KJ02
  arm64: dts: qcom: Add HP OmniBook 5 16

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 .../display/panel/samsung,atna33xc20.yaml     |   2 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 .../dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts   | 609 ++++++++++++++++++
 drivers/firmware/qcom/qcom_scm.c              |   1 +
 5 files changed, 614 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
prerequisite-patch-id: ece1045d15b14976b5969e11fca4b4d0d15b95e0
prerequisite-patch-id: 52091e5667909d30bd861a83f75782cf8fbb4ef6
prerequisite-patch-id: aad106ef5434bb75f4489379406f735c7399880c
-- 
2.53.0

