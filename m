Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7604606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 16:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejjZM1jS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 14DEB10FA9C;
	Tue,  1 Dec 2026 16:35:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E35410FAA7
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 16:35:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BDF6360D28;
 Tue,  1 Dec 2026 16:35:19 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796142918;
 b=3MO8wMbPJ5xOzivf0wN8r1MLqqqKhzPIL5PMUIIx2H8e7DybwQoP8+EzHHrPOfOHDQG/
 zQyCW6p0u7ZW+vBKqHHExb/6kdbzt+2SFmRbIh0wQ9BUG3kdxNUub77J/uNFAymfK9hFi
 j8rME7DikHwwo0FCqcnuRO0Hf8H1nR5sOc0UTYAn6fkvjTO1qQ9GTf7uVfJ48LV01l8Ed
 /BHgJwqszHiQ9HHFSgCmDlN4H7AI3p6iW9HXvB2+6KELnmOwH3GpuRVuHrUQBD6yU71Ed
 2W6tJI3CDzX1ae8Uhp4TpM0CiL21UBCAH4YDoT+ky+6S9Jw8bcJVvo5x7l5AWeSgNPw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796142918;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=nA+U05NdBea/ZqxHlRW/lhGE/nvkCsjaD/FSQHADuW0=;
 b=br8SFdXR/AeA1XLqF873JtDVpCUpwq34uL+EsD1enVCqBxU0J0WlKhrc544IGRSGR17t
 NlK/bXCRvif9WObRGtYu6LatNKy/fZXGylByAjQqe/Yjqey2jYI+rw4CJMfEHlV5foHRD
 iTG6YNe8+BNLYDIuRu44qmPmKU7nSYoK74pR9dqtg/luJ5n+CatkYmn5z+3P4DGXcvBq/
 FGE3u4n/viOKSD1zU15I7duoiV4KxdRnHHnk61glB3ZD+Tj+Q+cdjCa3u+4pycuuTar4U
 jimfGHDMZJHVeGlRJ0LEofRi8/OUTnOaDIGRXYlkC0Dgdi2KrCsXUOyixAdOZmhsEkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8B8C01F00893;
 Tue,  1 Dec 2026 16:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796142918;
 bh=nA+U05NdBea/ZqxHlRW/lhGE/nvkCsjaD/FSQHADuW0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ejjZM1jSERQmaxfD+MPLcUqgUkRnyKPc8sQeaBoTchuzqGyoLuLtjqmUwqpgc9eQ/
 iqspGXSFIseq2HuxwvQ4WC0rft7skR4EEkjf4ZzFwjvnazuj+4m2YyzGcrnwWUm72l
 BqTrtpolAqZNFGbA3xgKAIn2f8BLtxdf8Ab4aRRwypZfynGGEh4K1SPXO8tgC88RZX
 K5Eep7vc5qRQl4A+VB0Xvu3bOrsdasw+feEwfsefTRyX5OS1G5r1LOcj1Tk2S5Vfz2
 zlqMKzWvHYDVb+A8ZvhVjRRW+Wa5grzoq9H+lGe2A30B4Jisja6C25stfdEIjouCLV
 2YIOGn4l/GZsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 122084EEC3;
 Tue,  1 Dec 2026 16:35:06 +0000 (UTC)
From: Joachim Eastwood via B4 Relay
 <devnull+joachim.eastwood.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 17:34:44 +0100
Subject: [PATCH v2 4/4] arm64: dts: rockchip: enable hdmi sound on
 rk3588-h96-max-v58
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-dw-hdmi-qp-bridge_attach-v2-4-a00c3e230898@gmail.com>
References: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
In-Reply-To: <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796142904; l=838;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=b7QyQgXly/hBCdB+vkjAB5TalYjtRfOimKLF95BAxgA=;
 b=VAWt1rEzjEb/dzRjhJUPh3nfpqAGusI5E/O5c/u2OfEhJAlgbmS/pOjy8Sa/dbNOVyJ3JgnSu
 AU7FkVItD42CPIVg6+i5eD4DUnIXUYVo1TAFe60onvdhWoBgBA24sg5
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: joachim.eastwood@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Joachim Eastwood <joachim.eastwood@gmail.com>

Enable hdmi0_sound and i2s5_8ch to get sound over HDMI.

Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
index da6282c105255..5dd3f71932ec1 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
@@ -239,6 +239,10 @@ hdmi0_out_con: endpoint {
 	};
 };
 
+&hdmi0_sound {
+	status = "okay";
+};
+
 &hdptxphy0 {
 	status = "okay";
 };
@@ -299,6 +303,10 @@ hym8563: rtc@51 {
 	};
 };
 
+&i2s5_8ch {
+	status = "okay";
+};
+
 &gmac1 {
 	clock_in_out = "output";
 	phy-handle = <&rgmii_phy1>;

-- 
2.56.1


