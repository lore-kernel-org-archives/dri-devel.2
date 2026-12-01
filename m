Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB78606A32C
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O8vMWBZm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEA2610F71D;
	Tue,  1 Dec 2026 10:07:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 037D610F72C
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:07:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D96BE42B74;
 Tue,  1 Dec 2026 10:07:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796119641;
 b=BUadeCLERs4cK0LAvEmni7l9U2rv2Uollhjr8LHRTGgSMKdS3PXbAbgMdRkank42DsRR
 Iy+QFKPUqGIm5XsuK1WgMZXcod2lIyrI+IG/JXvcVTag0l+Qf1ZEu2XaNtsfS/DCs+pIT
 n4WPnGT5nofvSjAoDmS41TWJYxSmVEV3LUf/XW3DpqFnIiWURSdPHsauP4cc5RDgh99k0
 5jtz1TXN2j1wqTjQm9VaQ0ti/XxU916lEIofK2DEQeOLEnLsG/QWmhbt5nGxv6CadtjIV
 LYrkgYMK+i4XKIdZdPgeJE9t8UEJIwAiAgkl+nwDh2H1yJWehrW2xSy58xFBftSd+SQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796119641;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=vzJcLx+SQa2Mzs4ezZQYK9idTcUYGwX4LPcGJ4IS7QA=;
 b=E2Vs/YtDO+i+7Ru774TM+B7Co0Ph+6ADzIR4Y4BZQuFC70Ol0bWSxy5wYjIim6dGDas6
 Ib4FS/gX9lWEPWMlw45TmB/DUZfLWonPi3tXGsYBx7Qh8iRrwNifsaEYBOdc5QdcCsIvN
 pYAnR+1bcxm0cUVKfkqbIYnuOH0hTipaXLuHpG7kX9AtRjuZ6BcppIoR6sauQnuYBzhIw
 deyv1LRAUKmAD4N2srZwbwhIWZJmMNjZyoiMGr3zxu/HdTbncuemwiBdzIDQcSL5Ig7pl
 khgiAXsxZRlIqk3uqPoHoNwyVP6HEa2+osIH4rP0wBukPYf+nqZ3+Z7r+aG2gHHp6mQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id F1AEC1F0093A;
 Tue,  1 Dec 2026 10:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796119641;
 bh=vzJcLx+SQa2Mzs4ezZQYK9idTcUYGwX4LPcGJ4IS7QA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=O8vMWBZmlpOJJH5v2y4FalIIiivAl2ndMSW1thxkb+GOCbEtkKqAbS9wvJCFndRek
 liK/B/dF1eIF6yKpzH07mVgPOQ9HfEK+6f93oz5EQidxGq26iW18QIguLGkDE4lqP1
 DOXW30XLxKCJk3co9o9G4l3XIn20VF6V/a0787KXnxwj3VU+60CWxaQlV427KrmZJT
 XmA7nN5hPh0lt0bflc9LJEO9+W2fw+9Vg6lwg0U/VgDdTHpC6OxU2UWR0tB9AdKlWA
 GQS4dnnbpVsb5rCb39uet+MJRZPpXFwu7SrcTtiESzqZj/FOJhBKL0jsPN8ZW924xU
 AUu6d0WAXdfXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0BD344ECEE;
 Tue,  1 Dec 2026 10:07:02 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Tue, 01 Dec 2026 11:07:05 +0100
Subject: [PATCH v5 8/9] arm64: dts: qcom: sdm845-samsung-starqltechn:
 Update panel compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-crosshatch-panel-v5-8-fe5a8c0a7fb2@ixit.cz>
References: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
In-Reply-To: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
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
 David Heidelberg <david@ixit.cz>, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1497; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=mkxVrIpbAVEtMAGbgohHi1tEOw9U/nu44YtOaqkhOKA=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrDpxDE5dsuTbWRgXR9YYCdGy6V/zpUsaiGe6Wa
 kwi/fzdG3+JAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaw6cQwAKCRBgAj/E00kg
 cjvcD/9i2/Ab9A0eOMJDNOfnzWW7/U0LyDfqfsudb54rn8MKE4TLT84WIscjMdhb5gU5FHkezvK
 GlUdAShufE08xCOQdNM8xAcoGzqRyPpunsApQOOZvGjrPlLcpnTdeIojy1zhu3AywpHu4Z4Uz3j
 mojA6yDgyJHQE1WN6Pj9n0MP1SK9O7Fupmlsov4IWf8D+ckmgdW2up8hecoHvsojvYKEJXYi2br
 P/fbgNf6yo+99gKosu/JWB9FiShacMIrLqlZfGz1ZQb+QDrb2JVUresW8n+vG0Z2Nr120ZKByuN
 XR0+XKto0eU9WqeQJ37f2sr1Sv+MmgrYI0KIVQh8QxPM9+dohmbAi/Kp60lgzZuN0s3/SAMvGev
 qbHNNNjW1dcOnj6KNXOZG2aHthDhxgTq09pGmW5H23Tdq+Qs2t9vbfojyZCmDxGK+nMybZZj7q9
 Iz/UWCwbg3QNcsE8oiz+FsA+C6OY6QuHir0/zr1LF2Tg6nfYmPj62+SdjdTKvS5zHXcj3MpNo3C
 TowTkJ7DEs3HkQnbj5w9XSjs10eJvWQzGfDEs9oE33yktnh50IkYXBHqFDOF0DJEtURSyern31n
 lEpecwVDG/552cmL8KH28MArT7ypS5eUt00JP/mo68vE0Koxrl58cBpukzt4b8z8yGzhA0vnsWJ
 HgaCvONOgmsrJzg==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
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
Reply-To: david@ixit.cz
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: David Heidelberg <david@ixit.cz>

Original compatible describing only the DDIC used, but omit describing
the panel used (Samsung AMB577PX01), which we have no way to detect.

New compatible allows without breaking ABI fixing the inverted reset.

Reviewed-by: Petr Vorel <petr.vorel@gmail.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845-samsung-starqltechn.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-samsung-starqltechn.dts b/arch/arm64/boot/dts/qcom/sdm845-samsung-starqltechn.dts
index bd59f1dcd96dc..c156ed3733b4e 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-samsung-starqltechn.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-samsung-starqltechn.dts
@@ -262,23 +262,23 @@ &mdss {
 	status = "okay";
 };
 
 &mdss_dsi0 {
 	vdda-supply = <&vreg_l26a_1p2>;
 	status = "okay";
 
 	panel@0 {
-		compatible = "samsung,s6e3ha8";
+		compatible = "samsung,s6e3ha8-amb577px01";
 		reg = <0>;
 		vci-supply = <&s2dos05_ldo4>;
 		vddr-supply = <&s2dos05_buck>;
 		vdd3-supply = <&s2dos05_ldo1>;
 		te-gpios = <&tlmm 10 GPIO_ACTIVE_HIGH>;
-		reset-gpios = <&tlmm 6 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&tlmm 6 GPIO_ACTIVE_LOW>;
 		pinctrl-0 = <&dsi_default &dsi_te>;
 		pinctrl-1 = <&dsi_suspend &dsi_te>;
 		pinctrl-names = "default", "suspend";
 
 		port {
 			panel_in: endpoint {
 				remote-endpoint = <&mdss_dsi0_out>;
 			};

-- 
2.55.0


