Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEA7606A32F
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tj3pm9gc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6564710ED60;
	Sun, 20 Dec 2026 23:14:19 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0A1110ED50
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:13:14 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso36401005e9.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 15:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797808393; x=1798413193; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wT87b28bubWHF16AKmzcf92VLuNrN0wkFoHkiIyzO5Q=;
 b=Tj3pm9gcRUVxqlkkjKo1Bm+znjHXzrsy4mOEQ5WCqvdERyzMiYTQGjsOmyLuRqzn3u
 p0uC8G7J3ynU05rdmbW3iVqaCRkhqXU72HrUR86LiSRQEvjsLFUVuzPKrtKOeYzewnU1
 xMT+ikS+tBjWqj8Ric38PqoHFKc0gOJK9r8zWUhI8U0Sf16W956+uES3jLDuJCcu4NiF
 izR/LNquErR7qMcpe68q35+qdarkcimIs97CEIbIhJlR3SyBnNt7fwsWsBOmJ5Krp5QE
 qL1Busu1yuJqvkYFdGAhJUdx0F04nbRev5ukwUQjTQRpDlbEABZ7k3/4+PNmm6vIxjxg
 jf1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797808393; x=1798413193;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wT87b28bubWHF16AKmzcf92VLuNrN0wkFoHkiIyzO5Q=;
 b=zNOoY30+df2bWUULEK4xRZgk+yb7forB8htcuhMnxohhOz8czF8GORAluRlcbT5zq2
 az+L0CdgyFzZvLPwSLrEvyqlM6Xb0ZhT+aGYjc4yFhGseEPtCE1q+Hat+h0nGtatH32U
 bowRomu02fA/CYhdeaOE3wsctl27YbvsioP+Ti+w4fkAngIYXYl/J1u2L22GCr7+9YZ0
 urhbByjnjLURn22XTLl7bdYNiD+iNPKIA+fM9SEReQMjIyAWPjzks0vMuEXKqAR751Ti
 V1U7pFvzpw1bcRkFa2v8XhM5YsoGwwvqHtMezwOwdSI3UmobmoXMo8OzVkPeds7f36Ij
 +wNA==
X-Forwarded-Encrypted: i=1;
 AL+hErHtxpYi73qsjD7T7BrF9ha41O9g64zbehUhk9HN9dzTAXo0KXQZXdoqZOQAIb2rmyFq9VBElamMRJs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGhs0JOtSMaMGIqGasaybuJanl1ZQ8xnVwKQ60IEbBnF4jtJ/2r
 U8XOxQ5oIXQQlnUtR7beunBbYAxiEvo8Quc83q116vmfvI6TYtZbEE4T
X-Gm-Gg: AZFdTZdWbeke5XErMzOYkI8qB81gqCoMalh/P4n41tbERnXdguYBZkRhjFbUFBhuLqV
 nMttLt79TlGXB7M6LzNQnMW+Box0Tlm6jBp8nCvdXIc3sjmxAOMbFjKfMK7sQ4EvZUC326B4QHf
 QcjMewnWsVICNnGROkq4pcZyclW8SX4SyTOtI+Xagz6tZmgl0try0lhemML+LmqX0upUxJ6I0bk
 uaA/wlMhPf0gvd0QalD29pfYp68syEqoQ7Ac+MxX+FTolYEA4dr22O+OxSWNsYzKh3b1NKf/DqW
 MmykeoeCq4q5aMlrUJnbOUt2Q+WLZBK0XZTMnTZxynC60ojaK826efeI83J8D0abgs5zcm/CCcW
 lvKG8a1J+wlRZDsEDS5nehO0TAnL5c7LfRyTqAlQcZRZ9tQAU5OmahPMCvPUskKW+w85Ex4JWWW
 Irfwh6W87q2vwmzhbdQ/8mGxESL4F/ocJa3CopSW4ajThcdhxEqFTCg0snpP4iEpkOi1IeX4s9/
 uRE7vEF7pc2PbfYdgGC19ZkT03dXOBeUfsFjngsummogNRKsZp+PaEDMQWeqT8Q5eGxFpxVszxn
 L/9bnmf+mebYVI+txzqsM/t4INXdd79v3TbL7S5PpzwHLnuA7PIts4tEppNVzBo3KcBeGNpE1j2
 rRhApl4O9/zoQGNxBNgQslbzA
X-Received: by 2002:a05:600c:198f:b0:4bd:9711:25ca with SMTP id
 5b1f17b1804b1-4bdb2482212mr98840845e9.0.1797808392956; 
 Sun, 20 Dec 2026 15:13:12 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 15:13:12 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v9 04/13] arm64: dts: rockchip: rk356x: Use the NPU-specific
 IOMMU compatible for the NPU MMU
Date: Mon, 21 Dec 2026 00:12:59 +0100
Message-Id: <20261220231308.40951-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NPU's MMU is not the same revision as the other RK356x MMUs: per
Jonas Karlman and Chaoyi Chen (Rockchip), only the NPU and ISP MMUs are
an earlier (v1.0) revision whose page walkers fetch the DTE/PT through
a 32-bit bus; the v2 MMUs (VOP, VPU, ...) behind the generic
rockchip,rk3568-iommu compatible support 40-bit DTE/PT addresses and
work fine above 4 GiB (verified with Fluster on an 8 GiB RK3568).

So give the NPU MMU its own compatible, rockchip,rk3568-npu-iommu, and
add it to the rockchip,iommu binding.  Leave rockchip,rk3568-iommu
untouched: RK3576/RK3588 DT nodes list it as a fallback compatible and
must keep the plain v2 behavior.  (The ISP MMU has the same limitation
and can use the new compatible when its DT node is added.)

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml | 3 +++
 arch/arm64/boot/dts/rockchip/rk3568.dtsi                    | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11f..2c275d59d 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -23,6 +23,9 @@ properties:
       - enum:
           - rockchip,iommu
           - rockchip,rk3568-iommu
+          # NPU/ISP MMUs are an earlier revision whose page walkers fetch
+          # DTE/PT through a 32-bit bus (see rk3568-npu-iommu in the driver)
+          - rockchip,rk3568-npu-iommu
       - items:
           - enum:
               - rockchip,rk3576-iommu
diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
index 7d16dbb27..2117ce4b7 100644
--- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
@@ -29,7 +29,7 @@ rknn_core_0: npu@fde40000 {
 	};
 
 	rknn_mmu_0: iommu@fde4b000 {
-		compatible = "rockchip,iommu";
+		compatible = "rockchip,rk3568-npu-iommu";
 		reg = <0x0 0xfde4b000 0x0 0x40>;
 		interrupts = <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
 		clock-names = "aclk", "iface";
-- 
2.39.5

