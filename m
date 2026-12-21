Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F384606A6B6
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 17:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5Goe7Ay
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A319310EE29;
	Mon, 21 Dec 2026 17:54:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 438CF10EE34
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:54:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B8F586272B;
 Mon, 21 Dec 2026 17:54:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797875646;
 b=nn+xRALzkde0069Ol0mEiRq7FEwNZLP+IeBQMK344FE4cCYvLHxWKBWKlULh9qicxQPS
 b8+RGypdXMYZkAvCvKzrD92VTtKkadSgTDKLMzQYQgzDaxLlPhYT+cQ/tkF8tjpYMA4Ch
 1dG/ZQEp/mw7BmbJJJw2eoRQBgP3PXKavqJcAE87aUV/ijo7sDdsSTA9UtW/kbAYcEmdg
 pk04lTgmlslf6F9SwuPHi8AueOTgx3W8W7ZT8Cjv6msAj6Su9qUTveK6pVRspm3voeO2l
 uR5alhC6h8sEKlgNiXaV6MpAHh1R3rlhuDvH/00o2HMFHRldJWLbzNqmr/swDhyVMJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797875646;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=ueXw+S+Im84kbgj+K2T99cXYChJ9d+4TrIIrWYKfm6M=;
 b=XZ+StrS7xhDa8Mc9c+gCTByuNORmC0UKQluFtXjMdpK4y8v5WbooPptHIpPXV51dJSAH
 szeHR/MQ2h4zDnz52RyPATjgrcIixKVWwK8rNXmq0Mh74VwKIa0ManutgXfnmxCrrXP0B
 6WO7OEGl1PWwJNeIAVClY4aphJa4l6VcjWiZLAio8/1FKqwO+DaTohduaP551y6CXh7+l
 bygbQZAV0vGSH11FKZFUgiHz1qAlSeWKt1enqoROvmPzSW/Jtsij8dVokX63wIBmOKLhU
 p9AOPBXe70/wgeEyCzMg7oZUR09K+s4tn8IM4bNFTTtFSWEhWRktyZLgWs0kSACdp4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D18221F008B4;
 Mon, 21 Dec 2026 17:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797875646;
 bh=ueXw+S+Im84kbgj+K2T99cXYChJ9d+4TrIIrWYKfm6M=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=b5Goe7AyXJZqEQfDBc9Ucy3PMrYJazF8VtAXGu6WN3dAGJzj2Lvy9oIcXFQs3bzJP
 QzxAxMDMyTixEAMEKO3QR+3xYXRD8mLNl37DYG+YuyDGEjECrmoWtHKHwyb9oQOf43
 /C9eEBYZg12I+feLdW6IkjfB73PhQQ3ERWQSIAD094FCsctDaHtJerckakM+zHNIhv
 CCqID+z80wqZnhA4igPfJiKeiM0rhVsaxk4bX6oOhCkeCcZ+XU8zDVxxhfZ/yttPII
 HvZkhXHIm+9Fkyg9yO4+wq8P5GOzpjNVB26ATvCW5X1qVBVtQhXgBsuOglRXe4oRMp
 GnNXZYL5kZHjQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5D511563E1;
 Mon, 21 Dec 2026 17:54:05 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay
 <devnull+azkali.limited.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 00:54:06 +0700
Subject: [PATCH v2 3/4] ARM: tegra: roth: Add panel reset GPIO and power
 supplies
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-lg-lh500wx1-panel-v2-3-6d3c57df97a5@gmail.com>
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com>
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Thierry Reding <thierry.reding@gmail.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797875643; l=1372;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=nXmzTrJNVSs8cU6TFSuMOeB/Xq1wCWmFRm07EkucXCI=;
 b=sqprB1TiWIutpo2XgKzr3D82EcWHkKjPTY9LH8X9FEsUe96OwZKMZDHfAvfTR/MjNLfHVNf4p
 qG7UhfEyXqzDdNjcxB8AdF+GpCrhB0Fbtn4vdVmUPohhw5ltiIJWIBH
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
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
Reply-To: azkali.limited@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

Update the LG LH500WX1-SD03 panel node for the dedicated driver: describe
the PH3 reset line from the NVIDIA downstream board file, hook up both
vcc (1.8 V) and vdd (2.8 V) supplies, and drop regulator-always-on from
vdd-2v8-display so it powers down with the panel.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 arch/arm/boot/dts/nvidia/tegra114-roth.dts | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
index f48d5c37e848..dcae5bc66911 100644
--- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
+++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
@@ -43,8 +43,11 @@ panel@0 {
 				compatible = "lg,lh500wx1-sd03";
 				reg = <0>;
 
-				power-supply = <&vdd_lcd>;
+				vcc-supply = <&vdd_lcd>;
+				vdd-supply = <&vdd_2v8_display>;
+
 				backlight = <&backlight>;
+				reset-gpios = <&gpio TEGRA_GPIO(H, 3) GPIO_ACTIVE_LOW>;
 			};
 		};
 	};
@@ -876,12 +879,10 @@ smps10_out2 {
 						regulator-boot-on;
 					};
 
-					ldo2 {
+					vdd_2v8_display: ldo2 {
 						regulator-name = "vdd-2v8-display";
 						regulator-min-microvolt = <2800000>;
 						regulator-max-microvolt = <2800000>;
-						regulator-always-on;
-						regulator-boot-on;
 					};
 
 					vdd_1v2_ap: ldo3 {

-- 
2.56.1


