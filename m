Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CA6606A325
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 04:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8kpkyDH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49C3710E281;
	Sun, 20 Dec 2026 04:55:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D72D910E1E9
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 04:55:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B458344F01;
 Sun, 20 Dec 2026 04:55:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797742516;
 b=wePWDB1latBwxfJL4sFpEmupTYE/iaLbCsX4GmjxaMnobz93C4N4d9ixx9OgLMn2ucEX
 HJSkGPa9WS5MUHJiIQv/1dlmsVKdzFo05OxF/fqQGv2EDW6h8zAl9P0kIZBAvtFEHtQPI
 SGrASLjxub/2E4l7L+pV8LNKOg/cc+TP4GA+3P8XBds96WkPmgsraCeS6KUOi81eCPeAh
 NfwU+cfvBWxDRWlyWscG8WhxV5CjOSL6uf2Wj4krHfZaSW9rnpF9xPqRJJT3Xgut8aGAw
 Pa1X0H4Z970JgWuXLejIRmafU7J0aH/FSOqoJmXP74IaiezK2ofEHro8gSU2/rtpqRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797742516;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Bn+ErbM748Br5quQRA+D/pgrzCPgeHRDtWviNDzJo4E=;
 b=aOJgXrN8zteuWS3uRbek2T/m44cj0JpIJ0Kkv8L5SqDdatPwlEmzGpKHtAKH4P6Qie0v
 n8V0jz+XRtzVZDx7dDCPYmY7O91SSIlL6EwBjhC5YOuUmyIoMEB8O7YTjMl2N26LFDfAT
 0Vr75oPK70X1LCrkxpnPcJZRaaG5wkFi0vemaO4wsX+fWabxXl44YLkIrQdAWg5+mZQie
 RfDbSGOPz+gFiM7ijoqqRFCiSSjaeY+Em3HmLPeFlbVUfwo3cp3frC7FuioQSWwnKsogF
 R6IyqjfSlm72lHxP1uG3aElFR2p2zXnIMuYWegPuuTppgHyUkFdcIZ88Ivmg5c1YIcA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 092D51F000DD;
 Sun, 20 Dec 2026 04:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797742516;
 bh=Bn+ErbM748Br5quQRA+D/pgrzCPgeHRDtWviNDzJo4E=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=U8kpkyDHMeA7HUPWxFEdwOz1UJYZ61VuXlGEc8UB1TePqCuaoCATu/ByzOq5XD5hl
 1xn+PxV/iclPV4MqDxNwTl9hVpuQsaO1RpvLMbWD3KHw7hwNIph4/bI9CbFLEdGTl1
 NbPEXvwR+9ARiy54jOGFP6NmZxK1JLiH0HsGxU2apXu5SL3PUhNxqXl0IwObH2pEn4
 5as5pN4MNOvRZoaQNKn1tMFVVrdv+VdBxej3Goiw/BGVPeNgN+JG5qphGt2ZKqsL1n
 qNhxLgLDCp+G89+RBZXPBj4ZjzuLlBUlcxTwr/91DooszS5N7Sk69165C7YHn6cb7k
 iXWn3aN61xMfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8A5B455B12;
 Sun, 20 Dec 2026 04:55:15 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay
 <devnull+azkali.limited.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 11:55:15 +0700
Subject: [PATCH 3/4] ARM: tegra: roth: Add the panel reset GPIO
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-lg-lh500wx1-panel-v1-3-e4a5719727f0@gmail.com>
References: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com>
In-Reply-To: <20261220-lg-lh500wx1-panel-v1-0-e4a5719727f0@gmail.com>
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
Cc: Svyatoslav Ryhel <clamor95@gmail.com>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-tegra@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797742513; l=770;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=arcgl584GL5zFlfOvsvFsSzbXrwJDKZxLTpymoKH5fU=;
 b=7Ih81TBTUIynmGu0wZwZ77Z85HTscxEm39uTBiqHCQPcZpLwxX3XsDApzVP77ObYz9YjxjFHv
 QYO4oa/p/nQDPMnn2vhqQl2b1BIGXc3iPFNMGCpFnNgB0S7GZBRHRFW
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

The LH500WX1-SD03 reset line is wired to PH3, as in the NVIDIA
downstream board file. Describe it so the panel driver can reset the
panel before running its init sequence.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 arch/arm/boot/dts/nvidia/tegra114-roth.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/nvidia/tegra114-roth.dts b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
index f48d5c37e848..c73894b3e830 100644
--- a/arch/arm/boot/dts/nvidia/tegra114-roth.dts
+++ b/arch/arm/boot/dts/nvidia/tegra114-roth.dts
@@ -45,6 +45,7 @@ panel@0 {
 
 				power-supply = <&vdd_lcd>;
 				backlight = <&backlight>;
+				reset-gpios = <&gpio TEGRA_GPIO(H, 3) GPIO_ACTIVE_LOW>;
 			};
 		};
 	};

-- 
2.56.1


