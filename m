Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2301606A6A5
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eHMDiDgR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C19AA10F706;
	Tue,  1 Dec 2026 10:07:17 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B12B10F706
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:07:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B19E561F0D;
 Tue,  1 Dec 2026 10:07:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796119631;
 b=q05Ijf82FTVoMmXaLXOvUFz6mnrnN0MoYns1JqOJK+rIiIO1SslX4Warb4lA0Kq0sykI
 6ju0RD8YggrAzEjKOcDUBPaUdxMDVRHiFMsXPYL4r4R4q027TSSB7+A6zAvPNim/qSUVF
 qz39aES1WLQLnITh6Vy2Tx8E33nRvOhVXSF1/uIl0pEpwP6YzYKtV2jy33lQq3ulfhkbE
 /hyrtaOpJ14PLC8ZZ7QwPYoOHAevn4dbv8wKcn/cv3vjP2Mu69ntmmVZJpG065z4sKJ8j
 H4iQ/O/CiLT/YWIWDgyijmoBWGU+R862uZQN3Q3ZFnXRES3xoLVojITVHJJ80wbKAtA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796119631;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=dEu0agXPM2ZfWwu20qWG6V6MmRNf2rzbpXdovFUyal4=;
 b=BAWppoZA4KlD/+OXtofkvMmpXFelwQG6zAsbjs7lUiTUrdqgL0kw0hYlbDrdq+EdPvlC
 nYMLlQvznbdRX57WCnyr2RFpfJsimyshC2+HvpiiybZ11j7v70P3ttz4OJuClIyBo7E9p
 tKExrG1fxFI7Z7YDplXDlqQMiMkebOKAw0HmlVRH09ccnYdeFOKk4xqqDj+yaVtGzXjw6
 oHTjDqMT3kQv5MmAJw/79fKyk/tmZgEloZ1TdDBudSDIE3Wy31CNK3FpEL8ZHZfyvdIbq
 4ZR5wJh4NkPS6P3g5l0uAwaffdRlI51HqbDfphRO8ojXFWnH/Z3+bbUkT6JFLW12yaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 695BE1F00898;
 Tue,  1 Dec 2026 10:07:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796119631;
 bh=dEu0agXPM2ZfWwu20qWG6V6MmRNf2rzbpXdovFUyal4=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=eHMDiDgRvvbbgHzNoU7TrVRbkct3CBl3bFYvIlKoda9p9ihmZFJLuuycGPzuimDN3
 zvniMtcLw8/nmy0D1q70WgXAP0eOSWeoY5ekCOZqLxjIEpT5Nxqhg2/EGE6IWG84RG
 jkpZ3ipzh4gTShdST7DZCWDLJq9/RvJMFL8dKlseCjAP4L3LjqM4EaTneHfzH8c/OS
 JXOvlzznq9iZQAmpB0qHV+N/2NI4PxxiWEgiY56/26ANByaIpiVHNkOqMxSuUjVoxv
 spweWpPzYTJ0wnXd+9wg2amhuke2UnFT2Qv1D3zjXlTG7Aiwq/s0PGDPLgKRaDBjVI
 mrLD5ROou9zPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id BBA1F4ECD2;
 Tue,  1 Dec 2026 10:07:00 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Subject: [PATCH v5 0/9] Pixel 3 XL display panel support
Date: Tue, 01 Dec 2026 11:06:57 +0100
Message-Id: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NTU7DMBCG4atUXuPKnvgvrLhHxcIZj4kRSio7j
 QpV7o7TSqVAlp80zzsXVignKux5d2GZ5lTSONShn3YMez+8EU+hbgYCjHBCcsxjKb2fsOdHP9A
 HFwbJedPGzkZW2TFTTOdr8vB62+XUvRNOa2e96FOZxvx5/TnL9e6Wb0H8z8+SCx7IUKslBN+al
 3RO0x6/2Bqf4ZGrDQ6VCxc02i5aiPibN3cupXAbvKnc2RAUoYoW/3D1wEFvcFW5BOEDake2sT9
 8WZZvI0y9zn0BAAA=
