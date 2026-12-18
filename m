Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7A260A3817
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHXnk1jO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC054113AD1;
	Fri, 18 Dec 2026 23:12:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 05C1510EF33;
 Fri, 18 Dec 2026 23:12:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EE47345638;
 Fri, 18 Dec 2026 23:12:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635538;
 b=rMYeDAt4M7ZpRa4tse+hY8MANrUMwT2ZumszNkTcCKZtllA83FTwAbG0a4R3j56Fzbnd
 KRbtVv5W9KW6rhXiLI6Ws4uKuzvQoxgau46G2Et5R7NpsHEixysPWGivPiho+TY4QR+aV
 bDYC7LoHtgxkuDxUj1KdAXpB2gMpWOUi6BBO6ukBl/3AOUI+GS7JRdutYBwDFMzSytDHL
 y9Gz3o31i10bTXVM+2krw9r4u9ixdxrweHfVErdXDwqmtbD1NyvS9xcpp0FAC6dK519HZ
 qsZQ4E9nRSUbOt5fPS7R13h5NsBJ0z5x7CRXDAaTH5OHkSw/aJENCfzMfkQjDzrVEIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635538;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=s+B+LWHMLNIAqK7wGMk+W/r0rwzyXkqGM13WmR1T/vI=;
 b=WJKCjLVbmL0JsocEcyUDBvu4Mm5L0SxR8tzkS90ADNFTkk+GC3MTqiFK4k9B0xRMa1ld
 IzKtOGsWHeOs+7DMMFJlHjlg5J5hygSxPRLH0geh+16MaMeSG9Y04bKOxmx7U2mHkE14X
 QIufY0Ha0VQl5QaVejPyRW3R7h/XjNaA5HRke/k9fYMRrDuFxY4U8bSnlYYGUIyCmOVEp
 RbuFsxcWiPQJgwZQ1PSe6okJxJP5XGlxI5EzOglcBCSZxORegIiKPP1GaxWXgjAMD0E6T
 ycPko78rjhJLxUCcbiRPyElHEk0Z1sUPFSXLoYwpRpZ1izFLcCqU4xGYgZXrkpy5fWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id DE63E1F000D9;
 Fri, 18 Dec 2026 23:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635538;
 bh=s+B+LWHMLNIAqK7wGMk+W/r0rwzyXkqGM13WmR1T/vI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ZHXnk1jOS4tONYa+lEB2TNMWhpj5t84h+pvIpQgMgn88vfBlz41sk/IDLBsbcg4JZ
 s/VDAdkoa7zOHd/HB2I+qinShf0iQi2wIHfAkM1al45HV/gYdbTRK1lVYJT0zpLCgl
 Urd40iBj3nV3kICq8Jf1HFYMdiNS5j6ek1QR7uMuufq9n/rO/PCV8rDFmki2BJW+0O
 32bunEwtAL+sOHQ7QdoUr3TWsHDEjkFMWEF7N037CXRtydAdZBOikQOAoFEwm9z/lU
 dJael6Gybi47bTO5keX5F01QvAfNDvcZKAa2mKL1i8sLto/ENbnIxYNl0J+j+1hZ9i
 GK0/XjQeOfsug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 70AC95555C;
 Fri, 18 Dec 2026 23:12:16 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:36 +0200
Subject: [PATCH v16 10/70] dt-bindings: mfd: syscon: add the MSM8996 APCC
 global block
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-10-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=983;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qLxAPvJ0EpGqyBLpyvRcbXuuq2tiZ6yUV2qnKHUKSEM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2oOk3+zZO+XbTqZcLZArmFQD+F/0EduRjTH
 aNLIFEuw7qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9qAAKCRCLPIo+Aiko
 1QNzB/0TgB1sTklroTzH+wRnZ8CnCjyiDucDOySZyeLs7pnicqBMwxBxWT3BjRG88MJ0V+kjfMi
 NnXuSbiDVC2nUG2LUhCX84sUNaaaxpxIDlD4kl+WC0+uNwunPPXQzEFSy4X/RAwUwJReEy5t9pd
 IGgRLnk10Ywq01/uv/Ruq+PXfaU4njAmheqRNcq+DQ9PxqRCHgYy7lzAwZwTF0MineMmHaPpaJ1
 uwDllyeo8NmHywemUV7FmhHpFLeOoFvIRLar0z+kN1hWgkVaFen6eQGz5ha7bneV3h66Rxywi5o
 LvEh6wd6Fm8YVRR7cnQSOVSNdhzpxxOyOJZqkZ+PB1kto1DX
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The APCC global block of MSM8996 holds the array power mux and memory
accelerator selectors of the CPU subsystem, which the CPU CPR switches as
the CPU rail crosses their threshold voltages.

Document its compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..4be7edda3ff6 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -115,6 +115,7 @@ properties:
               - qcom,apq8064-mmss-sfpb
               - qcom,apq8064-sps-sic
               - qcom,msm8960-sps-sic
+              - qcom,msm8996-apcc-glb
               - qcom,msm8996-saw3-cbf
               - rockchip,px30-qos
               - rockchip,rk3036-qos

-- 
2.47.3


