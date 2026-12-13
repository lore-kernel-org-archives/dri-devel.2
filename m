Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E77A606A33A
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ClhGCblu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1D8210F8BE;
	Mon, 14 Dec 2026 17:24:55 +0000 (UTC)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com
 [209.85.218.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B0E1810E57A
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:26:14 +0000 (UTC)
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c55435ba668so374003466b.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797157573; x=1797762373;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uq/hu90Trx8agYlaY57WYUWoRlUus3HC3TNu0EGI/k0=;
 b=ClhGCbluUegYkbfjzbHjPwhTuNWUHmRz1qQnp4yWEEDG05OPNW4PLcF6T640QJddZ8
 qRqT2Fw9pYCOwqkZytrtfAL5DsIJ0VpeCBy8h+Hssq555TwFvtuuTm0pZzGEovsxehdS
 CX3WpQYum5cVEa+ITcunJ2U25hL54dJ1JMqDKFFuxF5HeBAu3r0PA1mh2A2YSZZ5d+xS
 J7PPT4v6Q1xiGTECd5QD/EHEpYDMNUVpkKUq4x9D5IpM+0k4QnUBBtHI6JhuFRap4G/l
 y/jp9spM5I/2+//eHcsLcx+7z7jRaG9lBp6d8kF4A2r7dF4yCEu1welZUFSMlsKY2jMs
 Rnmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797157573; x=1797762373;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uq/hu90Trx8agYlaY57WYUWoRlUus3HC3TNu0EGI/k0=;
 b=QvZBirUMb3nr+rwzo+pETPX3+6xW1mbQF93c88/61k+pjzKHSsDVQ0+kMOUD8hux4e
 7u9Qelf4AcU/rHOeTQjMQknuP+MxEB++gNcrBOcQyDeBvUgmgfYLwYAT3rYhHG4KZijv
 to9D1/3AtTUfk4/3FdcpzW/6t+MXVMbFtXSci/bLgsID4qx20YDvlVChCRe5/8CA60nx
 8sIe2+dJ+Iu36dsmRjUl6Mgx144WSRtGRW1S1jLGPdEP7+FWg0AKhlIGAnsJ2f/5J4XW
 nahPJZOuhNWLFOh7TemicWtzrl12uajUXmRJaR+3KxTRD7NWXgjecwPKnl4fcNJwCh0e
 J8LQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFXhh92AMmd2mbUdelvavfo/D+xQmoDZcaN5uRynmwOicRaQOHOkk3e+xyaidBJTPz/0AP8dyZtVY0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+lFZbgqGurXGjCfFXqY5ESLXAZbYxkIpN90DftmHm0dPFipo1F
 Y1c2+sO3VGIt8AN2f03SfKy8ZXdP77gkf4NK3byQ0nTc7abIJKg0noOae2ML9lu/erA=
X-Gm-Gg: AZFdTZelnvHZziwWQPpkOgB/FElqQBX/BdxzMdf/QbLfMj1gWcgx5YM5e2mi2ZMXQu8
 /n8n/Wjxh3jOmnJ04MWpkybAHpuCheZuIxZuFijnfNs43ZaZtMRROqGIzZ0dK+lfqJ822x0vPSv
 BlJhxZUAF7UCQ/gRP/wYVhNsHc9JTRJXdPJx4pzu8KnvT7vzsWMwSiQEfHpN7tfHZYH7MFLhKQ6
 xsTnHPJCpsB1kBwJ9YTwensTHgnVoLlbcpZbkJRd8R6+yumGhM4TR6Kdzvd2NKELyn8q66qhZye
 ykTEXTBem+Xv/lwJ8i4JtvLA4+Duzk6b5xWt9LTwnV8hf6UAsvkUEU4ULtrHIDss2zVqIBttcpV
 ntvfnVw6vaZC1cWm64d3wddWGMKtK8l+LyVwT7px4Ai0S+ZJPTw82SaAcK6q63P2Z7PjISIQkFK
 TEO25UTlOzj3dxR/2IyB/l3ulhqxbJfeLncoyJG93P949yRPyQl3ebKodJlREwwFBgQTcobX0ie
 6P1GIgSzi0nKwWgr7cbhkHnJ8PK+Kh6JkgTi5sJ9f6CMnOT97RTzeQIPfz3tvmpJvDJ0ejx6JXg
 OosTYcobpN4Z5swAOD73e+9q
X-Received: by 2002:a17:907:859c:b0:c55:8c17:377c with SMTP id
 a640c23a62f3a-c55ed9572abmr216626066b.4.1797157572873; 
 Sun, 13 Dec 2026 02:26:12 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56017b6811sm53230166b.49.2026.12.13.02.26.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:26:11 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, lumag@kernel.org,
 jonathan@marek.ca, freedreno@lists.freedesktop.org,
 robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch
Subject: [PATCH 2/2] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
Date: Sun, 13 Dec 2026 13:25:49 +0300
Message-ID: <20261213102549.870390-3-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213102549.870390-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SC8180X DSI PHYs at 0xae94400 and 0xae96400 are described as
qcom,dsi-phy-7nm. This selects the v4.1 configuration in the MSM DSI
PHY driver. The downstream SDMshrike description identifies both
blocks at these addresses as v4.0.

On the Huawei MateBook E Go LTE (gaokun2), both DSI hosts bound and
the CRTC was active, but the panel displayed noise. Selecting the
existing SM8150 v4.0 configuration for both PHYs restored readable
1600x2560 scanout at 60 Hz. A probe-time PLL lock warning remained.

Use the v4.0 compatible on both instances. Leave enablement, supplies
and the panel description to the board.

The visual comparison used an out-of-tree board DT on v7.4-rc3.
A follow-up RAM boot used this patch unchanged on linux-qclaptops
b46f2b89ca3d with both board PHY overrides removed. Both PHY nodes
matched the patched Qualcomm tree byte for byte. The live DT showed
qcom,dsi-phy-7nm-8150 on both PHYs and DRM reported DSI-1 connected
and enabled at 1600x2560, 60 Hz. The second run did not independently
verify the image on the panel.

An OpenAI coding assistant compared the sources, prepared this patch
and message, and ran the automated follow-up test.

Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -3183,7 +3183,7 @@
 			};
 
 			mdss_dsi0_phy: phy@ae94400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae94400 0 0x200>,
 				      <0 0x0ae94600 0 0x280>,
 				      <0 0x0ae94900 0 0x260>;
@@ -3253,7 +3253,7 @@
 			};
 
 			mdss_dsi1_phy: phy@ae96400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae96400 0 0x200>,
 				      <0 0x0ae96600 0 0x280>,
 				      <0 0x0ae96900 0 0x260>;