X-Change-ID: 20260801-crosshatch-panel-06ce8a69fb7f
To: Dzmitry Sankouski <dsankouski@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Marco Mattiolo <marco.mattiolo@hotmail.it>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Petr Vorel <petr.vorel@gmail.com>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2631; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=kAuz2mLbOy+S73vQLuDKiC7jeHH+97r2QC3dpPLA5zg=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrDpxDI8bmQ94lqhIFgBS5nL6lOdSUFtIgZVBNc
 +c4HUML8LeJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaw6cQwAKCRBgAj/E00kg
 cpL6EACuLPMLNYo1PNH7qGR6FWTBKIpcw+0/4P0JR+6QttEwLPOXpriIPHqdhIM/YVwXkoUuK9z
 89lgaOZgiwGdlFq43+jbVQYQm81+EEnwd259TKCYbVdwcyihA8J1tylAcLjPyUHaSUW2BtPfXJn
 IZxl1M7mVQXRYEbVDhYmQHPUx2Yg8UtwJ9dN5fZ+rehmwxHrXj2Em8iXQiWLG7BnnVyn5HJLC3t
 NnKLgdym5mIf3TB2udQn4tPf3nltqaLCR+nP7AmI6lPOB+PN1pB1HLiCFdTGGaR8SM4YRgngr/8
 b7NCqpH/6Y4SKNvNzDTJCeHW5Xm4hl10czRWPjemdCPXGZw9KiTew1uB7hLyBfuPr8Q2/v3pu7S
 4Jk1YE0VxvZzPogh9SpjyWgbA1dnYeNRqTr50qclKCAbfAmjri+WEFeok3sa6oKNmFok5s/vfaE
 +VxC8F44zHCDg8CZ1U/7kCYYTf3HdoN213H+BqY771dlMBn1LYsVu9nzeVgp8JcXx/myxjw6gev
 Nn5NSIbLaEVTUyKQgUsMvhDZrJcMnmQ9DEZJuzoMTWtF6Zwm8IPVNdCSqFL93pzgvFRy0E8T8M8
 n8bfvqro/Oq0mZtzDnothNPejCWb5ZBMH2Erjt4+EVW7SYSJZQbNUWWqYP0fMLUSQI0LYL5X5h2
 G1UQrJe3V68Uadg==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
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
Reply-To: david@ixit.cz
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce Samsung AMB630QY01 (Google Pixel 3 XL) panel.

Includes refactoring and improvements to the S6E3HA8 DDIC which is also
used by Samsung S9 (Korea version).

Patches 7 and 9 switch to the new compatibles, so they must not reach
the qcom tree before the driver patches land.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
Changes in v5:
- nit: const -> enum (avoid changing the same lines twice). (Krzysztof)
- Add R-bs.
- Link to v4: https://patch.msgid.link/20261125-crosshatch-panel-v4-0-120adc58e737@ixit.cz

Changes in v4:
- Entire allOf goes after required: block. Now really. (Krzysztof)
- Improved wording of 1st commit. (Krzysztof)
- Link to v3: https://patch.msgid.link/20261108-crosshatch-panel-v3-0-87dd4ec4f7cc@ixit.cz

Changes in v3:
- Entire allOf goes after required: block. (Krzysztof)
- Expalin dt-bindings changes more explicitly. (Krzysztof)
- Dropped "Really assert reset on the failure" as requested by (Krzysztof)
- Not addressed: "No, this is wrong. You just broke all the users of
  this DTS.", due to non-existent usage outside of Linux and DTB for
  this device being shipped always together with the kernel.
- Link to v2: https://patch.msgid.link/20260924-crosshatch-panel-v2-0-08d5c7bf72fc@ixit.cz

Changes in v2:
- Rebase on top of next-20260923.
- Cosmetic fix s/Cosmtetic/Cosmetic/ fix in the commit msg. (Neil)
- Link to v1: https://patch.msgid.link/20260920-crosshatch-panel-v1-0-de6e9512da96@ixit.cz

---
David Heidelberg (9):
      dt-bindings: display: panel: s6e3ha8: Adjust to reflect the DDIC and panel used
      dt-bindings: display: panel: s6e3ha8: Add AMB630QY01 panel
      drm/panel: s6e3ha8: Introduce AMB577PX01 panel compatible
      drm/panel: s6e3ha8: Prepare for supporting multiple panels
      drm/panel: s6e3ha8: Correct the polarity logic within
      drm/panel: s6e3ha8: Assert reset GPIO in unprepare
      drm/panel: s6e3ha8: Add Samsung AMB630QY01 (Google Pixel 3 XL) panel
      arm64: dts: qcom: sdm845-samsung-starqltechn: Update panel compatible
      arm64: dts: qcom: sdm845-google-crosshatch: Add display panel

 .../bindings/display/panel/samsung,s6e3ha8.yaml    |  52 +++-
 .../boot/dts/qcom/sdm845-google-crosshatch.dts     |  60 +++-
 .../boot/dts/qcom/sdm845-samsung-starqltechn.dts   |   4 +-
 drivers/gpu/drm/panel/panel-samsung-s6e3ha8.c      | 304 +++++++++++++++++----
 4 files changed, 354 insertions(+), 66 deletions(-)
---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20260801-crosshatch-panel-06ce8a69fb7f

Best regards,
--  
David Heidelberg <david@ixit.cz>


